import 'package:food_core/food_core.dart';
import 'package:test/test.dart';

BodyFacts body({
  BodySex sex = BodySex.male,
  double kg = 70,
  double cm = 175,
  int age = 30,
  ActivityLevel activity = ActivityLevel.sedentary,
  double? fat,
  int days = 0,
  TrainingAge years = TrainingAge.beginner,
}) => BodyFacts(
  sex: sex,
  weightKg: kg,
  heightCm: cm,
  age: age,
  activity: activity,
  knownBodyFat: fat,
  trainingDays: days,
  trainingAge: years,
);

double energy(Goal g) => g.protein * 4 + g.carbs * 4 + g.fat * 9;

void main() {
  test('uses Mifflin-St Jeor and counts the training days', () {
    expect(
      restingKcal(sex: BodySex.male, weightKg: 70, heightCm: 175, age: 30),
      closeTo(1648.75, 1e-9),
    );
    expect(body().maintenanceKcal, closeTo(1648.75 * 1.2, 1e-6));
    expect(body(days: 4).maintenanceKcal, closeTo(1648.75 * 1.32, 1e-6));
  });

  group('body fat', () {
    test('from body mass index, age and sex', () {
      // 1.2 * 22.857 + 0.23 * 30 - 10.8 - 5.4
      expect(body().bodyFat, closeTo(0.1813, 0.0005));
      expect(body(sex: BodySex.female).bodyFat, closeTo(0.2893, 0.0005));
      expect(body(sex: BodySex.unspecified).bodyFat, closeTo(0.2353, 0.0005));
      expect(body(kg: 30).bodyFat, leastBodyFat);
      expect(body(kg: 250, cm: 150).bodyFat, mostBodyFat);
    });

    test('from a tape measure', () {
      double? tape(BodySex s, {double? hips, double waist = 85}) =>
          bodyFatFromTape(
            sex: s,
            heightCm: 178,
            waist: waist,
            neck: 38,
            hips: hips,
          );
      // Expected values from the version of the formulas for inches.
      expect(tape(BodySex.male), closeTo(0.1649, 0.002));
      expect(tape(BodySex.female, waist: 75, hips: 98), closeTo(0.2294, 0.005));
      expect(tape(BodySex.female), isNull);
      expect(tape(BodySex.male, waist: 38), isNull);
      expect(tape(BodySex.male, waist: 39), isNull);
      final m = tape(BodySex.male)!, f = tape(BodySex.female, hips: 98)!;
      expect(tape(BodySex.unspecified, hips: 98), closeTo((m + f) / 2, 1e-9));
    });
  });

  group('protein', () {
    test('for people who lift follows lean mass, more when lean', () {
      // 1.6 g a pound for a lean man, 1.2 g with more body fat.
      expect(
        body(kg: 80, fat: 0.10, days: 4).protein(Aim.keep),
        closeTo(80 * 0.9 * 2.20462 * 1.6, 0.01),
      );
      expect(
        body(kg: 80, fat: 0.25, days: 4).protein(Aim.keep),
        closeTo(80 * 0.75 * 2.20462 * 1.2, 0.01),
      );
      // A woman with 20% is as lean as a man with 10%.
      expect(
        body(sex: BodySex.female, kg: 60, fat: 0.20, days: 3).protein(Aim.lose),
        closeTo(60 * 0.8 * 2.20462 * 1.6, 0.01),
      );
    });

    test('for others is moderate and never grows with body fat', () {
      expect(body(fat: 0.2).protein(Aim.keep), closeTo(84, 0.01));
      expect(body(fat: 0.2).protein(Aim.lose), closeTo(112, 0.01));
      expect(
        body(sex: BodySex.female, kg: 110, fat: 0.45).protein(Aim.lose),
        closeTo(121, 0.01),
      );
    });
  });

  group('suggestions', () {
    test('follow the aim and the experience', () {
      final b = body(days: 4), m = b.maintenanceKcal;
      double kcal(Aim a, double c) => suggestGoal(b, aim: a, change: c).kcal;
      expect(kcal(Aim.keep, 0), closeTo(m, 5));
      expect(kcal(Aim.lose, -0.2), closeTo(m * 0.8, 5));
      expect(kcal(Aim.gain, 0.25), closeTo(m * 1.25, 5));
      expect(b.changes(Aim.gain), [0.10, 0.25]);
      expect(
        body(days: 4, years: TrainingAge.advanced).changes(Aim.gain).last,
        0.10,
      );
      expect(body().changes(Aim.gain).last, 0.10);
      expect(body(fat: 0.2).changes(Aim.lose).last, -0.2);
      expect(body(fat: 0.3).changes(Aim.lose).last, -0.25);
    });

    test('add up to the energy, with fat between 20 and 35%', () {
      for (final sex in BodySex.values) {
        for (final kg in [42.0, 60.0, 75.0, 110.0, 180.0]) {
          for (final fat in [null, 0.08, 0.18, 0.3, 0.5]) {
            for (final days in [0, 3, 6]) {
              final b = body(sex: sex, kg: kg, fat: fat, days: days);
              for (final aim in Aim.values) {
                for (final c in b.changes(aim)) {
                  final g = suggestGoal(b, aim: aim, change: c);
                  expect(energy(g), closeTo(g.kcal, 2.01));
                  expect(g.kcal, greaterThanOrEqualTo(floorFor(sex)));
                  expect(g.fatShare, inInclusiveRange(0.195, 0.35));
                  expect(g.proteinShare, lessThan(0.46));
                  expect(g.carbs, greaterThan(50));
                }
              }
            }
          }
        }
      }
    });

    test('never go under the floor and say when they were raised', () {
      final g = suggestGoal(
        body(sex: BodySex.female, kg: 50, cm: 160),
        aim: Aim.lose,
        change: -0.2,
      );
      expect(g.kcal, 1200);
      expect(g.warnings, contains(GoalWarning.raisedToFloor));
      final m = suggestGoal(body(kg: 50, cm: 160), aim: Aim.lose, change: -0.2);
      expect(m.kcal, 1500);
      expect(ownGoal(300).kcal, 1200);
    });

    test('warn about losing weight without enough to lose', () {
      Set<GoalWarning> w(BodyFacts b, double c) =>
          suggestGoal(b, aim: c < 0 ? Aim.lose : Aim.keep, change: c).warnings;
      expect(w(body(kg: 52), -0.1), contains(GoalWarning.underweightLoss));
      expect(w(body(fat: 0.08), -0.1), contains(GoalWarning.leanLoss));
      expect(w(body(fat: 0.08), 0), isEmpty);
      expect(w(body(kg: 100), -0.25), isEmpty);
      expect(w(body(kg: 100), -0.3), contains(GoalWarning.largeDeficit));
    });

    test('are not made for children', () {
      expect(
        () => suggestGoal(body(age: 13), aim: Aim.keep, change: 0),
        throwsArgumentError,
      );
    });
  });

  group('the editor', () {
    final g = suggestGoal(body(days: 3), aim: Aim.keep, change: 0);

    test('keeps the energy whatever is changed', () {
      for (final v in [0.0, 1.0, 37.0, 80.0, 143.0, 260.0, 900.0]) {
        for (final n in [g.withProtein(v), g.withFat(v), g.withCarbs(v)]) {
          expect(n.kcal, g.kcal);
          // Fat is rounded to a gram, which is 9 kcal.
          expect(energy(n), closeTo(g.kcal, 4.6));
          expect([n.protein, n.carbs, n.fat].every((x) => x >= 0), isTrue);
        }
      }
    });

    test('lets carbs give way, and fat when carbs are changed', () {
      expect(g.withProtein(g.protein + 10).fat, g.fat);
      expect(g.withProtein(g.protein + 10).carbs, g.carbs - 10);
      expect(g.withFat(g.fat + 4).carbs, g.carbs - 9);
      expect(g.withCarbs(g.carbs - 9).fat, g.fat + 4);
      expect(g.withCarbs(g.carbs - 9).protein, g.protein);
    });

    test('notes what is unusual', () {
      Set<MacroNote> notes(Goal g) => macroNotes(g, weightKg: 70, leanKg: 57);
      expect(notes(g), isEmpty);
      expect(notes(g.withProtein(40)), {MacroNote.proteinLow});
      expect(notes(g.withProtein(230)), contains(MacroNote.proteinHigh));
      expect(notes(g.withFat(30)), {MacroNote.fatLow});
      expect(notes(g.withFat(120)), {MacroNote.fatHigh});
    });
  });

  test('training days shift carbs and keep the week', () {
    final g = suggestGoal(body(days: 4), aim: Aim.keep, change: 0);
    for (var n = 1; n < 7; n++) {
      final on = g.forDay(trainingDays: n, training: true);
      final off = g.forDay(trainingDays: n, training: false);
      expect(off.carbs / on.carbs, closeTo(0.8, 0.01));
      expect(n * on.kcal + (7 - n) * off.kcal, closeTo(7 * g.kcal, 15));
      expect(energy(on), closeTo(on.kcal, 2.01));
      expect((on.protein, on.fat), (g.protein, g.fat));
    }
    expect(g.forDay(trainingDays: 7, training: true).kcal, g.kcal);
    expect(g.forDay(trainingDays: 0, training: false).kcal, g.kcal);
  });
}
