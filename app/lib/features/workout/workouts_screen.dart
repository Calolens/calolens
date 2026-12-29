import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:training_core/training_core.dart';

import '../../core/db/database.dart';
import '../../core/icons.dart';
import '../../core/motion.dart';
import '../../core/state.dart';
import '../../core/text.dart';
import '../../core/theme.dart';
import '../../core/training.dart';
import '../guides/guide.dart';
import '../guides/guide_link.dart';
import '../../widgets/choice_card.dart';
import '../../widgets/common.dart';
import '../../widgets/controls.dart';
import '../../widgets/grow.dart';
import '../../widgets/hold_below.dart';
import '../../widgets/surfaces.dart';
import '../../widgets/waiting.dart';
import 'workout_text.dart';

final _lastWorkoutProvider = FutureProvider.autoDispose<Workout?>((ref) {
  ref.watch(runningWorkoutProvider);
  return ref.watch(trainingProvider).last();
});

/// Starts a workout, and holds the plans.
class WorkoutsScreen extends ConsumerStatefulWidget {
  const WorkoutsScreen({super.key});

  @override
  ConsumerState<WorkoutsScreen> createState() => _WorkoutsScreenState();
}

class _WorkoutsScreenState extends ConsumerState<WorkoutsScreen> {
  /// The keys of the cards from top to bottom.
  final _order = <String>[];

  /// Since a plan was tapped. For this long the page holds still below the
  /// card at the top: the database answers first, and then it changes.
  final _held = Stopwatch();
  static const _holdFor = Duration(milliseconds: 1500);

  bool _starting = false;

  Future<void> _start(
    BuildContext context,
    WidgetRef ref, {
    required String name,
    List<PlannedExercise> exercises = const [],
    String? planId,
    int? session,
  }) async {
    // Two quick taps are one workout.
    if (_starting) return;
    _starting = true;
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
  List<PlannedExercise> _again(Workout w) {
    final all = ref.read(exercisesProvider).value ?? const <Exercise>[];
    PlannedExercise one(WorkoutSetRow s, int sets) {
      final kind = all.where((x) => x.id == s.exerciseId).firstOrNull?.kind;
      final (low, high) = usualRange(
        kind ??
            exercisesById[s.exerciseId]?.kind ??
            (s.minutes == null ? ExerciseKind.load : ExerciseKind.cardio),
      );
      return PlannedExercise(s.exerciseId, sets, s.low ?? low, s.high ?? high);
    }

    return [for (final e in w.exercises) one(e.first, e.length)];
  }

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

  /// The cards in the order they had when the page opened, so that a tap never
  /// moves the card under the finger. New plans go to the top.
  List<(String, Plan?, StarterPlan?)> _cards(List<Plan> plans) {
    final l = context.l, left = [...plans];
    final all = <String, (String, Plan?, StarterPlan?)>{};
    for (final s in StarterPlan.values) {
      final at = left.indexWhere((p) => p.row.name == l.starter(s).$1);
      final key = s.name;
      all[key] = (key, at < 0 ? null : left.removeAt(at), s);
    }
    for (final p in left) {
      all[p.row.id] = (p.row.id, p, null);
    }
    if (_order.isEmpty) {
      String keyOf(Plan p) =>
          all.values.firstWhere((c) => c.$2?.row.id == p.row.id).$1;
      _order.addAll(plans.map(keyOf));
      _order.addAll(all.keys.where((k) => !_order.contains(k)).toList());
    } else {
      _order.insertAll(0, [
        for (final p in left)
          if (!_order.contains(p.row.id)) p.row.id,
      ]);
    }
    return [for (final k in _order) ?all[k]];
  }

  void _tapPlan(Plan? plan, StarterPlan? starter) {
    final l = context.l;
    _held
      ..reset()
      ..start();
    if (plan == null) {
      final (name, _) = l.starter(starter!);
      _change(
        context,
        ref,
        l.planFollowed(name),
        (t) => t.savePlan(
          name: name,
          sessions: l.starterSessions(starter),
          weekdays: starter.weekdays,
        ),
      );
    } else if (plan.row.active) {
      _change(context, ref, l.planStopped, (t) => t.follow(null));
    } else {
      _change(
        context,
        ref,
        l.planFollowed(plan.row.name),
        (t) => t.follow(plan.row.id),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    final loaded = ref.watch(plansProvider);
    final plans = loaded.value;
    final running = ref.watch(runningWorkoutProvider).value;
    final next = ref.watch(nextWorkoutProvider).value;
    final last = ref.watch(_lastWorkoutProvider).value;
    return AppPage(
      title: l.workout,
      body: PageBody(
        whole: true,
        children: [
          if (plans == null)
            Waiting(
              loaded,
              lines: 5,
              problem: l.workoutFailed,
              onRetry: () => ref.invalidate(plansProvider),
            )
          else ...[
            HoldBelow(
              active: () => _held.isRunning && _held.elapsed < _holdFor,
              child: Grow(child: _Swap(child: _top(running, next))),
            ),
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
            for (final (key, plan, starter) in _cards(plans))
              Padding(
                key: ValueKey(key),
                padding: const EdgeInsets.only(bottom: Gap.x7),
                child: _PlanCard(
                  plan,
                  starter,
                  onTap: () => _tapPlan(plan, starter),
                ),
              ),
            RowTile(
              icon: AppIcons.add,
              title: l.ownPlan,
              note: l.ownPlanNote,
              onTap: () async {
                final training = ref.read(trainingProvider);
                final before = plans.where((p) => p.row.active).firstOrNull;
                final id = await training.savePlan(
                  name: l.ownPlan,
                  sessions: [Session('${l.workout} A', const [])],
                  weekdays: const [],
                );
                // A look at an empty plan does not end the one that is
                // followed.
                if (before != null) await training.follow(before.row.id);
                if (!context.mounted) return;
                await context.push('/plan/$id');
                // Nothing was put into it.
                final now = (await training.plans())
                    .where((r) => r.id == id)
                    .map(Plan.new)
                    .firstOrNull;
                if (now != null &&
                    now.row.name == l.ownPlan &&
                    now.sessions.every((s) => s.exercises.isEmpty)) {
                  await training.deletePlan(id);
                }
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
      ),
    );
  }

  /// The workout that runs, or the next one of the plan. Its key changes with
  /// the plan, so that one fades into the other.
  Widget _top(Workout? running, (Plan, int)? next) {
    final l = context.l;
    if (running != null) {
      return Padding(
        key: ValueKey(running.row.id),
        padding: const EdgeInsets.only(bottom: Gap.x18),
        child: _Hero(
          eyebrow: l.workoutRunning,
          title: running.row.name,
          lines: [
            for (final e in running.exercises)
              (e.first.exerciseName, l.setsCount(e.length)),
          ],
          action: l.continueWorkout,
          onTap: () => context.pushReplacement('/workout/${running.row.id}'),
        ),
      );
    }
    if (next == null) {
      return const SizedBox(key: ValueKey(''), width: double.infinity);
    }
    final (plan, i) = next;
    return Column(
      key: ValueKey(plan.row.id),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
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

/// A plan of the user, or a ready-made one that was not used yet.
class _PlanCard extends StatelessWidget {
  const _PlanCard(this.plan, this.starter, {required this.onTap});

  final Plan? plan;
  final StarterPlan? starter;
  final VoidCallback onTap;

  static int _sets(Iterable<Session> all) => all.fold(0, (n, s) => n + s.sets);

  /// Whether nobody changed the ready-made plan.
  bool get _asMade {
    final p = plan, made = starter!;
    if (p == null) return true;
    final sets = made.sessions.fold(
      0,
      (n, s) => n + s.$2.fold(0, (m, e) => m + e.sets),
    );
    return p.row.weekdays == weekdaysToBits(made.weekdays) &&
        p.sessions.length == made.sessions.length &&
        _sets(p.sessions) == sets;
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l, row = plan?.row;
    final name = row?.name ?? l.starter(starter!).$1;
    return Stack(
      children: [
        ChoiceCard(
          title: name,
          // A ready-made plan keeps its words, so that a tap moves nothing.
          note: starter != null && _asMade
              ? l.starter(starter!).$2
              : l.list([
                  weekdayNames(context, row!.weekdays),
                  l.setsCount(_sets(plan!.sessions)),
                ]),
          chosen: row?.active ?? false,
          trailing: const SizedBox(width: CircleButton.area),
          onTap: onTap,
        ),
        if (row != null)
          PositionedDirectional(
            end: Gap.x9,
            top: 0,
            bottom: 0,
            child: Center(
              child: CircleButton(
                icon: AppIcons.edit,
                label: l.editPlan(name),
                bare: true,
                onTap: () => context.push('/plan/${row.id}'),
              ),
            ),
          ),
      ],
    );
  }
}

/// Fades from one child to another with a different key. The new one gives the
/// height, and the old one leaves behind it.
class _Swap extends StatelessWidget {
  const _Swap({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => AnimatedSwitcher(
    duration: Motion.of(context, Motion.move),
    reverseDuration: Motion.of(context, Motion.quick),
    layoutBuilder: (now, before) => Stack(
      alignment: Alignment.topCenter,
      children: [
        for (final w in before)
          Positioned.fill(
            child: OverflowBox(
              maxHeight: double.infinity,
              alignment: Alignment.topCenter,
              child: IgnorePointer(child: ExcludeSemantics(child: w)),
            ),
          ),
        ?now,
      ],
    ),
    child: child,
  );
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
