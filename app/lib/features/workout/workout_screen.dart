import 'dart:async';

import 'package:drift/drift.dart' show Value;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:training_core/training_core.dart';

import '../../core/db/database.dart';
import '../../core/diary.dart';
import '../../core/icons.dart';
import '../../core/motion.dart';
import '../../core/reminders.dart';
import '../../core/settings.dart';
import '../../core/state.dart';
import '../../core/text.dart';
import '../../core/theme.dart';
import '../../core/training.dart';
import '../../core/units.dart';
import '../../widgets/common.dart';
import '../../widgets/controls.dart';
import '../../widgets/fold.dart';
import '../../widgets/grow.dart';
import '../../widgets/pill_label.dart';
import '../../widgets/signed_line.dart';
import '../../widgets/surfaces.dart';
import '../../widgets/waiting.dart';
import '../reminders/reminder_facts.dart';
import 'figure/exercise_sheet.dart';
import 'figure/figure.dart';
import 'set_sheet.dart';
import 'workout_text.dart';

/// A workout while it is done, and later to look at or to correct. Every set
/// is stored at once, so nothing is lost when the app closes.
class WorkoutScreen extends ConsumerStatefulWidget {
  const WorkoutScreen(this.id, {super.key});

  final String id;

  @override
  ConsumerState<WorkoutScreen> createState() => _WorkoutScreenState();
}

class _WorkoutScreenState extends ConsumerState<WorkoutScreen> {
  bool _leaving = false;

  /// Kept, because undo can be tapped after this page has closed.
  late final TrainingRepository _training;

  @override
  void initState() {
    super.initState();
    _training = ref.read(trainingProvider);
  }

  void _undoable(String text, Future<void> Function() undo) => showMessage(
    context,
    text,
    action: MessageAction(label: context.l.undo, onPressed: undo),
  );

  /// The time a set was done. A workout of another day has no real times.
  DateTime _now(Workout w) {
    final now = DateTime.now();
    return dayKey(now) == w.row.day ? now : w.row.startedAt;
  }

  Future<void> _toggle(
    Workout w,
    Exercise x,
    List<WorkoutSetRow> sets,
    WorkoutSetRow s,
  ) async {
    final done = s.doneAt == null;
    // The first time, there is no weight to fill in, so it is asked for.
    if (done && x.kind == ExerciseKind.load && s.kg == null) {
      final next = await _edit(x, sets, s);
      if (next == null || !mounted) return;
      s = next;
    }
    done ? Feel.add() : Feel.takeOut();
    await _training.saveSet(s.copyWith(doneAt: Value(done ? _now(w) : null)));
  }

  /// Returns the changed set, or null.
  Future<WorkoutSetRow?> _edit(
    Exercise x,
    List<WorkoutSetRow> sets,
    WorkoutSetRow s,
  ) async {
    final r = await showSetSheet(context, x, s, sets.indexOf(s) + 1);
    if (r == null || !mounted) return null;
    final next = r.$1;
    if (next == null) {
      await _training.deleteSets([s]);
      Feel.gone();
      if (!mounted) return null;
      _undoable(context.l.setDeleted, () => _training.restoreSets([s]));
      return null;
    }
    await _training.saveSet(next);
    // The sets after it that had the same weight follow.
    if (next.kg == s.kg) return next;
    for (final o in sets.skip(sets.indexOf(s) + 1)) {
      if (o.doneAt == null && o.kg == s.kg) {
        await _training.saveSet(o.copyWith(kg: Value(next.kg)));
      }
    }
    return next;
  }

  Future<void> _remove(List<WorkoutSetRow> sets) async {
    await _training.deleteSets(sets);
    Feel.gone();
    if (!mounted) return;
    _undoable(
      context.l.exerciseRemoved(sets.first.exerciseName),
      () => _training.restoreSets(sets),
    );
  }

  Future<void> _add() async {
    final x = await context.push<Exercise>('/exercises');
    if (x == null) return;
    await _training.addTo(widget.id, x);
    Feel.add();
  }

  Future<void> _finish(Workout w) async {
    if (_leaving) return;
    setState(() => _leaving = true);
    final l = context.l;
    final kept = await _training.finish(w, now: _now(w));
    kept ? Feel.success() : Feel.gone();
    if (!mounted) return;
    _undoable(
      kept ? l.workoutSaved(l.setsCount(w.done.length)) : l.workoutNothing,
      () => _training.restore(w),
    );
    await Navigator.maybePop(context);
  }

  Future<void> _delete(Workout w) async {
    if (_leaving) return;
    setState(() => _leaving = true);
    await _training.delete(w.row.id);
    Feel.gone();
    if (!mounted) return;
    _undoable(context.l.workoutDeleted, () => _training.restore(w));
    await Navigator.maybePop(context);
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l, loaded = ref.watch(workoutProvider(widget.id));
    final w = loaded.value;
    if (w == null) {
      return AppPage(
        title: l.workout,
        children: [
          if (!loaded.hasValue)
            Waiting(
              loaded,
              lines: 5,
              problem: l.workoutFailed,
              onRetry: () => ref.invalidate(workoutProvider(widget.id)),
            )
          else if (!_leaving)
            AskBox.problem(
              l.workoutGone,
              actions: [
                FilledButton(
                  onPressed: () =>
                      context.canPop() ? context.pop() : context.go('/'),
                  child: Text(l.goBack),
                ),
              ],
            ),
        ],
      );
    }
    final all = {
      for (final x in ref.watch(exercisesProvider).value ?? exercises) x.id: x,
    };
    final groups = w.exercises;
    return AppPage(
      title: w.row.name,
      actions: [
        CircleButton(
          icon: AppIcons.delete,
          label: l.deleteWorkout,
          onTap: () => _delete(w),
        ),
      ],
      action: w.running
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _Rest(w),
                FilledButton(
                  onPressed: () => _finish(w),
                  child: Text(l.finishWorkout),
                ),
              ],
            )
          : null,
      children: [
        if (!w.running)
          Padding(
            padding: const EdgeInsets.only(bottom: Gap.x18),
            child: Text(
              l.list([l.day(DateTime.parse(w.row.day)), l.workoutFacts(w)]),
              style: context.text.bodyMedium?.copyWith(color: Hue.ash),
            ),
          ),
        for (final sets in groups)
          Padding(
            key: ValueKey((widget.id, sets.first.exercise)),
            padding: const EdgeInsets.only(bottom: Gap.x13),
            child: _ExerciseCard(
              all[sets.first.exerciseId] ??
                  // It was deleted, but the workout still has it.
                  Exercise(
                    sets.first.exerciseId,
                    sets.first.exerciseName,
                    null,
                    kind: sets.first.reps == null
                        ? ExerciseKind.cardio
                        : ExerciseKind.load,
                  ),
              sets,
              running: w.running,
              onToggle: (x, sets, s) => _toggle(w, x, sets, s),
              onEdit: _edit,
              onAddSet: () {
                Feel.add();
                _training.addSet(sets.last);
              },
              onRemove: () => _remove(sets),
            ),
          ),
        if (groups.isEmpty)
          FilledButton(
            onPressed: _add,
            child: PillLabel(AppIcons.add, l.workoutNoExercises),
          )
        else
          OutlinedButton(
            onPressed: _add,
            child: PillLabel(AppIcons.add, l.addExercise),
          ),
      ],
    );
  }
}

/// One exercise with its sets.
class _ExerciseCard extends ConsumerWidget {
  const _ExerciseCard(
    this.exercise,
    this.sets, {
    required this.running,
    required this.onToggle,
    required this.onEdit,
    required this.onAddSet,
    required this.onRemove,
  });

  final Exercise exercise;
  final List<WorkoutSetRow> sets;
  final bool running;
  final void Function(Exercise, List<WorkoutSetRow>, WorkoutSetRow) onToggle;
  final void Function(Exercise, List<WorkoutSetRow>, WorkoutSetRow) onEdit;
  final VoidCallback onAddSet;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l, first = sets.first;
    final range = first.low == null || first.high == null
        ? null
        : l.range(exercise.kind, first.low!, first.high!);
    final before = running
        ? ref.watch(_beforeProvider(exercise.id)).value ?? const []
        : const <WorkoutSetRow>[];
    final heavier =
        first.high != null &&
        nextStep(
          exercise,
          [for (final s in before) s.value],
          low: first.low!,
          high: first.high!,
        ).heavier;
    final figure = ExerciseFigure(
      exercise,
      color: Hue.bone,
      onTap: () => showExercise(context, exercise),
    );
    return PaperCard(
      padding: const EdgeInsets.all(Gap.x13),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              if (!context.largeText) ...[
                figure,
                const SizedBox(width: Gap.x11),
              ],
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: Gap.x4,
                  children: [
                    if (context.largeText) figure,
                    Semantics(
                      header: true,
                      child: Text(
                        exercise.name,
                        style: context.text.titleLarge,
                      ),
                    ),
                    Text(
                      l.list([l.muscle(exercise.main), ?range]),
                      style: context.text.bodySmall,
                    ),
                  ],
                ),
              ),
              CircleButton(
                icon: AppIcons.close,
                label: l.removeExercise(exercise.name),
                bare: true,
                onTap: onRemove,
              ),
            ],
          ),
          const SizedBox(height: Gap.x9),
          if (heavier)
            Padding(
              padding: const EdgeInsets.only(bottom: Gap.x9),
              child: Sticker(
                color: Hue.info,
                padding: const EdgeInsets.all(Gap.x13),
                child: SignedLine(AppIcons.trendUp, l.heavierNote, small: true),
              ),
            ),
          Grow(
            child: Column(
              children: [
                for (final (i, s) in sets.indexed)
                  Padding(
                    key: ValueKey(s.id),
                    padding: const EdgeInsets.only(bottom: Gap.x7),
                    child: _SetRow(
                      i + 1,
                      exercise,
                      s,
                      onToggle: () => onToggle(exercise, sets, s),
                      onEdit: () => onEdit(exercise, sets, s),
                    ),
                  ),
              ],
            ),
          ),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: TextButton(
              onPressed: onAddSet,
              child: PillLabel(AppIcons.add, l.addSet),
            ),
          ),
        ],
      ),
    );
  }
}

/// What was done in the last workout with an exercise.
final _beforeProvider = FutureProvider.autoDispose
    .family<List<WorkoutSetRow>, String>(
      (ref, id) => ref.watch(trainingProvider).lastSets(id),
    );

/// One set: a tap on the amount changes it, a tap on the circle finishes it.
class _SetRow extends StatelessWidget {
  const _SetRow(
    this.number,
    this.exercise,
    this.set, {
    required this.onToggle,
    required this.onEdit,
  });

  final int number;
  final Exercise exercise;
  final WorkoutSetRow set;
  final VoidCallback onToggle;
  final VoidCallback onEdit;

  bool get _asks => exercise.kind == ExerciseKind.load && set.kg == null;

  Widget _part(String text) => Builder(
    builder: (context) => FittedBox(
      fit: BoxFit.scaleDown,
      alignment: AlignmentDirectional.centerStart,
      child: Text(text, style: context.text.titleMedium),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final l = context.l, done = set.doneAt != null;
    final parts = l.setParts(context.units, exercise.kind, set);
    return Material(
      color: Hue.bone,
      borderRadius: Radii.card,
      clipBehavior: Clip.antiAlias,
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: Semantics(
                button: true,
                label: l.changeSet('$number', exercise.name),
                value: l.list(parts),
                excludeSemantics: true,
                onTap: onEdit,
                child: InkWell(
                  onTap: onEdit,
                  child: Padding(
                    padding: const EdgeInsetsDirectional.only(start: Gap.x13),
                    child: Row(
                      children: [
                        SizedBox(
                          width: Gap.x31,
                          child: Text(
                            '$number',
                            style: context.text.bodyMedium?.copyWith(
                              color: Hue.ash,
                            ),
                          ),
                        ),
                        Expanded(
                          child: context.largeText
                              ? Padding(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: Gap.x9,
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [for (final p in parts) _part(p)],
                                  ),
                                )
                              : _asks
                              // The words that ask for a weight are longer
                              // than a weight, in some languages much longer.
                              ? Padding(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: Gap.x9,
                                  ),
                                  child: Wrap(
                                    spacing: Gap.x18,
                                    children: [for (final p in parts) _part(p)],
                                  ),
                                )
                              : Row(
                                  spacing: Gap.x9,
                                  children: [
                                    for (final p in parts)
                                      Expanded(child: _part(p)),
                                  ],
                                ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            Semantics(
              button: true,
              checked: done,
              label: l.setDone('$number', exercise.name, l.list(parts)),
              excludeSemantics: true,
              onTap: onToggle,
              child: InkWell(
                onTap: onToggle,
                child: SizedBox(
                  width: Gap.x70,
                  height: Gap.x55,
                  child: Center(child: SetCheck(done: done)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// An empty circle that turns into a check on carbon.
class SetCheck extends StatelessWidget {
  const SetCheck({required this.done, super.key});

  final bool done;

  @override
  Widget build(BuildContext context) => AnimatedContainer(
    duration: Motion.of(context, Motion.quick),
    width: Gap.x31,
    height: Gap.x31,
    decoration: BoxDecoration(
      color: done ? Hue.carbon : Hue.white,
      shape: BoxShape.circle,
      border: const Border.fromBorderSide(hairline),
    ),
    child: done ? const Icon(AppIcons.check, size: 18, color: Hue.white) : null,
  );
}

/// The rest after the last set of today: how much is left, then how long it is
/// over. A tap changes its length.
class _Rest extends ConsumerStatefulWidget {
  const _Rest(this.workout);

  final Workout workout;

  @override
  ConsumerState<_Rest> createState() => _RestState();
}

class _RestState extends ConsumerState<_Rest> {
  late final Timer _tick;
  bool _choosing = false;

  /// The rest that a signal was given for, or that was over from the start.
  DateTime? _told;

  /// After this the pause is over, and the time says nothing any more.
  static const _longest = Duration(minutes: 15);

  DateTime? get _end =>
      restEndOf(widget.workout, ref.read(settingsProvider).restSeconds);

  @override
  void initState() {
    super.initState();
    final end = _end;
    if (end != null && !end.isAfter(DateTime.now())) _told = end;
    _tick = Timer.periodic(const Duration(seconds: 1), (_) => _second());
  }

  void _second() {
    final end = _end, now = DateTime.now();
    if (end != null && !end.isAfter(now) && end != _told) {
      _told = end;
      final on = ref.read(settingsProvider).reminders.on;
      // Not for one that ended long ago, while the phone was away.
      if (on.contains(ReminderKind.rest) &&
          now.difference(end) < const Duration(seconds: 3)) {
        Feel.rested();
      }
    }
    setState(() {});
  }

  @override
  void dispose() {
    _tick.cancel();
    super.dispose();
  }

  void _choose(int seconds) {
    setState(() => _choosing = false);
    ref
        .read(settingsProvider.notifier)
        .change((s) => s.copyWith(restSeconds: seconds))
        .ignore();
    // A shorter rest may be over with this choice, which needs no signal.
    final end = restEndOf(widget.workout, seconds);
    if (end != null && !end.isAfter(DateTime.now())) _told = end;
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l, w = widget.workout, now = DateTime.now();
    final rest = ref.watch(settingsProvider.select((s) => s.restSeconds));
    final end = restEndOf(w, rest);
    final left = end?.difference(now);
    final since = left == null ? null : Duration(seconds: rest) - left;
    final shown =
        since != null &&
        since < _longest &&
        !since.isNegative &&
        w.row.day == dayKey(now);
    if (!shown) return const Fold(child: null);
    // The last second counts to the end, so that 0:00 is the end.
    final s = (left!.inMilliseconds / 1000).ceil();
    return Fold(
      child: Padding(
        padding: const EdgeInsets.only(bottom: Gap.x4),
        child: Column(
          children: [
            Semantics(
              button: true,
              expanded: _choosing,
              label: l.restLength(clock(rest)),
              excludeSemantics: true,
              child: InkWell(
                customBorder: const StadiumBorder(),
                onTap: () {
                  Feel.select();
                  setState(() => _choosing = !_choosing);
                },
                child: ConstrainedBox(
                  constraints: const BoxConstraints(minHeight: 48),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: Gap.x18),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      spacing: Gap.x7,
                      children: [
                        const Icon(AppIcons.timer, size: 18),
                        Flexible(
                          child: Text(
                            s > 0
                                ? l.restLeft(clock(s))
                                : l.restOver(clock(-s)),
                            style: CountTo.figures(context.text.bodyMedium),
                          ),
                        ),
                        Icon(
                          _choosing ? AppIcons.collapse : AppIcons.expand,
                          size: 18,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            Fold(
              child: !_choosing
                  ? null
                  : Padding(
                      padding: const EdgeInsets.only(bottom: Gap.x9),
                      child: Segments<int>(
                        options: [
                          for (final c in AppSettings.restChoices)
                            (c, clock(c)),
                        ],
                        value: rest,
                        onChanged: _choose,
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

/// "2:00".
String clock(int seconds) =>
    '${seconds ~/ 60}:${(seconds % 60).toString().padLeft(2, '0')}';
