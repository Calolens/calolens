import 'dart:math' as math;

import 'package:meta/meta.dart';

import 'exercises.dart';

/// A set that was done.
@immutable
class DoneSet {
  const DoneSet({this.kg, this.reps, this.minutes});

  final double? kg;
  final int? reps;
  final double? minutes;

  /// The weight that could probably be lifted once, by the formula of Epley
  /// (1985). Null without a weight, and above 12 repetitions, where it is only
  /// a guess.
  double? get oneRepMax {
    final kg = this.kg, reps = this.reps;
    if (kg == null || kg <= 0 || reps == null || reps < 1 || reps > 12) {
      return null;
    }
    return reps == 1 ? kg : kg * (1 + reps / 30);
  }
}

/// Sets for each muscle. A muscle that only helps gets half a set. Cardio
/// counts for none.
Map<Muscle, double> setsPerMuscle(Iterable<Exercise> done) {
  final out = <Muscle, double>{};
  for (final e in done) {
    final main = e.main;
    if (main == null) continue;
    out[main] = (out[main] ?? 0) + 1;
    for (final m in e.helping) {
      out[m] = (out[m] ?? 0) + 0.5;
    }
  }
  return out;
}

/// The sets a week that are worth aiming for, for each muscle.
({int low, int high}) weeklySetRange({required bool beginner}) =>
    beginner ? (low: 6, high: 12) : (low: 10, high: 20);

/// What to do in the next workout.
@immutable
class NextStep {
  const NextStep({required this.sets, this.heavier = false});

  /// One for each set of last time.
  final List<DoneSet> sets;

  /// Every set reached the top of its range, so the weight went up.
  final bool heavier;
}

/// Double progression: first more repetitions with the same weight, then a
/// little more weight and fewer repetitions again. [step] is that little more,
/// in kg, when it is not the usual one.
NextStep nextStep(
  Exercise exercise,
  List<DoneSet> last, {
  required int low,
  required int high,
  double? step,
}) {
  final reached =
      last.isNotEmpty &&
      last.every((s) => (s.reps ?? 0) >= high && (s.kg ?? 0) > 0);
  if (exercise.kind == ExerciseKind.load && reached) {
    return NextStep(
      heavier: true,
      sets: [
        for (final s in last)
          DoneSet(kg: s.kg! + (step ?? exercise.step), reps: low),
      ],
    );
  }
  return NextStep(sets: last);
}

/// The best set of a workout, for the line in Trends: the estimated one-rep
/// maximum, else the most repetitions, seconds or minutes.
double? bestOf(Exercise exercise, Iterable<DoneSet> sets) {
  double? best;
  for (final s in sets) {
    final v = switch (exercise.kind) {
      ExerciseKind.load => s.oneRepMax,
      ExerciseKind.body => s.reps?.toDouble(),
      ExerciseKind.hold || ExerciseKind.cardio => s.minutes,
    };
    if (v != null) best = best == null ? v : math.max(best, v);
  }
  return best;
}
