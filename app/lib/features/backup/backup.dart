import 'dart:convert';
import 'dart:io';

import 'package:drift/drift.dart';
import 'package:path/path.dart' as p;
import 'package:uuid/uuid.dart';

import '../../core/db/database.dart';
import 'backup_file.dart';

export 'backup_file.dart' show BackupException, BackupProblem, isLocked;

const minPassphrase = 10;

class RestoreResult {
  const RestoreResult({
    required this.meals,
    required this.foods,
    required this.ownFoods,
    this.photos = 0,
  });

  final int meals;

  /// Photos that are back beside their meals.
  final int photos;

  /// Own foods, and changes to foods of the database.
  final int foods;
  final int ownFoods;
}

/// Settings that belong to this phone and are left out of backups. The keys of
/// the providers stay here too. Before 0.6.0 the engine was called provider.
const _localSettings = {
  'onboarded',
  'start_page',
  'engine',
  'provider',
  'log_tip',
  'reminders',
  'last_backup',
};

class BackupService {
  /// [photos] is the folder with the photos of meals.
  BackupService(this._db, this._photos);

  final AppDatabase _db;
  final Directory _photos;

  Future<List<(MealRow, File)>> _kept() async => [
    for (final m
        in await (_db.select(_db.meals)
              ..where((t) => t.photoPath.isNotNull())
              ..orderBy([(t) => OrderingTerm.asc(t.loggedAt)]))
            .get())
      if (_photo(m.photoPath!) case final f when f.existsSync()) (m, f),
  ];

  File _photo(String path) => File(p.join(_photos.path, p.basename(path)));

  /// How many photos of meals there are, and how many bytes they need.
  Future<(int, int)> photos() async {
    final all = await _kept();
    var bytes = 0;
    for (final (_, f) in all) {
      bytes += await f.length();
    }
    return (all.length, bytes);
  }

  /// Writes a backup to [to]: everything except API keys and AI history. It is
  /// locked when there is a [passphrase]. The photos of meals come along when
  /// asked for.
  Future<void> save(
    File to, {
    String? passphrase,
    bool withPhotos = false,
    void Function(double)? onProgress,
  }) async {
    final taken = <String>{};
    final photos = {
      if (withPhotos)
        for (final (m, f) in await _kept())
          m.id: (
            name: photoName(m.day, m.slot, taken),
            file: f,
            taken: m.loggedAt,
          ),
    };
    await writeBackup(
      to,
      json: jsonEncode(
        await _data({for (final e in photos.entries) e.key: e.value.name}),
      ),
      photos: [...photos.values],
      passphrase: passphrase,
      onProgress: onProgress,
    );
  }

  Future<Map<String, Object?>> _data(Map<String, String> photos) async {
    Future<List<Map<String, Object?>>> all<T extends Table, D>(
      TableInfo<T, D> t,
    ) async => [
      for (final r in await _db.select(t).get()) (r as DataClass).toJson(),
    ];
    return {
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
      'products': await all(_db.offProducts),
      // Which photo belongs to which meal.
      'photos': photos,
    };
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
  /// new diary, so that one in use keeps its own. A meal without a photo gets
  /// the one from the backup, and a photo that is here stays.
  Future<RestoreResult> restore(
    File file, {
    String? passphrase,
    void Function(double)? onProgress,
  }) async {
    final opened = await readBackup(file, passphrase);
    final json = opened.json;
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
    final List<OffProductRow> products;
    final Map<String, String> photos;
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
      // And versions before 0.12.0 none of these.
      products = readNew('products', OffProductRow.fromJson);
      photos = switch (data['photos']) {
        null => const {},
        final all => Map<String, String>.from(all as Map<String, Object?>),
      };
    } on BackupException {
      rethrow;
    } on Object {
      throw const BackupException(BackupProblem.damaged);
    }

    // All or nothing, so a bad file cannot leave half a diary. [found] has the
    // photos that were copied, by the ID of their meal.
    Future<RestoreResult> merge(
      Map<String, File> found,
    ) => _db.transaction(() async {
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
        // A backup has no AI history, so this phone's stays, and so does its
        // photo. All else is replaced, also by nothing: a note may have been
        // deleted.
        final row = m
            .copyWith(
              photoPath: Value(found[m.id]?.path ?? mine[m.id]?.photoPath),
              aiRunId: Value(mine[m.id]?.aiRunId),
            )
            .toCompanion(false);
        await _db.into(_db.meals).insertOnConflictUpdate(row);
        await (_db.delete(
          _db.mealEntries,
        )..where((t) => t.mealId.equals(m.id))).go();
      }
      for (final MapEntry(key: id, value: photo) in found.entries) {
        if (takeMeals.containsKey(id)) continue;
        await (_db.update(_db.meals)..where((t) => t.id.equals(id))).write(
          MealsCompanion(photoPath: Value(photo.path)),
        );
      }
      final myProducts = {
        for (final x in await _db.select(_db.offProducts).get())
          x.barcode: x.fetchedAt,
      };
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
          ..insertAll(_db.offProducts, [
            for (final x in products)
              if (myProducts[x.barcode]?.isBefore(x.fetchedAt) ?? true) x,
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
        photos: found.length,
        foods: takeFoods.length,
        ownFoods: takeFoods.where((f) => f.id.startsWith('user:')).length,
      );
    });

    // The photos come first, so that no meal ever names one that is not there.
    // They get names of this phone, whatever the file says.
    final here = {
      if (photos.isNotEmpty)
        for (final (m, _) in await _kept()) m.id,
    };
    final wanted = {
      for (final m in meals)
        if (photos[m.id] case final name? when !here.contains(m.id))
          m.id: (name, File(p.join(_photos.path, '${const Uuid().v4()}.jpg'))),
    };
    if (wanted.isEmpty) return merge(const {});
    await _photos.create(recursive: true);
    try {
      await readPhotos(file, opened, {
        for (final (name, to) in wanted.values) name: to,
      }, onProgress: onProgress);
      return await merge({
        for (final MapEntry(key: id, value: (_, to)) in wanted.entries)
          if (to.existsSync()) id: to,
      });
    } on Object {
      for (final (_, to) in wanted.values) {
        if (to.existsSync()) to.deleteSync();
      }
      rethrow;
    }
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
