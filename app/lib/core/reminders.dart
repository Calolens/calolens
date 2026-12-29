import 'dart:convert';

import 'package:food_core/food_core.dart' show CheckIn;
import 'package:meta/meta.dart';

import 'diary.dart';

/// What the app may remind of. Each has its own switch, and all are off until
/// someone switches them on.
enum ReminderKind {
  meals,
  workout,

  /// The end of a rest between two sets. It is not planned ahead.
  rest,
  weight,
  checkIn,
  backup,
}

/// The choices on the Notifications page. They belong to this phone, because a
/// new one has to be asked again.
@immutable
class ReminderSettings {
  const ReminderSettings({
    this.on = const {},
    this.quiet = const {},
    this.at = const {},
    this.since,
  });

  /// Anything that cannot be read is as if nobody had chosen.
  factory ReminderSettings.parse(String? s) {
    if (s == null || s.isEmpty) return const ReminderSettings();
    try {
      final m = jsonDecode(s) as Map<String, Object?>;
      Set<String> names(String k) => {...?(m[k] as List?)?.cast<String>()};
      final on = names('on'), quiet = names('quiet');
      return ReminderSettings(
        on: {
          for (final k in ReminderKind.values)
            if (on.contains(k.name)) k,
        },
        quiet: {
          for (final v in meals)
            if (quiet.contains(v.name)) v,
        },
        at: {
          for (final e in ((m['at'] as Map?) ?? const {}).entries)
            if (e.value case final int v when v >= 0 && v < 24 * 60)
              '${e.key}': v,
        },
        since: DateTime.tryParse('${m['since']}'),
      );
    } on Object {
      return const ReminderSettings();
    }
  }

  /// The meals that are reminded of. A snack is not one that is missed.
  static const meals = [MealSlot.breakfast, MealSlot.lunch, MealSlot.dinner];

  final Set<ReminderKind> on;

  /// Meals without a reminder, while the others have one.
  final Set<MealSlot> quiet;

  /// Times that someone chose, in minutes after midnight, by the name of the
  /// meal or the kind.
  final Map<String, int> at;

  /// The day the last switch was turned on.
  final DateTime? since;

  /// The times until someone chooses others.
  static const usual = {
    'breakfast': 10 * 60,
    'lunch': 14 * 60,
    'dinner': 21 * 60,
    'workout': 9 * 60,
    'weight': 8 * 60,
    'checkIn': 18 * 60,
    'backup': 11 * 60,
  };

  ReminderSettings turn(ReminderKind k, {required bool on, DateTime? today}) =>
      _with(on: on ? {...this.on, k} : ({...this.on}..remove(k)), since: today);

  ReminderSettings turnMeal(MealSlot s, {required bool on}) =>
      _with(quiet: on ? ({...quiet}..remove(s)) : {...quiet, s});

  ReminderSettings move(String name, int minutes) =>
      _with(at: {...at, name: minutes});

  /// Back to the time that the app works out.
  ReminderSettings forget(String name) => _with(at: {...at}..remove(name));

  ReminderSettings _with({
    Set<ReminderKind>? on,
    Set<MealSlot>? quiet,
    Map<String, int>? at,
    DateTime? since,
  }) => ReminderSettings(
    on: on ?? this.on,
    quiet: quiet ?? this.quiet,
    at: at ?? this.at,
    since: since ?? this.since,
  );

  String encode() => jsonEncode({
    'on': [for (final k in on) k.name],
    'quiet': [for (final s in quiet) s.name],
    'at': at,
    if (since != null) 'since': dayKey(since!),
  });

  @override
  bool operator ==(Object other) =>
      other is ReminderSettings && other.encode() == encode();

  @override
  int get hashCode => encode().hashCode;
}

/// What the diary says that matters for the reminders.
@immutable
class ReminderFacts {
  const ReminderFacts({
    this.meals = const [],
    this.workoutDays = 0,
    this.workoutName,
    this.trained = const {},
    this.weighed = const {},
    this.eaten = const {},
    this.checkInSince,
    this.lastBackup,
    this.newSinceBackup = false,
  });

  /// The meals of the last four weeks, and later ones: the day, the meal, and
  /// when it was logged.
  final List<({String day, MealSlot slot, DateTime at})> meals;

  /// The weekdays of the plan that is followed, as bits. Monday is the first.
  final int workoutDays;

  /// The name of its next workout.
  final String? workoutName;

  /// Days with a workout.
  final Set<String> trained;

  /// Days with a weight.
  final Set<String> weighed;

  /// The days that count for a check-in.
  final Set<String> eaten;

  /// The start of the goal or the last check-in. Null when there can be none.
  final DateTime? checkInSince;
  final DateTime? lastBackup;

  /// Whether a meal was logged or changed since then.
  final bool newSinceBackup;
}

/// One message to come.
@immutable
class Reminder {
  const Reminder(this.kind, this.at, {this.slot, this.name});

  final ReminderKind kind;
  final DateTime at;
  final MealSlot? slot;

  /// Of the next workout.
  final String? name;

  /// The same for the same reminder, so that a new plan replaces the old one.
  int get id =>
      (DateTime.utc(at.year, at.month, at.day).millisecondsSinceEpoch ~/
              Duration.millisecondsPerDay) *
          100 +
      kind.index * 10 +
      (slot?.index ?? 0);

  /// The kind and the day that an [id] stands for.
  static (ReminderKind, String)? of(int id) => id < 100
      ? null
      : (
          ReminderKind.values[id % 100 ~/ 10],
          dayKey(DateTime.utc(1970, 1, 1 + id ~/ 100)),
        );

  @override
  String toString() => '${slot?.name ?? kind.name} $at';
}

/// The end of a rest has one place, so that only the last one counts.
const restNoticeId = 1;

/// For the button that shows how a reminder looks.
const testNoticeId = 2;

/// How long meals are reminded of after the last meal, and workouts after the
/// last meal or workout. Someone who stopped is left alone.
const quietAfter = 7;

/// How long after the usual time a meal counts as not logged.
const _late = 45;

/// When a meal is reminded of, in minutes after midnight: at the chosen time,
/// or a while after it is usually logged. Null for a meal that this person
/// does not log.
int? mealTime(ReminderSettings s, ReminderFacts f, MealSlot slot) {
  if (s.at[slot.name] case final chosen?) return chosen;
  final first = <String, int>{};
  for (final m in f.meals) {
    // One that was added on another day says nothing about the time.
    if (m.slot != slot || dayKey(m.at) != m.day) continue;
    final minutes = m.at.hour * 60 + m.at.minute;
    first.update(
      m.day,
      (v) => minutes < v ? minutes : v,
      ifAbsent: () => minutes,
    );
  }
  if (first.length >= 3) {
    final all = first.values.toList()..sort();
    final after = all[all.length ~/ 2] + _late;
    // On a round time, and not in the night.
    return ((after / 5).ceil() * 5).clamp(5 * 60, 23 * 60 + 30);
  }
  final days = {for (final m in f.meals) m.day};
  final logged = f.meals.any((m) => m.slot == slot);
  if (days.length >= 14 && !logged) return null;
  return ReminderSettings.usual[slot.name];
}

/// The reminders from [now] on, the next first. It only calculates.
List<Reminder> planReminders(
  ReminderSettings s,
  ReminderFacts f,
  DateTime now,
) {
  final today = DateTime(now.year, now.month, now.day), out = <Reminder>[];
  final since = s.since ?? today;
  DateTime time(DateTime day, String name) =>
      _at(day, s.at[name] ?? ReminderSettings.usual[name]!);

  final lastMeal = f.meals
      .map((m) => m.at)
      .fold(since, (a, b) => b.isAfter(a) ? b : a);
  DateTime until(DateTime last) =>
      addDays(last.isAfter(now) ? today : last, quietAfter);
  final end = until(lastMeal);
  // Someone who only logs workouts has not stopped.
  final endWorkouts = until(
    f.trained
        .map(DateTime.parse)
        .fold(lastMeal, (a, b) => b.isAfter(a) ? b : a),
  );
  final logged = {for (final m in f.meals) (m.day, m.slot)};
  for (var d = today; !d.isAfter(endWorkouts); d = addDays(d, 1)) {
    final day = dayKey(d);
    if (s.on.contains(ReminderKind.meals) && !d.isAfter(end)) {
      for (final slot in ReminderSettings.meals) {
        if (s.quiet.contains(slot) || logged.contains((day, slot))) continue;
        final minutes = mealTime(s, f, slot);
        if (minutes == null) continue;
        out.add(Reminder(ReminderKind.meals, _at(d, minutes), slot: slot));
      }
    }
    if (s.on.contains(ReminderKind.workout) &&
        f.workoutDays & (1 << (d.weekday - 1)) != 0 &&
        !f.trained.contains(day)) {
      out.add(
        Reminder(ReminderKind.workout, time(d, 'workout'), name: f.workoutName),
      );
    }
  }

  /// The first in a fixed rhythm that is still to come. Opening the app does
  /// not move it, and only one is planned.
  void every(int days, DateTime from, ReminderKind kind) {
    if (!s.on.contains(kind)) return;
    var d = addDays(from, days);
    while (!time(d, kind.name).isAfter(now)) {
      d = addDays(d, days);
    }
    if (kind == ReminderKind.checkIn && !_enough(f, d)) return;
    out.add(Reminder(kind, time(d, kind.name)));
  }

  final weights = f.weighed.toList()..sort();
  every(
    7,
    weights.isEmpty ? since : DateTime.parse(weights.last),
    ReminderKind.weight,
  );
  if (f.checkInSince case final from?) {
    every(CheckIn.days, from, ReminderKind.checkIn);
  }
  if (f.newSinceBackup) {
    every(30, f.lastBackup ?? since, ReminderKind.backup);
  }
  return out.where((r) => r.at.isAfter(now)).toList()
    ..sort((a, b) => a.at.compareTo(b.at));
}

/// Whether the two weeks before [due] have what a check-in needs already.
bool _enough(ReminderFacts f, DateTime due) {
  int count(Set<String> days, int from, int to) => [
    for (var i = from; i > to; i--)
      if (days.contains(dayKey(addDays(due, -i)))) i,
  ].length;
  return count(f.eaten, CheckIn.days, 0) >= CheckIn.leastDays &&
      count(f.weighed, CheckIn.days, 7) >= CheckIn.leastWeights &&
      count(f.weighed, 7, 0) >= CheckIn.leastWeights;
}

DateTime _at(DateTime day, int minutes) =>
    DateTime(day.year, day.month, day.day, minutes ~/ 60, minutes % 60);
