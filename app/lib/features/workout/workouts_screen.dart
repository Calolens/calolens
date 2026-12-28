import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:training_core/training_core.dart';

import '../../core/icons.dart';
import '../../core/motion.dart';
import '../../core/state.dart';
import '../../core/text.dart';
import '../../core/theme.dart';
import '../../core/training.dart';
import '../../widgets/choice_card.dart';
import '../../widgets/common.dart';
import '../../widgets/controls.dart';
import '../../widgets/surfaces.dart';
import '../../widgets/waiting.dart';
import '../guides/guide.dart';
import '../guides/guide_link.dart';
import 'workout_text.dart';

final _lastWorkoutProvider = FutureProvider.autoDispose<Workout?>((ref) {
  ref.watch(runningWorkoutProvider);
  return ref.watch(trainingProvider).last();
});

/// Starts a workout, and holds the plans.
class WorkoutsScreen extends ConsumerWidget {
  const WorkoutsScreen({super.key});

  Future<void> _start(
    BuildContext context,
    WidgetRef ref, {
    required String name,
    List<PlannedExercise> exercises = const [],
    String? planId,
    int? session,
  }) async {
    final day = ref.read(selectedDayProvider), now = DateTime.now();
    final id = await ref
        .read(trainingProvider)
        .start(
          name: name,
          day: day,
          exercises: exercises,
          routineId: planId,
          session: session,
          // A workout of another day gets the time of now.
          now: DateTime(
            day.year,
            day.month,
            day.day,
            now.hour,
            now.minute,
            now.second,
          ),
        );
    Feel.press();
    if (context.mounted) context.pushReplacement('/workout/$id');
  }

  /// The same exercises again, with as many sets.
  static List<PlannedExercise> _again(Workout w) => [
    for (final e in w.exercises)
      PlannedExercise(
        e.first.exerciseId,
        e.length,
        e.first.low ?? 8,
        e.first.high ?? 12,
      ),
  ];

  /// Changes the plans, says so and offers the way back.
  Future<void> _change(
    BuildContext context,
    WidgetRef ref,
    String text,
    Future<void> Function(TrainingRepository) change,
  ) async {
    final training = ref.read(trainingProvider);
    final before = await training.plans();
    await change(training);
    Feel.select();
    if (!context.mounted) return;
    showMessage(
      context,
      text,
      action: MessageAction(
        label: context.l.undo,
        onPressed: () => training.restorePlans(before),
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l;
    final loaded = ref.watch(plansProvider);
    final plans = loaded.value;
    final running = ref.watch(runningWorkoutProvider).value;
    final next = ref.watch(nextWorkoutProvider).value;
    final last = ref.watch(_lastWorkoutProvider).value;
    return AppPage(
      title: l.workout,
      children: [
        if (plans == null)
          Waiting(
            loaded,
            lines: 5,
            problem: l.workoutFailed,
            onRetry: () => ref.invalidate(plansProvider),
          )
        else ...[
          if (running != null) ...[
            _Hero(
              eyebrow: l.workoutRunning,
              title: running.row.name,
              lines: [
                for (final e in running.exercises)
                  (e.first.exerciseName, l.setsCount(e.length)),
              ],
              action: l.continueWorkout,
              onTap: () =>
                  context.pushReplacement('/workout/${running.row.id}'),
            ),
            const SizedBox(height: Gap.x18),
          ] else if (next case (final plan, final i)) ...[
            _Hero(
              eyebrow: l.nextWorkout,
              title: plan.sessions[i].name,
              lines: [
                for (final e in plan.sessions[i].exercises)
                  (_name(ref, e.id), l.setsCount(e.sets)),
              ],
              action: l.startWorkout,
              onTap: () => _start(
                context,
                ref,
                name: plan.sessions[i].name,
                exercises: plan.sessions[i].exercises,
                planId: plan.row.id,
                session: i,
              ),
            ),
            if (plan.sessions.length > 1) ...[
              SectionTitle(l.otherWorkouts, top: Gap.x31),
              for (final (j, s) in plan.sessions.indexed)
                if (j != i)
                  Padding(
                    padding: const EdgeInsets.only(bottom: Gap.x7),
                    child: RowTile(
                      title: s.name,
                      note: l.setsCount(s.sets),
                      onTap: () => _start(
                        context,
                        ref,
                        name: s.name,
                        exercises: s.exercises,
                        planId: plan.row.id,
                        session: j,
                      ),
                    ),
                  ),
            ] else
              const SizedBox(height: Gap.x18),
          ],
          if (running == null) ...[
            if (last != null)
              Padding(
                padding: const EdgeInsets.only(bottom: Gap.x7),
                child: RowTile(
                  icon: AppIcons.repeat,
                  title: l.repeatLast,
                  note: l.list([
                    last.row.name,
                    l.dayInText(DateTime.parse(last.row.day)),
                  ]),
                  onTap: () => _start(
                    context,
                    ref,
                    name: last.row.name,
                    exercises: _again(last),
                    planId: last.row.routineId,
                    session: last.row.session,
                  ),
                ),
              ),
            RowTile(
              icon: AppIcons.add,
              title: l.emptyWorkout,
              note: l.emptyWorkoutNote,
              onTap: () => _start(context, ref, name: l.workout),
            ),
          ],
          SectionTitle(l.plans),
          Text(l.plansNote, style: context.text.bodyMedium),
          const SizedBox(height: Gap.x13),
          for (final p in plans)
            Padding(
              padding: const EdgeInsets.only(bottom: Gap.x7),
              child: Stack(
                children: [
                  ChoiceCard(
                    title: p.row.name,
                    note: l.list([
                      weekdayNames(context, p.row.weekdays),
                      l.setsCount(p.sessions.fold(0, (n, s) => n + s.sets)),
                    ]),
                    chosen: p.row.active,
                    trailing: const SizedBox(width: CircleButton.area),
                    onTap: () => p.row.active
                        ? _change(
                            context,
                            ref,
                            l.planStopped,
                            (t) => t.follow(null),
                          )
                        : _change(
                            context,
                            ref,
                            l.planFollowed(p.row.name),
                            (t) => t.follow(p.row.id),
                          ),
                  ),
                  PositionedDirectional(
                    end: Gap.x9,
                    top: 0,
                    bottom: 0,
                    child: Center(
                      child: CircleButton(
                        icon: AppIcons.edit,
                        label: l.editPlan(p.row.name),
                        bare: true,
                        onTap: () => context.push('/plan/${p.row.id}'),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          for (final s in StarterPlan.values)
            if (plans.every((p) => p.row.name != l.starter(s).$1))
              Padding(
                padding: const EdgeInsets.only(bottom: Gap.x7),
                child: ChoiceCard(
                  title: l.starter(s).$1,
                  note: l.starter(s).$2,
                  chosen: false,
                  onTap: () => _change(
                    context,
                    ref,
                    l.planFollowed(l.starter(s).$1),
                    (t) => t.savePlan(
                      name: l.starter(s).$1,
                      sessions: l.starterSessions(s),
                      weekdays: s.weekdays,
                    ),
                  ),
                ),
              ),
          RowTile(
            icon: AppIcons.add,
            title: l.ownPlan,
            note: l.ownPlanNote,
            onTap: () async {
              final id = await ref
                  .read(trainingProvider)
                  .savePlan(
                    name: l.ownPlan,
                    sessions: [Session('${l.workout} A', const [])],
                    weekdays: const [],
                  );
              if (context.mounted) await context.push('/plan/$id');
            },
          ),
          const SizedBox(height: Gap.x26),
          const GuideLink(GuideId.training),
          const SizedBox(height: Gap.x26),
          Text(l.workoutCare, style: context.text.bodySmall),
          const SizedBox(height: Gap.x13),
          Text(l.workoutNotInGoal, style: context.text.bodySmall),
        ],
      ],
    );
  }

  static String _name(WidgetRef ref, String id) =>
      ref
          .watch(exercisesProvider)
          .value
          ?.where((e) => e.id == id)
          .firstOrNull
          ?.name ??
      exercisesById[id]?.name ??
      '';
}

/// "Mon, Wed, Fri".
String weekdayNames(BuildContext context, int bits) {
  final l = context.l;
  return l.list([
    for (var d = 0; d < 7; d++)
      if (bits & (1 << d) != 0) l.weekday(d),
  ]);
}

/// The workout to start now, with its exercises.
class _Hero extends StatelessWidget {
  const _Hero({
    required this.eyebrow,
    required this.title,
    required this.lines,
    required this.action,
    required this.onTap,
  });

  final String eyebrow;
  final String title;
  final List<(String, String)> lines;
  final String action;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => PaperCard(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(eyebrow, style: context.text.bodyMedium?.copyWith(color: Hue.ash)),
        const SizedBox(height: Gap.x4),
        Semantics(
          header: true,
          child: Text(title, style: context.text.headlineLarge),
        ),
        const SizedBox(height: Gap.x18),
        for (final (name, sets) in lines)
          Padding(
            padding: const EdgeInsets.only(bottom: Gap.x7),
            child: Row(
              spacing: Gap.x13,
              children: [
                Expanded(child: Text(name, style: context.text.bodyMedium)),
                Text(
                  sets,
                  style: context.text.bodyMedium?.copyWith(color: Hue.ash),
                ),
              ],
            ),
          ),
        const SizedBox(height: Gap.x13),
        FilledButton(onPressed: onTap, child: Text(action)),
      ],
    ),
  );
}
