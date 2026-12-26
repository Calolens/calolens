// ignore_for_file: depend_on_referenced_packages, for the two fake plugins

import 'dart:async';
import 'dart:io';

import 'package:ai_core/ai_core.dart';
import 'package:calolens/core/bootstrap.dart';
import 'package:calolens/core/db/database.dart';
import 'package:calolens/core/settings.dart';
import 'package:calolens/core/state.dart';
import 'package:calolens/features/food/barcode.dart';
import 'package:calolens/features/quick_match/quick_match.dart';
import 'package:calolens/main.dart';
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

Future<void> settle(WidgetTester t, {int quietFor = 4}) async {
  for (var i = 0, quiet = 0; i < 150 && quiet < quietFor; i++) {
    await t.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 5)),
    );
    await t.pump(const Duration(milliseconds: 100));
    quiet = t.binding.hasScheduledFrame ? 0 : quiet + 1;
  }
}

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
  Future<void> cancel(String recorderId) async {}
  @override
  Future<void> dispose(String recorderId) async {}
  @override
  Future<bool> isRecording(String recorderId) async => true;
  @override
  Future<bool> isPaused(String recorderId) async => false;
  @override
  Future<Amplitude> getAmplitude(String recorderId) async =>
      Amplitude(current: -20, max: 0);
  @override
  Stream<RecordState> onStateChanged(String recorderId) =>
      Stream.value(RecordState.record);
  @override
  dynamic noSuchMethod(Invocation i) => super.noSuchMethod(i);
}

/// Hears [words], and fails to find foods.
class FakeProvider implements AiProvider, Transcriber {
  FakeProvider({this.words, this.photo});

  final String? words;
  final MealItems? photo;

  @override
  String get id => 'sarvam';
  @override
  Transcriber get transcriber => this;
  @override
  dynamic noSuchMethod(Invocation i) => switch (i.memberName) {
    #transcribe => _hear(),
    #fromPhoto when photo != null => _see(),
    #fromText || #fromPhoto => _fail(),
    _ => super.noSuchMethod(i),
  };

  Future<AiResult<String>> _hear() async => words == null
      ? throw const AiException(AiErrorKind.noSpeech)
      : AiResult(words!, const AiUsage(model: 'x', latency: Duration.zero));
  Future<AiResult<MealItems>> _see() async =>
      AiResult(photo!, const AiUsage(model: 'x', latency: Duration.zero));
  Future<AiResult<MealItems>> _fail() async =>
      throw const AiException(AiErrorKind.network);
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

  @override
  Future<Food> find(String code) async {
    codes.add(code);
    final a = answer;
    return a is Food ? a : throw a;
  }
}

class Ready extends QuickMatchModel {
  @override
  QuickMatchState build() => QuickMatchReady(File('x'));
}

void main() {
  late AppDatabase db;
  late PackDatabase pack;
  late Directory own;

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
          appDataProvider.overrideWithValue(
            AppData(
              db: db,
              pack: pack,
              settings: AppSettings(
                onboarded: true,
                barcodeLookup: false,
                providerId: ai == null ? null : 'sarvam',
              ),
              dir: own,
            ),
          ),
          secretsProvider.overrideWithValue(MemorySecrets()),
          if (ai != null)
            activeAiProvider.overrideWith(
              (ref) async => ActiveAi(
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
    for (final close in [db.close(), pack.close()]) {
      var done = false;
      close.whenComplete(() => done = true).ignore();
      for (var i = 0; i < 100 && !done; i++) {
        await settle(t);
      }
      expect(done, isTrue);
    }
  }

  String words(WidgetTester t) =>
      t.widget<TextField>(find.byType(TextField)).controller!.text;

  group('speaking', () {
    late FakeMic mic;
    setUp(() {
      mic = FakeMic(File('${own.path}/meal.wav'));
      RecordPlatform.instance = mic;
    });

    Future<void> speak(WidgetTester t, String button) async {
      await settle(t);
      await t.tap(find.text(button));
      await until(t, find.text('Done'));
      await t.tap(find.text('Done'));
      await until(t, find.byType(TextField));
      await settle(t);
    }

    testWidgets('takes the place of older speech, and adds to typed words', (
      t,
    ) async {
      await open(t, '/speak', ai: FakeProvider(words: '2 idli'));
      await speak(t, 'Tap and talk');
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
      await open(t, '/speak', ai: FakeProvider());
      mic.opening = Completer();
      await t.tap(find.text('Tap and talk'));
      await t.pump();
      expect(find.text('One moment'), findsOneWidget);
      await t.tap(find.text('One moment'));
      await t.pump();
      mic.opening!.complete();
      await settle(t);
      await until(t, find.text('Listening. Tap to stop.'));
      expect(mic.starts, 1);
      // A timer that is still running would fail the test here.
      await stop(t);
    });

    testWidgets('leaving before the microphone answers starts nothing', (
      t,
    ) async {
      await open(t, '/speak', ai: FakeProvider());
      mic.opening = Completer();
      await t.tap(find.text('Tap and talk'));
      await t.pump();
      await t.binding.handlePopRoute();
      await settle(t);
      mic.opening!.complete();
      await settle(t);
      expect(mic.starts, 0);
      await stop(t);
    });

    testWidgets('silence and a lost recording are told', (t) async {
      await open(t, '/speak', ai: FakeProvider());
      await speak(t, 'Tap and talk');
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
        calls.add(c.method);
        return null;
      });
      addTearDown(() => messenger.setMockMethodCallHandler(phone, null));
      RecordPlatform.instance = FakeMic(mic.file, allowed: false);
      await open(t, '/speak', ai: FakeProvider());
      await t.tap(find.text('Tap and talk'));
      await until(t, find.text('The microphone is off'));
      await t.tap(find.text('Open phone settings'));
      await settle(t);
      expect(calls, ['openSettings']);
      expect(find.text('Tap and talk'), findsOneWidget);
      await stop(t);
    });
  });

  group('a photo', () {
    final photo = XFile.fromData(
      img.encodeJpg(img.Image(width: 64, height: 64)),
    );

    testWidgets('that cannot be read leaves the buttons working', (t) async {
      final picker = FakePicker(() async => Unreadable());
      ImagePickerPlatform.instance = picker;
      await open(t, '/photo');
      await t.tap(find.text('Camera'));
      await until(t, find.text('This file is not a photo the app can read.'));
      await t.tap(find.text('Gallery'));
      await settle(t);
      expect(picker.calls, 2);
      await stop(t);
    });

    testWidgets('is asked for once, whatever the number of taps', (t) async {
      final answer = Completer<XFile?>();
      final picker = FakePicker(() => answer.future);
      ImagePickerPlatform.instance = picker;
      await open(t, '/photo');
      await t.tap(find.text('Camera'));
      await t.tap(find.text('Gallery'));
      await settle(t);
      expect(picker.calls, 1);
      answer.complete(null);
      await settle(t);
      expect(find.text('The camera did not open'), findsNothing);
      picker.pick = () async =>
          throw PlatformException(code: 'camera_access_denied');
      await t.tap(find.text('Camera'));
      await until(t, find.text('The camera is off'));
      expect(find.text('Open phone settings'), findsOneWidget);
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
      await t.tap(find.text('Camera'));
      await until(t, find.text('Find foods'));
      await t.tap(find.text('Find foods'));
      await until(t, find.text('No food found'));
      expect(find.text('Find foods'), findsNothing);
      expect(find.text('Search foods'), findsOneWidget);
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
      await t.tap(find.text('Camera'));
      await until(t, find.text('Find foods'));
      await t.tap(find.text('Find foods'));
      await until(t, find.text('No connection'));
      await t.tap(find.text('Suggest on this phone'));
      await until(t, find.text('Which one is it?'));
      expect(find.text('None of these? Search'), findsOneWidget);
      expect(find.textContaining('The photo goes to'), findsNothing);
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
        '/barcode',
        overrides: [productLookupProvider.overrideWithValue(look)],
      );
      scan(t);
      await until(t, find.text('Not found'));
      scan(t);
      await settle(t);
      expect(look.codes, [code]);
      await t.enterText(find.byType(TextField), '');
      scan(t);
      await until(t, find.text('Not found'));
      expect(look.codes, [code, code]);

      // Not while another number is being typed.
      await t.enterText(find.byType(TextField), '89');
      scan(t);
      await settle(t);
      expect(look.codes, hasLength(2));
      await stop(t);
    });

    testWidgets('that is too short keeps the keyboard, and spaces are fine', (
      t,
    ) async {
      final look = FakeLookup(StateError('The database is closed'));
      await open(
        t,
        '/barcode',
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
      await open(t, '/barcode');
      await t.enterText(find.byType(TextField), code);
      await t.testTextInput.receiveAction(TextInputAction.search);
      // Online lookup is off here.
      await until(t, find.text('Add from the label'));
      await t.tap(find.text('Add from the label'));
      await settle(t);
      await t.enterText(find.widgetWithText(TextField, 'Food name'), 'Bhujia');
      await t.enterText(find.byType(TextField).at(1), '500');
      await settle(t);
      await t.tap(find.text('Save food'));
      await settle(t);
      await t.tapAt(const Offset(20, 20));
      await settle(t);
      expect(find.text('Bhujia'), findsOneWidget);
      expect(find.text('Add from the label'), findsNothing);

      await t.enterText(find.byType(TextField), '');
      scan(t);
      await until(t, find.byType(BottomSheet));
      await stop(t);
    });
  });
}
