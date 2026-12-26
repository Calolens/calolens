import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:food_core/food_core.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/icons.dart';
import '../../core/motion.dart';
import '../../core/state.dart';
import '../../core/text.dart';
import '../../core/theme.dart';
import '../../widgets/common.dart';
import '../../widgets/controls.dart';
import '../../widgets/signed_line.dart';
import '../../widgets/whole_words.dart';
import '../log/analyser.dart' show formatQuantity;

/// Asks how much of [food] was eaten. Returns null when dismissed.
///
/// Set [saves] when the button logs the meal by itself, which makes it green.
/// [onChangeFood] and [onRemove] run after the sheet has closed. Before another
/// food is chosen, the amount set so far is returned too.
Future<(Portion, FatLevel?)?> showPortionSheet(
  BuildContext context,
  Food food, {
  Portion? initial,
  FatLevel? fat,
  String? action,
  bool saves = false,
  VoidCallback? onChangeFood,
  VoidCallback? onRemove,
}) async {
  final r = await showModalBottomSheet<(VoidCallback?, (Portion, FatLevel?)?)>(
    context: context,
    // Above the floating navigation bar.
    useRootNavigator: true,
    isScrollControlled: true,
    showDragHandle: true,
    useSafeArea: true,
    builder: (_) => _PortionSheet(
      food,
      initial ?? food.defaultPortion,
      fat,
      action: action,
      saves: saves,
      onChangeFood: onChangeFood,
      onRemove: onRemove,
    ),
  );
  r?.$1?.call();
  return r?.$2;
}

class _PortionSheet extends ConsumerStatefulWidget {
  const _PortionSheet(
    this.food,
    this.initial,
    this.fat, {
    required this.action,
    required this.saves,
    required this.onChangeFood,
    required this.onRemove,
  });

  final Food food;
  final Portion initial;
  final FatLevel? fat;
  final String? action;
  final bool saves;
  final VoidCallback? onChangeFood;
  final VoidCallback? onRemove;

  @override
  ConsumerState<_PortionSheet> createState() => _PortionSheetState();
}

class _PortionSheetState extends ConsumerState<_PortionSheet> {
  late PortionUnit _unit = widget.initial.unit;
  late double? _quantity = widget.initial.quantity;
  late FatLevel? _fat =
      widget.fat ?? (widget.food.cookedInFat ? FatLevel.normal : null);
  late final _field = TextEditingController(text: _write(_quantity!, _unit));

  static const _parts = {'¼': 0.25, '½': 0.5, '¾': 0.75};

  /// "1½" as everywhere in the app, but never a rounded number.
  static String _write(double q, PortionUnit unit) =>
      !unit.isWeight && q * 4 == (q * 4).roundToDouble()
      ? formatQuantity(q)
      : q.toStringAsFixed(2).replaceFirst(RegExp(r'\.?0+$'), '');

  static double? _read(String text) {
    final t = text.trim().replaceAll(',', '.');
    final part = t.isEmpty ? null : _parts[t[t.length - 1]];
    if (part == null) return double.tryParse(t);
    if (t.length == 1) return part;
    final whole = int.tryParse(t.substring(0, t.length - 1));
    return whole == null ? null : whole + part;
  }

  List<PortionUnit> get _units => {
    for (final s in widget.food.servings) s.unit,
    widget.initial.unit,
    PortionUnit.gram,
  }.toList();

  /// The weight of [q] measures. A guess of the first weight, such as a small
  /// bowl of 40 g, counts for every amount in that measure.
  Portion _portion(double q, PortionUnit unit) {
    final was = widget.initial;
    return Portion.resolve(
      q,
      unit,
      widget.food.servings,
      guess: unit == was.unit && !unit.isWeight && was.quantity > 0
          ? was.grams / was.quantity
          : null,
    );
  }

  Portion? _resolve(double? q) {
    if (q == null || q <= 0) return null;
    // Keep the weight of a saved entry while its amount is unchanged.
    if (q == widget.initial.quantity && _unit == widget.initial.unit) {
      return widget.initial;
    }
    final p = _portion(q, _unit);
    return p.isPlausible ? p : null;
  }

  /// The least and the most of this measure that the sheet accepts, in whole
  /// steps.
  (double, double) _limits(PortionUnit unit) {
    if (unit.isWeight) return (minPortionGrams, maxPortionGrams);
    final one = _portion(1, unit).grams;
    return (
      math.max(1, (minPortionGrams / one * 4).ceil()) / 4,
      (maxPortionGrams / one * 4).floor() / 4,
    );
  }

  void _set(double q) => setState(() {
    _quantity = q;
    _field.text = _write(q, _unit);
  });

  /// The amount one step away, or null at the end. From an amount that cannot
  /// be used it is the nearest one that can.
  double? _next({required bool up}) {
    final q = _quantity ?? 0;
    final (least, most) = _limits(_unit);
    final next = stepAmount(q, _unit, up: up).clamp(least, most).toDouble();
    return up == next > q && next != q ? next : null;
  }

  bool _step({required bool up}) {
    final next = _next(up: up);
    if (next == null) return false;
    Feel.select();
    _set(next);
    return true;
  }

  /// The same food in another measure, not another amount of it.
  void _measureIn(PortionUnit u) {
    if (u == _unit) return;
    Feel.select();
    final grams = _resolve(_quantity)?.grams;
    final one = _portion(1, u).grams;
    final (least, most) = _limits(u);
    _unit = u;
    _set(
      u.isWeight
          ? (grams ?? 100).roundToDouble()
          : grams == null
          ? 1
          : ((grams / one * 4).round() / 4).clamp(least, most).toDouble(),
    );
  }

  @override
  void dispose() {
    _field.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l, food = widget.food, p = _resolve(_quantity);
    // While the amount cannot be used, the nutrients keep their place.
    final grams = (p ?? widget.initial).grams;
    final n = calculate(food, grams, fat: _fat);
    final hide = ref.watch(settingsProvider.select((s) => s.hideNumbers));
    final done = p == null
        ? null
        : () => Navigator.pop(context, (null, (p, _fat)));
    final label = widget.action ?? l.add;
    return SafeArea(
      top: false,
      child: Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.viewInsetsOf(context).bottom,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Flexible(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: Gap.x26),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _head(context),
                    const SizedBox(height: Gap.x26),
                    _amount(context),
                    if (p == null) ...[
                      const SizedBox(height: Gap.x11),
                      Semantics(
                        liveRegion: true,
                        child: SignedLine(AppIcons.warning, l.amountInvalid),
                      ),
                    ],
                    const SizedBox(height: Gap.x13),
                    // One measure is no choice, so it is only named.
                    if (_units.length == 1)
                      Text(
                        l.unit(_unit, _quantity ?? 1),
                        textAlign: TextAlign.center,
                        style: context.text.titleMedium,
                      )
                    else
                      Wrap(
                        alignment: WrapAlignment.center,
                        spacing: Gap.x7,
                        runSpacing: Gap.x7,
                        children: [
                          for (final u in _units)
                            ChoiceChip(
                              // Even "g" makes a pill of full width.
                              labelPadding: const EdgeInsets.symmetric(
                                horizontal: Gap.x9,
                              ),
                              label: ConstrainedBox(
                                constraints: const BoxConstraints(
                                  minWidth: Gap.x18,
                                ),
                                child: Text(
                                  l.unit(u, _quantity ?? 1),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                              selected: u == _unit,
                              onSelected: (_) => _measureIn(u),
                            ),
                        ],
                      ),
                    if (food.cookedInFat) ...[
                      const SizedBox(height: Gap.x18),
                      Text(l.fatQuestion, style: context.text.labelMedium),
                      const SizedBox(height: Gap.x9),
                      Segments<FatLevel>(
                        options: [
                          for (final f in FatLevel.values) (f, l.fat(f)),
                        ],
                        value: _fat!,
                        onChanged: (f) => setState(() => _fat = f),
                      ),
                    ],
                    if (!hide) ...[
                      const SizedBox(height: Gap.x26),
                      Visibility(
                        visible: p != null,
                        maintainSize: true,
                        maintainAnimation: true,
                        maintainState: true,
                        child: _Macros(n),
                      ),
                    ],
                    if (widget.onRemove != null ||
                        widget.onChangeFood != null) ...[
                      const SizedBox(height: Gap.x18),
                      Wrap(
                        spacing: Gap.x9,
                        runSpacing: Gap.x7,
                        children: [
                          for (final (icon, name, run, amount) in [
                            (
                              AppIcons.search,
                              l.changeFood,
                              widget.onChangeFood,
                              p == null ? null : (p, _fat),
                            ),
                            (AppIcons.delete, l.remove, widget.onRemove, null),
                          ])
                            if (run != null)
                              OutlinedButton.icon(
                                style: smallPill,
                                icon: Icon(icon),
                                label: Text(name),
                                onPressed: () =>
                                    Navigator.pop(context, (run, amount)),
                              ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(
                Gap.x26,
                Gap.x18,
                Gap.x26,
                Gap.x18,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: Gap.x13,
                children: [
                  if (p != null) _Result(hide ? null : n.kcal, grams),
                  if (widget.saves)
                    ActionPill(
                      icon: AppIcons.check,
                      label: label,
                      onPressed: done,
                    )
                  else
                    FilledButton(onPressed: done, child: Text(label)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _head(BuildContext context) {
    final l = context.l, food = widget.food;
    final favourites = ref.watch(favouritesProvider).value ?? const <String>{};
    final starred = favourites.contains(food.id);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: Gap.x9,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: Gap.x4,
            children: [
              Semantics(
                header: true,
                child: WholeWords(
                  food.title,
                  style: context.text.headlineSmall,
                ),
              ),
              Text(l.source(food.source), style: context.text.bodySmall),
            ],
          ),
        ),
        CircleButton(
          // As wide as its touch area, to end level with the plus below.
          size: 48,
          icon: starred ? AppIcons.starFull : AppIcons.star,
          label: starred ? l.removeFavourite : l.addFavourite,
          onTap: () {
            Feel.select();
            ref.read(foodsProvider).setFavourite(food.id, on: !starred);
          },
        ),
      ],
    );
  }

  Widget _amount(BuildContext context) {
    final l = context.l, title = widget.food.title;
    return Row(
      spacing: Gap.x7,
      children: [
        _StepButton(
          icon: AppIcons.remove,
          label: l.lessOf(title),
          onStep: _next(up: false) == null ? null : () => _step(up: false),
        ),
        Expanded(
          child: Semantics(
            label: l.amount,
            // The number is large already.
            child: MediaQuery.withClampedTextScaling(
              maxScaleFactor: 1,
              child: LayoutBuilder(
                builder: (context, box) {
                  final full = context.text.displaySmall!;
                  final fit = sharedFit(
                    context,
                    [_field.text],
                    full,
                    box.maxWidth - 2 * Gap.x11,
                  );
                  return TextField(
                    controller: _field,
                    textAlign: TextAlign.center,
                    style: full.copyWith(fontSize: full.fontSize! * fit),
                    // The field stays as tall when a long number gets smaller.
                    strutStyle: StrutStyle.fromTextStyle(
                      full,
                      forceStrutHeight: true,
                    ),
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(RegExp('[0-9.,¼½¾]')),
                      LengthLimitingTextInputFormatter(6),
                    ],
                    decoration: const InputDecoration(
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: Gap.x4,
                        vertical: Gap.x18,
                      ),
                    ),
                    // Above the keyboard, the measures stay visible as well.
                    scrollPadding: const EdgeInsets.only(
                      top: Gap.x18,
                      bottom: Gap.x149,
                    ),
                    onTap: () => _field.selection = TextSelection(
                      baseOffset: 0,
                      extentOffset: _field.text.length,
                    ),
                    onChanged: (t) => setState(() => _quantity = _read(t)),
                  );
                },
              ),
            ),
          ),
        ),
        _StepButton(
          icon: AppIcons.add,
          label: l.moreOf(title),
          onStep: _next(up: true) == null ? null : () => _step(up: true),
        ),
      ],
    );
  }
}

/// The large minus or plus. Pale, and off for screen readers, at the end.
class _StepButton extends StatelessWidget {
  const _StepButton({
    required this.icon,
    required this.label,
    required this.onStep,
  });

  final IconData icon;
  final String label;
  final bool Function()? onStep;

  @override
  Widget build(BuildContext context) => Semantics(
    container: true,
    button: true,
    enabled: onStep != null,
    label: label,
    onTap: onStep,
    child: ExcludeSemantics(
      child: onStep == null
          ? Container(
              width: Gap.x70,
              height: Gap.x70,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Hue.slate),
              ),
              child: Icon(icon, size: 22, color: Hue.slate),
            )
          : HoldButton(
              size: Gap.x70,
              icon: icon,
              label: label,
              onStep: onStep!,
            ),
    ),
  );
}

/// What this amount comes to, always in view above the button.
class _Result extends StatelessWidget {
  const _Result(this.kcal, this.grams);

  /// Null while numbers are hidden.
  final double? kcal;
  final double grams;

  @override
  Widget build(BuildContext context) {
    final large = context.text.headlineSmall!,
        small = context.text.titleMedium!;
    return MediaQuery.withClampedTextScaling(
      // The two share a line.
      maxScaleFactor: 1.3,
      child: Row(
        mainAxisAlignment: kcal == null
            ? MainAxisAlignment.center
            : MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.end,
        spacing: Gap.x13,
        children: [
          if (kcal != null)
            Flexible(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: CountTo(
                  kcal!,
                  format: (v) => context.l.kcal(fmt(v)),
                  style: large,
                ),
              ),
            ),
          Text(
            '${fmt(grams)} g',
            style: small.copyWith(
              color: Hue.ash,
              // As tall as the kcal, so that both stand on one line.
              height: large.fontSize! * large.height! / small.fontSize!,
            ),
          ),
        ],
      ),
    );
  }
}

/// The three nutrients of this amount.
class _Macros extends StatelessWidget {
  const _Macros(this.n);

  final Nutrients n;

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    return Row(
      spacing: Gap.x9,
      children: [
        for (final (name, value, color) in [
          (l.protein, n.protein, Hue.protein),
          (l.carbs, n.carbs, Hue.carbs),
          (l.fatName, n.fat, Hue.fat),
        ])
          Expanded(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: MergeSemantics(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      spacing: Gap.x7,
                      children: [
                        Container(
                          width: 11,
                          height: 11,
                          decoration: BoxDecoration(
                            color: color,
                            shape: BoxShape.circle,
                            border: const Border.fromBorderSide(hairline),
                          ),
                        ),
                        Text(name, style: context.text.bodySmall),
                      ],
                    ),
                    Text(
                      '${fmtGrams(value)} g',
                      style: context.text.titleMedium,
                    ),
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }
}
