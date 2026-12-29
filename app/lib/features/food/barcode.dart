import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:food_core/food_core.dart';

import '../../core/db/database.dart';
import '../../core/state.dart';
import '../../core/text.dart';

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
    // With the user's changes, if there are any.
    if (cached != null) {
      return await foods.byId('off:$barcode') ?? cached.toFood();
    }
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
