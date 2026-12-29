import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:training_core/training_core.dart';
import 'package:uuid/uuid.dart';

import 'db/database.dart';
import 'diary.dart';
import 'units.dart';

/// A workout with its sets, in the order they are done.
class Workout {
  const Workout(this.row, this.sets);

  final WorkoutRow row;
  final List<WorkoutSetRow> sets;

  bool get running => row.endedAt == null;

  /// The longest a workout can last. One of another day starts further back.
  static const _longest = Duration(hours: 12);

  /// Whether it goes on at [now], also after midnight. A workout that is added
  /// to another day has no real times.
  bool isLive(DateTime now) {
    final since = now.difference(row.startedAt);
    return running && !since.isNegative && since < _longest;
  }

  Iterable<WorkoutSetRow> get done => sets.where((s) => s.doneAt != null);

  /// The sets of each exercise, in order.
  List<List<WorkoutSetRow>> get exercises {
    final out = <int, List<WorkoutSetRow>>{};
    for (final s in sets) {
      (out[s.exercise] ??= []).add(s);
    }
    return out.values.toList();
  }

  /// From the first moment to the last set, or to the end.
  Duration get length {
    final last = done
        .map((s) => s.doneAt!)
        .fold(row.startedAt, (a, b) => b.isAfter(a) ? b : a);
    return last.difference(row.startedAt);
  }
}

/// A plan of the user.
class Plan {
  Plan(this.row)
    : sessions = [
        for (final s in jsonDecode(row.sessionsJson) as List<Object?>)
          Session.fromJson(s! as Map<String, Object?>),
      ];

  final RoutineRow row;
  final List<Session> sessions;

  /// Monday is 0.
  bool isOn(int weekday) => row.weekdays & (1 << weekday) != 0;
}

String sessionsToJson(List<Session> s) =>
    jsonEncode([for (final x in s) x.toJson()]);

int weekdaysToBits(Iterable<int> days) => days.fold(0, (b, d) => b | 1 << d);

extension SetValues on WorkoutSetRow {
  DoneSet get value => DoneSet(kg: kg, reps: reps, minutes: minutes);
}

extension CustomExerciseToDomain on CustomExerciseRow {
  Exercise toExercise() => Exercise(
    id,
    name,
    Muscle.values.asNameMap()[muscle],
    kind: ExerciseKind.values.asNameMap()[kind] ?? ExerciseKind.load,
  );
}

class TrainingRepository {
  TrainingRepository(this._db);

  final AppDatabase _db;
  static const _uuid = Uuid();

  // Exercises

  /// The exercises of the user first, then those of the app.
  Stream<List<Exercise>> watchExercises() =>
      (_db.select(_db.customExercises)
            ..where((t) => t.archived.not())
            ..orderBy([(t) => OrderingTerm.asc(t.name)]))
          .watch()
          .map((own) => [for (final e in own) e.toExercise(), ...exercises]);

  Future<Exercise?> exercise(String id) async =>
      exercisesById[id] ??
      (await (_db.select(
        _db.customExercises,
      )..where((t) => t.id.equals(id))).getSingleOrNull())?.toExercise();

  Future<Exercise> addExercise(
    String name,
    Muscle? muscle,
    ExerciseKind kind,
  ) async {
    final row = CustomExerciseRow(
      id: 'own:${_uuid.v4()}',
      name: name.trim(),
      muscle: muscle?.name ?? '',
      kind: kind.name,
      archived: false,
      updatedAt: DateTime.now(),
    );
    await _db.into(_db.customExercises).insert(row);
    return row.toExercise();
  }

  // Plans

  Stream<List<Plan>> watchPlans() =>
      (_db.select(_db.routines)..orderBy([
            (t) => OrderingTerm.desc(t.active),
            (t) => OrderingTerm.desc(t.updatedAt),
          ]))
          .watch()
          .map((rows) => [for (final r in rows) Plan(r)]);

  /// Stores a plan and follows it from now on.
  Future<String> savePlan({
    required String name,
    required List<Session> sessions,
    required Iterable<int> weekdays,
    String? id,
  }) => _db.transaction(() async {
    final key = id ?? _uuid.v4();
    await _db
        .update(_db.routines)
        .write(const RoutinesCompanion(active: Value(false)));
    await _db
        .into(_db.routines)
        .insertOnConflictUpdate(
          RoutineRow(
            id: key,
            name: name.trim(),
            sessionsJson: sessionsToJson(sessions),
            weekdays: weekdaysToBits(weekdays),
            active: true,
            updatedAt: DateTime.now(),
          ),
        );
    return key;
  });

  /// Changes a plan, followed or not.
  Future<void> updatePlan(
    String id, {
    required String name,
    required List<Session> sessions,
    required Iterable<int> weekdays,
  }) => (_db.update(_db.routines)..where((t) => t.id.equals(id))).write(
    RoutinesCompanion(
      name: Value(name.trim()),
      sessionsJson: Value(sessionsToJson(sessions)),
      weekdays: Value(weekdaysToBits(weekdays)),
      updatedAt: Value(DateTime.now()),
    ),
  );

  /// Follows the plan [id], or none.
  Future<void> follow(String? id) => _db.transaction(() async {
    await _db
        .update(_db.routines)
        .write(const RoutinesCompanion(active: Value(false)));
    if (id == null) return;
    await (_db.update(_db.routines)..where((t) => t.id.equals(id))).write(
      const RoutinesCompanion(active: Value(true)),
    );
  });

  Future<void> deletePlan(String id) =>
      (_db.delete(_db.routines)..where((t) => t.id.equals(id))).go();

  /// The way back from [savePlan], [follow] and [deletePlan].
  Future<List<RoutineRow>> plans() => _db.select(_db.routines).get();

  Future<void> restorePlans(List<RoutineRow> rows) => _db.batch(
    (b) => b
      ..deleteAll(_db.routines)
      ..insertAll(_db.routines, rows),
  );

  /// Which workout of [plan] comes next.
  Future<int> nextOf(Plan plan) => watchNext(plan).first;

  /// The same, and again after a workout ends or is deleted.
  Stream<int> watchNext(Plan plan) =>
      (_db.select(_db.workouts)
            ..where(
              (t) => t.routineId.equals(plan.row.id) & t.endedAt.isNotNull(),
            )
            ..orderBy([(t) => OrderingTerm.desc(t.startedAt)])
            ..limit(1))
          .watchSingleOrNull()
          .map((last) => nextSession(plan.sessions.length, last?.session));

  // Workouts

  Stream<List<Workout>> _watch(
    Expression<bool> which, {
    bool newest = false,
    int? limit,
  }) {
    final w = _db.workouts, s = _db.workoutSets;
    final query =
        _db.select(w).join([leftOuterJoin(s, s.workoutId.equalsExp(w.id))])
          ..where(which)
          ..orderBy([
            if (newest)
              OrderingTerm.desc(w.startedAt)
            else
              OrderingTerm.asc(w.startedAt),
            OrderingTerm.asc(s.exercise),
            OrderingTerm.asc(s.position),
          ]);
    return query.watch().map((rows) {
      final out = <String, Workout>{};
      for (final r in rows) {
        final row = r.readTable(w), set = r.readTableOrNull(s);
        final workout = out.putIfAbsent(row.id, () => Workout(row, []));
        if (set != null) workout.sets.add(set);
      }
      final all = out.values.toList();
      return limit == null ? all : all.take(limit).toList();
    });
  }

  Stream<List<Workout>> watchDay(DateTime day) =>
      _watch(_db.workouts.day.equals(dayKey(day)));

  Stream<List<Workout>> watchDays(DateTime from, DateTime to) =>
      _watch(_db.workouts.day.isBetweenValues(dayKey(from), dayKey(to)));

  Stream<Workout?> watch(String id) =>
      _watch(_db.workouts.id.equals(id)).map((all) => all.firstOrNull);

  /// The one that is going on, if any.
  Stream<Workout?> watchRunning() => _watch(
    _db.workouts.endedAt.isNull(),
    newest: true,
    limit: 1,
  ).map((all) => all.firstOrNull);

  Future<Workout?> last() async => (await _watch(
    _db.workouts.endedAt.isNotNull(),
    newest: true,
    limit: 1,
  ).first).firstOrNull;

  /// The sets of [exerciseId] in the last workout that had it.
  Future<List<WorkoutSetRow>> lastSets(String exerciseId) async {
    final w = _db.workouts, s = _db.workoutSets;
    final rows =
        await (_db.select(s).join([innerJoin(w, w.id.equalsExp(s.workoutId))])
              ..where(
                s.exerciseId.equals(exerciseId) &
                    s.doneAt.isNotNull() &
                    w.endedAt.isNotNull(),
              )
              ..orderBy([
                OrderingTerm.desc(w.startedAt),
                OrderingTerm.asc(s.position),
              ])
              ..limit(30))
            .get();
    if (rows.isEmpty) return const [];
    final first = rows.first.readTable(w).id;
    return [
      for (final r in rows)
        if (r.readTable(w).id == first) r.readTable(s),
    ];
  }

  /// Starts a workout with the sets of [exercises], filled in from last time.
  Future<String> start({
    required String name,
    required DateTime day,
    List<PlannedExercise> exercises = const [],
    String? routineId,
    int? session,
    DateTime? now,
  }) => _db.transaction(() async {
    final id = _uuid.v4(), time = now ?? DateTime.now();
    await _db
        .into(_db.workouts)
        .insert(
          WorkoutRow(
            id: id,
            day: dayKey(day),
            name: name,
            routineId: routineId,
            session: session,
            startedAt: time,
            updatedAt: time,
          ),
        );
    for (final (i, e) in exercises.indexed) {
      final x = await exercise(e.id);
      if (x != null) await _insert(id, i, x, plan: e);
    }
    return id;
  });

  /// The next plate or dumbbell of someone who counts in pounds. Null for the
  /// usual step in kg.
  Future<double?> _step() async {
    final row = await (_db.select(
      _db.settings,
    )..where((t) => t.key.equals('units'))).getSingleOrNull();
    return row?.value == Units.us.name
        ? Units.us.read(Measure.weight, usWeightStep)
        : null;
  }

  Future<void> _insert(
    String workoutId,
    int place,
    Exercise x, {
    PlannedExercise? plan,
  }) async {
    final before = await lastSets(x.id);
    final low = plan?.low ?? before.firstOrNull?.low;
    final high = plan?.high ?? before.firstOrNull?.high;
    final next = nextStep(
      x,
      [for (final s in before) s.value],
      low: low ?? 8,
      high: high ?? 12,
      step: await _step(),
    ).sets;
    final count =
        plan?.sets ??
        (before.isNotEmpty
            ? before.length
            : x.kind == ExerciseKind.cardio
            ? 1
            : 3);
    final timed = x.kind == ExerciseKind.cardio || x.kind == ExerciseKind.hold;
    await _db.batch(
      (b) => b.insertAll(_db.workoutSets, [
        for (var i = 0; i < count; i++)
          WorkoutSetRow(
            id: _uuid.v4(),
            workoutId: workoutId,
            exerciseId: x.id,
            exerciseName: x.name,
            exercise: place,
            position: i,
            kg: timed ? null : (next.elementAtOrNull(i) ?? next.lastOrNull)?.kg,
            reps: timed
                ? null
                : (next.elementAtOrNull(i) ?? next.lastOrNull)?.reps ??
                      low ??
                      8,
            minutes: !timed
                ? null
                : (next.elementAtOrNull(i) ?? next.lastOrNull)?.minutes ??
                      (x.kind == ExerciseKind.hold
                          ? (low ?? 30) / 60
                          : (low ?? 20).toDouble()),
            low: low,
            high: high,
          ),
      ]),
    );
  }

  /// Adds an exercise at the end of a workout.
  Future<void> addTo(String workoutId, Exercise x) => _db.transaction(() async {
    final place = await _db
        .customSelect(
          'SELECT coalesce(max(exercise) + 1, 0) AS n FROM workout_sets '
          'WHERE workout_id = ?',
          variables: [Variable(workoutId)],
        )
        .map((r) => r.read<int>('n'))
        .getSingle();
    await _insert(workoutId, place, x);
  });

  /// One more set like [s], at the end of its exercise.
  Future<void> addSet(WorkoutSetRow s) => _db.transaction(() async {
    final n = await _db
        .customSelect(
          'SELECT max(position) + 1 AS n FROM workout_sets '
          'WHERE workout_id = ? AND exercise = ?',
          variables: [Variable(s.workoutId), Variable(s.exercise)],
        )
        .map((r) => r.read<int>('n'))
        .getSingle();
    await _db
        .into(_db.workoutSets)
        .insert(
          s.copyWith(id: _uuid.v4(), position: n, doneAt: const Value(null)),
        );
  });

  /// Stores [s] as it is now, done or not.
  Future<void> saveSet(WorkoutSetRow s) => _db.transaction(() async {
    await _db
        .into(_db.workoutSets)
        .insertOnConflictUpdate(s.toCompanion(false));
    await _touch(s.workoutId);
  });

  Future<void> deleteSets(Iterable<WorkoutSetRow> sets) async {
    if (sets.isEmpty) return;
    await _db.transaction(() async {
      await (_db.delete(
        _db.workoutSets,
      )..where((t) => t.id.isIn([for (final s in sets) s.id]))).go();
      await _touch(sets.first.workoutId);
    });
  }

  /// The way back from [deleteSets].
  Future<void> restoreSets(Iterable<WorkoutSetRow> sets) => _db.batch(
    (b) => b.insertAllOnConflictUpdate(_db.workoutSets, [
      for (final s in sets) s.toCompanion(false),
    ]),
  );

  Future<void> _touch(String id) =>
      (_db.update(_db.workouts)..where((t) => t.id.equals(id))).write(
        WorkoutsCompanion(updatedAt: Value(DateTime.now())),
      );

  /// Ends a workout. Sets that were not done go. False when none was done, and
  /// then the whole workout goes.
  Future<bool> finish(Workout w, {DateTime? now}) => _db.transaction(() async {
    // As they are now. The page may not know yet of a set just ticked.
    final sets = await (_db.select(
      _db.workoutSets,
    )..where((t) => t.workoutId.equals(w.row.id))).get();
    final open = [
      for (final s in sets)
        if (s.doneAt == null) s,
    ];
    if (open.length == sets.length) {
      await delete(w.row.id);
      return false;
    }
    await deleteSets(open);
    final time = now ?? DateTime.now();
    await (_db.update(_db.workouts)..where((t) => t.id.equals(w.row.id))).write(
      WorkoutsCompanion(endedAt: Value(time), updatedAt: Value(time)),
    );
    return true;
  });

  Future<void> delete(String id) =>
      (_db.delete(_db.workouts)..where((t) => t.id.equals(id))).go();

  /// The way back from [finish] and [delete].
  Future<void> restore(Workout w) => _db.transaction(() async {
    await _db
        .into(_db.workouts)
        .insertOnConflictUpdate(w.row.toCompanion(false));
    await restoreSets(w.sets);
  });
}
