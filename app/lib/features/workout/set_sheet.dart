import 'package:drift/drift.dart' show Value;
import 'package:material_ui/material_ui.dart';
import 'package:training_core/training_core.dart';

import '../../core/db/database.dart';
import '../../core/text.dart';
import '../../core/theme.dart';
import '../../core/units.dart';
import '../../widgets/controls.dart';
import '../../widgets/number_row.dart';

/// Changes the amounts of a set. Returns the new set, or null for "delete it".
/// Nothing at all when the sheet was closed.
Future<(WorkoutSetRow?,)?> showSetSheet(
  BuildContext context,
  Exercise exercise,
  WorkoutSetRow set,
  int number,
) => showAppSheet<(WorkoutSetRow?,)>(
  context,
  title: context.l.setNumber('$number'),
  builder: (_) => _SetSheet(exercise, set),
);

class _SetSheet extends StatefulWidget {
  const _SetSheet(this.exercise, this.set);

  final Exercise exercise;
  final WorkoutSetRow set;

  @override
  State<_SetSheet> createState() => _SetSheetState();
}

class _SetSheetState extends State<_SetSheet> {
  late final _kg = NumberEntry(
    example: 0,
    min: 0,
    max: 600,
    step: widget.exercise.step == 2 ? 2 : 2.5,
    measure: Measure.weight,
    usStep: usWeightStep,
    initial: widget.set.kg ?? 0,
  );
  late final _reps = NumberEntry(
    example: 8,
    min: 1,
    max: 200,
    initial: (widget.set.reps ?? 8).toDouble(),
  );
  late final _seconds = NumberEntry(
    example: 30,
    min: 5,
    max: 900,
    step: 5,
    initial: ((widget.set.minutes ?? 0.5) * 60).roundToDouble().clamp(5, 900),
  );
  late final _minutes = NumberEntry(
    example: 20,
    min: 1,
    max: 600,
    initial: (widget.set.minutes ?? 20).clamp(1, 600),
  );

  List<NumberEntry> get _shown => switch (widget.exercise.kind) {
    ExerciseKind.load || ExerciseKind.body => [_kg, _reps],
    ExerciseKind.hold => [_seconds],
    ExerciseKind.cardio => [_minutes],
  };

  @override
  void initState() {
    super.initState();
    for (final e in [_kg, _reps, _seconds, _minutes]) {
      e.focus.addListener(() => mounted ? setState(() {}) : null);
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _kg.units = context.units;
  }

  @override
  void dispose() {
    for (final e in [_kg, _reps, _seconds, _minutes]) {
      e.dispose();
    }
    super.dispose();
  }

  void _done() {
    final kind = widget.exercise.kind;
    final kg = _kg.own;
    Navigator.pop(context, (
      switch (kind) {
        ExerciseKind.load || ExerciseKind.body => widget.set.copyWith(
          kg: Value(kind == ExerciseKind.body && kg == 0 ? null : kg),
          reps: Value(_reps.own!.round()),
        ),
        ExerciseKind.hold => widget.set.copyWith(
          minutes: Value(_seconds.own! / 60),
        ),
        ExerciseKind.cardio => widget.set.copyWith(
          minutes: Value(_minutes.own),
        ),
      },
    ));
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l, kind = widget.exercise.kind;
    Widget row(NumberEntry e, String name, String unit, {NumberEntry? next}) =>
        NumberRow(
          e,
          name: name,
          unit: unit,
          next: next,
          problem: e.own == null && !e.focus.hasFocus
              ? l.typeBetween(
                  NumberEntry.show(e.shownMin),
                  NumberEntry.show(e.shownMax),
                )
              : null,
          onChanged: () => setState(() {}),
        );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(widget.exercise.name, style: context.text.bodyMedium),
        const SizedBox(height: Gap.x18),
        ...switch (kind) {
          ExerciseKind.load => [
            row(_kg, l.weight, context.units.unit(Measure.weight), next: _reps),
            const SizedBox(height: Gap.x9),
            row(_reps, l.kindBody, ''),
          ],
          ExerciseKind.body => [
            row(_reps, l.kindBody, '', next: _kg),
            const SizedBox(height: Gap.x9),
            row(_kg, l.extraWeight, context.units.unit(Measure.weight)),
          ],
          ExerciseKind.hold => [row(_seconds, l.kindHold, '')],
          ExerciseKind.cardio => [row(_minutes, l.kindCardio, '')],
        },
        const SizedBox(height: Gap.x26),
        FilledButton(
          onPressed: _shown.every((e) => e.own != null) ? _done : null,
          child: Text(l.done),
        ),
        const SizedBox(height: Gap.x9),
        OutlinedButton(
          onPressed: () => Navigator.pop(context, (null,)),
          child: Text(l.deleteSet),
        ),
      ],
    );
  }
}
