import 'dart:math' as math;

import 'package:meta/meta.dart';

import 'goals.dart';

/// What two weeks say about a goal.
enum CheckInAdvice {
  /// The goal works.
  keepGoing,

  /// The goal does not work, although it was met.
  eatLess,
  eatMore,

  /// Less would be under the lowest safe amount, so more movement is left.
  moveMore,

  /// The goal was not met, so nothing can be said about it.
  meetGoal,

  /// The aim is not known. Only the numbers are given.
  numbersOnly,
}

/// The last 14 full days, compared with a goal.
@immutable
class CheckIn {
  const CheckIn._({
    required this.loggedDays,
    required this.weightsBefore,
    required this.weightsNow,
    this.weightBefore = 0,
    this.weightNow = 0,
    this.eaten = 0,
    this.maintenance = 0,
    this.advice = CheckInAdvice.numbersOnly,
    this.goal,
  });

  /// Looks at [kcal] and [weights] of 14 full days, the oldest first, with
  /// null where nothing was logged.
  ///
  /// [waistChange] is in cm. [floorKcal] is the least energy to suggest, and
  /// [mayLose] is false for people who should not lose weight.
  factory CheckIn({
    required List<double?> kcal,
    required List<double?> weights,
    required Goal goal,
    required double floorKcal,
    Aim? aim,
    double? waistChange,
    bool mayLose = true,
  }) {
    assert(kcal.length == days && weights.length == days, 'Two weeks');
    // A day with half the goal or less was hardly logged in full.
    final full = [
      for (final k in kcal)
        if (k != null && k >= goal.kcal * 0.5) k,
    ];
    final first = weights.take(7).nonNulls.toList();
    final second = weights.skip(7).nonNulls.toList();
    if (full.length < leastDays ||
        first.length < leastWeights ||
        second.length < leastWeights) {
      return CheckIn._(
        loggedDays: full.length,
        weightsBefore: first.length,
        weightsNow: second.length,
      );
    }
    double mean(List<double> all) => all.reduce((a, b) => a + b) / all.length;
    final before = mean(first), now = mean(second), eaten = mean(full);
    final change = now - before;
    final (advice, by) = aim == null
        ? (CheckInAdvice.numbersOnly, 0.0)
        : _judge(
            aim: aim,
            kg: now,
            change: change,
            waist: waistChange ?? 0,
            eaten: eaten,
            goal: goal.kcal,
            floor: floorKcal,
            mayLose: mayLose,
          );
    return CheckIn._(
      loggedDays: full.length,
      weightsBefore: first.length,
      weightsNow: second.length,
      weightBefore: before,
      weightNow: now,
      eaten: eaten,
      // The middles of both weeks are 7 days apart.
      maintenance: ((eaten - change * kcalPerKg / 7) / 10).round() * 10,
      advice: advice,
      goal: by == 0 ? null : goal.withKcal(goal.kcal + by),
    );
  }

  static const days = 14, leastDays = 10, leastWeights = 4;

  /// A change of the goal, in kcal a day.
  static const double leastStep = 100, mostStep = 250;

  /// A waist this much smaller, in cm, is more than an unsteady hand.
  static const double waistStep = 1;

  /// Days that were logged in full.
  final int loggedDays;

  /// Weights in the first and in the second week.
  final int weightsBefore;
  final int weightsNow;

  /// The average of each week, in kg.
  final double weightBefore;
  final double weightNow;

  /// The average of a day.
  final double eaten;

  /// What the body probably uses in a day.
  final double maintenance;

  final CheckInAdvice advice;

  /// Suggested in place of the old goal.
  final Goal? goal;

  bool get ready =>
      loggedDays >= leastDays &&
      weightsBefore >= leastWeights &&
      weightsNow >= leastWeights;

  /// In kg a week.
  double get change => weightNow - weightBefore;

  static (CheckInAdvice, double) _judge({
    required Aim aim,
    required double kg,
    required double change,
    required double waist,
    required double eaten,
    required double goal,
    required double floor,
    required bool mayLose,
  }) {
    // The change a week that is good, as a share of the weight.
    final (low, high) = switch (aim) {
      Aim.lose => (-0.010, -0.002),
      Aim.keep => (-0.0025, 0.0025),
      Aim.gain => (0.001, 0.005),
    };
    final share = change / kg;
    // Less fat and more muscle can weigh the same.
    final slimmer = aim != Aim.gain && waist <= -waistStep;
    if (share >= low && share <= high + (slimmer ? 0.003 : 0)) {
      return (CheckInAdvice.keepGoing, 0);
    }
    final wanted = kg * (low + high) / 2;
    final by = (wanted - change) * kcalPerKg / 7;
    final step =
        (by.abs().clamp(leastStep, mostStep) / 10).round() * 10 * by.sign;
    if (by < 0) {
      if (eaten > goal * 1.1) return (CheckInAdvice.meetGoal, 0);
      if (!mayLose) return (CheckInAdvice.keepGoing, 0);
      final least = math.max(goal + step, floor);
      // Under half a step, nobody would notice.
      return goal - least < leastStep / 2
          ? (CheckInAdvice.moveMore, 0)
          : (CheckInAdvice.eatLess, least - goal);
    }
    return eaten < goal * 0.9
        ? (CheckInAdvice.meetGoal, 0)
        : (CheckInAdvice.eatMore, step);
  }
}
