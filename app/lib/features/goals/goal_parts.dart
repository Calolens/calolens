import 'package:food_core/food_core.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/motion.dart';
import '../../core/text.dart';
import '../../core/theme.dart';
import '../../core/units.dart';
import '../../widgets/common.dart';
import '../../widgets/controls.dart';
import '../../widgets/fold.dart';
import '../../l10n/app_localizations.dart';

/// Whole percent, without a sign.
String percent(double share) => fmt((share.abs() * 100).roundToDouble());

String goalWarning(AppLocalizations l, GoalWarning w, Goal g) => switch (w) {
  GoalWarning.raisedToFloor => l.warnFloor(fmt(g.kcal)),
  GoalWarning.largeDeficit => l.warnDeficit,
  GoalWarning.underweightLoss => l.warnUnderweight,
  GoalWarning.leanLoss => l.warnLean,
};

/// The goal in one number, and what it is made of.
class GoalResult extends StatelessWidget {
  const GoalResult(
    this.goal, {
    required this.example,
    required this.manual,
    required this.tooYoung,
    required this.numberKey,
    required this.note,
    required this.onEdit,
    super.key,
  });

  final Goal goal;
  final Key numberKey;
  final bool example;
  final bool manual;
  final bool tooYoung;

  /// What the three amounts are based on.
  final String note;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    if (tooYoung) {
      return MergeSemantics(
        key: numberKey,
        child: Column(
          children: [
            Eyebrow(l.forAdults),
            const SizedBox(height: Gap.x18),
            const Display('18+'),
          ],
        ),
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        MergeSemantics(
          key: numberKey,
          child: Column(
            children: [
              Eyebrow(example ? l.goalExample : l.goalIs),
              const SizedBox(height: Gap.x18),
              Display.number(goal.kcal, format: fmt),
              const SizedBox(height: Gap.x18),
              Text(
                example
                    ? manual
                          ? l.goalExampleOwn
                          : l.goalExampleNote
                    : goal.maintenanceKcal != null
                    ? l.maintenance(
                        // The estimate is not finer than this.
                        fmt((goal.maintenanceKcal! / 10).round() * 10),
                      )
                    : l.goalOwnNote,
                textAlign: TextAlign.center,
                style: context.text.bodyMedium,
              ),
            ],
          ),
        ),
        const SizedBox(height: Gap.x26),
        MacroRow(
          Nutrients(
            kcal: goal.kcal,
            protein: goal.protein,
            carbs: goal.carbs,
            fat: goal.fat,
          ),
          explains: false,
          onTap: example ? null : onEdit,
        ),
        const SizedBox(height: Gap.x9),
        if (!example)
          Text(
            note,
            textAlign: TextAlign.center,
            style: context.text.bodySmall,
          ),
      ],
    );
  }
}

/// Five bars that grow with the activity. One tap on a bar chooses it.
class ActivityPicker extends StatelessWidget {
  const ActivityPicker(
    this.value, {
    required this.onChanged,
    super.key,
    this.centered = false,
  });

  /// The words in the middle, as on the pages of the onboarding.
  final bool centered;

  final ActivityLevel value;
  final void Function(ActivityLevel) onChanged;

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    String name(ActivityLevel a) => switch (a) {
      ActivityLevel.sedentary => l.activitySedentary,
      ActivityLevel.light => l.activityWalks,
      ActivityLevel.moderate => l.activityFeet,
      ActivityLevel.active => l.activityJob,
      ActivityLevel.veryActive => l.activityHardest,
    };
    return Column(
      crossAxisAlignment: centered
          ? CrossAxisAlignment.center
          : CrossAxisAlignment.start,
      children: [
        LayoutBuilder(
          builder: (context, box) => GestureDetector(
            // A finger can also be pulled along the bars.
            onHorizontalDragUpdate: (d) {
              var at = (d.localPosition.dx / box.maxWidth).clamp(0.0, 0.999);
              if (Directionality.of(context) == TextDirection.rtl) {
                at = 0.999 - at;
              }
              final a = ActivityLevel
                  .values[(at * ActivityLevel.values.length).floor()];
              if (a == value) return;
              Feel.level(a.index / (ActivityLevel.values.length - 1));
              onChanged(a);
            },
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              spacing: Gap.x7,
              children: [
                for (final a in ActivityLevel.values)
                  Expanded(
                    child: Semantics(
                      button: true,
                      selected: a == value,
                      inMutuallyExclusiveGroup: true,
                      label: name(a),
                      child: GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onTap: () {
                          if (a == value) return;
                          Feel.select();
                          onChanged(a);
                        },
                        child: SizedBox(
                          height: Gap.x105,
                          child: Align(
                            alignment: Alignment.bottomCenter,
                            child: AnimatedContainer(
                              duration: Motion.of(context, Motion.quick),
                              height: Gap.x105 * (a.index + 2) / 6,
                              decoration: BoxDecoration(
                                color: a.index <= value.index
                                    ? Hue.carbon
                                    : Hue.white,
                                borderRadius: Radii.nav,
                                border: const Border.fromBorderSide(hairline),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
        const SizedBox(height: Gap.x13),
        ExcludeSemantics(
          child: Text(name(value), style: context.text.titleMedium),
        ),
        const SizedBox(height: Gap.x4),
        Text(l.activityNote, style: context.text.bodySmall),
      ],
    );
  }
}

/// Lose, keep or gain, then how fast.
class AimPicker extends StatelessWidget {
  const AimPicker(
    this.body,
    this.aim,
    this.change, {
    required this.onChanged,
    super.key,
  });

  final BodyFacts body;
  final Aim aim;
  final double change;
  final void Function(Aim, double) onChanged;

  /// What an aim starts with.
  static double first(BodyFacts body, Aim aim) {
    final all = body.changes(aim);
    return aim == Aim.lose ? all[1] : all.first;
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l, speeds = body.changes(aim);
    final lifts = body.lifts;
    // Not finer than 0.05 kg or 0.1 lb.
    final kg = body.maintenanceKcal * change.abs() * 7 / kcalPerKg;
    final units = context.units;
    final weight = units == Units.metric
        ? l.measured(units, Measure.weight, (kg * 20).round() / 20, 2)
        : l.measured(units, Measure.weight, kg);
    // The goal never goes below the minimum, and then nobody loses that much.
    final raised = body.maintenanceKcal * (1 + change) < floorFor(body.sex);
    final note = switch (aim) {
      Aim.lose when raised => null,
      Aim.lose => l.loseAbout(weight, percent(change)),
      Aim.keep => lifts ? l.aimBothNote : null,
      Aim.gain => l.gainAbout(weight, percent(change)),
    };
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Segments<Aim>(
          options: [
            (Aim.lose, lifts ? l.aimLoseFat : l.aimLose),
            (Aim.keep, lifts ? l.aimBoth : l.aimKeep),
            (Aim.gain, lifts ? l.aimMuscle : l.aimGain),
          ],
          value: aim,
          onChanged: (a) => onChanged(a, first(body, a)),
        ),
        Fold(
          child: speeds.length < 2
              ? null
              : Padding(
                  padding: const EdgeInsets.only(top: Gap.x9),
                  child: Segments<double>(
                    options: [
                      for (final (i, c) in speeds.indexed)
                        (
                          c,
                          i == 0
                              ? l.paceGentle
                              : aim == Aim.lose && i == 1
                              ? l.paceSteady
                              : l.paceFast,
                        ),
                    ],
                    value: change,
                    onChanged: (c) => onChanged(aim, c),
                  ),
                ),
        ),
        if (note != null) ...[
          const SizedBox(height: Gap.x13),
          Text(note, style: context.text.bodyMedium),
        ],
        if (aim == Aim.gain && change > speeds.first) ...[
          const SizedBox(height: Gap.x9),
          Text(l.gainFastNote, style: context.text.bodySmall),
        ],
      ],
    );
  }
}
