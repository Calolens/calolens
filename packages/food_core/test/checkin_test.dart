import 'package:food_core/food_core.dart';
import 'package:test/test.dart';

/// 14 weights that move by [week] kg from one week to the next, with a little
/// noise that cancels out.
List<double?> scales(double start, double week) => [
  for (var i = 0; i < 14; i++)
    start + week * i / 7 + const [0.4, -0.4, 0.2, -0.2, 0.3, -0.3, 0][i % 7],
];

List<double?> food(double kcal, {int days = 14}) => [
  for (var i = 0; i < 14; i++) i < days ? kcal + (i.isEven ? 60 : -60) : null,
];

void main() {
  const goal = Goal(kcal: 2000, protein: 140, carbs: 225, fat: 60);

  CheckIn check(
    Aim? aim,
    double week, {
    double eaten = 2000,
    double? waist,
    Goal goal = goal,
    double floor = 1500,
    bool mayLose = true,
  }) => CheckIn(
    kcal: food(eaten),
    weights: scales(80, week),
    goal: goal,
    floorKcal: floor,
    aim: aim,
    waistChange: waist,
    mayLose: mayLose,
  );

  test('says what is missing', () {
    final c = CheckIn(
      kcal: food(2000, days: 6),
      weights: [
        80,
        80,
        80,
        80,
        null,
        null,
        null,
        80,
        80,
        ...List.filled(5, null),
      ],
      goal: goal,
      floorKcal: 1500,
      aim: Aim.lose,
    );
    expect(c.ready, isFalse);
    expect((c.loggedDays, c.weightsBefore, c.weightsNow), (6, 4, 2));
    expect(c.goal, isNull);
  });

  test('a day with almost no food was not logged in full', () {
    final kcal = food(2000)..fillRange(0, 5, 700);
    final c = CheckIn(
      kcal: kcal,
      weights: scales(80, 0),
      goal: goal,
      floorKcal: 1500,
    );
    expect(c.loggedDays, 9);
    expect(c.ready, isFalse);
  });

  test('works out what the body uses', () {
    final c = check(Aim.lose, -0.5);
    expect(c.change, closeTo(-0.5, 0.001));
    // Half a kilo a week is 550 kcal a day.
    expect(c.maintenance, 2550);
    expect(c.advice, CheckInAdvice.keepGoing);
    expect(c.goal, isNull);
  });

  test('stuck while losing: less, from carbs and fat only', () {
    final c = check(Aim.lose, 0);
    expect(c.advice, CheckInAdvice.eatLess);
    final g = c.goal!;
    expect(g.kcal, 1750);
    expect(g.protein, goal.protein);
    expect(g.carbs, lessThan(goal.carbs));
    expect(g.fat, lessThan(goal.fat));
    expect(g.fatShare, greaterThan(0.195));
    expect(g.protein * 4 + g.carbs * 4 + g.fat * 9, closeTo(g.kcal, 8));
  });

  test('a smaller waist at the same weight works', () {
    expect(check(Aim.lose, 0, waist: -1.5).advice, CheckInAdvice.keepGoing);
    expect(check(Aim.keep, 0.3, waist: -1).advice, CheckInAdvice.keepGoing);
    expect(check(Aim.lose, 0, waist: -0.5).advice, CheckInAdvice.eatLess);
    // But not while the weight goes up a lot.
    expect(check(Aim.lose, 0.8, waist: -1).advice, CheckInAdvice.eatLess);
  });

  test('losing too fast: more', () {
    final c = check(Aim.lose, -1.4);
    expect(c.advice, CheckInAdvice.eatMore);
    expect(c.goal!.kcal, 2250);
  });

  test('building muscle', () {
    expect(check(Aim.gain, 0.2).advice, CheckInAdvice.keepGoing);
    expect(check(Aim.gain, 0).advice, CheckInAdvice.eatMore);
    expect(check(Aim.gain, 1).advice, CheckInAdvice.eatLess);
  });

  test('a goal that was not met is not changed', () {
    final c = check(Aim.lose, 0, eaten: 2400);
    expect(c.advice, CheckInAdvice.meetGoal);
    expect(c.goal, isNull);
    expect(check(Aim.gain, 0, eaten: 1700).advice, CheckInAdvice.meetGoal);
    // Eating less than the goal does not explain a weight that stays.
    expect(check(Aim.lose, 0, eaten: 1700).advice, CheckInAdvice.eatLess);
  });

  test('never goes under the floor', () {
    const low = Goal(kcal: 1600, protein: 120, carbs: 160, fat: 53);
    expect(check(Aim.lose, 0, eaten: 1600, goal: low).goal!.kcal, 1500);
    const least = Goal(kcal: 1520, protein: 120, carbs: 145, fat: 51);
    final c = check(Aim.lose, 0, eaten: 1520, goal: least);
    expect(c.advice, CheckInAdvice.moveMore);
    expect(c.goal, isNull);
  });

  test('never less for people who should not lose weight', () {
    final c = check(Aim.keep, 0.6, mayLose: false);
    expect(c.advice, CheckInAdvice.keepGoing);
  });

  test('without an aim there are only numbers', () {
    final c = check(null, 0.6);
    expect(c.ready, isTrue);
    expect(c.advice, CheckInAdvice.numbersOnly);
    expect(c.goal, isNull);
  });

  test('every step is 100 to 250 kcal', () {
    for (final aim in Aim.values) {
      for (var w = -2.0; w <= 2; w += 0.1) {
        final g = check(aim, w).goal;
        if (g == null) continue;
        expect((g.kcal - 2000).abs(), inInclusiveRange(100, 250));
      }
    }
  });
}
