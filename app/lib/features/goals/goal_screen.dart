import 'dart:async';
import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:food_core/food_core.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/icons.dart';
import '../../core/motion.dart';
import '../../core/state.dart';
import '../../core/text.dart';
import '../../core/theme.dart';
import '../../core/units.dart';
import '../guides/guide.dart';
import '../guides/guide_link.dart';
import '../../widgets/common.dart';
import '../../widgets/controls.dart';
import '../../widgets/grow.dart';
import '../../widgets/number_row.dart';
import '../../widgets/signed_line.dart';
import 'body_fat_sheet.dart';
import 'goal_details.dart';
import 'goal_form.dart';
import 'goal_parts.dart';
import 'macro_editor.dart';

/// Works out a daily goal, or takes one the user already has. The result is
/// the big number at the top and changes with every step.
class GoalScreen extends ConsumerStatefulWidget {
  const GoalScreen({super.key});

  @override
  ConsumerState<GoalScreen> createState() => _GoalScreenState();
}

class _GoalScreenState extends ConsumerState<GoalScreen> {
  late final _f = GoalForm(ref.read(databaseProvider), ref.read(diaryProvider))
    ..addListener(() => mounted ? setState(() {}) : null);
  final _hero = GlobalKey(), _page = GlobalKey();

  bool _loaded = false;

  /// True once the goal is saved or removed.
  bool _settled = false;

  /// True once the user tried to save, so that gaps are pointed out.
  bool _asked = false;

  /// True while the big number is scrolled away. The title shows it then.
  bool _heroGone = false;

  @override
  void initState() {
    super.initState();
    for (final e in [_f.age, _f.height, _f.weight, _f.kcal, _f.days]) {
      e.focus.addListener(() => mounted ? setState(() {}) : null);
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _f.units = context.units;
    if (_loaded) return;
    _loaded = true;
    // Undo after leaving opens the page again with what was typed.
    final typed = GoRouterState.of(context).extra;
    _f.load(typed: typed is String ? typed : null);
  }

  @override
  void dispose() {
    _f.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (_settled) return;
    final gap = _f.needed.where((e) => e.own == null).firstOrNull;
    if (gap != null) {
      setState(() => _asked = true);
      Feel.stop();
      gap.focus.requestFocus();
      return;
    }
    _settled = true;
    final units = context.units, l = context.l;
    final (:goal, :weight, :undo) = await _f.save();
    Feel.success();
    if (!mounted) return;
    showMessage(
      context,
      weight == null
          ? l.goalSaved(fmt(goal.kcal))
          : l.goalSavedWeight(
              fmt(goal.kcal),
              l.measured(units, Measure.weight, weight),
            ),
      action: MessageAction(label: l.undo, onPressed: undo),
    );
    await Navigator.maybePop(context);
  }

  /// Leaving never asks. The way back is in the message.
  void _left() {
    if (!_f.ready || _settled) return;
    if (!_f.changed) return;
    final typed = jsonEncode(_f.answers);
    final l = context.l, router = GoRouter.of(context);
    // This page is on its way out, maybe in the middle of a build.
    final navigator = Navigator.of(context);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!navigator.mounted) return;
      showMessage(
        navigator.context,
        l.goalNotSaved,
        action: MessageAction(
          label: l.undo,
          onPressed: () => router.push('/goal', extra: typed),
        ),
      );
    });
  }

  /// Older goals go too, or the one before would come back.
  Future<void> _remove() async {
    if (_settled) return;
    _settled = true;
    final l = context.l, db = ref.read(databaseProvider);
    final goals = await db.select(db.goals).get();
    final details = db.select(db.settings)
      ..where((t) => t.key.equals(goalDetailsKey));
    final kept = await details.get();
    await db.transaction(() async {
      await db.delete(db.goals).go();
      await (db.delete(
        db.settings,
      )..where((t) => t.key.equals(goalDetailsKey))).go();
    });
    Feel.gone();
    if (!mounted) return;
    showMessage(
      context,
      l.goalRemoved,
      action: MessageAction(
        label: l.undo,
        onPressed: () => db.batch(
          (b) => b
            ..insertAllOnConflictUpdate(db.goals, goals)
            ..insertAllOnConflictUpdate(db.settings, kept),
        ),
      ),
    );
    await Navigator.maybePop(context);
  }

  bool _onScroll(Notification n) {
    final metrics = switch (n) {
      ScrollNotification() => n.metrics,
      // The keyboard opened or closed.
      ScrollMetricsNotification() => n.metrics,
      _ => null,
    };
    if (metrics == null) return false;
    final hero = _hero.currentContext?.findRenderObject() as RenderBox?;
    final page = _page.currentContext?.findRenderObject();
    if (metrics.axis != Axis.vertical || hero == null || page == null) {
      return false;
    }
    final end = hero.localToGlobal(Offset(0, hero.size.height), ancestor: page);
    final gone = metrics.pixels > end.dy;
    if (gone != _heroGone) setState(() => _heroGone = gone);
    return false;
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    if (!_f.ready) return AppPage(title: l.goalTitle);
    final g = _f.goal, example = _f.needed.any((e) => e.own == null);
    return PopScope(
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) _left();
      },
      child: AppPage(
        title: _heroGone && !_f.tooYoung && !example
            ? l.kcal(fmt(g.kcal))
            : l.goalTitle,
        action: FilledButton(
          onPressed: _f.tooYoung ? null : _save,
          child: Text(l.saveGoal),
        ),
        body: NotificationListener<Notification>(
          onNotification: _onScroll,
          child: PageBody(
            children: [
              // One child, so that every field exists and can take the focus.
              Semantics(
                container: true,
                // Screen readers stop at each text, not at all of them at once.
                explicitChildNodes: true,
                child: Column(
                  key: _page,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Segments<bool>(
                      options: [(false, l.goalCalculate), (true, l.goalOwn)],
                      value: _f.manual,
                      onChanged: (v) {
                        FocusManager.instance.primaryFocus?.unfocus();
                        setState(() {
                          _f.manual = v;
                          _asked = false;
                        });
                      },
                    ),
                    const SizedBox(height: Gap.x31),
                    GoalResult(
                      g,
                      numberKey: _hero,
                      example: example,
                      manual: _f.manual,
                      tooYoung: _f.tooYoung,
                      note: _f.macros != null
                          ? l.goalOwnMacros
                          : _f.manual && _f.known == null
                          ? l.goalSplit
                          : _f.body.lifts
                          ? l.goalLifterProtein
                          : l.goalTapMacro,
                      onEdit: _edit,
                    ),
                    if (_f.manual) ..._ownNumber() else ..._questions(),
                    ..._trainingDaySwitch(g, example: example),
                    Grow(
                      child: _f.tooYoung || example || g.warnings.isEmpty
                          ? const SizedBox(width: double.infinity)
                          : Padding(
                              padding: const EdgeInsets.only(top: Gap.x18),
                              child: Semantics(
                                liveRegion: true,
                                child: AskBox(
                                  child: Column(
                                    spacing: Gap.x13,
                                    children: [
                                      for (final w in g.warnings)
                                        SignedLine(
                                          AppIcons.warning,
                                          goalWarning(l, w, g),
                                        ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                    ),
                    const SizedBox(height: Gap.x26),
                    const GuideLink(GuideId.calories),
                    const SizedBox(height: Gap.x7),
                    const GuideLink(GuideId.protein),
                    const SizedBox(height: Gap.x26),
                    Text(l.goalAskDoctor, style: context.text.bodySmall),
                    const SizedBox(height: Gap.x13),
                    Text(l.notMedical, style: context.text.bodySmall),
                    if (_f.hasGoal) ...[
                      const SizedBox(height: Gap.x26),
                      OutlinedButton(
                        onPressed: _remove,
                        child: Text(l.removeGoal),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _number(
    NumberEntry e,
    String name,
    String unit, {
    IconData? icon,
    NumberEntry? next,
  }) => NumberRow(
    e,
    icon: icon,
    name: name,
    unit: unit,
    next: next,
    problem: e.missing
        ? _asked
              ? context.l.typeYours
              : null
        : e.own == null &&
              !(e == _f.age && _f.tooYoung) &&
              (_asked || !e.focus.hasFocus)
        ? context.l.typeBetween(fmt(e.shownMin), fmt(e.shownMax))
        : null,
    onChanged: () => setState(_f.fitChange),
  );

  List<Widget> _ownNumber() {
    final l = context.l;
    return [
      const SizedBox(height: Gap.x31),
      _number(_f.kcal, l.dailyEnergy, l.unitKcal, icon: AppIcons.fire),
    ];
  }

  List<Widget> _questions() {
    final l = context.l;
    final inches = (_f.height.value / 2.54).round();
    final noFeet =
        _f.height.own == null &&
        (!_f.height.missing || _f.height.focus.hasFocus);
    return [
      SectionTitle(l.aboutMe),
      _number(_f.age, l.age, l.unitYears, icon: AppIcons.age, next: _f.height),
      if (_f.tooYoung)
        Padding(
          padding: const EdgeInsets.only(top: Gap.x9),
          child: AskBox(child: SignedLine(AppIcons.warning, l.goalAdultsOnly)),
        ),
      const SizedBox(height: Gap.x9),
      if (context.units == Units.us)
        FeetRow(
          _f.height,
          name: l.height,
          icon: AppIcons.height,
          next: _f.weight,
          problem: _f.height.missing && _asked
              ? l.typeYours
              : _f.height.own == null &&
                    !_f.height.missing &&
                    (_asked || !_f.height.focus.hasFocus)
              ? l.typeBetween('3 ft 4 in', '8 ft 2 in')
              : null,
          onChanged: () => setState(_f.fitChange),
        )
      else
        _number(
          _f.height,
          l.height,
          noFeet
              ? Measure.length.metric
              : l.unitHeight('${inches ~/ 12}', '${inches % 12}'),
          icon: AppIcons.height,
          next: _f.weight,
        ),
      const SizedBox(height: Gap.x9),
      _number(
        _f.weight,
        l.weight,
        context.units.unit(Measure.weight),
        icon: AppIcons.scales,
      ),
      const SizedBox(height: Gap.x26),
      Semantics(
        header: true,
        child: Text(l.sex, style: context.text.titleMedium),
      ),
      const SizedBox(height: Gap.x4),
      Text(l.sexHelp, style: context.text.bodySmall),
      const SizedBox(height: Gap.x11),
      Segments<BodySex>(
        options: [
          (BodySex.female, l.female),
          (BodySex.male, l.male),
          (BodySex.unspecified, l.preferNotToSay),
        ],
        value: _f.sex,
        onChanged: (s) => setState(() => _f.sex = s),
      ),
      const SizedBox(height: Gap.x26),
      RowTile(
        icon: AppIcons.bodyFat,
        title: l.bodyFat,
        note: bodyFatText(l, _f.fat.from, _f.body.bodyFat),
        onTap: _f.known == null ? _askNumbers : _askBodyFat,
      ),
      SectionTitle(l.activity),
      ActivityPicker(
        _f.activity,
        onChanged: (a) => setState(() => _f.activity = a),
      ),
      Grow(
        child: _f.learnedKcal.round() == 0
            ? const SizedBox(width: double.infinity)
            : Padding(
                padding: const EdgeInsets.only(top: Gap.x13),
                child: SignedLine(
                  AppIcons.goal,
                  l.learnedKcal(
                    '${_f.learnedKcal < 0 ? '\u2212' : '+'}'
                    '${fmt((_f.learnedKcal.abs() / 10).round() * 10)}',
                  ),
                  small: true,
                ),
              ),
      ),
      SectionTitle(l.weightTraining),
      _number(_f.days, l.trainingDaysName, l.unitAWeek, icon: AppIcons.protein),
      Grow(
        child: !_f.body.lifts
            ? const SizedBox(width: double.infinity)
            : Padding(
                padding: const EdgeInsets.only(top: Gap.x18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: Gap.x11,
                  children: [
                    Text(l.trainingAge, style: context.text.titleMedium),
                    Segments<TrainingAge>(
                      options: [
                        (TrainingAge.beginner, l.trainingUnder2),
                        (TrainingAge.intermediate, l.training2to5),
                        (TrainingAge.advanced, l.trainingOver5),
                      ],
                      value: _f.trained,
                      onChanged: (a) => setState(() {
                        _f.trained = a;
                        _f.fitChange();
                      }),
                    ),
                  ],
                ),
              ),
      ),
      SectionTitle(l.pace),
      AimPicker(
        _f.body,
        _f.aim,
        _f.change,
        onChanged: (a, c) => setState(() {
          _f.aim = a;
          _f.change = c;
        }),
      ),
    ];
  }

  /// Body fat is worked out from the numbers above it.
  void _askNumbers() {
    setState(() => _asked = true);
    Feel.stop();
    _f.needed.firstWhere((e) => e.own == null).focus.requestFocus();
  }

  Future<void> _askBodyFat() async {
    FocusManager.instance.primaryFocus?.unfocus();
    final body = _f.body;
    final answer = await showBodyFat(
      context,
      now: _f.fat,
      sex: _f.sex,
      heightCm: body.heightCm,
      estimate: estimateBodyFat(
        sex: _f.sex,
        weightKg: body.weightKg,
        heightCm: body.heightCm,
        age: body.age,
      ),
    );
    if (answer == null || !mounted) return;
    setState(() {
      _f.fat = answer;
      _f.measured =
          answer.from == BodyFatFrom.tape || answer.from == BodyFatFrom.own;
      _f.fitChange();
    });
  }

  Future<void> _edit() {
    final body = _f.known;
    return showMacroEditor(
      context,
      goal: _f.goal,
      suggested: _f.suggested,
      weightKg: body?.weightKg,
      leanKg: body?.leanKg,
      onChanged: (g) =>
          setState(() => _f.macros = g == null ? null : (g.protein, g.fat)),
    );
  }

  List<Widget> _trainingDaySwitch(Goal g, {required bool example}) {
    final split = example || _f.tooYoung ? null : _f.split(g);
    return [
      Grow(
        child: split == null
            ? const SizedBox(width: double.infinity)
            : Padding(
                padding: const EdgeInsets.only(top: Gap.x26),
                child: MergeSemantics(
                  child: RowTile(
                    icon: AppIcons.carbs,
                    title: context.l.moreCarbs,
                    note: context.l.moreCarbsNote(fmt(split.$1), fmt(split.$2)),
                    isButton: false,
                    onTap: _flipCarbs,
                    trailing: Switch(
                      value: _f.moreCarbs,
                      onChanged: (_) => _flipCarbs(),
                    ),
                  ),
                ),
              ),
      ),
    ];
  }

  void _flipCarbs() {
    Feel.select();
    setState(() => _f.moreCarbs = !_f.moreCarbs);
  }
}
