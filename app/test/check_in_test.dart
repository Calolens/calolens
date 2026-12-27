import 'dart:convert';

import 'package:calolens/core/db/database.dart';
import 'package:calolens/core/diary.dart';
import 'package:calolens/core/settings.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'app_harness.dart';

void main() {
  setUpAll(App.loadFont);

  final today = DateTime.now();

  /// Two weeks with a goal of 2,000 kcal, met every day.
  Future<void> twoWeeks(
    App a, {
    double week = 0,
    int start = 20,
    String method = 'mifflin',
    int weights = 14,
    double kcal = 2000,
  }) async {
    final diary = DiaryRepository(a.db);
    await a.finish(
      a.db.batch((b) {
        b
          ..insert(
            a.db.goals,
            GoalRow(
              startDay: dayKey(addDays(today, -start)),
              kcal: 2000,
              protein: 140,
              carbs: 225,
              fat: 60,
              method: method,
              updatedAt: today,
            ),
          )
          ..insert(
            a.db.settings,
            SettingRow(
              key: 'goal_details',
              value: jsonEncode({
                'age': 30,
                'height': 175,
                'sex': 'male',
                'aim': 'lose',
                'change': -0.2,
                'activity': 'light',
                'trainingDays': 3,
              }),
            ),
          );
        for (var i = 0; i < weights; i++) {
          b.insert(
            a.db.bodyMetrics,
            BodyMetricRow(
              day: dayKey(addDays(today, i - 14)),
              weightKg: 80 + week * i / 7,
              updatedAt: today,
            ),
          );
        }
      }),
    );
    for (var i = 1; i <= 14; i++) {
      await a.finish(diary.save(mealOf(addDays(today, -i), kcal)));
    }
  }

  Future<List<GoalRow>> goals(App a) => a.finish(a.db.select(a.db.goals).get());

  testWidgets('stuck: suggests a new goal, and undo brings the old one back', (
    t,
  ) async {
    final a = App(t);
    await twoWeeks(a);
    await a.start();
    await a.tapText('Trends');
    await a.see(find.text('Set goal to 1,750 kcal'));
    expect(find.text('Eat a little less'), findsOneWidget);
    expect(find.text('80.0 kg, then 80.0 kg'), findsOneWidget);
    expect(await goals(a), hasLength(1));

    await a.tapText('Set goal to 1,750 kcal');
    var all = await goals(a);
    expect(all, hasLength(2));
    expect((all.last.kcal, all.last.protein), (1750, 140));
    expect(find.textContaining('Your next check-in is on'), findsOneWidget);

    await a.tapText('Undo');
    all = await goals(a);
    expect(all.single.kcal, 2000);
    expect(find.text('Set goal to 1,750 kcal'), findsOneWidget);

    // Keeping the goal is an answer too.
    await a.tapText('Keep my goal');
    expect(await goals(a), hasLength(1));
    expect(find.text('Keep my goal'), findsNothing);
    await a.stop();
  });

  testWidgets('the goal page knows what the check-in found', (t) async {
    final a = App(t);
    await twoWeeks(a);
    await a.start();
    await a.push('/goal');
    final before = _kcal(t);
    await a.show(const AppSettings(onboarded: true));
    await a.tapText('Trends');
    await a.see(find.text('Set goal to 1,750 kcal'));
    await a.tapText('Set goal to 1,750 kcal');
    await a.push('/goal');
    expect(before - _kcal(t), closeTo(250, 10));
    await a.see(find.textContaining('that your check-ins found'));
    await a.stop();
  });

  testWidgets('a goal that works stays', (t) async {
    final a = App(t);
    await twoWeeks(a, week: -0.5);
    await a.start();
    await a.tapText('Trends');
    await a.see(find.text('Keep going'));
    expect(find.textContaining('went down by 0.5 kg'), findsOneWidget);
    expect(find.textContaining('Set goal to'), findsNothing);
    await a.stop();
  });

  testWidgets('a new goal waits two weeks, and gaps are named', (t) async {
    final a = App(t);
    await twoWeeks(a, start: 3);
    await a.start();
    await a.tapText('Trends');
    await a.see(find.textContaining('Your next check-in is on'));
    await a.stop();

    final b = App(t);
    await twoWeeks(b, weights: 9);
    await b.start();
    await b.tapText('Trends');
    await b.see(find.textContaining('(now 7 and 2)'));
    await b.stop();
  });

  testWidgets('hidden numbers hide the check-in too', (t) async {
    final a = App(t);
    await twoWeeks(a);
    await a.start(
      settings: const AppSettings(onboarded: true, hideNumbers: true),
    );
    await a.tapText('Trends');
    await t.drag(
      find.byType(Scrollable).hitTestable().first,
      const Offset(0, -3000),
    );
    await a.settle();
    expect(find.text('Check-in'), findsNothing);
    expect(find.text('Add your waist'), findsNothing);
    await a.stop();
  });
}

/// One meal of [kcal] at noon.
Meal mealOf(DateTime day, double kcal) {
  final at = DateTime(day.year, day.month, day.day, 12), id = 'm${dayKey(day)}';
  return Meal(
    MealRow(
      id: id,
      loggedAt: at,
      day: dayKey(at),
      slot: 'lunch',
      updatedAt: at,
    ),
    [
      MealEntryRow(
        id: 'e$id',
        mealId: id,
        position: 0,
        foodId: 'rice',
        foodSource: 'recipe',
        foodName: 'Rice',
        basis: 'householdMeasure',
        quantity: 100,
        unit: 'g',
        grams: 100,
        kcal: kcal,
        protein: 100,
        carbs: 200,
        fat: 60,
        origin: 'search',
      ),
    ],
  );
}

/// The big number of the goal page.
double _kcal(WidgetTester t) => t
    .widgetList<Text>(find.textContaining(RegExp(r'^\d,\d{3}$')))
    .map((w) => double.parse(w.data!.replaceAll(',', '')))
    .first;
