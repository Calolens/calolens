import 'package:meta/meta.dart';

import 'food.dart';
import 'nutrients.dart';

/// How much oil, ghee or butter went into a dish.
enum FatLevel { none, little, normal, lots }

/// Nutrients for [grams] of [food], adjusted for the chosen fat level.
///
/// When the recipe's own fat is known, `normal` keeps the recipe and the other
/// levels remove or add a share of it. When it is not known, the database
/// value is the baseline at `none` and the other levels add fat on top.
Nutrients calculate(Food food, double grams, {FatLevel? fat}) {
  final base = food.per100g.forGrams(grams);
  if (fat == null) return base;
  final delta = fatDeltaGrams(food, grams, fat);
  if (delta == 0) return base;
  return (base + Nutrients.cookingFat.forGrams(delta)).nonNegative();
}

/// Grams of cooking fat that [level] adds to, or removes from, the database
/// value.
double fatDeltaGrams(Food food, double grams, FatLevel level) {
  final known = food.addedFat100g;
  final per100 = food.cookedInFat
      ? known! *
            switch (level) {
              FatLevel.none => -1,
              FatLevel.little => -0.5,
              FatLevel.normal => 0,
              FatLevel.lots => 0.75,
            }
      : switch (level) {
          FatLevel.none => 0.0,
          FatLevel.little => 2.0,
          FatLevel.normal => 5.0,
          FatLevel.lots => 10.0,
        };
  return per100 * grams / 100;
}

/// The level that leaves the database value unchanged.
FatLevel baselineFat(Food food) =>
    food.cookedInFat ? FatLevel.normal : FatLevel.none;

/// How a portion was decided. Sets the width of the calorie range.
enum PortionBasis { weighed, householdMeasure, typedOrSpoken, photo }

/// A low to high calorie range.
@immutable
class KcalRange {
  const KcalRange(this.low, this.high);

  final double low;
  final double high;

  KcalRange operator +(KcalRange o) => KcalRange(low + o.low, high + o.high);
}

/// Provisional error margins.
///
/// These are assumptions, not measurements. The design calls for replacing
/// them with the error measured on weighed meals, and the app says so.
const provisionalMargin = <PortionBasis, double>{
  PortionBasis.weighed: 0.10,
  PortionBasis.householdMeasure: 0.20,
  PortionBasis.typedOrSpoken: 0.25,
  PortionBasis.photo: 0.35,
};

KcalRange kcalRange(double kcal, PortionBasis basis) {
  final m = provisionalMargin[basis]!;
  return KcalRange(kcal * (1 - m), kcal * (1 + m));
}
