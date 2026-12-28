import 'dart:async';
import 'dart:convert';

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
import 'goal_parts.dart';
import 'macro_editor.dart';

/// Age, height, sex, activity and aim of the last goal, so that nobody has to
/// type them again to change one of them. The weight is in the diary.

/// Works out a daily goal, or takes one the user already has. The result is
/// the big number at the top and changes with every step.
class GoalScreen extends ConsumerStatefulWidget {
  const GoalScreen({super.key});

  @override
  ConsumerState<GoalScreen> createState() => _GoalScreenState();
}

class _GoalScreenState extends ConsumerState<GoalScreen> {
  final _age = NumberEntry(example: 30, min: 18, max: 110);
  final _height = NumberEntry(
    example: 165,
    min: 100,
    max: 250,
    measure: Measure.length,
  );
  final _weight = NumberEntry(
    example: 65,
    min: leastKg,
    max: mostKg,
    step: 0.5,
    measure: Measure.weight,
    usStep: 1,
  );
  final _kcal = NumberEntry(
    example: 2000,
    min: absoluteFloorKcal,
    max: 8000,
    step: 50,
  );
  final _days = NumberEntry(example: 0, min: 0, max: 7, initial: 0);
  final _hero = GlobalKey(), _page = GlobalKey();
  BodySex _sex = BodySex.unspecified;
  ActivityLevel _activity = ActivityLevel.light;
  TrainingAge _trained = TrainingAge.beginner;

  /// What the check-ins found, and the activity it was found with.
  Object? _learned, _learnedFor;
  Aim _aim = Aim.keep;
  double _change = 0;
  BodyFatAnswer _fat = (from: BodyFatFrom.estimate, share: null, tape: null);

  /// Protein and fat in grams that the user set. Carbs take the rest.
  (double, double)? _macros;
  bool _moreCarbs = false;
  bool _manual = false, _ready = false, _hasGoal = false;

  /// The answers as they were stored, to know what the user changed.
  late String _stored, _storedWeight;

  /// True after a new tape measurement or number for the body fat.
  bool _measured = false;

  /// True once the goal is saved or removed.
  bool _settled = false;

  /// True once the user tried to save, so that gaps are pointed out.
  bool _asked = false;

  /// True while the big number is scrolled away. The title shows it then.
  bool _heroGone = false;

  @override
  void initState() {
    super.initState();
    for (final e in [_age, _height, _weight, _kcal, _days]) {
      e.focus.addListener(() => mounted ? setState(() {}) : null);
    }
    _load();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _height.units = _weight.units = context.units;
  }

  Future<void> _load() async {
    final diary = ref.read(diaryProvider), db = ref.read(databaseProvider);
    final goal = await diary.watchGoal(DateTime.now()).first;
    final weights = await diary.watchWeights(DateTime(2000)).first;
    final row = await (db.select(
      db.settings,
    )..where((t) => t.key.equals(goalDetailsKey))).getSingleOrNull();
    final plan =
        await (db.select(db.routines)
              ..where((t) => t.active)
              ..limit(1))
            .getSingleOrNull();
    if (!mounted) return;
    setState(() {
      _ready = true;
      _hasGoal = goal != null;
      if (weights.isNotEmpty) {
        final kg = weights.last.weightKg;
        // A weight typed in pounds has more behind the point in kg.
        _weight.set(
          context.units == Units.metric ? (kg * 10).round() / 10 : kg,
        );
      }
      if (row != null) _read(row.value);
      if (goal != null && (goal.method == 'manual' || row == null)) {
        _manual = true;
        _kcal.set(goal.kcal);
      }
      if (row == null && plan != null) {
        _days.set(
          plan.weekdays.toRadixString(2).replaceAll('0', '').length.toDouble(),
        );
      }
      _stored = jsonEncode(_answers);
      _storedWeight = _weight.stored;
      // Undo after leaving opens the page again with what was typed.
      if (GoRouterState.of(context).extra case final String typed) _read(typed);
    });
  }

  /// Everything on the page as it is now, with the numbers as typed, but in
  /// metric.
  Map<String, Object?> get _answers => {
    'age': _age.text.text,
    'height': _height.stored,
    'weight': _weight.stored,
    'kcal': _kcal.text.text,
    'manual': _manual,
    ..._choices,
  };

  Map<String, Object?> get _choices => {
    'sex': _sex.name,
    'activity': _activity.name,
    'trainingDays': _trainingDays,
    'trainingAge': _trained.name,
    'aim': _aim.name,
    'change': _change,
    'bodyFatFrom': _fat.from.name,
    'bodyFat': _fat.share,
    'waist': _fat.tape?.waist,
    'neck': _fat.tape?.neck,
    'hips': _fat.tape?.hips,
    'protein': _macros?.$1,
    'fat': _macros?.$2,
    'moreCarbs': _moreCarbs,
    'learned': _learned,
    'learnedFor': _learnedFor,
  };

  /// The speeds that versions before 0.8.0 stored, in kg a week.
  static const _oldPaces = {
    'loseFaster': (Aim.lose, -0.20),
    'lose': (Aim.lose, -0.20),
    'loseSlowly': (Aim.lose, -0.10),
    'gainSlowly': (Aim.gain, 0.10),
    'gain': (Aim.gain, 0.10),
  };

  /// A restored backup can hold anything, so what cannot be read is left out.
  void _read(String details) {
    double? number(Object? v) => switch (v) {
      final num n when n.isFinite => n.toDouble(),
      _ => null,
    };
    try {
      final d = jsonDecode(details) as Map<String, Object?>;
      for (final (e, key) in [
        (_age, 'age'),
        (_height, 'height'),
        (_weight, 'weight'),
        (_kcal, 'kcal'),
      ]) {
        if (d[key] case final String typed) {
          switch (e.units == Units.us ? readNumber(typed) : null) {
            case final v?:
              e.set(v);
            case null:
              e.text.text = typed;
          }
        } else if (number(d[key]) case final v?) {
          e.set(v);
        }
      }
      if (d['manual'] case final bool v) _manual = v;
      _sex = BodySex.values.asNameMap()[d['sex']] ?? _sex;
      _activity = ActivityLevel.values.asNameMap()[d['activity']] ?? _activity;
      _trained = TrainingAge.values.asNameMap()[d['trainingAge']] ?? _trained;
      if (number(d['trainingDays']) case final v? when v >= 0 && v <= 7) {
        _days.set(v.roundToDouble());
      }
      if (_oldPaces[d['pace']] case (final aim, final change)) {
        _aim = aim;
        _change = change;
      }
      _aim = Aim.values.asNameMap()[d['aim']] ?? _aim;
      _change = number(d['change']) ?? _change;
      final share = number(d['bodyFat']);
      final from = BodyFatFrom.values.asNameMap()[d['bodyFatFrom']];
      final tape = (
        waist: number(d['waist']),
        neck: number(d['neck']),
        hips: number(d['hips']),
      );
      if (from != null &&
          (from == BodyFatFrom.estimate ||
              share != null && share >= leastBodyFat && share <= mostBodyFat)) {
        _fat = (
          from: from,
          share: from == BodyFatFrom.estimate ? null : share,
          tape: tape.waist == null ? null : tape,
        );
      }
      _macros = switch ((number(d['protein']), number(d['fat']))) {
        (final p?, final f?) => (p, f),
        _ => null,
      };
      if (d['moreCarbs'] case final bool v) _moreCarbs = v;
      _learned = d['learned'];
      _learnedFor = d['learnedFor'];
      _fitChange();
    } on Object {
      // The user sets them again.
    }
  }

  int get _trainingDays => (_days.own ?? 0).round();

  /// The body, with examples for what is missing.
  BodyFacts get _body => BodyFacts(
    sex: _sex,
    weightKg: _weight.value,
    heightCm: _height.value,
    age: _age.value.round(),
    activity: _activity,
    knownBodyFat: _fat.share,
    trainingDays: _trainingDays,
    trainingAge: _trained,
    learnedKcal: _learnedKcal,
  );

  double get _learnedKcal => GoalDetails.learnedIn({
    'activity': _activity.name,
    'trainingDays': _trainingDays,
    'learned': _learned,
    'learnedFor': _learnedFor,
  });

  /// The body, when the user gave the numbers.
  BodyFacts? get _known =>
      [_age, _height, _weight].every((e) => e.own != null) ? _body : null;

  /// How far an aim can go depends on the other answers.
  void _fitChange() {
    final all = _body.changes(_aim);
    if (all.contains(_change)) return;
    all.sort((a, b) => (a - _change).abs().compareTo((b - _change).abs()));
    _change = all.first;
  }

  @override
  void dispose() {
    for (final e in [_age, _height, _weight, _kcal, _days]) {
      e.dispose();
    }
    super.dispose();
  }

  List<NumberEntry> get _needed => _manual ? [_kcal] : [_age, _height, _weight];

  bool get _tooYoung {
    final age = _age.typed;
    return !_manual && age != null && age >= 10 && age < 18;
  }

  Goal get _suggested => _manual
      ? ownGoal(_kcal.value, body: _known)
      : suggestGoal(_body, aim: _aim, change: _change);

  Goal get _goal {
    final g = _suggested;
    if (_macros case (final p, final f) when p * 4 + f * 9 <= g.kcal) {
      return g.withProtein(0).withFat(f).withProtein(p);
    }
    return g;
  }

  /// Energy on training days and on the others, when that can be used.
  (double, double)? _split(Goal g) {
    final n = _trainingDays;
    if (n < 1 || n > 6) return null;
    final rest = g.forDay(trainingDays: n, training: false).kcal;
    return rest < floorFor(_sex)
        ? null
        : (g.forDay(trainingDays: n, training: true).kcal, rest);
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
    final units = context.units;
    final l = context.l, g = _goal, manual = _manual;
    final diary = ref.read(diaryProvider), db = ref.read(databaseProvider);
    final now = DateTime.now(), today = dayKey(now);
    final weight = manual || _weight.stored == _storedWeight
        ? null
        : _weight.own;
    final details = jsonEncode({
      'age': _age.own,
      'height': _height.own,
      ..._choices,
    });
    // Only a new measurement is one for today.
    final measured = _measured && !manual;
    // What was there before, for undo.
    final goals = await (db.select(
      db.goals,
    )..where((t) => t.startDay.equals(today))).get();
    final settings = await (db.select(
      db.settings,
    )..where((t) => t.key.equals(goalDetailsKey))).get();
    final weights = await (db.select(
      db.bodyMetrics,
    )..where((t) => t.day.equals(today))).get();
    final measures = await (db.select(
      db.bodyMeasures,
    )..where((t) => t.day.equals(today))).get();
    final days = _moreCarbs && _split(g) != null ? _trainingDays : null;
    await db.transaction(() async {
      await diary.saveGoal(
        g,
        method: manual ? 'manual' : 'mifflin',
        trainingDays: days,
      );
      if (weight != null) await diary.saveWeight(now, weight);
      if (measured) {
        await diary.saveMeasures(
          now,
          waist: _fat.tape?.waist,
          neck: _fat.tape?.neck,
          hips: _fat.tape?.hips,
          bodyFat: _fat.share,
        );
      }
      await db
          .into(db.settings)
          .insertOnConflictUpdate(
            SettingRow(key: goalDetailsKey, value: details),
          );
    });
    Feel.success();
    if (!mounted) return;
    showMessage(
      context,
      weight == null
          ? l.goalSaved(fmt(g.kcal))
          : l.goalSavedWeight(
              fmt(g.kcal),
              l.measured(units, Measure.weight, weight),
            ),
      action: MessageAction(
        label: l.undo,
        onPressed: () => db.batch((b) {
          b
            ..deleteWhere(db.goals, (t) => t.startDay.equals(today))
            ..insertAll(db.goals, goals)
            ..deleteWhere(db.settings, (t) => t.key.equals(goalDetailsKey))
            ..insertAll(db.settings, settings);
          if (weight != null) {
            b
              ..deleteWhere(db.bodyMetrics, (t) => t.day.equals(today))
              ..insertAll(db.bodyMetrics, weights);
          }
          if (measured) {
            b
              ..deleteWhere(db.bodyMeasures, (t) => t.day.equals(today))
              ..insertAll(db.bodyMeasures, measures);
          }
        }),
      ),
    );
    await Navigator.maybePop(context);
  }

  /// Leaving never asks. The way back is in the message.
  void _left() {
    if (!_ready || _settled) return;
    final typed = jsonEncode(_answers);
    if (typed == _stored) return;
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
                    GoalResult(
                      g,
                      numberKey: _hero,
                      example: example,
                      manual: _manual,
                      tooYoung: _tooYoung,
                      note: _macros != null
                          ? l.goalOwnMacros
                          : _manual && _known == null
                          ? l.goalSplit
                          : _body.lifts
                          ? l.goalLifterProtein
                          : l.goalTapMacro,
                      onEdit: _edit,
                    ),
                    if (_manual) ..._ownNumber() else ..._questions(),
                    ..._trainingDaySwitch(g, example: example),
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
                                            GoalWarning.leanLoss => l.warnLean,
                                          },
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
              !(e == _age && _tooYoung) &&
              (_asked || !e.focus.hasFocus)
        ? context.l.typeBetween(fmt(e.shownMin), fmt(e.shownMax))
        : null,
    onChanged: () => setState(_fitChange),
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
      if (context.units == Units.us)
        FeetRow(
          _height,
          name: l.height,
          icon: AppIcons.height,
          next: _weight,
          problem: _height.missing && _asked
              ? l.typeYours
              : _height.own == null &&
                    !_height.missing &&
                    (_asked || !_height.focus.hasFocus)
              ? l.typeBetween('3 ft 4 in', '8 ft 2 in')
              : null,
          onChanged: () => setState(_fitChange),
        )
      else
        _number(
          _height,
          l.height,
          noFeet
              ? Measure.length.metric
              : l.unitHeight('${inches ~/ 12}', '${inches % 12}'),
          icon: AppIcons.height,
          next: _weight,
        ),
      const SizedBox(height: Gap.x9),
      _number(
        _weight,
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
        value: _sex,
        onChanged: (s) => setState(() => _sex = s),
      ),
      const SizedBox(height: Gap.x26),
      RowTile(
        icon: AppIcons.bodyFat,
        title: l.bodyFat,
        note: bodyFatText(l, _fat.from, _body.bodyFat),
        onTap: _known == null ? _askNumbers : _askBodyFat,
      ),
      SectionTitle(l.activity),
      ActivityPicker(
        _activity,
        onChanged: (a) => setState(() => _activity = a),
      ),
      Grow(
        child: _learnedKcal.round() == 0
            ? const SizedBox(width: double.infinity)
            : Padding(
                padding: const EdgeInsets.only(top: Gap.x13),
                child: SignedLine(
                  AppIcons.goal,
                  l.learnedKcal(
                    '${_learnedKcal < 0 ? '\u2212' : '+'}'
                    '${fmt((_learnedKcal.abs() / 10).round() * 10)}',
                  ),
                  small: true,
                ),
              ),
      ),
      SectionTitle(l.weightTraining),
      _number(_days, l.trainingDaysName, l.unitAWeek, icon: AppIcons.protein),
      Grow(
        child: !_body.lifts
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
                      value: _trained,
                      onChanged: (a) => setState(() {
                        _trained = a;
                        _fitChange();
                      }),
                    ),
                  ],
                ),
              ),
      ),
      SectionTitle(l.pace),
      AimPicker(
        _body,
        _aim,
        _change,
        onChanged: (a, c) => setState(() {
          _aim = a;
          _change = c;
        }),
      ),
    ];
  }

  /// Body fat is worked out from the numbers above it.
  void _askNumbers() {
    setState(() => _asked = true);
    Feel.stop();
    _needed.firstWhere((e) => e.own == null).focus.requestFocus();
  }

  Future<void> _askBodyFat() async {
    FocusManager.instance.primaryFocus?.unfocus();
    final body = _body;
    final answer = await showBodyFat(
      context,
      now: _fat,
      sex: _sex,
      heightCm: body.heightCm,
      estimate: estimateBodyFat(
        sex: _sex,
        weightKg: body.weightKg,
        heightCm: body.heightCm,
        age: body.age,
      ),
    );
    if (answer == null || !mounted) return;
    setState(() {
      _fat = answer;
      _measured =
          answer.from == BodyFatFrom.tape || answer.from == BodyFatFrom.own;
      _fitChange();
    });
  }

  Future<void> _edit() {
    final body = _known;
    return showMacroEditor(
      context,
      goal: _goal,
      suggested: _suggested,
      weightKg: body?.weightKg,
      leanKg: body?.leanKg,
      onChanged: (g) =>
          setState(() => _macros = g == null ? null : (g.protein, g.fat)),
    );
  }

  List<Widget> _trainingDaySwitch(Goal g, {required bool example}) {
    final split = example || _tooYoung ? null : _split(g);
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
                      value: _moreCarbs,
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
    setState(() => _moreCarbs = !_moreCarbs);
  }
}
