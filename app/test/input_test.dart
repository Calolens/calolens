// ignore_for_file: depend_on_referenced_packages, for the two fake plugins

import 'dart:async';
import 'dart:io';

import 'package:ai_core/ai_core.dart';
import 'package:calolens/core/bootstrap.dart';
import 'package:calolens/core/db/database.dart';
import 'package:calolens/core/diary.dart';
import 'package:calolens/core/icons.dart';
import 'package:calolens/core/settings.dart';
import 'package:calolens/core/state.dart';
import 'package:calolens/features/food/barcode.dart';
import 'package:calolens/features/log/camera_hint.dart';
import 'package:calolens/features/log/draft.dart';
import 'package:calolens/features/log/meal_camera.dart';
import 'package:calolens/features/log/review_screen.dart';
import 'package:calolens/features/quick_match/quick_match.dart';
import 'package:calolens/main.dart';
import 'package:calolens/widgets/closing_ring.dart';
import 'package:calolens/widgets/controls.dart';
import 'package:calolens/widgets/nav_bar.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_zxing/scanner.dart' as zxing;
import 'package:food_core/food_core.dart';
import 'package:go_router/go_router.dart';
import 'package:image/image.dart' as img;
import 'package:image_picker_platform_interface/image_picker_platform_interface.dart';
import 'package:material_ui/material_ui.dart';
import 'package:record_platform_interface/record_platform_interface.dart';

import 'support.dart';

Future<void> until(WidgetTester t, Finder f) async {
  for (var i = 0; i < 100 && f.evaluate().isEmpty; i++) {
    await settle(t);
  }
  expect(f, findsOneWidget);
}

/// A microphone that hears what [Ear] says.
class FakeMic extends RecordPlatform {
  FakeMic(this.file, {this.allowed = true});

  final File file;
  final bool allowed;
  Completer<void>? opening;
  int starts = 0;
  int thrownAway = 0;
  bool loses = false;

  @override
  Future<void> create(String recorderId) async {}
  @override
  Future<bool> hasPermission(String recorderId, {bool request = true}) async {
    await opening?.future;
    return allowed;
  }

  @override
  Future<void> start(
    String recorderId,
    RecordConfig config, {
    required String path,
  }) async {
    starts++;
    file.writeAsBytesSync([1, 2, 3]);
  }

  @override
  Future<String?> stop(String recorderId) async => loses ? null : file.path;
  @override
  Future<void> cancel(String recorderId) async => thrownAway++;
  @override
  Future<void> dispose(String recorderId) async {}
  @override
  Future<bool> isRecording(String recorderId) async => true;
  @override
  Future<bool> isPaused(String recorderId) async => false;

  /// How loud it is now.
  double loud = -20;

  @override
  Future<Amplitude> getAmplitude(String recorderId) async =>
      Amplitude(current: loud, max: 0);
  @override
  Stream<RecordState> onStateChanged(String recorderId) =>
      Stream.value(RecordState.record);
  @override
  dynamic noSuchMethod(Invocation i) => super.noSuchMethod(i);
}

/// Hears [words], and fails to find foods.
class FakeProvider implements AiProvider, Transcriber {
  FakeProvider({
    this.words,
    this.photo,
    this.text,
    this.wait,
    this.deaf = AiErrorKind.noSpeech,
    this.fails = AiErrorKind.network,
  });

  final String? words;
  final MealItems? photo, text;

  /// Finding foods takes this long.
  final Future<void>? wait;

  /// Why it hears no words, and finds no food.
  final AiErrorKind deaf, fails;
  int recordings = 0;

  @override
  String get id => 'sarvam';
  @override
  Transcriber get transcriber => this;
  @override
  dynamic noSuchMethod(Invocation i) => switch (i.memberName) {
    #transcribe => _hear(),
    #fromPhoto when photo != null => _look(i),
    #fromText when text != null => _see(text!),
    #fromText || #fromPhoto => _fail(),
    _ => super.noSuchMethod(i),
  };

  /// What came along with each photo.
  final notes = <String?>[], photos = <Uint8List>[];

  Future<AiResult<MealItems>> _look(Invocation i) {
    notes.add((i.positionalArguments[1] as AnalysisContext).note);
    photos.add((i.positionalArguments.first as ImageInput).jpeg);
    return _see(photo!);
  }

  Future<AiResult<String>> _hear() async {
    recordings++;
    return words == null
        ? throw AiException(deaf)
        : AiResult(words!, const AiUsage(model: 'x', latency: Duration.zero));
  }

  Future<AiResult<MealItems>> _see(MealItems items) async {
    await wait;
    return AiResult(items, const AiUsage(model: 'x', latency: Duration.zero));
  }

  Future<AiResult<MealItems>> _fail() async => throw AiException(fails);
}

class FakePicker extends ImagePickerPlatform {
  FakePicker(this.pick);

  Future<XFile?> Function() pick;
  int calls = 0;

  @override
  Future<XFile?> getImageFromSource({
    required ImageSource source,
    ImagePickerOptions options = const ImagePickerOptions(),
  }) {
    calls++;
    return pick();
  }

  @override
  Future<LostDataResponse> getLostData() async => LostDataResponse.empty();
}

class Unreadable extends XFile {
  Unreadable() : super('gone.jpg');

  @override
  Future<Uint8List> readAsBytes() => throw StateError('gone');
}

class FakeLookup implements ProductLookup {
  FakeLookup(this.answer);

  Object answer;
  final codes = <String>[];
  Future<void>? wait;

  @override
  Future<Food> find(String code) async {
    codes.add(code);
    await wait;
    final a = answer;
    return a is Food ? a : throw a;
  }

  @override
  Future<List<OffProductRow>> search(String words) async => const [];
}

class Ready extends QuickMatchModel {
  @override
  QuickMatchState build() => QuickMatchReady(File('x'));
}

void main() {
  late AppDatabase db;
  late PackDatabase pack;
  late Directory own;
  late FakeMealCamera camera;

  /// The camera of the next page opens only after this.
  Future<void>? cameraOpens;

  setUp(() => own = Directory.systemTemp.createTempSync('calolens_input'));
  tearDown(() => own.deleteSync(recursive: true));

  Future<void> open(
    WidgetTester t,
    String page, {
    AiProvider? ai,
    List<dynamic> overrides = const [],
  }) async {
    t.view
      ..physicalSize = const Size(400, 1200)
      ..devicePixelRatio = 1;
    addTearDown(t.view.reset);
    // The app empties its temporary folder, so it gets one of its own.
    const paths = MethodChannel('plugins.flutter.io/path_provider');
    final messenger = t.binding.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(paths, (_) async => own.path);
    addTearDown(() => messenger.setMockMethodCallHandler(paths, null));
    db = memoryDb();
    pack = fixturePack();
    await t.pumpWidget(
      ProviderScope(
        retry: (_, _) => null,
        overrides: [
          ...(camera = FakeMealCamera()..slow = cameraOpens).overrides.cast(),
          appDataProvider.overrideWithValue(
            AppData(
              db: db,
              pack: pack,
              settings: AppSettings(
                onboarded: true,
                barcodeLookup: false,
                engine: ai == null ? const {} : engineOf(AiVendor.sarvam),
              ),
              dir: own,
            ),
          ),
          secretsProvider.overrideWithValue(MemorySecrets()),
          if (ai != null)
            jobAiProvider.overrideWith(
              (ref, job) async => ActiveAi(
                ai,
                ProviderSetup(
                  vendor: AiVendor.sarvam,
                  hasKey: true,
                  consented: true,
                  models: AiVendor.sarvam.defaultModels,
                ),
                'Sarvam AI',
              ),
            ),
          ...overrides.cast(),
        ],
        child: const CaloLensApp(),
      ),
    );
    await settle(t);
    unawaited(
      GoRouter.of(t.element(find.byType(Scaffold).last)).push<void>(page),
    );
    await settle(t);
  }

  Future<void> stop(WidgetTester t) async {
    await t.pumpWidget(const SizedBox());
    await t.pump(const Duration(seconds: 1));
    await finish(t, db.close());
    await finish(t, pack.close());
  }

  String words(WidgetTester t) =>
      t.widget<TextField>(find.byType(TextField)).controller!.text;

  /// To the background, or back to the front.
  void show(WidgetTester t, {required bool front}) {
    const way = [
      AppLifecycleState.inactive,
      AppLifecycleState.hidden,
      AppLifecycleState.paused,
    ];
    for (final s
        in front ? [...way.reversed.skip(1), AppLifecycleState.resumed] : way) {
      t.binding.handleAppLifecycleStateChanged(s);
    }
  }

  /// Goes back, and lets [answer] arrive while the page still slides away.
  Future<void> leaveBefore(WidgetTester t, Completer<void> answer) async {
    await t.binding.handlePopRoute();
    await t.pump();
    await t.pump(const Duration(milliseconds: 30));
    answer.complete();
    for (var i = 0; i < 40; i++) {
      await t.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 5)),
      );
      // No time passes for the page.
      await t.pump();
    }
    await settle(t);
  }

  Future<void> openSettingsAndBack(WidgetTester t) async {
    await t.tap(find.text('Open AI settings'));
    await settle(t);
    expect(find.text('Open AI settings'), findsNothing);
    await t.binding.handlePopRoute();
    await settle(t);
  }

  group('speaking', () {
    late FakeMic mic;
    setUp(() {
      mic = FakeMic(File('${own.path}/meal.wav'));
      RecordPlatform.instance = mic;
    });

    /// The page listens by itself when it opens, later after a tap.
    Future<void> speak(WidgetTester t, [String? button]) async {
      await settle(t);
      if (button != null) await t.tap(find.text(button));
      await until(t, find.text('Done'));
      await t.tap(find.text('Done'));
      await until(t, find.byType(TextField));
      await settle(t);
    }

    testWidgets('takes the place of older speech, and adds to typed words', (
      t,
    ) async {
      await open(t, '/speak', ai: FakeProvider(words: '2 idli'));
      await speak(t);
      expect(words(t), '2 idli');
      expect(find.text('No connection'), findsOneWidget);
      expect(find.text('Find foods'), findsNothing);
      await speak(t, 'Speak instead');
      expect(words(t), '2 idli');

      // New words bring the main button back, and the keyboard stays.
      await t.enterText(find.byType(TextField), 'Dal');
      await t.pump();
      expect(find.text('No connection'), findsNothing);
      expect(find.text('Find foods'), findsOneWidget);
      expect(
        t.widget<EditableText>(find.byType(EditableText)).focusNode.hasFocus,
        isTrue,
      );
      await speak(t, 'Add by speaking');
      expect(words(t), 'Dal, 2 idli');
      expect(File('${own.path}/meal.wav').existsSync(), isFalse);
      await stop(t);
    });

    testWidgets('two quick taps start one recording', (t) async {
      mic.opening = Completer();
      await open(t, '/speak', ai: FakeProvider());
      expect(find.text('One moment'), findsOneWidget);
      await t.tap(find.text('One moment'));
      await t.pump();
      mic.opening!.complete();
      await settle(t);
      await until(t, find.text('Listening. It stops when you are quiet.'));
      expect(mic.starts, 1);
      // A timer that is still running would fail the test here.
      await stop(t);
    });

    testWidgets('leaving before the microphone answers starts nothing', (
      t,
    ) async {
      mic.opening = Completer();
      await open(t, '/speak', ai: FakeProvider());
      await t.binding.handlePopRoute();
      await settle(t);
      mic.opening!.complete();
      await settle(t);
      expect(mic.starts, 0);
      await stop(t);
    });

    testWidgets('silence and a lost recording are told', (t) async {
      await open(t, '/speak', ai: FakeProvider());
      await speak(t);
      expect(find.text('No words heard'), findsOneWidget);
      mic.loses = true;
      await speak(t, 'Speak again');
      expect(find.text('That did not work'), findsOneWidget);
      await stop(t);
    });

    testWidgets('a denied microphone leads to the phone settings', (t) async {
      const phone = MethodChannel('app.calolens/phone');
      final calls = <String>[];
      final messenger = t.binding.defaultBinaryMessenger;
      messenger.setMockMethodCallHandler(phone, (c) async {
        if (c.method == 'openSettings') calls.add(c.method);
        return null;
      });
      addTearDown(() => messenger.setMockMethodCallHandler(phone, null));
      RecordPlatform.instance = FakeMic(mic.file, allowed: false);
      await open(t, '/speak', ai: FakeProvider());
      await until(t, find.text('The microphone is off'));
      await t.tap(find.text('Open phone settings'));
      await settle(t);
      expect(calls, ['openSettings']);
      expect(find.text('Tap and talk'), findsOneWidget);
      await stop(t);
    });

    testWidgets('goes on after a visit to the AI settings', (t) async {
      await open(t, '/speak', ai: FakeProvider(deaf: AiErrorKind.auth));
      await speak(t);
      expect(find.text('The key does not work'), findsOneWidget);
      expect(find.text('Speak again'), findsOneWidget);
      await openSettingsAndBack(t);
      expect(find.text('The key does not work'), findsNothing);
      expect(find.text('Tap and talk'), findsOneWidget);
      await stop(t);
    });

    testWidgets('is offered again when the provider declines', (t) async {
      await open(t, '/speak', ai: FakeProvider(deaf: AiErrorKind.refused));
      await speak(t);
      expect(find.text('Speak again'), findsOneWidget);
      await stop(t);
    });

    testWidgets('counts the same failure, and starts over with new words', (
      t,
    ) async {
      await open(t, '/speak', ai: FakeProvider());
      final tried = find.textContaining('Tried ');
      await speak(t);
      expect(tried, findsNothing);
      await speak(t, 'Speak again');
      expect(find.textContaining('Tried 2 times. Hold'), findsOneWidget);

      await t.enterText(find.byType(TextField), '2 idli');
      await t.pump();
      await t.tap(find.text('Find foods'));
      await until(t, find.text('No connection'));
      expect(tried, findsNothing);
      await t.tap(find.text('Try again'));
      await until(t, find.textContaining('Tried 2 times. Could not reach'));
      await t.tap(find.text('Try again'));
      await until(t, find.textContaining('Tried 3 times.'));
      await stop(t);
    });

    testWidgets('ends when the app is left, and nothing is sent', (t) async {
      final ai = FakeProvider(words: '2 idli');
      await open(t, '/speak', ai: ai);
      await until(t, find.text('Done'));
      show(t, front: false);
      await t.pump(const Duration(seconds: 40));
      show(t, front: true);
      await until(t, find.text('The recording stopped'));
      expect(mic.thrownAway, 1);
      expect(ai.recordings, 0);

      // Also when the microphone only answers after that.
      mic.opening = Completer();
      await t.tap(find.text('Speak again'));
      await t.pump();
      show(t, front: false);
      mic.opening!.complete();
      await settle(t);
      show(t, front: true);
      await until(t, find.text('The recording stopped'));
      expect(mic.starts, 1);
      await stop(t);
    });

    testWidgets('stops by itself when it gets quiet', (t) async {
      final ai = FakeProvider(words: '2 idli');
      mic.loud = -55;
      await open(t, '/speak', ai: ai);
      await until(t, find.text('Done'));
      Future<void> pass(double loud, int parts) async {
        mic.loud = loud;
        for (var i = 0; i < parts; i++) {
          await t.pump(const Duration(milliseconds: 90));
        }
      }

      await pass(-12, 20);
      // A breath between two words.
      await pass(-55, 12);
      await pass(-14, 12);
      expect(find.text('Done'), findsOneWidget);
      await pass(-55, 26);
      await until(t, find.byType(TextField));
      expect((ai.recordings, words(t)), (1, '2 idli'));
      await stop(t);
    });

    testWidgets('sends nothing when nobody speaks', (t) async {
      final ai = FakeProvider(words: '2 idli');
      mic.loud = -55;
      await open(t, '/speak', ai: ai);
      await until(t, find.text('Done'));
      for (var i = 0; i < 100; i++) {
        await t.pump(const Duration(milliseconds: 90));
      }
      expect(find.text('No words heard'), findsOneWidget);
      expect((ai.recordings, mic.thrownAway), (0, 1));
      await stop(t);
    });

    testWidgets('gives way to the keyboard, which comes first next time', (
      t,
    ) async {
      final ai = FakeProvider(words: '2 idli');
      await open(t, '/speak', ai: ai);
      bool typing() =>
          t.widget<EditableText>(find.byType(EditableText)).focusNode.hasFocus;
      await until(t, find.text('Type instead'));
      await t.tap(find.text('Type instead'));
      await settle(t);
      expect(typing(), isTrue);
      expect((ai.recordings, mic.thrownAway), (0, 1));
      Future<void> again() async {
        await t.binding.handlePopRoute();
        await settle(t);
        unawaited(
          GoRouter.of(t.element(find.byType(Scaffold).last))
              .push<void>('/speak'),
        );
        await settle(t);
      }

      await again();
      expect(typing(), isTrue);
      expect(mic.starts, 1);
      // Who speaks again is listened to the next time.
      await speak(t, 'Tap and talk');
      await again();
      expect(mic.starts, 3);
      await stop(t);
    });

    testWidgets('waits for a tap when a screen reader is on', (t) async {
      t.platformDispatcher.accessibilityFeaturesTestValue =
          const FakeAccessibilityFeatures(accessibleNavigation: true);
      addTearDown(t.platformDispatcher.clearAccessibilityFeaturesTestValue);
      await open(t, '/speak', ai: FakeProvider());
      expect(mic.starts, 0);
      await speak(t, 'Tap and talk');
      expect(mic.starts, 1);
      await stop(t);
    });

    testWidgets('matched on the phone still says what was sent', (t) async {
      await open(t, '/speak', ai: FakeProvider());
      await t.tap(find.text('Type instead'));
      await settle(t);
      await t.enterText(find.byType(TextField), '2 idli');
      await t.pump();
      await t.tap(find.text('Find foods'));
      await until(t, find.text('Match on this phone'));
      await t.tap(find.text('Match on this phone'));
      await until(t, find.text('Sent to Sarvam AI with your key'));
      expect(find.text('Worked out on this phone'), findsNothing);
      await stop(t);
    });

    testWidgets('leaves words that undo brings back', (t) async {
      await open(t, '/speak?slot=dinner');
      await t.tap(find.text('Dal and 2 roti'));
      await t.pump();
      await t.binding.handlePopRoute();
      await settle(t);
      // An example is not worth a message.
      expect(find.text('Meal not saved'), findsNothing);

      unawaited(
        GoRouter.of(t.element(find.byType(Scaffold).last))
            .push<void>('/speak?slot=dinner'),
      );
      await settle(t);
      await t.enterText(find.byType(TextField), '2 idli');
      await t.pump();
      await t.binding.handlePopRoute();
      await until(t, find.text('Meal not saved'));
      await t.tap(find.text('Undo'));
      await settle(t);
      expect(words(t), '2 idli');

      // A meal that goes on to the review is not lost.
      await t.tap(find.text('Find foods'));
      await until(t, find.text('Worked out on this phone'));
      expect(find.text('Meal not saved'), findsNothing);
      await stop(t);
    });
  });

  const idli = MealItems(isFood: true, items: [MealItem(name: 'idli')]);

  testWidgets('foods that are found too late do not replace the Diary', (
    t,
  ) async {
    final answer = Completer<void>();
    final ai = FakeProvider(text: idli, wait: answer.future);
    RecordPlatform.instance = FakeMic(File('${own.path}/meal.wav'));
    await open(t, '/speak', ai: ai);
    await t.tap(find.text('Type instead'));
    await settle(t);
    await t.enterText(find.byType(TextField), '2 idli');
    await t.pump();
    await t.tap(find.text('Find foods'));
    await t.pump();
    await leaveBefore(t, answer);
    expect(find.text('Check your meal'), findsNothing);
    expect(find.byType(NavBar), findsOneWidget);
    expect(find.text('Meal not saved'), findsOneWidget);
    await stop(t);
  });

  group('a photo', () {
    final photo = XFile.fromData(
      img.encodeJpg(img.Image(width: 64, height: 64)),
    );

    /// Waits for [then] without waiting for the ring.
    Future<void> ready(WidgetTester t, String then) async {
      bool there() =>
          find.text(then).evaluate().isNotEmpty &&
          find.text('Getting it ready').evaluate().isEmpty;
      for (var i = 0; i < 200 && !there(); i++) {
        await t.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 10)),
        );
        await t.pump(const Duration(milliseconds: 20));
      }
      expect(find.text(then), findsOneWidget);
      await t.pump(const Duration(milliseconds: 50));
    }

    /// The shutter, then a short look at the photo.
    Future<void> take(WidgetTester t, {String then = 'Find foods'}) async {
      await until(t, find.byKey(FakeMealCamera.live));
      await t.tap(find.byType(Shutter));
      await ready(t, then);
    }

    testWidgets('that is left can be brought back with its note', (t) async {
      ImagePickerPlatform.instance = FakePicker(() async => photo);
      await open(t, '/photo?slot=dinner', ai: FakeProvider(photo: idli));
      // Without a photo there is nothing to lose.
      await t.binding.handlePopRoute();
      await settle(t);
      expect(find.text('Meal not saved'), findsNothing);

      unawaited(
        GoRouter.of(t.element(find.byType(Scaffold).last))
            .push<void>('/photo?slot=dinner'),
      );
      await settle(t);
      await take(t);
      await t.tap(find.text('Home-made'));
      await t.tap(find.text('Write'));
      await t.pump();
      await t.enterText(find.byType(TextField), 'Cooked in ghee');
      await t.pump();
      await t.binding.handlePopRoute();
      await until(t, find.text('Meal not saved'));
      await t.tap(find.text('Undo'));
      await settle(t);
      expect(words(t), 'Cooked in ghee');
      expect(
        t.widget<FilterChip>(find.widgetWithText(FilterChip, 'Home-made')),
        isA<FilterChip>().having((c) => c.selected, 'chosen', isTrue),
      );

      // The photo goes on to the review, and is not lost there.
      await t.tap(find.text('Find foods'));
      await until(t, find.text('Check your meal'));
      expect(find.text('Meal not saved'), findsNothing);
      expect(
        t.widget<ReviewScreen>(find.byType(ReviewScreen)).draft,
        isA<MealDraft>()
            .having((d) => d.photo, 'photo', isNotNull)
            .having((d) => d.slot, 'slot', MealSlot.dinner),
      );
      await stop(t);
    });

    testWidgets('that is brought back is matched on the phone again', (
      t,
    ) async {
      ImagePickerPlatform.instance = FakePicker(() async => photo);
      await open(
        t,
        '/photo',
        overrides: [
          quickMatchProvider.overrideWith(Ready.new),
          suggestFoodsProvider.overrideWith(
            (ref) =>
                (_, _) async => [
                  (await ref.read(foodsProvider).search('idli')).first.food,
                ],
          ),
        ],
      );
      await take(t, then: 'Which one is it?');
      await t.binding.handlePopRoute();
      await until(t, find.text('Meal not saved'));
      await t.tap(find.text('Undo'));
      await until(t, find.text('Which one is it?'));
      await stop(t);
    });

    testWidgets('that is read too late does not replace the Diary', (t) async {
      ImagePickerPlatform.instance = FakePicker(() async => photo);
      final answer = Completer<void>();
      final ai = FakeProvider(photo: idli, wait: answer.future);
      await open(t, '/photo', ai: ai);
      await take(t);
      await t.tap(find.text('Find foods'));
      await t.pump();
      await leaveBefore(t, answer);
      expect(find.text('Check your meal'), findsNothing);
      expect(find.byType(NavBar), findsOneWidget);
      expect(find.text('Meal not saved'), findsOneWidget);
      await stop(t);
    });

    testWidgets('that cannot be read leaves the buttons working', (t) async {
      final picker = FakePicker(() async => Unreadable());
      ImagePickerPlatform.instance = picker;
      await open(t, '/photo');
      camera.photo = Unreadable();
      const said = 'This file is not a photo the app can read.';
      await take(t, then: said);
      await t.tap(find.text('Gallery'));
      await settle(t);
      expect(picker.calls, 1);
      expect(find.textContaining(said), findsOneWidget);
      await t.tap(find.text('Camera'));
      await until(t, find.byKey(FakeMealCamera.live));
      expect(camera.opened, 2);
      await stop(t);
    });

    testWidgets('is asked for once, whatever the number of taps', (t) async {
      final answer = Completer<XFile?>();
      final picker = FakePicker(() => answer.future);
      ImagePickerPlatform.instance = picker;
      await open(t, '/photo');
      final gallery = find.bySemanticsLabel('Gallery');
      await t.tap(gallery);
      await t.tap(gallery);
      await t.tap(find.byType(Shutter));
      await settle(t);
      expect((picker.calls, camera.shots), (1, 0));
      expect(camera.isOpen, isFalse);
      // Nothing chosen: the camera is back.
      answer.complete(null);
      await until(t, find.byKey(FakeMealCamera.live));
      await t.tap(find.byType(Shutter));
      await t.tap(find.byType(Shutter));
      await settle(t);
      expect(camera.shots, 1);
      await stop(t);
    });

    testWidgets('has a way on without the camera', (t) async {
      final picker = FakePicker(() async => photo);
      ImagePickerPlatform.instance = picker;
      await open(t, '/photo', ai: FakeProvider(photo: idli));
      camera.fails = CameraFailure.denied;
      show(t, front: false);
      show(t, front: true);
      await until(t, find.text('The camera is off'));
      expect(find.text('Open phone settings'), findsOneWidget);
      camera.fails = CameraFailure.broken;
      await t.tap(find.text('Try again'));
      await until(t, find.text('The camera did not open'));
      await t.tap(find.text('Use the phone’s camera app'));
      await ready(t, 'Find foods');
      expect(picker.calls, 1);
      await stop(t);
    });

    testWidgets('shows the notes beside it on a phone held sideways', (
      t,
    ) async {
      final answer = Completer<void>();
      final ai = FakeProvider(photo: idli, wait: answer.future);
      await open(t, '/photo', ai: ai);
      t.view.physicalSize = const Size(740, 360);
      await t.pump();
      await take(t);
      final button = t.getRect(find.widgetWithText(FilledButton, 'Find foods'));
      final first = t.getRect(find.text('Home-made'));
      expect(first.bottom, lessThan(button.top));
      final photo = t.getRect(find.byType(Image).last);
      expect(photo.right, lessThan(first.left));
      expect(t.takeException(), isNull);
      answer.complete();
      await until(t, find.text('Check your meal'));
      await stop(t);
    });

    testWidgets('goes out by itself after three seconds', (t) async {
      final answer = Completer<void>();
      final ai = FakeProvider(photo: idli, wait: answer.future);
      await open(t, '/photo', ai: ai);
      await take(t);
      expect(camera.isOpen, isFalse, reason: 'The photo is taken');
      final button = find.widgetWithText(FilledButton, 'Find foods');
      expect(find.byType(ClosingRing), findsOneWidget);
      // A note gives the full time again.
      await t.pump(const Duration(milliseconds: 1800));
      await t.tap(find.text('Little oil'));
      await t.pump();
      await t.pump(const Duration(milliseconds: 2600));
      expect(t.widget<FilledButton>(button).enabled, isTrue);
      await t.pump(const Duration(milliseconds: 600));
      await t.pump();
      expect(find.byType(ClosingRing), findsNothing);
      expect(t.widget<FilledButton>(button).enabled, isFalse);
      answer.complete();
      await until(t, find.text('Check your meal'));
      expect(ai.notes, ['Cooked with little oil']);
      await stop(t);
    });

    testWidgets('waits when it is taken back, written on or put away', (
      t,
    ) async {
      final ai = FakeProvider(photo: idli);
      Future<void> rest() async {
        await t.pump(const Duration(seconds: 5));
        await settle(t);
        expect(ai.notes, isEmpty);
      }

      await open(t, '/photo', ai: ai);
      await take(t);
      await t.tap(find.bySemanticsLabel('Take a new photo'));
      await rest();
      expect(find.byKey(FakeMealCamera.live), findsOneWidget);

      await take(t);
      await t.tap(find.text('Home-made'));
      await t.tap(find.text('Restaurant'));
      await t.tap(find.text('Write'));
      await rest();
      await t.enterText(find.byType(TextField), 'Half of it');
      await t.tap(find.text('No sugar'));
      await rest();
      // Out of sight nothing is sent either.
      await t.tap(find.bySemanticsLabel('Take a new photo'));
      await take(t);
      show(t, front: false);
      await t.pump(const Duration(seconds: 5));
      show(t, front: true);
      await rest();
      expect(find.byType(TextField), findsNothing, reason: 'A new start');
      await t.tap(find.text('Restaurant'));
      await t.tap(find.text('No sugar'));
      await t.tap(find.text('Find foods'));
      await until(t, find.text('Check your meal'));
      expect(ai.notes, ['From a restaurant. No sugar added']);
      await stop(t);
    });

    testWidgets('gives large text more time, and stops while one scrolls', (
      t,
    ) async {
      t.platformDispatcher.textScaleFactorTestValue = 2;
      addTearDown(t.platformDispatcher.clearTextScaleFactorTestValue);
      final ai = FakeProvider(photo: idli);
      await open(t, '/photo', ai: ai);
      await take(t);
      await t.pump(const Duration(seconds: 4));
      expect(find.byType(ClosingRing), findsOneWidget);
      await t.drag(find.text('Anything to add?'), const Offset(0, -120));
      await t.pump(const Duration(seconds: 8));
      expect(find.byType(ClosingRing), findsNothing);
      expect(ai.notes, isEmpty);
      await stop(t);
    });

    testWidgets('waits for a tap when a screen reader is on', (t) async {
      t.platformDispatcher.accessibilityFeaturesTestValue =
          const FakeAccessibilityFeatures(accessibleNavigation: true);
      addTearDown(t.platformDispatcher.clearAccessibilityFeaturesTestValue);
      final ai = FakeProvider(photo: idli);
      await open(t, '/photo', ai: ai);
      await take(t);
      await t.pump(const Duration(seconds: 5));
      expect(ai.notes, isEmpty);
      expect(find.byType(ClosingRing), findsNothing);
      await stop(t);
    });

    testWidgets('shows the plate until a slow camera is open', (t) async {
      final opens = Completer<void>();
      cameraOpens = opens.future;
      addTearDown(() => cameraOpens = null);
      await open(t, '/photo');
      double pill() => t
          .widget<FadeTransition>(
            find
                .descendant(
                  of: find.byType(CameraCard),
                  matching: find.byType(FadeTransition),
                )
                .first,
          )
          .opacity
          .value;
      // The drawing and the pill have the same words.
      final words = find.text('Fit the whole plate in');
      await t.pump(const Duration(seconds: 3));
      expect(words, findsNWidgets(2));
      expect(pill(), 0);
      opens.complete();
      await t.pump();
      await t.pump();
      await t.pump(const Duration(seconds: 2));
      await t.pump(const Duration(seconds: 2));
      expect(words, findsOneWidget);
      expect(pill(), 1);
      await stop(t);
    });

    testWidgets('lets the camera and the motion sensor rest', (t) async {
      camera.held = const Hold(0, 6.9, 6.9);
      await open(t, '/photo');
      final before = camera.looks;
      for (var i = 0; i < 50; i++) {
        await t.pump(const Duration(milliseconds: 600));
      }
      // The light sets the camera up again, so only every few looks.
      expect(camera.looks - before, inInclusiveRange(8, 11));
      expect(camera.asked, greaterThan(40));
      expect(camera.listening, 0);
      await stop(t);
    });

    testWidgets('gets one hint at a time', (t) async {
      await open(t, '/photo');
      Future<void> look(Hold h) async {
        camera.held = h;
        // Two looks have to agree, and the light is read every fifth time.
        for (var i = 0; i < 7; i++) {
          await t.pump(const Duration(milliseconds: 650));
        }
        await t.pump();
      }

      final plate = find.text('Fit the whole plate in');
      const tilted = Hold(0, 6.9, 6.9), flat = Hold(0, 0.6, 9.8);
      await look(tilted);
      expect(plate, findsOneWidget);
      await look(flat);
      expect(
        find.text('Tilt the phone a little, so the height shows'),
        findsOneWidget,
      );
      camera.brightness = 20;
      await look(flat);
      expect(find.text('More light'), findsOneWidget);
      await t.tap(find.bySemanticsLabel('Light'));
      await t.pump();
      expect(camera.isOn, isTrue);
      camera.brightness = 90;
      await look(const Hold(0, 9.8, 0));
      expect(find.text('A little more from above'), findsOneWidget);
      await look(tilted);
      expect(plate, findsOneWidget);
      // No lamp: the button goes quiet.
      camera.hasLamp = false;
      await t.tap(find.bySemanticsLabel('Light'));
      await t.pump();
      await t.pump();
      expect(
        t
            .widget<CircleButton>(
              find.widgetWithIcon(CircleButton, AppIcons.idea),
            )
            .onTap,
        isNull,
      );
      await stop(t);
    });

    testWidgets('is upright however the phone was held', (t) async {
      final picture = img.Image(width: 64, height: 48);
      img.fill(picture, color: img.ColorRgb8(255, 255, 255));
      final ai = FakeProvider(photo: idli);
      await open(t, '/photo', ai: ai);
      camera.photo = XFile.fromData(img.encodeJpg(picture));
      // Turned only now: the shutter asks the sensor again.
      camera.held = const Hold(9, 1, 3);
      await take(t);
      await t.tap(find.text('Find foods'));
      await until(t, find.text('Check your meal'));
      final sent = img.decodeJpg(ai.photos.single)!;
      expect((sent.width, sent.height), (48, 64));
      await stop(t);
    });

    testWidgets('without food shows the ways on, and a note brings the '
        'button back', (t) async {
      ImagePickerPlatform.instance = FakePicker(() async => photo);
      await open(
        t,
        '/photo',
        ai: FakeProvider(photo: const MealItems(isFood: false, items: [])),
      );
      await take(t);
      await t.tap(find.text('Find foods'));
      await until(t, find.text('No food found'));
      expect(find.text('Find foods'), findsNothing);
      expect(find.text('Search foods'), findsOneWidget);
      await t.tap(find.text('Write'));
      await t.pump();
      await t.enterText(find.byType(TextField), 'Rice');
      await t.pump();
      expect(find.text('Find foods'), findsOneWidget);
      await stop(t);
    });

    testWidgets('matched on the phone can still be searched for', (t) async {
      ImagePickerPlatform.instance = FakePicker(() async => photo);
      await open(
        t,
        '/photo',
        ai: FakeProvider(),
        overrides: [
          quickMatchProvider.overrideWith(Ready.new),
          suggestFoodsProvider.overrideWith(
            (ref) =>
                (_, _) async => [
                  (await ref.read(foodsProvider).search('idli')).first.food,
                ],
          ),
        ],
      );
      await take(t);
      await t.tap(find.text('Find foods'));
      await until(t, find.text('No connection'));
      await t.tap(find.text('Suggest on this phone'));
      await until(t, find.text('Which one is it?'));
      expect(find.text('None of these? Search'), findsOneWidget);
      expect(find.textContaining('The photo goes to'), findsNothing);
      await stop(t);
    });

    testWidgets('can be sent again after a visit to the AI settings', (
      t,
    ) async {
      ImagePickerPlatform.instance = FakePicker(() async => photo);
      await open(t, '/photo', ai: FakeProvider(fails: AiErrorKind.auth));
      await take(t);
      await t.tap(find.text('Find foods'));
      await until(t, find.text('The key does not work'));
      expect(find.textContaining('Tried '), findsNothing);
      await t.tap(find.text('Try again'));
      await until(t, find.textContaining('Tried 2 times.'));
      await openSettingsAndBack(t);
      expect(find.text('The key does not work'), findsNothing);
      expect(find.text('Find foods'), findsOneWidget);

      // A new photo is a new start.
      await t.tap(find.bySemanticsLabel('Take a new photo'));
      await take(t);
      await t.tap(find.text('Find foods'));
      await until(t, find.text('The key does not work'));
      expect(find.textContaining('Tried '), findsNothing);
      await stop(t);
    });

    testWidgets('that was sent is told after a search too', (t) async {
      ImagePickerPlatform.instance = FakePicker(() async => photo);
      await open(t, '/photo', ai: FakeProvider(fails: AiErrorKind.payment));
      await take(t);
      await t.tap(find.text('Find foods'));
      await until(t, find.text('Out of credit'));
      await t.tap(find.text('Search foods'));
      await settle(t);
      final food = (await finish(
        t,
        ProviderScope.containerOf(t.element(find.byType(CaloLensApp)))
            .read(foodsProvider)
            .search('idli'),
      )).first.food;
      GoRouter.of(t.element(find.byType(Scaffold).last))
          .pop([DraftItem.pick(food, food.defaultPortion, Origin.search)]);
      await until(t, find.text('Sent to Sarvam AI with your key'));
      expect(find.text('Worked out on this phone'), findsNothing);
      await stop(t);
    });

    testWidgets('starts with the camera, and a drawing that becomes its pill', (
      t,
    ) async {
      await open(t, '/photo');
      expect(camera.opened, 1);
      await until(t, find.byKey(FakeMealCamera.live));
      expect(t.widget<Shutter>(find.byType(Shutter)).onTap, isNotNull);
      await settle(t);
      // The large drawing is gone, the small one is in the pill.
      expect(find.text('Fit the whole plate in'), findsOneWidget);
      await t.binding.handlePopRoute();
      await settle(t);
      expect(camera.isOpen, isFalse);
      await stop(t);
    });
  });

  group('a barcode', () {
    const code = '8901058851311';

    void scan(WidgetTester t) =>
        t
            .widget<zxing.BarcodeScanner>(
              find.byType(zxing.BarcodeScanner, skipOffstage: false),
            )
            .onDetect!(
          zxing.BarcodeCapture(
            barcodes: [
              zxing.Barcode(
                format: zxing.BarcodeFormat.ean13,
                text: code,
                bytes: Uint8List(0),
                position: const zxing.BarcodePosition(
                  topLeft: Offset.zero,
                  topRight: Offset(9, 0),
                  bottomRight: Offset(9, 9),
                  bottomLeft: Offset(0, 9),
                ),
              ),
            ],
            imageSize: const Size(100, 100),
            time: DateTime.now(),
          ),
        );

    testWidgets('is looked up again after the number was cleared', (t) async {
      final look = FakeLookup(const LookupException(LookupProblem.notFound));
      await open(
        t,
        '/scan',
        overrides: [productLookupProvider.overrideWithValue(look)],
      );
      scan(t);
      await until(t, find.text('Now the nutrition table'));
      scan(t);
      await settle(t);
      expect(look.codes, [code]);
      await t.enterText(find.byType(TextField), '');
      scan(t);
      await until(t, find.text('Now the nutrition table'));
      expect(look.codes, [code, code]);

      // Not while another number is being typed.
      await t.enterText(find.byType(TextField), '89');
      scan(t);
      await settle(t);
      expect(look.codes, hasLength(2));
      await stop(t);
    });

    testWidgets('that is found too late opens nothing over the Diary', (
      t,
    ) async {
      final answer = Completer<void>();
      final look = FakeLookup(const LookupException(LookupProblem.notFound));
      await open(
        t,
        '/scan',
        overrides: [productLookupProvider.overrideWithValue(look)],
      );
      look
        ..answer = (await finish(
          t,
          ProviderScope.containerOf(t.element(find.byType(CaloLensApp)))
              .read(foodsProvider)
              .search('idli'),
        )).first.food
        ..wait = answer.future;
      await t.enterText(find.byType(TextField), code);
      await t.testTextInput.receiveAction(TextInputAction.search);
      await t.pump();
      expect(look.codes, [code]);
      await leaveBefore(t, answer);
      expect(find.byType(BottomSheet), findsNothing);
      expect(find.byType(NavBar), findsOneWidget);
      await stop(t);
    });

    testWidgets('that is too short keeps the keyboard, and spaces are fine', (
      t,
    ) async {
      final look = FakeLookup(StateError('The database is closed'));
      await open(
        t,
        '/scan',
        overrides: [productLookupProvider.overrideWithValue(look)],
      );
      bool typing() =>
          t.widget<EditableText>(find.byType(EditableText)).focusNode.hasFocus;
      await t.enterText(find.byType(TextField), '8901');
      await t.testTextInput.receiveAction(TextInputAction.search);
      await settle(t);
      expect(find.text('A food barcode has 8 to 14 digits.'), findsOneWidget);
      expect(typing(), isTrue);
      await t.enterText(find.byType(TextField), '890 1058 851311');
      await t.testTextInput.receiveAction(TextInputAction.search);
      await until(t, find.text('That did not work'));
      expect(look.codes, [code]);
      // An unexpected error does not leave the page waiting.
      expect(t.widget<TextField>(find.byType(TextField)).readOnly, isFalse);
      await stop(t);
    });

    testWidgets('of a food copied from its label is found by the next scan', (
      t,
    ) async {
      await open(t, '/scan');
      await t.enterText(find.byType(TextField), code);
      await t.testTextInput.receiveAction(TextInputAction.search);
      // Online lookup is off here.
      await until(t, find.text('Type the values'));
      await t.tap(find.text('Type the values'));
      await settle(t);
      await t.enterText(find.widgetWithText(TextField, 'Food name'), 'Bhujia');
      await t.enterText(find.byType(TextField).at(1), '500');
      await settle(t);
      await t.tap(find.text('Save food'));
      await settle(t);
      await t.tapAt(const Offset(20, 20));
      await settle(t);
      expect(find.text('Bhujia'), findsOneWidget);
      expect(find.text('Type the values'), findsNothing);

      await t.enterText(find.byType(TextField), '');
      scan(t);
      await until(t, find.byType(BottomSheet));
      await stop(t);
    });

    testWidgets('typed by hand leaves the keyboard closed after its sheet', (
      t,
    ) async {
      final look = FakeLookup(const LookupException(LookupProblem.offline));
      await open(
        t,
        '/scan',
        overrides: [productLookupProvider.overrideWithValue(look)],
      );
      await t.enterText(find.byType(TextField), code);
      await t.testTextInput.receiveAction(TextInputAction.search);
      await until(t, find.text('No connection'));
      expect(find.textContaining('Tried '), findsNothing);
      await t.tap(find.text('Try again'));
      await until(t, find.textContaining('Tried 2 times. Check'));

      // Another number is a new start.
      await t.enterText(find.byType(TextField), '89010588');
      await t.testTextInput.receiveAction(TextInputAction.search);
      await settle(t);
      expect(find.text('No connection'), findsOneWidget);
      expect(find.textContaining('Tried '), findsNothing);

      look.answer = (await finish(
        t,
        ProviderScope.containerOf(t.element(find.byType(CaloLensApp)))
            .read(foodsProvider)
            .search('idli'),
      )).first.food;
      await t.enterText(find.byType(TextField), code);
      await t.testTextInput.receiveAction(TextInputAction.search);
      await until(t, find.byType(BottomSheet));
      await t.tapAt(const Offset(20, 20));
      await settle(t);
      await until(t, find.text('Found. Tap to choose the amount.'));
      expect(
        t.widget<EditableText>(find.byType(EditableText)).focusNode.hasFocus,
        isFalse,
      );
      await stop(t);
    });

    testWidgets('without a camera counts the tries', (t) async {
      await open(t, '/scan');
      expect(find.text('The camera did not open'), findsOneWidget);
      expect(find.textContaining('Tried '), findsNothing);
      await t.tap(find.text('Try again'));
      await until(t, find.textContaining('Tried 2 times.'));
      await stop(t);
    });

    testWidgets('is found on the page when undo saved its food', (t) async {
      await open(t, '/scan');
      // Online lookup is off here.
      expect(find.text('Read on this phone. Nothing is sent.'), findsOneWidget);
      await t.enterText(find.byType(TextField), code);
      await t.testTextInput.receiveAction(TextInputAction.search);
      await until(t, find.text('Type the values'));
      await t.tap(find.text('Type the values'));
      await settle(t);
      await t.enterText(find.widgetWithText(TextField, 'Food name'), 'Bhujia');
      await t.enterText(find.byType(TextField).at(1), '500');
      await settle(t);
      await t.binding.handlePopRoute();
      await until(t, find.text('Food not saved'));
      await t.tap(find.text('Undo'));
      await settle(t);
      await t.tap(find.text('Save food'));
      await until(t, find.byType(BottomSheet));
      await t.tapAt(const Offset(20, 20));
      await until(t, find.text('Found. Tap to choose the amount.'));
      expect(find.text('Type the values'), findsNothing);
      await stop(t);
    });
  });
}
