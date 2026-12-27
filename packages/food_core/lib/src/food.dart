import 'package:meta/meta.dart';

import 'kind.dart';
import 'nutrients.dart';
import 'portion.dart';

/// Where a food's nutrient values come from.
enum FoodSource {
  usda,
  uk,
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
    this.ownKind,
    this.same,
    this.picture,
    this.similar = false,
    this.edited = false,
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

  /// What someone chose, or what the food database says. Null to go by the name.
  final FoodKind? ownKind;
  FoodKind get kind => ownKind ?? FoodKind.of(name);

  /// The same for one food in several sources.
  final String? same;

  /// The picture that the app has for it. With [similar] it shows something
  /// like it, not the food itself.
  final String? picture;
  final bool similar;

  /// Changed by the user. The original is still in the food database.
  final bool edited;

  /// Whether the oil and ghee question always applies.
  bool get cookedInFat => (addedFat100g ?? 0) >= 1;

  /// This food with what the user made of it. It keeps the other names, the oil
  /// and the pair, so that everything still finds it.
  Food editedAs(Food o) => Food(
    id: id,
    source: source,
    name: o.name,
    brand: o.brand,
    per100g: o.per100g,
    servings: o.servings,
    cuisine: cuisine,
    aliases: [...aliases, if (o.name != name) name],
    // There can't be more oil in it than fat.
    addedFat100g: switch (addedFat100g) {
      final double oil when oil > o.per100g.fat => o.per100g.fat,
      final oil => oil,
    },
    ownKind: o.ownKind ?? ownKind,
    same: same,
    picture: picture,
    similar: similar,
    edited: true,
  );

  Portion get defaultPortion => servings.isEmpty
      ? Portion.resolve(100, PortionUnit.gram, servings)
      : Portion.resolve(1, servings.first.unit, servings);
}
