import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:food_core/food_core.dart';

import '../../core/db/database.dart';
import '../../core/diary.dart';
import '../../core/text.dart';
import '../../core/units.dart';
import '../../widgets/number_row.dart';
import 'body_fat_sheet.dart';
import 'goal_details.dart';

/// A goal that was saved, the weight that was saved with it, and what puts
/// back what was there before.
typedef SavedGoal = ({Goal goal, double? weight, Future<void> Function() undo});

/// The answers a daily goal is worked out from: age, height, weight, sex, body
/// fat, movement, training and aim. The goal page and the onboarding ask for
/// them in their own way, and get the same goal.
class GoalForm extends ChangeNotifier {
  GoalForm(this._db, this._diary);

  final AppDatabase _db;
  final DiaryRepository _diary;

  /// How the height and the weight are shown and typed.
  set units(Units u) => height.units = weight.units = u;

  final age = NumberEntry(example: 30, min: 18, max: 110);
  final height = NumberEntry(
    example: 165,
    min: 100,
    max: 250,
    measure: Measure.length,
  );
  final weight = NumberEntry(
    example: 65,
    min: leastKg,
    max: mostKg,
    step: 0.5,
    measure: Measure.weight,
    usStep: 1,
  );
  final kcal = NumberEntry(
    example: 2000,
    min: absoluteFloorKcal,
    max: 8000,
    step: 50,
  );
  final days = NumberEntry(example: 0, min: 0, max: 7, initial: 0);
  BodySex sex = BodySex.unspecified;
  ActivityLevel activity = ActivityLevel.light;
  TrainingAge trained = TrainingAge.beginner;

  /// What the check-ins found, and the activity it was found with.
  Object? learned, learnedFor;
  Aim aim = Aim.keep;
  double change = 0;
  BodyFatAnswer fat = (from: BodyFatFrom.estimate, share: null, tape: null);

  /// Protein and fat in grams that the user set. Carbs take the rest.
  (double, double)? macros;
  bool moreCarbs = false;
  bool manual = false, ready = false, hasGoal = false;

  /// The energy of the goal that counts now.
  double? storedKcal;

  /// The answers as they were stored, to know what the user changed.
  String stored = '', storedWeight = '';

  /// True after a new tape measurement or number for the body fat.
  bool measured = false;

  /// Fills in what is known. [typed] is what was on the page before.
  Future<void> load({String? typed}) async {
    final goal = await _diary.watchGoal(DateTime.now()).first;
    final weights = await _diary.watchWeights(DateTime(2000)).first;
    final row = await (_db.select(
      _db.settings,
    )..where((t) => t.key.equals(goalDetailsKey))).getSingleOrNull();
    final plan =
        await (_db.select(_db.routines)
              ..where((t) => t.active)
              ..limit(1))
            .getSingleOrNull();
    if (_gone) return;
    ready = true;
    hasGoal = goal != null;
    storedKcal = goal?.kcal;
    if (weights.isNotEmpty) {
      final kg = weights.last.weightKg;
      // A weight typed in pounds has more behind the point in kg.
      weight.set(weight.units == Units.metric ? (kg * 10).round() / 10 : kg);
    }
    if (row != null) read(row.value);
    manual = goal != null && (goal.method == 'manual' || row == null);
    if (manual) kcal.set(goal!.kcal);
    if (row == null && plan != null) {
      days.set(
        plan.weekdays.toRadixString(2).replaceAll('0', '').length.toDouble(),
      );
    }
    stored = jsonEncode(answers);
    storedWeight = weight.stored;
    if (typed != null) read(typed);
    notifyListeners();
  }

  /// Changes an answer. The speeds follow, because they depend on the others.
  void set(void Function() answer) {
    answer();
    fitChange();
    notifyListeners();
  }

  /// Whether an answer is another one than what was stored.
  bool get changed => ready && jsonEncode(answers) != stored;

  /// Everything on the page as it is now, with the numbers as typed, but in
  /// metric.
  Map<String, Object?> get answers => {
    'age': age.text.text,
    'height': height.stored,
    'weight': weight.stored,
    'kcal': kcal.text.text,
    'manual': manual,
    ...choices,
  };

  Map<String, Object?> get choices => {
    'sex': sex.name,
    'activity': activity.name,
    'trainingDays': trainingDays,
    'trainingAge': trained.name,
    'aim': aim.name,
    'change': change,
    'bodyFatFrom': fat.from.name,
    'bodyFat': fat.share,
    'waist': fat.tape?.waist,
    'neck': fat.tape?.neck,
    'hips': fat.tape?.hips,
    'protein': macros?.$1,
    'fat': macros?.$2,
    'moreCarbs': moreCarbs,
    'learned': learned,
    'learnedFor': learnedFor,
  };

  /// The speeds that versions before 0.8.0 stored, in kg a week.
  static const oldPaces = {
    'loseFaster': (Aim.lose, -0.20),
    'lose': (Aim.lose, -0.20),
    'loseSlowly': (Aim.lose, -0.10),
    'gainSlowly': (Aim.gain, 0.10),
    'gain': (Aim.gain, 0.10),
  };

  /// A restored backup can hold anything, so what cannot be read is left out.
  void read(String details) {
    double? number(Object? v) => switch (v) {
      final num n when n.isFinite => n.toDouble(),
      _ => null,
    };
    try {
      final d = jsonDecode(details) as Map<String, Object?>;
      for (final (e, key) in [
        (age, 'age'),
        (height, 'height'),
        (weight, 'weight'),
        (kcal, 'kcal'),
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
      if (d['manual'] case final bool v) manual = v;
      sex = BodySex.values.asNameMap()[d['sex']] ?? sex;
      activity = ActivityLevel.values.asNameMap()[d['activity']] ?? activity;
      trained = TrainingAge.values.asNameMap()[d['trainingAge']] ?? trained;
      if (number(d['trainingDays']) case final v? when v >= 0 && v <= 7) {
        days.set(v.roundToDouble());
      }
      if (oldPaces[d['pace']] case (final a, final c)) {
        aim = a;
        change = c;
      }
      aim = Aim.values.asNameMap()[d['aim']] ?? aim;
      change = number(d['change']) ?? change;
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
        fat = (
          from: from,
          share: from == BodyFatFrom.estimate ? null : share,
          tape: tape.waist == null ? null : tape,
        );
      }
      macros = switch ((number(d['protein']), number(d['fat']))) {
        (final p?, final f?) => (p, f),
        _ => null,
      };
      if (d['moreCarbs'] case final bool v) moreCarbs = v;
      learned = d['learned'];
      learnedFor = d['learnedFor'];
      fitChange();
    } on Object {
      // The user sets them again.
    }
  }

  int get trainingDays => (days.own ?? 0).round();

  /// The body, with examples for what is missing.
  BodyFacts get body => BodyFacts(
    sex: sex,
    weightKg: weight.value,
    heightCm: height.value,
    age: age.value.round(),
    activity: activity,
    knownBodyFat: fat.share,
    trainingDays: trainingDays,
    trainingAge: trained,
    learnedKcal: learnedKcal,
  );

  double get learnedKcal => GoalDetails.learnedIn({
    'activity': activity.name,
    'trainingDays': trainingDays,
    'learned': learned,
    'learnedFor': learnedFor,
  });

  /// The body, when the user gave the numbers.
  BodyFacts? get known =>
      [age, height, weight].every((e) => e.own != null) ? body : null;

  /// How far an aim can go depends on the other answers.
  void fitChange() {
    final all = body.changes(aim);
    if (all.contains(change)) return;
    all.sort((a, b) => (a - change).abs().compareTo((b - change).abs()));
    change = all.first;
  }

  List<NumberEntry> get needed => manual ? [kcal] : [age, height, weight];

  bool get tooYoung => !manual && _minor;

  bool get _minor => switch (age.typed) {
    final years? => years >= 10 && years < 18,
    null => false,
  };

  /// Takes the goal away, and returns the way back.
  Future<Future<void> Function()> removeGoal() async {
    final goals = await _db.select(_db.goals).get(), kcal = storedKcal;
    await _db.delete(_db.goals).go();
    hasGoal = false;
    storedKcal = null;
    notifyListeners();
    return () async {
      await _db.batch((b) => b.insertAllOnConflictUpdate(_db.goals, goals));
      if (_gone) return;
      hasGoal = true;
      storedKcal = kcal;
      notifyListeners();
    };
  }

  Goal get suggested => manual
      ? ownGoal(kcal.value, body: known)
      : suggestGoal(body, aim: aim, change: change);

  Goal get goal {
    final g = suggested;
    if (macros case (final p, final f) when p * 4 + f * 9 <= g.kcal) {
      return g.withProtein(0).withFat(f).withProtein(p);
    }
    return g;
  }

  /// Energy on training days and on the others, when that can be used.
  (double, double)? split(Goal g) {
    final n = trainingDays;
    if (n < 1 || n > 6) return null;
    final rest = g.forDay(trainingDays: n, training: false).kcal;
    return rest < floorFor(sex)
        ? null
        : (g.forDay(trainingDays: n, training: true).kcal, rest);
  }

  /// Saves the goal with everything it comes from, and returns the way back.
  Future<SavedGoal> save() async {
    final g = goal, now = DateTime.now(), today = dayKey(now);
    // Only a new measurement is one for today.
    final measures = measured && !manual;
    final undo = await _keep(today);
    final kg = _newWeight;
    await _db.transaction(() async {
      await _diary.saveGoal(
        g,
        method: manual ? 'manual' : 'mifflin',
        trainingDays: moreCarbs && split(g) != null ? trainingDays : null,
      );
      await _saveAnswers(now, weight: kg, measures: measures);
    });
    _settle();
    hasGoal = true;
    storedKcal = g.kcal;
    return (goal: g, weight: kg, undo: undo);
  }

  /// Keeps the answers for the next time, without a goal.
  Future<void> keepAnswers() async {
    if (!changed) return;
    final kg = _newWeight;
    await _db.transaction(
      () => _saveAnswers(DateTime.now(), weight: kg, measures: false),
    );
    _settle();
  }

  double? get _newWeight =>
      manual || weight.stored == storedWeight ? null : weight.own;

  void _settle() {
    stored = jsonEncode(answers);
    storedWeight = weight.stored;
    measured = false;
  }

  Future<void> _saveAnswers(
    DateTime now, {
    required double? weight,
    required bool measures,
  }) async {
    if (weight != null) await _diary.saveWeight(now, weight);
    if (measures) {
      await _diary.saveMeasures(
        now,
        waist: fat.tape?.waist,
        neck: fat.tape?.neck,
        hips: fat.tape?.hips,
        bodyFat: fat.share,
      );
    }
    await _db
        .into(_db.settings)
        .insertOnConflictUpdate(
          SettingRow(
            key: goalDetailsKey,
            value: jsonEncode({
              // Someone under 18 is not asked for a goal, also next time.
              'age': age.own ?? (_minor ? age.typed : null),
              'height': height.own,
              ...choices,
            }),
          ),
        );
  }

  /// Notes what is stored now, and returns what puts it back.
  Future<Future<void> Function()> _keep(String today) async {
    final db = _db;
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
    final weighed = _newWeight != null, taped = measured && !manual;
    return () => db.batch((b) {
      b
        ..deleteWhere(db.goals, (t) => t.startDay.equals(today))
        ..insertAll(db.goals, goals)
        ..deleteWhere(db.settings, (t) => t.key.equals(goalDetailsKey))
        ..insertAll(db.settings, settings);
      if (weighed) {
        b
          ..deleteWhere(db.bodyMetrics, (t) => t.day.equals(today))
          ..insertAll(db.bodyMetrics, weights);
      }
      if (taped) {
        b
          ..deleteWhere(db.bodyMeasures, (t) => t.day.equals(today))
          ..insertAll(db.bodyMeasures, measures);
      }
    });
  }

  bool _gone = false;

  @override
  void dispose() {
    _gone = true;
    for (final e in [age, height, weight, kcal, days]) {
      e.dispose();
    }
    super.dispose();
  }
}
