import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/icons.dart';
import '../../core/motion.dart';
import '../../core/state.dart';
import '../../core/text.dart';
import '../../core/theme.dart';
import '../../core/training.dart';
import '../../widgets/common.dart';
import '../../widgets/controls.dart';
import '../../widgets/surfaces.dart';
import '../../widgets/swipe_away.dart';
import '../photos/meal_photo.dart';
import 'workout_text.dart';

/// The workouts of a day in the diary, or the way to the first one.
class WorkoutRows extends ConsumerWidget {
  const WorkoutRows(this.day, {super.key, this.roomy = false});

  final DateTime day;

  /// The rows above leave room for a photo.
  final bool roomy;

  void _delete(BuildContext context, WidgetRef ref, Workout w) {
    final training = ref.read(trainingProvider);
    training.delete(w.row.id);
    Feel.gone();
    showMessage(
      context,
      context.l.workoutDeleted,
      action: MessageAction(
        label: context.l.undo,
        onPressed: () => training.restore(w),
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l;
    final all = ref.watch(dayWorkoutsProvider(day)).value ?? const [];
    final next = l.day(day) == l.today
        ? ref.watch(nextWorkoutProvider).value
        : null;
    final sign = SizedBox(
      width: roomy ? MealThumb.size : null,
      child: const Icon(AppIcons.protein),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: Gap.x7,
      children: [
        for (final w in all)
          SwipeAway(
            key: ValueKey('swipe-${w.row.id}'),
            onGone: () => _delete(context, ref, w),
            child: RowTile(
              leading: sign,
              title: w.row.name,
              note: l.workoutFacts(w),
              onTap: () => context.push('/workout/${w.row.id}'),
            ),
          ),
        if (all.isEmpty)
          RowTile(
            leading: sign,
            title: l.workout,
            note: next != null && next.$1.isOn(day.weekday - 1)
                ? l.workoutToday(next.$1.sessions[next.$2].name)
                : null,
            trailing: const PlusMark(Mark.plus),
            onTap: () => context.push('/workouts'),
          ),
      ],
    );
  }
}

/// The quiet row for a workout below the ways to log a meal.
class WorkoutWay extends ConsumerWidget {
  const WorkoutWay({required this.onChoose, super.key});

  /// Gets the page to open.
  final void Function(String) onChoose;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l;
    final running = ref.watch(runningWorkoutProvider).value;
    final next = ref.watch(nextWorkoutProvider).value;
    return RowTile(
      icon: AppIcons.protein,
      // One line, so that the foods above it keep their place.
      title: running != null
          ? l.workoutGoOn(running.row.name)
          : next != null
          ? next.$1.sessions[next.$2].name
          : l.workout,
      onTap: () => onChoose(
        running == null ? '/workouts' : '/workout/${running.row.id}',
      ),
    );
  }
}
