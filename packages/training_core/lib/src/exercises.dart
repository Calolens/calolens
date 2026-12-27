import 'package:meta/meta.dart';

enum Muscle {
  chest,
  back,
  shoulders,
  biceps,
  triceps,
  quads,
  hamstrings,
  glutes,
  calves,
  core,
}

/// What is written down for a set.
enum ExerciseKind {
  /// Weight and repetitions.
  load,

  /// Repetitions with the own body, with extra weight if wanted.
  body,

  /// Seconds that a position is held.
  hold,

  /// Minutes.
  cardio,
}

/// What is needed for it.
enum Gear { none, dumbbell, barbell, machine }

@immutable
class Exercise {
  const Exercise(
    this.id,
    this.name,
    this.main, {
    this.helping = const [],
    this.kind = ExerciseKind.load,
    this.gear = Gear.none,
  });

  final String id;

  /// In English in every language, as in most gyms.
  final String name;

  /// The muscle it is done for. Null for cardio.
  final Muscle? main;

  /// Muscles that do part of the work.
  final List<Muscle> helping;
  final ExerciseKind kind;
  final Gear gear;

  /// The smallest usual step in kg: two small plates, or the next dumbbell.
  double get step => gear == Gear.dumbbell ? 2 : 2.5;
}

/// Every exercise the app knows, by muscle, the most useful first.
const List<Exercise> exercises = [
  // Chest
  Exercise(
    'bench_press',
    'Barbell bench press',
    Muscle.chest,
    helping: [Muscle.triceps, Muscle.shoulders],
    gear: Gear.barbell,
  ),
  Exercise(
    'db_bench_press',
    'Dumbbell bench press',
    Muscle.chest,
    helping: [Muscle.triceps, Muscle.shoulders],
    gear: Gear.dumbbell,
  ),
  Exercise(
    'incline_db_press',
    'Incline dumbbell press',
    Muscle.chest,
    helping: [Muscle.shoulders, Muscle.triceps],
    gear: Gear.dumbbell,
  ),
  Exercise(
    'incline_bench_press',
    'Incline barbell press',
    Muscle.chest,
    helping: [Muscle.shoulders, Muscle.triceps],
    gear: Gear.barbell,
  ),
  Exercise(
    'chest_press_machine',
    'Machine chest press',
    Muscle.chest,
    helping: [Muscle.triceps, Muscle.shoulders],
    gear: Gear.machine,
  ),
  Exercise('cable_fly', 'Cable fly', Muscle.chest, gear: Gear.machine),
  Exercise('pec_deck', 'Pec deck', Muscle.chest, gear: Gear.machine),
  Exercise(
    'push_up',
    'Push-up',
    Muscle.chest,
    helping: [Muscle.triceps, Muscle.shoulders],
    kind: ExerciseKind.body,
  ),
  Exercise(
    'knee_push_up',
    'Knee push-up',
    Muscle.chest,
    helping: [Muscle.triceps, Muscle.shoulders],
    kind: ExerciseKind.body,
  ),
  Exercise(
    'hindu_push_up',
    'Hindu push-up (dand)',
    Muscle.chest,
    helping: [Muscle.shoulders, Muscle.triceps],
    kind: ExerciseKind.body,
  ),
  // Back
  Exercise(
    'lat_pulldown',
    'Lat pulldown',
    Muscle.back,
    helping: [Muscle.biceps],
    gear: Gear.machine,
  ),
  Exercise(
    'pull_up',
    'Pull-up',
    Muscle.back,
    helping: [Muscle.biceps],
    kind: ExerciseKind.body,
  ),
  Exercise(
    'chin_up',
    'Chin-up',
    Muscle.back,
    helping: [Muscle.biceps],
    kind: ExerciseKind.body,
  ),
  Exercise(
    'barbell_row',
    'Barbell row',
    Muscle.back,
    helping: [Muscle.biceps],
    gear: Gear.barbell,
  ),
  Exercise(
    'db_row',
    'One-arm dumbbell row',
    Muscle.back,
    helping: [Muscle.biceps],
    gear: Gear.dumbbell,
  ),
  Exercise(
    'cable_row',
    'Seated cable row',
    Muscle.back,
    helping: [Muscle.biceps],
    gear: Gear.machine,
  ),
  Exercise(
    'chest_supported_row',
    'Chest-supported row',
    Muscle.back,
    helping: [Muscle.biceps],
    gear: Gear.machine,
  ),
  Exercise(
    'inverted_row',
    'Inverted row',
    Muscle.back,
    helping: [Muscle.biceps],
    kind: ExerciseKind.body,
  ),
  Exercise(
    'backpack_row',
    'Backpack row',
    Muscle.back,
    helping: [Muscle.biceps],
  ),
  Exercise('superman', 'Superman', Muscle.back, kind: ExerciseKind.body),
  Exercise('shrug', 'Dumbbell shrug', Muscle.back, gear: Gear.dumbbell),
  // Shoulders
  Exercise(
    'overhead_press',
    'Barbell overhead press',
    Muscle.shoulders,
    helping: [Muscle.triceps],
    gear: Gear.barbell,
  ),
  Exercise(
    'db_shoulder_press',
    'Dumbbell shoulder press',
    Muscle.shoulders,
    helping: [Muscle.triceps],
    gear: Gear.dumbbell,
  ),
  Exercise(
    'shoulder_press_machine',
    'Machine shoulder press',
    Muscle.shoulders,
    helping: [Muscle.triceps],
    gear: Gear.machine,
  ),
  Exercise(
    'lateral_raise',
    'Lateral raise',
    Muscle.shoulders,
    gear: Gear.dumbbell,
  ),
  Exercise(
    'rear_delt_fly',
    'Rear delt fly',
    Muscle.shoulders,
    helping: [Muscle.back],
    gear: Gear.dumbbell,
  ),
  Exercise(
    'face_pull',
    'Face pull',
    Muscle.shoulders,
    helping: [Muscle.back],
    gear: Gear.machine,
  ),
  Exercise(
    'pike_push_up',
    'Pike push-up',
    Muscle.shoulders,
    helping: [Muscle.triceps],
    kind: ExerciseKind.body,
  ),
  // Biceps
  Exercise('db_curl', 'Dumbbell curl', Muscle.biceps, gear: Gear.dumbbell),
  Exercise('barbell_curl', 'Barbell curl', Muscle.biceps, gear: Gear.barbell),
  Exercise('hammer_curl', 'Hammer curl', Muscle.biceps, gear: Gear.dumbbell),
  Exercise('cable_curl', 'Cable curl', Muscle.biceps, gear: Gear.machine),
  Exercise('backpack_curl', 'Backpack curl', Muscle.biceps),
  // Triceps
  Exercise(
    'triceps_pushdown',
    'Triceps pushdown',
    Muscle.triceps,
    gear: Gear.machine,
  ),
  Exercise(
    'overhead_triceps',
    'Overhead triceps extension',
    Muscle.triceps,
    gear: Gear.dumbbell,
  ),
  Exercise(
    'skull_crusher',
    'Skull crusher',
    Muscle.triceps,
    gear: Gear.barbell,
  ),
  Exercise(
    'dip',
    'Dip',
    Muscle.triceps,
    helping: [Muscle.chest, Muscle.shoulders],
    kind: ExerciseKind.body,
  ),
  Exercise(
    'chair_dip',
    'Chair dip',
    Muscle.triceps,
    helping: [Muscle.shoulders],
    kind: ExerciseKind.body,
  ),
  // Quads
  Exercise(
    'back_squat',
    'Barbell squat',
    Muscle.quads,
    helping: [Muscle.glutes],
    gear: Gear.barbell,
  ),
  Exercise(
    'front_squat',
    'Front squat',
    Muscle.quads,
    helping: [Muscle.glutes],
    gear: Gear.barbell,
  ),
  Exercise(
    'goblet_squat',
    'Goblet squat',
    Muscle.quads,
    helping: [Muscle.glutes],
    gear: Gear.dumbbell,
  ),
  Exercise(
    'leg_press',
    'Leg press',
    Muscle.quads,
    helping: [Muscle.glutes],
    gear: Gear.machine,
  ),
  Exercise('leg_extension', 'Leg extension', Muscle.quads, gear: Gear.machine),
  Exercise(
    'split_squat',
    'Bulgarian split squat',
    Muscle.quads,
    helping: [Muscle.glutes],
    gear: Gear.dumbbell,
  ),
  Exercise(
    'lunge',
    'Walking lunge',
    Muscle.quads,
    helping: [Muscle.glutes],
    kind: ExerciseKind.body,
  ),
  Exercise(
    'bodyweight_squat',
    'Bodyweight squat',
    Muscle.quads,
    helping: [Muscle.glutes],
    kind: ExerciseKind.body,
  ),
  Exercise(
    'hindu_squat',
    'Hindu squat (baithak)',
    Muscle.quads,
    helping: [Muscle.calves, Muscle.glutes],
    kind: ExerciseKind.body,
  ),
  Exercise(
    'step_up',
    'Step-up',
    Muscle.quads,
    helping: [Muscle.glutes],
    kind: ExerciseKind.body,
  ),
  Exercise('wall_sit', 'Wall sit', Muscle.quads, kind: ExerciseKind.hold),
  // Hamstrings
  Exercise(
    'romanian_deadlift',
    'Romanian deadlift',
    Muscle.hamstrings,
    helping: [Muscle.glutes, Muscle.back],
    gear: Gear.barbell,
  ),
  Exercise(
    'db_romanian_deadlift',
    'Dumbbell Romanian deadlift',
    Muscle.hamstrings,
    helping: [Muscle.glutes, Muscle.back],
    gear: Gear.dumbbell,
  ),
  Exercise(
    'deadlift',
    'Deadlift',
    Muscle.hamstrings,
    helping: [Muscle.glutes, Muscle.back, Muscle.quads],
    gear: Gear.barbell,
  ),
  Exercise('leg_curl', 'Leg curl', Muscle.hamstrings, gear: Gear.machine),
  Exercise(
    'towel_leg_curl',
    'Sliding towel leg curl',
    Muscle.hamstrings,
    helping: [Muscle.glutes],
    kind: ExerciseKind.body,
  ),
  // Glutes
  Exercise(
    'hip_thrust',
    'Barbell hip thrust',
    Muscle.glutes,
    helping: [Muscle.hamstrings],
    gear: Gear.barbell,
  ),
  Exercise(
    'glute_bridge',
    'Glute bridge',
    Muscle.glutes,
    helping: [Muscle.hamstrings],
    kind: ExerciseKind.body,
  ),
  Exercise(
    'single_leg_bridge',
    'Single-leg glute bridge',
    Muscle.glutes,
    helping: [Muscle.hamstrings],
    kind: ExerciseKind.body,
  ),
  Exercise('hip_abduction', 'Hip abduction', Muscle.glutes, gear: Gear.machine),
  // Calves
  Exercise(
    'standing_calf_raise',
    'Standing calf raise',
    Muscle.calves,
    gear: Gear.machine,
  ),
  Exercise(
    'seated_calf_raise',
    'Seated calf raise',
    Muscle.calves,
    gear: Gear.machine,
  ),
  Exercise(
    'single_leg_calf_raise',
    'Single-leg calf raise',
    Muscle.calves,
    kind: ExerciseKind.body,
  ),
  // Core
  Exercise('plank', 'Plank', Muscle.core, kind: ExerciseKind.hold),
  Exercise('side_plank', 'Side plank', Muscle.core, kind: ExerciseKind.hold),
  Exercise('dead_bug', 'Dead bug', Muscle.core, kind: ExerciseKind.body),
  Exercise('crunch', 'Crunch', Muscle.core, kind: ExerciseKind.body),
  Exercise('cable_crunch', 'Cable crunch', Muscle.core, gear: Gear.machine),
  Exercise(
    'hanging_leg_raise',
    'Hanging leg raise',
    Muscle.core,
    kind: ExerciseKind.body,
  ),
  // Cardio
  Exercise('walk', 'Brisk walk', null, kind: ExerciseKind.cardio),
  Exercise('run', 'Run', null, kind: ExerciseKind.cardio),
  Exercise('cycle', 'Cycling', null, kind: ExerciseKind.cardio),
  Exercise('swim', 'Swimming', null, kind: ExerciseKind.cardio),
  Exercise('skip', 'Skipping rope', null, kind: ExerciseKind.cardio),
  Exercise('surya_namaskar', 'Surya namaskar', null, kind: ExerciseKind.cardio),
  Exercise('sport', 'Sport', null, kind: ExerciseKind.cardio),
];

final Map<String, Exercise> exercisesById = {
  for (final e in exercises) e.id: e,
};
