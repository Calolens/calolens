import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:food_core/food_core.dart';

part 'database.g.dart';

mixin NutrientColumns on Table {
  RealColumn get kcal => real()();
  RealColumn get protein => real()();
  RealColumn get carbs => real()();
  RealColumn get fat => real()();
  RealColumn get fiber => real().nullable()();
  RealColumn get sugar => real().nullable()();
  RealColumn get satFat => real().nullable()();
  RealColumn get sodiumMg => real().nullable()();
}

/// Foods the user typed in, and AI estimates the user accepted. Also changed
/// and hidden foods of the food database, under the ID they have there.
@DataClassName('CustomFoodRow')
class CustomFoods extends Table with NutrientColumns {
  TextColumn get id => text()();
  TextColumn get source => text()();
  TextColumn get name => text()();
  TextColumn get brand => text().nullable()();
  TextColumn get servingsJson => text().withDefault(const Constant('[]'))();

  /// Hidden from every list and search.
  BoolColumn get archived => boolean().withDefault(const Constant(false))();
  DateTimeColumn get updatedAt => dateTime()();

  /// A `FoodKind`. Null to go by the name.
  TextColumn get kind => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

/// The picture someone chose for a food: a photo of their own, one of the
/// pictures of the app, or neither to show only the sign.
@DataClassName('FoodPictureRow')
class FoodPictures extends Table {
  TextColumn get foodId => text()();
  BlobColumn get photo => blob().nullable()();
  TextColumn get picture => text().nullable()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {foodId};
}

/// Cached Open Food Facts products. Kept apart from every other food because
/// the ODbL licence has share-alike terms.
@DataClassName('OffProductRow')
class OffProducts extends Table with NutrientColumns {
  TextColumn get barcode => text()();
  TextColumn get name => text()();
  TextColumn get brand => text().nullable()();
  RealColumn get servingGrams => real().nullable()();
  DateTimeColumn get fetchedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {barcode};
}

@DataClassName('MealRow')
class Meals extends Table {
  TextColumn get id => text()();
  DateTimeColumn get loggedAt => dateTime()();

  /// The local calendar day, `yyyy-MM-dd`, so travel never moves old meals.
  TextColumn get day => text()();
  TextColumn get slot => text()();
  TextColumn get note => text().nullable()();
  TextColumn get photoPath => text().nullable()();
  TextColumn get aiRunId => text().nullable()();
  TextColumn get summary => text().nullable()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

/// One food in a meal. Nutrients are copied here when saved, so later changes
/// to a food never rewrite history.
@DataClassName('MealEntryRow')
class MealEntries extends Table with NutrientColumns {
  TextColumn get id => text()();
  TextColumn get mealId =>
      text().references(Meals, #id, onDelete: KeyAction.cascade)();
  IntColumn get position => integer()();
  TextColumn get foodId => text()();
  TextColumn get foodSource => text()();
  TextColumn get foodName => text()();
  RealColumn get grams => real()();
  RealColumn get quantity => real()();
  TextColumn get unit => text()();
  TextColumn get fatLevel => text().nullable()();

  /// How the item got here: manual, search, barcode, text, voice, photo or
  /// quickMatch.
  TextColumn get origin => text()();
  TextColumn get basis => text()();
  RealColumn get confidence => real().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

/// One request to an AI provider, kept so the user can see what was sent where.
@DataClassName('AiRunRow')
class AiRuns extends Table {
  TextColumn get id => text()();
  TextColumn get kind => text()();
  TextColumn get providerId => text()();
  TextColumn get model => text()();
  TextColumn get promptVersion => text().nullable()();
  IntColumn get latencyMs => integer()();
  IntColumn get inputTokens => integer().nullable()();
  IntColumn get outputTokens => integer().nullable()();
  RealColumn get costInr => real().nullable()();
  BoolColumn get success => boolean()();
  TextColumn get rawResponse => text().nullable()();
  BoolColumn get edited => boolean().withDefault(const Constant(false))();
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('CorrectionRow')
class Corrections extends Table {
  TextColumn get id => text()();
  TextColumn get aiRunId => text()();
  TextColumn get field => text()();
  TextColumn get aiValue => text().nullable()();
  TextColumn get userValue => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('GoalRow')
class Goals extends Table {
  TextColumn get startDay => text()();
  RealColumn get kcal => real()();
  RealColumn get protein => real()();
  RealColumn get carbs => real()();
  RealColumn get fat => real()();
  TextColumn get method => text()();

  /// Days of the week that get more carbs because of training. Null when every
  /// day has the same goal.
  IntColumn get trainingDays => integer().nullable()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {startDay};
}

@DataClassName('BodyMetricRow')
class BodyMetrics extends Table {
  TextColumn get day => text()();
  RealColumn get weightKg => real()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {day};
}

/// Tape measures in cm, and body fat as a share of the weight. Never sent
/// anywhere.
@DataClassName('BodyMeasureRow')
class BodyMeasures extends Table {
  TextColumn get day => text()();
  RealColumn get waist => real().nullable()();
  RealColumn get hips => real().nullable()();
  RealColumn get neck => real().nullable()();
  RealColumn get bodyFat => real().nullable()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {day};
}

/// A plan with one or more workouts that take turns.
@DataClassName('RoutineRow')
class Routines extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();

  /// The workouts and their exercises, see `Plan` in `training_core`.
  TextColumn get sessionsJson => text()();

  /// The days it is meant for, Monday is bit 0.
  IntColumn get weekdays => integer().withDefault(const Constant(0))();

  /// The one that is followed now.
  BoolColumn get active => boolean().withDefault(const Constant(false))();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('WorkoutRow')
class Workouts extends Table {
  TextColumn get id => text()();

  /// The local calendar day, as for meals.
  TextColumn get day => text()();
  TextColumn get name => text()();
  TextColumn get routineId => text().nullable()();

  /// Which workout of the plan it was.
  IntColumn get session => integer().nullable()();
  DateTimeColumn get startedAt => dateTime()();

  /// Null while it is going on.
  DateTimeColumn get endedAt => dateTime().nullable()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

/// One set, planned or done. A set is stored the moment it is finished.
@DataClassName('WorkoutSetRow')
class WorkoutSets extends Table {
  TextColumn get id => text()();
  TextColumn get workoutId =>
      text().references(Workouts, #id, onDelete: KeyAction.cascade)();
  TextColumn get exerciseId => text()();

  /// Copied, so that a renamed exercise never rewrites history.
  TextColumn get exerciseName => text()();

  /// The place of the exercise in the workout, then of the set in it.
  IntColumn get exercise => integer()();
  IntColumn get position => integer()();
  RealColumn get kg => real().nullable()();
  IntColumn get reps => integer().nullable()();
  RealColumn get minutes => real().nullable()();

  /// The range of repetitions the plan asks for.
  IntColumn get low => integer().nullable()();
  IntColumn get high => integer().nullable()();
  DateTimeColumn get doneAt => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('CustomExerciseRow')
class CustomExercises extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get muscle => text()();
  TextColumn get kind => text()();
  BoolColumn get archived => boolean().withDefault(const Constant(false))();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('FavouriteRow')
class Favourites extends Table {
  TextColumn get foodId => text()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {foodId};
}

@DataClassName('SettingRow')
class Settings extends Table {
  TextColumn get key => text()();
  TextColumn get value => text()();

  @override
  Set<Column> get primaryKey => {key};
}

/// Provider choices. API keys are never stored here, only in the Keystore.
@DataClassName('ProviderConfigRow')
class ProviderConfigs extends Table {
  TextColumn get id => text()();
  TextColumn get baseUrl => text().nullable()();
  TextColumn get modelsJson => text().withDefault(const Constant('{}'))();
  DateTimeColumn get consentedAt => dateTime().nullable()();
  IntColumn get consentVersion => integer().nullable()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

@DriftDatabase(
  tables: [
    CustomFoods,
    FoodPictures,
    OffProducts,
    Meals,
    MealEntries,
    AiRuns,
    Corrections,
    Goals,
    BodyMetrics,
    BodyMeasures,
    Routines,
    Workouts,
    WorkoutSets,
    CustomExercises,
    Favourites,
    Settings,
    ProviderConfigs,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.e);

  /// Opens [file] encrypted with [hexKey]. Throws [DatabaseKeyException] when
  /// the key does not fit, and never falls back to an unencrypted file.
  factory AppDatabase.encrypted(File file, String hexKey) {
    if (!RegExp(r'^[0-9a-f]{64}$').hasMatch(hexKey)) {
      throw ArgumentError('The database key must be 64 hex characters');
    }
    return AppDatabase(
      NativeDatabase.createInBackground(
        file,
        setup: (raw) {
          // Plain SQLite ignores `PRAGMA key`, so check for the cipher first.
          if (raw.select('PRAGMA cipher').isEmpty) {
            throw StateError('SQLite was built without encryption');
          }
          raw.execute("PRAGMA key = '$hexKey'");
          try {
            raw.select('SELECT count(*) FROM sqlite_master');
          } on SqliteException catch (e) {
            // A full or busy phone gives other codes, and the key still fits.
            const corrupt = 11, notADatabase = 26;
            if (e.resultCode != corrupt && e.resultCode != notADatabase) {
              rethrow;
            }
            throw const DatabaseKeyException();
          }
          raw
            ..execute('PRAGMA journal_mode = WAL')
            ..execute('PRAGMA foreign_keys = ON');
        },
      ),
    );
  }

  /// 2 came with 0.8.0: training, tape measures and carbs by training day.
  /// 3 came with 0.9.0: kinds and pictures of foods.
  @override
  int get schemaVersion => 3;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();
      await customStatement('CREATE INDEX meals_day ON meals (day)');
      await customStatement(
        'CREATE INDEX entries_meal ON meal_entries (meal_id)',
      );
      await customStatement(
        'CREATE INDEX entries_food ON meal_entries (food_id)',
      );
      await _trainingIndexes();
    },
    // One transaction, so that an update that stops halfway changes nothing.
    onUpgrade: (m, from, to) => transaction(() async {
      if (from < 2) {
        await m.addColumn(goals, goals.trainingDays);
        for (final t in <TableInfo<Table, dynamic>>[
          bodyMeasures,
          routines,
          workouts,
          workoutSets,
          customExercises,
        ]) {
          await m.createTable(t);
        }
        await _trainingIndexes();
      }
      if (from < 3) {
        await m.addColumn(customFoods, customFoods.kind);
        await m.createTable(foodPictures);
      }
    }),
    beforeOpen: (_) => customStatement('PRAGMA foreign_keys = ON'),
  );

  Future<void> _trainingIndexes() async {
    await customStatement('CREATE INDEX workouts_day ON workouts (day)');
    await customStatement(
      'CREATE INDEX sets_workout ON workout_sets (workout_id)',
    );
    await customStatement(
      'CREATE INDEX sets_exercise ON workout_sets (exercise_id)',
    );
  }
}

/// The database exists but the stored key cannot open it.
class DatabaseKeyException implements Exception {
  const DatabaseKeyException();

  @override
  String toString() => 'The diary could not be unlocked with the stored key';
}

/// The bundled, read-only food database.
///
/// It holds only public data, so it is not encrypted.
@DriftDatabase()
class PackDatabase extends _$PackDatabase {
  PackDatabase(super.e);

  factory PackDatabase.open(File file) => PackDatabase(
    NativeDatabase.createInBackground(
      file,
      enableMigrations: false,
      setup: (raw) => raw.execute('PRAGMA query_only = ON'),
    ),
  );

  @override
  int get schemaVersion => 1;
}

/// Conversions between rows and the domain types in `food_core`.
extension CustomFoodToDomain on CustomFoodRow {
  Food toFood(List<Serving> servings) => Food(
    id: id,
    source: FoodSource.parse(source),
    name: name,
    brand: brand,
    servings: servings,
    ownKind: FoodKind.values.where((k) => k.name == kind).firstOrNull,
    per100g: Nutrients(
      kcal: kcal,
      protein: protein,
      carbs: carbs,
      fat: fat,
      fiber: fiber,
      sugar: sugar,
      satFat: satFat,
      sodiumMg: sodiumMg,
    ),
  );
}

extension OffProductToDomain on OffProductRow {
  Food toFood() => Food(
    id: 'off:$barcode',
    source: FoodSource.off,
    name: name,
    brand: brand,
    servings: [
      if (servingGrams != null) Serving(PortionUnit.serving, servingGrams!),
    ],
    per100g: Nutrients(
      kcal: kcal,
      protein: protein,
      carbs: carbs,
      fat: fat,
      fiber: fiber,
      sugar: sugar,
      satFat: satFat,
      sodiumMg: sodiumMg,
    ),
  );
}

extension EntryNutrients on MealEntryRow {
  Nutrients get nutrients => Nutrients(
    kcal: kcal,
    protein: protein,
    carbs: carbs,
    fat: fat,
    fiber: fiber,
    sugar: sugar,
    satFat: satFat,
    sodiumMg: sodiumMg,
  );
}
