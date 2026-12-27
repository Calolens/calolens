import 'package:meta/meta.dart';

import 'exercises.dart';

/// An exercise in a plan: how many sets, and how many repetitions in each.
@immutable
class PlannedExercise {
  const PlannedExercise(this.id, this.sets, this.low, this.high);

  factory PlannedExercise.fromJson(Map<String, Object?> j) => PlannedExercise(
    j['id']! as String,
    (j['sets']! as num).toInt(),
    (j['low']! as num).toInt(),
    (j['high']! as num).toInt(),
  );

  final String id;
  final int sets;

  /// Repetitions, or seconds and minutes for exercises that are timed.
  final int low;
  final int high;

  PlannedExercise copyWith({int? sets, int? low, int? high}) => PlannedExercise(
    id,
    sets ?? this.sets,
    low ?? this.low,
    high ?? this.high,
  );

  Map<String, Object?> toJson() => {
    'id': id,
    'sets': sets,
    'low': low,
    'high': high,
  };

  @override
  bool operator ==(Object other) =>
      other is PlannedExercise &&
      other.id == id &&
      other.sets == sets &&
      other.low == low &&
      other.high == high;

  @override
  int get hashCode => Object.hash(id, sets, low, high);
}

/// One workout of a plan.
@immutable
class Session {
  const Session(this.name, this.exercises);

  factory Session.fromJson(Map<String, Object?> j) =>
      Session(j['name']! as String, [
        for (final e in j['exercises']! as List<Object?>)
          PlannedExercise.fromJson(e! as Map<String, Object?>),
      ]);

  final String name;
  final List<PlannedExercise> exercises;

  int get sets => exercises.fold(0, (n, e) => n + e.sets);

  Map<String, Object?> toJson() => {
    'name': name,
    'exercises': [for (final e in exercises) e.toJson()],
  };
}

/// The workout after [last] of a plan with [count] of them.
int nextSession(int count, int? last) =>
    count == 0 || last == null || last < 0 ? 0 : (last + 1) % count;

/// A plan that comes with the app. The app names it and its workouts.
enum StarterPlan {
  fullBody([0, 2, 4], Gear.barbell),
  upperLower([0, 1, 3, 4], Gear.barbell),
  pushPullLegs([0, 1, 2, 3, 4, 5], Gear.barbell),
  home([0, 2, 4], Gear.none);

  const StarterPlan(this.weekdays, this.gear);

  /// Monday is 0.
  final List<int> weekdays;
  final Gear gear;

  List<StarterSession> get sessions => _starters[this]!;
}

/// What a workout of a starter plan trains.
enum SessionKind { fullBody, upper, lower, push, pull, legs }

typedef StarterSession = (SessionKind, List<PlannedExercise>);

const _starters = <StarterPlan, List<StarterSession>>{
  StarterPlan.fullBody: [
    (
      SessionKind.fullBody,
      [
        PlannedExercise('back_squat', 3, 6, 10),
        PlannedExercise('bench_press', 3, 6, 10),
        PlannedExercise('cable_row', 3, 8, 12),
        PlannedExercise('leg_curl', 2, 10, 15),
        PlannedExercise('lateral_raise', 2, 12, 15),
        PlannedExercise('plank', 2, 30, 60),
      ],
    ),
    (
      SessionKind.fullBody,
      [
        PlannedExercise('romanian_deadlift', 3, 8, 12),
        PlannedExercise('db_shoulder_press', 3, 8, 12),
        PlannedExercise('lat_pulldown', 3, 8, 12),
        PlannedExercise('leg_press', 3, 10, 15),
        PlannedExercise('db_curl', 2, 10, 15),
        PlannedExercise('triceps_pushdown', 2, 10, 15),
      ],
    ),
    (
      SessionKind.fullBody,
      [
        PlannedExercise('goblet_squat', 3, 8, 12),
        PlannedExercise('incline_db_press', 3, 8, 12),
        PlannedExercise('db_row', 3, 8, 12),
        PlannedExercise('hip_thrust', 3, 8, 12),
        PlannedExercise('standing_calf_raise', 3, 10, 15),
        PlannedExercise('dead_bug', 2, 8, 12),
      ],
    ),
  ],
  StarterPlan.upperLower: [
    (
      SessionKind.upper,
      [
        PlannedExercise('bench_press', 4, 6, 10),
        PlannedExercise('barbell_row', 4, 6, 10),
        PlannedExercise('db_shoulder_press', 3, 8, 12),
        PlannedExercise('lat_pulldown', 3, 8, 12),
        PlannedExercise('db_curl', 3, 10, 15),
        PlannedExercise('triceps_pushdown', 3, 10, 15),
      ],
    ),
    (
      SessionKind.lower,
      [
        PlannedExercise('back_squat', 4, 6, 10),
        PlannedExercise('romanian_deadlift', 3, 8, 12),
        PlannedExercise('leg_extension', 3, 10, 15),
        PlannedExercise('leg_curl', 3, 10, 15),
        PlannedExercise('standing_calf_raise', 4, 10, 15),
        PlannedExercise('plank', 3, 30, 60),
      ],
    ),
    (
      SessionKind.upper,
      [
        PlannedExercise('incline_db_press', 4, 8, 12),
        PlannedExercise('cable_row', 4, 8, 12),
        PlannedExercise('cable_fly', 2, 12, 15),
        PlannedExercise('lateral_raise', 4, 12, 15),
        PlannedExercise('hammer_curl', 3, 10, 15),
        PlannedExercise('overhead_triceps', 3, 10, 15),
      ],
    ),
    (
      SessionKind.lower,
      [
        PlannedExercise('leg_press', 4, 10, 15),
        PlannedExercise('hip_thrust', 4, 8, 12),
        PlannedExercise('split_squat', 3, 8, 12),
        PlannedExercise('leg_curl', 3, 10, 15),
        PlannedExercise('seated_calf_raise', 4, 10, 15),
        PlannedExercise('cable_crunch', 3, 10, 15),
      ],
    ),
  ],
  StarterPlan.pushPullLegs: [
    (
      SessionKind.push,
      [
        PlannedExercise('bench_press', 4, 6, 10),
        PlannedExercise('db_shoulder_press', 3, 8, 12),
        PlannedExercise('cable_fly', 3, 12, 15),
        PlannedExercise('lateral_raise', 3, 12, 15),
        PlannedExercise('triceps_pushdown', 3, 10, 15),
      ],
    ),
    (
      SessionKind.pull,
      [
        PlannedExercise('barbell_row', 4, 6, 10),
        PlannedExercise('lat_pulldown', 3, 8, 12),
        PlannedExercise('face_pull', 3, 12, 15),
        PlannedExercise('barbell_curl', 3, 8, 12),
      ],
    ),
    (
      SessionKind.legs,
      [
        PlannedExercise('back_squat', 4, 6, 10),
        PlannedExercise('romanian_deadlift', 3, 8, 12),
        PlannedExercise('leg_extension', 3, 10, 15),
        PlannedExercise('leg_curl', 3, 10, 15),
        PlannedExercise('standing_calf_raise', 4, 10, 15),
        PlannedExercise('plank', 3, 30, 60),
      ],
    ),
    (
      SessionKind.push,
      [
        PlannedExercise('incline_db_press', 4, 8, 12),
        PlannedExercise('chest_press_machine', 3, 8, 12),
        PlannedExercise('lateral_raise', 2, 12, 15),
        PlannedExercise('overhead_triceps', 3, 10, 15),
      ],
    ),
    (
      SessionKind.pull,
      [
        PlannedExercise('cable_row', 4, 8, 12),
        PlannedExercise('db_row', 3, 8, 12),
        PlannedExercise('rear_delt_fly', 3, 12, 15),
        PlannedExercise('hammer_curl', 3, 10, 15),
      ],
    ),
    (
      SessionKind.legs,
      [
        PlannedExercise('leg_press', 4, 10, 15),
        PlannedExercise('hip_thrust', 4, 8, 12),
        PlannedExercise('split_squat', 3, 8, 12),
        PlannedExercise('leg_curl', 3, 10, 15),
        PlannedExercise('seated_calf_raise', 4, 10, 15),
        PlannedExercise('cable_crunch', 3, 10, 15),
      ],
    ),
  ],
  StarterPlan.home: [
    (
      SessionKind.fullBody,
      [
        PlannedExercise('push_up', 3, 6, 15),
        PlannedExercise('bodyweight_squat', 3, 12, 25),
        PlannedExercise('backpack_row', 3, 8, 15),
        PlannedExercise('glute_bridge', 3, 12, 20),
        PlannedExercise('plank', 2, 30, 60),
      ],
    ),
    (
      SessionKind.fullBody,
      [
        PlannedExercise('pike_push_up', 3, 5, 12),
        PlannedExercise('split_squat', 3, 8, 15),
        PlannedExercise('backpack_row', 3, 8, 15),
        PlannedExercise('towel_leg_curl', 3, 6, 12),
        PlannedExercise('single_leg_calf_raise', 3, 10, 20),
        PlannedExercise('backpack_curl', 2, 10, 15),
      ],
    ),
    (
      SessionKind.fullBody,
      [
        PlannedExercise('hindu_push_up', 3, 5, 12),
        PlannedExercise('hindu_squat', 3, 12, 25),
        PlannedExercise('superman', 3, 10, 20),
        PlannedExercise('single_leg_bridge', 3, 8, 15),
        PlannedExercise('chair_dip', 3, 6, 15),
        PlannedExercise('dead_bug', 2, 8, 12),
      ],
    ),
  ],
};
