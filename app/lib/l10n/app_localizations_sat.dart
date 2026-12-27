// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Santali (`sat`).
class AppLocalizationsSat extends AppLocalizations {
  AppLocalizationsSat([String locale = 'sat']) : super(locale);

  @override
  String get today => 'ᱛᱮᱦᱮᱧ';

  @override
  String get yesterday => 'ᱦᱚᱞᱟ';

  @override
  String get diary => 'ᱰᱟᱭᱨᱤ';

  @override
  String get trends => 'ᱪᱟᱨᱴ';

  @override
  String get settings => 'ᱥᱮᱴᱤᱝ';

  @override
  String get slotBreakfast => 'ᱥᱮᱛᱟᱜ ᱡᱚᱢ';

  @override
  String get slotLunch => 'ᱛᱤᱠᱤᱱ ᱡᱚᱢ';

  @override
  String get slotSnack => 'ᱛᱟᱨᱟᱥᱤᱧ ᱡᱚᱢ';

  @override
  String get slotDinner => 'ᱧᱤᱫᱟᱹ ᱡᱚᱢ';

  @override
  String kcal(String value) {
    return '$value kcal';
  }

  @override
  String get protein => 'ᱯᱨᱚᱴᱤᱱ';

  @override
  String get carbs => 'ᱠᱟᱨᱵ';

  @override
  String get fatName => 'ᱤᱛᱤᱞ';

  @override
  String get fiber => 'ᱯᱷᱟᱭᱵᱟᱨ';

  @override
  String get energy => 'ᱠᱮᱞᱚᱨᱤ';

  @override
  String unitPiece(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'ᱜᱚᱴᱟᱝ',
      one: 'ᱜᱚᱴᱟᱝ',
    );
    return '$_temp0';
  }

  @override
  String unitKatori(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'ᱵᱟᱹᱴᱤ',
      one: 'ᱵᱟᱹᱴᱤ',
    );
    return '$_temp0';
  }

  @override
  String unitBowl(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'ᱵᱳᱞ',
      one: 'ᱵᱳᱞ',
    );
    return '$_temp0';
  }

  @override
  String unitCup(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'ᱠᱟᱯ',
      one: 'ᱠᱟᱯ',
    );
    return '$_temp0';
  }

  @override
  String unitGlass(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'ᱜᱤᱞᱟᱥ',
      one: 'ᱜᱤᱞᱟᱥ',
    );
    return '$_temp0';
  }

  @override
  String unitPlate(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'ᱯᱞᱮᱴ',
      one: 'ᱯᱞᱮᱴ',
    );
    return '$_temp0';
  }

  @override
  String unitLadle(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'ᱰᱟᱹᱵᱩ',
      one: 'ᱰᱟᱹᱵᱩ',
    );
    return '$_temp0';
  }

  @override
  String get unitTablespoon => 'ᱢᱟᱨᱟᱝ ᱪᱟᱢᱚᱪ';

  @override
  String get unitTeaspoon => 'ᱦᱩᱰᱤᱧ ᱪᱟᱢᱚᱪ';

  @override
  String unitSlice(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'ᱯᱷᱟᱹᱞᱤ',
      one: 'ᱯᱷᱟᱹᱞᱤ',
    );
    return '$_temp0';
  }

  @override
  String unitServing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'ᱥᱟᱨᱵᱷᱤᱝ',
      one: 'ᱥᱟᱨᱵᱷᱤᱝ',
    );
    return '$_temp0';
  }

  @override
  String get fatNone => 'ᱵᱟᱹᱱᱩᱜᱼᱟ';

  @override
  String get fatLittle => 'ᱛᱷᱚᱲᱟ';

  @override
  String get fatNormal => 'ᱥᱟᱫᱷᱟᱨᱚᱬ';

  @override
  String get fatLots => 'ᱟᱹᱰᱤ ᱜᱟᱱ';

  @override
  String get fatQuestion => 'ᱥᱩᱱᱩᱢ, ᱜᱷᱤ ᱥᱮ ᱵᱟᱴᱟᱨ ᱛᱤᱱᱟᱹᱜ ᱢᱮᱱᱟᱜᱼᱟ?';

  @override
  String get sourceUsda => 'USDA';

  @override
  String get sourceRecipe => 'ᱟᱞᱮᱭᱟᱜ ᱨᱮᱥᱤᱯᱤ, ᱟᱱᱫᱟᱡᱽ ᱠᱟᱱᱟ';

  @override
  String get sourceOff => 'Open Food Facts';

  @override
  String get sourceUser => 'ᱟᱢᱟᱜ ᱡᱚᱢᱟᱜ';

  @override
  String get sourceAi => 'AI ᱟᱱᱫᱟᱡᱽ';

  @override
  String get cancel => 'ᱵᱟᱹᱛᱤᱞ ᱢᱮ';

  @override
  String get save => 'ᱥᱟᱧᱪᱟᱣ ᱢᱮ';

  @override
  String get done => 'ᱦᱩᱭ ᱮᱱᱟ';

  @override
  String get undo => 'ᱨᱩᱣᱟᱹᱲ ᱟᱹᱜᱩ';

  @override
  String get delete => 'ᱢᱮᱴᱟᱣ ᱢᱮ';

  @override
  String get remove => 'ᱚᱪᱚᱜ ᱢᱮ';

  @override
  String get add => 'ᱥᱮᱞᱮᱫ ᱢᱮ';

  @override
  String get search => 'ᱯᱟᱱᱛᱮᱭ ᱢᱮ';

  @override
  String get clear => 'ᱥᱟᱯᱷᱟᱭ ᱢᱮ';

  @override
  String get tryAgain => 'ᱟᱨᱦᱚᱸ ᱵᱤᱰᱟᱹᱣ ᱢᱮ';

  @override
  String mealsLogged(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ᱡᱚᱢ ᱧᱩ ᱚᱞ ᱟᱠᱟᱱᱟ',
      one: 'ᱡᱚᱢ ᱧᱩ ᱚᱞ ᱟᱠᱟᱱᱟ',
    );
    return '$_temp0';
  }

  @override
  String get setGoal => 'ᱫᱤᱱᱟᱹᱢ ᱴᱟᱨᱜᱮᱴ ᱫᱚᱦᱚᱭ ᱢᱮ';

  @override
  String copyPreviousDay(int count, String day) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$day ᱠᱷᱚᱱ $count ᱡᱚᱢ ᱧᱩ ᱠᱚᱯᱤᱭ ᱢᱮ',
      one: '$day ᱠᱷᱚᱱ $count ᱡᱚᱢ ᱧᱩ ᱠᱚᱯᱤᱭ ᱢᱮ',
    );
    return '$_temp0';
  }

  @override
  String copied(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ᱡᱚᱢ ᱧᱩ ᱠᱚᱯᱤ ᱮᱱᱟ',
      one: '$count ᱡᱚᱢ ᱧᱩ ᱠᱚᱯᱤ ᱮᱱᱟ',
    );
    return '$_temp0';
  }

  @override
  String get logSpeak => 'ᱨᱚᱲ ᱥᱮ ᱴᱟᱭᱤᱯ ᱢᱮ';

  @override
  String get logPhoto => 'ᱯᱷᱚᱴᱚ';

  @override
  String get logSearch => 'ᱯᱟᱱᱛᱮᱭ ᱢᱮ';

  @override
  String get logBarcode => 'ᱵᱟᱨᱠᱳᱰ';

  @override
  String added(String food) {
    return '$food ᱥᱮᱞᱮᱫ ᱮᱱᱟ';
  }

  @override
  String get amount => 'ᱯᱚᱨᱤᱢᱟᱬ';

  @override
  String get amountInvalid => '1 g ᱠᱷᱚᱱ 2 kg ᱦᱟᱹᱵᱤᱡ ᱯᱚᱨᱤᱢᱟᱬ ᱮᱢ ᱢᱮ᱾';

  @override
  String get addFavourite => 'ᱠᱩᱥᱤᱭᱟᱜ ᱨᱮ ᱥᱮᱞᱮᱫ ᱢᱮ';

  @override
  String get removeFavourite => 'ᱠᱩᱥᱤᱭᱟᱜ ᱠᱷᱚᱱ ᱚᱪᱚᱜ ᱢᱮ';

  @override
  String get searchHint => 'ᱡᱚᱢᱟᱜ ᱯᱟᱱᱛᱮᱭ ᱢᱮ';

  @override
  String get favourites => 'ᱠᱩᱥᱤᱭᱟᱜ ᱠᱚ';

  @override
  String get recent => 'ᱱᱮᱛᱟᱨ ᱡᱚᱢ ᱟᱠᱟᱱ';

  @override
  String get searchFailed => 'ᱯᱟᱱᱛᱮ ᱵᱟᱝ ᱦᱩᱭ ᱞᱮᱱᱟ᱾';

  @override
  String noResults(String query) {
    return '“$query” ᱵᱟᱝ ᱧᱟᱢ ᱞᱮᱱᱟ';
  }

  @override
  String get addOwnFood => 'ᱟᱢᱟᱜ ᱱᱤᱡᱚᱨ ᱡᱚᱢᱟᱜ ᱥᱮᱞᱮᱫ ᱢᱮ';

  @override
  String get editFood => 'ᱡᱚᱢᱟᱜ ᱵᱚᱫᱚᱞ ᱢᱮ';

  @override
  String get notANumber => 'ᱢᱤᱫᱴᱟᱝ ᱮᱞ ᱮᱢ ᱢᱮ᱾';

  @override
  String get valuesImplausible =>
      'ᱱᱚᱣᱟ ᱠᱚ ᱨᱮᱱᱟᱜ ᱚᱡᱚᱱ ᱫᱚ ᱡᱚᱢᱟᱜ ᱠᱷᱚᱱ ᱦᱚᱸ ᱵᱟᱹᱲᱛᱤ ᱜᱮᱭᱟ᱾ ᱮᱞ ᱠᱚ ᱧᱮᱞ ᱵᱤᱰᱟᱹᱣ ᱢᱮ᱾';

  @override
  String get aiEstimateNote =>
      'ᱱᱚᱣᱟ ᱮᱞ ᱠᱚ ᱫᱚ AI ᱨᱮᱱᱟᱜ ᱟᱱᱫᱟᱡᱽ ᱠᱟᱱᱟ, ᱡᱚᱢᱟᱜ ᱰᱟᱴᱟᱵᱮᱥ ᱠᱷᱚᱱ ᱫᱚ ᱵᱟᱝ᱾ ᱥᱟᱧᱪᱟᱣ ᱢᱟᱲᱟᱝ ᱧᱮᱞ ᱵᱤᱰᱟᱹᱣ ᱢᱮ᱾';

  @override
  String get foodName => 'ᱡᱚᱢᱟᱜ ᱧᱩᱛᱩᱢ';

  @override
  String get usualMeasure => 'ᱥᱟᱫᱷᱟᱨᱚᱬ ᱱᱟᱯ';

  @override
  String get speakTitle => 'ᱨᱚᱲ ᱥᱮ ᱴᱟᱭᱤᱯ ᱢᱮ';

  @override
  String get speakHint => '2 ᱤᱰᱞᱤ, ᱥᱟᱢᱵᱟᱨ ᱟᱨ ᱪᱤᱱᱤ ᱥᱟᱶ ᱯᱷᱤᱞᱴᱟᱨ ᱠᱚᱯᱷᱤ';

  @override
  String get listening => 'ᱟᱸᱡᱚᱢᱚᱜ ᱠᱟᱱᱟ᱾ ᱵᱚᱸᱫᱚ ᱞᱟᱹᱜᱤᱫ ᱚᱛᱟᱭ ᱢᱮ᱾';

  @override
  String transcribing(String provider) {
    return '$provider ᱫᱚ ᱟᱢᱟᱜ ᱨᱚᱲ ᱚᱞ ᱮᱫᱟᱭ';
  }

  @override
  String analysing(String provider) {
    return '$provider ᱫᱚ ᱡᱚᱢᱟᱜ ᱠᱚ ᱯᱟᱱᱛᱮ ᱮᱫᱟᱭ';
  }

  @override
  String get matching => 'ᱡᱚᱢᱟᱜ ᱠᱚ ᱯᱟᱱᱛᱮᱜ ᱠᱟᱱᱟ';

  @override
  String get speakNeedsProvider =>
      'AI ᱠᱚᱢᱯᱟᱱᱤ ᱞᱟᱹᱠᱛᱤᱭᱟ᱾ ᱵᱟᱪᱷᱟᱣ ᱞᱟᱹᱜᱤᱫ ᱚᱛᱟᱭ ᱢᱮ᱾';

  @override
  String get micDenied =>
      'CaloLens ᱫᱚ ᱢᱟᱭᱤᱠ ᱵᱮᱵᱷᱟᱨ ᱨᱮᱱᱟᱜ ᱟᱹᱱᱩᱢᱚᱛᱤ ᱵᱟᱭ ᱧᱟᱢ ᱟᱠᱟᱫᱟ᱾ ᱯᱷᱚᱱ ᱥᱮᱴᱤᱝ ᱨᱮ ᱟᱹᱱᱩᱢᱚᱛᱤ ᱮᱢ ᱢᱮ, ᱥᱮ ᱟᱢᱟᱜ ᱡᱚᱢ ᱧᱩ ᱴᱟᱭᱤᱯ ᱢᱮ᱾';

  @override
  String get micFailed => 'ᱟᱨᱦᱚᱸ ᱵᱤᱰᱟᱹᱣ ᱢᱮ, ᱥᱮ ᱟᱢᱟᱜ ᱡᱚᱢ ᱧᱩ ᱴᱟᱭᱤᱯ ᱢᱮ᱾';

  @override
  String get noFoodInText =>
      'ᱱᱚᱣᱟ ᱨᱮ ᱡᱚᱢᱟᱜ ᱵᱟᱝ ᱧᱟᱢ ᱞᱮᱱᱟ᱾ ᱤᱥᱤᱱ ᱡᱚᱢᱟᱜ ᱨᱮᱱᱟᱜ ᱧᱩᱛᱩᱢ ᱞᱟᱹᱭ ᱢᱮ, ᱡᱮᱞᱮᱠᱟ “2 ᱤᱰᱞᱤ ᱟᱨ ᱥᱟᱢᱵᱟᱨ”᱾';

  @override
  String get workOffline => 'ᱱᱚᱣᱟ ᱯᱷᱚᱱ ᱨᱮᱜᱮ ᱧᱟᱢ ᱢᱮ';

  @override
  String get findFoods => 'ᱡᱚᱢᱟᱜ ᱧᱟᱢ ᱢᱮ';

  @override
  String get staysOnPhone => 'ᱱᱚᱣᱟ ᱯᱷᱚᱱ ᱨᱮᱜᱮ ᱧᱟᱢᱚᱜᱼᱟ᱾ ᱪᱮᱫ ᱦᱚᱸ ᱵᱟᱝ ᱠᱩᱞᱚᱜᱼᱟ᱾';

  @override
  String textGoesTo(String provider) {
    return 'ᱟᱢᱟᱜ ᱠᱟᱛᱷᱟ ᱫᱚ ᱟᱢᱟᱜ ᱪᱟᱹᱵᱤ ᱛᱮ $provider ᱴᱷᱮᱱ ᱠᱩᱞᱚᱜᱼᱟ᱾';
  }

  @override
  String get openAiSettings => 'AI ᱥᱮᱴᱤᱝ ᱡᱷᱤᱡ ᱢᱮ';

  @override
  String get photoTitle => 'ᱡᱚᱢ ᱧᱩ ᱯᱷᱚᱴᱚ';

  @override
  String get photoTips => 'ᱛᱷᱚᱲᱟ ᱪᱮᱛᱟᱱ ᱠᱷᱚᱱ, ᱵᱮᱥ ᱢᱟᱨᱥᱟᱞ ᱨᱮ᱾';

  @override
  String get camera => 'ᱠᱮᱢᱨᱟ';

  @override
  String get gallery => 'ᱜᱮᱞᱟᱨᱤ';

  @override
  String get noteOptional => 'ᱱᱚᱴ (ᱢᱚᱱᱮ ᱠᱷᱟᱱ)';

  @override
  String get noteHint => 'ᱜᱷᱤ ᱛᱮ ᱤᱥᱤᱱ ᱟᱠᱟᱱ, ᱟᱫᱷᱟ ᱡᱚᱢ ᱟᱠᱟᱱ';

  @override
  String get cameraFailed =>
      'ᱟᱨᱦᱚᱸ ᱵᱤᱰᱟᱹᱣ ᱢᱮ, ᱥᱮ ᱜᱮᱞᱟᱨᱤ ᱠᱷᱚᱱ ᱢᱤᱫᱴᱟᱝ ᱯᱷᱚᱴᱚ ᱵᱟᱪᱷᱟᱣ ᱢᱮ᱾';

  @override
  String get photoUnreadable =>
      'ᱱᱚᱣᱟ ᱯᱷᱟᱭᱤᱞ ᱫᱚ ᱮᱯ ᱯᱟᱲᱦᱟᱣ ᱫᱟᱲᱮᱭᱟᱜ ᱯᱷᱚᱴᱚ ᱫᱚ ᱵᱟᱝ ᱠᱟᱱᱟ᱾';

  @override
  String get noFoodInPhoto => 'ᱮᱴᱟᱜ ᱯᱷᱚᱴᱚ ᱵᱤᱰᱟᱹᱣ ᱢᱮ, ᱥᱮ ᱡᱚᱢᱟᱜ ᱯᱟᱱᱛᱮᱭ ᱢᱮ᱾';

  @override
  String photoGoesTo(String provider) {
    return 'ᱯᱷᱚᱴᱚ ᱫᱚ ᱟᱢᱟᱜ ᱪᱟᱹᱵᱤ ᱛᱮ $provider ᱴᱷᱮᱱ ᱠᱩᱞᱚᱜᱼᱟ᱾ ᱯᱷᱚᱴᱚ ᱨᱮᱱᱟᱜ ᱡᱟᱭᱜᱟ ᱫᱚ ᱵᱟᱝ ᱠᱩᱞᱚᱜᱼᱟ᱾';
  }

  @override
  String get mealPhoto => 'ᱟᱢᱟᱜ ᱡᱚᱢ ᱧᱩ ᱯᱷᱚᱴᱚ';

  @override
  String get reviewTitle => 'ᱡᱚᱢ ᱧᱩ ᱧᱮᱞ ᱵᱤᱰᱟᱹᱣ ᱢᱮ';

  @override
  String get editMeal => 'ᱡᱚᱢ ᱧᱩ ᱵᱚᱫᱚᱞ ᱢᱮ';

  @override
  String pleaseCheck(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ᱧᱮᱞ ᱵᱤᱰᱟᱹᱣ ᱞᱟᱹᱜᱤᱫ',
      one: 'ᱫᱟᱭᱟ ᱠᱟᱛᱮ ᱧᱮᱞ ᱵᱤᱰᱟᱹᱣ ᱢᱮ',
    );
    return '$_temp0';
  }

  @override
  String get decisionsFailed =>
      'AI ᱫᱚ ᱛᱟᱞᱟ ᱨᱮᱜᱮ ᱵᱚᱸᱫᱚ ᱮᱱᱟ, ᱚᱱᱟᱛᱮ ᱡᱚᱛᱚ ᱡᱚᱢᱟᱜ ᱧᱮᱞ ᱵᱤᱰᱟᱹᱣ ᱢᱮ᱾';

  @override
  String youSaid(String text) {
    return '“$text”';
  }

  @override
  String get workedOutHere => 'ᱱᱚᱣᱟ ᱯᱷᱚᱱ ᱨᱮ ᱦᱤᱥᱟᱹᱵ ᱟᱠᱟᱱᱟ';

  @override
  String sentTo(String provider) {
    return 'ᱟᱢᱟᱜ ᱪᱟᱹᱵᱤ ᱛᱮ $provider ᱴᱷᱮᱱ ᱠᱩᱞ ᱮᱱᱟ';
  }

  @override
  String get addFood => 'ᱡᱚᱢᱟᱜ ᱥᱮᱞᱮᱫ ᱢᱮ';

  @override
  String get photoLimits =>
      'ᱩᱠᱩ ᱟᱠᱟᱱ ᱥᱩᱱᱩᱢ ᱥᱮ ᱞᱟᱛᱟᱨ ᱨᱮᱱᱟᱜ ᱡᱚᱢᱟᱜ ᱯᱷᱚᱴᱚ ᱨᱮ ᱵᱟᱝ ᱧᱮᱞᱚᱜᱼᱟ, ᱚᱱᱟᱛᱮ ᱯᱚᱨᱤᱢᱟᱬ ᱫᱚ ᱟᱱᱫᱟᱡᱽ ᱠᱟᱱᱟ᱾';

  @override
  String removed(String food) {
    return '$food ᱚᱪᱚᱜ ᱮᱱᱟ';
  }

  @override
  String get mealDeleted => 'ᱡᱚᱢ ᱧᱩ ᱢᱮᱴᱟᱣ ᱮᱱᱟ';

  @override
  String get mealNotDeleted => 'ᱡᱚᱢ ᱧᱩ ᱵᱟᱝ ᱢᱮᱴᱟᱣ ᱞᱮᱱᱟ᱾ ᱟᱨᱦᱚᱸ ᱵᱤᱰᱟᱹᱣ ᱢᱮ᱾';

  @override
  String get changeFood => 'ᱡᱚᱢᱟᱜ ᱵᱚᱫᱚᱞ ᱢᱮ';

  @override
  String heardAs(String name) {
    return '“$name” ᱠᱷᱚᱱ';
  }

  @override
  String askFood(String name) {
    return '“$name” ᱫᱚ ᱚᱠᱟ ᱠᱟᱱᱟ?';
  }

  @override
  String get somethingElse => 'ᱮᱴᱟᱜ ᱡᱚᱢᱟᱜ';

  @override
  String get askAmount => 'ᱛᱤᱱᱟᱹᱜ ᱛᱟᱦᱮᱸ ᱠᱟᱱᱟ?';

  @override
  String get askHidden => 'ᱛᱷᱚᱲᱟ ᱩᱠᱩ ᱛᱟᱦᱮᱸ ᱫᱟᱲᱮᱭᱟᱜᱼᱟ᱾ ᱛᱤᱱᱟᱹᱜ ᱛᱟᱦᱮᱸ ᱠᱟᱱᱟ?';

  @override
  String noMatch(String name) {
    return '“$name” ᱵᱟᱝ ᱧᱟᱢ ᱞᱮᱱᱟ';
  }

  @override
  String chooseFirst(String name) {
    return '“$name” ᱞᱟᱹᱜᱤᱫ ᱢᱤᱫᱴᱟᱝ ᱡᱚᱢᱟᱜ ᱵᱟᱪᱷᱟᱣ ᱢᱮ, ᱥᱮ ᱚᱱᱟ ᱚᱪᱚᱜ ᱢᱮ᱾';
  }

  @override
  String askForEstimate(String provider) {
    return '$provider ᱠᱷᱚᱱ ᱟᱱᱫᱟᱡᱽ ᱠᱩᱞᱤᱭ ᱢᱮ';
  }

  @override
  String rangeAndMacros(String low, String high, String protein) {
    return 'ᱟᱱᱫᱟᱡᱽ $low ᱠᱷᱚᱱ $high, ᱯᱨᱚᱴᱤᱱ $protein g';
  }

  @override
  String get saveMeal => 'ᱡᱚᱢ ᱧᱩ ᱥᱟᱧᱪᱟᱣ ᱢᱮ';

  @override
  String get mealMissing => 'ᱱᱚᱣᱟ ᱡᱚᱢ ᱧᱩ ᱱᱤᱛᱚᱜ ᱟᱢᱟᱜ ᱰᱟᱭᱨᱤ ᱨᱮ ᱵᱟᱹᱱᱩᱜᱼᱟ᱾';

  @override
  String get savedTitle => 'ᱡᱚᱢ ᱧᱩ ᱥᱟᱧᱪᱟᱣ ᱮᱱᱟ';

  @override
  String get writingSummary => 'ᱠᱷᱟᱴᱚ ᱠᱟᱛᱷᱟ ᱚᱞᱚᱜ ᱠᱟᱱᱟ';

  @override
  String writtenBy(String provider) {
    return 'ᱟᱢ ᱯᱟᱹᱠᱟᱹ ᱟᱠᱟᱫ ᱮᱞ ᱠᱷᱚᱱ $provider ᱚᱞ ᱟᱠᱟᱫᱟᱭ';
  }

  @override
  String get readAloud => 'ᱟᱲᱟᱝ ᱛᱮ ᱯᱟᱲᱦᱟᱣ ᱢᱮ';

  @override
  String get preparingVoice => 'ᱟᱲᱟᱝ ᱛᱮᱭᱟᱨᱚᱜ ᱠᱟᱱᱟ';

  @override
  String summaryPlain(String foods) {
    return 'ᱟᱢ ᱫᱚᱢ $foods ᱚᱞ ᱠᱮᱫᱟ᱾';
  }

  @override
  String summaryTemplate(
    String foods,
    String kcal,
    String protein,
    String carbs,
    String fat,
  ) {
    return '$foods: $kcal kcal, ᱯᱨᱚᱴᱤᱱ $protein g, ᱠᱟᱨᱵ $carbs g ᱟᱨ ᱤᱛᱤᱞ $fat g᱾';
  }

  @override
  String get barcodeTitle => 'ᱵᱟᱨᱠᱳᱰ ᱥᱠᱮᱱ ᱢᱮ';

  @override
  String get barcodeNumber => 'ᱥᱮ ᱴᱟᱭᱤᱯ ᱢᱮ';

  @override
  String get lookUp => 'ᱯᱟᱱᱛᱮᱭ ᱢᱮ';

  @override
  String get barcodeInvalid =>
      'ᱡᱚᱢᱟᱜ ᱨᱮᱱᱟᱜ ᱵᱟᱨᱠᱳᱰ ᱨᱮ 8 ᱠᱷᱚᱱ 14 ᱜᱚᱴᱟᱝ ᱮᱞ ᱛᱟᱦᱮᱱᱟ᱾';

  @override
  String get barcodeNotFound =>
      'Open Food Facts ᱨᱮ ᱱᱚᱣᱟ ᱱᱤᱛ ᱦᱟᱹᱵᱤᱡ ᱵᱟᱹᱱᱩᱜᱼᱟ᱾ ᱞᱮᱵᱮᱞ ᱠᱷᱚᱱ ᱮᱞ ᱠᱚ ᱚᱞ ᱢᱮ, ᱚᱱᱟ ᱛᱟᱭᱚᱢ ᱟᱢ ᱱᱚᱣᱟ ᱟᱨᱦᱚᱸ ᱵᱮᱵᱷᱟᱨ ᱫᱟᱲᱮᱭᱟᱜᱼᱟᱢ᱾';

  @override
  String get barcodeIncomplete =>
      'Open Food Facts ᱨᱮ ᱱᱚᱣᱟ ᱡᱤᱱᱤᱥ ᱢᱮᱱᱟᱜᱼᱟ, ᱢᱮᱱᱠᱷᱟᱱ ᱯᱩᱥᱴᱤ ᱨᱮᱱᱟᱜ ᱮᱞ ᱠᱚ ᱵᱟᱹᱱᱩᱜᱼᱟ ᱥᱮ ᱵᱷᱩᱞ ᱜᱮᱭᱟ᱾';

  @override
  String get barcodeOffline =>
      'ᱤᱱᱴᱟᱨᱱᱮᱴ ᱧᱮᱞ ᱵᱤᱰᱟᱹᱣ ᱢᱮ᱾ ᱢᱟᱲᱟᱝ ᱥᱠᱮᱱ ᱟᱠᱟᱱ ᱡᱤᱱᱤᱥ ᱠᱚ ᱫᱚ ᱵᱮᱜᱚᱨ ᱤᱱᱴᱟᱨᱱᱮᱴ ᱛᱮ ᱦᱚᱸ ᱧᱟᱢᱚᱜᱼᱟ᱾';

  @override
  String get barcodeUnavailable =>
      'Open Food Facts ᱛᱮᱞᱟ ᱵᱟᱭ ᱮᱢ ᱮᱫᱟ᱾ ᱛᱟᱭᱚᱢ ᱛᱮ ᱟᱨᱦᱚᱸ ᱵᱤᱰᱟᱹᱣ ᱢᱮ᱾';

  @override
  String get barcodeOff =>
      'ᱱᱚᱣᱟ ᱡᱤᱱᱤᱥ ᱟᱢᱟᱜ ᱯᱷᱚᱱ ᱨᱮ ᱥᱟᱧᱪᱟᱣ ᱵᱟᱹᱱᱩᱜᱼᱟ᱾ ᱯᱟᱱᱛᱮ ᱞᱮᱠᱷᱟᱱ ᱥᱩᱢᱩᱝ ᱵᱟᱨᱠᱳᱰ ᱮᱞ Open Food Facts ᱴᱷᱮᱱ ᱠᱩᱞᱚᱜᱼᱟ᱾';

  @override
  String get barcodePrivacy =>
      'ᱥᱩᱢᱩᱝ ᱵᱟᱨᱠᱳᱰ ᱮᱞ Open Food Facts ᱴᱷᱮᱱ ᱠᱩᱞᱚᱜᱼᱟ᱾ ᱚᱸᱰᱮ ᱨᱮᱱᱟᱜ ᱰᱟᱴᱟ ᱵᱷᱚᱞᱮᱱᱴᱤᱭᱟᱨ ᱠᱚ ᱮᱢᱟ, ᱚᱱᱟᱛᱮ ᱞᱮᱵᱮᱞ ᱥᱟᱶ ᱧᱮᱞ ᱵᱤᱰᱟᱹᱣ ᱢᱮ᱾';

  @override
  String get addFromLabel => 'ᱞᱮᱵᱮᱞ ᱠᱷᱚᱱ ᱥᱮᱞᱮᱫ ᱢᱮ';

  @override
  String lastDays(int count) {
    return '$count ᱢᱟᱦᱟᱸ';
  }

  @override
  String get trendsEmpty => 'ᱱᱚᱣᱟ ᱥᱟᱦᱴᱟ ᱯᱮᱨᱮᱡ ᱞᱟᱹᱜᱤᱫ ᱠᱤᱪᱷᱩ ᱡᱚᱢ ᱧᱩ ᱚᱞ ᱢᱮ᱾';

  @override
  String get weight => 'ᱚᱡᱚᱱ';

  @override
  String weightInvalid(String least, String most) {
    return '$least ᱠᱷᱚᱱ $most kg ᱦᱟᱹᱵᱤᱡ ᱚᱡᱚᱱ ᱮᱢ ᱢᱮ᱾';
  }

  @override
  String get goalTitle => 'ᱫᱤᱱᱟᱹᱢ ᱴᱟᱨᱜᱮᱴ';

  @override
  String get goalCalculate => 'ᱦᱤᱥᱟᱹᱵ ᱢᱮ';

  @override
  String get goalOwn => 'ᱤᱧᱟᱜ ᱮᱞ';

  @override
  String get dailyEnergy => 'ᱤᱧᱟᱜ ᱴᱟᱨᱜᱮᱴ';

  @override
  String get age => 'ᱩᱢᱮᱨ';

  @override
  String get height => 'ᱩᱥᱩᱞ';

  @override
  String get sex => 'ᱢᱟᱹᱭᱡᱤᱩ/ᱦᱮᱨᱮᱞ';

  @override
  String get sexHelp =>
      'ᱥᱩᱢᱩᱝ ᱯᱷᱚᱨᱢᱩᱞᱟ ᱞᱟᱹᱜᱤᱫ᱾ ᱛᱮᱞᱟ ᱵᱟᱝ ᱮᱢ ᱞᱮᱠᱷᱟᱱ ᱛᱟᱞᱟ ᱨᱮᱱᱟᱜ ᱮᱞ ᱵᱮᱵᱷᱟᱨᱚᱜᱼᱟ᱾';

  @override
  String get female => 'ᱢᱟᱹᱭᱡᱤᱩ';

  @override
  String get male => 'ᱦᱮᱨᱮᱞ';

  @override
  String get preferNotToSay => 'ᱛᱮᱞᱟ ᱵᱟᱝ';

  @override
  String get activity => 'ᱛᱤᱱᱟᱹᱜ ᱤᱧ ᱞᱟᱲᱟᱣᱚᱜᱼᱟ';

  @override
  String get activitySedentary => 'ᱡᱟᱹᱥᱛᱤ ᱚᱠᱛᱚ ᱫᱩᱲᱩᱵ ᱛᱮ';

  @override
  String get pace => 'ᱪᱮᱫ ᱥᱟᱱᱟᱧ ᱠᱟᱱᱟ';

  @override
  String get goalAdultsOnly =>
      'ᱱᱚᱣᱟ ᱦᱤᱥᱟᱹᱵ ᱫᱚ ᱦᱟᱨᱟ ᱟᱠᱟᱱ ᱦᱚᱲ ᱞᱟᱹᱜᱤᱫ ᱛᱮᱭᱟᱨ ᱟᱠᱟᱱᱟ᱾ ᱟᱢᱟᱜ ᱩᱢᱮᱨ 18 ᱥᱮᱨᱢᱟ ᱠᱷᱚᱱ ᱠᱚᱢ ᱠᱷᱟᱱ, ᱫᱟᱭᱟ ᱠᱟᱛᱮ ᱰᱟᱠᱴᱚᱨ ᱥᱮ ᱰᱟᱭᱮᱴᱤᱥᱤᱭᱟᱱ ᱠᱩᱞᱤᱭᱮ ᱢᱮ᱾';

  @override
  String perDay(String kcal) {
    return 'ᱫᱤᱱᱟᱹᱢ $kcal kcal';
  }

  @override
  String maintenance(String kcal) {
    return 'ᱟᱢ ᱫᱚ ᱟᱱᱫᱟᱡᱽ ᱫᱤᱱᱟᱹᱢ $kcal kcal ᱠᱷᱚᱨᱚᱪ ᱮᱫᱟᱢ᱾';
  }

  @override
  String warnFloor(String kcal) {
    return 'ᱱᱚᱣᱟ ᱮᱯ ᱫᱚ $kcal kcal ᱠᱷᱚᱱ ᱠᱚᱢ ᱴᱟᱨᱜᱮᱴ ᱵᱟᱭ ᱫᱚᱦᱚᱭᱟ᱾ ᱚᱱᱟ ᱠᱷᱚᱱ ᱠᱚᱢ ᱡᱚᱢ ᱞᱟᱹᱜᱤᱫ ᱰᱟᱠᱴᱚᱨ ᱥᱟᱶ ᱜᱟᱞᱢᱟᱨᱟᱣ ᱞᱟᱹᱠᱛᱤᱭᱟ᱾';
  }

  @override
  String get warnDeficit =>
      'ᱱᱚᱣᱟ ᱫᱚ ᱟᱢᱟᱜ ᱟᱱᱫᱟᱡᱽ ᱠᱷᱚᱨᱚᱪ ᱠᱷᱚᱱ ᱟᱹᱰᱤ ᱠᱚᱢ ᱜᱮᱭᱟ᱾ ᱵᱟᱹᱭ ᱵᱟᱹᱭ ᱛᱮ ᱠᱚᱢ ᱞᱮᱠᱷᱟᱱ ᱡᱟᱹᱥᱛᱤ ᱫᱤᱱ ᱪᱟᱞᱟᱣ ᱟᱞᱜᱟ ᱜᱮᱭᱟ᱾';

  @override
  String get warnUnderweight =>
      'ᱟᱢᱟᱜ ᱩᱥᱩᱞ ᱞᱮᱠᱟᱛᱮ ᱟᱢᱟᱜ ᱚᱡᱚᱱ ᱱᱤᱛᱚᱜ ᱜᱮ ᱠᱚᱢ ᱜᱮᱭᱟ᱾ ᱟᱨᱦᱚᱸ ᱠᱚᱢ ᱢᱟᱲᱟᱝ ᱫᱟᱭᱟ ᱠᱟᱛᱮ ᱰᱟᱠᱴᱚᱨ ᱥᱟᱶ ᱜᱟᱞᱢᱟᱨᱟᱣ ᱢᱮ᱾';

  @override
  String get notMedical =>
      'CaloLens ᱫᱚ ᱟᱱᱫᱟᱡᱽ ᱮᱢᱟᱭ, ᱰᱟᱠᱴᱚᱨᱤ ᱥᱟᱞᱦᱟ ᱫᱚ ᱵᱟᱝ᱾ ᱟᱢᱟᱜ ᱞᱟᱡ ᱨᱮ ᱜᱤᱫᱽᱨᱟᱹ ᱢᱮᱱᱟᱭ ᱠᱷᱟᱱ, ᱨᱩᱣᱟᱹ ᱦᱟᱥᱩ ᱢᱮᱱᱟᱜ ᱠᱷᱟᱱ, ᱥᱮ ᱡᱚᱢ ᱨᱮᱱᱟᱜ ᱨᱚᱜ ᱛᱟᱦᱮᱸ ᱞᱮᱱ ᱠᱷᱟᱱ, ᱫᱟᱭᱟ ᱠᱟᱛᱮ ᱢᱟᱲᱟᱝ ᱨᱮ ᱰᱟᱠᱴᱚᱨ ᱥᱮ ᱵᱟᱰᱟᱭ ᱦᱚᱲ ᱠᱩᱞᱤᱭᱮ ᱢᱮ᱾';

  @override
  String get saveGoal => 'ᱴᱟᱨᱜᱮᱴ ᱥᱟᱧᱪᱟᱣ ᱢᱮ';

  @override
  String get inUse => 'ᱪᱟᱹᱞᱩ ᱢᱮᱱᱟᱜᱼᱟ';

  @override
  String get offlineNow => 'ᱥᱩᱢᱩᱝ ᱱᱚᱣᱟ ᱯᱷᱚᱱ';

  @override
  String agreeAgain(String provider) {
    return '$provider ᱫᱚ ᱟᱢ ᱟᱨᱦᱚᱸ ᱢᱤᱫ ᱫᱷᱟᱣ ᱨᱟᱹᱡᱤᱜ ᱦᱟᱹᱵᱤᱡ ᱛᱟᱹᱝᱜᱤᱭᱟᱭ';
  }

  @override
  String get customServer => 'ᱟᱢᱟᱜ ᱱᱤᱡᱚᱨ ᱥᱟᱨᱵᱷᱟᱨ';

  @override
  String get sarvamNote => 'ᱡᱚᱛᱚ ᱠᱟᱹᱢᱤ, ᱵᱷᱟᱨᱚᱛ ᱨᱮᱱᱟᱜ ᱯᱟᱹᱨᱥᱤ ᱞᱟᱹᱜᱤᱫ ᱛᱮᱭᱟᱨ';

  @override
  String get openaiNote => 'ᱯᱷᱚᱴᱚ ᱟᱨ ᱨᱚᱲ, ᱟᱲᱟᱝ ᱛᱮ ᱯᱟᱲᱦᱟᱣ ᱵᱟᱝ';

  @override
  String get anthropicNote => 'ᱯᱷᱚᱴᱚ ᱟᱨ ᱚᱞ, ᱨᱚᱲ ᱵᱟᱝ';

  @override
  String get customNote => 'OpenAI ᱞᱮᱠᱟ ᱠᱟᱹᱢᱤᱭᱟᱱ ᱡᱟᱦᱟᱸᱱ ᱴᱷᱤᱠᱟᱹᱱᱟᱹ';

  @override
  String get sarvamData =>
      'ᱯᱷᱚᱴᱚ ᱞᱟᱹᱜᱤᱫ Sarvam ᱴᱷᱮᱱ ᱫᱚᱦᱚ ᱟᱠᱟᱱ ᱚᱯᱮᱱ ᱢᱚᱰᱮᱞ ᱠᱚ ᱵᱮᱵᱷᱟᱨᱚᱜᱼᱟ᱾ ᱴᱨᱮᱱᱤᱝ ᱵᱟᱵᱚᱛ Sarvam ᱨᱮᱱᱟᱜ ᱫᱚᱞᱤᱞ ᱠᱚ ᱨᱮ ᱢᱤᱫ ᱞᱮᱠᱟ ᱠᱟᱛᱷᱟ ᱵᱟᱹᱱᱩᱜᱼᱟ᱾ ᱯᱨᱟᱭᱵᱷᱮᱥᱤ ᱯᱚᱞᱤᱥᱤ ᱨᱮ ᱚᱞ ᱢᱮᱱᱟᱜᱼᱟ: ᱟᱢ ᱵᱟᱢ ᱢᱟᱱᱟ ᱞᱮᱠᱷᱟᱱ ᱟᱢᱟᱜ ᱰᱟᱴᱟ ᱵᱮᱵᱷᱟᱨᱚᱜᱼᱟ᱾ ᱞᱟᱭᱥᱮᱱᱥ ᱨᱮ ᱚᱞ ᱢᱮᱱᱟᱜᱼᱟ: ᱟᱢ ᱵᱟᱢ ᱨᱟᱹᱡᱤ ᱞᱮᱱ ᱠᱷᱟᱱ ᱵᱟᱝ ᱵᱮᱵᱷᱟᱨᱚᱜᱼᱟ᱾ ᱟᱢᱟᱜ Sarvam ᱮᱠᱟᱣᱩᱱᱴ ᱨᱮ ᱥᱮᱴᱤᱝ ᱧᱮᱞ ᱵᱤᱰᱟᱹᱣ ᱢᱮ᱾';

  @override
  String get openaiData =>
      'ᱟᱢᱟᱜ ᱰᱟᱴᱟ ᱛᱤᱱᱟᱹᱜ ᱫᱤᱱ ᱫᱚᱦᱚᱜᱼᱟ ᱟᱨ ᱪᱮᱫ ᱞᱮᱠᱟ ᱵᱮᱵᱷᱟᱨᱚᱜᱼᱟ, ᱚᱱᱟ ᱫᱚ OpenAI ᱨᱮᱱᱟᱜ ᱱᱤᱡᱚᱨ ᱱᱤᱭᱚᱢ ᱛᱮ ᱦᱩᱭᱩᱜᱼᱟ᱾ ᱨᱟᱹᱡᱤ ᱢᱟᱲᱟᱝ OpenAI ᱨᱮᱱᱟᱜ ᱯᱨᱟᱭᱵᱷᱮᱥᱤ ᱯᱚᱞᱤᱥᱤ ᱯᱟᱲᱦᱟᱣ ᱢᱮ᱾';

  @override
  String get anthropicData =>
      'ᱟᱢᱟᱜ ᱰᱟᱴᱟ ᱛᱤᱱᱟᱹᱜ ᱫᱤᱱ ᱫᱚᱦᱚᱜᱼᱟ ᱟᱨ ᱪᱮᱫ ᱞᱮᱠᱟ ᱵᱮᱵᱷᱟᱨᱚᱜᱼᱟ, ᱚᱱᱟ ᱫᱚ Anthropic ᱨᱮᱱᱟᱜ ᱱᱤᱡᱚᱨ ᱱᱤᱭᱚᱢ ᱛᱮ ᱦᱩᱭᱩᱜᱼᱟ᱾ ᱰᱤᱯᱷᱚᱞᱴ ᱢᱚᱰᱮᱞ ᱞᱟᱹᱜᱤᱫ ᱰᱟᱴᱟ 30 ᱢᱟᱦᱟᱸ ᱫᱚᱦᱚ ᱞᱟᱹᱠᱛᱤᱭᱟ᱾ ᱨᱟᱹᱡᱤ ᱢᱟᱲᱟᱝ Anthropic ᱨᱮᱱᱟᱜ ᱯᱨᱟᱭᱵᱷᱮᱥᱤ ᱯᱚᱞᱤᱥᱤ ᱯᱟᱲᱦᱟᱣ ᱢᱮ᱾';

  @override
  String get customData =>
      'ᱡᱟᱦᱟᱸᱭ ᱱᱚᱣᱟ ᱥᱟᱨᱵᱷᱟᱨ ᱪᱟᱞᱟᱣ ᱮᱫᱟᱭ, ᱩᱱᱤ ᱫᱚ ᱟᱢ ᱪᱮᱫ ᱮᱢ ᱠᱩᱞᱟ ᱚᱱᱟ ᱯᱟᱲᱦᱟᱣ ᱫᱟᱲᱮᱭᱟᱜᱼᱟᱭ᱾ ᱥᱩᱢᱩᱝ ᱯᱟᱹᱛᱤᱭᱟᱹᱣ ᱥᱟᱨᱵᱷᱟᱨ ᱜᱮ ᱵᱮᱵᱷᱟᱨ ᱢᱮ᱾';

  @override
  String get sendsPhoto =>
      'ᱡᱚᱢᱟᱜ ᱧᱟᱢ ᱞᱟᱹᱜᱤᱫ ᱟᱢ ᱵᱟᱪᱷᱟᱣ ᱟᱠᱟᱫ ᱡᱚᱢ ᱧᱩ ᱯᱷᱚᱴᱚ, ᱦᱩᱰᱤᱧ ᱠᱟᱛᱮ ᱟᱨ ᱡᱟᱭᱜᱟ ᱚᱪᱚᱜ ᱠᱟᱛᱮ';

  @override
  String get sendsVoice =>
      'ᱟᱲᱟᱝ ᱨᱮᱠᱚᱨᱰᱤᱝ, ᱠᱩᱞ ᱛᱟᱭᱚᱢ ᱚᱱᱟ ᱜᱷᱟᱹᱲᱤᱡ ᱜᱮ ᱱᱚᱣᱟ ᱯᱷᱚᱱ ᱢᱮᱴᱟᱣᱟᱭ';

  @override
  String get sendsNumbers =>
      'ᱟᱢ ᱪᱮᱫ ᱮᱢ ᱴᱟᱭᱤᱯᱟ ᱟᱨ ᱚᱠᱟ ᱡᱚᱢᱟᱜ ᱡᱟᱹᱥᱛᱤ ᱮᱢ ᱡᱚᱢᱟ᱾ ᱠᱷᱟᱴᱚ ᱠᱟᱛᱷᱟ ᱞᱟᱹᱜᱤᱫ: ᱥᱟᱧᱪᱟᱣ ᱟᱠᱟᱱ ᱡᱚᱢ ᱧᱩ, ᱚᱱᱟ ᱢᱟᱦᱟᱸ ᱨᱮᱱᱟᱜ ᱢᱚᱴ ᱟᱨ ᱟᱢᱟᱜ ᱴᱟᱨᱜᱮᱴ';

  @override
  String get neverSends =>
      'ᱟᱢᱟᱜ ᱚᱡᱚᱱ ᱥᱮ ᱮᱴᱟᱜ ᱢᱟᱦᱟᱸ ᱨᱮᱱᱟᱜ ᱡᱚᱢ ᱧᱩ ᱛᱤᱥ ᱦᱚᱸ ᱵᱟᱝ ᱠᱩᱞᱚᱜᱼᱟ';

  @override
  String get getKey => 'ᱪᱟᱹᱵᱤ ᱧᱟᱢ ᱢᱮ';

  @override
  String get readPrivacyPolicy => 'ᱯᱨᱟᱭᱵᱷᱮᱥᱤ ᱯᱚᱞᱤᱥᱤ';

  @override
  String get serverAddress => 'ᱥᱟᱨᱵᱷᱟᱨ ᱴᱷᱤᱠᱟᱹᱱᱟᱹ';

  @override
  String get apiKey => 'API ᱪᱟᱹᱵᱤ';

  @override
  String get apiKeyOptional => 'API ᱪᱟᱹᱵᱤ, ᱢᱮᱱᱟᱜ ᱠᱷᱟᱱ';

  @override
  String get keySaved =>
      'ᱢᱤᱫᱴᱟᱝ ᱪᱟᱹᱵᱤ ᱥᱟᱧᱪᱟᱣ ᱢᱮᱱᱟᱜᱼᱟ᱾ ᱚᱱᱟ ᱫᱚᱦᱚ ᱞᱟᱹᱜᱤᱫ ᱱᱚᱸᱰᱮ ᱠᱷᱟᱹᱞᱤ ᱫᱚᱦᱚᱭ ᱢᱮ᱾';

  @override
  String get keyStored =>
      'ᱥᱩᱢᱩᱝ ᱱᱚᱣᱟ ᱯᱷᱚᱱ ᱨᱮᱱᱟᱜ ᱨᱩᱠᱷᱤᱭᱟᱹ ᱡᱟᱭᱜᱟ ᱨᱮ ᱫᱚᱦᱚᱜᱼᱟ᱾ ᱵᱮᱵᱷᱟᱨ ᱨᱮᱱᱟᱜ ᱯᱩᱭᱥᱟᱹ ᱟᱢᱟᱜ AI ᱠᱚᱢᱯᱟᱱᱤ ᱦᱟᱛᱟᱣᱟᱭ᱾';

  @override
  String get jobPhoto => 'ᱯᱷᱚᱴᱚ';

  @override
  String get jobText => 'ᱠᱟᱛᱷᱟ';

  @override
  String get jobPhotoDecision => 'ᱯᱷᱚᱴᱚ ᱠᱷᱚᱱ ᱵᱟᱪᱷᱟᱣ';

  @override
  String get jobTextDecision => 'ᱠᱟᱛᱷᱟ ᱠᱷᱚᱱ ᱵᱟᱪᱷᱟᱣ';

  @override
  String get jobSummary => 'ᱠᱷᱟᱴᱚ ᱠᱟᱛᱷᱟ';

  @override
  String get jobSpeech => 'ᱨᱚᱲ ᱠᱷᱚᱱ ᱚᱞ';

  @override
  String get jobVoice => 'ᱟᱲᱟᱝ ᱛᱮ ᱯᱟᱲᱦᱟᱣ';

  @override
  String get adultConfirm => 'ᱤᱧᱟᱜ ᱩᱢᱮᱨ 18 ᱥᱮᱨᱢᱟ ᱥᱮ ᱵᱟᱹᱲᱛᱤ';

  @override
  String consent(String provider) {
    return 'ᱱᱚᱣᱟ ᱰᱟᱴᱟ $provider ᱴᱷᱮᱱ ᱠᱩᱞ ᱞᱟᱹᱜᱤᱫ ᱤᱧ ᱨᱟᱹᱡᱤᱜ ᱠᱟᱱᱟᱧ';
  }

  @override
  String get httpsNeeded => 'https:// ᱛᱮ ᱮᱦᱚᱵᱚᱜ ᱴᱷᱤᱠᱟᱹᱱᱟᱹ ᱮᱢ ᱢᱮ';

  @override
  String get modelNeeded =>
      'ᱱᱚᱣᱟ ᱥᱟᱨᱵᱷᱟᱨ ᱛᱟᱹᱞᱠᱟᱹ ᱵᱟᱭ ᱮᱢ ᱞᱮᱫᱟ᱾ ᱢᱚᱰᱮᱞ ᱧᱩᱛᱩᱢ ᱮᱢ ᱢᱮ᱾';

  @override
  String get keyNeeded => 'ᱟᱢᱟᱜ API ᱪᱟᱹᱵᱤ ᱮᱢ ᱢᱮ᱾';

  @override
  String get checkingKey => 'ᱪᱟᱹᱵᱤ ᱧᱮᱞ ᱵᱤᱰᱟᱹᱣᱚᱜ ᱠᱟᱱᱟ';

  @override
  String get checkAndUse => 'ᱪᱟᱹᱵᱤ ᱧᱮᱞ ᱵᱤᱰᱟᱹᱣ ᱠᱟᱛᱮ ᱵᱮᱵᱷᱟᱨ ᱢᱮ';

  @override
  String providerReady(String provider) {
    return '$provider ᱛᱮᱭᱟᱨ ᱢᱮᱱᱟᱜᱼᱟ';
  }

  @override
  String get keyRemoved => 'ᱱᱚᱣᱟ ᱯᱷᱚᱱ ᱠᱷᱚᱱ ᱪᱟᱹᱵᱤ ᱚᱪᱚᱜ ᱮᱱᱟ';

  @override
  String get removeKey => 'ᱪᱟᱹᱵᱤ ᱟᱨ ᱨᱟᱹᱡᱤ ᱚᱪᱚᱜ ᱢᱮ';

  @override
  String errorAuth(String provider) {
    return '$provider ᱪᱟᱹᱵᱤ ᱵᱟᱭ ᱦᱟᱛᱟᱣ ᱞᱮᱫᱟ᱾ ᱪᱟᱹᱵᱤ ᱯᱩᱨᱟᱹ ᱢᱮᱱᱟᱜᱼᱟ ᱟᱨ ᱱᱤᱛ ᱦᱚᱸ ᱪᱟᱹᱞᱩ ᱢᱮᱱᱟᱜᱼᱟ ᱥᱮ ᱵᱟᱝ, ᱧᱮᱞ ᱵᱤᱰᱟᱹᱣ ᱢᱮ᱾';
  }

  @override
  String errorPayment(String provider) {
    return 'ᱟᱢᱟᱜ $provider ᱮᱠᱟᱣᱩᱱᱴ ᱨᱮ ᱯᱩᱭᱥᱟᱹ ᱪᱟᱵᱟ ᱮᱱᱟ᱾';
  }

  @override
  String errorRateLimited(String provider) {
    return 'ᱟᱢᱟᱜ ᱮᱠᱟᱣᱩᱱᱴ ᱠᱷᱚᱱ $provider ᱴᱷᱮᱱ ᱟᱹᱰᱤ ᱰᱷᱮᱨ ᱨᱤᱠᱣᱮᱥᱴ ᱥᱮᱴᱮᱨᱚᱜ ᱠᱟᱱᱟ᱾ ᱢᱤᱫ ᱢᱤᱱᱤᱴ ᱛᱟᱹᱝᱜᱤ ᱠᱟᱛᱮ ᱟᱨᱦᱚᱸ ᱵᱤᱰᱟᱹᱣ ᱢᱮ᱾';
  }

  @override
  String errorModel(String provider) {
    return 'ᱮᱯ ᱨᱮ ᱵᱟᱪᱷᱟᱣ ᱟᱠᱟᱱ ᱢᱚᱰᱮᱞ $provider ᱵᱟᱭ ᱵᱟᱰᱟᱭᱟ᱾ ᱮᱴᱟᱜ ᱢᱤᱫᱴᱟᱝ ᱵᱟᱪᱷᱟᱣ ᱢᱮ᱾';
  }

  @override
  String errorRefused(String provider) {
    return '$provider ᱛᱮᱞᱟ ᱮᱢ ᱵᱟᱭ ᱨᱟᱹᱡᱤ ᱞᱮᱱᱟ᱾ ᱮᱴᱟᱜ ᱞᱮᱠᱟᱛᱮ ᱵᱤᱰᱟᱹᱣ ᱢᱮ᱾';
  }

  @override
  String get errorTooLarge =>
      'ᱱᱚᱣᱟ ᱫᱚ ᱠᱩᱞ ᱞᱟᱹᱜᱤᱫ ᱟᱹᱰᱤ ᱢᱟᱨᱟᱝ ᱜᱮᱭᱟ᱾ ᱦᱩᱰᱤᱧ ᱯᱷᱚᱴᱚ ᱵᱤᱰᱟᱹᱣ ᱢᱮ᱾';

  @override
  String errorNetwork(String provider) {
    return '$provider ᱴᱷᱮᱱ ᱵᱟᱝ ᱥᱮᱴᱮᱨ ᱞᱮᱱᱟ᱾ ᱤᱱᱴᱟᱨᱱᱮᱴ ᱧᱮᱞ ᱵᱤᱰᱟᱹᱣ ᱢᱮ᱾';
  }

  @override
  String errorTimeout(String provider) {
    return '$provider ᱛᱮᱞᱟ ᱮᱢ ᱨᱮ ᱟᱹᱰᱤ ᱵᱤᱞᱚᱢ ᱮᱱᱟ᱾ ᱟᱨᱦᱚᱸ ᱵᱤᱰᱟᱹᱣ ᱢᱮ᱾';
  }

  @override
  String get errorNoSpeech =>
      'ᱯᱷᱚᱱ ᱥᱩᱨ ᱨᱮ ᱫᱚᱦᱚ ᱠᱟᱛᱮ ᱟᱨᱦᱚᱸ ᱵᱤᱰᱟᱹᱣ ᱢᱮ, ᱥᱮ ᱟᱢᱟᱜ ᱡᱚᱢ ᱧᱩ ᱴᱟᱭᱤᱯ ᱢᱮ᱾';

  @override
  String errorBadResponse(String provider) {
    return '$provider ᱮᱢ ᱟᱠᱟᱫ ᱛᱮᱞᱟ ᱮᱯ ᱵᱟᱭ ᱵᱮᱵᱷᱟᱨ ᱫᱟᱲᱮᱭᱟᱫᱟ᱾ ᱟᱨᱦᱚᱸ ᱵᱤᱰᱟᱹᱣ ᱢᱮ᱾';
  }

  @override
  String errorServer(String provider) {
    return '$provider ᱨᱮ ᱱᱤᱛᱚᱜ ᱮᱴᱠᱮᱴᱚᱬᱮ ᱢᱮᱱᱟᱜᱼᱟ᱾ ᱛᱟᱭᱚᱢ ᱛᱮ ᱟᱨᱦᱚᱸ ᱵᱤᱰᱟᱹᱣ ᱢᱮ᱾';
  }

  @override
  String get errorNotFood => 'AI ᱱᱚᱣᱟ ᱡᱚᱢᱟᱜ ᱵᱟᱭ ᱵᱟᱰᱟᱭᱟ᱾ ᱟᱢ ᱜᱮ ᱥᱮᱞᱮᱫ ᱢᱮ᱾';

  @override
  String get errorCancelled => 'ᱵᱚᱸᱫᱚ ᱮᱱᱟ᱾';

  @override
  String get backupTitle => 'ᱵᱮᱠᱟᱯ';

  @override
  String get backupIntro =>
      'ᱨᱩᱠᱷᱤᱭᱟᱹ ᱫᱚᱦᱚ ᱥᱮ ᱱᱟᱶᱟ ᱯᱷᱚᱱ ᱨᱮ ᱤᱫᱤ ᱞᱟᱹᱜᱤᱫ ᱢᱤᱫᱴᱟᱝ ᱠᱩᱞᱩᱯ ᱟᱠᱟᱱ ᱯᱷᱟᱭᱤᱞ᱾';

  @override
  String get passphrase => 'ᱯᱟᱥᱣᱟᱨᱰ';

  @override
  String get passphraseAgain => 'ᱟᱨᱦᱚᱸ ᱚᱱᱟ ᱜᱮ';

  @override
  String passphraseShort(int count) {
    return 'ᱠᱚᱢ ᱠᱷᱚᱱ ᱠᱚᱢ $count ᱜᱚᱴᱟᱝ ᱟᱠᱷᱚᱨ ᱮᱢ ᱢᱮ᱾';
  }

  @override
  String get passphraseMismatch => 'ᱵᱟᱱᱟᱨ ᱯᱟᱥᱣᱟᱨᱰ ᱢᱤᱫ ᱞᱮᱠᱟ ᱵᱟᱝ ᱠᱟᱱᱟ᱾';

  @override
  String get passphraseNeeded => 'ᱵᱮᱠᱟᱯ ᱨᱮᱱᱟᱜ ᱯᱟᱥᱣᱟᱨᱰ ᱮᱢ ᱢᱮ᱾';

  @override
  String get passphraseWarning =>
      'ᱟᱫ ᱟᱠᱟᱱ ᱯᱟᱥᱣᱟᱨᱰ ᱚᱠᱚᱭ ᱦᱚᱸ ᱵᱟᱠᱚ ᱨᱩᱣᱟᱹᱲ ᱟᱹᱜᱩ ᱫᱟᱲᱮᱭᱟᱜᱼᱟ᱾ ᱨᱩᱠᱷᱤᱭᱟᱹ ᱡᱟᱭᱜᱟ ᱨᱮ ᱚᱞ ᱫᱚᱦᱚᱭ ᱢᱮ᱾';

  @override
  String get showPassphrase => 'ᱯᱟᱥᱣᱟᱨᱰ ᱩᱫᱩᱜ ᱢᱮ';

  @override
  String get hidePassphrase => 'ᱯᱟᱥᱣᱟᱨᱰ ᱩᱠᱩᱭ ᱢᱮ';

  @override
  String get createBackup => 'ᱯᱷᱟᱭᱤᱞ ᱥᱟᱧᱪᱟᱣ ᱢᱮ';

  @override
  String get restoreBackup => 'ᱨᱩᱣᱟᱹᱲ ᱟᱹᱜᱩᱭ ᱢᱮ';

  @override
  String get backupNotABackup =>
      'ᱱᱚᱣᱟ CaloLens ᱵᱮᱠᱟᱯ ᱫᱚ ᱵᱟᱝ ᱠᱟᱱᱟ᱾ ᱮᱴᱟᱜ ᱯᱷᱟᱭᱤᱞ ᱵᱟᱪᱷᱟᱣ ᱢᱮ᱾';

  @override
  String get backupTooNew =>
      'ᱱᱚᱣᱟ ᱵᱮᱠᱟᱯ ᱫᱚ ᱟᱨᱦᱚᱸ ᱱᱟᱶᱟ ᱵᱷᱟᱨᱥᱚᱱ ᱨᱮᱱᱟᱜ ᱠᱟᱱᱟ᱾ ᱢᱟᱲᱟᱝ CaloLens ᱟᱯᱰᱮᱴ ᱢᱮ᱾';

  @override
  String get backupWrongPassphrase =>
      'ᱯᱟᱥᱣᱟᱨᱰ ᱵᱷᱩᱞ ᱜᱮᱭᱟ, ᱥᱮ ᱯᱷᱟᱭᱤᱞ ᱵᱚᱫᱚᱞ ᱟᱠᱟᱱᱟ᱾';

  @override
  String get backupDamaged => 'ᱵᱮᱠᱟᱯ ᱵᱟᱹᱲᱤᱡ ᱟᱠᱟᱱᱟ᱾ ᱪᱮᱫ ᱦᱚᱸ ᱵᱟᱝ ᱵᱚᱫᱚᱞ ᱞᱮᱱᱟ᱾';

  @override
  String get summaries => 'ᱠᱷᱟᱴᱚ ᱠᱟᱛᱷᱟ';

  @override
  String get aiSummaries => 'AI ᱠᱷᱟᱴᱚ ᱠᱟᱛᱷᱟ';

  @override
  String get aiSummariesNote => 'ᱟᱢ ᱯᱟᱹᱠᱟᱹ ᱟᱠᱟᱫ ᱮᱞ ᱠᱷᱚᱱ ᱟᱢᱟᱜ AI ᱠᱚᱢᱯᱟᱱᱤ ᱚᱞᱟᱭ';

  @override
  String get summaryLanguage => 'ᱠᱷᱟᱴᱚ ᱠᱟᱛᱷᱟ ᱨᱮᱱᱟᱜ ᱯᱟᱹᱨᱥᱤ';

  @override
  String get foodISeeMost => 'ᱚᱠᱟ ᱡᱚᱢᱟᱜ ᱡᱟᱹᱥᱛᱤ ᱤᱧ ᱡᱚᱢᱟ';

  @override
  String get southIndian => 'ᱫᱚᱠᱷᱤᱱ ᱵᱷᱟᱨᱚᱛ ᱨᱮᱱᱟᱜ';

  @override
  String get northIndian => 'ᱩᱛᱚᱨ ᱵᱷᱟᱨᱚᱛ ᱨᱮᱱᱟᱜ';

  @override
  String get privacyAndNumbers => 'ᱯᱨᱟᱭᱵᱷᱮᱥᱤ ᱟᱨ ᱮᱞ';

  @override
  String get hideNumbers => 'ᱮᱞ ᱠᱚ ᱩᱠᱩᱭ ᱢᱮ';

  @override
  String get hideNumbersNote => 'ᱠᱮᱞᱚᱨᱤ ᱵᱟᱝ ᱧᱮᱞ ᱠᱟᱛᱮ ᱟᱢᱟᱜ ᱡᱚᱢᱟᱜ ᱚᱞ ᱢᱮ';

  @override
  String get keepPhotos => 'ᱡᱚᱢ ᱧᱩ ᱯᱷᱚᱴᱚ ᱫᱚᱦᱚᱭ ᱢᱮ';

  @override
  String get keepPhotosNote =>
      'ᱥᱩᱢᱩᱝ ᱱᱚᱣᱟ ᱯᱷᱚᱱ ᱨᱮ᱾ ᱟᱢ ᱢᱤᱢᱤᱫ ᱯᱷᱚᱴᱚ ᱢᱮᱴᱟᱣ ᱫᱟᱲᱮᱭᱟᱜᱼᱟᱢ᱾';

  @override
  String get barcodeLookup => 'ᱚᱱᱞᱟᱭᱤᱱ ᱨᱮ ᱵᱟᱨᱠᱳᱰ ᱯᱟᱱᱛᱮᱭ ᱢᱮ';

  @override
  String get barcodeLookupNote => 'ᱵᱟᱨᱠᱳᱰ ᱮᱞ Open Food Facts ᱴᱷᱮᱱ ᱠᱩᱞᱚᱜᱼᱟ';

  @override
  String get dataTitle => 'ᱰᱟᱴᱟ';

  @override
  String get aiActivity => 'AI ᱴᱷᱮᱱ ᱪᱮᱫ ᱠᱩᱞ ᱮᱱᱟ';

  @override
  String get privacyIntro =>
      'ᱱᱚᱣᱟ ᱛᱟᱹᱞᱠᱟᱹ ᱟᱢᱟᱜ ᱯᱷᱚᱱ ᱨᱮᱜᱮ ᱛᱟᱦᱮᱱᱟ᱾ ᱱᱚᱣᱟ ᱨᱮ ᱯᱷᱚᱴᱚ ᱟᱨ ᱨᱮᱠᱚᱨᱰᱤᱝ ᱵᱟᱝ ᱫᱚᱦᱚᱜᱼᱟ᱾';

  @override
  String get nothingSent => 'ᱛᱟᱹᱞᱠᱟᱹ ᱠᱷᱟᱹᱞᱤ ᱜᱮᱭᱟ᱾';

  @override
  String requests(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ᱨᱤᱠᱣᱮᱥᱴ',
      one: '$count ᱨᱤᱠᱣᱮᱥᱴ',
    );
    return '$_temp0';
  }

  @override
  String get latestRequests => 'ᱱᱮᱛᱟᱨ ᱨᱮᱱᱟᱜ ᱨᱤᱠᱣᱮᱥᱴ';

  @override
  String get failed => 'ᱵᱟᱝ ᱦᱩᱭ ᱞᱮᱱᱟ';

  @override
  String get kindPhoto => 'ᱡᱚᱢ ᱧᱩ ᱨᱮᱱᱟᱜ ᱯᱷᱚᱴᱚ';

  @override
  String get kindText => 'ᱴᱟᱭᱤᱯ ᱥᱮ ᱨᱚᱲ ᱟᱠᱟᱱ ᱠᱟᱛᱷᱟ';

  @override
  String get kindDecide => 'ᱡᱚᱢ ᱧᱩ ᱵᱟᱵᱚᱛ ᱠᱩᱠᱞᱤ';

  @override
  String get kindSummary => 'ᱠᱷᱟᱴᱚ ᱠᱟᱛᱷᱟ ᱞᱟᱹᱜᱤᱫ ᱡᱚᱢ ᱧᱩ ᱨᱮᱱᱟᱜ ᱮᱞ';

  @override
  String get kindSpeech => 'ᱟᱲᱟᱝ ᱨᱮᱠᱚᱨᱰᱤᱝ';

  @override
  String get kindVoice => 'ᱟᱲᱟᱝ ᱛᱮ ᱯᱟᱲᱦᱟᱣ ᱞᱟᱹᱜᱤᱫ ᱠᱷᱟᱴᱚ ᱠᱟᱛᱷᱟ';

  @override
  String get kindEstimate => 'ᱢᱤᱫᱴᱟᱝ ᱡᱚᱢᱟᱜ ᱨᱮᱱᱟᱜ ᱧᱩᱛᱩᱢ';

  @override
  String get deleteHistory => 'ᱱᱚᱣᱟ ᱱᱟᱜᱟᱢ ᱢᱮᱴᱟᱣ ᱢᱮ';

  @override
  String get deleteHistoryBody =>
      'ᱱᱚᱣᱟ ᱢᱮᱴᱟᱣ ᱞᱮᱠᱷᱟᱱ, AI ᱠᱚᱢᱯᱟᱱᱤ ᱴᱷᱮᱱ ᱪᱮᱫ ᱫᱚᱦᱚ ᱛᱟᱦᱮᱸ ᱫᱟᱲᱮᱭᱟᱜᱼᱟ, ᱚᱱᱟ ᱫᱚ ᱵᱟᱝ ᱢᱮᱴᱟᱣᱚᱜᱼᱟ᱾';

  @override
  String get sourcesTitle => 'ᱰᱟᱴᱟ ᱟᱨ ᱞᱟᱭᱥᱮᱱᱥ';

  @override
  String get usdaBody =>
      'ᱥᱟᱫᱷᱟᱨᱚᱬ ᱡᱚᱢᱟᱜ ᱠᱚ ᱫᱚ ᱟᱢᱮᱨᱤᱠᱟ ᱨᱮᱱᱟᱜ ᱪᱟᱥ ᱵᱤᱵᱷᱟᱜ (USDA) ᱠᱷᱚᱱ ᱧᱟᱢ ᱟᱠᱟᱱᱟ᱾ ᱱᱚᱣᱟ ᱰᱟᱴᱟ ᱯᱟᱵᱞᱤᱠ ᱰᱚᱢᱮᱱ (CC0) ᱨᱮ ᱢᱮᱱᱟᱜᱼᱟ᱾ USDA ᱱᱚᱣᱟ ᱮᱯ ᱨᱮᱱᱟᱜ ᱥᱚᱢᱚᱨᱛᱷᱚᱱ ᱵᱟᱭ ᱮᱢᱟ᱾';

  @override
  String get recipesTitle => 'CaloLens ᱨᱮᱥᱤᱯᱤ';

  @override
  String get recipesBody =>
      'ᱵᱷᱟᱨᱚᱛ ᱨᱮᱱᱟᱜ ᱤᱥᱤᱱ ᱡᱚᱢᱟᱜ ᱠᱚ ᱫᱚ ᱟᱞᱮᱭᱟᱜ ᱱᱤᱡᱚᱨ ᱨᱮᱥᱤᱯᱤ ᱟᱨ USDA ᱨᱮᱱᱟᱜ ᱥᱟᱢᱟᱱ ᱠᱷᱚᱱ ᱦᱤᱥᱟᱹᱵ ᱟᱠᱟᱱᱟ᱾ ᱱᱚᱣᱟ ᱠᱚ ᱫᱚ ᱯᱩᱭᱞᱩ ᱠᱷᱚᱥᱲᱟ ᱠᱟᱱᱟ, ᱱᱤᱛ ᱦᱟᱹᱵᱤᱡ ᱚᱠᱚᱭ ᱦᱚᱸ ᱡᱚᱠᱷᱟ ᱠᱟᱛᱮ ᱵᱟᱠᱚ ᱧᱮᱞ ᱵᱤᱰᱟᱹᱣ ᱟᱠᱟᱫᱟ᱾ ᱟᱢᱟᱜ ᱤᱥᱤᱱ ᱟᱹᱰᱤ ᱯᱷᱟᱨᱟᱠ ᱦᱩᱭ ᱫᱟᱲᱮᱭᱟᱜᱼᱟ, ᱡᱚᱛᱚ ᱠᱷᱚᱱ ᱡᱟᱹᱥᱛᱤ ᱥᱩᱱᱩᱢ ᱨᱮ᱾';

  @override
  String get offBody =>
      'ᱥᱠᱮᱱ ᱟᱠᱟᱱ ᱡᱤᱱᱤᱥ ᱠᱚ ᱫᱚ Open Food Facts ᱟᱨ ᱚᱱᱟ ᱨᱮᱱ ᱵᱷᱚᱞᱮᱱᱴᱤᱭᱟᱨ ᱠᱚ ᱴᱷᱮᱱ ᱠᱷᱚᱱ ᱧᱟᱢ ᱟᱠᱟᱱᱟ, ᱚᱯᱮᱱ ᱰᱟᱴᱟᱵᱮᱥ ᱞᱟᱭᱥᱮᱱᱥ (ODbL) ᱞᱟᱛᱟᱨ ᱨᱮ᱾ ᱱᱚᱣᱟ ᱠᱚ ᱮᱴᱟᱜ ᱡᱚᱢᱟᱜ ᱠᱷᱚᱱ ᱡᱩᱫᱟᱹ ᱫᱚᱦᱚᱜᱼᱟ᱾';

  @override
  String get rangesTitle => 'ᱠᱮᱞᱚᱨᱤ ᱨᱮᱱᱟᱜ ᱠᱚᱢᱼᱵᱟᱹᱲᱛᱤ ᱵᱟᱵᱚᱛ';

  @override
  String get rangesBody =>
      'ᱡᱚᱢ ᱧᱩ ᱧᱮᱞ ᱵᱤᱰᱟᱹᱣ ᱡᱚᱠᱷᱮᱡ ᱚᱠᱟ ᱠᱚᱢᱼᱵᱟᱹᱲᱛᱤ ᱮᱢ ᱧᱮᱞᱟ, ᱚᱱᱟ ᱫᱚ ᱟᱱᱫᱟᱡᱽ ᱛᱮ ᱢᱟᱱᱟᱣ ᱟᱠᱟᱱᱟ, ᱱᱟᱯ ᱟᱠᱟᱱ ᱵᱷᱩᱞ ᱫᱚ ᱵᱟᱝ: ᱡᱚᱠᱷᱟ ᱟᱠᱟᱱ ᱡᱚᱢᱟᱜ ᱞᱟᱹᱜᱤᱫ ᱟᱱᱫᱟᱡᱽ 10%, ᱚᱲᱟᱜ ᱨᱮᱱᱟᱜ ᱱᱟᱯ ᱞᱟᱹᱜᱤᱫ 20%, ᱴᱟᱭᱤᱯ ᱥᱮ ᱨᱚᱲ ᱟᱠᱟᱱ ᱯᱚᱨᱤᱢᱟᱬ ᱞᱟᱹᱜᱤᱫ 25% ᱟᱨ ᱯᱷᱚᱴᱚ ᱞᱟᱹᱜᱤᱫ 35%᱾';

  @override
  String databaseVersion(String version) {
    return 'ᱡᱚᱢᱟᱜ ᱰᱟᱴᱟᱵᱮᱥ $version';
  }

  @override
  String get softwareLicences => 'ᱥᱚᱯᱷᱴᱣᱮᱨ ᱞᱟᱭᱥᱮᱱᱥ';

  @override
  String get legalese => 'AGPL-3.0 ᱞᱟᱭᱥᱮᱱᱥ ᱞᱟᱛᱟᱨ ᱨᱮ ᱯᱷᱨᱤ ᱥᱚᱯᱷᱴᱣᱮᱨ᱾';

  @override
  String get welcomeTitle => 'ᱨᱚᱲ ᱢᱮ᱾\nᱯᱷᱚᱴᱚᱭ ᱢᱮ᱾';

  @override
  String get welcomeBody =>
      'ᱵᱷᱟᱨᱚᱛ ᱟᱨ ᱮᱴᱟᱜ ᱡᱚᱢ ᱧᱩ ᱨᱮᱱᱟᱜ ᱠᱮᱞᱚᱨᱤ, ᱱᱚᱣᱟ ᱯᱷᱚᱱ ᱨᱮ ᱮᱱᱠᱨᱤᱯᱴ ᱠᱟᱛᱮ᱾ ᱮᱠᱟᱣᱩᱱᱴ ᱵᱟᱹᱱᱩᱜᱼᱟ, CaloLens ᱥᱟᱨᱵᱷᱟᱨ ᱦᱚᱸ ᱵᱟᱹᱱᱩᱜᱼᱟ᱾';

  @override
  String get quickMatch => 'ᱞᱚᱜᱚᱱ ᱧᱟᱢ';

  @override
  String get quickMatchBody =>
      'ᱵᱮᱜᱚᱨ AI ᱠᱚᱢᱯᱟᱱᱤ ᱟᱨ ᱵᱮᱜᱚᱨ ᱤᱱᱴᱟᱨᱱᱮᱴ ᱛᱮ, ᱱᱚᱣᱟ ᱯᱷᱚᱱ ᱨᱮᱜᱮ ᱯᱷᱚᱴᱚ ᱠᱷᱚᱱ ᱤᱥᱤᱱ ᱡᱚᱢᱟᱜ ᱩᱫᱩᱜᱟᱭ᱾ ᱴᱷᱤᱠ ᱡᱚᱢᱟᱜ ᱟᱨ ᱯᱚᱨᱤᱢᱟᱬ ᱟᱢ ᱮᱢ ᱵᱟᱪᱷᱟᱣᱟ᱾';

  @override
  String get quickMatchAskBody =>
      'ᱯᱷᱟᱭᱤᱞ ᱫᱚ Hugging Face ᱠᱷᱚᱱ ᱦᱤᱡᱩᱜᱼᱟ ᱟᱨ ᱟᱢᱟᱜ ᱯᱷᱚᱱ ᱨᱮ ᱚᱱᱟ ᱜᱟᱱ ᱡᱟᱭᱜᱟ ᱜᱮ ᱞᱟᱹᱠᱛᱤᱭᱟ᱾ ᱟᱢᱟᱜ ᱰᱟᱴᱟ ᱠᱚᱢ ᱠᱷᱟᱱ Wi-⁠Fi ᱵᱮᱵᱷᱟᱨ ᱢᱮ᱾';

  @override
  String get quickMatchFailed =>
      'ᱰᱟᱣᱱᱞᱳᱰ ᱵᱚᱸᱫᱚ ᱮᱱᱟ᱾ ᱤᱱᱴᱟᱨᱱᱮᱴ ᱧᱮᱞ ᱵᱤᱰᱟᱹᱣ ᱢᱮ, ᱚᱱᱟ ᱛᱟᱭᱚᱢ ᱚᱠᱟ ᱨᱮ ᱵᱚᱸᱫᱚ ᱮᱱᱟ ᱚᱸᱰᱮ ᱠᱷᱚᱱ ᱪᱟᱞᱟᱣ ᱢᱮ᱾';

  @override
  String quickMatchRemove(int mb) {
    return 'ᱚᱪᱚᱜ ᱢᱮ ($mb MB)';
  }

  @override
  String get quickMatchUse => 'ᱱᱚᱣᱟ ᱯᱷᱚᱱ ᱨᱮ ᱩᱫᱩᱜ ᱢᱮ';

  @override
  String get quickMatchPick => 'ᱚᱠᱟ ᱠᱟᱱᱟ?';

  @override
  String get quickMatchBroken =>
      'ᱞᱚᱜᱚᱱ ᱧᱟᱢ ᱱᱚᱣᱟ ᱯᱷᱚᱱ ᱨᱮ ᱵᱟᱝ ᱠᱟᱹᱢᱤ ᱞᱮᱫᱟ᱾ ᱚᱱᱟ ᱵᱚᱫᱚᱞ ᱡᱚᱢᱟᱜ ᱯᱟᱱᱛᱮᱭ ᱢᱮ᱾';

  @override
  String get quickMatchSource =>
      'ᱯᱷᱚᱴᱚ ᱠᱷᱚᱱ ᱡᱚᱢᱟᱜ ᱩᱫᱩᱜ ᱞᱟᱹᱜᱤᱫ Google ᱨᱮᱱᱟᱜ SigLIP 2 ᱵᱮᱵᱷᱟᱨᱚᱜᱼᱟ᱾ ᱚᱱᱟ ᱫᱚ litert-community ᱯᱷᱚᱱ ᱞᱟᱹᱜᱤᱫ ᱵᱚᱫᱚᱞ ᱟᱠᱟᱫᱟ, Apache 2.0 ᱞᱟᱭᱥᱮᱱᱥ ᱞᱟᱛᱟᱨ ᱨᱮ᱾';

  @override
  String downloaded(int percent, int mb) {
    return '$mb MB ᱨᱮᱱᱟᱜ $percent%';
  }

  @override
  String get startFailedTitle => 'ᱟᱢᱟᱜ ᱰᱟᱭᱨᱤ ᱵᱟᱝ ᱡᱷᱤᱡ ᱞᱮᱱᱟ';

  @override
  String get startFailed =>
      'ᱮᱯ ᱨᱮᱱᱟᱜ ᱰᱟᱴᱟ ᱡᱷᱤᱡ ᱡᱚᱠᱷᱮᱡ ᱮᱴᱠᱮᱴᱚᱬᱮ ᱦᱩᱭ ᱮᱱᱟ᱾ ᱟᱢᱟᱜ ᱰᱟᱭᱨᱤ ᱵᱟᱝ ᱵᱚᱫᱚᱞ ᱟᱠᱟᱱᱟ᱾';

  @override
  String get startKeyLost =>
      'ᱟᱢᱟᱜ ᱰᱟᱭᱨᱤ ᱡᱷᱤᱡ ᱨᱮᱱᱟᱜ ᱪᱟᱹᱵᱤ ᱵᱟᱹᱱᱩᱜᱼᱟ ᱥᱮ ᱵᱟᱝ ᱢᱤᱞᱟᱹᱣᱚᱜ ᱠᱟᱱᱟ᱾ ᱛᱤᱥ ᱛᱤᱥ ᱯᱷᱚᱱ ᱵᱚᱸᱫᱚ ᱠᱟᱛᱮ ᱟᱨᱦᱚᱸ ᱪᱟᱹᱞᱩ ᱞᱮᱠᱷᱟᱱ ᱴᱷᱤᱠᱚᱜᱼᱟ᱾ ᱟᱢᱟᱜ ᱰᱟᱭᱨᱤ ᱯᱷᱟᱭᱤᱞ ᱵᱟᱝ ᱵᱚᱫᱚᱞ ᱟᱠᱟᱱᱟ᱾';

  @override
  String get startOver => 'ᱱᱟᱶᱟ ᱰᱟᱭᱨᱤ ᱮᱦᱚᱵ ᱢᱮ';

  @override
  String get startOverTitle => 'ᱱᱟᱶᱟ ᱰᱟᱭᱨᱤ ᱮᱢ ᱮᱦᱚᱵᱟ?';

  @override
  String get startOverBody =>
      'ᱢᱟᱨᱮ ᱰᱟᱭᱨᱤ ᱫᱚ ᱢᱤᱫ ᱥᱮᱡ ᱨᱮ ᱫᱚᱦᱚᱜᱼᱟ, ᱵᱟᱝ ᱢᱮᱴᱟᱣᱚᱜᱼᱟ, ᱢᱮᱱᱠᱷᱟᱱ ᱮᱯ ᱚᱱᱟ ᱟᱨ ᱵᱟᱭ ᱯᱟᱲᱦᱟᱣ ᱫᱟᱲᱮᱭᱟᱜᱼᱟ᱾ ᱟᱢ ᱴᱷᱮᱱ ᱵᱮᱠᱟᱯ ᱯᱷᱟᱭᱤᱞ ᱢᱮᱱᱟᱜ ᱠᱷᱟᱱ, ᱱᱟᱶᱟ ᱰᱟᱭᱨᱤ ᱨᱮ ᱚᱱᱟ ᱨᱩᱣᱟᱹᱲ ᱟᱹᱜᱩ ᱫᱟᱲᱮᱭᱟᱜᱼᱟᱢ᱾';

  @override
  String get addAgain => 'ᱟᱨᱦᱚᱸ ᱥᱮᱞᱮᱫ ᱢᱮ';

  @override
  String addedMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ᱡᱚᱢᱟᱜ ᱥᱮᱞᱮᱫ ᱮᱱᱟ',
      one: '$count ᱡᱚᱢᱟᱜ ᱥᱮᱞᱮᱫ ᱮᱱᱟ',
    );
    return '$_temp0';
  }

  @override
  String addTo(String slot) {
    return '$slot ᱨᱮ ᱥᱮᱞᱮᱫ ᱢᱮ';
  }

  @override
  String chosen(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ᱡᱚᱢᱟᱜ',
      one: '$count ᱡᱚᱢᱟᱜ',
    );
    return '$_temp0';
  }

  @override
  String lessOf(String food) {
    return '$food ᱠᱚᱢ ᱢᱮ';
  }

  @override
  String moreOf(String food) {
    return '$food ᱵᱟᱹᱲᱛᱤᱭ ᱢᱮ';
  }

  @override
  String quickAdd(String food) {
    return '$food ᱥᱮᱞᱮᱫ ᱢᱮ';
  }

  @override
  String quickRemove(String food) {
    return '$food ᱚᱪᱚᱜ ᱢᱮ';
  }

  @override
  String get chooseDay => 'ᱢᱤᱫ ᱢᱟᱦᱟᱸ ᱵᱟᱪᱷᱟᱣ ᱢᱮ';

  @override
  String dayLogged(String day) {
    return '$day, ᱚᱞ ᱢᱮᱱᱟᱜᱼᱟ';
  }

  @override
  String get setGoalNote => 'ᱡᱚᱛᱚ ᱢᱟᱦᱟᱸ ᱴᱟᱨᱜᱮᱴ ᱥᱟᱶ ᱛᱩᱞᱟᱹ ᱧᱮᱞ ᱢᱮ';

  @override
  String get tryExample => 'ᱱᱚᱣᱟ ᱠᱚ ᱠᱷᱚᱱ ᱢᱤᱫᱴᱟᱝ ᱵᱤᱰᱟᱹᱣ ᱢᱮ';

  @override
  String get example1 => '2 ᱤᱰᱞᱤ ᱟᱨ ᱥᱟᱢᱵᱟᱨ';

  @override
  String get example2 => 'ᱫᱟᱞ ᱟᱨ 2 ᱨᱩᱴᱤ';

  @override
  String get example3 => '1 ᱯᱞᱮᱴ ᱪᱤᱠᱮᱱ ᱵᱤᱨᱭᱟᱱᱤ';

  @override
  String get log => 'ᱚᱞ ᱢᱮ';

  @override
  String ofGrams(String grams) {
    return '$grams g ᱨᱮ';
  }

  @override
  String get eatenToday => 'kcal ᱛᱮᱦᱮᱧ ᱡᱚᱢ ᱟᱠᱟᱱᱟ';

  @override
  String get eatenThen => 'kcal ᱡᱚᱢ ᱟᱠᱟᱱᱟ';

  @override
  String kcalLeft(String kcal) {
    return '$kcal kcal ᱥᱟᱨᱮᱡ ᱢᱮᱱᱟᱜᱼᱟ';
  }

  @override
  String kcalOver(String kcal) {
    return '$kcal kcal ᱵᱟᱹᱲᱛᱤ';
  }

  @override
  String goalOf(String kcal) {
    return 'ᱴᱟᱨᱜᱮᱴ $kcal';
  }

  @override
  String get offlineChoice => 'ᱥᱩᱢᱩᱝ ᱱᱚᱣᱟ ᱯᱷᱚᱱ';

  @override
  String get offlineChoiceNote =>
      'ᱪᱮᱫ ᱦᱚᱸ ᱵᱟᱝ ᱠᱩᱞᱚᱜᱼᱟ᱾ ᱴᱟᱭᱤᱯ, ᱯᱟᱱᱛᱮ ᱥᱮ ᱥᱠᱮᱱ ᱢᱮ';

  @override
  String get aiOff => 'AI ᱵᱚᱸᱫᱚ ᱢᱮᱱᱟᱜᱼᱟ';

  @override
  String nowInUse(String provider) {
    return '$provider ᱪᱟᱹᱞᱩ ᱢᱮᱱᱟᱜᱼᱟ';
  }

  @override
  String whatItGets(String provider) {
    return '$provider ᱪᱮᱫ ᱧᱟᱢᱟᱭ';
  }

  @override
  String get whatServerGets => 'ᱟᱢᱟᱜ ᱥᱟᱨᱵᱷᱟᱨ ᱪᱮᱫ ᱧᱟᱢᱟᱭ';

  @override
  String get yourKey => 'ᱟᱢᱟᱜ ᱪᱟᱹᱵᱤ';

  @override
  String get yourServer => 'ᱟᱢᱟᱜ ᱥᱟᱨᱵᱷᱟᱨ';

  @override
  String get paste => 'ᱯᱮᱥᱴ ᱢᱮ';

  @override
  String get nothingToPaste =>
      'ᱯᱮᱥᱴ ᱞᱟᱹᱜᱤᱫ ᱪᱮᱫ ᱦᱚᱸ ᱵᱟᱹᱱᱩᱜᱼᱟ᱾ ᱢᱟᱲᱟᱝ ᱟᱢᱟᱜ ᱪᱟᱹᱵᱤ ᱠᱚᱯᱤᱭ ᱢᱮ᱾';

  @override
  String get showKey => 'ᱪᱟᱹᱵᱤ ᱩᱫᱩᱜ ᱢᱮ';

  @override
  String get hideKey => 'ᱪᱟᱹᱵᱤ ᱩᱠᱩᱭ ᱢᱮ';

  @override
  String get modelName => 'ᱢᱚᱰᱮᱞ ᱧᱩᱛᱩᱢ';

  @override
  String get modelNameHelp =>
      'ᱟᱢᱟᱜ ᱥᱟᱨᱵᱷᱟᱨ ᱨᱮᱱᱟᱜ ᱛᱟᱹᱞᱠᱟᱹ ᱠᱷᱚᱱ ᱵᱟᱪᱷᱟᱣ ᱞᱟᱹᱜᱤᱫ ᱱᱚᱸᱰᱮ ᱠᱷᱟᱹᱞᱤ ᱫᱚᱦᱚᱭ ᱢᱮ';

  @override
  String get checkAndSave => 'ᱧᱮᱞ ᱵᱤᱰᱟᱹᱣ ᱠᱟᱛᱮ ᱥᱟᱧᱪᱟᱣ ᱢᱮ';

  @override
  String get tickBoth => 'ᱞᱟᱦᱟ ᱞᱟᱹᱜᱤᱫ ᱵᱟᱱᱟᱨ ᱵᱚᱠᱥ ᱨᱮ ᱴᱤᱠ ᱢᱮ';

  @override
  String get startDiary => 'ᱤᱧᱟᱜ ᱰᱟᱭᱨᱤ ᱮᱦᱚᱵ ᱢᱮ';

  @override
  String get connectSarvam => 'ᱯᱷᱚᱴᱚ ᱟᱨ ᱨᱚᱲ ᱞᱟᱹᱜᱤᱫ AI';

  @override
  String get connectSarvamNote => 'ᱢᱚᱱᱮ ᱠᱷᱟᱱ, Sarvam AI ᱪᱟᱹᱵᱤ ᱥᱟᱶ';

  @override
  String get previewLabel =>
      'ᱰᱟᱭᱨᱤ ᱨᱮᱱᱟᱜ ᱱᱟᱢᱩᱱᱟ: ᱛᱮᱦᱮᱧ 615 kcal ᱡᱚᱢ ᱟᱠᱟᱱᱟ, ᱥᱮᱛᱟᱜ ᱡᱚᱢ ᱟᱨ ᱛᱤᱠᱤᱱ ᱡᱚᱢ ᱥᱟᱶ᱾ ᱟᱲᱮ ᱯᱟᱥᱮ ᱨᱮ ᱥᱴᱤᱠᱟᱨ ᱠᱚ ᱨᱮ ᱚᱞ ᱢᱮᱱᱟᱜᱼᱟ: 2 ᱤᱰᱞᱤ, ᱫᱟᱞ ᱟᱨ ᱫᱟᱠᱟ, ᱯᱞᱟᱥ 118 kcal᱾';

  @override
  String get previewBreakfast => 'ᱤᱰᱞᱤ, ᱥᱟᱢᱵᱟᱨ';

  @override
  String get previewLunch => 'ᱫᱟᱞ ᱛᱟᱲᱠᱟ, ᱫᱟᱠᱟ';

  @override
  String get previewSay => '2 ᱤᱰᱞᱤ';

  @override
  String get previewSnap => 'ᱫᱟᱞ ᱟᱨ ᱫᱟᱠᱟ';

  @override
  String get previewAdd => '+118 kcal';

  @override
  String get quickMatchOffer => 'ᱯᱷᱚᱴᱚ ᱠᱷᱚᱱ ᱤᱥᱤᱱ ᱡᱚᱢᱟᱜ, ᱵᱮᱜᱚᱨ ᱤᱱᱴᱟᱨᱱᱮᱴ ᱛᱮ';

  @override
  String get quickMatchOn => 'ᱛᱮᱭᱟᱨ ᱢᱮᱱᱟᱜᱼᱟ, ᱵᱮᱜᱚᱨ ᱤᱱᱴᱟᱨᱱᱮᱴ ᱛᱮ ᱠᱟᱹᱢᱤᱭᱟ';

  @override
  String get quickMatchStopped => 'ᱵᱟᱝ ᱪᱟᱵᱟ ᱟᱠᱟᱱᱟ';

  @override
  String downloadSize(int mb) {
    return '$mb MB ᱰᱟᱣᱱᱞᱳᱰ ᱢᱮ';
  }

  @override
  String get continueDownload => 'ᱰᱟᱣᱱᱞᱳᱰ ᱪᱟᱞᱟᱣ ᱢᱮ';

  @override
  String get quickMatchRemoveTitle => 'ᱞᱚᱜᱚᱱ ᱧᱟᱢ ᱮᱢ ᱚᱪᱚᱜᱼᱟ?';

  @override
  String quickMatchRemoveBody(int mb) {
    return 'ᱟᱨᱦᱚᱸ ᱵᱮᱵᱷᱟᱨ ᱞᱟᱹᱜᱤᱫ $mb MB ᱟᱨᱦᱚᱸ ᱰᱟᱣᱱᱞᱳᱰ ᱞᱟᱹᱠᱛᱤᱭᱟ᱾';
  }

  @override
  String get whatDidYouEat => 'ᱪᱮᱫ ᱮᱢ ᱡᱚᱢ ᱠᱮᱫᱟ?';

  @override
  String get typeHint => 'ᱥᱮ ᱴᱟᱭᱤᱯ ᱢᱮ, ᱡᱮᱞᱮᱠᱟ 3 ᱫᱚᱥᱟ ᱟᱨ ᱪᱟᱴᱱᱤ';

  @override
  String get speakReady => 'ᱚᱛᱟ ᱠᱟᱛᱮ ᱨᱚᱲ ᱢᱮ';

  @override
  String get speakReadyNote => 'ᱪᱮᱫ ᱮᱢ ᱡᱚᱢ ᱠᱮᱫᱟ, ᱟᱢᱟᱜ ᱯᱟᱹᱨᱥᱤ ᱛᱮ ᱞᱟᱹᱭ ᱢᱮ';

  @override
  String secondsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ᱥᱮᱠᱮᱱᱰ ᱥᱟᱨᱮᱡ ᱢᱮᱱᱟᱜᱼᱟ',
      one: '$count ᱥᱮᱠᱮᱱᱰ ᱥᱟᱨᱮᱡ ᱢᱮᱱᱟᱜᱼᱟ',
    );
    return '$_temp0';
  }

  @override
  String get writingDown => 'ᱚᱞᱚᱜ ᱠᱟᱱᱟ';

  @override
  String get speakInstead => 'ᱚᱱᱟ ᱵᱚᱫᱚᱞ ᱨᱚᱲ ᱢᱮ';

  @override
  String get speakSetUp => 'ᱟᱢᱟᱜ ᱡᱚᱢ ᱧᱩ ᱨᱚᱲ ᱛᱮ ᱞᱟᱹᱭ ᱢᱮ';

  @override
  String get speakAgain => 'ᱟᱨᱦᱚᱸ ᱨᱚᱲ ᱢᱮ';

  @override
  String get noMicrophone => 'ᱢᱟᱭᱤᱠ ᱵᱚᱸᱫᱚ ᱢᱮᱱᱟᱜᱼᱟ';

  @override
  String get photoTipTitle => 'ᱯᱩᱨᱟᱹ ᱯᱞᱮᱴ ᱯᱷᱚᱴᱚ ᱨᱮ ᱟᱹᱜᱩᱭ ᱢᱮ';

  @override
  String get photoLoading => 'ᱛᱮᱭᱟᱨᱚᱜ ᱠᱟᱱᱟ';

  @override
  String get otherPhoto => 'ᱮᱴᱟᱜ ᱯᱷᱚᱴᱚ ᱵᱟᱪᱷᱟᱣ ᱢᱮ';

  @override
  String get newPhoto => 'ᱱᱟᱶᱟ ᱯᱷᱚᱴᱚ ᱛᱩᱞ ᱢᱮ';

  @override
  String get photoReaders => 'ᱟᱢᱟᱜ ᱯᱷᱚᱴᱚ ᱚᱠᱚᱭ ᱯᱟᱲᱦᱟᱣᱟᱭ?';

  @override
  String get photoAi => 'ᱢᱤᱫᱴᱟᱝ AI ᱠᱚᱢᱯᱟᱱᱤ';

  @override
  String get photoAiNote =>
      'ᱡᱚᱛᱚ ᱡᱚᱢᱟᱜ ᱟᱨ ᱚᱱᱟ ᱨᱮᱱᱟᱜ ᱯᱚᱨᱤᱢᱟᱬ ᱧᱟᱢᱟᱭ᱾ ᱟᱢᱟᱜ ᱱᱤᱡᱚᱨ ᱪᱟᱹᱵᱤ ᱞᱟᱹᱠᱛᱤᱭᱟ᱾';

  @override
  String get searchTheFood => 'ᱡᱚᱢᱟᱜ ᱯᱟᱱᱛᱮᱭ ᱢᱮ';

  @override
  String get noneOfThese => 'ᱱᱚᱣᱟ ᱠᱚ ᱨᱮ ᱵᱟᱹᱱᱩᱜᱼᱟ? ᱯᱟᱱᱛᱮᱭ ᱢᱮ';

  @override
  String get noFoodTitle => 'ᱡᱚᱢᱟᱜ ᱵᱟᱝ ᱧᱟᱢ ᱞᱮᱱᱟ';

  @override
  String get cameraClosed => 'ᱠᱮᱢᱨᱟ ᱵᱟᱝ ᱡᱷᱤᱡ ᱞᱮᱱᱟ';

  @override
  String get pointAtBarcode => 'ᱠᱮᱢᱨᱟ ᱵᱟᱨᱠᱳᱰ ᱥᱮᱡ ᱫᱚᱦᱚᱭ ᱢᱮ';

  @override
  String get lookingUp => 'ᱯᱟᱱᱛᱮᱜ ᱠᱟᱱᱟ';

  @override
  String get chooseAmount => 'ᱯᱚᱨᱤᱢᱟᱬ ᱵᱟᱪᱷᱟᱣ ᱢᱮ';

  @override
  String get cameraStarting => 'ᱠᱮᱢᱨᱟ ᱮᱦᱚᱵᱚᱜ ᱠᱟᱱᱟ';

  @override
  String get scannerDenied =>
      'CaloLens ᱫᱚ ᱠᱮᱢᱨᱟ ᱵᱮᱵᱷᱟᱨ ᱨᱮᱱᱟᱜ ᱟᱹᱱᱩᱢᱚᱛᱤ ᱵᱟᱭ ᱧᱟᱢ ᱟᱠᱟᱫᱟ᱾ ᱯᱷᱚᱱ ᱥᱮᱴᱤᱝ ᱨᱮ ᱟᱹᱱᱩᱢᱚᱛᱤ ᱮᱢ ᱢᱮ, ᱥᱮ ᱮᱞ ᱴᱟᱭᱤᱯ ᱢᱮ᱾';

  @override
  String get scannerFailed => 'ᱟᱨᱦᱚᱸ ᱵᱤᱰᱟᱹᱣ ᱢᱮ, ᱥᱮ ᱮᱞ ᱴᱟᱭᱤᱯ ᱢᱮ᱾';

  @override
  String get lightOn => 'ᱢᱟᱨᱥᱟᱞ ᱪᱟᱹᱞᱩᱭ ᱢᱮ';

  @override
  String get lightOff => 'ᱢᱟᱨᱥᱟᱞ ᱵᱚᱸᱫᱚᱭ ᱢᱮ';

  @override
  String get barcodeDigits => '8 ᱠᱷᱚᱱ 14 ᱜᱚᱴᱟᱝ ᱮᱞ';

  @override
  String get barcodeNotFoundTitle => 'ᱵᱟᱝ ᱧᱟᱢ ᱞᱮᱱᱟ';

  @override
  String get barcodeNoValues => 'ᱮᱞ ᱠᱚ ᱵᱟᱹᱱᱩᱜᱼᱟ';

  @override
  String get barcodeOffTitle => 'ᱚᱱᱞᱟᱭᱤᱱ ᱯᱟᱱᱛᱮ ᱵᱚᱸᱫᱚ ᱢᱮᱱᱟᱜᱼᱟ';

  @override
  String get barcodeTurnOn => 'ᱪᱟᱹᱞᱩ ᱠᱟᱛᱮ ᱯᱟᱱᱛᱮᱭ ᱢᱮ';

  @override
  String get failedKey => 'ᱪᱟᱹᱵᱤ ᱵᱟᱝ ᱠᱟᱹᱢᱤ ᱮᱫᱟ';

  @override
  String get failedCredit => 'ᱯᱩᱭᱥᱟᱹ ᱪᱟᱵᱟ ᱮᱱᱟ';

  @override
  String get failedBusy => 'ᱟᱹᱰᱤ ᱰᱷᱮᱨ ᱨᱤᱠᱣᱮᱥᱴ';

  @override
  String get failedModel => 'ᱢᱚᱰᱮᱞ ᱵᱟᱝ ᱩᱨᱩᱢ ᱞᱮᱱᱟ';

  @override
  String get failedNetwork => 'ᱤᱱᱴᱟᱨᱱᱮᱴ ᱵᱟᱹᱱᱩᱜᱼᱟ';

  @override
  String get failedSlow => 'ᱟᱹᱰᱤ ᱵᱤᱞᱚᱢ ᱮᱱᱟ';

  @override
  String get failedSpeech => 'ᱪᱮᱫ ᱨᱚᱲ ᱦᱚᱸ ᱵᱟᱝ ᱟᱸᱡᱚᱢ ᱞᱮᱱᱟ';

  @override
  String get failedOther => 'ᱱᱚᱣᱟ ᱵᱟᱝ ᱦᱩᱭ ᱞᱮᱱᱟ';

  @override
  String quickMatchNote(int mb) {
    return 'ᱵᱮᱜᱚᱨ AI ᱟᱨ ᱵᱮᱜᱚᱨ ᱤᱱᱴᱟᱨᱱᱮᱴ ᱛᱮ, ᱱᱚᱣᱟ ᱯᱷᱚᱱ ᱨᱮᱜᱮ ᱤᱥᱤᱱ ᱡᱚᱢᱟᱜ ᱩᱫᱩᱜᱟᱭ᱾ $mb MB᱾';
  }

  @override
  String get quickMatchLooking => 'ᱱᱚᱣᱟ ᱯᱷᱚᱱ ᱨᱮ ᱯᱟᱱᱛᱮᱜ ᱠᱟᱱᱟ';

  @override
  String get kcalInMeal => 'kcal ᱱᱚᱣᱟ ᱡᱚᱢ ᱧᱩ ᱨᱮ';

  @override
  String foodsInMeal(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ᱡᱚᱢᱟᱜ ᱱᱚᱣᱟ ᱡᱚᱢ ᱧᱩ ᱨᱮ',
      one: 'ᱡᱚᱢᱟᱜ ᱱᱚᱣᱟ ᱡᱚᱢ ᱧᱩ ᱨᱮ',
    );
    return '$_temp0';
  }

  @override
  String get foods => 'ᱡᱚᱢᱟᱜ ᱠᱚ';

  @override
  String get mealNotSaved => 'ᱡᱚᱢ ᱧᱩ ᱵᱟᱝ ᱥᱟᱧᱪᱟᱣ ᱞᱮᱱᱟ';

  @override
  String get changesNotSaved => 'ᱵᱚᱫᱚᱞ ᱠᱚ ᱵᱟᱝ ᱥᱟᱧᱪᱟᱣ ᱞᱮᱱᱟ';

  @override
  String get saveFailed => 'ᱡᱚᱢ ᱧᱩ ᱵᱟᱝ ᱥᱟᱧᱪᱟᱣ ᱞᱮᱱᱟ᱾ ᱟᱨᱦᱚᱸ ᱵᱤᱰᱟᱹᱣ ᱢᱮ᱾';

  @override
  String fatNote(String level) {
    return 'ᱥᱩᱱᱩᱢ ᱥᱮ ᱜᱷᱤ: $level';
  }

  @override
  String ourGuess(String amount) {
    return 'ᱟᱞᱮᱭᱟᱜ ᱟᱱᱫᱟᱡᱽ: $amount';
  }

  @override
  String get otherAmount => 'ᱮᱴᱟᱜ';

  @override
  String get noFoodsLeft =>
      'ᱱᱚᱣᱟ ᱡᱚᱢ ᱧᱩ ᱠᱷᱟᱹᱞᱤ ᱜᱮᱭᱟ᱾ ᱥᱟᱧᱪᱟᱣ ᱞᱟᱹᱜᱤᱫ ᱢᱤᱫᱴᱟᱝ ᱡᱚᱢᱟᱜ ᱥᱮᱞᱮᱫ ᱢᱮ᱾';

  @override
  String get searchFood => 'ᱚᱱᱟ ᱯᱟᱱᱛᱮᱭ ᱢᱮ';

  @override
  String kcalFrom(String foods) {
    return 'kcal, $foods ᱠᱷᱚᱱ';
  }

  @override
  String leftToday(String kcal) {
    return 'ᱛᱮᱦᱮᱧ $kcal kcal ᱥᱟᱨᱮᱡ ᱢᱮᱱᱟᱜᱼᱟ';
  }

  @override
  String noSummary(String reason) {
    return 'ᱱᱚᱣᱟ ᱫᱷᱟᱣ ᱠᱷᱟᱴᱚ ᱠᱟᱛᱷᱟ ᱵᱟᱹᱱᱩᱜᱼᱟ᱾ $reason';
  }

  @override
  String get stopReading => 'ᱯᱟᱲᱦᱟᱣ ᱵᱚᱸᱫᱚᱭ ᱢᱮ';

  @override
  String get kcalUnit => 'kcal';

  @override
  String get searchAnyLanguage => 'ᱡᱟᱦᱟᱸᱱ ᱡᱚᱢᱟᱜ, ᱡᱟᱦᱟᱸᱱ ᱯᱟᱹᱨᱥᱤ';

  @override
  String get searchAnyLanguageBody =>
      'ᱯᱟᱱᱛᱮ ᱫᱚ ᱵᱮᱜᱚᱨ ᱤᱱᱴᱟᱨᱱᱮᱴ ᱛᱮ ᱦᱩᱭᱩᱜᱼᱟ᱾ ᱢᱤᱫᱴᱟᱝ ᱵᱤᱰᱟᱹᱣ ᱢᱮ:';

  @override
  String get tryEnglish => 'idli';

  @override
  String get tryMalayalam => 'ചോറ്';

  @override
  String get tryHindi => 'दाल';

  @override
  String get noResultsBody =>
      'ᱠᱚᱢ ᱟᱠᱷᱚᱨ ᱥᱮ ᱮᱴᱟᱜ ᱵᱟᱱᱟᱱ ᱛᱮ ᱵᱤᱰᱟᱹᱣ ᱢᱮ᱾ ᱥᱮ ᱢᱤᱫ ᱫᱷᱟᱣ ᱥᱮᱞᱮᱫ ᱢᱮ, ᱮᱴᱟᱜ ᱫᱷᱟᱣ ᱱᱚᱸᱰᱮ ᱮᱢ ᱧᱟᱢᱟ᱾';

  @override
  String get dishesNote =>
      'ᱤᱥᱤᱱ ᱡᱚᱢᱟᱜ ᱠᱚ ᱫᱚ ᱟᱞᱮᱭᱟᱜ ᱱᱤᱡᱚᱨ ᱨᱮᱥᱤᱯᱤ ᱠᱷᱚᱱ ᱠᱟᱱᱟ, ᱚᱱᱟ ᱠᱚ ᱱᱤᱛ ᱦᱚᱸ ᱠᱷᱚᱥᱲᱟ ᱠᱟᱱᱟ᱾ ᱥᱟᱫᱷᱟᱨᱚᱬ ᱡᱚᱢᱟᱜ ᱠᱚ ᱫᱚ USDA ᱠᱷᱚᱱ ᱠᱟᱱᱟ᱾';

  @override
  String get tagYours => 'ᱟᱢᱟᱜ';

  @override
  String get tagScanned => 'ᱥᱠᱮᱱ ᱟᱠᱟᱱ';

  @override
  String editNamed(String food) {
    return '$food ᱵᱚᱫᱚᱞ ᱢᱮ';
  }

  @override
  String get chosenFoods => 'ᱵᱟᱪᱷᱟᱣ ᱟᱠᱟᱱ ᱡᱚᱢᱟᱜ';

  @override
  String get showChosen => 'ᱵᱟᱪᱷᱟᱣ ᱟᱠᱟᱱ ᱡᱚᱢᱟᱜ ᱩᱫᱩᱜ ᱢᱮ';

  @override
  String takenOut(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ᱡᱚᱢᱟᱜ ᱚᱪᱚᱜ ᱮᱱᱟ',
      one: '$count ᱡᱚᱢᱟᱜ ᱚᱪᱚᱜ ᱮᱱᱟ',
    );
    return '$_temp0';
  }

  @override
  String get newFood => 'ᱱᱟᱶᱟ ᱡᱚᱢᱟᱜ';

  @override
  String get saveFood => 'ᱡᱚᱢᱟᱜ ᱥᱟᱧᱪᱟᱣ ᱢᱮ';

  @override
  String get foodDeleted => 'ᱡᱚᱢᱟᱜ ᱢᱮᱴᱟᱣ ᱮᱱᱟ᱾ ᱚᱞ ᱟᱠᱟᱱ ᱡᱚᱢ ᱧᱩ ᱠᱚ ᱛᱟᱦᱮᱱᱟ᱾';

  @override
  String get nameNeeded => 'ᱡᱚᱢᱟᱜ ᱨᱮᱱᱟᱜ ᱧᱩᱛᱩᱢ ᱮᱢ ᱢᱮ᱾';

  @override
  String get kcalNeeded => 'kcal ᱨᱮᱱᱟᱜ ᱮᱞ ᱮᱢ ᱢᱮ᱾';

  @override
  String get energyIn => 'ᱛᱤᱱᱟᱹᱜ ᱠᱮᱞᱚᱨᱤ';

  @override
  String get hundredGrams => '100 g';

  @override
  String oneOf(String unit) {
    return '1 $unit';
  }

  @override
  String oneWeighs(String unit) {
    return '1 $unit ᱨᱮᱱᱟᱜ ᱚᱡᱚᱱ';
  }

  @override
  String get usualWeight =>
      'ᱱᱚᱣᱟ ᱫᱚ ᱥᱟᱫᱷᱟᱨᱚᱬ ᱚᱡᱚᱱ ᱠᱟᱱᱟ᱾ ᱟᱢᱟᱜ ᱡᱩᱫᱟᱹ ᱠᱷᱟᱱ ᱵᱚᱫᱚᱞ ᱢᱮ᱾';

  @override
  String get energyWorkedOut => 'ᱯᱨᱚᱴᱤᱱ, ᱠᱟᱨᱵ ᱟᱨ ᱤᱛᱤᱞ ᱠᱷᱚᱱ ᱦᱤᱥᱟᱹᱵ ᱟᱠᱟᱱᱟ';

  @override
  String kcalTooHigh(String grams, String max) {
    return '$grams g ᱡᱚᱢᱟᱜ ᱨᱮ ᱡᱟᱹᱥᱛᱤ ᱠᱷᱚᱱ ᱡᱟᱹᱥᱛᱤ $max kcal ᱛᱟᱦᱮᱱᱟ᱾';
  }

  @override
  String isForOne(String unit) {
    return 'ᱱᱚᱣᱟ ᱫᱚ 1 $unit ᱞᱟᱹᱜᱤᱫ';
  }

  @override
  String get macros => 'ᱯᱨᱚᱴᱤᱱ, ᱠᱟᱨᱵ ᱟᱨ ᱤᱛᱤᱞ';

  @override
  String get optional => 'ᱢᱚᱱᱮ ᱠᱷᱟᱱ';

  @override
  String macrosAddUp(String kcal, String typed) {
    return 'ᱱᱚᱣᱟ ᱠᱚ ᱢᱤᱫ ᱛᱮ ᱟᱱᱫᱟᱡᱽ $kcal kcal ᱦᱩᱭᱩᱜᱼᱟ, $typed ᱫᱚ ᱵᱟᱝ᱾';
  }

  @override
  String useKcal(String kcal) {
    return '$kcal kcal ᱵᱮᱵᱷᱟᱨ ᱢᱮ';
  }

  @override
  String get brandAndMeasure => 'ᱵᱨᱮᱱᱰ ᱟᱨ ᱱᱟᱯ';

  @override
  String get brand => 'ᱵᱨᱮᱱᱰ';

  @override
  String get trendsAverage => 'kcal ᱫᱤᱱᱟᱹᱢ, ᱜᱚᱲ ᱛᱮ';

  @override
  String get trendsTodayOnly => 'kcal ᱛᱮᱦᱮᱧ ᱱᱤᱛ ᱦᱟᱹᱵᱤᱡ';

  @override
  String trendsOneDay(String day) {
    return 'kcal, $day ᱨᱮᱱᱟᱜ';
  }

  @override
  String nearGoal(String goal) {
    return 'ᱟᱢᱟᱜ ᱴᱟᱨᱜᱮᱴ $goal ᱨᱮᱱᱟᱜ ᱥᱩᱨ ᱨᱮ᱾';
  }

  @override
  String underGoal(String kcal, String goal) {
    return 'ᱟᱢᱟᱜ ᱴᱟᱨᱜᱮᱴ $goal ᱠᱷᱚᱱ $kcal kcal ᱠᱚᱢ᱾';
  }

  @override
  String overGoal(String kcal, String goal) {
    return 'ᱟᱢᱟᱜ ᱴᱟᱨᱜᱮᱴ $goal ᱠᱷᱚᱱ $kcal kcal ᱵᱟᱹᱲᱛᱤ᱾';
  }

  @override
  String betweenDays(String low, String high) {
    return 'ᱢᱟᱦᱟᱸ ᱞᱮᱠᱟᱛᱮ $low ᱠᱷᱚᱱ $high kcal ᱦᱟᱹᱵᱤᱡ᱾';
  }

  @override
  String get averageSoon => 'ᱯᱩᱭᱞᱩ ᱯᱩᱨᱟᱹ ᱢᱟᱦᱟᱸ ᱛᱟᱭᱚᱢ ᱟᱢᱟᱜ ᱜᱚᱲ ᱧᱮᱞᱚᱜᱼᱟ᱾';

  @override
  String fromFullDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ᱯᱩᱨᱟᱹ ᱢᱟᱦᱟᱸ ᱠᱷᱚᱱ᱾',
      one: '$count ᱯᱩᱨᱟᱹ ᱢᱟᱦᱟᱸ ᱠᱷᱚᱱ᱾',
    );
    return '$_temp0';
  }

  @override
  String get todayLater => 'ᱛᱮᱦᱮᱧ ᱨᱮᱱᱟᱜ ᱫᱚ ᱢᱟᱦᱟᱸ ᱪᱟᱵᱟ ᱛᱟᱭᱚᱢ ᱞᱮᱠᱷᱟᱜᱼᱟ᱾';

  @override
  String factsSoon(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ᱪᱮᱫ ᱵᱤᱥᱮᱥ ᱢᱮᱱᱟᱜᱼᱟ, ᱚᱱᱟ ᱧᱮᱞ ᱞᱟᱹᱜᱤᱫ ᱟᱨ $count ᱢᱟᱦᱟᱸ ᱚᱞ ᱢᱮ᱾',
      one: 'ᱪᱮᱫ ᱵᱤᱥᱮᱥ ᱢᱮᱱᱟᱜᱼᱟ, ᱚᱱᱟ ᱧᱮᱞ ᱞᱟᱹᱜᱤᱫ ᱟᱨ $count ᱢᱟᱦᱟᱸ ᱚᱞ ᱢᱮ᱾',
    );
    return '$_temp0';
  }

  @override
  String factTarget(int hit, int days) {
    return '$days ᱢᱟᱦᱟᱸ ᱨᱮ $hit ᱢᱟᱦᱟᱸ ᱴᱟᱨᱜᱮᱴ ᱨᱮ';
  }

  @override
  String factTargetNote(String goal) {
    return '$goal ᱨᱮᱱᱟᱜ 10% ᱵᱷᱤᱛᱨᱤ ᱨᱮ';
  }

  @override
  String factMore(String kcal) {
    return 'ᱫᱤᱱᱟᱹᱢ $kcal kcal ᱵᱟᱹᱲᱛᱤ';
  }

  @override
  String factLess(String kcal) {
    return 'ᱫᱤᱱᱟᱹᱢ $kcal kcal ᱠᱚᱢ';
  }

  @override
  String factThanBefore(int count) {
    return 'ᱢᱟᱲᱟᱝ ᱨᱮᱱᱟᱜ $count ᱢᱟᱦᱟᱸ ᱠᱷᱚᱱ';
  }

  @override
  String get factSame => 'ᱟᱱᱫᱟᱡᱽ ᱥᱚᱢᱟᱱ ᱠᱮᱞᱚᱨᱤ';

  @override
  String factAsBefore(int count) {
    return 'ᱢᱟᱲᱟᱝ ᱨᱮᱱᱟᱜ $count ᱢᱟᱦᱟᱸ ᱞᱮᱠᱟ';
  }

  @override
  String factWeekendMore(String kcal) {
    return 'ᱦᱟᱯᱛᱟ ᱢᱩᱪᱟᱹᱫ ᱨᱮ $kcal kcal ᱵᱟᱹᱲᱛᱤ';
  }

  @override
  String factWeekendLess(String kcal) {
    return 'ᱦᱟᱯᱛᱟ ᱢᱩᱪᱟᱹᱫ ᱨᱮ $kcal kcal ᱠᱚᱢ';
  }

  @override
  String get factWeekendNote => 'ᱦᱟᱯᱛᱟ ᱨᱮᱱᱟᱜ ᱮᱴᱟᱜ ᱢᱟᱦᱟᱸ ᱠᱷᱚᱱ';

  @override
  String factHighest(String day) {
    return 'ᱡᱚᱛᱚ ᱠᱷᱚᱱ ᱡᱟᱹᱥᱛᱤ: $day';
  }

  @override
  String get factHighestToday => 'ᱡᱚᱛᱚ ᱠᱷᱚᱱ ᱡᱟᱹᱥᱛᱤ: ᱛᱮᱦᱮᱧ';

  @override
  String factProtein(String grams) {
    return 'ᱫᱤᱱᱟᱹᱢ ᱯᱨᱚᱴᱤᱱ $grams g';
  }

  @override
  String factProteinShort(String grams) {
    return '$grams g ᱠᱚᱢ';
  }

  @override
  String get factProteinNear => 'ᱟᱢᱟᱜ ᱴᱟᱨᱜᱮᱴ ᱥᱩᱨ ᱨᱮ';

  @override
  String get factProteinReached => 'ᱴᱟᱨᱜᱮᱴ ᱯᱩᱨᱟᱹᱣ ᱮᱱᱟ';

  @override
  String get touchBar => 'ᱢᱟᱦᱟᱸ ᱧᱮᱞ ᱞᱟᱹᱜᱤᱫ ᱢᱤᱫᱴᱟᱝ ᱠᱷᱩᱱᱴᱤ ᱚᱛᱟᱭ ᱢᱮ';

  @override
  String get notLogged => 'ᱵᱟᱝ ᱚᱞ ᱟᱠᱟᱱᱟ';

  @override
  String get todaySoFar => 'ᱛᱮᱦᱮᱧ ᱱᱤᱛ ᱦᱟᱹᱵᱤᱡ';

  @override
  String get goalWord => 'ᱴᱟᱨᱜᱮᱴ';

  @override
  String get averageWord => 'ᱜᱚᱲ';

  @override
  String openDay(String day) {
    return '$day ᱡᱷᱤᱡ ᱢᱮ';
  }

  @override
  String barsWords(int days, String said, int empty) {
    String _temp0 = intl.Intl.pluralLogic(
      empty,
      locale: localeName,
      other: '$empty ᱢᱟᱦᱟᱸ ᱨᱮ ᱚᱞ ᱵᱟᱹᱱᱩᱜᱼᱟ᱾',
      one: '$empty ᱢᱟᱦᱟᱸ ᱨᱮ ᱚᱞ ᱵᱟᱹᱱᱩᱜᱼᱟ᱾',
      zero: 'ᱡᱚᱛᱚ ᱢᱟᱦᱟᱸ ᱨᱮ ᱚᱞ ᱢᱮᱱᱟᱜᱼᱟ᱾',
    );
    return '$days ᱢᱟᱦᱟᱸ ᱨᱮᱱᱟᱜ ᱠᱷᱩᱱᱴᱤ ᱪᱟᱨᱴ᱾ $said᱾ $_temp0';
  }

  @override
  String get averageDay => 'ᱜᱚᱲ ᱛᱮ ᱢᱤᱫ ᱢᱟᱦᱟᱸ';

  @override
  String get macroShare =>
      'ᱟᱢᱟᱜ ᱠᱮᱞᱚᱨᱤ ᱨᱮ ᱚᱠᱟ ᱨᱮᱱᱟᱜ ᱛᱤᱱᱟᱹᱜ ᱦᱟᱹᱴᱤᱧ, ᱚᱱᱟ ᱞᱮᱠᱟᱛᱮ ᱠᱟᱨᱰ ᱯᱮᱨᱮᱡᱚᱜᱼᱟ᱾';

  @override
  String daysWithMeals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ᱢᱟᱦᱟᱸ ᱨᱮ ᱡᱚᱢ ᱧᱩ ᱚᱞ ᱟᱠᱟᱱᱟ',
      one: 'ᱢᱟᱦᱟᱸ ᱨᱮ ᱡᱚᱢ ᱧᱩ ᱚᱞ ᱟᱠᱟᱱᱟ',
    );
    return '$_temp0';
  }

  @override
  String ofLastDays(int count) {
    return 'ᱪᱟᱞᱟᱣ ᱮᱱ $count ᱢᱟᱦᱟᱸ ᱨᱮ᱾';
  }

  @override
  String factInARow(int count) {
    return 'ᱞᱟᱜᱟᱛᱟᱨ $count ᱢᱟᱦᱟᱸ ᱚᱞ ᱟᱠᱟᱱᱟ';
  }

  @override
  String get upToToday => 'ᱛᱮᱦᱮᱧ ᱦᱟᱹᱵᱤᱡ';

  @override
  String get upToYesterday => 'ᱦᱚᱞᱟ ᱦᱟᱹᱵᱤᱡ';

  @override
  String factMost(String meal) {
    return '$meal ᱡᱚᱛᱚ ᱠᱷᱚᱱ ᱡᱟᱹᱥᱛᱤ ᱚᱞ ᱟᱠᱟᱱᱟ';
  }

  @override
  String onDays(int count) {
    return '$count ᱢᱟᱦᱟᱸ ᱨᱮ';
  }

  @override
  String mealCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ᱡᱚᱢ ᱧᱩ',
      one: '$count ᱡᱚᱢ ᱧᱩ',
    );
    return '$_temp0';
  }

  @override
  String get trendsEmptyTitle => 'ᱟᱢᱟᱜ ᱦᱟᱯᱛᱟ ᱧᱮᱞ ᱢᱮ';

  @override
  String get lookBack => 'ᱟᱨᱦᱚᱸ ᱢᱟᱲᱟᱝ ᱨᱮᱱᱟᱜ ᱢᱟᱦᱟᱸ ᱧᱮᱞ ᱢᱮ, ᱥᱮ ᱡᱚᱢ ᱧᱩ ᱚᱞ ᱢᱮ᱾';

  @override
  String get highestWord => 'ᱡᱟᱹᱥᱛᱤ ᱠᱮᱞᱚᱨᱤ ᱢᱟᱦᱟᱸ';

  @override
  String get logMeal => 'ᱡᱚᱢ ᱧᱩ ᱚᱞ ᱢᱮ';

  @override
  String nothingInDays(int count) {
    return 'ᱪᱟᱞᱟᱣ ᱮᱱ $count ᱢᱟᱦᱟᱸ ᱨᱮ ᱪᱮᱫ ᱦᱚᱸ ᱵᱟᱹᱱᱩᱜᱼᱟ';
  }

  @override
  String showDays(int count) {
    return '$count ᱢᱟᱦᱟᱸ ᱩᱫᱩᱜ ᱢᱮ';
  }

  @override
  String get trendsFailed =>
      'ᱟᱢᱟᱜ ᱢᱟᱦᱟᱸ ᱠᱚ ᱵᱟᱝ ᱡᱷᱤᱡ ᱞᱮᱱᱟ᱾ ᱟᱢᱟᱜ ᱰᱟᱭᱨᱤ ᱵᱟᱝ ᱵᱚᱫᱚᱞ ᱟᱠᱟᱱᱟ᱾';

  @override
  String kg(String value) {
    return '$value kg';
  }

  @override
  String get weightFailed => 'ᱟᱢᱟᱜ ᱚᱡᱚᱱ ᱵᱟᱝ ᱡᱷᱤᱡ ᱞᱮᱱᱟ᱾';

  @override
  String get weightFirst => 'ᱟᱢᱟᱜ ᱚᱡᱚᱱ ᱥᱮᱞᱮᱫ ᱢᱮ';

  @override
  String get weightFirstNote => 'ᱫᱤᱱ ᱥᱟᱶᱛᱮ ᱪᱮᱫ ᱞᱮᱠᱟ ᱵᱚᱫᱚᱞᱚᱜᱼᱟ, ᱚᱱᱟ ᱧᱮᱞ ᱢᱮ';

  @override
  String weightLess(String kg, String day) {
    return '$day ᱠᱷᱚᱱ $kg kg ᱠᱚᱢ';
  }

  @override
  String weightMore(String kg, String day) {
    return '$day ᱠᱷᱚᱱ $kg kg ᱵᱟᱹᱲᱛᱤ';
  }

  @override
  String weightSame(String day) {
    return 'ᱟᱱᱫᱟᱡᱽ $day ᱞᱮᱠᱟ ᱜᱮ';
  }

  @override
  String get weightNow => 'ᱛᱮᱦᱮᱧ ᱨᱮᱱᱟᱜ ᱚᱡᱚᱱ';

  @override
  String get weightChangeToday => 'ᱛᱮᱦᱮᱧ ᱨᱮᱱᱟᱜ ᱚᱡᱚᱱ ᱵᱚᱫᱚᱞ ᱢᱮ';

  @override
  String get weightSaved => 'ᱚᱡᱚᱱ ᱥᱟᱧᱪᱟᱣ ᱮᱱᱟ';

  @override
  String get weightDeleted => 'ᱚᱡᱚᱱ ᱢᱮᱴᱟᱣ ᱮᱱᱟ';

  @override
  String weightDelete(String day) {
    return '$day ᱨᱮᱱᱟᱜ ᱚᱡᱚᱱ ᱢᱮᱴᱟᱣ ᱢᱮ';
  }

  @override
  String weightWords(int count, String low, String high) {
    return 'ᱟᱢᱟᱜ ᱚᱡᱚᱱ ᱨᱮᱱᱟᱜ ᱞᱟᱭᱤᱱ ᱪᱟᱨᱴ᱾ $low ᱠᱷᱚᱱ $high kg ᱵᱷᱤᱛᱨᱤ ᱨᱮ $count ᱚᱞ ᱢᱮᱱᱟᱜᱼᱟ᱾';
  }

  @override
  String get goalNotSet => 'ᱱᱤᱛ ᱵᱟᱹᱱᱩᱜᱼᱟ';

  @override
  String get goalIs => 'ᱤᱧᱟᱜ ᱫᱤᱱᱟᱹᱢ ᱴᱟᱨᱜᱮᱴ, kcal ᱛᱮ';

  @override
  String get goalExample => 'ᱢᱤᱫᱴᱟᱝ ᱱᱟᱢᱩᱱᱟ, kcal ᱫᱤᱱᱟᱹᱢ';

  @override
  String get goalExampleNote => 'ᱞᱟᱛᱟᱨ ᱨᱮ ᱟᱢᱟᱜ ᱩᱢᱮᱨ, ᱩᱥᱩᱞ ᱟᱨ ᱚᱡᱚᱱ ᱮᱢ ᱢᱮ᱾';

  @override
  String get goalExampleOwn => 'ᱚᱠᱟ ᱮᱞ ᱵᱮᱵᱷᱟᱨ ᱥᱟᱱᱟᱢ ᱠᱟᱱᱟ, ᱚᱱᱟ ᱮᱢ ᱢᱮ᱾';

  @override
  String get goalOwnNote => 'ᱱᱚᱣᱟ ᱮᱞ ᱟᱢ ᱜᱮᱢ ᱵᱟᱪᱷᱟᱣ ᱟᱠᱟᱫᱟ᱾';

  @override
  String get goalSplit =>
      'ᱵᱮᱥ ᱦᱟᱹᱴᱤᱧ ᱟᱠᱟᱱ ᱢᱟᱦᱟᱸ: ᱠᱮᱞᱚᱨᱤ ᱨᱮᱱᱟᱜ 20% ᱯᱨᱚᱴᱤᱱ ᱠᱷᱚᱱ, 50% ᱠᱟᱨᱵ ᱠᱷᱚᱱ, 30% ᱤᱛᱤᱞ ᱠᱷᱚᱱ᱾';

  @override
  String get forAdults => 'ᱱᱚᱣᱟ ᱦᱤᱥᱟᱹᱵ ᱫᱚ ᱦᱟᱨᱟ ᱟᱠᱟᱱ ᱦᱚᱲ ᱞᱟᱹᱜᱤᱫ';

  @override
  String get aboutMe => 'ᱤᱧ ᱵᱟᱵᱚᱛ';

  @override
  String get unitYears => 'ᱥᱮᱨᱢᱟ';

  @override
  String get unitKg => 'kg';

  @override
  String get unitKcal => 'kcal ᱫᱤᱱᱟᱹᱢ';

  @override
  String unitHeight(String feet, String inches) {
    return 'cm ($feet ft $inches in)';
  }

  @override
  String get typeYours => 'ᱱᱚᱸᱰᱮ ᱟᱢᱟᱜ ᱮᱞ ᱮᱢ ᱢᱮ᱾';

  @override
  String typeBetween(String min, String max) {
    return '$min ᱠᱷᱚᱱ $max ᱦᱟᱹᱵᱤᱡ ᱢᱤᱫᱴᱟᱝ ᱮᱞ ᱮᱢ ᱢᱮ᱾';
  }

  @override
  String get aimLose => 'ᱠᱚᱢ';

  @override
  String get aimKeep => 'ᱥᱚᱢᱟᱱ';

  @override
  String get aimGain => 'ᱵᱟᱹᱲᱛᱤ';

  @override
  String goalSaved(String kcal) {
    return 'ᱟᱢᱟᱜ ᱴᱟᱨᱜᱮᱴ ᱫᱚ ᱫᱤᱱᱟᱹᱢ $kcal kcal ᱠᱟᱱᱟ';
  }

  @override
  String get removeGoal => 'ᱴᱟᱨᱜᱮᱴ ᱚᱪᱚᱜ ᱢᱮ';

  @override
  String get goalRemoved => 'ᱴᱟᱨᱜᱮᱴ ᱚᱪᱚᱜ ᱮᱱᱟ';

  @override
  String get backupNote => 'ᱟᱢᱟᱜ ᱰᱟᱭᱨᱤ ᱯᱷᱟᱭᱤᱞ ᱨᱮ ᱥᱟᱧᱪᱟᱣ ᱢᱮ, ᱥᱮ ᱨᱩᱣᱟᱹᱲ ᱟᱹᱜᱩᱭ ᱢᱮ';

  @override
  String get backupSave => 'ᱥᱟᱧᱪᱟᱣ';

  @override
  String get backupRestore => 'ᱨᱩᱣᱟᱹᱲ ᱟᱹᱜᱩ';

  @override
  String get backupHolds => 'ᱯᱷᱟᱭᱤᱞ ᱨᱮ ᱢᱮᱱᱟᱜᱼᱟ';

  @override
  String get backupHoldsList => 'ᱰᱟᱭᱨᱤ ᱟᱨ ᱡᱚᱢᱟᱜ\nᱴᱟᱨᱜᱮᱴ ᱟᱨ ᱚᱡᱚᱱ\nᱥᱮᱴᱤᱝ';

  @override
  String get backupLeavesOut => 'ᱯᱷᱟᱭᱤᱞ ᱨᱮ ᱵᱟᱹᱱᱩᱜᱼᱟ';

  @override
  String get backupLeavesOutList => 'ᱯᱷᱚᱴᱚ\nAPI ᱪᱟᱹᱵᱤ\nAI ᱱᱟᱜᱟᱢ';

  @override
  String get restoreIntro =>
      'ᱢᱤᱫᱴᱟᱝ ᱵᱮᱠᱟᱯ ᱟᱢᱟᱜ ᱰᱟᱭᱨᱤ ᱨᱮ ᱥᱮᱞᱮᱫᱚᱜᱼᱟ᱾ ᱪᱮᱫ ᱦᱚᱸ ᱵᱟᱝ ᱢᱮᱴᱟᱣᱚᱜᱼᱟ᱾';

  @override
  String get restoreAdds => 'ᱥᱮᱞᱮᱫᱚᱜᱼᱟ';

  @override
  String get restoreAddsList => 'ᱡᱚᱢ ᱧᱩ ᱟᱨ ᱡᱚᱢᱟᱜ\nᱴᱟᱨᱜᱮᱴ ᱟᱨ ᱚᱡᱚᱱ';

  @override
  String get restoreKeeps => 'ᱛᱟᱦᱮᱱᱟ';

  @override
  String get restoreKeepsList => 'ᱟᱢᱟᱜ ᱱᱟᱶᱟ ᱡᱚᱢ ᱧᱩ\nᱟᱢᱟᱜ API ᱪᱟᱹᱵᱤ\nᱟᱢᱟᱜ ᱯᱷᱚᱴᱚ';

  @override
  String get chooseBackup => 'ᱯᱷᱟᱭᱤᱞ ᱵᱟᱪᱷᱟᱣ ᱢᱮ';

  @override
  String get chooseOtherBackup => 'ᱮᱴᱟᱜ ᱯᱷᱟᱭᱤᱞ ᱵᱟᱪᱷᱟᱣ ᱞᱟᱹᱜᱤᱫ ᱚᱛᱟᱭ ᱢᱮ';

  @override
  String get passphraseRepeat =>
      'ᱫᱚᱥᱟᱨ ᱫᱷᱟᱣ ᱴᱟᱭᱤᱯ ᱢᱮ, ᱥᱮ ᱧᱮᱞ ᱵᱤᱰᱟᱹᱣ ᱞᱟᱹᱜᱤᱫ ᱢᱮᱫ ᱪᱤᱱᱦᱟᱹ ᱚᱛᱟᱭ ᱢᱮ᱾';

  @override
  String passphraseHint(int count) {
    return '$count ᱟᱠᱷᱚᱨ ᱥᱮ ᱵᱟᱹᱲᱛᱤ᱾ ᱢᱤᱫᱴᱟᱝ ᱠᱷᱟᱴᱚ ᱟᱹᱭᱟᱹᱛ ᱵᱮᱥ ᱜᱮᱭᱟ᱾';
  }

  @override
  String passphraseLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ᱟᱨ $count ᱟᱠᱷᱚᱨ',
      one: 'ᱟᱨ $count ᱟᱠᱷᱚᱨ',
    );
    return '$_temp0';
  }

  @override
  String get passphraseGood =>
      'ᱱᱚᱣᱟ ᱡᱤᱞᱤᱧ ᱴᱷᱤᱠ ᱜᱮᱭᱟ᱾ ᱟᱨᱦᱚᱸ ᱡᱤᱞᱤᱧ ᱠᱷᱟᱱ ᱟᱨᱦᱚᱸ ᱨᱩᱠᱷᱤᱭᱟᱹ ᱜᱮᱭᱟ᱾';

  @override
  String get backupLocking => 'ᱠᱩᱞᱩᱯᱚᱜ ᱠᱟᱱᱟ';

  @override
  String get backupOpening => 'ᱡᱷᱤᱡᱚᱜ ᱠᱟᱱᱟ';

  @override
  String get backupIs => 'ᱟᱢᱟᱜ ᱵᱮᱠᱟᱯ';

  @override
  String get backupSavedWord => 'ᱥᱟᱧᱪᱟᱣ ᱮᱱᱟ';

  @override
  String backupSavedNote(String file) {
    return '$file\nᱯᱷᱟᱭᱤᱞ ᱟᱨ ᱚᱱᱟ ᱨᱮᱱᱟᱜ ᱯᱟᱥᱣᱟᱨᱰ ᱵᱟᱨᱭᱟ ᱨᱩᱠᱷᱤᱭᱟᱹ ᱡᱟᱭᱜᱟ ᱨᱮ ᱫᱚᱦᱚᱭ ᱢᱮ᱾';
  }

  @override
  String mealsRestored(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ᱡᱚᱢ ᱧᱩ ᱨᱩᱣᱟᱹᱲ ᱟᱹᱜᱩ ᱮᱱᱟ',
      one: 'ᱡᱚᱢ ᱧᱩ ᱨᱩᱣᱟᱹᱲ ᱟᱹᱜᱩ ᱮᱱᱟ',
    );
    return '$_temp0';
  }

  @override
  String get backupNothingNew =>
      'ᱱᱚᱣᱟ ᱵᱮᱠᱟᱯ ᱨᱮᱱᱟᱜ ᱡᱚᱛᱚ ᱡᱚᱢ ᱧᱩ ᱟᱨ ᱡᱚᱢᱟᱜ ᱢᱟᱲᱟᱝ ᱠᱷᱚᱱ ᱜᱮ ᱟᱢᱟᱜ ᱰᱟᱭᱨᱤ ᱨᱮ ᱛᱟᱦᱮᱸ ᱠᱟᱱᱟ᱾';

  @override
  String backupUpToDate(int foods) {
    String _temp0 = intl.Intl.pluralLogic(
      foods,
      locale: localeName,
      other: ', ᱟᱢᱟᱜ ᱱᱤᱡᱚᱨ $foods ᱡᱚᱢᱟᱜ ᱥᱟᱶ',
      one: ', ᱟᱢᱟᱜ ᱱᱤᱡᱚᱨ $foods ᱡᱚᱢᱟᱜ ᱥᱟᱶ',
      zero: '',
    );
    return 'ᱟᱢᱟᱜ ᱰᱟᱭᱨᱤ ᱟᱯᱰᱮᱴ ᱢᱮᱱᱟᱜᱼᱟ$_temp0᱾';
  }

  @override
  String get aiSummariesOffline => 'ᱚᱠᱚᱭ ᱚᱞᱟᱭ, ᱚᱱᱟ ᱵᱟᱪᱷᱟᱣ ᱞᱮᱠᱷᱟᱱ ᱮᱦᱚᱵᱚᱜᱼᱟ';

  @override
  String get foodISeeMostNote =>
      'ᱯᱟᱱᱛᱮ ᱡᱚᱠᱷᱮᱡ ᱱᱚᱣᱟ ᱤᱥᱤᱱ ᱡᱚᱢᱟᱜ ᱠᱚ ᱢᱟᱲᱟᱝ ᱨᱮ ᱧᱮᱞᱚᱜᱼᱟ᱾';

  @override
  String get aiActivityNote =>
      'ᱡᱚᱛᱚ ᱨᱤᱠᱣᱮᱥᱴ, ᱟᱨ Sarvam AI ᱞᱟᱹᱜᱤᱫ ᱟᱱᱫᱟᱡᱽ ᱠᱷᱚᱨᱚᱪ';

  @override
  String get requestsSoFar => 'ᱱᱚᱣᱟ ᱛᱟᱹᱞᱠᱟᱹ ᱨᱮᱱᱟᱜ AI ᱨᱤᱠᱣᱮᱥᱴ';

  @override
  String get costSoFar => 'ᱱᱚᱣᱟ ᱨᱤᱠᱣᱮᱥᱴ ᱠᱚ ᱨᱮᱱᱟᱜ ᱟᱱᱫᱟᱡᱽ ᱠᱷᱚᱨᱚᱪ';

  @override
  String rupees(String amount) {
    return '₹$amount';
  }

  @override
  String get costNote =>
      'ᱥᱩᱢᱩᱝ Sarvam ᱨᱮᱱᱟᱜ, ᱵᱮᱜᱚᱨ ᱴᱮᱠᱥ ᱛᱮ, ᱫᱤᱥᱟᱢᱵᱟᱨ 2026 ᱨᱮᱱᱟᱜ ᱫᱟᱢ ᱞᱮᱠᱟᱛᱮ᱾ ᱥᱟᱹᱨᱤ ᱠᱷᱚᱨᱚᱪ ᱫᱚ ᱟᱢᱟᱜ Sarvam ᱮᱠᱟᱣᱩᱱᱴ ᱨᱮ ᱧᱮᱞᱚᱜᱼᱟ᱾';

  @override
  String get showOlder => 'ᱢᱟᱨᱮ ᱨᱤᱠᱣᱮᱥᱴ ᱠᱚ ᱩᱫᱩᱜ ᱢᱮ';

  @override
  String get historyDeleted => 'ᱱᱟᱜᱟᱢ ᱢᱮᱴᱟᱣ ᱮᱱᱟ';

  @override
  String get historyFailed => 'ᱮᱯ ᱱᱚᱣᱟ ᱛᱟᱹᱞᱠᱟᱹ ᱵᱟᱭ ᱯᱟᱲᱦᱟᱣ ᱫᱟᱲᱮᱭᱟᱫᱟ᱾';

  @override
  String get sourcesIntro =>
      'ᱮᱞ ᱠᱚ ᱚᱠᱟ ᱠᱷᱚᱱ ᱦᱤᱡᱩᱜᱼᱟ, ᱟᱨ ᱚᱱᱟ ᱠᱚ ᱛᱤᱱᱟᱹᱜ ᱯᱟᱹᱠᱟᱹ ᱜᱮᱭᱟ᱾';

  @override
  String get barcodeFoundNote => 'ᱧᱟᱢ ᱮᱱᱟ᱾ ᱯᱚᱨᱤᱢᱟᱬ ᱵᱟᱪᱷᱟᱣ ᱞᱟᱹᱜᱤᱫ ᱚᱛᱟᱭ ᱢᱮ᱾';

  @override
  String goalMacros(String protein, String carbs, String fat) {
    return 'ᱯᱨᱚᱴᱤᱱ $protein g, ᱠᱟᱨᱵ $carbs g, ᱤᱛᱤᱞ $fat g';
  }

  @override
  String quickMatchAskTitle(int mb) {
    return '$mb MB ᱮᱢ ᱰᱟᱣᱱᱞᱳᱰᱟ?';
  }

  @override
  String get download => 'ᱰᱟᱣᱱᱞᱳᱰ ᱢᱮ';

  @override
  String get openingDiary => 'ᱟᱢᱟᱜ ᱰᱟᱭᱨᱤ ᱡᱷᱤᱡᱚᱜ ᱠᱟᱱᱟ';

  @override
  String get startFailedAgain =>
      'ᱯᱷᱚᱱ ᱵᱚᱸᱫᱚ ᱠᱟᱛᱮ ᱟᱨᱦᱚᱸ ᱪᱟᱹᱞᱩᱭ ᱢᱮ, ᱚᱱᱟ ᱛᱟᱭᱚᱢ ᱟᱨᱦᱚᱸ ᱵᱤᱰᱟᱹᱣ ᱢᱮ᱾ ᱟᱢᱟᱜ ᱰᱟᱭᱨᱤ ᱯᱷᱟᱭᱤᱞ ᱵᱟᱝ ᱵᱚᱫᱚᱞ ᱟᱠᱟᱱᱟ᱾';

  @override
  String get foodGone => 'ᱱᱚᱣᱟ ᱡᱚᱢᱟᱜ ᱱᱤᱛᱚᱜ ᱟᱢᱟᱜ ᱯᱷᱚᱱ ᱨᱮ ᱵᱟᱹᱱᱩᱜᱼᱟ᱾';

  @override
  String get goBack => 'ᱨᱩᱣᱟᱹᱲ ᱢᱮ';

  @override
  String get checkServerAndUse => 'ᱥᱟᱨᱵᱷᱟᱨ ᱧᱮᱞ ᱵᱤᱰᱟᱹᱣ ᱠᱟᱛᱮ ᱵᱮᱵᱷᱟᱨ ᱢᱮ';

  @override
  String get checkingServer => 'ᱥᱟᱨᱵᱷᱟᱨ ᱧᱮᱞ ᱵᱤᱰᱟᱹᱣᱚᱜ ᱠᱟᱱᱟ';

  @override
  String get serverKeyStored =>
      'ᱥᱩᱢᱩᱝ ᱟᱢᱟᱜ ᱥᱟᱨᱵᱷᱟᱨ ᱪᱟᱹᱵᱤ ᱠᱷᱚᱡ ᱞᱮᱠᱷᱟᱱ᱾ ᱱᱚᱣᱟ ᱯᱷᱚᱱ ᱨᱮᱱᱟᱜ ᱨᱩᱠᱷᱤᱭᱟᱹ ᱡᱟᱭᱜᱟ ᱨᱮ ᱫᱚᱦᱚᱜᱼᱟ᱾';

  @override
  String get removeServer => 'ᱱᱚᱣᱟ ᱥᱟᱨᱵᱷᱟᱨ ᱚᱪᱚᱜ ᱢᱮ';

  @override
  String get serverRemoved => 'ᱱᱚᱣᱟ ᱯᱷᱚᱱ ᱠᱷᱚᱱ ᱥᱟᱨᱵᱷᱟᱨ ᱚᱪᱚᱜ ᱮᱱᱟ';

  @override
  String get adultConfirmed => 'ᱟᱢᱟᱜ ᱩᱢᱮᱨ 18 ᱥᱮᱨᱢᱟ ᱥᱮ ᱵᱟᱹᱲᱛᱤ';

  @override
  String consented(String provider) {
    return 'ᱱᱚᱣᱟ ᱰᱟᱴᱟ $provider ᱴᱷᱮᱱ ᱠᱩᱞ ᱞᱟᱹᱜᱤᱫ ᱟᱢ ᱨᱟᱹᱡᱤ ᱟᱠᱟᱱᱟᱢ';
  }

  @override
  String get quickMatchDamaged =>
      'ᱯᱷᱟᱭᱤᱞ ᱵᱟᱹᱲᱤᱡ ᱠᱟᱛᱮ ᱥᱮᱴᱮᱨ ᱮᱱᱟ᱾ ᱟᱨᱦᱚᱸ ᱰᱟᱣᱱᱞᱳᱰ ᱢᱮ᱾';

  @override
  String quickMatchFull(int mb) {
    return 'ᱱᱚᱣᱟ ᱯᱷᱚᱱ ᱨᱮ ᱡᱟᱭᱜᱟ ᱟᱹᱰᱤ ᱠᱚᱢ ᱜᱮᱭᱟ᱾ $mb MB ᱠᱷᱟᱹᱞᱤᱭ ᱢᱮ, ᱚᱱᱟ ᱛᱟᱭᱚᱢ ᱪᱟᱞᱟᱣ ᱢᱮ᱾';
  }

  @override
  String get cancelDownload => 'ᱰᱟᱣᱱᱞᱳᱰ ᱵᱟᱹᱛᱤᱞ ᱢᱮ';

  @override
  String get restoreKeepsSettings => 'ᱟᱢᱟᱜ ᱥᱮᱴᱤᱝ';

  @override
  String get unitCm => 'cm';

  @override
  String get goalNotSaved => 'ᱴᱟᱨᱜᱮᱴ ᱵᱟᱝ ᱥᱟᱧᱪᱟᱣ ᱞᱮᱱᱟ';

  @override
  String goalSavedWeight(String kcal, String kg) {
    return 'ᱟᱢᱟᱜ ᱴᱟᱨᱜᱮᱴ ᱫᱚ ᱫᱤᱱᱟᱹᱢ $kcal kcal ᱠᱟᱱᱟ᱾ ᱚᱡᱚᱱ ᱥᱟᱧᱪᱟᱣ ᱮᱱᱟ: $kg kg᱾';
  }

  @override
  String get todayWord => 'ᱛᱮᱦᱮᱧ';

  @override
  String barsOnly(String day) {
    return 'ᱥᱩᱢᱩᱝ $day ᱚᱞ ᱟᱠᱟᱱᱟ';
  }

  @override
  String barsOneFull(String day) {
    return 'ᱥᱩᱢᱩᱝ $day ᱯᱩᱨᱟᱹ ᱢᱟᱦᱟᱸ ᱠᱟᱱᱟ';
  }

  @override
  String barsEnds(String high, String low) {
    return 'ᱡᱚᱛᱚ ᱠᱷᱚᱱ ᱡᱟᱹᱥᱛᱤ $high, ᱡᱚᱛᱚ ᱠᱷᱚᱱ ᱠᱚᱢ $low';
  }

  @override
  String get barsSame => 'ᱡᱚᱛᱚ ᱯᱩᱨᱟᱹ ᱢᱟᱦᱟᱸ ᱨᱮ ᱥᱚᱢᱟᱱ';

  @override
  String barsMeals(int low, int high) {
    return 'ᱫᱤᱱᱟᱹᱢ $low ᱠᱷᱚᱱ $high ᱡᱚᱢ ᱧᱩ';
  }

  @override
  String barsMealsSame(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ᱡᱚᱢ ᱧᱩ',
      one: '$count ᱡᱚᱢ ᱧᱩ',
    );
    return 'ᱫᱤᱱᱟᱹᱢ $_temp0';
  }

  @override
  String get weightAboveZero => '0 g ᱠᱷᱚᱱ ᱵᱟᱹᱲᱛᱤ ᱚᱡᱚᱱ ᱮᱢ ᱢᱮ᱾';

  @override
  String get foodNotSaved => 'ᱡᱚᱢᱟᱜ ᱵᱟᱝ ᱥᱟᱧᱪᱟᱣ ᱞᱮᱱᱟ';

  @override
  String get searching => 'ᱯᱟᱱᱛᱮᱜ ᱠᱟᱱᱟ';

  @override
  String foodsFound(int count, String query) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ᱡᱚᱢᱟᱜ',
      one: '$count ᱡᱚᱢᱟᱜ',
    );
    return '“$query” ᱞᱟᱹᱜᱤᱫ $_temp0';
  }

  @override
  String saveMealOpen(int count) {
    return 'ᱡᱚᱢ ᱧᱩ ᱥᱟᱧᱪᱟᱣ ᱢᱮ, $count ᱧᱮᱞ ᱵᱤᱰᱟᱹᱣ ᱞᱟᱹᱜᱤᱫ';
  }

  @override
  String get deleteMeal => 'ᱡᱚᱢ ᱧᱩ ᱢᱮᱴᱟᱣ ᱢᱮ';

  @override
  String get savedMealEmpty =>
      'ᱱᱚᱣᱟ ᱡᱚᱢ ᱧᱩ ᱠᱷᱟᱹᱞᱤ ᱜᱮᱭᱟ᱾ ᱢᱤᱫᱴᱟᱝ ᱡᱚᱢᱟᱜ ᱥᱮᱞᱮᱫ ᱢᱮ, ᱥᱮ ᱱᱚᱣᱟ ᱢᱮᱴᱟᱣ ᱢᱮ᱾';

  @override
  String get whichMeal => 'ᱱᱚᱣᱟ ᱚᱠᱟ ᱚᱠᱛᱚ ᱨᱮᱱᱟᱜ ᱡᱚᱢ ᱠᱟᱱᱟ?';

  @override
  String get micFailedTitle => 'ᱢᱟᱭᱤᱠ ᱵᱟᱝ ᱮᱦᱚᱵ ᱞᱮᱱᱟ';

  @override
  String get micStarting => 'ᱛᱷᱚᱲᱟ ᱛᱟᱹᱝᱜᱤᱭ ᱢᱮ';

  @override
  String get micStartingNote => 'ᱢᱟᱭᱤᱠ ᱮᱦᱚᱵᱚᱜ ᱠᱟᱱᱟ';

  @override
  String get recordingLost =>
      'ᱮᱯ ᱨᱮᱠᱚᱨᱰᱤᱝ ᱵᱟᱭ ᱵᱮᱵᱷᱟᱨ ᱫᱟᱲᱮᱭᱟᱫᱟ᱾ ᱟᱨᱦᱚᱸ ᱵᱤᱰᱟᱹᱣ ᱢᱮ, ᱥᱮ ᱟᱢᱟᱜ ᱡᱚᱢ ᱧᱩ ᱴᱟᱭᱤᱯ ᱢᱮ᱾';

  @override
  String get speakMore => 'ᱨᱚᱲ ᱛᱮ ᱥᱮᱞᱮᱫ ᱢᱮ';

  @override
  String get openPhoneSettings => 'ᱯᱷᱚᱱ ᱥᱮᱴᱤᱝ ᱡᱷᱤᱡ ᱢᱮ';

  @override
  String get noCamera => 'ᱠᱮᱢᱨᱟ ᱵᱚᱸᱫᱚ ᱢᱮᱱᱟᱜᱼᱟ';

  @override
  String get cameraDenied =>
      'CaloLens ᱫᱚ ᱠᱮᱢᱨᱟ ᱵᱮᱵᱷᱟᱨ ᱨᱮᱱᱟᱜ ᱟᱹᱱᱩᱢᱚᱛᱤ ᱵᱟᱭ ᱧᱟᱢ ᱟᱠᱟᱫᱟ᱾ ᱯᱷᱚᱱ ᱥᱮᱴᱤᱝ ᱨᱮ ᱟᱹᱱᱩᱢᱚᱛᱤ ᱮᱢ ᱢᱮ, ᱥᱮ ᱜᱮᱞᱟᱨᱤ ᱠᱷᱚᱱ ᱢᱤᱫᱴᱟᱝ ᱯᱷᱚᱴᱚ ᱵᱟᱪᱷᱟᱣ ᱢᱮ᱾';

  @override
  String get galleryClosed => 'ᱜᱮᱞᱟᱨᱤ ᱵᱟᱝ ᱡᱷᱤᱡ ᱞᱮᱱᱟ';

  @override
  String get galleryFailed => 'ᱟᱨᱦᱚᱸ ᱵᱤᱰᱟᱹᱣ ᱢᱮ, ᱥᱮ ᱯᱷᱚᱴᱚ ᱛᱩᱞ ᱢᱮ᱾';

  @override
  String get photoStays => 'ᱱᱚᱣᱟ ᱯᱷᱚᱱ ᱨᱮᱜᱮ ᱯᱟᱲᱦᱟᱣᱚᱜᱼᱟ᱾ ᱪᱮᱫ ᱦᱚᱸ ᱵᱟᱝ ᱠᱩᱞᱚᱜᱼᱟ᱾';

  @override
  String get appFailed => 'ᱮᱯ ᱨᱮ ᱮᱴᱠᱮᱴᱚᱬᱮ ᱦᱩᱭ ᱮᱱᱟ᱾ ᱟᱨᱦᱚᱸ ᱵᱤᱰᱟᱹᱣ ᱢᱮ᱾';

  @override
  String photoAsk(String provider) {
    return 'ᱚᱱᱟ ᱵᱚᱫᱚᱞ $provider ᱠᱩᱞᱤᱭᱮ ᱢᱮ';
  }

  @override
  String dayEmpty(String day) {
    return '$day, ᱪᱮᱫ ᱦᱚᱸ ᱵᱟᱝ ᱚᱞ ᱟᱠᱟᱱᱟ';
  }

  @override
  String dayKcal(String day, String kcal) {
    return '$day, $kcal kcal';
  }

  @override
  String dayKcalOf(String day, String kcal, String goal) {
    return '$day, $goal ᱨᱮ $kcal kcal';
  }

  @override
  String get whatDidYouEatYesterday => 'ᱦᱚᱞᱟ ᱪᱮᱫ ᱮᱢ ᱡᱚᱢ ᱠᱮᱫᱟ?';

  @override
  String whatDidYouEatOn(String day) {
    return '$day ᱪᱮᱫ ᱮᱢ ᱡᱚᱢ ᱠᱮᱫᱟ?';
  }

  @override
  String foodChanged(String food) {
    return '$food ᱵᱚᱫᱚᱞ ᱮᱱᱟ';
  }

  @override
  String triedTimes(int count) {
    return '$count ᱫᱷᱟᱣ ᱵᱤᱰᱟᱹᱣ ᱮᱱᱟ᱾';
  }

  @override
  String get serverNeedsKey => 'ᱟᱢᱟᱜ ᱥᱟᱨᱵᱷᱟᱨ ᱪᱟᱹᱵᱤ ᱠᱷᱚᱡ ᱮᱫᱟᱭ᱾ ᱱᱚᱸᱰᱮ ᱮᱢ ᱢᱮ᱾';

  @override
  String get noServerHere =>
      'ᱱᱚᱣᱟ ᱴᱷᱤᱠᱟᱹᱱᱟᱹ ᱨᱮ AI ᱥᱮᱵᱟ ᱵᱟᱹᱱᱩᱜᱼᱟ᱾ ᱴᱷᱤᱠᱟᱹᱱᱟᱹ ᱫᱚ ᱡᱟᱹᱥᱛᱤ ᱫᱷᱟᱣ /v1 ᱨᱮ ᱪᱟᱵᱟᱜᱼᱟ᱾';

  @override
  String setupNotSaved(String provider) {
    return '$provider ᱠᱟᱹᱢᱤ ᱮᱫᱟᱭ, ᱢᱮᱱᱠᱷᱟᱱ ᱱᱚᱣᱟ ᱯᱷᱚᱱ ᱟᱢᱟᱜ ᱥᱮᱴᱟᱯ ᱵᱟᱭ ᱥᱟᱧᱪᱟᱣ ᱫᱟᱲᱮᱭᱟᱫᱟ᱾ ᱟᱨᱦᱚᱸ ᱵᱤᱰᱟᱹᱣ ᱢᱮ᱾';
  }

  @override
  String get aiNotOpened => 'ᱟᱢᱟᱜ AI ᱥᱮᱴᱤᱝ ᱵᱟᱝ ᱡᱷᱤᱡ ᱞᱮᱱᱟ᱾';

  @override
  String get keyNotRemoved => 'ᱪᱟᱹᱵᱤ ᱵᱟᱝ ᱚᱪᱚᱜ ᱞᱮᱱᱟ᱾';

  @override
  String get serverNotRemoved => 'ᱥᱟᱨᱵᱷᱟᱨ ᱵᱟᱝ ᱚᱪᱚᱜ ᱞᱮᱱᱟ᱾';

  @override
  String get setupNotRestored => 'ᱵᱟᱝ ᱨᱩᱣᱟᱹᱲ ᱟᱹᱜᱩ ᱞᱮᱱᱟ᱾ ᱟᱨᱦᱚᱸ ᱥᱮᱴᱟᱯ ᱢᱮ᱾';

  @override
  String get backupSaveFailed =>
      'ᱵᱮᱠᱟᱯ ᱵᱟᱝ ᱥᱟᱧᱪᱟᱣ ᱞᱮᱱᱟ᱾ ᱟᱨᱦᱚᱸ ᱵᱤᱰᱟᱹᱣ ᱢᱮ, ᱥᱮ ᱮᱴᱟᱜ ᱡᱟᱭᱜᱟ ᱵᱟᱪᱷᱟᱣ ᱢᱮ᱾';

  @override
  String get backupReadFailed =>
      'ᱮᱯ ᱱᱚᱣᱟ ᱯᱷᱟᱭᱤᱞ ᱵᱟᱭ ᱯᱟᱲᱦᱟᱣ ᱫᱟᱲᱮᱭᱟᱫᱟ᱾ ᱟᱨᱦᱚᱸ ᱵᱟᱪᱷᱟᱣ ᱢᱮ᱾';

  @override
  String get backupRestoreFailed =>
      'ᱵᱮᱠᱟᱯ ᱵᱟᱝ ᱨᱩᱣᱟᱹᱲ ᱟᱹᱜᱩ ᱞᱮᱱᱟ᱾ ᱪᱮᱫ ᱦᱚᱸ ᱵᱟᱝ ᱵᱚᱫᱚᱞ ᱞᱮᱱᱟ᱾ ᱟᱨᱦᱚᱸ ᱵᱤᱰᱟᱹᱣ ᱢᱮ᱾';

  @override
  String get backupSaved => 'ᱵᱮᱠᱟᱯ ᱥᱟᱧᱪᱟᱣ ᱮᱱᱟ';

  @override
  String get backupNotSaved => 'ᱵᱮᱠᱟᱯ ᱵᱟᱝ ᱥᱟᱧᱪᱟᱣ ᱞᱮᱱᱟ';

  @override
  String get backupRestored => 'ᱵᱮᱠᱟᱯ ᱨᱩᱣᱟᱹᱲ ᱟᱹᱜᱩ ᱮᱱᱟ';

  @override
  String get backupNotRestored => 'ᱵᱮᱠᱟᱯ ᱵᱟᱝ ᱨᱩᱣᱟᱹᱲ ᱟᱹᱜᱩ ᱞᱮᱱᱟ';

  @override
  String get openAgain => 'ᱡᱷᱤᱡ ᱢᱮ';

  @override
  String get shortcutsFailed =>
      'ᱟᱢᱟᱜ ᱠᱩᱥᱤᱭᱟᱜ ᱟᱨ ᱱᱮᱛᱟᱨ ᱡᱚᱢ ᱟᱠᱟᱱ ᱡᱚᱢᱟᱜ ᱠᱚ ᱵᱟᱝ ᱡᱷᱤᱡ ᱞᱮᱱᱟ᱾';

  @override
  String foodsNotAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ᱡᱚᱢᱟᱜ ᱵᱟᱝ ᱥᱮᱞᱮᱫ ᱞᱮᱱᱟ',
      one: '$count ᱡᱚᱢᱟᱜ ᱵᱟᱝ ᱥᱮᱞᱮᱫ ᱞᱮᱱᱟ',
    );
    return '$_temp0';
  }

  @override
  String get checkEstimate => 'ᱟᱱᱫᱟᱡᱽ ᱧᱮᱞ ᱵᱤᱰᱟᱹᱣ ᱢᱮ';

  @override
  String withProtein(String protein) {
    return 'ᱯᱨᱚᱴᱤᱱ $protein g ᱥᱟᱶ';
  }

  @override
  String get mealChanged => 'ᱡᱚᱢ ᱧᱩ ᱵᱚᱫᱚᱞ ᱮᱱᱟ';

  @override
  String get barcodeStays => 'ᱱᱚᱣᱟ ᱯᱷᱚᱱ ᱨᱮᱜᱮ ᱯᱟᱱᱛᱮᱜᱼᱟ᱾ ᱪᱮᱫ ᱦᱚᱸ ᱵᱟᱝ ᱠᱩᱞᱚᱜᱼᱟ᱾';

  @override
  String get micLeftTitle => 'ᱨᱮᱠᱚᱨᱰᱤᱝ ᱵᱚᱸᱫᱚ ᱮᱱᱟ';

  @override
  String get micLeft =>
      'ᱟᱢ ᱮᱯ ᱠᱷᱚᱱ ᱚᱰᱚᱠ ᱞᱮᱱ ᱠᱷᱟᱱ, ᱥᱮ ᱥᱠᱨᱤᱱ ᱵᱚᱸᱫᱚ ᱞᱮᱱ ᱠᱷᱟᱱ, ᱨᱮᱠᱚᱨᱰᱤᱝ ᱵᱚᱸᱫᱚᱜᱼᱟ᱾ ᱪᱮᱫ ᱦᱚᱸ ᱵᱟᱝ ᱠᱩᱞ ᱞᱮᱱᱟ᱾';

  @override
  String get setupLeft => 'ᱥᱮᱴᱟᱯ ᱵᱟᱝ ᱥᱟᱧᱪᱟᱣ ᱞᱮᱱᱟ';

  @override
  String get photosTitle => 'ᱡᱚᱢ ᱧᱩ ᱯᱷᱚᱴᱚ';

  @override
  String get photosNote => 'ᱚᱠᱟ ᱡᱚᱢ ᱧᱩ ᱨᱮᱱᱟᱜ ᱯᱷᱚᱴᱚ ᱮᱢ ᱛᱩᱞ ᱟᱠᱟᱫᱟ, ᱚᱱᱟ ᱡᱚᱛᱚ';

  @override
  String get photosEmpty => 'ᱱᱤᱛ ᱦᱟᱹᱵᱤᱡ ᱯᱷᱚᱴᱚ ᱵᱟᱹᱱᱩᱜᱼᱟ';

  @override
  String get photosEmptyBody =>
      'ᱯᱷᱚᱴᱚ ᱛᱮ ᱡᱚᱢ ᱧᱩ ᱚᱞ ᱢᱮ, ᱚᱱᱟ ᱛᱟᱭᱚᱢ ᱱᱚᱸᱰᱮ ᱟᱨᱦᱚᱸ ᱧᱮᱞ ᱫᱟᱲᱮᱭᱟᱜᱼᱟᱢ᱾';

  @override
  String get photosOff => 'ᱯᱷᱚᱴᱚ ᱵᱟᱝ ᱫᱚᱦᱚᱜ ᱠᱟᱱᱟ';

  @override
  String get photosOffBody =>
      'ᱱᱚᱣᱟ ᱪᱟᱹᱞᱩᱭ ᱢᱮ, ᱚᱱᱟ ᱛᱟᱭᱚᱢ ᱟᱢ ᱚᱠᱟ ᱡᱚᱢ ᱧᱩ ᱮᱢ ᱚᱞᱟ, ᱚᱱᱟ ᱨᱮᱱᱟᱜ ᱯᱷᱚᱴᱚ ᱱᱚᱣᱟ ᱯᱷᱚᱱ ᱨᱮᱜᱮ ᱛᱟᱦᱮᱱᱟ᱾';

  @override
  String get photosFailed => 'ᱮᱯ ᱟᱢᱟᱜ ᱯᱷᱚᱴᱚ ᱠᱚ ᱵᱟᱭ ᱯᱟᱲᱦᱟᱣ ᱫᱟᱲᱮᱭᱟᱫᱟ᱾';

  @override
  String get photosWhere =>
      'ᱟᱢᱟᱜ ᱯᱷᱚᱴᱚ ᱠᱚ ᱫᱚ ᱥᱩᱢᱩᱝ ᱱᱚᱣᱟ ᱯᱷᱚᱱ ᱨᱮ ᱢᱮᱱᱟᱜᱼᱟ᱾ ᱵᱮᱠᱟᱯ ᱯᱷᱟᱭᱤᱞ ᱨᱮ ᱵᱟᱹᱱᱩᱜᱼᱟ᱾';

  @override
  String get photosDeleteAll => 'ᱡᱚᱛᱚ ᱯᱷᱚᱴᱚ ᱢᱮᱴᱟᱣ ᱢᱮ';

  @override
  String get photosDeleteAllTitle => 'ᱡᱚᱛᱚ ᱡᱚᱢ ᱧᱩ ᱯᱷᱚᱴᱚ ᱮᱢ ᱢᱮᱴᱟᱣᱟ?';

  @override
  String get photosDeleteAllBody =>
      'ᱟᱢᱟᱜ ᱡᱚᱢ ᱧᱩ ᱟᱨ ᱚᱱᱟ ᱨᱮᱱᱟᱜ ᱠᱮᱞᱚᱨᱤ ᱛᱟᱦᱮᱱᱟ᱾ ᱯᱷᱚᱴᱚ ᱠᱚ ᱫᱚ ᱟᱨ ᱵᱟᱝ ᱨᱩᱣᱟᱹᱲ ᱟᱹᱜᱩ ᱫᱟᱲᱮᱭᱟᱜᱼᱟ᱾';

  @override
  String get photosDeleted => 'ᱡᱚᱛᱚ ᱯᱷᱚᱴᱚ ᱢᱮᱴᱟᱣ ᱮᱱᱟ';

  @override
  String get photosNotDeleted => 'ᱯᱷᱚᱴᱚ ᱠᱚ ᱵᱟᱝ ᱢᱮᱴᱟᱣ ᱞᱮᱱᱟ᱾ ᱟᱨᱦᱚᱸ ᱵᱤᱰᱟᱹᱣ ᱢᱮ᱾';

  @override
  String get photoDelete => 'ᱯᱷᱚᱴᱚ ᱢᱮᱴᱟᱣ ᱢᱮ';

  @override
  String get photoDeleted => 'ᱯᱷᱚᱴᱚ ᱢᱮᱴᱟᱣ ᱮᱱᱟ';

  @override
  String get photoNotDeleted => 'ᱯᱷᱚᱴᱚ ᱵᱟᱝ ᱢᱮᱴᱟᱣ ᱞᱮᱱᱟ᱾ ᱟᱨᱦᱚᱸ ᱵᱤᱰᱟᱹᱣ ᱢᱮ᱾';

  @override
  String get photoKept => 'ᱯᱷᱚᱴᱚ ᱥᱟᱧᱪᱟᱣ ᱮᱱᱟ';

  @override
  String get photoKeptNote => 'ᱟᱢᱟᱜ ᱡᱚᱛᱚ ᱡᱚᱢ ᱧᱩ ᱯᱷᱚᱴᱚ ᱧᱮᱞ ᱢᱮ';

  @override
  String get photoOpen => 'ᱟᱢᱟᱜ ᱡᱚᱢ ᱧᱩ ᱯᱷᱚᱴᱚ, ᱡᱷᱤᱡ ᱢᱮ';

  @override
  String photoOf(int n, int count) {
    return 'ᱯᱷᱚᱴᱚ $n / $count';
  }

  @override
  String get engineTitle => 'ᱤᱧᱡᱤᱱ';

  @override
  String get engineQuestion => 'ᱚᱠᱚᱭ ᱪᱮᱫ ᱠᱟᱹᱢᱤᱭᱟᱭ?';

  @override
  String get engineIntro =>
      'CaloLens ᱨᱮᱱᱟᱜ ᱱᱤᱡᱚᱨ ᱥᱟᱨᱵᱷᱟᱨ ᱵᱟᱹᱱᱩᱜᱼᱟ, ᱱᱤᱡᱚᱨ AI ᱦᱚᱸ ᱵᱟᱹᱱᱩᱜᱼᱟ᱾ ᱟᱢ ᱵᱟᱪᱷᱟᱣ ᱟᱠᱟᱫ ᱠᱚᱢᱯᱟᱱᱤ ᱠᱚ ᱥᱟᱶ ᱟᱢᱟᱜ ᱮᱠᱟᱣᱩᱱᱴ ᱛᱮ ᱠᱟᱹᱢᱤᱭᱟᱭ, ᱟᱨ ᱢᱤᱢᱤᱫ ᱠᱟᱹᱢᱤ ᱡᱩᱫᱟᱹ ᱡᱩᱫᱟᱹ ᱠᱚᱢᱯᱟᱱᱤ ᱴᱷᱮᱱ ᱠᱩᱞ ᱫᱟᱲᱮᱭᱟᱜᱼᱟᱢ᱾';

  @override
  String get readAgain => 'ᱯᱟᱲᱦᱟᱣ ᱠᱟᱛᱮ ᱨᱟᱹᱡᱤᱜ ᱢᱮ';

  @override
  String get setupTitle => 'ᱟᱢᱟᱜ ᱪᱟᱹᱵᱤ ᱞᱟᱹᱜᱤᱫ ᱥᱟᱞᱦᱟ';

  @override
  String get setupBest => 'ᱡᱚᱛᱚ ᱠᱷᱚᱱ ᱵᱮᱥ';

  @override
  String get setupLow => 'ᱡᱚᱛᱚ ᱠᱷᱚᱱ ᱠᱚᱢ ᱫᱟᱢ';

  @override
  String get setupOne => 'ᱥᱩᱢᱩᱝ ᱢᱤᱫ ᱠᱚᱢᱯᱟᱱᱤ';

  @override
  String get setupOneNote =>
      'ᱡᱚᱛᱚ ᱠᱟᱹᱢᱤ ᱟᱢ ᱵᱟᱪᱷᱟᱣ ᱟᱠᱟᱫ ᱢᱤᱫ ᱠᱚᱢᱯᱟᱱᱤ ᱴᱷᱮᱱ ᱪᱟᱞᱟᱜᱼᱟ';

  @override
  String setupOnly(String provider) {
    return 'ᱥᱩᱢᱩᱝ $provider';
  }

  @override
  String get setupOwn => 'ᱟᱢᱟᱜ ᱱᱤᱡᱚᱨ ᱢᱮᱥᱟ';

  @override
  String setupAll(String provider) {
    return '$provider: ᱡᱚᱛᱚ ᱠᱟᱹᱢᱤ᱾';
  }

  @override
  String setupAllBut(String provider, String jobs) {
    return '$provider: ᱡᱚᱛᱚ ᱠᱟᱹᱢᱤ, ᱥᱩᱢᱩᱝ $jobs ᱵᱟᱝ᱾';
  }

  @override
  String setupPart(String provider, String jobs) {
    return '$provider: $jobs᱾';
  }

  @override
  String setupRest(String provider) {
    return '$provider: ᱥᱟᱨᱮᱡ ᱠᱟᱹᱢᱤ᱾';
  }

  @override
  String andJoin(String first, String last) {
    return '$first ᱟᱨ $last';
  }

  @override
  String get jobsTitle => 'ᱡᱚᱛᱚ ᱠᱟᱹᱢᱤ';

  @override
  String get jobsUnderstand => 'ᱡᱚᱢ ᱧᱩ ᱵᱩᱡᱷᱟᱹᱣ';

  @override
  String get jobsDecide => 'ᱴᱷᱤᱠ ᱡᱚᱢᱟᱜ ᱟᱨ ᱯᱚᱨᱤᱢᱟᱬ ᱵᱟᱪᱷᱟᱣ';

  @override
  String get jobsTell => 'ᱚᱱᱟ ᱵᱟᱵᱚᱛ ᱟᱢ ᱴᱷᱮᱱ ᱞᱟᱹᱭ';

  @override
  String modelBy(String model, String provider) {
    return '$model, $provider';
  }

  @override
  String get keysTitle => 'ᱟᱢᱟᱜ ᱪᱟᱹᱵᱤ ᱠᱚ';

  @override
  String get keyReady => 'ᱪᱟᱹᱵᱤ ᱥᱟᱧᱪᱟᱣ ᱢᱮᱱᱟᱜᱼᱟ';

  @override
  String get googleNote => 'ᱯᱷᱚᱴᱚ, ᱨᱚᱲ ᱟᱨ ᱟᱲᱟᱝ ᱛᱮ ᱯᱟᱲᱦᱟᱣ';

  @override
  String get googleData =>
      'Google ᱨᱮᱱᱟᱜ ᱱᱤᱭᱚᱢ ᱨᱮ ᱚᱞ ᱢᱮᱱᱟᱜᱼᱟ: ᱱᱚᱣᱟ ᱥᱮᱵᱟ ᱫᱚ ᱯᱮᱥᱟ ᱥᱮ ᱵᱮᱯᱟᱨ ᱞᱟᱹᱜᱤᱫ, ᱥᱟᱫᱷᱟᱨᱚᱬ ᱠᱤᱨᱤᱧᱤᱭᱟᱹ ᱠᱚ ᱞᱟᱹᱜᱤᱫ ᱫᱚ ᱵᱟᱝ, ᱟᱨ ᱥᱩᱢᱩᱝ ᱦᱟᱨᱟ ᱟᱠᱟᱱ ᱦᱚᱲ ᱞᱟᱹᱜᱤᱫ᱾ ᱯᱷᱨᱤ ᱪᱟᱹᱵᱤ ᱛᱮ, Google ᱟᱡᱟᱜ ᱡᱤᱱᱤᱥ ᱟᱨᱦᱚᱸ ᱵᱮᱥ ᱵᱮᱱᱟᱣ ᱞᱟᱹᱜᱤᱫ ᱟᱢᱟᱜ ᱯᱷᱚᱴᱚ ᱟᱨ ᱠᱟᱛᱷᱟ ᱵᱮᱵᱷᱟᱨ ᱫᱟᱲᱮᱭᱟᱜᱼᱟᱭ, ᱟᱨ ᱦᱚᱲ ᱠᱚ ᱚᱱᱟ ᱠᱚ ᱯᱟᱲᱦᱟᱣ ᱫᱟᱲᱮᱭᱟᱜᱼᱟ᱾ ᱵᱤᱞᱤᱝ ᱪᱟᱹᱞᱩ ᱛᱟᱦᱮᱱ ᱠᱷᱟᱱ ᱱᱚᱸᱠᱟ ᱵᱟᱭ ᱵᱮᱵᱷᱟᱨᱟ᱾ ᱤᱭᱩᱨᱳᱯᱤᱭᱟᱱ ᱤᱠᱚᱱᱚᱢᱤᱠ ᱮᱨᱤᱭᱟ (EEA), ᱥᱩᱭᱡᱟᱨᱞᱮᱱᱰ ᱟᱨ ᱭᱩᱱᱟᱭᱴᱮᱰ ᱠᱤᱝᱰᱚᱢ ᱨᱮ ᱵᱤᱞᱤᱝ ᱞᱟᱹᱠᱛᱤᱭᱟ᱾ ᱨᱟᱹᱡᱤ ᱢᱟᱲᱟᱝ ᱱᱤᱭᱚᱢ ᱯᱟᱲᱦᱟᱣ ᱢᱮ᱾';

  @override
  String get readTerms => 'ᱱᱤᱭᱚᱢ ᱯᱟᱲᱦᱟᱣ ᱢᱮ';

  @override
  String get whichKey => 'ᱚᱠᱟ ᱪᱟᱹᱵᱤ ᱤᱧ ᱦᱟᱛᱟᱣᱟ?';

  @override
  String get whichKeySarvam =>
      'ᱢᱤᱫ ᱪᱟᱹᱵᱤ: Sarvam AI ᱡᱚᱛᱚ ᱠᱟᱹᱢᱤᱭᱟᱭ ᱟᱨ ᱵᱷᱟᱨᱚᱛ ᱨᱮᱱᱟᱜ ᱯᱟᱹᱨᱥᱤ ᱞᱟᱹᱜᱤᱫ ᱛᱮᱭᱟᱨ ᱟᱠᱟᱱᱟ᱾ ᱥᱩᱢᱩᱝ ᱱᱚᱣᱟ ᱠᱚᱢᱯᱟᱱᱤ ᱜᱮ ᱟᱞᱮ ᱥᱟᱹᱨᱤ ᱡᱚᱢ ᱧᱩ ᱛᱮ ᱞᱮ ᱵᱤᱰᱟᱹᱣ ᱟᱠᱟᱫᱟ᱾';

  @override
  String get whichKeyGoogle =>
      'ᱢᱤᱫ ᱪᱟᱹᱵᱤ: Google ᱦᱚᱸ ᱡᱚᱛᱚ ᱠᱟᱹᱢᱤᱭᱟᱭ, ᱟᱨ ᱚᱱᱟ ᱨᱮᱱᱟᱜ ᱯᱷᱨᱤ ᱯᱞᱟᱱ ᱢᱮᱱᱟᱜᱼᱟ᱾ ᱯᱷᱨᱤ ᱪᱟᱹᱵᱤ ᱛᱮ, ᱟᱢ ᱪᱮᱫ ᱮᱢ ᱠᱩᱞᱟ ᱚᱱᱟ Google ᱵᱮᱵᱷᱟᱨ ᱫᱟᱲᱮᱭᱟᱜᱼᱟᱭ ᱟᱨ ᱦᱚᱲ ᱠᱚ ᱯᱟᱲᱦᱟᱣ ᱫᱟᱲᱮᱭᱟᱜᱼᱟ᱾';

  @override
  String get whichKeyTwo =>
      'ᱵᱟᱨᱭᱟ ᱪᱟᱹᱵᱤ: Sarvam AI ᱟᱨ Google᱾ Google ᱯᱷᱚᱴᱚ ᱧᱮᱞᱟᱭ, Sarvam AI ᱥᱟᱨᱮᱡ ᱠᱟᱹᱢᱤᱭᱟᱭ᱾';

  @override
  String get whichKeyOthers =>
      'ᱱᱚᱸᱰᱮ OpenAI ᱨᱮ ᱟᱲᱟᱝ ᱛᱮ ᱯᱟᱲᱦᱟᱣ ᱵᱟᱹᱱᱩᱜᱼᱟ, ᱟᱨ Anthropic ᱨᱮ ᱨᱚᱲ ᱨᱮᱱᱟᱜ ᱪᱮᱫ ᱠᱟᱹᱢᱤ ᱦᱚᱸ ᱵᱟᱹᱱᱩᱜᱼᱟ᱾ ᱵᱟᱱᱟᱨ ᱜᱮ Sarvam AI ᱥᱮ Google ᱥᱟᱶ ᱡᱚᱛᱚ ᱠᱷᱚᱱ ᱵᱮᱥ ᱠᱟᱹᱢᱤᱭᱟ᱾';

  @override
  String get whichKeyHonest =>
      'ᱱᱚᱣᱟ ᱥᱟᱞᱦᱟ ᱫᱚ ᱠᱚᱢᱯᱟᱱᱤ ᱠᱚ ᱟᱠᱚᱣᱟᱜ ᱢᱚᱰᱮᱞ ᱵᱟᱵᱚᱛ ᱪᱮᱫ ᱠᱚ ᱢᱮᱱᱟ, ᱚᱱᱟ ᱟᱨ Sarvam AI ᱨᱮ ᱟᱞᱮᱭᱟᱜ ᱱᱤᱡᱚᱨ ᱵᱤᱰᱟᱹᱣ ᱠᱷᱚᱱ ᱠᱟᱱᱟ᱾ ᱯᱷᱚᱴᱚ ᱧᱮᱞ ᱨᱮ ᱚᱠᱟ ᱠᱚᱢᱯᱟᱱᱤ ᱵᱮᱥ, ᱚᱱᱟ ᱵᱟᱞᱮ ᱛᱩᱞᱟᱹ ᱟᱠᱟᱫᱟ᱾';

  @override
  String get howTitle => 'CaloLens ᱪᱮᱫ ᱞᱮᱠᱟ ᱠᱟᱹᱢᱤᱭᱟᱭ';

  @override
  String get howNote => 'ᱯᱷᱚᱴᱚ ᱠᱷᱚᱱ ᱮᱞ ᱦᱟᱹᱵᱤᱡ, ᱢᱤᱫ ᱢᱤᱫ ᱠᱟᱛᱮ';

  @override
  String get jobPhotoAbout =>
      'ᱟᱢᱟᱜ ᱯᱷᱚᱴᱚ ᱧᱮᱞ ᱠᱟᱛᱮ ᱡᱚᱛᱚ ᱡᱚᱢᱟᱜ ᱨᱮᱱᱟᱜ ᱧᱩᱛᱩᱢ ᱟᱨ ᱯᱚᱨᱤᱢᱟᱬ ᱞᱟᱹᱭᱟᱭ᱾';

  @override
  String get jobTextAbout =>
      'ᱟᱢ ᱪᱮᱫ ᱮᱢ ᱴᱟᱭᱤᱯ ᱥᱮ ᱨᱚᱲ ᱠᱮᱫᱟ, ᱚᱱᱟ ᱯᱟᱲᱦᱟᱣ ᱠᱟᱛᱮ ᱡᱚᱢᱟᱜ ᱨᱮᱱᱟᱜ ᱧᱩᱛᱩᱢ ᱞᱟᱹᱭᱟᱭ᱾ ᱡᱚᱢᱟᱜ ᱛᱟᱹᱞᱠᱟᱹ ᱨᱮ ᱵᱟᱹᱱᱩᱜ ᱡᱚᱢᱟᱜ ᱨᱮᱱᱟᱜ ᱦᱚᱸ ᱟᱱᱫᱟᱡᱽ ᱮᱢᱟᱭ᱾';

  @override
  String get jobPhotoDecisionAbout =>
      'ᱟᱨᱦᱚᱸ ᱯᱷᱚᱴᱚ ᱧᱮᱞ ᱠᱟᱛᱮ ᱠᱷᱟᱴᱚ ᱠᱩᱠᱞᱤ ᱨᱮᱱᱟᱜ ᱛᱮᱞᱟ ᱮᱢᱟᱭ᱾ ᱛᱟᱹᱞᱠᱟᱹ ᱨᱮᱱᱟᱜ ᱚᱠᱟ ᱡᱚᱢᱟᱜ ᱠᱟᱱᱟ? ᱛᱤᱱᱟᱹᱜ ᱢᱮᱱᱟᱜᱼᱟ? ᱛᱤᱱᱟᱹᱜ ᱥᱩᱱᱩᱢ? ᱯᱟᱹᱠᱟᱹ ᱵᱟᱝ ᱠᱷᱟᱱ, ᱮᱯ ᱟᱢ ᱠᱩᱞᱤᱢᱮᱭᱟᱭ᱾';

  @override
  String get jobTextDecisionAbout =>
      'ᱟᱨᱦᱚᱸ ᱟᱢᱟᱜ ᱠᱟᱛᱷᱟ ᱯᱟᱲᱦᱟᱣ ᱠᱟᱛᱮ ᱠᱷᱟᱴᱚ ᱠᱩᱠᱞᱤ ᱨᱮᱱᱟᱜ ᱛᱮᱞᱟ ᱮᱢᱟᱭ᱾ ᱛᱟᱹᱞᱠᱟᱹ ᱨᱮᱱᱟᱜ ᱚᱠᱟ ᱡᱚᱢᱟᱜ ᱠᱟᱱᱟ? ᱛᱤᱱᱟᱹᱜ ᱥᱩᱱᱩᱢ? ᱯᱟᱹᱠᱟᱹ ᱵᱟᱝ ᱠᱷᱟᱱ, ᱮᱯ ᱟᱢ ᱠᱩᱞᱤᱢᱮᱭᱟᱭ᱾';

  @override
  String get jobSummaryAbout =>
      'ᱥᱟᱧᱪᱟᱣ ᱟᱠᱟᱱ ᱡᱚᱢ ᱧᱩ ᱵᱟᱵᱚᱛ ᱠᱤᱪᱷᱩ ᱟᱹᱭᱟᱹᱛ ᱚᱞᱟᱭ, ᱥᱩᱢᱩᱝ ᱟᱢ ᱯᱟᱹᱠᱟᱹ ᱟᱠᱟᱫ ᱮᱞ ᱠᱷᱚᱱ᱾';

  @override
  String get jobSpeechAbout => 'ᱟᱢ ᱪᱮᱫ ᱮᱢ ᱨᱚᱲᱟ, ᱚᱱᱟ ᱚᱞᱟᱭ᱾';

  @override
  String get jobVoiceAbout => 'ᱠᱷᱟᱴᱚ ᱠᱟᱛᱷᱟ ᱟᱢ ᱞᱟᱹᱜᱤᱫ ᱟᱲᱟᱝ ᱛᱮ ᱯᱟᱲᱦᱟᱣᱟᱭ᱾';

  @override
  String get jobPhotoOff => 'ᱟᱢ ᱜᱮᱢ ᱡᱚᱢᱟᱜ ᱵᱟᱪᱷᱟᱣᱟ, ᱥᱮ ᱞᱚᱜᱚᱱ ᱧᱟᱢ ᱩᱫᱩᱜᱟᱭ';

  @override
  String get jobTextOff => 'ᱱᱚᱣᱟ ᱯᱷᱚᱱ ᱨᱮᱱᱟᱜ ᱟᱞᱜᱟ ᱱᱤᱭᱚᱢ ᱛᱮ ᱡᱚᱢᱟᱜ ᱧᱟᱢᱚᱜᱼᱟ';

  @override
  String get jobDecisionOff =>
      'ᱟᱞᱜᱟ ᱱᱤᱭᱚᱢ ᱛᱮ ᱵᱟᱪᱷᱟᱣᱚᱜᱼᱟ, ᱟᱨ ᱮᱯ ᱟᱢ ᱵᱟᱹᱲᱛᱤ ᱠᱩᱞᱤᱢᱮᱭᱟᱭ';

  @override
  String get jobSummaryOff => 'ᱮᱯ ᱢᱤᱫ ᱥᱟᱫᱷᱟᱨᱚᱬ ᱟᱹᱭᱟᱹᱛ ᱚᱞᱟᱭ';

  @override
  String get jobSpeechOff => 'ᱚᱱᱟ ᱵᱚᱫᱚᱞ ᱟᱢ ᱮᱢ ᱴᱟᱭᱤᱯᱟ';

  @override
  String get jobVoiceOff => 'ᱟᱲᱟᱝ ᱛᱮ ᱯᱟᱲᱦᱟᱣ ᱵᱟᱝ';

  @override
  String jobIsOff(String job) {
    return '$job: ᱵᱚᱸᱫᱚ';
  }

  @override
  String jobNowBy(String job, String model) {
    return '$job: $model';
  }

  @override
  String get withoutAi => 'ᱵᱮᱜᱚᱨ AI ᱛᱮ';

  @override
  String get moreProviders => 'ᱟᱨᱦᱚᱸ AI ᱠᱚᱢᱯᱟᱱᱤ';

  @override
  String get addKey => 'ᱟᱢᱟᱜ ᱪᱟᱹᱵᱤ ᱥᱮᱞᱮᱫ ᱢᱮ';

  @override
  String get addServer => 'ᱴᱷᱤᱠᱟᱹᱱᱟᱹ ᱥᱮᱞᱮᱫ ᱢᱮ';

  @override
  String get suggested => 'ᱥᱟᱞᱦᱟ';

  @override
  String get freeTier => 'ᱯᱷᱨᱤ ᱯᱞᱟᱱ';

  @override
  String get traitStrongest => 'ᱡᱚᱛᱚ ᱠᱷᱚᱱ ᱫᱟᱲᱮᱭᱟᱱ, ᱵᱟᱹᱭ ᱛᱮ ᱠᱟᱹᱢᱤᱭᱟ, ᱫᱟᱢ ᱵᱟᱹᱲᱛᱤ';

  @override
  String get traitBalanced => 'ᱡᱚᱛᱚ ᱥᱮᱡ ᱠᱷᱚᱱ ᱵᱮᱥ';

  @override
  String get traitFast => 'ᱞᱚᱜᱚᱱ, ᱫᱟᱢ ᱠᱚᱢ';

  @override
  String get traitDecides => 'ᱵᱟᱪᱷᱟᱣ ᱞᱟᱹᱜᱤᱫ ᱛᱮᱭᱟᱨ, ᱛᱤᱱᱟᱹᱜ ᱯᱟᱹᱠᱟᱹ ᱚᱱᱟ ᱞᱟᱹᱭᱟᱭ';

  @override
  String get traitIndian => 'ᱵᱷᱟᱨᱚᱛ ᱨᱮᱱᱟᱜ ᱯᱟᱹᱨᱥᱤ ᱞᱟᱹᱜᱤᱫ ᱛᱮᱭᱟᱨ';

  @override
  String priceTokens(String input, String output) {
    return 'ᱠᱩᱞ $input, ᱛᱮᱞᱟ $output';
  }

  @override
  String priceTokensIn(String input) {
    return 'ᱠᱩᱞ $input, ᱛᱮᱞᱟ ᱯᱷᱨᱤ';
  }

  @override
  String priceMinute(String price) {
    return 'ᱢᱤᱫ ᱢᱤᱱᱤᱴ ᱨᱮ $price';
  }

  @override
  String priceCharacters(String price) {
    return '1,000 ᱟᱠᱷᱚᱨ ᱞᱟᱹᱜᱤᱫ $price';
  }

  @override
  String get priceNote =>
      'ᱫᱤᱥᱟᱢᱵᱟᱨ 2026 ᱨᱮᱱᱟᱜ ᱫᱟᱢ ᱛᱟᱹᱞᱠᱟᱹ ᱠᱷᱚᱱ, ᱵᱮᱜᱚᱨ ᱴᱮᱠᱥ ᱛᱮ᱾ ᱛᱮᱦᱮᱧ ᱨᱮᱱᱟᱜ ᱫᱟᱢ ᱟᱢᱟᱜ ᱠᱚᱢᱯᱟᱱᱤ ᱨᱮᱱᱟᱜ ᱱᱤᱡᱚᱨ ᱥᱟᱦᱴᱟ ᱨᱮ ᱢᱮᱱᱟᱜᱼᱟ᱾';

  @override
  String get openaiNoVoice =>
      'OpenAI ᱫᱚ 6 ᱡᱟᱱᱣᱟᱨᱤ 2027 ᱨᱮ ᱟᱲᱟᱝ ᱛᱮ ᱯᱟᱲᱦᱟᱣ ᱨᱮᱱᱟᱜ ᱢᱚᱰᱮᱞ ᱠᱚ ᱵᱚᱸᱫᱚᱭᱟᱭ, ᱚᱱᱟᱛᱮ CaloLens ᱨᱮ ᱚᱱᱟ ᱠᱚ ᱵᱟᱝ ᱮᱢᱚᱜ ᱠᱟᱱᱟ᱾';

  @override
  String cannotDo(String provider) {
    return '$provider ᱴᱷᱮᱱ ᱱᱚᱣᱟ ᱞᱟᱹᱜᱤᱫ ᱢᱚᱰᱮᱞ ᱵᱟᱹᱱᱩᱜᱼᱟ᱾';
  }

  @override
  String otherModelsOf(String provider) {
    return '$provider ᱨᱮᱱᱟᱜ ᱟᱨᱦᱚᱸ ᱢᱚᱰᱮᱞ';
  }

  @override
  String modelCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ᱢᱚᱰᱮᱞ',
      one: '$n ᱢᱚᱰᱮᱞ',
    );
    return '$_temp0';
  }

  @override
  String get otherModelsNote =>
      'ᱛᱮᱦᱮᱧ ᱟᱢᱟᱜ ᱠᱚᱢᱯᱟᱱᱤ ᱨᱮᱱᱟᱜ ᱛᱟᱹᱞᱠᱟᱹ ᱨᱮ ᱢᱮᱱᱟᱜᱼᱟ᱾ ᱱᱚᱣᱟ ᱠᱚ ᱚᱠᱚᱭ ᱦᱚᱸ CaloLens ᱥᱟᱶ ᱵᱟᱠᱚ ᱵᱤᱰᱟᱹᱣ ᱟᱠᱟᱫᱟ᱾';

  @override
  String get loadingModels => 'ᱛᱮᱦᱮᱧ ᱨᱮᱱᱟᱜ ᱢᱚᱰᱮᱞ ᱯᱟᱱᱛᱮᱜ ᱠᱟᱱᱟ';

  @override
  String get listNotLoaded =>
      'ᱛᱮᱦᱮᱧ ᱨᱮᱱᱟᱜ ᱛᱟᱹᱞᱠᱟᱹ ᱵᱟᱝ ᱡᱷᱤᱡ ᱞᱮᱱᱟ᱾ ᱱᱚᱣᱟ ᱵᱷᱟᱨᱥᱚᱱ ᱚᱠᱟ ᱢᱚᱰᱮᱞ ᱠᱚ ᱵᱟᱰᱟᱭᱟ, ᱚᱱᱟ ᱠᱚ ᱱᱚᱸᱰᱮ ᱢᱮᱱᱟᱜᱼᱟ᱾';

  @override
  String get serverNoList =>
      'ᱱᱚᱣᱟ ᱥᱟᱨᱵᱷᱟᱨ ᱟᱡᱟᱜ ᱢᱚᱰᱮᱞ ᱨᱮᱱᱟᱜ ᱛᱟᱹᱞᱠᱟᱹ ᱵᱟᱭ ᱮᱢ ᱞᱮᱫᱟ᱾';

  @override
  String get modelGone =>
      'ᱱᱤᱛᱚᱜ ᱠᱚᱢᱯᱟᱱᱤ ᱨᱮᱱᱟᱜ ᱛᱟᱹᱞᱠᱟᱹ ᱨᱮ ᱵᱟᱹᱱᱩᱜᱼᱟ᱾ ᱮᱴᱟᱜ ᱢᱤᱫᱴᱟᱝ ᱵᱟᱪᱷᱟᱣ ᱢᱮ᱾';

  @override
  String get modelNameServer =>
      'ᱟᱢᱟᱜ ᱥᱟᱨᱵᱷᱟᱨ ᱨᱮ ᱚᱠᱟ ᱧᱩᱛᱩᱢ ᱢᱮᱱᱟᱜᱼᱟ, ᱴᱷᱤᱠ ᱚᱱᱟ ᱜᱮ';

  @override
  String get useIt => 'ᱵᱮᱵᱷᱟᱨ ᱢᱮ';

  @override
  String get pickMainModel => 'ᱚᱠᱟ ᱢᱚᱰᱮᱞ?';

  @override
  String get speakNotSet =>
      'ᱱᱤᱛ ᱦᱟᱹᱵᱤᱡ ᱚᱠᱚᱭ ᱦᱚᱸ ᱨᱚᱲ ᱠᱷᱚᱱ ᱵᱟᱠᱚ ᱚᱞ ᱮᱫᱟ᱾ ᱱᱚᱣᱟ ᱠᱟᱹᱢᱤ ᱚᱠᱚᱭ ᱠᱟᱹᱢᱤᱭᱟᱭ, ᱵᱟᱪᱷᱟᱣ ᱢᱮ᱾';

  @override
  String get placePhone => 'ᱱᱚᱣᱟ ᱯᱷᱚᱱ ᱨᱮ';

  @override
  String get placeProvider => 'AI ᱠᱚᱢᱯᱟᱱᱤ ᱴᱷᱮᱱ ᱠᱩᱞ ᱟᱠᱟᱱ';

  @override
  String get placeYou => 'ᱟᱢ';

  @override
  String get mapTable => 'ᱡᱚᱢᱟᱜ ᱛᱟᱹᱞᱠᱟᱹ';

  @override
  String get mapMaths => 'ᱦᱤᱥᱟᱹᱵ';

  @override
  String get mapDiary => 'ᱰᱟᱭᱨᱤ';

  @override
  String get mapPhoto => 'ᱯᱷᱚᱴᱚ';

  @override
  String get mapVoice => 'ᱟᱲᱟᱝ';

  @override
  String get mapWordsIn => 'ᱠᱟᱛᱷᱟ';

  @override
  String mapWords(String providers) {
    return 'ᱢᱤᱫᱴᱟᱝ ᱪᱤᱛᱟᱹᱨ᱾ ᱟᱢ ᱯᱷᱚᱱ ᱨᱮ ᱯᱷᱚᱴᱚ, ᱟᱢᱟᱜ ᱟᱲᱟᱝ ᱥᱮ ᱠᱟᱛᱷᱟ ᱮᱢ ᱮᱢᱟ᱾ ᱡᱚᱢᱟᱜ ᱛᱟᱹᱞᱠᱟᱹ, ᱦᱤᱥᱟᱹᱵ ᱟᱨ ᱰᱟᱭᱨᱤ ᱯᱷᱚᱱ ᱨᱮᱜᱮ ᱢᱮᱱᱟᱜᱼᱟ᱾ ᱯᱷᱚᱱ $providers ᱠᱷᱚᱱ ᱜᱚᱲᱚ ᱠᱷᱚᱡᱟᱭ ᱟᱨ ᱠᱟᱛᱷᱟ ᱨᱩᱣᱟᱹᱲ ᱧᱟᱢᱟᱭ᱾';
  }

  @override
  String get mapWordsOffline =>
      'ᱢᱤᱫᱴᱟᱝ ᱪᱤᱛᱟᱹᱨ᱾ ᱟᱢ ᱯᱷᱚᱱ ᱨᱮ ᱯᱷᱚᱴᱚ, ᱟᱢᱟᱜ ᱟᱲᱟᱝ ᱥᱮ ᱠᱟᱛᱷᱟ ᱮᱢ ᱮᱢᱟ᱾ ᱡᱚᱢᱟᱜ ᱛᱟᱹᱞᱠᱟᱹ, ᱦᱤᱥᱟᱹᱵ ᱟᱨ ᱰᱟᱭᱨᱤ ᱯᱷᱚᱱ ᱨᱮᱜᱮ ᱢᱮᱱᱟᱜᱼᱟ᱾ ᱯᱷᱚᱱ ᱠᱷᱚᱱ ᱪᱮᱫ ᱦᱚᱸ ᱵᱟᱝ ᱚᱰᱚᱠᱚᱜᱼᱟ᱾';

  @override
  String get mapNote =>
      'ᱯᱷᱚᱴᱚ, ᱟᱢᱟᱜ ᱟᱲᱟᱝ ᱥᱮ ᱠᱟᱛᱷᱟ ᱚᱰᱚᱠᱚᱜᱼᱟ᱾ ᱧᱩᱛᱩᱢ, ᱵᱟᱪᱷᱟᱣ ᱟᱨ ᱟᱹᱭᱟᱹᱛ ᱨᱩᱣᱟᱹᱲ ᱦᱤᱡᱩᱜᱼᱟ᱾ ᱠᱮᱞᱚᱨᱤ ᱫᱚ ᱯᱷᱚᱱ ᱜᱮ ᱦᱤᱥᱟᱹᱵᱟᱭ᱾';

  @override
  String get mapNoteOffline =>
      'ᱱᱤᱛᱚᱜ ᱯᱷᱚᱱ ᱠᱷᱚᱱ ᱪᱮᱫ ᱦᱚᱸ ᱵᱟᱝ ᱚᱰᱚᱠᱚᱜᱼᱟ᱾ ᱪᱟᱹᱵᱤ ᱛᱟᱦᱮᱱ ᱠᱷᱟᱱ, ᱞᱟᱛᱟᱨ ᱨᱮ ᱢᱤᱫᱴᱟᱝ AI ᱠᱚᱢᱯᱟᱱᱤ ᱧᱮᱞᱚᱜᱼᱟ᱾';

  @override
  String get howHeadline => 'AI ᱡᱚᱢᱟᱜ ᱨᱮᱱᱟᱜ ᱧᱩᱛᱩᱢ ᱞᱟᱹᱭᱟᱭ᱾ ᱯᱷᱚᱱ ᱦᱤᱥᱟᱹᱵᱟᱭ᱾';

  @override
  String get howIntro =>
      'ᱯᱞᱮᱴ ᱨᱮ ᱪᱮᱫ ᱢᱮᱱᱟᱜᱼᱟ, AI ᱚᱱᱟ ᱵᱮᱥ ᱛᱮ ᱧᱮᱞ ᱫᱟᱲᱮᱭᱟᱜᱼᱟᱭ, ᱢᱮᱱᱠᱷᱟᱱ ᱚᱱᱟ ᱨᱮᱱᱟᱜ ᱠᱮᱞᱚᱨᱤ ᱵᱮᱥ ᱛᱮ ᱵᱟᱭ ᱵᱟᱰᱟᱭᱟ᱾ ᱚᱱᱟᱛᱮ CaloLens ᱫᱚ AI ᱠᱷᱚᱱ ᱧᱩᱛᱩᱢ ᱟᱨ ᱵᱟᱪᱷᱟᱣ ᱠᱩᱞᱤᱭᱟᱭ, ᱟᱨ ᱮᱞ ᱠᱚ ᱡᱚᱢᱟᱜ ᱛᱟᱹᱞᱠᱟᱹ ᱨᱮ ᱯᱟᱱᱛᱮᱭᱟᱭ᱾';

  @override
  String get howSteps => 'ᱢᱤᱫ ᱡᱚᱢ ᱧᱩ, ᱢᱤᱫ ᱢᱤᱫ ᱠᱟᱛᱮ';

  @override
  String jobIs(String what, String who) {
    return '$what: $who';
  }

  @override
  String get how1 => 'ᱟᱢ ᱡᱚᱢ ᱧᱩ ᱮᱢ ᱩᱫᱩᱜᱟ';

  @override
  String get how1Note => 'ᱯᱷᱚᱴᱚ, ᱟᱢᱟᱜ ᱟᱲᱟᱝ ᱥᱮ ᱛᱷᱚᱲᱟ ᱠᱟᱛᱷᱟ ᱛᱮ᱾';

  @override
  String get how1Photo =>
      'ᱯᱷᱚᱱ ᱯᱷᱚᱴᱚ ᱦᱩᱰᱤᱧᱟᱭ, ᱟᱨ ᱚᱠᱟ ᱡᱟᱭᱜᱟ ᱨᱮ ᱯᱷᱚᱴᱚ ᱛᱩᱞ ᱮᱱᱟ ᱚᱱᱟ ᱚᱪᱚᱜᱼᱟᱭ᱾';

  @override
  String get how1Voice =>
      'ᱨᱮᱠᱚᱨᱰᱤᱝ ᱡᱟᱹᱥᱛᱤ ᱠᱷᱚᱱ ᱡᱟᱹᱥᱛᱤ 30 ᱥᱮᱠᱮᱱᱰ ᱦᱩᱭᱩᱜᱼᱟ, ᱟᱨ ᱠᱩᱞ ᱛᱟᱭᱚᱢ ᱚᱱᱟ ᱜᱷᱟᱹᱲᱤᱡ ᱜᱮ ᱯᱷᱚᱱ ᱠᱷᱚᱱ ᱢᱮᱴᱟᱣᱚᱜᱼᱟ᱾';

  @override
  String get how1Other =>
      'ᱯᱟᱱᱛᱮ, ᱵᱟᱨᱠᱳᱰ ᱟᱨ ᱱᱮᱛᱟᱨ ᱡᱚᱢ ᱟᱠᱟᱱ ᱡᱚᱢᱟᱜ ᱞᱟᱹᱜᱤᱫ AI ᱵᱟᱝ ᱜᱮ ᱞᱟᱹᱠᱛᱤᱭᱟ᱾';

  @override
  String get how2 => 'ᱡᱚᱢᱟᱜ ᱨᱮᱱᱟᱜ ᱧᱩᱛᱩᱢ ᱧᱟᱢᱚᱜᱼᱟ';

  @override
  String get how2Note =>
      'AI ᱡᱚᱢ ᱧᱩ ᱧᱮᱞᱟᱭ ᱟᱨ ᱢᱮᱱᱟᱭ, ᱡᱮᱞᱮᱠᱟ “ᱫᱟᱞ ᱛᱟᱲᱠᱟ, 1 ᱵᱟᱹᱴᱤ”᱾';

  @override
  String get how2More =>
      'AI ᱯᱷᱚᱴᱚ ᱥᱮ ᱠᱟᱛᱷᱟ ᱧᱟᱢᱟᱭ, ᱚᱠᱟ ᱚᱠᱛᱚ ᱨᱮᱱᱟᱜ ᱡᱚᱢ ᱠᱟᱱᱟ, ᱟᱨ ᱚᱠᱟ ᱴᱚᱴᱷᱟ ᱨᱮᱱᱟᱜ ᱡᱚᱢᱟᱜ ᱮᱢ ᱵᱟᱪᱷᱟᱣ ᱟᱠᱟᱫᱟ, ᱚᱱᱟ ᱦᱚᱸ᱾ ᱧᱩᱛᱩᱢ, ᱯᱚᱨᱤᱢᱟᱬ ᱟᱨ ᱪᱮᱫ ᱞᱮᱠᱟ ᱤᱥᱤᱱ ᱟᱠᱟᱱᱟ, ᱚᱱᱟ ᱛᱮᱞᱟ ᱨᱮ ᱮᱢᱟᱭ᱾';

  @override
  String get how3 => 'ᱯᱷᱚᱱ ᱚᱱᱟ ᱠᱚ ᱯᱟᱱᱛᱮᱭᱟᱭ';

  @override
  String get how3Note =>
      '13,000 ᱠᱷᱚᱱ ᱵᱟᱹᱲᱛᱤ ᱡᱚᱢᱟᱜ ᱨᱮᱱᱟᱜ ᱛᱟᱹᱞᱠᱟᱹ ᱨᱮ, ᱚᱱᱟ ᱮᱯ ᱨᱮᱜᱮ ᱢᱮᱱᱟᱜᱼᱟ᱾';

  @override
  String get how3More =>
      'ᱡᱟᱹᱥᱛᱤ ᱡᱚᱢᱟᱜ ᱫᱚ ᱟᱢᱮᱨᱤᱠᱟ ᱨᱮᱱᱟᱜ ᱪᱟᱥ ᱵᱤᱵᱷᱟᱜ ᱨᱮᱱᱟᱜ ᱰᱟᱴᱟ ᱠᱷᱚᱱ ᱠᱟᱱᱟ᱾ ᱵᱷᱟᱨᱚᱛ ᱨᱮᱱᱟᱜ ᱤᱥᱤᱱ ᱡᱚᱢᱟᱜ ᱠᱚ ᱫᱚ ᱟᱞᱮᱭᱟᱜ ᱱᱤᱡᱚᱨ ᱨᱮᱥᱤᱯᱤ ᱠᱟᱱᱟ, ᱚᱱᱟ ᱰᱟᱴᱟ ᱠᱷᱚᱱ ᱜᱮ ᱦᱤᱥᱟᱹᱵ ᱟᱠᱟᱱᱟ, ᱟᱨ ᱱᱤᱛ ᱦᱟᱹᱵᱤᱡ ᱡᱚᱠᱷᱟ ᱠᱟᱛᱮ ᱵᱟᱝ ᱧᱮᱞ ᱵᱤᱰᱟᱹᱣ ᱟᱠᱟᱱᱟ᱾';

  @override
  String get how3Names =>
      'ᱤᱥᱤᱱ ᱡᱚᱢᱟᱜ ᱠᱚ ᱵᱷᱟᱨᱚᱛ ᱨᱮᱱᱟᱜ ᱟᱹᱭᱢᱟᱹ ᱯᱟᱹᱨᱥᱤ ᱨᱮᱱᱟᱜ ᱧᱩᱛᱩᱢ ᱛᱮ ᱦᱚᱸ ᱧᱟᱢᱚᱜᱼᱟ, ᱟᱨ ᱵᱮᱜᱚᱨ ᱤᱱᱴᱟᱨᱱᱮᱴ ᱛᱮ᱾';

  @override
  String get how3Missing =>
      'ᱛᱟᱹᱞᱠᱟᱹ ᱨᱮ ᱢᱤᱫᱴᱟᱝ ᱡᱚᱢᱟᱜ ᱵᱟᱹᱱᱩᱜ ᱠᱷᱟᱱ, AI ᱠᱷᱚᱱ ᱟᱱᱫᱟᱡᱽ ᱠᱩᱞᱤ ᱫᱟᱲᱮᱭᱟᱜᱼᱟᱢ᱾ ᱱᱚᱸᱠᱟᱱ ᱮᱞ ᱨᱮ ᱡᱟᱣᱜᱮ “AI ᱟᱱᱫᱟᱡᱽ” ᱚᱞ ᱛᱟᱦᱮᱱᱟ᱾';

  @override
  String get how4 => 'ᱡᱚᱛᱚ ᱠᱷᱚᱱ ᱴᱷᱤᱠ ᱡᱚᱢᱟᱜ ᱵᱟᱪᱷᱟᱣᱚᱜᱼᱟ';

  @override
  String get how4Note =>
      'ᱱᱚᱣᱟ ᱫᱟᱞ ᱛᱟᱲᱠᱟ ᱠᱟᱱᱟ ᱥᱮ ᱫᱟᱞ ᱢᱟᱠᱷᱟᱱᱤ? ᱢᱤᱫ ᱵᱟᱹᱴᱤ ᱥᱮ ᱵᱟᱨ ᱵᱟᱹᱴᱤ? AI ᱵᱟᱪᱷᱟᱣᱟᱭ᱾';

  @override
  String get how4More =>
      'AI ᱥᱩᱢᱩᱝ ᱛᱟᱹᱞᱠᱟᱹ ᱨᱮᱱᱟᱜ ᱡᱚᱢᱟᱜ, ᱯᱚᱨᱤᱢᱟᱬ ᱟᱨ ᱥᱩᱱᱩᱢ ᱨᱮᱱᱟᱜ ᱯᱩᱱ ᱛᱷᱚᱠ ᱠᱷᱚᱱ ᱵᱟᱪᱷᱟᱣ ᱫᱟᱲᱮᱭᱟᱜᱼᱟᱭ᱾ ᱢᱤᱢᱤᱫ ᱵᱟᱪᱷᱟᱣ ᱥᱟᱶ ᱛᱤᱱᱟᱹᱜ ᱯᱟᱹᱠᱟᱹ ᱢᱮᱱᱟᱭᱟ, ᱚᱱᱟ ᱦᱚᱸ ᱞᱟᱹᱭᱟᱭ᱾';

  @override
  String get how4Judge =>
      'ᱵᱟᱪᱷᱟᱣ ᱞᱟᱹᱜᱤᱫ ᱛᱮᱭᱟᱨ ᱢᱚᱰᱮᱞ ᱠᱚ ᱫᱚ ᱥᱟᱹᱨᱤ ᱥᱚᱢᱵᱷᱟᱵᱚᱱᱟ ᱠᱚ ᱮᱢᱟ᱾ ᱮᱴᱟᱜ ᱢᱚᱰᱮᱞ ᱛᱤᱱᱟᱹᱜ ᱯᱟᱹᱠᱟᱹ, ᱚᱱᱟ ᱥᱩᱢᱩᱝ ᱟᱱᱫᱟᱡᱽ ᱛᱮ ᱠᱚ ᱞᱟᱹᱭᱟ, ᱚᱱᱟᱛᱮ ᱮᱯ ᱟᱢ ᱵᱟᱹᱲᱛᱤ ᱫᱷᱟᱣ ᱠᱩᱞᱤᱢᱮᱭᱟᱭ᱾';

  @override
  String get how5 => 'ᱥᱟᱨᱮᱡ ᱨᱮᱱᱟᱜ ᱛᱮᱞᱟ ᱟᱢ ᱮᱢ ᱮᱢᱟ';

  @override
  String get how5Note => 'ᱚᱠᱟ ᱯᱟᱹᱠᱟᱹ ᱵᱟᱝ ᱠᱟᱱᱟ, ᱚᱱᱟ ᱢᱤᱫ ᱠᱷᱟᱴᱚ ᱠᱩᱠᱞᱤ ᱦᱩᱭᱩᱜᱼᱟ᱾';

  @override
  String get how5More =>
      'ᱥᱟᱧᱪᱟᱣ ᱢᱟᱲᱟᱝ ᱟᱢ ᱡᱚᱛᱚ ᱡᱚᱢᱟᱜ ᱟᱨ ᱡᱚᱛᱚ ᱯᱚᱨᱤᱢᱟᱬ ᱵᱚᱫᱚᱞ ᱫᱟᱲᱮᱭᱟᱜᱼᱟᱢ᱾ ᱟᱢ ᱵᱟᱢ ᱥᱟᱧᱪᱟᱣ ᱦᱟᱹᱵᱤᱡ ᱪᱮᱫ ᱦᱚᱸ ᱵᱟᱝ ᱥᱟᱧᱪᱟᱣᱚᱜᱼᱟ᱾';

  @override
  String get how6 => 'ᱯᱷᱚᱱ ᱦᱤᱥᱟᱹᱵᱟᱭ';

  @override
  String get how6Note =>
      '100 g ᱡᱚᱢᱟᱜ ᱨᱮ ᱛᱤᱱᱟᱹᱜ ᱢᱮᱱᱟᱜᱼᱟ, ᱚᱱᱟ ᱚᱡᱚᱱ ᱛᱮ ᱜᱩᱬ ᱦᱩᱭᱩᱜᱼᱟ᱾';

  @override
  String get how6Hidden =>
      'ᱟᱢ ᱮᱞ ᱠᱚ ᱮᱢ ᱩᱠᱩ ᱟᱠᱟᱫᱟ, ᱚᱱᱟᱛᱮ ᱱᱚᱸᱰᱮ ᱱᱟᱢᱩᱱᱟ ᱵᱟᱝ ᱧᱮᱞᱚᱜ ᱠᱟᱱᱟ᱾';

  @override
  String how6Sum(String portion, String food, String per100, String kcal) {
    return '$food, $portion: 100 g ᱨᱮ $per100 kcal, ᱚᱱᱟᱛᱮ ᱢᱚᱴ $kcal kcal ᱦᱩᱭᱩᱜᱼᱟ᱾';
  }

  @override
  String get how6Oil =>
      'ᱥᱩᱱᱩᱢ ᱟᱨ ᱜᱷᱤ ᱛᱮ ᱡᱚᱛᱚ ᱠᱷᱚᱱ ᱡᱟᱹᱥᱛᱤ ᱯᱷᱟᱨᱟᱠ ᱦᱩᱭᱩᱜᱼᱟ, ᱟᱨ ᱱᱚᱣᱟ ᱧᱮᱞ ᱡᱚᱛᱚ ᱠᱷᱚᱱ ᱢᱩᱥᱠᱤᱞ ᱜᱮᱭᱟ᱾ ᱚᱱᱟ ᱫᱟᱞ ᱜᱮ, ᱱᱚᱣᱟ ᱥᱟᱶ:';

  @override
  String get how7 => 'ᱰᱟᱭᱨᱤ ᱨᱮ ᱫᱚᱦᱚᱜᱼᱟ';

  @override
  String get how7Note => 'ᱮᱱᱠᱨᱤᱯᱴ ᱠᱟᱛᱮ, ᱟᱨ ᱥᱩᱢᱩᱝ ᱱᱚᱣᱟ ᱯᱷᱚᱱ ᱨᱮ᱾';

  @override
  String get how7More =>
      'ᱮᱠᱟᱣᱩᱱᱴ ᱵᱟᱹᱱᱩᱜᱼᱟ, ᱟᱨ ᱮᱴᱟᱜ ᱡᱟᱭᱜᱟ ᱨᱮ ᱠᱚᱯᱤ ᱦᱚᱸ ᱵᱟᱹᱱᱩᱜᱼᱟ᱾ ᱵᱮᱠᱟᱯ ᱫᱚ ᱟᱢ ᱵᱮᱱᱟᱣ ᱟᱠᱟᱫ ᱯᱷᱟᱭᱤᱞ ᱠᱟᱱᱟ, ᱚᱱᱟ ᱨᱮᱱᱟᱜ ᱯᱟᱥᱣᱟᱨᱰ ᱥᱩᱢᱩᱝ ᱟᱢ ᱜᱮᱢ ᱵᱟᱰᱟᱭᱟ᱾';

  @override
  String get how8 => 'ᱟᱢ ᱠᱷᱟᱴᱚ ᱠᱟᱛᱷᱟ ᱮᱢ ᱧᱟᱢᱟ';

  @override
  String get how8Note =>
      'ᱟᱢᱟᱜ ᱯᱟᱹᱨᱥᱤ ᱛᱮ ᱠᱤᱪᱷᱩ ᱟᱹᱭᱟᱹᱛ, ᱟᱨ ᱚᱱᱟ ᱯᱟᱲᱦᱟᱣ ᱞᱟᱹᱜᱤᱫ ᱢᱤᱫᱴᱟᱝ ᱟᱲᱟᱝ᱾';

  @override
  String get how8More =>
      'AI ᱥᱩᱢᱩᱝ ᱟᱢ ᱯᱟᱹᱠᱟᱹ ᱟᱠᱟᱫ ᱮᱞ ᱠᱚ ᱧᱟᱢᱟᱭ᱾ ᱚᱱᱟ ᱨᱮᱱᱟᱜ ᱚᱞ ᱨᱮ ᱮᱴᱟᱜ ᱮᱞ ᱥᱮ ᱮᱴᱟᱜ ᱯᱟᱹᱨᱥᱤ ᱛᱟᱦᱮᱱ ᱠᱷᱟᱱ, ᱮᱯ ᱚᱱᱟ ᱜᱤᱰᱤᱭᱟᱭ ᱟᱨ ᱟᱡ ᱛᱮ ᱢᱤᱫ ᱥᱟᱫᱷᱟᱨᱚᱬ ᱟᱹᱭᱟᱹᱛ ᱚᱞᱟᱭ᱾';

  @override
  String get howLeaves => 'ᱯᱷᱚᱱ ᱠᱷᱚᱱ ᱪᱮᱫ ᱚᱰᱚᱠᱚᱜᱼᱟ';

  @override
  String get leavesPhoto => 'ᱢᱤᱫᱴᱟᱝ ᱡᱚᱢ ᱧᱩ ᱯᱷᱚᱴᱚ';

  @override
  String get leavesVoice => 'ᱟᱢᱟᱜ ᱟᱲᱟᱝ';

  @override
  String get leavesWords => 'ᱟᱢᱟᱜ ᱠᱟᱛᱷᱟ';

  @override
  String get leavesNumbers =>
      'ᱠᱷᱟᱴᱚ ᱠᱟᱛᱷᱟ ᱞᱟᱹᱜᱤᱫ, ᱢᱤᱫ ᱡᱚᱢ ᱧᱩ ᱨᱮᱱᱟᱜ ᱮᱞ ᱟᱨ ᱟᱢᱟᱜ ᱴᱟᱨᱜᱮᱴ';

  @override
  String get leavesNobody => 'ᱱᱚᱸᱰᱮ ᱜᱮ ᱛᱟᱦᱮᱱᱟ';

  @override
  String get howLimits => 'ᱪᱮᱫ ᱵᱟᱝ ᱦᱩᱭ ᱫᱟᱲᱮᱭᱟᱜᱼᱟ';

  @override
  String get howLimit1 =>
      'ᱥᱩᱱᱩᱢ, ᱪᱤᱱᱤ ᱥᱮ ᱞᱟᱛᱟᱨ ᱨᱮ ᱪᱮᱫ ᱢᱮᱱᱟᱜᱼᱟ, ᱚᱱᱟ ᱯᱷᱚᱴᱚ ᱨᱮ ᱵᱟᱝ ᱧᱮᱞᱚᱜᱼᱟ᱾ ᱚᱱᱟᱛᱮ ᱮᱯ ᱠᱩᱞᱤᱢᱮᱭᱟᱭ᱾';

  @override
  String get howLimit2 =>
      'ᱚᱲᱟᱜ ᱨᱮ ᱤᱥᱤᱱ ᱟᱠᱟᱱ ᱡᱚᱢᱟᱜ ᱛᱤᱥ ᱦᱚᱸ ᱛᱟᱹᱞᱠᱟᱹ ᱨᱮᱱᱟᱜ ᱥᱟᱶ ᱴᱷᱤᱠ ᱥᱚᱢᱟᱱ ᱵᱟᱝ ᱦᱩᱭᱩᱜᱼᱟ᱾ ᱟᱨᱦᱚᱸ ᱴᱷᱤᱠ ᱮᱞ ᱞᱟᱹᱜᱤᱫ, ᱢᱤᱫ ᱫᱷᱟᱣ ᱡᱚᱢᱟᱜ ᱡᱚᱠᱷᱟᱭ ᱢᱮ ᱟᱨ ᱟᱢᱟᱜ ᱱᱤᱡᱚᱨ ᱡᱚᱢᱟᱜ ᱞᱮᱠᱟᱛᱮ ᱥᱟᱧᱪᱟᱣ ᱢᱮ᱾';

  @override
  String get howLimit3 =>
      'AI ᱡᱚᱢᱟᱜ ᱨᱮᱱᱟᱜ ᱵᱷᱩᱞ ᱧᱩᱛᱩᱢ ᱞᱟᱹᱭ ᱫᱟᱲᱮᱭᱟᱜᱼᱟᱭ, ᱟᱨ ᱯᱟᱹᱠᱟᱹ ᱞᱮᱠᱟ ᱦᱚᱸ ᱨᱚᱲᱟᱭ᱾ ᱥᱟᱧᱪᱟᱣ ᱢᱟᱲᱟᱝ ᱧᱩᱛᱩᱢ ᱠᱚ ᱧᱮᱞ ᱢᱮ᱾';

  @override
  String sureWords(int share) {
    return 'AI $share% ᱦᱟᱹᱵᱤᱡ ᱯᱟᱹᱠᱟᱹ ᱠᱷᱟᱱ, ᱮᱯ ᱟᱢ ᱠᱩᱞᱤᱢᱮᱭᱟᱭ᱾ ᱚᱱᱟ ᱠᱷᱚᱱ ᱵᱟᱹᱲᱛᱤ ᱠᱷᱟᱱ, ᱮᱯ ᱟᱡ ᱛᱮ ᱵᱟᱪᱷᱟᱣᱟᱭ, ᱟᱨ ᱟᱢ ᱚᱱᱟ ᱱᱤᱛ ᱦᱚᱸ ᱵᱚᱫᱚᱞ ᱫᱟᱲᱮᱭᱟᱜᱼᱟᱢ᱾';
  }

  @override
  String sureBelow(int share) {
    return '$share% ᱠᱷᱚᱱ ᱠᱚᱢ ᱯᱟᱹᱠᱟᱹ: ᱟᱢ ᱠᱩᱞᱤᱢᱮᱭᱟᱭ';
  }

  @override
  String sureAbove(int share) {
    return '$share% ᱥᱮ ᱵᱟᱹᱲᱛᱤ: ᱟᱢ ᱞᱟᱹᱜᱤᱫ ᱵᱟᱪᱷᱟᱣᱚᱜᱼᱟ';
  }

  @override
  String get priceNoteTokens =>
      '“ᱠᱩᱞ” ᱟᱨ “ᱛᱮᱞᱟ” ᱨᱮᱱᱟᱜ ᱫᱟᱢ ᱫᱚ ᱢᱤᱫ ᱢᱤᱞᱤᱭᱚᱱ ᱴᱚᱠᱮᱱ ᱞᱟᱹᱜᱤᱫ᱾ ᱴᱚᱠᱮᱱ ᱫᱚ ᱠᱟᱛᱷᱟ ᱥᱮ ᱯᱷᱚᱴᱚ ᱨᱮᱱᱟᱜ ᱦᱩᱰᱤᱧ ᱠᱩᱴᱽᱨᱟᱹ ᱠᱟᱱᱟ᱾';

  @override
  String get appLanguage => 'ᱮᱯ ᱨᱮᱱᱟᱜ ᱯᱟᱹᱨᱥᱤ';

  @override
  String get languageAuto => 'ᱯᱷᱚᱱ ᱞᱮᱠᱟ ᱜᱮ';

  @override
  String get languageBeta => 'ᱵᱤᱴᱟ';

  @override
  String get languageChanges =>
      'ᱟᱢᱟᱜ ᱵᱟᱪᱷᱟᱣ ᱛᱮ ᱮᱯ ᱨᱮᱱᱟᱜ ᱚᱞ, ᱟᱞᱮᱭᱟᱜ ᱵᱷᱟᱨᱚᱛ ᱨᱮᱱᱟᱜ ᱤᱥᱤᱱ ᱡᱚᱢᱟᱜ ᱧᱩᱛᱩᱢ ᱟᱨ ᱡᱚᱢ ᱧᱩ ᱨᱮᱱᱟᱜ ᱠᱷᱟᱴᱚ ᱠᱟᱛᱷᱟ ᱵᱚᱫᱚᱞᱚᱜᱼᱟ᱾ ᱮᱴᱟᱜ ᱡᱚᱢᱟᱜ ᱠᱚ ᱤᱝᱨᱟᱡᱤ ᱛᱮ ᱜᱮ ᱛᱟᱦᱮᱱᱟ᱾';

  @override
  String languageSummaryStays(String language) {
    return 'ᱠᱷᱟᱴᱚ ᱠᱟᱛᱷᱟ $language ᱛᱮ ᱜᱮ ᱛᱟᱦᱮᱱᱟ᱾ ᱱᱚᱣᱟ ᱯᱟᱹᱨᱥᱤ ᱛᱮ ᱱᱤᱛ ᱦᱟᱹᱵᱤᱡ ᱵᱟᱹᱱᱩᱜᱼᱟ᱾';
  }

  @override
  String get languageByAi =>
      'ᱱᱚᱣᱟ ᱛᱚᱨᱡᱚᱢᱟ ᱠᱚ AI ᱚᱞ ᱟᱠᱟᱫᱟᱭ, ᱟᱨ ᱡᱟᱱᱟᱢ ᱠᱷᱚᱱ ᱱᱚᱣᱟ ᱯᱟᱹᱨᱥᱤ ᱨᱚᱲ ᱦᱚᱲ ᱱᱤᱛ ᱦᱟᱹᱵᱤᱡ ᱵᱟᱠᱚ ᱧᱮᱞ ᱵᱤᱰᱟᱹᱣ ᱟᱠᱟᱫᱟ᱾ ᱚᱠᱟ ᱯᱟᱹᱨᱥᱤ ᱨᱮ “ᱵᱤᱴᱟ” ᱚᱞ ᱢᱮᱱᱟᱜᱼᱟ, ᱚᱱᱟ ᱨᱮ ᱟᱱᱫᱟᱡᱽ ᱛᱮ ᱵᱟᱹᱲᱛᱤ ᱵᱷᱩᱞ ᱢᱮᱱᱟᱜᱼᱟ᱾';

  @override
  String get languageReport => 'ᱵᱷᱩᱞ ᱵᱟᱵᱚᱛ ᱞᱟᱹᱭ ᱢᱮ';

  @override
  String dishName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'roti': 'ᱨᱩᱴᱤ (ᱪᱟᱯᱟᱛᱤ)',
      'ghee_roti': 'ᱜᱷᱤ ᱥᱟᱶ ᱨᱩᱴᱤ',
      'paratha': 'ᱥᱟᱫᱟ ᱯᱟᱨᱟᱴᱷᱟ',
      'aloo_paratha': 'ᱟᱹᱞᱩ ᱯᱟᱨᱟᱴᱷᱟ',
      'naan': 'ᱱᱟᱱ',
      'poori': 'ᱯᱩᱨᱤ',
      'jeera_rice': 'ᱡᱤᱨᱟ ᱫᱟᱠᱟ',
      'veg_pulao': 'ᱵᱷᱮᱡᱽ ᱯᱩᱞᱟᱣ',
      'chicken_biryani': 'ᱪᱤᱠᱮᱱ ᱵᱤᱨᱭᱟᱱᱤ',
      'veg_biryani': 'ᱵᱷᱮᱡᱽ ᱵᱤᱨᱭᱟᱱᱤ',
      'khichdi': 'ᱢᱩᱜ ᱫᱟᱞ ᱠᱷᱤᱪᱲᱤ',
      'dal_tadka': 'ᱫᱟᱞ ᱛᱟᱲᱠᱟ',
      'dal_makhani': 'ᱫᱟᱞ ᱢᱟᱠᱷᱟᱱᱤ',
      'rajma': 'ᱨᱟᱡᱽᱢᱟ ᱢᱟᱥᱟᱞᱟ',
      'chole': 'ᱪᱷᱚᱞᱮ (ᱪᱟᱱᱟ ᱢᱟᱥᱟᱞᱟ)',
      'kadhi': 'ᱠᱟᱲᱷᱤ',
      'palak_paneer': 'ᱯᱟᱞᱟᱠ ᱯᱚᱱᱤᱨ',
      'paneer_butter_masala': 'ᱯᱚᱱᱤᱨ ᱵᱟᱴᱟᱨ ᱢᱟᱥᱟᱞᱟ',
      'matar_paneer': 'ᱢᱚᱴᱚᱨ ᱯᱚᱱᱤᱨ',
      'aloo_gobi': 'ᱟᱹᱞᱩ ᱠᱚᱵᱤ',
      'aloo_sabzi': 'ᱟᱹᱞᱩ ᱩᱛᱩ',
      'bhindi_masala': 'ᱵᱷᱤᱱᱰᱤ ᱢᱟᱥᱟᱞᱟ',
      'baingan_bharta': 'ᱵᱮᱝᱜᱟᱲ ᱵᱷᱚᱨᱛᱟ',
      'chicken_curry': 'ᱥᱤᱢ ᱡᱮᱞ ᱩᱛᱩ',
      'butter_chicken': 'ᱵᱟᱴᱟᱨ ᱪᱤᱠᱮᱱ',
      'tandoori_chicken': 'ᱛᱟᱱᱫᱩᱨᱤ ᱪᱤᱠᱮᱱ',
      'mutton_curry': 'ᱢᱮᱨᱚᱢ ᱡᱮᱞ ᱩᱛᱩ',
      'raita': 'ᱛᱟᱦᱮᱨ ᱨᱟᱭᱛᱟ',
      'chicken_65': 'ᱪᱤᱠᱮᱱ 65',
      'poha': 'ᱯᱚᱦᱟ',
      'samosa': 'ᱥᱟᱢᱚᱥᱟ',
      'pakora': 'ᱯᱮᱭᱟᱡᱽ ᱯᱟᱠᱚᱲᱟ',
      'parippu_vada': 'ᱯᱟᱨᱤᱯᱩ ᱵᱟᱲᱟ',
      'dhokla': 'ᱰᱷᱚᱠᱞᱟ',
      'besan_chilla': 'ᱵᱮᱥᱚᱱ ᱪᱤᱞᱟ',
      'pav_bhaji': 'ᱯᱟᱣ ᱵᱷᱟᱡᱤ (ᱥᱩᱢᱩᱝ ᱵᱷᱟᱡᱤ)',
      'masala_omelette': 'ᱢᱟᱥᱟᱞᱟ ᱚᱢᱞᱮᱴ',
      'gulab_jamun': 'ᱜᱩᱞᱟᱵᱽ ᱡᱟᱢᱩᱱ',
      'kheer': 'ᱪᱟᱣᱞᱮ ᱠᱷᱤᱨ',
      'gajar_halwa': 'ᱜᱟᱡᱚᱨ ᱦᱟᱞᱣᱟ',
      'sooji_halwa': 'ᱥᱩᱡᱤ ᱦᱟᱞᱣᱟ',
      'besan_ladoo': 'ᱵᱮᱥᱚᱱ ᱞᱟᱰᱩ',
      'masala_chai_sugar': 'ᱛᱚᱣᱟ ᱪᱟ, ᱪᱤᱱᱤ ᱥᱟᱶ',
      'masala_chai_plain': 'ᱛᱚᱣᱟ ᱪᱟ, ᱵᱮᱜᱚᱨ ᱪᱤᱱᱤ',
      'sweet_lassi': 'ᱦᱮᱲᱮᱢ ᱞᱟᱥᱥᱤ',
      'buttermilk': 'ᱵᱩᱞᱩᱝ ᱥᱟᱶ ᱜᱷᱚᱞ (ᱪᱷᱟᱪᱷ)',
      'idli': 'ᱤᱰᱞᱤ',
      'dosa': 'ᱥᱟᱫᱟ ᱫᱚᱥᱟ',
      'masala_dosa': 'ᱢᱟᱥᱟᱞᱟ ᱫᱚᱥᱟ',
      'uttapam': 'ᱯᱮᱭᱟᱡᱽ ᱩᱛᱛᱟᱯᱟᱢ',
      'medu_vada': 'ᱢᱮᱫᱩ ᱵᱟᱲᱟ',
      'upma': 'ᱥᱩᱡᱤ ᱩᱯᱢᱟ',
      'ven_pongal': 'ᱵᱷᱮᱱ ᱯᱚᱝᱜᱟᱞ',
      'sambar': 'ᱥᱟᱢᱵᱟᱨ',
      'rasam': 'ᱨᱟᱥᱟᱢ',
      'coconut_chutney': 'ᱱᱟᱨᱠᱚᱞ ᱪᱟᱴᱱᱤ',
      'lemon_rice': 'ᱞᱮᱢᱵᱩ ᱫᱟᱠᱟ',
      'curd_rice': 'ᱫᱟᱦᱮ ᱫᱟᱠᱟ',
      'puttu': 'ᱯᱩᱴᱴᱩ',
      'kadala_curry': 'ᱠᱟᱰᱟᱞᱟ ᱩᱛᱩ',
      'appam': 'ᱟᱯᱯᱟᱢ',
      'idiyappam': 'ᱤᱰᱤᱭᱟᱯᱯᱟᱢ',
      'vegetable_stew': 'ᱠᱮᱨᱟᱞᱟ ᱵᱷᱮᱡᱽ ᱥᱴᱩ',
      'avial': 'ᱟᱵᱤᱭᱟᱞ',
      'cabbage_thoran': 'ᱵᱟᱸᱫᱷᱟ ᱠᱚᱵᱤ ᱛᱚᱨᱟᱱ',
      'beans_thoran': 'ᱵᱤᱱᱥ ᱛᱚᱨᱟᱱ',
      'kerala_parotta': 'ᱠᱮᱨᱟᱞᱟ ᱯᱟᱨᱚᱴᱟ',
      'kerala_fish_curry': 'ᱠᱮᱨᱟᱞᱟ ᱦᱟᱹᱠᱩ ᱩᱛᱩ',
      'fish_fry': 'ᱦᱟᱹᱠᱩ ᱯᱷᱨᱟᱭ',
      'beef_ularthiyathu': 'ᱠᱮᱨᱟᱞᱟ ᱵᱤᱯᱷ ᱯᱷᱨᱟᱭ',
      'egg_curry': 'ᱵᱤᱞᱤ ᱩᱛᱩ',
      'pazham_pori': 'ᱯᱟᱡᱷᱟᱢ ᱯᱚᱨᱤ',
      'banana_chips': 'ᱠᱮᱨᱟᱞᱟ ᱠᱟᱭᱨᱟ ᱪᱤᱯᱥ',
      'semiya_payasam': 'ᱥᱮᱢᱤᱭᱟ ᱯᱟᱭᱟᱥᱟᱢ',
      'filter_coffee_sugar': 'ᱯᱷᱤᱞᱴᱟᱨ ᱠᱚᱯᱷᱤ, ᱪᱤᱱᱤ ᱥᱟᱶ',
      'filter_coffee_plain': 'ᱯᱷᱤᱞᱴᱟᱨ ᱠᱚᱯᱷᱤ, ᱵᱮᱜᱚᱨ ᱪᱤᱱᱤ',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get changeAmount => 'change the amount';

  @override
  String get activityWalks => 'Some walking or light sport';

  @override
  String get activityFeet => 'On my feet a lot, or sport most days';

  @override
  String get activityJob => 'A physical job or hard sport';

  @override
  String get activityHardest => 'A physical job and hard sport';

  @override
  String get activityNote => 'Without weight training. That comes next.';

  @override
  String get weightTraining => 'Weight training';

  @override
  String get trainingAge => 'How long I have trained';

  @override
  String get trainingUnder2 => 'Under 2 years';

  @override
  String get training2to5 => '2 to 5 years';

  @override
  String get trainingOver5 => 'Over 5 years';

  @override
  String get aimLoseFat => 'Lose fat';

  @override
  String get aimBoth => 'Both';

  @override
  String get aimMuscle => 'Build muscle';

  @override
  String get aimBothNote =>
      'The same weight, with less fat and more muscle. This works best for beginners and for people with more body fat.';

  @override
  String get paceGentle => 'Gentle';

  @override
  String get paceSteady => 'Steady';

  @override
  String get paceFast => 'Fast';

  @override
  String loseAbout(String kg, String percent) {
    return 'About $kg kg less a week, with $percent% less energy than you probably use.';
  }

  @override
  String gainAbout(String kg, String percent) {
    return 'About $kg kg more a week, with $percent% more energy than you probably use.';
  }

  @override
  String get gainFastNote =>
      'A small study suggests that gaining faster adds mostly fat. Gentle is enough for many people.';

  @override
  String get bodyFat => 'Body fat';

  @override
  String bodyFatEstimated(String percent) {
    return 'About $percent%, estimated';
  }

  @override
  String bodyFatTape(String percent) {
    return 'About $percent%, by tape measure';
  }

  @override
  String bodyFatOwn(String percent) {
    return '$percent%, your number';
  }

  @override
  String bodyFatDrawn(String percent) {
    return 'About $percent%, from a drawing';
  }

  @override
  String get fromEstimate => 'Estimate';

  @override
  String get fromTape => 'Tape measure';

  @override
  String get fromDrawing => 'Drawing';

  @override
  String get bodyFatWhy =>
      'The goal uses your weight without fat to work out protein.';

  @override
  String get bodyFatEstimateNote =>
      'Worked out from your height, weight, age and sex. The formula was made with Europeans and often comes out too low for Indians. A tape measure is better.';

  @override
  String get tapeHelp =>
      'Neck: just below the voice box. Waist: at the navel for men, at the narrowest point for women. Hips: at the widest point. Keep the tape flat, but not tight.';

  @override
  String get tapeWrong =>
      'These numbers do not fit together. Please measure once more.';

  @override
  String get bodyFatOwnNote =>
      'From a scan or a scale. Scales at home can be several points off.';

  @override
  String get drawingNote =>
      'Choose the one that looks most like you. This is only a rough guess.';

  @override
  String bodyDrawing(String percent) {
    return 'Outline of a body with about $percent% fat';
  }

  @override
  String useBodyFat(String percent) {
    return 'Use $percent%';
  }

  @override
  String get waist => 'Waist';

  @override
  String get neck => 'Neck';

  @override
  String get hips => 'Hips';

  @override
  String get unitPercent => 'percent';

  @override
  String get editMacros => 'Protein, carbs, fat';

  @override
  String macroPart(String percent, String grams) {
    return '$percent% of the energy\n$grams g per kg';
  }

  @override
  String macroPartShort(String percent) {
    return '$percent% of the energy';
  }

  @override
  String energyStays(String kcal) {
    return 'The day stays at $kcal kcal. When one amount changes, another gives way.';
  }

  @override
  String get backToSuggested => 'Back to suggested';

  @override
  String get noteProteinLow => 'This is less protein than most adults need.';

  @override
  String get noteProteinHigh =>
      'For most people, more protein than this brings nothing extra.';

  @override
  String get noteFatLow =>
      'With less than 20% of the energy from fat, the body can miss essential fats and vitamins.';

  @override
  String get noteFatHigh =>
      'This much fat leaves less room for carbs, which training and daily life run on.';

  @override
  String get goalTapMacro => 'Tap an amount to change it.';

  @override
  String get goalLifterProtein =>
      'More protein, because you train with weights. Tap an amount to change it.';

  @override
  String get goalOwnMacros =>
      'You changed these amounts. Tap one to change it again.';

  @override
  String get goalAskDoctor =>
      'With kidney disease or diabetes, ask a doctor before you eat more protein or change your carbs.';

  @override
  String get warnLean =>
      'You already have little body fat. Losing more can cost you muscle and health.';

  @override
  String get moreCarbs => 'More carbs on training days';

  @override
  String moreCarbsNote(String training, String rest) {
    return '$training kcal on training days, $rest kcal on the others';
  }

  @override
  String get trainingDaysName => 'Training days';

  @override
  String get unitAWeek => 'a week';

  @override
  String get workout => 'Workout';

  @override
  String get workoutNote => 'Sets, weights and minutes';

  @override
  String workoutGoOn(String name) {
    return 'Go on: $name';
  }

  @override
  String workoutToday(String name) {
    return 'Today: $name';
  }

  @override
  String setsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n sets',
      one: '1 set',
    );
    return '$_temp0';
  }

  @override
  String minutesShort(String n) {
    return '$n min';
  }

  @override
  String get workoutRunning => 'In progress';

  @override
  String get startWorkout => 'Start';

  @override
  String get continueWorkout => 'Go on';

  @override
  String get finishWorkout => 'Finish workout';

  @override
  String get repeatLast => 'Repeat the last one';

  @override
  String get emptyWorkout => 'Empty workout';

  @override
  String get emptyWorkoutNote => 'Choose exercises as you go';

  @override
  String get nextWorkout => 'Next in your plan';

  @override
  String get otherWorkouts => 'Or another one';

  @override
  String get plans => 'Plans';

  @override
  String get plansNote => 'Tap a plan to follow it. You can change each one.';

  @override
  String get planFullBody => 'Full body';

  @override
  String get planFullBodyNote =>
      '3 days a week, in a gym. A good start for beginners.';

  @override
  String get planUpperLower => 'Upper and lower body';

  @override
  String get planUpperLowerNote =>
      '4 days a week, in a gym. For people who have trained for some months.';

  @override
  String get planPushPull => 'Push, pull, legs';

  @override
  String get planPushPullNote =>
      '6 days a week, in a gym. For people with experience and time.';

  @override
  String get planHome => 'At home';

  @override
  String get planHomeNote =>
      '3 days a week, with your own body, a backpack and a chair.';

  @override
  String get ownPlan => 'My own plan';

  @override
  String get ownPlanNote => 'Choose every exercise yourself';

  @override
  String get sessionUpper => 'Upper body';

  @override
  String get sessionLower => 'Lower body';

  @override
  String get sessionPush => 'Push';

  @override
  String get sessionPull => 'Pull';

  @override
  String get sessionLegs => 'Legs';

  @override
  String planFollowed(String name) {
    return 'You now follow: $name';
  }

  @override
  String get planStop => 'Stop following';

  @override
  String get planStopped => 'You follow no plan now';

  @override
  String get planDeleted => 'Plan deleted';

  @override
  String get deletePlan => 'Delete plan';

  @override
  String get copyPlan => 'Copy plan';

  @override
  String copyName(String name) {
    return '$name (copy)';
  }

  @override
  String editPlan(String name) {
    return 'Change $name';
  }

  @override
  String get planName => 'Name';

  @override
  String get workoutName => 'Name';

  @override
  String get addWorkout => 'Add a workout';

  @override
  String get removeWorkout => 'Remove this workout';

  @override
  String get workoutRemoved => 'Workout removed';

  @override
  String get addExercise => 'Add an exercise';

  @override
  String get exercises => 'Exercises';

  @override
  String get searchExercise => 'Search exercises';

  @override
  String get noEquipment => 'No equipment';

  @override
  String ownExercise(String name) {
    return 'Add “$name”';
  }

  @override
  String get ownExerciseNote => 'As your own exercise';

  @override
  String get ownExerciseMuscle => 'Which muscle is it for?';

  @override
  String get ownExerciseKind => 'What do you write down?';

  @override
  String get kindLoad => 'Weight';

  @override
  String get kindBody => 'Reps';

  @override
  String get kindHold => 'Seconds';

  @override
  String get kindCardio => 'Minutes';

  @override
  String get muscleChest => 'Chest';

  @override
  String get muscleBack => 'Back';

  @override
  String get muscleShoulders => 'Shoulders';

  @override
  String get muscleBiceps => 'Biceps';

  @override
  String get muscleTriceps => 'Triceps';

  @override
  String get muscleQuads => 'Front of thighs';

  @override
  String get muscleHamstrings => 'Back of thighs';

  @override
  String get muscleGlutes => 'Glutes';

  @override
  String get muscleCalves => 'Calves';

  @override
  String get muscleCore => 'Core';

  @override
  String get muscleCardio => 'Cardio';

  @override
  String muscleAlso(String main, String others) {
    return '$main, helped by $others';
  }

  @override
  String repsShort(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n reps',
      one: '1 rep',
    );
    return '$_temp0';
  }

  @override
  String secondsShort(String n) {
    return '$n s';
  }

  @override
  String extraKg(String kg) {
    return '+$kg kg';
  }

  @override
  String get extraWeight => 'Extra weight';

  @override
  String setNumber(String n) {
    return 'Set $n';
  }

  @override
  String rangeReps(String low, String high) {
    return '$low to $high repetitions';
  }

  @override
  String rangeSeconds(String low, String high) {
    return '$low to $high seconds';
  }

  @override
  String rangeMinutes(String low, String high) {
    return '$low to $high minutes';
  }

  @override
  String get heavierNote =>
      'Last time you did all the repetitions in every set. Today it is a little heavier.';

  @override
  String sinceLastSet(String time) {
    return '$time since the last set';
  }

  @override
  String get addSet => 'Add a set';

  @override
  String get deleteSet => 'Delete this set';

  @override
  String get setDeleted => 'Set deleted';

  @override
  String exerciseRemoved(String name) {
    return '$name removed';
  }

  @override
  String removeExercise(String name) {
    return 'Remove $name';
  }

  @override
  String setDone(String n, String name, String amount) {
    return 'Set $n of $name, $amount';
  }

  @override
  String changeSet(String n, String name) {
    return 'Change set $n of $name';
  }

  @override
  String workoutSaved(String sets) {
    return 'Workout saved: $sets';
  }

  @override
  String get workoutNothing => 'No set was done, so nothing was saved';

  @override
  String get workoutDeleted => 'Workout deleted';

  @override
  String get deleteWorkout => 'Delete workout';

  @override
  String get workoutNotInGoal =>
      'Energy from training is not added to the food you can eat. Your daily goal has a place for your training days.';

  @override
  String get workoutCare =>
      'Stop when something hurts. With an illness, an injury or during pregnancy, ask a doctor before you start.';

  @override
  String get workoutNoExercises => 'Add the first exercise';

  @override
  String get sets => 'Sets';

  @override
  String get least => 'From';

  @override
  String get most => 'To';

  @override
  String get workoutFailed => 'Your workouts did not load.';

  @override
  String get workoutGone => 'This workout is not there any more.';

  @override
  String aDay(String day, String note) {
    return '$day, $note';
  }

  @override
  String get trainingTitle => 'Training';

  @override
  String trainingCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n workouts',
      one: '1 workout',
    );
    return '$_temp0';
  }

  @override
  String get setsPerWeek => 'Sets per muscle in a week';

  @override
  String setsRangeNote(String low, String high) {
    return 'The two lines mark $low to $high sets, a good amount for you. A muscle that only helps counts half.';
  }

  @override
  String muscleSets(String muscle, String sets) {
    return '$muscle: $sets sets a week';
  }

  @override
  String get progress => 'Progress';

  @override
  String get progressLoad => 'Estimated best single lift, in kg';

  @override
  String get progressReps => 'Most repetitions in a set';

  @override
  String get progressSeconds => 'Longest set, in seconds';

  @override
  String get progressMinutes => 'Longest session, in minutes';

  @override
  String get progressSoon =>
      'The line starts after a second workout with this exercise.';

  @override
  String get chooseExercise => 'Exercise';

  @override
  String progressWords(String n, String low, String high) {
    return '$n workouts, from $low to $high';
  }

  @override
  String get weightMissing => 'Add weight';

  @override
  String get checkIn => 'Check-in';

  @override
  String checkInFrom(String day) {
    return 'Your next check-in is on $day.';
  }

  @override
  String checkInNeeds(String days, String first, String second) {
    return 'Every two weeks CaloLens can check if your goal works. In the last 14 days it needs meals on 10 days (now $days) and your weight on 4 mornings of each week (now $first and $second).';
  }

  @override
  String get checkInKeep => 'Keep going';

  @override
  String get checkInLess => 'Eat a little less';

  @override
  String get checkInMore => 'Eat a little more';

  @override
  String get checkInMove => 'Move a little more';

  @override
  String get checkInMeet => 'First meet your goal';

  @override
  String get checkInNumbers => 'Your last two weeks';

  @override
  String checkInDown(String kg) {
    return 'In a week your average weight went down by $kg kg.';
  }

  @override
  String checkInUp(String kg) {
    return 'In a week your average weight went up by $kg kg.';
  }

  @override
  String get checkInSame => 'Your average weight stayed the same.';

  @override
  String checkInWaist(String cm) {
    return 'Your waist is $cm cm smaller.';
  }

  @override
  String get checkInWhyKeep =>
      'That fits your goal, so nothing needs to change.';

  @override
  String get checkInWhyStuck =>
      'You met your goal, but it hardly makes you lighter. Protein stays the same, carbs and fat go down a little.';

  @override
  String get checkInWhyGain =>
      'That is faster than muscle can grow. Protein stays the same, carbs and fat go down a little.';

  @override
  String get checkInWhyKeepLess =>
      'You want to stay about the same weight. Protein stays the same, carbs and fat go down a little.';

  @override
  String get checkInWhyFast =>
      'That is so fast that you can lose muscle too. A little more food helps to keep it.';

  @override
  String get checkInWhySlow =>
      'That is too slow to build much muscle. A little more food helps.';

  @override
  String get checkInWhyMove =>
      'Your goal is already at the lowest safe amount. Try about 2,000 steps more a day, or an easy walk of 30 minutes twice a week.';

  @override
  String checkInWhyMeet(String eaten, String goal) {
    return 'You ate $eaten kcal a day, and your goal is $goal. Try to get closer to it for two weeks before you change it.';
  }

  @override
  String get checkInAverage => 'Average weight';

  @override
  String checkInWeights(String before, String after) {
    return '$before kg, then $after kg';
  }

  @override
  String get checkInEaten => 'You ate a day';

  @override
  String get checkInUses => 'Your body uses a day, about';

  @override
  String checkInSet(String kcal) {
    return 'Set goal to $kcal kcal';
  }

  @override
  String get checkInStay => 'Keep my goal';

  @override
  String get checkInNote =>
      'Worked out on this phone from what you logged. An estimate, not medical advice.';

  @override
  String get waistAdd => 'Add your waist';

  @override
  String get waistNote =>
      'Men at the navel, women at the narrowest point. In the morning, once or twice a month.';

  @override
  String waistSaved(String cm) {
    return 'Waist saved: $cm cm';
  }

  @override
  String waistOn(String cm, String day) {
    return '$cm cm, $day';
  }

  @override
  String learnedKcal(String kcal) {
    return 'Includes $kcal kcal a day that your check-ins found.';
  }

  @override
  String get guides => 'Guides';

  @override
  String get guide => 'Guide';

  @override
  String get guidesIntro =>
      'Short reads about eating and training, with the studies behind them.';

  @override
  String get guidesInEnglish =>
      'The guides are only in English and Hindi for now.';

  @override
  String guideMinutes(String n) {
    return '$n min to read';
  }

  @override
  String get guideStudies => 'The studies behind this';

  @override
  String get guideNext => 'Next';

  @override
  String get guideBoth => 'Lose fat and build muscle';

  @override
  String get guideCalories => 'How calories work';

  @override
  String get guideProtein => 'Protein from Indian food';

  @override
  String get guideCarbsFat => 'Carbs and fat';

  @override
  String get guideAround => 'Eating around a workout';

  @override
  String get guideTraining => 'How to train';

  @override
  String get guideCardio => 'Cardio and steps';

  @override
  String get guideSleep => 'Sleep and stress';

  @override
  String get guideSupplements => 'Supplements';

  @override
  String get guideProgress => 'Measuring progress';

  @override
  String get guidesNote => 'Eating, training, sleep and more';
}
