import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:drift/isolate.dart';
import 'package:flutter/services.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import 'db/database.dart';
import 'diary.dart';
import 'secrets.dart';
import 'settings.dart';
import 'temp_files.dart';

const _dbName = 'diary.db';

/// Everything that must be ready before the first screen.
class AppData {
  const AppData({
    required this.db,
    required this.pack,
    required this.settings,
    required this.dir,
  });

  final AppDatabase db;
  final PackDatabase pack;
  final AppSettings settings;
  final Directory dir;
}

Future<AppData> openAppData(
  SecretStore secrets, {
  bool startOver = false,
}) async {
  await clearTemporaryFiles(olderThan: const Duration(minutes: 10));
  final dir = await getApplicationSupportDirectory();
  final db = await openDiary(
    File(p.join(dir.path, _dbName)),
    secrets,
    startOver: startOver,
  );
  final pack = PackDatabase.open(await installPack(dir, rootBundle));
  final settings = await SettingsStore(db).load();
  unawaited(DiaryRepository(db).clearPhotos(photosIn(dir)));
  // What is left of a backup when the app was closed in the middle.
  final backups = backupsIn(dir);
  if (backups.existsSync()) unawaited(clearFolder(backups));
  return AppData(db: db, pack: pack, settings: settings, dir: dir);
}

/// Opens the diary, creating its key on first use. With [startOver] a diary
/// that does not open with the key is set aside. The key is read only once, so
/// one that comes back meanwhile cannot take a good diary away.
Future<AppDatabase> openDiary(
  File file,
  SecretStore secrets, {
  bool startOver = false,
}) async {
  var key = await secrets.read(databaseKeyName);
  if (key == null) {
    // A diary without its key cannot be read. Never replace it silently.
    if (file.existsSync() && !startOver) throw const DatabaseKeyException();
    final random = Random.secure();
    key = [
      for (var i = 0; i < 32; i++)
        random.nextInt(256).toRadixString(16).padLeft(2, '0'),
    ].join();
    await secrets.write(databaseKeyName, key);
    if (await secrets.read(databaseKeyName) != key) {
      throw const DatabaseKeyException();
    }
    // Only now, so that the old diary stays when no new key can be kept.
    if (startOver) await _setAside(file);
  }
  try {
    return await _unlock(file, key);
  } on DatabaseKeyException {
    if (!startOver) rethrow;
    // The key stays for the new diary. It can also be the right one for the
    // old file, which may only be damaged.
    await _setAside(file);
    return _unlock(file, key);
  }
}

Future<AppDatabase> _unlock(File file, String key) async {
  final db = AppDatabase.encrypted(file, key);
  try {
    await db.customSelect('SELECT 1').get();
  } on Object catch (e) {
    await db.close();
    // The database runs in an isolate of its own, which wraps its errors.
    if (e is DriftRemoteException && e.remoteCause is DatabaseKeyException) {
      throw const DatabaseKeyException();
    }
    rethrow;
  }
  return db;
}

/// Opens the app with a new diary when the old one cannot be unlocked. The old
/// one is tried once more, because a missing key can come back.
Future<AppData> startNewDiary(SecretStore secrets) async {
  try {
    return await openAppData(secrets);
  } on DatabaseKeyException {
    return openAppData(secrets, startOver: true);
  }
}

/// Moves an unreadable diary aside so a new one can start. Nothing is deleted.
Future<void> _setAside(File diary) async {
  final stamp = DateTime.now().millisecondsSinceEpoch;
  // Its photos go first: no meal of a new diary names them, so they would be
  // cleared if they stayed behind.
  final photos = photosIn(diary.parent);
  if (photos.existsSync()) {
    await photos.rename(p.join(diary.parent.path, 'unreadable-$stamp-photos'));
  }
  for (final suffix in ['', '-wal', '-shm']) {
    final f = File('${diary.path}$suffix');
    if (f.existsSync()) {
      await f.rename(
        p.join(diary.parent.path, 'unreadable-$stamp-$_dbName$suffix'),
      );
    }
  }
}

/// Copies the bundled food database to a file SQLite can open.
Future<File> installPack(Directory dir, AssetBundle assets) async {
  final manifest = jsonDecode(
    await assets.loadString('assets/food/manifest.json'),
  ) as Map<String, Object?>;
  final hash = manifest['sha256']! as String;
  final target = File(p.join(dir.path, 'food-${hash.substring(0, 16)}.sqlite'));
  if (target.existsSync()) return target;

  final data = await assets.load('assets/food/core.sqlite');
  final bytes = data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes);
  if (sha256.convert(bytes).toString() != hash) {
    throw StateError('The bundled food database is damaged');
  }
  final temp = File('${target.path}.part');
  await temp.writeAsBytes(bytes, flush: true);
  await temp.rename(target.path);
  for (final old in dir.listSync().whereType<File>()) {
    final name = p.basename(old.path);
    if (name.startsWith('food-') && old.path != target.path) {
      await old.delete();
    }
  }
  return target;
}
