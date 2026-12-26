import 'dart:convert';
import 'dart:typed_data';

import 'package:calolens/core/db/database.dart';
import 'package:calolens/core/diary.dart';
import 'package:calolens/core/engine.dart';
import 'package:calolens/core/foods.dart';
import 'package:calolens/core/settings.dart';
import 'package:calolens/features/backup/backup.dart';
import 'package:calolens/features/log/draft.dart';
import 'package:drift/drift.dart' show Value;
import 'package:flutter_test/flutter_test.dart';
import 'package:food_core/food_core.dart';

import 'support.dart';

const _pass = 'correct horse battery';

void main() {
  late AppDatabase db;
  late PackDatabase pack;
  setUp(() {
    db = memoryDb();
    pack = fixturePack();
  });
  tearDown(() async {
    await db.close();
    await pack.close();
  });
  final day = DateTime(2026, 12, 25);

  Future<void> log(AppDatabase db, String id) async {
    final food = (await FoodRepository(db, pack).byId(id))!;
    await DiaryRepository(db).save(
      MealDraft(
        id: id,
        loggedAt: day.add(const Duration(hours: 13)),
        slot: MealSlot.lunch,
        items: [
          DraftItem.pick(
            food,
            Portion.resolve(100, PortionUnit.gram, food.servings),
            Origin.search,
          ),
        ],
      ).toMeal(),
    );
  }

  Matcher problem(BackupProblem p) =>
      throwsA(isA<BackupException>().having((e) => e.kind, 'kind', p));

  test('a backup restores on another phone, twice without copies', () async {
    await log(db, 'recipe:idli');
    await DiaryRepository(db).saveWeight(day, 70);
    final file = await BackupService(db).create(_pass);

    // Nothing readable outside the header.
    final text = latin1.decode(file);
    expect(text, isNot(contains('idli')));
    expect(text, startsWith('CALOLENS-BACKUP-1\n'));

    final other = memoryDb();
    addTearDown(other.close);
    await log(other, 'recipe:sambar');
    final r = await BackupService(other).restore(file, _pass);
    expect(r.meals, 1);
    expect(await DiaryRepository(other).day(day), hasLength(2));
    final again = await BackupService(other).restore(file, _pass);
    expect(again.meals, 0);
    expect(await DiaryRepository(other).day(day), hasLength(2));
    expect((await other.select(other.bodyMetrics).get()).single.weightKg, 70);
  });

  test('who does what stays on the phone that has the keys', () async {
    await SettingsStore(db).save(
      AppSettings(
        onboarded: true,
        language: 'ml-IN',
        engine: engineOf(AiVendor.sarvam),
      ),
    );
    final file = await BackupService(db).create(_pass);
    final other = memoryDb();
    addTearDown(other.close);
    await BackupService(other).restore(file, _pass);
    final s = await SettingsStore(other).load();
    expect(s.language, 'ml-IN');
    expect(s.engine, isEmpty);
  });

  test('a restored meal loses its old words and keeps its photo', () async {
    await log(db, 'recipe:idli');
    final meals = db.select(db.meals);
    final file = await BackupService(db).create(_pass);
    final now = await meals.getSingle();
    // This phone has an older version with more to it.
    await db
        .update(db.meals)
        .write(
          MealsCompanion(
            note: const Value('at the station'),
            summary: const Value('Old words'),
            photoPath: const Value('photos/a.jpg'),
            aiRunId: const Value('run'),
            updatedAt: Value(now.updatedAt.subtract(const Duration(days: 1))),
          ),
        );
    expect((await BackupService(db).restore(file, _pass)).meals, 1);
    final m = await meals.getSingle();
    expect((m.note, m.summary), (null, null));
    expect((m.photoPath, m.aiRunId), ('photos/a.jpg', 'run'));
  });

  test('only a new diary takes the settings of a backup', () async {
    await SettingsStore(db).save(const AppSettings(hideNumbers: true));
    await db
        .into(db.settings)
        .insert(const SettingRow(key: 'goal_details', value: '{"age":30}'));
    final file = await BackupService(db).create(_pass);
    for (final used in [false, true]) {
      final other = memoryDb();
      addTearDown(other.close);
      await SettingsStore(other).save(const AppSettings(onboarded: true));
      if (used) await DiaryRepository(other).saveWeight(day, 70);
      expect(await BackupService(other).isNew(), !used);
      await BackupService(other).restore(file, _pass);
      final s = await SettingsStore(other).load();
      expect((s.onboarded, s.hideNumbers), (true, !used));
      // What this phone does not have yet comes along.
      final keys = await other.select(other.settings).get();
      expect(keys.map((r) => r.key), contains('goal_details'));
    }
  });

  test('wrong passphrase, changed bytes and other files are refused', () async {
    final file = await BackupService(db).create(_pass);
    final service = BackupService(db);
    await expectLater(
      service.restore(file, 'something else'),
      problem(BackupProblem.wrongPassphrase),
    );
    final changed = Uint8List.fromList(file)..[file.length - 20] ^= 1;
    await expectLater(
      service.restore(changed, _pass),
      problem(BackupProblem.wrongPassphrase),
    );
    await expectLater(
      service.restore(Uint8List.fromList(utf8.encode('hello\nworld')), _pass),
      problem(BackupProblem.notABackup),
    );
    final newer = utf8.encode('CALOLENS-BACKUP-2\n{}\n${'x' * 40}');
    await expectLater(
      service.restore(Uint8List.fromList(newer), _pass),
      problem(BackupProblem.tooNew),
    );
  });

  test('a file asking for huge memory is refused', () async {
    final head = jsonEncode({
      'kdf': 'argon2id',
      'memoryKiB': 1 << 30,
      'passes': 2,
      'salt': base64Encode(List.filled(16, 0)),
      'nonce': base64Encode(List.filled(12, 0)),
    });
    await expectLater(
      openBackup(
        Uint8List.fromList(
          utf8.encode('CALOLENS-BACKUP-1\n$head\n${'x' * 40}'),
        ),
        _pass,
      ),
      problem(BackupProblem.notABackup),
    );
  });

  test('a file with a damaged header is refused', () async {
    for (final (salt, nonce) in [(16, 5), (3, 12)]) {
      final head = jsonEncode({
        'memoryKiB': 8,
        'passes': 1,
        'salt': base64Encode(List.filled(salt, 0)),
        'nonce': base64Encode(List.filled(nonce, 0)),
      });
      final file = utf8.encode('CALOLENS-BACKUP-1\n$head\n${'x' * 40}');
      await expectLater(
        openBackup(Uint8List.fromList(file), _pass),
        problem(BackupProblem.notABackup),
      );
    }
  });

  test('damaged contents change nothing', () async {
    await log(db, 'recipe:idli');
    final file = await sealBackup('{"schema":1,"meals":[{"id":1}]}', _pass);
    await expectLater(
      BackupService(db).restore(file, _pass),
      problem(BackupProblem.damaged),
    );
    expect(await DiaryRepository(db).day(day), hasLength(1));
  });
}
