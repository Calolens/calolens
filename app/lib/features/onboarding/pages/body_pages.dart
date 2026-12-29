import 'package:food_core/food_core.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/icons.dart';
import '../../../core/motion.dart';
import '../../../core/text.dart';
import '../../../core/theme.dart';
import '../../../core/units.dart';
import '../../../widgets/common.dart';
import '../../../widgets/controls.dart';
import '../../../widgets/number_row.dart';
import '../../../widgets/ruler.dart';
import '../../../widgets/signed_line.dart';
import '../../goals/body_fat_sheet.dart';
import '../../goals/goal_parts.dart';
import '../../goals/macro_editor.dart';
import '../../guides/guide.dart';
import '../onboarding_screen.dart';
import '../stage.dart';

double _place(NumberEntry e) =>
    ((e.value - e.min) / (e.max - e.min)).clamp(0.0, 1.0);

StartPage agePage(StartContext c) {
  final l = c.context.l, a = c.answers, f = c.form;
  return StartPage(
    cue: Cue(Act.age, value: _place(a.years)),
    title: l.startAge,
    note: a.young ? null : l.startAgeNote,
    onNext: () async {
      // The goal is only for adults.
      if (!a.young || !f.hasGoal) return;
      final undo = await f.removeGoal();
      if (!c.context.mounted) return;
      showMessage(
        c.context,
        l.goalRemoved,
        action: MessageAction(label: l.undo, onPressed: undo),
      );
    },
    children: [
      Ruler(a.years, name: l.age, unit: l.unitYears, onChanged: a.aged),
      const SizedBox(height: Gap.x18),
      if (a.young)
        Semantics(
          liveRegion: true,
          child: AskBox(child: SignedLine(AppIcons.info, l.startYoung)),
        )
      else ...[
        Segments<BodySex>(
          options: [
            (BodySex.female, l.female),
            (BodySex.male, l.male),
            (BodySex.unspecified, l.preferNotToSay),
          ],
          value: f.sex,
          onChanged: (s) => f.set(() => f.sex = s),
        ),
        const SizedBox(height: Gap.x9),
        Text(
          l.sexHelp,
          textAlign: TextAlign.center,
          style: c.context.text.bodySmall,
        ),
      ],
    ],
  );
}

StartPage heightPage(StartContext c) {
  final l = c.context.l, f = c.form, us = c.context.units == Units.us;
  return StartPage(
    // Small heights still make a tower, and large ones fit on the stage.
    cue: Cue(Act.height, value: ((f.height.value - 120) / 90).clamp(0.0, 1.0)),
    title: l.startHeight,
    note: l.startHeightNote,
    children: [
      Ruler(
        f.height,
        name: l.height,
        unit: c.context.units.unit(Measure.length),
        long: us ? 12 : 10,
        middle: us ? 6 : 5,
        onChanged: () => f.set(() {}),
      ),
      const SizedBox(height: Gap.x18),
      Segments<Units>(
        options: [(Units.metric, l.unitsMetric), (Units.us, l.unitsUs)],
        value: c.settings.units,
        onChanged: (u) => c.change((s) => s.copyWith(units: u)),
      ),
    ],
  );
}

StartPage weightPage(StartContext c) {
  final l = c.context.l, f = c.form, us = c.context.units == Units.us;
  return StartPage(
    cue: Cue(Act.weight, value: ((f.weight.value - 35) / 115).clamp(0.0, 1.0)),
    title: l.startWeight,
    note: l.startWeightNote,
    guide: GuideId.progress,
    children: [
      Ruler(
        f.weight,
        name: l.weight,
        unit: c.context.units.unit(Measure.weight),
        middle: us ? 5 : 2,
        onChanged: () => f.set(() {}),
      ),
    ],
  );
}

StartPage fatPage(StartContext c) {
  final l = c.context.l, f = c.form, body = f.body;
  final estimate = estimateBodyFat(
    sex: f.sex,
    weightKg: body.weightKg,
    heightCm: body.heightCm,
    age: body.age,
  );
  final guessed = f.fat.from == BodyFatFrom.estimate;

  Future<void> choose() async {
    final answer = await showBodyFat(
      c.context,
      now: f.fat,
      sex: f.sex,
      heightCm: body.heightCm,
      estimate: estimate,
    );
    if (answer == null) return;
    f.set(() {
      f.fat = answer;
      f.measured =
          answer.from == BodyFatFrom.tape || answer.from == BodyFatFrom.own;
    });
  }

  return StartPage(
    cue: Cue(Act.fat, value: guessed ? 0.4 : 0.6),
    title: l.startFat,
    note: l.startFatNote,
    guide: GuideId.both,
    children: [
      Center(
        child: CountTo(
          body.bodyFat * 100,
          format: (v) => '${guessed ? '~' : ''}${fmt(v)}%',
          style: numberText.displaySmall,
        ),
      ),
      const SizedBox(height: Gap.x13),
      Segments<bool>(
        options: [(true, l.startFatEstimate), (false, l.startFatChoose)],
        value: guessed,
        confirms: true,
        onChanged: (g) {
          if (!g) {
            choose();
            return;
          }
          f.set(() {
            f.fat = (from: BodyFatFrom.estimate, share: null, tape: null);
            f.measured = false;
          });
        },
      ),
    ],
  );
}

StartPage movePage(StartContext c) {
  final l = c.context.l, f = c.form;
  return StartPage(
    cue: Cue(
      Act.move,
      value: f.activity.index / (ActivityLevel.values.length - 1),
    ),
    title: l.startMove,
    guide: GuideId.cardio,
    children: [
      ActivityPicker(
        f.activity,
        centered: true,
        onChanged: (a) => f.set(() => f.activity = a),
      ),
    ],
  );
}

StartPage aimPage(StartContext c) {
  final l = c.context.l, f = c.form;
  final own = f.manual || f.known == null;
  return StartPage(
    cue: Cue(
      Act.aim,
      value: own
          ? 0.5
          : switch (f.aim) {
              Aim.lose => 0.12,
              Aim.keep => 0.5,
              Aim.gain => 0.88,
            },
    ),
    title: l.startAim,
    note: own ? l.startOwnNote : null,
    guide: GuideId.calories,
    children: [
      if (own)
        NumberRow(
          f.kcal,
          icon: AppIcons.fire,
          name: l.dailyEnergy,
          unit: l.unitKcal,
          problem: f.kcal.missing || f.kcal.own != null
              ? null
              : l.typeBetween(fmt(f.kcal.shownMin), fmt(f.kcal.shownMax)),
          onChanged: () => f.set(() => f.manual = true),
        )
      else
        DefaultTextStyle.merge(
          textAlign: TextAlign.center,
          child: AimPicker(
            f.body,
            f.aim,
            f.change,
            onChanged: (a, by) => f.set(() {
              f.aim = a;
              f.change = by;
            }),
          ),
        ),
      if (f.known != null) ...[
        const SizedBox(height: Gap.x9),
        TextButton(
          onPressed: () {
            Feel.select();
            FocusManager.instance.primaryFocus?.unfocus();
            f.set(() => f.manual = !f.manual);
          },
          child: Text(own ? l.startCalculate : l.startOwnNumber),
        ),
      ],
    ],
  );
}

StartPage goalPage(StartContext c) {
  final l = c.context.l, f = c.form, g = f.goal;

  Future<void> edit() {
    final body = f.known;
    return showMacroEditor(
      c.context,
      goal: g,
      suggested: f.suggested,
      weightKg: body?.weightKg,
      leanKg: body?.leanKg,
      onChanged: (g) =>
          f.set(() => f.macros = g == null ? null : (g.protein, g.fat)),
    );
  }

  return StartPage(
    cue: Cue(Act.goal, shares: [g.protein * 4, g.carbs * 4, g.fat * 9]),
    title: l.startGoal,
    guide: GuideId.protein,
    over: _Circles(g, onTap: edit),
    onNext: () async {
      final had = f.hasGoal;
      // A new weight in the diary can change the number on this page.
      if (had && !f.changed && g.kcal.round() == f.storedKcal?.round()) return;
      final saved = await f.save();
      if (!had || !c.context.mounted) return;
      showMessage(
        c.context,
        l.goalSaved(fmt(saved.goal.kcal)),
        action: MessageAction(
          label: l.undo,
          onPressed: () async {
            await saved.undo();
            await f.load();
          },
        ),
      );
    },
    children: [
      _Arrives(
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: CountTo(
            g.kcal,
            format: (v) => '${fmt(v)} ${l.unitKcal}',
            style: numberText.displaySmall,
          ),
        ),
      ),
      const SizedBox(height: Gap.x7),
      Text(
        f.macros != null
            ? l.goalOwnMacros
            : f.body.lifts && !f.manual
            ? l.goalLifterProtein
            : l.goalTapMacro,
        textAlign: TextAlign.center,
        style: c.context.text.bodySmall,
      ),
      if (g.warnings.isNotEmpty) ...[
        const SizedBox(height: Gap.x13),
        AskBox(
          child: Column(
            spacing: Gap.x9,
            children: [
              for (final w in g.warnings)
                SignedLine(AppIcons.warning, goalWarning(l, w, g)),
            ],
          ),
        ),
      ],
      const SizedBox(height: Gap.x13),
      Text(
        l.notMedical,
        textAlign: TextAlign.center,
        style: c.context.text.bodySmall,
      ),
    ],
  );
}

/// Plays the arrival of the goal once.
class _Arrives extends StatefulWidget {
  const _Arrives({required this.child});

  final Widget child;

  @override
  State<_Arrives> createState() => _ArrivesState();
}

class _ArrivesState extends State<_Arrives> {
  @override
  void initState() {
    super.initState();
    Feel.arrive();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}

/// Protein, carbs and fat in the dots that grew into them.
class _Circles extends StatelessWidget {
  const _Circles(this.goal, {required this.onTap});

  final Goal goal;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    return LayoutBuilder(
      builder: (context, box) {
        final at = Stage.goalIn(box.biggest, [
          goal.protein * 4,
          goal.carbs * 4,
          goal.fat * 9,
        ]);
        return Stack(
          children: [
            for (final (i, (name, grams)) in [
              (l.protein, goal.protein),
              (l.carbs, goal.carbs),
              (l.fatName, goal.fat),
            ].indexed)
              Positioned.fromRect(
                rect: at[i],
                child: Semantics(
                  button: true,
                  label: '$name, ${l.measure(fmt(grams), 'g')}',
                  excludeSemantics: true,
                  onTap: onTap,
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () {
                      Feel.select();
                      onTap();
                    },
                    child: TweenAnimationBuilder<double>(
                      tween: Tween(begin: 0, end: 1),
                      duration: Motion.of(context, Motion.enter),
                      curve: const Interval(0.6, 1),
                      builder: (_, t, child) =>
                          Opacity(opacity: t, child: child),
                      child: Center(
                        child: SizedBox(
                          width: at[i].width * 0.76,
                          child: MediaQuery.withNoTextScaling(
                            child: FittedBox(
                              fit: BoxFit.scaleDown,
                              child: Column(
                                children: [
                                  CountTo(
                                    grams,
                                    format: (v) => l.measure(fmt(v), 'g'),
                                    style: numberText.titleLarge,
                                  ),
                                  Text(name, style: context.text.bodySmall),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}
