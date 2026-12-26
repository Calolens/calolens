import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:food_core/food_core.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/diary.dart';
import '../../core/icons.dart';
import '../../core/motion.dart';
import '../../core/state.dart';
import '../../core/text.dart';
import '../../core/theme.dart';
import '../../widgets/common.dart';
import '../../widgets/controls.dart';
import '../../widgets/surfaces.dart';
import '../log/log_actions.dart';
import 'week_strip.dart';

/// The day at a glance: what was eaten, how full the day is, and the meals.
class TodayScreen extends ConsumerWidget {
  const TodayScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l;
    final day = ref.watch(selectedDayProvider);
    final loaded = ref.watch(dayMealsProvider(day)).value;
    final meals = loaded ?? const <Meal>[];
    final goal = ref.watch(goalProvider(day));
    final g = goal.value;
    final total = sumNutrients(meals.map((m) => m.total));
    final hide = ref.watch(settingsProvider.select((s) => s.hideNumbers));

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: PageBody(
          children: [
            _Header(day),
            const SizedBox(height: Gap.x9),
            WeekStrip(
              day,
              key: ValueKey(ref.watch(todayProvider)),
              goal: g?.kcal,
            ),
            const SizedBox(height: Gap.x31),
            MergeSemantics(
              child: Column(
                children: [
                  Eyebrow(
                    hide
                        ? l.mealsLogged(meals.length)
                        : l.day(day) == l.today
                        ? l.eatenToday
                        : l.eatenThen,
                  ),
                  const SizedBox(height: Gap.x18),
                  Display.number(
                    hide ? meals.length.toDouble() : total.kcal,
                    format: fmt,
                  ),
                ],
              ),
            ),
            if (!hide) ...[
              const SizedBox(height: Gap.x26),
              if (g != null)
                _Progress(total.kcal, g.kcal)
              else if (goal.hasValue)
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
                goal: g == null ? null : (g.protein, g.carbs, g.fat),
              ),
            ],
            const SizedBox(height: Gap.x26),
            // Always here, so that the rows below keep their place and state.
            loaded != null && meals.isEmpty
                ? _CopyDay(day)
                : const SizedBox.shrink(),
            for (final slot in MealSlot.values)
              Padding(
                padding: const EdgeInsets.only(bottom: Gap.x7),
                child: _SlotRow(slot, [
                  for (final m in meals)
                    if (m.slot == slot) m,
                ], key: ValueKey((day, slot))),
              ),
          ],
        ),
      ),
    );
  }
}

/// The chosen day. A tap opens the calendar.
class _Header extends ConsumerWidget {
  const _Header(this.day);

  final DateTime day;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l;
    final near = l.day(day) == l.today || l.day(day) == l.yesterday;
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 2,
            children: [
              Semantics(
                header: true,
                child: Text(l.day(day), style: context.text.headlineLarge),
              ),
              Text(
                DateFormat(
                  near ? 'EEEE d MMMM' : 'MMMM y',
                  l.localeName,
                ).format(day),
                style: context.text.bodySmall,
              ),
            ],
          ),
        ),
        CircleButton(
          icon: AppIcons.calendar,
          label: l.chooseDay,
          onTap: () async {
            final picked = await showDatePicker(
              context: context,
              initialDate: day,
              firstDate: DateTime(2020),
              lastDate: DateTime.now(),
            );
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

/// On an empty day: the meals of the day before, in one tap.
class _CopyDay extends ConsumerWidget {
  const _CopyDay(this.day);

  final DateTime day;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l;
    final before = addDays(day, -1);
    final meals = ref.watch(dayMealsProvider(before)).value ?? const <Meal>[];
    if (meals.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(bottom: Gap.x18),
      child: OutlinedButton.icon(
        icon: const Icon(AppIcons.copy),
        label: Text(l.copyPreviousDay(meals.length)),
        onPressed: () async {
          final diary = ref.read(diaryProvider);
          final ids = await diary.copyTo(day, meals);
          Feel.success();
          if (!context.mounted) return;
          showMessage(
            context,
            l.copied,
            action: SnackBarAction(
              label: l.undo,
              onPressed: () => ids.forEach(diary.delete),
            ),
          );
        },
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

class _MealRow extends ConsumerWidget {
  const _MealRow(this.meal, {super.key});

  final Meal meal;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l, row = meal.row;
    Widget kcal(double v) => WithNumbers(
      child: Text(l.kcal(fmt(v)), style: context.text.bodyMedium),
    );
    return Dismissible(
      key: ValueKey('swipe-${row.id}'),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: Gap.x26),
        decoration: const BoxDecoration(
          color: Hue.carbon,
          borderRadius: Radii.card,
        ),
        child: const Icon(AppIcons.delete, color: Hue.white),
      ),
      onDismissed: (_) {
        final diary = ref.read(diaryProvider);
        diary.delete(row.id);
        Feel.warn();
        showMessage(
          context,
          l.mealDeleted,
          action: SnackBarAction(
            label: l.undo,
            onPressed: () => diary.save(meal),
          ),
        );
      },
      child: Semantics(
        button: true,
        hint: l.editMeal,
        child: Pressable(
          borderRadius: Radii.card,
          color: Hue.white,
          scale: 0.985,
          onTap: () => context.push('/meal/${row.id}'),
          child: Padding(
            padding: const EdgeInsets.all(Gap.x18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: Gap.x13,
              children: [
                for (final e in meal.entries)
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: Gap.x13,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          spacing: 2,
                          children: [
                            Text(e.foodName, style: context.text.titleMedium),
                            Text(
                              l.portion(
                                e.quantity,
                                PortionUnit.parse(e.unit) ?? PortionUnit.gram,
                                e.grams,
                              ),
                              style: context.text.bodySmall,
                            ),
                            if (context.largeText) kcal(e.kcal),
                          ],
                        ),
                      ),
                      if (!context.largeText) kcal(e.kcal),
                    ],
                  ),
                if (row.summary != null)
                  Text(row.summary!, style: context.text.bodyMedium),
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
              ],
            ),
          ),
        ),
      ),
    );
  }
}
