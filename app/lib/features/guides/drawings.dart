import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:food_core/food_core.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/state.dart';
import '../../core/text.dart';
import '../../core/theme.dart';
import '../../widgets/common.dart';
import '../../widgets/surfaces.dart';
import 'guide.dart';

/// Foods and what is in them, from the food table of the app.
class FoodTable extends ConsumerWidget {
  const FoodTable(this.table, {super.key});

  final GuideFoods table;

  static final _foods = FutureProvider.autoDispose.family<Food?, String>(
    (ref, id) => ref.watch(foodsProvider).byId(id),
  );

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l;
    if (table.value == FoodValue.kcal &&
        ref.watch(settingsProvider.select((s) => s.hideNumbers))) {
      return const SizedBox.shrink();
    }
    final rows = [
      for (final r in table.rows)
        (r, ref.watch(_foods(r.id)).value?.per100g.scale(r.grams / 100)),
    ];
    double of(Nutrients n) => switch (table.value) {
      FoodValue.protein => n.protein,
      FoodValue.fat => n.fat,
      FoodValue.carbs => n.carbs,
      FoodValue.fibre => n.fiber ?? 0,
      FoodValue.kcal => n.kcal,
    };
    final most = [
      for (final (_, n) in rows)
        if (n != null) of(n),
    ].fold(1.0, (a, b) => b > a ? b : a);
    return PaperCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: Gap.x13,
        children: [
          Text(switch (table.value) {
            FoodValue.protein => l.protein,
            FoodValue.fat => l.fatName,
            FoodValue.carbs => l.carbs,
            FoodValue.fibre => l.fiber,
            FoodValue.kcal => l.energy,
          }, style: context.text.titleMedium),
          for (final (r, n) in rows)
            _Amount(
              name: r.name,
              says: n == null
                  ? '…'
                  : table.value == FoodValue.kcal
                  ? l.kcal(fmt(of(n)))
                  : l.measure(fmt(of(n)), 'g'),
              share: n == null ? 0 : of(n) / most,
              color: switch (table.value) {
                FoodValue.protein => Macro.protein.color,
                FoodValue.fat => Macro.fat.color,
                FoodValue.carbs => Macro.carbs.color,
                _ => Hue.carbon,
              },
            ),
        ],
      ),
    );
  }
}

/// Amounts that the text itself gives.
class AmountBars extends StatelessWidget {
  const AmountBars(this.bars, {super.key});

  final GuideBars bars;

  @override
  Widget build(BuildContext context) {
    final most = bars.rows.fold(0.0, (a, r) => r.value > a ? r.value : a);
    return PaperCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: Gap.x13,
        children: [
          for (final r in bars.rows)
            _Amount(
              name: r.name,
              says: r.says,
              share: r.value / most,
              color: Hue.carbon,
            ),
        ],
      ),
    );
  }
}

class _Amount extends StatelessWidget {
  const _Amount({
    required this.name,
    required this.says,
    required this.share,
    required this.color,
  });

  final String name;
  final String says;
  final double share;
  final Color color;

  @override
  Widget build(BuildContext context) => MergeSemantics(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: Gap.x4,
      children: [
        // Below each other when both do not fit on one line.
        Wrap(
          alignment: WrapAlignment.spaceBetween,
          spacing: Gap.x13,
          children: [
            Text(name, style: context.text.bodyMedium),
            Text(says, style: context.text.titleSmall),
          ],
        ),
        ExcludeSemantics(
          child: Bar(value: share, color: color, height: Gap.x13),
        ),
      ],
    ),
  );
}

/// Steps with their numbers, one below the other.
class StepList extends StatelessWidget {
  const StepList(this.steps, {super.key});

  final List<String> steps;

  @override
  Widget build(BuildContext context) => PaperCard(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: Gap.x13,
      children: [
        for (final (i, s) in steps.indexed)
          MergeSemantics(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: Gap.x13,
              children: [
                Text('${i + 1}', style: context.text.titleLarge),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(top: Gap.x4),
                    child: Text(s, style: context.text.bodyMedium),
                  ),
                ),
              ],
            ),
          ),
      ],
    ),
  );
}

class GuidePicture extends StatelessWidget {
  const GuidePicture(this.drawing, {super.key});

  final GuideDrawing drawing;

  @override
  Widget build(BuildContext context) => PaperCard(
    child: switch (drawing.art) {
      GuideArt.sameWeight => _SameWeight(drawing.words),
      GuideArt.average => _Average(drawing.words),
    },
  );
}

/// Two bodies of the same weight, made of different things. The words are:
/// before, after, muscle, fat, the rest, and what the drawing says.
class _SameWeight extends StatelessWidget {
  const _SameWeight(this.words);

  final List<String> words;

  static const _parts = [
    (color: Color(0xFFFFFFFF), before: 0.44, after: 0.44),
    (color: Hue.yellow, before: 0.24, after: 0.17),
    (color: Hue.pink, before: 0.32, after: 0.39),
  ];

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    spacing: Gap.x18,
    children: [
      ExcludeSemantics(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: Gap.x18,
          children: [
            for (final (i, title) in words.take(2).indexed)
              Expanded(
                child: Column(
                  spacing: Gap.x9,
                  children: [
                    Container(
                      height: 180,
                      clipBehavior: Clip.antiAlias,
                      decoration: const BoxDecoration(borderRadius: Radii.card),
                      foregroundDecoration: const BoxDecoration(
                        borderRadius: Radii.card,
                        border: Border.fromBorderSide(hairline),
                      ),
                      child: Column(
                        children: [
                          for (final (n, p) in _parts.indexed)
                            Expanded(
                              flex: ((i == 0 ? p.before : p.after) * 100)
                                  .round(),
                              child: Container(
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  color: p.color,
                                  border: n == 0
                                      ? null
                                      : const Border(top: hairline),
                                ),
                                alignment: Alignment.center,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: Gap.x7,
                                ),
                                child: Text(
                                  words[const [4, 3, 2][n]],
                                  textAlign: TextAlign.center,
                                  // The parts have a fixed height.
                                  textScaler: TextScaler.noScaling,
                                  style: context.text.bodySmall?.copyWith(
                                    color: Hue.obsidian,
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                    Text(
                      title,
                      textAlign: TextAlign.center,
                      style: context.text.titleSmall,
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
      Text(words[5], style: context.text.bodySmall),
    ],
  );
}

/// Weights that jump from day to day, and their calm average. The words are:
/// one day, the average, and what the drawing says.
class _Average extends StatelessWidget {
  const _Average(this.words);

  final List<String> words;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    spacing: Gap.x13,
    children: [
      const ExcludeSemantics(
        child: SizedBox(height: 140, child: CustomPaint(painter: _Weights())),
      ),
      Wrap(
        spacing: Gap.x18,
        runSpacing: Gap.x4,
        children: [
          for (final (i, w) in words.take(2).indexed)
            Row(
              mainAxisSize: MainAxisSize.min,
              spacing: Gap.x7,
              children: [
                Container(
                  width: i == 0 ? 9 : 18,
                  height: i == 0 ? 9 : 3,
                  decoration: BoxDecoration(
                    color: i == 0 ? Hue.pink : Hue.carbon,
                    shape: i == 0 ? BoxShape.circle : BoxShape.rectangle,
                    border: i == 0
                        ? const Border.fromBorderSide(hairline)
                        : null,
                  ),
                ),
                Flexible(child: Text(w, style: context.text.bodySmall)),
              ],
            ),
        ],
      ),
      Text(words[2], style: context.text.bodySmall),
    ],
  );
}

class _Weights extends CustomPainter {
  const _Weights();

  /// An example in kg: three weeks that lose about 0.4 kg each.
  static const days = [
    80.2, 80.9, 79.8, 80.4, 79.6, 80.6, 80.0, //
    79.4, 80.3, 80.1, 79.2, 79.9, 79.3, 79.7,
    79.8, 79.0, 79.6, 78.8, 79.4, 78.7, 79.2,
  ];

  @override
  void paint(Canvas canvas, Size size) {
    final edge = Paint()
      ..color = Hue.carbon
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    Offset at(double day, double kg) => Offset(
      6 + (size.width - 12) * day / (days.length - 1),
      6 + (size.height - 12) * (81 - kg) / 2.4,
    );
    for (final (i, kg) in days.indexed) {
      canvas
        ..drawCircle(at(i.toDouble(), kg), 4.5, Paint()..color = Hue.pink)
        ..drawCircle(at(i.toDouble(), kg), 4.5, edge);
    }
    final line = Path();
    for (var w = 0; w < 3; w++) {
      final mean = days.skip(w * 7).take(7).reduce((a, b) => a + b) / 7;
      final p = at(w * 7 + 3, mean);
      w == 0 ? line.moveTo(p.dx, p.dy) : line.lineTo(p.dx, p.dy);
      canvas.drawCircle(p, 5, Paint()..color = Hue.carbon);
    }
    canvas.drawPath(line, edge..strokeWidth = 3);
  }

  @override
  bool shouldRepaint(_Weights oldDelegate) => false;
}
