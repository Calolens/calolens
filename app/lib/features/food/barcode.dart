import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_zxing/scanner.dart' as zxing;
import 'package:food_core/food_core.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/db/database.dart';
import '../../core/icons.dart';
import '../../core/motion.dart';
import '../../core/state.dart';
import '../../core/text.dart';
import '../../core/theme.dart';
import '../../widgets/common.dart';
import '../../widgets/controls.dart';
import '../../widgets/surfaces.dart';
import '../log/ai_failure.dart';
import '../log/draft.dart';
import 'custom_food_screen.dart';
import 'portion_sheet.dart';

enum LookupProblem { invalid, notFound, incomplete, offline, unavailable, off }

class LookupException implements Exception {
  const LookupException(this.problem, {this.name});

  final LookupProblem problem;

  /// The product name, when only its nutrition is missing.
  final String? name;
}

/// Looks up packaged food in the phone's cache, then in Open Food Facts.
/// Only the barcode number is sent.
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
    if (!RegExp(r'^\d{8,14}$').hasMatch(barcode)) {
      throw const LookupException(LookupProblem.invalid);
    }
    final foods = _ref.read(foodsProvider);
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
  const BarcodeScreen({super.key});

  @override
  ConsumerState<BarcodeScreen> createState() => _BarcodeScreenState();
}

class _BarcodeScreenState extends ConsumerState<BarcodeScreen> {
  final _code = TextEditingController();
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

  /// The barcode that was looked up last. The camera still sees it, and it is
  /// not looked up again by itself.
  String? _seen;

  @override
  void dispose() {
    _code.dispose();
    _scanner.dispose();
    super.dispose();
  }

  void _detected(zxing.BarcodeCapture capture) {
    final code = capture.barcode.text;
    if (_busy || code == _seen || !(ModalRoute.isCurrentOf(context) ?? true)) {
      return;
    }
    Feel.add();
    _code.text = code;
    _find();
  }

  Future<void> _find() async {
    FocusScope.of(context).unfocus();
    setState(() {
      _busy = true;
      _problem = null;
      _found = null;
      _seen = _code.text.trim();
    });
    unawaited(_scanner.pause());
    try {
      final food = await ref.read(productLookupProvider).find(_code.text);
      if (!mounted) return;
      setState(() {
        _busy = false;
        _found = food;
      });
      await _portion(food);
    } on LookupException catch (e) {
      if (mounted) {
        setState(() {
          _busy = false;
          _problem = e;
        });
        showTop(context);
      }
    }
    // Ready for the next product without a tap.
    if (mounted) unawaited(_scanner.resume());
  }

  Future<void> _portion(Food food) async {
    final r = await showPortionSheet(context, food);
    if (r != null && mounted) {
      context.pop([DraftItem.pick(food, r.$1, Origin.barcode, fat: r.$2)]);
    }
  }

  Future<void> _addOwn() async {
    final f = await context.push<Food>(
      '/food/new',
      extra: FoodSeed(name: _problem?.name),
    );
    if (f != null && mounted) await _portion(f);
  }

  Future<void> _turnOn() async {
    await ref
        .read(settingsProvider.notifier)
        .change((s) => s.copyWith(barcodeLookup: true));
    if (mounted) await _find();
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l, problem = _problem?.problem, found = _found;
    final size = MediaQuery.sizeOf(context);
    final told = found != null || problem != null;
    final low =
        size.height < 700 ||
        size.width > 500 ||
        MediaQuery.viewInsetsOf(context).bottom > 0;
    return AppPage(
      title: l.barcodeTitle,
      children: [
        AnimatedContainer(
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
            color: Hue.bone,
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
        const SizedBox(height: Gap.x13),
        if (found != null)
          Padding(
            padding: const EdgeInsets.only(bottom: Gap.x13),
            child: Semantics(
              button: true,
              child: RowTile(
                icon: AppIcons.check,
                title: found.title,
                note: l.chooseAmount,
                onTap: () => _portion(found),
              ),
            ),
          )
        else if (problem != null && problem != LookupProblem.invalid)
          Padding(
            padding: const EdgeInsets.only(bottom: Gap.x13),
            child: _problemCard(problem),
          ),
        // A whole barcode has to fit beside the button.
        MediaQuery.withClampedTextScaling(
          maxScaleFactor: 1.35,
          child: TextField(
            controller: _code,
            enabled: !_busy,
            keyboardType: TextInputType.number,
            textInputAction: TextInputAction.search,
            maxLength: 14,
            decoration: InputDecoration(
              labelText: l.barcodeNumber,
              hintText: l.barcodeDigits,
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
                      padding: const EdgeInsets.only(right: Gap.x7),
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
            }),
            onSubmitted: (v) => v.isEmpty ? null : _find(),
          ),
        ),
        if (problem == LookupProblem.invalid)
          Padding(
            padding: const EdgeInsets.fromLTRB(Gap.x18, Gap.x9, Gap.x18, 0),
            child: Semantics(
              liveRegion: true,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: Gap.x9,
                children: [
                  const Icon(AppIcons.warning, size: 21),
                  Expanded(
                    child: Text(
                      l.barcodeInvalid,
                      style: context.text.bodyMedium,
                    ),
                  ),
                ],
              ),
            ),
          ),
        const SizedBox(height: Gap.x18),
        Text(
          l.barcodePrivacy,
          textAlign: TextAlign.center,
          style: context.text.bodySmall,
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
        text: l.barcodeOffline,
        steps: [again, own],
      ),
      LookupProblem.unavailable => ProblemCard(
        title: l.failedOther,
        text: l.barcodeUnavailable,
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
      errorBuilder: (_, e) => Padding(
        padding: const EdgeInsets.all(Gap.x18),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Flexible(
              child: SingleChildScrollView(
                child: Text(
                  e is zxing.CameraPermissionException
                      ? l.scannerDenied
                      : l.scannerFailed,
                  textAlign: TextAlign.center,
                  style: context.text.bodyMedium,
                ),
              ),
            ),
            const SizedBox(height: Gap.x13),
            OutlinedButton.icon(
              style: smallPill,
              onPressed: () => unawaited(controller.start()),
              icon: const Icon(AppIcons.camera),
              label: Text(l.tryAgain),
            ),
          ],
        ),
      ),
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
                    alignment: Alignment.topRight,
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
        ..drawPath(shape, _line(Hue.carbon, 1));
    }
    const arm = Gap.x31;
    final bend = Radii.card.topLeft;
    final path = Path();
    for (final (p, x, y) in [
      (window.topLeft, 1.0, 1.0),
      (window.topRight, -1.0, 1.0),
      (window.bottomRight, -1.0, -1.0),
      (window.bottomLeft, 1.0, -1.0),
    ]) {
      path
        ..moveTo(p.dx, p.dy + arm * y)
        ..lineTo(p.dx, p.dy + bend.y * y)
        ..arcToPoint(
          Offset(p.dx + bend.x * x, p.dy),
          radius: bend,
          clockwise: x == y,
        )
        ..lineTo(p.dx + arm * x, p.dy);
    }
    // White with a dark edge, to be seen on any package.
    canvas
      ..drawPath(path, _line(Hue.carbon, 6))
      ..drawPath(path, _line(Hue.white, 4));
  }

  Paint _line(Color color, double width) => Paint()
    ..color = color
    ..style = PaintingStyle.stroke
    ..strokeCap = StrokeCap.round
    ..strokeWidth = width;

  @override
  bool shouldRepaint(_WindowPainter old) =>
      window != old.window || code != old.code;
}

class _Says extends StatelessWidget {
  const _Says(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Tag(text, icon: AppIcons.barcode);
}
