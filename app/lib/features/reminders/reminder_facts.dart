import 'package:drift/drift.dart';

import '../../core/db/database.dart';
import '../../core/diary.dart';
import '../../core/reminders.dart';
import '../../core/training.dart';
import '../goals/goal_details.dart';

/// The tables that [loadReminderFacts] reads.
TableUpdateQuery reminderTables(AppDatabase db) =>
    TableUpdateQuery.onAllTables([
      db.meals,
      db.bodyMetrics,
      db.goals,
      db.workouts,
      db.workoutSets,
      db.routines,
      db.settings,
    ]);

/// Reads from the diary what the reminders depend on. No foods and no weights
/// are read, only the days they were logged.
Future<ReminderFacts> loadReminderFacts(
  AppDatabase db,
  DateTime now, {
  DateTime? lastBackup,
}) async {
  final from = dayKey(addDays(now, -28));
  final meals = await (db.select(
    db.meals,
  )..where((t) => t.day.isBiggerOrEqualValue(from))).get();
  // The days of the diary may lie further back than the time of the last
  // change, for example after a backup was restored.
  final changed = lastBackup == null
      ? null
      : await (db.select(db.meals)
              ..where((t) => t.updatedAt.isBiggerThanValue(lastBackup))
              ..limit(1))
            .getSingleOrNull();
  final training = TrainingRepository(db);
  final plan = (await training.watchPlans().first).firstOrNull;
  final followed = plan != null && plan.row.active && plan.sessions.isNotEmpty;
  final weighed =
      await (db.selectOnly(db.bodyMetrics)..addColumns([db.bodyMetrics.day]))
          .map((r) => r.read(db.bodyMetrics.day)!)
          .get();
  final trained =
      await (db.selectOnly(db.workouts)
            ..addColumns([db.workouts.day])
            ..where(db.workouts.day.isBiggerOrEqualValue(from)))
          .map((r) => r.read(db.workouts.day)!)
          .get();
  final goal =
      await (db.select(db.goals)
            ..orderBy([(t) => OrderingTerm.desc(t.startDay)])
            ..limit(1))
          .getSingleOrNull();
  final eaten = <String>{};
  if (goal != null) {
    final kcal = db.mealEntries.kcal.sum();
    final rows =
        await (db.selectOnly(db.meals).join([
                innerJoin(
                  db.mealEntries,
                  db.mealEntries.mealId.equalsExp(db.meals.id),
                ),
              ])
              ..addColumns([db.meals.day, kcal])
              ..where(db.meals.day.isBiggerOrEqualValue(from))
              ..groupBy([db.meals.day]))
            .get();
    for (final r in rows) {
      // As the check-in counts them.
      if ((r.read(kcal) ?? 0) >= goal.kcal * 0.5) {
        eaten.add(r.read(db.meals.day)!);
      }
    }
  }
  final answered = await (db.select(
    db.settings,
  )..where((t) => t.key.equals(checkInKey))).getSingleOrNull();
  final last = DateTime.tryParse(answered?.value ?? '');
  final start = goal == null ? null : DateTime.parse(goal.startDay);
  return ReminderFacts(
    meals: [
      for (final m in meals)
        (day: m.day, slot: MealSlot.parse(m.slot), at: m.loggedAt),
    ],
    workoutDays: followed ? plan.row.weekdays : 0,
    workoutName: followed
        ? plan.sessions[await training.nextOf(plan)].name
        : null,
    trained: trained.toSet(),
    weighed: weighed.toSet(),
    eaten: eaten,
    checkInSince: start == null || weighed.isEmpty
        ? null
        : last != null && last.isAfter(start)
        ? last
        : start,
    lastBackup: lastBackup,
    newSinceBackup: lastBackup == null ? meals.isNotEmpty : changed != null,
  );
}

/// When the rest after the last set is over. Null when no workout of today
/// runs, or the rest is over already.
Future<DateTime?> restEnds(AppDatabase db, DateTime now, int seconds) async {
  final w = await TrainingRepository(db).watchRunning().first;
  final end = w == null ? null : restEndOf(w, seconds);
  return w?.row.day == dayKey(now) && end != null && end.isAfter(now)
      ? end
      : null;
}

/// When the rest after the last set of [w] is over.
DateTime? restEndOf(Workout w, int seconds) => w.done
    .map((s) => s.doneAt!)
    .fold<DateTime?>(null, (a, b) => a == null || b.isAfter(a) ? b : a)
    ?.add(Duration(seconds: seconds));
