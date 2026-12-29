import 'dart:async';
import 'dart:convert';
import 'dart:ui' show SemanticsAction;

import 'package:calolens/core/db/database.dart';
import 'package:calolens/core/diary.dart';
import 'package:calolens/core/foods.dart';
import 'package:calolens/core/icons.dart';
import 'package:calolens/core/reminders.dart';
import 'package:calolens/core/settings.dart';
import 'package:calolens/core/state.dart';
import 'package:calolens/core/text.dart';
import 'package:calolens/core/training.dart';
import 'package:calolens/core/units.dart';
import 'package:calolens/features/food/barcode.dart';
import 'package:calolens/features/food/custom_food_screen.dart';
import 'package:calolens/features/log/meal_camera.dart';
import 'package:calolens/features/reminders/notices.dart';
import 'package:calolens/features/workout/workout_screen.dart';
import 'package:calolens/l10n/app_localizations.dart';
import 'package:calolens/widgets/nav_bar.dart';
import 'package:calolens/widgets/surfaces.dart';
import 'package:drift/drift.dart' show Value;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:food_core/food_core.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:training_core/training_core.dart';

import 'app_harness.dart';
import 'notifications_test.dart' show FakeNotices;
import 'support.dart' show memoryDb;

/// Small things that went wrong once, each in the whole app.
void main() {
  setUpAll(App.loadFont);
  final today = DateTime.now();
  DateTime at(int ago, int hour, [int minute = 0]) =>
      DateTime(today.year, today.month, today.day - ago, hour, minute);

  Meal meal(
    String id,
    DateTime at,
    List<(String, double)> foods, {
    String slot = 'breakfast',
    String? day,
    String? photo,
  }) => Meal(
    MealRow(
      id: id,
      loggedAt: at,
      day: day ?? dayKey(at),
      slot: slot,
      photoPath: photo,
      updatedAt: at,
    ),
    [
      for (final (i, (name, kcal)) in foods.indexed)
        MealEntryRow(
          id: '$id-$i',
          mealId: id,
          position: i,
          foodId: name,
          foodSource: 'recipe',
          foodName: name,
          grams: 100,
          quantity: 1,
          unit: 'katori',
          origin: 'search',
          basis: 'householdMeasure',
          kcal: kcal,
          protein: 1,
          carbs: 1,
          fat: 1,
        ),
    ],
  );

  ProviderContainer container(WidgetTester t) =>
      ProviderScope.containerOf(t.element(find.byType(Scaffold).last));

  void comeBack(WidgetTester t) {
    for (final s in const [
      AppLifecycleState.inactive,
      AppLifecycleState.hidden,
      AppLifecycleState.paused,
      AppLifecycleState.hidden,
      AppLifecycleState.inactive,
      AppLifecycleState.resumed,
    ]) {
      t.binding.handleAppLifecycleStateChanged(s);
    }
  }

  group('diary', () {
    testWidgets('the photo page ends after its last meal is deleted', (
      t,
    ) async {
      final app = App(t), diary = DiaryRepository(app.db);
      await app.finish(
        diary.save(meal('m', at(0, 0), [('Idli', 120)], photo: 'x.jpg')),
      );
      await app.start();
      await app.push('/photos/m');
      await app.tap(find.text('Edit meal').hitTestable().last);
      await app.tap(find.bySemanticsLabel('Delete').hitTestable().last);
      expect(find.byType(TextShimmer).hitTestable(), findsNothing);
      expect(find.text('Take a new photo'), findsOneWidget);
      await app.stop();
    });

    testWidgets('"Same as yesterday" follows the time of day', (t) async {
      var now = at(0, 8, 30);
      final app = App(t), diary = DiaryRepository(app.db);
      await app.finish(diary.save(meal('b', at(1, 8), [('Idli', 120)])));
      await app.finish(
        diary.save(meal('l', at(1, 13), [('Rice', 300)], slot: 'lunch')),
      );
      await app.finish(diary.save(meal('now', at(0, 8), [('Dosa', 200)])));
      await app.start(clock: () => now, size: const Size(360, 1600));
      expect(find.text('Same as yesterday'), findsNothing);
      now = at(0, 13, 5);
      comeBack(t);
      await app.settle();
      expect(find.text('Same as yesterday'), findsOneWidget);
      now = at(0, 20, 5);
      comeBack(t);
      await app.settle();
      expect(find.text('Same as yesterday'), findsNothing);
      await app.stop();
    });

    testWidgets('a meal stays on its day after a flight', (t) async {
      final app = App(t), diary = DiaryRepository(app.db);
      // Eaten at 8 in India. The phone is now ten and a half hours behind.
      final eaten = at(1, 8), key = dayKey(eaten);
      await app.finish(
        diary.save(
          meal('m', eaten.subtract(const Duration(hours: 10, minutes: 30)), [
            ('Idli', 120),
          ], day: key),
        ),
      );
      await app.start();
      await app.push('/meal/m');
      await app.tap(find.text('Breakfast').hitTestable().last);
      await app.tap(find.text('Lunch').hitTestable().last);
      await app.tap(find.text('Save meal').hitTestable().last);
      final m = await app.finish(diary.meal('m'));
      expect((m!.row.day, m.row.slot), (key, 'lunch'));
      await app.stop();
    });

    testWidgets('a change made over midnight is kept', (t) async {
      var now = at(0, 23, 58);
      final app = App(t), diary = DiaryRepository(app.db);
      await app.finish(
        diary.save(
          meal('m', at(0, 21), [('Idli', 120), ('Dosa', 200)], slot: 'dinner'),
        ),
      );
      await app.start(clock: () => now);
      await app.tapText('Dinner');
      await app.tapText('Idli');
      now = DateTime(today.year, today.month, today.day + 1, 0, 0, 1);
      await t.pump(const Duration(minutes: 3));
      await app.settle();
      await app.tap(find.bySemanticsLabel(RegExp('^More ')).last);
      await app.tap(find.text('Save').last);
      expect(t.takeException(), isNull);
      final m = await app.finish(diary.meal('m'));
      expect(m!.entries.first.quantity, greaterThan(1));
      expect(find.text('Undo'), findsOneWidget);
      await app.stop();
    });

    testWidgets('a new photo from an empty list is for today', (t) async {
      final app = App(t);
      await app.start();
      final c = container(t);
      c.read(selectedDayProvider.notifier).set(at(3, 0));
      await app.push('/settings');
      await app.push('/photos');
      await app.tap(find.text('Take a new photo'));
      expect(c.read(selectedDayProvider), c.read(todayProvider));
      await app.stop();
    });

    testWidgets('the Log button gives its room to long tab names', (t) async {
      final app = App(t);
      await app.start(
        size: const Size(320, 640),
        settings: const AppSettings(onboarded: true, appLanguage: 'ml'),
      );
      // Only its sign is left. A screen reader still says what it does.
      final bar = find.byType(NavBar);
      expect(
        find.descendant(of: bar, matching: find.text('ചേർക്കൂ')),
        findsNothing,
      );
      expect(
        find.descendant(of: bar, matching: find.byIcon(AppIcons.add)),
        findsOneWidget,
      );
      expect(find.bySemanticsLabel('ഭക്ഷണം ചേർക്കുക'), findsOneWidget);
      expect(t.takeException(), isNull);
      await app.stop();
    });
  });

  group('foods', () {
    OffProductRow noodles() => OffProductRow(
      barcode: '8901234567890',
      name: 'Masala noodles',
      servingGrams: 70,
      fetchedAt: DateTime(2026),
      kcal: 384,
      protein: 9,
      carbs: 60,
      fat: 14,
    );

    testWidgets('a corrected packet stays corrected when scanned', (t) async {
      final app = App(t);
      await app.start();
      final c = container(t), foods = c.read(foodsProvider);
      await app.finish(foods.saveProduct(noodles()));
      await app.push('/food/off%3A8901234567890');
      await app.tap(find.text('Edit food'));
      await t.enterText(find.widgetWithText(TextField, '384'), '450');
      await app.tap(find.text('Save food'));
      final again = await app.finish(
        c.read(productLookupProvider).find('8901234567890'),
      );
      expect(again.per100g.kcal, 450);
      await app.stop();
    });

    testWidgets('a food that cannot be stored stays on the page', (t) async {
      final app = App(t);
      await app.start();
      await app.finish(
        app.db.customStatement(
          'CREATE TRIGGER full BEFORE INSERT ON custom_foods '
          "BEGIN SELECT RAISE(ABORT, 'full'); END",
        ),
      );
      await app.push('/food/new');
      await t.enterText(find.byType(TextField).at(0), 'My dal');
      await t.enterText(find.byType(TextField).at(1), '120');
      await app.settle();
      await app.tap(find.text('Save food'));
      expect(t.takeException(), isNull);
      expect(find.text('Food not saved'), findsOneWidget);
      await app.finish(app.db.customStatement('DROP TRIGGER full'));
      await app.tap(find.text('Save food'));
      final own = await app.finish(FoodRepository(app.db, app.pack).ownFoods());
      expect(own.map((f) => f.name), ['My dal']);
      await app.stop();
    });

    testWidgets('a hidden food stays hidden', (t) async {
      final app = App(t);
      await app.start();
      final foods = container(t).read(foodsProvider);
      await app.finish(foods.saveProduct(noodles()));
      const id = 'off:8901234567890';
      final food = (await app.finish(foods.byId(id)))!;
      await app.finish(foods.setFavourite(id, on: true));
      await app.finish(foods.archive(id));
      await app.push('/search?slot=lunch');
      expect(find.text('Masala noodles'), findsNothing);
      // Also after a change of its numbers.
      await app.finish(
        foods.saveCustom(
          id: id,
          name: food.name,
          per100g: food.per100g.scale(1.1),
          servings: food.servings,
          source: FoodSource.off,
        ),
      );
      expect(await app.finish(foods.isHidden(id)), isTrue);
      await app.stop();
    });
  });

  group('trends', () {
    Future<void> goal(App app, int ago, double kcal) => app.finish(
      app.db
          .into(app.db.goals)
          .insertOnConflictUpdate(
            GoalRow(
              startDay: dayKey(at(ago, 0)),
              kcal: kcal,
              protein: 100,
              carbs: 200,
              fat: 60,
              method: 'manual',
              updatedAt: today,
            ),
          ),
    );

    testWidgets('each day is judged by its own goal', (t) async {
      final app = App(t), diary = DiaryRepository(app.db);
      await goal(app, 20, 2000);
      await goal(app, 0, 1700);
      for (var i = 1; i < 7; i++) {
        await app.finish(diary.save(meal('m$i', at(i, 12), [('Rice', 2000)])));
      }
      await app.start(size: const Size(360, 2000));
      await app.tap(find.text('Trends'));
      expect(
        find.textContaining(RegExp(r'Close to your goal of\s2,000')),
        findsOneWidget,
      );
      expect(
        find.textContaining(RegExp(r'On target 6\sof\s6\sdays')),
        findsOneWidget,
      );
      await app.stop();
    });

    testWidgets('two quick taps delete one weight', (t) async {
      final app = App(t), diary = DiaryRepository(app.db);
      for (final (ago, kg) in [(2, 70.0), (1, 70.4), (0, 71.0)]) {
        await app.finish(diary.saveWeight(at(ago, 0), kg));
      }
      await app.start(size: const Size(360, 3000));
      await app.tap(find.text('Trends'));
      final bin = find.bySemanticsLabel(RegExp('[Dd]elete'));
      await t.tap(bin.first);
      await t.pump(const Duration(milliseconds: 150));
      await app.settle();
      if (bin.evaluate().isNotEmpty) await app.tap(bin.first);
      final left = await app.finish(app.db.select(app.db.bodyMetrics).get());
      expect(left.map((w) => w.weightKg), [70.0, 70.4]);
      await app.stop();
    });
  });

  group('goal', () {
    Future<void> details(App app, Map<String, Object?> d) => app.finish(
      app.db
          .into(app.db.settings)
          .insertOnConflictUpdate(
            SettingRow(key: 'goal_details', value: jsonEncode(d)),
          ),
    );

    testWidgets('no loss is promised when the goal is the minimum', (t) async {
      final app = App(t), diary = DiaryRepository(app.db);
      await app.finish(diary.saveWeight(today, 45));
      await details(app, {
        'age': 65,
        'height': 148,
        'sex': 'female',
        'aim': 'lose',
        'change': -0.2,
        'activity': 'sitting',
      });
      await app.start(size: const Size(360, 3000));
      await app.push('/goal');
      expect(find.textContaining('less a week'), findsNothing);
      await app.stop();
    });

    testWidgets('feet stand before their unit in Urdu', (t) async {
      final app = App(t), diary = DiaryRepository(app.db);
      await app.finish(diary.saveWeight(today, 80));
      await details(app, {'age': 30, 'height': 172, 'sex': 'male'});
      await app.start(
        size: const Size(360, 3000),
        settings: const AppSettings(
          onboarded: true,
          appLanguage: 'ur',
          units: Units.us,
        ),
      );
      await app.push('/goal');
      final five = find.widgetWithText(TextField, '5').first;
      final gap = t.getCenter(find.text('ft')).dx - t.getRect(five).right;
      expect(gap, inInclusiveRange(0, 30));
      await app.stop();
    });
  });

  group('reminders', () {
    test('someone who only logs workouts is still reminded of them', () {
      final now = at(0, 9);
      final plan = planReminders(
        ReminderSettings(on: const {ReminderKind.workout}, since: at(30, 0)),
        ReminderFacts(workoutDays: 127, trained: {dayKey(at(1, 0))}),
        now,
      );
      expect(plan, isNotEmpty);
      expect(
        planReminders(
          ReminderSettings(on: const {ReminderKind.workout}, since: at(30, 0)),
          ReminderFacts(workoutDays: 127, trained: {dayKey(at(20, 0))}),
          now,
        ),
        isEmpty,
      );
    });

    test('a number tells its kind and its day', () {
      final r = Reminder(ReminderKind.weight, at(0, 9));
      expect(Reminder.of(r.id), (ReminderKind.weight, dayKey(r.at)));
      expect(Reminder.of(restNoticeId), isNull);
    });

    testWidgets('the message goes once the weight is there', (t) async {
      final app = App(t), notices = FakeNotices()..isAllowed = true;
      final id = Reminder(ReminderKind.weight, at(0, 9)).id;
      final other = Reminder(ReminderKind.backup, at(0, 9)).id;
      notices.visible = {id, other};
      app.more = [noticesProvider.overrideWithValue(notices)];
      await app.finish(DiaryRepository(app.db).saveWeight(today, 70));
      await app.start(
        settings: AppSettings(
          onboarded: true,
          reminders: ReminderSettings(
            on: const {ReminderKind.weight},
            since: at(3, 0),
          ),
        ),
      );
      await t.pump(const Duration(seconds: 5));
      await app.settle();
      expect(notices.visible, {other});
      await app.stop();
    });
  });

  group('workout', () {
    final now = DateTime.now();

    Future<String> begin(
      App app,
      DateTime at, {
      List<PlannedExercise> exercises = const [
        PlannedExercise('push_up', 2, 8, 12),
      ],
    }) => app.finish(
      TrainingRepository(app.db)
          .start(name: 'A', day: at, exercises: exercises, now: at),
    );

    Future<Workout> read(App app, String id) async => (await app
        .finish<Workout?>(TrainingRepository(app.db).watch(id).first))!;

    testWidgets('a correction later does not make it longer', (t) async {
      final app = App(t), training = TrainingRepository(app.db);
      await app.start();
      // Eleven hours and more ago, which may be yesterday.
      final from = now.subtract(const Duration(hours: 11));
      final id = await begin(app, from);
      final w = await read(app, id);
      final end = from.add(const Duration(minutes: 30));
      await app.finish(
        training.saveSet(w.sets.first.copyWith(doneAt: Value(end))),
      );
      await app.finish(training.finish(await read(app, id), now: end));
      await app.finish(training.addSet((await read(app, id)).sets.first));
      await app.push('/workout/$id');
      await app.tap(find.byType(SetCheck).last);
      final after = await read(app, id);
      expect(after.done, hasLength(2));
      expect(after.length, const Duration(minutes: 30));
      await app.stop();
    });

    test('it goes on after midnight, but not on another day', () {
      Workout from(DateTime at, {DateTime? end}) => Workout(
        WorkoutRow(
          id: 'w',
          day: dayKey(at),
          name: 'A',
          startedAt: at,
          endedAt: end,
          updatedAt: at,
        ),
        const [],
      );
      final late = DateTime(2026, 3, 9, 23, 30);
      final after = DateTime(2026, 3, 10, 0, 40);
      expect(from(late).isLive(after), isTrue);
      expect(from(late, end: after).isLive(after), isFalse);
      expect(from(addDays(after, -1)).isLive(after), isFalse);
      expect(from(addDays(after, 1)).isLive(after), isFalse);
    });

    testWidgets('a look at an own plan keeps the followed one', (t) async {
      final app = App(t), training = TrainingRepository(app.db);
      final id = await app.finish(
        training.savePlan(
          name: 'Mine',
          sessions: [
            const Session('One', [PlannedExercise('push_up', 2, 8, 12)]),
          ],
          weekdays: const [0],
        ),
      );
      await app.start();
      await app.push('/workouts');
      await app.see(find.text('My own plan'));
      await app.tapText('My own plan');
      GoRouter.of(t.element(find.byType(NavBar, skipOffstage: false))).pop();
      await app.settle();
      final plans = await app.finish(training.plans());
      expect(plans.single.id, id);
      expect(plans.single.active, isTrue);
      await app.stop();
    });

    testWidgets('the next one of the plan follows a deleted one', (t) async {
      final app = App(t), training = TrainingRepository(app.db);
      const one = [PlannedExercise('push_up', 1, 8, 12)];
      final plan = await app.finish(
        training.savePlan(
          name: 'Mine',
          sessions: const [Session('One', one), Session('Two', one)],
          weekdays: const [0],
        ),
      );
      final next = <int>[];
      final row = (await app.finish(training.plans())).single;
      final sub = training.watchNext(Plan(row)).listen(next.add);
      final id = await app.finish(
        training.start(
          name: 'One',
          day: now,
          exercises: one,
          routineId: plan,
          session: 0,
        ),
      );
      final w = await read(app, id);
      await app.finish(
        training.saveSet(w.sets.single.copyWith(doneAt: Value(now))),
      );
      // The page still has the set as it was before the tick.
      expect(await app.finish(training.finish(w)), isTrue);
      await app.finish(training.nextOf(Plan(row)));
      expect(next.last, 1);
      await app.finish(training.delete(id));
      await app.finish(training.nextOf(Plan(row)));
      await app.finish(Future<void>.delayed(const Duration(milliseconds: 20)));
      expect(next.last, 0);
      await app.finish(sub.cancel());
    });

    test('a planned walk starts with its own time', () async {
      final db = memoryDb();
      addTearDown(db.close);
      final training = TrainingRepository(db);
      final id = await training.start(
        name: 'Walk',
        day: now,
        exercises: const [PlannedExercise('walk', 1, 40, 60)],
      );
      expect((await training.watch(id).first)!.sets.single.minutes, 40);
    });
  });

  group('own food', () {
    const label = LabelReading({
      LabelField.kcal: LabelValue(44),
      LabelField.protein: LabelValue(3),
      LabelField.carbs: LabelValue(5),
      LabelField.fat: LabelValue(1),
    });

    Future<App> open(WidgetTester t, FoodSeed seed) async {
      final app = App(t);
      await app.start();
      unawaited(
        GoRouter.of(t.element(find.byType(NavBar)))
            .push<Food>('/food/new', extra: seed),
      );
      await app.settle();
      return app;
    }

    Future<Nutrients> saved(App app) async {
      await app.tapText('Save food');
      final rows = await app.finish(app.db.select(app.db.customFoods).get());
      return Nutrients(
        kcal: rows.single.kcal,
        protein: rows.single.protein,
        carbs: rows.single.carbs,
        fat: rows.single.fat,
      );
    }

    testWidgets('numbers for 100 g follow the weight of a serving', (t) async {
      final app = await open(t, const FoodSeed(name: 'Drink', label: label));
      await app.tap(find.textContaining('1 serving').first);
      final weight = find.widgetWithText(TextField, '1 serving weighs');
      await app.see(weight);
      await t.enterText(weight, '250');
      await app.settle();
      expect(find.widgetWithText(TextField, '110'), findsOneWidget);
      expect((await saved(app)).kcal, closeTo(44, 0.01));
      await app.stop();
    });

    testWidgets('typed numbers for 100 g do so too', (t) async {
      final app = await open(t, const FoodSeed(name: 'Drink', label: label));
      await t.enterText(find.widgetWithText(TextField, '44'), '40');
      await app.settle();
      await app.tap(find.textContaining('1 serving').first);
      final weight = find.widgetWithText(TextField, '1 serving weighs');
      await app.see(weight);
      await t.enterText(weight, '200');
      await app.settle();
      expect(find.widgetWithText(TextField, '80'), findsOneWidget);
      final n = await saved(app);
      expect(n.kcal, closeTo(40, 0.01));
      expect(n.protein, closeTo(3, 0.01));
      await app.stop();
    });
  });

  group('screen readers and scripts', () {
    testWidgets('the shutter can be pressed without a touch', (t) async {
      final semantics = t.ensureSemantics();
      var shots = 0;
      await t.pumpWidget(
        MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Center(child: Shutter(onTap: () => shots++)),
        ),
      );
      final node = t.getSemantics(find.byType(Shutter));
      expect(node.getSemanticsData().hasAction(SemanticsAction.tap), isTrue);
      semantics.dispose();
    });

    test('an amount keeps its order in Urdu', () {
      final ur = lookupAppLocalizations(const Locale('ur'));
      expect(ur.quantity(1.5), '\u20661½\u2069');
      expect(ur.time(DateTime(2026, 1, 1, 13)), startsWith('\u2066'));
      final en = lookupAppLocalizations(const Locale('en'));
      expect(en.quantity(1.5), '1½');
    });
  });
}
