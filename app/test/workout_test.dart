import 'package:calolens/core/diary.dart';
import 'package:calolens/core/settings.dart';
import 'package:calolens/core/training.dart';
import 'package:calolens/features/workout/workout_screen.dart';
import 'package:drift/drift.dart' show Value;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:training_core/training_core.dart';

import 'app_harness.dart';

void main() {
  setUpAll(App.loadFont);

  final check = find.byType(SetCheck);

  /// A finished workout with [sets] of the bench press.
  Future<void> bench(
    App a,
    DateTime day,
    double kg,
    List<int> reps, {
    int high = 10,
  }) async {
    final training = TrainingRepository(a.db);
    final id = await a.finish(
      training.start(
        name: 'Push',
        day: day,
        exercises: [
          PlannedExercise('bench_press', reps.length, 6, high),
        ],
        now: day,
      ),
    );
    var w = (await a.finish(training.watch(id).first))!;
    for (final (i, s) in w.sets.indexed) {
      await a.finish(
        training.saveSet(
          s.copyWith(
            kg: Value(kg),
            reps: Value(reps[i]),
            doneAt: Value(day),
          ),
        ),
      );
    }
    w = (await a.finish(training.watch(id).first))!;
    await a.finish(
      training.finish(w, now: day.add(const Duration(minutes: 40))),
    );
  }

  testWidgets('a plan is followed, done and shown in the diary', (t) async {
    final a = App(t);
    await a.start();
    await a.tapText('Log');
    await a.tapText('Workout');
    await a.see(find.text('At home'));
    await a.tapText('At home');
    expect(find.textContaining('You now follow'), findsOneWidget);
    await t.drag(find.byType(Scrollable).last, const Offset(0, 5000));
    await a.settle();
    await a.see(find.text('Start'));
    await a.tapText('Start');
    await a.tap(check.first);
    await a.tap(check.at(1));

    // Closing the app in the middle loses nothing.
    await a.show(const AppSettings(onboarded: true));
    await a.tapText('Log');
    expect(find.textContaining('Go on:'), findsOneWidget);
    await a.tapText('Workout');
    await a.tapText('Finish workout');
    expect(find.text('Workout saved: 2 sets'), findsOneWidget);
    final rows = await a.finish(a.db.select(a.db.workoutSets).get());
    expect(rows, hasLength(2));
    expect(rows.every((s) => s.doneAt != null), isTrue);

    // Undo brings back the open workout with all its sets.
    await a.tapText('Undo');
    final open = await a.finish(a.db.select(a.db.workouts).getSingle());
    expect(open.endedAt, isNull);
    await a.stop();
  });

  testWidgets('the first set asks for its weight, and the rest follow', (
    t,
  ) async {
    final a = App(t);
    final training = TrainingRepository(a.db);
    await a.start();
    final id = await a.finish(
      training.start(
        name: 'Push',
        day: DateTime.now(),
        exercises: const [PlannedExercise('bench_press', 3, 6, 10)],
      ),
    );
    await a.push('/workout/$id');
    expect(find.text('Add weight'), findsNWidgets(3));
    await a.tap(check.first);
    expect(find.text('Set 1'), findsOneWidget);
    await t.enterText(find.byType(TextField).first, '40');
    await a.settle();
    await a.tapText('Done');
    final sets = (await a.finish(training.watch(id).first))!.sets;
    expect(sets.map((s) => s.kg), [40, 40, 40]);
    expect(sets.map((s) => s.doneAt != null), [true, false, false]);
    expect(find.text('40 kg'), findsNWidgets(3));
    await a.stop();
  });

  testWidgets('after a full workout the next one is a little heavier', (
    t,
  ) async {
    final a = App(t);
    final training = TrainingRepository(a.db);
    await a.start();
    final today = DateTime.now();
    await bench(a, addDays(today, -3), 40, [10, 10, 10]);
    final id = await a.finish(
      training.start(
        name: 'Push',
        day: today,
        exercises: const [PlannedExercise('bench_press', 3, 6, 10)],
      ),
    );
    await a.push('/workout/$id');
    expect(find.textContaining('a little heavier'), findsOneWidget);
    expect(find.text('42.5 kg'), findsNWidgets(3));
    expect(find.text('6 reps'), findsNWidgets(3));
    await a.stop();
  });

  testWidgets('trends count the sets of each muscle', (t) async {
    final semantics = t.ensureSemantics();
    final a = App(t);
    await a.start();
    final today = DateTime.now();
    await bench(a, addDays(today, -4), 40, [8, 8, 8]);
    await bench(a, addDays(today, -1), 42.5, [8, 8, 8]);
    await a.tapText('Trends');
    await a.see(find.text('Sets per muscle in a week'));
    await a.see(find.text('Triceps'));
    expect(find.bySemanticsLabel('Chest: 6 sets a week'), findsOneWidget);
    expect(find.bySemanticsLabel('Triceps: 3 sets a week'), findsOneWidget);
    await a.see(find.text('Progress'));
    expect(find.text('Barbell bench press'), findsWidgets);
    semantics.dispose();
    await a.stop();
  });
}
