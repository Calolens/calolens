import 'dart:io';

import 'package:calolens/core/bootstrap.dart';
import 'package:calolens/core/db/database.dart';
import 'package:calolens/core/diary.dart';
import 'package:calolens/core/secrets.dart';
import 'package:calolens/core/settings.dart';
import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
// ignore: depend_on_referenced_packages
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';

import 'support.dart';

/// A phone whose secure storage says for a while that there is no key, or
/// that does not answer.
class _Forgetful extends MemorySecrets {
  int blanks = 0;
  bool broken = false, full = false;

  @override
  Future<String?> read(String name) async {
    if (broken) throw const FileSystemException('keystore');
    return blanks-- > 0 ? null : super.read(name);
  }

  @override
  Future<void> write(String name, String value) async {
    if (full) throw const FileSystemException('keystore');
    return super.write(name, value);
  }
}

class _Paths extends PathProviderPlatform {
  _Paths(this.dir);

  final Directory dir;

  @override
  Future<String?> getTemporaryPath() async => p.join(dir.path, 'cache');
  @override
  Future<String?> getApplicationSupportPath() async => dir.path;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;

  group('starting a new diary', () {
    late Directory dir;
    late File diary;
    late _Forgetful secrets;
    late String key;

    setUp(() async {
      dir = Directory.systemTemp.createTempSync('calolens');
      Directory(p.join(dir.path, 'cache')).createSync();
      PathProviderPlatform.instance = _Paths(dir);
      diary = File(p.join(dir.path, 'diary.db'));
      secrets = _Forgetful();
      final db = await openDiary(diary, secrets);
      await SettingsStore(db).save(const AppSettings(onboarded: true));
      await db.close();
      key = secrets.values[databaseKeyName]!;
    });
    tearDown(() => dir.deleteSync(recursive: true));

    Iterable<File> aside() => dir.listSync().whereType<File>().where(
      (f) => p.basename(f.path).startsWith('unreadable-'),
    );

    /// Starts anew and tells whether the first page is over in that diary.
    Future<bool> start() async {
      final data = await startNewDiary(secrets);
      await data.db.close();
      await data.pack.close();
      return data.settings.onboarded;
    }

    test('opens the old one when its key is back', () async {
      secrets.blanks = 1;
      await expectLater(
        openAppData(secrets),
        throwsA(isA<DatabaseKeyException>()),
      );
      expect(await start(), isTrue);
      expect(aside(), isEmpty);
      expect(secrets.values, {databaseKeyName: key});
    });

    test('opens the old one when its key is back at the last moment', () async {
      secrets.blanks = 1;
      expect(await start(), isTrue);
      expect(aside(), isEmpty);
      expect(secrets.values, {databaseKeyName: key});
    });

    test('leaves the old one in place when no new key can be kept', () async {
      secrets
        ..blanks = 2
        ..full = true;
      await expectLater(start(), throwsA(isA<FileSystemException>()));
      expect(aside(), isEmpty);
      expect(await start(), isTrue);
      expect(secrets.values, {databaseKeyName: key});
    });

    test('keeps the old file when its key is lost', () async {
      final before = diary.readAsBytesSync();
      File(p.join(photosIn(dir).path, 'm1.jpg'))
        ..parent.createSync()
        ..writeAsStringSync('photo');
      secrets.values.clear();
      expect(await start(), isFalse);
      // Its photos are not left for the new diary, which would clear them.
      expect(photosIn(dir).existsSync(), isFalse);
      final kept = dir.listSync(recursive: true).map((f) => f.path);
      expect(kept.where((f) => f.endsWith('-photos/m1.jpg')), hasLength(1));
      expect(aside().single.readAsBytesSync(), before);
      expect(secrets.values[databaseKeyName], isNot(key));
      // The key that was lost still opens it.
      final old = await openDiary(
        aside().single,
        MemorySecrets()..values[databaseKeyName] = key,
      );
      expect((await SettingsStore(old).load()).onboarded, isTrue);
      await old.close();
    });

    test('keeps the key of a damaged file', () async {
      final bytes = diary.readAsBytesSync();
      diary.writeAsBytesSync([...List.filled(512, 7), ...bytes.skip(512)]);
      final damaged = diary.readAsBytesSync();
      await expectLater(
        openAppData(secrets),
        throwsA(isA<DatabaseKeyException>()),
      );
      expect(await start(), isFalse);
      expect(secrets.values, {databaseKeyName: key});
      expect(aside().single.readAsBytesSync(), damaged);
      // The new diary opens again.
      final again = await openDiary(diary, secrets);
      await again.close();
    });

    test('touches nothing while the phone does not answer', () async {
      secrets.broken = true;
      await expectLater(start(), throwsA(isA<FileSystemException>()));
      secrets.broken = false;
      expect(aside(), isEmpty);
      expect(await start(), isTrue);
      expect(secrets.values, {databaseKeyName: key});
    });
  });
}
