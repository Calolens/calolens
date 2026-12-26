import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_zxing/scanner.dart' as zxing;
import 'package:food_core/food_core.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/db/database.dart';
import '../../core/icons.dart';
import '../../core/state.dart';
import '../../core/text.dart';
import '../../core/theme.dart';
import '../../widgets/common.dart';
import '../../widgets/surfaces.dart';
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

/// Scans or accepts a typed barcode. Pops with a list of one [DraftItem].
class BarcodeScreen extends ConsumerStatefulWidget {
  const BarcodeScreen({super.key});

  @override
  ConsumerState<BarcodeScreen> createState() => _BarcodeScreenState();
}

class _BarcodeScreenState extends ConsumerState<BarcodeScreen> {
  final _code = TextEditingController();
  bool _busy = false;
  LookupException? _problem;

  @override
  void dispose() {
    _code.dispose();
    super.dispose();
  }

  Future<void> _scan() async {
    darkPageOpen.value = true;
    final code = await zxing
        .scanBarcode(
          context,
          formats: {
            zxing.BarcodeFormat.ean13,
            zxing.BarcodeFormat.ean8,
            zxing.BarcodeFormat.upcA,
            zxing.BarcodeFormat.upcE,
          },
        )
        .whenComplete(() => darkPageOpen.value = false);
    if (code == null || !mounted) return;
    _code.text = code.text;
    await _find();
  }

  Future<void> _find() async {
    FocusScope.of(context).unfocus();
    setState(() {
      _busy = true;
      _problem = null;
    });
    try {
      final food = await ref.read(productLookupProvider).find(_code.text);
      if (!mounted) return;
      setState(() => _busy = false);
      await _portion(food);
    } on LookupException catch (e) {
      if (mounted) {
        setState(() {
          _busy = false;
          _problem = e;
        });
      }
    }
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

  @override
  Widget build(BuildContext context) {
    final l = context.l, problem = _problem?.problem;
    return AppPage(
      title: l.barcodeTitle,
      note: l.barcodePrivacy,
      action: FilledButton(
        onPressed: _busy || _code.text.isEmpty ? null : _find,
        child: BusyLabel(l.lookUp, busy: _busy),
      ),
      children: [
        Semantics(
          button: true,
          child: PaperCard(
            onTap: _busy ? null : _scan,
            padding: const EdgeInsets.symmetric(vertical: 36, horizontal: 20),
            child: Column(
              spacing: 16,
              children: [
                const IconDisc(AppIcons.barcode, size: 72),
                Text(l.scanBarcode, style: context.text.titleMedium),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        TextField(
          controller: _code,
          keyboardType: TextInputType.number,
          maxLength: 14,
          decoration: InputDecoration(
            labelText: l.barcodeNumber,
            counterText: '',
          ),
          onChanged: (_) => setState(() {}),
          onSubmitted: (_) => _find(),
        ),
        if (problem != null) ...[
          const SizedBox(height: 16),
          AskBox(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 12,
              children: [
                Text(switch (problem) {
                  LookupProblem.invalid => l.barcodeInvalid,
                  LookupProblem.notFound => l.barcodeNotFound,
                  LookupProblem.incomplete => l.barcodeIncomplete,
                  LookupProblem.offline => l.barcodeOffline,
                  LookupProblem.unavailable => l.barcodeUnavailable,
                  LookupProblem.off => l.barcodeOff,
                }),
                if (problem != LookupProblem.invalid)
                  OutlinedButton(
                    onPressed: _addOwn,
                    child: Text(l.addFromLabel),
                  ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}
