import 'dart:io';

import 'package:calolens/core/db/database.dart';
import 'package:calolens/core/foods.dart';
import 'package:flutter_test/flutter_test.dart';

import 'support.dart';

/// Everyday searches against the food database that ships with the app.
const _first = {
  'roti': 'Roti (chapati)',
  'rice': 'Rice, white, cooked, no added fat',
  'chawal': 'Rice, white, cooked, no added fat',
  'ചോറ്': 'Rice, white, cooked, no added fat',
  'milk': 'Milk, whole',
  'दूध': 'Milk, whole',
  'egg': 'Egg, whole, boiled or poached',
  'dahi': 'Yogurt, whole milk, plain',
  'curd': 'Yogurt, whole milk, plain',
  'ghee': 'Ghee, clarified butter',
  'butter': 'Butter, NFS',
  'banana': 'Banana, raw',
  'bread': 'Bread, white',
  'paneer': 'Cheese, paneer',
  'sugar': 'Sugar, NFS',
  'pizza':
      'Pizza, cheese, from restaurant or fast food, NS as to type of crust',
  'almonds': 'Almonds, NFS',
  'chicken curry': 'Chicken curry',
  'dal': 'Dal tadka',
  'omelette': 'Masala omelette',
  'tea': 'Milk tea with sugar',
  'chai': 'Milk tea with sugar',
  'biryani': 'Chicken biryani',
  'puttu': 'Puttu',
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
