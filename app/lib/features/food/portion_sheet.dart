import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:food_core/food_core.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/motion.dart';
import '../../core/state.dart';
import '../../core/text.dart';
import '../../core/theme.dart';
import '../../widgets/common.dart';
import '../../widgets/controls.dart';
import '../../widgets/surfaces.dart';

/// Asks how much of [food] was eaten. Returns null when dismissed.
Future<(Portion, FatLevel?)?> showPortionSheet(
  BuildContext context,
  Food food, {
  Portion? initial,
  FatLevel? fat,
  String? action,
}) => showModalBottomSheet<(Portion, FatLevel?)>(
  context: context,
  // Above the floating navigation bar.
  useRootNavigator: true,
  isScrollControlled: true,
  showDragHandle: true,
  useSafeArea: true,
  builder: (_) =>
      _PortionSheet(food, initial ?? food.defaultPortion, fat, action),
);

class _PortionSheet extends ConsumerStatefulWidget {
  const _PortionSheet(this.food, this.initial, this.fat, this.action);

  final Food food;
  final Portion initial;
  final FatLevel? fat;
  final String? action;

  @override
  ConsumerState<_PortionSheet> createState() => _PortionSheetState();
}

class _PortionSheetState extends ConsumerState<_PortionSheet> {
  late PortionUnit _unit = widget.initial.unit;
  late double? _quantity = widget.initial.quantity;
  late FatLevel? _fat =
      widget.fat ?? (widget.food.cookedInFat ? FatLevel.normal : null);
  late final _field = TextEditingController(text: _plain(_quantity!));

  static String _plain(double q) => q == q.roundToDouble()
      ? '${q.round()}'
      : q.toStringAsFixed(2).replaceFirst(RegExp(r'0$'), '');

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
    _field.text = _plain(q);
  });

  @override
  void dispose() {
    _field.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l, food = widget.food, p = _resolve(_quantity);
    final n = p == null ? null : calculate(food, p.grams, fat: _fat);
    final favourites = ref.watch(favouritesProvider).value ?? const <String>{};
    final starred = favourites.contains(food.id);
    final hide = ref.watch(settingsProvider.select((s) => s.hideNumbers));
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Flexible(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 8,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          spacing: 4,
                          children: [
                            Semantics(
                              header: true,
                              child: Text(
                                food.title,
                                style: context.text.headlineSmall,
                              ),
                            ),
                            Text(
                              l.source(food.source),
                              style: context.text.bodySmall,
                            ),
                          ],
                        ),
                      ),
                      CircleButton(
                        icon: starred
                            ? Icons.star_rounded
                            : Icons.star_outline_rounded,
                        label: starred ? l.removeFavourite : l.addFavourite,
                        onTap: () {
                          Feel.select();
                          ref
                              .read(foodsProvider)
                              .setFavourite(food.id, on: !starred);
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  AmountStepper(
                    quantity: _quantity ?? 0,
                    unit: _unit,
                    of: food.title,
                    onChanged: (q) {
                      if (_resolve(q) == null) return false;
                      _set(q);
                      return true;
                    },
                    child: Semantics(
                      label: l.amount,
                      child: TextField(
                        controller: _field,
                        textAlign: TextAlign.center,
                        style: context.text.headlineMedium,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        inputFormatters: [
                          FilteringTextInputFormatter.allow(RegExp('[0-9.,]')),
                          LengthLimitingTextInputFormatter(7),
                        ],
                        decoration: const InputDecoration(
                          isDense: true,
                          filled: false,
                          contentPadding: EdgeInsets.symmetric(vertical: 14),
                          focusedBorder: InputBorder.none,
                        ),
                        onTap: () => _field.selection = TextSelection(
                          baseOffset: 0,
                          extentOffset: _field.text.length,
                        ),
                        onChanged: (t) => setState(
                          () => _quantity = double.tryParse(
                            t.replaceAll(',', '.'),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  // One measure is no choice, so it is only named.
                  if (_units.length == 1)
                    Text(
                      l.unit(_unit, _quantity ?? 1),
                      textAlign: TextAlign.center,
                      style: context.text.bodyMedium?.copyWith(
                        color: context.colors.onSurfaceVariant,
                      ),
                    )
                  else
                    Wrap(
                      alignment: WrapAlignment.center,
                      spacing: 8,
                      children: [
                        for (final u in _units)
                          ChoiceChip(
                            label: Text(l.unit(u, _quantity ?? 1)),
                            selected: u == _unit,
                            onSelected: (_) {
                              if (u == _unit) return;
                              Feel.select();
                              // The same food in another measure, not another
                              // amount of it.
                              final grams = p?.grams;
                              _unit = u;
                              final one = Portion.resolve(
                                1,
                                u,
                                food.servings,
                              ).grams;
                              _set(
                                u.isWeight
                                    ? (grams ?? 100).roundToDouble()
                                    : grams == null
                                    ? 1
                                    : ((grams / one * 4).round() / 4).clamp(
                                        0.25,
                                        20,
                                      ),
                              );
                            },
                          ),
                      ],
                    ),
                  if (food.cookedInFat) ...[
                    const SizedBox(height: 16),
                    FatPicker(
                      value: _fat!,
                      onChanged: (f) => setState(() => _fat = f),
                    ),
                  ],
                  const SizedBox(height: 20),
                  if (n == null)
                    AskBox(child: Text(l.amountInvalid))
                  else
                    CloudCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        spacing: 16,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: hide
                                    ? const SizedBox.shrink()
                                    : CountTo(
                                        n.kcal,
                                        format: (v) => l.kcal(fmt(v)),
                                        style: context.text.headlineMedium,
                                      ),
                              ),
                              Text(
                                '${fmt(p!.grams)} g',
                                style: context.text.titleMedium,
                              ),
                            ],
                          ),
                          if (!hide) MacroRow(n),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ),
          BottomAction(
            child: FilledButton(
              onPressed: p == null
                  ? null
                  : () => Navigator.pop(context, (p, _fat)),
              child: Text(widget.action ?? l.add),
            ),
          ),
        ],
      ),
    );
  }
}

/// The oil and ghee question, shown for every dish usually cooked in fat.
class FatPicker extends StatelessWidget {
  const FatPicker({required this.value, required this.onChanged, super.key});

  final FatLevel value;
  final void Function(FatLevel) onChanged;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    spacing: 8,
    children: [
      Text(context.l.fatQuestion, style: context.text.labelMedium),
      Segments<FatLevel>(
        options: [for (final f in FatLevel.values) (f, context.l.fat(f))],
        value: value,
        onChanged: onChanged,
      ),
    ],
  );
}
