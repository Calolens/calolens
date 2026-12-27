import 'dart:convert';

import 'package:calolens/core/db/database.dart';
import 'package:calolens/core/diary.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'app_harness.dart';

void main() {
  setUpAll(App.loadFont);

  Future<GoalRow> goal(App app) async =>
      (await app.finish(app.db.select(app.db.goals).get())).single;

  Future<void> body(App app, {String age = '30', String cm = '175'}) async {
    final fields = find.byType(TextField);
    await app.t.enterText(fields.at(0), age);
    await app.t.enterText(fields.at(1), cm);
    await app.t.enterText(fields.at(2), '70');
    FocusManager.instance.primaryFocus?.unfocus();
    await app.settle();
  }

  testWidgets('someone who lifts gets more protein and can change it', (
    t,
  ) async {
    final app = App(t);
    await app.start();
    await app.push('/goal');
    await body(app);
    await app.tapText('Male');
    await app.see(find.bySemanticsLabel('More training days'));
    for (var i = 0; i < 4; i++) {
      await app.tap(find.bySemanticsLabel('More training days'));
    }
    await app.tapText('Lose fat');
    expect(
      find.textContaining('kg less a week, with 20% less'),
      findsOneWidget,
    );
    await app.tapText('Save goal');
    final first = await goal(app);
    expect(first.protein / 70, inInclusiveRange(1.9, 2.6));
    expect(
      first.protein * 4 + first.carbs * 4 + first.fat * 9,
      closeTo(first.kcal, 5),
    );
    expect(first.trainingDays, isNull);

    await app.push('/goal');
    await app.tap(find.text('Protein').first);
    expect(find.text('Protein, carbs, fat'), findsOneWidget);
    for (var i = 0; i < 4; i++) {
      await app.tap(find.bySemanticsLabel('Less Protein'));
    }
    await app.tap(find.bySemanticsLabel('Less Carbs'));
    await app.tap(find.text('Done'));
    await app.tapText('Save goal');
    final mine = await goal(app);
    expect(mine.kcal, first.kcal);
    expect(mine.protein, first.protein - 20);
    expect(mine.carbs % 5, 0);
    expect(mine.carbs - first.carbs, inInclusiveRange(15, 20));
    expect(
      mine.protein * 4 + mine.carbs * 4 + mine.fat * 9,
      closeTo(mine.kcal, 5),
    );

    // The page remembers that, and the suggestion can come back.
    await app.push('/goal');
    expect(find.textContaining('You changed these amounts'), findsOneWidget);
    await app.tap(find.text('Protein').first);
    await app.tap(find.text('Back to suggested'));
    await app.tap(find.text('Done'));
    await app.tapText('Save goal');
    expect((await goal(app)).protein, first.protein);
    await app.stop();
  });

  testWidgets('more carbs on training days, and off again', (t) async {
    final app = App(t);
    await app.start();
    await app.push('/goal');
    await body(app);
    expect(find.text('More carbs on training days'), findsNothing);
    await app.see(find.bySemanticsLabel('More training days'));
    for (var i = 0; i < 3; i++) {
      await app.tap(find.bySemanticsLabel('More training days'));
    }
    await app.tapText('More carbs on training days');
    await app.tapText('Save goal');
    expect((await goal(app)).trainingDays, 3);
    await app.push('/goal');
    await app.tapText('More carbs on training days');
    await app.tapText('Save goal');
    expect((await goal(app)).trainingDays, isNull);
    await app.stop();
  });

  testWidgets('a tape measure sets the body fat and is kept', (t) async {
    final app = App(t);
    await app.start();
    await app.push('/goal');
    // It needs the numbers above first.
    await app.tapText('Body fat');
    expect(find.text('Tape measure'), findsNothing);
    await body(app);
    await app.tapText('Male');
    expect(find.textContaining('estimated'), findsOneWidget);
    await app.tapText('Body fat');
    await app.tap(find.text('Tape measure'));
    final fields = find.descendant(
      of: find.byType(BottomSheet),
      matching: find.byType(TextField),
    );
    expect(fields, findsNWidgets(2));
    await t.enterText(fields.at(0), '95');
    await t.enterText(fields.at(1), '85');
    await app.settle();
    expect(find.textContaining(RegExp(r'Use \d+%')), findsNothing);
    await t.enterText(fields.at(0), '38');
    await app.settle();
    await app.tap(find.textContaining(RegExp(r'Use \d+%')));
    expect(find.textContaining('by tape measure'), findsOneWidget);
    await app.tapText('Save goal');
    final m = (await app.finish(app.db.select(app.db.bodyMeasures).get()))
        .single;
    expect((m.neck, m.waist), (38, 85));
    expect(m.bodyFat, inInclusiveRange(0.14, 0.18));
    // Another goal is not another measurement.
    await app.push('/goal');
    expect(find.textContaining('by tape measure'), findsOneWidget);
    await app.stop();
  });

  testWidgets('answers of 0.7.0 are carried over and change nothing by '
      'themselves', (t) async {
    final app = App(t);
    final old = {
      'age': 30.0,
      'height': 175.0,
      'sex': 'male',
      'activity': 'light',
      'pace': 'loseFaster',
    };
    await app.start();
    await app.finish(DiaryRepository(app.db).saveWeight(DateTime.now(), 70));
    await app.finish(
      app.db
          .into(app.db.settings)
          .insert(SettingRow(key: 'goal_details', value: jsonEncode(old))),
    );
    await app.finish(
      app.db
          .into(app.db.goals)
          .insert(
            GoalRow(
              startDay: '2026-01-01',
              kcal: 1850,
              protein: 95,
              carbs: 230,
              fat: 60,
              method: 'mifflin',
              updatedAt: DateTime(2026),
            ),
          ),
    );
    await app.push('/goal');
    expect(find.text('30'), findsWidgets);
    await app.see(find.textContaining('kg less a week, with 20% less'));
    await app.tap(find.bySemanticsLabel('Back'));
    expect(find.text('Goal not saved'), findsNothing);
    expect((await goal(app)).kcal, 1850);
    await app.stop();
  });
}
