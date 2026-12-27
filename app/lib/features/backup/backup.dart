import 'dart:convert';
import 'dart:io';
import 'dart:isolate';
import 'dart:math';

import 'package:cryptography/cryptography.dart';
import 'package:drift/drift.dart';
import 'package:meta/meta.dart';

import '../../core/db/database.dart';

/// The file is a magic line, one line of JSON with the key settings, then the
/// gzipped diary encrypted with AES-256-GCM. The header is authenticated too.
const _magic = 'CALOLENS-BACKUP-1';

const minPassphrase = 10;

/// OWASP's Argon2id baseline: 19 MiB, 2 passes, 1 lane.
const _memoryKiB = 19456;
const _passes = 2;

class BackupException implements Exception {
  const BackupException(this.kind);

  final BackupProblem kind;

  @override
  String toString() => 'BackupException(${kind.name})';
}

enum BackupProblem { notABackup, tooNew, wrongPassphrase, damaged }

/// True when the file starts like a backup, before its passphrase is known.
bool looksLikeBackup(Uint8List file) => ascii
    .decode(file.take(64).toList(), allowInvalid: true)
    .startsWith('CALOLENS-BACKUP-');

class RestoreResult {
  const RestoreResult({
    required this.meals,
    required this.foods,
    required this.ownFoods,
  });

  final int meals;

  /// Own foods, and changes to foods of the database.
  final int foods;
  final int ownFoods;
}

/// Settings that belong to this phone and are left out of backups. The keys of
/// the providers stay here too. Before 0.6.0 the engine was called provider.
const _localSettings = {'onboarded', 'engine', 'provider'};

class BackupService {
  BackupService(this._db);

  final AppDatabase _db;

  /// Everything except API keys, AI history, photos of meals and cached
  /// products.
  Future<Uint8List> create(String passphrase) async {
    Future<List<Map<String, Object?>>> all<T extends Table, D>(
      TableInfo<T, D> t,
    ) async => [
      for (final r in await _db.select(t).get()) (r as DataClass).toJson(),
    ];
    final data = {
      'schema': _db.schemaVersion,
      'created': DateTime.now().toUtc().toIso8601String(),
      'meals': [
        for (final m in await all(_db.meals))
          {...m, 'photoPath': null, 'aiRunId': null},
      ],
      'entries': await all(_db.mealEntries),
      'foods': await all(_db.customFoods),
      'pictures': [
        for (final p in await _db.select(_db.foodPictures).get())
          {
            'foodId': p.foodId,
            'photo': p.photo == null ? null : base64Encode(p.photo!),
            'picture': p.picture,
            'updatedAt': p.updatedAt.millisecondsSinceEpoch,
          },
      ],
      'goals': await all(_db.goals),
      'weights': await all(_db.bodyMetrics),
      'measures': await all(_db.bodyMeasures),
      'plans': await all(_db.routines),
      'workouts': await all(_db.workouts),
      'sets': await all(_db.workoutSets),
      'exercises': await all(_db.customExercises),
      'favourites': await all(_db.favourites),
      'settings': [
        for (final s in await all(_db.settings))
          if (!_localSettings.contains(s['key'])) s,
      ],
    };
    return seal(data, passphrase);
  }

  /// Locks [data] with [passphrase].
  @visibleForTesting
  Future<Uint8List> seal(Map<String, Object?> data, String passphrase) async {
    final json = jsonEncode(data);
    return _sealInBackground(json, passphrase);
  }

  /// True for a diary without meals, foods, goals, weights and training.
  Future<bool> isNew() => _db
      .customSelect(
        'SELECT EXISTS (SELECT 1 FROM meals UNION ALL SELECT 1 FROM '
        'custom_foods UNION ALL SELECT 1 FROM goals UNION ALL SELECT 1 FROM '
        'body_metrics UNION ALL SELECT 1 FROM body_measures UNION ALL '
        'SELECT 1 FROM workouts UNION ALL SELECT 1 FROM routines) AS used',
      )
      .map((r) => !r.read<bool>('used'))
      .getSingle();

  /// Merges a backup into the diary. For meals and foods in both places, the
  /// one changed last wins. Nothing is deleted. Settings are replaced only in a
  /// new diary, so that one in use keeps its own.
  Future<RestoreResult> restore(Uint8List file, String passphrase) async {
    final json = await _openInBackground(file, passphrase);
    final Map<String, Object?> data;
    final List<MealRow> meals;
    final List<MealEntryRow> entries;
    final List<CustomFoodRow> foods;
    final List<FoodPictureRow> pictures;
    final List<GoalRow> goals;
    final List<BodyMetricRow> weights;
    final List<BodyMeasureRow> measures;
    final List<RoutineRow> plans;
    final List<WorkoutRow> workouts;
    final List<WorkoutSetRow> sets;
    final List<CustomExerciseRow> exercises;
    final List<FavouriteRow> favourites;
    final List<SettingRow> settings;
    try {
      data = jsonDecode(json) as Map<String, Object?>;
      if ((data['schema']! as int) > _db.schemaVersion) {
        throw const BackupException(BackupProblem.tooNew);
      }
      List<T> read<T>(String k, T Function(Map<String, Object?>) f) => [
        for (final r in data[k]! as List<Object?>)
          f(r! as Map<String, Object?>),
      ];
      meals = read('meals', MealRow.fromJson);
      entries = read('entries', MealEntryRow.fromJson);
      foods = read('foods', CustomFoodRow.fromJson);
      goals = read('goals', GoalRow.fromJson);
      weights = read('weights', BodyMetricRow.fromJson);
      favourites = read('favourites', FavouriteRow.fromJson);
      // Backups of versions before 0.8.0 have none of these.
      List<T> readNew<T>(String k, T Function(Map<String, Object?>) f) =>
          data.containsKey(k) ? read(k, f) : [];
      measures = readNew('measures', BodyMeasureRow.fromJson);
      plans = readNew('plans', RoutineRow.fromJson);
      workouts = readNew('workouts', WorkoutRow.fromJson);
      sets = readNew('sets', WorkoutSetRow.fromJson);
      exercises = readNew('exercises', CustomExerciseRow.fromJson);
      pictures = readNew('pictures', _picture);
      settings = read('settings', SettingRow.fromJson);
    } on BackupException {
      rethrow;
    } on Object {
      throw const BackupException(BackupProblem.damaged);
    }

    // All or nothing, so a bad file cannot leave half a diary.
    return _db.transaction(() async {
      final fresh = await isNew();
      final mine = {for (final m in await _db.select(_db.meals).get()) m.id: m};
      final myFoods = {
        for (final f in await _db.select(_db.customFoods).get())
          f.id: f.updatedAt,
      };
      final myPictures = {
        for (final p in await _db.select(_db.foodPictures).get())
          p.foodId: p.updatedAt,
      };
      final takeMeals = {
        for (final m in meals)
          if (mine[m.id]?.updatedAt.isBefore(m.updatedAt) ?? true) m.id: m,
      };
      final takeFoods = [
        for (final f in foods)
          if (myFoods[f.id]?.isBefore(f.updatedAt) ?? true) f,
      ];
      for (final m in takeMeals.values) {
        // A backup has no photos and no AI history, so this phone's stay. All
        // else is replaced, also by nothing: a note may have been deleted.
        final row = m
            .copyWith(
              photoPath: Value(mine[m.id]?.photoPath),
              aiRunId: Value(mine[m.id]?.aiRunId),
            )
            .toCompanion(false);
        await _db.into(_db.meals).insertOnConflictUpdate(row);
        await (_db.delete(
          _db.mealEntries,
        )..where((t) => t.mealId.equals(m.id))).go();
      }
      final myWorkouts = {
        for (final w in await _db.select(_db.workouts).get()) w.id: w.updatedAt,
      };
      final takeWorkouts = {
        for (final w in workouts)
          if (myWorkouts[w.id]?.isBefore(w.updatedAt) ?? true) w.id: w,
      };
      for (final id in takeWorkouts.keys) {
        await (_db.delete(_db.workouts)..where((t) => t.id.equals(id))).go();
      }
      final follows = (await _db.select(_db.routines).get()).any(
        (r) => r.active,
      );
      await _db.batch((b) {
        b
          ..insertAll(_db.workouts, takeWorkouts.values)
          ..insertAll(_db.workoutSets, [
            for (final s in sets)
              if (takeWorkouts.containsKey(s.workoutId)) s,
          ])
          // Only one plan is followed, and the one of this phone stays.
          ..insertAll(_db.routines, [
            for (final p in plans) p.copyWith(active: p.active && !follows),
          ], mode: InsertMode.insertOrIgnore)
          ..insertAll(
            _db.customExercises,
            exercises,
            mode: InsertMode.insertOrIgnore,
          )
          ..insertAll(
            _db.bodyMeasures,
            measures,
            mode: InsertMode.insertOrIgnore,
          )
          ..insertAll(_db.mealEntries, [
            for (final e in entries)
              if (takeMeals.containsKey(e.mealId)) e,
          ])
          ..insertAll(
            _db.customFoods,
            takeFoods,
            mode: InsertMode.insertOrReplace,
          )
          ..insertAll(_db.foodPictures, [
            for (final p in pictures)
              if (myPictures[p.foodId]?.isBefore(p.updatedAt) ?? true) p,
          ], mode: InsertMode.insertOrReplace)
          ..insertAll(_db.goals, goals, mode: InsertMode.insertOrIgnore)
          ..insertAll(_db.bodyMetrics, weights, mode: InsertMode.insertOrIgnore)
          ..insertAll(
            _db.favourites,
            favourites,
            mode: InsertMode.insertOrIgnore,
          )
          ..insertAll(
            _db.settings,
            [
              for (final s in settings)
                if (!_localSettings.contains(s.key)) s,
            ],
            mode: fresh
                ? InsertMode.insertOrReplace
                : InsertMode.insertOrIgnore,
          );
      });
      return RestoreResult(
        meals: takeMeals.length,
        foods: takeFoods.length,
        ownFoods: takeFoods.where((f) => f.id.startsWith('user:')).length,
      );
    });
  }
}

FoodPictureRow _picture(Map<String, Object?> m) => FoodPictureRow(
  foodId: m['foodId']! as String,
  photo: switch (m['photo']) {
    null => null,
    final photo => base64Decode(photo as String),
  },
  picture: m['picture'] as String?,
  updatedAt: DateTime.fromMillisecondsSinceEpoch(m['updatedAt']! as int),
);

// Key stretching is slow on purpose, so it runs off the UI thread. These are
// top-level because a closure in the service would try to send the database.
Future<Uint8List> _sealInBackground(String json, String passphrase) =>
    Isolate.run(() => sealBackup(json, passphrase));

Future<String> _openInBackground(Uint8List file, String passphrase) =>
    Isolate.run(() => openBackup(file, passphrase));

Future<SecretKey> _deriveKey(
  String passphrase,
  List<int> salt,
  int memory,
  int passes,
) => Argon2id(
  parallelism: 1,
  memory: memory,
  iterations: passes,
  hashLength: 32,
).deriveKey(secretKey: SecretKey(utf8.encode(passphrase)), nonce: salt);

Future<Uint8List> sealBackup(String json, String passphrase) async {
  final random = Random.secure();
  List<int> bytes(int n) => [for (var i = 0; i < n; i++) random.nextInt(256)];
  final salt = bytes(16), nonce = bytes(12);
  final header = utf8.encode(
    '$_magic\n${jsonEncode({'kdf': 'argon2id', 'memoryKiB': _memoryKiB, 'passes': _passes, 'salt': base64Encode(salt), 'nonce': base64Encode(nonce)})}\n',
  );
  final box = await AesGcm.with256bits().encrypt(
    gzip.encode(utf8.encode(json)),
    secretKey: await _deriveKey(passphrase, salt, _memoryKiB, _passes),
    nonce: nonce,
    aad: header,
  );
  return Uint8List.fromList([...header, ...box.cipherText, ...box.mac.bytes]);
}

Future<String> openBackup(Uint8List file, String passphrase) async {
  final first = file.indexOf(10);
  final second = first < 0 ? -1 : file.indexOf(10, first + 1);
  if (first < 0 ||
      first > 40 ||
      second < 0 ||
      second > 1000 ||
      file.length < second + 17) {
    throw const BackupException(BackupProblem.notABackup);
  }
  final int memory, passes;
  final List<int> salt, nonce;
  try {
    final magic = ascii.decode(file.sublist(0, first));
    if (magic != _magic) {
      throw BackupException(
        magic.startsWith('CALOLENS-BACKUP-')
            ? BackupProblem.tooNew
            : BackupProblem.notABackup,
      );
    }
    final h = jsonDecode(
      utf8.decode(file.sublist(first + 1, second)),
    ) as Map<String, Object?>;
    memory = h['memoryKiB']! as int;
    passes = h['passes']! as int;
    salt = base64Decode(h['salt']! as String);
    nonce = base64Decode(h['nonce']! as String);
  } on FormatException {
    throw const BackupException(BackupProblem.notABackup);
  } on TypeError {
    throw const BackupException(BackupProblem.notABackup);
  }
  // A crafted file must not be able to use up the phone's memory or battery.
  if (memory < 8 ||
      memory > 65536 ||
      passes < 1 ||
      passes > 10 ||
      salt.length != 16 ||
      nonce.length != 12) {
    throw const BackupException(BackupProblem.notABackup);
  }
  final List<int> clear;
  try {
    clear = await AesGcm.with256bits().decrypt(
      SecretBox(
        file.sublist(second + 1, file.length - 16),
        nonce: nonce,
        mac: Mac(file.sublist(file.length - 16)),
      ),
      secretKey: await _deriveKey(passphrase, salt, memory, passes),
      aad: file.sublist(0, second + 1),
    );
  } on SecretBoxAuthenticationError {
    // A wrong passphrase and a changed file look the same.
    throw const BackupException(BackupProblem.wrongPassphrase);
  }
  try {
    return utf8.decode(gzip.decode(clear));
  } on FormatException {
    throw const BackupException(BackupProblem.damaged);
  }
}
