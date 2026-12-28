// ignore_for_file: depend_on_referenced_packages, for the fake gallery

import 'dart:typed_data';

import 'package:ai_core/ai_core.dart';
import 'package:calolens/core/state.dart';
import 'package:calolens/features/food/barcode.dart';
import 'package:calolens/features/food/custom_food_screen.dart';
import 'package:calolens/features/scan/label_reader.dart';
import 'package:calolens/features/scan/scan_screen.dart';
import 'package:calolens/features/scan/table_sight.dart';
import 'package:calolens/features/scan/text_finder.dart';
import 'package:calolens/widgets/nav_bar.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_zxing/scanner.dart' as zxing;
import 'package:food_core/food_core.dart';
import 'package:go_router/go_router.dart';
import 'package:image/image.dart' as img;
import 'package:image_picker_platform_interface/image_picker_platform_interface.dart';
import 'package:material_ui/material_ui.dart';

import 'app_harness.dart';

const _code = '8901058851311';

final _grey = Pixels(
  Uint8List(64 * 64 * 4)..fillRange(0, 64 * 64 * 4, 200),
  64,
  64,
);

/// A camera that is always open and sees one grey packet.
class _Camera extends PacketCamera {
  _Camera({this.code});

  /// On a photo from the gallery.
  final String? code;
  bool open = true;
  int looks = 0;

  @override
  bool isOpen(zxing.ScannerController scanner) => open;
  @override
  Future<Pixels?> look(zxing.ScannerController scanner) async {
    looks++;
    return _grey;
  }

  @override
  Future<String?> barcodeOn(Pixels photo) async => code;
}

/// Reads the same table again and again, or the texts of a front.
class _Reader extends LabelReader {
  _Reader(this.reading, {this.words = const []});

  LabelReading reading;
  final List<PrintedText> words;
  Object? error;
  void Function()? onRead;

  /// Told once for every picture, before it is read.
  TableSight? sight;

  @override
  Future<LabelLook> readLabel(
    Pixels photo, {
    void Function(TableSight)? onSeen,
  }) async {
    onRead?.call();
    if (sight case final sight?) onSeen?.call(sight);
    return error != null
        ? throw error!
        : LabelLook(reading, table: reading.isEmpty ? null : _grey);
  }

  @override
  Future<List<PrintedText>> readText(Pixels photo) async => words;
}

class _Lookup implements ProductLookup {
  _Lookup([this.answer]);

  Food? answer;
  final codes = <String>[];

  @override
  Future<Food> find(String code) async {
    codes.add(code);
    return answer ?? (throw const LookupException(LookupProblem.notFound));
  }

  @override
  dynamic noSuchMethod(Invocation i) => super.noSuchMethod(i);
}

class _Copier implements AiProvider {
  _Copier(this.answer);

  final Object answer;
  int asked = 0;

  @override
  String get id => 'sarvam';
  @override
  Future<AiResult<PrintedLabel>> copyLabel(ImageInput image) async {
    asked++;
    // Only a JPEG leaves the phone.
    expect(image.jpeg.take(2), [0xff, 0xd8]);
    return switch (answer) {
      final PrintedLabel l => AiResult(
        l,
        const AiUsage(model: 'x', latency: Duration.zero),
      ),
      _ => throw answer,
    };
  }

  @override
  dynamic noSuchMethod(Invocation i) => super.noSuchMethod(i);
}

class _Picker extends ImagePickerPlatform {
  _Picker(this.file);

  final XFile file;

  @override
  Future<XFile?> getImageFromSource({
    required ImageSource source,
    ImagePickerOptions options = const ImagePickerOptions(),
  }) async => file;
  @override
  Future<LostDataResponse> getLostData() async => LostDataResponse.empty();
}

LabelReading _table({
  Map<LabelField, double> values = const {
    LabelField.kcal: 539,
    LabelField.protein: 6.82,
    LabelField.carbs: 53.7,
    LabelField.fat: 33,
    LabelField.sugar: 2.1,
  },
  Set<LabelField> doubts = const {},
  double? serving,
  bool liquid = false,
  bool perServing = false,
}) => LabelReading(
  {
    for (final e in values.entries)
      e.key: LabelValue(e.value, doubtful: doubts.contains(e.key)),
  },
  servingGrams: serving,
  liquid: liquid,
  perServing: perServing,
);

String _typed(WidgetTester t, String label) =>
    t.widget<TextField>(find.widgetWithText(TextField, label)).controller!.text;

/// The large number of the page.
String _kcal(WidgetTester t) => t
    .widgetList<TextField>(find.byType(TextField))
    .firstWhere((f) => f.style?.fontSize != null && f.style!.fontSize! > 30)
    .controller!
    .text;

void main() {
  late _Camera camera;
  late App app;

  setUpAll(App.loadFont);

  Future<void> open(
    WidgetTester t,
    LabelReader reader, {
    String path = '/scan',
    _Lookup? look,
    AiProvider? ai,
    String? photoCode,
    bool live = true,
  }) async {
    camera = _Camera(code: photoCode)..open = live;
    app = App(t)
      ..more = [
        packetCameraProvider.overrideWithValue(camera),
        labelReaderProvider.overrideWithValue(reader),
        productLookupProvider.overrideWithValue(look ?? _Lookup()),
        if (ai != null)
          jobAiProvider(AiJob.photo).overrideWith(
            (ref) async => ActiveAi(
              ai,
              const ProviderSetup(
                vendor: AiVendor.sarvam,
                hasKey: true,
                models: {},
                consented: true,
              ),
              'Sarvam AI',
            ),
          ),
      ];
    await app.start(size: const Size(400, 1300));
    await app.push(path);
  }

  Future<void> until(WidgetTester t, Finder f) async {
    for (var i = 0; i < 60 && f.evaluate().isEmpty; i++) {
      await app.settle();
    }
    expect(f, findsOneWidget);
  }

  Future<List<Food>> own(WidgetTester t) => app.finish(
    ProviderScope.containerOf(t.element(find.byType(Scaffold).last))
        .read(foodsProvider)
        .ownFoods(),
  );

  testWidgets('a clear table opens the form with its numbers', (t) async {
    await open(t, _Reader(_table(serving: 28)));
    await until(t, find.byType(TablePhoto));
    expect(find.text('Compare the numbers with the photo.'), findsOneWidget);
    expect(_kcal(t), '539');
    // All digits of the packet, to compare them.
    expect(_typed(t, 'Protein'), '6.82');
    expect(find.text('Check'), findsNothing);
    await t.enterText(find.widgetWithText(TextField, 'Food name'), 'Bhujia');
    await app.settle();
    await t.tap(find.text('Save food'));
    // Its amount comes next.
    await until(t, find.byType(BottomSheet));
    final food = (await own(t)).single;
    expect(food.per100g.kcal, 539);
    expect(food.per100g.protein, 6.82);
    expect(food.per100g.sugar, 2.1);
    expect(food.per100g.fiber, isNull);
    expect(food.servings.single.grams, 28);
    await app.stop();
  });

  testWidgets('a table that is seen is marked at once and stays marked', (
    t,
  ) async {
    const sight = TableSight(64, 64, TextPlace(32, 32, 40, 40, 0), []);
    final reader = _Reader(const LabelReading({}))..sight = sight;
    await open(t, reader);
    ScanVideo video() => t.widget(find.byType(ScanVideo, skipOffstage: false));
    for (var i = 0; i < 20 && video().progress.value == null; i++) {
      await t.pump(const Duration(milliseconds: 50));
    }
    // Its numbers cannot be read, and still the border does not blink.
    final before = camera.looks;
    while (camera.looks < before + 3) {
      expect(video().progress.value, isNotNull);
      expect(video().doing, 'Reading the table, hold still');
      await t.pump(const Duration(milliseconds: 50));
    }
    // The packet is gone.
    reader.sight = null;
    for (var i = 0; i < 20 && video().progress.value != null; i++) {
      await t.pump(const Duration(milliseconds: 50));
    }
    expect(video().progress.value, isNull);
    expect(video().doing, 'Barcode or nutrition table');
    // It never waits in silence.
    reader.sight = sight;
    await until(t, find.text('The table is hard to read'));
    expect(video().progress.value, isNull);
    await app.stop();
  });

  testWidgets('doubtful and missing numbers are marked until they are typed', (
    t,
  ) async {
    await open(
      t,
      _Reader(
        _table(
          values: {
            LabelField.kcal: 539,
            LabelField.protein: 6.89,
            LabelField.fat: 33,
          },
          doubts: {LabelField.kcal, LabelField.protein, LabelField.fat},
        ),
      ),
    );
    await until(t, find.byType(TablePhoto));
    expect(
      find.text('Compare with the photo. 4 numbers need a check.'),
      findsOneWidget,
    );
    expect(find.text('Check'), findsNWidgets(3));
    expect(find.text('Not read. Type it.'), findsOneWidget);
    await t.enterText(find.widgetWithText(TextField, 'Protein'), '6.8');
    await t.enterText(find.widgetWithText(TextField, 'Carbs'), '53.7');
    await app.settle();
    expect(
      find.text('Compare with the photo. 2 numbers need a check.'),
      findsOneWidget,
    );
    expect(find.text('Not read. Type it.'), findsNothing);
    await app.stop();
  });

  testWidgets('a table of one serving waits for its weight', (t) async {
    await open(
      t,
      _Reader(_table(perServing: true, doubts: LabelField.values.toSet())),
    );
    await until(t, find.byType(TablePhoto));
    expect(_kcal(t), '539');
    expect(find.text('Not read. Type it.'), findsOneWidget);
    await t.enterText(
      find.widgetWithText(TextField, '1 serving weighs'),
      '200',
    );
    await t.enterText(find.widgetWithText(TextField, 'Food name'), 'Shake');
    await app.settle();
    await t.tap(find.text('Save food'));
    await app.settle();
    expect((await own(t)).single.per100g.kcal, closeTo(269.5, 0.01));
    await app.stop();
  });

  testWidgets('a barcode that is not found leads to the table, and the food is '
      'kept under it', (t) async {
    final reader = _Reader(const LabelReading({}));
    await open(t, reader);
    await t.enterText(find.byType(TextField), _code);
    await t.testTextInput.receiveAction(TextInputAction.search);
    await until(t, find.text('Now the nutrition table'));
    reader.reading = _table();
    await until(t, find.byType(TablePhoto));
    await t.enterText(find.widgetWithText(TextField, 'Food name'), 'Bhujia');
    await app.settle();
    await t.tap(find.text('Save food'));
    await until(t, find.byType(BottomSheet));
    expect((await own(t)).single.id, labelFoodId(_code));
    await app.stop();
  });

  testWidgets('a product that is found is not replaced by its table', (
    t,
  ) async {
    final look = _Lookup(
      const Food(
        id: 'off:1',
        source: FoodSource.off,
        name: 'Bhujia',
        per100g: Nutrients(kcal: 500, protein: 7, carbs: 50, fat: 30),
      ),
    );
    await open(t, _Reader(const LabelReading({})), look: look);
    final reader = ProviderScope.containerOf(
      t.element(find.byType(Scaffold).last),
    ).read(labelReaderProvider) as _Reader;
    await t.enterText(find.byType(TextField), _code);
    await t.testTextInput.receiveAction(TextInputAction.search);
    await until(t, find.byType(BottomSheet));
    await t.tapAt(const Offset(20, 20));
    await app.settle();
    reader.reading = _table();
    await t.pump(const Duration(seconds: 3));
    await app.settle();
    expect(find.byType(TablePhoto), findsNothing);
    await t.tap(find.text('Read the table instead'));
    await until(t, find.byType(TablePhoto));
    expect(_typed(t, 'Food name'), 'Bhujia');
    await app.stop();
  });

  testWidgets('a table that stays hard to read says what is missing', (
    t,
  ) async {
    final reader = _Reader(
      _table(
        values: {LabelField.kcal: 539, LabelField.fat: 33},
        doubts: {LabelField.kcal, LabelField.fat},
      ),
    );
    await open(t, reader);
    await until(t, find.text('The table is hard to read'));
    expect(find.textContaining('Not found: Protein, Carbs.'), findsOneWidget);
    // Nobody is there to ask.
    expect(find.textContaining('Read with'), findsNothing);
    final looks = camera.looks;
    await t.pump(const Duration(seconds: 3));
    expect(camera.looks, looks);

    await t.tap(find.text('Type the values'));
    await until(t, find.byType(TablePhoto));
    expect(find.text('Check'), findsNWidgets(2));
    expect(find.text('Not read. Type it.'), findsNWidgets(2));
    await app.stop();
  });

  testWidgets('the photo goes to the provider only after a tap', (t) async {
    final ai = _Copier(
      const PrintedLabel(
        kcal: 539,
        protein: 6.8,
        carbs: 53.7,
        fat: 38,
        product: 'Bhujia',
        brand: 'Test',
      ),
    );
    await open(
      t,
      _Reader(
        _table(
          values: {LabelField.kcal: 539, LabelField.fat: 33},
          doubts: {LabelField.kcal, LabelField.fat},
        ),
      ),
      ai: ai,
    );
    await until(t, find.text('Read with Sarvam AI'));
    expect(ai.asked, 0);
    expect(find.textContaining('goes to Sarvam AI'), findsOneWidget);
    await t.ensureVisible(find.text('Read with Sarvam AI'));
    await t.tap(find.text('Read with Sarvam AI'));
    await until(t, find.byType(TablePhoto));
    expect(ai.asked, 1);
    expect(_typed(t, 'Food name'), 'Bhujia');
    // The phone read another number for the fat.
    expect(find.text('Check'), findsWidgets);
    expect(_typed(t, 'Fat'), '38');
    await app.stop();
  });

  testWidgets('a provider that fails says why, and typing stays possible', (
    t,
  ) async {
    final ai = _Copier(const AiException(AiErrorKind.network));
    await open(
      t,
      _Reader(_table(values: {LabelField.kcal: 539, LabelField.fat: 33})),
      ai: ai,
    );
    await until(t, find.text('Read with Sarvam AI'));
    await t.ensureVisible(find.text('Read with Sarvam AI'));
    await t.tap(find.text('Read with Sarvam AI'));
    await until(t, find.text('No connection'));
    expect(find.text('Type the values'), findsOneWidget);
    await app.stop();
  });

  testWidgets('a form that was left waits on the page and does not open again '
      'by itself', (t) async {
    await open(t, _Reader(_table()));
    await until(t, find.byType(TablePhoto));
    GoRouter.of(t.element(find.byType(Scaffold).last)).pop();
    await app.settle();
    await t.pump(const Duration(seconds: 3));
    await app.settle();
    expect(find.byType(TablePhoto), findsNothing);
    expect(find.text('The table is read'), findsOneWidget);
    await t.tap(find.text('The table is read'));
    await until(t, find.byType(TablePhoto));
    await app.stop();
  });

  testWidgets('a reader that fails offers the other ways, and the barcode', (
    t,
  ) async {
    final reader = _Reader(_table())..error = StateError('No model');
    await open(t, reader);
    await until(t, find.text('The table is hard to read'));
    expect(t.takeException(), isNull);
    expect(find.byType(TablePhoto), findsNothing);
    expect(find.text('Type the values'), findsOneWidget);
    reader.error = null;
    await t.tap(find.text('Try again'));
    await until(t, find.byType(TablePhoto));
    await app.stop();
  });

  testWidgets('a camera that reopens while it reads loses nothing', (t) async {
    await open(t, _Reader(_table())..onRead = () => camera.open = false);
    await until(t, find.byType(TablePhoto));
    await app.stop();
  });

  testWidgets('without the reader a barcode is still looked up', (t) async {
    final look = _Lookup(
      const Food(
        id: 'off:1',
        source: FoodSource.off,
        name: 'Bhujia',
        per100g: Nutrients(kcal: 500, protein: 7, carbs: 50, fat: 30),
      ),
    );
    await open(
      t,
      _Reader(_table())..error = StateError('No model'),
      look: look,
    );
    await until(t, find.text('The table is hard to read'));
    await t.enterText(find.byType(TextField), _code);
    await t.testTextInput.receiveAction(TextInputAction.search);
    await until(t, find.byType(BottomSheet));
    expect(look.codes, [_code]);
    await app.stop();
  });

  testWidgets('leaving while it reads opens nothing over the Diary', (t) async {
    await open(t, _Reader(const LabelReading({})));
    GoRouter.of(t.element(find.byType(Scaffold).last)).pop();
    await app.settle();
    await t.pump(const Duration(seconds: 3));
    expect(t.takeException(), isNull);
    expect(find.byType(NavBar), findsOneWidget);
    await app.stop();
  });

  testWidgets('from the food form it fills the form and logs nothing', (
    t,
  ) async {
    await open(t, _Reader(_table(liquid: true)), path: '/food/new');
    await t.enterText(find.widgetWithText(TextField, 'Food name'), 'Mango');
    await app.settle();
    await t.tap(find.text('Scan a packet'));
    await until(t, find.byType(TablePhoto));
    expect(_typed(t, 'Food name'), 'Mango');
    expect(_kcal(t), '539');
    expect(find.text('100 ml'), findsOneWidget);
    await t.tap(find.text('Save food'));
    await app.settle();
    expect(find.byType(BottomSheet), findsNothing);
    expect((await own(t)).single.name, 'Mango');
    await app.stop();
  });

  group('a photo', () {
    late ImagePickerPlatform before;
    setUp(() {
      before = ImagePickerPlatform.instance;
      final photo = img.encodePng(img.Image(width: 80, height: 80));
      ImagePickerPlatform.instance = _Picker(XFile.fromData(photo));
    });
    tearDown(() => ImagePickerPlatform.instance = before);

    testWidgets('from the gallery is read, with the barcode on it', (t) async {
      await open(t, _Reader(_table()), photoCode: _code, live: false);
      await t.tap(find.text('Gallery'));
      await until(t, find.byType(TablePhoto));
      await t.enterText(find.widgetWithText(TextField, 'Food name'), 'Sev');
      await app.settle();
      await t.tap(find.text('Save food'));
      await until(t, find.byType(BottomSheet));
      expect(find.text('Reading the photo'), findsNothing);
      expect((await own(t)).single.id, labelFoodId(_code));
      await app.stop();
    });

    testWidgets('without a table says so', (t) async {
      await open(t, _Reader(const LabelReading({})));
      await t.tap(find.text('Gallery'));
      await until(t, find.text('No nutrition table found'));
      await app.stop();
    });

    testWidgets('of the front gives the name and the picture', (t) async {
      const words = [
        PrintedText('NET WT 200 g', x: 100, y: 400, width: 90, height: 60),
        PrintedText('ALOO BHUJIA', x: 100, y: 200, width: 180, height: 50),
        PrintedText('Crispy and spicy', x: 100, y: 260, width: 90, height: 14),
      ];
      await open(t, _Reader(_table(), words: words));
      await until(t, find.byType(TablePhoto));
      await t.tap(find.bySemanticsLabel('Photo of the front'));
      for (var i = 0; i < 40 && _typed(t, 'Food name').isEmpty; i++) {
        await app.settle();
      }
      expect(_typed(t, 'Food name'), 'Aloo Bhujia');
      await t.tap(find.text('Save food'));
      await until(t, find.byType(BottomSheet));
      await app.stop();
    });
  });
}
