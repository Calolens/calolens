import 'dart:math' as math;

import 'package:food_core/food_core.dart';
import 'package:test/test.dart';

const _tall = 20.0;

PrintedText _at(String t, double x, double y, {double score = 0.99}) {
  final width = t.length * 10.0;
  return PrintedText(
    t,
    x: x + width / 2,
    y: y,
    width: width,
    height: _tall,
    score: score,
    at: [for (var i = 0; i < t.length; i++) (i + 0.5) / t.length],
  );
}

/// A table with the names at the left, and its columns at 350, 500 and 650.
List<PrintedText> _table(
  List<List<String>> rows, {
  double score = 0.99,
  double drop = 0,
}) => [
  for (final (i, row) in rows.indexed)
    for (final (c, t) in row.indexed)
      if (t.isNotEmpty)
        _at(
          t,
          c == 0 ? 20 : 200 + 150.0 * c,
          40 + i * 36 + (c == 0 ? 0 : drop),
          score: score,
        ),
];

List<PrintedText> _turned(List<PrintedText> all, double by) => [
  for (final t in all) t.turned(-by),
];

const _plain = [
  ['Nutritional Information', 'Per 100 g'],
  ['Energy (kcal)', '539'],
  ['Protein (g)', '6.8'],
  ['Carbohydrate (g)', '53.7'],
  ['of which sugars (g)', '2.1'],
  ['Total Fat (g)', '33.0'],
  ['Saturated Fat (g)', '14.0'],
  ['Trans Fat (g)', '0.1'],
  ['Sodium (mg)', '820'],
];

Matcher _reads(Map<LabelField, double> wanted) => isA<LabelReading>().having(
  (r) => {for (final f in wanted.keys) f: r[f]},
  'values',
  {for (final e in wanted.entries) e.key: closeTo(e.value, 0.051)},
);

const _values = {
  LabelField.kcal: 539.0,
  LabelField.protein: 6.8,
  LabelField.carbs: 53.7,
  LabelField.sugar: 2.1,
  LabelField.fat: 33.0,
  LabelField.satFat: 14.0,
  LabelField.sodium: 820.0,
};

void main() {
  group('a printed table', () {
    test('is read with all its rows', () {
      final r = LabelReading.of(_table(_plain));
      expect(r, _reads(_values));
      expect(r.doubts, isEmpty);
      expect(r.isClear, isTrue);
      expect(r.liquid, isFalse);
    });

    test('is read when it is slanted or lies on its side', () {
      for (final by in [0.12, -0.12, math.pi / 2, -math.pi / 2, math.pi]) {
        expect(
          LabelReading.of(_turned(_table(_plain), by)),
          _reads(_values),
          reason: 'turned by $by',
        );
      }
    });

    test('is read when the numbers stand a little lower than the names', () {
      expect(LabelReading.of(_table(_plain, drop: 9)), _reads(_values));
    });

    test('takes the column for 100 g, not the serving or the share', () {
      final r = LabelReading.of(
        _table(const [
          ['Nutrition Facts', 'Per 100 g', 'Per serve 30 g', '%RDA'],
          ['Energy (kcal)', '500', '150', '8%'],
          ['Protein (g)', '10.0', '3.0', '6%'],
          ['Carbohydrate (g)', '60.0', '18.0', '6%'],
          ['Total Fat (g)', '24.4', '7.3', '11%'],
          ['Sodium (mg)', '600', '180', '9%'],
        ]),
      );
      expect(
        r,
        _reads({
          LabelField.kcal: 500,
          LabelField.protein: 10,
          LabelField.carbs: 60,
          LabelField.fat: 24.4,
          LabelField.sodium: 600,
        }),
      );
      expect(r.servingGrams, 30);
      expect(r.doubts, isEmpty);
    });

    test('turns the numbers of one serving into those of 100 g', () {
      final r = LabelReading.of(
        _table(const [
          ['Nutrition Facts'],
          ['Serving size 50 g'],
          ['Amount per serving'],
          ['Calories', '250'],
          ['Total Fat', '12.2g'],
          ['Total Carbohydrate', '30g'],
          ['Protein', '5g'],
        ]),
      );
      expect(
        r,
        _reads({
          LabelField.kcal: 500,
          LabelField.fat: 24.4,
          LabelField.carbs: 60,
          LabelField.protein: 10,
        }),
      );
      expect(r.servingGrams, 50);
      expect(r.perServing, isFalse);
    });

    test('says so when the weight of the serving is not printed', () {
      final r = LabelReading.of(
        _table(const [
          ['Nutrition Facts'],
          ['Amount per serving'],
          ['Calories', '250'],
          ['Total Fat', '12.2g'],
          ['Total Carbohydrate', '30g'],
          ['Protein', '5g'],
        ]),
      );
      expect(r[LabelField.kcal], 250);
      expect(r.perServing, isTrue);
      expect(r.isClear, isFalse);
    });

    test('reads salt in mg and sodium in g from their names', () {
      double? sodium(String name, String value) => LabelReading.of(
        _table([
          ['Nutrition', 'Per 100 g'],
          ['Energy (kcal)', '200'],
          ['Protein (g)', '8'],
          ['Carbohydrate (g)', '30'],
          ['Fat (g)', '5'],
          [name, value],
        ]),
      )[LabelField.sodium];
      expect(sodium('Salt (mg)', '500'), closeTo(200, 1));
      expect(sodium('Salt (g)', '0.5'), closeTo(200, 1));
      expect(sodium('Sodium, g', '0.4'), closeTo(400, 1));
      expect(sodium('Sodium (mg)', '400'), closeTo(400, 1));
    });

    test('turns kilojoules into kilocalories and salt into sodium', () {
      final r = LabelReading.of(
        _table(const [
          ['Nutrition', 'Per 100 g'],
          ['Energy', '2092 kJ'],
          ['Protein', '10 g'],
          ['Carbohydrate', '60 g'],
          ['Fat', '24.4 g'],
          ['Salt', '1.5 g'],
        ]),
      );
      expect(r[LabelField.kcal], closeTo(500, 1));
      expect(r[LabelField.sodium], closeTo(600, 15));
    });

    test('for 100 ml is a drink', () {
      final r = LabelReading.of(
        _table(const [
          ['Nutrition', 'Per 100 ml'],
          ['Energy (kcal)', '44'],
          ['Protein (g)', '0'],
          ['Carbohydrate (g)', '11'],
          ['Total Fat (g)', '0'],
        ]),
      );
      expect(r.liquid, isTrue);
      expect(r[LabelField.carbs], 11);
      expect(r[LabelField.protein], 0);
    });

    test('takes "less than" as the number after it', () {
      final r = LabelReading.of(
        _table(const [
          ['Nutrition', 'Per 100 g'],
          ['Energy (kcal)', '400'],
          ['Protein', '<1 g'],
          ['Carbohydrate', '98 g'],
          ['Total Fat', '0.5 g'],
        ]),
      );
      expect(r[LabelField.protein], lessThanOrEqualTo(1));
      expect(r[LabelField.carbs], 98);
    });

    test('that has too little to see is not clear', () {
      expect(LabelReading.of(const []).isEmpty, isTrue);
      expect(
        LabelReading.of(
          _table(const [
            ['Best before 6 months'],
            ['Net weight', '200 g'],
            ['MRP', '50'],
          ]),
        ).isTable,
        isFalse,
      );
    });
  });

  group('a doubt', () {
    LabelReading changed(String name, String value) => LabelReading.of(
      _table([
        for (final r in _plain) r.first == name ? [name, value] : r,
      ]),
    );

    test('marks numbers that do not make the calories', () {
      expect(changed('Protein (g)', '68').doubts, isNotEmpty);
      expect(changed('Energy (kcal)', '239').doubts, contains(LabelField.kcal));
    });

    test('marks more sugar than carbs, and more saturated fat than fat', () {
      expect(
        changed('of which sugars (g)', '71').doubts,
        contains(LabelField.sugar),
      );
      expect(
        changed('Saturated Fat (g)', '44').doubts,
        contains(LabelField.satFat),
      );
    });

    test('marks what was hard to read', () {
      expect(LabelReading.of(_table(_plain, score: 0.4)).doubts, isNotEmpty);
    });
  });

  group('several pictures', () {
    LabelReading of(Map<LabelField, double> v) =>
        LabelReading({for (final e in v.entries) e.key: LabelValue(e.value)});

    test('agree on what most of them saw', () {
      final r = LabelReading.together([
        of(_values),
        of({..._values, LabelField.protein: 6.89}),
        of(_values),
      ]);
      expect(r[LabelField.protein], 6.8);
      expect(r.values[LabelField.fat]!.doubtful, isFalse);
    });

    test('fill in what one of them missed', () {
      final r = LabelReading.together([
        of({..._values}..remove(LabelField.carbs)),
        of(_values),
        of(_values),
      ]);
      expect(r[LabelField.carbs], 53.7);
      expect(LabelReading.together(const []).isEmpty, isTrue);
    });
  });

  group('numbers copied by a provider', () {
    test('are turned into those of 100 g, and checked', () {
      final r = LabelReading.copied(
        const {
          LabelField.kcal: 250,
          LabelField.protein: 5,
          LabelField.carbs: 30,
          LabelField.fat: 12.2,
          LabelField.sugar: null,
        },
        grams: 50,
        servingGrams: 50,
      );
      expect(r[LabelField.kcal], 500);
      expect(r[LabelField.sugar], isNull);
      expect(r.doubts, isEmpty);
      final wrong = LabelReading.copied(const {
        LabelField.kcal: 250,
        LabelField.protein: 5,
        LabelField.carbs: 90,
        LabelField.fat: 12.2,
      });
      expect(wrong.doubts, isNotEmpty);
    });

    test('are marked where the phone read something else', () {
      final phone = LabelReading({
        for (final e in _values.entries) e.key: LabelValue(e.value),
        LabelField.fat: const LabelValue(38),
      });
      final r = LabelReading.copied(_values).against(phone);
      expect(r[LabelField.fat], 33);
      expect(r.doubts, contains(LabelField.fat));
      expect(r.doubts, isNot(contains(LabelField.sodium)));
    });
  });

  group('the front of a packet', () {
    PrintedText big(String t, double y, double height) => PrintedText(
      t,
      x: 200,
      y: y,
      width: t.length * height * 0.6,
      height: height,
    );

    test('gives its largest words as the name', () {
      expect(
        suggestName([
          big('100% VEGETARIAN', 20, 14),
          big('MASALA', 120, 60),
          big('OATS', 190, 62),
          big('NET WT. 500 g', 300, 40),
        ]),
        'Masala Oats',
      );
    });

    test('gives no name when there is only small print', () {
      expect(suggestName(const []), isNull);
      expect(suggestName([big('500 g', 20, 60)]), isNull);
    });
  });

  group('the table while it is read', () {
    final all = _table(_plain);
    PrintedText unread(PrintedText t) => PrintedText(
      '',
      x: t.x,
      y: t.y,
      width: t.width,
      height: t.height,
      angle: t.angle,
    );
    SeenTable? after(int n, [List<PrintedText>? text]) {
      final t = text ?? all;
      return seenTable(t.take(n).toList(), t.skip(n).map(unread).toList());
    }

    test('is not there before two of its rows', () {
      expect(after(4), isNull, reason: 'the title and energy');
      expect(after(5)!.rows.map((t) => t.text), contains('Protein (g)'));
    });

    test('lights only rows that were read, one after the other', () {
      var last = 0;
      for (var n = 5; n <= all.length; n++) {
        final rows = after(n)!.rows;
        expect(all.take(n), containsAll(rows));
        expect(rows.length, greaterThanOrEqualTo(last));
        last = rows.length;
      }
      expect(last, all.length - 2, reason: 'all but the title');
    });

    test('has its whole frame from the start', () {
      final (first, whole) = (after(5)!.frame, after(all.length)!.frame);
      expect(first.y, closeTo(whole.y, 1));
      expect(first.height, closeTo(whole.height, 1));
      expect(first.width, closeTo(whole.width, 1));
    });

    test('leans with the packet', () {
      final f = after(all.length, _turned(all, 0.3))!.frame;
      expect(f.angle, closeTo(0.3, 0.001));
      expect(f.width, closeTo(after(all.length)!.frame.width, 1));
    });

    test('leaves out the ingredients and a word far away', () {
      final more = [
        ...all,
        _at('Contains added sugar', 20, 900),
        _at('Batch 1234', 20, 460),
        _at('1800 103 1947', 800, 112),
        _at('18001031947', 800, 148),
        _at('INGREDIENTS: Potato, edible vegetable oil, sugar, salt', 20, 500),
      ];
      final seen = seenTable(more)!;
      expect(seen.rows, hasLength(all.length - 2));
      expect(seen.frame.height, closeTo(after(all.length)!.frame.height, 1));
    });

    test('is nothing on a front, or in praise', () {
      expect(
        seenTable([_at('High Protein', 20, 40), _at('60 g', 20, 90)]),
        isNull,
      );
      expect(
        seenTable([
          _at('Energy for your day', 20, 40),
          _at('and protein for you', 20, 70),
        ]),
        isNull,
      );
    });
  });
}
