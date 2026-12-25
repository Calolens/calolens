import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:calolens/core/db/database.dart';
import 'package:calolens/core/secrets.dart';
import 'package:dio/dio.dart';
import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';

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
