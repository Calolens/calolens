import 'dart:convert';

import 'package:test/test.dart';
import 'package:training_core/training_core.dart';

void main() {
  test('every exercise is named once and never helps its own muscle', () {
    expect(exercises, hasLength(greaterThan(65)));
    expect(exercises.map((e) => e.id).toSet(), hasLength(exercises.length));
    expect(exercises.map((e) => e.name).toSet(), hasLength(exercises.length));
    for (final e in exercises) {
      expect(e.main == null, e.kind == ExerciseKind.cardio, reason: e.id);
      expect(e.helping, isNot(contains(e.main)), reason: e.id);
      expect(e.helping.toSet(), hasLength(e.helping.length), reason: e.id);
    }
    // Every muscle can be trained without a gym.
    for (final m in Muscle.values) {
      expect(
        exercises.any((e) => e.main == m && e.gear == Gear.none),
        isTrue,
        reason: m.name,
      );
    }
  });

  group('starter plans', () {
    for (final p in StarterPlan.values) {
      test('${p.name} uses known exercises and trains every muscle', () {
        expect(p.sessions, hasLength(p.weekdays.length));
        final done = <Exercise>[];
        for (final (_, list) in p.sessions) {
          expect(list.map((e) => e.id).toSet(), hasLength(list.length));
          for (final e in list) {
            final x = exercisesById[e.id];
            expect(x, isNotNull, reason: e.id);
            expect(e.low, lessThan(e.high), reason: e.id);
            if (p == StarterPlan.home) {
              expect(x!.gear, isNot(Gear.barbell));
              expect(x.gear, isNot(Gear.machine));
            }
            done.addAll([for (var i = 0; i < e.sets; i++) x!]);
          }
        }
        final sets = setsPerMuscle(done);
        final beginner = p.weekdays.length == 3;
        for (final m in Muscle.values) {
          // Small muscles need less in a beginner's plan.
          expect(sets[m], greaterThanOrEqualTo(beginner ? 2 : 6), reason: '$m');
          expect(sets[m], lessThanOrEqualTo(20), reason: '$m');
        }
        for (final m in [Muscle.chest, Muscle.back, Muscle.quads]) {
          final range = weeklySetRange(beginner: beginner);
          expect(
            sets[m],
            inInclusiveRange(range.low, range.high),
            reason: '$m',
          );
        }
      });
    }
  });

  test('a plan survives being stored', () {
    const s = Session('Push', [PlannedExercise('bench_press', 4, 6, 10)]);
    final back = Session.fromJson(
      jsonDecode(jsonEncode(s.toJson())) as Map<String, Object?>,
    );
    expect(back.name, 'Push');
    expect(back.exercises, s.exercises);
    expect(back.sets, 4);
  });

  test('workouts of a plan take turns', () {
    expect(nextSession(3, null), 0);
    expect(nextSession(3, 0), 1);
    expect(nextSession(3, 2), 0);
    expect(nextSession(0, 5), 0);
  });

  test('helping muscles count half', () {
    final bench = exercisesById['bench_press']!;
    final walk = exercisesById['walk']!;
    expect(setsPerMuscle([bench, bench, bench, walk]), {
      Muscle.chest: 3,
      Muscle.triceps: 1.5,
      Muscle.shoulders: 1.5,
    });
  });

  group('the next workout', () {
    final bench = exercisesById['bench_press']!;
    NextStep next(List<int> reps, {double kg = 40}) => nextStep(
      bench,
      [for (final r in reps) DoneSet(kg: kg, reps: r)],
      low: 6,
      high: 10,
    );

    test('is heavier when every set reached the top', () {
      final n = next([10, 10, 11]);
      expect(n.heavier, isTrue);
      expect(n.sets.map((s) => (s.kg, s.reps)), [
        (42.5, 6),
        (42.5, 6),
        (42.5, 6),
      ]);
    });

    test('stays the same until then', () {
      final n = next([10, 9, 8]);
      expect(n.heavier, isFalse);
      expect(n.sets.map((s) => (s.kg, s.reps)), [(40, 10), (40, 9), (40, 8)]);
      expect(next([]).sets, isEmpty);
      expect(next([10, 10], kg: 0).heavier, isFalse);
    });

    test('never adds weight to an exercise without any', () {
      final n = nextStep(
        exercisesById['push_up']!,
        const [DoneSet(reps: 20)],
        low: 6,
        high: 15,
      );
      expect(n.heavier, isFalse);
    });
  });

  test('strength is only estimated where the formula fits', () {
    expect(const DoneSet(kg: 100, reps: 1).oneRepMax, 100);
    expect(const DoneSet(kg: 60, reps: 10).oneRepMax, 80);
    expect(const DoneSet(kg: 60, reps: 15).oneRepMax, isNull);
    expect(const DoneSet(reps: 10).oneRepMax, isNull);
    expect(
      bestOf(exercisesById['bench_press']!, const [
        DoneSet(kg: 60, reps: 10),
        DoneSet(kg: 70, reps: 3),
      ]),
      80,
    );
    expect(bestOf(exercisesById['push_up']!, const [DoneSet(reps: 8)]), 8);
  });
}
