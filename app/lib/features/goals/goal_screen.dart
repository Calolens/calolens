import 'dart:async';
import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:food_core/food_core.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/db/database.dart';
import '../../core/diary.dart';
import '../../core/icons.dart';
import '../../core/motion.dart';
import '../../core/state.dart';
import '../../core/text.dart';
import '../../core/theme.dart';
import '../../widgets/common.dart';
import '../../widgets/controls.dart';
import '../../widgets/signed_line.dart';
import '../../widgets/grow.dart';

/// Age, height, sex, activity and aim of the last goal, so that nobody has to
/// type them again to change one of them. The weight is in the diary.
const _detailsKey = 'goal_details';

/// What the page asks for: the four numbers as typed, and the choices.
typedef _Answers = (
  String age,
  String height,
  String weight,
  String kcal,
  BodySex,
  ActivityLevel,
  GoalPace,
);

/// A number the user can step or type. Until then an example stands in.
class _Entry {
  _Entry({
    required this.example,
    required this.min,
    required this.max,
    this.step = 1,
  }) : _last = example {
    focus.addListener(() {
      if (focus.hasFocus) {
        text.selection = TextSelection(
          baseOffset: 0,
          extentOffset: text.text.length,
        );
      }
    });
  }

  final double example, min, max, step;

  final text = TextEditingController();
  final focus = FocusNode();
  double _last;

  bool get missing => text.text.isEmpty;

  double? get typed => readNumber(text.text, thousands: max > 1000);

  /// The user's own number, if it can be used.
  double? get own {
    final v = typed;
    return v == null || v < min || v > max ? null : v;
  }

  /// The number to calculate with. Half a number changes nothing yet.
  double get value => missing ? example : _last = own ?? _last;

  static String show(double v) =>
      v == v.roundToDouble() ? '${v.round()}' : '$v';

  void set(double v) => text.text = show(v);

  /// False at the last step, and when a step would go the wrong way.
  bool canMove({required bool up}) {
    final v = typed ?? value;
    return missing || (up ? v < max : v > min);
  }

  bool move({required bool up}) {
    if (!canMove(up: up)) return false;
    final v = typed ?? value;
    final next = ((up ? (v / step).floor() + 1 : (v / step).ceil() - 1) * step)
        .clamp(min, max);
    set(next.toDouble());
    return true;
  }

  void dispose() {
    text.dispose();
    focus.dispose();
  }
}

/// Works out a daily goal, or takes one the user already has. The result is
/// the big number at the top and changes with every step.
class GoalScreen extends ConsumerStatefulWidget {
  const GoalScreen({super.key});

  @override
  ConsumerState<GoalScreen> createState() => _GoalScreenState();
}

class _GoalScreenState extends ConsumerState<GoalScreen> {
  final _age = _Entry(example: 30, min: 18, max: 110);
  final _height = _Entry(example: 165, min: 100, max: 250);
  final _weight = _Entry(example: 65, min: leastKg, max: mostKg, step: 0.5);
  final _kcal = _Entry(
    example: 2000,
    min: absoluteFloorKcal,
    max: 8000,
    step: 50,
  );
  final _hero = GlobalKey(), _page = GlobalKey();
  BodySex _sex = BodySex.unspecified;
  ActivityLevel _activity = ActivityLevel.light;
  GoalPace _pace = GoalPace.maintain;
  bool _manual = false, _ready = false, _hasGoal = false;

  /// The answers as they were stored, to know what the user changed.
  late _Answers _stored;

  /// True once the goal is saved or removed.
  bool _settled = false;

  /// True once the user tried to save, so that gaps are pointed out.
  bool _asked = false;

  /// True while the big number is scrolled away. The title shows it then.
  bool _heroGone = false;

  @override
  void initState() {
    super.initState();
    for (final e in [_age, _height, _weight, _kcal]) {
      e.focus.addListener(() => mounted ? setState(() {}) : null);
    }
    _load();
  }

  Future<void> _load() async {
    final diary = ref.read(diaryProvider), db = ref.read(databaseProvider);
    final goal = await diary.watchGoal(DateTime.now()).first;
    final weights = await diary.watchWeights(DateTime(2000)).first;
    final row = await (db.select(
      db.settings,
    )..where((t) => t.key.equals(_detailsKey))).getSingleOrNull();
    if (!mounted) return;
    setState(() {
      _ready = true;
      _hasGoal = goal != null;
      if (weights.isNotEmpty) {
        _weight.set((weights.last.weightKg * 10).round() / 10);
      }
      if (row != null) _read(row.value);
      if (goal != null && (goal.method == 'manual' || row == null)) {
        _manual = true;
        _kcal.set(goal.kcal);
      }
      _stored = _answers;
      // Undo after leaving opens the page again with what was typed.
      if (GoRouterState.of(context).extra case (
        final _Answers typed,
        final bool manual,
      )) {
        _answers = typed;
        _manual = manual;
      }
    });
  }

  _Answers get _answers => (
    _age.text.text,
    _height.text.text,
    _weight.text.text,
    _kcal.text.text,
    _sex,
    _activity,
    _pace,
  );

  set _answers(_Answers a) {
    _age.text.text = a.$1;
    _height.text.text = a.$2;
    _weight.text.text = a.$3;
    _kcal.text.text = a.$4;
    _sex = a.$5;
    _activity = a.$6;
    _pace = a.$7;
  }

  /// A restored backup can hold anything, so what cannot be read is left out.
  void _read(String details) {
    try {
      final d = jsonDecode(details) as Map<String, Object?>;
      if (d['age'] case final num v) _age.set(v.toDouble());
      if (d['height'] case final num v) _height.set(v.toDouble());
      _sex = BodySex.values.asNameMap()[d['sex']] ?? _sex;
      _activity = ActivityLevel.values.asNameMap()[d['activity']] ?? _activity;
      _pace = GoalPace.values.asNameMap()[d['pace']] ?? _pace;
    } on Object {
      // The user sets them again.
    }
  }

  @override
  void dispose() {
    for (final e in [_age, _height, _weight, _kcal]) {
      e.dispose();
    }
    super.dispose();
  }

  List<_Entry> get _needed => _manual ? [_kcal] : [_age, _height, _weight];

  bool get _tooYoung {
    final age = _age.typed;
    return !_manual && age != null && age >= 10 && age < 18;
  }

  Goal get _goal {
    if (_manual) {
      final kcal = _kcal.value, g = checkedGoal(kcal: kcal);
      // Exactly the number that was typed, not rounded.
      return Goal(kcal: kcal, protein: g.protein, carbs: g.carbs, fat: g.fat);
    }
    return suggestGoal(
      sex: _sex,
      weightKg: _weight.value,
      heightCm: _height.value,
      age: _age.value.round(),
      activity: _activity,
      pace: _pace,
    );
  }

  Future<void> _save() async {
    if (_settled) return;
    final gap = _needed.where((e) => e.own == null).firstOrNull;
    if (gap != null) {
      setState(() => _asked = true);
      Feel.stop();
      gap.focus.requestFocus();
      return;
    }
    _settled = true;
    final l = context.l, g = _goal, manual = _manual;
    final diary = ref.read(diaryProvider), db = ref.read(databaseProvider);
    final now = DateTime.now(), today = dayKey(now);
    final weight = manual || _weight.text.text == _stored.$3
        ? null
        : _weight.own;
    final details = jsonEncode({
      'age': _age.own,
      'height': _height.own,
      'sex': _sex.name,
      'activity': _activity.name,
      'pace': _pace.name,
    });
    // What was there before, for undo.
    final goals = await (db.select(
      db.goals,
    )..where((t) => t.startDay.equals(today))).get();
    final settings = await (db.select(
      db.settings,
    )..where((t) => t.key.equals(_detailsKey))).get();
    final weights = await (db.select(
      db.bodyMetrics,
    )..where((t) => t.day.equals(today))).get();
    await db.transaction(() async {
      await diary.saveGoal(g, method: manual ? 'manual' : 'mifflin');
      if (weight != null) await diary.saveWeight(now, weight);
      if (!manual) {
        await db
            .into(db.settings)
            .insertOnConflictUpdate(
              SettingRow(key: _detailsKey, value: details),
            );
      }
    });
    Feel.success();
    if (!mounted) return;
    showMessage(
      context,
      weight == null
          ? l.goalSaved(fmt(g.kcal))
          : l.goalSavedWeight(fmt(g.kcal), _Entry.show(weight)),
      action: MessageAction(
        label: l.undo,
        onPressed: () => db.batch((b) {
          b
            ..deleteWhere(db.goals, (t) => t.startDay.equals(today))
            ..insertAll(db.goals, goals)
            ..deleteWhere(db.settings, (t) => t.key.equals(_detailsKey))
            ..insertAll(db.settings, settings);
          if (weight != null) {
            b
              ..deleteWhere(db.bodyMetrics, (t) => t.day.equals(today))
              ..insertAll(db.bodyMetrics, weights);
          }
        }),
      ),
    );
    await Navigator.maybePop(context);
  }

  /// Leaving never asks. The way back is in the message.
  void _left() {
    if (!_ready || _settled || _answers == _stored) return;
    final l = context.l, router = GoRouter.of(context);
    final typed = (_answers, _manual);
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
      ..where((t) => t.key.equals(_detailsKey));
    final kept = await details.get();
    await db.transaction(() async {
      await db.delete(db.goals).go();
      await (db.delete(
        db.settings,
      )..where((t) => t.key.equals(_detailsKey))).go();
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
    if (!_ready) return AppPage(title: l.goalTitle);
    final g = _goal, example = _needed.any((e) => e.own == null);
    return PopScope(
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) _left();
      },
      child: AppPage(
        title: _heroGone && !_tooYoung && !example
            ? l.kcal(fmt(g.kcal))
            : l.goalTitle,
        action: FilledButton(
          onPressed: _tooYoung ? null : _save,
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
                      value: _manual,
                      onChanged: (v) {
                        FocusManager.instance.primaryFocus?.unfocus();
                        setState(() {
                          _manual = v;
                          _asked = false;
                        });
                      },
                    ),
                    const SizedBox(height: Gap.x31),
                    _Result(
                      g,
                      numberKey: _hero,
                      example: example,
                      manual: _manual,
                      tooYoung: _tooYoung,
                    ),
                    if (_manual) ..._ownNumber() else ..._questions(),
                    Grow(
                      child: _tooYoung || example || g.warnings.isEmpty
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
                                          switch (w) {
                                            GoalWarning.raisedToFloor =>
                                              l.warnFloor(fmt(g.kcal)),
                                            GoalWarning.largeDeficit =>
                                              l.warnDeficit,
                                            GoalWarning.underweightLoss =>
                                              l.warnUnderweight,
                                          },
                                        ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                    ),
                    const SizedBox(height: Gap.x42),
                    Text(l.notMedical, style: context.text.bodySmall),
                    if (_hasGoal) ...[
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
    _Entry e,
    String name,
    String unit, {
    IconData? icon,
    _Entry? next,
  }) => _NumberRow(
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
              !(e == _age && _tooYoung) &&
              (_asked || !e.focus.hasFocus)
        ? context.l.typeBetween(fmt(e.min), fmt(e.max))
        : null,
    onChanged: () => setState(() {}),
  );

  List<Widget> _ownNumber() {
    final l = context.l;
    return [
      const SizedBox(height: Gap.x31),
      _number(_kcal, l.dailyEnergy, l.unitKcal, icon: AppIcons.fire),
    ];
  }

  List<Widget> _questions() {
    final l = context.l;
    final inches = (_height.value / 2.54).round();
    final noFeet =
        _height.own == null && (!_height.missing || _height.focus.hasFocus);
    return [
      SectionTitle(l.aboutMe),
      _number(_age, l.age, l.unitYears, icon: AppIcons.age, next: _height),
      if (_tooYoung)
        Padding(
          padding: const EdgeInsets.only(top: Gap.x9),
          child: AskBox(child: SignedLine(AppIcons.warning, l.goalAdultsOnly)),
        ),
      const SizedBox(height: Gap.x9),
      _number(
        _height,
        l.height,
        noFeet ? l.unitCm : l.unitHeight('${inches ~/ 12}', '${inches % 12}'),
        icon: AppIcons.height,
        next: _weight,
      ),
      const SizedBox(height: Gap.x9),
      _number(_weight, l.weight, l.unitKg, icon: AppIcons.scales),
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
        value: _sex,
        onChanged: (s) => setState(() => _sex = s),
      ),
      SectionTitle(l.activity),
      _ActivityPicker(
        _activity,
        onChanged: (a) => setState(() => _activity = a),
      ),
      SectionTitle(l.pace),
      _AimPicker(_pace, onChanged: (p) => setState(() => _pace = p)),
    ];
  }
}

/// The goal in one number, and what it is made of.
class _Result extends StatelessWidget {
  const _Result(
    this.goal, {
    required this.example,
    required this.manual,
    required this.tooYoung,
    required this.numberKey,
  });

  final Goal goal;
  final Key numberKey;
  final bool example;
  final bool manual;
  final bool tooYoung;

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    final small = context.text.bodySmall;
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
        ),
        const SizedBox(height: Gap.x9),
        Text(l.goalSplit, textAlign: TextAlign.center, style: small),
      ],
    );
  }
}

/// A name, and a number with less and more beside it. A tap on the number
/// opens the keyboard.
class _NumberRow extends StatelessWidget {
  const _NumberRow(
    this.entry, {
    required this.name,
    required this.unit,
    required this.onChanged,
    this.icon,
    this.problem,
    this.next,
  });

  final _Entry entry;
  final IconData? icon;
  final String name;
  final String unit;
  final VoidCallback onChanged;
  final String? problem;
  final _Entry? next;

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    final style = context.text.headlineSmall;
    bool step(bool up) {
      if (!entry.move(up: up)) return false;
      Feel.step(up: up);
      onChanged();
      return true;
    }

    final label = ExcludeSemantics(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: Gap.x4,
        children: [
          Text(name, style: context.text.titleMedium),
          Text(unit, style: context.text.bodySmall),
        ],
      ),
    );
    final stepper = Container(
      decoration: BoxDecoration(
        color: Hue.plaster,
        borderRadius: Radii.input,
        border: Border.all(
          color: entry.focus.hasFocus ? Hue.carbon : Hue.plaster,
          width: 1.5,
        ),
      ),
      child: Row(
        children: [
          HoldButton(
            icon: AppIcons.remove,
            label: l.lessOf(name.toLowerCase()),
            enabled: entry.canMove(up: false),
            onStep: () => step(false),
          ),
          Expanded(
            child: Semantics(
              label: '$name, $unit',
              child: TextField(
                controller: entry.text,
                focusNode: entry.focus,
                textAlign: TextAlign.center,
                style: style,
                keyboardType: TextInputType.numberWithOptions(
                  decimal: entry.step < 1,
                ),
                textInputAction: next == null
                    ? TextInputAction.done
                    : TextInputAction.next,
                onSubmitted: (_) => next?.focus.requestFocus(),
                inputFormatters: [
                  FilteringTextInputFormatter.allow(
                    RegExp(entry.step < 1 ? '[0-9.,]' : '[0-9]'),
                  ),
                  LengthLimitingTextInputFormatter(5),
                ],
                // Room for the line about a problem below the field.
                scrollPadding: const EdgeInsets.all(Gap.x80),
                decoration: InputDecoration(
                  filled: false,
                  // The cursor would stand in the middle of it.
                  hintText: entry.focus.hasFocus
                      ? null
                      : _Entry.show(entry.example),
                  hintStyle: style?.copyWith(color: Hue.ash),
                  contentPadding: const EdgeInsets.symmetric(vertical: Gap.x13),
                  focusedBorder: InputBorder.none,
                ),
                onChanged: (_) => onChanged(),
              ),
            ),
          ),
          HoldButton(
            icon: AppIcons.add,
            label: l.moreOf(name.toLowerCase()),
            enabled: entry.canMove(up: true),
            onStep: () => step(true),
          ),
        ],
      ),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (context.largeText) ...[
          label,
          const SizedBox(height: Gap.x7),
          stepper,
        ] else
          Row(
            spacing: Gap.x13,
            children: [
              if (icon != null && context.wide) Icon(icon),
              Expanded(child: label),
              SizedBox(width: 190, child: stepper),
            ],
          ),
        if (problem != null)
          Padding(
            padding: const EdgeInsets.only(top: Gap.x7),
            child: Semantics(
              liveRegion: true,
              child: Align(
                alignment: AlignmentDirectional.centerEnd,
                child: SignedLine(
                  AppIcons.warning,
                  problem!,
                  small: true,
                  fill: false,
                ),
              ),
            ),
          ),
      ],
    );
  }
}

/// Five bars that grow with the activity. One tap on a bar chooses it.
class _ActivityPicker extends StatelessWidget {
  const _ActivityPicker(this.value, {required this.onChanged});

  final ActivityLevel value;
  final void Function(ActivityLevel) onChanged;

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    String name(ActivityLevel a) => switch (a) {
      ActivityLevel.sedentary => l.activitySedentary,
      ActivityLevel.light => l.activityLight,
      ActivityLevel.moderate => l.activityModerate,
      ActivityLevel.active => l.activityActive,
      ActivityLevel.veryActive => l.activityVeryActive,
    };
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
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
        const SizedBox(height: Gap.x13),
        ExcludeSemantics(
          child: Text(name(value), style: context.text.titleMedium),
        ),
      ],
    );
  }
}

/// Lose, keep or gain, then how fast.
class _AimPicker extends StatelessWidget {
  const _AimPicker(this.value, {required this.onChanged});

  final GoalPace value;
  final void Function(GoalPace) onChanged;

  @override
  Widget build(BuildContext context) {
    final l = context.l, way = value.kgPerWeek.sign;
    String kg(GoalPace p) => '${p.kgPerWeek.abs()}';
    String name(GoalPace p) => p.kgPerWeek == 0
        ? l.paceMaintain
        : p.kgPerWeek < 0
        ? l.paceLose(kg(p))
        : l.paceGain(kg(p));
    final speeds = [
      for (final p in GoalPace.values)
        if (way != 0 && p.kgPerWeek.sign == way) p,
    ]..sort((a, b) => a.kgPerWeek.abs().compareTo(b.kgPerWeek.abs()));
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Segments<double>(
          options: [(-1, l.aimLose), (0, l.aimKeep), (1, l.aimGain)],
          value: way,
          onChanged: (w) => onChanged(
            w < 0
                ? GoalPace.loseSlowly
                : w > 0
                ? GoalPace.gainSlowly
                : GoalPace.maintain,
          ),
        ),
        Grow(
          child: speeds.isEmpty
              ? const SizedBox(width: double.infinity)
              : Padding(
                  padding: const EdgeInsets.only(top: Gap.x9),
                  child: Segments<GoalPace>(
                    options: [for (final p in speeds) (p, l.kg(kg(p)))],
                    describe: name,
                    value: value,
                    onChanged: onChanged,
                  ),
                ),
        ),
        const SizedBox(height: Gap.x13),
        Text(name(value), style: context.text.titleMedium),
      ],
    );
  }
}
