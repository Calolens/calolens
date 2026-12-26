import 'package:food_core/food_core.dart';
import 'package:test/test.dart';

void main() {
  test('a food gets the kind of the dish, not of what it is made of', () {
    const kinds = {
      'Roti (chapati)': FoodKind.flatbread,
      'Masala dosa': FoodKind.flatbread,
      'Pav bhaji (bhaji only)': FoodKind.curry,
      'Chicken biryani': FoodKind.grain,
      'Steamed rice': FoodKind.grain,
      'Dal tadka': FoodKind.curry,
      'Butter chicken': FoodKind.meat,
      'Kerala fish curry': FoodKind.fish,
      'Egg curry': FoodKind.egg,
      'Cucumber raita': FoodKind.dairy,
      'Aloo gobi': FoodKind.vegetable,
      'Gulab jamun': FoodKind.sweet,
      'Samosa': FoodKind.snack,
      'Milk tea with sugar': FoodKind.hotDrink,
      'Sweet lassi': FoodKind.drink,
      'Peanut butter': FoodKind.nut,
      'Ice cream sandwich': FoodKind.sweet,
      'Fish, tuna, light, canned in oil': FoodKind.fish,
      'Oil, coconut': FoodKind.fat,
      'Bananas, raw': FoodKind.fruit,
      'Water convolvulus, raw': FoodKind.vegetable,
      'Hamburger, plain': FoodKind.fastFood,
      'Bread, white': FoodKind.bread,
    };
    expect({for (final n in kinds.keys) n: FoodKind.of(n)}, kinds);
  });

  test('a name that says nothing gets no kind', () {
    for (final n in ['', 'Amma special', 'ചോറ്', 'Spices, pepper, black']) {
      expect(FoodKind.of(n), FoodKind.other, reason: n);
    }
  });
}
