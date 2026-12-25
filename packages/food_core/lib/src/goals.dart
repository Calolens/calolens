import 'dart:math' as math;

import 'package:meta/meta.dart';

/// Used only by the energy formula. [unspecified] uses the midpoint.
enum BodySex { female, male, unspecified }

enum ActivityLevel {
  sedentary(1.2),
  light(1.375),
  moderate(1.55),
  active(1.725),
  veryActive(1.9);

  const ActivityLevel(this.factor);
  final double factor;
}

/// Weekly weight change the user wants, in kg. Negative means loss.
enum GoalPace {
  loseFaster(-0.75),
  lose(-0.5),
  loseSlowly(-0.25),
  maintain(0),
  gainSlowly(0.25),
  gain(0.5);

  const GoalPace(this.kgPerWeek);
  final double kgPerWeek;
}

/// The app never suggests or accepts a target below this.
const double absoluteFloorKcal = 1200;

double floorFor(BodySex sex) => sex == BodySex.male ? 1500 : absoluteFloorKcal;

enum GoalWarning {
  /// The target was raised to the minimum.
  raisedToFloor,

  /// The target is more than 25% below estimated needs.
  largeDeficit,

  /// Body mass index is under 18.5 and the goal is weight loss.
  underweightLoss,
}

@immutable
class Goal {
  const Goal({
    required this.kcal,
    required this.protein,
    required this.carbs,
    required this.fat,
    this.maintenanceKcal,
    this.warnings = const {},
  });

  final double kcal;
  final double protein;
  final double carbs;
  final double fat;
  final double? maintenanceKcal;
  final Set<GoalWarning> warnings;
}

/// Share of energy from each macro. Must add up to 1.
@immutable
class MacroSplit {
  const MacroSplit(this.protein, this.carbs, this.fat);

  static const balanced = MacroSplit(0.20, 0.50, 0.30);

  final double protein;
  final double carbs;
  final double fat;

  bool get isValid =>
      protein >= 0 &&
      carbs >= 0 &&
      fat >= 0 &&
      (protein + carbs + fat - 1).abs() < 0.011;
}

/// Resting energy, Mifflin-St Jeor equation (1990).
double restingKcal({
  required BodySex sex,
  required double weightKg,
  required double heightCm,
  required int age,
}) {
  final base = 10 * weightKg + 6.25 * heightCm - 5 * age;
  return base +
      switch (sex) {
        BodySex.male => 5,
        BodySex.female => -161,
        BodySex.unspecified => -78,
      };
}

/// Suggests a daily target for an adult.
Goal suggestGoal({
  required BodySex sex,
  required double weightKg,
  required double heightCm,
  required int age,
  required ActivityLevel activity,
  required GoalPace pace,
  MacroSplit split = MacroSplit.balanced,
}) {
  if (age < 18) {
    throw ArgumentError.value(age, 'age', 'The calculator is for adults only');
  }
  final maintenance =
      restingKcal(sex: sex, weightKg: weightKg, heightCm: heightCm, age: age) *
      activity.factor;
  // About 7700 kcal per kg of body weight.
  final wanted = maintenance + pace.kgPerWeek * 7700 / 7;
  final bmi = weightKg / math.pow(heightCm / 100, 2);
  return checkedGoal(
    kcal: wanted,
    floor: floorFor(sex),
    maintenanceKcal: maintenance,
    split: split,
    extra: {if (bmi < 18.5 && pace.kgPerWeek < 0) GoalWarning.underweightLoss},
  );
}

/// Applies the safety floor and warnings to any target, typed or suggested.
Goal checkedGoal({
  required double kcal,
  double floor = absoluteFloorKcal,
  double? maintenanceKcal,
  MacroSplit split = MacroSplit.balanced,
  Set<GoalWarning> extra = const {},
}) {
  final rounded = (kcal / 10).round() * 10.0;
  final target = math.max(rounded, floor);
  return Goal(
    kcal: target,
    protein: (target * split.protein / 4).roundToDouble(),
    carbs: (target * split.carbs / 4).roundToDouble(),
    fat: (target * split.fat / 9).roundToDouble(),
    maintenanceKcal: maintenanceKcal,
    warnings: {
      ...extra,
      if (rounded < floor) GoalWarning.raisedToFloor,
      if (maintenanceKcal != null && target < maintenanceKcal * 0.75)
        GoalWarning.largeDeficit,
    },
  );
}
