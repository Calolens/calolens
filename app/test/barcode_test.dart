import 'package:calolens/features/food/barcode.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  Map<String, Object?> product([Map<String, Object?> changes = const {}]) => {
    'product_name': 'Test biscuit',
    'brands': 'One, Two',
    'serving_quantity': '25',
    'nutriments': {
      'energy-kcal_100g': 480,
      'proteins_100g': 7,
      'carbohydrates_100g': '70',
      'fat_100g': 19,
      'sodium_100g': 0.3,
      ...changes,
    },
  };

  test('reads a product, with text numbers and sodium in grams', () {
    final p = parseProduct('8901234567890', product());
    expect(p.brand, 'One');
    expect(p.carbs, 70);
    expect(p.sodiumMg, closeTo(300, 1e-6));
    expect(p.servingGrams, 25);
  });

  test('uses kilojoules when calories are missing', () {
    final p = parseProduct(
      '8901234567890',
      product({'energy-kcal_100g': null, 'energy_100g': 2008}),
    );
    expect(p.kcal, closeTo(479.9, 0.1));
  });

  test('missing or impossible values are refused, keeping the name', () {
    for (final c in [
      {'fat_100g': null},
      {'energy-kcal_100g': 4800},
      {'proteins_100g': 90},
    ]) {
      expect(
        () => parseProduct('8901234567890', product(c)),
        throwsA(
          isA<LookupException>()
              .having((e) => e.problem, 'problem', LookupProblem.incomplete)
              .having((e) => e.name, 'name', 'Test biscuit'),
        ),
      );
    }
  });
}
