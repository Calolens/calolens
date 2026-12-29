import 'package:food_core/food_core.dart';

import '../../core/diary.dart';

/// Fewer full days than this say nothing about a habit.
const enoughDays = 3;

/// A day this close to the goal counts as on target.
const onTargetShare = 0.10;

/// What the last days show, worked out on the phone.
///
/// Averages leave out today, because it is not over. Only when today is the
/// single day with food do they show today, and [onlyToday] says so.
class Period {
  Period(
    this.totals, {
    required DateTime today,
    required this.length,
    this.goalOn,
  }) : today = DateTime(today.year, today.month, today.day);

  /// Logged days by key. May reach further back than the period.
  final Map<String, Nutrients> totals;
  final DateTime today;

  /// Days in the period, today included.
  final int length;

  /// The goal in force on a day. Null for someone without a goal.
  final Goal? Function(DateTime)? goalOn;

  late final List<DateTime> days = [
    for (var i = length - 1; i >= 0; i--) addDays(today, -i),
  ];

  late final List<DateTime> logged = days.where(_has).toList();

  /// The full days with food, or today when there is nothing else.
  late final List<DateTime> counted = () {
    final full = logged.where((d) => d != today).toList();
    return full.isEmpty ? logged : full;
  }();

  late final bool onlyToday = logged.length == 1 && logged.single == today;

  late final Nutrients average = _average(counted);

  late final List<Goal> _goals = [for (final d in counted) ?goalOn?.call(d)];

  /// What an average day should have had. Days can have different goals, after
  /// a change and with more carbs on training days.
  late final Goal? goal = _goals.isEmpty
      ? null
      : () {
          double mean(double Function(Goal) of) =>
              _goals.map(of).reduce((a, b) => a + b) / _goals.length;
          return Goal(
            kcal: mean((g) => g.kcal),
            protein: mean((g) => g.protein),
            carbs: mean((g) => g.carbs),
            fat: mean((g) => g.fat),
          );
        }();

  /// The lowest and the highest goal of these days. The same without a change.
  late final (double, double)? goalRange = _goals.isEmpty
      ? null
      : () {
          final v = [for (final g in _goals) g.kcal]..sort();
          return (v.first, v.last);
        }();

  /// Null without a goal, and while today is the only day.
  late final Closeness? closeness = switch (goal) {
    final Goal g when logged.isNotEmpty && !onlyToday => Closeness.of(
      average.kcal,
      g.kcal,
    ),
    _ => null,
  };

  /// The lowest and highest full day, once there are enough of them.
  late final (double, double)? range = counted.length < enoughDays
      ? null
      : () {
          final v = [for (final d in counted) kcal(d)!]..sort();
          return (v.first, v.last);
        }();

  /// Up to three facts, the most useful first.
  late final List<Fact> facts = counted.length < enoughDays
      ? const []
      : [?_onTarget, ?_change, ?_weekend, _highest, ?_protein].take(3).toList();

  double? kcal(DateTime d) => totals[dayKey(d)]?.kcal;

  bool _has(DateTime d) => totals.containsKey(dayKey(d));

  Nutrients _average(List<DateTime> of) => of.isEmpty
      ? Nutrients.zero
      : sumNutrients(of.map((d) => totals[dayKey(d)]!)).scale(1 / of.length);

  /// Each day against its own goal, as in the Diary. Not mentioned when no day
  /// was close.
  OnTarget? get _onTarget {
    if (_goals.isEmpty) return null;
    final hit = counted.where((d) {
      final g = goalOn!(d);
      return g != null && Closeness.of(kcal(d)!, g.kcal) == Closeness.near;
    });
    return hit.isEmpty ? null : OnTarget(hit.length, counted.length);
  }

  /// Only when more than half of both periods were logged.
  Change? get _change {
    final before = [for (final d in days) addDays(d, -length)]
        .where(_has)
        .toList();
    if (counted.length <= length ~/ 2 || before.length <= length ~/ 2) {
      return null;
    }
    final then = _average(before).kcal;
    return Change(_notable(average.kcal - then, then));
  }

  /// A month has enough weekends to compare. A week does not.
  Weekend? get _weekend {
    final end = counted.where((d) => d.weekday > DateTime.friday).toList();
    final work = counted.where((d) => d.weekday <= DateTime.friday).toList();
    if (end.length < 4 || work.length < 8) return null;
    final base = _average(work).kcal;
    final diff = _notable(_average(end).kcal - base, base);
    return diff == 0 ? null : Weekend(diff);
  }

  Highest get _highest {
    final day = days[ends([for (final d in days) kcal(d)]).$1];
    return Highest(day, kcal(day)!);
  }

  Protein? get _protein => switch (goal?.protein) {
    final double g when g > 0 => Protein(average.protein, g),
    _ => null,
  };

  /// Differences under 5 percent are noise in a food diary.
  static double _notable(double diff, double base) =>
      diff.abs() < base * 0.05 ? 0 : diff;
}

/// Where an amount is compared with the goal.
enum Closeness {
  under,
  near,
  over;

  static Closeness of(double kcal, double goal) =>
      (kcal - goal).abs() <= goal * onTargetShare
      ? near
      : kcal < goal
      ? under
      : over;
}

sealed class Fact {
  const Fact();
}

class OnTarget extends Fact {
  const OnTarget(this.hit, this.of);
  final int hit;
  final int of;
}

/// Compared with the period before, in kcal a day. 0 means about the same.
class Change extends Fact {
  const Change(this.kcal);
  final double kcal;
}

/// Saturday and Sunday compared with the other days, in kcal a day.
class Weekend extends Fact {
  const Weekend(this.kcal);
  final double kcal;
}

class Highest extends Fact {
  const Highest(this.day, this.kcal);
  final DateTime day;
  final double kcal;
}

class Protein extends Fact {
  const Protein(this.grams, this.goal);
  final double grams;
  final double goal;

  /// 0 when the average is close to the goal or above it.
  double get short =>
      grams >= goal * (1 - onTargetShare) ? 0 : (goal - grams).roundToDouble();
}

/// The same page without a single calorie, for people who hide numbers.
class Habits {
  Habits(this.meals, {required DateTime today, required this.length})
    : today = DateTime(today.year, today.month, today.day);

  /// The meals of each logged day, by key.
  final Map<String, List<MealSlot>> meals;
  final DateTime today;
  final int length;

  late final List<DateTime> days = [
    for (var i = length - 1; i >= 0; i--) addDays(today, -i),
  ];

  late final int logged = days.where(_has).length;

  late final bool todayLogged = _has(today);

  int count(DateTime d) => meals[dayKey(d)]?.length ?? 0;

  bool _has(DateTime d) => count(d) > 0;

  /// Days without a gap, up to today or yesterday. 0 when too short to
  /// mention.
  late final int inARow = () {
    var d = todayLogged ? today : addDays(today, -1), n = 0;
    while (_has(d) && n < length) {
      n++;
      d = addDays(d, -1);
    }
    return n < enoughDays ? 0 : n;
  }();

  /// The meal logged on the most days, and on how many. Null when two meals
  /// share the first place or there are too few days.
  late final (MealSlot, int)? most = () {
    if (logged < enoughDays) return null;
    final by = [
      for (final s in MealSlot.values)
        (s, days.where((d) => meals[dayKey(d)]?.contains(s) ?? false).length),
    ]..sort((a, b) => b.$2 - a.$2);
    return by[0].$2 == by[1].$2 ? null : by[0];
  }();
}

/// The highest and the lowest logged day, by index. Of equal days it is the
/// latest highest and the first lowest. The last day is today. It is not over,
/// so it is only the lowest when it stands alone.
(int, int) ends(List<double?> values) {
  final logged =
      [
        for (final (i, v) in values.indexed)
          if (v != null) i,
      ]..sort((a, b) {
        final by = values[a]!.compareTo(values[b]!);
        return by == 0 ? a - b : by;
      });
  return (
    logged.last,
    logged.firstWhere((i) => i < values.length - 1, orElse: () => logged.first),
  );
}

/// How the weight moved between the first and the last entry, in kg. Null
/// with a single entry. 0 for a small change, as weight goes up and down by
/// itself from day to day.
double? weightChange(List<(DateTime, double)> entries) {
  if (entries.length < 2) return null;
  final diff = entries.last.$2 - entries.first.$2;
  return diff.abs() < 0.3 ? 0 : diff;
}
