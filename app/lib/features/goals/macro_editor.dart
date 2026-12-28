import 'package:food_core/food_core.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/icons.dart';
import '../../core/motion.dart';
import '../../core/text.dart';
import '../../core/theme.dart';
import '../../core/units.dart';
import '../../widgets/controls.dart';
import '../../widgets/grow.dart';
import '../../widgets/signed_line.dart';
import 'goal_parts.dart';

/// Lets the user move grams between protein, carbs and fat. The energy stays.
/// [onChanged] gets every change at once, and null for the suggestion.
Future<void> showMacroEditor(
  BuildContext context, {
  required Goal goal,
  required Goal suggested,
  required void Function(Goal?) onChanged,
  double? weightKg,
  double? leanKg,
}) => showAppSheet<void>(
  context,
  title: context.l.editMacros,
  builder: (_) => _Editor(
    goal,
    suggested,
    onChanged: onChanged,
    weightKg: weightKg,
    leanKg: leanKg,
  ),
);

class _Editor extends StatefulWidget {
  const _Editor(
    this.goal,
    this.suggested, {
    required this.onChanged,
    required this.weightKg,
    required this.leanKg,
  });

  final Goal goal;
  final Goal suggested;
  final void Function(Goal?) onChanged;
  final double? weightKg;
  final double? leanKg;

  @override
  State<_Editor> createState() => _EditorState();
}

class _EditorState extends State<_Editor> {
  late Goal _g = widget.goal;

  static const _step = 5;

  (double, double) _amount(Macro m) => switch (m) {
    Macro.protein => (_g.protein, _g.mostProtein),
    Macro.carbs => (_g.carbs, _g.mostCarbs),
    Macro.fat => (_g.fat, _g.mostFat),
  };

  /// The next round amount, or null at the end.
  double? _next(Macro m, {required bool up}) {
    final (v, most) = _amount(m);
    final next =
        (up
            ? (v / _step + 0.001).floor() + 1
            : (v / _step - 0.001).ceil() - 1) *
        _step;
    return next < 0 || next > most ? null : next.toDouble();
  }

  bool _move(Macro m, {required bool up}) {
    final v = _next(m, up: up);
    if (v == null) return false;
    Feel.step(up: up);
    setState(
      () => _g = switch (m) {
        Macro.protein => _g.withProtein(v),
        Macro.carbs => _g.withCarbs(v),
        Macro.fat => _g.withFat(v),
      },
    );
    widget.onChanged(_g);
    return true;
  }

  bool get _same =>
      _g.protein == widget.suggested.protein &&
      (_g.fat - widget.suggested.fat).abs() < 0.5;

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    final notes = macroNotes(
      _g,
      weightKg: widget.weightKg,
      leanKg: widget.leanKg,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ExcludeSemantics(child: _SplitBar(_g)),
        const SizedBox(height: Gap.x26),
        for (final m in Macro.values) ...[
          _row(m),
          const SizedBox(height: Gap.x18),
        ],
        Text(l.energyStays(fmt(_g.kcal)), style: context.text.bodySmall),
        Grow(
          child: notes.isEmpty
              ? const SizedBox(width: double.infinity)
              : Semantics(
                  liveRegion: true,
                  child: Column(
                    children: [
                      for (final n in notes)
                        Padding(
                          padding: const EdgeInsets.only(top: Gap.x13),
                          child: SignedLine(AppIcons.warning, switch (n) {
                            MacroNote.proteinLow => l.noteProteinLow,
                            MacroNote.proteinHigh => l.noteProteinHigh,
                            MacroNote.fatLow => l.noteFatLow,
                            MacroNote.fatHigh => l.noteFatHigh,
                          }),
                        ),
                    ],
                  ),
                ),
        ),
        const SizedBox(height: Gap.x26),
        FilledButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l.done),
        ),
        const SizedBox(height: Gap.x9),
        OutlinedButton(
          onPressed: _same
              ? null
              : () {
                  Feel.back();
                  setState(() => _g = widget.suggested);
                  widget.onChanged(null);
                },
          child: Text(l.backToSuggested),
        ),
      ],
    );
  }

  Widget _row(Macro m) {
    final l = context.l, v = _amount(m).$1;
    final share = percent(v * (m == Macro.fat ? 9 : 4) / _g.kcal);
    final kg = widget.weightKg, units = context.units;
    final label = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: Gap.x4,
      children: [
        Text(l.macro(m), style: context.text.titleMedium),
        Text(
          kg == null
              ? l.macroPartShort(share)
              : l
                    .macroPart(
                      share,
                      (v / units.show(Measure.weight, kg)).toStringAsFixed(1),
                      units.unit(Measure.weight),
                    )
                    // The number never loses its "g" to the next line.
                    .replaceAll(' g', '\u00a0g'),
          style: context.text.bodySmall,
        ),
      ],
    );
    final stepper = Container(
      decoration: const BoxDecoration(
        color: Hue.plaster,
        borderRadius: Radii.input,
      ),
      child: Row(
        children: [
          HoldButton(
            icon: AppIcons.remove,
            label: l.lessOf(l.macro(m)),
            enabled: _next(m, up: false) != null,
            onStep: () => _move(m, up: false),
          ),
          Expanded(
            child: Center(
              child: FittedBox(
                child: Text(
                  l.measure(fmt(v), 'g'),
                  style: context.text.titleLarge,
                ),
              ),
            ),
          ),
          HoldButton(
            icon: AppIcons.add,
            label: l.moreOf(l.macro(m)),
            enabled: _next(m, up: true) != null,
            onStep: () => _move(m, up: true),
          ),
        ],
      ),
    );
    if (context.largeText) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: Gap.x9,
        children: [label, stepper],
      );
    }
    return Row(
      spacing: Gap.x13,
      children: [
        if (context.wide) Icon(m.icon),
        Expanded(child: label),
        SizedBox(width: Gap.x149, child: stepper),
      ],
    );
  }
}

/// How the energy is shared, in the three colours.
class _SplitBar extends StatelessWidget {
  const _SplitBar(this.goal);

  final Goal goal;

  @override
  Widget build(BuildContext context) => Container(
    height: Gap.x26,
    clipBehavior: Clip.antiAlias,
    decoration: const BoxDecoration(borderRadius: Radii.nav),
    foregroundDecoration: const BoxDecoration(
      borderRadius: Radii.nav,
      border: Border.fromBorderSide(hairline),
    ),
    child: LayoutBuilder(
      builder: (context, box) => Row(
        children: [
          for (final (m, share) in [
            (Macro.protein, goal.proteinShare),
            (Macro.carbs, goal.carbsShare),
            (Macro.fat, goal.fatShare),
          ])
            if (m == Macro.fat)
              Expanded(
                child: ColoredBox(
                  color: m.color,
                  child: const SizedBox.expand(),
                ),
              )
            else
              AnimatedContainer(
                duration: Motion.of(context, Motion.quick),
                width: box.maxWidth * share.clamp(0, 1) * 0.999,
                height: double.infinity,
                decoration: BoxDecoration(
                  color: m.color,
                  border: share > 0.01
                      ? const BorderDirectional(end: hairline)
                      : null,
                ),
              ),
        ],
      ),
    ),
  );
}
