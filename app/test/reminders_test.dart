import 'package:calolens/core/diary.dart';
import 'package:calolens/core/reminders.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  // A Monday.
  final now = DateTime(2026, 12, 28, 12);
  final today = DateTime(2026, 12, 28);

  ReminderSettings on(
    Set<ReminderKind> k, {
    Map<String, int> at = const {},
    Set<MealSlot> quiet = const {},
    DateTime? since,
  }) => ReminderSettings(on: k, at: at, quiet: quiet, since: since ?? today);

  /// [slot] on each of [days] days before today, logged at [hour]:[minute].
  List<({String day, MealSlot slot, DateTime at})> eaten(
    MealSlot slot,
    Iterable<int> days,
    int hour, [
    int minute = 0,
  ]) => [
    for (final d in days)
      (
        day: dayKey(addDays(today, -d)),
        slot: slot,
        at: addDays(today, -d).add(Duration(hours: hour, minutes: minute)),
      ),
  ];

  List<String> plan(ReminderSettings s, ReminderFacts f, [DateTime? at]) => [
    for (final r in planReminders(s, f, at ?? now))
      '$r'.substring(0, '$r'.length - 7),
  ];

  test('nothing is planned until something is switched on', () {
    expect(
      planReminders(
        const ReminderSettings(),
        ReminderFacts(
          meals: eaten(MealSlot.lunch, [1, 2, 3], 13),
          workoutDays: 127,
          newSinceBackup: true,
          checkInSince: addDays(today, -13),
        ),
        now,
      ),
      isEmpty,
    );
  });

  group('meals', () {
    final meals = on({ReminderKind.meals});

    test('a new diary uses the first times, for a week', () {
      final all = plan(meals, const ReminderFacts());
      expect(all.take(4), [
        'lunch 2026-12-28 14:00',
        'dinner 2026-12-28 21:00',
        'breakfast 2026-12-29 10:00',
        'lunch 2026-12-29 14:00',
      ]);
      expect(all.last, 'dinner 2027-01-04 21:00');
    });

    test('a logged meal has none, the next day has one again', () {
      final f = ReminderFacts(meals: eaten(MealSlot.lunch, [0], 11, 40));
      final all = plan(meals, f);
      expect(all, isNot(contains('lunch 2026-12-28 14:00')));
      expect(all, contains('lunch 2026-12-29 14:00'));
    });

    test('the time follows the habit, on a round minute', () {
      final f = ReminderFacts(
        meals: [
          ...eaten(MealSlot.dinner, [1, 2, 3, 4], 19, 22),
          ...eaten(MealSlot.dinner, [5], 23),
          // A second plate later the same evening.
          ...eaten(MealSlot.dinner, [1, 2, 3], 22),
        ],
      );
      expect(plan(meals, f), contains('dinner 2026-12-28 20:10'));
    });

    test('a meal added on another day does not count for the time', () {
      final f = ReminderFacts(
        meals: [
          for (final d in [1, 2, 3])
            (
              day: dayKey(addDays(today, -d)),
              slot: MealSlot.dinner,
              at: today.add(const Duration(hours: 8)),
            ),
        ],
      );
      expect(plan(meals, f), contains('dinner 2026-12-28 21:00'));
    });

    test('a meal that is never logged gets none, unless it was asked for', () {
      final f = ReminderFacts(
        meals: eaten(MealSlot.lunch, [for (var i = 1; i < 16; i++) i], 13),
      );
      expect(plan(meals, f).where((r) => r.startsWith('break')), isEmpty);
      final asked = on({ReminderKind.meals}, at: {'breakfast': 9 * 60 + 30});
      expect(plan(asked, f), contains('breakfast 2026-12-29 09:30'));
    });

    test('a chosen time wins, and one meal can be quiet', () {
      final s = on(
        {ReminderKind.meals},
        at: {'lunch': 15 * 60},
        quiet: {MealSlot.dinner},
      );
      final all = plan(s, const ReminderFacts());
      expect(all.first, 'lunch 2026-12-28 15:00');
      expect(all.where((r) => r.startsWith('dinner')), isEmpty);
    });

    test('they stop a week after the last meal', () {
      final f = ReminderFacts(meals: eaten(MealSlot.lunch, [5], 13));
      final old = on({ReminderKind.meals}, since: addDays(today, -40));
      final all = plan(old, f);
      expect(all.last, 'dinner 2026-12-30 21:00');
      final gone = ReminderFacts(meals: eaten(MealSlot.lunch, [9], 13));
      expect(plan(old, gone), isEmpty);
    });

    test('shortly before and after midnight', () {
      const f = ReminderFacts();
      final late = plan(meals, f, DateTime(2026, 12, 28, 23, 59));
      expect(late.first, 'breakfast 2026-12-29 10:00');
      final early = plan(meals, f, DateTime(2026, 12, 29, 0, 1));
      expect(early.first, 'breakfast 2026-12-29 10:00');
    });
  });

  group('workouts', () {
    final s = on({ReminderKind.workout});
    // Monday, Wednesday and Friday.
    const days = 1 | 4 | 16;

    test('come on the days of the plan at nine', () {
      final f = ReminderFacts(workoutDays: days, workoutName: 'Push');
      expect(plan(s, f), [
        'workout 2026-12-30 09:00',
        'workout 2027-01-01 09:00',
        'workout 2027-01-04 09:00',
      ]);
      expect(planReminders(s, f, now).first.name, 'Push');
    });

    test('not on a day with a workout, and not without a plan', () {
      const f = ReminderFacts(workoutDays: days, trained: {'2026-12-30'});
      expect(plan(s, f).first, 'workout 2027-01-01 09:00');
      expect(plan(s, const ReminderFacts()), isEmpty);
    });
  });

  test('weight: a week after the last one, and only one ahead', () {
    final s = on({ReminderKind.weight}, since: addDays(today, -3));
    expect(plan(s, const ReminderFacts()), ['weight 2027-01-01 08:00']);
    expect(plan(s, const ReminderFacts(weighed: {'2026-12-27'})), [
      'weight 2027-01-03 08:00',
    ]);
    // Opening the app on other days does not move it.
    const old = ReminderFacts(weighed: {'2026-12-10'});
    expect(plan(s, old), ['weight 2026-12-31 08:00']);
    expect(plan(s, old, addDays(now, 1)), ['weight 2026-12-31 08:00']);
  });

  test('check-in: only when two weeks have enough in them', () {
    final s = on({ReminderKind.checkIn});
    final since = addDays(today, -13);
    Set<String> days(int n) => {
      for (var i = 0; i < n; i++) dayKey(addDays(since, i)),
    };
    final full = ReminderFacts(
      checkInSince: since,
      eaten: days(13),
      weighed: days(13),
    );
    expect(plan(s, full), ['checkIn 2026-12-29 18:00']);
    expect(
      plan(
        s,
        ReminderFacts(checkInSince: since, eaten: days(9), weighed: days(13)),
      ),
      isEmpty,
    );
    expect(
      plan(
        s,
        ReminderFacts(checkInSince: since, eaten: days(13), weighed: days(8)),
      ),
      isEmpty,
    );
    expect(plan(s, ReminderFacts(eaten: days(13), weighed: days(13))), isEmpty);
  });

  test('backup: once a month, and only with something new', () {
    final s = on({ReminderKind.backup}, since: addDays(today, -31));
    expect(plan(s, const ReminderFacts()), isEmpty);
    expect(plan(s, const ReminderFacts(newSinceBackup: true)), [
      'backup 2027-01-26 11:00',
    ]);
    expect(
      plan(
        s,
        ReminderFacts(newSinceBackup: true, lastBackup: addDays(now, -10)),
      ),
      ['backup 2027-01-17 11:00'],
    );
  });

  test('no two reminders share a place', () {
    final s = on({...ReminderKind.values});
    final all = planReminders(
      s,
      const ReminderFacts(workoutDays: 127, newSinceBackup: true),
      now,
    );
    final ids = {for (final r in all) r.id};
    expect(ids, hasLength(all.length));
    expect(ids.every((i) => i > testNoticeId && i < 1 << 31), isTrue);
    expect(all.length, lessThan(64), reason: 'The most an iPhone keeps');
  });

  test('the choices survive being stored, and damage means none', () {
    final s = on(
      {ReminderKind.meals, ReminderKind.rest},
      at: {'lunch': 800},
      quiet: {MealSlot.dinner},
    );
    expect(ReminderSettings.parse(s.encode()), s);
    for (final bad in [
      null,
      '',
      '{',
      '[]',
      '{"on":3}',
      '{"at":{"lunch":9999}}',
    ]) {
      expect(ReminderSettings.parse(bad).on, isEmpty);
      expect(ReminderSettings.parse(bad).at, isEmpty);
    }
  });
}
