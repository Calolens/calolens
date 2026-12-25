import 'package:meta/meta.dart';

/// A set of nutrient amounts, either per 100 g or for a whole portion.
///
/// Values nobody measured are null, so the app can show "unknown" rather than
/// a false zero. Energy, protein, carbs and fat are always present.
@immutable
class Nutrients {
  const Nutrients({
    required this.kcal,
    required this.protein,
    required this.carbs,
    required this.fat,
    this.fiber,
    this.sugar,
    this.satFat,
    this.sodiumMg,
  });

  static const zero = Nutrients(
    kcal: 0,
    protein: 0,
    carbs: 0,
    fat: 0,
    fiber: 0,
    sugar: 0,
    satFat: 0,
    sodiumMg: 0,
  );

  /// Cooking oil or ghee per 100 g. The saturated share depends on the fat
  /// used, so it stays unknown.
  static const cookingFat = Nutrients(
    kcal: 884,
    protein: 0,
    carbs: 0,
    fat: 100,
    fiber: 0,
    sugar: 0,
    sodiumMg: 0,
  );

  final double kcal;
  final double protein;
  final double carbs;
  final double fat;
  final double? fiber;
  final double? sugar;
  final double? satFat;
  final double? sodiumMg;

  Nutrients scale(double k) => Nutrients(
    kcal: kcal * k,
    protein: protein * k,
    carbs: carbs * k,
    fat: fat * k,
    fiber: _mul(fiber, k),
    sugar: _mul(sugar, k),
    satFat: _mul(satFat, k),
    sodiumMg: _mul(sodiumMg, k),
  );

  /// Treats these values as per 100 g and returns the amount in [grams].
  Nutrients forGrams(double grams) => scale(grams / 100);

  /// Adds two amounts. A nutrient unknown on either side stays unknown.
  Nutrients operator +(Nutrients o) => Nutrients(
    kcal: kcal + o.kcal,
    protein: protein + o.protein,
    carbs: carbs + o.carbs,
    fat: fat + o.fat,
    fiber: _add(fiber, o.fiber),
    sugar: _add(sugar, o.sugar),
    satFat: _add(satFat, o.satFat),
    sodiumMg: _add(sodiumMg, o.sodiumMg),
  );

  /// Clamps every value at zero. Used after removing cooking fat.
  Nutrients nonNegative() => Nutrients(
    kcal: _pos(kcal)!,
    protein: _pos(protein)!,
    carbs: _pos(carbs)!,
    fat: _pos(fat)!,
    fiber: _pos(fiber),
    sugar: _pos(sugar),
    satFat: _pos(satFat),
    sodiumMg: _pos(sodiumMg),
  );

  /// Whether these can be real per-100 g values. Pure fat is about 900 kcal,
  /// and macros cannot weigh more than the food itself.
  bool get isPlausiblePer100g =>
      [kcal, protein, carbs, fat].every((v) => v.isFinite && v >= 0) &&
      kcal <= 905 &&
      protein + carbs + fat <= 105;

  Map<String, Object?> toJson() => {
    'kcal': kcal,
    'protein': protein,
    'carbs': carbs,
    'fat': fat,
    'fiber': fiber,
    'sugar': sugar,
    'sat_fat': satFat,
    'sodium_mg': sodiumMg,
  };

  factory Nutrients.fromJson(Map<String, Object?> j) => Nutrients(
    kcal: _num(j['kcal']) ?? 0,
    protein: _num(j['protein']) ?? 0,
    carbs: _num(j['carbs']) ?? 0,
    fat: _num(j['fat']) ?? 0,
    fiber: _num(j['fiber']),
    sugar: _num(j['sugar']),
    satFat: _num(j['sat_fat']),
    sodiumMg: _num(j['sodium_mg']),
  );

  static double? _num(Object? v) => v is num ? v.toDouble() : null;
  static double? _mul(double? v, double k) => v == null ? null : v * k;
  static double? _add(double? a, double? b) =>
      a == null || b == null ? null : a + b;
  static double? _pos(double? v) => v == null ? null : (v < 0 ? 0 : v);

  @override
  bool operator ==(Object other) =>
      other is Nutrients &&
      kcal == other.kcal &&
      protein == other.protein &&
      carbs == other.carbs &&
      fat == other.fat &&
      fiber == other.fiber &&
      sugar == other.sugar &&
      satFat == other.satFat &&
      sodiumMg == other.sodiumMg;

  @override
  int get hashCode =>
      Object.hash(kcal, protein, carbs, fat, fiber, sugar, satFat, sodiumMg);

  @override
  String toString() => 'Nutrients(${toJson()})';
}
