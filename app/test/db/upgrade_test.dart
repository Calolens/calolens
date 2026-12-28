import 'dart:convert';
import 'dart:io';

import 'package:calolens/core/db/database.dart';
import 'package:calolens/core/diary.dart';
import 'package:calolens/core/foods.dart';
import 'package:calolens/core/training.dart';
import 'package:calolens/features/backup/backup_file.dart';
import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:food_core/food_core.dart' show ownGoal;
import 'package:sqlite3/sqlite3.dart' as sqlite;
import 'package:training_core/training_core.dart';

import '../support.dart';

/// A diary as version 0.7.0 left it.
void _fillOld(sqlite.Database raw) {
  final sql = File('test/fixtures/schema_v1.sql').readAsLinesSync();
  for (final line in sql) {
    if (line.isNotEmpty && !line.startsWith('--')) raw.execute(line);
  }
  raw
    ..execute(
      "INSERT INTO meals (id, logged_at, day, slot, summary, updated_at) "
      "VALUES ('m1', 1766640000, '2025-12-25', 'lunch', 'Good', 1766640000)",
    )
    ..execute(
      'INSERT INTO meal_entries (kcal, protein, carbs, fat, id, meal_id, '
      'position, food_id, food_source, food_name, grams, quantity, unit, '
      "basis, origin) VALUES (120, 4, 24, 1, 'e1', 'm1', 0, 'recipe:idli', "
      "'recipe', 'Idli', 100, 2, 'piece', 'cooked', 'search')",
    )
    ..execute(
      'INSERT INTO goals (start_day, kcal, protein, carbs, fat, method, '
      "updated_at) VALUES ('2025-12-01', 1850, 95, 230, 60, 'mifflin', "
      '1766640000)',
    )
    ..execute(
      'INSERT INTO body_metrics (day, weight_kg, updated_at) '
      "VALUES ('2025-12-24', 70.5, 1766640000)",
    )
    ..execute(
      "INSERT INTO settings (key, value) VALUES ('goal_details', "
      '\'{"age":30,"pace":"lose"}\')',
    )
    ..execute('PRAGMA user_version = 1');
}

Future<void> _expectAllThere(AppDatabase db) async {
  final diary = DiaryRepository(db);
  final day = DateTime(2025, 12, 25);
  final meal = (await diary.day(day)).single;
  expect(meal.row.summary, 'Good');
  expect(meal.entries.single.foodName, 'Idli');
  expect(meal.total.kcal, 120);
  final goal = (await diary.watchGoal(day).first)!;
  expect((goal.kcal, goal.carbs, goal.trainingDays), (1850, 230, null));
  expect(
    (await diary.watchWeights(DateTime(2025)).first).single.weightKg,
    70.5,
  );
  final settings = await db.select(db.settings).get();
  expect(settings.single.value, contains('"pace":"lose"'));
}

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  test('the diary of 0.7.0 opens with everything in it', () async {
    final raw = sqlite.sqlite3.openInMemory();
    _fillOld(raw);
    final db = AppDatabase(NativeDatabase.opened(raw));
    addTearDown(db.close);
    await _expectAllThere(db);

    // The new parts work.
    final training = TrainingRepository(db);
    final id = await training.start(
      name: 'Push',
      day: DateTime(2025, 12, 26),
      exercises: const [PlannedExercise('bench_press', 3, 6, 10)],
    );
    expect((await training.watch(id).first)!.sets, hasLength(3));
    await DiaryRepository(db).saveMeasures(DateTime(2025, 12, 26), waist: 84);
    await DiaryRepository(db)
        .saveGoal(ownGoal(2000), method: 'manual', trainingDays: 3);
    expect(raw.select('PRAGMA user_version').single.values.single, 3);
  });

  test('an updated diary has the same tables as a new one', () async {
    List<String> schema(sqlite.Database d) => [
      for (final r in d.select(
        "SELECT name, sql FROM sqlite_master WHERE name NOT LIKE 'sqlite_%' "
        'ORDER BY name',
      ))
        // The added column comes last in one and further up in the other.
        if (r['name'] != 'goals' && r['name'] != 'custom_foods')
          '${r['name']}: ${r['sql']}',
    ];
    final old = sqlite.sqlite3.openInMemory();
    _fillOld(old);
    final fresh = sqlite.sqlite3.openInMemory();
    for (final raw in [old, fresh]) {
      final db = AppDatabase(NativeDatabase.opened(raw));
      addTearDown(db.close);
      await db.select(db.meals).get();
    }
    expect(schema(old), schema(fresh));
    Set<Object?> columns(sqlite.Database d) => {
      for (final t in ['goals', 'custom_foods'])
        for (final r in d.select('PRAGMA table_info($t)'))
          '$t ${r['name']} ${r['type']} ${r['notnull']}',
    };
    expect(columns(old), columns(fresh));
  });

  test('the diary of 0.8.0 keeps its own foods', () async {
    final raw = sqlite.sqlite3.openInMemory();
    final now = AppDatabase(
      NativeDatabase.opened(raw, closeUnderlyingOnClose: false),
    );
    await now.select(now.meals).get();
    await now.close();
    raw
      ..execute('ALTER TABLE custom_foods DROP COLUMN kind')
      ..execute('DROP TABLE food_pictures')
      ..execute(
        'INSERT INTO custom_foods (kcal, protein, carbs, fat, id, source, '
        "name, updated_at) VALUES (250, 9, 40, 6, 'user:1', 'user', "
        "'Amma''s dosa', 1766640000)",
      )
      ..execute('PRAGMA user_version = 2');
    final db = AppDatabase(NativeDatabase.opened(raw)), pack = fixturePack();
    addTearDown(db.close);
    addTearDown(pack.close);
    final foods = FoodRepository(db, pack);
    expect((await foods.byId('user:1'))!.name, "Amma's dosa");
    expect((await foods.search('amma')).first.food.id, 'user:1');
    await foods.setPicture('user:1', picture: 'dosa');
    expect((await foods.watchPictures().first)['user:1']!.picture, 'dosa');
  });

  test('an encrypted diary is updated in its file and stays locked', () async {
    final dir = Directory.systemTemp.createTempSync('upgrade');
    addTearDown(() => dir.deleteSync(recursive: true));
    final file = File('${dir.path}/diary.sqlite');
    final key = 'ab' * 32;
    // As the app writes it.
    final first = AppDatabase.encrypted(file, key);
    await first.select(first.meals).get();
    await first.close();
    final raw = sqlite.sqlite3.open(file.path)..execute('PRAGMA key = "$key"');
    for (final r in raw.select(
      "SELECT name FROM sqlite_master WHERE type = 'table' "
      "AND name NOT LIKE 'sqlite_%'",
    )) {
      raw.execute('DROP TABLE "${r['name']}"');
    }
    _fillOld(raw);
    raw.close();

    for (var i = 0; i < 2; i++) {
      final db = AppDatabase.encrypted(file, key);
      await _expectAllThere(db);
      await db.close();
    }
    expect(latin1.decode(file.readAsBytesSync()), isNot(contains('Idli')));
  });

  test('a backup of 0.7.0 restores, and has no training in it', () async {
    final other = memoryDb();
    addTearDown(other.close);
    final file = File('${testFolder().path}/old');
    await writeBackup(
      file,
      passphrase: 'correct horse battery',
      json: jsonEncode({
        'schema': 1,
        'created': '2025-12-26T10:00:00.000Z',
        for (final k in ['meals', 'entries', 'foods', 'weights', 'favourites'])
          k: <Object?>[],
        'settings': <Object?>[],
        'goals': [
          {
            'startDay': '2025-12-01',
            'kcal': 1850.0,
            'protein': 95.0,
            'carbs': 230.0,
            'fat': 60.0,
            'method': 'mifflin',
            'updatedAt': 1766640000000,
          },
        ],
      }),
    );
    await restoreInto(other, file, passphrase: 'correct horse battery');
    final goal = await DiaryRepository(other)
        .watchGoal(DateTime(2025, 12, 24))
        .first;
    expect((goal!.kcal, goal.trainingDays), (1850, null));
    expect(await other.select(other.workouts).get(), isEmpty);
  });

  test('foods can still be read after the update', () async {
    final raw = sqlite.sqlite3.openInMemory();
    _fillOld(raw);
    final db = AppDatabase(NativeDatabase.opened(raw)), pack = fixturePack();
    addTearDown(db.close);
    addTearDown(pack.close);
    expect(await FoodRepository(db, pack).recent(), hasLength(1));
  });
}
