import 'package:ai_core/ai_core.dart';
import 'package:food_core/food_core.dart';

import '../../l10n/app_localizations.dart';

/// The numbers a provider copied, with the same checks as those the phone
/// reads itself.
LabelReading readingOf(PrintedLabel p) {
  final weight = p.servingGrams;
  final unknown = p.perServing && weight == null;
  return LabelReading.copied(
    {
      LabelField.kcal: p.kcal,
      LabelField.protein: p.protein,
      LabelField.carbs: p.carbs,
      LabelField.sugar: p.sugar,
      LabelField.fat: p.fat,
      LabelField.satFat: p.satFat,
      LabelField.fiber: p.fiber,
      LabelField.sodium: p.sodiumMg,
    },
    grams: p.perServing ? weight ?? 100 : 100,
    servingGrams: weight,
    liquid: p.liquid,
    perServing: unknown,
    unsure: unknown,
  );
}

extension LabelText on AppLocalizations {
  String labelField(LabelField f) => switch (f) {
    LabelField.kcal => energy,
    LabelField.protein => protein,
    LabelField.carbs => carbs,
    LabelField.sugar => sugar,
    LabelField.fat => fatName,
    LabelField.satFat => satFat,
    LabelField.fiber => fiber,
    LabelField.sodium => sodium,
  };
}
