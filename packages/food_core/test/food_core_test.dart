import 'package:food_core/food_core.dart';
import 'package:test/test.dart';

const _idli = Food(
  id: 'recipe:idli',
  source: FoodSource.recipe,
  name: 'Idli',
  aliases: ['ഇഡ്ഡലി', 'इडली', 'idly'],
  cuisine: 'south_indian',
  per100g: Nutrients(kcal: 130, protein: 4, carbs: 27, fat: 0.5, fiber: 1),
  servings: [Serving(PortionUnit.piece, 40)],
);
const _dal = Food(
  id: 'recipe:dal_tadka',
  source: FoodSource.recipe,
  name: 'Dal tadka',
  aliases: ['daal', 'dal'],
  per100g: Nutrients(kcal: 110, protein: 6, carbs: 14, fat: 4),
  addedFat100g: 3,
  servings: [Serving(PortionUnit.katori, 150)],
);
const _makhani = Food(
  id: 'recipe:dal_makhani',
  source: FoodSource.recipe,
  name: 'Dal makhani',
  per100g: Nutrients(kcal: 140, protein: 6, carbs: 13, fat: 7),
  addedFat100g: 5,
);
const _sambar = Food(
  id: 'recipe:sambar',
  source: FoodSource.recipe,
  name: 'Sambar',
  aliases: ['സാമ്പാർ', 'सांभर'],
  per100g: Nutrients(kcal: 60, protein: 3, carbs: 9, fat: 1.5),
);
const _apple = Food(
  id: 'usda:1',
  source: FoodSource.usda,
  name: 'Apples, raw, with skin',
  per100g: Nutrients(kcal: 52, protein: 0.3, carbs: 14, fat: 0.2),
);
const _all = [_apple, _makhani, _dal, _sambar, _idli];

void main() {
  group('nutrients', () {
    test('two idlis weigh 80 g and scale from per-100 g values', () {
      final p = Portion.resolve(2, PortionUnit.piece, _idli.servings);
      expect(p.grams, 80);
      final n = calculate(_idli, p.grams);
      expect(n.kcal, closeTo(104, 1e-9));
      expect(n.carbs, closeTo(21.6, 1e-9));
    });

    test('unknown nutrients stay unknown when added', () {
      final sum = _idli.per100g + _dal.per100g;
      expect(sum.kcal, 240);
      expect(sum.fiber, isNull);
      expect((Nutrients.zero + _idli.per100g).fiber, 1);
    });

    test('rejects impossible per-100 g values', () {
      const tooDense = Nutrients(kcal: 1200, protein: 0, carbs: 0, fat: 100);
      const tooHeavy = Nutrients(kcal: 500, protein: 60, carbs: 60, fat: 5);
      const oil = Nutrients(kcal: 900, protein: 0, carbs: 0, fat: 100);
      expect(tooDense.isPlausiblePer100g, isFalse);
      expect(tooHeavy.isPlausiblePer100g, isFalse);
      expect(oil.isPlausiblePer100g, isTrue);
    });

    test('round-trips through JSON', () {
      expect(Nutrients.fromJson(_idli.per100g.toJson()), _idli.per100g);
    });
  });

  group('cooking fat', () {
    test('normal keeps the recipe value', () {
      expect(
        calculate(_dal, 150, fat: FatLevel.normal).kcal,
        closeTo(165, 1e-9),
      );
    });

    test('none removes exactly the recipe fat', () {
      final n = calculate(_dal, 100, fat: FatLevel.none);
      expect(n.fat, closeTo(1, 1e-9));
      expect(n.kcal, closeTo(110 - 3 * 8.84, 1e-9));
    });

    test('levels always increase energy', () {
      for (final f in [_dal, _idli]) {
        final k = [
          for (final l in FatLevel.values) calculate(f, 150, fat: l).kcal,
        ];
        expect(k, orderedEquals([...k]..sort()));
        expect(k.toSet(), hasLength(4));
      }
    });

    test('baseline level never changes the database value', () {
      for (final f in _all) {
        expect(calculate(f, 120, fat: baselineFat(f)), calculate(f, 120));
      }
    });
  });

  group('portions', () {
    test('falls back to generic weights and says so', () {
      final p = Portion.resolve(1, PortionUnit.katori, const []);
      expect(p.grams, 150);
      expect(p.measured, isFalse);
    });

    test('a rough weight beats the generic one, not the food\'s own', () {
      final p = Portion.resolve(2, PortionUnit.bowl, const [], guess: 50);
      expect(p.grams, 100);
      expect(p.measured, isFalse);
      expect(
        Portion.resolve(2, PortionUnit.piece, _idli.servings, guess: 5).grams,
        80,
      );
    });

    test('a katori is worked out from the cup weight', () {
      const cup = [Serving(PortionUnit.cup, 245)];
      final p = Portion.resolve(1, PortionUnit.katori, cup);
      expect(p.grams, 155);
      expect(p.measured, isTrue);
    });

    test('flags large disagreement with a second estimate', () {
      final p = Portion.resolve(1, PortionUnit.katori, _dal.servings);
      expect(p.disagreesWith(180), isFalse);
      expect(p.disagreesWith(320), isTrue);
      expect(p.disagreesWith(null), isFalse);
    });

    test('reads unit names in several languages', () {
      expect(PortionUnit.parse('Katoris'), PortionUnit.katori);
      expect(PortionUnit.parse('कटोरी'), PortionUnit.katori);
      expect(PortionUnit.parse('ഗ്ലാസ്'), PortionUnit.glass);
      expect(PortionUnit.parse('glass'), PortionUnit.glass);
      expect(PortionUnit.parse('bucket'), isNull);
    });
  });

  group('matching', () {
    String? top(String q, [RankContext c = const RankContext()]) =>
        rank(q, _all, context: c).firstOrNull?.food.id;

    test('finds dishes by local script names', () {
      expect(top('ഇഡ്ഡലി'), 'recipe:idli');
      expect(top('सांभर'), 'recipe:sambar');
    });

    test('tolerates spelling variants and typos', () {
      expect(top('sambhar'), 'recipe:sambar');
      expect(top('daal'), 'recipe:dal_tadka');
      expect(top('idlli'), 'recipe:idli');
      expect(top('smabar'), 'recipe:sambar');
    });

    test('plain dal prefers the alias over dal makhani', () {
      final r = rank('dal', _all);
      expect(r.first.food.id, 'recipe:dal_tadka');
      expect(r.first.exact, isTrue);
      expect(r[1].food.id, 'recipe:dal_makhani');
      expect(r[1].exact, isFalse);
    });

    test('history lifts a food but never above an exact match', () {
      const c = RankContext(useCounts: {'recipe:dal_makhani': 500});
      expect(top('dal', c), 'recipe:dal_tadka');
      expect(top('dal m', c), 'recipe:dal_makhani');
    });

    test('returns nothing for unrelated text', () {
      expect(rank('xylophone', _all), isEmpty);
      expect(rank('  ', _all), isEmpty);
    });
  });

  group('text parser', () {
    test('splits the example from the design', () {
      expect(parseMealText('2 idli, sambar and coffee with sugar'), const [
        ParsedItem('idli', quantity: 2),
        ParsedItem('sambar'),
        ParsedItem('coffee with sugar'),
      ]);
    });

    test('reads units, fractions and filler', () {
      expect(parseMealText('I had 1 katori of dal + half a cup rice'), const [
        ParsedItem('dal', quantity: 1, unit: PortionUnit.katori),
        ParsedItem('rice', quantity: 0.5, unit: PortionUnit.cup),
      ]);
      expect(parseMealText('150g paneer; 1½ roti; 1/2 dosa'), const [
        ParsedItem('paneer', quantity: 150, unit: PortionUnit.gram),
        ParsedItem('roti', quantity: 1.5),
        ParsedItem('dosa', quantity: 0.5),
      ]);
    });

    test('reads Hindi and Malayalam', () {
      expect(parseMealText('दो रोटी और एक कटोरी दाल'), const [
        ParsedItem('रोटी', quantity: 2),
        ParsedItem('दाल', quantity: 1, unit: PortionUnit.katori),
      ]);
      expect(parseMealText('രണ്ട് ഇഡ്ഡലി, സാമ്പാർ'), const [
        ParsedItem('ഇഡ്ഡലി', quantity: 2),
        ParsedItem('സാമ്പാർ'),
      ]);
      expect(parseMealText('२ रोटी'), const [ParsedItem('रोटी', quantity: 2)]);
    });

    test('keeps names that contain unit or separator letters', () {
      expect(parseMealText('sandwich'), const [ParsedItem('sandwich')]);
      expect(parseMealText('cup cake'), const [
        ParsedItem('cake', quantity: 1, unit: PortionUnit.cup),
      ]);
      expect(parseMealText('  '), isEmpty);
      expect(parseMealText('roti and a glass of'), const [ParsedItem('roti')]);
      expect(parseMealText('1/0 dosa').single.quantity, isNull);
    });
  });

  group('goals', () {
    Goal goal(double kg, GoalPace pace, {BodySex sex = BodySex.female}) =>
        suggestGoal(
          sex: sex,
          weightKg: kg,
          heightCm: 160,
          age: 30,
          activity: ActivityLevel.sedentary,
          pace: pace,
        );

    test('uses Mifflin-St Jeor', () {
      expect(
        restingKcal(sex: BodySex.male, weightKg: 70, heightCm: 175, age: 30),
        closeTo(1648.75, 1e-9),
      );
    });

    test('never goes under the floor and says when it was raised', () {
      final g = goal(50, GoalPace.loseFaster);
      expect(g.kcal, 1200);
      expect(g.warnings, contains(GoalWarning.raisedToFloor));
      expect(goal(50, GoalPace.lose, sex: BodySex.male).kcal, 1500);
      expect(checkedGoal(kcal: 300).kcal, 1200);
    });

    test('warns about large deficits and underweight loss', () {
      expect(
        goal(95, GoalPace.loseFaster).warnings,
        contains(GoalWarning.largeDeficit),
      );
      expect(
        goal(42, GoalPace.loseSlowly).warnings,
        contains(GoalWarning.underweightLoss),
      );
      expect(goal(60, GoalPace.maintain).warnings, isEmpty);
    });

    test('macros add up to the energy target', () {
      final g = goal(70, GoalPace.maintain);
      expect(g.protein * 4 + g.carbs * 4 + g.fat * 9, closeTo(g.kcal, 15));
    });

    test('refuses to calculate for children', () {
      expect(
        () => suggestGoal(
          sex: BodySex.male,
          weightKg: 40,
          heightCm: 150,
          age: 13,
          activity: ActivityLevel.light,
          pace: GoalPace.lose,
        ),
        throwsArgumentError,
      );
    });
  });

  test('ranges widen with less certain portions', () {
    final widths = [
      for (final b in PortionBasis.values)
        kcalRange(500, b).high - kcalRange(500, b).low,
    ];
    expect(widths, orderedEquals([...widths]..sort()));
  });
}
