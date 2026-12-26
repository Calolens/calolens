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

/// Foods the user typed in, and AI estimates the user accepted.
@DataClassName('CustomFoodRow')
class CustomFoods extends Table with NutrientColumns {
  TextColumn get id => text()();
  TextColumn get source => text()();
  TextColumn get name => text()();
  TextColumn get brand => text().nullable()();
  TextColumn get servingsJson => text().withDefault(const Constant('[]'))();
  BoolColumn get archived => boolean().withDefault(const Constant(false))();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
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
    OffProducts,
    Meals,
    MealEntries,
    AiRuns,
    Corrections,
    Goals,
    BodyMetrics,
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

  @override
  int get schemaVersion => 1;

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
    },
    beforeOpen: (_) => customStatement('PRAGMA foreign_keys = ON'),
  );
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
