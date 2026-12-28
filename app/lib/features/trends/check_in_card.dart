import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:food_core/food_core.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/db/database.dart';
import '../../core/diary.dart';
import '../../core/icons.dart';
import '../../core/motion.dart';
import '../../core/state.dart';
import '../../core/text.dart';
import '../../core/theme.dart';
import '../../core/units.dart';
import '../../widgets/common.dart';
import '../../widgets/controls.dart';
import '../../widgets/number_row.dart';
import '../../widgets/surfaces.dart';
import '../goals/goal_details.dart';
import '../today/day_parts.dart' show goalsProvider;
import 'weight_card.dart' show weightsProvider;

final _waistsProvider = StreamProvider.autoDispose<List<BodyMeasureRow>>(
  (ref) => ref
      .watch(diaryProvider)
      .watchMeasures(DateTime(2000))
      .map(
        (all) => [
          for (final m in all)
            if (m.waist != null) m,
        ],
      ),
);

/// The last waist, and a way to add the one of today.
class WaistRow extends ConsumerWidget {
  const WaistRow({required this.today, super.key});

  final DateTime today;

  Future<void> _measure(
    BuildContext context,
    WidgetRef ref,
    double? last,
  ) async {
    final diary = ref.read(diaryProvider), db = ref.read(databaseProvider);
    final l = context.l;
    final cm = await showAppSheet<double>(
      context,
      title: l.waist,
      builder: (_) => _WaistSheet(last),
    );
    if (cm == null) return;
    final day = dayKey(today);
    final before = await (db.select(
      db.bodyMeasures,
    )..where((t) => t.day.equals(day))).get();
    await diary.saveMeasures(today, waist: cm);
    Feel.success();
    if (!context.mounted) return;
    showMessage(
      context,
      l.waistSaved(l.measured(context.units, Measure.length, cm)),
      action: MessageAction(
        label: l.undo,
        onPressed: () => db.batch((b) {
          b
            ..deleteWhere(db.bodyMeasures, (t) => t.day.equals(day))
            ..insertAll(db.bodyMeasures, before);
        }),
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l;
    final last = ref.watch(_waistsProvider).value?.lastOrNull;
    return RowTile(
      icon: AppIcons.body,
      title: last == null ? l.waistAdd : l.waist,
      note: last == null
          ? l.waistNote
          : l.waistOn(
              l.measured(context.units, Measure.length, last.waist!),
              l.dayInText(DateTime.parse(last.day)),
            ),
      trailing: const PlusMark(Mark.plus),
      onTap: () => _measure(context, ref, last?.waist),
    );
  }
}

class _WaistSheet extends StatefulWidget {
  const _WaistSheet(this.last);

  final double? last;

  @override
  State<_WaistSheet> createState() => _WaistSheetState();
}

class _WaistSheetState extends State<_WaistSheet> {
  late final _cm = NumberEntry(
    example: 85,
    min: 40,
    max: 200,
    step: 0.5,
    measure: Measure.length,
    initial: widget.last,
  );

  @override
  void initState() {
    super.initState();
    _cm.focus.addListener(() => mounted ? setState(() {}) : null);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _cm.units = context.units;
  }

  @override
  void dispose() {
    _cm.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(l.waistNote, style: context.text.bodyMedium),
        const SizedBox(height: Gap.x18),
        NumberRow(
          _cm,
          name: l.waist,
          unit: context.units.unit(Measure.length),
          problem: _cm.own == null && !_cm.missing && !_cm.focus.hasFocus
              ? l.typeBetween(fmt(_cm.shownMin), fmt(_cm.shownMax))
              : null,
          onChanged: () => setState(() {}),
        ),
        const SizedBox(height: Gap.x26),
        FilledButton(
          onPressed: _cm.own == null
              ? null
              : () => Navigator.pop(context, _cm.own),
          child: Text(l.save),
        ),
      ],
    );
  }
}

/// Where the day of the last answered check-in is stored.
const _lastKey = 'check_in';

typedef _Loaded = ({
  CheckIn check,
  Goal goal,
  GoalDetails details,

  /// In cm, when it was measured twice.
  double waist,

  /// Null when a check-in can be answered now.
  DateTime? from,
});

final _lastProvider = StreamProvider.autoDispose<DateTime?>((ref) {
  final db = ref.watch(databaseProvider);
  final row = db.select(db.settings)..where((t) => t.key.equals(_lastKey));
  return row.watchSingleOrNull().map((r) => DateTime.tryParse(r?.value ?? ''));
});

final _eatenProvider = StreamProvider.autoDispose
    .family<Map<String, Nutrients>, DateTime>(
      (ref, today) => ref
          .watch(diaryProvider)
          .watchTotals(addDays(today, -CheckIn.days), addDays(today, -1)),
    );

/// Null while it loads, and for people without a goal or a weight.
///
/// Not a provider of its own: one that watches others keeps the app busy for
/// ever when one of them fails.
_Loaded? _load(WidgetRef ref, DateTime today) {
  final book = ref.watch(goalsProvider).value;
  final weights = ref.watch(weightsProvider).value;
  final eaten = ref.watch(_eatenProvider(today)).value;
  final waists = ref.watch(_waistsProvider).value;
  final details = ref.watch(goalDetailsProvider).value;
  final last = ref.watch(_lastProvider);
  final row = book?.goals.lastOrNull;
  if (row == null ||
      weights == null ||
      weights.isEmpty ||
      eaten == null ||
      waists == null ||
      details == null ||
      !last.hasValue) {
    return null;
  }
  final days = [
    for (var i = CheckIn.days; i > 0; i--) dayKey(addDays(today, -i)),
  ];
  final kg = {for (final w in weights) w.day: w.weightKg};
  final goal = Goal(
    kcal: row.kcal,
    protein: row.protein,
    carbs: row.carbs,
    fat: row.fat,
  );
  // The waist now, and the one some weeks before.
  final now = waists.lastOrNull;
  int daysBefore(BodyMeasureRow m) =>
      DateTime.parse(now!.day).difference(DateTime.parse(m.day)).inDays;
  final before = now == null
      ? null
      : waists
            .where((m) => daysBefore(m) >= 10 && daysBefore(m) <= 45)
            .lastOrNull;
  final recent = now != null && now.day.compareTo(days.first) >= 0;
  final waist = before == null || !recent ? 0.0 : now.waist! - before.waist!;
  final height = details.height, weight = weights.last.weightKg;
  final own = row.method == 'manual';
  // Two weeks with this goal, and since the last check-in.
  final since = [
    DateTime.parse(row.startDay),
    ?last.value,
  ].reduce((a, b) => a.isAfter(b) ? a : b);
  final from = addDays(since, CheckIn.days);
  return (
    check: CheckIn(
      kcal: [for (final d in days) eaten[d]?.kcal],
      weights: [for (final d in days) kg[d]],
      goal: goal,
      floorKcal: floorFor(details.sex ?? BodySex.unspecified),
      // The aim of someone who typed the goal is not known.
      aim: own ? null : details.aim,
      waistChange: waist,
      mayLose: height == null || weight / (height * height / 10000) >= 18.5,
    ),
    goal: goal,
    details: details,
    waist: waist,
    from: from.isAfter(today) ? from : null,
  );
}

/// Every two weeks: whether the goal works, and what to change if not. It
/// never changes anything by itself.
class CheckInCard extends ConsumerWidget {
  const CheckInCard({required this.today, super.key});

  final DateTime today;

  Future<void> _answer(
    BuildContext context,
    WidgetRef ref,
    _Loaded s, {
    Goal? goal,
  }) async {
    final db = ref.read(databaseProvider), diary = ref.read(diaryProvider);
    final l = context.l, day = dayKey(today);
    final row = ref.read(goalsProvider).requireValue.goals.last;
    final settings = await (db.select(
      db.settings,
    )..where((t) => t.key.isIn([_lastKey, goalDetailsKey]))).get();
    final goals = await (db.select(
      db.goals,
    )..where((t) => t.startDay.equals(day))).get();
    await db.transaction(() async {
      await db
          .into(db.settings)
          .insertOnConflictUpdate(SettingRow(key: _lastKey, value: day));
      if (goal == null) return;
      await diary.saveGoal(
        goal,
        method: row.method,
        trainingDays: _split(goal, row, s) ? row.trainingDays : null,
      );
      await db
          .into(db.settings)
          .insertOnConflictUpdate(
            SettingRow(
              key: goalDetailsKey,
              value: s.details.moved(goal.kcal - s.goal.kcal, goal),
            ),
          );
    });
    goal == null ? Feel.select() : Feel.success();
    if (!context.mounted) return;
    showMessage(
      context,
      goal == null
          ? l.checkInFrom(l.dayInText(addDays(today, CheckIn.days)))
          : l.goalSaved(fmt(goal.kcal)),
      action: MessageAction(
        label: l.undo,
        onPressed: () => db.batch((b) {
          b
            ..deleteWhere(
              db.settings,
              (t) => t.key.isIn([_lastKey, if (goal != null) goalDetailsKey]),
            )
            ..insertAll(db.settings, [
              for (final r in settings)
                if (goal != null || r.key == _lastKey) r,
            ]);
          if (goal != null) {
            b
              ..deleteWhere(db.goals, (t) => t.startDay.equals(day))
              ..insertAll(db.goals, goals);
          }
        }),
      ),
    );
  }

  /// More carbs on training days only while the rest days stay above the
  /// lowest safe amount.
  static bool _split(Goal goal, GoalRow row, _Loaded s) {
    final n = row.trainingDays;
    return n != null &&
        goal.forDay(trainingDays: n, training: false).kcal >=
            floorFor(s.details.sex ?? BodySex.unspecified);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l, s = _load(ref, today);
    if (s == null) return const SizedBox.shrink();
    final c = s.check, from = s.from;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionTitle(l.checkIn),
        if (from != null)
          Text(l.checkInFrom(l.dayInText(from)), style: context.text.bodyMedium)
        else if (!c.ready)
          Text(
            l.checkInNeeds(
              '${c.loggedDays}',
              '${c.weightsBefore}',
              '${c.weightsNow}',
            ),
            style: context.text.bodyMedium,
          )
        else
          _result(context, ref, s),
      ],
    );
  }

  Widget _result(BuildContext context, WidgetRef ref, _Loaded s) {
    final l = context.l, c = s.check, goal = c.goal;
    final units = context.units;
    final kg = (c.change.abs() * 10).round() / 10;
    // From the number in kg, so that both units say the same.
    final change = l.measured(units, Measure.weight, kg);
    final losing = c.change < 0, aim = s.details.aim;
    final why = switch (c.advice) {
      CheckInAdvice.keepGoing => l.checkInWhyKeep,
      CheckInAdvice.eatLess => switch (aim) {
        Aim.lose => l.checkInWhyStuck,
        Aim.gain => l.checkInWhyGain,
        _ => l.checkInWhyKeepLess,
      },
      CheckInAdvice.eatMore =>
        aim == Aim.gain ? l.checkInWhySlow : l.checkInWhyFast,
      CheckInAdvice.moveMore => l.checkInWhyMove,
      CheckInAdvice.meetGoal => l.checkInWhyMeet(
        fmt((c.eaten / 10).round() * 10),
        fmt(s.goal.kcal),
      ),
      CheckInAdvice.numbersOnly => null,
    };
    Widget line(String name, String value) => MergeSemantics(
      child: Wrap(
        alignment: WrapAlignment.spaceBetween,
        spacing: Gap.x13,
        children: [
          Text(name, style: context.text.bodyMedium?.copyWith(color: Hue.ash)),
          Text(value, style: context.text.bodyMedium),
        ],
      ),
    );
    return PaperCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Semantics(
            header: true,
            child: Text(switch (c.advice) {
              CheckInAdvice.keepGoing => l.checkInKeep,
              CheckInAdvice.eatLess => l.checkInLess,
              CheckInAdvice.eatMore => l.checkInMore,
              CheckInAdvice.moveMore => l.checkInMove,
              CheckInAdvice.meetGoal => l.checkInMeet,
              CheckInAdvice.numbersOnly => l.checkInNumbers,
            }, style: context.text.headlineLarge),
          ),
          const SizedBox(height: Gap.x9),
          Text(
            [
              if (kg < 0.1)
                l.checkInSame
              else if (losing)
                l.checkInDown(change)
              else
                l.checkInUp(change),
              if (s.waist <= -CheckIn.waistStep)
                l.checkInWaist(l.measured(units, Measure.length, -s.waist)),
              ?why,
            ].join(' '),
            style: context.text.bodyMedium,
          ),
          const SizedBox(height: Gap.x18),
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: Gap.x7,
            children: [
              line(
                l.checkInAverage,
                l.checkInWeights(
                  l.weightOf(units, c.weightBefore),
                  l.weightOf(units, c.weightNow),
                ),
              ),
              line(l.checkInEaten, l.kcal(fmt((c.eaten / 10).round() * 10))),
              line(l.checkInUses, l.kcal(fmt(c.maintenance))),
            ],
          ),
          const SizedBox(height: Gap.x18),
          if (goal != null) ...[
            FilledButton(
              onPressed: () => _answer(context, ref, s, goal: goal),
              child: Text(l.checkInSet(fmt(goal.kcal))),
            ),
            const SizedBox(height: Gap.x9),
            OutlinedButton(
              onPressed: () => _answer(context, ref, s),
              child: Text(l.checkInStay),
            ),
          ] else
            OutlinedButton(
              onPressed: () => _answer(context, ref, s),
              child: Text(l.done),
            ),
          const SizedBox(height: Gap.x13),
          Text(l.checkInNote, style: context.text.bodySmall),
        ],
      ),
    );
  }
}
