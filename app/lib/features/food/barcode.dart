import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_zxing/scanner.dart' as zxing;
import 'package:food_core/food_core.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/diary.dart';
import '../../core/db/database.dart';
import '../../core/icons.dart';
import '../../core/motion.dart';
import '../../core/state.dart';
import '../../core/text.dart';
import '../../core/theme.dart';
import '../../widgets/common.dart';
import '../../widgets/controls.dart';
import '../../widgets/finder.dart';
import '../../widgets/signed_line.dart';
import '../../widgets/surfaces.dart';
import '../log/ai_failure.dart';
import '../log/draft.dart';
import 'custom_food_screen.dart';
import 'portion_sheet.dart';

enum LookupProblem {
  invalid,
  notFound,
  incomplete,
  offline,
  unavailable,
  busy,
  off,
}

class LookupException implements Exception {
  const LookupException(this.problem, {this.name});

  final LookupProblem problem;

  /// The product name, when only its nutrition is missing.
  final String? name;
}

bool isBarcode(String code) => RegExp(r'^\d{8,14}$').hasMatch(code);

/// Where a food copied from the label of a packet is kept, so that the next
/// scan finds it.
String labelFoodId(String barcode) => 'user:code-$barcode';

/// Looks up packaged food in the phone's cache, then in Open Food Facts.
/// Only the barcode number or the search word is sent.
class ProductLookup {
  ProductLookup(this._ref, {Dio? dio})
    : _dio =
          dio ??
          Dio(
            BaseOptions(
              baseUrl: 'https://world.openfoodfacts.org/api/v2/product/',
              connectTimeout: const Duration(seconds: 15),
              receiveTimeout: const Duration(seconds: 20),
              headers: {'User-Agent': 'CaloLens/$appVersion (open source app)'},
              validateStatus: (s) => s == 200 || s == 404,
            ),
          );

  final Ref _ref;
  final Dio _dio;

  static const _fields =
      'product_name,product_name_en,brands,nutriments,serving_quantity,'
      'serving_quantity_unit';

  Future<Food> find(String code) async {
    final barcode = code.trim();
    if (!isBarcode(barcode)) {
      throw const LookupException(LookupProblem.invalid);
    }
    final foods = _ref.read(foodsProvider);
    // The user's own values come first. A deleted food is not among them.
    final id = labelFoodId(barcode);
    for (final f in await foods.ownFoods()) {
      if (f.id == id) return f;
    }
    final cached = await foods.product(barcode);
    if (cached != null) return cached.toFood();
    if (!_ref.read(settingsProvider).barcodeLookup) {
      throw const LookupException(LookupProblem.off);
    }

    final Response<Object?> r;
    try {
      r = await _dio.get<Object?>(
        '$barcode.json',
        queryParameters: {'fields': _fields},
      );
    } on DioException catch (e) {
      throw LookupException(
        e.type == DioExceptionType.badResponse
            ? LookupProblem.unavailable
            : LookupProblem.offline,
      );
    }
    final data = r.data;
    if (r.statusCode == 404 || data is! Map || data['product'] is! Map) {
      throw const LookupException(LookupProblem.notFound);
    }
    final row = parseProduct(barcode, data['product'] as Map<Object?, Object?>);
    await foods.saveProduct(row);
    return row.toFood();
  }

  /// When the latest searches were sent. Open Food Facts allows ten a minute.
  final _sent = <DateTime>[];
  static const _mostSearches = 8;

  /// Fewer products from India than this, and the whole world is asked too.
  static const _enough = 4;

  /// Finds products by name, those sold in India first. Nothing is kept until
  /// one is chosen.
  Future<List<OffProductRow>> search(String words) async {
    if (!_ref.read(settingsProvider).barcodeLookup) {
      throw const LookupException(LookupProblem.off);
    }
    final found = await _search('in', words);
    if (found.length < _enough) {
      try {
        for (final e in (await _search('world', words)).entries) {
          found.putIfAbsent(e.key, () => e.value);
        }
      } on LookupException {
        if (found.isEmpty) rethrow;
      }
    }
    return found.values.take(12).toList();
  }

  /// The complete products of one country, by brand, name and calories.
  Future<Map<String, OffProductRow>> _search(
    String country,
    String words,
  ) async {
    final now = _ref.read(clockProvider)();
    _sent.removeWhere((t) => now.difference(t).inSeconds >= 60);
    if (_sent.length >= _mostSearches) {
      throw const LookupException(LookupProblem.busy);
    }
    _sent.add(now);
    final Response<Object?> r;
    try {
      r = await _dio.get<Object?>(
        'https://$country.openfoodfacts.org/cgi/search.pl',
        queryParameters: {
          'search_terms': words,
          'search_simple': 1,
          'action': 'process',
          'json': 1,
          'page_size': 24,
          // The ones that most people scanned come first.
          'sort_by': 'unique_scans_n',
          'fields': 'code,$_fields',
        },
      );
    } on DioException catch (e) {
      throw LookupException(switch (e.response?.statusCode) {
        429 || 503 => LookupProblem.busy,
        null => LookupProblem.offline,
        _ => LookupProblem.unavailable,
      });
    }
    // When it is overloaded it answers with a web page.
    final data = r.data;
    if (data is! Map || data['products'] is! List) {
      throw const LookupException(LookupProblem.busy);
    }
    final found = <String, OffProductRow>{};
    for (final p in (data['products'] as List).whereType<Map>()) {
      final code = '${p['code'] ?? ''}';
      if (!isBarcode(code)) continue;
      try {
        final row = parseProduct(code, p);
        // The same product often has several barcodes.
        found.putIfAbsent(
          '${row.brand}|${row.name}|${row.kcal.round()}'.toLowerCase(),
          () => row,
        );
      } on LookupException {
        // A product without all its values is no use here.
      }
    }
    return found;
  }
}

/// Reads an Open Food Facts product. Volunteers type these in, so nothing
/// implausible is accepted.
OffProductRow parseProduct(String barcode, Map<Object?, Object?> p) {
  String? text(Object? v) =>
      v is String && v.trim().isNotEmpty ? v.trim() : null;
  double? number(Object? v) {
    final n = v is num
        ? v.toDouble()
        : (v is String ? double.tryParse(v) : null);
    return n != null && n.isFinite && n >= 0 ? n : null;
  }

  final name = text(p['product_name']) ?? text(p['product_name_en']);
  final n = p['nutriments'];
  double? per100(String k) => n is Map ? number(n['${k}_100g']) : null;
  final kj = per100('energy');
  final kcal = per100('energy-kcal') ?? (kj == null ? null : kj / 4.184);
  final protein = per100('proteins');
  final carbs = per100('carbohydrates'), fat = per100('fat');
  if (name == null ||
      kcal == null ||
      protein == null ||
      carbs == null ||
      fat == null) {
    throw LookupException(LookupProblem.incomplete, name: name);
  }
  final sodium = per100('sodium'), serving = number(p['serving_quantity']);
  final values = Nutrients(
    kcal: kcal,
    protein: protein,
    carbs: carbs,
    fat: fat,
    fiber: per100('fiber'),
    sugar: per100('sugars'),
    satFat: per100('saturated-fat'),
    sodiumMg: sodium == null ? null : sodium * 1000,
  );
  if (!values.isPlausiblePer100g) {
    throw LookupException(LookupProblem.incomplete, name: name);
  }
  return OffProductRow(
    barcode: barcode,
    name: name.length > 120 ? name.substring(0, 120) : name,
    brand: text(p['brands'])?.split(',').first.trim(),
    servingGrams: serving != null && serving >= 1 && serving <= 2000
        ? serving
        : null,
    fetchedAt: DateTime.now(),
    kcal: values.kcal,
    protein: values.protein,
    carbs: values.carbs,
    fat: values.fat,
    fiber: values.fiber,
    sugar: values.sugar,
    satFat: values.satFat,
    sodiumMg: values.sodiumMg,
  );
}

final productLookupProvider = Provider<ProductLookup>(ProductLookup.new);

/// Scans as soon as it opens, or accepts a typed barcode. Pops with a list of
/// one [DraftItem].
class BarcodeScreen extends ConsumerStatefulWidget {
  const BarcodeScreen({required this.slot, super.key});

  final MealSlot slot;

  @override
  ConsumerState<BarcodeScreen> createState() => _BarcodeScreenState();
}

class _BarcodeScreenState extends ConsumerState<BarcodeScreen> {
  final _code = TextEditingController();
  final _field = FocusNode();
  final _scanner = zxing.ScannerController(
    formats: {
      zxing.BarcodeFormat.ean13,
      zxing.BarcodeFormat.ean8,
      zxing.BarcodeFormat.upcA,
      zxing.BarcodeFormat.upcE,
    },
    // Clear of the light on the right and the tag at the bottom.
    scanWindow: const zxing.ScanWindow.centered(
      width: 0.6,
      aspectRatio: 1.8,
      alignment: Alignment(0, -0.4),
    ),
  );
  bool _busy = false;
  LookupException? _problem;

  /// The product of the last barcode, kept when its amount was not chosen.
  Food? _found;

  /// The barcode that was looked up last.
  String? _seen;

  /// How many times in a row this barcode, and the camera, failed.
  int _tries = 0, _cameraTries = 1;

  @override
  void dispose() {
    _code.dispose();
    _field.dispose();
    _scanner.dispose();
    super.dispose();
  }

  /// The scanner tells of a code again once it was out of the picture for a
  /// second.
  void _detected(zxing.BarcodeCapture capture) {
    final code = capture.barcode.text;
    // Nothing new while its answer is on the page, or while another number is
    // being typed.
    final known =
        code == _seen &&
        (_code.text == code || _field.hasFocus && _code.text.isNotEmpty);
    if (_busy || known || !(ModalRoute.isCurrentOf(context) ?? true)) return;
    Feel.found();
    _code.text = code;
    _find();
  }

  Future<void> _find() async {
    final code = _code.text;
    if (!isBarcode(code)) {
      // The keyboard stays, to correct it.
      _field.requestFocus();
      return setState(() {
        _problem = const LookupException(LookupProblem.invalid);
        _found = null;
      });
    }
    // Not the scope, which would bring the keyboard back after the sheet.
    _field.unfocus();
    if (code != _seen) _tries = 0;
    setState(() {
      _busy = true;
      _problem = null;
      _found = null;
      _seen = code;
    });
    unawaited(_scanner.pause());
    Food? food;
    LookupException? problem;
    try {
      food = await ref.read(productLookupProvider).find(code);
    } on LookupException catch (e) {
      problem = e;
    } on Object {
      problem = const LookupException(LookupProblem.unavailable);
    }
    if (!mounted || leftPage(this)) return;
    if (problem != null) Feel.stop();
    setState(() {
      _busy = false;
      _found = food;
      _problem = problem;
      _tries = problem == null ? 0 : _tries + 1;
    });
    try {
      food == null ? showTop(context) : await _portion(food);
    } finally {
      // Ready for the next product without a tap.
      if (mounted) unawaited(_scanner.resume());
    }
  }

  Future<void> _portion(Food food) async {
    final l = context.l;
    final r = await showPortionSheet(
      context,
      food,
      action: l.addTo(l.slot(widget.slot).toLowerCase()),
      saves: true,
    );
    if (r != null && mounted) {
      context.pop([DraftItem.pick(food, r.$1, Origin.barcode, fat: r.$2)]);
    }
  }

  Future<void> _addOwn() async {
    final code = _seen!;
    // The page may show another barcode by the time the food is saved.
    Future<void> use(Food f) async {
      if (!mounted) return;
      if (_code.text == code) {
        setState(() {
          _found = f;
          _problem = null;
        });
      }
      await _portion(f);
    }

    final f = await context.push<Food>(
      '/food/new',
      extra: FoodSeed(id: labelFoodId(code), name: _problem?.name, onLate: use),
    );
    if (f != null) await use(f);
  }

  Future<void> _turnOn() async {
    await ref
        .read(settingsProvider.notifier)
        .change((s) => s.copyWith(barcodeLookup: true));
    _tries = 0;
    if (mounted) await _find();
  }

  Future<void> _reopenCamera() async {
    await _scanner.start();
    if (!mounted) return;
    final failed = _scanner.value.status == zxing.ScannerStatus.error;
    setState(() => _cameraTries = failed ? _cameraTries + 1 : 1);
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l, problem = _problem?.problem, found = _found;
    final size = MediaQuery.sizeOf(context);
    final told = found != null || problem != null;
    final online = ref.watch(settingsProvider.select((s) => s.barcodeLookup));
    final low =
        size.height < 700 ||
        size.width > 500 ||
        MediaQuery.viewInsetsOf(context).bottom > 0;
    return AppPage(
      title: l.barcodeTitle,
      children: [
        ValueListenableBuilder(
          valueListenable: _scanner,
          builder: (context, state, _) {
            final closed = state.status == zxing.ScannerStatus.error;
            // One card at a time: what was just looked up comes first.
            final card = found != null
                ? RowTile(
                    icon: AppIcons.check,
                    title: found.title,
                    note: l.barcodeFoundNote,
                    onTap: () => _portion(found),
                  )
                : problem != null && problem != LookupProblem.invalid
                ? _problemCard(problem)
                : closed
                ? _cameraCard(state.error)
                : null;
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Kept while it is closed, so that it opens by itself when
                // the camera was allowed in the phone's settings.
                Offstage(
                  offstage: closed,
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: Gap.x13),
                    child: AnimatedContainer(
                      duration: Motion.of(context, Motion.move),
                      curve: Motion.curve,
                      // Lower when there is something to read below it.
                      height: told
                          ? 190
                          : context.largeText
                          ? 250
                          : low
                          ? 190
                          : 320,
                      clipBehavior: Clip.antiAlias,
                      decoration: const BoxDecoration(
                        color: Hue.white,
                        borderRadius: Radii.card,
                      ),
                      foregroundDecoration: const BoxDecoration(
                        borderRadius: Radii.card,
                        border: Border.fromBorderSide(hairline),
                      ),
                      child: _Camera(
                        controller: _scanner,
                        onDetect: _detected,
                        doing: _busy ? l.lookingUp : l.pointAtBarcode,
                      ),
                    ),
                  ),
                ),
                if (card != null)
                  Padding(
                    padding: const EdgeInsets.only(bottom: Gap.x13),
                    child: card,
                  ),
              ],
            );
          },
        ),
        // A whole barcode has to fit beside the button.
        MediaQuery.withClampedTextScaling(
          maxScaleFactor: 1.35,
          child: TextField(
            controller: _code,
            focusNode: _field,
            readOnly: _busy,
            keyboardType: TextInputType.number,
            textInputAction: TextInputAction.search,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            maxLength: 14,
            decoration: InputDecoration(
              // Long in some languages, and there is only one line.
              label: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(l.barcodeNumber),
              ),
              hint: FittedBox(
                fit: BoxFit.scaleDown,
                alignment: AlignmentDirectional.centerStart,
                child: Text(l.barcodeDigits),
              ),
              counterText: '',
              suffixIcon: _busy
                  ? const Padding(
                      padding: EdgeInsets.all(Gap.x18),
                      child: SizedBox.square(
                        dimension: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      ),
                    )
                  : Padding(
                      padding: const EdgeInsetsDirectional.only(end: Gap.x7),
                      child: CircleButton(
                        icon: AppIcons.search,
                        label: l.lookUp,
                        filled: _code.text.isNotEmpty,
                        bare: true,
                        onTap: _code.text.isEmpty ? null : _find,
                      ),
                    ),
            ),
            onChanged: (_) => setState(() {
              _problem = null;
              _found = null;
              _tries = 0;
            }),
            onEditingComplete: () =>
                _code.text.isEmpty ? _field.unfocus() : _find(),
          ),
        ),
        if (problem == LookupProblem.invalid)
          Padding(
            padding: const EdgeInsets.fromLTRB(Gap.x18, Gap.x9, Gap.x18, 0),
            child: Semantics(
              liveRegion: true,
              child: SignedLine(AppIcons.warning, l.barcodeInvalid),
            ),
          ),
        const SizedBox(height: Gap.x18),
        Text(
          online ? l.barcodePrivacy : l.barcodeStays,
          textAlign: TextAlign.center,
          style: context.text.bodySmall,
        ),
      ],
    );
  }

  Widget _cameraCard(zxing.ScannerException? error) {
    final l = context.l;
    final denied = error is zxing.CameraPermissionException;
    return ProblemCard(
      title: denied ? l.noCamera : l.cameraClosed,
      text: l.again(_cameraTries, denied ? l.scannerDenied : l.scannerFailed),
      steps: [
        if (denied) phoneSettingsStep(context),
        (
          icon: AppIcons.camera,
          label: l.tryAgain,
          onTap: () => unawaited(_reopenCamera()),
        ),
      ],
    );
  }

  Widget _problemCard(LookupProblem problem) {
    final l = context.l;
    final own = (
      icon: AppIcons.edit,
      label: l.addFromLabel,
      onTap: () => unawaited(_addOwn()),
    );
    final again = (
      icon: AppIcons.repeat,
      label: l.tryAgain,
      onTap: () => unawaited(_find()),
    );
    final name = _problem?.name;
    return switch (problem) {
      LookupProblem.offline => ProblemCard(
        icon: AppIcons.offline,
        title: l.failedNetwork,
        text: l.again(_tries, l.barcodeOffline),
        steps: [again, own],
      ),
      LookupProblem.unavailable || LookupProblem.busy => ProblemCard(
        title: l.failedOther,
        text: l.again(_tries, l.barcodeUnavailable),
        steps: [again, own],
      ),
      LookupProblem.off => ProblemCard(
        icon: AppIcons.lock,
        title: l.barcodeOffTitle,
        text: l.barcodeOff,
        steps: [
          (
            icon: AppIcons.globe,
            label: l.barcodeTurnOn,
            onTap: () => unawaited(_turnOn()),
          ),
          own,
        ],
      ),
      LookupProblem.incomplete => ProblemCard(
        title: name ?? l.barcodeNoValues,
        text: l.barcodeIncomplete,
        steps: [own],
      ),
      LookupProblem.notFound || LookupProblem.invalid => ProblemCard(
        title: l.barcodeNotFoundTitle,
        text: l.barcodeNotFound,
        steps: [own],
      ),
    };
  }
}

/// The live camera, with a tag that says what it is doing.
class _Camera extends StatelessWidget {
  const _Camera({
    required this.controller,
    required this.onDetect,
    required this.doing,
  });

  final zxing.ScannerController controller;
  final void Function(zxing.BarcodeCapture) onDetect;
  final String doing;

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    return zxing.BarcodeScanner(
      controller: controller,
      // It draws no glass here, and would measure frames to decide on it.
      theme: const zxing.ScannerTheme(blur: false, scrimBlur: false),
      onDetect: onDetect,
      overlayBuilder: (_, layout) => IgnorePointer(
        child: CustomPaint(
          painter: _WindowPainter(
            layout.scanWindow,
            layout.barcodes.firstOrNull?.corners,
          ),
        ),
      ),
      placeholderBuilder: (_) => Center(child: _Says(l.cameraStarting)),
      // The page shows a card in its place.
      errorBuilder: (_, _) => const SizedBox.shrink(),
      foregroundBuilder: (_, layout) => layout.previewRect == null
          ? const SizedBox.shrink()
          : Stack(
              children: [
                Align(
                  alignment: Alignment.bottomCenter,
                  child: Padding(
                    padding: const EdgeInsets.all(Gap.x13),
                    child: Semantics(liveRegion: true, child: _Says(doing)),
                  ),
                ),
                if (layout.state.torch != zxing.TorchState.unavailable)
                  Align(
                    alignment: AlignmentDirectional.topEnd,
                    child: Padding(
                      padding: const EdgeInsets.all(Gap.x7),
                      child: CircleButton(
                        icon: AppIcons.idea,
                        label: layout.state.torch == zxing.TorchState.on
                            ? l.lightOff
                            : l.lightOn,
                        color: layout.state.torch == zxing.TorchState.on
                            ? Hue.yellow
                            : Hue.white,
                        onTap: () => unawaited(controller.toggleTorch()),
                      ),
                    ),
                  ),
              ],
            ),
    );
  }
}

/// The corners of the window, and a yellow sticker over the barcode found.
class _WindowPainter extends CustomPainter {
  _WindowPainter(this.window, this.code);

  final Rect window;
  final List<Offset>? code;

  @override
  void paint(Canvas canvas, Size size) {
    if (code != null) {
      final shape = Path()..addPolygon(code!, true);
      canvas
        ..drawPath(shape, Paint()..color = Hue.yellow.withValues(alpha: 0.6))
        ..drawPath(
          shape,
          Paint()
            ..color = Hue.carbon
            ..style = PaintingStyle.stroke
            ..strokeWidth = 1,
        );
    }
    paintFinder(canvas, window, arm: Gap.x31, onVideo: true);
  }

  @override
  bool shouldRepaint(_WindowPainter old) =>
      window != old.window || code != old.code;
}

class _Says extends StatelessWidget {
  const _Says(this.text);

  final String text;

  @override
  Widget build(BuildContext context) =>
      Tag(text, icon: AppIcons.barcode, outlined: true);
}
