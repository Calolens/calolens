import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:food_core/food_core.dart' show TrainingAge;
import 'package:material_ui/material_ui.dart';
import 'package:training_core/training_core.dart';

import '../../core/diary.dart';
import '../../core/state.dart';
import '../../core/text.dart';
import '../../core/theme.dart';
import '../../core/training.dart';
import '../../core/units.dart';
import '../../widgets/choice_row.dart';
import '../../widgets/common.dart';
import '../../widgets/surfaces.dart';
import '../goals/goal_details.dart';
import '../workout/workout_text.dart';
import 'charts.dart';

/// Far enough back to see progress.
const _reach = 90;

final _workoutsProvider = StreamProvider.autoDispose
    .family<List<Workout>, DateTime>(
      (ref, today) => ref
          .watch(trainingProvider)
          .watchDays(addDays(today, 1 - _reach), today),
    );

/// Sets for each muscle in a week, and the progress of one exercise. Nothing
/// at all for people who log no workouts.
class TrainingCards extends ConsumerStatefulWidget {
  const TrainingCards({required this.today, required this.length, super.key});

  final DateTime today;

  /// Days that the sets are counted over.
  final int length;

  @override
  ConsumerState<TrainingCards> createState() => _TrainingCardsState();
}

class _TrainingCardsState extends ConsumerState<TrainingCards> {
  String? _exercise;
  int? _picked;

  @override
  Widget build(BuildContext context) {
    final l = context.l, today = widget.today;
    final workouts = [
      for (final w
          in ref.watch(_workoutsProvider(today)).value ?? const <Workout>[])
        if (w.done.isNotEmpty) w,
    ];
    if (workouts.isEmpty) return const SizedBox.shrink();
    final known = {
      for (final x in ref.watch(exercisesProvider).value ?? exercises) x.id: x,
    };
    final from = dayKey(addDays(today, 1 - widget.length));
    final lately = [
      for (final w in workouts)
        if (w.row.day.compareTo(from) >= 0) w,
    ];
    final beginner =
        (ref.watch(goalDetailsProvider).value?.trainingAge ??
            TrainingAge.beginner) ==
        TrainingAge.beginner;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionTitle(l.trainingTitle),
        if (lately.isNotEmpty) ...[
          _Muscles(
            {
              for (final e in setsPerMuscle([
                for (final w in lately)
                  for (final s in w.done) ?known[s.exerciseId],
              ]).entries)
                e.key: e.value * 7 / widget.length,
            },
            count: lately.length,
            range: weeklySetRange(beginner: beginner),
          ),
          const SizedBox(height: Gap.x13),
        ],
        _progress(workouts, known),
      ],
    );
  }

  Widget _progress(List<Workout> workouts, Map<String, Exercise> known) {
    final l = context.l;
    // The days of each exercise, with the best set of the day.
    final lines = <Exercise, List<(DateTime, double)>>{};
    for (final w in workouts) {
      for (final sets in w.exercises) {
        final x = known[sets.first.exerciseId];
        if (x == null) continue;
        final best = bestOf(x, [
          for (final s in sets)
            if (s.doneAt != null) s.value,
        ]);
        if (best == null) continue;
        final v = x.kind == ExerciseKind.hold ? best * 60 : best;
        final day = DateTime.parse(w.row.day), line = lines[x] ??= [];
        if (line.isNotEmpty && line.last.$1 == day) {
          if (v > line.last.$2) line.last = (day, v);
        } else {
          line.add((day, v));
        }
      }
    }
    if (lines.isEmpty) return const SizedBox.shrink();
    final all = lines.keys.toList()
      ..sort((a, b) => lines[b]!.length - lines[a]!.length);
    final x = all.where((e) => e.id == _exercise).firstOrNull ?? all.first;
    final loads = x.kind == ExerciseKind.load, units = context.units;
    final points = [
      for (final (day, v) in lines[x]!)
        (day, loads ? units.show(Measure.weight, v) : v),
    ];
    String show(double v) => v.toStringAsFixed(1);
    final values = [for (final p in points) p.$2]..sort();
    return PaperCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: Gap.x18,
        children: [
          Semantics(
            header: true,
            child: Text(l.progress, style: context.text.titleLarge),
          ),
          ChoiceRow<String>(
            title: l.chooseExercise,
            options: [for (final e in all) (e.id, e.name)],
            value: x.id,
            onChanged: (id) => setState(() {
              _exercise = id;
              _picked = null;
            }),
          ),
          if (points.length < 2)
            Text(l.progressSoon, style: context.text.bodyMedium)
          else ...[
            WeightLine(
              points: points,
              from: addDays(widget.today, 1 - _reach),
              length: _reach,
              words: l.progressWords(
                '${points.length}',
                show(values.first),
                show(values.last),
              ),
              valueWords: (i) =>
                  '${l.day(points[i].$1)}, ${show(points[i].$2)}',
              picked: _picked != null && _picked! < points.length
                  ? _picked
                  : null,
              onPick: (i) => setState(() => _picked = i),
            ),
            Text(
              _picked != null && _picked! < points.length
                  ? '${l.day(points[_picked!].$1)}: '
                        '${show(points[_picked!].$2)}'
                  : switch (x.kind) {
                      ExerciseKind.load => l.progressLoad(
                        context.units.unit(Measure.weight),
                      ),
                      ExerciseKind.body => l.progressReps,
                      ExerciseKind.hold => l.progressSeconds,
                      ExerciseKind.cardio => l.progressMinutes,
                    },
              style: context.text.bodySmall,
            ),
          ],
        ],
      ),
    );
  }
}

/// A bar for each muscle, with the recommended range as two thin lines.
class _Muscles extends StatelessWidget {
  const _Muscles(this.sets, {required this.count, required this.range});

  final Map<Muscle, double> sets;
  final int count;
  final ({int low, int high}) range;

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    final most = [
      range.high * 1.2,
      ...sets.values,
    ].reduce((a, b) => a > b ? a : b);
    return PaperCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Semantics(
            header: true,
            child: Text(l.setsPerWeek, style: context.text.titleLarge),
          ),
          const SizedBox(height: Gap.x4),
          Text(l.trainingCount(count), style: context.text.bodySmall),
          const SizedBox(height: Gap.x18),
          for (final m in Muscle.values)
            _MuscleBar(
              name: l.muscle(m),
              sets: sets[m] ?? 0,
              most: most,
              range: range,
            ),
          const SizedBox(height: Gap.x4),
          Text(
            l.setsRangeNote('${range.low}', '${range.high}'),
            style: context.text.bodySmall,
          ),
        ],
      ),
    );
  }
}

class _MuscleBar extends StatelessWidget {
  const _MuscleBar({
    required this.name,
    required this.sets,
    required this.most,
    required this.range,
  });

  final String name;
  final double sets;
  final double most;
  final ({int low, int high}) range;

  @override
  Widget build(BuildContext context) {
    final n = halves((sets * 2).round() / 2);
    return Semantics(
      container: true,
      label: context.l.muscleSets(name, n),
      excludeSemantics: true,
      child: Padding(
        padding: const EdgeInsets.only(bottom: Gap.x13),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: Gap.x4,
          children: [
            Row(
              children: [
                Expanded(child: Text(name, style: context.text.bodyMedium)),
                Text(n, style: context.text.titleMedium),
              ],
            ),
            SizedBox(
              height: Gap.x13,
              child: Turned(
                child: CustomPaint(
                  painter: _BarPainter(
                    sets / most,
                    range.low / most,
                    range.high / most,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BarPainter extends CustomPainter {
  const _BarPainter(this.value, this.low, this.high);

  final double value;
  final double low;
  final double high;

  @override
  void paint(Canvas canvas, Size size) {
    final corner = Radius.circular(size.height / 2);
    RRect bar(double share) =>
        RRect.fromLTRBR(0, 2, size.width * share, size.height - 2, corner);
    canvas.drawRRect(bar(1), Paint()..color = Hue.bone);
    final filled = bar(value.clamp(0, 1).toDouble());
    if (value > 0) canvas.drawRRect(filled, Paint()..color = Hue.carbon);
    for (final at in [low, high]) {
      final x = size.width * at;
      canvas.drawLine(
        Offset(x, 0),
        Offset(x, size.height),
        Paint()
          ..strokeWidth = 1.5
          // White where it crosses the bar.
          ..color = at < value ? Hue.white : Hue.carbon,
      );
    }
  }

  @override
  bool shouldRepaint(_BarPainter old) =>
      old.value != value || old.low != low || old.high != high;
}
