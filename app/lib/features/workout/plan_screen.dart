import 'dart:async';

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
import '../../widgets/whole_words.dart';
import '../../widgets/common.dart';
import '../../widgets/controls.dart';
import '../../widgets/number_row.dart';
import '../../widgets/pill_label.dart';
import '../../widgets/surfaces.dart';
import 'figure/exercise_sheet.dart';
import 'figure/figure.dart';
import 'workout_text.dart';

/// Changes a plan. Every change is stored at once.
class PlanScreen extends ConsumerStatefulWidget {
  const PlanScreen(this.id, {super.key});

  final String id;

  @override
  ConsumerState<PlanScreen> createState() => _PlanScreenState();
}

class _PlanScreenState extends ConsumerState<PlanScreen> {
  Plan? _plan;
  late final _name = TextEditingController();
  List<Session> _sessions = [];
  Set<int> _days = {};
  int _open = 0;
  bool _gone = false;

  /// Kept, because undo can be tapped after this page has closed.
  late final TrainingRepository _training;

  @override
  void initState() {
    super.initState();
    _training = ref.read(trainingProvider);
    unawaited(_load());
  }

  Future<void> _load() async {
    final all = await _training.watchPlans().first;
    if (!mounted) return;
    setState(() {
      _plan = all.where((p) => p.row.id == widget.id).firstOrNull;
      _gone = _plan == null;
      if (_plan case final p?) {
        _name.text = p.row.name;
        _sessions = [...p.sessions];
        _days = {
          for (var d = 0; d < 7; d++)
            if (p.isOn(d)) d,
        };
      }
    });
  }

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  String get _title =>
      _name.text.trim().isEmpty ? _plan!.row.name : _name.text.trim();

  /// Changing a plan does not start to follow it.
  Future<void> _store() => _training.updatePlan(
    widget.id,
    name: _title,
    sessions: _sessions,
    weekdays: _days,
  );

  void _set(int i, Session s) {
    setState(() => _sessions = [..._sessions]..[i] = s);
    unawaited(_store());
  }

  void _setExercises(int i, List<PlannedExercise> list) =>
      _set(i, Session(_sessions[i].name, list));

  Future<void> _add(int i) async {
    final x = await context.push<Exercise>('/exercises');
    if (x == null) return;
    final (low, high) = usualRange(x.kind);
    Feel.add();
    _setExercises(i, [
      ..._sessions[i].exercises,
      switch (x.kind) {
        ExerciseKind.cardio => PlannedExercise(x.id, 1, low, high),
        _ => PlannedExercise(x.id, 3, low, high),
      },
    ]);
  }

  Future<void> _edit(int i, int j, Exercise x) async {
    final r = await showAppSheet<(PlannedExercise?,)>(
      context,
      title: x.name,
      builder: (_) => _PlannedSheet(x, _sessions[i].exercises[j]),
    );
    if (r == null) return;
    final list = [..._sessions[i].exercises];
    if (r.$1 case final e?) {
      list[j] = e;
    } else {
      list.removeAt(j);
      Feel.takeOut();
    }
    _setExercises(i, list);
  }

  void _toggleDay(int d) {
    Feel.select();
    setState(
      () => _days = _days.contains(d) ? ({..._days}..remove(d)) : {..._days, d},
    );
    unawaited(_store());
  }

  void _addSession() {
    Feel.add();
    setState(() {
      _sessions = [
        ..._sessions,
        Session(
          '${context.l.workout} ${String.fromCharCode(65 + _sessions.length)}',
          const [],
        ),
      ];
      _open = _sessions.length - 1;
    });
    unawaited(_store());
  }

  void _removeSession(int i) {
    final before = _sessions;
    Feel.gone();
    setState(() {
      _sessions = [..._sessions]..removeAt(i);
      _open = -1;
    });
    unawaited(_store());
    showMessage(
      context,
      context.l.workoutRemoved,
      action: MessageAction(
        label: context.l.undo,
        onPressed: () {
          if (mounted) setState(() => _sessions = before);
          _training.updatePlan(
            widget.id,
            name: _title,
            sessions: before,
            weekdays: _days,
          );
        },
      ),
    );
  }

  Future<void> _copy() async {
    final l = context.l;
    final id = await _training.savePlan(
      name: l.copyName(_title),
      sessions: _sessions,
      weekdays: _days,
    );
    await _training.follow(_plan!.row.active ? widget.id : id);
    Feel.add();
    if (mounted) context.pushReplacement('/plan/$id');
  }

  Future<void> _delete() async {
    final l = context.l, before = await _training.plans();
    await _training.deletePlan(widget.id);
    Feel.gone();
    if (!mounted) return;
    showMessage(
      context,
      l.planDeleted,
      action: MessageAction(
        label: l.undo,
        onPressed: () => _training.restorePlans(before),
      ),
    );
    await Navigator.maybePop(context);
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    if (_plan == null) {
      return AppPage(
        title: l.plans,
        children: [if (_gone) AskBox.problem(l.workoutGone)],
      );
    }
    final all = {
      for (final x in ref.watch(exercisesProvider).value ?? exercises) x.id: x,
    };
    Widget figure(Exercise e) => ExerciseFigure(
      e,
      color: Hue.bone,
      onTap: () => showExercise(context, e),
    );
    return AppPage(
      title: _title,
      children: [
        TextField(
          controller: _name,
          decoration: InputDecoration(labelText: l.planName),
          onChanged: (_) {
            setState(() {});
            unawaited(_store());
          },
        ),
        SectionTitle(l.trainingDaysName),
        LayoutBuilder(
          builder: (context, box) {
            // Seven long names, or large text, need two rows.
            final cell = (box.maxWidth - 6 * Gap.x4) / 7 - 2 * Gap.x4;
            final fit = sharedFit(
              context,
              [for (var d = 0; d < 7; d++) l.weekday(d)],
              context.text.labelMedium!,
              cell,
            );
            return Column(
              children: [
                for (final row
                    in fit < 0.75
                        ? const [
                            [0, 1, 2, 3],
                            [4, 5, 6],
                          ]
                        : const [
                            [0, 1, 2, 3, 4, 5, 6],
                          ])
                  Padding(
                    padding: const EdgeInsets.only(bottom: Gap.x4),
                    child: Row(
                      spacing: Gap.x4,
                      children: [
                        for (final d in row)
                          Expanded(
                            child: _Day(
                              l.weekday(d),
                              on: _days.contains(d),
                              onTap: () => _toggleDay(d),
                            ),
                          ),
                      ],
                    ),
                  ),
              ],
            );
          },
        ),
        const SizedBox(height: Gap.x42),
        for (final (i, s) in _sessions.indexed)
          Padding(
            key: ValueKey(i),
            padding: const EdgeInsets.only(bottom: Gap.x7),
            child: AccordionRow(
              title: s.name,
              note: l.setsCount(s.sets),
              open: _open == i,
              onToggle: () => setState(() => _open = _open == i ? -1 : i),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: Gap.x7,
                children: [
                  _SessionName(
                    s.name,
                    onChanged: (n) => _set(i, Session(n, s.exercises)),
                  ),
                  for (final (j, e) in s.exercises.indexed)
                    if (all[e.id] case final x?)
                      RowTile(
                        color: Hue.white,
                        leading: context.largeText ? null : figure(x),
                        above: context.largeText ? figure(x) : null,
                        title: x.name,
                        note: l.list([
                          l.setsCount(e.sets),
                          l.range(x.kind, e.low, e.high),
                        ]),
                        trailing: const Icon(AppIcons.expand, size: 21),
                        onTap: () => _edit(i, j, x),
                      ),
                  OutlinedButton(
                    style: smallPill,
                    onPressed: () => _add(i),
                    child: PillLabel(AppIcons.add, l.addExercise),
                  ),
                  if (_sessions.length > 1)
                    TextButton(
                      onPressed: () => _removeSession(i),
                      child: Text(l.removeWorkout),
                    ),
                ],
              ),
            ),
          ),
        OutlinedButton(
          onPressed: _sessions.length < 7 ? _addSession : null,
          child: PillLabel(AppIcons.add, l.addWorkout),
        ),
        const SizedBox(height: Gap.x42),
        OutlinedButton(
          onPressed: _copy,
          child: PillLabel(AppIcons.copy, l.copyPlan),
        ),
        const SizedBox(height: Gap.x9),
        OutlinedButton(
          onPressed: _delete,
          child: PillLabel(AppIcons.delete, l.deletePlan),
        ),
      ],
    );
  }
}

/// A weekday that is on or off.
class _Day extends StatelessWidget {
  const _Day(this.name, {required this.on, required this.onTap});

  final String name;
  final bool on;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    selected: on,
    child: Pressable(
      color: on ? Hue.carbon : Hue.white,
      shape: const RoundedRectangleBorder(
        borderRadius: Radii.nav,
        side: hairline,
      ),
      onTap: onTap,
      child: SizedBox(
        height: Gap.x53,
        child: Padding(
          padding: const EdgeInsets.all(Gap.x4),
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              name,
              style: context.text.labelMedium?.copyWith(
                color: on ? Hue.white : Hue.obsidian,
              ),
            ),
          ),
        ),
      ),
    ),
  );
}

class _SessionName extends StatefulWidget {
  const _SessionName(this.name, {required this.onChanged});

  final String name;
  final void Function(String) onChanged;

  @override
  State<_SessionName> createState() => _SessionNameState();
}

class _SessionNameState extends State<_SessionName> {
  late final _text = TextEditingController(text: widget.name);

  /// Undo can put another workout into this row.
  @override
  void didUpdateWidget(_SessionName old) {
    super.didUpdateWidget(old);
    if (widget.name != old.name && widget.name != _text.text.trim()) {
      _text.text = widget.name;
    }
  }

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => TextField(
    controller: _text,
    decoration: InputDecoration(
      labelText: context.l.workoutName,
      fillColor: Hue.white,
    ),
    onChanged: (t) {
      if (t.trim().isNotEmpty) widget.onChanged(t.trim());
    },
  );
}

/// How many sets and repetitions an exercise of a plan has.
class _PlannedSheet extends StatefulWidget {
  const _PlannedSheet(this.exercise, this.planned);

  final Exercise exercise;
  final PlannedExercise planned;

  @override
  State<_PlannedSheet> createState() => _PlannedSheetState();
}

class _PlannedSheetState extends State<_PlannedSheet> {
  static const _most = 600.0;
  late final _sets = NumberEntry(
    example: 3,
    min: 1,
    max: 10,
    initial: widget.planned.sets.toDouble(),
  );
  late final _low = NumberEntry(
    example: 8,
    min: 1,
    max: _most,
    initial: widget.planned.low.toDouble(),
  );
  late final _high = NumberEntry(
    example: 12,
    min: 1,
    max: _most,
    initial: widget.planned.high.toDouble(),
  );

  @override
  void initState() {
    super.initState();
    for (final e in [_sets, _low, _high]) {
      e.focus.addListener(() => mounted ? setState(() {}) : null);
    }
  }

  @override
  void dispose() {
    for (final e in [_sets, _low, _high]) {
      e.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l,
        unit = l.kind(switch (widget.exercise.kind) {
          ExerciseKind.load => ExerciseKind.body,
          final k => k,
        });
    final good = [_sets, _low, _high].every((e) => e.own != null);
    Widget row(NumberEntry e, String name, String unit, [NumberEntry? next]) =>
        NumberRow(
          e,
          name: name,
          unit: unit,
          next: next,
          problem: e.own == null && !e.focus.hasFocus
              ? l.typeBetween(NumberEntry.show(e.min), NumberEntry.show(e.max))
              : null,
          onChanged: () => setState(() {}),
        );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        row(_sets, l.sets, '', _low),
        const SizedBox(height: Gap.x9),
        row(_low, l.least, unit, _high),
        const SizedBox(height: Gap.x9),
        row(_high, l.most, unit),
        const SizedBox(height: Gap.x26),
        FilledButton(
          onPressed: !good
              ? null
              : () {
                  final a = _low.own!.round(), b = _high.own!.round();
                  Navigator.pop(context, (
                    PlannedExercise(
                      widget.planned.id,
                      _sets.own!.round(),
                      a < b ? a : b,
                      a < b ? b : a,
                    ),
                  ));
                },
          child: Text(l.done),
        ),
        const SizedBox(height: Gap.x9),
        OutlinedButton(
          onPressed: () => Navigator.pop(context, (null,)),
          child: Text(l.remove),
        ),
      ],
    );
  }
}
