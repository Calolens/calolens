import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:food_core/food_core.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/diary.dart';
import '../../core/motion.dart';
import '../../core/state.dart';
import '../../core/text.dart';
import '../../core/theme.dart';
import '../../widgets/common.dart';
import '../../widgets/controls.dart';
import '../../widgets/surfaces.dart';
import '../../widgets/thali.dart';
import '../log/log_actions.dart';
import 'week_strip.dart';

class TodayScreen extends ConsumerWidget {
  const TodayScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final day = ref.watch(selectedDayProvider);
    final loaded = ref.watch(dayMealsProvider(day)).value;
    final meals = loaded ?? const <Meal>[];
    final goal = ref.watch(goalProvider(day));
    final g = goal.value;
    final total = sumNutrients(meals.map((m) => m.total));
    final bySlot = <MealSlot, double>{};
    for (final m in meals) {
      bySlot[m.slot] = (bySlot[m.slot] ?? 0) + m.total.kcal;
    }
    final hide = ref.watch(settingsProvider.select((s) => s.hideNumbers));

    return Scaffold(
      body: ClockShade(
        child: SingleChildScrollView(
          child: Stack(
            children: [
              const Sky(),
              SafeArea(
                bottom: false,
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 600),
                    child: Padding(
                      padding: EdgeInsets.fromLTRB(
                        16,
                        8,
                        16,
                        24 + MediaQuery.paddingOf(context).bottom,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          _Header(day),
                          const SizedBox(height: 8),
                          WeekStrip(day),
                          const SizedBox(height: 16),
                          Thali(
                            kcalBySlot: bySlot,
                            showNumbers: !hide,
                            progress: g == null || hide
                                ? null
                                : total.kcal / g.kcal,
                            onTapSlot: (s) => showLogActions(context, ref, s),
                            center: _Center(
                              total.kcal,
                              g?.kcal,
                              meals.length,
                              hide: hide,
                            ),
                          ),
                          const SizedBox(height: 24),
                          LogActions(
                            onChoose: (way) => startLog(
                              context,
                              ref,
                              MealSlot.at(DateTime.now()),
                              way,
                            ),
                          ),
                          if (!hide) ...[
                            const SizedBox(height: 20),
                            CloudCard(
                              child: MacroRow(
                                total,
                                goal: g == null
                                    ? null
                                    : (g.protein, g.carbs, g.fat),
                              ),
                            ),
                          ],
                          if (goal.hasValue && g == null && !hide) ...[
                            const SizedBox(height: 12),
                            const _GoalPrompt(),
                          ],
                          if (loaded != null && meals.isEmpty) _EmptyDay(day),
                          for (final slot in MealSlot.values)
                            if (meals.any((m) => m.slot == slot)) ...[
                              const SizedBox(height: 12),
                              _SlotCard(slot, [
                                for (final m in meals)
                                  if (m.slot == slot) m,
                              ]),
                            ],
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Header extends ConsumerWidget {
  const _Header(this.day);

  final DateTime day;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l;
    final near = l.day(day) == l.today || l.day(day) == l.yesterday;
    return Row(
      children: [
        const SizedBox(width: 4),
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
          icon: Icons.calendar_month_outlined,
          label: l.chooseDay,
          // The plate below has the same colour.
          color: context.palette.plate,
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

class _Center extends StatelessWidget {
  const _Center(this.kcal, this.goal, this.meals, {required this.hide});

  final double kcal;
  final double? goal;
  final int meals;
  final bool hide;

  @override
  Widget build(BuildContext context) => MergeSemantics(
    child: Column(
      mainAxisSize: MainAxisSize.min,
      spacing: 2,
      children: [
        FittedBox(
          child: CountTo(
            hide ? meals.toDouble() : kcal,
            format: fmt,
            style: context.text.displayMedium,
          ),
        ),
        Text(
          hide
              ? context.l.mealsLogged(meals)
              : goal == null
              ? 'kcal'
              : context.l.ofGoal(fmt(goal!)),
          textAlign: TextAlign.center,
          textScaler: MediaQuery.textScalerOf(context)
              .clamp(maxScaleFactor: 1.3),
          style: context.text.bodySmall,
        ),
      ],
    ),
  );
}

class _GoalPrompt extends StatelessWidget {
  const _GoalPrompt();

  @override
  Widget build(BuildContext context) => MergeSemantics(
    child: Semantics(
      button: true,
      child: CloudCard(
        padding: const EdgeInsets.all(16),
        onTap: () => context.push('/goal'),
        child: Row(
          spacing: 14,
          children: [
            Builder(builder: (context) => const IconDisc(Icons.flag_outlined)),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 2,
                children: [
                  Text(context.l.setGoal, style: context.text.labelLarge),
                  Text(context.l.setGoalNote, style: context.text.bodySmall),
                ],
              ),
            ),
            Icon(
              Icons.chevron_right_rounded,
              color: context.colors.onSurfaceVariant,
            ),
          ],
        ),
      ),
    ),
  );
}

class _EmptyDay extends ConsumerWidget {
  const _EmptyDay(this.day);

  final DateTime day;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l;
    final before = addDays(day, -1);
    final meals = ref.watch(dayMealsProvider(before)).value ?? const <Meal>[];
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 28, 16, 0),
      child: Column(
        spacing: 6,
        children: [
          Text(l.emptyDayTitle, style: context.text.titleLarge),
          Text(
            l.nothingLogged,
            textAlign: TextAlign.center,
            style: context.text.bodyMedium?.copyWith(
              color: context.colors.onSurfaceVariant,
            ),
          ),
          if (meals.isNotEmpty) ...[
            const SizedBox(height: 10),
            OutlinedButton.icon(
              icon: const Icon(Icons.content_copy_rounded),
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
          ],
        ],
      ),
    );
  }
}

/// All meals of one slot. A tap edits a meal and a swipe deletes it.
class _SlotCard extends ConsumerWidget {
  const _SlotCard(this.slot, this.meals);

  final MealSlot slot;
  final List<Meal> meals;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l;
    return CloudCard(
      padding: const EdgeInsets.fromLTRB(8, 8, 8, 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 12),
            child: Row(
              spacing: 10,
              children: [
                Icon(slotIcon(slot), size: 22),
                Expanded(
                  child: Semantics(
                    header: true,
                    child: Text(l.slot(slot), style: context.text.titleMedium),
                  ),
                ),
                WithNumbers(
                  child: CountTo(
                    sumNutrients(meals.map((m) => m.total)).kcal,
                    format: (v) => l.kcal(fmt(v)),
                  ),
                ),
                CircleButton(
                  icon: Icons.add_rounded,
                  label: l.logTo(l.slot(slot)),
                  size: 36,
                  onTap: () => showLogActions(context, ref, slot),
                ),
              ],
            ),
          ),
          for (final m in meals) _MealRow(m, key: ValueKey(m.row.id)),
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
    final l = context.l, row = meal.row, c = context.colors;
    return Dismissible(
      key: ValueKey('swipe-${row.id}'),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        decoration: BoxDecoration(color: c.error, borderRadius: Radii.field),
        child: Icon(Icons.delete_outline_rounded, color: c.onError),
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
          borderRadius: Radii.field,
          scale: 0.985,
          onTap: () => context.push('/meal/${row.id}'),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (final e in meal.entries)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: 12,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            spacing: 1,
                            children: [
                              Text(e.foodName, style: context.text.bodyLarge),
                              Text(
                                l.portion(
                                  e.quantity,
                                  PortionUnit.parse(e.unit) ?? PortionUnit.gram,
                                  e.grams,
                                ),
                                style: context.text.bodySmall,
                              ),
                            ],
                          ),
                        ),
                        WithNumbers(
                          child: Text(
                            l.kcal(fmt(e.kcal)),
                            style: context.text.bodyMedium?.copyWith(
                              color: c.onSurfaceVariant,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                if (row.summary != null)
                  Container(
                    width: double.infinity,
                    margin: const EdgeInsets.only(bottom: 10),
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: context.palette.control,
                      borderRadius: Radii.field,
                    ),
                    child: Text(row.summary!, style: context.text.bodyMedium),
                  ),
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
