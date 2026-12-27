import 'dart:math' as math;

import 'package:meta/meta.dart';

/// Used only by the energy and body fat formulas. [unspecified] uses the
/// midpoint.
enum BodySex { female, male, unspecified }

/// How much someone moves in daily life. Weight training is counted apart, in
/// [trainingFactor].
enum ActivityLevel {
  sedentary(1.2),
  light(1.375),
  moderate(1.55),
  active(1.725),
  veryActive(1.9);

  const ActivityLevel(this.factor);
  final double factor;
}

/// What a day of weight training a week adds to the activity factor.
const double trainingFactor = 0.03;

/// How long someone has trained with weights: under 2 years, 2 to 5, and more.
enum TrainingAge { beginner, intermediate, advanced }

enum Aim { lose, keep, gain }

/// The app never suggests or accepts a target below this.
const double absoluteFloorKcal = 1200;

double floorFor(BodySex sex) => sex == BodySex.male ? 1500 : absoluteFloorKcal;

/// Energy in a kilogram of body weight, roughly.
const double kcalPerKg = 7700;

enum GoalWarning {
  /// The target was raised to the minimum.
  raisedToFloor,

  /// The target is more than 25% below estimated needs.
  largeDeficit,

  /// Body mass index is under 18.5 and the goal is weight loss.
  underweightLoss,

  /// Little body fat is left, and the goal is weight loss.
  leanLoss,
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

  double get proteinShare => protein * 4 / kcal;
  double get carbsShare => carbs * 4 / kcal;
  double get fatShare => fat * 9 / kcal;

  /// The most protein that leaves room for the fat.
  double get mostProtein => _most(kcal - fat * 9, 4);

  /// The most fat that leaves room for the protein.
  double get mostFat => _most(kcal - protein * 4, 9);

  /// The most carbs that leave room for the protein.
  double get mostCarbs => _most(kcal - protein * 4, 4);

  static double _most(double kcal, int perGram) =>
      math.max(0, (kcal / perGram).floorToDouble());

  /// Another amount of protein. The energy stays, so carbs give way.
  Goal withProtein(double grams) {
    final p = grams.clamp(0, mostProtein).toDouble();
    return _macros(p, _rest(p, fat), fat);
  }

  /// Another amount of fat. The energy stays, so carbs give way.
  Goal withFat(double grams) {
    final f = grams.clamp(0, mostFat).toDouble();
    return _macros(protein, _rest(protein, f), f);
  }

  /// Another amount of carbs. The energy stays, so fat gives way.
  Goal withCarbs(double grams) {
    final c = grams.clamp(0, mostCarbs).toDouble();
    final f = math.max(0, kcal - protein * 4 - c * 4) / 9;
    return _macros(protein, c, f);
  }

  /// Another amount of energy with the same protein. Carbs and fat share the
  /// difference, but fat stays at a fifth of the energy or more.
  Goal withKcal(double other) {
    final before = kcal - protein * 4, after = other - protein * 4;
    final f = before <= 0 || after <= 0
        ? other * 0.2 / 9
        : math.max(fat * after / before, other * 0.2 / 9);
    return Goal(
      kcal: other,
      protein: 0,
      carbs: 0,
      fat: f.roundToDouble(),
      maintenanceKcal: maintenanceKcal,
      warnings: warnings,
    ).withProtein(protein);
  }

  double _rest(double p, double f) =>
      math.max(0, (kcal - p * 4 - f * 9) / 4).roundToDouble();

  Goal _macros(double p, double c, double f) => Goal(
    kcal: kcal,
    protein: p,
    carbs: c,
    fat: f,
    maintenanceKcal: maintenanceKcal,
    warnings: warnings,
  );

  /// The goal of one day, when [trainingDays] of the week get more carbs and
  /// the others a fifth less. Over the week it is the same energy.
  Goal forDay({required int trainingDays, required bool training}) {
    if (trainingDays <= 0 || trainingDays >= 7) return this;
    final more = 7 / (trainingDays + (1 - restCut) * (7 - trainingDays));
    final c = (carbs * more * (training ? 1 : 1 - restCut)).roundToDouble();
    return Goal(
      kcal: kcal + (c - carbs) * 4,
      protein: protein,
      carbs: c,
      fat: fat,
      maintenanceKcal: maintenanceKcal,
      warnings: warnings,
    );
  }
}

/// How much less carbohydrate a rest day has than a training day.
const double restCut = 0.2;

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

/// The least and most body fat the app works with, as a share of the weight.
const double leastBodyFat = 0.04, mostBodyFat = 0.6;

/// Body fat from body mass index, age and sex: Deurenberg, Weststrate and
/// Seidell (1991). Made with Europeans, so it is often too low for Indians.
double estimateBodyFat({
  required BodySex sex,
  required double weightKg,
  required double heightCm,
  required int age,
}) {
  final bmi = weightKg / math.pow(heightCm / 100, 2);
  final male = switch (sex) {
    BodySex.male => 1.0,
    BodySex.female => 0.0,
    BodySex.unspecified => 0.5,
  };
  final percent = 1.2 * bmi + 0.23 * age - 10.8 * male - 5.4;
  return (percent / 100).clamp(leastBodyFat, mostBodyFat);
}

/// Body fat from a tape measure, in cm: Hodgdon and Beckett (1984), the method
/// of the US Navy. Null when the measures cannot be right, and without [hips]
/// for anyone but men.
double? bodyFatFromTape({
  required BodySex sex,
  required double heightCm,
  required double waist,
  required double neck,
  double? hips,
}) {
  double log10(double v) => math.log(v) / math.ln10;
  double? share(double density) {
    final v = (495 / density - 450) / 100;
    return v.isFinite && v >= leastBodyFat && v <= mostBodyFat ? v : null;
  }

  double? male() => waist <= neck
      ? null
      : share(
          1.0324 - 0.19077 * log10(waist - neck) + 0.15456 * log10(heightCm),
        );
  double? female() => hips == null || waist + hips <= neck
      ? null
      : share(
          1.29579 -
              0.35004 * log10(waist + hips - neck) +
              0.221 * log10(heightCm),
        );
  switch (sex) {
    case BodySex.male:
      return male();
    case BodySex.female:
      return female();
    case BodySex.unspecified:
      final m = male(), f = female();
      return m == null || f == null ? null : (m + f) / 2;
  }
}

/// What the calculator knows about someone.
@immutable
class BodyFacts {
  const BodyFacts({
    required this.sex,
    required this.weightKg,
    required this.heightCm,
    required this.age,
    this.activity = ActivityLevel.light,
    this.knownBodyFat,
    this.trainingDays = 0,
    this.trainingAge = TrainingAge.beginner,
    this.learnedKcal = 0,
  });

  final BodySex sex;
  final double weightKg;
  final double heightCm;
  final int age;
  final ActivityLevel activity;

  /// Measured or chosen by the user, as a share of the weight.
  final double? knownBodyFat;

  /// Days of weight training a week. None for people who do not lift.
  final int trainingDays;
  final TrainingAge trainingAge;

  /// How far the check-ins found the body from what the formula says.
  final double learnedKcal;

  bool get lifts => trainingDays > 0;
  double get bmi => weightKg / math.pow(heightCm / 100, 2);

  double get bodyFat =>
      knownBodyFat ??
      estimateBodyFat(
        sex: sex,
        weightKg: weightKg,
        heightCm: heightCm,
        age: age,
      );

  double get leanKg => weightKg * (1 - bodyFat);

  double get maintenanceKcal =>
      restingKcal(sex: sex, weightKg: weightKg, heightCm: heightCm, age: age) *
          (activity.factor + trainingDays * trainingFactor) +
      learnedKcal;

  /// Women carry about ten points more fat than men who look as lean.
  double get _asMale =>
      bodyFat -
      switch (sex) {
        BodySex.male => 0,
        BodySex.female => 0.10,
        BodySex.unspecified => 0.05,
      };

  /// 0 for a lean body, 1 from the point where there is a lot of fat.
  double get _soft => ((_asMale - 0.10) / 0.10).clamp(0, 1);

  /// Above 25% body fat for men and 35% for women.
  bool get muchFat => _asMale > 0.25;

  /// Under 10% body fat for men and 20% for women.
  bool get veryLean => _asMale < 0.10;

  /// How far from maintenance [aim] can go, the gentlest first. Beginners
  /// build muscle fastest, so they can use the largest surplus.
  List<double> changes(Aim aim) => switch (aim) {
    Aim.lose => [-0.10, -0.20, if (muchFat) -0.25],
    Aim.keep => [0],
    Aim.gain => switch (trainingAge) {
      _ when !lifts => [0.05, 0.10],
      TrainingAge.beginner => [0.10, 0.25],
      TrainingAge.intermediate => [0.10, 0.15],
      TrainingAge.advanced => [0.05, 0.10],
    },
  };

  /// Grams of protein a day.
  ///
  /// For people who lift 1.2 to 1.6 g per pound of lean mass, more the leaner
  /// they are. For others 1.2 g per kg of weight and 1.6 g while losing, but
  /// no more than 2 g per kg of lean mass.
  double protein(Aim aim) => lifts
      ? leanKg * _perPound * (1.6 - 0.4 * _soft)
      : math.min(weightKg * (aim == Aim.lose ? 1.6 : 1.2), leanKg * 2);

  static const _perPound = 2.20462;

  /// Fat as a share of the energy, less for lean people, who use carbs well.
  double get fatShare => lifts ? 0.22 + 0.10 * _soft : 0.30;
}

/// More protein than this share of the energy leaves no room for real meals.
const double _mostProteinShare = 0.45;

/// Suggests a daily target for an adult. [change] is the distance from
/// maintenance, such as -0.2.
Goal suggestGoal(BodyFacts body, {required Aim aim, required double change}) {
  if (body.age < 18) {
    throw ArgumentError.value(
      body.age,
      'age',
      'The calculator is for adults only',
    );
  }
  final maintenance = body.maintenanceKcal, floor = floorFor(body.sex);
  final wanted = _tens(maintenance * (1 + change));
  final kcal = math.max(wanted, floor);
  final p = math.min(body.protein(aim), kcal * _mostProteinShare / 4);
  final losing = change < 0;
  return Goal(
    kcal: kcal,
    protein: 0,
    carbs: 0,
    fat: _fives(kcal * body.fatShare / 9),
    maintenanceKcal: maintenance,
    warnings: {
      if (body.bmi < 18.5 && losing)
        GoalWarning.underweightLoss
      else if (body.veryLean && losing)
        GoalWarning.leanLoss,
      if (wanted < floor) GoalWarning.raisedToFloor,
      if (kcal < maintenance * 0.75 - 5) GoalWarning.largeDeficit,
    },
  ).withProtein(_fives(p));
}

/// A target the user typed. Without anything known about the body, the energy
/// is shared 20% protein, 50% carbs and 30% fat.
Goal ownGoal(double kcal, {BodyFacts? body}) {
  final target = math.max(kcal, absoluteFloorKcal);
  final p = body == null
      ? target * 0.20 / 4
      : math.min(body.protein(Aim.keep), target * _mostProteinShare / 4);
  return Goal(
    kcal: target,
    protein: 0,
    carbs: 0,
    fat: _fives(target * (body?.fatShare ?? 0.30) / 9),
  ).withProtein(_fives(p));
}

double _tens(double v) => (v / 10).roundToDouble() * 10;
double _fives(double v) => (v / 5).roundToDouble() * 5;

/// What is unusual about macros the user set.
enum MacroNote { proteinLow, proteinHigh, fatLow, fatHigh }

/// The notes on [g] for someone of [weightKg]. They warn and never block.
Set<MacroNote> macroNotes(Goal g, {double? weightKg, double? leanKg}) => {
  if (weightKg != null && g.protein < weightKg * 0.8 - 0.5)
    MacroNote.proteinLow
  else if (leanKg != null && g.protein > leanKg * 3.6)
    MacroNote.proteinHigh,
  if (g.fatShare < 0.195)
    MacroNote.fatLow
  else if (g.fatShare > 0.405)
    MacroNote.fatHigh,
};

/// A usual amount of fibre for [kcal]: 14 g for every 1,000.
double fiberFor(double kcal) => (kcal * 14 / 1000).roundToDouble();
