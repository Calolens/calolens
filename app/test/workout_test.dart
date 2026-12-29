import 'package:calolens/core/diary.dart';
import 'package:calolens/core/settings.dart';
import 'package:calolens/core/training.dart';
import 'package:calolens/features/workout/workout_screen.dart';
import 'package:calolens/widgets/choice_card.dart';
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
        exercises: [PlannedExercise('bench_press', reps.length, 6, high)],
        now: day,
      ),
    );
    var w = (await a.finish(training.watch(id).first))!;
    for (final (i, s) in w.sets.indexed) {
      await a.finish(
        training.saveSet(
          s.copyWith(kg: Value(kg), reps: Value(reps[i]), doneAt: Value(day)),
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
    await a.tap(find.textContaining('Go on:'));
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

  testWidgets('another plan moves nothing under the finger', (t) async {
    final a = App(t);
    await a.start();
    await a.tapText('Log');
    await a.tapText('Workout');
    final cards = find.byType(ChoiceCard);
    final names = [for (final c in t.widgetList<ChoiceCard>(cards)) c.title];
    expect(names, hasLength(4));

    // The first plan brings the large card, the next ones change its height,
    // and a tap on the followed one takes it away.
    for (final name in [names[1], names[3], names[0], names[0]]) {
      final card = find.widgetWithText(ChoiceCard, name);
      await a.see(card);
      await t.tap(card);
      final at = [t.getTopLeft(card).dy];
      for (var i = 0; i < 60; i++) {
        await t.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 2)),
        );
        await t.pump(const Duration(milliseconds: 16));
        at.add(t.getTopLeft(card).dy);
      }
      final page = t.state<ScrollableState>(find.byType(Scrollable).last);
      final steps = [
        for (var i = 1; i < at.length; i++) (at[i] - at[i - 1]).abs(),
      ];
      if (page.position.pixels > 0) {
        // While it is pressed, the card is a little smaller.
        expect(at.last, closeTo(at.first, 4), reason: name);
      }
      expect(steps.every((s) => s < 60), isTrue, reason: '$name $at');
      expect([for (final c in t.widgetList<ChoiceCard>(cards)) c.title], names);
    }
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
