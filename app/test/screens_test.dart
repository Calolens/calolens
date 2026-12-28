import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;
import 'dart:typed_data';

import 'package:ai_core/ai_core.dart' show AiJob;
import 'package:calolens/core/bootstrap.dart';
import 'package:calolens/core/db/database.dart';
import 'package:calolens/core/diary.dart';
import 'package:calolens/core/motion.dart';
import 'package:calolens/core/foods.dart';
import 'package:calolens/core/secrets.dart';
import 'package:calolens/core/settings.dart';
import 'package:calolens/core/state.dart';
import 'package:calolens/core/text.dart';
import 'package:calolens/core/theme.dart';
import 'package:calolens/features/goals/goal_details.dart';
import 'package:calolens/features/food/custom_food_screen.dart';
import 'package:calolens/features/food/search_screen.dart';
import 'package:calolens/features/log/draft.dart';
import 'package:calolens/features/log/log_actions.dart';
import 'package:calolens/features/log/review_questions.dart';
import 'package:calolens/features/trends/charts.dart';
import 'package:calolens/l10n/app_localizations.dart';
import 'package:calolens/main.dart';
import 'package:calolens/widgets/choice_row.dart';
import 'package:calolens/widgets/common.dart';
import 'package:calolens/widgets/controls.dart';
import 'package:calolens/widgets/nav_bar.dart';
import 'package:calolens/widgets/opening.dart';
import 'package:calolens/widgets/signed_line.dart';
import 'package:dio/dio.dart';
import 'package:drift/drift.dart' show Value;
import 'package:flutter/rendering.dart' show RenderParagraph;
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:food_core/food_core.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart' show DateFormat;
import 'package:material_ui/material_ui.dart';
import 'package:path/path.dart' as p;
// ignore: depend_on_referenced_packages
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';
// ignore: depend_on_referenced_packages
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'support.dart';

/// Pumps frames while letting database threads finish. It gives up after a
/// few seconds, so an endless spinner fails a test instead of hanging it.
Future<void> settle(WidgetTester t) async {
  for (var i = 0, quiet = 0; i < 150 && quiet < 4; i++) {
    await t.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 5)),
    );
    await t.pump(const Duration(milliseconds: 100));
    quiet = t.binding.hasScheduledFrame ? 0 : quiet + 1;
  }
}

/// Waits for database work started inside the test's fake clock.
Future<T> finish<T>(WidgetTester t, Future<T> work) async {
  var done = false;
  work.whenComplete(() => done = true).ignore();
  for (var i = 0; i < 100 && !done; i++) {
    await settle(t);
  }
  expect(done, isTrue, reason: 'The database did not answer.');
  return work;
}

/// Waits for something on the page. Writing a file draws no frames, so on a
/// slow disk [settle] alone can be over before the file is.
Future<void> until(WidgetTester t, Finder f, {bool there = true}) async {
  for (var i = 0; i < 100 && f.evaluate().isEmpty == there; i++) {
    await settle(t);
  }
  expect(f, there ? findsOneWidget : findsNothing);
}

/// Keeps every reply back until [gate] opens.
class _SlowAi extends FakeAi {
  _SlowAi(super.replies);

  final gate = Completer<void>();

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? stream,
    Future<void>? cancel,
  ) async {
    await gate.future;
    return super.fetch(options, stream, cancel);
  }
}

Object _chat(String content) => {
  'model': 'sarvam-105b',
  'choices': [
    {
      'message': {'role': 'assistant', 'content': content},
      'finish_reason': 'stop',
    },
  ],
  'usage': {'prompt_tokens': 1, 'completion_tokens': 1},
};

/// A file as if the user had picked it.
final class _File extends PlatformFile {
  _File(this.name, this.bytes);

  @override
  final String name;
  final Uint8List bytes;

  @override
  Stream<Uint8List> readAsByteStream() => Stream.value(bytes);

  @override
  dynamic noSuchMethod(Invocation i) => super.noSuchMethod(i);
}

class _Picker extends Fake
    with MockPlatformInterfaceMixin
    implements FilePickerPlatform {
  _Picker(this.file);

  final PlatformFile file;

  /// The file that was saved, when the phone has room for it.
  static (String, Uint8List)? saved;
  static bool room = false;

  @override
  dynamic noSuchMethod(Invocation i) => switch (i.memberName) {
    #pickFile => Future<PlatformFile?>.value(file),
    // The phone has no room for a new file.
    #supportsSaveFileFromStream => true,
    #saveFileFromStream when room => _save(i.namedArguments),
    #saveFileFromStream => Future<Uri?>.error(
      const FileSystemException('full'),
    ),
    _ => super.noSuchMethod(i),
  };
}

extension on _Picker {
  Future<Uri?> _save(Map<Symbol, dynamic> args) async {
    final bytes = BytesBuilder();
    await (args[#data] as Stream<Uint8List>).forEach(bytes.add);
    _Picker.saved = (args[#fileName] as String, bytes.takeBytes());
    return Uri.file('/backup');
  }
}

/// Waits for a backup to be locked or opened, which is slow on purpose.
Future<void> _untilShown(WidgetTester t, String text) async {
  final found = find.textContaining(text);
  for (var i = 0; i < 100 && found.evaluate().isEmpty; i++) {
    await t.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 100)),
    );
    await t.pump(const Duration(milliseconds: 100));
  }
  // A page that is still sliding away shows the same message.
  expect(found, findsWidgets);
}

/// The secure storage of a phone that is slow, or that refuses.
class _Secrets extends MemorySecrets {
  bool broken = false;
  Duration wait = Duration.zero;

  Future<void> _answer() async {
    if (wait > Duration.zero) await Future<void>.delayed(wait);
    if (broken) throw PlatformException(code: 'keystore');
  }

  @override
  Future<String?> read(String name) async {
    await _answer();
    return super.read(name);
  }

  @override
  Future<void> write(String name, String value) async {
    await _answer();
    await super.write(name, value);
  }

  @override
  Future<void> delete(String name) async {
    await _answer();
    await super.delete(name);
  }
}

/// The app empties its temporary folder, so a test gives it one of its own.
class _Paths extends Fake
    with MockPlatformInterfaceMixin
    implements PathProviderPlatform {
  _Paths(this.dir);

  final Directory dir;

  @override
  Future<String?> getTemporaryPath() async => dir.path;
  @override
  Future<String?> getApplicationSupportPath() async => dir.path;
}

void _pickBackup(String name, Uint8List bytes) {
  final paths = PathProviderPlatform.instance;
  final dir = Directory.systemTemp.createTempSync('calolens');
  PathProviderPlatform.instance = _Paths(dir);
  FilePickerPlatform.instance = _Picker(_File(name, bytes));
  addTearDown(() {
    PathProviderPlatform.instance = paths;
    dir.deleteSync(recursive: true);
  });
}

/// The smallest picture.
const pixel = 'R0lGODlhAQABAIAAAAAAAP///yH5BAEAAAAALAAAAAABAAEAAAIBRAA7';

void main() {
  // The default test font is much wider than real text.
  setUpAll(() async {
    final fonts = p.join(
      Platform.environment['FLUTTER_ROOT']!,
      'bin/cache/artifacts/material_fonts',
    );
    const own = 'assets/fonts';
    for (final (family, files) in [
      (
        'SpaceGrotesk',
        ['$own/SpaceGrotesk-Medium.ttf', '$own/SpaceGrotesk-SemiBold.ttf'],
      ),
      ('CaloLensIcons', ['$own/CaloLensIcons.ttf']),
      ('MaterialIcons', [p.join(fonts, 'MaterialIcons-Regular.otf')]),
    ]) {
      final loader = FontLoader(family);
      for (final f in files) {
        loader.addFont(File(f).readAsBytes().then(ByteData.sublistView));
      }
      await loader.load();
    }
  });

  late AppDatabase db;
  late PackDatabase pack;
  late _Secrets secrets;

  Future<void> start(
    WidgetTester t, {
    AppSettings settings = const AppSettings(onboarded: true),
    HttpClientAdapter? http,
    double textScale = 1,
    Size size = const Size(360, 760),
    DateTime Function() clock = DateTime.now,
    PackDatabase Function() foods = fixturePack,
    Directory? dir,
  }) async {
    t.view.physicalSize = size;
    t.view.devicePixelRatio = 1;
    t.platformDispatcher.textScaleFactorTestValue = textScale;
    addTearDown(t.view.reset);
    addTearDown(t.platformDispatcher.clearAllTestValues);
    db = memoryDb();
    pack = foods();
    secrets = _Secrets();
    await t.pumpWidget(
      ProviderScope(
        retry: (_, _) => null,
        overrides: [
          appDataProvider.overrideWithValue(
            AppData(
              db: db,
              pack: pack,
              settings: settings,
              dir: dir ?? testFolder(),
            ),
          ),
          secretsProvider.overrideWithValue(secrets),
          aiHttpAdapterProvider.overrideWithValue(http),
          clockProvider.overrideWithValue(clock),
        ],
        child: const CaloLensApp(),
      ),
    );
    await settle(t);
  }

  /// Lets drift close its streams before the test ends.
  Future<void> stop(WidgetTester t) async {
    await t.pumpWidget(const SizedBox());
    await t.pump(const Duration(seconds: 1));
    await finish(t, db.close());
    await finish(t, pack.close());
  }

  Future<void> see(WidgetTester t, Finder f) async {
    await t.scrollUntilVisible(
      f,
      150,
      scrollable: find.byType(Scrollable).first,
    );
    await settle(t);
  }

  /// Meals of today with a food each, for "Add again".
  Future<void> addFoods(WidgetTester t, List<String> recipes) async {
    final now = DateTime.now();
    for (final id in recipes) {
      final food = await finish(t, FoodRepository(db, pack).byId('recipe:$id'));
      await finish(
        t,
        DiaryRepository(db).save(
          MealDraft.empty(now, MealSlot.lunch)
              .copyWith(
                items: [
                  DraftItem.pick(food!, food.defaultPortion, Origin.search),
                ],
              )
              .toMeal(),
        ),
      );
    }
  }

  /// The sheet of "Log a meal", with the foods to add again.
  Future<void> openLog(WidgetTester t) async {
    await t.tap(find.bySemanticsLabel('Log a meal').first);
    await settle(t);
    final app = ProviderScope.containerOf(t.element(find.byType(BottomSheet)));
    await finish(t, app.read(recentFoodsProvider.future));
    await settle(t);
  }

  /// Gives the lunch of today a summary.
  Future<void> summarise(WidgetTester t, String words) async {
    final diary = DiaryRepository(db);
    final meal = await finish(t, diary.meal('lunch-0'));
    await finish(t, diary.setSummary(meal!.row, words));
  }

  /// A lunch some days ago.
  Future<void> addLunch(WidgetTester t, int ago, double kcal) {
    final at = addDays(DateTime.now(), -ago), id = 'lunch-$ago';
    return finish(
      t,
      DiaryRepository(db).save(
        Meal(
          MealRow(
            id: id,
            loggedAt: at,
            day: dayKey(at),
            slot: 'lunch',
            updatedAt: at,
          ),
          [
            MealEntryRow(
              id: '$id-0',
              mealId: id,
              position: 0,
              foodId: 'x',
              foodSource: 'recipe',
              foodName: 'Lunch of day $ago',
              grams: 100,
              quantity: 1,
              unit: 'plate',
              origin: 'search',
              basis: 'householdMeasure',
              kcal: kcal,
              protein: 60,
              carbs: 200,
              fat: 50,
            ),
          ],
        ),
      ),
    );
  }

  testWidgets('type a meal offline, check it, save it', (t) async {
    await start(t);
    await t.tap(find.bySemanticsLabel('Log a meal'));
    await settle(t);
    await t.tap(find.text('Say or type'));
    await settle(t);
    expect(
      find.text('Matched on this phone. Nothing is sent.'),
      findsOneWidget,
    );
    await t.enterText(find.byType(TextField).first, '2 idli and sambar');
    await settle(t);
    await see(t, find.text('Find foods'));
    await t.tap(find.text('Find foods'));
    await settle(t);
    expect(find.text('Check your meal'), findsOneWidget);
    // The button says how many answers are still a guess. The usual oil in the
    // sambar is not one of them.
    await t.tap(find.text('Save meal, 1\u00a0to\u00a0check'));
    await settle(t);
    expect(find.text('Meal saved'), findsOneWidget);
    final entries = await finish(t, db.select(db.mealEntries).get());
    expect(entries, hasLength(2));
    await stop(t);
  });

  testWidgets('saving waits for a food without a match, and says why', (
    t,
  ) async {
    await start(t);
    await t.tap(find.bySemanticsLabel('Log a meal'));
    await settle(t);
    await t.tap(find.text('Say or type'));
    await settle(t);
    await t.enterText(find.byType(TextField).first, '2 idli and zzqqxx');
    await settle(t);
    await see(t, find.text('Find foods'));
    await t.tap(find.text('Find foods'));
    await settle(t);
    await t.tap(find.text('Save meal, 1\u00a0to\u00a0check'));
    await settle(t);
    expect(find.textContaining('Choose a food for “zzqqxx”'), findsOneWidget);
    expect(find.text('No match for “zzqqxx”'), findsOneWidget);

    await t.tap(find.text('Remove'));
    await settle(t);
    await t.tap(find.text('Save meal'));
    await settle(t);
    expect(find.text('Meal saved'), findsOneWidget);
    await stop(t);
  });

  testWidgets('one question at a time, and leaving can be undone', (t) async {
    final semantics = t.ensureSemantics();
    await start(t, textScale: 1.6, size: const Size(320, 640));
    GoRouter.of(t.element(find.byType(Scaffold).last)).push('/speak');
    await settle(t);
    await t.enterText(find.byType(TextField).first, 'idli and sambar');
    await settle(t);
    await see(t, find.text('Find foods'));
    await t.tap(find.text('Find foods'));
    await settle(t);

    Future<void> usable() async {
      expect(t.takeException(), isNull);
      await expectLater(t, meetsGuideline(androidTapTargetGuideline));
      await expectLater(t, meetsGuideline(labeledTapTargetGuideline));
    }

    // One tap answers and brings the next question.
    await see(t, find.text('How much was it?'));
    expect(find.text('How much oil, ghee or butter?'), findsNothing);
    await usable();
    await see(t, find.text('1½'));
    await t.tap(find.text('1½'));
    await settle(t);
    expect(find.text('Please check'), findsWidgets);
    await see(t, find.text('How much was it?'));
    await usable();
    await see(t, find.text('1½'));
    await t.tap(find.text('1½'));
    await settle(t);
    expect(find.text('Please check'), findsNothing);

    // Leaving asks nothing. Undo brings the meal back as it was.
    await t.binding.handlePopRoute();
    await settle(t);
    expect(find.text('Check your meal'), findsNothing);
    expect(find.text('Meal not saved'), findsOneWidget);
    await t.tap(find.text('Undo'));
    await settle(t);
    expect(find.text('Check your meal'), findsOneWidget);
    expect(find.textContaining('1½'), findsNWidgets(2));

    // The row opens the sheet, and a removed food can come back.
    await see(t, find.text('Sambar'));
    await t.tap(find.text('Sambar'));
    await settle(t);
    await usable();
    await t.ensureVisible(find.text('Remove'));
    await settle(t);
    await t.tap(find.text('Remove'));
    await settle(t);
    expect(find.text('Sambar'), findsNothing);
    await t.tap(find.text('Undo'));
    await settle(t);
    expect(find.text('Sambar'), findsOneWidget);

    await t.tap(find.text('Save meal'));
    await settle(t);
    expect(find.text('Meal saved'), findsOneWidget);
    await usable();
    final entries = await finish(t, db.select(db.mealEntries).get());
    expect(entries.map((e) => e.quantity), [1.5, 1.5]);
    // What was not said about oil counts as the usual amount.
    expect(entries.last.fatLevel, FatLevel.normal.name);
    semantics.dispose();

    // The meal can be taken back from the message on the Diary.
    await t.tap(find.text('Done'));
    await settle(t);
    await t.tap(find.text('Undo'));
    await settle(t);
    expect(await finish(t, db.select(db.meals).get()), isEmpty);
    await stop(t);
  });

  MealDraft lunch(List<DraftItem> items) => MealDraft(
    id: 'lunch',
    loggedAt: DateTime.now(),
    slot: MealSlot.lunch,
    items: items,
  );

  /// The foods table has no bowl for this one, so its weight is a guess.
  DraftItem guessed() => const DraftItem(
    key: 'chips',
    heard: 'chips',
    food: Food(
      id: 'usda:1',
      source: FoodSource.usda,
      name: 'Chips',
      per100g: Nutrients(kcal: 400, protein: 6, carbs: 50, fat: 20),
    ),
    portion: Portion(
      quantity: 1,
      unit: PortionUnit.bowl,
      grams: 40,
      measured: false,
    ),
    origin: Origin.photo,
    basis: PortionBasis.photo,
    doubts: {Doubt.amount},
  );

  /// Nothing in the foods table fits.
  DraftItem unknown() => DraftItem(
    key: 'n',
    heard: 'flurb',
    portion: Portion.resolve(1, PortionUnit.katori, const []),
    origin: Origin.text,
    basis: PortionBasis.typedOrSpoken,
  );

  Future<void> review(WidgetTester t, MealDraft draft) async {
    GoRouter.of(t.element(find.byType(Scaffold).last))
        .push('/review', extra: draft)
        .ignore();
    await settle(t);
  }

  testWidgets('a meal is not lost when it cannot be saved', (t) async {
    final dir = Directory.systemTemp.createTempSync('calolens');
    addTearDown(() => dir.deleteSync(recursive: true));
    await start(
      t,
      settings: const AppSettings(onboarded: true, keepPhotos: true),
      dir: dir,
    );
    Future<void> rename(String from, String to) =>
        finish(t, db.customStatement('ALTER TABLE $from RENAME TO $to'));
    final chips = guessed(), save = find.text('Save meal');
    MealDraft draft({Uint8List? photo}) => MealDraft(
      id: 'lunch',
      loggedAt: DateTime.now(),
      slot: MealSlot.lunch,
      photo: photo,
      items: [
        DraftItem(
          key: 'chips',
          heard: 'chips',
          food: chips.food,
          portion: chips.portion,
          origin: Origin.search,
          basis: PortionBasis.householdMeasure,
        ),
      ],
    );
    await review(t, draft());
    await rename('meals', 'away');
    await t.tap(save);
    await settle(t);
    expect(find.text('The meal was not saved. Try again.'), findsOneWidget);
    expect(save, findsOneWidget);
    // Going back right after a second failure: only the last message counts.
    await t.tap(save);
    await t.binding.handlePopRoute();
    await settle(t);
    expect(save, findsNothing);
    expect(find.text('Meal not saved'), findsOneWidget);
    await t.tap(find.text('Undo'));
    await settle(t);
    expect(save, findsOneWidget);
    await t.binding.handlePopRoute();
    await settle(t);

    // Going back while it is still being saved: writing a photo takes longer.
    await review(t, draft(photo: base64Decode(pixel)));
    await t.tap(save);
    await t.binding.handlePopRoute();
    await until(t, find.text('The meal was not saved. Try again.'));
    expect(save, findsNothing);
    await rename('away', 'meals');
    await t.tap(find.text('Open'));
    await settle(t);
    await t.tap(save);
    // The page closes once the meal is saved.
    await until(t, save, there: false);
    expect(await finish(t, db.select(db.meals).get()), hasLength(1));
    await stop(t);
  });

  testWidgets('meal photos can be looked at, deleted and brought back', (
    t,
  ) async {
    final semantics = t.ensureSemantics();
    final dir = Directory.systemTemp.createTempSync('calolens');
    addTearDown(() => dir.deleteSync(recursive: true));
    await start(t, dir: dir);
    expect(find.bySemanticsLabel('Meal photos'), findsNothing);
    final diary = DiaryRepository(db), files = <File>[];
    for (final ago in [0, 1]) {
      await addLunch(t, ago, 500 + ago * 100);
      files.add(
        File(p.join(photosIn(dir).path, 'lunch-$ago.jpg'))
          ..createSync(recursive: true)
          ..writeAsBytesSync(base64Decode(pixel)),
      );
      await finish(t, diary.setPhoto('lunch-$ago', files.last.path));
    }
    Future<void> usable() async {
      expect(t.takeException(), isNull);
      await expectLater(t, meetsGuideline(androidTapTargetGuideline));
      await expectLater(t, meetsGuideline(labeledTapTargetGuideline));
    }

    await settle(t);
    await t.tap(find.bySemanticsLabel('Meal photos'));
    await settle(t);
    await usable();
    expect(find.text('Lunch, 500 kcal'), findsOneWidget);
    await t.tap(find.bySemanticsLabel('Lunch, Lunch of day 0, 500 kcal'));
    await settle(t);
    await usable();
    expect(find.text('Photo 1 of 2'), findsOneWidget);
    await t.drag(find.byType(PageView), const Offset(-300, 0));
    await settle(t);
    expect(find.text('600 kcal'), findsOneWidget);

    // Only the photo goes, and it can come back.
    final delete = find.bySemanticsLabel('Delete photo');
    await t.tap(delete);
    await settle(t);
    expect(find.text('Lunch, 600 kcal'), findsNothing);
    await t.tap(find.text('Undo'));
    await settle(t);
    expect(files.last.existsSync(), isTrue);
    await t.tap(find.text('Lunch, 600 kcal'));
    await settle(t);
    await t.tap(delete);
    await settle(t);
    await t.pump(const Duration(seconds: 8));
    await settle(t);
    expect(files.last.existsSync(), isFalse);
    expect(await finish(t, diary.meal('lunch-1')), isNotNull);

    await t.tap(find.text('Delete all photos'));
    await settle(t);
    await t.tap(find.text('Delete all photos').last);
    await settle(t);
    expect(find.text('No photos yet'), findsOneWidget);
    expect(files.first.existsSync(), isFalse);
    await usable();
    semantics.dispose();
    await stop(t);
  });

  Future<void> opening(WidgetTester t, Widget child, {bool still = false}) =>
      t.pumpWidget(
        MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          theme: appTheme,
          home: MediaQuery(
            data: MediaQueryData(
              size: const Size(800, 600),
              disableAnimations: still,
            ),
            child: child,
          ),
        ),
      );

  testWidgets('the opening ends in the app, and waits for it', (t) async {
    var ready = false, done = 0;
    late StateSetter change;
    await opening(
      t,
      StatefulBuilder(
        builder: (_, set) {
          change = set;
          return Opening(ready: ready, onDone: () => done++);
        },
      ),
    );
    Future<void> pass(Duration time) async {
      for (var ms = 0; ms <= time.inMilliseconds; ms += 20) {
        await t.pump(const Duration(milliseconds: 20));
      }
    }

    await pass(Motion.enter);
    expect(find.text('CaloLens'), findsOneWidget);
    expect(find.text('Opening your diary'), findsNothing);
    await pass(const Duration(seconds: 3));
    expect(find.text('Opening your diary'), findsOneWidget);
    expect(done, 0);
    change(() => ready = true);
    // The hop comes down, then the lens opens.
    await pass(Motion.lens - const Duration(milliseconds: 40));
    expect(done, 0);
    await pass(Motion.hop ~/ 3 + const Duration(milliseconds: 80));
    expect(find.text('Opening your diary'), findsNothing);
    expect(done, 1);
    expect(t.takeException(), isNull);
    await t.pumpWidget(const SizedBox());
  });

  testWidgets('no opening when the phone asks for less motion', (t) async {
    var done = 0;
    await opening(t, Opening(ready: true, onDone: () => done++), still: true);
    expect(find.text('CaloLens'), findsNothing);
    await t.pump();
    expect(done, 1);
    await t.pumpWidget(const SizedBox());
  });

  testWidgets('a meal that cannot be deleted can still be saved', (t) async {
    await start(t);
    await addLunch(t, 0, 500);
    GoRouter.of(t.element(find.byType(Scaffold).last))
        .push('/meal/lunch-0')
        .ignore();
    await settle(t);
    Future<void> rename(String from, String to) =>
        finish(t, db.customStatement('ALTER TABLE $from RENAME TO $to'));
    await rename('meals', 'away');
    await t.tap(find.bySemanticsLabel('Delete'));
    await settle(t);
    expect(find.text('The meal was not deleted. Try again.'), findsOneWidget);
    await rename('away', 'meals');
    await t.tap(find.bySemanticsLabel('Delete'));
    await settle(t);
    expect(await finish(t, db.select(db.meals).get()), isEmpty);
    expect(find.text('Meal deleted'), findsOneWidget);
    await stop(t);
  });

  testWidgets('a food for a meal survives a search that was left', (t) async {
    await start(t);
    await review(t, lunch([guessed()]));
    await see(t, find.text('Add food'));
    await t.tap(find.text('Add food'));
    await settle(t);
    await t.enterText(find.byType(TextField), 'idli');
    await settle(t);
    await t.tap(find.bySemanticsLabel(RegExp('^Add .*[Ii]dli')).first);
    await settle(t);
    await t.tap(find.bySemanticsLabel('Back'));
    await settle(t);
    await t.tap(find.text('Undo'));
    await settle(t);
    await t.tap(find.textContaining('Add to '));
    await settle(t);
    await see(t, find.widgetWithText(RowTile, 'Add food'));
    expect(find.text('Idli'), findsOneWidget);
    await stop(t);
  });

  testWidgets('the portion sheet keeps a guessed weight and never sticks', (
    t,
  ) async {
    await start(t);
    await review(t, lunch([guessed()]));
    await t.tap(find.text('Other'));
    await settle(t);
    final less = find.bySemanticsLabel('Less Chips');
    final more = find.bySemanticsLabel('More Chips');
    await t.tap(more);
    await settle(t);
    expect(find.text('240 kcal'), findsOneWidget);

    // From too much, one tap leads to the most that can be used.
    await t.enterText(find.byType(TextField).last, '80');
    await settle(t);
    expect(find.text('Enter an amount between 1 g and 2 kg.'), findsOneWidget);
    await t.tap(more, warnIfMissed: false);
    await settle(t);
    expect(find.widgetWithText(TextField, '80'), findsOneWidget);
    await t.tap(less);
    await settle(t);
    expect(find.widgetWithText(TextField, '50'), findsOneWidget);
    expect(find.text('8,000 kcal'), findsOneWidget);
    await t.enterText(find.byType(TextField).last, '¼');
    await settle(t);
    await t.tap(less, warnIfMissed: false);
    await settle(t);
    expect(find.widgetWithText(TextField, '¼'), findsOneWidget);

    // Another food keeps the amount that was just set.
    await t.enterText(find.byType(TextField).last, '3');
    await settle(t);
    await t.ensureVisible(find.text('Change food'));
    await settle(t);
    await t.tap(find.text('Change food'));
    await settle(t);
    await t.enterText(find.byType(TextField).last, 'idli');
    await settle(t);
    await t.tap(find.text('Idli').last);
    await settle(t);
    expect(find.text('Chips'), findsNothing);
    expect(find.textContaining('3 bowls, 120\u00a0g'), findsOneWidget);
    await stop(t);
  });

  testWidgets('a saved meal without foods can be deleted or left', (t) async {
    await start(t);
    await addLunch(t, 0, 500);
    Future<void> empty() async {
      GoRouter.of(t.element(find.byType(Scaffold).last))
          .push('/meal/lunch-0')
          .ignore();
      await settle(t);
      await t.drag(find.text('Lunch of day 0'), const Offset(-300, 0));
      await settle(t);
      expect(find.text('Save meal'), findsNothing);
    }

    Future<int> meals() async =>
        (await finish(t, db.select(db.meals).get())).length;

    await empty();
    await t.binding.handlePopRoute();
    await settle(t);
    expect(find.text('Changes not saved'), findsOneWidget);
    expect(await meals(), 1);
    await empty();
    await t.tap(find.text('Delete meal'));
    // The button stays the same while the page leaves.
    await t.pump();
    expect(find.text('Delete meal'), findsOneWidget);
    expect(find.text('Save meal'), findsNothing);
    await settle(t);
    expect(await meals(), 0);
    await stop(t);
  });

  Future<void> startWithAi(WidgetTester t, FakeAi http) async {
    await start(
      t,
      settings: AppSettings(onboarded: true, engine: engineOf(AiVendor.sarvam)),
      http: http,
    );
    await finish(
      t,
      ProviderScope.containerOf(t.element(find.byType(CaloLensApp)))
          .read(providerSetupsProvider.notifier)
          .save(AiVendor.sarvam, apiKey: 'k', consent: true),
    );
  }

  Future<void> open(WidgetTester t, String path) async {
    GoRouter.of(t.element(find.byType(Scaffold).last)).push(path).ignore();
    await settle(t);
  }

  testWidgets('a failed summary can be tried again, and an estimate is told', (
    t,
  ) async {
    await startWithAi(
      t,
      FakeAi({
        'v2/chat/completions': [429],
      }),
    );
    await addLunch(t, 0, 500);
    final router = GoRouter.of(t.element(find.byType(Scaffold).last));
    router.push('/saved/lunch-0').ignore();
    await settle(t);
    final again = find.widgetWithText(FilledButton, 'Try again');
    await see(t, again);
    final before = (await finish(t, db.select(db.aiRuns).get())).length;
    await t.tap(again);
    await settle(t);
    expect(
      await finish(t, db.select(db.aiRuns).get()),
      hasLength(greaterThan(before)),
    );
    expect(again, findsOneWidget);
    final twice = find.textContaining('Tried 2 times.');
    expect(twice, findsOneWidget);

    await review(t, lunch([unknown()]));
    expect(twice, findsNothing);
    await t.tap(find.textContaining('for an estimate'));
    await settle(t);
    expect(find.text('Sent to Sarvam AI with your key'), findsOneWidget);
    expect(find.text('Worked out on this phone'), findsNothing);
    expect(twice, findsNothing);
    await t.tap(find.textContaining('for an estimate'));
    await settle(t);
    expect(twice, findsOneWidget);
    expect(find.text('Open AI settings'), findsNothing);
    await stop(t);
  });

  testWidgets('a summary with a wrong number is not lost without a word', (
    t,
  ) async {
    await startWithAi(
      t,
      FakeAi({
        'v2/chat/completions': [_chat('It gave you 999 kcal.')],
      }),
    );
    await addLunch(t, 0, 500);
    await open(t, '/saved/lunch-0');
    await see(t, find.text('Try again'));
    expect(find.textContaining('No summary this time.'), findsOneWidget);
    expect(find.textContaining('999'), findsNothing);
    await stop(t);
  });

  testWidgets('a late estimate waits until the page is open again', (t) async {
    final ai = _SlowAi({
      'v2/chat/completions': [
        _chat(
          '{"description":"x","known":true,"typical_serving_g":100,'
          '"protein_g":5,"carbs_g":20,"fat_g":5,"fiber_g":null,"kcal":145}',
        ),
      ],
    });
    await startWithAi(t, ai);
    await review(t, lunch([unknown()]));
    await t.tap(find.textContaining('for an estimate'));
    await t.pump();
    await t.tap(find.text('Search for it'));
    await settle(t);
    ai.gate.complete();
    await settle(t);
    expect(find.text('New food'), findsNothing);
    await t.binding.handlePopRoute();
    await settle(t);
    expect(find.textContaining('for an estimate'), findsNothing);

    // Leaving the form keeps the estimate, so it is asked only once.
    for (var i = 0; i < 2; i++) {
      await t.tap(find.text('Check the estimate'));
      await settle(t);
      expect(find.text('New food'), findsOneWidget);
      await t.binding.handlePopRoute();
      await settle(t);
    }
    expect(ai.calls, 1);
    await stop(t);
  });

  testWidgets('a refused key leads from the estimate to the AI settings', (
    t,
  ) async {
    await startWithAi(
      t,
      FakeAi({
        'v2/chat/completions': [402],
      }),
    );
    await review(t, lunch([unknown()]));
    await t.tap(find.textContaining('for an estimate'));
    await settle(t);
    expect(find.textContaining('out of credit'), findsOneWidget);
    await t.tap(find.text('Open AI settings'));
    await settle(t);
    expect(find.text('Check your meal'), findsNothing);
    await t.binding.handlePopRoute();
    await settle(t);
    expect(find.textContaining('out of credit'), findsNothing);
    expect(find.textContaining('for an estimate'), findsOneWidget);
    await stop(t);
  });

  testWidgets('a growing question does not cover what is below it', (t) async {
    await startWithAi(
      t,
      FakeAi({
        'v2/chat/completions': [429],
      }),
    );
    await review(t, lunch([unknown()]));
    await t.tap(find.textContaining('for an estimate'));
    final problem = find.byType(ProblemLine);
    for (var i = 0; i < 100 && problem.evaluate().isEmpty; i++) {
      await t.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 5)),
      );
      await t.pump(const Duration(milliseconds: 5));
    }
    final deck = find.byType(QuestionDeck);
    final clip = find.descendant(of: deck, matching: find.byType(ClipRect));
    final size = t.getSize(deck);
    final seen = t.widget<ClipRect>(clip.first).clipper!.getClip(size);
    expect(
      t.getBottomLeft(find.text('Remove')).dy,
      greaterThan(t.getBottomLeft(deck).dy),
    );
    expect(seen.bottom, size.height);
    // The note before leaves over the edge of the phone.
    expect(seen.left, lessThan(-360));
    await stop(t);
  });

  testWidgets('a small meal has a range that says something', (t) async {
    await start(t);
    for (final (grams, text) in [
      (40.0, 'Likely 130 to 190, with'),
      (5.0, 'Likely 16 to 24, with'),
      (4.0, 'Likely 10 to 20, with'),
      (1.0, 'Likely 3 to 5, with'),
      (0.25, 'With 0'),
    ]) {
      await review(
        t,
        lunch([
          guessed().withPortion(
            Portion(quantity: 1, unit: PortionUnit.bowl, grams: grams),
          ),
        ]),
      );
      expect(find.textContaining(text), findsOneWidget);
      await t.binding.handlePopRoute();
      await settle(t);
    }
    await stop(t);
  });

  testWidgets('the nutrients of a portion have one size of text', (t) async {
    await start(t, textScale: 1.6, size: const Size(320, 640));
    await review(t, lunch([guessed()]));
    await see(t, find.text('Other'));
    await t.tap(find.text('Other'));
    await settle(t);
    double size(String s) => t.widget<Text>(find.text(s).last).style!.fontSize!;
    expect({size('Protein'), size('Carbs'), size('Fat')}, hasLength(1));
    expect({size('2.4 g'), size('20 g'), size('8 g')}, hasLength(1));
    expect(
      t.getTopLeft(find.text('Protein')).dy,
      t.getTopLeft(find.text('Fat')).dy,
    );
    expect(t.takeException(), isNull);
    await stop(t);
  });

  testWidgets('the confetti does not fall again after a scroll', (t) async {
    await startWithAi(
      t,
      FakeAi({
        'v2/chat/completions': [429],
      }),
    );
    t.view.physicalSize = const Size(320, 480);
    t.platformDispatcher.textScaleFactorTestValue = 1.6;
    await addLunch(t, 0, 500);
    await open(t, '/saved/lunch-0');
    final title = t.element(find.text('Meal saved'));
    for (var i = 0; i < 2; i++) {
      await t.drag(find.byType(Scrollable).first, const Offset(0, -2000));
      await settle(t);
    }
    expect(title.mounted, isTrue);
    await stop(t);
  });

  testWidgets('changes to a saved meal are told, and can be undone', (t) async {
    await start(t);
    await addLunch(t, 0, 500);
    final diary = DiaryRepository(db);
    await summarise(t, 'A good lunch.');
    Future<(double, String?)> stored() async {
      final m = (await finish(t, diary.meal('lunch-0')))!;
      return (m.total.kcal, m.row.summary);
    }

    // A food that was removed and brought back is no change.
    for (final leave in [
      () => t.binding.handlePopRoute(),
      () => t.tap(find.text('Save meal')),
    ]) {
      await open(t, '/meal/lunch-0');
      await t.drag(find.text('Lunch of day 0'), const Offset(-300, 0));
      await settle(t);
      await t.tap(find.text('Undo'));
      await settle(t);
      await leave();
      await settle(t);
      expect(find.text('Edit meal'), findsNothing);
      expect(find.byType(SnackBar), findsNothing);
      expect(await stored(), (500, 'A good lunch.'));
    }

    await open(t, '/meal/lunch-0');
    await t.tap(find.text('Lunch of day 0'));
    await settle(t);
    await t.tap(find.bySemanticsLabel(RegExp('^More ')));
    await settle(t);
    await t.tap(find.text('Done'));
    await settle(t);
    await t.tap(find.text('Save meal'));
    await settle(t);
    expect(find.text('Meal changed'), findsOneWidget);
    expect(await stored(), (750, null));
    await t.tap(find.text('Undo'));
    await settle(t);
    expect(await stored(), (500, 'A good lunch.'));
    await stop(t);
  });

  testWidgets('an AI provider needs consent, age and a working key', (t) async {
    final http = FakeAi({
      'v2/models': [
        401,
        {'data': <Object>[]},
      ],
    });
    await start(t, settings: const AppSettings(), http: http);
    await t.tap(find.text('AI for photos and speech'));
    await settle(t);

    final use = find.widgetWithText(FilledButton, 'Check key and use');
    await see(t, find.text('API key'));
    await t.enterText(find.widgetWithText(TextField, 'API key'), 'my-key');
    await see(t, use);
    expect(t.widget<FilledButton>(use).onPressed, isNull);
    await see(t, find.text('I am 18 or older'));
    await t.tap(find.text('I am 18 or older'));
    await settle(t);
    await see(t, use);
    expect(t.widget<FilledButton>(use).onPressed, isNull);
    await t.tap(find.text('I agree to send this data to Sarvam AI'));
    await settle(t);
    expect(http.calls, 0);

    // A refused key is not saved.
    await see(t, use);
    await t.tap(use);
    await settle(t);
    expect(secrets.values, isEmpty);
    expect(find.textContaining('did not accept the key'), findsOneWidget);

    await see(t, use);
    await t.tap(use);
    await settle(t);
    expect(secrets.values[apiKeyName('sarvam')], 'my-key');
    // Straight to the diary, not back through the list of providers.
    expect(find.text('kcal eaten today'), findsOneWidget);
    // The key is nowhere in the database.
    final saved = await finish(t, db.select(db.settings).get());
    for (final s in saved) {
      expect(s.value, isNot(contains('my-key')));
    }
    await stop(t);
  });

  testWidgets('the first start takes one tap and needs no AI', (t) async {
    await start(t, settings: const AppSettings());
    await t.tap(find.text('Start my diary'));
    await settle(t);
    expect(find.bySemanticsLabel('Log a meal'), findsOneWidget);
    expect(find.text('Start my diary'), findsNothing);
    // It does not come back at the next start.
    expect(await finish(t, db.select(db.settings).get()), isNotEmpty);
    await stop(t);
  });

  testWidgets('the other providers are one step back from Sarvam', (t) async {
    await start(t, settings: const AppSettings());
    await t.tap(find.text('AI for photos and speech'));
    await settle(t);
    await t.tap(find.bySemanticsLabel('Back'));
    await settle(t);
    expect(find.text('Anthropic'), findsOneWidget);
    await t.tap(find.bySemanticsLabel('Back'));
    await settle(t);
    expect(find.text('kcal eaten today'), findsOneWidget);
    await stop(t);
  });

  testWidgets('switch AI off and on, and remove its key with undo', (t) async {
    final http = FakeAi({
      'v2/models': [
        {'data': <Object>[]},
      ],
    });
    await start(t, http: http);
    final router = GoRouter.of(t.element(find.byType(Scaffold).last));
    router.push('/ai/sarvam').ignore();
    await settle(t);
    for (final text in [
      'I am 18 or older',
      'I agree to send this data to Sarvam AI',
    ]) {
      await see(t, find.text(text));
      await t.tap(find.text(text));
      await settle(t);
    }
    // Without a key it says what is missing and sends nothing.
    await t.tap(find.text('Check key and use'));
    await settle(t);
    expect(find.text('Enter your API key.'), findsOneWidget);
    expect(http.calls, 0);
    await t.enterText(find.widgetWithText(TextField, 'API key'), 'my-key');
    await settle(t);
    await t.tap(find.text('Check key and use'));
    await settle(t);

    final c = ProviderScope.containerOf(t.element(find.byType(Scaffold).last));
    String? inUse() =>
        c.read(settingsProvider).engine.vendors.firstOrNull?.name;
    expect(inUse(), 'sarvam');
    router.push('/engine').ignore();
    await settle(t);
    await t.tap(find.text('This phone only'));
    await settle(t);
    expect(inUse(), isNull);
    // Its key and consent are saved, so one tap is enough.
    await t.tap(find.text('Best results'));
    await settle(t);
    expect(inUse(), 'sarvam');

    await see(t, find.text('Key saved'));
    await t.tap(find.text('Key saved'));
    await settle(t);
    // The message leaves by itself.
    await t.pump(const Duration(seconds: 5));
    await settle(t);
    await see(t, find.text('Remove key and consent'));
    await t.tap(find.text('Remove key and consent'));
    await settle(t);
    expect(secrets.values, isEmpty);
    expect(inUse(), isNull);
    final setups = await finish(t, c.read(providerSetupsProvider.future));
    expect(setups[AiVendor.sarvam]!.consented, isFalse);
    await t.tap(find.text('Undo'));
    await settle(t);
    expect(secrets.values[apiKeyName('sarvam')], 'my-key');
    expect(inUse(), 'sarvam');
    await stop(t);
  });

  /// Opens a provider page and agrees to everything on it.
  Future<GoRouter> agree(WidgetTester t, String vendor, String to) async {
    final router = GoRouter.of(t.element(find.byType(Scaffold).last));
    router.push('/engine').ignore();
    router.push('/ai/$vendor').ignore();
    await settle(t);
    for (final text in [
      'I am 18 or older',
      'I agree to send this data to $to',
    ]) {
      await see(t, find.text(text));
      await t.tap(find.text(text));
      await settle(t);
    }
    return router;
  }

  testWidgets('each job can go to another model, with undo', (t) async {
    await startWithAi(
      t,
      FakeAi({
        'v2/models': [500, 500],
      }),
    );
    final c = ProviderScope.containerOf(t.element(find.byType(Scaffold).last));
    EnginePart? photo() => c.read(settingsProvider).engine[AiJob.photo];
    await finish(
      t,
      c
          .read(providerSetupsProvider.notifier)
          .save(AiVendor.google, apiKey: 'g', consent: true),
    );
    await open(t, '/engine');
    // One tap takes the suggestion for both keys.
    expect(find.text('Only Sarvam AI'), findsOneWidget);
    await t.tap(find.text('Best results'));
    await settle(t);
    expect(photo()!.vendor, AiVendor.google);
    await t.tap(find.text('Undo'));
    await settle(t);
    expect(photo()!.vendor, AiVendor.sarvam);

    // One tap on a model chooses it and goes back.
    await see(t, find.text('Photos'));
    await t.tap(find.text('Photos'));
    await settle(t);
    await see(t, find.text('Gemini Neon'));
    await t.tap(find.text('Gemini Neon'));
    await settle(t);
    expect(photo(), const EnginePart(AiVendor.google, 'gemini-4-neon'));
    expect(find.text('Gemini Neon, Google'), findsOneWidget);
    await t.drag(find.byType(Scrollable).first, const Offset(0, 2000));
    await settle(t);
    expect(find.text('Your own mix'), findsOneWidget);
    await t.tap(find.text('Undo'));
    await settle(t);
    expect(photo()!.vendor, AiVendor.sarvam);
    expect(find.text('Your own mix'), findsNothing);

    // A job can stay on this phone, and the others go on.
    await open(t, '/engine/photo');
    await see(t, find.text('This phone only'));
    await t.tap(find.text('This phone only'));
    await settle(t);
    expect(photo(), isNull);
    expect(await finish(t, c.read(jobAiProvider(AiJob.photo).future)), isNull);
    expect(
      await finish(t, c.read(jobAiProvider(AiJob.text).future)),
      isNotNull,
    );
    await stop(t);
  });

  testWidgets('today\'s list adds models that nobody has tried', (t) async {
    await startWithAi(
      t,
      FakeAi({
        'v2/models': [
          {
            'data': [
              for (final id in ['gemma4', 'new-eyes'])
                {
                  'id': id,
                  'status': 'ga',
                  'endpoints': ['/v2/chat/completions'],
                  'supports_image_input': true,
                },
            ],
          },
        ],
      }),
    );
    final c = ProviderScope.containerOf(t.element(find.byType(Scaffold).last));
    await open(t, '/engine/photo');
    expect(find.text('Gemma 4 31B'), findsOneWidget);
    // Known, but no longer offered.
    expect(find.text('GLM 5.3 Flash'), findsNothing);
    expect(find.text('new-eyes'), findsNothing);
    await t.tap(find.text('More from Sarvam AI'));
    await settle(t);
    await t.tap(find.text('new-eyes').first);
    await settle(t);
    expect(
      c.read(settingsProvider).engine[AiJob.photo],
      const EnginePart(AiVendor.sarvam, 'new-eyes'),
    );
    await stop(t);
  });

  testWidgets('a server that lists its models is asked, not the person', (
    t,
  ) async {
    await start(
      t,
      http: FakeAi({
        'models': [
          {
            'data': [
              {'id': 'small-model'},
              {'id': 'big-model'},
            ],
          },
        ],
      }),
    );
    final c = ProviderScope.containerOf(t.element(find.byType(Scaffold).last));
    await agree(t, 'custom', 'your server');
    await t.enterText(
      find.widgetWithText(TextField, 'Server address'),
      'https://ai.example.org/v1',
    );
    await settle(t);
    await t.tap(find.text('Check server and use'));
    await settle(t);
    await t.tap(find.text('big-model'));
    await settle(t);
    expect(
      c.read(settingsProvider).engine[AiJob.text],
      const EnginePart(AiVendor.custom, 'big-model'),
    );
    await stop(t);
  });

  testWidgets('the explanation shows who gets what', (t) async {
    await startWithAi(t, FakeAi(const {}));
    await open(t, '/how');
    expect(
      find.bySemanticsLabel(RegExp('It asks Sarvam AI for help')),
      findsOneWidget,
    );
    await see(t, find.text('The phone does the maths'));
    await t.tap(find.text('The phone does the maths'));
    await settle(t);
    // From the food table and the app's own maths.
    expect(find.textContaining('makes '), findsOneWidget);
    await see(t, find.text('A meal photo: Sarvam AI'));
    await stop(t);
  });

  testWidgets('new words to agree to are asked once, the key stays', (t) async {
    final http = FakeAi({
      'v2/models': [
        {'data': <Object>[]},
      ],
    });
    await startWithAi(t, http);
    final c = ProviderScope.containerOf(t.element(find.byType(Scaffold).last));
    Future<bool> ready() async => (await finish(
      t,
      c.read(providerSetupsProvider.future),
    ))[AiVendor.sarvam]!.ready;
    expect(await ready(), isTrue);
    await finish(
      t,
      db.customStatement(
        'UPDATE provider_configs SET consent_version = consent_version - 1',
      ),
    );
    c.invalidate(providerSetupsProvider);
    // Nothing goes out before the person has agreed again.
    expect(await ready(), isFalse);
    expect(await finish(t, c.read(jobAiProvider(AiJob.photo).future)), isNull);

    // Every page that needs it says why, and leads straight there.
    const waits = 'Sarvam AI waits until you agree once more';
    for (final page in ['/photo', '/speak', '/engine']) {
      await open(t, page);
      await see(t, find.text(waits));
      expect(find.text(waits), findsOneWidget);
      if (page != '/engine') await t.binding.handlePopRoute();
      await settle(t);
    }
    // Going on without AI ends the question, and can be undone.
    await t.ensureVisible(find.text('This phone only'));
    await settle(t);
    await t.tap(find.text('This phone only'));
    await settle(t);
    expect(find.text(waits), findsNothing);
    await t.tap(find.text('Undo'));
    await settle(t);
    // The question stands at the top again.
    await t.drag(find.byType(Scrollable).first, const Offset(0, 2000));
    await settle(t);
    expect(find.text(waits), findsOneWidget);
    await t.binding.handlePopRoute();
    await settle(t);
    await t.tap(find.text('Settings'));
    await settle(t);
    await t.tap(find.text(waits));
    await settle(t);
    expect(find.textContaining('your goal'), findsOneWidget);
    for (final text in [
      'I am 18 or older',
      'I agree to send this data to Sarvam AI',
    ]) {
      await see(t, find.text(text));
      await t.tap(find.text(text));
      await settle(t);
    }
    await t.tap(find.text('Check key and use'));
    await settle(t);
    expect(await ready(), isTrue);
    expect(secrets.values[apiKeyName('sarvam')], 'k');
    await stop(t);
  });

  testWidgets('a refused key is told at its field, consent only once', (
    t,
  ) async {
    final http = FakeAi({
      'v2/models': [
        401,
        500,
        {'data': <Object>[]},
      ],
    });
    await start(t, http: http);
    final router = GoRouter.of(t.element(find.byType(Scaffold).last));
    router.push('/engine').ignore();
    await settle(t);
    // The arrow at the end of a row opens it too.
    final row = t.getRect(find.text('Sarvam AI'));
    await t.tapAt(Offset(360 - 18 - 26, row.bottom));
    await settle(t);
    for (final text in [
      'I am 18 or older',
      'I agree to send this data to Sarvam AI',
    ]) {
      await see(t, find.text(text));
      await t.tap(find.text(text));
      await settle(t);
    }
    final key = find.widgetWithText(TextField, 'API key');
    await see(t, key);
    await t.enterText(key, 'old-key');
    await t.tap(find.text('Check key and use'));
    await settle(t);
    final refused = find.textContaining('did not accept the key');
    expect(refused.hitTestable(), findsOneWidget);
    expect(t.widget<TextField>(key).focusNode!.hasFocus, isTrue);
    // It was about the old key.
    await t.enterText(key, 'new-key');
    await settle(t);
    expect(refused, findsNothing);

    // Any other problem stands above the field, and goes with the next try.
    await t.tap(find.text('Check key and use'));
    await settle(t);
    final card = find.textContaining('has a problem right now').hitTestable();
    expect(card, findsOneWidget);
    expect(t.getRect(card).bottom, lessThan(t.getRect(key).top));
    await t.tap(find.text('Check key and use'));
    await settle(t);
    expect(secrets.values[apiKeyName('sarvam')], 'new-key');

    // Consent that is given is a fact, not a box to untick.
    router.push('/ai/sarvam').ignore();
    await settle(t);
    await see(t, find.text('You agreed to send this data to Sarvam AI'));
    expect(find.text('I am 18 or older'), findsNothing);
    await see(t, find.text('Remove key and consent'));
    await stop(t);
  });

  testWidgets('a server of my own is not asked for a key', (t) async {
    await start(t);
    GoRouter.of(t.element(find.byType(Scaffold).last)).push('/ai/custom');
    await settle(t);
    expect(find.text('Check server and use'), findsOneWidget);
    expect(find.textContaining('bills you'), findsNothing);
    await stop(t);
  });

  testWidgets('a server of my own says which field is wrong', (t) async {
    final http = FakeAi({
      'models': [404, 404, <Object>[], 401, 401],
    });
    await start(t, http: http);
    await agree(t, 'custom', 'your server');
    final url = find.widgetWithText(TextField, 'Server address');
    final key = find.widgetWithText(TextField, 'API key, if any');
    bool focused(Finder f) => t.widget<TextField>(f).focusNode!.hasFocus;
    Future<void> check() async {
      await t.tap(find.text('Check server and use'));
      await settle(t);
    }

    await t.enterText(url, 'https://ai.example.org');
    await t.enterText(find.widgetWithText(TextField, 'Model name'), 'gemma4');
    await settle(t);
    await check();
    expect(
      find
          .textContaining('There is no AI service at this address')
          .hitTestable(),
      findsOneWidget,
    );
    expect(find.textContaining('model names'), findsNothing);
    expect(focused(url), isTrue);
    await check();
    expect(find.textContaining('Tried 2 times. There is no'), findsOneWidget);

    // A web page in place of an answer means the same. A new address starts
    // the count again.
    await t.enterText(url, 'https://ai.example.org/web');
    await settle(t);
    await check();
    expect(find.textContaining('There is no AI service'), findsOneWidget);
    expect(find.textContaining('Tried'), findsNothing);

    await t.enterText(url, 'https://ai.example.org/v1');
    await settle(t);
    await check();
    expect(
      find.text('Your server asks for a key. Enter it here.').hitTestable(),
      findsOneWidget,
    );
    expect(focused(key), isTrue);
    await t.enterText(key, 'old-key');
    await settle(t);
    await check();
    expect(find.textContaining('did not accept the key'), findsOneWidget);
    await stop(t);
  });

  testWidgets('leaving an AI setup can be undone', (t) async {
    final http = FakeAi({
      'models': [
        {'data': <Object>[]},
      ],
    });
    await start(t, http: http);
    final left = find.text('Setup not saved');
    // Two ticks are not worth a message.
    await agree(t, 'custom', 'your server');
    await t.tap(find.bySemanticsLabel('Back'));
    await settle(t);
    expect(find.text('This phone only'), findsOneWidget);
    expect(left, findsNothing);

    await agree(t, 'custom', 'your server');
    const address = 'https://ai.example.org/v1';
    await t.enterText(
      find.widgetWithText(TextField, 'Server address'),
      address,
    );
    await t.enterText(find.widgetWithText(TextField, 'Model name'), 'gemma4');
    await t.enterText(
      find.widgetWithText(TextField, 'API key, if any'),
      'my-key',
    );
    await settle(t);
    for (var i = 0; i < 2; i++) {
      await t.tap(find.bySemanticsLabel('Back'));
      await settle(t);
      expect(find.text('This phone only'), findsOneWidget);
      expect(left, findsOneWidget);
      expect(secrets.values, isEmpty);
      await t.tap(find.text('Undo'));
      await settle(t);
      expect(find.text(address), findsOneWidget);
      expect(find.text('gemma4'), findsOneWidget);
    }
    // The ticks are back too, so one tap is enough.
    await t.tap(find.text('Check server and use'));
    await settle(t);
    expect(find.text('Your server is ready'), findsOneWidget);
    expect(left, findsNothing);
    expect(secrets.values[apiKeyName('custom')], 'my-key');
    await stop(t);
  });

  testWidgets('leaving while a key is checked means not now', (t) async {
    final http = _SlowAi({
      'v2/models': [
        {'data': <Object>[]},
      ],
    });
    await start(t, http: http);
    final router = GoRouter.of(t.element(find.byType(Scaffold).last));
    router.go('/settings');
    await settle(t);
    final c = ProviderScope.containerOf(t.element(find.byType(Scaffold).last));
    String? inUse() =>
        c.read(settingsProvider).engine.vendors.firstOrNull?.name;

    /// Passes a little time, less than a page needs to slide away.
    Future<void> moment() async {
      for (var i = 0; i < 5; i++) {
        await t.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 5)),
        );
        await t.pump(const Duration(milliseconds: 5));
      }
    }

    await agree(t, 'sarvam', 'Sarvam AI');
    await t.enterText(find.widgetWithText(TextField, 'API key'), 'my-key');
    await settle(t);
    await t.tap(find.text('Check key and use'));
    await moment();
    await t.tap(find.bySemanticsLabel('Back'));
    await moment();
    http.gate.complete();
    await settle(t);
    expect(http.calls, 1);
    expect(router.state.uri.path, '/engine');
    expect(secrets.values, isEmpty);
    expect(inUse(), isNull);
    expect(find.text('Setup not saved'), findsOneWidget);
    await t.tap(find.text('Undo'));
    await settle(t);

    // Once it is being saved it is told how that ended, and only one page
    // closes.
    Future<void> leaveWhile(String button) async {
      secrets.wait = const Duration(milliseconds: 100);
      await t.tap(find.text(button));
      await moment();
      await t.tap(find.bySemanticsLabel('Back'));
      await moment();
    }

    await leaveWhile('Check key and use');
    secrets.broken = true;
    await settle(t);
    await t.pump(const Duration(milliseconds: 200));
    await settle(t);
    expect(router.state.uri.path, '/engine');
    expect(
      find.textContaining('this phone could not save your setup'),
      findsOneWidget,
    );
    secrets.broken = false;
    await t.tap(find.text('Open'));
    await settle(t);
    await leaveWhile('Check key and use');
    await t.pump(const Duration(milliseconds: 600));
    await settle(t);
    expect(router.state.uri.path, '/engine');
    expect(inUse(), 'sarvam');
    expect(find.text('Sarvam AI is ready'), findsOneWidget);

    // The same when a key is removed, and it still has its undo.
    router.push('/ai/sarvam').ignore();
    await t.pump(const Duration(seconds: 1));
    await settle(t);
    await see(t, find.text('Remove key and consent'));
    await leaveWhile('Remove key and consent');
    await t.pump(const Duration(milliseconds: 600));
    await settle(t);
    expect(router.state.uri.path, '/engine');
    expect(secrets.values, isEmpty);
    await t.tap(find.text('Undo'));
    await t.pump(const Duration(milliseconds: 600));
    await settle(t);
    expect(secrets.values[apiKeyName('sarvam')], 'my-key');
    expect(inUse(), 'sarvam');

    // The saved key can come after the page is gone.
    secrets.wait = Duration.zero;
    router.push('/ai/sarvam').ignore();
    await settle(t);
    secrets.wait = const Duration(seconds: 2);
    await t.tap(find.text('Check and save'));
    await moment();
    await t.tap(find.bySemanticsLabel('Back'));
    await t.pump(const Duration(seconds: 1));
    await settle(t);
    await t.pump(const Duration(seconds: 2));
    await settle(t);
    expect(t.takeException(), isNull);
    expect(router.state.uri.path, '/engine');
    expect(find.text('Sarvam AI is ready'), findsNothing);
    await stop(t);
  });

  testWidgets('a phone that cannot store or remove a key says so', (t) async {
    final http = FakeAi({
      'v2/models': [
        {'data': <Object>[]},
      ],
    });
    await start(t, http: http);
    final router = await agree(t, 'sarvam', 'Sarvam AI');
    await t.enterText(find.widgetWithText(TextField, 'API key'), 'my-key');
    await settle(t);
    secrets.broken = true;
    await t.tap(find.text('Check key and use'));
    await settle(t);
    expect(
      find.textContaining('this phone could not save your setup'),
      findsOneWidget,
    );
    expect(find.textContaining('Exception'), findsNothing);
    await t.tap(find.text('Check key and use'));
    await settle(t);
    expect(find.textContaining('Tried 2 times.'), findsOneWidget);
    secrets.broken = false;
    await t.tap(find.text('Check key and use'));
    await settle(t);
    expect(secrets.values, hasLength(1));

    router.push('/engine').ignore();
    router.push('/ai/sarvam').ignore();
    await settle(t);
    await t.pump(const Duration(seconds: 5));
    await settle(t);
    final remove = find.text('Remove key and consent');
    await see(t, remove);
    secrets.broken = true;
    await t.tap(remove);
    await settle(t);
    expect(find.text('The key was not removed.').hitTestable(), findsOneWidget);
    expect(secrets.values, hasLength(1));
    final again = find.text('Try again');
    await t.tap(again);
    await settle(t);
    expect(
      find.text('Tried 2 times. The key was not removed.'),
      findsOneWidget,
    );

    // Two quick taps remove once and close one page.
    secrets
      ..broken = false
      ..wait = const Duration(milliseconds: 200);
    await t.tap(again);
    await t.pump(const Duration(milliseconds: 100));
    await t.tap(again, warnIfMissed: false);
    await settle(t);
    await t.pump(const Duration(seconds: 1));
    await settle(t);
    expect(secrets.values, isEmpty);
    expect(find.text('This phone only'), findsOneWidget);

    // An undo that fails is not silent either.
    secrets.broken = true;
    await t.tap(find.text('Undo'));
    await t.pump(const Duration(milliseconds: 300));
    await settle(t);
    expect(find.text('Not restored. Set it up again.'), findsOneWidget);
    await stop(t);
  });

  testWidgets('AI settings that do not open can be tried again', (t) async {
    await start(t);
    secrets.broken = true;
    final router = GoRouter.of(t.element(find.byType(Scaffold).last));
    for (final page in ['/engine', '/ai/sarvam']) {
      router.push(page).ignore();
      await settle(t);
      expect(find.text('Your AI settings did not open.'), findsOneWidget);
    }
    await t.tap(find.text('Try again'));
    await settle(t);
    expect(
      find.text('Tried 2 times. Your AI settings did not open.'),
      findsOneWidget,
    );
    secrets.broken = false;
    await t.tap(find.text('Try again'));
    await settle(t);
    expect(find.text('Check key and use'), findsOneWidget);
    await t.tap(find.bySemanticsLabel('Back'));
    await settle(t);
    expect(find.text('This phone only'), findsOneWidget);
    await stop(t);
  });

  testWidgets('the first page is clear on a phone held sideways', (t) async {
    await start(t, settings: const AppSettings(), size: const Size(740, 360));
    final title = t.getRect(find.text('Say it.\nSnap it.'));
    final button = t.getRect(find.text('Start my diary'));
    expect(title.bottom, lessThan(button.top));
    await see(t, find.text('AI for photos and speech'));
    await stop(t);
  });

  testWidgets('add several foods from search without leaving it', (t) async {
    await start(t);
    await t.tap(find.bySemanticsLabel('Log a meal'));
    await settle(t);
    await t.tap(find.text('Search'));
    await settle(t);
    await t.enterText(find.byType(TextField), 'idli');
    await settle(t);
    await t.tap(find.bySemanticsLabel(RegExp('^Add .*[Ii]dli')).first);
    await settle(t);
    expect(find.text('1 food'), findsOneWidget);
    // Ready for the next word.
    final field = t.widget<TextField>(find.byType(TextField));
    expect(field.focusNode!.hasFocus, isTrue);
    expect(field.controller!.selection.textInside('idli'), 'idli');
    await t.enterText(find.byType(TextField), 'sambar');
    await settle(t);
    await t.tap(find.bySemanticsLabel(RegExp('^Add .*[Ss]ambar')).first);
    await settle(t);
    expect(find.text('2 foods'), findsOneWidget);
    await t.tap(find.textContaining('Add to '));
    await settle(t);
    expect(find.text('2 foods added'), findsOneWidget);
    expect(await finish(t, db.select(db.mealEntries).get()), hasLength(2));

    // One tap adds the same food again.
    await t.tap(find.bySemanticsLabel('Log a meal'));
    await settle(t);
    expect(find.text('Add again'), findsOneWidget);
    await t.tap(find.textContaining('dli').last);
    await settle(t);
    expect(await finish(t, db.select(db.meals).get()), hasLength(2));
    await stop(t);
  });

  testWidgets('chosen foods can be seen, and taken out with undo', (t) async {
    await start(t);
    GoRouter.of(t.element(find.byType(Scaffold).last)).push('/search');
    await settle(t);
    await t.enterText(find.byType(TextField), 'idli');
    await settle(t);
    await t.tap(find.bySemanticsLabel(RegExp('^Add .*[Ii]dli')).first);
    await settle(t);
    await t.enterText(find.byType(TextField), 'sambar');
    await settle(t);
    // A busy computer may need longer for the new results.
    for (var i = 0; i < 50 && find.text('Idli').evaluate().isNotEmpty; i++) {
      await settle(t);
    }
    expect(find.text('Idli'), findsNothing);
    // A tap on the count shows what was chosen, back closes it again.
    await t.tap(find.text('1 food'));
    await settle(t);
    expect(find.text('Idli'), findsOneWidget);
    await t.tap(find.bySemanticsLabel('Back'));
    await settle(t);
    expect(find.text('Idli'), findsNothing);
    expect(find.text('1 food'), findsOneWidget);

    // The list closes with its last food.
    await t.tap(find.text('1 food'));
    await settle(t);
    await t.tap(find.bySemanticsLabel(RegExp('^Take out .*[Ii]dli')));
    await settle(t);
    expect(find.text('Chosen foods'), findsNothing);
    expect(find.text('1 food'), findsNothing);
    expect(find.text('1 food taken out'), findsOneWidget);
    await t.tap(find.text('Undo'));
    await settle(t);
    expect(find.text('1 food'), findsOneWidget);
    await stop(t);
  });

  testWidgets('leaving a search with chosen foods can be undone', (t) async {
    await start(t);
    await t.tap(find.bySemanticsLabel('Log a meal'));
    await settle(t);
    await t.tap(find.text('Search'));
    await settle(t);
    Future<void> add(String food) async {
      await t.enterText(find.byType(TextField), food);
      await settle(t);
      await t.tap(find.bySemanticsLabel(RegExp('^Add .*$food')).first);
      await settle(t);
    }

    await add('dli');
    await add('ambar');
    // Twice, as the page that comes back can be left as well.
    for (var i = 0; i < 2; i++) {
      await t.tap(find.bySemanticsLabel('Back'));
      await settle(t);
      expect(find.byType(SearchScreen), findsNothing);
      expect(find.text('Meal not saved'), findsOneWidget);
      await t.tap(find.text('Undo'));
      await settle(t);
      expect(find.text('2 foods'), findsOneWidget);
      expect(find.text('ambar'), findsOneWidget);
    }
    await t.tap(find.textContaining('Add to '));
    await settle(t);
    expect(find.text('2 foods added'), findsOneWidget);
    expect(await finish(t, db.select(db.mealEntries).get()), hasLength(2));
    await t.tap(find.text('Undo'));
    await settle(t);
    expect(await finish(t, db.select(db.meals).get()), isEmpty);

    // Another page that asked for foods still gets them.
    final late = <DraftItem>[];
    GoRouter.of(t.element(find.byType(Scaffold).last))
        .push('/search', extra: SearchSeed(onLate: late.addAll));
    await settle(t);
    await add('dli');
    await t.tap(find.bySemanticsLabel('Back'));
    await settle(t);
    expect(find.text('1 food not added'), findsOneWidget);
    await t.tap(find.text('Undo'));
    await settle(t);
    await t.tap(find.textContaining('Add to '));
    await settle(t);
    expect(late, hasLength(1));
    expect(await finish(t, db.select(db.meals).get()), isEmpty);
    await stop(t);
  });

  testWidgets('foods that do not load can be tried again', (t) async {
    await start(t);
    Future<void> rename(String from, String to) =>
        finish(t, db.customStatement('ALTER TABLE $from RENAME TO $to'));
    await rename('meal_entries', 'away');
    GoRouter.of(t.element(find.byType(Scaffold).last)).push('/search');
    await settle(t);
    final again = find.text('Try again');
    final shortcuts = find.textContaining('recent foods did not load');
    expect(shortcuts, findsOneWidget);
    expect(find.text('Any food, any language'), findsNothing);
    expect(find.textContaining('Tried'), findsNothing);
    await t.tap(again);
    await settle(t);
    expect(find.textContaining('Tried 2 times. Your fav'), findsOneWidget);

    // Another word is a new try, not one more of the same.
    await t.enterText(find.byType(TextField), 'idli');
    await settle(t);
    expect(find.text('Search did not work.'), findsOneWidget);
    await t.tap(again);
    await settle(t);
    await t.tap(again);
    await settle(t);
    expect(find.text('Tried 3 times. Search did not work.'), findsOneWidget);
    await rename('away', 'meal_entries');
    await t.tap(again);
    await settle(t);
    expect(find.text('Idli'), findsOneWidget);

    // After an answer the count starts again.
    await rename('meal_entries', 'away');
    final app = ProviderScope.containerOf(t.element(find.byType(SearchScreen)));
    app.read(ownFoodsChangedProvider.notifier).tell('');
    await settle(t);
    expect(find.text('Search did not work.'), findsOneWidget);
    await rename('away', 'meal_entries');
    await stop(t);
  });

  testWidgets('food names, measures and problems are never cut', (t) async {
    await start(t, size: const Size(320, 640), textScale: 1.6);
    const name =
        'Cowpeas (blackeyes), immature seeds, cooked, boiled, '
        'drained, without salt';
    await finish(
      t,
      FoodRepository(db, pack).saveCustom(
        name: name,
        per100g: const Nutrients(kcal: 94, protein: 3, carbs: 20, fat: 0),
        servings: const [],
      ),
    );
    final router = GoRouter.of(t.element(find.byType(Scaffold).last));
    router.push('/search');
    await settle(t);
    await t.enterText(find.byType(TextField), 'cowpeas');
    await settle(t);
    final title = t.renderObject<RenderParagraph>(
      find.descendant(of: find.text(name), matching: find.byType(RichText)),
    );
    expect(title.didExceedMaxLines, isFalse);

    router.push('/food/new?name=kurma');
    await settle(t);
    await t.tap(find.text('Save food'));
    await settle(t);
    double size(String text) => t
        .renderObject<RenderParagraph>(
          find.descendant(of: find.text(text), matching: find.byType(RichText)),
        )
        .textScaler
        .scale(10);
    expect(size('Enter the kcal.'), 16);
    await t.tap(find.text('1 serving'));
    await settle(t);
    // The number stays in view above the keyboard while a measure is chosen.
    t.view.viewInsets = const FakeViewPadding(bottom: 280);
    addTearDown(t.view.resetViewInsets);
    await t.showKeyboard(find.byType(TextField).at(1));
    await settle(t);
    await t.ensureVisible(find.text('1 serving'));
    await settle(t);
    await t.tap(find.text('Katori'));
    await settle(t);
    expect(
      t.getRect(find.byType(TextField).at(1)).bottom,
      lessThanOrEqualTo(t.getRect(find.byType(BottomAction)).top),
    );
    for (final chip in find.byType(ChoiceChip).evaluate()) {
      final box = t.getRect(find.byWidget(chip.widget));
      expect(box.left, greaterThanOrEqualTo(18));
      expect(box.right, lessThanOrEqualTo(302));
    }
    await stop(t);
  });

  testWidgets('make a food from a search, edit it, delete it and undo', (
    t,
  ) async {
    await start(t);
    await t.tap(find.bySemanticsLabel('Log a meal'));
    await settle(t);
    await t.tap(find.text('Search'));
    await settle(t);
    await t.enterText(find.byType(TextField), 'zzkurma');
    await settle(t);
    await t.tap(find.text('Add your own food'));
    await settle(t);
    expect(find.text('Zzkurma'), findsOneWidget);
    // Only the kcal is missing, and the field is ready for it.
    await t.tap(find.text('Save food'));
    await settle(t);
    expect(find.text('Enter the kcal.'), findsOneWidget);
    t.testTextInput.enterText('1800');
    await settle(t);
    expect(find.textContaining('at most 900 kcal'), findsOneWidget);
    await t.tap(find.text('Save food'));
    await settle(t);
    expect(await finish(t, db.select(db.customFoods).get()), isEmpty);

    // Without a weight, one katori has its usual 150 g.
    await t.enterText(find.byType(TextField).at(1), '180');
    await settle(t);
    await t.tap(find.text('1 serving'));
    await settle(t);
    await t.tap(find.text('Katori'));
    await settle(t);
    await t.tap(find.text('Save food'));
    await settle(t);
    final made = (await finish(t, db.select(db.customFoods).get())).single;
    expect(made.kcal, closeTo(120, 0.01));
    expect(made.servingsJson, contains('"grams":150'));
    await t.tap(find.textContaining('Add to '));
    await settle(t);
    expect(find.text('Zzkurma added'), findsOneWidget);

    GoRouter.of(t.element(find.byType(Scaffold).last)).push('/search');
    await settle(t);
    await t.tap(find.bySemanticsLabel('Edit Zzkurma'));
    await settle(t);
    await t.tap(find.bySemanticsLabel('Delete'));
    await settle(t);
    expect(find.text('Zzkurma'), findsNothing);
    await t.tap(find.text('Undo'));
    await settle(t);
    expect(find.text('Zzkurma'), findsOneWidget);
    await stop(t);
  });

  testWidgets('the kcal stay above the keyboard for one serving', (t) async {
    await start(t);
    t.view.viewInsets = const FakeViewPadding(bottom: 320);
    addTearDown(t.view.resetViewInsets);
    final router = GoRouter.of(t.element(find.byType(Scaffold).last));
    for (final less in [false, true]) {
      t.platformDispatcher.accessibilityFeaturesTestValue =
          FakeAccessibilityFeatures(disableAnimations: less);
      router.push('/food/new?name=kurma').ignore();
      await settle(t);
      final energy = find.byType(TextField).at(1);
      t.testTextInput.enterText('180');
      await settle(t);
      await t.tap(find.text('1 serving'));
      await settle(t);
      expect(t.widget<TextField>(energy).focusNode!.hasFocus, isTrue);
      expect(t.widget<TextField>(energy).controller!.text, '180');
      expect(
        t.getRect(energy).bottom,
        lessThanOrEqualTo(t.getRect(find.byType(BottomAction)).top),
      );
      router.pop();
      await settle(t);
    }
    await stop(t);
  });

  testWidgets('a food with only calories stays as it was given', (t) async {
    await start(t);
    Future<String> save(String name, Nutrients n) async => (await finish(
      t,
      FoodRepository(
        db,
        pack,
      ).saveCustom(name: name, per100g: n, servings: const []),
    )).id;
    final plain = await save(
      'Ammas podi',
      const Nutrients(kcal: 380, protein: 0, carbs: 0, fat: 0),
    );
    final part = await save(
      'Zzkurma',
      const Nutrients(kcal: 200, protein: 9, carbs: 0, fat: 0),
    );
    final router = GoRouter.of(t.element(find.byType(Scaffold).last));
    for (final id in [plain, part]) {
      router.push('/food/${Uri.encodeComponent(id)}/edit').ignore();
      await settle(t);
      expect(find.text('Edit food'), findsOneWidget);
      expect(find.textContaining('These add up to'), findsNothing);
      router.pop();
      await settle(t);
    }
    // Three zeros that were typed are no reason to offer 0 kcal.
    router.push('/food/${Uri.encodeComponent(plain)}/edit').ignore();
    await settle(t);
    await t.tap(find.text('Protein, carbs and fat'));
    await settle(t);
    for (final i in [2, 3, 4]) {
      expect(
        t.widget<TextField>(find.byType(TextField).at(i)).controller!.text,
        isEmpty,
      );
      await t.enterText(find.byType(TextField).at(i), '0');
    }
    await settle(t);
    expect(find.textContaining('These add up to'), findsNothing);
    await t.tap(find.text('Save food'));
    await settle(t);
    final foods = await finish(t, db.select(db.customFoods).get());
    expect(foods.firstWhere((f) => f.id == plain).kcal, 380);

    // The amount does not claim nutrients that nobody gave.
    router.push('/search').ignore();
    await settle(t);
    await t.enterText(find.byType(TextField), 'ammas podi');
    await settle(t);
    await t.tap(find.text('Ammas podi'));
    await settle(t);
    expect(find.text('380 kcal'), findsOneWidget);
    expect(find.text('Protein'), findsNothing);
    await t.tapAt(const Offset(180, 20));
    await settle(t);
    await t.enterText(find.byType(TextField), 'zzkurma');
    await settle(t);
    await t.tap(find.text('Zzkurma'));
    await settle(t);
    expect(find.text('Protein'), findsOneWidget);
    await stop(t);
  });

  testWidgets('a dish stands once in the search', (t) async {
    // Four dishes have the same name in both sources of the real foods.
    await start(
      t,
      foods: () => PackDatabase.open(File('assets/food/core.sqlite')),
    );
    GoRouter.of(t.element(find.byType(Scaffold).last)).push('/search').ignore();
    await settle(t);
    for (final (query, id) in [
      ('idli', 'recipe:idli'),
      ('palak paneer', 'recipe:palak_paneer'),
      ('chicken curry', 'recipe:chicken_curry'),
    ]) {
      final all = await finish(t, FoodRepository(db, pack).search(query));
      final same = all.where((m) => m.food.name.toLowerCase() == query);
      expect(same, hasLength(1));
      await t.enterText(find.byType(TextField), query);
      // The other foods stay, and the count agrees with the list.
      final count = find.bySemanticsLabel(
        RegExp('^${all.length} foods? for “$query”'),
      );
      // The real foods take longer than the few of the other tests.
      for (var i = 0; i < 100 && count.evaluate().isEmpty; i++) {
        await settle(t);
      }
      expect(count, findsOneWidget);
      final row = find.text(same.firstWhere((m) => m.food.id == id).food.name);
      expect(row, findsOneWidget);
      await t.tap(row);
      await settle(t);
      expect(find.text('USDA'), findsNothing);
      await t.tapAt(const Offset(180, 20));
      await settle(t);
    }
    await stop(t);
  });

  testWidgets('a comma can mean thousands, and a weight is never guessed', (
    t,
  ) async {
    await start(t);
    GoRouter.of(t.element(find.byType(Scaffold).last))
        .push('/food/new?name=thali');
    await settle(t);
    await t.tap(find.text('1 serving'));
    await settle(t);
    await t.enterText(find.byType(TextField).at(1), '1,200');
    await t.enterText(find.byType(TextField).at(2), '0');
    await t.tap(find.text('Save food'));
    await settle(t);
    expect(find.text('Enter a weight above 0 g.'), findsOneWidget);
    await t.enterText(find.byType(TextField).at(2), '1.2.3');
    await settle(t);
    expect(find.text('Enter a number.'), findsOneWidget);
    await t.tap(find.text('Save food'));
    await settle(t);
    expect(await finish(t, db.select(db.customFoods).get()), isEmpty);

    // The wrong field opens when its part of the form is closed.
    await t.enterText(find.byType(TextField).at(2), '480');
    await t.ensureVisible(find.text('Protein, carbs and fat'));
    await settle(t);
    await t.tap(find.text('Protein, carbs and fat'));
    await settle(t);
    await t.enterText(find.byType(TextField).at(3), '71,4');
    await t.enterText(find.byType(TextField).at(4), '1.2.3');
    await t.ensureVisible(find.text('Protein, carbs and fat'));
    await t.tap(find.text('Protein, carbs and fat'));
    await settle(t);
    await t.tap(find.text('Save food'));
    await settle(t);
    final wrong = t.widget<TextField>(find.byType(TextField).at(4));
    expect(wrong.controller!.text, '1.2.3');
    expect(wrong.focusNode!.hasFocus, isTrue);
    await t.enterText(find.byType(TextField).at(4), '');
    await t.tap(find.text('Save food'));
    await settle(t);
    final made = (await finish(t, db.select(db.customFoods).get())).single;
    expect(made.kcal, closeTo(250, 0.01));
    expect(made.protein, closeTo(71.4 / 4.8, 0.01));
    await stop(t);
  });

  testWidgets('leaving a food form can be undone, for a new and an old food', (
    t,
  ) async {
    await start(t);
    GoRouter.of(t.element(find.byType(Scaffold).last)).push('/search');
    await settle(t);
    await t.enterText(find.byType(TextField), 'zzkurma');
    await settle(t);
    await t.tap(find.text('Add your own food'));
    await settle(t);
    await t.enterText(find.byType(TextField).at(1), '180');
    await t.tap(find.text('1 serving'));
    await settle(t);
    await t.tap(find.text('Katori'));
    await settle(t);
    await t.tap(find.bySemanticsLabel('Back'));
    await settle(t);
    expect(find.text('Food not saved'), findsOneWidget);
    await t.tap(find.text('Undo'));
    await settle(t);
    expect(find.text('Zzkurma'), findsOneWidget);
    expect(find.text('1 katori weighs'), findsOneWidget);
    await t.tap(find.text('Save food'));
    await settle(t);
    final made = (await finish(t, db.select(db.customFoods).get())).single;
    expect(made.kcal, closeTo(120, 0.01));
    // The search goes on as if the form was never left.
    expect(find.textContaining('Add to '), findsOneWidget);
    await t.tapAt(const Offset(180, 20));
    await settle(t);

    await t.tap(find.bySemanticsLabel('Add Zzkurma'));
    await settle(t);
    await t.tap(find.bySemanticsLabel('Edit Zzkurma'));
    await settle(t);
    await t.enterText(find.byType(TextField).at(1), '360');
    await t.tap(find.bySemanticsLabel('Back'));
    await settle(t);
    expect(find.text('Changes not saved'), findsOneWidget);
    expect(find.text('180 kcal'), findsOneWidget);
    await t.tap(find.text('Undo'));
    await settle(t);
    expect(find.text('Edit food'), findsOneWidget);
    await t.tap(find.text('Save food'));
    await settle(t);
    final edited = (await finish(t, db.select(db.customFoods).get())).single;
    expect(edited.id, made.id);
    expect(edited.kcal, closeTo(240, 0.01));
    // The chosen food changed with it.
    expect(find.text('360 kcal'), findsOneWidget);
    await stop(t);
  });

  testWidgets('a deleted food leaves the chosen foods until undo', (t) async {
    await start(t);
    await finish(
      t,
      FoodRepository(db, pack).saveCustom(
        name: 'Zzkurma',
        per100g: const Nutrients(kcal: 120, protein: 6, carbs: 14, fat: 4),
        servings: const [Serving(PortionUnit.katori, 150)],
      ),
    );
    GoRouter.of(t.element(find.byType(Scaffold).last)).push('/search');
    await settle(t);
    Future<void> add(String q, String label) async {
      await t.enterText(find.byType(TextField), q);
      await settle(t);
      await t.tap(find.bySemanticsLabel(RegExp(label)).first);
      await settle(t);
    }

    await add('zzkurma', '^Add Zzkurma');
    await t.tap(find.text('1 food'));
    await settle(t);
    Future<void> delete() async {
      await t.tap(find.bySemanticsLabel('Edit Zzkurma'));
      await settle(t);
      await t.tap(find.bySemanticsLabel('Delete'));
      await settle(t);
    }

    await delete();
    expect(find.text('Chosen foods'), findsNothing);
    expect(find.text('1 food'), findsNothing);
    await t.tap(find.text('Undo'));
    await settle(t);
    expect(find.text('1 food'), findsOneWidget);
    expect(find.text('180 kcal'), findsOneWidget);

    await add('idli', '^Add .*[Ii]dli');
    await t.tap(find.text('2 foods'));
    await settle(t);
    await delete();
    expect(find.text('Chosen foods'), findsOneWidget);
    expect(find.text('Zzkurma'), findsNothing);
    expect(find.text('1 food'), findsOneWidget);
    await t.tap(find.text('Undo'));
    await settle(t);
    expect(find.text('Zzkurma'), findsOneWidget);
    expect(find.text('2 foods'), findsOneWidget);
    await stop(t);
  });

  testWidgets('a screen reader hears what a search found', (t) async {
    final semantics = t.ensureSemantics();
    await start(t);
    GoRouter.of(t.element(find.byType(Scaffold).last)).push('/search');
    await settle(t);
    Future<void> hears(String query, Pattern label) async {
      await t.enterText(find.byType(TextField), query);
      await settle(t);
      expect(
        t.getSemantics(find.bySemanticsLabel(label)),
        isSemantics(isLiveRegion: true),
      );
    }

    await hears('idli', RegExp('^[0-9]+ foods? for “idli”'));
    await hears('zzz', 'No match for “zzz”');
    semantics.dispose();
    await stop(t);
  });

  testWidgets('swipe a meal away and undo', (t) async {
    await start(t);
    await t.tap(find.bySemanticsLabel('Log a meal'));
    await settle(t);
    await t.tap(find.text('Search'));
    await settle(t);
    await t.enterText(find.byType(TextField), 'idli');
    await settle(t);
    await t.tap(find.bySemanticsLabel(RegExp('^Add .*[Ii]dli')).first);
    await settle(t);
    await t.tap(find.textContaining('Add to '));
    await settle(t);
    // The meal is folded into its row, under the message. A tap opens it.
    await t.pump(const Duration(seconds: 6));
    await settle(t);
    await see(t, find.text('Idli'));
    await t.ensureVisible(find.text('Idli'));
    await settle(t);
    await t.tap(find.text('Idli'));
    await settle(t);
    final row = find.byWidgetPredicate(
      (w) => w is Dismissible && w.direction == DismissDirection.endToStart,
    );
    await t.ensureVisible(row);
    await settle(t);
    await t.fling(row, const Offset(-300, 0), 1500);
    await settle(t);
    expect(find.text('Meal deleted'), findsOneWidget);
    expect(await finish(t, db.select(db.meals).get()), isEmpty);
    await t.tap(find.text('Undo'));
    await settle(t);
    expect(await finish(t, db.select(db.meals).get()), hasLength(1));
    expect(row, findsOneWidget);
    await stop(t);
  });

  testWidgets('a message goes with its page, and waits for a screen reader', (
    t,
  ) async {
    await start(t);
    Future<void> say() async {
      showMessage(
        t.element(find.byType(NavBar)),
        'Meal deleted',
        action: MessageAction(label: 'Undo', onPressed: () {}),
      );
      await settle(t);
      expect(find.text('Meal deleted'), findsOneWidget);
    }

    final said = find.text('Meal deleted');
    await say();
    await t.pump(const Duration(seconds: 8));
    await settle(t);
    expect(said, findsNothing);

    // Another page or tab takes it away.
    final router = GoRouter.of(t.element(find.byType(NavBar)));
    await say();
    router.push('/goal');
    await settle(t);
    expect(said, findsNothing);
    router.pop();
    await settle(t);
    await say();
    await t.tap(find.text('Trends'));
    await settle(t);
    expect(said, findsNothing);

    // One that comes with the way back is about the page that follows.
    router.push('/goal');
    await settle(t);
    showMessage(t.element(find.byType(AppPage)), 'Meal deleted');
    router.pop();
    await settle(t);
    expect(said, findsOneWidget);

    t.platformDispatcher.accessibilityFeaturesTestValue =
        const FakeAccessibilityFeatures(accessibleNavigation: true);
    await settle(t);
    await say();
    await t.pump(const Duration(minutes: 1));
    await settle(t);
    expect(said, findsOneWidget);
    await stop(t);
  });

  testWidgets('the app moves to the new day by itself', (t) async {
    var now = DateTime(2026, 12, 25, 23, 59);
    final app = ProviderContainer(
      overrides: [clockProvider.overrideWithValue(() => now)],
    );
    DateTime day() => app.read(selectedDayProvider);
    expect(day(), DateTime(2026, 12, 25));

    // At midnight, with the app open.
    now = DateTime(2026, 12, 26);
    await t.pump(const Duration(minutes: 1));
    expect(app.read(todayProvider), DateTime(2026, 12, 26));
    expect(day(), DateTime(2026, 12, 26));

    // An older day that was opened stays open.
    app.read(selectedDayProvider.notifier).set(DateTime(2026, 12, 20));
    now = DateTime(2026, 12, 27, 8);
    t.binding
      ..handleAppLifecycleStateChanged(AppLifecycleState.inactive)
      ..handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    expect(app.read(todayProvider), DateTime(2026, 12, 27));
    expect(day(), DateTime(2026, 12, 20));
    app.read(selectedDayProvider.notifier).today();
    expect(day(), DateTime(2026, 12, 27));

    // Back in the morning.
    now = DateTime(2026, 12, 28, 8);
    t.binding
      ..handleAppLifecycleStateChanged(AppLifecycleState.inactive)
      ..handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    expect(day(), DateTime(2026, 12, 28));
    app.dispose();
  });

  testWidgets('a tap on the open Diary tab goes to the top of today', (
    t,
  ) async {
    await start(t, size: const Size(360, 560));
    final page = t.element(find.byType(NavBar));
    final app = ProviderScope.containerOf(page);
    final today = app.read(todayProvider);
    app.read(selectedDayProvider.notifier).set(addDays(today, -20));
    await settle(t);
    await t.drag(find.byType(PageBody), const Offset(0, -300));
    await settle(t);
    double top() => t
        .state<ScrollableState>(
          find
              .descendant(
                of: find.byType(PageBody),
                matching: find.byType(Scrollable),
              )
              .first,
        )
        .position
        .pixels;
    expect(top(), greaterThan(0));
    await t.tap(find.text('Diary'));
    await settle(t);
    expect(top(), 0);
    expect(app.read(selectedDayProvider), today);
    await stop(t);
  });

  testWidgets('a counting number keeps the rows below in place', (t) async {
    Future<double> below(double value) async {
      await t.pumpWidget(
        MaterialApp(
          theme: appTheme,
          home: Center(
            child: SizedBox(
              width: 320,
              child: Column(
                children: [
                  Display.number(value, format: fmt),
                  const Text('below'),
                ],
              ),
            ),
          ),
        ),
      );
      return t.getTopLeft(find.text('below')).dy;
    }

    final before = await below(923);
    await below(1979);
    await t.pump(Motion.move);
    final after = t.getTopLeft(find.text('below')).dy;
    expect(after, lessThan(before));
    expect(find.text('1,979'), findsNothing);
    await t.pump(Motion.count);
    expect(find.text('1,979'), findsOneWidget);
    expect(t.getTopLeft(find.text('below')).dy, after);
  });

  testWidgets('a diary that does not open says so each time', (t) async {
    const channel = MethodChannel('plugins.flutter.io/path_provider');
    t.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      channel,
      (_) async => throw PlatformException(code: 'full'),
    );
    addTearDown(
      () => t.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        channel,
        null,
      ),
    );
    await t.pumpWidget(Bootstrap(secrets: MemorySecrets()));
    await settle(t);
    expect(find.text('Your diary did not open'), findsOneWidget);
    expect(find.textContaining('Tried'), findsNothing);
    await t.tap(find.text('Try again'));
    await settle(t);
    expect(t.takeException(), isNull);
    expect(find.textContaining('Tried 2 times.'), findsOneWidget);
    await t.pumpWidget(const SizedBox());
  });

  testWidgets('a key that comes back opens the old diary', (t) async {
    final dir = Directory.systemTemp.createTempSync('calolens');
    final paths = PathProviderPlatform.instance;
    PathProviderPlatform.instance = _Paths(dir);
    addTearDown(() {
      PathProviderPlatform.instance = paths;
      dir.deleteSync(recursive: true);
    });
    final kept = MemorySecrets();
    await t.runAsync(() async {
      final db = await openDiary(File(p.join(dir.path, 'diary.db')), kept);
      await SettingsStore(db).save(const AppSettings(onboarded: true));
      await db.close();
    });
    final key = kept.values.remove(databaseKeyName)!;
    await t.pumpWidget(Bootstrap(secrets: kept));
    await _untilShown(t, 'The key that unlocks your diary');
    kept.values[databaseKeyName] = key;
    await t.tap(find.text('Start a new diary'));
    await settle(t);
    await t.tap(find.widgetWithText(FilledButton, 'Start a new diary'));
    await _untilShown(t, 'kcal eaten today');
    expect(kept.values, {databaseKeyName: key});
    expect(dir.listSync().map((f) => p.basename(f.path)), contains('diary.db'));
    final data = ProviderScope.containerOf(
      t.element(find.byType(Scaffold).last),
    ).read(appDataProvider);
    await t.pumpWidget(const SizedBox());
    await t.pump(const Duration(seconds: 1));
    await finish(t, data.db.close());
    await finish(t, data.pack.close());
  });

  testWidgets('a long list of choices opens at the chosen one', (t) async {
    await t.pumpWidget(
      MaterialApp(
        theme: appTheme,
        home: Scaffold(
          body: ChoiceRow<int>(
            title: 'Language',
            options: [for (var i = 0; i < 40; i++) (i, 'Language $i')],
            value: 30,
            onChanged: (_) {},
          ),
        ),
      ),
    );
    await t.tap(find.byType(ChoiceRow<int>));
    await t.pumpAndSettle();
    expect(find.text('Language 30').hitTestable(), findsOneWidget);
    expect(find.text('Language 0').hitTestable(), findsNothing);
  });

  testWidgets('a food that is gone has a way back', (t) async {
    await start(t);
    for (final page in ['/food/user:gone', '/food/user:gone/edit']) {
      GoRouter.of(t.element(find.byType(NavBar))).push(page);
      await settle(t);
      expect(find.byType(NavBar), findsNothing);
      await t.tap(find.text('Go back'));
      await settle(t);
      expect(find.byType(NavBar), findsOneWidget);
    }
    await stop(t);
  });

  testWidgets('names in a control never get smaller than 13', (t) async {
    double size(String name) => t
        .renderObject<RenderParagraph>(find.text(name).last)
        .textScaler
        .scale(
          t
              .renderObject<RenderParagraph>(find.text(name).last)
              .text
              .style!
              .fontSize!,
        );
    for (final (width, scale, least) in [
      (360.0, 1.0, 13.0),
      (320.0, 1.0, 13.0),
      (320.0, 1.6, 14.0),
    ]) {
      await start(t, size: Size(width, 640), textScale: scale);
      for (final tab in ['Diary', 'Trends', 'Settings']) {
        expect(size(tab), greaterThanOrEqualTo(least), reason: '$tab $width');
      }
      await t.tap(find.bySemanticsLabel('Log a meal'));
      await settle(t);
      for (final meal in ['Breakfast', 'Lunch', 'Snack', 'Dinner']) {
        expect(size(meal), greaterThanOrEqualTo(least), reason: '$meal $width');
      }
      await stop(t);
    }
  });

  testWidgets('the calendar takes one tap, and the week follows it', (t) async {
    final semantics = t.ensureSemantics();
    await start(t, textScale: 1.6, size: const Size(320, 640));
    final day = addDays(DateTime.now(), -40);
    await addLunch(t, 40, 500);
    await t.tap(find.bySemanticsLabel('Choose a day'));
    await settle(t);
    expect(t.takeException(), isNull);
    await expectLater(t, meetsGuideline(labeledTapTargetGuideline));
    final name = DateFormat('EEEE d MMMM').format(day);
    final cell = find.bySemanticsLabel('$name, 500 kcal');
    while (cell.evaluate().isEmpty) {
      await t.tap(find.bySemanticsLabel('Previous month'));
      await settle(t);
    }
    await t.ensureVisible(cell);
    await t.tap(cell);
    await settle(t);
    expect(find.text('Choose a day'), findsNothing);
    expect(find.text(DateFormat('EEE d MMM').format(day)), findsOneWidget);
    expect(t.getSemantics(cell), isSemantics(isSelected: true, isButton: true));
    // Today is one tap away from any month.
    await t.tap(find.bySemanticsLabel('Choose a day'));
    await settle(t);
    await t.tap(find.widgetWithText(OutlinedButton, 'Today'));
    await settle(t);
    expect(find.text('kcal eaten today'), findsOneWidget);
    expect(find.bySemanticsLabel(RegExp('^Today, .*logged')), findsOneWidget);
    semantics.dispose();
    await stop(t);
  });

  testWidgets('a swipe of the week changes the day with it', (t) async {
    await start(t);
    final now = DateTime.now();
    String title(DateTime d) => DateFormat('EEE d MMM').format(d);
    await t.fling(find.byType(PageView), const Offset(300, 0), 1500);
    await settle(t);
    expect(find.text(title(addDays(now, -7))), findsOneWidget);
    await t.fling(find.byType(PageView), const Offset(300, 0), 1500);
    await settle(t);
    expect(find.text(title(addDays(now, -14))), findsOneWidget);
    for (var i = 0; i < 3; i++) {
      await t.fling(find.byType(PageView), const Offset(-300, 0), 1500);
      await settle(t);
    }
    expect(find.text('Today'), findsOneWidget);
    await stop(t);
  });

  testWidgets('a meal goes to the day that the page shows', (t) async {
    await start(t);
    await addLunch(t, 1, 500);
    await addLunch(t, 3, 500);
    final now = DateTime.now();
    ProviderScope.containerOf(t.element(find.byType(Scaffold).last))
        .read(selectedDayProvider.notifier)
        .set(addDays(now, -3));
    await settle(t);
    final name = DateFormat('EEE d MMM')
        .format(addDays(now, -3))
        .replaceAll(' ', '\u00a0');

    Future<List<String>> addAgain() async {
      final row = find.widgetWithText(RowTile, 'Idli').hitTestable();
      await t.ensureVisible(row);
      await t.tap(row);
      await settle(t);
      final meals = await finish(t, db.select(db.meals).get());
      return [
        for (final m in meals)
          if (!m.id.startsWith('lunch')) m.day,
      ];
    }

    // The first idli makes it one of the recent foods.
    await t.tap(find.bySemanticsLabel('Log a meal'));
    await settle(t);
    expect(find.text('What did you eat on $name?'), findsOneWidget);
    await t.tap(find.text('Search'));
    await settle(t);
    await t.enterText(find.byType(TextField), 'idli');
    await settle(t);
    await t.tap(find.bySemanticsLabel(RegExp('^Add .*[Ii]dli')).first);
    await settle(t);
    await t.tap(find.textContaining('Add to '));
    await settle(t);
    expect(find.text('Idli added'), findsOneWidget);

    await t.tap(find.text('Trends'));
    await settle(t);
    await t.tap(find.bySemanticsLabel('Log a meal'));
    await settle(t);
    expect(find.text('What did you eat?'), findsOneWidget);
    expect(await addAgain(), [dayKey(addDays(now, -3)), dayKey(now)]);
    expect(find.text('Idli added'), findsOneWidget);
    await stop(t);
  });

  testWidgets('a food added from Trends goes to the today of the app', (
    t,
  ) async {
    // A sheet that stood open over midnight has an older time than the app.
    final day = addDays(DateTime.now(), -1);
    await start(t, clock: () => day);
    await addFoods(t, ['avial']);
    await t.tap(find.text('Trends'));
    await settle(t);
    await openLog(t);
    await t.tap(find.widgetWithText(RowTile, 'Avial').hitTestable());
    await settle(t);
    expect(await finish(t, DiaryRepository(db).day(day)), hasLength(1));
    await stop(t);
  });

  testWidgets('the add sheet shows its foods without scrolling', (t) async {
    t.view.viewPadding = t.view.padding = const FakeViewPadding(
      top: 28,
      bottom: 24,
    );
    for (final (size, foods) in [
      (const Size(320, 640), 1),
      (const Size(360, 760), 2),
      (const Size(360, 800), 3),
      (const Size(412, 915), 2),
      (const Size(430, 980), 3),
    ]) {
      await start(t, size: size);
      await addFoods(t, ['aloo_sabzi', 'appam', 'avial', 'baingan_bharta']);
      // The longest title.
      ProviderScope.containerOf(t.element(find.byType(Scaffold).last))
          .read(selectedDayProvider.notifier)
          .set(addDays(DateTime.now(), -3));
      await settle(t);
      await openLog(t);
      final sheet = find.byType(BottomSheet);
      final rows = find.descendant(of: sheet, matching: find.byType(RowTile));
      // One of the rows starts a workout.
      expect(rows, findsNWidgets(foods + 1), reason: '$size');
      expect(
        t.getRect(rows.last).bottom,
        lessThanOrEqualTo(size.height - 24),
        reason: '$size ${t.getRect(rows.last)}',
      );
      await stop(t);
    }
  });

  testWidgets('copy all meals of the day before, with one undo', (t) async {
    await start(t);
    final diary = DiaryRepository(db), now = DateTime.now();
    await addLunch(t, 1, 500);
    final lunch = await finish(t, diary.day(addDays(now, -1)));
    await finish(t, diary.copyTo(addDays(now, -1), [...lunch, ...lunch]));
    await settle(t);
    await t.tap(find.text('Copy 3 meals from yesterday'));
    await t.tap(find.text('Copy 3 meals from yesterday'));
    await settle(t);
    expect(find.text('3 meals copied'), findsOneWidget);
    expect(await finish(t, diary.day(now)), hasLength(3));
    await t.tap(find.text('Undo'));
    await settle(t);
    expect(await finish(t, diary.day(now)), isEmpty);
    await stop(t);
  });

  testWidgets('change the amount of a logged food, with undo', (t) async {
    await start(t);
    await addLunch(t, 0, 500);
    await settle(t);
    await see(t, find.text('Lunch'));
    await t.tap(find.text('Lunch'));
    await settle(t);
    await see(t, find.text('Edit meal'));
    await t.tap(find.text('Lunch of day 0').last);
    await settle(t);
    await t.tap(find.bySemanticsLabel(RegExp('^More ')));
    await settle(t);
    await t.tap(find.text('Save'));
    await settle(t);
    expect(find.text('Lunch of day 0 changed'), findsOneWidget);
    Future<double> kcal() async =>
        (await finish(t, db.select(db.mealEntries).get())).single.kcal;
    expect(await kcal(), 750);
    await t.tap(find.text('Undo'));
    await settle(t);
    expect(await kcal(), 500);
    await stop(t);
  });

  testWidgets('a goal also counts for the days before it', (t) async {
    await start(t);
    await addLunch(t, 3, 500);
    await finish(
      t,
      DiaryRepository(db).saveGoal(ownGoal(2000), method: 'manual'),
    );
    ProviderScope.containerOf(t.element(find.byType(Scaffold).last))
        .read(selectedDayProvider.notifier)
        .set(addDays(DateTime.now(), -3));
    await settle(t);
    expect(find.text('1,500 kcal left'), findsOneWidget);
    expect(find.text('Set a daily goal'), findsNothing);
    await open(t, '/saved/lunch-3');
    expect(find.text('1,500 kcal left'), findsOneWidget);
    expect(find.text('Goal 2,000'), findsOneWidget);
    await stop(t);
  });

  testWidgets('each day of the week is compared with its own goal', (t) async {
    final semantics = t.ensureSemantics();
    await start(t);
    final now = DateTime.now(), before = addDays(now, -1);
    await addLunch(t, 0, 1000);
    await addLunch(t, 1, 1000);
    final diary = DiaryRepository(db);
    await finish(t, diary.saveGoal(ownGoal(4000), method: 'manual'));
    await finish(
      t,
      db
          .update(db.goals)
          .write(GoalsCompanion(startDay: Value(dayKey(before)))),
    );
    await finish(t, diary.saveGoal(ownGoal(1500), method: 'manual'));
    await settle(t);
    final date = DateFormat('EEEE d MMMM');
    final old = find.bySemanticsLabel(
      '${date.format(before)}, 1,000 of 4,000 kcal',
    );
    final today = find.bySemanticsLabel(
      'Today, ${date.format(now)}, 1,000 of 1,500 kcal',
    );
    if (now.weekday > 1) expect(old, findsOneWidget);
    expect(today, findsOneWidget);
    expect(find.text('Goal 1,500'), findsOneWidget);

    ProviderScope.containerOf(t.element(find.byType(Scaffold).last))
        .read(selectedDayProvider.notifier)
        .set(before);
    await settle(t);
    expect(old, findsOneWidget);
    if (now.weekday > 1) expect(today, findsOneWidget);
    expect(find.text('Goal 4,000'), findsOneWidget);
    semantics.dispose();
    await stop(t);
  });

  testWidgets('a day that does not load is never shown as empty', (t) async {
    final semantics = t.ensureSemantics();
    await start(t);
    await addLunch(t, 0, 500);
    Future<void> rename(String from, String to) =>
        finish(t, db.customStatement('ALTER TABLE $from RENAME TO $to'));
    await rename('meals', 'away');
    final app = ProviderScope.containerOf(
      t.element(find.byType(Scaffold).last),
    );
    app.read(selectedDayProvider.notifier).set(addDays(DateTime.now(), -14));
    await settle(t);
    final again = find.widgetWithText(FilledButton, 'Try again');
    expect(find.textContaining('did not load'), findsOneWidget);
    expect(find.text('kcal eaten'), findsNothing);
    expect(find.text('Set a daily goal'), findsNothing);
    expect(find.text('Breakfast'), findsNothing);
    expect(find.bySemanticsLabel(RegExp('nothing logged')), findsNothing);
    await t.tap(again);
    await settle(t);
    expect(again, findsOneWidget);
    app.read(selectedDayProvider.notifier).today();
    await settle(t);
    await t.tap(again);
    await settle(t);
    expect(find.textContaining('Tried 2 times.'), findsOneWidget);
    app.read(selectedDayProvider.notifier).set(addDays(DateTime.now(), -14));
    await settle(t);

    await rename('away', 'meals');
    await t.tap(again);
    await settle(t);
    expect(again, findsNothing);
    expect(find.text('kcal eaten'), findsOneWidget);
    app.read(selectedDayProvider.notifier).today();
    await settle(t);
    expect(find.text('500'), findsOneWidget);
    semantics.dispose();
    await stop(t);
  });

  test('a comma is a decimal point, or groups thousands where they fit', () {
    expect(readNumber('71,4'), 71.4);
    expect(readNumber('1,200'), 1.2);
    expect(readNumber('1,200', thousands: true), 1200);
    expect(readNumber('12,5', thousands: true), 12.5);
    expect(readNumber('5.'), 5);
    expect(readNumber(''), isNull);
    expect(readNumber('1.2.3'), isNull);
  });

  test('amount steps', () {
    double up(double q, PortionUnit u) => stepAmount(q, u, up: true);
    double down(double q, PortionUnit u) => stepAmount(q, u, up: false);
    expect(up(1, PortionUnit.katori), 1.5);
    expect(up(1.25, PortionUnit.katori), 1.5);
    expect(up(0.25, PortionUnit.katori), 0.5);
    expect(down(1, PortionUnit.katori), 0.5);
    expect(down(0.5, PortionUnit.katori), 0.25);
    expect(down(0.25, PortionUnit.katori), 0.25);
    expect(up(100, PortionUnit.gram), 110);
    expect(up(104, PortionUnit.gram), 110);
    expect(down(104, PortionUnit.gram), 100);
    expect(down(100, PortionUnit.gram), 90);
    // Oil and spices: a gram at a time, and never more on the way down.
    expect(down(10, PortionUnit.gram), 9);
    expect(down(12, PortionUnit.gram), 10);
    expect(down(8, PortionUnit.gram), 7);
    expect(down(5, PortionUnit.ml), 4);
    expect(down(1, PortionUnit.gram), 1);
    expect(down(0.5, PortionUnit.gram), 0.5);
    expect(up(5, PortionUnit.gram), 6);
    expect(up(9, PortionUnit.gram), 10);
    expect(up(10, PortionUnit.gram), 20);
    expect(down(0.1, PortionUnit.katori), 0.1);
    expect(up(0.1, PortionUnit.katori), 0.25);
  });

  test('answers to an amount question', () {
    expect(amountsAround(1, PortionUnit.katori), [0.5, 1, 1.5, 2, 3]);
    expect(amountsAround(0.25, PortionUnit.katori), [0.25, 0.5, 1, 1.5, 2]);
    expect(amountsAround(5, PortionUnit.piece), [3, 4, 5, 6, 7]);
    expect(amountsAround(125, PortionUnit.gram), [60, 125, 190, 250, 380]);
    expect(amountsAround(1, PortionUnit.gram), [1, 2, 3]);
  });

  testWidgets('hide-numbers mode shows no calories', (t) async {
    await start(
      t,
      settings: const AppSettings(onboarded: true, hideNumbers: true),
    );
    expect(find.textContaining('kcal'), findsNothing);
    // The meals are a group of their own below the number.
    expect(
      t.getTopLeft(find.byType(RowTile).first).dy -
          t.getBottomLeft(find.byType(Display)).dy,
      greaterThanOrEqualTo(Gap.x42),
    );
    await t.tap(find.text('Trends'));
    await settle(t);
    expect(find.textContaining('kcal'), findsNothing);

    // With meals it counts days and meals instead.
    await addLunch(t, 1, 1800);
    await settle(t);
    expect(find.textContaining('Log on 2 more days'), findsOneWidget);
    for (final ago in [2, 3]) {
      await addLunch(t, ago, 1800);
    }
    await settle(t);
    expect(find.textContaining('kcal'), findsNothing);
    expect(find.text('days with a meal logged'), findsOneWidget);
    expect(find.text('Logged 3 days in a row'), findsOneWidget);
    await see(t, find.text('1 meal a\u00a0day'));
    await t.drag(find.byType(ListView).hitTestable(), const Offset(0, -300));
    await settle(t);
    await t.tapAt(t.getCenter(find.byType(DayBars)));
    await settle(t);
    expect(find.text('1 meal'), findsOneWidget);
    expect(find.textContaining('kcal'), findsNothing);
    await stop(t);
  });

  testWidgets('hidden numbers stay hidden in a saved summary', (t) async {
    await start(
      t,
      settings: const AppSettings(onboarded: true, hideNumbers: true),
    );
    await addLunch(t, 0, 500);
    await summarise(t, 'It gave you ५०० kcal.');
    await settle(t);
    await t.tap(find.text('Lunch'));
    await settle(t);
    expect(find.text('Edit meal'), findsOneWidget);
    expect(find.textContaining('kcal'), findsNothing);
    await summarise(t, 'Mostly carbs.');
    await settle(t);
    expect(find.text('Mostly carbs.'), findsOneWidget);
    await stop(t);
  });

  testWidgets('a weight is not cut off on the smallest phone', (t) async {
    final now = DateTime.now();
    await start(t, size: const Size(320, 2400));
    await finish(t, DiaryRepository(db).saveWeight(addDays(now, -3), 108.5));
    await t.tap(find.text('Trends'));
    await settle(t);
    await see(t, find.text('Weight today'));
    final field = t
        .state<EditableTextState>(find.byType(EditableText))
        .renderEditable;
    expect(field.plainText, contains('108.5'));
    expect(field.maxScrollExtent, 0);
    await stop(t);
  });

  for (final hide in [false, true]) {
    testWidgets('the guides are in Trends, numbers hidden: $hide', (t) async {
      await start(
        t,
        size: const Size(360, 2400),
        settings: AppSettings(onboarded: true, hideNumbers: hide),
      );
      await t.tap(find.text('Settings'));
      await settle(t);
      expect(find.text('Guides'), findsNothing);

      // Without any meals, and with some.
      await t.tap(find.text('Trends'));
      await settle(t);
      expect(find.text('Guides'), findsOneWidget);
      await addLunch(t, 1, 1800);
      await settle(t);
      await t.tap(find.text('Guides'));
      await settle(t);
      expect(find.text('Protein from Indian food'), findsOneWidget);
      await stop(t);
    });
  }

  for (final (app, first) in [('en', 'en'), ('hi', 'hi'), ('ur', 'en')]) {
    testWidgets('the guides change their language alone: $app', (t) async {
      // What another test was still reading never arrives in this one.
      rootBundle.clear();
      final own = lookupAppLocalizations(Locale(app));
      final guides = {
        for (final c in ['en', 'hi']) c: lookupAppLocalizations(Locale(c)),
      };
      final other = first == 'en' ? 'hi' : 'en';
      // The button says which language it leads to.
      Finder to(String code) => find.byWidgetPredicate(
        (w) =>
            w is CircleButton &&
            w.label == (code == 'hi' ? 'हिन्दी' : 'English'),
      );
      await start(
        t,
        size: const Size(320, 2400),
        settings: AppSettings(onboarded: true, appLanguage: app),
      );
      GoRouter.of(t.element(find.byType(Scaffold).last)).push('/guides');
      await settle(t);
      expect(find.text(guides[first]!.guideProtein), findsOneWidget);
      expect(find.text(own.guides), findsOneWidget);

      await t.tap(to(other));
      await settle(t);
      expect(find.text(guides[other]!.guideProtein), findsOneWidget);
      expect(find.text(own.guides), findsOneWidget);

      // A guide opens in it, has the same choice, and keeps it.
      await t.tap(find.text(guides[other]!.guideProtein));
      await settle(t);
      expect(
        Directionality.of(t.element(find.text(guides[other]!.guideStudies))),
        TextDirection.ltr,
      );
      await t.tap(to(first));
      await settle(t);
      expect(find.text(guides[first]!.guideStudies), findsOneWidget);
      expect((await SettingsStore(db).load()).guideLanguage, first);
      expect(t.takeException(), isNull);
      await stop(t);
    });
  }

  testWidgets('trends say what the days mean and open a touched day', (
    t,
  ) async {
    final semantics = t.ensureSemantics();
    await start(t, size: const Size(360, 2000));
    await t.tap(find.text('Trends'));
    await settle(t);
    expect(find.text('Meet your week'), findsOneWidget);

    for (final (ago, kcal) in [(0, 400), (1, 1900), (2, 2100), (3, 2600)]) {
      await addLunch(t, ago, kcal.toDouble());
    }
    await finish(
      t,
      DiaryRepository(db).saveGoal(ownGoal(2000), method: 'manual'),
    );
    await settle(t);
    // Today is not over, so it is not part of the average.
    expect(find.bySemanticsLabel(RegExp('2,200')), findsWidgets);
    expect(
      find.textContaining('From 3 full days. Today counts once'),
      findsOneWidget,
    );
    expect(find.text('On target 2\u00a0of\u00a03\u00a0days'), findsOneWidget);
    expect(
      find.bySemanticsLabel(
        RegExp(
          '^Bar chart of 7 days. Highest .*, 2,600 kcal, lowest .*, 1,900 kcal. 3 days have no',
        ),
      ),
      findsOneWidget,
    );
    await expectLater(t, meetsGuideline(androidTapTargetGuideline));
    await expectLater(t, meetsGuideline(labeledTapTargetGuideline));

    // The bar in the middle is three days ago.
    final bars = t.getRect(find.byType(DayBars));
    await t.tapAt(Offset(bars.left + (bars.width - 40) * 0.5, bars.center.dy));
    await settle(t);
    expect(find.text('2,600 kcal'), findsNWidgets(2));
    await t.tap(find.bySemanticsLabel(RegExp('^Open ')));
    await settle(t);
    expect(find.text('Lunch of day 3'), findsOneWidget);
    semantics.dispose();
    await stop(t);
  });

  testWidgets('days and weight that do not load can be tried again', (t) async {
    await start(t, size: const Size(360, 1800));
    Future<void> rename(String from, String to) =>
        finish(t, db.customStatement('ALTER TABLE $from RENAME TO $to'));
    await rename('meals', 'away');
    await rename('body_metrics', 'gone');
    await t.tap(find.text('Trends'));
    await settle(t);
    final again = find.widgetWithText(FilledButton, 'Try again');
    expect(find.textContaining('Your days did not load'), findsOneWidget);
    expect(find.text('Your weight did not load.'), findsOneWidget);
    expect(again, findsNWidgets(2));

    // While it tries again the problem is gone. It comes back when it fails.
    await t.tap(again.first);
    await t.pump();
    expect(again, findsOneWidget);
    await settle(t);
    expect(again, findsNWidgets(2));
    expect(
      find.textContaining('Tried 2 times. Your days did not'),
      findsOneWidget,
    );
    expect(find.text('Your weight did not load.'), findsOneWidget);

    await rename('away', 'meals');
    await rename('gone', 'body_metrics');
    await t.tap(again.last);
    await settle(t);
    await t.tap(again);
    await settle(t);
    expect(find.text('Meet your week'), findsOneWidget);
    expect(find.text('Add your weight'), findsOneWidget);
    await stop(t);
  });

  testWidgets('add a weight in two taps, delete it and undo', (t) async {
    await start(t, size: const Size(360, 1800));
    final diary = DiaryRepository(db);
    Future<List<double>> saved() async => [
      for (final r in await finish(t, db.select(db.bodyMetrics).get()))
        r.weightKg,
    ];
    final before = addDays(DateTime.now(), -40);
    await finish(t, diary.saveWeight(before, 71.2));
    await t.tap(find.text('Trends'));
    await settle(t);
    // An old weight is still the last one.
    expect(find.text('71.2 kg'), findsOneWidget);

    await t.tap(find.bySemanticsLabel('More weight'));
    await settle(t);
    await t.tap(find.text('Save'));
    await settle(t);
    expect(find.text('Weight saved'), findsOneWidget);
    expect(await saved(), [71.2, 71.3]);
    final change = find.text('Change today’s weight');
    expect(change, findsOneWidget);

    await t.tap(find.bySemanticsLabel(RegExp('^Delete the weight of Today')));
    await settle(t);
    expect(await saved(), [71.2]);
    await t.tap(find.text('Undo'));
    await settle(t);
    expect(await saved(), [71.2, 71.3]);

    // The field can be left again, by its button and by going back.
    await t.tap(change);
    await settle(t);
    await t.tap(find.bySemanticsLabel('Cancel'));
    await settle(t);
    expect(find.byType(TextField), findsNothing);
    await t.tap(change);
    await settle(t);
    await t.binding.handlePopRoute();
    await settle(t);
    expect(find.byType(TextField), findsNothing);
    expect(change, findsOneWidget);

    await t.tap(change);
    await settle(t);
    BoxBorder? line() => t
        .widgetList<DecoratedBox>(
          find.ancestor(
            of: find.byType(AmountStepper),
            matching: find.byType(DecoratedBox),
          ),
        )
        .map((b) => (b.decoration as BoxDecoration).border)
        .firstOrNull;
    expect(line(), isNull);
    await t.enterText(find.byType(TextField), '7');
    await t.pump();
    expect(line()?.top.width, 1.5);
    await t.tap(find.text('Save'));
    await settle(t);
    expect(
      find.text('Enter a weight between 25 and 400\u00a0kg.'),
      findsOneWidget,
    );
    expect(await saved(), [71.2, 71.3]);
    await t.enterText(find.byType(TextField), '70,5');
    await t.tap(find.text('Save'));
    await settle(t);
    expect(await saved(), [71.2, 70.5]);
    await stop(t);
  });

  testWidgets('every main screen fits a small phone with large text', (
    t,
  ) async {
    await start(t, textScale: 1.6, size: const Size(320, 640));
    expect(t.takeException(), isNull);
    final problems = <String>[];
    for (final path in [
      '/trends',
      '/settings',
      '/speak',
      '/photo',
      '/search',
      '/scan',
      '/goal',
      '/engine',
      '/engine/photo',
      '/engine/voice',
      '/how',
      '/ai/sarvam',
      '/ai/custom',
      '/privacy',
      '/backup',
      '/sources',
      '/sources/pictures',
      '/food/new',
      '/welcome',
    ]) {
      final context = t.element(find.byType(Scaffold).last);
      GoRouter.of(context).go(path);
      await settle(t);
      final e = t.takeException();
      if (e != null) {
        problems.add('$path: ${(e as FlutterError).toStringDeep()}');
      }
    }
    expect(problems.join('\n'), isEmpty);
    await stop(t);
  });

  testWidgets('the add sheet fits a small phone with large text', (t) async {
    final semantics = t.ensureSemantics();
    await start(t, textScale: 1.6, size: const Size(320, 640));
    await t.tap(find.bySemanticsLabel('Log a meal'));
    await settle(t);
    expect(t.takeException(), isNull);
    for (final way in ['Say or type', 'Photo', 'Search', 'Scan']) {
      expect(find.text(way), findsOneWidget);
    }
    await expectLater(t, meetsGuideline(androidTapTargetGuideline));
    await expectLater(t, meetsGuideline(labeledTapTargetGuideline));
    await t.ensureVisible(find.text('Scan'));
    await settle(t);
    await t.tap(find.text('Scan'));
    await settle(t);
    // Without a camera the number can still be typed.
    expect(find.text('Scan a packet'), findsOneWidget);
    await t.enterText(find.byType(TextField), '123');
    await settle(t);
    await t.tap(find.bySemanticsLabel('Look up'));
    await settle(t);
    expect(find.text('A food barcode has 8 to 14 digits.'), findsOneWidget);
    semantics.dispose();
    await stop(t);
  });

  testWidgets('the goal uses my numbers and never an example', (t) async {
    await start(t);
    GoRouter.of(t.element(find.byType(Scaffold).last)).push('/goal');
    await settle(t);
    Future<List<GoalRow>> goals() => finish(t, db.select(db.goals).get());

    // The numbers on the page are only an example, so saving asks for them.
    await t.tap(find.text('Save goal'));
    await settle(t);
    expect(await goals(), isEmpty);
    expect(find.text('Set yours here.'), findsNWidgets(3));

    final fields = find.byType(TextField);
    await t.enterText(fields.at(0), '30');
    await t.enterText(fields.at(1), '170');
    await t.enterText(fields.at(2), '65');
    await settle(t);
    await t.tap(find.bySemanticsLabel('More weight'));
    await settle(t);
    await t.tap(find.text('Save goal'));
    await settle(t);
    // 1489.5 kcal at rest, and some light exercise.
    expect((await goals()).single.kcal, 2050);
    final weights = await finish(t, db.select(db.bodyMetrics).get());
    expect(weights.single.weightKg, 65.5);

    // The page remembers them, and a removed goal can come back.
    await t.pump(const Duration(seconds: 5));
    await settle(t);
    GoRouter.of(t.element(find.byType(Scaffold).last)).push('/goal');
    await settle(t);
    expect(find.text('170'), findsOneWidget);
    await see(t, find.text('Remove goal'));
    await t.tap(find.text('Remove goal'));
    await settle(t);
    expect(await goals(), isEmpty);
    await t.tap(find.text('Undo'));
    await settle(t);
    expect((await goals()).single.kcal, 2050);
    await stop(t);
  });

  testWidgets('my own goal is the number I typed, or none', (t) async {
    await start(t);
    GoRouter.of(t.element(find.byType(Scaffold).last)).push('/goal');
    await settle(t);
    await t.tap(find.text('My number'));
    await settle(t);
    Future<List<GoalRow>> goals() => finish(t, db.select(db.goals).get());

    for (final low in ['900', '90']) {
      await t.enterText(find.byType(TextField), low);
      await settle(t);
      expect(find.text('You chose this number yourself.'), findsNothing);
      await t.tap(find.text('Save goal'));
      await settle(t);
      expect(await goals(), isEmpty);
      expect(find.text('Use a number from 1,200 to 8,000.'), findsOneWidget);
      expect(find.textContaining('does not set goals below'), findsNothing);
    }

    await t.enterText(find.byType(TextField), '2005');
    await settle(t);
    expect(find.text('You chose this number yourself.'), findsOneWidget);
    await t.tap(find.text('Save goal'));
    await settle(t);
    expect((await goals()).single.kcal, 2005);
    expect(find.text('Your goal is 2,005 kcal a day'), findsOneWidget);
    await t.tap(find.text('Undo'));
    await settle(t);
    expect(await goals(), isEmpty);
    await stop(t);
  });

  testWidgets('the goal steps stop at the lowest and the highest', (t) async {
    await start(t);
    GoRouter.of(t.element(find.byType(Scaffold).last)).push('/goal');
    await settle(t);
    await t.tap(find.text('My number'));
    await settle(t);
    Future<void> check(String typed, {String? less, String? more}) async {
      for (final (name, next) in [('Less', less), ('More', more)]) {
        await t.enterText(find.byType(TextField), typed);
        await settle(t);
        final button = find.bySemanticsLabel(RegExp('^$name '));
        expect(
          t.getSemantics(button),
          isSemantics(isEnabled: next != null, hasEnabledState: true),
        );
        await t.tap(button);
        await settle(t);
        final field = t.widget<TextField>(find.byType(TextField));
        expect(field.controller!.text, next ?? typed);
      }
    }

    await check('1200', more: '1250');
    await check('8000', less: '7950');
    // Less never makes a number larger, more never makes it smaller.
    await check('50', more: '1200');
    await check('9000', less: '8000');
    await stop(t);
  });

  testWidgets('leaving the goal page or saving a goal can be undone', (
    t,
  ) async {
    await start(t);
    final diary = DiaryRepository(db), now = DateTime.now();
    Future<List<BodyMetricRow>> weights() =>
        finish(t, db.select(db.bodyMetrics).get());
    Future<List<GoalRow>> goals() => finish(t, db.select(db.goals).get());
    Future<void> open() async {
      GoRouter.of(t.element(find.byType(Scaffold).last)).push('/goal');
      await settle(t);
    }

    Future<void> back() async {
      await t.tap(find.bySemanticsLabel('Back'));
      await settle(t);
    }

    await finish(t, diary.saveWeight(addDays(now, -3), 70.13));
    // Only looking says nothing.
    await open();
    await back();
    expect(find.text('Goal not saved'), findsNothing);

    await open();
    final fields = find.byType(TextField);
    await t.enterText(fields.at(0), '31');
    await t.enterText(fields.at(1), '17');
    await settle(t);
    expect(find.text('cm'), findsOneWidget);
    await back();
    expect(find.text('Goal not saved'), findsOneWidget);
    await t.tap(find.text('Undo'));
    await settle(t);
    expect(find.text('31'), findsOneWidget);
    expect(find.text('17'), findsOneWidget);
    await t.enterText(fields.at(1), '170');
    await settle(t);
    expect(find.text('cm (5 ft 7 in)'), findsOneWidget);

    // A weight that nobody touched is not a new one.
    await t.tap(find.text('Save goal'));
    await settle(t);
    expect((await weights()).single.weightKg, 70.13);
    final first = (await goals()).single.kcal;
    await t.pump(const Duration(seconds: 9));
    await settle(t);

    await open();
    await t.enterText(fields.at(2), '60');
    await settle(t);
    await t.tap(find.text('Save goal'));
    await settle(t);
    expect(find.textContaining('Weight saved: 60 kg.'), findsOneWidget);
    expect((await goals()).single.kcal, lessThan(first));
    expect(await weights(), hasLength(2));
    await t.tap(find.text('Undo'));
    await settle(t);
    expect((await goals()).single.kcal, first);
    expect((await weights()).single.weightKg, 70.13);
    await stop(t);
  });

  testWidgets('a wrong file is told where the user looks', (t) async {
    await start(t, size: const Size(320, 640), textScale: 1.6);
    _pickBackup('holiday photo.jpg', Uint8List(20));
    GoRouter.of(t.element(find.byType(Scaffold).last)).push('/backup');
    await settle(t);
    await t.tap(find.text('Restore'));
    await settle(t);
    await t.drag(find.byType(ListView).last, const Offset(0, -2000));
    await settle(t);
    await t.tap(find.text('Choose the file'));
    await settle(t);
    final problem = find.textContaining('This is not a CaloLens backup.');
    expect(problem.hitTestable(), findsOneWidget);
    // It stands in the place of the lists.
    expect(find.text('Adds'), findsNothing);
    await stop(t);
  });

  testWidgets('an open backup with photos is saved and restored', (t) async {
    await start(t);
    final app = ProviderScope.containerOf(t.element(find.byType(CaloLensApp)));
    final photos = photosIn(app.read(appDirProvider))..createSync();
    final photo = [0xff, 0xd8, 0xff, ...List.filled(400000, 7)];
    File(p.join(photos.path, 'a.jpg')).writeAsBytesSync(photo);
    await finish(
      t,
      db
          .into(db.meals)
          .insert(
            MealRow(
              id: 'a',
              loggedAt: DateTime(2026, 12, 25, 13),
              day: '2026-12-25',
              slot: 'lunch',
              photoPath: 'a.jpg',
              updatedAt: DateTime(2026, 12, 25),
            ),
          ),
    );
    _pickBackup('', Uint8List(0));
    _Picker.room = true;
    addTearDown(() => _Picker.room = false);
    void open() =>
        GoRouter.of(t.element(find.byType(Scaffold).last)).push('/backup');
    open();
    await settle(t);
    // Locked and without photos until someone changes it.
    expect(find.byType(TextField), findsNWidgets(2));
    expect(find.text('1 photo, about 0.4 MB'), findsOneWidget);
    expect(find.text('API keys'), findsOneWidget);
    await see(t, find.text('Lock with a passphrase'));
    await t.tap(find.text('Lock with a passphrase'));
    await settle(t);
    expect(find.byType(TextField), findsNothing);
    expect(find.text('Anyone who has the file can read it.'), findsOneWidget);
    await see(t, find.text('Add meal photos'));
    await t.tap(find.text('Add meal photos'));
    await settle(t);
    final settings = app.read(settingsProvider);
    expect((settings.lockBackup, settings.photosInBackup), (false, true));
    await t.tap(find.text('Save the file'));
    await t.pump();
    await _untilShown(t, 'Anyone who has it can read it');
    final (name, bytes) = _Picker.saved!;
    expect(name, matches(RegExp(r'^calolens-\d{4}-\d\d-\d\d\.zip$')));
    expect(bytes.length, greaterThan(400000));
    // Nothing is left of it in the app.
    expect(backupsIn(app.read(appDirProvider)).listSync(), isEmpty);
    await t.tap(find.text('Done'));
    await settle(t);

    // The photo is lost, and the meal is still there.
    await finish(
      t,
      DiaryRepository(db).deletePhotos(photosIn(app.read(appDirProvider))),
    );
    _pickBackup(name, bytes);
    open();
    await settle(t);
    await t.tap(find.text('Restore'));
    await settle(t);
    await t.tap(find.text('Choose the file'));
    await settle(t);
    expect(find.byType(TextField), findsNothing);
    await t.tap(find.text('Restore it'));
    await t.pump();
    await _untilShown(t, '1 photo is back beside its meal.');
    final meal = (await finish(t, db.select(db.meals).get())).single;
    expect(File(meal.photoPath!).readAsBytesSync(), photo);
    expect(backupsIn(app.read(appDirProvider)).listSync(), isEmpty);
    await stop(t);
  });

  testWidgets('leaving with a chosen backup leaves no copy behind', (t) async {
    await start(t);
    final app = ProviderScope.containerOf(t.element(find.byType(CaloLensApp)));
    final file = (await t.runAsync(() => backupOf(memoryDb())))!;
    _pickBackup('calolens.zip', file.readAsBytesSync());
    GoRouter.of(t.element(find.byType(Scaffold).last)).push('/backup');
    await settle(t);
    await t.tap(find.text('Restore'));
    await settle(t);
    await t.tap(find.text('Choose the file'));
    await t.pump();
    await _untilShown(t, 'Restore it');
    final copies = backupsIn(app.read(appDirProvider));
    expect(copies.listSync(), hasLength(1));
    GoRouter.of(t.element(find.byType(Scaffold).last)).pop();
    await settle(t);
    await finish(t, Future.delayed(const Duration(milliseconds: 100)));
    expect(copies.listSync(), isEmpty);
    await stop(t);
  });

  testWidgets('everything can be in pounds and feet, and back', (t) async {
    await start(t, size: const Size(360, 1800));
    await finish(t, DiaryRepository(db).saveWeight(DateTime.now(), 70));
    await t.tap(find.text('Settings'));
    await settle(t);
    await t.tap(find.text('US'));
    await settle(t);
    await t.tap(find.text('Trends'));
    await settle(t);
    expect(find.text('154.3 lb'), findsOneWidget);
    expect(find.textContaining('kg'), findsNothing);
    // Saved as it stands, a weight stays exactly what it was.
    await t.tap(find.text('Change today\u2019s weight'));
    await settle(t);
    await t.tap(find.text('Save'));
    await settle(t);
    Future<double> kg() async =>
        (await finish(t, db.select(db.bodyMetrics).get())).single.weightKg;
    expect(await kg(), 70);
    await t.tap(find.text('Change today\u2019s weight'));
    await settle(t);
    await t.enterText(find.byType(TextField), '150');
    await t.tap(find.text('Save'));
    await settle(t);
    expect(await kg(), closeTo(68.04, 0.01));

    // The height has a field for feet and one for inches.
    GoRouter.of(t.element(find.byType(Scaffold).last)).push('/goal');
    await settle(t);
    final fields = find.byType(TextField);
    await t.enterText(fields.at(0), '30');
    await t.enterText(fields.at(1), '5');
    await t.pump();
    await t.enterText(fields.at(2), '9');
    await t.pump();
    await settle(t);
    expect(find.text('150'), findsOneWidget);
    final save = find.widgetWithText(FilledButton, 'Save goal');
    await t.tap(save);
    await settle(t);
    final details = (await finish(
      t,
      db.select(db.settings).get(),
    )).firstWhere((s) => s.key == goalDetailsKey).value;
    expect((jsonDecode(details) as Map)['height'], 175.3);

    // Switching back changes only what is shown.
    await t.tap(find.text('Settings'));
    await settle(t);
    await t.tap(find.text('Metric'));
    await settle(t);
    await t.tap(find.text('Trends'));
    await settle(t);
    expect(find.text('68.0 kg'), findsOneWidget);
    await stop(t);
  });

  testWidgets('leaving while a backup opens keeps its settings', (t) async {
    await start(t);
    final old = memoryDb();
    final file = await t.runAsync(() async {
      await SettingsStore(old).save(const AppSettings(hideNumbers: true));
      final file = await backupOf(old, passphrase: 'six ripe mangoes');
      await old.close();
      return file;
    });
    _pickBackup('calolens-2026-12-20.calolens', file!.readAsBytesSync());
    GoRouter.of(t.element(find.byType(Scaffold).last)).push('/backup');
    await settle(t);
    await t.tap(find.text('Restore'));
    await settle(t);
    await t.tap(find.text('Choose the file'));
    await settle(t);
    await t.enterText(find.byType(TextField), 'six ripe mangoes');
    await t.tap(find.text('Restore it'));
    await t.pump();
    final app = ProviderScope.containerOf(t.element(find.byType(CaloLensApp)));
    await t.tap(find.bySemanticsLabel('Back'));
    for (var i = 0; i < 100 && !app.read(settingsProvider).hideNumbers; i++) {
      await t.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 100)),
      );
      await t.pump(const Duration(milliseconds: 100));
    }
    expect(find.text('Restore it'), findsNothing);
    expect(app.read(settingsProvider).hideNumbers, isTrue);
    await _untilShown(t, 'Backup restored');
    await stop(t);
  });

  testWidgets('a restored backup is told in the language it brings', (t) async {
    await start(t);
    final old = memoryDb();
    final file = await t.runAsync(() async {
      await SettingsStore(old).save(const AppSettings(appLanguage: 'hi'));
      // One own food, and one of the database with other numbers.
      for (final id in ['user:1', 'recipe:idli']) {
        await old
            .into(old.customFoods)
            .insert(
              CustomFoodRow(
                id: id,
                source: 'user',
                name: 'Ghar ki dal',
                servingsJson: '[]',
                archived: false,
                updatedAt: DateTime(2026, 12, 20),
                kcal: 120,
                protein: 6,
                carbs: 15,
                fat: 4,
              ),
            );
      }
      final file = await backupOf(old, passphrase: 'six ripe mangoes');
      await old.close();
      return file;
    });
    _pickBackup('calolens-2026-12-20.calolens', file!.readAsBytesSync());
    GoRouter.of(t.element(find.byType(Scaffold).last)).push('/backup');
    await settle(t);
    await t.tap(find.text('Restore'));
    await settle(t);
    await t.tap(find.text('Choose the file'));
    await settle(t);
    await t.enterText(find.byType(TextField), 'six ripe mangoes');
    await t.tap(find.text('Restore it'));
    await t.pump();
    final l = lookupAppLocalizations(const Locale('hi'));
    await _untilShown(t, l.mealsRestored(0));
    expect(find.text(l.backupUpToDate(1)), findsOneWidget);
    await stop(t);
  });

  testWidgets('a restore that fails after leaving can be opened again', (
    t,
  ) async {
    await start(t);
    final old = memoryDb();
    final file = await t.runAsync(() async {
      final file = await backupOf(old, passphrase: 'six ripe mangoes');
      await old.close();
      return file;
    });
    _pickBackup('calolens-2026-12-20.calolens', file!.readAsBytesSync());
    GoRouter.of(t.element(find.byType(Scaffold).last)).push('/backup');
    await settle(t);
    await t.tap(find.text('Restore'));
    await settle(t);
    await t.tap(find.text('Choose the file'));
    await settle(t);
    await t.enterText(find.byType(TextField), 'six green mangoes');
    await t.tap(find.text('Restore it'));
    await t.pump();
    await t.tap(find.bySemanticsLabel('Back'));
    await _untilShown(t, 'Backup not restored');
    await settle(t);
    await t.tap(find.text('Open'));
    await settle(t);
    // The file is still chosen, and the reason stands at the field.
    const wrong = 'The passphrase is wrong, or the file was changed.';
    expect(find.text(wrong), findsOneWidget);
    await t.enterText(find.byType(TextField), 'six blue mangoes');
    await t.tap(find.text('Restore it'));
    await t.pump();
    expect(find.text(wrong), findsNothing);
    await _untilShown(t, 'Tried 2 times. $wrong');
    await stop(t);
  });

  testWidgets('a backup that is not saved says so, also after leaving', (
    t,
  ) async {
    await start(t);
    _pickBackup('', Uint8List(0));
    GoRouter.of(t.element(find.byType(Scaffold).last)).push('/backup');
    await settle(t);
    await t.tap(find.byTooltip('Show passphrase'));
    await settle(t);
    await t.enterText(find.byType(TextField), 'six ripe mangoes');
    const failed = 'The backup was not saved. Try again, or choose another';
    for (final said in [failed, 'Tried 2 times. $failed']) {
      await t.tap(find.text('Save the file'));
      await t.pump();
      await _untilShown(t, said);
      await settle(t);
    }
    await t.tap(find.text('Save the file'));
    await t.pump();
    await t.tap(find.bySemanticsLabel('Back'));
    await _untilShown(t, 'Backup not saved');
    await settle(t);
    await t.tap(find.text('Open'));
    await settle(t);
    expect(find.text('Save the file'), findsOneWidget);
    await stop(t);
  });

  testWidgets('deleted AI history can come back', (t) async {
    await start(t);
    await finish(
      t,
      db
          .into(db.aiRuns)
          .insert(
            AiRunsCompanion.insert(
              id: 'a',
              kind: 'photo',
              providerId: 'sarvam',
              model: 'gemma4',
              latencyMs: 1,
              costInr: const Value(1.5),
              success: true,
              createdAt: DateTime.now(),
            ),
          ),
    );
    GoRouter.of(t.element(find.byType(Scaffold).last)).push('/privacy');
    await settle(t);
    expect(find.text('₹1.50'), findsOneWidget);
    await see(t, find.text('Delete this history'));
    await t.tap(find.text('Delete this history'));
    await settle(t);
    expect(await finish(t, db.select(db.aiRuns).get()), isEmpty);
    await t.tap(find.text('Undo'));
    await settle(t);
    expect(find.text('₹1.50'), findsOneWidget);
    await stop(t);
  });

  testWidgets('the AI activity can be read again and shows each cost', (
    t,
  ) async {
    await start(t);
    Future<void> add(int i, String who, double? cost) => finish(
      t,
      db
          .into(db.aiRuns)
          .insert(
            AiRunsCompanion.insert(
              id: '$i',
              kind: 'text',
              providerId: who,
              model: 'm',
              latencyMs: 1,
              costInr: Value(cost),
              success: true,
              createdAt: DateTime.now(),
            ),
          ),
    );
    await add(1, 'openai', null);
    await add(2, 'sarvam', 0.21);
    await add(3, 'sarvam', 0.03);
    await finish(t, db.customStatement('ALTER TABLE ai_runs RENAME TO away'));
    GoRouter.of(t.element(find.byType(Scaffold).last)).push('/privacy');
    await settle(t);
    expect(find.text('The list could not be read.'), findsOneWidget);
    final again = find.widgetWithText(FilledButton, 'Try again');
    // The way on is in reach of a thumb.
    expect(t.getRect(again).bottom, greaterThan(700));
    await t.tap(again);
    await settle(t);
    expect(
      find.text('Tried 2 times. The list could not be read.'),
      findsOneWidget,
    );
    await finish(t, db.customStatement('ALTER TABLE away RENAME TO ai_runs'));
    await t.tap(find.text('Try again'));
    await settle(t);
    expect(find.text('₹0.24'), findsOneWidget);
    expect(find.textContaining('₹0.21'), findsOneWidget);
    // The one that got the most comes first.
    expect(
      t.getTopLeft(find.text('Sarvam AI')).dy,
      lessThan(t.getTopLeft(find.text('OpenAI')).dy),
    );
    await stop(t);
  });

  testWidgets('the software licences open one by one', (t) async {
    LicenseRegistry.addLicense(
      () => Stream.value(
        const LicenseEntryWithLineBreaks(['some_package'], 'Do what you like.'),
      ),
    );
    addTearDown(LicenseRegistry.reset);
    await start(t);
    GoRouter.of(t.element(find.byType(Scaffold).last)).push('/sources');
    await settle(t);
    await see(t, find.text('Software licences'));
    await t.tap(find.text('Software licences'));
    await settle(t);
    expect(find.text('Do what you like.'), findsNothing);
    await t.tap(find.text('some_\u200bpackage'));
    await settle(t);
    expect(find.text('Do what you like.'), findsOneWidget);
    await t.tap(find.bySemanticsLabel('Back').last);
    await settle(t);
    expect(find.text('Data and licences'), findsOneWidget);
    await stop(t);
  });

  testWidgets('licences that do not open can be tried again', (t) async {
    var broken = true;
    var gate = Completer<LicenseEntry>();
    LicenseRegistry.addLicense(
      () => broken
          ? Stream.fromFuture(gate.future)
          : Stream.value(
              const LicenseEntryWithLineBreaks(['some_package'], 'Text.'),
            ),
    );
    addTearDown(LicenseRegistry.reset);
    await start(t);
    GoRouter.of(t.element(find.byType(Scaffold).last)).push('/sources');
    await settle(t);
    await see(t, find.text('Software licences'));
    await t.tap(find.text('Software licences'));
    await settle(t);
    gate.completeError(const FileSystemException('gone'));
    await settle(t);
    final again = find.widgetWithText(FilledButton, 'Try again');
    expect(t.getRect(again).bottom, greaterThan(700));
    gate = Completer();
    await t.tap(again);
    await t.pump();
    // It stays while it tries again, and shows that.
    expect(t.widget<FilledButton>(again).onPressed, isNull);
    gate.completeError(const FileSystemException('gone'));
    await settle(t);
    expect(find.textContaining('Tried 2 times.'), findsOneWidget);
    broken = false;
    await t.tap(again);
    await settle(t);
    expect(find.text('some_\u200bpackage'), findsOneWidget);
    await stop(t);
  });

  testWidgets('settings rows do not overlap for screen readers', (t) async {
    final semantics = t.ensureSemantics();
    // The whole page at once, so that no row is cut off by the bar.
    await start(t, size: const Size(360, 2600));
    GoRouter.of(t.element(find.byType(Scaffold).last)).go('/settings');
    await settle(t);

    final areas = <(String, Rect)>[];
    void visit(SemanticsNode node, Matrix4 to) {
      final m = to.multiplied(node.transform ?? Matrix4.identity());
      if (node.getSemanticsData().hasAction(SemanticsAction.tap)) {
        areas.add((node.label, MatrixUtils.transformRect(m, node.rect)));
      }
      // A switch inside its own row is one control.
      if (node.mergeAllDescendantsIntoThisNode) return;
      node.visitChildren((c) {
        visit(c, m);
        return true;
      });
    }

    visit(
      t.binding.renderViews.first.owner!.semanticsOwner!.rootSemanticsNode!,
      Matrix4.identity(),
    );
    expect(areas.length, greaterThan(4));
    for (final (i, a) in areas.indexed) {
      for (final b in areas.skip(i + 1)) {
        final both = a.$2.intersect(b.$2);
        expect(
          both.width > 1 && both.height > 1,
          isFalse,
          reason: '"${a.$1}" overlaps "${b.$1}"',
        );
      }
    }
    semantics.dispose();
    await stop(t);
  });

  testWidgets('main screens have labelled controls of a usable size', (
    t,
  ) async {
    final semantics = t.ensureSemantics();
    await start(t);
    for (final path in [
      '/',
      '/settings',
      '/speak',
      '/goal',
      '/engine',
      '/engine/photo',
      '/engine/voice',
      '/how',
      '/ai/sarvam',
      '/welcome',
      '/photo',
      '/scan',
      '/search',
      '/search?q=dal',
      '/food/new?name=Kurma',
      '/trends',
    ]) {
      GoRouter.of(t.element(find.byType(Scaffold).last)).go(path);
      await settle(t);
      await expectLater(t, meetsGuideline(androidTapTargetGuideline));
      await expectLater(t, meetsGuideline(labeledTapTargetGuideline));
    }
    semantics.dispose();
    await stop(t);
  });

  testWidgets('the app stays light on a phone set to dark', (t) async {
    t.platformDispatcher.platformBrightnessTestValue = Brightness.dark;
    await start(t);
    final page = t.element(find.byType(Scaffold).last);
    expect(Theme.of(page).brightness, Brightness.light);
    expect(Theme.of(page).scaffoldBackgroundColor, Hue.paper);
    await stop(t);
  });

  test('text colours have enough contrast', () {
    double contrast(Color a, Color b) {
      final x = a.computeLuminance(), y = b.computeLuminance();
      return (math.max(x, y) + 0.05) / (math.min(x, y) + 0.05);
    }

    const light = [
      Hue.paper,
      Hue.white,
      Hue.bone,
      Hue.plaster,
      Hue.yellow,
      Hue.pink,
      Hue.blue,
    ];
    for (final (name, fg, grounds) in [
      ('text', Hue.obsidian, [...light, Hue.lime]),
      ('muted text', Hue.ash, [Hue.paper, Hue.white, Hue.bone, Hue.plaster]),
      ('text on black', Hue.white, [Hue.carbon]),
    ]) {
      for (final bg in grounds) {
        expect(
          contrast(fg, bg),
          greaterThanOrEqualTo(4.5),
          reason: '$name on $bg',
        );
      }
    }
    // Borders and charts.
    for (final bg in light) {
      expect(contrast(Hue.carbon, bg), greaterThanOrEqualTo(3));
    }
  });
}
