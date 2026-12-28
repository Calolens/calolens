import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'dart:typed_data';

import 'package:calolens/core/db/database.dart';
import 'package:calolens/core/diary.dart';
import 'package:calolens/core/engine.dart';
import 'package:calolens/core/foods.dart';
import 'package:calolens/core/settings.dart';
import 'package:calolens/features/backup/backup.dart';
import 'package:calolens/features/backup/backup_file.dart';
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
    final file = await backupOf(db, passphrase: _pass);

    // Nothing readable outside the header.
    final text = latin1.decode(file.readAsBytesSync());
    expect(text, isNot(contains('idli')));
    expect(text, startsWith('CALOLENS-BACKUP-2\n'));

    final other = memoryDb();
    addTearDown(other.close);
    await log(other, 'recipe:sambar');
    final r = await restoreInto(other, file, passphrase: _pass);
    expect(r.meals, 1);
    expect(await DiaryRepository(other).day(day), hasLength(2));
    final again = await restoreInto(other, file, passphrase: _pass);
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
    final file = await backupOf(db, passphrase: _pass);
    final other = memoryDb();
    addTearDown(other.close);
    await restoreInto(other, file, passphrase: _pass);
    final s = await SettingsStore(other).load();
    expect(s.language, 'ml-IN');
    expect(s.engine, isEmpty);
  });

  test('a restored meal loses its old words and keeps its photo', () async {
    await log(db, 'recipe:idli');
    final meals = db.select(db.meals);
    final file = await backupOf(db, passphrase: _pass);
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
    expect((await restoreInto(db, file, passphrase: _pass)).meals, 1);
    final m = await meals.getSingle();
    expect((m.note, m.summary), (null, null));
    expect((m.photoPath, m.aiRunId), ('photos/a.jpg', 'run'));
  });

  test('only a new diary takes the settings of a backup', () async {
    await SettingsStore(db).save(const AppSettings(hideNumbers: true));
    await db
        .into(db.settings)
        .insert(const SettingRow(key: 'goal_details', value: '{"age":30}'));
    final file = await backupOf(db, passphrase: _pass);
    for (final used in [false, true]) {
      final other = memoryDb();
      addTearDown(other.close);
      await SettingsStore(other).save(const AppSettings(onboarded: true));
      if (used) await DiaryRepository(other).saveWeight(day, 70);
      expect(await BackupService(other, testFolder()).isNew(), !used);
      await restoreInto(other, file, passphrase: _pass);
      final s = await SettingsStore(other).load();
      expect((s.onboarded, s.hideNumbers), (true, !used));
      // What this phone does not have yet comes along.
      final keys = await other.select(other.settings).get();
      expect(keys.map((r) => r.key), contains('goal_details'));
    }
  });

  test('a real backup of 0.11.1 still restores', () async {
    final file = File('test/files/backup-0.11.1.calolens');
    expect(await isLocked(file), isTrue);
    await expectLater(
      restoreInto(db, file, passphrase: 'six green mangoes'),
      problem(BackupProblem.wrongPassphrase),
    );
    final r = await restoreInto(db, file, passphrase: 'six ripe mangoes');
    expect((r.meals, r.photos), (2, 0));
    expect(await DiaryRepository(db).day(day), hasLength(2));
    expect((await db.select(db.bodyMetrics).get()).single.weightKg, 70);
    expect((await SettingsStore(db).load()).hideNumbers, isTrue);
  });

  File write(List<int> bytes) =>
      File('${testFolder().path}/file')..writeAsBytesSync(bytes);

  /// A photo as far as the app looks at it.
  Uint8List jpeg(int size, [int seed = 7]) => Uint8List.fromList([
    0xff, 0xd8, 0xff, //
    for (var i = 3; i < size; i++) (i * seed + i ~/ 251) & 0xff,
  ]);

  group('photos', () {
    // Larger than one block, and exactly one block.
    final idli = jpeg(150000), sambar = jpeg(65536, 11);

    setUp(() async {
      await log(db, 'recipe:idli');
      await log(db, 'recipe:sambar');
    });

    // The names of files cannot have a colon everywhere, so they are renamed.
    Future<Directory> photos() async {
      final dir = testFolder();
      for (final (id, name, bytes) in [
        ('recipe:idli', 'a', idli),
        ('recipe:sambar', 'b', sambar),
      ]) {
        File('${dir.path}/$name.jpg').writeAsBytesSync(bytes);
        await (db.update(db.meals)..where((t) => t.id.equals(id))).write(
          MealsCompanion(photoPath: Value('/old/phone/$name.jpg')),
        );
      }
      return dir;
    }

    Future<Uint8List?> photoOf(AppDatabase db, Directory dir, String id) async {
      final m = await (db.select(
        db.meals,
      )..where((t) => t.id.equals(id))).getSingle();
      return m.photoPath == null
          ? null
          : photoFile(dir.parent, m.photoPath!).readAsBytesSync();
    }

    for (final pass in [null, _pass]) {
      final kind = pass == null ? 'an open' : 'a locked';
      test('$kind backup brings each photo back to its meal', () async {
        final file = await backupOf(
          db,
          passphrase: pass,
          photos: await photos(),
        );
        expect(await isLocked(file), pass != null);
        final other = memoryDb(), there = photosIn(testFolder());
        addTearDown(other.close);
        for (final (meals, found) in [(2, 2), (0, 0)]) {
          final r = await restoreInto(
            other,
            file,
            passphrase: pass,
            photos: there,
          );
          expect((r.meals, r.photos), (meals, found));
          expect(await photoOf(other, there, 'recipe:idli'), idli);
          expect(await photoOf(other, there, 'recipe:sambar'), sambar);
          expect(there.listSync(), hasLength(2));
        }
      });
    }

    test('stay out unless asked for', () async {
      final dir = await photos();
      expect(await BackupService(db, dir).photos(), (2, 150000 + 65536));
      final file = File('${testFolder().path}/b');
      await BackupService(db, dir).save(file);
      expect(file.lengthSync(), lessThan(10000));
      final other = memoryDb();
      addTearDown(other.close);
      expect((await restoreInto(other, file)).photos, 0);
    });

    test('go to a meal without one, and never replace one', () async {
      final file = await backupOf(db, photos: await photos());
      final there = photosIn(testFolder())..createSync();
      File('${there.path}/mine.jpg').writeAsBytesSync(jpeg(100));
      Future<void> set(String id, String? path) =>
          (db.update(db.meals)..where((t) => t.id.equals(id))).write(
            MealsCompanion(
              photoPath: Value(path),
              updatedAt: Value(DateTime(2030)),
            ),
          );
      await set('recipe:idli', 'mine.jpg');
      await set('recipe:sambar', null);
      final r = await restoreInto(db, file, photos: there);
      // Both meals here are newer.
      expect((r.meals, r.photos), (0, 1));
      expect(await photoOf(db, there, 'recipe:idli'), jpeg(100));
      expect(await photoOf(db, there, 'recipe:sambar'), sambar);
    });

    test('that are broken do not stop the diary', () async {
      final file = await backupOf(db, photos: await photos());
      final bytes = file.readAsBytesSync();
      // In the middle of the first photo.
      bytes[bytes.length ~/ 3] ^= 1;
      final other = memoryDb(), there = photosIn(testFolder());
      addTearDown(other.close);
      final r = await restoreInto(other, write(bytes), photos: there);
      expect((r.meals, r.photos), (2, 1));
      expect(there.listSync(), hasLength(1));
    });

    test('leave nothing behind when the diary cannot be changed', () async {
      final file = await backupOf(db, photos: await photos());
      final other = memoryDb(), there = photosIn(testFolder());
      addTearDown(other.close);
      await other.customStatement('DROP TABLE meal_entries');
      await expectLater(
        restoreInto(other, file, photos: there),
        throwsA(anything),
      );
      expect(there.listSync(), isEmpty);
      expect(await other.select(other.meals).get(), isEmpty);
    });
  });

  test('an open backup is an ordinary ZIP file', () async {
    await log(db, 'recipe:idli');
    final dir = testFolder();
    File('${dir.path}/a.jpg').writeAsBytesSync(jpeg(5000));
    await db
        .update(db.meals)
        .write(const MealsCompanion(photoPath: Value('a.jpg')));
    final file = await backupOf(db, photos: dir), out = testFolder().path;
    // Another program has to be happy with it.
    final r = Process.runSync('python3', [
      '-I',
      '-c',
      'import sys,zipfile; z=zipfile.ZipFile(sys.argv[1]); '
          'assert z.testzip() is None; z.extractall(sys.argv[2]); '
          'print([(i.filename,i.date_time) for i in z.infolist()][1])',
      file.path,
      out,
    ]);
    expect(r.exitCode, 0, reason: '${r.stderr}');
    expect(
      '${r.stdout}'.trim(),
      "('photos/2026-12-25 lunch.jpg', (2026, 12, 25, 13, 0, 0))",
    );
    expect(
      File('$out/photos/2026-12-25 lunch.jpg').readAsBytesSync(),
      jpeg(5000),
    );
    expect(File('$out/diary.json').readAsStringSync(), contains('Idli'));

    // And one that this program packed again, in a folder, restores as well.
    final again = '${testFolder().path}/again.zip';
    final packed = Process.runSync('python3', [
      '-I',
      '-c',
      'import sys,zipfile,os\n'
          'z=zipfile.ZipFile(sys.argv[1],"w",zipfile.ZIP_DEFLATED)\n'
          'for n in ("photos/2026-12-25 lunch.jpg","diary.json"):\n'
          '  z.write(os.path.join(sys.argv[2],n),"my backup/"+n)\n'
          'z.close()',
      again,
      out,
    ]);
    expect(packed.exitCode, 0, reason: '${packed.stderr}');
    final other = memoryDb();
    addTearDown(other.close);
    final back = await restoreInto(other, File(again));
    expect((back.meals, back.photos), (1, 1));
  });

  test('no backup has an API key or AI history in it', () async {
    await log(db, 'recipe:idli');
    await db
        .into(db.aiRuns)
        .insert(
          AiRunsCompanion.insert(
            id: 'run-7',
            kind: 'photo',
            providerId: 'sarvam',
            model: 'm',
            latencyMs: 1,
            success: true,
            createdAt: day,
          ),
        );
    await db
        .update(db.meals)
        .write(const MealsCompanion(aiRunId: Value('run-7')));
    await SettingsStore(db)
        .save(AppSettings(onboarded: true, engine: engineOf(AiVendor.sarvam)));
    final opened = await readBackup(await backupOf(db), null);
    for (final secret in ['run-7', 'sarvam', 'aiRuns', 'engine']) {
      expect(opened.json, isNot(contains(secret)), reason: secret);
    }
  });

  test('scanned products come along, and the newest wins', () async {
    OffProductRow product(int kcal, int day) => OffProductRow(
      barcode: '890',
      name: 'Noodles',
      fetchedAt: DateTime(2026, 12, day),
      kcal: kcal.toDouble(),
      protein: 1,
      carbs: 1,
      fat: 1,
    );
    await db.into(db.offProducts).insert(product(400, 10));
    final file = await backupOf(db);
    for (final (mine, kcal) in [(null, 400), (5, 400), (20, 300)]) {
      final other = memoryDb();
      addTearDown(other.close);
      if (mine != null) {
        await other.into(other.offProducts).insert(product(300, mine));
      }
      await restoreInto(other, file);
      final row = await other.select(other.offProducts).getSingle();
      expect(row.kcal, kcal);
    }
  });

  test('a locked backup that was changed anywhere is refused', () async {
    await log(db, 'recipe:idli');
    final dir = testFolder();
    File('${dir.path}/a.jpg').writeAsBytesSync(jpeg(200000));
    await db
        .update(db.meals)
        .write(const MealsCompanion(photoPath: Value('a.jpg')));
    final file = await backupOf(db, passphrase: _pass, photos: dir);
    final all = file.readAsBytesSync();
    final head = all.indexOf(10, all.indexOf(10) + 1) + 1;
    const block = 65536 + 16;
    Uint8List part(int n) =>
        all.sublist(head + n * block, min(head + (n + 1) * block, all.length));
    final parts = ((all.length - head) / block).ceil();
    expect(parts, 4);
    List<int> of(List<int> order) => [
      ...all.sublist(0, head),
      for (final n in order) ...part(n),
    ];
    // As it was, so that the others fail for the right reason.
    final other = memoryDb();
    addTearDown(other.close);
    final there = photosIn(testFolder());
    final r = await restoreInto(
      other,
      write(of([0, 1, 2, 3])),
      passphrase: _pass,
      photos: there,
    );
    expect(r.photos, 1);

    Future<void> refused(List<int> bytes, String why) async {
      final empty = memoryDb();
      addTearDown(empty.close);
      Object? error;
      var photos = 0;
      try {
        final r = await restoreInto(empty, write(bytes), passphrase: _pass);
        photos = r.photos;
      } on BackupException catch (e) {
        error = e.kind;
      }
      // Never a changed photo. Only a photo that is broken in the middle lets
      // the diary through.
      expect(photos, 0, reason: why);
      if (error == null) {
        expect(await empty.select(empty.meals).get(), hasLength(1));
        expect((await empty.select(empty.meals).get()).single.photoPath, null);
      }
    }

    await refused(of([0, 2, 1, 3]), 'swapped');
    await refused(of([0, 1, 1, 3]), 'repeated');
    await refused(of([0, 1, 2]), 'last one missing');
    await refused(of([0, 1, 3]), 'middle one missing');
    await refused(all.sublist(0, all.length - 1), 'cut off');
    await refused([...all, 0], 'something added');
    for (final at in [40, head + 5, head + block + 9, all.length - 3]) {
      await refused(Uint8List.fromList(all)..[at] ^= 1, 'byte $at');
    }
    // The part with the end of the ZIP is needed for anything at all.
    await expectLater(
      restoreInto(
        other,
        write(Uint8List.fromList(all)..[all.length - 3] ^= 1),
        passphrase: _pass,
      ),
      problem(BackupProblem.damaged),
    );
  });

  test('two backups of the same diary share no key and no block', () async {
    await log(db, 'recipe:idli');
    final files = [
      for (var i = 0; i < 2; i++)
        (await backupOf(db, passphrase: _pass)).readAsBytesSync(),
    ];
    final heads = [
      for (final f in files)
        jsonDecode(latin1.decode(f).split('\n')[1]) as Map<String, Object?>,
    ];
    expect(heads[0]['salt'], isNot(heads[1]['salt']));
    expect(heads[0]['nonce'], isNot(heads[1]['nonce']));
  });

  test('wrong passphrases and other files are refused', () async {
    final file = await backupOf(db, passphrase: _pass);
    await expectLater(
      restoreInto(db, file, passphrase: 'something else'),
      problem(BackupProblem.wrongPassphrase),
    );
    await expectLater(
      restoreInto(db, file),
      problem(BackupProblem.wrongPassphrase),
    );
    for (final (bytes, why) in [
      (utf8.encode('hello\nworld'), BackupProblem.notABackup),
      (<int>[], BackupProblem.notABackup),
      (jpeg(500), BackupProblem.notABackup),
    ]) {
      await expectLater(isLocked(write(bytes)), problem(why));
    }
    final newer = write(utf8.encode('CALOLENS-BACKUP-3\n{}\n${'x' * 40}'));
    expect(await isLocked(newer), isTrue);
    await expectLater(
      restoreInto(db, newer, passphrase: _pass),
      problem(BackupProblem.tooNew),
    );
  });

  test('a file with a crafted header is refused', () async {
    for (final (magic, memory, salt, nonce, block) in [
      (1, 1 << 30, 16, 12, null),
      (1, 8, 16, 5, null),
      (1, 8, 3, 12, null),
      (2, 1 << 30, 16, 7, 65536),
      (2, 8, 16, 7, 0),
      (2, 8, 16, 7, 1 << 30),
      (2, 8, 16, 12, 65536),
      (2, 8, 16, 7, null),
    ]) {
      final head = jsonEncode({
        'memoryKiB': memory,
        'passes': 1,
        'salt': base64Encode(List.filled(salt, 0)),
        'nonce': base64Encode(List.filled(nonce, 0)),
        'block': ?block,
      });
      await expectLater(
        restoreInto(
          db,
          write(utf8.encode('CALOLENS-BACKUP-$magic\n$head\n${'x' * 40}')),
          passphrase: _pass,
        ),
        problem(BackupProblem.notABackup),
      );
    }
  });

  group('a crafted ZIP', () {
    /// Python writes what this app never would.
    File zip(String code) {
      final to = '${testFolder().path}/z.zip';
      final r = Process.runSync('python3', [
        '-I',
        '-c',
        'import sys,zipfile,json\n'
            'z=zipfile.ZipFile(sys.argv[1],"w",zipfile.ZIP_DEFLATED)\n'
            '$code\nz.close()',
        to,
      ]);
      expect(r.exitCode, 0, reason: '${r.stderr}');
      return File(to);
    }

    test('without a diary is no backup', () async {
      await expectLater(
        restoreInto(db, zip('z.writestr("a.txt","hello")')),
        problem(BackupProblem.notABackup),
      );
    });

    test('cannot fill the memory', () async {
      await expectLater(
        restoreInto(db, zip('z.writestr("diary.json", b" "*(300*1024*1024))')),
        problem(BackupProblem.damaged),
      );
    });

    test('cannot choose where a photo goes, or bring another file', () async {
      await log(db, 'recipe:idli');
      final json = (await readBackup(await backupOf(db), null)).json;
      final app = testFolder(), there = photosIn(app);
      for (final (name, bytes, photos) in [
        ('../../evil.jpg', 'b"\\xff\\xd8\\xff" + b"x"*50', 1),
        ('photos/a.jpg', 'b"#!/bin/sh"', 0),
      ]) {
        final data = jsonDecode(json) as Map<String, Object?>
          ..['photos'] = {'recipe:idli': name, 'other': '/etc/passwd'};
        final text = base64Encode(utf8.encode(jsonEncode(data)));
        final file = zip(
          'import base64\n'
          'z.writestr("diary.json", base64.b64decode("$text"))\n'
          'z.writestr("$name", $bytes)',
        );
        final other = memoryDb();
        addTearDown(other.close);
        final r = await restoreInto(other, file, photos: there);
        expect((r.meals, r.photos), (1, photos));
        final path = (await other.select(other.meals).getSingle()).photoPath;
        expect(path == null, photos == 0);
        if (path != null) expect(File(path).parent.path, there.path);
      }
      expect(app.listSync(), hasLength(1));
      expect(there.listSync(), hasLength(1));
    });

    test('that is cut off or changed never crashes', () async {
      await log(db, 'recipe:idli');
      final all = (await backupOf(db)).readAsBytesSync();
      final random = Random(1);
      for (var i = 0; i < 60; i++) {
        final bytes = i.isEven
            ? all.sublist(0, 5 + random.nextInt(all.length - 5))
            : (Uint8List.fromList(all)
                ..[4 + random.nextInt(all.length - 4)] ^=
                    1 + random.nextInt(255));
        final other = memoryDb();
        try {
          await restoreInto(other, write(bytes));
        } on BackupException {
          expect(await other.select(other.meals).get(), isEmpty);
        } finally {
          await other.close();
        }
      }
    });
  });

  test('damaged contents change nothing', () async {
    await log(db, 'recipe:idli');
    final file = File('${testFolder().path}/b');
    for (final json in [
      '{"schema":1,"meals":[{"id":1}]}',
      '[]',
      'null',
      '{"schema":1',
    ]) {
      await writeBackup(file, json: json, passphrase: _pass);
      await expectLater(
        restoreInto(db, file, passphrase: _pass),
        problem(BackupProblem.damaged),
      );
    }
    expect(await DiaryRepository(db).day(day), hasLength(1));
  });
}
