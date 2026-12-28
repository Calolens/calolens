import 'dart:convert';

import 'package:meta/meta.dart';

import 'errors.dart';

/// One food an AI model found, before it is matched to the food database.
@immutable
class MealItem {
  const MealItem({
    required this.name,
    this.localName,
    this.cuisine,
    this.components = const [],
    this.cookingMethod,
    this.portionValue,
    this.portionUnit,
    this.estimatedGrams,
    this.hiddenFatLikely = false,
  });

  final String name;
  final String? localName;
  final String? cuisine;
  final List<String> components;
  final String? cookingMethod;
  final double? portionValue;
  final String? portionUnit;

  /// Null when the model gave no weight, or one outside 1 to 2000 g.
  final double? estimatedGrams;
  final bool hiddenFatLikely;

  Map<String, Object?> toJson() => {
    'name': name,
    'local_name': localName,
    'cuisine': cuisine,
    'components': components,
    'cooking_method': cookingMethod,
    'portion_value': portionValue,
    'portion_unit': portionUnit,
    'estimated_grams': estimatedGrams,
    'hidden_fat_likely': hiddenFatLikely,
  };
}

@immutable
class MealItems {
  const MealItems({required this.isFood, required this.items, this.notes});

  final bool isFood;
  final List<MealItem> items;
  final String? notes;
}

const _nullableString = {
  'type': ['string', 'null'],
};
const _nullableNumber = {
  'type': ['number', 'null'],
};

/// JSON Schema sent to providers with structured output. It uses only keywords
/// that every supported provider accepts. Limits are checked in [parseMealItems].
const mealItemsSchema = <String, Object?>{
  'type': 'object',
  'additionalProperties': false,
  'required': ['is_food', 'items', 'notes'],
  'properties': {
    'is_food': {'type': 'boolean'},
    'items': {
      'type': 'array',
      'items': {
        'type': 'object',
        'additionalProperties': false,
        'required': [
          'name',
          'local_name',
          'cuisine',
          'components',
          'cooking_method',
          'portion_value',
          'portion_unit',
          'estimated_grams',
          'hidden_fat_likely',
        ],
        'properties': {
          'name': {'type': 'string'},
          'local_name': _nullableString,
          'cuisine': _nullableString,
          'components': {
            'type': 'array',
            'items': {'type': 'string'},
          },
          'cooking_method': _nullableString,
          'portion_value': _nullableNumber,
          'portion_unit': _nullableString,
          'estimated_grams': _nullableNumber,
          'hidden_fat_likely': {'type': 'boolean'},
        },
      },
    },
    'notes': _nullableString,
  },
};

/// Finds the JSON object in a model reply, with or without a code fence.
Map<String, Object?> extractJson(String text) {
  final start = text.indexOf('{'), end = text.lastIndexOf('}');
  if (start >= 0 && end > start) {
    try {
      final v = jsonDecode(text.substring(start, end + 1));
      if (v is Map<String, Object?>) return v;
    } on FormatException {
      // Reported below.
    }
  }
  throw const AiException(AiErrorKind.badResponse, 'The reply was not JSON');
}

/// Validates a model reply. AI output is data: anything unexpected is dropped
/// or rejected, never trusted.
MealItems parseMealItems(String text) {
  final j = extractJson(text);
  final raw = j['items'];
  if (raw is! List) {
    throw const AiException(AiErrorKind.badResponse, 'The reply had no items');
  }
  final items = <MealItem>[];
  for (final e in raw.take(20)) {
    if (e is! Map<String, Object?>) continue;
    final name = _text(e['name'], 80);
    if (name == null) continue;
    final grams = _positive(e['estimated_grams']);
    final portion = _positive(e['portion_value']);
    items.add(
      MealItem(
        name: name,
        localName: _text(e['local_name'], 80),
        cuisine: _text(e['cuisine'], 40),
        components: [
          if (e['components'] case final List<Object?> c)
            for (final x in c.take(15)) ?_text(x, 60),
        ],
        cookingMethod: _text(e['cooking_method'], 40),
        portionValue: portion != null && portion <= 2000 ? portion : null,
        portionUnit: _text(e['portion_unit'], 20),
        estimatedGrams: grams != null && grams >= 1 && grams <= 2000
            ? grams
            : null,
        hiddenFatLikely: e['hidden_fat_likely'] == true,
      ),
    );
  }
  if (items.isEmpty && raw.isNotEmpty) {
    throw const AiException(AiErrorKind.badResponse, 'No item had a name');
  }
  return MealItems(
    isFood: j['is_food'] != false && items.isNotEmpty,
    items: items,
    notes: _text(j['notes'], 300),
  );
}

String? _text(Object? v, int max) {
  if (v is! String) return null;
  final t = v.replaceAll(RegExp(r'\s+'), ' ').trim();
  if (t.isEmpty || t.toLowerCase() == 'null') return null;
  return t.length > max ? t.substring(0, max) : t;
}

double? _positive(Object? v) {
  final n = v is num ? v.toDouble() : (v is String ? double.tryParse(v) : null);
  return n != null && n.isFinite && n > 0 ? n : null;
}

/// Typical values per 100 g, guessed by a model.
@immutable
class NutrientEstimate {
  const NutrientEstimate({
    required this.kcal,
    required this.protein,
    required this.carbs,
    required this.fat,
    required this.servingGrams,
    this.fiber,
  });

  final double kcal;
  final double protein;
  final double carbs;
  final double fat;
  final double? fiber;
  final double servingGrams;
}

// The order matters: models fill the fields in turn, and describing the food
// first makes the numbers after it better.
const estimateSchema = <String, Object?>{
  'type': 'object',
  'additionalProperties': false,
  'required': [
    'description',
    'known',
    'typical_serving_g',
    'protein_g',
    'carbs_g',
    'fat_g',
    'fiber_g',
    'kcal',
  ],
  'properties': {
    'description': {'type': 'string'},
    'known': {'type': 'boolean'},
    'typical_serving_g': {'type': 'number'},
    'protein_g': {'type': 'number'},
    'carbs_g': {'type': 'number'},
    'fat_g': {'type': 'number'},
    'fiber_g': _nullableNumber,
    'kcal': {'type': 'number'},
  },
};

/// Rejects estimates that are physically impossible or do not add up.
NutrientEstimate parseEstimate(String text) {
  final j = extractJson(text);
  if (j['known'] == false) {
    throw const AiException(AiErrorKind.notFood);
  }
  double? n(String k) {
    final v = j[k];
    return v is num && v.isFinite && v >= 0 ? v.toDouble() : null;
  }

  final kcal = n('kcal'), p = n('protein_g'), c = n('carbs_g'), f = n('fat_g');
  final serving = n('typical_serving_g');
  if (kcal != null && p != null && c != null && f != null && serving != null) {
    final fromMacros = 4 * p + 4 * c + 9 * f;
    if (kcal <= 900 &&
        p + c + f <= 101 &&
        serving >= 1 &&
        serving <= 2000 &&
        (kcal - fromMacros).abs() <= 40 + 0.25 * fromMacros) {
      final fiber = n('fiber_g');
      return NutrientEstimate(
        kcal: kcal,
        protein: p,
        carbs: c,
        fat: f,
        fiber: fiber != null && fiber <= 100 ? fiber : null,
        servingGrams: serving,
      );
    }
  }
  throw const AiException(
    AiErrorKind.badResponse,
    'The estimate did not add up',
  );
}

/// The numbers of a nutrition table as they are printed, copied by a model. A
/// number it could not read is null.
@immutable
class PrintedLabel {
  const PrintedLabel({
    this.perServing = false,
    this.liquid = false,
    this.servingGrams,
    this.kcal,
    this.protein,
    this.carbs,
    this.sugar,
    this.fat,
    this.satFat,
    this.fiber,
    this.sodiumMg,
    this.product,
    this.brand,
  });

  /// Whether the numbers are for one serving, and not for 100 g or 100 ml.
  final bool perServing;
  final bool liquid;
  final double? servingGrams;
  final double? kcal, protein, carbs, sugar, fat, satFat, fiber, sodiumMg;
  final String? product, brand;
}

// Naming the columns first keeps a model from copying the wrong one.
const labelSchema = <String, Object?>{
  'type': 'object',
  'additionalProperties': false,
  'required': [
    'seen',
    'readable',
    'basis',
    'serving_g',
    'kcal',
    'kj',
    'protein_g',
    'carbs_g',
    'sugar_g',
    'fat_g',
    'saturated_fat_g',
    'fiber_g',
    'sodium_mg',
    'salt_g',
    'product',
    'brand',
  ],
  'properties': {
    'seen': {'type': 'string'},
    'readable': {'type': 'boolean'},
    'basis': {
      'type': 'string',
      'enum': ['per_100g', 'per_100ml', 'per_serving'],
    },
    'serving_g': _nullableNumber,
    'kcal': _nullableNumber,
    'kj': _nullableNumber,
    'protein_g': _nullableNumber,
    'carbs_g': _nullableNumber,
    'sugar_g': _nullableNumber,
    'fat_g': _nullableNumber,
    'saturated_fat_g': _nullableNumber,
    'fiber_g': _nullableNumber,
    'sodium_mg': _nullableNumber,
    'salt_g': _nullableNumber,
    'product': _nullableString,
    'brand': _nullableString,
  },
};

/// Throws [AiErrorKind.notFood] when the photo has no table that can be read.
PrintedLabel parsePrintedLabel(String text) {
  final j = extractJson(text);
  double? n(String k, double most) {
    final v = switch (j[k]) {
      final num v => v.toDouble(),
      final String v => double.tryParse(v),
      _ => null,
    };
    return v != null && v.isFinite && v >= 0 && v <= most ? v : null;
  }

  final kj = n('kj', 40000), salt = n('salt_g', 100);
  final label = PrintedLabel(
    perServing: j['basis'] == 'per_serving',
    liquid: j['basis'] == 'per_100ml',
    servingGrams: switch (n('serving_g', 2000)) {
      final g? when g >= 1 => g,
      _ => null,
    },
    kcal: n('kcal', 9000) ?? (kj == null ? null : kj / 4.184),
    protein: n('protein_g', 1000),
    carbs: n('carbs_g', 1000),
    sugar: n('sugar_g', 1000),
    fat: n('fat_g', 1000),
    satFat: n('saturated_fat_g', 1000),
    fiber: n('fiber_g', 1000),
    sodiumMg: n('sodium_mg', 40000) ?? (salt == null ? null : salt * 400),
    product: _text(j['product'], 80),
    brand: _text(j['brand'], 60),
  );
  final found = [label.kcal, label.protein, label.carbs, label.fat].nonNulls;
  if (j['readable'] == false || found.length < 2) {
    throw const AiException(AiErrorKind.notFood, 'No nutrition table');
  }
  return label;
}

/// A fixed reply shape also stops reasoning models from spending the whole
/// reply on thinking.
const summarySchema = <String, Object?>{
  'type': 'object',
  'additionalProperties': false,
  'required': ['summary'],
  'properties': {
    'summary': {'type': 'string'},
  },
};

/// Accepts plain text too, for servers without structured output.
String parseSummary(String text) {
  final t = text.trim();
  final s = t.contains('{') ? extractJson(t)['summary'] : t;
  if (s is! String || s.trim().length < 10) {
    throw const AiException(AiErrorKind.badResponse, 'The summary was empty');
  }
  return s.trim();
}
