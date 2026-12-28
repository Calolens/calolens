import 'package:flutter/foundation.dart';
import 'package:food_core/food_core.dart';
import 'package:training_core/training_core.dart';

import '../../core/training.dart';
import '../../l10n/app_localizations.dart';
import '../../widgets/number_row.dart';
import '../goals/goal_form.dart';
import '../workout/workout_text.dart';
import 'stage.dart';

/// A plan to choose: one that comes with the app, or the user's own.
class PlanCard {
  const PlanCard({this.starter, this.own});

  final StarterPlan? starter;
  final Plan? own;

  String name(AppLocalizations l) =>
      starter == null ? own!.row.name : l.starter(starter!).$1;
}

/// Everything that is answered in the onboarding, and which pages follow from
/// it. The settings are not here: they change at once.
class Answers extends ChangeNotifier {
  Answers(this.form, this._training) {
    form.addListener(notifyListeners);
  }

  final GoalForm form;
  final TrainingRepository _training;

  /// The age as it is shown. The goal is only for adults, but the question is
  /// for everyone.
  final years = NumberEntry(example: 30, min: 10, max: 110);

  /// The foods on the first plate, in the order they came.
  final plate = <Food>[];

  /// The plan that is followed, and the one in front on the page.
  Plan? followed;
  PlanCard? front;
  bool ready = false;

  Future<void> load() async {
    await form.load();
    final plans = await _training.watchPlans().first;
    if (_gone) return;
    followed = plans.where((p) => p.row.active).firstOrNull;
    years.text.text = form.age.text.text;
    ready = true;
    notifyListeners();
  }

  void change(void Function() f) {
    f();
    notifyListeners();
  }

  /// The age goes on to the goal, which takes it from 18.
  void aged() {
    form.age.text.text = years.text.text;
    form.set(() {});
  }

  bool get young => (years.own ?? 18) < 18;

  /// What the page asks for has an answer.
  bool answered(Act act) => switch (act) {
    Act.age => years.own != null,
    Act.height => form.height.own != null,
    Act.weight => form.weight.own != null,
    Act.aim => form.manual ? form.kcal.own != null : form.known != null,
    _ => true,
  };

  bool get hasGoalToShow => !young && answered(Act.aim);

  /// The pages that apply, in their order.
  List<Act> get pages => [
    Act.hello,
    Act.plate,
    Act.kitchen,
    Act.age,
    Act.height,
    Act.weight,
    if (!young && !form.manual && form.known != null) Act.fat,
    if (!young) Act.move,
    Act.training,
    if (form.trainingDays > 0) Act.plan,
    if (!young) Act.aim,
    if (hasGoalToShow) Act.goal,
    Act.app,
    Act.ai,
    Act.ready,
  ];

  Nutrients get onPlate => plate.isEmpty
      ? Nutrients.zero
      : plate
            .map((f) => f.per100g.forGrams(f.defaultPortion.grams))
            .reduce((a, b) => a + b);

  /// The plans that come with the app, the one that fits the days first.
  List<StarterPlan> get plans {
    final days = form.trainingDays;
    int off(StarterPlan p) => (p.weekdays.length - days).abs();
    return [...StarterPlan.values]..sort((a, b) {
      final by = off(a).compareTo(off(b));
      return by != 0 ? by : a.index.compareTo(b.index);
    });
  }

  bool _gone = false;

  @override
  void dispose() {
    _gone = true;
    form
      ..removeListener(notifyListeners)
      ..dispose();
    years.dispose();
    super.dispose();
  }
}
