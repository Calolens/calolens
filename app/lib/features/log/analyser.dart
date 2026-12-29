import 'package:ai_core/ai_core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:food_core/food_core.dart';
import 'package:uuid/uuid.dart';

import '../../core/ai_log.dart';
import '../../core/diary.dart';
import '../../core/foods.dart';
import '../../core/state.dart';
import 'draft.dart';

/// Preselect without asking at or above this probability. A starting value
/// from the design, to be tuned with weighed test meals.
const trustThreshold = 0.8;

/// Turns a photo, speech or text into a draft meal.
///
/// The AI names foods and answers fixed questions. Matching and all nutrition
/// maths happen on the phone.
class MealAnalyser {
  MealAnalyser(this._foods, this._log, {this.cuisines = const {}});

  final FoodRepository _foods;
  final AiLog _log;
  final Set<String> cuisines;

  /// Works without any provider, using fixed rules only.
  Future<MealDraft> offlineText(
    String text,
    DateTime day,
    MealSlot slot,
  ) async {
    final found = [
      for (final p in parseMealText(text))
        await _match(
          MealItem(
            name: p.name,
            portionValue: p.quantity,
            portionUnit: p.unit?.id,
          ),
          Origin.text,
        ),
    ];
    return _draft(day, slot, [
      for (final f in found) f.byRules(),
    ], heardText: text);
  }

  /// [ai] names the foods and [judge] answers the questions about them. Without
  /// a judge, fixed rules pick and the user is asked.
  Future<MealDraft> aiText(
    ActiveAi ai,
    ActiveAi? judge,
    String text,
    DateTime day,
    MealSlot slot, {
    bool spoken = false,
  }) async {
    final (r, runId) = await _log.run(
      ai.provider.id,
      'text',
      () => ai.provider.fromText(text, _context(slot, null)),
    );
    return _finish(
      ai,
      judge,
      r.value,
      runId,
      day,
      slot,
      spoken ? Origin.voice : Origin.text,
      heardText: text,
    );
  }

  Future<MealDraft> aiPhoto(
    ActiveAi ai,
    ActiveAi? judge,
    ImageInput photo,
    DateTime day,
    MealSlot slot, {
    String? note,
  }) async {
    final (r, runId) = await _log.run(
      ai.provider.id,
      'photo',
      () => ai.provider.fromPhoto(photo, _context(slot, note)),
    );
    return _finish(
      ai,
      judge,
      r.value,
      runId,
      day,
      slot,
      Origin.photo,
      photo: photo,
      note: note,
    );
  }

  AnalysisContext _context(MealSlot slot, String? note) => AnalysisContext(
    mealSlot: slot.name,
    note: note,
    cuisines: [for (final c in cuisines) c.replaceAll('_', ' ')],
  );

  Future<MealDraft> _finish(
    ActiveAi ai,
    ActiveAi? judge,
    MealItems found,
    String runId,
    DateTime day,
    MealSlot slot,
    Origin origin, {
    ImageInput? photo,
    String? heardText,
    String? note,
  }) async {
    final items = [for (final i in found.items) await _match(i, origin)];
    final questions = [
      for (final (i, m) in items.indexed) ...m.questions(i),
      if (photo != null && items.isNotEmpty)
        const YesNoQuestion(
          'hidden',
          'Is a meaningful part of the food hidden under other food or out '
              'of the photo?',
        ),
    ];
    var answers = const <String, Decision>{}, failed = false;
    if (questions.isNotEmpty && judge != null) {
      try {
        final (r, _) = await _log.run(
          judge.provider.id,
          'decide',
          () => judge.provider.decide(
            _state(items, heardText, note),
            questions,
            image: photo,
          ),
        );
        answers = {for (final d in r.value) d.questionId: d};
      } on AiException {
        // The items are still useful. Fixed rules pick, and the user checks.
        failed = true;
      }
    }
    final hidden = answers['hidden'];
    return _draft(
      day,
      slot,
      [
        for (final (i, m) in items.indexed)
          m.byDecisions(
            i,
            answers,
            hidden: hidden != null && hidden.probabilities['yes']! >= 0.5,
          ),
      ],
      heardText: heardText,
      note: note,
      photo: photo,
      aiRunId: runId,
      sentTo: {ai.name, if (questions.isNotEmpty) ?judge?.name},
      decisionsFailed: failed,
    );
  }

  static String _state(List<Matched> items, String? text, String? note) => [
    if (text != null) 'The user said: """$text"""',
    if (note != null) 'Note from the user: """$note"""',
    'Foods found in the meal:',
    for (final (i, m) in items.indexed)
      '${i + 1}. ${[m.item.name, if (m.item.localName != null) '(${m.item.localName})', if (m.item.components.isNotEmpty) 'with ${m.item.components.join(', ')}', if (m.item.cookingMethod != null) 'cooked: ${m.item.cookingMethod}', if (m.item.estimatedGrams != null) 'about ${m.item.estimatedGrams!.round()} g'].join(' ')}',
  ].join('\n');

  Future<Matched> _match(MealItem item, Origin origin) async {
    var best = await _foods.search(item.name, cuisines: cuisines, limit: 6);
    if (item.localName != null && !(best.firstOrNull?.exact ?? false)) {
      final local = await _foods.search(
        item.localName!,
        cuisines: cuisines,
        limit: 6,
      );
      final byId = <String, FoodMatch>{};
      for (final m in [...best, ...local]) {
        final old = byId[m.food.id];
        if (old == null || m.score > old.score) byId[m.food.id] = m;
      }
      best = (byId.values.toList()..sort((a, b) => b.score.compareTo(a.score)))
          .take(6)
          .toList();
    }
    // One or two letters match too much as the start of a name.
    if (item.name.trim().length < 3) {
      best = [
        for (final m in best)
          if (m.exact) m,
      ];
    }
    // Two foods with one name cannot be told apart in a question. The first is
    // the better match, and search still lists both.
    final names = <String>{};
    return Matched(item, origin, [
      for (final m in best)
        if (names.add(m.food.name.toLowerCase())) m,
    ]);
  }

  static MealDraft _draft(
    DateTime day,
    MealSlot slot,
    List<DraftItem> items, {
    String? heardText,
    String? note,
    ImageInput? photo,
    String? aiRunId,
    Set<String> sentTo = const {},
    bool decisionsFailed = false,
  }) {
    final e = MealDraft.empty(day, slot);
    return MealDraft(
      id: e.id,
      loggedAt: e.loggedAt,
      slot: slot,
      // Least certain first.
      items: [
        ...items.where((i) => i.food == null),
        ...items.where((i) => i.food != null && i.doubts.isNotEmpty),
        ...items.where((i) => i.food != null && i.doubts.isEmpty),
      ],
      order: [for (final i in items) i.key],
      heardText: heardText,
      note: note,
      photo: photo?.jpeg,
      aiRunId: aiRunId,
      sentTo: sentTo,
      decisionsFailed: decisionsFailed,
    );
  }
}

/// The answer when the user said nothing about oil.
const _unsaid = 'unsaid';

/// A named item with its database candidates.
class Matched {
  Matched(this.item, this.origin, this.matches);

  final MealItem item;
  final Origin origin;
  final List<FoodMatch> matches;

  List<Food> get options => [for (final m in matches) m.food];

  /// The amount as it was said, with ounces and kilos turned into grams.
  late final (double, PortionUnit)? _said = PortionUnit.read(
    item.portionValue ?? 0,
    item.portionUnit,
  );
  PortionUnit? get _unit => _said?.$2;
  double? get _value =>
      item.portionValue == null ? null : _said?.$1 ?? item.portionValue;
  bool get _userGaveAmount =>
      origin != Origin.photo && item.portionValue != null;

  /// The household measure asked about, taken from the likeliest food.
  PortionUnit get _askUnit {
    final servings = matches.firstOrNull?.food.servings ?? const [];
    if (_unit != null && servings.any((s) => s.unit == _unit)) return _unit!;
    if (servings.isNotEmpty) return servings.first.unit;
    return _unit ?? PortionUnit.serving;
  }

  bool get _asksAmount =>
      origin == Origin.photo &&
      !_askUnit.isWeight &&
      (_value ?? 0) <= portionSteps.last;

  bool get _asksFat => matches.any((m) => m.food.cookedInFat);

  List<Question> questions(int i) => [
    if (matches.isNotEmpty)
      ChoiceQuestion(
        'food_$i',
        'Which database food is item ${i + 1}, "${item.name}"?',
        {
          for (final (n, f) in options.indexed)
            'c$n':
                f.name +
                (f.aliases.isEmpty ? '' : ' (${f.aliases.take(3).join(', ')})'),
          'none': 'None of these foods',
        },
      ),
    if (_asksAmount)
      ScoreQuestion(
        'amount_$i',
        'How much of item ${i + 1}, "${item.name}", is in the photo?',
        [for (final s in portionSteps) '${formatQuantity(s)} ${_askUnit.id}'],
      ),
    if (_asksFat && origin == Origin.photo)
      ScoreQuestion(
        'fat_$i',
        'How much oil, ghee or butter does item ${i + 1}, "${item.name}", '
            'probably contain?',
        const [
          'None',
          'A little, less than usual for this dish',
          'The usual amount for this dish',
          'A lot, more than usual',
        ],
      ),
    // People rarely mention the oil. Asked for a guess, a model says "none" for
    // dishes that always have some, so it only reports what was said.
    if (_asksFat && origin != Origin.photo)
      ChoiceQuestion(
        'fat_$i',
        'What did the user say about oil, ghee or butter in item ${i + 1}, '
            '"${item.name}"? Words about another item do not count.',
        const {
          _unsaid: 'Nothing was said about it',
          'none': 'Without any, or dry',
          'little': 'Only a little, or less than usual',
          'lots': 'A lot, or extra',
        },
      ),
  ];

  DraftItem byRules() => byDecisions(0, const {});

  DraftItem byDecisions(
    int i,
    Map<String, Decision> answers, {
    bool hidden = false,
  }) {
    final doubts = <Doubt>{if (hidden) Doubt.hidden};

    // Food
    FoodMatch? chosen;
    double? confidence;
    final d = answers['food_$i'];
    if (d != null) {
      confidence = d.topProbability;
      if (d.top != 'none') chosen = matches[int.parse(d.top.substring(1))];
      final sure =
          confidence >= trustThreshold &&
          (d.calibrated || (chosen?.exact ?? false));
      if (!sure) {
        // The user's own word for a food beats an unsure model. There is
        // nothing to ask when the model agrees and no other food has the name.
        final exact = matches.where((m) => m.exact).toList();
        final settled =
            origin != Origin.photo &&
            exact.length == 1 &&
            exact.single == chosen;
        if (!settled) doubts.add(Doubt.food);
        final best = matches.firstOrNull;
        if (best != null && best.exact) chosen = best;
      }
    } else {
      final top = matches.firstOrNull;
      if (top != null && top.score >= 0.5) chosen = top;
      if (!(chosen?.exact ?? false)) doubts.add(Doubt.food);
    }
    final food = chosen?.food;
    final servings = food?.servings ?? const <Serving>[];

    // Amount
    var (portion, clear) = _namedPortion(food);
    final a = answers['amount_$i'];
    if (a != null) {
      portion = Portion.resolve(
        portionSteps[int.parse(a.top)],
        _askUnit,
        servings,
        guess: _unitGuess(_askUnit),
      );
      if (!a.calibrated || a.topProbability < trustThreshold) {
        doubts.add(Doubt.amount);
      }
    } else if (origin == Origin.photo || item.portionValue == null || !clear) {
      doubts.add(Doubt.amount);
    }
    if (!portion.measured) doubts.add(Doubt.amount);
    if (!_userGaveAmount && portion.disagreesWith(item.estimatedGrams)) {
      doubts.add(Doubt.amount);
    }

    // Oil and ghee
    FatLevel? fat;
    if (food?.cookedInFat ?? false) {
      final f = answers['fat_$i'];
      final sure = f != null && f.topProbability >= trustThreshold;
      if (origin == Origin.photo) {
        fat = f == null ? FatLevel.normal : FatLevel.values[int.parse(f.top)];
        if (!sure || !f.calibrated) doubts.add(Doubt.fat);
      } else {
        // The usual amount, unless the user clearly said something else.
        fat = !sure || f.top == _unsaid
            ? FatLevel.normal
            : FatLevel.values.byName(f.top);
      }
    }

    return DraftItem(
      key: const Uuid().v4(),
      heard: item.name,
      food: food,
      options: options,
      portion: portion,
      fat: fat,
      origin: origin,
      basis: origin == Origin.photo
          ? PortionBasis.photo
          : PortionBasis.typedOrSpoken,
      doubts: doubts,
      confidence: confidence,
      aiFoodId: food?.id,
      aiGrams: portion.grams,
    );
  }

  /// The naming model's weight for one [unit]. A bowl of spice powder weighs
  /// far less than a usual bowl.
  double? _unitGuess(PortionUnit unit) {
    final value = _value, grams = item.estimatedGrams;
    if (value == null || value <= 0 || grams == null || unit != _unit) {
      return null;
    }
    return grams / value;
  }

  /// The amount the user or the naming model gave, or one usual serving. False
  /// when it is not clear what was counted, so the user has to look at it.
  (Portion, bool) _namedPortion(Food? food) {
    final servings = food?.servings ?? const <Serving>[];
    if (item.portionValue != null) {
      final value = _value!;
      final unit =
          _unit ??
          (servings.isEmpty ? PortionUnit.serving : servings.first.unit);
      final p = Portion.resolve(value, unit, servings, guess: _unitGuess(unit));
      if (_said == null && _userGaveAmount) {
        final (other, clear) = _counted(food, p, value);
        if (other.isPlausible) return (other, clear);
      } else if (p.isPlausible) {
        return (p, true);
      }
    }
    return (_usualPortion(food, servings), false);
  }

  /// "10 almonds" or "a packet of biscuits": the food's first measure [p] fits
  /// only when the weights agree, because ten almonds are not ten servings.
  (Portion, bool) _counted(Food? food, Portion p, double value) {
    final servings = food?.servings ?? const <Serving>[];
    final grams = item.estimatedGrams, named = item.portionUnit != null;
    if (grams != null && grams > 0) {
      if (p.measured && !p.disagreesWith(grams)) return (p, true);
      return (
        named
            ? Portion.resolve(grams.roundToDouble(), PortionUnit.gram, servings)
            : Portion.resolve(
                value,
                PortionUnit.piece,
                const [],
                guess: grams / value,
              ),
        false,
      );
    }
    if (named) return (p, false);
    if (p.measured && p.unit != PortionUnit.serving) return (p, true);
    final kind = food?.kind;
    if (kind == FoodKind.drink || kind == FoodKind.hotDrink) return (p, true);
    if (kind == FoodKind.nut) {
      return (
        Portion.resolve(value, PortionUnit.piece, servings, guess: _nutGrams),
        false,
      );
    }
    return (value <= 3 ? p : _usualPortion(food, servings), value == 1);
  }

  /// About one almond or cashew.
  static const _nutGrams = 1.3;

  Portion _usualPortion(Food? food, List<Serving> servings) {
    if (origin == Origin.photo && item.estimatedGrams != null) {
      return Portion.resolve(
        item.estimatedGrams!.roundToDouble(),
        PortionUnit.gram,
        servings,
      );
    }
    return food?.defaultPortion ??
        Portion.resolve(1, PortionUnit.serving, servings);
  }
}

/// 0.5 as "1/2" and 1.5 as "1 1/2".
String formatQuantity(double q) {
  final whole = q.floor(), rest = q - whole;
  final part = switch (rest) {
    0.25 => '¼',
    0.5 => '½',
    0.75 => '¾',
    _ => null,
  };
  if (rest == 0) return '$whole';
  if (part != null) return whole == 0 ? part : '$whole$part';
  return q.toStringAsFixed(q < 10 ? 1 : 0);
}

final analyserProvider = Provider<MealAnalyser>(
  (ref) => MealAnalyser(
    ref.watch(foodsProvider),
    ref.watch(aiLogProvider),
    cuisines: ref.watch(settingsProvider.select((s) => s.cuisines)),
  ),
);
