import 'dart:async';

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
import '../../widgets/surfaces.dart';
import '../log/analyser.dart' show formatQuantity;
import 'whole_words.dart';

/// Asks how much of [food] was eaten. Returns null when dismissed.
///
/// Set [saves] when the button logs the meal by itself, which makes it green.
/// [onChangeFood] and [onRemove] run after the sheet has closed.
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
  final r = await showModalBottomSheet<Object>(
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
  if (r is VoidCallback) r();
  return r is (Portion, FatLevel?) ? r : null;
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

  Portion? _resolve(double? q) {
    if (q == null || q <= 0) return null;
    // Keep the weight of a saved entry while its amount is unchanged.
    if (q == widget.initial.quantity && _unit == widget.initial.unit) {
      return widget.initial;
    }
    final p = Portion.resolve(q, _unit, widget.food.servings);
    return p.isPlausible ? p : null;
  }

  void _set(double q) => setState(() {
    _quantity = q;
    _field.text = _write(q, _unit);
  });

  bool _step(bool up) {
    final q = _quantity ?? 0, next = stepAmount(q, _unit, up: up);
    if (next == q || _resolve(next) == null) return false;
    Feel.select();
    _set(next);
    return true;
  }

  /// The same food in another measure, not another amount of it.
  void _measureIn(PortionUnit u) {
    if (u == _unit) return;
    Feel.select();
    final grams = _resolve(_quantity)?.grams;
    final one = Portion.resolve(1, u, widget.food.servings).grams;
    _unit = u;
    _set(
      u.isWeight
          ? (grams ?? 100).roundToDouble()
          : grams == null
          ? 1
          : ((grams / one * 4).round() / 4).clamp(0.25, 20),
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
    final done = p == null ? null : () => Navigator.pop(context, (p, _fat));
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
                      _Problem(l.amountInvalid),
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
                              label: Text(l.unit(u, _quantity ?? 1)),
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
                    if (p != null) ...[
                      const SizedBox(height: Gap.x26),
                      _Result(calculate(food, p.grams, fat: _fat), p.grams),
                    ],
                    if (widget.onRemove != null ||
                        widget.onChangeFood != null) ...[
                      const SizedBox(height: Gap.x18),
                      Wrap(
                        spacing: Gap.x9,
                        runSpacing: Gap.x7,
                        children: [
                          for (final (icon, name, run) in [
                            (
                              AppIcons.search,
                              l.changeFood,
                              widget.onChangeFood,
                            ),
                            (AppIcons.delete, l.remove, widget.onRemove),
                          ])
                            if (run != null)
                              OutlinedButton.icon(
                                style: smallPill,
                                icon: Icon(icon),
                                label: Text(name),
                                onPressed: () => Navigator.pop(context, run),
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
              child: widget.saves
                  ? ActionPill(
                      icon: AppIcons.check,
                      label: label,
                      onPressed: done,
                    )
                  : FilledButton(onPressed: done, child: Text(label)),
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
          icon: AppIcons.star,
          // The icon has one shape, so a full disc marks a favourite.
          filled: starred,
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
      spacing: Gap.x11,
      children: [
        _Step(
          icon: AppIcons.remove,
          label: l.lessOf(title),
          onStep: () => _step(false),
        ),
        Expanded(
          child: Semantics(
            label: l.amount,
            // The number is large already.
            child: MediaQuery.withClampedTextScaling(
              maxScaleFactor: 1,
              child: TextField(
                controller: _field,
                textAlign: TextAlign.center,
                // Four digits fit between the buttons on a small phone too.
                style: MediaQuery.sizeOf(context).width < 360
                    ? context.text.headlineMedium
                    : context.text.headlineLarge,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                inputFormatters: [
                  FilteringTextInputFormatter.allow(RegExp('[0-9.,¼½¾]')),
                  LengthLimitingTextInputFormatter(6),
                ],
                decoration: const InputDecoration(
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: Gap.x7,
                    vertical: Gap.x18,
                  ),
                ),
                onTap: () => _field.selection = TextSelection(
                  baseOffset: 0,
                  extentOffset: _field.text.length,
                ),
                onChanged: (t) => setState(() => _quantity = _read(t)),
              ),
            ),
          ),
        ),
        _Step(
          icon: AppIcons.add,
          label: l.moreOf(title),
          onStep: () => _step(true),
        ),
      ],
    );
  }
}

/// A big round button. Holding it keeps counting.
class _Step extends StatefulWidget {
  const _Step({required this.icon, required this.label, required this.onStep});

  final IconData icon;
  final String label;
  final bool Function() onStep;

  @override
  State<_Step> createState() => _StepState();
}

class _StepState extends State<_Step> {
  Timer? _timer;

  void _stop() {
    _timer?.cancel();
    _timer = null;
  }

  @override
  void dispose() {
    _stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => GestureDetector(
    excludeFromSemantics: true,
    onLongPressStart: (_) => _timer = Timer.periodic(
      const Duration(milliseconds: 110),
      (_) => widget.onStep() ? null : _stop(),
    ),
    onLongPressEnd: (_) => _stop(),
    onLongPressCancel: _stop,
    child: Semantics(
      button: true,
      label: widget.label,
      child: Pressable(
        shape: const CircleBorder(side: hairline),
        color: Hue.white,
        scale: 0.9,
        onTap: widget.onStep,
        child: SizedBox.square(dimension: 70, child: Icon(widget.icon)),
      ),
    ),
  );
}

/// What this amount comes to: kcal and weight, then the three nutrients.
class _Result extends ConsumerWidget {
  const _Result(this.n, this.grams);

  final Nutrients n;
  final double grams;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l, weight = '${fmt(grams)} g';
    if (ref.watch(settingsProvider.select((s) => s.hideNumbers))) {
      return Text(
        weight,
        textAlign: TextAlign.center,
        style: context.text.titleMedium,
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: Gap.x13,
      children: [
        Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.end,
          spacing: Gap.x13,
          children: [
            FittedBox(
              fit: BoxFit.scaleDown,
              child: CountTo(
                n.kcal,
                format: (v) => l.kcal(fmt(v)),
                style: context.text.headlineLarge,
              ),
            ),
            Text(
              weight,
              style: context.text.titleMedium?.copyWith(color: Hue.ash),
            ),
          ],
        ),
        Row(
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
        ),
      ],
    );
  }
}

class _Problem extends StatelessWidget {
  const _Problem(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Semantics(
    liveRegion: true,
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: Gap.x9,
      children: [
        const Icon(AppIcons.warning, size: 21, applyTextScaling: true),
        Expanded(child: Text(text, style: context.text.bodyMedium)),
      ],
    ),
  );
}
