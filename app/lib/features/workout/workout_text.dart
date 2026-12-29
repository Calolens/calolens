import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:training_core/training_core.dart';

import '../../core/db/database.dart';
import '../../core/state.dart';
import '../../core/text.dart';
import '../../core/training.dart';
import '../../core/units.dart';
import '../../l10n/app_localizations.dart';

/// The exercises of the user and of the app.
final exercisesProvider = StreamProvider.autoDispose<List<Exercise>>(
  (ref) => ref.watch(trainingProvider).watchExercises(),
);

final plansProvider = StreamProvider.autoDispose<List<Plan>>(
  (ref) => ref.watch(trainingProvider).watchPlans(),
);

final runningWorkoutProvider = StreamProvider.autoDispose<Workout?>(
  (ref) => ref.watch(trainingProvider).watchRunning(),
);

final workoutProvider = StreamProvider.autoDispose.family<Workout?, String>(
  (ref, id) => ref.watch(trainingProvider).watch(id),
);

final dayWorkoutsProvider = StreamProvider.autoDispose
    .family<List<Workout>, DateTime>(
      (ref, day) => ref.watch(trainingProvider).watchDay(day),
    );

/// The plan that is followed, and which of its workouts comes next. It also
/// changes when a workout ends or is deleted.
final nextWorkoutProvider = StreamProvider.autoDispose<(Plan, int)?>((ref) {
  final plans = ref.watch(plansProvider).value;
  if (plans == null) return const Stream.empty();
  final plan = plans.firstOrNull;
  if (plan == null || !plan.row.active || plan.sessions.isEmpty) {
    return Stream.value(null);
  }
  return ref.watch(trainingProvider).watchNext(plan).map((i) => (plan, i));
});

/// What an exercise starts with: repetitions, seconds or minutes.
(int, int) usualRange(ExerciseKind k) => switch (k) {
  ExerciseKind.hold => (30, 60),
  ExerciseKind.cardio => (20, 40),
  _ => (8, 12),
};

/// "62.5" or "40".
String halves(double v) => plainNumber(v, 2);

extension WorkoutLabels on AppLocalizations {
  /// "Mon". Monday is 0.
  String weekday(int d) =>
      DateFormat.E(localeName).format(DateTime(2024, 1, 1 + d));

  String muscle(Muscle? m) => switch (m) {
    Muscle.chest => muscleChest,
    Muscle.back => muscleBack,
    Muscle.shoulders => muscleShoulders,
    Muscle.biceps => muscleBiceps,
    Muscle.triceps => muscleTriceps,
    Muscle.quads => muscleQuads,
    Muscle.hamstrings => muscleHamstrings,
    Muscle.glutes => muscleGlutes,
    Muscle.calves => muscleCalves,
    Muscle.core => muscleCore,
    null => muscleCardio,
  };

  /// "Chest, helped by Triceps and Shoulders".
  String muscles(Exercise e) => e.helping.isEmpty
      ? muscle(e.main)
      : muscleAlso(muscle(e.main), names(e.helping.map(muscle)));

  String kind(ExerciseKind k) => switch (k) {
    ExerciseKind.load => kindLoad,
    ExerciseKind.body => kindBody,
    ExerciseKind.hold => kindHold,
    ExerciseKind.cardio => kindCardio,
  };

  String _load(Units units, double kg) =>
      measured(units, Measure.weight, kg, units == Units.metric ? 2 : 1);

  /// What was done in a set, in one or two parts: "40 kg" and "8 reps".
  List<String> setParts(Units units, ExerciseKind kind, WorkoutSetRow s) =>
      switch (kind) {
        ExerciseKind.load => [
          if (s.kg == null) weightMissing else _load(units, s.kg!),
          repsShort(s.reps ?? 0),
        ],
        ExerciseKind.body => [
          repsShort(s.reps ?? 0),
          if ((s.kg ?? 0) > 0) extraWeightShort(_load(units, s.kg!)),
        ],
        ExerciseKind.hold => [
          secondsShort('${((s.minutes ?? 0) * 60).round()}'),
        ],
        ExerciseKind.cardio => [minutesShort(halves(s.minutes ?? 0))],
      };

  /// "6 to 10 repetitions".
  String range(ExerciseKind kind, int low, int high) => switch (kind) {
    ExerciseKind.hold => rangeSeconds('$low', '$high'),
    ExerciseKind.cardio => rangeMinutes('$low', '$high'),
    _ => rangeReps('$low', '$high'),
  };

  (String, String) starter(StarterPlan p) => switch (p) {
    StarterPlan.fullBody => (planFullBody, planFullBodyNote),
    StarterPlan.upperLower => (planUpperLower, planUpperLowerNote),
    StarterPlan.pushPullLegs => (planPushPull, planPushPullNote),
    StarterPlan.home => (planHome, planHomeNote),
  };

  /// The workouts of [p] with names in the language of the app. Workouts of
  /// one kind get a letter: "Push A", "Push B".
  List<Session> starterSessions(StarterPlan p) {
    final all = p.sessions, seen = <SessionKind, int>{};
    return [
      for (final (kind, exercises) in all)
        Session(() {
          final n = seen[kind] = (seen[kind] ?? 0) + 1;
          final name = switch (kind) {
            SessionKind.fullBody => planFullBody,
            SessionKind.upper => sessionUpper,
            SessionKind.lower => sessionLower,
            SessionKind.push => sessionPush,
            SessionKind.pull => sessionPull,
            SessionKind.legs => sessionLegs,
          };
          return all.where((s) => s.$1 == kind).length == 1
              ? name
              : '$name ${String.fromCharCode(64 + n)}';
        }(), exercises),
    ];
  }

  /// "12 sets, 45 min", or that it is still going on.
  String workoutFacts(Workout w) {
    if (w.running) return workoutRunning;
    final minutes = w.length.inMinutes;
    return list([
      setsCount(w.done.length),
      if (minutes > 0) minutesShort('$minutes'),
    ]);
  }
}
