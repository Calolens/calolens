import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:food_core/food_core.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/motion.dart';
import '../../core/state.dart';
import '../../core/text.dart';
import '../../core/theme.dart';
import '../../widgets/common.dart';
import '../../widgets/controls.dart';
import '../../widgets/surfaces.dart';

/// Works out a daily goal, or takes one the user already has.
class GoalScreen extends ConsumerStatefulWidget {
  const GoalScreen({super.key});

  @override
  ConsumerState<GoalScreen> createState() => _GoalScreenState();
}

class _GoalScreenState extends ConsumerState<GoalScreen> {
  final _age = TextEditingController();
  final _height = TextEditingController();
  final _weight = TextEditingController();
  final _kcal = TextEditingController();
  BodySex _sex = BodySex.unspecified;
  ActivityLevel _activity = ActivityLevel.light;
  GoalPace _pace = GoalPace.maintain;
  bool _manual = false;

  @override
  void dispose() {
    for (final c in [_age, _height, _weight, _kcal]) {
      c.dispose();
    }
    super.dispose();
  }

  static double? _n(TextEditingController c) =>
      double.tryParse(c.text.replaceAll(',', '.'));

  bool get _tooYoung {
    final age = _n(_age);
    return age != null && _age.text.length > 1 && age < 18;
  }

  Goal? get _goal {
    if (_manual) {
      final k = _n(_kcal);
      return k == null || k < 500 || k > 8000 ? null : checkedGoal(kcal: k);
    }
    final age = _n(_age), h = _n(_height), w = _n(_weight);
    if (age == null || h == null || w == null) return null;
    if (age < 18 || age > 110 || h < 100 || h > 250 || w < 25 || w > 400) {
      return null;
    }
    return suggestGoal(
      sex: _sex,
      weightKg: w,
      heightCm: h,
      age: age.round(),
      activity: _activity,
      pace: _pace,
    );
  }

  Future<void> _save(Goal g) async {
    final diary = ref.read(diaryProvider), w = _n(_weight);
    await diary.saveGoal(g, method: _manual ? 'manual' : 'mifflin');
    if (!_manual && w != null) await diary.saveWeight(DateTime.now(), w);
    Feel.success();
    if (mounted) context.pop();
  }

  Widget _field(TextEditingController c, String label, [String? unit]) =>
      TextField(
        controller: c,
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        inputFormatters: [
          FilteringTextInputFormatter.allow(RegExp('[0-9.,]')),
          LengthLimitingTextInputFormatter(6),
        ],
        decoration: InputDecoration(labelText: label, suffixText: unit),
        onChanged: (_) => setState(() {}),
      );

  @override
  Widget build(BuildContext context) {
    final l = context.l, g = _goal;
    return AppPage(
      title: l.goalTitle,
      action: FilledButton(
        onPressed: g == null ? null : () => _save(g),
        child: Text(l.saveGoal),
      ),
      children: [
        Segments<bool>(
          options: [(false, l.goalCalculate), (true, l.goalOwn)],
          value: _manual,
          onChanged: (v) => setState(() => _manual = v),
        ),
        const SizedBox(height: 20),
        if (_manual)
          _field(_kcal, l.dailyEnergy, 'kcal')
        else ...[
          Row(
            spacing: 10,
            children: [
              Expanded(child: _field(_age, l.age)),
              Expanded(child: _field(_height, l.height, 'cm')),
              Expanded(child: _field(_weight, l.weight, 'kg')),
            ],
          ),
          const SizedBox(height: 10),
          ChoiceField<BodySex>(
            label: l.sex,
            help: l.sexHelp,
            value: _sex,
            options: [
              (BodySex.female, l.female),
              (BodySex.male, l.male),
              (BodySex.unspecified, l.preferNotToSay),
            ],
            onChanged: (s) => setState(() => _sex = s),
          ),
          const SizedBox(height: 10),
          ChoiceField<ActivityLevel>(
            label: l.activity,
            value: _activity,
            options: [
              (ActivityLevel.sedentary, l.activitySedentary),
              (ActivityLevel.light, l.activityLight),
              (ActivityLevel.moderate, l.activityModerate),
              (ActivityLevel.active, l.activityActive),
              (ActivityLevel.veryActive, l.activityVeryActive),
            ],
            onChanged: (a) => setState(() => _activity = a),
          ),
          const SizedBox(height: 10),
          ChoiceField<GoalPace>(
            label: l.pace,
            value: _pace,
            options: [
              for (final p in GoalPace.values)
                (
                  p,
                  p.kgPerWeek == 0
                      ? l.paceMaintain
                      : p.kgPerWeek < 0
                      ? l.paceLose('${-p.kgPerWeek}')
                      : l.paceGain('${p.kgPerWeek}'),
                ),
            ],
            onChanged: (p) => setState(() => _pace = p),
          ),
        ],
        const SizedBox(height: 16),
        if (_tooYoung && !_manual) AskBox(child: Text(l.goalAdultsOnly)),
        AnimatedSize(
          duration: Motion.of(context, Motion.move),
          curve: Motion.curve,
          alignment: Alignment.topCenter,
          child: g == null
              ? const SizedBox(width: double.infinity)
              : Column(
                  spacing: 12,
                  children: [
                    CloudCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        spacing: 8,
                        children: [
                          Align(
                            alignment: Alignment.centerLeft,
                            child: FittedBox(
                              child: CountTo(
                                g.kcal,
                                format: (v) => l.perDay(fmt(v)),
                                style: context.text.headlineMedium,
                              ),
                            ),
                          ),
                          Text(
                            l.goalMacros(
                              fmt(g.protein),
                              fmt(g.carbs),
                              fmt(g.fat),
                            ),
                            style: context.text.bodyMedium,
                          ),
                          if (g.maintenanceKcal != null)
                            Text(
                              l.maintenance(fmt(g.maintenanceKcal!)),
                              style: context.text.bodySmall,
                            ),
                        ],
                      ),
                    ),
                    for (final w in g.warnings)
                      AskBox(
                        child: Text(switch (w) {
                          GoalWarning.raisedToFloor => l.warnFloor(fmt(g.kcal)),
                          GoalWarning.largeDeficit => l.warnDeficit,
                          GoalWarning.underweightLoss => l.warnUnderweight,
                        }),
                      ),
                  ],
                ),
        ),
        const SizedBox(height: 16),
        Text(
          l.notMedical,
          textAlign: TextAlign.center,
          style: context.text.bodySmall,
        ),
      ],
    );
  }
}
