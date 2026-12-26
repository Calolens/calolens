import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:food_core/food_core.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/icons.dart';
import '../../core/motion.dart';
import '../../core/state.dart';
import '../../core/text.dart';
import '../../widgets/common.dart';
import '../../widgets/controls.dart';

/// Values to start the form with, for example from an AI estimate.
class FoodSeed {
  const FoodSeed({
    this.name,
    this.per100g,
    this.servingGrams,
    this.source = FoodSource.user,
  });

  final String? name;
  final Nutrients? per100g;
  final double? servingGrams;
  final FoodSource source;
}

/// Adds or edits one of the user's own foods. Pops with the saved [Food].
class CustomFoodScreen extends ConsumerStatefulWidget {
  const CustomFoodScreen({super.key, this.food, this.seed});

  final Food? food;
  final FoodSeed? seed;

  @override
  ConsumerState<CustomFoodScreen> createState() => _CustomFoodScreenState();
}

class _CustomFoodScreenState extends ConsumerState<CustomFoodScreen> {
  final _form = GlobalKey<FormState>();
  late final Nutrients? _start = widget.food?.per100g ?? widget.seed?.per100g;
  late final _serving = widget.food?.servings.firstOrNull;
  late final _name = _text(widget.food?.name ?? _capital(widget.seed?.name));
  late final _brand = _text(widget.food?.brand);
  late final _grams = _number(_serving?.grams ?? widget.seed?.servingGrams);
  late final _kcal = _number(_start?.kcal);
  late final _protein = _number(_start?.protein);
  late final _carbs = _number(_start?.carbs);
  late final _fat = _number(_start?.fat);
  late final _fiber = _number(_start?.fiber);
  late PortionUnit _unit = _serving?.unit ?? PortionUnit.serving;
  bool _perServing = false;
  String? _problem;

  /// Names from speech or a photo come in small letters.
  static String? _capital(String? s) =>
      s == null || s.isEmpty ? s : '${s[0].toUpperCase()}${s.substring(1)}';

  static TextEditingController _text(String? s) =>
      TextEditingController(text: s);
  static TextEditingController _number(double? v) => TextEditingController(
    text: v == null
        ? null
        : v == v.roundToDouble()
        ? '${v.round()}'
        : v.toStringAsFixed(1),
  );

  @override
  void dispose() {
    for (final c in [
      _name, _brand, _grams, _kcal, _protein, _carbs, _fat, _fiber, //
    ]) {
      c.dispose();
    }
    super.dispose();
  }

  static double? _parse(TextEditingController c) =>
      double.tryParse(c.text.trim().replaceAll(',', '.'));

  Future<void> _save() async {
    setState(() => _problem = null);
    if (!_form.currentState!.validate()) return;
    final grams = _parse(_grams), l = context.l;
    if (_perServing && grams == null) {
      setState(() => _problem = l.servingWeightNeeded);
      return;
    }
    final n = Nutrients(
      kcal: _parse(_kcal)!,
      protein: _parse(_protein) ?? 0,
      carbs: _parse(_carbs) ?? 0,
      fat: _parse(_fat) ?? 0,
      fiber: _parse(_fiber),
    ).scale(_perServing ? 100 / grams! : 1);
    if (!n.isPlausiblePer100g) {
      setState(() => _problem = l.valuesImplausible);
      return;
    }
    final saved = await ref
        .read(foodsProvider)
        .saveCustom(
          id: widget.food?.id,
          name: _name.text,
          brand: _brand.text,
          per100g: n,
          servings: [if (grams != null) Serving(_unit, grams)],
          source: widget.food?.source ?? widget.seed?.source ?? FoodSource.user,
        );
    Feel.success();
    if (mounted) context.pop(saved);
  }

  Widget _numberField(
    TextEditingController c,
    String label, {
    bool needed = false,
    String unit = 'g',
  }) => TextFormField(
    controller: c,
    keyboardType: const TextInputType.numberWithOptions(decimal: true),
    textInputAction: TextInputAction.next,
    inputFormatters: [
      FilteringTextInputFormatter.allow(RegExp('[0-9.,]')),
      LengthLimitingTextInputFormatter(7),
    ],
    decoration: InputDecoration(labelText: label, suffixText: unit),
    validator: (t) {
      final empty = t == null || t.trim().isEmpty;
      if (empty) return needed ? context.l.required : null;
      return _parse(c) == null ? context.l.notANumber : null;
    },
  );

  @override
  Widget build(BuildContext context) {
    final l = context.l, editing = widget.food != null;
    final estimate = widget.seed?.source == FoodSource.aiEstimate;
    Widget pair(Widget a, Widget b) => Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 10,
      children: [
        Expanded(child: a),
        Expanded(child: b),
      ],
    );
    return AppPage(
      title: editing ? l.editFood : l.addOwnFood,
      actions: [
        if (editing)
          CircleButton(
            icon: AppIcons.delete,
            label: l.delete,
            onTap: () async {
              if (!await confirm(
                context,
                title: l.deleteFoodTitle,
                body: l.deleteFoodBody,
                action: l.delete,
              )) {
                return;
              }
              await ref.read(foodsProvider).archive(widget.food!.id);
              Feel.warn();
              if (context.mounted) context.pop();
            },
          ),
      ],
      action: FilledButton(onPressed: _save, child: Text(l.save)),
      body: Form(
        key: _form,
        child: PageBody(
          children: [
            if (estimate) ...[
              AskBox(child: Text(l.aiEstimateNote)),
              const SizedBox(height: 16),
            ],
            TextFormField(
              controller: _name,
              maxLength: 80,
              textCapitalization: TextCapitalization.sentences,
              textInputAction: TextInputAction.next,
              decoration: InputDecoration(
                labelText: l.foodName,
                counterText: '',
              ),
              validator: (t) =>
                  t == null || t.trim().isEmpty ? l.required : null,
            ),
            const SizedBox(height: 10),
            TextFormField(
              controller: _brand,
              maxLength: 60,
              textInputAction: TextInputAction.next,
              decoration: InputDecoration(
                labelText: l.brandOptional,
                counterText: '',
              ),
            ),
            const SizedBox(height: 10),
            pair(
              ChoiceField<PortionUnit>(
                label: l.usualMeasure,
                value: _unit,
                options: [
                  for (final u in PortionUnit.values)
                    if (!u.isWeight) (u, _capital(l.unit(u, 1))!),
                ],
                onChanged: (u) => setState(() => _unit = u),
              ),
              _numberField(_grams, l.weighs),
            ),
            const SizedBox(height: 20),
            Segments<bool>(
              options: [(false, l.per100g), (true, l.perServing)],
              value: _perServing,
              onChanged: (v) => setState(() => _perServing = v),
            ),
            const SizedBox(height: 16),
            _numberField(_kcal, l.energy, needed: true, unit: 'kcal'),
            const SizedBox(height: 10),
            pair(
              _numberField(_protein, l.protein),
              _numberField(_carbs, l.carbs),
            ),
            const SizedBox(height: 10),
            pair(_numberField(_fat, l.fatName), _numberField(_fiber, l.fiber)),
            if (_problem != null) ...[
              const SizedBox(height: 16),
              AskBox(child: Text(_problem!)),
            ],
          ],
        ),
      ),
    );
  }
}
