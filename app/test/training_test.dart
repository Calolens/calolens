import 'package:calolens/core/db/database.dart';
import 'package:calolens/core/diary.dart';
import 'package:calolens/core/training.dart';
import 'package:calolens/features/backup/backup.dart';
import 'package:drift/drift.dart' show Value;
import 'package:flutter_test/flutter_test.dart';
import 'package:food_core/food_core.dart' show Goal;
import 'package:training_core/training_core.dart';

import 'support.dart';

void main() {
  late AppDatabase db;
  late TrainingRepository training;
  late DiaryRepository diary;
  setUp(() {
    db = memoryDb();
    training = TrainingRepository(db);
    diary = DiaryRepository(db);
  });
  tearDown(() => db.close());

  // A Friday.
  final day = DateTime(2026, 12, 25);
  const bench = PlannedExercise('bench_press', 3, 6, 10);

  /// Does a workout of [exercises] with [edit] for every set.
  Future<Workout> done(
    DateTime at,
    List<PlannedExercise> exercises, {
    WorkoutSetRow Function(WorkoutSetRow)? edit,
    String? routineId,
    int? session,
  }) async {
    final id = await training.start(
      name: 'Push',
      day: at,
      exercises: exercises,
      routineId: routineId,
      session: session,
      now: at,
    );
    for (final s in (await training.watch(id).first)!.sets) {
      final e = edit?.call(s) ?? s;
      await training.saveSet(
        e.copyWith(doneAt: Value(at.add(Duration(minutes: s.position + 1)))),
      );
    }
    await training.finish(
      (await training.watch(id).first)!,
      now: at.add(const Duration(minutes: 40)),
    );
    return (await training.watch(id).first)!;
  }

  test('a set is stored at once and a workout can go on later', () async {
    final id = await training.start(name: 'Push', day: day, exercises: [bench]);
    final set = (await training.watch(id).first)!.sets.first;
    expect((set.reps, set.kg, set.doneAt), (6, null, null));
    await training.saveSet(
      set.copyWith(kg: const Value(40), doneAt: Value(day)),
    );
    // Another start of the app.
    final running = (await TrainingRepository(db).watchRunning().first)!;
    expect(running.row.id, id);
    expect(running.done.single.kg, 40);
    // A tap by mistake is taken back.
    await training.saveSet(
      running.sets.first.copyWith(doneAt: const Value(null)),
    );
    expect((await training.watch(id).first)!.done, isEmpty);
  });

  test(
    'sets are filled in from last time, heavier when they were easy',
    () async {
      await done(day, [
        bench,
      ], edit: (s) => s.copyWith(kg: const Value(40), reps: const Value(8)));
      Future<List<(double?, int?)>> next() async {
        final id = await training.start(
          name: 'Push',
          day: day,
          exercises: [bench],
        );
        final sets = (await training.watch(id).first)!.sets;
        await training.delete(id);
        return [for (final s in sets) (s.kg, s.reps)];
      }

      expect(await next(), [(40, 8), (40, 8), (40, 8)]);
      await done(addDays(day, 2), [
        bench,
      ], edit: (s) => s.copyWith(kg: const Value(40), reps: const Value(10)));
      expect(await next(), [(42.5, 6), (42.5, 6), (42.5, 6)]);
    },
  );

  test(
    'sets that were not done go at the end, and undo brings them back',
    () async {
      final id = await training.start(
        name: 'Push',
        day: day,
        exercises: [bench],
      );
      final before = (await training.watch(id).first)!;
      await training.saveSet(before.sets.first.copyWith(doneAt: Value(day)));
      final open = (await training.watch(id).first)!;
      expect(await training.finish(open), isTrue);
      final ended = (await training.watch(id).first)!;
      expect(ended.sets, hasLength(1));
      expect(ended.running, isFalse);
      await training.restore(open);
      final back = (await training.watch(id).first)!;
      expect(back.sets, hasLength(3));
      expect(back.running, isTrue);
    },
  );

  test('a workout without any set leaves nothing behind', () async {
    final id = await training.start(name: 'Push', day: day, exercises: [bench]);
    expect(await training.finish((await training.watch(id).first)!), isFalse);
    expect(await training.watchDay(day).first, isEmpty);
    expect(await db.select(db.workoutSets).get(), isEmpty);
  });

  test('exercises and sets can be added and taken out', () async {
    final id = await training.start(name: 'Mine', day: day);
    final own = await training.addExercise(
      ' Rope climb ',
      Muscle.back,
      ExerciseKind.body,
    );
    await training.addTo(id, exercisesById['plank']!);
    await training.addTo(id, own);
    var w = (await training.watch(id).first)!;
    expect(w.exercises.map((e) => e.first.exerciseName), [
      'Plank',
      'Rope climb',
    ]);
    expect(w.sets.first.minutes, 0.5);
    await training.addSet(w.exercises.last.last);
    w = (await training.watch(id).first)!;
    expect(w.exercises.last, hasLength(4));
    final gone = w.exercises.first;
    await training.deleteSets(gone);
    expect((await training.watch(id).first)!.exercises, hasLength(1));
    await training.restoreSets(gone);
    expect((await training.watch(id).first)!.exercises, hasLength(2));
    expect((await training.watchExercises().first).first.name, 'Rope climb');
  });

  test('only one plan is followed and its workouts take turns', () async {
    final a = await training.savePlan(
      name: 'A',
      sessions: const [
        Session('Push', [bench]),
        Session('Pull', []),
      ],
      weekdays: const [0, 4],
    );
    await training.savePlan(name: 'B', sessions: const [], weekdays: const [1]);
    var plans = await training.watchPlans().first;
    expect(plans.map((p) => (p.row.name, p.row.active)), [
      ('B', true),
      ('A', false),
    ]);
    await training.follow(a);
    plans = await training.watchPlans().first;
    expect(plans.first.row.name, 'A');
    expect(
      [for (var d = 0; d < 7; d++) plans.first.isOn(d)],
      [
        true, false, false, false, true, false, false, //
      ],
    );
    expect(await training.nextOf(plans.first), 0);
    await done(day, [bench], routineId: a, session: 0);
    expect(await training.nextOf(plans.first), 1);

    final rows = await training.plans();
    await training.deletePlan(a);
    expect(await training.watchPlans().first, hasLength(1));
    await training.restorePlans(rows);
    expect(await training.watchPlans().first, hasLength(2));
  });

  group('the goal of a training day', () {
    const goal = Goal(kcal: 2000, protein: 140, carbs: 210, fat: 67);
    Future<GoalBook> book() => diary.watchGoals().first;

    setUp(() async {
      await diary.saveGoal(goal, method: 'manual', trainingDays: 3);
      await db
          .update(db.goals)
          .write(const GoalsCompanion(startDay: Value('2026-12-01')));
    });

    test('has more carbs, and the week adds up', () async {
      await done(day, [bench]);
      final b = await book();
      final on = b.on(day, now: day)!, off = b.on(addDays(day, 1), now: day)!;
      expect(on.carbs, greaterThan(goal.carbs));
      expect(off.carbs, closeTo(on.carbs * 0.8, 1));
      expect((on.protein, on.fat), (goal.protein, goal.fat));
      expect(3 * on.kcal + 4 * off.kcal, closeTo(7 * goal.kcal, 30));
    });

    test('counts a walk as a rest day', () async {
      await done(day, const [PlannedExercise('walk', 1, 20, 40)]);
      expect((await book()).on(day, now: day)!.kcal, lessThan(goal.kcal));
    });

    test('follows the plan from today on, and the diary before', () async {
      await training.savePlan(
        name: 'A',
        sessions: const [
          Session('Push', [bench]),
        ],
        weekdays: const [4],
      );
      final b = await book();
      expect(b.on(day, now: day)!.kcal, greaterThan(goal.kcal));
      expect(b.on(addDays(day, 7), now: day)!.kcal, greaterThan(goal.kcal));
      // Last Friday nothing was logged.
      expect(b.on(addDays(day, -7), now: day)!.kcal, lessThan(goal.kcal));
    });

    test('stays the same without that choice', () async {
      await db
          .update(db.goals)
          .write(const GoalsCompanion(trainingDays: Value(null)));
      await done(day, [bench]);
      expect((await book()).on(day, now: day)!.kcal, goal.kcal);
    });
  });

  test('tape measures of a day are kept one by one', () async {
    await diary.saveMeasures(day, waist: 84, neck: 36);
    await diary.saveMeasures(day, bodyFat: 0.2);
    await diary.saveMeasures(day, waist: 83);
    final m = (await diary.watchMeasures(DateTime(2026)).first).single;
    expect((m.waist, m.neck, m.bodyFat, m.hips), (83, 36, 0.2, null));
  });

  test('a backup keeps training, plans and measures', () async {
    final plan = await training.savePlan(
      name: 'A',
      sessions: const [
        Session('Push', [bench]),
      ],
      weekdays: const [4],
    );
    await training.addExercise('Rope climb', Muscle.back, ExerciseKind.body);
    await done(day, [bench], routineId: plan, session: 0);
    await diary.saveMeasures(day, waist: 84);
    final file = await backupOf(db, passphrase: 'correct horse battery');

    final other = memoryDb();
    addTearDown(other.close);
    final there = TrainingRepository(other);
    await there.savePlan(name: 'Mine', sessions: const [], weekdays: const [1]);
    expect(await BackupService(other, testFolder()).isNew(), isFalse);
    for (var i = 0; i < 2; i++) {
      await restoreInto(other, file, passphrase: 'correct horse battery');
      final w = (await there.watchDay(day).first).single;
      expect(w.sets, hasLength(3));
      expect(
        (await DiaryRepository(
          other,
        ).watchMeasures(DateTime(2026)).first).single.waist,
        84,
      );
      // The plan of this phone stays the one that is followed.
      final plans = await there.watchPlans().first;
      expect(plans.map((p) => (p.row.name, p.row.active)), [
        ('Mine', true),
        ('A', false),
      ]);
      expect((await there.watchExercises().first).first.name, 'Rope climb');
    }
  });
}
