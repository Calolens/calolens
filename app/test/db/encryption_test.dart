import 'dart:io';

import 'package:calolens/core/db/database.dart';
import 'package:drift/drift.dart' hide isNull, isNotNull;
import 'package:flutter_test/flutter_test.dart';

void main() {
  late Directory dir;
  late File file;
  final key = 'ab' * 32;

  setUp(() {
    dir = Directory.systemTemp.createTempSync('calolens');
    file = File('${dir.path}/diary.db');
  });
  tearDown(() => dir.deleteSync(recursive: true));

  Future<void> writeSecret() async {
    final db = AppDatabase.encrypted(file, key);
    await db
        .into(db.settings)
        .insert(SettingsCompanion.insert(key: 'k', value: 'SECRET-MEAL'));
    await db.customStatement('PRAGMA wal_checkpoint(TRUNCATE)');
    await db.close();
  }

  test('the file on disk is encrypted and opens again with its key', () async {
    await writeSecret();
    final bytes = String.fromCharCodes(file.readAsBytesSync());
    expect(bytes, isNot(contains('SQLite format 3')));
    expect(bytes, isNot(contains('SECRET-MEAL')));

    final db = AppDatabase.encrypted(file, key);
    addTearDown(db.close);
    final row = await db.select(db.settings).getSingle();
    expect(row.value, 'SECRET-MEAL');
  });

  test('a wrong key is refused and leaves the diary intact', () async {
    await writeSecret();
    final before = file.readAsBytesSync();
    final wrong = AppDatabase.encrypted(file, 'cd' * 32);
    await expectLater(
      wrong.select(wrong.settings).get(),
      throwsA(predicate((e) => e.toString().contains('could not be unlocked'))),
    );
    expect(file.readAsBytesSync(), before);
  });

  test('refuses malformed keys', () {
    expect(() => AppDatabase.encrypted(file, "'; --"), throwsArgumentError);
  });

  test('deleting a meal deletes its entries', () async {
    final db = AppDatabase.encrypted(file, key);
    addTearDown(db.close);
    final now = DateTime(2026, 12, 25);
    await db
        .into(db.meals)
        .insert(
          MealsCompanion.insert(
            id: 'm',
            loggedAt: now,
            day: '2026-12-25',
            slot: 'lunch',
            updatedAt: now,
          ),
        );
    await db
        .into(db.mealEntries)
        .insert(
          MealEntriesCompanion.insert(
            id: 'e',
            mealId: 'm',
            position: 0,
            foodId: 'recipe:idli',
            foodSource: 'recipe',
            foodName: 'Idli',
            grams: 80,
            quantity: 2,
            unit: 'piece',
            origin: 'search',
            basis: 'householdMeasure',
            kcal: 104,
            protein: 3,
            carbs: 21,
            fat: 1,
          ),
        );
    await db.delete(db.meals).go();
    expect(await db.select(db.mealEntries).get(), isEmpty);
  });
}
