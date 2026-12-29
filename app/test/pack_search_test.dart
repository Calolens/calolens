import 'dart:io';

import 'package:calolens/core/db/database.dart';
import 'package:calolens/core/foods.dart';
import 'package:flutter_test/flutter_test.dart';

import 'support.dart';

/// Everyday searches against the food database that ships with the app.
const _first = {
  'roti': 'Roti (chapati)',
  'rice': 'Rice, white, long grain, boiled in unsalted water',
  'chawal': 'Rice, white, long grain, boiled in unsalted water',
  'ചോറ്': 'Rice, white, long grain, boiled in unsalted water',
  'milk': 'Milk, whole, pasteurised, average',
  'दूध': 'Milk, whole, pasteurised, average',
  'egg': 'Eggs, chicken, whole, boiled',
  'dahi': 'Yogurt, whole milk, plain',
  'curd': 'Yogurt, whole milk, plain',
  'ghee': 'Ghee, butter',
  'butter': 'Butter, salted',
  'banana': 'Bananas, flesh only',
  'bread': 'Bread, white, average',
  'paneer': 'Cheese, Paneer',
  'sugar': 'Sugar, white',
  'pizza':
      'Pizza, cheese, from restaurant or fast food, NS as to type of crust',
  'almonds': 'Almonds, whole kernels',
  'chicken curry': 'Chicken curry',
  'dal': 'Dal tadka',
  'omelette': 'Masala omelette',
  'tea': 'Milk tea with sugar',
  'chai': 'Milk tea with sugar',
  'biryani': 'Chicken biryani',
  'puttu': 'Puttu',
  'eggs': 'Eggs, chicken, whole, boiled',
  'boiled eggs': 'Eggs, chicken, whole, boiled',
  'boiled egg': 'Eggs, chicken, whole, boiled',
  'apple': 'Apples, eating, raw, flesh and skin',
  'apples': 'Apples, eating, raw, flesh and skin',
  'bananas': 'Bananas, flesh only',
  'chapatis': 'Roti (chapati)',
  'idlis': 'Idli',
  'dosas': 'Plain dosa',
  'oranges': 'Oranges, flesh only',
  'cashews': 'Cashew nuts, kernel only, plain',
};

void main() {
  test('everyday searches find the plain food first', () async {
    final db = memoryDb();
    final pack = PackDatabase.open(File('assets/food/core.sqlite'));
    addTearDown(db.close);
    addTearDown(pack.close);
    final foods = FoodRepository(db, pack);
    final found = {
      for (final q in _first.keys)
        q: (await foods.search(q, limit: 1)).firstOrNull?.food.name,
    };
    expect(found, _first);
  });

  test('a banana is one piece, not one slice', () async {
    final db = memoryDb();
    final pack = PackDatabase.open(File('assets/food/core.sqlite'));
    addTearDown(db.close);
    addTearDown(pack.close);
    final m = await FoodRepository(db, pack).search('banana', limit: 1);
    expect(m.single.food.defaultPortion.grams, inInclusiveRange(90, 150));
  });
}
