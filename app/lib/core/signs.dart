import 'package:flutter/widgets.dart';
import 'package:food_core/food_core.dart';

import 'icons.dart';
import 'state.dart';

/// The logo of an AI provider, or a server for an own address.
IconData vendorSign(AiVendor v) => switch (v) {
  AiVendor.sarvam => AppIcons.sarvam,
  AiVendor.google => AppIcons.google,
  AiVendor.openai => AppIcons.openai,
  AiVendor.anthropic => AppIcons.anthropic,
  AiVendor.custom => AppIcons.server,
};

/// The same for a saved meal, which keeps only the name of who has seen it.
IconData receiverSign(String name) => vendorSign(
  AiVendor.values.firstWhere(
    (v) => v.label == name,
    orElse: () => AiVendor.custom,
  ),
);

/// A sign for a food that has only its English name. One with another name gets
/// the fork and knife.
IconData foodSign(String name) => kindSign(FoodKind.of(name));

IconData kindSign(FoodKind kind) => switch (kind) {
  FoodKind.flatbread => AppIcons.flatbread,
  FoodKind.bread => AppIcons.bread,
  FoodKind.grain => AppIcons.grain,
  FoodKind.curry => AppIcons.curry,
  FoodKind.meat => AppIcons.meat,
  FoodKind.fish => AppIcons.fish,
  FoodKind.egg => AppIcons.egg,
  FoodKind.dairy => AppIcons.milk,
  FoodKind.vegetable => AppIcons.vegetable,
  FoodKind.fruit => AppIcons.fruit,
  FoodKind.nut => AppIcons.nut,
  FoodKind.sweet => AppIcons.sweet,
  FoodKind.snack => AppIcons.samosa,
  FoodKind.fastFood => AppIcons.burger,
  FoodKind.hotDrink => AppIcons.snack,
  FoodKind.drink => AppIcons.drink,
  FoodKind.fat => AppIcons.fat,
  FoodKind.other => AppIcons.food,
};
