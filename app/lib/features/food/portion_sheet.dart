import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:food_core/food_core.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/state.dart';
import '../../core/text.dart';
import '../../core/theme.dart';
import '../../widgets/common.dart';
import '../log/analyser.dart';

/// Asks how much of [food] was eaten. Returns null when dismissed.
Future<(Portion, FatLevel?)?> showPortionSheet(
  BuildContext context,
  Food food, {
  Portion? initial,
  FatLevel? fat,
  String? action,
}) => showModalBottomSheet<(Portion, FatLevel?)>(
  context: context,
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

  static String _plain(double q) =>
      q == q.roundToDouble() ? '${q.round()}' : q.toStringAsFixed(2);

  List<PortionUnit> get _units => {
    for (final s in widget.food.servings) s.unit,
    widget.initial.unit,
    PortionUnit.gram,
  }.toList();

  Portion? get _portion {
    final q = _quantity;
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
    final l = context.l, food = widget.food, p = _portion;
    final n = p == null ? null : calculate(food, p.grams, fat: _fat);
    final favourites = ref.watch(favouritesProvider).value ?? const <String>{};
    final starred = favourites.contains(food.id);
    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(
        16,
        0,
        16,
        16 + MediaQuery.viewInsetsOf(context).bottom,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 16,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(food.title, style: context.text.titleLarge),
                    Text(l.source(food.source), style: context.text.bodySmall),
                  ],
                ),
              ),
              IconButton(
                tooltip: starred ? l.removeFavourite : l.addFavourite,
                onPressed: () =>
                    ref.read(foodsProvider).setFavourite(food.id, on: !starred),
                icon: Icon(starred ? Icons.star : Icons.star_border),
              ),
            ],
          ),
          Row(
            spacing: 12,
            children: [
              SizedBox(
                width: 110,
                child: TextField(
                  controller: _field,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp('[0-9.,]')),
                    LengthLimitingTextInputFormatter(7),
                  ],
                  decoration: InputDecoration(labelText: l.amount),
                  onChanged: (t) => setState(
                    () => _quantity = double.tryParse(t.replaceAll(',', '.')),
                  ),
                ),
              ),
              Expanded(
                child: Wrap(
                  spacing: 8,
                  children: [
                    for (final u in _units)
                      ChoiceChip(
                        label: Text(l.unit(u, _quantity ?? 1)),
                        selected: u == _unit,
                        onSelected: (_) {
                          _unit = u;
                          _set(u.isWeight ? 100 : 1);
                        },
                      ),
                  ],
                ),
              ),
            ],
          ),
          Wrap(
            spacing: 8,
            children: [
              for (final s
                  in _unit.isWeight
                      ? const [50.0, 100.0, 150.0, 200.0, 250.0]
                      : portionSteps)
                ActionChip(
                  label: Text(formatQuantity(s)),
                  onPressed: () => _set(s),
                ),
            ],
          ),
          if (food.cookedInFat)
            FatPicker(value: _fat!, onChanged: (f) => setState(() => _fat = f)),
          if (n == null)
            Text(l.amountInvalid)
          else ...[
            Text(
              [
                '${fmt(p!.grams)} g',
                if (!ref.watch(settingsProvider).hideNumbers)
                  l.kcal(fmt(n.kcal)),
              ].join(' · '),
              style: context.text.titleMedium,
            ),
            WithNumbers(child: MacroRow(n)),
          ],
          FilledButton(
            style: FilledButton.styleFrom(
              minimumSize: const Size.fromHeight(52),
            ),
            onPressed: p == null
                ? null
                : () => Navigator.pop(context, (p, _fat)),
            child: Text(widget.action ?? l.add),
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
      Text(context.l.fatQuestion),
      Wrap(
        spacing: 8,
        children: [
          for (final f in FatLevel.values)
            ChoiceChip(
              label: Text(context.l.fat(f)),
              selected: f == value,
              onSelected: (_) => onChanged(f),
            ),
        ],
      ),
    ],
  );
}
