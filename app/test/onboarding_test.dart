import 'dart:convert';

import 'package:calolens/core/db/database.dart';
import 'package:calolens/core/settings.dart';
import 'package:calolens/core/units.dart';
import 'package:calolens/features/workout/figure/figure.dart';
import 'package:calolens/features/onboarding/stage.dart';
import 'package:calolens/widgets/ruler.dart';
import 'package:drift/drift.dart' show OrderingTerm;
import 'package:flutter/rendering.dart' show RenderParagraph;
import 'package:flutter_test/flutter_test.dart';
import 'package:food_core/food_core.dart';
import 'package:material_ui/material_ui.dart';

import 'app_harness.dart';

/// The app with the onboarding, on a phone that asks for less motion, so that
/// the dots stand still.
class Start extends App {
  Start(super.t);

  Future<void> open({
    AppSettings settings = const AppSettings(),
    Size size = const Size(360, 760),
    double textScale = 1,
    bool still = true,
  }) async {
    if (still) {
      t.platformDispatcher.accessibilityFeaturesTestValue =
          const FakeAccessibilityFeatures(disableAnimations: true);
    }
    await start(settings: settings, size: size, textScale: textScale);
  }

  Act get act => t.widget<Stage>(find.byType(Stage)).cue.act;

  Future<void> next([String label = 'Next']) => tap(find.text(label));

  /// Pulls the ruler by [lines] of its scale.
  Future<void> pull(int lines) async {
    await t.timedDrag(
      find.byType(Ruler),
      Offset(-11.0 * lines, 0),
      const Duration(milliseconds: 1500),
      warnIfMissed: false,
    );
    await settle();
  }

  /// The number that the page shows large.
  (num, num) shown(RegExp form) {
    final m = t
        .widgetList<Text>(find.byType(Text))
        .map((w) => form.firstMatch(w.data ?? w.textSpan?.toPlainText() ?? ''))
        .nonNulls
        .first;
    return (num.parse(m[1]!), num.tryParse(m[2]!) ?? 0);
  }

  /// Types the number of the ruler on the page.
  Future<void> type(String number) async {
    await t.tapAt(
      t.getTopLeft(find.byType(Ruler)) +
          Offset(t.getSize(find.byType(Ruler)).width / 2, 20),
    );
    await settle();
    await t.enterText(find.byType(TextField).last, number);
    await settle();
    await tap(find.text('Done'));
  }

  /// Past the pages that explain, up to the first plate.
  Future<void> knows() async {
    await next();
    expect(act, Act.known);
    await tap(find.text('I have counted before'));
    expect(act, Act.log);
    await next('Not now');
    expect(act, Act.plate);
  }

  Future<void> body({String age = '30'}) async {
    await knows();
    await next();
    await next();
    await type(age);
    await next();
    await type('170');
    await next();
    await type('70');
    await next();
  }

  Future<List<GoalRow>> goals() => finish(db.select(db.goals).get());

  Future<Map<String, String>> stored() async => {
    for (final r in await finish(
      (db.select(
        db.settings,
      )..orderBy([(s) => OrderingTerm(expression: s.key)])).get(),
    ))
      r.key: r.value,
  };

  /// Everything that a person entered.
  Future<String> everything() async => [
    await goals(),
    await finish(db.select(db.routines).get()),
    await finish(db.select(db.bodyMetrics).get()),
    await finish(db.select(db.bodyMeasures).get()),
    await finish(db.select(db.meals).get()),
    await stored(),
  ].join('\n');
}

void main() {
  setUpAll(App.loadFont);

  testWidgets('the whole way sets up the goal, the plan and the settings', (
    t,
  ) async {
    final a = Start(t);
    await a.open();
    expect(find.text('Hello.'), findsOneWidget);
    await a.knows();
    await a.next();
    await a.tap(find.text('Both'));
    await a.next();
    await a.type('30');
    await a.tap(find.text('Male'));
    await a.next();
    await a.type('170');
    await a.next();
    await a.type('70');
    await a.next();
    expect(a.act, Act.fat);
    await a.next();
    expect(a.act, Act.move);
    await a.next();
    final days = t.getRect(find.bySemanticsLabel('Training days'));
    await t.tapAt(Offset(days.left + days.width * 3.5 / 7, days.center.dy));
    await a.settle();
    expect(find.text('4 days a week'), findsOneWidget);
    await a.next();
    expect(a.act, Act.plan);
    // The plan for four days is in front.
    expect(find.text('Upper and lower body'), findsOneWidget);
    await a.next('Follow this plan');
    expect(a.act, Act.aim);
    await a.tap(find.text('Lose fat'));
    await a.next();
    expect(a.act, Act.goal);
    await a.next();
    await a.next();
    await a.next('Later');
    expect(find.textContaining('Upper and lower body'), findsOneWidget);
    await a.next('Start my diary');
    expect(find.text('kcal eaten today'), findsOneWidget);

    // The same as the goal page works out.
    const body = BodyFacts(
      sex: BodySex.male,
      weightKg: 70,
      heightCm: 170,
      age: 30,
      activity: ActivityLevel.light,
      trainingDays: 4,
    );
    final goal = (await a.goals()).single;
    expect(
      goal.kcal,
      suggestGoal(body, aim: Aim.lose, change: body.changes(Aim.lose)[1]).kcal,
    );
    final plan = (await a.finish(a.db.select(a.db.routines).get())).single;
    expect((plan.name, plan.active), ('Upper and lower body', true));
    final s = await a.stored();
    expect((s['onboarded'], s['start_page']), ('1', ''));
    expect(s['cuisines'], allOf(contains('north'), contains('south')));
    expect(
      (await a.finish(a.db.select(a.db.bodyMetrics).get())).single.weightKg,
      70,
    );
    expect(await a.finish(a.db.select(a.db.meals).get()), isEmpty);
    await a.stop();
  });

  testWidgets('the first plate is only kept when it was eaten', (t) async {
    final a = Start(t);
    await a.open(settings: const AppSettings(startPage: 'plate'));
    final idli = find.textContaining('Idli');
    await a.tap(idli.first);
    await a.tap(idli.first);
    await a.tap(find.bySemanticsLabel('Take the last one off'));
    await a.next('Just playing');
    expect(a.act, Act.kitchen);
    expect(await a.finish(a.db.select(a.db.meals).get()), isEmpty);
    await a.tap(find.bySemanticsLabel('Back'));
    await a.tap(idli.first);
    await a.next('I really ate this');
    expect(await a.finish(a.db.select(a.db.meals).get()), hasLength(1));
    await a.tap(find.text('Undo'));
    expect(await a.finish(a.db.select(a.db.meals).get()), isEmpty);
    await a.stop();
  });

  testWidgets('the dishes have their names in my language', (t) async {
    final a = Start(t);
    await a.open(
      settings: const AppSettings(startPage: 'plate', appLanguage: 'hi'),
    );
    expect(find.text('इडली'), findsOneWidget);
    expect(find.textContaining('Idli'), findsNothing);
    await a.stop();
  });

  testWidgets('every page can be skipped, and makes up no goal', (t) async {
    final a = Start(t);
    await a.open();
    for (final act in Act.values.where((x) => x != Act.ready)) {
      await a.show(AppSettings(startPage: act.name, newToCalories: true));
      if (act.index <= Act.log.index) expect(a.act, act);
      await a.tap(find.text('Skip'));
      expect(find.text('kcal eaten today'), findsOneWidget, reason: '$act');
      expect((await a.stored())['onboarded'], '1');
    }
    expect(await a.goals(), isEmpty);
    await a.stop();
  });

  testWidgets('it goes on where it was closed, with the answers', (t) async {
    final a = Start(t);
    await a.open();
    await a.body();
    expect(a.act, Act.fat);
    final s = await a.stored();
    await a.show(AppSettings.fromMap(s));
    expect(a.act, Act.fat);
    await a.tap(find.bySemanticsLabel('Back'));
    expect(find.text('70.0'), findsOneWidget);
    await a.tap(find.bySemanticsLabel('Back'));
    expect(find.text('170'), findsWidgets);
    await a.stop();
  });

  testWidgets('without numbers there is no goal', (t) async {
    final a = Start(t);
    await a.open(settings: const AppSettings(startPage: 'age'));
    await a.next('Not now');
    await a.next('Not now');
    await a.next('Not now');
    expect(a.act, Act.move);
    await a.next();
    await a.next();
    // No plan without training days, and only a number of one's own.
    expect(a.act, Act.aim);
    expect(find.text('Work it out for me'), findsNothing);
    await a.next('Not now');
    expect(a.act, Act.app);
    await a.next();
    await a.next('Later');
    expect(find.text('No goal yet. You find it in Settings.'), findsOneWidget);
    await a.next('Start my diary');
    expect(await a.goals(), isEmpty);
    await a.stop();
  });

  testWidgets('a number of my own is the goal', (t) async {
    final a = Start(t);
    await a.open(settings: const AppSettings(startPage: 'aim'));
    await t.enterText(find.byType(TextField), '1900');
    await a.settle();
    await a.next();
    expect(a.act, Act.goal);
    await a.next();
    final g = (await a.goals()).single;
    expect((g.kcal, g.method), (1900, 'manual'));
    await a.stop();
  });

  testWidgets('nobody under 18 gets a goal', (t) async {
    final a = Start(t);
    await a.open(settings: const AppSettings(startPage: 'age'));
    await a.type('16');
    expect(find.textContaining('only for adults'), findsOneWidget);
    await a.next();
    await a.type('170');
    await a.next();
    await a.type('60');
    await a.next();
    expect(a.act, Act.training);
    await a.next();
    expect(a.act, Act.app);
    await a.next();
    await a.next('Later');
    await a.next('Start my diary');
    expect(await a.goals(), isEmpty);
    await a.stop();
  });

  testWidgets('under 18 is remembered, and a goal from before goes', (t) async {
    final a = Start(t);
    await a.open();
    await a.body();
    while (a.act != Act.app) {
      await a.next(a.act == Act.plan ? 'No plan' : 'Next');
    }
    expect(await a.goals(), hasLength(1));
    while (a.act != Act.age) {
      await a.tap(find.bySemanticsLabel('Back'));
    }
    await a.type('16');
    await a.next();
    expect(find.text('Goal removed'), findsOneWidget);
    expect(await a.goals(), isEmpty);
    await a.next();
    // Opened again, the questions for adults stay away.
    await a.show(const AppSettings(startPage: 'weight'));
    await a.next();
    expect(a.act, Act.training);
    await a.next();
    expect(a.act, Act.app);
    await a.next();
    await a.next('Later');
    expect(find.text('No goal yet. You find it in Settings.'), findsOneWidget);
    await a.stop();
  });

  testWidgets('the last page names the goal that is stored', (t) async {
    final a = Start(t);
    await a.open();
    await a.body();
    while (a.act != Act.ready) {
      await a.next(a.act == Act.ai ? 'Later' : 'Next');
    }
    await a.next('Start my diary');
    final kcal = (await a.goals()).single.kcal;
    await a.tap(find.text('Settings'));
    await a.tapText('Play the start again');
    while (a.act != Act.aim) {
      await a.next(a.act == Act.log ? 'Not now' : 'Next');
    }
    await a.tap(find.text('I have my own number'));
    await t.enterText(find.byType(TextField).last, '1500');
    await a.settle();
    await a.next();
    await a.next();
    expect((await a.goals()).single.kcal, 1500);
    await a.tap(find.text('Undo'));
    while (a.act != Act.ready) {
      await a.next(a.act == Act.ai ? 'Later' : 'Next');
    }
    expect((await a.goals()).single.kcal, kcal);
    expect(
      find.textContaining(kcal.round().toString().substring(1)),
      findsOneWidget,
    );
    await a.stop();
  });

  testWidgets('other units are no new weight', (t) async {
    final a = Start(t);
    await a.open();
    await a.body();
    while (a.act != Act.ready) {
      await a.next(a.act == Act.ai ? 'Later' : 'Next');
    }
    await a.next('Start my diary');
    await a.finish(
      a.db.customUpdate("UPDATE body_metrics SET day = '2026-01-05'"),
    );
    await a.tap(find.text('Settings'));
    await a.tapText('Play the start again');
    while (a.act != Act.height) {
      await a.next(a.act == Act.log ? 'Not now' : 'Next');
    }
    await a.tap(find.text('US'));
    while (a.act != Act.app) {
      await a.next();
    }
    expect(
      (await a.finish(a.db.select(a.db.bodyMetrics).get())).single.day,
      '2026-01-05',
    );
    await a.stop();
  });

  testWidgets('a double tap does not stop the plan', (t) async {
    final a = Start(t);
    await a.open(settings: const AppSettings(startPage: 'training'));
    final days = t.getRect(find.bySemanticsLabel('Training days'));
    await t.tapAt(Offset(days.left + days.width * 2.5 / 7, days.center.dy));
    await a.settle();
    await a.next();
    await a.next('Follow this plan');
    await a.tap(find.bySemanticsLabel('Back'));
    await a.tap(find.bySemanticsLabel('Back'));
    expect(a.act, Act.training);
    final at = t.getCenter(find.text('Next'));
    await t.tapAt(at);
    for (var i = 0; i < 6; i++) {
      await t.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 2)),
      );
      await t.pump(const Duration(milliseconds: 16));
    }
    expect(a.act, Act.plan);
    await t.tap(find.text('No plan'), warnIfMissed: false);
    await a.settle();
    expect(
      (await a.finish(a.db.select(a.db.routines).get())).single.active,
      isTrue,
    );
    await a.stop();
  });

  testWidgets('no plan name is cut off', (t) async {
    for (final (width, scale) in [(320.0, 1.0), (360.0, 1.2), (411.0, 1.0)]) {
      final b = Start(t);
      await b.open(
        settings: const AppSettings(startPage: 'training'),
        size: Size(width, 760),
        textScale: scale,
      );
      final days = t.getRect(find.bySemanticsLabel('Training days'));
      await t.tapAt(Offset(days.left + days.width * 3.5 / 7, days.center.dy));
      await b.settle();
      await b.next();
      expect(b.act, Act.plan);
      for (final p in t.renderObjectList<RenderParagraph>(
        find.descendant(
          of: find.byType(PageView),
          matching: find.byType(RichText),
        ),
      )) {
        expect(p.didExceedMaxLines, isFalse);
        expect(
          p.size.height,
          greaterThanOrEqualTo(p.getMaxIntrinsicHeight(p.size.width) - 0.5),
          reason: '$width $scale ${p.text.toPlainText()}',
        );
      }
      await b.stop();
    }
  });

  testWidgets('pounds and feet are stored in metric', (t) async {
    final a = Start(t);
    await a.open(settings: const AppSettings(startPage: 'height'));
    await a.tap(find.text('US'));
    await a.pull(3);
    final (feet, inches) = a.shown(RegExp(r'^(\d) ft (\d+) in$'));
    expect(feet * 12 + inches, greaterThan(65));
    await a.next();
    await a.pull(10);
    final (pounds, _) = a.shown(RegExp(r'^(\d{3})()$'));
    await a.next();
    final d = jsonDecode((await a.stored())['goal_details']!) as Map;
    expect(d['height'], closeTo((feet * 12 + inches) * 2.54, 0.01));
    final kg = (await a.finish(a.db.select(a.db.bodyMetrics).get())).single;
    expect(kg.weightKg, closeTo(pounds * 0.45359237, 0.01));
    expect((await a.stored())['units'], Units.us.name);
    await a.stop();
  });

  testWidgets('the large number is pulled or typed', (t) async {
    final a = Start(t);
    await a.open(settings: const AppSettings(startPage: 'height'));
    final cm = RegExp(r'^(\d{3})()$');
    final before = a.shown(cm).$1;
    await t.timedDrag(
      find.text('$before'),
      const Offset(-55, 0),
      const Duration(milliseconds: 1500),
    );
    await a.settle();
    final after = a.shown(cm).$1;
    expect(after, greaterThan(before + 1));
    expect(find.byType(TextField), findsNothing);
    await a.tap(find.text('$after'));
    expect(find.byType(TextField), findsOneWidget);
    await a.stop();
  });

  testWidgets('played again it changes nothing by itself', (t) async {
    final a = Start(t);
    await a.open();
    await a.body();
    while (a.act != Act.training) {
      await a.next();
    }
    final days = t.getRect(find.bySemanticsLabel('Training days'));
    await t.tapAt(Offset(days.left + days.width * 2.5 / 7, days.center.dy));
    await a.settle();
    await a.next();
    await a.next('Follow this plan');
    while (a.act != Act.ai) {
      await a.next();
    }
    await a.next('Later');
    await a.next('Start my diary');
    final before = await a.everything();

    await a.tap(find.text('Settings'));
    await a.tapText('Play the start again');
    expect(find.text('I have a backup'), findsNothing);
    while (a.act != Act.ai) {
      // Only the practice does not start with an answer.
      await a.next(a.act == Act.log ? 'Not now' : 'Next');
    }
    await a.next('Later');
    await a.next('Done');
    expect(find.text('Play the start again'), findsOneWidget);
    expect(await a.everything(), before);

    // A changed answer replaces the goal, and Undo brings it back.
    await a.tapText('Play the start again');
    while (a.act != Act.aim) {
      await a.next(a.act == Act.log ? 'Not now' : 'Next');
    }
    await a.tap(find.text('Build muscle'));
    await a.next();
    await a.next();
    final other = (await a.goals()).single.kcal;
    expect(before, isNot(contains('kcal: $other,')));
    await a.tap(find.text('Undo'));
    expect(await a.everything(), before);
    // Skip leads back to Settings.
    await a.tap(find.text('Skip'));
    expect(find.text('Play the start again'), findsOneWidget);
    expect(await a.everything(), before);
    await a.stop();
  });

  testWidgets('a swipe draws the page again only at its end', (t) async {
    final a = Start(t);
    await a.open(settings: const AppSettings(startPage: 'training'));
    final days = t.getRect(find.bySemanticsLabel('Training days'));
    await t.tapAt(Offset(days.left + days.width * 2.5 / 7, days.center.dy));
    await a.settle();
    await a.next();
    expect(a.act, Act.plan);
    final cards = find.byType(PageView);
    // Every card has its figure before it comes to the front.
    expect(find.byType(MovingFigure), findsWidgets);
    final before = t.widget(cards);
    final g = await t.startGesture(t.getCenter(cards));
    for (var i = 0; i < 14; i++) {
      await g.moveBy(const Offset(-18, 0));
      await t.pump(const Duration(milliseconds: 16));
    }
    expect(identical(t.widget(cards), before), isTrue);
    await g.up();
    await a.settle();
    expect(identical(t.widget(cards), before), isFalse);
    await a.stop();
  });

  testWidgets('another plan can be undone', (t) async {
    final a = Start(t);
    await a.open(settings: const AppSettings(startPage: 'training'));
    final days = t.getRect(find.bySemanticsLabel('Training days'));
    await t.tapAt(Offset(days.left + days.width * 2.5 / 7, days.center.dy));
    await a.settle();
    await a.next();
    await a.next('Follow this plan');
    await a.tap(find.bySemanticsLabel('Back'));
    // The followed plan is in front, and nothing has to be stored.
    expect(find.text('Next'), findsOneWidget);
    await a.next('No plan');
    Future<bool> active() async =>
        (await a.finish(a.db.select(a.db.routines).get())).single.active;
    expect(await active(), isFalse);
    await a.tap(find.text('Undo'));
    expect(await active(), isTrue);
    await a.stop();
  });

  testWidgets('the dots move, can be flicked and come to rest', (t) async {
    final a = Start(t);
    await a.open(still: false);
    expect(t.binding.hasScheduledFrame, isFalse);
    final stage = t.getRect(find.byType(Stage));
    await t.flingFrom(
      stage.bottomCenter - const Offset(0, 40),
      const Offset(60, -80),
      1500,
    );
    await t.pump(const Duration(milliseconds: 100));
    expect(t.binding.hasScheduledFrame, isTrue);
    await a.settle();
    expect(t.binding.hasScheduledFrame, isFalse);
    await a.next();
    expect(a.act, Act.known);
    await a.stop();
  });

  testWidgets('who is new to calories gets them explained', (t) async {
    final a = Start(t);
    await a.open();
    await a.next();
    await a.tap(find.text('Yes, explain it to me'));
    expect((await a.stored())['new_to_calories'], '1');

    expect(a.act, Act.energy);
    await a.next();
    expect(a.act, Act.balance);
    expect(find.text('Your weight stays about the same.'), findsOneWidget);
    await a.tap(find.text('Less'));
    expect(
      find.text('Over weeks, your weight slowly goes down.'),
      findsOneWidget,
    );
    await a.next();
    expect(a.act, Act.three);
    await a.tap(find.text('Carbs'));
    await a.next();
    expect(a.act, Act.day);
    expect(find.text('400'), findsOneWidget);
    await a.tap(find.text('Lunch'));
    expect(find.text('1,050'), findsOneWidget);
    await a.tap(find.text('Breakfast'));
    expect(find.text('650'), findsOneWidget);
    await a.next();
    expect(a.act, Act.log);

    // Closed here, it goes on here.
    await a.show(AppSettings.fromMap(await a.stored()));
    expect(a.act, Act.log);
    await a.tap(find.bySemanticsLabel('Back'));
    expect(a.act, Act.day);
    await a.stop();
  });

  testWidgets('logging a meal is learned without storing one', (t) async {
    final a = Start(t);
    await a.open(settings: const AppSettings(startPage: 'log'));
    for (final (way, said) in [
      ('Say or type', 'You said: “Dal and two rotis.”'),
      ('Photo', 'You took a photo of your plate.'),
      ('Search', 'You typed “dal”.'),
      ('Scan', 'You held the camera on a packet.'),
    ]) {
      await a.tap(find.text(way == 'Say or type' ? 'Log' : 'Try another way'));
      expect(find.text('Choose a way'), findsOneWidget);
      await a.tap(find.text(way));
      expect(find.text(said), findsOneWidget);
      // Back is one step, not one page.
      await a.tap(find.bySemanticsLabel('Back'));
      expect(find.text('Choose a way'), findsOneWidget);
      await a.tap(find.text(way));
      await a.tap(find.text('Save meal'));
      expect(find.text('That is all.'), findsOneWidget);
    }
    expect(await a.finish(a.db.select(a.db.meals).get()), isEmpty);
    await a.next();
    expect(a.act, Act.plate);
    await a.stop();
  });

  for (final (name, code, size, scale) in [
    ('a small phone', 'en', Size(320, 640), 1.0),
    ('large text', 'en', Size(320, 640), 1.6),
    ('right to left', 'ur', Size(360, 760), 1.0),
    ('a phone held sideways', 'en', Size(740, 360), 1.0),
  ]) {
    testWidgets('every page fits $name and can be used', (t) async {
      final semantics = t.ensureSemantics();
      final a = Start(t);
      await a.open(size: size, textScale: scale);
      for (final act in Act.values) {
        await a.show(
          AppSettings(
            startPage: act.name,
            appLanguage: code,
            newToCalories: true,
          ),
        );
        if (act.index <= Act.log.index) expect(a.act, act);
        expect(t.takeException(), isNull, reason: '$act');
        await expectLater(t, meetsGuideline(androidTapTargetGuideline));
        await expectLater(t, meetsGuideline(labeledTapTargetGuideline));
      }
      semantics.dispose();
      await a.stop();
    });
  }
}
