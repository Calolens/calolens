import 'package:ai_core/ai_core.dart';

import 'dart:io';

import 'package:calolens/core/engine.dart';
import 'package:calolens/core/bootstrap.dart';
import 'package:calolens/core/db/database.dart';
import 'package:calolens/core/diary.dart';
import 'package:calolens/core/foods.dart';
import 'package:calolens/core/secrets.dart';
import 'package:calolens/core/settings.dart';
import 'package:calolens/core/text.dart';
import 'package:calolens/features/log/draft.dart';
import 'package:drift/drift.dart' show Value;
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:food_core/food_core.dart';
import 'package:path/path.dart' as p;
import 'package:sqlite3/sqlite3.dart' show sqlite3;

import 'support.dart';

Meal meal(
  String id,
  DateTime at,
  List<(String, double)> foods, {
  String slot = 'lunch',
  double grams = 100,
}) => Meal(
  MealRow(id: id, loggedAt: at, day: dayKey(at), slot: slot, updatedAt: at),
  [
    for (final (i, f) in foods.indexed)
      MealEntryRow(
        id: '$id-$i',
        mealId: id,
        position: i,
        foodId: f.$1,
        foodSource: 'recipe',
        foodName: f.$1,
        grams: grams,
        quantity: 1,
        unit: 'katori',
        origin: 'search',
        basis: 'householdMeasure',
        kcal: f.$2,
        protein: 1,
        carbs: 1,
        fat: 1,
      ),
  ],
);

void main() {
  late AppDatabase db;
  late PackDatabase pack;
  late FoodRepository foods;
  late DiaryRepository diary;

  setUp(() {
    db = memoryDb();
    pack = fixturePack();
    foods = FoodRepository(db, pack);
    diary = DiaryRepository(db);
  });
  tearDown(() async {
    await db.close();
    await pack.close();
  });

  Future<String?> top(String q) async =>
      (await foods.search(q)).firstOrNull?.food.id;

  group('search', () {
    test('finds dishes by name, local name and other spellings', () async {
      expect(await top('sambar'), 'recipe:sambar');
      expect(await top('sambhar'), 'recipe:sambar');
      expect(await top('സാമ്പാർ'), 'recipe:sambar');
      expect(await top('இட்லி'), 'recipe:idli');
      expect(await top('डोसा'), 'recipe:dosa');
      expect(await top('masala dos'), 'recipe:masala_dosa');
    });

    test('survives a typo', () async {
      expect(await top('smabar'), isNotNull);
      expect(await top('biriyanni'), contains('biryani'));
    });

    test('ignores odd input instead of failing', () async {
      for (final q in ['', '  ', '"', "';--", '*', 'NOT OR (', '🍛']) {
        await foods.search(q);
      }
      expect(await foods.search('"'), isEmpty);
    });

    test('puts often eaten and own foods first', () async {
      final own = await foods.saveCustom(
        name: 'Amma sambar',
        per100g: const Nutrients(kcal: 60, protein: 2, carbs: 8, fat: 2),
        servings: const [Serving(PortionUnit.katori, 160)],
      );
      final results = await foods.search('amma');
      expect(results.first.food.id, own.id);
      expect(results.first.food.servings.single.grams, 160);
      await foods.archive(own.id);
      expect(
        (await foods.search('amma')).where((m) => m.food.id == own.id),
        isEmpty,
      );
      expect((await foods.byId(own.id))?.name, 'Amma sambar');
    });
  });

  test('an emptied value does not keep the old one', () async {
    const plain = Nutrients(kcal: 60, protein: 2, carbs: 8, fat: 2);
    final own = await foods.saveCustom(
      name: 'Chips',
      brand: 'Brand',
      per100g: const Nutrients(
        kcal: 60,
        protein: 2,
        carbs: 8,
        fat: 2,
        fiber: 9,
      ),
      servings: const [],
    );
    await foods.saveCustom(
      id: own.id,
      name: 'Chips',
      brand: ' ',
      per100g: plain,
      servings: const [],
    );
    final saved = (await foods.byId(own.id))!;
    expect(saved.brand, isNull);
    expect(saved.per100g.fiber, isNull);

    OffProductRow product({String? brand, double? more}) => OffProductRow(
      barcode: '1',
      name: 'Chips',
      brand: brand,
      servingGrams: more,
      fetchedAt: DateTime(2026),
      kcal: 60,
      protein: 2,
      carbs: 8,
      fat: 2,
      fiber: more,
    );
    await foods.saveProduct(product(brand: 'Brand', more: 9));
    await foods.saveProduct(product());
    expect(await foods.product('1'), product());
  });

  group('diary', () {
    final day = DateTime(2026, 12, 25, 13);

    test('saves, replaces, deletes and restores a meal', () async {
      final m = meal('m1', day, [('a', 100), ('b', 50)]);
      await diary.save(m);
      expect((await diary.day(day)).single.total.kcal, 150);
      await diary.save(meal('m1', day, [('a', 70)]));
      expect((await diary.day(day)).single.total.kcal, 70);
      await diary.delete('m1');
      expect(await diary.day(day), isEmpty);
      expect(await db.select(db.mealEntries).get(), isEmpty);
      await diary.save(m);
      expect((await diary.day(day)).single.entries, hasLength(2));
    });

    test('an edited meal loses the summary of its old numbers', () async {
      final m = meal('a', DateTime(2026, 7, 30, 13), [('Idli', 116)]);
      await diary.save(m);
      await diary.setSummary(m.row, 'Idli gave you 116 kcal.');
      final row = (await diary.meal('a'))!.row;
      final draft = MealDraft(
        id: row.id,
        loggedAt: row.loggedAt,
        slot: MealSlot.lunch,
        summary: row.summary,
        photoPath: 'photo.jpg',
        isNew: false,
        items: [for (final e in m.entries) DraftItem.saved(e, null)],
      );

      await diary.save(draft.toMeal());
      expect((await diary.meal('a'))!.row.summary, isNotNull);
      final less = draft.items.first.withPortion(
        const Portion(quantity: 1, unit: PortionUnit.piece, grams: 40),
      );
      await diary.save(draft.copyWith(items: [less]).toMeal());
      final after = (await diary.meal('a'))!.row;
      expect(after.summary, isNull);
      expect(after.photoPath, 'photo.jpg');
    });

    test('a summary that comes after a change is not kept', () async {
      final m = meal('a', DateTime(2026, 7, 30, 13), [('Idli', 116)]);
      await diary.save(m);
      final asked = (await diary.meal('a'))!;
      await diary.save(
        Meal(
          asked.row.copyWith(updatedAt: DateTime(2026, 7, 30, 13, 1)),
          const [],
        ),
      );
      await diary.setSummary(asked.row, 'Idli gave you 116 kcal.');
      expect((await diary.meal('a'))!.row.summary, isNull);

      // Undo brings the amounts back that the summary is about.
      await diary.save(asked);
      await diary.setSummary(asked.row, 'Idli gave you 116 kcal.');
      expect((await diary.meal('a'))!.row.summary, isNotNull);
    });

    group('kept photos', () {
      late Directory app;
      final long = DateTime.now().subtract(const Duration(days: 3));
      setUp(() => app = Directory.systemTemp.createTempSync('calolens_photos'));
      tearDown(() => app.deleteSync(recursive: true));

      File photo(String name, {DateTime? at}) =>
          File(p.join(photosIn(app).path, name))
            ..createSync(recursive: true)
            ..setLastModifiedSync(at ?? long);

      Meal withPhoto(String id, File f) {
        final m = meal(id, day, [('a', 100)]);
        // The folder of the app can move, so only the name counts.
        final path = '/elsewhere/photos/${p.basename(f.path)}';
        return Meal(m.row.copyWith(photoPath: Value(path)), m.entries);
      }

      test('go when no meal names them and they are not new', () async {
        final named = photo('m1.jpg'), gone = photo('m2.jpg');
        final hour = DateTime.now().subtract(const Duration(hours: 23));
        final fresh = photo('m3.jpg', at: hour);
        // Restored from a backup, which has no photos.
        final other = photo('m4.jpg');
        await diary.save(withPhoto('m1', named));
        await diary.save(withPhoto('m2', gone));
        await diary.save(meal('m4', day, [('a', 100)]));
        await diary.delete('m2');

        await diary.clearPhotos(photosIn(app));
        expect(named.existsSync(), isTrue);
        expect(gone.existsSync(), isFalse);
        expect(fresh.existsSync(), isTrue);
        expect(other.existsSync(), isFalse);
      });

      test('stay when a meal is deleted right after the start', () async {
        final f = photo('m1.jpg'), m = withPhoto('m1', f);
        await diary.save(m);
        final clearing = diary.clearPhotos(photosIn(app));
        await diary.delete('m1');
        await clearing;
        expect(f.existsSync(), isTrue);
      });

      test('stay when the diary cannot be read', () async {
        final f = photo('m1.jpg');
        await db.customStatement('ALTER TABLE meals RENAME TO lost');
        await diary.clearPhotos(photosIn(app));
        expect(f.existsSync(), isTrue);
      });

      test('come newest first, and one can go and come back', () async {
        final old = photo('m1.jpg'), now = photo('m2.jpg');
        final a = withPhoto('m1', old), b = withPhoto('m2', now);
        final later = b.row.loggedAt.add(const Duration(hours: 1));
        await diary.save(a);
        await diary.save(Meal(b.row.copyWith(loggedAt: later), b.entries));
        await diary.save(meal('m3', day, [('a', 100)]));
        Future<List<String>> shown() async => [
          for (final m in await diary.watchPhotos().first) m.row.id,
        ];
        expect(await shown(), ['m2', 'm1']);
        expect(photoFile(app, b.row.photoPath!).path, now.path);

        await diary.setPhoto('m2', null);
        expect(await shown(), ['m1']);
        expect((await diary.meal('m2'))!.entries, hasLength(1));
        await diary.setPhoto('m2', b.row.photoPath);
        expect(await shown(), ['m2', 'm1']);
        expect(await diary.watchHasPhotos().first, isTrue);

        await diary.deletePhotos(photosIn(app));
        expect(await shown(), isEmpty);
        expect(await diary.watchHasPhotos().first, isFalse);
        expect(photosIn(app).existsSync(), isFalse);
        expect((await diary.meal('m1'))!.entries, hasLength(1));
      });

      test('are kept unless that was switched off', () async {
        // Written by every version before 0.5.0, chosen or not.
        await db
            .into(db.settings)
            .insert(SettingsCompanion.insert(key: 'keep_photos', value: '0'));
        final store = SettingsStore(db);
        expect((await store.load()).keepPhotos, isTrue);
        await store.save(const AppSettings(keepPhotos: false));
        expect((await store.load()).keepPhotos, isFalse);
      });

      test('are not needed', () async {
        await diary.clearPhotos(photosIn(app));
        expect(photosIn(app).existsSync(), isFalse);
      });

      test('are cleared by a start', () async {
        TestWidgetsFlutterBinding.ensureInitialized();
        const channel = MethodChannel('plugins.flutter.io/path_provider');
        final temporary = Directory(p.join(app.path, 'temporary'))
          ..createSync();
        final messenger =
            TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
        messenger.setMockMethodCallHandler(
          channel,
          (c) async =>
              c.method == 'getTemporaryDirectory' ? temporary.path : app.path,
        );
        addTearDown(() => messenger.setMockMethodCallHandler(channel, null));
        final f = photo('m1.jpg'), secrets = MemorySecrets();
        final data = await openAppData(secrets);
        for (var i = 0; i < 100 && f.existsSync(); i++) {
          await Future<void>.delayed(const Duration(milliseconds: 20));
        }
        expect(f.existsSync(), isFalse);
        await data.db.close();
        await data.pack.close();
      });
    });

    test('copies yesterday without touching it', () async {
      await diary.save(meal('m1', day, [('a', 100)]));
      final next = addDays(day, 1);
      await diary.copyTo(next, await diary.day(day));
      final copy = (await diary.day(next)).single;
      expect(copy.row.id, isNot('m1'));
      expect(copy.row.day, '2026-12-26');
      expect(copy.total.kcal, 100);
      expect(await diary.day(day), hasLength(1));
    });

    test('adds up days', () async {
      await diary.save(meal('m1', day, [('a', 100)]));
      await diary.save(
        meal('m2', day.add(const Duration(hours: 5)), [('b', 20)]),
      );
      await diary.save(meal('m3', addDays(day, -1), [('c', 7)]));
      final totals = await diary.watchTotals(addDays(day, -6), day).first;
      expect(totals['2026-12-25']!.kcal, 120);
      expect(totals['2026-12-24']!.kcal, 7);
    });

    test('recent foods keep the amount used last', () async {
      Future<String> own(String name) async => (await foods.saveCustom(
        name: name,
        per100g: const Nutrients(kcal: 100, protein: 1, carbs: 1, fat: 1),
        servings: const [Serving(PortionUnit.katori, 150)],
      )).id;
      final a = await own('A'), b = await own('B');
      await diary.save(meal('m1', day, [(a, 100), (b, 60)]));
      await diary.save(
        meal('m2', day.add(const Duration(hours: 5)), [(a, 1)], grams: 250),
      );
      final recent = await foods.recent();
      expect([for (final r in recent) r.food.id], [a, b]);
      expect(recent.first.portion.grams, 250);
      expect(await foods.recent(limit: 1), hasLength(1));
    });

    test('uses the goal that was in force on that day', () async {
      expect(await diary.watchGoal(day).first, isNull);
      GoalRow goal(String start, double kcal) => GoalRow(
        startDay: start,
        kcal: kcal,
        protein: 1,
        carbs: 1,
        fat: 1,
        method: 'manual',
        updatedAt: day,
      );
      await db.into(db.goals).insert(goal('2026-12-01', 1800));
      await db.into(db.goals).insert(goal('2026-12-20', 2000));
      expect((await diary.watchGoal(DateTime(2026, 12, 19)).first)!.kcal, 1800);
      expect((await diary.watchGoal(day).first)!.kcal, 2000);
      // Before the first goal it is the one of today.
      expect((await diary.watchGoal(DateTime(2026, 11)).first)!.kcal, 2000);
    });
  });

  test('the shown version is the built version', () {
    expect(
      File('pubspec.yaml').readAsStringSync(),
      contains('\nversion: $appVersion+'),
    );
  });

  test('settings survive a round trip', () async {
    const google = EnginePart(AiVendor.google, 'gemini-helium');
    final store = SettingsStore(db);
    expect((await store.load()).onboarded, isFalse);
    await store.save(
      AppSettings(
        onboarded: true,
        engine: engineOf(AiVendor.sarvam)
            .withPart(AiJob.voice, null)
            .withPart(AiJob.photo, google),
        hideNumbers: true,
        language: 'ml-IN',
        cuisines: const {'kerala', 'south_indian'},
      ),
    );
    final s = await store.load();
    expect(s.engine[AiJob.photo], google);
    expect(s.engine[AiJob.text], const EnginePart(AiVendor.sarvam, 'gemma4'));
    // Switched off is not the same as never given to anyone.
    expect(s.engine.containsKey(AiJob.voice), isTrue);
    expect(s.engine[AiJob.voice], isNull);
    expect(s.hideNumbers, isTrue);
    expect(s.cuisines, {'kerala', 'south_indian'});
    await store.save(s.copyWith(engine: const {}));
    expect((await store.load()).engine, isEmpty);
  });

  test('the one provider of an older version gets every job it did', () async {
    final store = SettingsStore(db);
    await store.save(const AppSettings(onboarded: true));
    await db.customStatement("DELETE FROM settings WHERE key = 'engine'");
    await db.customStatement(
      "INSERT INTO settings (key, value) VALUES ('provider', 'sarvam')",
    );
    expect((await store.load()).engine, engineOf(AiVendor.sarvam));
    // Once it is saved, the old value no longer counts.
    await store.save((await store.load()).copyWith(engine: const {}));
    expect((await store.load()).engine, isEmpty);
  });

  group('opening the diary', () {
    late Directory dir;
    setUp(() => dir = Directory.systemTemp.createTempSync('calolens'));
    tearDown(() => dir.deleteSync(recursive: true));

    test('makes a key once and reuses it', () async {
      final secrets = MemorySecrets(), file = File('${dir.path}/d.db');
      final a = await openDiary(file, secrets);
      await SettingsStore(a).save(const AppSettings(onboarded: true));
      await a.close();
      expect(secrets.values[databaseKeyName], hasLength(64));
      final b = await openDiary(file, secrets);
      expect((await SettingsStore(b).load()).onboarded, isTrue);
      await b.close();
    });

    test('refuses to replace a diary whose key is lost or wrong', () async {
      final secrets = MemorySecrets(), file = File('${dir.path}/d.db');
      await (await openDiary(file, secrets)).close();
      final before = file.readAsBytesSync();
      secrets.values.clear();
      await expectLater(
        openDiary(file, secrets),
        throwsA(isA<DatabaseKeyException>()),
      );
      secrets.values[databaseKeyName] = '0' * 64;
      await expectLater(
        openDiary(file, secrets),
        throwsA(isA<DatabaseKeyException>()),
      );
      expect(file.readAsBytesSync(), before);
    });

    test('does not blame the key for a file it cannot open', () async {
      final file = Directory('${dir.path}/d.db')..createSync();
      final secrets = MemorySecrets()..values[databaseKeyName] = '0' * 64;
      await expectLater(
        openDiary(File(file.path), secrets),
        throwsA(isNot(isA<DatabaseKeyException>())),
      );
    });

    test('does not blame the key while the file is in use', () async {
      final secrets = MemorySecrets(), file = File('${dir.path}/d.db');
      await (await openDiary(file, secrets)).close();
      final other = sqlite3.open(file.path)
        ..execute("PRAGMA key = '${secrets.values[databaseKeyName]}'")
        ..execute('PRAGMA locking_mode = EXCLUSIVE')
        ..execute('PRAGMA user_version = 1');
      addTearDown(other.close);
      await expectLater(
        openDiary(file, secrets),
        throwsA(isNot(isA<DatabaseKeyException>())),
      );
    });
  });
}
