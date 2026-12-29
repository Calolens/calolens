import 'dart:convert';

import 'package:calolens/core/db/database.dart';
import 'package:calolens/core/diary.dart';
import 'package:calolens/core/reminders.dart';
import 'package:calolens/core/settings.dart';
import 'package:calolens/core/training.dart';
import 'package:calolens/features/backup/backup_screen.dart';
import 'package:calolens/features/log/log_actions.dart';
import 'package:calolens/features/log/speak_screen.dart';
import 'package:calolens/features/reminders/notices.dart';
import 'package:calolens/features/reminders/notifications_screen.dart';
import 'package:calolens/features/trends/trends_screen.dart';
import 'package:calolens/features/workout/workouts_screen.dart';
import 'package:drift/drift.dart' show Value;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:training_core/training_core.dart';

import 'app_harness.dart';

/// A phone that only remembers what it was given.
class FakeNotices implements Notices {
  bool isAllowed = false, answers = true, isExact = false;
  int asked = 0, askedExact = 0, plans = 0, opened = 0;
  List<Notice> planned = [], seen = [];
  Set<int> visible = {};
  NoticeTap? launch;
  void Function(NoticeTap)? tap;

  @override
  Future<NoticeTap?> start(void Function(NoticeTap) onTap) async {
    tap = onTap;
    return launch;
  }

  @override
  Future<bool> allowed() async => isAllowed;

  @override
  Future<bool> ask() async {
    asked++;
    return isAllowed = answers;
  }

  @override
  Future<bool> exact() async => isExact;

  @override
  Future<void> askExact() async {
    askedExact++;
    isExact = answers;
  }

  @override
  Future<void> plan(List<Notice> all) async {
    plans++;
    planned = all;
  }

  @override
  Future<void> show(Notice n) async => seen.add(n);

  @override
  Future<Set<int>> shown() async => visible;

  @override
  Future<void> remove(int id) async => visible.remove(id);

  @override
  Future<void> openSettings() async => opened++;
}

void main() {
  setUpAll(App.loadFont);

  final now = DateTime(2026, 12, 28, 12), today = DateTime(2026, 12, 28);

  App app(WidgetTester t, FakeNotices n) =>
      App(t)..more = [noticesProvider.overrideWithValue(n)];

  AppSettings withKinds(Set<ReminderKind> on) => AppSettings(
    onboarded: true,
    reminders: ReminderSettings(on: on, since: today),
  );

  /// Longer than the keeper waits for more changes.
  Future<void> wait(App a, WidgetTester t) async {
    await t.pump(const Duration(milliseconds: 500));
    await a.settle();
  }

  MealsCompanion meal(MealSlot slot, DateTime at) => MealsCompanion.insert(
    id: '$slot $at',
    loggedAt: at,
    day: dayKey(at),
    slot: slot.name,
    updatedAt: at,
  );

  List<String> titles(FakeNotices n) => [
    for (final x in n.planned) '${x.title} ${x.at}'.split(':00.')[0],
  ];

  testWidgets('with everything off the phone is left alone', (t) async {
    final n = FakeNotices(), a = app(t, n);
    await a.start(clock: () => now);
    await a.finish(a.db.into(a.db.meals).insert(meal(MealSlot.lunch, now)));
    await wait(a, t);
    expect(n.plans, 0);
    expect(n.tap, isNull);
    expect(n.asked, 0);
    await a.stop();
  });

  testWidgets('a switch asks the phone once and plans the reminders', (
    t,
  ) async {
    final n = FakeNotices(), a = app(t, n);
    await a.start(clock: () => now);
    await a.push('/notifications');
    expect(find.byType(NotificationsScreen), findsOne);
    expect(find.text('Breakfast'), findsNothing);
    await a.tapText('Meals not logged yet');
    await wait(a, t);
    expect(n.asked, 1);
    expect(find.text('Breakfast'), findsOne);
    expect(titles(n).take(2), [
      'Lunch 2026-12-28 14:00',
      'Dinner 2026-12-28 21:00',
    ]);
    expect(n.planned.first.buttons.keys, ['speak', 'photo']);
    await a.tapText('Meals not logged yet');
    await wait(a, t);
    expect(n.planned, isEmpty);

    // Off again means that nothing is done any more.
    final before = n.plans;
    await a.finish(a.db.into(a.db.meals).insert(meal(MealSlot.lunch, now)));
    await wait(a, t);
    expect(n.plans, before);
    await a.stop();
  });

  testWidgets('after a no the switch stays off and the page says why', (
    t,
  ) async {
    final n = FakeNotices()..answers = false, a = app(t, n);
    await a.start(clock: () => now);
    await a.push('/notifications');
    await a.tapText('Meals not logged yet');
    expect(t.widget<Switch>(find.byType(Switch).first).value, isFalse);
    expect(find.textContaining('does not show messages'), findsOne);
    await a.tapText('Open phone settings');
    expect(n.opened, 1);
    expect(n.plans, 0);
    await a.stop();
  });

  testWidgets('a logged meal takes its reminder away, also a shown one', (
    t,
  ) async {
    final n = FakeNotices()..isAllowed = true, a = app(t, n);
    await a.start(settings: withKinds({ReminderKind.meals}), clock: () => now);
    await wait(a, t);
    expect(titles(n), contains('Lunch 2026-12-28 14:00'));
    final lunch = n.planned.first.id;
    n.visible = {lunch, n.planned[1].id};
    await a.finish(a.db.into(a.db.meals).insert(meal(MealSlot.lunch, now)));
    await wait(a, t);
    expect(titles(n), isNot(contains('Lunch 2026-12-28 14:00')));
    expect(titles(n), contains('Lunch 2026-12-29 14:00'));
    expect(n.visible, isNot(contains(lunch)));
    expect(n.visible, hasLength(1));
    await a.stop();
  });

  testWidgets('no reminder names a food, an amount or a weight', (t) async {
    final n = FakeNotices()..isAllowed = true, a = app(t, n);
    await a.finish(
      a.db
          .into(a.db.bodyMetrics)
          .insert(
            BodyMetricRow(day: '2026-12-20', weightKg: 71.5, updatedAt: now),
          ),
    );
    await a.finish(
      TrainingRepository(a.db).savePlan(
        name: 'Mine',
        weekdays: const [0, 1, 2, 3, 4, 5, 6],
        sessions: const [
          Session('Push', [PlannedExercise('bench_press', 3, 6, 10)]),
        ],
      ),
    );
    await a.start(
      settings: withKinds({...ReminderKind.values}),
      clock: () => now,
    );
    await wait(a, t);
    final kinds = {for (final x in n.planned) x.kind};
    expect(
      kinds,
      containsAll([
        ReminderKind.meals,
        ReminderKind.workout,
        ReminderKind.weight,
      ]),
    );
    for (final x in n.planned) {
      expect('${x.title} ${x.body}', isNot(contains(RegExp(r'\d'))));
    }
    await a.stop();
  });

  testWidgets('a time is changed with wheels and can follow the habit again', (
    t,
  ) async {
    final n = FakeNotices()..isAllowed = true, a = app(t, n);
    await a.start(settings: withKinds({ReminderKind.meals}), clock: () => now);
    await a.push('/notifications');
    await a.tapText('Lunch');
    final wheels = find.byType(ListWheelScrollView);
    expect(wheels, findsNWidgets(3), reason: 'Hour, minutes, AM or PM');
    // One number further, and nothing to save.
    await t.drag(wheels.at(1), const Offset(0, -45));
    await a.settle();
    await wait(a, t);
    expect(titles(n).first, 'Lunch 2026-12-28 14:05');
    // Closed while the wheel still turns.
    await t.tapAt(t.getCenter(wheels.first) + const Offset(0, 48));
    await t.pump();
    await t.pump(const Duration(milliseconds: 180));
    await t.tapAt(const Offset(20, 20));
    await a.settle();
    await wait(a, t);
    expect(find.text('Lunch: 3:05\u00a0PM'), findsOne);
    expect(titles(n).first, 'Lunch 2026-12-28 15:05');
    await a.tapText('Undo');
    await wait(a, t);
    expect(titles(n).first, 'Lunch 2026-12-28 14:00');

    await a.tapText('Lunch');
    await t.drag(wheels.at(1), const Offset(0, 45));
    await a.settle();
    await t.tapAt(const Offset(20, 20));
    await a.settle();
    await wait(a, t);
    expect(titles(n).first, 'Lunch 2026-12-28 14:55');
    await a.tapText('Lunch');
    await a.tapText('Follow my usual time');
    await wait(a, t);
    expect(titles(n).first, 'Lunch 2026-12-28 14:00');
    // One meal can be quiet.
    await a.tap(find.byType(Switch).at(2));
    await wait(a, t);
    expect(titles(n).first, 'Dinner 2026-12-28 21:00');
    await a.stop();
  });

  testWidgets('a tap opens the right page', (t) async {
    // The real day, because "yesterday" on the screen comes from the real clock.
    final today = addDays(DateTime.now(), 0), now = today.copyWith(hour: 12);
    final n = FakeNotices()..isAllowed = true, a = app(t, n);
    await a.start(settings: withKinds({ReminderKind.meals}), clock: () => now);
    await wait(a, t);
    n.tap!(const NoticeTap(ReminderKind.weight));
    await a.settle();
    expect(find.byType(TrendsScreen).hitTestable(), findsOne);

    n.tap!(const NoticeTap(ReminderKind.backup));
    await a.settle();
    expect(find.byType(BackupScreen), findsOne);

    n.tap!(const NoticeTap(ReminderKind.workout));
    await a.settle();
    expect(find.byType(WorkoutsScreen), findsOne);

    // Yesterday's dinner, tapped after midnight.
    n.tap!(
      NoticeTap(ReminderKind.meals, slot: 'dinner', day: addDays(today, -1)),
    );
    await a.settle();
    await a.settle();
    expect(find.text('What did you eat yesterday?'), findsOne);
    expect(
      t.widget<SlotPicker>(find.byType(SlotPicker)).value,
      MealSlot.dinner,
    );
    await t.binding.handlePopRoute();
    await a.settle();

    n.tap!(
      NoticeTap(ReminderKind.meals, slot: 'lunch', day: today, button: 'speak'),
    );
    await a.settle();
    await a.settle();
    expect(find.byType(SpeakScreen), findsOne);
    await a.stop();
  });

  testWidgets('a tap that starts the app opens the page too', (t) async {
    final n = FakeNotices()
      ..isAllowed = true
      ..launch = const NoticeTap(ReminderKind.checkIn);
    final a = app(t, n);
    await a.start(settings: withKinds({ReminderKind.meals}), clock: () => now);
    await wait(a, t);
    expect(find.byType(TrendsScreen).hitTestable(), findsOne);
    await a.stop();
  });

  testWidgets('a test message can be sent', (t) async {
    final n = FakeNotices()..isAllowed = true, a = app(t, n);
    await a.start(settings: withKinds({ReminderKind.meals}), clock: () => now);
    await a.push('/notifications');
    await a.tapText('Send a test');
    expect(n.seen.single.title, 'This is a test');
    await a.stop();
  });

  group('a rest', () {
    /// A running workout whose last set ended [ago].
    Future<String> running(App a, Duration ago) async {
      final training = TrainingRepository(a.db);
      final id = await a.finish(
        training.start(
          name: 'Push',
          day: DateTime.now(),
          exercises: const [PlannedExercise('bench_press', 3, 6, 10)],
        ),
      );
      final w = (await a.finish(training.watch(id).first))!;
      await a.finish(
        training.saveSet(
          w.sets.first.copyWith(
            kg: const Value(40),
            reps: const Value(8),
            doneAt: Value(DateTime.now().subtract(ago)),
          ),
        ),
      );
      return id;
    }

    void life(WidgetTester t, AppLifecycleState s) =>
        t.binding.handleAppLifecycleStateChanged(s);

    testWidgets('counts down, and a tap changes its length', (t) async {
      final a = app(t, FakeNotices());
      final id = await running(a, const Duration(seconds: 20));
      await a.start();
      await a.push('/workout/$id');
      expect(find.textContaining('Rest: 1:'), findsOne);
      await a.tap(find.textContaining('Rest: 1:'));
      await a.tapText('3:00');
      expect(find.textContaining('Rest: 2:'), findsOne);
      expect(find.text('1:30'), findsNothing);
      final s = await a.finish(SettingsStore(a.db).load());
      expect(s.restSeconds, 180);
      await a.stop();
    });

    testWidgets('that is over says since when', (t) async {
      final a = app(t, FakeNotices());
      final id = await running(a, const Duration(minutes: 3));
      await a.start();
      await a.push('/workout/$id');
      expect(find.textContaining('Rest over for 1:'), findsOne);
      await a.stop();
    });

    testWidgets('signals only while the app is away, and at the second', (
      t,
    ) async {
      final n = FakeNotices()
        ..isAllowed = true
        ..isExact = true;
      final a = app(t, n);
      await running(a, const Duration(seconds: 20));
      await a.start(settings: withKinds({ReminderKind.rest}));
      await wait(a, t);
      expect(n.planned, isEmpty);
      for (final s in [
        AppLifecycleState.inactive,
        AppLifecycleState.hidden,
        AppLifecycleState.paused,
      ]) {
        life(t, s);
      }
      await a.finish(Future<void>.delayed(const Duration(milliseconds: 300)));
      final rest = n.planned.single;
      expect(rest.id, restNoticeId);
      final left = rest.at!.difference(DateTime.now()).inSeconds;
      expect(left, inInclusiveRange(85, 100));
      n.visible = {restNoticeId};
      for (final s in [
        AppLifecycleState.hidden,
        AppLifecycleState.inactive,
        AppLifecycleState.resumed,
      ]) {
        life(t, s);
      }
      await wait(a, t);
      expect(n.planned, isEmpty);
      expect(n.visible, isEmpty);
      await a.stop();
    });

    testWidgets('its switch asks for exact times, and says without', (t) async {
      final n = FakeNotices()..isAllowed = true, a = app(t, n);
      await a.start(clock: () => now);
      await a.push('/notifications');
      await a.tapText('End of a rest');
      expect(n.askedExact, 1);
      expect(find.textContaining('exact times'), findsNothing);
      n.isExact = false;
      life(t, AppLifecycleState.inactive);
      life(t, AppLifecycleState.resumed);
      await a.settle();
      expect(find.textContaining('exact times'), findsOne);
      await a.stop();
    });
  });

  test('what comes back with a tap is read, and nonsense is not', () {
    final n = Notice(
      id: 9,
      kind: ReminderKind.meals,
      title: '',
      body: '',
      channel: '',
      at: DateTime(2026, 12, 28, 21),
      slot: 'dinner',
    );
    expect((jsonDecode(n.payload) as Map).keys, ['kind', 'slot', 'day']);
    final tap = NoticeTap.parse(n.payload, 'photo')!;
    expect(tap.slot, 'dinner');
    expect(tap.day, DateTime(2026, 12, 28));
    expect(tap.button, 'photo');
    for (final bad in [null, '', '[]', '{}', '{"kind":"other"}']) {
      expect(NoticeTap.parse(bad, null), isNull);
    }
  });

  testWidgets('every width and size of text', (t) async {
    final n = FakeNotices(), a = app(t, n);
    await a.start(
      settings: withKinds({...ReminderKind.values}),
      size: const Size(320, 640),
      textScale: 2,
      clock: () => now,
    );
    await a.push('/notifications');
    expect(t.takeException(), isNull);
    await a.see(find.text('No reminder came?'));
    expect(t.takeException(), isNull);
    await a.stop();
  });
}
