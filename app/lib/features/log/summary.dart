import 'dart:typed_data';

import 'package:ai_core/ai_core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:food_core/food_core.dart';

import '../../core/ai_log.dart';
import '../../core/db/database.dart';
import '../../core/diary.dart';
import '../../core/language.dart';
import '../../core/state.dart';
import '../../core/text.dart';
import '../../l10n/app_localizations.dart';

/// Confirmed numbers in plain text. This is all the summary model receives.
String summaryFacts(
  Meal meal, {
  required Nutrients dayTotal,
  required bool hideNumbers,
  GoalRow? goal,
}) {
  final n = meal.total;
  return [
    'Meal: ${meal.row.slot}',
    'Foods: ${[for (final e in meal.entries) hideNumbers ? e.foodName : '${e.foodName} (${fmt(e.grams)} g)'].join('; ')}',
    if (hideNumbers)
      'Do not mention any numbers, calories or goals.'
    else ...[
      'This meal: ${_line(n)}',
      // The comparison is worked out here. Models get it wrong.
      if (goal != null)
        'The day so far: ${fmt(dayTotal.kcal)} kcal. '
            '${_compare(dayTotal.kcal.round(), goal.kcal.round())}'
      else
        'The day so far: ${fmt(dayTotal.kcal)} kcal.',
    ],
  ].join('\n');
}

String _compare(int day, int goal) => day == goal
    ? 'That is the daily goal of $goal kcal.'
    : 'That is ${(day - goal).abs()} kcal ${day < goal ? 'below' : 'above'} '
          'the daily goal of $goal kcal.';

String _line(Nutrients n) => [
  '${fmt(n.kcal)} kcal',
  'protein ${fmtGrams(n.protein)} g',
  'carbohydrate ${fmtGrams(n.carbs)} g',
  'fat ${fmtGrams(n.fat)} g',
  if (n.fiber != null) 'fibre ${fmtGrams(n.fiber!)} g',
].join(', ');

/// The offline version, and the fallback when a model changes a number.
String templateSummary(
  AppLocalizations l,
  Meal meal, {
  required bool hideNumbers,
}) {
  final foods = [for (final e in meal.entries) l.entry(e)], n = meal.total;
  // Some names hold commas themselves: "Rice, white, cooked".
  final names = foods.join(foods.any((f) => f.contains(',')) ? '; ' : ', ');
  return hideNumbers
      ? l.summaryPlain(names)
      : l.summaryTemplate(
          names,
          fmt(n.kcal),
          fmtGrams(n.protein),
          fmtGrams(n.carbs),
          fmtGrams(n.fat),
        );
}

/// Trying again cannot help before the key, the credit or the model is right.
bool needsAiSettings(Object error) => switch (AiException.from(error).kind) {
  AiErrorKind.auth || AiErrorKind.payment || AiErrorKind.modelNotFound => true,
  _ => false,
};

class MealSummary {
  const MealSummary(this.text, {required this.byAi, this.error});

  final String text;
  final bool byAi;

  /// Why the AI summary is missing, when one was asked for.
  final Object? error;
}

class Summaries {
  Summaries(this._ref);

  final Ref _ref;

  Future<MealSummary> write(AppLocalizations l, Meal meal) async {
    final settings = _ref.read(settingsProvider);
    final hide = settings.hideNumbers;
    final plain = templateSummary(l, meal, hideNumbers: hide);
    final ai = await _ref.read(jobAiProvider(AiJob.summary).future);
    if (ai == null || !settings.aiSummaries) {
      return MealSummary(plain, byAi: false);
    }
    final diary = _ref.read(diaryProvider);
    final day = meal.row.loggedAt;
    final facts = summaryFacts(
      meal,
      dayTotal: sumNutrients((await diary.day(day)).map((m) => m.total)),
      goal: await diary.watchGoal(day).first,
      hideNumbers: hide,
    );
    final language =
        SarvamProvider.summaryLanguages[_ref.read(summaryLanguageProvider)] ??
        'English';
    try {
      final (r, _) = await _ref
          .read(aiLogProvider)
          .run(
            ai.provider.id,
            'summary',
            () => ai.provider.summarise(facts, language),
          );
      if (r.value.length > 900 ||
          !summaryKeepsNumbers(r.value, facts) ||
          !summaryIsInLanguage(r.value, language)) {
        return MealSummary(
          plain,
          byAi: false,
          error: const AiException(AiErrorKind.badResponse),
        );
      }
      await diary.setSummary(meal.row, r.value);
      return MealSummary(r.value, byAi: true);
    } on AiException catch (e) {
      return MealSummary(plain, byAi: false, error: e);
    }
  }

  /// The language the voice reads in. The app's own words are in the language of
  /// the app, which no voice may cover.
  String? voiceLanguage({required bool byAi}) => byAi
      ? _ref.read(summaryLanguageProvider)
      : _ref.read(appLanguageProvider).summaries;

  /// Audio for [text], or null when the provider cannot speak.
  Future<Uint8List?> speak(String text, {required bool byAi}) async {
    final ai = await _ref.read(jobAiProvider(AiJob.voice).future);
    final speaker = ai?.provider.speaker;
    final language = voiceLanguage(byAi: byAi);
    if (ai == null || speaker == null || language == null) return null;
    final (r, _) = await _ref
        .read(aiLogProvider)
        .run(
          ai.provider.id,
          'voice',
          () => speaker.speak(text, language),
          cost: voiceCost(
            ai.setup.vendor,
            ai.setup.models[AiJob.voice]!,
            text.length,
          ),
        );
    return r.value;
  }
}

final summariesProvider = Provider<Summaries>(Summaries.new);
