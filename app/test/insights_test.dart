import 'package:calolens/core/diary.dart';
import 'package:calolens/features/trends/insights.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:food_core/food_core.dart';

/// A Saturday.
final today = DateTime(2026, 12, 26, 15, 30);

/// Energy by how many days ago it was. Protein is a tenth of a percent of it.
Period period(
  Map<int, double> kcal, {
  int length = 7,
  double? goal,
  double? protein,
}) => Period(
  {
    for (final MapEntry(key: ago, value: v) in kcal.entries)
      dayKey(addDays(today, -ago)): Nutrients(
        kcal: v,
        protein: v / 20,
        carbs: 0,
        fat: 0,
      ),
  },
  today: today,
  length: length,
  goalOn: goal == null && protein == null
      ? null
      : (_) =>
            Goal(kcal: goal ?? 2000, protein: protein ?? 0, carbs: 0, fat: 0),
);

T? fact<T extends Fact>(Period p) => p.facts.whereType<T>().firstOrNull;

void main() {
  group('period', () {
    test('ends today and has every day', () {
      final p = period({});
      expect(p.days, hasLength(7));
      expect(dayKey(p.days.first), '2026-12-20');
      expect(dayKey(p.days.last), '2026-12-26');
      expect(p.logged, isEmpty);
      expect(p.average.kcal, 0);
      expect(p.closeness, isNull);
      expect(p.facts, isEmpty);
    });

    test('the average leaves out today and days without entries', () {
      final p = period({0: 300, 1: 1800, 3: 2200, 9: 9000});
      expect(p.logged, hasLength(3));
      expect(p.counted, hasLength(2));
      expect(p.average.kcal, 2000);
      expect(p.average.protein, 100);
      expect(p.onlyToday, isFalse);
    });

    test('today alone is shown as today, and not compared with the goal', () {
      final p = period({0: 640, 8: 1800}, goal: 2000);
      expect(p.onlyToday, isTrue);
      expect(p.average.kcal, 640);
      expect(p.closeness, isNull);
      expect(p.facts, isEmpty);
    });

    test('close to the goal means within 10 percent', () {
      expect(Closeness.of(1800, 2000), Closeness.near);
      expect(Closeness.of(2200, 2000), Closeness.near);
      expect(Closeness.of(1799, 2000), Closeness.under);
      expect(Closeness.of(2201, 2000), Closeness.over);
      expect(period({1: 1500}, goal: 2000).closeness, Closeness.under);
      expect(period({1: 1500}).closeness, isNull);
    });

    test('the range needs three full days', () {
      expect(period({0: 1, 1: 1500, 2: 1900}).range, isNull);
      expect(period({0: 1, 1: 1500, 2: 1900, 3: 1700}).range, (1500, 1900));
    });
  });

  group('facts', () {
    test('need three full days', () {
      expect(period({0: 900, 1: 2000, 2: 2000}, goal: 2000).facts, isEmpty);
      expect(period({1: 2000, 2: 2000, 3: 2000}, goal: 2000).facts, isNotEmpty);
    });

    test('on target counts full logged days only', () {
      final f = fact<OnTarget>(
        period({0: 2000, 1: 2100, 2: 1500, 4: 1850}, goal: 2000),
      )!;
      expect((f.hit, f.of), (2, 3));
    });

    test('on target is left out without a goal or without a hit', () {
      const days = {1: 1200.0, 2: 1300.0, 3: 1250.0};
      expect(fact<OnTarget>(period(days)), isNull);
      expect(fact<OnTarget>(period(days, goal: 2000)), isNull);
    });

    test('the highest day can be today', () {
      final p = period({0: 2500, 1: 2100, 2: 1500, 3: 1850});
      final f = fact<Highest>(p)!;
      expect((f.day, f.kcal), (p.today, 2500));
    });

    test('a change needs more than half of both periods', () {
      Map<int, double> days(List<int> ago, double kcal) => {
        for (final d in ago) d: kcal,
      };
      final now = days([1, 2, 3, 4], 2000);
      expect(
        fact<Change>(
          period({
            ...now,
            ...days([7, 8, 9], 1500),
          }),
        ),
        isNull,
      );
      expect(
        fact<Change>(
          period({
            ...days([1, 2, 3], 2000),
            ...days([7, 8, 9, 10], 1500),
          }),
        ),
        isNull,
      );
      expect(
        fact<Change>(
          period({
            ...now,
            ...days([7, 8, 9, 13], 1500),
          }),
        )!.kcal,
        500,
      );
      // Day 14 belongs to the week before that.
      expect(
        fact<Change>(
          period({
            ...now,
            ...days([7, 8, 9, 14], 1500),
          }),
        ),
        isNull,
      );
      // Under 5 percent is no change.
      expect(
        fact<Change>(
          period({
            ...now,
            ...days([7, 8, 9, 10], 1950),
          }),
        )!.kcal,
        0,
      );
    });

    test('weekends are compared in a month, not in a week', () {
      double kcal(int ago) =>
          addDays(today, -ago).weekday > DateTime.friday ? 2400 : 2000;
      expect(
        fact<Weekend>(
          period({for (var d = 1; d < 30; d++) d: kcal(d)}, length: 30),
        )!.kcal,
        closeTo(400, 0.01),
      );
      expect(
        fact<Weekend>(period({for (var d = 1; d < 7; d++) d: kcal(d)})),
        isNull,
      );
      expect(
        fact<Weekend>(
          period({for (var d = 1; d < 30; d++) d: 2000}, length: 30),
        ),
        isNull,
      );
    });

    test('protein says how much is missing', () {
      const days = {1: 1200.0, 2: 1200.0, 3: 1200.0};
      expect(fact<Protein>(period(days, protein: 100))!.short, 40);
      expect(fact<Protein>(period(days, protein: 65))!.short, 0);
      expect(fact<Protein>(period(days))?.short, isNull);
    });

    test('never more than three, the goal first', () {
      final p = period(
        {for (var d = 0; d < 14; d++) d: d < 7 ? 2000 : 1500},
        goal: 2000,
        protein: 150,
      );
      expect(p.facts, hasLength(3));
      expect(p.facts.first, isA<OnTarget>());
      expect(p.facts[1], isA<Change>());
    });
  });

  group('habits', () {
    Habits habits(Map<int, List<MealSlot>> m) => Habits(
      {
        for (final MapEntry(key: ago, value: v) in m.entries)
          dayKey(addDays(today, -ago)): v,
      },
      today: today,
      length: 7,
    );
    const l = MealSlot.lunch, d = MealSlot.dinner;

    test('count days, not meals', () {
      final h = habits({
        0: [l, l],
        2: [d],
        9: [d],
      });
      expect(h.logged, 2);
      expect(h.count(h.days.last), 2);
      expect(h.most, isNull);
      expect(h.inARow, 0);
    });

    test('days in a row may end yesterday', () {
      final h = habits({
        1: [l],
        2: [l, d],
        3: [l],
        5: [l],
      });
      expect(h.inARow, 3);
      expect(h.todayLogged, isFalse);
      expect(h.most, (l, 4));
    });

    test('no favourite when two meals share the first place', () {
      expect(
        habits({
          for (var i = 0; i < 4; i++) i: [l, d],
        }).most,
        isNull,
      );
    });
  });

  test('today is only the lowest day when it stands alone', () {
    expect(ends([null, 2000, 1500, null, 400]), (1, 2));
    expect(ends([1500, null, 2600]), (2, 0));
    expect(ends([null, 1500, 400]), (1, 1));
    expect(ends([null, null, 400]), (2, 2));
  });

  test('of equal days the card and the chart name the same one', () {
    final p = period({1: 2350, 2: 1500, 4: 2350, 5: 1500, 20: 2350}, length: 7);
    final (highest, lowest) = ends([for (final d in p.days) p.kcal(d)]);
    expect((highest, lowest), (5, 1));
    expect(fact<Highest>(p)!.day, p.days[highest]);
    // Many equal days, as sorting a long list can move them around.
    expect(ends([for (var i = 0; i < 60; i++) 2000]), (59, 0));
  });

  test('a change in weight needs two entries', () {
    (DateTime, double) at(int ago, double kg) => (addDays(today, -ago), kg);
    expect(weightChange([]), isNull);
    expect(weightChange([at(0, 70)]), isNull);
    expect(weightChange([at(1, 72), at(0, 70)]), -2);
    expect(weightChange([at(6, 72), at(2, 71), at(0, 70)]), -2);
    expect(weightChange([at(6, 70), at(2, 71), at(0, 70.2)]), 0);
  });
}
