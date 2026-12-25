import 'package:meta/meta.dart';

import 'nutrients.dart';
import 'portion.dart';

/// Where a food's nutrient values come from.
enum FoodSource {
  usda,
  recipe,
  off,
  user,
  aiEstimate;

  static FoodSource parse(String s) =>
      values.firstWhere((v) => v.name == s, orElse: () => user);
}

@immutable
class Food {
  const Food({
    required this.id,
    required this.source,
    required this.name,
    required this.per100g,
    this.brand,
    this.cuisine,
    this.servings = const [],
    this.aliases = const [],
    this.addedFat100g,
  });

  /// Globally unique, prefixed by source, for example `recipe:idli`.
  final String id;
  final FoodSource source;
  final String name;
  final String? brand;
  final String? cuisine;

  /// Name with the brand, for display.
  String get title => brand == null ? name : '$name ($brand)';
  final Nutrients per100g;
  final List<Serving> servings;
  final List<String> aliases;

  /// Grams of cooking fat already counted in 100 g, when the recipe is known.
  final double? addedFat100g;

  /// Whether the oil and ghee question always applies.
  bool get cookedInFat => (addedFat100g ?? 0) >= 1;

  Portion get defaultPortion => servings.isEmpty
      ? Portion.resolve(100, PortionUnit.gram, servings)
      : Portion.resolve(1, servings.first.unit, servings);
}
