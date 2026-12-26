import 'package:drift/drift.dart' show Value;
import 'package:flutter/semantics.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:food_core/food_core.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/db/database.dart';
import '../../core/diary.dart';
import '../../core/icons.dart';
import '../../core/motion.dart';
import '../../core/state.dart';
import '../../core/text.dart';
import '../../core/theme.dart';
import '../../l10n/app_localizations.dart';
import '../../widgets/common.dart';
import '../../widgets/controls.dart';
import '../../widgets/surfaces.dart';
import '../../widgets/whole_words.dart';
import '../food/portion_sheet.dart';
import '../log/draft.dart';
import '../log/log_actions.dart';
import 'calendar.dart';
import 'day_parts.dart';
import 'week_strip.dart';

/// All that the page shows of one day.
typedef _Loaded = ({
  DateTime day,
  List<Meal> meals,
  GoalRow? goal,
  List<Meal> before,
});

/// The day at a glance: what was eaten, how full the day is, and the meals.
class TodayScreen extends ConsumerStatefulWidget {
  const TodayScreen({super.key});

  @override
  ConsumerState<TodayScreen> createState() => _TodayScreenState();
}

class _TodayScreenState extends ConsumerState<TodayScreen> {
  /// Stays until the next day has loaded, so that the page changes in one step.
  _Loaded? _shown;
  bool _copying = false;

  void _load(DateTime day) {
    final before = addDays(day, -1);
    final meals = ref.watch(dayMealsProvider(day));
    final mealsBefore = ref.watch(dayMealsProvider(before));
    final goal = ref.watch(goalProvider(day));
    // A day older than the first goal is compared with the goal of today, as
    // in Trends.
    final goalNow = ref.watch(goalProvider(today));
    final all = [meals, mealsBefore, goal, goalNow];
    if (all.any((v) => !v.hasValue && !v.hasError)) return;
    _shown = (
      day: day,
      meals: meals.value ?? const [],
      goal: goal.value ?? goalNow.value,
      before: mealsBefore.value ?? const [],
    );
  }

  /// All meals of the day before, in one step.
  Future<void> _copy(_Loaded s) async {
    if (_copying) return;
    _copying = true;
    final diary = ref.read(diaryProvider), db = ref.read(databaseProvider);
    try {
      final ids = await db.transaction(() => diary.copyTo(s.day, s.before));
      Feel.success();
      if (!mounted) return;
      showMessage(
        context,
        context.l.copied(ids.length),
        action: SnackBarAction(
          label: context.l.undo,
          onPressed: () => ids.forEach(diary.delete),
        ),
      );
    } finally {
      _copying = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    final day = ref.watch(selectedDayProvider);
    _load(day);
    final shown = _shown;
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: PageBody(
          children: [
            _Header(day, goal: shown?.goal?.kcal),
            const SizedBox(height: Gap.x9),
            WeekStrip(
              day,
              key: ValueKey(ref.watch(todayProvider)),
              goal: shown?.goal?.kcal,
            ),
            const SizedBox(height: Gap.x31),
            if (shown != null) ..._day(l, shown),
          ],
        ),
      ),
    );
  }

  List<Widget> _day(AppLocalizations l, _Loaded s) {
    final hide = ref.watch(settingsProvider.select((s) => s.hideNumbers));
    final goal = s.goal, total = sumNutrients(s.meals.map((m) => m.total));
    return [
      MergeSemantics(
        child: Column(
          children: [
            Eyebrow(
              hide
                  ? l.mealsLogged(s.meals.length)
                  : l.day(s.day) == l.today
                  ? l.eatenToday
                  : l.eatenThen,
            ),
            const SizedBox(height: Gap.x18),
            Display.number(
              hide ? s.meals.length.toDouble() : total.kcal,
              format: fmt,
            ),
          ],
        ),
      ),
      const SizedBox(height: Gap.x26),
      AnimatedSize(
        duration: Motion.of(context, Motion.move),
        curve: Motion.curve,
        alignment: Alignment.topCenter,
        child: s.meals.isEmpty && s.before.isNotEmpty
            ? Padding(
                padding: const EdgeInsets.only(bottom: Gap.x26),
                child: SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    style: smallPill,
                    icon: const Icon(AppIcons.copy),
                    label: Text(
                      l.copyPreviousDay(
                        s.before.length,
                        l.dayInText(addDays(s.day, -1)),
                      ),
                      textAlign: TextAlign.center,
                    ),
                    onPressed: () => _copy(s),
                  ),
                ),
              )
            : const SizedBox(width: double.infinity),
      ),
      if (!hide) ...[
        if (goal != null)
          _Progress(total.kcal, goal.kcal)
        else
          RowTile(
            roomy: true,
            icon: AppIcons.goal,
            title: l.setGoal,
            note: l.setGoalNote,
            onTap: () => context.push('/goal'),
          ),
        const SizedBox(height: Gap.x18),
        MacroRow(
          total,
          goal: goal == null ? null : (goal.protein, goal.carbs, goal.fat),
        ),
        const SizedBox(height: Gap.x26),
      ],
      for (final slot in MealSlot.values)
        Padding(
          padding: const EdgeInsets.only(bottom: Gap.x7),
          child: _SlotRow(slot, [
            for (final m in s.meals)
              if (m.slot == slot) m,
          ], key: ValueKey((s.day, slot))),
        ),
    ];
  }
}

/// The chosen day, and the way to the calendar.
class _Header extends ConsumerWidget {
  const _Header(this.day, {required this.goal});

  final DateTime day;
  final double? goal;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l;
    final near = l.day(day) == l.today || l.day(day) == l.yesterday;
    // One line each at every text size, so that the week below keeps its place.
    Widget line(String text, TextStyle? style) => FittedBox(
      fit: BoxFit.scaleDown,
      child: Text(text, maxLines: 1, style: style),
    );
    return Row(
      spacing: Gap.x9,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: Gap.x4,
            children: [
              Semantics(
                header: true,
                child: MediaQuery.withClampedTextScaling(
                  maxScaleFactor: 1.2,
                  child: line(l.day(day), context.text.headlineLarge),
                ),
              ),
              line(
                DateFormat(
                  near ? 'EEEE d MMMM' : 'MMMM y',
                  l.localeName,
                ).format(day),
                context.text.bodySmall,
              ),
            ],
          ),
        ),
        CircleButton(
          icon: AppIcons.calendar,
          label: l.chooseDay,
          onTap: () async {
            final picked = await showCalendar(context, day, goal: goal);
            if (picked != null) {
              ref.read(selectedDayProvider.notifier).set(picked);
            }
          },
        ),
      ],
    );
  }
}

/// How much of the goal is used, as a bar and in words.
class _Progress extends StatelessWidget {
  const _Progress(this.kcal, this.goal);

  final double kcal;
  final double goal;

  @override
  Widget build(BuildContext context) {
    final l = context.l, left = goal - kcal;
    return MergeSemantics(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: Gap.x9,
        children: [
          Bar(value: kcal / goal),
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            children: [
              Text(
                left >= 0 ? l.kcalLeft(fmt(left)) : l.kcalOver(fmt(-left)),
                style: context.text.titleMedium,
              ),
              Text(
                l.goalOf(fmt(goal)),
                style: context.text.titleMedium?.copyWith(color: Hue.ash),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// One meal of the day. Empty, a tap adds to it. With food, a tap opens it.
class _SlotRow extends ConsumerStatefulWidget {
  const _SlotRow(this.slot, this.meals, {super.key});

  final MealSlot slot;
  final List<Meal> meals;

  @override
  ConsumerState<_SlotRow> createState() => _SlotRowState();
}

class _SlotRowState extends ConsumerState<_SlotRow>
    with AutomaticKeepAliveClientMixin {
  bool _open = false;

  /// An open meal stays open while the page scrolls.
  @override
  bool get wantKeepAlive => _open;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final l = context.l, slot = widget.slot, meals = widget.meals;
    if (meals.isEmpty) {
      return RowTile(
        icon: slotIcon(slot),
        title: l.slot(slot),
        trailing: const PlusMark(Mark.plus),
        onTap: () => showLogActions(context, ref, slot),
      );
    }
    return AccordionRow(
      icon: slotIcon(slot),
      title: l.slot(slot),
      note: [
        for (final m in meals)
          for (final e in m.entries) e.foodName,
      ].join(', '),
      value: WithNumbers(
        child: CountTo(
          sumNutrients(meals.map((m) => m.total)).kcal,
          format: (v) => l.kcal(fmt(v)),
        ),
      ),
      open: _open,
      onToggle: () {
        setState(() => _open = !_open);
        updateKeepAlive();
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: Gap.x7,
        children: [
          for (final m in meals) _MealRow(m, key: ValueKey(m.row.id)),
          OutlinedButton.icon(
            style: smallPill,
            icon: const Icon(AppIcons.add),
            label: Text(l.addTo(l.slot(slot).toLowerCase())),
            onPressed: () => showLogActions(context, ref, slot),
          ),
        ],
      ),
    );
  }
}

/// One saved meal. A tap on a food changes its amount, a swipe deletes the
/// meal, and the last line opens all of it.
class _MealRow extends ConsumerWidget {
  const _MealRow(this.meal, {super.key});

  final Meal meal;

  /// Tells what happened to the meal and offers the way back.
  void _tell(BuildContext context, WidgetRef ref, String text) {
    final diary = ref.read(diaryProvider);
    showMessage(
      context,
      text,
      action: SnackBarAction(
        label: context.l.undo,
        onPressed: () => diary.save(meal),
      ),
    );
  }

  void _delete(BuildContext context, WidgetRef ref) {
    ref.read(diaryProvider).delete(meal.row.id);
    Feel.warn();
    _tell(context, ref, context.l.mealDeleted);
  }

  /// Saves the meal with [next] in place of [old], or without it.
  Future<void> _change(WidgetRef ref, MealEntryRow old, MealEntryRow? next) =>
      ref
          .read(diaryProvider)
          .save(
            Meal(
              // The summary was written about the old amounts.
              meal.row.copyWith(
                summary: const Value(null),
                updatedAt: DateTime.now(),
              ),
              [
                for (final e in meal.entries)
                  if (e.id != old.id) e else ?next,
              ],
            ),
          );

  Future<void> _open(
    BuildContext context,
    WidgetRef ref,
    MealEntryRow e,
  ) async {
    final l = context.l;
    final food = await ref.read(foodsProvider).byId(e.foodId);
    if (!context.mounted) return;
    final item = DraftItem.saved(e, food);
    final r = await showPortionSheet(
      context,
      item.food!,
      initial: item.portion,
      fat: item.fat,
      action: l.save,
      saves: true,
      onRemove: () {
        if (meal.entries.length == 1) return _delete(context, ref);
        _change(ref, e, null);
        Feel.warn();
        _tell(context, ref, l.removed(e.foodName));
      },
    );
    if (r == null) return;
    var next = item;
    if (r.$1 != item.portion) next = next.withPortion(r.$1);
    if (r.$2 != null && r.$2 != item.fat) next = next.withFat(r.$2!);
    if (next == item) return;
    await _change(ref, e, next.toEntry(meal.row.id, e.position));
    Feel.success();
    if (context.mounted) _tell(context, ref, l.foodChanged(e.foodName));
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l, row = meal.row, summary = row.summary;
    final hide = ref.watch(settingsProvider.select((s) => s.hideNumbers));
    return ClipRRect(
      borderRadius: Radii.card,
      child: Stack(
        children: [
          // One black shape behind the whole card, which slides away over it.
          Positioned.fill(
            child: Container(
              alignment: Alignment.centerRight,
              padding: const EdgeInsets.only(right: Gap.x26),
              color: Hue.carbon,
              child: const Icon(AppIcons.delete, color: Hue.white),
            ),
          ),
          Dismissible(
            key: ValueKey('swipe-${row.id}'),
            direction: DismissDirection.endToStart,
            onDismissed: (_) => _delete(context, ref),
            child: PaperCard(
              padding: const EdgeInsets.symmetric(vertical: Gap.x7),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (final e in meal.entries)
                    _FoodLine(e, onTap: () => _open(context, ref, e)),
                  // Numbers in any script, because it was written once.
                  if (summary != null &&
                      !(hide &&
                          summary.contains(RegExp(r'\p{Nd}', unicode: true))))
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: Gap.x18,
                        vertical: Gap.x9,
                      ),
                      child: Semantics(
                        container: true,
                        child: Text(summary, style: context.text.bodyMedium),
                      ),
                    ),
                  _Line(
                    onTap: () => context.push('/meal/${row.id}'),
                    actions: {
                      CustomSemanticsAction(label: l.delete): () =>
                          _delete(context, ref),
                    },
                    child: Wrap(
                      alignment: WrapAlignment.spaceBetween,
                      spacing: Gap.x13,
                      children: [
                        Text(
                          [
                            l.time(row.loggedAt),
                            if (meal.entries.any(
                              (e) => e.foodSource == FoodSource.aiEstimate.name,
                            ))
                              l.sourceAi,
                          ].join(' · '),
                          style: context.text.bodySmall,
                        ),
                        Text(l.editMeal, style: context.text.labelMedium),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _FoodLine extends StatelessWidget {
  const _FoodLine(this.entry, {required this.onTap});

  final MealEntryRow entry;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l = context.l, e = entry;
    final kcal = WithNumbers(
      child: Text(l.kcal(fmt(e.kcal)), style: context.text.bodyMedium),
    );
    return _Line(
      onTap: onTap,
      child: Row(
        spacing: Gap.x13,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                WholeWords(e.foodName, style: context.text.titleMedium),
                Text(
                  portionText(
                    context,
                    Portion(
                      quantity: e.quantity,
                      unit: PortionUnit.parse(e.unit) ?? PortionUnit.gram,
                      grams: e.grams,
                    ),
                  ),
                  style: context.text.bodySmall,
                ),
                if (context.largeText) kcal,
              ],
            ),
          ),
          if (!context.largeText) kcal,
        ],
      ),
    );
  }
}

/// A line of a meal that opens something.
class _Line extends StatelessWidget {
  const _Line({required this.onTap, required this.child, this.actions});

  final VoidCallback onTap;
  final Widget child;
  final Map<CustomSemanticsAction, VoidCallback>? actions;

  @override
  Widget build(BuildContext context) => MergeSemantics(
    child: Semantics(
      button: true,
      customSemanticsActions: actions,
      child: Pressable(
        scale: 0.985,
        onTap: onTap,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 48),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: Gap.x18,
              vertical: Gap.x9,
            ),
            child: Row(
              spacing: Gap.x9,
              children: [
                Expanded(child: child),
                const Icon(AppIcons.chevronRight, size: 18),
              ],
            ),
          ),
        ),
      ),
    ),
  );
}
