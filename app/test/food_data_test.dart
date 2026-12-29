import 'dart:io';
import 'dart:typed_data';

import 'package:calolens/core/db/database.dart';
import 'package:calolens/core/diary.dart';
import 'package:calolens/core/food_sources.dart';
import 'package:calolens/core/foods.dart';
import 'package:calolens/features/onboarding/pages/how_pages.dart'
    show spoonOfOil;
import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:flutter_test/flutter_test.dart';
import 'package:food_core/food_core.dart';

import 'support.dart';

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  late AppDatabase db;
  late PackDatabase pack;
  late FoodRepository foods;

  setUp(() {
    db = memoryDb();
    pack = PackDatabase.open(File('assets/food/core.sqlite'));
    foods = FoodRepository(db, pack);
  });
  tearDown(() async {
    await db.close();
    await pack.close();
  });

  FoodRepository from(FoodSources s) => FoodRepository(db, pack, sources: s);

  Future<Food> change(String id, Nutrients n, {String? name}) async {
    final f = (await foods.byId(id))!;
    return foods.saveCustom(
      id: id,
      source: f.source,
      name: name ?? f.name,
      per100g: n,
      servings: f.servings,
      kind: f.kind,
    );
  }

  const thin = Nutrients(kcal: 60, protein: 4, carbs: 8, fat: 1.5);

  Future<Food> first(String q, [FoodRepository? r]) async =>
      (await (r ?? foods).search(q)).first.food;

  group('sources', () {
    test('are read as they were written, and new ones find their place', () {
      final s = const FoodSources()
          .moved(FoodSource.usda, 0)
          .turned(FoodSource.uk, on: false);
      expect('$s', 'usda,recipe,-uk,off');
      expect(FoodSources.parse('$s'), s);
      expect(FoodSources.parse(null), const FoodSources());
      expect('${FoodSources.parse('usda,-recipe')}', 'usda,uk,-recipe,off');
      expect('${FoodSources.parse('nonsense,,uk,uk')}', 'recipe,uk,usda,off');
    });

    test('one food of a pair is shown, by the order', () async {
      expect((await first('paneer')).id, startsWith('uk:'));
      final american = from(const FoodSources().moved(FoodSource.usda, 0));
      expect((await first('paneer', american)).id, startsWith('usda:'));
      for (final r in [foods, american]) {
        final all = await r.search('paneer');
        expect(
          all.where((m) => m.food.same == all.first.food.same),
          hasLength(1),
        );
      }
      // A dish of ours has the same name as one of the USDA.
      final dosa = await foods.search('idli');
      expect(dosa.where((m) => m.food.name == 'Idli'), hasLength(1));
      expect(dosa.first.food.source, FoodSource.recipe);
    });

    test('that are off are not searched, but their foods still open', () async {
      final few = from(
        const FoodSources()
            .turned(FoodSource.uk, on: false)
            .turned(FoodSource.recipe, on: false),
      );
      final found = await few.search('milk', limit: 100);
      expect({for (final m in found) m.food.source}, {FoodSource.usda});
      expect((await first('paneer', few)).source, FoodSource.usda);
      expect(await few.dishes(), isEmpty);
      expect((await few.byId('recipe:idli'))!.name, 'Idli');
      expect((await few.everything()).foods.map((f) => f.source).toSet(), {
        FoodSource.usda,
      });
    });

    test('are counted', () async {
      final n = await foods.counts();
      expect(n[FoodSource.usda], greaterThan(13000));
      expect(n[FoodSource.uk], greaterThan(2500));
      expect(n[FoodSource.recipe], 76);
      expect(n[FoodSource.user], 0);
    });
  });

  group('a changed food', () {
    test('is used everywhere under its old names', () async {
      await change('recipe:dal_tadka', thin, name: 'Dal at home');
      final dal = (await foods.byId('recipe:dal_tadka'))!;
      expect((dal.name, dal.edited), ('Dal at home', true));
      for (final q in ['dal', 'dal tadka', 'dal at home']) {
        final all = await foods.search(q);
        expect(all.first.food.id, 'recipe:dal_tadka', reason: q);
        expect(all.first.food.per100g.kcal, 60);
        expect(all.where((m) => m.food.id == 'recipe:dal_tadka'), hasLength(1));
      }
      expect(
        (await foods.dishes()).where((f) => f.id == dal.id).single.name,
        'Dal at home',
      );
      expect((await foods.everything()).foods.where((f) => f.edited), [
        isA<Food>().having((f) => f.id, 'id', 'recipe:dal_tadka'),
      ]);
      // It is not a food of the user's own.
      expect(await foods.ownFoods(), isEmpty);
    });

    test('wins over the same food of another source', () async {
      final usda = (await foods.search('paneer')).first.food.same!;
      await change(usda, thin);
      final shown = await first('paneer');
      expect((shown.id, shown.edited), (usda, true));
    });

    test('goes back to the original', () async {
      await change('recipe:idli', thin);
      await foods.restoreOriginal('recipe:idli');
      final idli = (await foods.byId('recipe:idli'))!;
      expect(idli.edited, isFalse);
      expect(idli.per100g.kcal, isNot(60));
    });

    test('that was saved without a change is not one', () async {
      final f = (await foods.byId('recipe:idli'))!;
      await change('recipe:idli', f.per100g);
      expect(await foods.changes('recipe:idli'), isNull);
    });
  });

  group('a hidden food', () {
    test('is gone from the search and the lists, and comes back', () async {
      await foods.archive('recipe:idli');
      expect(
        (await foods.search('idli')).map((m) => m.food.id),
        isNot(contains('recipe:idli')),
      );
      expect(
        (await foods.dishes()).map((f) => f.id),
        isNot(contains('recipe:idli')),
      );
      final all = await foods.everything();
      expect(all.hidden.single.id, 'recipe:idli');
      expect(all.hidden.single.edited, isFalse);
      // A logged meal still knows it.
      expect((await foods.byId('recipe:idli'))!.name, 'Idli');
      await foods.unhide('recipe:idli');
      expect((await first('idli')).id, 'recipe:idli');
      expect(await foods.changes('recipe:idli'), isNull);
    });

    test('keeps the changes it had', () async {
      await change('recipe:idli', thin);
      await foods.archive('recipe:idli');
      await foods.unhide('recipe:idli');
      expect((await foods.byId('recipe:idli'))!.per100g.kcal, 60);
    });

    test('of a pair lets the other one through', () async {
      final uk = await first('paneer');
      await foods.archive(uk.id);
      expect((await first('paneer')).source, FoodSource.usda);
    });
  });

  group('old meals', () {
    Future<Meal> log(String id, {String? fat}) async {
      final f = (await foods.byId('recipe:dal_tadka'))!;
      final n = calculate(
        f,
        200,
        fat: FatLevel.values.where((v) => v.name == fat).firstOrNull,
      );
      final now = DateTime(2026, 12, 20, 13);
      final meal = Meal(
        MealRow(
          id: id,
          loggedAt: now,
          day: dayKey(now),
          slot: 'lunch',
          summary: 'About 200 kcal',
          updatedAt: now,
        ),
        [
          MealEntryRow(
            id: 'e$id',
            mealId: id,
            position: 0,
            foodId: f.id,
            foodSource: 'recipe',
            foodName: f.name,
            grams: 200,
            quantity: 200,
            unit: 'gram',
            fatLevel: fat,
            origin: 'search',
            basis: 'weighed',
            kcal: n.kcal,
            protein: n.protein,
            carbs: n.carbs,
            fat: n.fat,
            fiber: n.fiber,
            sugar: n.sugar,
            satFat: n.satFat,
            sodiumMg: n.sodiumMg,
          ),
        ],
      );
      await DiaryRepository(db).save(meal);
      return meal;
    }

    test(
      'change only when asked, from their grams and oil, with undo',
      () async {
        final before = [await log('a'), await log('b', fat: 'none')];
        final f = (await foods.byId('recipe:dal_tadka'))!;
        expect(await foods.outdatedMeals(f), 0);
        final mine = await change(
          f.id,
          const Nutrients(kcal: 200, protein: 8, carbs: 20, fat: 9),
        );
        expect(await foods.outdatedMeals(mine), 2);
        final diary = DiaryRepository(db);
        expect((await diary.meal('a'))!.total.kcal, before[0].total.kcal);

        final old = await foods.updateMeals(mine);
        final a = (await diary.meal('a'))!, b = (await diary.meal('b'))!;
        expect(a.total.kcal, closeTo(400, 0.01));
        expect(b.total.kcal, lessThan(400));
        expect((a.row.summary, b.row.summary), (null, null));
        expect(await foods.outdatedMeals(mine), 0);

        await foods.putMealsBack(old);
        final again = (await diary.meal('a'))!;
        expect(again.total.kcal, before[0].total.kcal);
        expect(again.row.summary, 'About 200 kcal');
      },
    );
  });

  test('all words of the search have to be in the name', () async {
    final ids = await foods.named('paneer butter');
    expect(ids, contains('recipe:paneer_butter_masala'));
    expect(ids.length, lessThan(20));
    expect(await foods.named('"* OR'), isA<Set<String>>());
    expect(await foods.named('  '), isEmpty);
  });

  test('the dishes on the seesaw weigh as much as a spoon of oil', () async {
    // 14 g of oil, as the start pages say.
    final oil = (await foods.byId('usda:2710180'))!.per100g.kcal * 0.14;
    for (final (id, count) in spoonOfOil) {
      final f = (await foods.byId(id))!;
      expect(
        f.per100g.kcal * f.defaultPortion.grams * count / 100,
        closeTo(oil, oil * 0.05),
        reason: f.name,
      );
    }
  });

  test('the whole list is there, once each', () async {
    final all = (await foods.everything()).foods;
    expect(all.length, greaterThan(15000));
    expect({for (final f in all) f.id}, hasLength(all.length));
  });

  test('a backup brings back changes, hidden foods and pictures', () async {
    await change('recipe:idli', thin);
    await foods.archive('recipe:dosa');
    final photo = Uint8List.fromList(List.generate(300, (i) => i % 256));
    await foods.setPicture('recipe:idli', photo: photo);
    await foods.setPicture('recipe:rasam', picture: 'rasam');
    await foods.setPicture('recipe:sambar');
    final file = await backupOf(db, passphrase: 'correct horse battery');

    final other = memoryDb();
    addTearDown(other.close);
    await restoreInto(other, file, passphrase: 'correct horse battery');
    final there = FoodRepository(other, pack);
    expect((await there.byId('recipe:idli'))!.per100g.kcal, 60);
    expect((await there.everything()).hidden.single.id, 'recipe:dosa');
    expect(await there.ownPhoto('recipe:idli'), photo);
    final chosen = await there.watchPictures().first;
    expect(chosen['recipe:rasam']!.picture, 'rasam');
    expect(
      (chosen['recipe:sambar']!.own, chosen['recipe:sambar']!.picture),
      (false, null),
    );
  });
}
