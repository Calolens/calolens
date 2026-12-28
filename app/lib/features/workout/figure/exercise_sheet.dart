import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:training_core/training_core.dart';

import '../../../core/language.dart';
import '../../../core/text.dart';
import '../../../core/theme.dart';
import '../../../widgets/controls.dart';
import '../../../widgets/grow.dart';
import '../workout_text.dart';
import 'figure.dart';
import 'moves.dart';

/// The languages that have their own tips.
const tipLanguages = {'en', 'hi'};

/// Whether the tips are written in the language of the app.
final tipsTranslatedProvider = Provider<bool>(
  (ref) => tipLanguages.contains(ref.watch(appLanguageProvider).code),
);

/// Three short tips for each exercise. In the file the name of an exercise
/// has a `#` before it, and each tip is a line.
final exerciseTipsProvider = FutureProvider<Map<String, List<String>>>((
  ref,
) async {
  final code = ref.watch(tipsTranslatedProvider)
      ? ref.watch(appLanguageProvider).code
      : 'en';
  return readTips(await rootBundle.loadString('assets/exercises/$code.txt'));
});

@visibleForTesting
Map<String, List<String>> readTips(String text) {
  final all = <String, List<String>>{};
  for (final line in text.split('\n').map((s) => s.trim())) {
    if (line.startsWith('#')) {
      all[line.substring(1).trim()] = [];
    } else if (line.isNotEmpty) {
      all.values.last.add(line);
    }
  }
  return all;
}

/// Shows how [exercise] is done. With [add] it can also be chosen: then the
/// answer is true.
Future<bool> showExercise(
  BuildContext context,
  Exercise exercise, {
  bool add = false,
}) async =>
    await showAppSheet<bool>(
      context,
      title: exercise.name,
      builder: (_) => _HowTo(exercise, add: add),
    ) ??
    false;

class _HowTo extends ConsumerWidget {
  const _HowTo(this.exercise, {required this.add});

  final Exercise exercise;
  final bool add;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l, e = exercise, main = e.main;
    final tips = ref.watch(exerciseTipsProvider).value?[e.id] ?? const [];
    final translated = ref.watch(tipsTranslatedProvider);
    final gear = switch (e.gear) {
      Gear.none => null,
      Gear.dumbbell => l.gearDumbbell,
      Gear.barbell => l.gearBarbell,
      Gear.machine => l.gearMachine,
    };
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        MovingFigure(e, moveOf(e.id)!),
        const SizedBox(height: Gap.x18),
        if (main != null) _Fact(l.worksMost, l.muscle(main), Hue.yellow),
        if (e.helping.isNotEmpty)
          _Fact(l.helps, l.names(e.helping.map(l.muscle)), Hue.blue),
        if (gear != null) _Fact(l.youNeed, gear, null),
        Grow(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (tips.isNotEmpty) const SizedBox(height: Gap.x13),
              // One column for the numbers, so that all tips start in line.
              // English reads from left to right on a page of any direction.
              Directionality(
                textDirection: translated
                    ? Directionality.of(context)
                    : TextDirection.ltr,
                child: Table(
                  columnWidths: const {0: IntrinsicColumnWidth()},
                  children: [
                    for (final (i, t) in tips.indexed)
                      TableRow(
                        children: [
                          Padding(
                            padding: const EdgeInsetsDirectional.only(
                              end: Gap.x9,
                            ),
                            child: Text(
                              '${i + 1}.',
                              style: context.text.titleMedium,
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(bottom: Gap.x9),
                            child: Text(t, style: context.text.bodyMedium),
                          ),
                        ],
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: Gap.x9),
        Text(
          translated
              ? l.tipsUnchecked
              : '${l.tipsUnchecked} ${l.tipsInEnglish}',
          style: context.text.bodySmall,
        ),
        if (add) ...[
          const SizedBox(height: Gap.x26),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(l.add),
          ),
        ],
      ],
    );
  }
}

/// "Works most: Chest", with the colour of the drawing before it.
class _Fact extends StatelessWidget {
  const _Fact(this.what, this.words, this.color);

  final String what;
  final String words;
  final Color? color;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: Gap.x7),
    child: MergeSemantics(
      child: Row(
        spacing: Gap.x9,
        children: [
          Container(
            width: Gap.x13,
            height: Gap.x13,
            decoration: color == null
                ? null
                : BoxDecoration(
                    color: color,
                    shape: BoxShape.circle,
                    border: const Border.fromBorderSide(hairline),
                  ),
          ),
          Expanded(
            child: Text.rich(
              TextSpan(
                children: [
                  TextSpan(text: '$what  ', style: context.text.bodySmall),
                  TextSpan(text: words, style: context.text.titleMedium),
                ],
              ),
            ),
          ),
        ],
      ),
    ),
  );
}
