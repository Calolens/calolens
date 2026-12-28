import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:calolens/core/db/database.dart';
import 'package:calolens/core/secrets.dart';
import 'package:calolens/features/backup/backup.dart';
import 'package:dio/dio.dart';
import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

class MemorySecrets implements SecretStore {
  final values = <String, String>{};

  @override
  Future<String?> read(String name) async => values[name];
  @override
  Future<void> write(String name, String value) async => values[name] = value;
  @override
  Future<void> delete(String name) async => values.remove(name);
}

AppDatabase memoryDb() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  return AppDatabase(NativeDatabase.memory());
}

/// Made-up numbers. See tools/food_db_builder/fixture.py.
PackDatabase fixturePack() =>
    PackDatabase.open(File('test/fixtures/food_fixture.sqlite'));

/// Pretends to be an AI provider. Replies are given per path, in order. A
/// number replies with that status and an error.
class FakeAi implements HttpClientAdapter {
  FakeAi(this.replies);

  final Map<String, List<Object>> replies;
  final _bodies = <String, List<String>>{};
  int get calls => _bodies.values.fold(0, (a, b) => a + b.length);

  Map<String, Object?> sent(String path) =>
      jsonDecode(_bodies[path]!.last) as Map<String, Object?>;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? stream,
    Future<void>? cancel,
  ) async {
    final bytes = <int>[];
    await stream?.forEach(bytes.addAll);
    (_bodies[options.path] ??= []).add(
      utf8.decode(bytes, allowMalformed: true),
    );
    final list = replies[options.path];
    if (list == null || list.isEmpty) {
      throw StateError('Unexpected call to ${options.path}');
    }
    final r = list.length == 1 ? list.first : list.removeAt(0);
    return ResponseBody.fromString(
      jsonEncode(r is int ? {'error': 'failed'} : r),
      r is int ? r : 200,
      headers: {
        Headers.contentTypeHeader: ['application/json'],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

/// Pretends to be the internet for pictures. [answer] gives the reply to an
/// address: text, bytes or a status. Without an answer the phone is offline.
class FakeWeb implements HttpClientAdapter {
  FakeWeb([this.answer]);

  final Object? Function(Uri address)? answer;
  final asked = <Uri>[];

  Dio get dio => Dio()..httpClientAdapter = this;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? stream,
    Future<void>? cancel,
  ) async {
    asked.add(options.uri);
    return switch (answer?.call(options.uri)) {
      final String s => ResponseBody.fromString(
        s,
        200,
        headers: {
          Headers.contentTypeHeader: ['application/json'],
        },
      ),
      final List<int> b => ResponseBody.fromBytes(b, 200),
      final int status => ResponseBody.fromString('', status),
      _ => throw const SocketException('offline'),
    };
  }

  @override
  void close({bool force = false}) {}
}

/// A folder that is gone after the test.
Directory testFolder() {
  final dir = Directory.systemTemp.createTempSync('calolens');
  addTearDown(() {
    if (dir.existsSync()) dir.deleteSync(recursive: true);
  });
  return dir;
}

/// A backup of [db], locked when there is a [passphrase]. With [photos], the
/// folder of the photos of meals, those come along.
Future<File> backupOf(
  AppDatabase db, {
  String? passphrase,
  Directory? photos,
}) async {
  final dir = testFolder(), file = File('${dir.path}/backup');
  await BackupService(
    db,
    photos ?? dir,
  ).save(file, passphrase: passphrase, withPhotos: photos != null);
  return file;
}

Future<RestoreResult> restoreInto(
  AppDatabase db,
  File file, {
  String? passphrase,
  Directory? photos,
}) => BackupService(
  db,
  photos ?? testFolder(),
).restore(file, passphrase: passphrase);
