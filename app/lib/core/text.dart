import 'package:ai_core/ai_core.dart';
import 'package:food_core/food_core.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../features/log/analyser.dart';
import '../l10n/app_localizations.dart';
import 'db/database.dart';
import 'diary.dart';
import 'icons.dart';
import 'settings.dart';
import 'theme.dart';
import 'units.dart';

/// Keep in step with pubspec.yaml. A test checks it.
const appVersion = '1.0.1';

extension L10n on BuildContext {
  AppLocalizations get l => AppLocalizations.of(this);
}

final _whole = NumberFormat('#,##0');
final _tenth = NumberFormat('#,##0.#');

/// Whole numbers for energy. Finer digits would suggest false precision.
String fmt(double v) => _whole.format(v);

String fmtTenth(double v) => _tenth.format(v);

/// One decimal below 10, whole numbers above.
String fmtGrams(double v) => v < 10 ? _tenth.format(v) : _whole.format(v);

final _english = lookupAppLocalizations(const Locale('en'));

extension Labels on AppLocalizations {
  bool get _rightToLeft => localeName == 'ur' || localeName == 'ks';

  /// A number and its Latin unit. They keep their order in a line that runs
  /// from right to left. The texts in the language files do the same.
  String measure(String number, String unit) => _together('$number $unit');

  String _together(String s) => _rightToLeft ? '\u2066$s\u2069' : s;

  /// "1½". The half stays behind its number in every language.
  String quantity(double q) => _together(formatQuantity(q));

  /// "Dal, Rice, Naan".
  String list(Iterable<String> all) =>
      all.join(_rightToLeft ? '\u060c ' : ', ');

  /// "Google", "Google and Sarvam AI" or "Google, OpenAI and Sarvam AI".
  String names(Iterable<String> all) {
    final n = all.toList();
    return n.length < 2
        ? n.join()
        : andJoin(list(n.sublist(0, n.length - 1)), n.last);
  }

  /// The name of a food in the language of the app. Our own dishes have one in
  /// each language, all other foods only the name they came with.
  String food(Food f) => _named(f.id, f.title);

  /// The same for a food in the diary, which keeps the English name.
  String entry(MealEntryRow e) => _named(e.foodId, e.foodName);

  String _named(String id, String name) {
    if (!id.startsWith('recipe:')) return name;
    final dish = id.substring(7);
    // A dish that the user gave another name keeps that one.
    return _english.dishName(dish) == name ? dishName(dish) : name;
  }

  String slot(MealSlot s) => switch (s) {
    MealSlot.breakfast => slotBreakfast,
    MealSlot.lunch => slotLunch,
    MealSlot.snack => slotSnack,
    MealSlot.dinner => slotDinner,
  };

  String unit(PortionUnit u, double quantity, Units units) {
    final n = quantity <= 1 ? 1 : 2;
    return switch (u) {
      PortionUnit.gram || PortionUnit.ml => units.unit(Measure.of(u)),
      PortionUnit.piece => unitPiece(n),
      PortionUnit.katori => unitKatori(n),
      PortionUnit.bowl => unitBowl(n),
      PortionUnit.cup => unitCup(n),
      PortionUnit.glass => unitGlass(n),
      PortionUnit.plate => unitPlate(n),
      PortionUnit.ladle => unitLadle(n),
      PortionUnit.tablespoon => unitTablespoon,
      PortionUnit.teaspoon => unitTeaspoon,
      PortionUnit.slice => unitSlice(n),
      PortionUnit.serving => unitServing(n),
    };
  }

  /// A body weight, a length or a weight on a bar, given in metric.
  String measured(Units units, Measure m, double v, [int digits = 1]) =>
      measure(plainNumber(units.show(m, v), digits), units.unit(m));

  /// "70.0 kg". A body weight always shows its tenth.
  String weightOf(Units units, double kg) => measure(
    units.show(Measure.weight, kg).toStringAsFixed(1),
    units.unit(Measure.weight),
  );

  /// "120 g" or "4.2 oz".
  String foodWeight(Units units, double v, [PortionUnit u = PortionUnit.gram]) {
    final m = Measure.of(u), shown = units.show(m, v);
    return measure(
      units == Units.metric
          ? fmtGrams(shown)
          // An ounce is so much that whole ones would hide a spoon of oil.
          : shown < 0.1
          ? plainNumber(shown, 2)
          : fmtTenth(shown),
      units.unit(m),
    );
  }

  /// "2 pieces, 80 g" or "120 g".
  String portion(Units units, double quantity, PortionUnit u, double grams) =>
      u.isWeight
      ? foodWeight(units, quantity, u)
      : list([
          '${this.quantity(quantity)} ${unit(u, quantity, units)}',
          units == Units.metric
              ? measure(fmt(grams), 'g')
              : foodWeight(units, grams),
        ]);

  String fat(FatLevel f) => switch (f) {
    FatLevel.none => fatNone,
    FatLevel.little => fatLittle,
    FatLevel.normal => fatNormal,
    FatLevel.lots => fatLots,
  };

  String macro(Macro m) => switch (m) {
    Macro.protein => protein,
    Macro.carbs => carbs,
    Macro.fat => fatName,
  };

  String source(FoodSource s) => switch (s) {
    FoodSource.usda => sourceUsda,
    FoodSource.uk => sourceUk,
    FoodSource.recipe => sourceRecipe,
    FoodSource.off => sourceOff,
    FoodSource.user => sourceUser,
    FoodSource.aiEstimate => sourceAi,
  };

  /// The same as a heading, where the foods stand below it.
  String sourceTitle(FoodSource s) => switch (s) {
    FoodSource.usda => sourceUsdaLong,
    FoodSource.uk => sourceUk,
    FoodSource.recipe => indianDishes,
    FoodSource.off => packagedFoods,
    FoodSource.user || FoodSource.aiEstimate => yourFoods,
  };

  String foodKindName(FoodKind k) => switch (k) {
    FoodKind.flatbread => kindFlatbread,
    FoodKind.bread => kindBread,
    FoodKind.grain => kindGrain,
    FoodKind.curry => kindCurry,
    FoodKind.meat => kindMeat,
    FoodKind.fish => kindFish,
    FoodKind.egg => kindEgg,
    FoodKind.dairy => kindDairy,
    FoodKind.vegetable => kindVegetable,
    FoodKind.fruit => kindFruit,
    FoodKind.nut => kindNut,
    FoodKind.sweet => kindSweet,
    FoodKind.snack => kindSnack,
    FoodKind.fastFood => kindFastFood,
    FoodKind.hotDrink => kindHotDrink,
    FoodKind.drink => kindDrink,
    FoodKind.fat => kindFat,
    FoodKind.other => kindOther,
  };

  String extra(Extra e) => switch (e) {
    Extra.fiber => fiber,
    Extra.sugar => sugar,
    Extra.satFat => satFat,
    Extra.sodium => sodium,
  };

  /// "1.2 g", or "340 mg" for sodium.
  String extraAmount(Extra e, double v) =>
      e == Extra.sodium ? measure(fmt(v), 'mg') : measure(fmtGrams(v), 'g');

  String foodsCounted(int n) => foodCount(n, fmt(n.toDouble()));

  String aiError(Object e, String provider) =>
      switch (AiException.from(e).kind) {
        AiErrorKind.auth => errorAuth(provider),
        AiErrorKind.payment => errorPayment(provider),
        AiErrorKind.rateLimited => errorRateLimited(provider),
        AiErrorKind.modelNotFound => errorModel(provider),
        AiErrorKind.refused => errorRefused(provider),
        AiErrorKind.tooLarge => errorTooLarge,
        AiErrorKind.network => errorNetwork(provider),
        AiErrorKind.timeout => errorTimeout(provider),
        AiErrorKind.badResponse => errorBadResponse(provider),
        AiErrorKind.server => errorServer(provider),
        AiErrorKind.notFood => errorNotFood,
        AiErrorKind.noSpeech => errorNoSpeech,
        AiErrorKind.cancelled => errorCancelled,
      };

  /// A second failed try says so, or nothing would seem to have happened.
  String again(int tries, String problem) =>
      tries < 2 ? problem : '${triedTimes(tries)} $problem';

  String day(DateTime d) {
    final now = DateTime.now();
    final key = dayKey(d);
    if (key == dayKey(now)) return today;
    if (key == dayKey(addDays(now, -1))) return yesterday;
    return DateFormat('EEE d MMM', localeName).format(d);
  }

  /// "yesterday" or "Tue 22 Dec", inside a sentence. A date is never broken
  /// over two lines.
  String dayInText(DateTime d) => day(d) == yesterday
      ? yesterday.toLowerCase()
      : day(d).replaceAll(' ', '\u00a0');

  /// The narrow space that newer date data puts before "AM" is too thin to
  /// read, so a normal one is used.
  String time(DateTime d) => _together(
    (clock24 ? DateFormat.Hm(localeName) : DateFormat.jm(localeName))
        .format(d)
        .replaceAll('\u202f', '\u00a0'),
  );
}

/// Whether the phone is set to write 13:30 and not 1:30 PM. The app reads it
/// with each build, before any page writes a time.
bool clock24 = false;

/// The three nutrients, each with its own colour and sign.
enum Macro {
  protein(Hue.protein, AppIcons.protein),
  carbs(Hue.carbs, AppIcons.carbs),
  fat(Hue.fat, AppIcons.fat);

  const Macro(this.color, this.icon);

  final Color color;
  final IconData icon;
}

IconData slotIcon(MealSlot s) => switch (s) {
  MealSlot.breakfast => AppIcons.sunrise,
  MealSlot.lunch => AppIcons.sun,
  MealSlot.snack => AppIcons.snack,
  MealSlot.dinner => AppIcons.moon,
};

final _thousands = RegExp(r'^[1-9]\d{0,2}(,\d{3})+(\.\d*)?$');

/// The number in a field. A comma is a decimal point, as in 71,4. With
/// [thousands] it can also group the digits, as in 1,200.
double? readNumber(String text, {bool thousands = false}) {
  final t = text.trim();
  final grouped = thousands && _thousands.hasMatch(t);
  return double.tryParse(
    t.replaceAll(',', grouped ? '' : '.').replaceFirst(RegExp(r'\.$'), ''),
  );
}
