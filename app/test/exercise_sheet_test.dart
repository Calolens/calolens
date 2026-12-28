import 'dart:io';
import 'dart:math' as math;

import 'package:calolens/core/settings.dart';
import 'package:calolens/core/training.dart';
import 'package:calolens/features/workout/figure/exercise_sheet.dart';
import 'package:calolens/features/workout/figure/figure.dart';
import 'package:calolens/features/workout/figure/moves.dart';
import 'package:calolens/features/workout/figure/painter.dart';
import 'package:calolens/features/workout/figure/skeleton.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:training_core/training_core.dart';

import 'app_harness.dart';

Map<String, List<String>> _tips(String language) =>
    readTips(File('assets/exercises/$language.txt').readAsStringSync());

void main() {
  setUpAll(App.loadFont);
  // A text that one test began to load would never arrive in the next.
  setUp(rootBundle.clear);

  Finder figure(String name) => find.bySemanticsLabel('How to do $name');
  final large = find.byType(MovingFigure);

  /// Every picture that is on the page and moves would draw itself again.
  bool moves(WidgetTester t) => t.binding.hasScheduledFrame;

  test('every exercise has three or four tips in each language', () {
    final ids = {for (final e in exercises) e.id};
    for (final language in tipLanguages) {
      final tips = _tips(language);
      expect(tips.keys.toSet(), ids, reason: language);
      for (final MapEntry(:key, :value) in tips.entries) {
        expect(value.length, inInclusiveRange(3, 4), reason: '$language $key');
        expect(value.length, _tips('en')[key]!.length, reason: key);
      }
    }
  });

  testWidgets('a figure in the list shows how, and the row still picks', (
    t,
  ) async {
    final a = App(t);
    await a.start();
    final training = TrainingRepository(a.db);
    final now = DateTime.now();
    final id = await a.finish(
      training.start(
        name: 'Push',
        day: DateTime(now.year, now.month, now.day),
        now: now,
        exercises: const [PlannedExercise('bench_press', 3, 6, 10)],
      ),
    );
    await a.push('/workout/$id');
    await a.tap(figure('Barbell bench press'));
    expect(large, findsOneWidget);
    expect(find.text(_tips('en')['bench_press']!.first), findsOneWidget);
    expect(find.textContaining('No trainer'), findsOneWidget);
    // It is already in the workout.
    expect(find.widgetWithText(FilledButton, 'Add'), findsNothing);
    Navigator.of(t.element(large)).pop();
    await a.settle();

    final more = find.widgetWithText(OutlinedButton, 'Add an exercise');
    await a.see(more);
    await a.tap(more);
    await t.enterText(find.byType(TextField), 'goblet');
    await a.settle();
    await a.tap(figure('Goblet squat'));
    expect(large, findsOneWidget);
    await a.see(find.widgetWithText(FilledButton, 'Add'));
    await a.tap(find.widgetWithText(FilledButton, 'Add'));
    expect(large, findsNothing);
    final w = (await a.finish(training.watch(id).first))!;
    expect(w.sets.map((s) => s.exerciseId), contains('goblet_squat'));
    await a.stop();
  });

  testWidgets('a tap stops the movement, and another starts it', (t) async {
    final a = App(t);
    await a.start();
    await a.push('/exercises');
    await a.tap(figure('Barbell bench press'));
    expect(moves(t), isTrue);
    await a.tap(large);
    expect(moves(t), isFalse);
    await a.tap(large);
    expect(moves(t), isTrue);
    await a.stop();
  });

  test('the still pictures of an exercise differ from each other', () {
    for (final id in drawnMoves) {
      final m = moveOf(id)!, poses = [for (final t in m.moments) m.at(t)];
      expect(poses.length, id == 'surya_namaskar' ? 11 : 2, reason: id);
      expect(boundsOf(m).isEmpty, isFalse);
      final a = Body(poses[0]), b = Body(poses[1]);
      final far = [
        for (final (x, y) in [
          (a.rightArm.end, b.rightArm.end),
          (a.leftArm.end, b.leftArm.end),
          (a.rightLeg.end, b.rightLeg.end),
          (a.hip, b.hip),
          (a.rightArm.root, b.rightArm.root),
        ])
          (x - y).length,
      ].reduce(math.max);
      expect(far, greaterThan(4), reason: id);
    }
  });

  testWidgets('with less motion, start and end stand side by side', (t) async {
    t.platformDispatcher.accessibilityFeaturesTestValue =
        const FakeAccessibilityFeatures(disableAnimations: true);
    final a = App(t);
    await a.start();
    await a.push('/exercises');
    await a.tap(figure('Barbell bench press'));
    expect(moves(t), isFalse);
    expect(find.text('Start'), findsOneWidget);
    expect(find.text('End'), findsOneWidget);
    await a.stop();
  });

  testWidgets('other languages say that the tips are in English', (t) async {
    final a = App(t);
    await a.start(
      settings: const AppSettings(onboarded: true, appLanguage: 'ta'),
    );
    await a.push('/exercises');
    await a.tap(
      find.byWidgetPredicate(
        (w) => w is ExerciseFigure && w.exercise.id == 'bench_press',
      ),
    );
    expect(find.text(_tips('en')['bench_press']!.first), findsOneWidget);
    expect(find.textContaining('ஆங்கிலத்திலும்'), findsOneWidget);
    await a.stop();
  });

  testWidgets('an own exercise has the sign for training, and no picture', (
    t,
  ) async {
    const own = Exercise('own_1', 'Tyre flip', Muscle.back, helping: []);
    expect(moveOf(own.id), isNull);
    await t.pumpWidget(
      MaterialApp(
        home: Material(child: ExerciseFigure(own, onTap: () => fail('No'))),
      ),
    );
    await t.tap(find.byType(ExerciseFigure));
    expect(find.byType(Icon), findsOneWidget);
  });
}
