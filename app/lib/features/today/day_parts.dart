import 'dart:math' as math;

import 'package:drift/drift.dart' show OrderingTerm;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:food_core/food_core.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/db/database.dart';
import '../../core/diary.dart';
import '../../core/motion.dart';
import '../../core/state.dart';
import '../../core/text.dart';
import '../../core/theme.dart';
import '../../widgets/surfaces.dart';

/// Today without the time.
DateTime get today => addDays(DateTime.now(), 0);

final dayTotalsProvider = StreamProvider.autoDispose
    .family<Map<String, Nutrients>, (DateTime, DateTime)>(
      (ref, span) => ref.watch(diaryProvider).watchTotals(span.$1, span.$2),
    );

/// Every goal so far, the oldest first.
final goalsProvider = StreamProvider.autoDispose<List<GoalRow>>((ref) {
  final db = ref.watch(databaseProvider);
  return (db.select(
    db.goals,
  )..orderBy([(t) => OrderingTerm.asc(t.startDay)])).watch();
});

/// The goal in force on [day]. A day older than the first goal is compared
/// with the goal of today, as in Trends.
GoalRow? goalOn(List<GoalRow> goals, DateTime day) =>
    goals.where((g) => g.startDay.compareTo(dayKey(day)) <= 0).lastOrNull ??
    goals.lastOrNull;

/// The days from [from] to [to], each built with its part of its own goal. The
/// part is null for a day without a meal.
class DaysBuilder extends ConsumerWidget {
  const DaysBuilder({
    required this.from,
    required this.to,
    required this.builder,
    super.key,
  });

  final DateTime from;
  final DateTime to;

  final Widget Function(DayInfo Function(DateTime)) builder;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l;
    final goals = ref.watch(goalsProvider).value;
    final totals = ref.watch(dayTotalsProvider((from, to))).value;
    // Together, so that a glass fills only once.
    final logged = goals == null ? null : totals;
    final hide = ref.watch(settingsProvider.select((s) => s.hideNumbers));
    // Without a goal the fullest day is a full glass.
    final most = [for (final n in logged?.values ?? const <Nutrients>[]) n.kcal]
        .fold<double>(1, math.max);
    return builder((d) {
      final kcal = logged?[dayKey(d)]?.kcal;
      final goal = goalOn(goals ?? const [], d)?.kcal;
      final date = DateFormat('EEEE d MMMM', l.localeName).format(d);
      final name = l.day(d) == l.today ? '${l.today}, $date' : date;
      return (
        level: kcal == null ? null : (hide ? 1 : kcal / (goal ?? most)),
        words: logged == null || d.isAfter(today)
            ? name
            : kcal == null
            ? l.dayEmpty(name)
            : hide
            ? l.dayLogged(name)
            : goal == null
            ? l.dayKcal(name, fmt(kcal))
            : l.dayKcalOf(name, fmt(kcal), fmt(goal)),
      );
    });
  }
}

/// How full a day was, and the same in words for a screen reader.
typedef DayInfo = ({double? level, String words});

/// A touch area for one day. Days to come do not answer.
class DayButton extends StatelessWidget {
  const DayButton({
    required this.day,
    required this.on,
    required this.words,
    required this.onChoose,
    required this.child,
    super.key,
  });

  final DateTime day;
  final bool on;
  final String words;
  final void Function(DateTime) onChoose;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final go = day.isAfter(today)
        ? null
        : () {
            Feel.select();
            onChoose(day);
          };
    return Semantics(
      button: true,
      enabled: go != null,
      selected: on,
      label: words,
      excludeSemantics: true,
      onTap: go,
      child: Pressable(borderRadius: Radii.card, onTap: go, child: child),
    );
  }
}

/// A glass that fills towards the goal.
class DayGlass extends StatelessWidget {
  const DayGlass(this.level, {required this.size, super.key, this.ink});

  /// Null when nothing was logged.
  final double? level;
  final Size size;

  /// The colour of the outline.
  final Color? ink;

  @override
  Widget build(BuildContext context) => Container(
    width: size.width,
    height: size.height,
    clipBehavior: Clip.antiAlias,
    decoration: const BoxDecoration(color: Hue.white, borderRadius: Radii.nav),
    foregroundDecoration: BoxDecoration(
      borderRadius: Radii.nav,
      border: Border.all(color: ink ?? Hue.carbon),
    ),
    alignment: Alignment.bottomCenter,
    child: TweenAnimationBuilder<double>(
      tween: Tween(end: (level ?? 0).clamp(0, 1).toDouble()),
      duration: Motion.of(context, Motion.count),
      curve: Motion.curve,
      builder: (_, v, _) => FractionallySizedBox(
        heightFactor: v,
        widthFactor: 1,
        child: const ColoredBox(color: Hue.carbon),
      ),
    ),
  );
}

/// The date of a day: black when chosen, outlined when it is today.
class DayNumber extends StatelessWidget {
  const DayNumber(this.day, {required this.on, required this.style, super.key});

  final DateTime day;
  final bool on;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) => AnimatedContainer(
    duration: Motion.of(context, Motion.quick),
    constraints: const BoxConstraints(minWidth: Gap.x35),
    padding: const EdgeInsets.symmetric(horizontal: Gap.x4),
    decoration: BoxDecoration(
      color: on ? Hue.carbon : Hue.carbon.withValues(alpha: 0),
      borderRadius: Radii.nav,
      border: Border.all(
        color: day == today ? Hue.carbon : Hue.carbon.withValues(alpha: 0),
      ),
    ),
    child: Text(
      '${day.day}',
      softWrap: false,
      textAlign: TextAlign.center,
      style: style?.copyWith(
        color: on
            ? Hue.white
            : day.isAfter(today)
            ? Hue.ash
            : Hue.obsidian,
      ),
    ),
  );
}
