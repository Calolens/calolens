import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:food_core/food_core.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/diary.dart';
import '../../core/state.dart';
import '../../core/text.dart';
import '../../core/theme.dart';
import '../../widgets/common.dart';
import '../../widgets/thali.dart';
import '../log/log_actions.dart';

class TodayScreen extends ConsumerWidget {
  const TodayScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l, day = ref.watch(selectedDayProvider);
    final meals = ref.watch(dayMealsProvider(day)).value ?? const <Meal>[];
    final goal = ref.watch(goalProvider(day)).value;
    final total = sumNutrients(meals.map((m) => m.total));
    final bySlot = <MealSlot, double>{};
    for (final m in meals) {
      bySlot[m.slot] = (bySlot[m.slot] ?? 0) + m.total.kcal;
    }
    final hide = ref.watch(settingsProvider.select((s) => s.hideNumbers));

    return Scaffold(
      body: SafeArea(
        child: PageBody(
          children: [
            _DayBar(day),
            const SizedBox(height: 12),
            Thali(
              kcalBySlot: bySlot,
              showNumbers: !hide,
              progress: goal == null || hide ? null : total.kcal / goal.kcal,
              onTapSlot: (s) => showLogActions(context, ref, s),
              center: _Center(total.kcal, goal?.kcal, meals.length, hide: hide),
            ),
            const SizedBox(height: 20),
            if (!hide)
              MacroRow(
                total,
                goal: goal == null
                    ? null
                    : (goal.protein, goal.carbs, goal.fat),
              ),
            const SizedBox(height: 20),
            LogActions(
              onChoose: (way) =>
                  startLog(context, ref, MealSlot.at(DateTime.now()), way),
            ),
            if (goal == null && !hide) ...[
              const SizedBox(height: 12),
              TextButton.icon(
                onPressed: () => context.push('/goal'),
                icon: const Icon(Icons.flag_outlined),
                label: Text(l.setGoal),
              ),
            ],
            if (meals.isEmpty) _CopyYesterday(day),
            for (final slot in MealSlot.values)
              if (meals.any((m) => m.slot == slot)) ...[
                SectionTitle(l.slot(slot)),
                for (final m in meals.where((m) => m.slot == slot))
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: MealCard(m),
                  ),
              ],
          ],
        ),
      ),
    );
  }
}

class _DayBar extends ConsumerWidget {
  const _DayBar(this.day);

  final DateTime day;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notifier = ref.read(selectedDayProvider.notifier), l = context.l;
    final isToday = dayKey(day) == dayKey(DateTime.now());
    return Row(
      children: [
        IconButton(
          tooltip: l.previousDay,
          onPressed: () => notifier.set(addDays(day, -1)),
          icon: const Icon(Icons.chevron_left),
        ),
        Expanded(
          child: TextButton(
            onPressed: () async {
              final picked = await showDatePicker(
                context: context,
                initialDate: day,
                firstDate: DateTime(2020),
                lastDate: DateTime.now(),
              );
              if (picked != null) notifier.set(picked);
            },
            child: Text(
              l.day(day),
              style: context.text.titleLarge?.copyWith(
                color: context.colors.onSurface,
              ),
            ),
          ),
        ),
        IconButton(
          tooltip: l.nextDay,
          onPressed: isToday ? null : () => notifier.set(addDays(day, 1)),
          icon: const Icon(Icons.chevron_right),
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
      children: [
        FittedBox(
          child: Text(
            hide ? '$meals' : fmt(kcal),
            style: context.text.displaySmall,
          ),
        ),
        Text(
          hide
              ? context.l.mealsLogged(meals)
              : goal == null
              ? 'kcal'
              : context.l.ofGoal(fmt(goal!)),
          textAlign: TextAlign.center,
          style: context.text.bodySmall,
        ),
      ],
    ),
  );
}

class _CopyYesterday extends ConsumerWidget {
  const _CopyYesterday(this.day);

  final DateTime day;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l;
    final before = addDays(day, -1);
    final meals = ref.watch(dayMealsProvider(before)).value ?? const <Meal>[];
    return Padding(
      padding: const EdgeInsets.only(top: 24),
      child: Column(
        children: [
          Text(
            l.nothingLogged,
            textAlign: TextAlign.center,
            style: context.text.bodyMedium,
          ),
          if (meals.isNotEmpty) ...[
            const SizedBox(height: 12),
            OutlinedButton.icon(
              icon: const Icon(Icons.content_copy_outlined),
              label: Text(l.copyPreviousDay(meals.length)),
              onPressed: () async {
                final diary = ref.read(diaryProvider);
                final ids = await diary.copyTo(day, meals);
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

class MealCard extends ConsumerWidget {
  const MealCard(this.meal, {super.key});

  final Meal meal;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l, row = meal.row;
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => context.push('/meal/${row.id}'),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (final e in meal.entries)
                Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text.rich(
                          TextSpan(
                            text: e.foodName,
                            style: context.text.bodyLarge,
                            children: [
                              TextSpan(
                                text:
                                    '\n${l.portion(e.quantity, PortionUnit.parse(e.unit) ?? PortionUnit.gram, e.grams)}',
                                style: context.text.bodySmall,
                              ),
                            ],
                          ),
                        ),
                      ),
                      WithNumbers(
                        child: Text(
                          l.kcal(fmt(e.kcal)),
                          style: context.text.bodyMedium,
                        ),
                      ),
                    ],
                  ),
                ),
              if (row.summary != null) ...[
                const Divider(height: 20),
                Text(row.summary!, style: context.text.bodyMedium),
              ],
              const SizedBox(height: 4),
              Text(
                [
                  DateFormat.jm(l.localeName).format(row.loggedAt),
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
    );
  }
}
