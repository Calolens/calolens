import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:calolens/core/db/database.dart';
import 'package:calolens/core/secrets.dart';
import 'package:calolens/features/backup/backup.dart';
import 'package:calolens/features/log/camera_hint.dart';
import 'package:calolens/features/log/meal_camera.dart';
import 'package:dio/dio.dart';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart' hide isNotNull, isNull;
import 'package:image/image.dart' as img;
import 'package:image_picker/image_picker.dart' show XFile;
import 'package:material_ui/material_ui.dart'
    show Color, ColoredBox, ValueKey, Widget;

class MemorySecrets implements SecretStore {
  final values = <String, String>{};

  @override
  Future<String?> read(String name) async => values[name];
  @override
  Future<void> write(String name, String value) async => values[name] = value;
  @override
  Future<void> delete(String name) async => values.remove(name);
}

/// A camera whose light, photo and troubles a test decides.
class FakeMealCamera implements MealCamera {
  FakeMealCamera({XFile? photo})
    : photo =
          photo ??
          XFile.fromData(img.encodeJpg(img.Image(width: 64, height: 48)));

  XFile photo;
  double? brightness = 120;
  bool hasLamp = true, isOn = false, isOpen = false;
  Object? fails, shootFails;
  int opened = 0, shots = 0, looks = 0;

  /// Opens only after this.
  Future<void>? slow;

  /// How the phone is held, from its motion sensor.
  Hold? held;

  /// How often the sensor was asked, and how many are listening now.
  int asked = 0, listening = 0;

  Stream<Hold> _feel() {
    asked++;
    late final StreamController<Hold> out;
    out = StreamController(
      onListen: () {
        listening++;
        final h = held;
        if (h == null) return unawaited(out.close());
        for (var i = 0; i < 9; i++) {
          out.add(h);
        }
      },
      onCancel: () => listening--,
    );
    return out.stream;
  }

  static const live = ValueKey('live');

  List<dynamic> get overrides => [
    mealCameraProvider.overrideWithValue(() => this),
    holdProvider.overrideWithValue(_feel),
  ];

  @override
  Future<void> open() async {
    opened++;
    await slow;
    if (fails case final f?) throw f;
    isOpen = true;
  }

  @override
  Widget view() => const ColoredBox(key: live, color: Color(0xFF446644));
  @override
  Future<double?> light() async {
    looks++;
    return brightness;
  }

  @override
  Future<XFile> shoot() async {
    shots++;
    if (shootFails case final f?) throw f;
    return photo;
  }

  @override
  Future<bool> lamp({required bool on}) async {
    isOn = on && hasLamp;
    return hasLamp;
  }

  @override
  Future<void> close() async => isOpen = false;
}

AppDatabase memoryDb() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  return AppDatabase(NativeDatabase.memory());
}

/// Made-up numbers. See tools/food_db_builder/fixture.py.
PackDatabase fixturePack() =>
    testPack(File('test/fixtures/food_fixture.sqlite'));

/// A food table whose open questions [settle] knows. It answers from another
/// thread, like in the app, and on a busy computer that takes longer.
PackDatabase testPack(File file) => PackDatabase(
  NativeDatabase.createInBackground(
    file,
    enableMigrations: false,
    setup: (raw) => raw.execute('PRAGMA query_only = ON'),
  ).interceptWith(_pack = _Asked()),
);

var _pack = _Asked();

class _Asked extends QueryInterceptor {
  int open = 0;

  Future<T> _count<T>(Future<T> Function() ask) async {
    open++;
    try {
      return await ask();
    } finally {
      open--;
    }
  }

  @override
  Future<bool> ensureOpen(QueryExecutor executor, QueryExecutorUser user) =>
      _count(() => executor.ensureOpen(user));

  @override
  Future<List<Map<String, Object?>>> runSelect(
    QueryExecutor executor,
    String statement,
    List<Object?> args,
  ) => _count(() => executor.runSelect(statement, args));
}

/// Pumps frames until nothing moves and the food table has answered. It gives
/// up after a while, so an endless spinner fails a test instead of hanging it.
Future<void> settle(WidgetTester t, {int quietFor = 4}) async {
  var frames = 0, waits = 0, quiet = 0;
  while (quiet < quietFor && frames < 150 && waits < 3000) {
    final asked = _pack.open > 0;
    asked ? waits++ : frames++;
    await t.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 5)),
    );
    await t.pump(const Duration(milliseconds: 100));
    quiet = asked || _pack.open > 0 || t.binding.hasScheduledFrame
        ? 0
        : quiet + 1;
  }
}

/// Waits for database work started inside the test's fake clock.
Future<T> finish<T>(WidgetTester t, Future<T> work) async {
  var done = false;
  work.whenComplete(() => done = true).ignore();
  for (var i = 0; i < 100 && !done; i++) {
    await settle(t);
  }
  expect(done, isTrue, reason: 'The database did not answer.');
  return work;
}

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
