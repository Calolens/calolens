import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:food_core/food_core.dart';

import '../../core/state.dart';
import '../food/custom_food_screen.dart' show ownFoodsChangedProvider;

/// Every food of the sources that are on, and the hidden ones.
final allFoodsProvider =
    FutureProvider.autoDispose<({List<Food> foods, List<Food> hidden})>((
      ref,
    ) async {
      ref.watch(ownFoodsChangedProvider);
      final all = await ref.watch(foodsProvider).everything();
      return (
        foods: all.foods,
        // An own food that was deleted is not only hidden.
        hidden: [
          for (final f in all.hidden)
            if (!isOwnFood(f)) f,
        ],
      );
    });

/// How many foods each source has.
final foodCountsProvider = FutureProvider.autoDispose<Map<FoodSource, int>>((
  ref,
) {
  ref.watch(ownFoodsChangedProvider);
  return ref.watch(foodsProvider).counts();
});

/// Whether the user made this food, and it has no original to go back to.
bool isOwnFood(Food f) => f.id.startsWith('user:');
