import 'dart:io';

import 'package:drift/drift.dart';
import 'package:food_core/food_core.dart';
import 'package:intl/intl.dart';
import 'package:path/path.dart' as p;
import 'package:training_core/training_core.dart';
import 'package:uuid/uuid.dart';

import 'db/database.dart';
import 'temp_files.dart';

enum MealSlot {
  breakfast,
  lunch,
  snack,
  dinner;

  static MealSlot parse(String s) =>
      values.firstWhere((v) => v.name == s, orElse: () => snack);

  static MealSlot at(DateTime t) => switch (t.hour) {
    >= 4 && < 11 => breakfast,
    >= 11 && < 16 => lunch,
    >= 16 && < 19 => snack,
    _ => dinner,
  };
}

final _dayFormat = DateFormat('yyyy-MM-dd', 'en_US');

/// A calendar day as stored in the database.
String dayKey(DateTime d) => _dayFormat.format(d);

/// Adds calendar days, which stays correct across daylight saving changes.
DateTime addDays(DateTime d, int n) => DateTime(d.year, d.month, d.day + n);

/// A saved meal with its entries.
class Meal {
  const Meal(this.row, this.entries);

  final MealRow row;
  final List<MealEntryRow> entries;

  MealSlot get slot => MealSlot.parse(row.slot);
  Nutrients get total => sumNutrients(entries.map((e) => e.nutrients));
}

Nutrients sumNutrients(Iterable<Nutrients> all) =>
    all.isEmpty ? Nutrients.zero : all.reduce((a, b) => a + b);

/// A weight in kg outside of these is a slip of the finger.
const leastKg = 25.0, mostKg = 400.0;

/// Where the kept photos of meals are.
Directory photosIn(Directory app) => Directory(p.join(app.path, 'photos'));

/// Where a backup is while it is written or read.
Directory backupsIn(Directory app) => Directory(p.join(app.path, 'backup'));

/// The photo kept under [path]. Only its name counts, because the folder of
/// the app can move.
File photoFile(Directory app, String path) =>
    File(p.join(photosIn(app).path, p.basename(path)));

class DiaryRepository {
  DiaryRepository(this._db);

  final AppDatabase _db;

  Stream<List<Meal>> watchDay(DateTime day) => _watch(
    _db.meals.day.equals(dayKey(day)),
    OrderingTerm.asc(_db.meals.loggedAt),
  );

  /// The meals that have a photo, the newest first.
  Stream<List<Meal>> watchPhotos() => _watch(
    _db.meals.photoPath.isNotNull(),
    OrderingTerm.desc(_db.meals.loggedAt),
  );

  Stream<bool> watchHasPhotos() =>
      (_db.select(_db.meals)
            ..where((t) => t.photoPath.isNotNull())
            ..limit(1))
          .watch()
          .map((rows) => rows.isNotEmpty);

  Stream<List<Meal>> _watch(Expression<bool> which, OrderingTerm order) {
    final query =
        _db.select(_db.meals).join([
            leftOuterJoin(
              _db.mealEntries,
              _db.mealEntries.mealId.equalsExp(_db.meals.id),
            ),
          ])
          ..where(which)
          ..orderBy([order, OrderingTerm.asc(_db.mealEntries.position)]);
    return query.watch().map((rows) {
      final meals = <String, Meal>{};
      for (final r in rows) {
        final m = r.readTable(_db.meals);
        final e = r.readTableOrNull(_db.mealEntries);
        final meal = meals.putIfAbsent(m.id, () => Meal(m, []));
        if (e != null) meal.entries.add(e);
      }
      return meals.values.toList();
    });
  }

  Future<List<Meal>> day(DateTime day) => watchDay(day).first;

  Future<Meal?> meal(String id) async {
    final row = await (_db.select(
      _db.meals,
    )..where((t) => t.id.equals(id))).getSingleOrNull();
    if (row == null) return null;
    final entries =
        await (_db.select(_db.mealEntries)
              ..where((t) => t.mealId.equals(id))
              ..orderBy([(t) => OrderingTerm.asc(t.position)]))
            .get();
    return Meal(row, entries);
  }

  /// Creates or replaces a meal and all of its entries. What the new meal does
  /// not have, such as a summary, is emptied too.
  Future<void> save(Meal meal) => _db.transaction(() async {
    final row = meal.row.toCompanion(false);
    await _db.into(_db.meals).insert(row, onConflict: DoUpdate((_) => row));
    await (_db.delete(
      _db.mealEntries,
    )..where((t) => t.mealId.equals(meal.row.id))).go();
    await _db.batch((b) => b.insertAll(_db.mealEntries, meal.entries));
  });

  /// Keeps the [summary] of [meal], unless the meal changed while it was
  /// written.
  Future<void> setSummary(MealRow meal, String summary) =>
      (_db.update(_db.meals)..where(
            (t) => t.id.equals(meal.id) & t.updatedAt.equals(meal.updatedAt),
          ))
          .write(MealsCompanion(summary: Value(summary)));

  /// Deletes a meal. The caller can pass it back to [save] to undo.
  Future<void> delete(String mealId) =>
      (_db.delete(_db.meals)..where((t) => t.id.equals(mealId))).go();

  /// Gives a meal its photo back, or takes it away with null. The file stays
  /// until the way back is gone.
  Future<void> setPhoto(String mealId, String? path) =>
      (_db.update(_db.meals)..where((t) => t.id.equals(mealId))).write(
        MealsCompanion(photoPath: Value(path)),
      );

  /// Deletes every photo at once. The meals stay.
  Future<void> deletePhotos(Directory dir) async {
    await _db
        .update(_db.meals)
        .write(const MealsCompanion(photoPath: Value(null)));
    if (dir.existsSync()) await dir.delete(recursive: true);
  }

  /// Deletes the photos in [dir] that no meal names any more. Deleting a meal
  /// leaves its photo for undo. New ones stay, because their meal may not be
  /// saved yet.
  ///
  /// Meant for the start: the names are read before a meal can be deleted.
  Future<void> clearPhotos(Directory dir) async {
    try {
      final path = _db.meals.photoPath;
      final query = _db.selectOnly(_db.meals)
        ..addColumns([path])
        ..where(path.isNotNull());
      final named = {
        for (final r in await query.get()) p.basename(r.read(path)!),
      };
      await clearFolder(dir, olderThan: const Duration(days: 1), keep: named);
    } on Object {
      // No photos, or a diary that cannot be read. The next start tries again.
    }
  }

  /// Copies meals to another day and returns the new IDs. They keep their time
  /// of day, unless they are eaten [at] another one.
  Future<List<String>> copyTo(
    DateTime day,
    Iterable<Meal> meals, {
    DateTime? at,
  }) async {
    const uuid = Uuid();
    final now = DateTime.now(), ids = <String>[];
    for (final m in meals) {
      final id = uuid.v4();
      final t = at ?? m.row.loggedAt;
      await save(
        Meal(
          MealRow(
            id: id,
            loggedAt: DateTime(day.year, day.month, day.day, t.hour, t.minute),
            day: dayKey(day),
            slot: m.row.slot,
            note: m.row.note,
            updatedAt: now,
          ),
          [
            for (final e in m.entries)
              e.copyWith(id: uuid.v4(), mealId: id, origin: 'copy'),
          ],
        ),
      );
      ids.add(id);
    }
    return ids;
  }

  /// Totals for each logged day from [from] to [to], both included.
  Stream<Map<String, Nutrients>> watchTotals(DateTime from, DateTime to) => _db
      .customSelect(
        'SELECT m.day AS day, sum(e.kcal) AS kcal, sum(e.protein) AS protein, '
        'sum(e.carbs) AS carbs, sum(e.fat) AS fat, sum(e.fiber) AS fiber '
        'FROM meals m JOIN meal_entries e ON e.meal_id = m.id '
        'WHERE m.day BETWEEN ? AND ? GROUP BY m.day',
        variables: [Variable(dayKey(from)), Variable(dayKey(to))],
        readsFrom: {_db.meals, _db.mealEntries},
      )
      .watch()
      .map(
        (rows) => {
          for (final r in rows)
            r.read<String>('day'): Nutrients(
              kcal: r.read<double>('kcal'),
              protein: r.read<double>('protein'),
              carbs: r.read<double>('carbs'),
              fat: r.read<double>('fat'),
              fiber: r.readNullable<double>('fiber'),
            ),
        },
      );

  /// Everything that decides the goal of a day.
  Stream<GoalBook> watchGoals() => _db
      .customSelect(
        'SELECT 1',
        readsFrom: {
          _db.goals,
          _db.routines,
          _db.workouts,
          _db.workoutSets,
          _db.customExercises,
        },
      )
      .watch()
      .asyncMap((_) => _goals());

  Future<GoalBook> _goals() async {
    final goals = await (_db.select(
      _db.goals,
    )..orderBy([(t) => OrderingTerm.asc(t.startDay)])).get();
    if (goals.every((g) => g.trainingDays == null)) return GoalBook(goals);
    final cardio = [
      for (final e in exercises)
        if (e.kind == ExerciseKind.cardio) "'${e.id}'",
    ].join(',');
    final trained = await _db
        .customSelect(
          'SELECT DISTINCT w.day AS day FROM workouts w '
          'JOIN workout_sets s ON s.workout_id = w.id '
          'WHERE s.done_at IS NOT NULL AND s.exercise_id NOT IN ($cardio) '
          'AND s.exercise_id NOT IN '
          "(SELECT id FROM custom_exercises WHERE kind = 'cardio')",
        )
        .map((r) => r.read<String>('day'))
        .get();
    final plan =
        await (_db.select(_db.routines)
              ..where((t) => t.active)
              ..limit(1))
            .getSingleOrNull();
    return GoalBook(
      goals,
      trained: trained.toSet(),
      weekdays: plan?.weekdays ?? 0,
    );
  }

  /// The goal in force on [day].
  Stream<GoalRow?> watchGoal(DateTime day) =>
      watchGoals().map((b) => b.on(day));

  Future<void> saveGoal(Goal g, {required String method, int? trainingDays}) =>
      _db
          .into(_db.goals)
          .insertOnConflictUpdate(
            GoalRow(
              startDay: dayKey(DateTime.now()),
              kcal: g.kcal,
              protein: g.protein,
              carbs: g.carbs,
              fat: g.fat,
              method: method,
              trainingDays: trainingDays,
              updatedAt: DateTime.now(),
              // An empty value replaces the old one too.
            ).toCompanion(false),
          );

  Stream<List<BodyMetricRow>> watchWeights(DateTime from) =>
      (_db.select(_db.bodyMetrics)
            ..where((t) => t.day.isBiggerOrEqualValue(dayKey(from)))
            ..orderBy([(t) => OrderingTerm.asc(t.day)]))
          .watch();

  Future<void> saveWeight(DateTime day, double kg) => _db
      .into(_db.bodyMetrics)
      .insertOnConflictUpdate(
        BodyMetricRow(
          day: dayKey(day),
          weightKg: kg,
          updatedAt: DateTime.now(),
        ),
      );

  Future<void> deleteWeight(String day) =>
      (_db.delete(_db.bodyMetrics)..where((t) => t.day.equals(day))).go();

  Stream<List<BodyMeasureRow>> watchMeasures(DateTime from) =>
      (_db.select(_db.bodyMeasures)
            ..where((t) => t.day.isBiggerOrEqualValue(dayKey(from)))
            ..orderBy([(t) => OrderingTerm.asc(t.day)]))
          .watch();

  /// Stores what is given for [day]. The other measures of the day stay.
  Future<void> saveMeasures(
    DateTime day, {
    double? waist,
    double? hips,
    double? neck,
    double? bodyFat,
  }) {
    Value<double?> value(double? v) =>
        v == null ? const Value.absent() : Value(v);
    final row = BodyMeasuresCompanion(
      day: Value(dayKey(day)),
      waist: value(waist),
      hips: value(hips),
      neck: value(neck),
      bodyFat: value(bodyFat),
      updatedAt: Value(DateTime.now()),
    );
    return _db
        .into(_db.bodyMeasures)
        .insert(row, onConflict: DoUpdate((_) => row));
  }
}

/// Every goal so far, and the days with training.
class GoalBook {
  const GoalBook(this.goals, {this.trained = const {}, this.weekdays = 0});

  /// The oldest first.
  final List<GoalRow> goals;

  /// Days with at least one set, by [dayKey].
  final Set<String> trained;

  /// The days of the plan that is followed, Monday is bit 0.
  final int weekdays;

  /// The goal in force on [day]. A day before the first goal is compared with
  /// the newest one. Days that are over count as training days only when
  /// something was logged. Today and later the plan decides too.
  GoalRow? on(DateTime day, {DateTime? now}) {
    final key = dayKey(day);
    final g =
        goals.where((g) => g.startDay.compareTo(key) <= 0).lastOrNull ??
        goals.lastOrNull;
    final n = g?.trainingDays;
    if (g == null || n == null) return g;
    final over = key.compareTo(dayKey(now ?? DateTime.now())) < 0;
    final planned = weekdays & (1 << (day.weekday - 1)) != 0;
    final d = Goal(kcal: g.kcal, protein: g.protein, carbs: g.carbs, fat: g.fat)
        .forDay(
          trainingDays: n,
          training: trained.contains(key) || (!over && planned),
        );
    return g.copyWith(kcal: d.kcal, carbs: d.carbs);
  }
}
