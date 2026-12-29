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
  String get sourceUk => 'ᱵᱨᱤᱴᱮᱱ ᱨᱮᱱᱟᱜ ᱡᱚᱢᱟᱜ ᱰᱟᱴᱟ';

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
  String added(String food) {
    return '$food ᱥᱮᱞᱮᱫ ᱮᱱᱟ';
  }

  @override
  String get amount => 'ᱯᱚᱨᱤᱢᱟᱬ';

  @override
  String amountInvalid(String least, String most) {
    return '$least ᱠᱷᱚᱱ $most ᱦᱟᱹᱵᱤᱡ ᱯᱚᱨᱤᱢᱟᱬ ᱮᱢ ᱢᱮ᱾';
  }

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
  String get listeningStops => 'Listening. It stops when you are quiet.';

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
  String get lookUp => 'ᱯᱟᱱᱛᱮᱭ ᱢᱮ';

  @override
  String get barcodeInvalid =>
      'ᱡᱚᱢᱟᱜ ᱨᱮᱱᱟᱜ ᱵᱟᱨᱠᱳᱰ ᱨᱮ 8 ᱠᱷᱚᱱ 14 ᱜᱚᱴᱟᱝ ᱮᱞ ᱛᱟᱦᱮᱱᱟ᱾';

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
  String lastDays(int count) {
    return '$count ᱢᱟᱦᱟᱸ';
  }

  @override
  String get trendsEmpty => 'ᱱᱚᱣᱟ ᱥᱟᱦᱴᱟ ᱯᱮᱨᱮᱡ ᱞᱟᱹᱜᱤᱫ ᱠᱤᱪᱷᱩ ᱡᱚᱢ ᱧᱩ ᱚᱞ ᱢᱮ᱾';

  @override
  String get weight => 'ᱚᱡᱚᱱ';

  @override
  String weightInvalid(String least, String most) {
    return '$least ᱠᱷᱚᱱ $most ᱦᱟᱹᱵᱤᱡ ᱚᱡᱚᱱ ᱮᱢ ᱢᱮ᱾';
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
      'ᱨᱩᱠᱷᱤᱭᱟᱹ ᱫᱚᱦᱚ ᱥᱮ ᱱᱟᱶᱟ ᱯᱷᱚᱱ ᱨᱮ ᱤᱫᱤ ᱞᱟᱹᱜᱤᱫ ᱢᱤᱫᱴᱟᱝ ᱯᱷᱟᱭᱤᱞ᱾';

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
  String get barcodeLookup => 'ᱚᱱᱞᱟᱭᱤᱱ ᱨᱮ ᱯᱮᱠᱮᱴ ᱡᱚᱢᱟᱜ ᱯᱟᱱᱛᱮᱭ ᱢᱮ';

  @override
  String get barcodeLookupNote =>
      'ᱵᱟᱨᱠᱳᱰ ᱮᱞ, ᱥᱮ ᱚᱠᱟ ᱟᱹᱲᱟᱹ ᱮᱢ ᱯᱟᱱᱛᱮᱭᱟ ᱚᱱᱟ, Open Food Facts ᱴᱷᱮᱱ ᱠᱩᱞᱚᱜᱼᱟ';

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
      'ᱟᱹᱰᱤ ᱜᱟᱱ ᱥᱟᱫᱷᱟᱨᱚᱬ ᱡᱚᱢᱟᱜ ᱫᱚ ᱟᱢᱮᱨᱤᱠᱟ ᱨᱮᱱᱟᱜ ᱪᱟᱥ ᱵᱤᱵᱷᱟᱜ (USDA) ᱠᱷᱚᱱ ᱧᱟᱢ ᱟᱠᱟᱱᱟ᱾ ᱱᱚᱣᱟ ᱰᱟᱴᱟ ᱯᱟᱵᱞᱤᱠ ᱰᱚᱢᱮᱱ (CC0) ᱨᱮ ᱢᱮᱱᱟᱜᱼᱟ᱾ USDA ᱱᱚᱣᱟ ᱮᱯ ᱨᱮᱱᱟᱜ ᱥᱚᱢᱚᱨᱛᱷᱚᱱ ᱵᱟᱭ ᱮᱢᱟ᱾';

  @override
  String get recipesTitle => 'CaloLens ᱨᱮᱥᱤᱯᱤ';

  @override
  String get recipesBody =>
      'ᱵᱷᱟᱨᱚᱛ ᱨᱮᱱᱟᱜ ᱤᱥᱤᱱ ᱡᱚᱢᱟᱜ ᱠᱚ ᱫᱚ ᱟᱞᱮᱭᱟᱜ ᱱᱤᱡᱚᱨ ᱨᱮᱥᱤᱯᱤ, ᱟᱨ USDA ᱟᱨ ᱵᱨᱤᱴᱮᱱ ᱰᱟᱴᱟ ᱨᱮᱱᱟᱜ ᱥᱟᱢᱟᱱ ᱠᱷᱚᱱ ᱦᱤᱥᱟᱹᱵ ᱟᱠᱟᱱᱟ᱾ ᱱᱚᱣᱟ ᱠᱚ ᱫᱚ ᱯᱩᱭᱞᱩ ᱠᱷᱚᱥᱲᱟ ᱠᱟᱱᱟ, ᱱᱤᱛ ᱦᱟᱹᱵᱤᱡ ᱚᱠᱚᱭ ᱦᱚᱸ ᱡᱚᱠᱷᱟ ᱠᱟᱛᱮ ᱵᱟᱠᱚ ᱧᱮᱞ ᱵᱤᱰᱟᱹᱣ ᱟᱠᱟᱫᱟ᱾ ᱟᱢᱟᱜ ᱤᱥᱤᱱ ᱟᱹᱰᱤ ᱯᱷᱟᱨᱟᱠ ᱦᱩᱭ ᱫᱟᱲᱮᱭᱟᱜᱼᱟ, ᱡᱚᱛᱚ ᱠᱷᱚᱱ ᱡᱟᱹᱥᱛᱤ ᱥᱩᱱᱩᱢ ᱨᱮ᱾';

  @override
  String get offBody =>
      'ᱯᱮᱠᱮᱴ ᱡᱚᱢᱟᱜ ᱠᱚ ᱫᱚ Open Food Facts ᱟᱨ ᱚᱱᱟ ᱨᱮᱱ ᱵᱷᱚᱞᱮᱱᱴᱤᱭᱟᱨ ᱠᱚ ᱴᱷᱮᱱ ᱠᱷᱚᱱ ᱧᱟᱢ ᱟᱠᱟᱱᱟ, ᱚᱯᱮᱱ ᱰᱟᱴᱟᱵᱮᱥ ᱞᱟᱭᱥᱮᱱᱥ (ODbL) ᱞᱟᱛᱟᱨ ᱨᱮ᱾ ᱱᱚᱣᱟ ᱠᱚ ᱮᱴᱟᱜ ᱡᱚᱢᱟᱜ ᱠᱷᱚᱱ ᱡᱩᱫᱟᱹ ᱫᱚᱦᱚᱜᱼᱟ᱾';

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
  String get textSource =>
      'ᱯᱩᱥᱴᱤ ᱛᱟᱹᱞᱠᱟᱹ ᱠᱚ PaddlePaddle ᱨᱮᱱᱟᱜ PP-OCRv6 ᱛᱮ ᱯᱟᱲᱦᱟᱣᱚᱜᱼᱟ, Apache 2.0 ᱞᱟᱭᱥᱮᱱᱥ ᱞᱟᱛᱟᱨ ᱨᱮ᱾ CaloLens ᱫᱚ ᱱᱚᱣᱟ ᱯᱷᱚᱱ ᱞᱟᱹᱜᱤᱫ ᱵᱚᱫᱚᱞ ᱟᱠᱟᱫᱟᱭ᱾';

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
      'ᱤᱥᱤᱱ ᱡᱚᱢᱟᱜ ᱠᱚ ᱫᱚ ᱟᱞᱮᱭᱟᱜ ᱱᱤᱡᱚᱨ ᱨᱮᱥᱤᱯᱤ ᱠᱷᱚᱱ ᱠᱟᱱᱟ, ᱚᱱᱟ ᱠᱚ ᱱᱤᱛ ᱦᱚᱸ ᱠᱷᱚᱥᱲᱟ ᱠᱟᱱᱟ᱾ ᱥᱟᱫᱷᱟᱨᱚᱬ ᱡᱚᱢᱟᱜ ᱠᱚ ᱫᱚ USDA ᱟᱨ ᱵᱨᱤᱴᱮᱱ ᱠᱷᱚᱱ ᱠᱟᱱᱟ᱾';

  @override
  String get tagYours => 'ᱟᱢᱟᱜ';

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
  String get weightFailed => 'ᱟᱢᱟᱜ ᱚᱡᱚᱱ ᱵᱟᱝ ᱡᱷᱤᱡ ᱞᱮᱱᱟ᱾';

  @override
  String get weightFirst => 'ᱟᱢᱟᱜ ᱚᱡᱚᱱ ᱥᱮᱞᱮᱫ ᱢᱮ';

  @override
  String get weightFirstNote => 'ᱫᱤᱱ ᱥᱟᱶᱛᱮ ᱪᱮᱫ ᱞᱮᱠᱟ ᱵᱚᱫᱚᱞᱚᱜᱼᱟ, ᱚᱱᱟ ᱧᱮᱞ ᱢᱮ';

  @override
  String weightLess(String weight, String day) {
    return '$day ᱠᱷᱚᱱ $weight ᱠᱚᱢ';
  }

  @override
  String weightMore(String weight, String day) {
    return '$day ᱠᱷᱚᱱ $weight ᱵᱟᱹᱲᱛᱤ';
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
    return 'ᱟᱢᱟᱜ ᱚᱡᱚᱱ ᱨᱮᱱᱟᱜ ᱞᱟᱭᱤᱱ ᱪᱟᱨᱴ᱾ $low ᱠᱷᱚᱱ $high ᱵᱷᱤᱛᱨᱤ ᱨᱮ $count ᱚᱞ ᱢᱮᱱᱟᱜᱼᱟ᱾';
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
  String get backupLeavesOutList => 'API ᱪᱟᱹᱵᱤ\nAI ᱱᱟᱜᱟᱢ';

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
  String get goalNotSaved => 'ᱴᱟᱨᱜᱮᱴ ᱵᱟᱝ ᱥᱟᱧᱪᱟᱣ ᱞᱮᱱᱟ';

  @override
  String goalSavedWeight(String kcal, String weight) {
    return 'ᱟᱢᱟᱜ ᱴᱟᱨᱜᱮᱴ ᱫᱚ ᱫᱤᱱᱟᱹᱢ $kcal kcal ᱠᱟᱱᱟ᱾ ᱚᱡᱚᱱ ᱥᱟᱧᱪᱟᱣ ᱮᱱᱟ: $weight᱾';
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
      'ᱟᱢᱟᱜ ᱯᱷᱚᱴᱚ ᱠᱚ ᱫᱚ ᱥᱩᱢᱩᱝ ᱱᱚᱣᱟ ᱯᱷᱚᱱ ᱨᱮ ᱢᱮᱱᱟᱜᱼᱟ᱾ ᱵᱮᱠᱟᱯ ᱨᱮ ᱚᱱᱟ ᱠᱚ ᱦᱚᱸ ᱤᱫᱤ ᱜᱟᱱᱚᱜᱼᱟ᱾';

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
  String get how1Scan =>
      'ᱯᱮᱠᱮᱴ ᱨᱮᱱᱟᱜ ᱯᱩᱥᱴᱤ ᱛᱟᱹᱞᱠᱟᱹ ᱯᱷᱚᱱ ᱨᱮᱜᱮ ᱯᱟᱲᱦᱟᱣᱚᱜᱼᱟ᱾ ᱥᱟᱧᱪᱟᱣ ᱢᱟᱲᱟᱝ ᱟᱢ ᱮᱞ ᱠᱚ ᱯᱷᱚᱴᱚ ᱥᱟᱶ ᱮᱢ ᱛᱩᱞᱟᱹᱭᱟ᱾';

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
      'ᱮᱠᱟᱣᱩᱱᱴ ᱵᱟᱹᱱᱩᱜᱼᱟ, ᱟᱨ ᱮᱴᱟᱜ ᱡᱟᱭᱜᱟ ᱨᱮ ᱠᱚᱯᱤ ᱦᱚᱸ ᱵᱟᱹᱱᱩᱜᱼᱟ᱾ ᱵᱮᱠᱟᱯ ᱫᱚ ᱟᱢ ᱵᱮᱱᱟᱣ ᱟᱠᱟᱫ ᱯᱷᱟᱭᱤᱞ ᱠᱟᱱᱟ᱾';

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
  String get changeAmount => 'ᱯᱚᱨᱤᱢᱟᱬ ᱵᱚᱫᱚᱞ ᱢᱮ';

  @override
  String get activityWalks => 'ᱛᱷᱚᱲᱟ ᱛᱟᱲᱟᱢ ᱥᱮ ᱨᱟᱣᱟᱞ ᱮᱱᱮᱡ';

  @override
  String get activityFeet => 'ᱟᱹᱰᱤ ᱚᱠᱛᱚ ᱛᱮᱝᱜᱚ ᱥᱮ ᱛᱟᱲᱟᱢ, ᱥᱮ ᱡᱟᱹᱥᱛᱤ ᱢᱟᱦᱟᱸ ᱮᱱᱮᱡ';

  @override
  String get activityJob => 'ᱠᱷᱟᱴᱟᱣ ᱠᱟᱹᱢᱤ ᱥᱮ ᱠᱮᱴᱮᱡ ᱮᱱᱮᱡ';

  @override
  String get activityHardest => 'ᱠᱷᱟᱴᱟᱣ ᱠᱟᱹᱢᱤ ᱟᱨ ᱠᱮᱴᱮᱡ ᱮᱱᱮᱡ';

  @override
  String get activityNote =>
      'ᱱᱚᱸᱰᱮ ᱣᱮᱴ ᱴᱨᱮᱱᱤᱝ ᱟᱞᱚᱢ ᱞᱮᱠᱷᱟᱭᱟ᱾ ᱚᱱᱟ ᱨᱮᱱᱟᱜ ᱠᱩᱠᱞᱤ ᱛᱟᱭᱚᱢ ᱨᱮ ᱢᱮᱱᱟᱜᱼᱟ᱾';

  @override
  String get weightTraining => 'ᱣᱮᱴ ᱴᱨᱮᱱᱤᱝ';

  @override
  String get trainingAge => 'ᱛᱤᱱᱟᱹᱜ ᱫᱤᱱ ᱠᱷᱚᱱ ᱤᱧ ᱴᱨᱮᱱᱤᱝ ᱮᱫᱟ';

  @override
  String get trainingUnder2 => '2 ᱥᱮᱨᱢᱟ ᱠᱷᱚᱱ ᱠᱚᱢ';

  @override
  String get training2to5 => '2 ᱠᱷᱚᱱ 5 ᱥᱮᱨᱢᱟ';

  @override
  String get trainingOver5 => '5 ᱥᱮᱨᱢᱟ ᱠᱷᱚᱱ ᱵᱟᱹᱲᱛᱤ';

  @override
  String get aimLoseFat => 'ᱤᱛᱤᱞ ᱠᱚᱢ';

  @override
  String get aimBoth => 'ᱵᱟᱱᱟᱨ';

  @override
  String get aimMuscle => 'ᱢᱟᱥᱚᱞ ᱦᱟᱨᱟ';

  @override
  String get aimBothNote =>
      'ᱚᱡᱚᱱ ᱥᱚᱢᱟᱱ ᱛᱟᱦᱮᱱᱟ, ᱤᱛᱤᱞ ᱠᱚᱢᱚᱜᱼᱟ ᱟᱨ ᱢᱟᱥᱚᱞ ᱦᱟᱨᱟᱜᱼᱟ᱾ ᱱᱟᱶᱟ ᱮᱦᱚᱵ ᱮᱫ ᱦᱚᱲ ᱟᱨ ᱦᱚᱲᱢᱚ ᱨᱮ ᱵᱟᱹᱲᱛᱤ ᱤᱛᱤᱞ ᱢᱮᱱᱟᱜ ᱦᱚᱲ ᱞᱟᱹᱜᱤᱫ ᱱᱚᱣᱟ ᱡᱚᱛᱚ ᱠᱷᱚᱱ ᱵᱮᱥ ᱠᱟᱹᱢᱤᱭᱟ᱾';

  @override
  String get paceGentle => 'ᱵᱟᱹᱭ ᱵᱟᱹᱭ';

  @override
  String get paceSteady => 'ᱛᱟᱞᱟ';

  @override
  String get paceFast => 'ᱞᱚᱜᱚᱱ';

  @override
  String loseAbout(String weight, String percent) {
    return 'ᱦᱟᱯᱛᱟ ᱨᱮ ᱟᱱᱫᱟᱡᱽ $weight ᱠᱚᱢ᱾ ᱠᱮᱞᱚᱨᱤ ᱫᱚ ᱟᱢᱟᱜ ᱟᱱᱫᱟᱡᱽ ᱠᱷᱚᱨᱚᱪ ᱠᱷᱚᱱ $percent% ᱠᱚᱢ᱾';
  }

  @override
  String gainAbout(String weight, String percent) {
    return 'ᱦᱟᱯᱛᱟ ᱨᱮ ᱟᱱᱫᱟᱡᱽ $weight ᱵᱟᱹᱲᱛᱤ᱾ ᱠᱮᱞᱚᱨᱤ ᱫᱚ ᱟᱢᱟᱜ ᱟᱱᱫᱟᱡᱽ ᱠᱷᱚᱨᱚᱪ ᱠᱷᱚᱱ $percent% ᱵᱟᱹᱲᱛᱤ᱾';
  }

  @override
  String get gainFastNote =>
      'ᱢᱤᱫᱴᱟᱝ ᱦᱩᱰᱤᱧ ᱜᱚᱵᱮᱥᱚᱱᱟ ᱞᱮᱠᱟᱛᱮ, ᱞᱚᱜᱚᱱ ᱚᱡᱚᱱ ᱵᱟᱹᱲᱛᱤ ᱞᱮᱠᱷᱟᱱ ᱡᱟᱹᱥᱛᱤ ᱫᱚ ᱤᱛᱤᱞ ᱜᱮ ᱵᱟᱹᱲᱛᱤ ᱫᱟᱲᱮᱭᱟᱜᱼᱟ᱾ ᱟᱭᱢᱟ ᱦᱚᱲ ᱞᱟᱹᱜᱤᱫ ᱵᱟᱹᱭ ᱵᱟᱹᱭ ᱛᱮ ᱜᱮ ᱟᱸᱴᱟᱣᱚᱜᱼᱟ᱾';

  @override
  String get bodyFat => 'ᱦᱚᱲᱢᱚ ᱨᱮᱱᱟᱜ ᱤᱛᱤᱞ';

  @override
  String bodyFatEstimated(String percent) {
    return 'ᱟᱱᱫᱟᱡᱽ $percent%, ᱮᱯ ᱨᱮᱱᱟᱜ ᱦᱤᱥᱟᱹᱵ ᱛᱮ';
  }

  @override
  String bodyFatTape(String percent) {
    return 'ᱟᱱᱫᱟᱡᱽ $percent%, ᱱᱟᱯ ᱯᱷᱤᱛᱟᱹ ᱛᱮ';
  }

  @override
  String bodyFatOwn(String percent) {
    return '$percent%, ᱟᱢᱟᱜ ᱮᱞ';
  }

  @override
  String bodyFatDrawn(String percent) {
    return 'ᱟᱱᱫᱟᱡᱽ $percent%, ᱪᱷᱚᱵᱤ ᱠᱷᱚᱱ';
  }

  @override
  String get fromEstimate => 'ᱟᱱᱫᱟᱡᱽ';

  @override
  String get fromTape => 'ᱱᱟᱯ ᱯᱷᱤᱛᱟᱹ';

  @override
  String get fromDrawing => 'ᱪᱷᱚᱵᱤ';

  @override
  String get bodyFatWhy =>
      'ᱯᱨᱚᱴᱤᱱ ᱦᱤᱥᱟᱹᱵ ᱞᱟᱹᱜᱤᱫ ᱴᱟᱨᱜᱮᱴ ᱫᱚ ᱤᱛᱤᱞ ᱵᱟᱹᱜᱤ ᱠᱟᱛᱮ ᱟᱢᱟᱜ ᱚᱡᱚᱱ ᱵᱮᱵᱷᱟᱨᱟᱭ᱾';

  @override
  String get bodyFatEstimateNote =>
      'ᱟᱢᱟᱜ ᱩᱥᱩᱞ, ᱚᱡᱚᱱ, ᱩᱢᱮᱨ ᱟᱨ ᱢᱟᱹᱭᱡᱤᱩ/ᱦᱮᱨᱮᱞ ᱠᱷᱚᱱ ᱦᱤᱥᱟᱹᱵ ᱟᱠᱟᱱᱟ᱾ ᱱᱚᱣᱟ ᱯᱷᱚᱨᱢᱩᱞᱟ ᱫᱚ ᱤᱣᱩᱨᱚᱯ ᱨᱮᱱ ᱦᱚᱲ ᱠᱚᱣᱟᱜ ᱰᱟᱴᱟ ᱛᱮ ᱛᱮᱭᱟᱨ ᱟᱠᱟᱱᱟ, ᱟᱨ ᱵᱷᱟᱨᱚᱛ ᱨᱮᱱ ᱦᱚᱲ ᱞᱟᱹᱜᱤᱫ ᱟᱭᱢᱟ ᱫᱷᱟᱣ ᱟᱹᱰᱤ ᱠᱚᱢ ᱩᱫᱩᱜᱟᱭ᱾ ᱱᱟᱯ ᱯᱷᱤᱛᱟᱹ ᱟᱨᱦᱚᱸ ᱵᱮᱥ ᱜᱮᱭᱟ᱾';

  @override
  String get tapeHelp =>
      'ᱦᱚᱴᱚᱜ: ᱦᱚᱴᱚᱜ ᱨᱮ ᱨᱟᱠᱟᱵ ᱟᱠᱟᱱ ᱡᱟᱭᱜᱟ (ᱵᱷᱚᱭᱮᱥ ᱵᱚᱠᱥ) ᱨᱮᱱᱟᱜ ᱴᱷᱤᱠ ᱞᱟᱛᱟᱨ ᱨᱮ᱾ ᱰᱟᱸᱰᱟ: ᱦᱮᱨᱮᱞ ᱞᱟᱹᱜᱤᱫ ᱵᱩᱠᱟᱹ ᱨᱮ, ᱢᱟᱹᱭᱡᱤᱩ ᱞᱟᱹᱜᱤᱫ ᱡᱚᱛᱚ ᱠᱷᱚᱱ ᱱᱟᱱᱦᱟ ᱡᱟᱭᱜᱟ ᱨᱮ᱾ ᱦᱤᱯ: ᱡᱚᱛᱚ ᱠᱷᱚᱱ ᱚᱥᱟᱨ ᱡᱟᱭᱜᱟ ᱨᱮ᱾ ᱯᱷᱤᱛᱟᱹ ᱦᱚᱲᱢᱚ ᱨᱮ ᱥᱚᱢᱟᱱ ᱫᱚᱦᱚᱭ ᱢᱮ, ᱢᱮᱱᱠᱷᱟᱱ ᱠᱮᱴᱮᱡ ᱟᱞᱚᱢ ᱚᱨᱟ᱾';

  @override
  String get tapeWrong =>
      'ᱱᱚᱣᱟ ᱮᱞ ᱠᱚ ᱵᱟᱝ ᱢᱤᱞᱟᱹᱣᱚᱜ ᱠᱟᱱᱟ᱾ ᱫᱟᱭᱟ ᱠᱟᱛᱮ ᱟᱨᱦᱚᱸ ᱢᱤᱫ ᱫᱷᱟᱣ ᱱᱟᱯ ᱢᱮ᱾';

  @override
  String get bodyFatOwnNote =>
      'ᱥᱠᱮᱱ ᱥᱮ ᱚᱡᱚᱱ ᱢᱮᱥᱤᱱ ᱠᱷᱚᱱ᱾ ᱚᱲᱟᱜ ᱨᱮᱱᱟᱜ ᱢᱮᱥᱤᱱ ᱛᱤᱢᱤᱱ ᱜᱟᱱ ᱯᱟᱨᱥᱮᱱᱴ ᱯᱚᱭᱮᱱᱴ ᱵᱷᱩᱞ ᱩᱫᱩᱜ ᱫᱟᱲᱮᱭᱟᱜᱼᱟ᱾';

  @override
  String get drawingNote =>
      'ᱚᱠᱟ ᱫᱚ ᱟᱢ ᱥᱟᱶ ᱡᱚᱛᱚ ᱠᱷᱚᱱ ᱢᱤᱞᱟᱹᱣᱚᱜᱼᱟ, ᱚᱱᱟ ᱵᱟᱪᱷᱟᱣ ᱢᱮ᱾ ᱱᱚᱣᱟ ᱫᱚ ᱥᱩᱢᱩᱝ ᱢᱤᱫᱴᱟᱝ ᱟᱞᱜᱟ ᱟᱱᱫᱟᱡᱽ ᱠᱟᱱᱟ᱾';

  @override
  String bodyDrawing(String percent) {
    return 'ᱟᱱᱫᱟᱡᱽ $percent% ᱤᱛᱤᱞ ᱢᱮᱱᱟᱜ ᱦᱚᱲᱢᱚ ᱨᱮᱱᱟᱜ ᱪᱷᱚᱵᱤ';
  }

  @override
  String useBodyFat(String percent) {
    return '$percent% ᱵᱮᱵᱷᱟᱨ ᱢᱮ';
  }

  @override
  String get waist => 'ᱰᱟᱸᱰᱟ';

  @override
  String get neck => 'ᱦᱚᱴᱚᱜ';

  @override
  String get hips => 'ᱦᱤᱯ';

  @override
  String get unitPercent => 'ᱯᱟᱨᱥᱮᱱᱴ';

  @override
  String get editMacros => 'ᱯᱨᱚᱴᱤᱱ, ᱠᱟᱨᱵ, ᱤᱛᱤᱞ';

  @override
  String macroPart(String percent, String grams, String unit) {
    return 'ᱠᱮᱞᱚᱨᱤ ᱨᱮᱱᱟᱜ $percent%\nᱢᱤᱫ $unit ᱨᱮ $grams g';
  }

  @override
  String macroPartShort(String percent) {
    return 'ᱠᱮᱞᱚᱨᱤ ᱨᱮᱱᱟᱜ $percent%';
  }

  @override
  String energyStays(String kcal) {
    return 'ᱢᱟᱦᱟᱸ ᱨᱮᱱᱟᱜ ᱴᱟᱨᱜᱮᱴ $kcal kcal ᱜᱮ ᱛᱟᱦᱮᱱᱟ᱾ ᱢᱤᱫᱴᱟᱝ ᱯᱚᱨᱤᱢᱟᱬ ᱵᱚᱫᱚᱞ ᱞᱮᱠᱷᱟᱱ, ᱚᱱᱟ ᱞᱟᱹᱜᱤᱫ ᱮᱴᱟᱜ ᱢᱤᱫᱴᱟᱝ ᱠᱚᱢ ᱥᱮ ᱵᱟᱹᱲᱛᱤᱜᱼᱟ᱾';
  }

  @override
  String get backToSuggested => 'ᱥᱟᱞᱦᱟ ᱯᱚᱨᱤᱢᱟᱬ ᱟᱨᱦᱚᱸ ᱫᱚᱦᱚᱭ ᱢᱮ';

  @override
  String get noteProteinLow =>
      'ᱡᱟᱹᱥᱛᱤ ᱦᱟᱨᱟ ᱟᱠᱟᱱ ᱦᱚᱲ ᱛᱤᱱᱟᱹᱜ ᱯᱨᱚᱴᱤᱱ ᱞᱟᱹᱠᱛᱤᱭᱟ, ᱱᱚᱣᱟ ᱫᱚ ᱚᱱᱟ ᱠᱷᱚᱱ ᱠᱚᱢ ᱜᱮᱭᱟ᱾';

  @override
  String get noteProteinHigh =>
      'ᱡᱟᱹᱥᱛᱤ ᱦᱚᱲ ᱞᱟᱹᱜᱤᱫ ᱱᱚᱣᱟ ᱠᱷᱚᱱ ᱵᱟᱹᱲᱛᱤ ᱯᱨᱚᱴᱤᱱ ᱛᱮ ᱪᱮᱫ ᱦᱚᱸ ᱵᱟᱹᱲᱛᱤ ᱯᱷᱟᱭᱫᱟ ᱵᱟᱝ ᱧᱟᱢᱚᱜᱼᱟ᱾';

  @override
  String get noteFatLow =>
      'ᱤᱛᱤᱞ ᱠᱷᱚᱱ ᱧᱟᱢᱚᱜ ᱠᱮᱞᱚᱨᱤ 20% ᱠᱷᱚᱱ ᱠᱚᱢ ᱠᱷᱟᱱ, ᱦᱚᱲᱢᱚ ᱨᱮ ᱞᱟᱹᱠᱛᱤᱭᱟᱱ ᱤᱛᱤᱞ ᱟᱨ ᱵᱷᱤᱴᱟᱢᱤᱱ ᱠᱚᱢ ᱫᱟᱲᱮᱭᱟᱜᱼᱟ᱾';

  @override
  String get noteFatHigh =>
      'ᱱᱩᱱᱟᱹᱜ ᱤᱛᱤᱞ ᱠᱷᱟᱱ ᱠᱟᱨᱵ ᱞᱟᱹᱜᱤᱫ ᱠᱚᱢ ᱡᱟᱭᱜᱟ ᱥᱟᱨᱮᱡᱚᱜᱼᱟ᱾ ᱴᱨᱮᱱᱤᱝ ᱟᱨ ᱫᱤᱱᱟᱹᱢ ᱡᱤᱭᱚᱱ ᱫᱚ ᱠᱟᱨᱵ ᱛᱮ ᱪᱟᱞᱟᱜᱼᱟ᱾';

  @override
  String get goalTapMacro => 'ᱵᱚᱫᱚᱞ ᱞᱟᱹᱜᱤᱫ ᱢᱤᱫᱴᱟᱝ ᱯᱚᱨᱤᱢᱟᱬ ᱚᱛᱟᱭ ᱢᱮ᱾';

  @override
  String get goalLifterProtein =>
      'ᱟᱢ ᱣᱮᱴ ᱴᱨᱮᱱᱤᱝ ᱮᱢ ᱠᱟᱹᱢᱤᱭᱟ, ᱚᱱᱟᱛᱮ ᱯᱨᱚᱴᱤᱱ ᱵᱟᱹᱲᱛᱤ ᱢᱮᱱᱟᱜᱼᱟ᱾ ᱵᱚᱫᱚᱞ ᱞᱟᱹᱜᱤᱫ ᱢᱤᱫᱴᱟᱝ ᱯᱚᱨᱤᱢᱟᱬ ᱚᱛᱟᱭ ᱢᱮ᱾';

  @override
  String get goalOwnMacros =>
      'ᱱᱚᱣᱟ ᱯᱚᱨᱤᱢᱟᱬ ᱠᱚ ᱟᱢ ᱮᱢ ᱵᱚᱫᱚᱞ ᱟᱠᱟᱫᱟ᱾ ᱟᱨᱦᱚᱸ ᱵᱚᱫᱚᱞ ᱞᱟᱹᱜᱤᱫ ᱢᱤᱫᱴᱟᱝ ᱚᱛᱟᱭ ᱢᱮ᱾';

  @override
  String get goalAskDoctor =>
      'ᱠᱤᱰᱱᱤ ᱨᱮᱱᱟᱜ ᱨᱚᱜ ᱥᱮ ᱰᱟᱭᱟᱵᱮᱴᱤᱥ ᱢᱮᱱᱟᱜ ᱠᱷᱟᱱ, ᱵᱟᱹᱲᱛᱤ ᱯᱨᱚᱴᱤᱱ ᱡᱚᱢ ᱥᱮ ᱠᱟᱨᱵ ᱵᱚᱫᱚᱞ ᱢᱟᱲᱟᱝ ᱰᱟᱠᱴᱚᱨ ᱠᱩᱞᱤᱭᱮ ᱢᱮ᱾';

  @override
  String get warnLean =>
      'ᱟᱢᱟᱜ ᱦᱚᱲᱢᱚ ᱨᱮ ᱱᱤᱛᱚᱜ ᱜᱮ ᱤᱛᱤᱞ ᱠᱚᱢ ᱜᱮᱭᱟ᱾ ᱟᱨᱦᱚᱸ ᱠᱚᱢ ᱞᱮᱠᱷᱟᱱ ᱟᱢᱟᱜ ᱢᱟᱥᱚᱞ ᱠᱚᱢ ᱫᱟᱲᱮᱭᱟᱜᱼᱟ ᱟᱨ ᱦᱚᱲᱢᱚ ᱵᱟᱹᱲᱤᱡ ᱫᱟᱲᱮᱭᱟᱜᱼᱟ᱾';

  @override
  String get moreCarbs => 'ᱴᱨᱮᱱᱤᱝ ᱢᱟᱦᱟᱸ ᱨᱮ ᱵᱟᱹᱲᱛᱤ ᱠᱟᱨᱵ';

  @override
  String moreCarbsNote(String training, String rest) {
    return 'ᱴᱨᱮᱱᱤᱝ ᱢᱟᱦᱟᱸ ᱨᱮ $training kcal, ᱮᱴᱟᱜ ᱢᱟᱦᱟᱸ ᱨᱮ $rest kcal';
  }

  @override
  String get trainingDaysName => 'ᱴᱨᱮᱱᱤᱝ ᱢᱟᱦᱟᱸ';

  @override
  String get unitAWeek => 'ᱦᱟᱯᱛᱟ ᱨᱮ';

  @override
  String get workout => 'ᱣᱟᱨᱠᱟᱣᱩᱴ';

  @override
  String workoutGoOn(String name) {
    return 'ᱪᱟᱞᱟᱣ ᱢᱮ: $name';
  }

  @override
  String workoutToday(String name) {
    return 'ᱛᱮᱦᱮᱧ: $name';
  }

  @override
  String setsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ᱥᱮᱴ',
      one: '$n ᱥᱮᱴ',
    );
    return '$_temp0';
  }

  @override
  String minutesShort(String n) {
    return '$n ᱢᱤᱱᱤᱴ';
  }

  @override
  String get workoutRunning => 'ᱪᱟᱞᱟᱜ ᱠᱟᱱᱟ';

  @override
  String get startWorkout => 'ᱮᱦᱚᱵ ᱢᱮ';

  @override
  String get continueWorkout => 'ᱪᱟᱞᱟᱣ ᱢᱮ';

  @override
  String get finishWorkout => 'ᱣᱟᱨᱠᱟᱣᱩᱴ ᱪᱟᱵᱟᱭ ᱢᱮ';

  @override
  String get repeatLast => 'ᱢᱟᱲᱟᱝ ᱣᱟᱨᱠᱟᱣᱩᱴ ᱟᱨᱦᱚᱸ ᱠᱟᱹᱢᱤ ᱢᱮ';

  @override
  String get emptyWorkout => 'ᱠᱷᱟᱹᱞᱤ ᱣᱟᱨᱠᱟᱣᱩᱴ';

  @override
  String get emptyWorkoutNote => 'ᱪᱟᱞᱟᱜ ᱡᱚᱠᱷᱮᱡ ᱠᱚᱥᱨᱚᱛ ᱵᱟᱪᱷᱟᱣ ᱢᱮ';

  @override
  String get nextWorkout => 'ᱟᱢᱟᱜ ᱯᱞᱟᱱ ᱨᱮ ᱛᱟᱭᱚᱢ ᱨᱮᱱᱟᱜ';

  @override
  String get otherWorkouts => 'ᱥᱮ ᱮᱴᱟᱜ ᱢᱤᱫᱴᱟᱝ';

  @override
  String get plans => 'ᱯᱞᱟᱱ ᱠᱚ';

  @override
  String get plansNote =>
      'ᱯᱞᱟᱱ ᱵᱮᱵᱷᱟᱨ ᱞᱟᱹᱜᱤᱫ ᱢᱤᱫᱴᱟᱝ ᱚᱛᱟᱭ ᱢᱮ᱾ ᱡᱚᱛᱚ ᱯᱞᱟᱱ ᱟᱢ ᱵᱚᱫᱚᱞ ᱫᱟᱲᱮᱭᱟᱜᱼᱟᱢ᱾';

  @override
  String get planFullBody => 'ᱯᱩᱨᱟᱹ ᱦᱚᱲᱢᱚ';

  @override
  String get planFullBodyNote =>
      'ᱦᱟᱯᱛᱟ ᱨᱮ 3 ᱢᱟᱦᱟᱸ, ᱡᱤᱢ ᱨᱮ᱾ ᱱᱟᱶᱟ ᱮᱦᱚᱵ ᱮᱫ ᱦᱚᱲ ᱞᱟᱹᱜᱤᱫ ᱵᱮᱥ ᱮᱦᱚᱵ᱾';

  @override
  String get planUpperLower => 'ᱪᱮᱛᱟᱱ ᱟᱨ ᱞᱟᱛᱟᱨ ᱦᱚᱲᱢᱚ';

  @override
  String get planUpperLowerNote =>
      'ᱦᱟᱯᱛᱟ ᱨᱮ 4 ᱢᱟᱦᱟᱸ, ᱡᱤᱢ ᱨᱮ᱾ ᱛᱤᱢᱤᱱ ᱜᱟᱱ ᱪᱟᱸᱫᱚ ᱴᱨᱮᱱᱤᱝ ᱟᱠᱟᱫ ᱦᱚᱲ ᱞᱟᱹᱜᱤᱫ᱾';

  @override
  String get planPushPull => 'ᱯᱩᱥ, ᱯᱩᱞ, ᱡᱟᱝᱜᱟ';

  @override
  String get planPushPullNote =>
      'ᱦᱟᱯᱛᱟ ᱨᱮ 6 ᱢᱟᱦᱟᱸ, ᱡᱤᱢ ᱨᱮ᱾ ᱴᱨᱮᱱᱤᱝ ᱨᱮᱱᱟᱜ ᱵᱟᱰᱟᱭ ᱟᱨ ᱚᱠᱛᱚ ᱢᱮᱱᱟᱜ ᱦᱚᱲ ᱞᱟᱹᱜᱤᱫ᱾';

  @override
  String get planHome => 'ᱚᱲᱟᱜ ᱨᱮ';

  @override
  String get planHomeNote =>
      'ᱦᱟᱯᱛᱟ ᱨᱮ 3 ᱢᱟᱦᱟᱸ᱾ ᱟᱢᱟᱜ ᱱᱤᱡᱚᱨ ᱦᱚᱲᱢᱚ, ᱢᱤᱫᱴᱟᱝ ᱵᱮᱠᱯᱮᱠ ᱟᱨ ᱢᱤᱫᱴᱟᱝ ᱪᱮᱭᱟᱨ ᱛᱮ᱾';

  @override
  String get ownPlan => 'ᱤᱧᱟᱜ ᱱᱤᱡᱚᱨ ᱯᱞᱟᱱ';

  @override
  String get ownPlanNote => 'ᱡᱚᱛᱚ ᱠᱚᱥᱨᱚᱛ ᱟᱢ ᱜᱮ ᱵᱟᱪᱷᱟᱣ ᱢᱮ';

  @override
  String get sessionUpper => 'ᱪᱮᱛᱟᱱ ᱦᱚᱲᱢᱚ';

  @override
  String get sessionLower => 'ᱞᱟᱛᱟᱨ ᱦᱚᱲᱢᱚ';

  @override
  String get sessionPush => 'ᱯᱩᱥ';

  @override
  String get sessionPull => 'ᱯᱩᱞ';

  @override
  String get sessionLegs => 'ᱡᱟᱝᱜᱟ';

  @override
  String planFollowed(String name) {
    return 'ᱱᱤᱛᱚᱜ ᱟᱢ ᱱᱚᱣᱟ ᱯᱞᱟᱱ ᱮᱢ ᱵᱮᱵᱷᱟᱨ ᱮᱫᱟ: $name';
  }

  @override
  String get planStopped => 'ᱱᱤᱛᱚᱜ ᱟᱢ ᱪᱮᱫ ᱯᱞᱟᱱ ᱦᱚᱸ ᱵᱟᱢ ᱵᱮᱵᱷᱟᱨ ᱮᱫᱟ';

  @override
  String get planDeleted => 'ᱯᱞᱟᱱ ᱢᱮᱴᱟᱣ ᱮᱱᱟ';

  @override
  String get deletePlan => 'ᱯᱞᱟᱱ ᱢᱮᱴᱟᱣ ᱢᱮ';

  @override
  String get copyPlan => 'ᱯᱞᱟᱱ ᱠᱚᱯᱤᱭ ᱢᱮ';

  @override
  String copyName(String name) {
    return '$name (ᱠᱚᱯᱤ)';
  }

  @override
  String editPlan(String name) {
    return '$name ᱵᱚᱫᱚᱞ ᱢᱮ';
  }

  @override
  String get planName => 'ᱧᱩᱛᱩᱢ';

  @override
  String get workoutName => 'ᱧᱩᱛᱩᱢ';

  @override
  String get addWorkout => 'ᱣᱟᱨᱠᱟᱣᱩᱴ ᱥᱮᱞᱮᱫ ᱢᱮ';

  @override
  String get removeWorkout => 'ᱱᱚᱣᱟ ᱣᱟᱨᱠᱟᱣᱩᱴ ᱚᱪᱚᱜ ᱢᱮ';

  @override
  String get workoutRemoved => 'ᱣᱟᱨᱠᱟᱣᱩᱴ ᱚᱪᱚᱜ ᱮᱱᱟ';

  @override
  String get addExercise => 'ᱠᱚᱥᱨᱚᱛ ᱥᱮᱞᱮᱫ ᱢᱮ';

  @override
  String get exercises => 'ᱠᱚᱥᱨᱚᱛ ᱠᱚ';

  @override
  String get searchExercise => 'ᱠᱚᱥᱨᱚᱛ ᱯᱟᱱᱛᱮᱭ ᱢᱮ';

  @override
  String get noEquipment => 'ᱵᱮᱜᱚᱨ ᱥᱟᱢᱟᱱ';

  @override
  String ownExercise(String name) {
    return '“$name” ᱥᱮᱞᱮᱫ ᱢᱮ';
  }

  @override
  String get ownExerciseNote => 'ᱟᱢᱟᱜ ᱱᱤᱡᱚᱨ ᱠᱚᱥᱨᱚᱛ ᱞᱮᱠᱟᱛᱮ';

  @override
  String get ownExerciseMuscle => 'ᱱᱚᱣᱟ ᱫᱚ ᱚᱠᱟ ᱢᱟᱥᱚᱞ ᱞᱟᱹᱜᱤᱫ?';

  @override
  String get ownExerciseKind => 'ᱟᱢ ᱪᱮᱫ ᱮᱢ ᱚᱞᱟ?';

  @override
  String get kindLoad => 'ᱚᱡᱚᱱ';

  @override
  String get kindBody => 'ᱛᱤᱱᱟᱹᱜ ᱫᱷᱟᱣ';

  @override
  String get kindHold => 'ᱥᱮᱠᱮᱱᱰ';

  @override
  String get kindCardio => 'ᱢᱤᱱᱤᱴ';

  @override
  String get muscleChest => 'ᱠᱚᱲᱟᱢ';

  @override
  String get muscleBack => 'ᱫᱮᱭᱟ';

  @override
  String get muscleShoulders => 'ᱛᱟᱨᱮᱱ';

  @override
  String get muscleBiceps => 'ᱵᱟᱭᱥᱮᱯᱥ';

  @override
  String get muscleTriceps => 'ᱴᱨᱟᱭᱥᱮᱯᱥ';

  @override
  String get muscleQuads => 'ᱵᱩᱞᱩ ᱞᱟᱦᱟ ᱥᱮᱡ';

  @override
  String get muscleHamstrings => 'ᱵᱩᱞᱩ ᱛᱟᱭᱚᱢ ᱥᱮᱡ';

  @override
  String get muscleGlutes => 'ᱦᱤᱯ';

  @override
  String get muscleCalves => 'ᱡᱟᱝᱜᱟ ᱛᱟᱭᱚᱢ ᱥᱮᱡ';

  @override
  String get muscleCore => 'ᱞᱟᱡ-ᱰᱟᱸᱰᱟ';

  @override
  String get muscleCardio => 'ᱠᱟᱨᱰᱤᱭᱳ';

  @override
  String muscleAlso(String main, String others) {
    return '$main, ᱜᱚᱲᱚ ᱮᱢᱚᱜ: $others';
  }

  @override
  String repsShort(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ᱫᱷᱟᱣ',
      one: '$n ᱫᱷᱟᱣ',
    );
    return '$_temp0';
  }

  @override
  String secondsShort(String n) {
    return '$n ᱥᱮᱠ';
  }

  @override
  String extraWeightShort(String weight) {
    return '+$weight';
  }

  @override
  String get extraWeight => 'ᱵᱟᱹᱲᱛᱤ ᱚᱡᱚᱱ';

  @override
  String setNumber(String n) {
    return 'ᱥᱮᱴ $n';
  }

  @override
  String rangeReps(String low, String high) {
    return '$low ᱠᱷᱚᱱ $high ᱫᱷᱟᱣ';
  }

  @override
  String rangeSeconds(String low, String high) {
    return '$low ᱠᱷᱚᱱ $high ᱥᱮᱠᱮᱱᱰ';
  }

  @override
  String rangeMinutes(String low, String high) {
    return '$low ᱠᱷᱚᱱ $high ᱢᱤᱱᱤᱴ';
  }

  @override
  String get heavierNote =>
      'ᱢᱟᱲᱟᱝ ᱣᱟᱨᱠᱟᱣᱩᱴ ᱨᱮ ᱟᱢ ᱡᱚᱛᱚ ᱥᱮᱴ ᱨᱮ ᱡᱚᱛᱚ ᱫᱷᱟᱣ ᱮᱢ ᱯᱩᱨᱟᱹᱣ ᱠᱮᱫᱟ᱾ ᱛᱮᱦᱮᱧ ᱚᱡᱚᱱ ᱛᱷᱚᱲᱟ ᱵᱟᱹᱲᱛᱤ ᱜᱮᱭᱟ᱾';

  @override
  String get addSet => 'ᱥᱮᱴ ᱥᱮᱞᱮᱫ ᱢᱮ';

  @override
  String get deleteSet => 'ᱱᱚᱣᱟ ᱥᱮᱴ ᱢᱮᱴᱟᱣ ᱢᱮ';

  @override
  String get setDeleted => 'ᱥᱮᱴ ᱢᱮᱴᱟᱣ ᱮᱱᱟ';

  @override
  String exerciseRemoved(String name) {
    return '$name ᱚᱪᱚᱜ ᱮᱱᱟ';
  }

  @override
  String removeExercise(String name) {
    return '$name ᱚᱪᱚᱜ ᱢᱮ';
  }

  @override
  String setDone(String n, String name, String amount) {
    return '$name, ᱥᱮᱴ $n, $amount';
  }

  @override
  String changeSet(String n, String name) {
    return '$name, ᱥᱮᱴ $n ᱵᱚᱫᱚᱞ ᱢᱮ';
  }

  @override
  String workoutSaved(String sets) {
    return 'ᱣᱟᱨᱠᱟᱣᱩᱴ ᱥᱟᱧᱪᱟᱣ ᱮᱱᱟ: $sets';
  }

  @override
  String get workoutNothing =>
      'ᱪᱮᱫ ᱥᱮᱴ ᱦᱚᱸ ᱵᱟᱝ ᱦᱩᱭ ᱞᱮᱱᱟ, ᱚᱱᱟᱛᱮ ᱪᱮᱫ ᱦᱚᱸ ᱵᱟᱝ ᱥᱟᱧᱪᱟᱣ ᱞᱮᱱᱟ';

  @override
  String get workoutDeleted => 'ᱣᱟᱨᱠᱟᱣᱩᱴ ᱢᱮᱴᱟᱣ ᱮᱱᱟ';

  @override
  String get deleteWorkout => 'ᱣᱟᱨᱠᱟᱣᱩᱴ ᱢᱮᱴᱟᱣ ᱢᱮ';

  @override
  String get workoutNotInGoal =>
      'ᱴᱨᱮᱱᱤᱝ ᱨᱮ ᱠᱷᱚᱨᱚᱪ ᱠᱮᱞᱚᱨᱤ ᱫᱚ ᱟᱢ ᱡᱚᱢ ᱫᱟᱲᱮᱭᱟᱜ ᱡᱚᱢᱟᱜ ᱨᱮ ᱵᱟᱝ ᱥᱮᱞᱮᱫᱚᱜᱼᱟ᱾ ᱟᱢᱟᱜ ᱫᱤᱱᱟᱹᱢ ᱴᱟᱨᱜᱮᱴ ᱨᱮ ᱟᱢᱟᱜ ᱴᱨᱮᱱᱤᱝ ᱢᱟᱦᱟᱸ ᱞᱟᱹᱜᱤᱫ ᱡᱟᱭᱜᱟ ᱢᱮᱱᱟᱜ ᱜᱮᱭᱟ᱾';

  @override
  String get workoutCare =>
      'ᱡᱟᱦᱟᱱ ᱡᱟᱭᱜᱟ ᱦᱟᱥᱩ ᱞᱮᱠᱷᱟᱱ ᱵᱚᱸᱫᱚᱭ ᱢᱮ᱾ ᱨᱩᱣᱟᱹ ᱦᱟᱥᱩ ᱥᱮ ᱜᱷᱟᱣ ᱢᱮᱱᱟᱜ ᱠᱷᱟᱱ, ᱥᱮ ᱟᱢᱟᱜ ᱞᱟᱡ ᱨᱮ ᱜᱤᱫᱽᱨᱟᱹ ᱢᱮᱱᱟᱭ ᱠᱷᱟᱱ, ᱮᱦᱚᱵ ᱢᱟᱲᱟᱝ ᱰᱟᱠᱴᱚᱨ ᱠᱩᱞᱤᱭᱮ ᱢᱮ᱾';

  @override
  String get workoutNoExercises => 'ᱯᱩᱭᱞᱩ ᱠᱚᱥᱨᱚᱛ ᱥᱮᱞᱮᱫ ᱢᱮ';

  @override
  String get sets => 'ᱥᱮᱴ';

  @override
  String get least => 'ᱠᱷᱚᱱ';

  @override
  String get most => 'ᱦᱟᱹᱵᱤᱡ';

  @override
  String get workoutFailed => 'ᱟᱢᱟᱜ ᱣᱟᱨᱠᱟᱣᱩᱴ ᱠᱚ ᱵᱟᱝ ᱡᱷᱤᱡ ᱞᱮᱱᱟ᱾';

  @override
  String get workoutGone => 'ᱱᱤᱛᱚᱜ ᱱᱚᱣᱟ ᱣᱟᱨᱠᱟᱣᱩᱴ ᱵᱟᱹᱱᱩᱜᱼᱟ᱾';

  @override
  String get trainingTitle => 'ᱴᱨᱮᱱᱤᱝ';

  @override
  String trainingCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ᱣᱟᱨᱠᱟᱣᱩᱴ',
      one: '$n ᱣᱟᱨᱠᱟᱣᱩᱴ',
    );
    return '$_temp0';
  }

  @override
  String get setsPerWeek => 'ᱦᱟᱯᱛᱟ ᱨᱮ ᱢᱤᱢᱤᱫ ᱢᱟᱥᱚᱞ ᱨᱮᱱᱟᱜ ᱥᱮᱴ';

  @override
  String setsRangeNote(String low, String high) {
    return 'ᱵᱟᱨᱭᱟ ᱜᱟᱨ ᱫᱚ $low ᱠᱷᱚᱱ $high ᱥᱮᱴ ᱩᱫᱩᱜᱟ᱾ ᱱᱚᱣᱟ ᱫᱚ ᱟᱢ ᱞᱟᱹᱜᱤᱫ ᱵᱮᱥ ᱯᱚᱨᱤᱢᱟᱬ ᱠᱟᱱᱟ᱾ ᱚᱠᱟ ᱢᱟᱥᱚᱞ ᱥᱩᱢᱩᱝ ᱜᱚᱲᱚ ᱮᱢᱟ, ᱚᱱᱟ ᱫᱚ ᱟᱫᱷᱟ ᱞᱮᱠᱷᱟᱜᱼᱟ᱾';
  }

  @override
  String muscleSets(String muscle, String sets) {
    return '$muscle: ᱦᱟᱯᱛᱟ ᱨᱮ $sets ᱥᱮᱴ';
  }

  @override
  String get progress => 'ᱞᱟᱦᱟᱱᱛᱤ';

  @override
  String progressLoad(String unit) {
    return 'ᱢᱤᱫ ᱫᱷᱟᱣ ᱨᱟᱠᱟᱵ ᱫᱟᱲᱮᱭᱟᱜ ᱡᱚᱛᱚ ᱠᱷᱚᱱ ᱡᱟᱹᱥᱛᱤ ᱚᱡᱚᱱ, ᱟᱱᱫᱟᱡᱽ, $unit ᱛᱮ';
  }

  @override
  String get progressReps => 'ᱢᱤᱫ ᱥᱮᱴ ᱨᱮ ᱡᱚᱛᱚ ᱠᱷᱚᱱ ᱡᱟᱹᱥᱛᱤ ᱫᱷᱟᱣ';

  @override
  String get progressSeconds => 'ᱡᱚᱛᱚ ᱠᱷᱚᱱ ᱡᱤᱞᱤᱧ ᱥᱮᱴ, ᱥᱮᱠᱮᱱᱰ ᱛᱮ';

  @override
  String get progressMinutes => 'ᱡᱚᱛᱚ ᱠᱷᱚᱱ ᱡᱤᱞᱤᱧ ᱣᱟᱨᱠᱟᱣᱩᱴ, ᱢᱤᱱᱤᱴ ᱛᱮ';

  @override
  String get progressSoon =>
      'ᱱᱚᱣᱟ ᱠᱚᱥᱨᱚᱛ ᱥᱟᱶ ᱫᱚᱥᱟᱨ ᱣᱟᱨᱠᱟᱣᱩᱴ ᱛᱟᱭᱚᱢ ᱜᱟᱨ ᱮᱦᱚᱵᱚᱜᱼᱟ᱾';

  @override
  String get chooseExercise => 'ᱠᱚᱥᱨᱚᱛ';

  @override
  String progressWords(String n, String low, String high) {
    return '$n ᱣᱟᱨᱠᱟᱣᱩᱴ, $low ᱠᱷᱚᱱ $high ᱦᱟᱹᱵᱤᱡ';
  }

  @override
  String get weightMissing => 'ᱚᱡᱚᱱ ᱥᱮᱞᱮᱫ ᱢᱮ';

  @override
  String get checkIn => 'ᱴᱟᱨᱜᱮᱴ ᱧᱮᱞ ᱵᱤᱰᱟᱹᱣ';

  @override
  String checkInFrom(String day) {
    return 'ᱟᱢᱟᱜ ᱛᱟᱭᱚᱢ ᱨᱮᱱᱟᱜ ᱴᱟᱨᱜᱮᱴ ᱧᱮᱞ ᱵᱤᱰᱟᱹᱣ: $day᱾';
  }

  @override
  String checkInNeeds(String days, String first, String second) {
    return 'ᱡᱚᱛᱚ ᱵᱟᱨ ᱦᱟᱯᱛᱟ ᱨᱮ ᱢᱤᱫ ᱫᱷᱟᱣ CaloLens ᱧᱮᱞ ᱵᱤᱰᱟᱹᱣ ᱫᱟᱲᱮᱭᱟᱜᱼᱟᱭ, ᱟᱢᱟᱜ ᱴᱟᱨᱜᱮᱴ ᱠᱟᱹᱢᱤ ᱮᱫᱟ ᱥᱮ ᱵᱟᱝ᱾ ᱚᱱᱟ ᱞᱟᱹᱜᱤᱫ ᱪᱟᱵᱟ ᱟᱠᱟᱱ 14 ᱢᱟᱦᱟᱸ ᱨᱮ 10 ᱢᱟᱦᱟᱸ ᱨᱮᱱᱟᱜ ᱡᱚᱢ ᱧᱩ (ᱱᱤᱛᱚᱜ $days) ᱟᱨ ᱡᱚᱛᱚ ᱦᱟᱯᱛᱟ ᱨᱮ 4 ᱥᱮᱛᱟᱜ ᱨᱮᱱᱟᱜ ᱚᱡᱚᱱ (ᱱᱤᱛᱚᱜ $first ᱟᱨ $second) ᱞᱟᱹᱠᱛᱤᱭᱟ᱾';
  }

  @override
  String get checkInKeep => 'ᱱᱚᱝᱠᱟ ᱜᱮ ᱪᱟᱞᱟᱣ ᱢᱮ';

  @override
  String get checkInLess => 'ᱛᱷᱚᱲᱟ ᱠᱚᱢ ᱡᱚᱢ ᱢᱮ';

  @override
  String get checkInMore => 'ᱛᱷᱚᱲᱟ ᱵᱟᱹᱲᱛᱤ ᱡᱚᱢ ᱢᱮ';

  @override
  String get checkInMove => 'ᱛᱷᱚᱲᱟ ᱵᱟᱹᱲᱛᱤ ᱞᱟᱲᱟᱣᱚᱜ ᱢᱮ';

  @override
  String get checkInMeet => 'ᱢᱟᱲᱟᱝ ᱨᱮ ᱟᱢᱟᱜ ᱴᱟᱨᱜᱮᱴ ᱯᱩᱨᱟᱹᱣ ᱢᱮ';

  @override
  String get checkInNumbers => 'ᱟᱢᱟᱜ ᱪᱟᱵᱟ ᱟᱠᱟᱱ ᱵᱟᱨ ᱦᱟᱯᱛᱟ';

  @override
  String checkInDown(String weight) {
    return 'ᱢᱤᱫ ᱦᱟᱯᱛᱟ ᱨᱮ ᱟᱢᱟᱜ ᱜᱚᱲ ᱚᱡᱚᱱ $weight ᱠᱚᱢ ᱮᱱᱟ᱾';
  }

  @override
  String checkInUp(String weight) {
    return 'ᱢᱤᱫ ᱦᱟᱯᱛᱟ ᱨᱮ ᱟᱢᱟᱜ ᱜᱚᱲ ᱚᱡᱚᱱ $weight ᱵᱟᱹᱲᱛᱤ ᱮᱱᱟ᱾';
  }

  @override
  String get checkInSame => 'ᱟᱢᱟᱜ ᱜᱚᱲ ᱚᱡᱚᱱ ᱥᱚᱢᱟᱱ ᱜᱮ ᱛᱟᱦᱮᱸ ᱮᱱᱟ᱾';

  @override
  String checkInWaist(String length) {
    return 'ᱟᱢᱟᱜ ᱰᱟᱸᱰᱟ $length ᱠᱚᱢ ᱮᱱᱟ᱾';
  }

  @override
  String get checkInWhyKeep =>
      'ᱱᱚᱣᱟ ᱫᱚ ᱟᱢᱟᱜ ᱴᱟᱨᱜᱮᱴ ᱥᱟᱶ ᱢᱤᱞᱟᱹᱣᱚᱜ ᱠᱟᱱᱟ, ᱚᱱᱟᱛᱮ ᱪᱮᱫ ᱦᱚᱸ ᱵᱚᱫᱚᱞ ᱵᱟᱝ ᱞᱟᱹᱠᱛᱤᱭᱟ᱾';

  @override
  String get checkInWhyStuck =>
      'ᱟᱢ ᱟᱢᱟᱜ ᱴᱟᱨᱜᱮᱴ ᱮᱢ ᱯᱩᱨᱟᱹᱣ ᱠᱮᱫᱟ, ᱢᱮᱱᱠᱷᱟᱱ ᱚᱱᱟ ᱛᱮ ᱚᱡᱚᱱ ᱟᱹᱰᱤ ᱛᱷᱚᱲᱟ ᱜᱮ ᱠᱚᱢᱚᱜ ᱠᱟᱱᱟ᱾ ᱯᱨᱚᱴᱤᱱ ᱥᱚᱢᱟᱱ ᱛᱟᱦᱮᱱᱟ, ᱠᱟᱨᱵ ᱟᱨ ᱤᱛᱤᱞ ᱛᱷᱚᱲᱟ ᱠᱚᱢᱚᱜᱼᱟ᱾';

  @override
  String get checkInWhyGain =>
      'ᱢᱟᱥᱚᱞ ᱛᱤᱱᱟᱹᱜ ᱞᱚᱜᱚᱱ ᱦᱟᱨᱟ ᱫᱟᱲᱮᱭᱟᱜᱼᱟ, ᱱᱚᱣᱟ ᱫᱚ ᱚᱱᱟ ᱠᱷᱚᱱ ᱞᱚᱜᱚᱱ ᱜᱮᱭᱟ᱾ ᱯᱨᱚᱴᱤᱱ ᱥᱚᱢᱟᱱ ᱛᱟᱦᱮᱱᱟ, ᱠᱟᱨᱵ ᱟᱨ ᱤᱛᱤᱞ ᱛᱷᱚᱲᱟ ᱠᱚᱢᱚᱜᱼᱟ᱾';

  @override
  String get checkInWhyKeepLess =>
      'ᱟᱢ ᱚᱡᱚᱱ ᱟᱱᱫᱟᱡᱽ ᱥᱚᱢᱟᱱ ᱫᱚᱦᱚ ᱮᱢ ᱢᱮᱱᱮᱫᱟ᱾ ᱯᱨᱚᱴᱤᱱ ᱥᱚᱢᱟᱱ ᱛᱟᱦᱮᱱᱟ, ᱠᱟᱨᱵ ᱟᱨ ᱤᱛᱤᱞ ᱛᱷᱚᱲᱟ ᱠᱚᱢᱚᱜᱼᱟ᱾';

  @override
  String get checkInWhyFast =>
      'ᱱᱚᱣᱟ ᱫᱚ ᱱᱩᱱᱟᱹᱜ ᱞᱚᱜᱚᱱ ᱜᱮᱭᱟ, ᱟᱢᱟᱜ ᱢᱟᱥᱚᱞ ᱦᱚᱸ ᱠᱚᱢ ᱫᱟᱲᱮᱭᱟᱜᱼᱟ᱾ ᱛᱷᱚᱲᱟ ᱵᱟᱹᱲᱛᱤ ᱡᱚᱢᱟᱜ ᱢᱟᱥᱚᱞ ᱫᱚᱦᱚ ᱨᱮ ᱜᱚᱲᱚᱭᱟ᱾';

  @override
  String get checkInWhySlow =>
      'ᱟᱭᱢᱟ ᱢᱟᱥᱚᱞ ᱦᱟᱨᱟ ᱞᱟᱹᱜᱤᱫ ᱱᱚᱣᱟ ᱫᱚ ᱟᱹᱰᱤ ᱵᱟᱹᱭ ᱜᱮᱭᱟ᱾ ᱛᱷᱚᱲᱟ ᱵᱟᱹᱲᱛᱤ ᱡᱚᱢᱟᱜ ᱜᱚᱲᱚᱭᱟ᱾';

  @override
  String get checkInWhyMove =>
      'ᱟᱢᱟᱜ ᱴᱟᱨᱜᱮᱴ ᱱᱤᱛᱚᱜ ᱜᱮ ᱡᱚᱛᱚ ᱠᱷᱚᱱ ᱠᱚᱢ ᱨᱩᱠᱷᱤᱭᱟᱹ ᱯᱚᱨᱤᱢᱟᱬ ᱨᱮ ᱢᱮᱱᱟᱜᱼᱟ᱾ ᱫᱤᱱᱟᱹᱢ ᱟᱱᱫᱟᱡᱽ 2,000 ᱥᱴᱮᱯ ᱵᱟᱹᱲᱛᱤ ᱛᱟᱲᱟᱢ ᱵᱤᱰᱟᱹᱣ ᱢᱮ, ᱥᱮ ᱦᱟᱯᱛᱟ ᱨᱮ ᱵᱟᱨ ᱫᱷᱟᱣ 30 ᱢᱤᱱᱤᱴ ᱟᱞᱜᱟ ᱛᱮ ᱛᱟᱲᱟᱢ ᱢᱮ᱾';

  @override
  String checkInWhyMeet(String eaten, String goal) {
    return 'ᱟᱢ ᱫᱤᱱᱟᱹᱢ $eaten kcal ᱮᱢ ᱡᱚᱢ ᱠᱮᱫᱟ, ᱟᱨ ᱟᱢᱟᱜ ᱴᱟᱨᱜᱮᱴ ᱫᱚ $goal᱾ ᱴᱟᱨᱜᱮᱴ ᱵᱚᱫᱚᱞ ᱢᱟᱲᱟᱝ ᱵᱟᱨ ᱦᱟᱯᱛᱟ ᱚᱱᱟ ᱨᱮᱱᱟᱜ ᱟᱨᱦᱚᱸ ᱥᱩᱨ ᱨᱮ ᱛᱟᱦᱮᱸ ᱵᱤᱰᱟᱹᱣ ᱢᱮ᱾';
  }

  @override
  String get checkInAverage => 'ᱜᱚᱲ ᱚᱡᱚᱱ';

  @override
  String checkInWeights(String before, String after) {
    return '$before, ᱚᱱᱟ ᱛᱟᱭᱚᱢ $after';
  }

  @override
  String get checkInEaten => 'ᱟᱢ ᱫᱤᱱᱟᱹᱢ ᱮᱢ ᱡᱚᱢ ᱠᱮᱫᱟ';

  @override
  String get checkInUses => 'ᱟᱢᱟᱜ ᱦᱚᱲᱢᱚ ᱫᱤᱱᱟᱹᱢ ᱠᱷᱚᱨᱚᱪᱟ, ᱟᱱᱫᱟᱡᱽ';

  @override
  String checkInSet(String kcal) {
    return 'ᱴᱟᱨᱜᱮᱴ $kcal kcal ᱫᱚᱦᱚᱭ ᱢᱮ';
  }

  @override
  String get checkInStay => 'ᱴᱟᱨᱜᱮᱴ ᱥᱚᱢᱟᱱ ᱫᱚᱦᱚ';

  @override
  String get checkInNote =>
      'ᱟᱢ ᱪᱮᱫ ᱮᱢ ᱚᱞ ᱟᱠᱟᱫᱟ, ᱚᱱᱟ ᱠᱷᱚᱱ ᱱᱚᱣᱟ ᱯᱷᱚᱱ ᱨᱮᱜᱮ ᱦᱤᱥᱟᱹᱵ ᱟᱠᱟᱱᱟ᱾ ᱱᱚᱣᱟ ᱫᱚ ᱟᱱᱫᱟᱡᱽ ᱠᱟᱱᱟ, ᱰᱟᱠᱴᱚᱨᱤ ᱥᱟᱞᱦᱟ ᱫᱚ ᱵᱟᱝ᱾';

  @override
  String get waistAdd => 'ᱟᱢᱟᱜ ᱰᱟᱸᱰᱟ ᱱᱟᱯ ᱥᱮᱞᱮᱫ ᱢᱮ';

  @override
  String get waistNote =>
      'ᱦᱮᱨᱮᱞ ᱞᱟᱹᱜᱤᱫ ᱵᱩᱠᱟᱹ ᱨᱮ, ᱢᱟᱹᱭᱡᱤᱩ ᱞᱟᱹᱜᱤᱫ ᱡᱚᱛᱚ ᱠᱷᱚᱱ ᱱᱟᱱᱦᱟ ᱡᱟᱭᱜᱟ ᱨᱮ᱾ ᱥᱮᱛᱟᱜ ᱨᱮ, ᱢᱤᱫ ᱪᱟᱸᱫᱚ ᱨᱮ ᱢᱤᱫ ᱥᱮ ᱵᱟᱨ ᱫᱷᱟᱣ᱾';

  @override
  String waistSaved(String length) {
    return 'ᱰᱟᱸᱰᱟ ᱱᱟᱯ ᱥᱟᱧᱪᱟᱣ ᱮᱱᱟ: $length';
  }

  @override
  String waistOn(String length, String day) {
    return '$length, $day';
  }

  @override
  String learnedKcal(String kcal) {
    return 'ᱱᱚᱣᱟ ᱨᱮ ᱫᱤᱱᱟᱹᱢ $kcal kcal ᱢᱮᱱᱟᱜᱼᱟ, ᱚᱠᱟ ᱫᱚ ᱟᱢᱟᱜ ᱴᱟᱨᱜᱮᱴ ᱧᱮᱞ ᱵᱤᱰᱟᱹᱣ ᱨᱮ ᱧᱟᱢ ᱟᱠᱟᱱᱟ᱾';
  }

  @override
  String get guides => 'ᱜᱟᱭᱤᱰ ᱠᱚ';

  @override
  String get guide => 'ᱜᱟᱭᱤᱰ';

  @override
  String get guidesIntro =>
      'ᱡᱚᱢ ᱟᱨ ᱴᱨᱮᱱᱤᱝ ᱵᱟᱵᱚᱛ ᱠᱷᱟᱴᱚ ᱚᱞ, ᱚᱱᱟ ᱠᱚ ᱨᱮᱱᱟᱜ ᱢᱩᱞ ᱜᱚᱵᱮᱥᱚᱱᱟ ᱥᱟᱶ᱾';

  @override
  String guideMinutes(String n) {
    return 'ᱯᱟᱲᱦᱟᱣ $n ᱢᱤᱱᱤᱴ';
  }

  @override
  String get guideStudies => 'ᱱᱚᱣᱟ ᱨᱮᱱᱟᱜ ᱢᱩᱞ ᱜᱚᱵᱮᱥᱚᱱᱟ';

  @override
  String get guideNext => 'ᱛᱟᱭᱚᱢ';

  @override
  String get guideBoth => 'ᱤᱛᱤᱞ ᱠᱚᱢ ᱟᱨ ᱢᱟᱥᱚᱞ ᱦᱟᱨᱟ';

  @override
  String get guideCalories => 'ᱠᱮᱞᱚᱨᱤ ᱪᱮᱫ ᱞᱮᱠᱟ ᱠᱟᱹᱢᱤᱭᱟ';

  @override
  String get guideProtein => 'ᱵᱷᱟᱨᱚᱛ ᱨᱮᱱᱟᱜ ᱡᱚᱢᱟᱜ ᱠᱷᱚᱱ ᱯᱨᱚᱴᱤᱱ';

  @override
  String get guideCarbsFat => 'ᱠᱟᱨᱵ ᱟᱨ ᱤᱛᱤᱞ';

  @override
  String get guideAround => 'ᱣᱟᱨᱠᱟᱣᱩᱴ ᱢᱟᱲᱟᱝ ᱟᱨ ᱛᱟᱭᱚᱢ ᱡᱚᱢ';

  @override
  String get guideTraining => 'ᱪᱮᱫ ᱞᱮᱠᱟ ᱴᱨᱮᱱᱤᱝ ᱦᱩᱭᱩᱜᱼᱟ';

  @override
  String get guideCardio => 'ᱠᱟᱨᱰᱤᱭᱳ ᱟᱨ ᱥᱴᱮᱯ';

  @override
  String get guideSleep => 'ᱡᱟᱹᱯᱤᱫ ᱟᱨ ᱥᱴᱨᱮᱥ';

  @override
  String get guideSupplements => 'ᱥᱟᱯᱞᱤᱢᱮᱱᱴ';

  @override
  String get guideProgress => 'ᱞᱟᱦᱟᱱᱛᱤ ᱱᱟᱯ';

  @override
  String get guidesNote => 'ᱡᱚᱢ, ᱴᱨᱮᱱᱤᱝ, ᱡᱟᱹᱯᱤᱫ ᱟᱨ ᱮᱴᱟᱜ';

  @override
  String get foodPictures => 'ᱡᱚᱢᱟᱜ ᱯᱷᱚᱴᱚ ᱰᱟᱣᱱᱞᱳᱰ ᱢᱮ';

  @override
  String get foodPicturesNote =>
      'ᱦᱩᱰᱤᱧ ᱯᱷᱚᱴᱚ ᱠᱚ ᱢᱤᱫ ᱛᱮ ᱦᱤᱡᱩᱜᱼᱟ, ᱚᱱᱟᱛᱮ ᱟᱢ ᱪᱮᱫ ᱮᱢ ᱡᱚᱢᱟ, ᱚᱱᱟ ᱚᱠᱚᱭ ᱦᱚᱸ ᱵᱟᱠᱚ ᱵᱟᱰᱟᱭᱟ᱾ ᱡᱚᱢᱟᱜ ᱡᱷᱤᱡ ᱡᱚᱠᱷᱮᱡ ᱢᱟᱨᱟᱝ ᱯᱷᱚᱴᱚ ᱦᱤᱡᱩᱜᱼᱟ᱾';

  @override
  String pictureBy(String author, String licence) {
    return 'ᱯᱷᱚᱴᱚ: $author, $licence';
  }

  @override
  String get pictureCredits => 'ᱯᱷᱚᱴᱚ ᱚᱠᱚᱭ ᱠᱚ ᱛᱩᱞ ᱟᱠᱟᱫᱼᱟ';

  @override
  String get pictureCreditsIntro =>
      'ᱱᱚᱣᱟ ᱯᱷᱚᱴᱚ ᱠᱚ ᱫᱚ Wikimedia Commons ᱨᱮᱱ ᱵᱷᱚᱞᱮᱱᱴᱤᱭᱟᱨ ᱠᱚ ᱴᱷᱮᱱ ᱠᱷᱚᱱ ᱧᱟᱢ ᱟᱠᱟᱱᱟ᱾ ᱱᱚᱣᱟ ᱠᱚ ᱦᱩᱰᱤᱧ ᱟᱠᱟᱱᱟ, ᱟᱨ ᱛᱷᱚᱲᱟ ᱯᱷᱚᱴᱚ ᱜᱮᱫ ᱟᱠᱟᱱᱟ᱾ ᱞᱟᱭᱥᱮᱱᱥ ᱧᱮᱞ ᱞᱟᱹᱜᱤᱫ ᱢᱤᱫᱴᱟᱝ ᱯᱷᱚᱴᱚ ᱚᱛᱟᱭ ᱢᱮ᱾';

  @override
  String get leavesFood => 'ᱟᱢ ᱚᱠᱟ ᱡᱚᱢᱟᱜ ᱨᱮᱱᱟᱜ ᱯᱷᱚᱴᱚ ᱮᱢ ᱡᱷᱤᱡᱟ';

  @override
  String get foodDatabase => 'ᱡᱚᱢᱟᱜ ᱰᱟᱴᱟᱵᱮᱥ';

  @override
  String get foodDatabaseNote => 'ᱡᱚᱛᱚ ᱡᱚᱢᱟᱜ, ᱚᱱᱟ ᱨᱮᱱᱟᱜ ᱮᱞ ᱟᱨ ᱯᱷᱚᱴᱚ';

  @override
  String get allFoods => 'ᱡᱚᱛᱚ ᱡᱚᱢᱟᱜ';

  @override
  String foodCount(int count, String shown) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$shown ᱡᱚᱢᱟᱜ',
      one: '$count ᱡᱚᱢᱟᱜ',
    );
    return '$_temp0';
  }

  @override
  String get foodSources => 'ᱯᱷᱮᱰᱟᱛ ᱠᱚ';

  @override
  String get foodSourcesNote =>
      'ᱵᱟᱨᱭᱟ ᱯᱷᱮᱰᱟᱛ ᱨᱮ ᱢᱤᱫ ᱜᱮ ᱡᱚᱢᱟᱜ ᱢᱮᱱᱟᱜ ᱠᱷᱟᱱ, ᱛᱟᱹᱞᱠᱟᱹ ᱨᱮ ᱚᱠᱟ ᱯᱷᱮᱰᱟᱛ ᱪᱮᱛᱟᱱ ᱨᱮ ᱢᱮᱱᱟᱜᱼᱟ, ᱯᱟᱱᱛᱮ ᱨᱮ ᱚᱱᱟ ᱨᱮᱱᱟᱜ ᱡᱚᱢᱟᱜ ᱧᱮᱞᱚᱜᱼᱟ᱾ ᱟᱢ ᱚᱞ ᱟᱠᱟᱫ ᱡᱚᱢ ᱧᱩ ᱠᱚ ᱫᱚ ᱚᱱᱠᱟ ᱜᱮ ᱛᱟᱦᱮᱱᱟ᱾';

  @override
  String get yourFoods => 'ᱟᱢᱟᱜ ᱡᱚᱢᱟᱜ';

  @override
  String get yourFoodsNote => 'ᱡᱟᱣᱜᱮ ᱪᱟᱹᱞᱩ, ᱡᱟᱣᱜᱮ ᱢᱟᱲᱟᱝ ᱨᱮ';

  @override
  String get indianDishes => 'ᱵᱷᱟᱨᱚᱛ ᱨᱮᱱᱟᱜ ᱤᱥᱤᱱ ᱡᱚᱢᱟᱜ';

  @override
  String get packagedFoods => 'ᱯᱮᱠᱮᱴ ᱡᱚᱢᱟᱜ';

  @override
  String get sourceUsdaLong => 'USDA ᱨᱮᱱᱟᱜ ᱡᱚᱢᱟᱜ ᱰᱟᱴᱟ';

  @override
  String moveUp(String name) {
    return '$name ᱪᱮᱛᱟᱱ ᱛᱮ ᱤᱫᱤ ᱢᱮ';
  }

  @override
  String moveDown(String name) {
    return '$name ᱞᱟᱛᱟᱨ ᱛᱮ ᱤᱫᱤ ᱢᱮ';
  }

  @override
  String get pictures => 'ᱯᱷᱚᱴᱚ';

  @override
  String get picturesAll => 'ᱡᱚᱛᱚ ᱯᱷᱚᱴᱚ ᱱᱚᱣᱟ ᱯᱷᱚᱱ ᱨᱮ ᱫᱚᱦᱚᱭ ᱢᱮ';

  @override
  String picturesAllNote(String mb) {
    return '$mb MB, Wi-Fi ᱛᱮ ᱡᱚᱛᱚ ᱠᱷᱚᱱ ᱵᱮᱥ᱾ ᱱᱟᱶᱟ ᱯᱷᱚᱴᱚ ᱠᱚ ᱟᱡ ᱛᱮ ᱜᱮ ᱦᱤᱡᱩᱜᱼᱟ᱾';
  }

  @override
  String picturesComing(String here, String total) {
    return '$total ᱢᱩᱫ ᱨᱮ $here ᱥᱮᱴᱮᱨ ᱮᱱᱟ';
  }

  @override
  String picturesHere(String total, String mb) {
    return 'ᱡᱚᱛᱚ $total ᱥᱮᱴᱮᱨ ᱮᱱᱟ, $mb MB';
  }

  @override
  String get picturesStopped =>
      'ᱰᱟᱣᱱᱞᱳᱰ ᱵᱚᱸᱫᱚ ᱮᱱᱟ᱾ ᱤᱱᱴᱟᱨᱱᱮᱴ ᱧᱮᱞ ᱵᱤᱰᱟᱹᱣ ᱢᱮ, ᱚᱱᱟ ᱛᱟᱭᱚᱢ ᱟᱨᱦᱚᱸ ᱵᱤᱰᱟᱹᱣ ᱢᱮ᱾';

  @override
  String get picturesLook => 'ᱱᱟᱶᱟ ᱯᱷᱚᱴᱚ ᱯᱟᱱᱛᱮᱭ ᱢᱮ';

  @override
  String get picturesFresh => 'ᱱᱟᱶᱟ ᱯᱷᱚᱴᱚ ᱥᱮᱴᱮᱨ ᱮᱱᱟ';

  @override
  String get picturesSame => 'ᱟᱢ ᱴᱷᱮᱱ ᱡᱚᱛᱚ ᱠᱷᱚᱱ ᱱᱟᱶᱟ ᱯᱷᱚᱴᱚ ᱢᱮᱱᱟᱜᱼᱟ';

  @override
  String get picturesFailed =>
      'ᱯᱷᱚᱴᱚ ᱠᱚ ᱵᱟᱝ ᱡᱷᱤᱡ ᱞᱮᱱᱟ᱾ ᱤᱱᱴᱟᱨᱱᱮᱴ ᱧᱮᱞ ᱵᱤᱰᱟᱹᱣ ᱢᱮ᱾';

  @override
  String get picturesDelete => 'ᱢᱟᱨᱟᱝ ᱯᱷᱚᱴᱚ ᱢᱮᱴᱟᱣ ᱢᱮ';

  @override
  String get picturesDeleted => 'ᱢᱟᱨᱟᱝ ᱯᱷᱚᱴᱚ ᱢᱮᱴᱟᱣ ᱮᱱᱟ';

  @override
  String get nutrientsShown => 'ᱩᱫᱩᱜ ᱞᱟᱹᱜᱤᱫ ᱯᱩᱥᱴᱤ ᱠᱚ';

  @override
  String get nutrientsShownNote =>
      'ᱯᱨᱚᱴᱤᱱ, ᱠᱟᱨᱵ ᱟᱨ ᱤᱛᱤᱞ ᱪᱷᱟᱲᱟ᱾ ᱟᱹᱰᱤ ᱜᱟᱱ ᱡᱚᱢᱟᱜ ᱨᱮ ᱱᱚᱣᱟ ᱠᱚ ᱢᱩᱫ ᱨᱮ ᱛᱷᱚᱲᱟ ᱨᱮᱱᱟᱜ ᱰᱟᱴᱟ ᱵᱟᱹᱱᱩᱜᱼᱟ᱾';

  @override
  String get sugar => 'ᱪᱤᱱᱤ';

  @override
  String get satFat => 'ᱥᱮᱪᱩᱨᱮᱴᱮᱰ ᱤᱛᱤᱞ';

  @override
  String get sodium => 'ᱥᱚᱰᱤᱭᱟᱢ';

  @override
  String get filter => 'ᱯᱷᱤᱞᱴᱟᱨ';

  @override
  String get filterAll => 'ᱡᱚᱛᱚ';

  @override
  String get filterEdited => 'ᱵᱚᱫᱚᱞ ᱟᱠᱟᱱ';

  @override
  String get filterHidden => 'ᱩᱠᱩ ᱟᱠᱟᱱ';

  @override
  String filtersOn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ᱯᱷᱤᱞᱴᱟᱨ',
      one: '$count ᱯᱷᱤᱞᱴᱟᱨ',
    );
    return '$_temp0';
  }

  @override
  String get filterClear => 'ᱯᱷᱤᱞᱴᱟᱨ ᱚᱪᱚᱜ ᱢᱮ';

  @override
  String filterShow(int count, String shown) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$shown ᱡᱚᱢᱟᱜ ᱩᱫᱩᱜ ᱢᱮ',
      one: '$count ᱡᱚᱢᱟᱜ ᱩᱫᱩᱜ ᱢᱮ',
      zero: 'ᱡᱚᱢᱟᱜ ᱵᱟᱹᱱᱩᱜᱼᱟ',
    );
    return '$_temp0';
  }

  @override
  String get foodKind => 'ᱡᱚᱢᱟᱜ ᱨᱚᱠᱚᱢ';

  @override
  String get foodSource => 'ᱯᱷᱮᱰᱟᱛ';

  @override
  String get foodOrder => 'ᱛᱷᱟᱨ';

  @override
  String get orderName => 'ᱧᱩᱛᱩᱢ';

  @override
  String get orderKcal => 'ᱡᱚᱛᱚ ᱠᱷᱚᱱ ᱡᱟᱹᱥᱛᱤ ᱠᱮᱞᱚᱨᱤ';

  @override
  String get orderProtein => 'ᱡᱚᱛᱚ ᱠᱷᱚᱱ ᱡᱟᱹᱥᱛᱤ ᱯᱨᱚᱴᱤᱱ';

  @override
  String get kindFlatbread => 'ᱨᱩᱴᱤ ᱟᱨ ᱫᱚᱥᱟ';

  @override
  String get kindBread => 'ᱯᱟᱣᱨᱩᱴᱤ';

  @override
  String get kindGrain => 'ᱫᱟᱠᱟ ᱟᱨ ᱫᱟᱱᱟ';

  @override
  String get kindCurry => 'ᱫᱟᱞ ᱟᱨ ᱩᱛᱩ';

  @override
  String get kindMeat => 'ᱡᱮᱞ';

  @override
  String get kindFish => 'ᱦᱟᱹᱠᱩ';

  @override
  String get kindEgg => 'ᱵᱤᱞᱤ';

  @override
  String get kindDairy => 'ᱛᱚᱣᱟ ᱟᱨ ᱫᱟᱦᱮ';

  @override
  String get kindVegetable => 'ᱥᱟᱵᱽᱡᱤ';

  @override
  String get kindFruit => 'ᱡᱚ';

  @override
  String get kindNut => 'ᱵᱟᱫᱟᱢ ᱟᱨ ᱡᱟᱝ';

  @override
  String get kindSweet => 'ᱢᱤᱴᱷᱟᱹᱭ';

  @override
  String get kindSnack => 'ᱱᱟᱥᱛᱟ';

  @override
  String get kindFastFood => 'ᱯᱷᱟᱥᱴ ᱯᱷᱩᱰ';

  @override
  String get kindHotDrink => 'ᱪᱟ ᱟᱨ ᱠᱚᱯᱷᱤ';

  @override
  String get kindDrink => 'ᱨᱮᱭᱟᱲ ᱧᱩᱭᱟᱜ';

  @override
  String get kindFat => 'ᱥᱩᱱᱩᱢ ᱟᱨ ᱜᱷᱤ';

  @override
  String get kindOther => 'ᱮᱴᱟᱜ';

  @override
  String get noFoodsHere => 'ᱱᱚᱸᱰᱮ ᱪᱮᱫ ᱦᱚᱸ ᱵᱟᱹᱱᱩᱜᱼᱟ';

  @override
  String get noFoodsYours => 'ᱟᱢ ᱜᱮ ᱥᱮᱞᱮᱫ ᱟᱠᱟᱫ ᱡᱚᱢᱟᱜ ᱠᱚ ᱱᱚᱸᱰᱮ ᱛᱟᱦᱮᱱᱟ᱾';

  @override
  String get noFoodsEdited =>
      'ᱡᱟᱦᱟᱱ ᱡᱚᱢᱟᱜ ᱡᱷᱤᱡ ᱢᱮ, ᱟᱨ ᱚᱱᱟ ᱨᱮᱱᱟᱜ ᱮᱞ, ᱧᱩᱛᱩᱢ ᱥᱮ ᱯᱷᱚᱴᱚ ᱵᱚᱫᱚᱞ ᱞᱟᱹᱜᱤᱫ “ᱡᱚᱢᱟᱜ ᱵᱚᱫᱚᱞ ᱢᱮ” ᱚᱛᱟᱭ ᱢᱮ᱾';

  @override
  String get noFoodsFavourites =>
      'ᱡᱚᱢᱟᱜ ᱨᱮᱱᱟᱜ ᱤᱯᱤᱞ ᱚᱛᱟᱭ ᱢᱮ, ᱚᱱᱟ ᱛᱟᱭᱚᱢ ᱚᱱᱟ ᱱᱚᱸᱰᱮ ᱧᱟᱢᱚᱜᱼᱟ᱾';

  @override
  String get noFoodsHidden =>
      'ᱟᱢ ᱩᱠᱩ ᱟᱠᱟᱫ ᱡᱚᱢᱟᱜ ᱠᱚ ᱡᱚᱛᱚ ᱛᱟᱹᱞᱠᱟᱹ ᱟᱨ ᱯᱟᱱᱛᱮ ᱠᱷᱚᱱ ᱚᱪᱚᱜᱚᱜᱼᱟ, ᱟᱨ ᱱᱚᱸᱰᱮ ᱛᱟᱦᱮᱱᱟ᱾';

  @override
  String get noFoodsFilter =>
      'ᱡᱟᱦᱟᱱ ᱡᱚᱢᱟᱜ ᱦᱚᱸ ᱵᱟᱝ ᱢᱤᱞᱟᱹᱣᱚᱜ ᱠᱟᱱᱟ᱾ ᱠᱚᱢ ᱯᱷᱤᱞᱴᱟᱨ ᱥᱮ ᱮᱴᱟᱜ ᱟᱹᱲᱟᱹ ᱛᱮ ᱵᱤᱰᱟᱹᱣ ᱢᱮ᱾';

  @override
  String get noData => 'ᱰᱟᱴᱟ ᱵᱟᱹᱱᱩᱜᱼᱟ';

  @override
  String get hideFood => 'ᱩᱠᱩᱭ ᱢᱮ';

  @override
  String get unhideFood => 'ᱟᱨᱦᱚᱸ ᱩᱫᱩᱜ ᱢᱮ';

  @override
  String get foodHidden => 'ᱩᱠᱩ ᱮᱱᱟ᱾ ᱚᱞ ᱟᱠᱟᱱ ᱡᱚᱢ ᱧᱩ ᱠᱚ ᱛᱟᱦᱮᱱᱟ᱾';

  @override
  String get foodShown => 'ᱡᱚᱢᱟᱜ ᱨᱩᱣᱟᱹᱲ ᱮᱱᱟ';

  @override
  String get addToMeal => 'ᱡᱚᱢ ᱧᱩ ᱨᱮ ᱥᱮᱞᱮᱫ ᱢᱮ';

  @override
  String get backToOriginal => 'ᱢᱩᱞ ᱨᱩᱯ ᱨᱩᱣᱟᱹᱲ ᱟᱹᱜᱩᱭ ᱢᱮ';

  @override
  String get originalBack => 'ᱢᱩᱞ ᱨᱩᱯ ᱨᱩᱣᱟᱹᱲ ᱮᱱᱟ';

  @override
  String get similarFood => 'ᱱᱚᱣᱟ ᱞᱮᱠᱟᱱ ᱮᱴᱟᱜ ᱡᱚᱢᱟᱜ';

  @override
  String updateOldMeals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ᱢᱟᱨᱮ ᱡᱚᱢ ᱧᱩ ᱨᱮ ᱮᱴᱟᱜ ᱮᱞ ᱢᱮᱱᱟᱜᱼᱟ᱾',
      one: '$count ᱢᱟᱨᱮ ᱡᱚᱢ ᱧᱩ ᱨᱮ ᱮᱴᱟᱜ ᱮᱞ ᱢᱮᱱᱟᱜᱼᱟ᱾',
    );
    return '$_temp0';
  }

  @override
  String get updateOldMealsYes => 'ᱟᱯᱰᱮᱴ ᱢᱮ';

  @override
  String oldMealsUpdated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ᱡᱚᱢ ᱧᱩ ᱟᱯᱰᱮᱴ ᱮᱱᱟ',
      one: '$count ᱡᱚᱢ ᱧᱩ ᱟᱯᱰᱮᱴ ᱮᱱᱟ',
    );
    return '$_temp0';
  }

  @override
  String get picture => 'ᱯᱷᱚᱴᱚ';

  @override
  String get pictureTake => 'ᱯᱷᱚᱴᱚ ᱛᱩᱞ ᱢᱮ';

  @override
  String get pictureChoose => 'ᱮᱯ ᱠᱷᱚᱱ ᱵᱟᱪᱷᱟᱣ ᱢᱮ';

  @override
  String get pictureNone => 'ᱵᱮᱜᱚᱨ ᱯᱷᱚᱴᱚ';

  @override
  String get pictureUsual => 'ᱥᱟᱫᱷᱟᱨᱚᱬ ᱯᱷᱚᱴᱚ';

  @override
  String get pictureYours => 'ᱟᱢᱟᱜ ᱯᱷᱚᱴᱚ';

  @override
  String get searchPictures => 'ᱯᱷᱚᱴᱚ ᱯᱟᱱᱛᱮᱭ ᱢᱮ';

  @override
  String get searchPackaged => 'ᱚᱱᱞᱟᱭᱤᱱ ᱨᱮ ᱯᱮᱠᱮᱴ ᱡᱚᱢᱟᱜ ᱯᱟᱱᱛᱮᱭ ᱢᱮ';

  @override
  String get searchPackagedNote =>
      'ᱥᱩᱢᱩᱝ ᱱᱚᱣᱟ ᱟᱹᱲᱟᱹ Open Food Facts ᱴᱷᱮᱱ ᱠᱩᱞᱚᱜᱼᱟ';

  @override
  String packagedNone(String query) {
    return 'Open Food Facts ᱨᱮ “$query” ᱞᱟᱹᱜᱤᱫ ᱯᱩᱨᱟᱹ ᱰᱟᱴᱟ ᱥᱟᱶ ᱡᱟᱦᱟᱱ ᱡᱤᱱᱤᱥ ᱵᱟᱹᱱᱩᱜᱼᱟ᱾';
  }

  @override
  String get packagedBusy =>
      'Open Food Facts ᱨᱮ ᱱᱤᱛᱚᱜ ᱟᱹᱰᱤ ᱰᱷᱮᱨ ᱯᱟᱱᱛᱮᱜ ᱠᱟᱱᱟ᱾ ᱢᱤᱫ ᱢᱤᱱᱤᱴ ᱛᱟᱭᱚᱢ ᱟᱨᱦᱚᱸ ᱵᱤᱰᱟᱹᱣ ᱢᱮ᱾';

  @override
  String get ukBody =>
      'ᱟᱹᱰᱤ ᱜᱟᱱ ᱡᱚᱢᱟᱜ ᱫᱚ McCance and Widdowson’s Composition of Foods ᱠᱷᱚᱱ ᱧᱟᱢ ᱟᱠᱟᱱᱟ, ᱚᱱᱟ ᱫᱚ ᱵᱨᱤᱴᱮᱱ ᱥᱚᱨᱠᱟᱨ ᱪᱷᱟᱯᱟ ᱟᱠᱟᱫᱟᱭ᱾ ᱚᱱᱟ ᱨᱮ Open Government Licence v3.0 ᱞᱟᱛᱟᱨ ᱨᱮ ᱞᱟᱭᱥᱮᱱᱥ ᱮᱢ ᱟᱠᱟᱱ ᱯᱟᱵᱞᱤᱠ ᱥᱮᱠᱴᱚᱨ ᱨᱮᱱᱟᱜ ᱛᱚᱛᱷᱚ ᱢᱮᱱᱟᱜᱼᱟ᱾ ᱵᱨᱤᱴᱮᱱ ᱱᱚᱣᱟ ᱮᱯ ᱨᱮᱱᱟᱜ ᱥᱚᱢᱚᱨᱛᱷᱚᱱ ᱵᱟᱭ ᱮᱢᱟ᱾ ᱚᱱᱟ ᱨᱮᱱᱟᱜ ᱠᱟᱨᱵ ᱨᱮ ᱯᱷᱟᱭᱵᱟᱨ ᱵᱟᱝ ᱞᱮᱠᱷᱟ ᱟᱠᱟᱱᱟ, USDA ᱨᱮᱱᱟᱜ ᱠᱟᱨᱵ ᱨᱮ ᱞᱮᱠᱷᱟ ᱟᱠᱟᱱᱟ᱾';

  @override
  String howToDo(String name) {
    return '$name ᱪᱮᱫ ᱞᱮᱠᱟ ᱠᱚᱨᱟᱣᱟ';
  }

  @override
  String figureOf(String name, String muscles) {
    return '$name ᱨᱮᱭᱟᱜ ᱪᱤᱛᱟᱹᱨ᱾ $muscles᱾';
  }

  @override
  String get worksMost => 'ᱡᱚᱛᱚ ᱠᱷᱚᱱ ᱡᱟᱹᱥᱛᱤ ᱠᱟᱹᱢᱤ';

  @override
  String get helps => 'ᱜᱚᱲᱚ';

  @override
  String get youNeed => 'ᱪᱮᱫ ᱞᱟᱹᱠᱛᱤ';

  @override
  String get gearDumbbell => 'ᱰᱟᱢᱵᱮᱞ';

  @override
  String get gearBarbell => 'ᱵᱟᱨᱵᱮᱞ';

  @override
  String get gearMachine => 'ᱢᱮᱥᱤᱱ ᱥᱮ ᱠᱮᱵᱚᱞ';

  @override
  String get stopFigure => 'ᱞᱟᱲᱟᱣ ᱵᱚᱸᱫᱚᱭ ᱢᱮ';

  @override
  String get playFigure => 'ᱞᱟᱲᱟᱣ ᱩᱫᱩᱜ ᱢᱮ';

  @override
  String get figureStart => 'ᱮᱦᱚᱵ';

  @override
  String get figureEnd => 'ᱢᱩᱪᱟᱹᱫ';

  @override
  String get tipsUnchecked =>
      'ᱪᱤᱛᱟᱹᱨ ᱟᱨ ᱥᱩᱡᱷᱟᱹᱣ ᱫᱚ CaloLens ᱵᱮᱱᱟᱣ ᱟᱠᱟᱫᱼᱟ᱾ ᱱᱤᱛ ᱦᱟᱹᱵᱤᱡ ᱡᱟᱦᱟᱸᱭ ᱴᱨᱮᱱᱟᱨ ᱦᱚᱸ ᱵᱟᱭ ᱧᱮᱞ ᱵᱤᱲᱟᱹᱣ ᱟᱠᱟᱫᱼᱟ᱾';

  @override
  String get tipsInEnglish =>
      'ᱱᱤᱛ ᱦᱟᱹᱵᱤᱡ ᱥᱩᱡᱷᱟᱹᱣ ᱫᱚ ᱥᱩᱢᱩᱝ ᱤᱝᱨᱟᱡᱤ ᱟᱨ ᱦᱤᱱᱫᱤ ᱛᱮ ᱢᱮᱱᱟᱜᱼᱟ᱾';

  @override
  String get logScan => 'ᱥᱠᱮᱱ';

  @override
  String get scanTitle => 'ᱯᱮᱠᱮᱴ ᱥᱠᱮᱱ ᱢᱮ';

  @override
  String get scanPoint => 'ᱵᱟᱨᱠᱳᱰ ᱥᱮ ᱯᱩᱥᱴᱤ ᱛᱟᱹᱞᱠᱟᱹ';

  @override
  String get scanPointTable => 'ᱠᱮᱢᱨᱟ ᱯᱩᱥᱴᱤ ᱛᱟᱹᱞᱠᱟᱹ ᱥᱮᱡ ᱫᱚᱦᱚᱭ ᱢᱮ';

  @override
  String get scanReading => 'ᱛᱟᱹᱞᱠᱟᱹ ᱯᱟᱲᱦᱟᱣᱚᱜ ᱠᱟᱱᱟ, ᱯᱷᱚᱱ ᱟᱞᱚᱢ ᱞᱟᱲᱟᱣᱟ';

  @override
  String get scanReadingPhoto => 'ᱯᱷᱚᱴᱚ ᱯᱟᱲᱦᱟᱣᱚᱜ ᱠᱟᱱᱟ';

  @override
  String get scanReadTable => 'ᱚᱱᱟ ᱵᱚᱫᱚᱞ ᱛᱟᱹᱞᱠᱟᱹ ᱯᱟᱲᱦᱟᱣ ᱢᱮ';

  @override
  String get scanNowTable => 'ᱱᱤᱛᱚᱜ ᱯᱩᱥᱴᱤ ᱛᱟᱹᱞᱠᱟᱹ';

  @override
  String get scanNotFound =>
      'Open Food Facts ᱨᱮ ᱱᱚᱣᱟ ᱵᱟᱨᱠᱳᱰ ᱱᱤᱛ ᱦᱟᱹᱵᱤᱡ ᱵᱟᱹᱱᱩᱜᱼᱟ᱾ ᱠᱮᱢᱨᱟ ᱯᱩᱥᱴᱤ ᱛᱟᱹᱞᱠᱟᱹ ᱥᱮᱡ ᱫᱚᱦᱚᱭ ᱢᱮ᱾ ᱚᱱᱟ ᱛᱟᱭᱚᱢ ᱟᱢ ᱱᱚᱣᱟ ᱡᱚᱢᱟᱜ ᱟᱨᱦᱚᱸ ᱵᱮᱵᱷᱟᱨ ᱫᱟᱲᱮᱭᱟᱜᱼᱟᱢ᱾';

  @override
  String get scanNoValues =>
      'Open Food Facts ᱨᱮ ᱱᱚᱣᱟ ᱡᱤᱱᱤᱥ ᱢᱮᱱᱟᱜᱼᱟ, ᱢᱮᱱᱠᱷᱟᱱ ᱚᱱᱟ ᱨᱮᱱᱟᱜ ᱯᱩᱥᱴᱤ ᱮᱞ ᱠᱚ ᱵᱟᱹᱱᱩᱜᱼᱟ ᱥᱮ ᱵᱷᱩᱞ ᱜᱮᱭᱟ᱾ ᱠᱮᱢᱨᱟ ᱯᱮᱠᱮᱴ ᱨᱮᱱᱟᱜ ᱯᱩᱥᱴᱤ ᱛᱟᱹᱞᱠᱟᱹ ᱥᱮᱡ ᱫᱚᱦᱚᱭ ᱢᱮ᱾';

  @override
  String get scanTableOffline =>
      'ᱥᱮ ᱠᱮᱢᱨᱟ ᱯᱩᱥᱴᱤ ᱛᱟᱹᱞᱠᱟᱹ ᱥᱮᱡ ᱫᱚᱦᱚᱭ ᱢᱮ᱾ ᱱᱚᱣᱟ ᱫᱚ ᱵᱮᱜᱚᱨ ᱤᱱᱴᱟᱨᱱᱮᱴ ᱛᱮ ᱦᱚᱸ ᱠᱟᱹᱢᱤᱭᱟ᱾';

  @override
  String get scanType => 'ᱮᱞ ᱠᱚ ᱴᱟᱭᱤᱯ ᱢᱮ';

  @override
  String get scanUnclear => 'ᱛᱟᱹᱞᱠᱟᱹ ᱯᱟᱲᱦᱟᱣ ᱢᱩᱥᱠᱤᱞ ᱜᱮᱭᱟ';

  @override
  String get scanUnclearTip =>
      'ᱯᱷᱚᱱ ᱥᱩᱨ ᱨᱮ ᱟᱨ ᱥᱚᱡᱷᱮ ᱥᱟᱵ ᱢᱮ, ᱡᱷᱚᱞᱠᱟᱣ ᱠᱷᱚᱱ ᱵᱟᱧᱪᱟᱣ ᱠᱟᱛᱮ᱾';

  @override
  String scanMissing(String names) {
    return 'ᱵᱟᱝ ᱧᱟᱢ ᱞᱮᱱᱟ: $names᱾';
  }

  @override
  String get scanNoTable => 'ᱯᱩᱥᱴᱤ ᱛᱟᱹᱞᱠᱟᱹ ᱵᱟᱝ ᱧᱟᱢ ᱞᱮᱱᱟ';

  @override
  String get scanNoTableTip =>
      'ᱯᱷᱚᱴᱚ ᱨᱮ ᱜᱚᱴᱟ ᱛᱟᱹᱞᱠᱟᱹ ᱛᱟᱦᱮᱱ ᱞᱟᱹᱠᱛᱤ, ᱤᱝᱨᱟᱡᱤ ᱛᱮ ᱟᱨ ᱯᱷᱟᱨᱪᱟ᱾';

  @override
  String scanReadWith(String provider) {
    return '$provider ᱛᱮ ᱯᱟᱲᱦᱟᱣ ᱦᱚᱪᱚᱭ ᱢᱮ';
  }

  @override
  String scanAsking(String provider) {
    return '$provider ᱛᱟᱹᱞᱠᱟᱹ ᱯᱟᱲᱦᱟᱣ ᱮᱫᱟᱭ';
  }

  @override
  String get scanTableRead => 'ᱛᱟᱹᱞᱠᱟᱹ ᱯᱟᱲᱦᱟᱣ ᱮᱱᱟ';

  @override
  String get scanNumber => 'ᱥᱮ ᱵᱟᱨᱠᱳᱰ ᱴᱟᱭᱤᱯ ᱢᱮ';

  @override
  String get scanAgain => 'ᱟᱨᱦᱚᱸ ᱥᱠᱮᱱ ᱢᱮ';

  @override
  String get scanTableOpen => 'ᱮᱞ ᱠᱚ ᱧᱮᱞ ᱵᱤᱰᱟᱹᱣ ᱞᱟᱹᱜᱤᱫ ᱚᱛᱟᱭ ᱢᱮ᱾';

  @override
  String get scanPrivacy =>
      'ᱛᱟᱹᱞᱠᱟᱹ ᱠᱚ ᱱᱚᱣᱟ ᱯᱷᱚᱱ ᱨᱮᱜᱮ ᱯᱟᱲᱦᱟᱣᱚᱜᱼᱟ᱾ ᱥᱩᱢᱩᱝ ᱵᱟᱨᱠᱳᱰ ᱮᱞ Open Food Facts ᱴᱷᱮᱱ ᱠᱩᱞᱚᱜᱼᱟ᱾ ᱚᱸᱰᱮ ᱨᱮᱱᱟᱜ ᱰᱟᱴᱟ ᱵᱷᱚᱞᱮᱱᱴᱤᱭᱟᱨ ᱠᱚ ᱮᱢᱟ, ᱚᱱᱟᱛᱮ ᱞᱮᱵᱮᱞ ᱥᱟᱶ ᱧᱮᱞ ᱵᱤᱰᱟᱹᱣ ᱢᱮ᱾';

  @override
  String get scanRowNote => 'ᱯᱩᱥᱴᱤ ᱛᱟᱹᱞᱠᱟᱹ ᱠᱷᱚᱱ ᱱᱚᱣᱟ ᱯᱷᱚᱨᱢ ᱯᱮᱨᱮᱡᱟᱭ';

  @override
  String get labelPhoto => 'ᱯᱩᱥᱴᱤ ᱛᱟᱹᱞᱠᱟᱹ';

  @override
  String get labelPhotoOpen => 'ᱯᱩᱥᱴᱤ ᱛᱟᱹᱞᱠᱟᱹ ᱨᱮᱱᱟᱜ ᱯᱷᱚᱴᱚ, ᱡᱷᱤᱡ ᱢᱮ';

  @override
  String get labelCompare => 'ᱮᱞ ᱠᱚ ᱯᱷᱚᱴᱚ ᱥᱟᱶ ᱛᱩᱞᱟᱹ ᱢᱮ᱾';

  @override
  String labelDoubts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ᱯᱷᱚᱴᱚ ᱥᱟᱶ ᱛᱩᱞᱟᱹ ᱢᱮ᱾ $count ᱮᱞ ᱧᱮᱞ ᱵᱤᱰᱟᱹᱣ ᱞᱟᱹᱠᱛᱤ᱾',
      one: 'ᱯᱷᱚᱴᱚ ᱥᱟᱶ ᱛᱩᱞᱟᱹ ᱢᱮ᱾ 1 ᱮᱞ ᱧᱮᱞ ᱵᱤᱰᱟᱹᱣ ᱞᱟᱹᱠᱛᱤ᱾',
    );
    return '$_temp0';
  }

  @override
  String get labelCheck => 'ᱧᱮᱞ ᱵᱤᱰᱟᱹᱣ ᱢᱮ';

  @override
  String get labelNotRead => 'ᱵᱟᱝ ᱯᱟᱲᱦᱟᱣ ᱞᱮᱱᱟ᱾ ᱴᱟᱭᱤᱯ ᱢᱮ᱾';

  @override
  String get hundredMl => '100 ml';

  @override
  String get frontPhoto => 'ᱥᱟᱢᱟᱝ ᱨᱮᱱᱟᱜ ᱯᱷᱚᱴᱚ';

  @override
  String get frontNoName =>
      'ᱧᱩᱛᱩᱢ ᱵᱟᱝ ᱯᱟᱲᱦᱟᱣ ᱞᱮᱱᱟ᱾ ᱱᱚᱣᱟ ᱯᱷᱚᱴᱚ ᱫᱚ ᱱᱤᱛᱚᱜ ᱱᱚᱣᱟ ᱡᱚᱢᱟᱜ ᱨᱮᱱᱟᱜ ᱪᱤᱛᱟᱹᱨ ᱠᱟᱱᱟ᱾';

  @override
  String get units => 'ᱥᱚᱝ ᱨᱮᱱᱟᱜ ᱮᱠᱚᱠ';

  @override
  String get unitsMetric => 'ᱢᱮᱴᱨᱤᱠ';

  @override
  String get unitsUs => 'ᱟᱢᱮᱨᱤᱠᱟᱱ';

  @override
  String get lockBackup => 'ᱯᱟᱥᱣᱟᱨᱰ ᱛᱮ ᱠᱩᱞᱩᱯ ᱢᱮ';

  @override
  String get lockBackupOn => 'ᱯᱟᱥᱣᱟᱨᱰ ᱵᱟᱰᱟᱭ ᱦᱚᱲ ᱮᱥᱠᱟᱨ ᱯᱷᱟᱭᱤᱞ ᱡᱷᱤᱡᱽ ᱫᱟᱲᱮᱭᱟᱜᱼᱟᱭ᱾';

  @override
  String get lockBackupOff =>
      'ᱡᱟᱦᱟᱸᱭ ᱴᱷᱮᱱ ᱯᱷᱟᱭᱤᱞ ᱢᱮᱱᱟᱜᱼᱟ, ᱩᱱᱤ ᱱᱚᱣᱟ ᱯᱟᱲᱦᱟᱣ ᱫᱟᱲᱮᱭᱟᱜᱼᱟᱭ᱾';

  @override
  String get backupPhotos => 'ᱡᱚᱢ ᱧᱩ ᱯᱷᱚᱴᱚ ᱥᱮᱞᱮᱫ ᱢᱮ';

  @override
  String backupPhotosNote(int count, String size) {
    return '$count ᱯᱷᱚᱴᱚ, ᱢᱚᱴᱟᱢᱩᱴᱤ $size';
  }

  @override
  String get backupNoPhotos => 'ᱱᱤᱛ ᱦᱟᱹᱵᱤᱡ ᱡᱚᱢ ᱧᱩ ᱯᱷᱚᱴᱚ ᱵᱟᱝ ᱫᱚᱦᱚ ᱟᱠᱟᱱᱟ';

  @override
  String get backupSaving => 'ᱥᱟᱸᱪᱟᱣᱚᱜ ᱠᱟᱱᱟ';

  @override
  String backupSavedOpen(String file) {
    return '$file\nᱱᱚᱣᱟ ᱨᱩᱠᱷᱤᱭᱟᱹ ᱡᱟᱭᱜᱟ ᱨᱮ ᱫᱚᱦᱚᱭ ᱢᱮ᱾ ᱡᱟᱦᱟᱸᱭ ᱴᱷᱮᱱ ᱢᱮᱱᱟᱜᱼᱟ, ᱩᱱᱤ ᱯᱟᱲᱦᱟᱣ ᱫᱟᱲᱮᱭᱟᱜᱼᱟᱭ᱾';
  }

  @override
  String photosRestored(int count) {
    return '$count ᱯᱷᱚᱴᱚ ᱟᱡᱟᱜ ᱡᱚᱢ ᱧᱩ ᱴᱷᱮᱱ ᱨᱩᱣᱟᱹᱲ ᱦᱮᱡ ᱮᱱᱟ᱾';
  }

  @override
  String get startSkip => 'ᱵᱟᱹᱜᱤ ᱢᱮ';

  @override
  String get startNext => 'ᱞᱟᱦᱟ';

  @override
  String get startNotNow => 'ᱱᱤᱛᱚᱜ ᱫᱚ ᱵᱟᱝ';

  @override
  String get startLater => 'ᱛᱟᱭᱚᱢ';

  @override
  String startPageOf(int n, int all) {
    return '$all ᱥᱟᱦᱴᱟ ᱠᱷᱚᱱ $n';
  }

  @override
  String get startSkipped =>
      'ᱟᱢᱟᱜ ᱛᱮᱞᱟ ᱠᱚ ᱫᱚᱦᱚ ᱟᱠᱟᱱᱟ᱾ ᱥᱮᱴᱤᱝ ᱠᱷᱚᱱ ᱡᱟᱸᱦᱟᱸ ᱚᱠᱛᱚ ᱨᱮᱦᱚᱸ ᱞᱟᱦᱟ ᱫᱟᱲᱮᱭᱟᱜᱼᱟᱢ᱾';

  @override
  String get typeNumber => 'ᱚᱞ ᱞᱟᱹᱜᱤᱫ ᱚᱛᱟᱭ ᱢᱮ';

  @override
  String get startHello => 'ᱡᱚᱦᱟᱨ᱾';

  @override
  String get startHelloNote =>
      'ᱟᱞᱮ ᱫᱚ ᱯᱮ ᱴᱩᱰᱟᱹᱜ ᱠᱟᱱᱟ ᱞᱮ, ᱟᱞᱮ ᱴᱷᱮᱱ ᱛᱤᱱᱟᱹᱜ ᱜᱟᱱ ᱠᱩᱠᱞᱤ ᱢᱮᱱᱟᱜᱼᱟ᱾ ᱡᱚᱛᱚ ᱛᱮᱞᱟ ᱛᱟᱭᱚᱢ ᱛᱮ ᱵᱚᱫᱚᱞ ᱜᱟᱱᱚᱜᱼᱟ᱾';

  @override
  String get startHaveBackup => 'ᱤᱧ ᱴᱷᱮᱱ ᱵᱮᱠᱟᱯ ᱢᱮᱱᱟᱜᱼᱟ';

  @override
  String get startPlate => 'ᱟᱢᱟᱜ ᱛᱷᱟᱹᱨᱤ ᱨᱮ ᱪᱮᱫ ᱢᱮᱱᱟᱜᱼᱟ?';

  @override
  String get startPlateNote =>
      'ᱛᱤᱱᱟᱹᱜ ᱜᱟᱱ ᱡᱚᱢᱟᱜ ᱚᱛᱟᱭ ᱢᱮ᱾ ᱪᱟ ᱦᱚᱸ ᱞᱮᱠᱷᱟᱜᱼᱟ᱾ ᱤᱠᱟᱹ ᱠᱟᱹᱧ ᱢᱮ᱾';

  @override
  String startPlateAdd(String food, String kcal) {
    return 'ᱛᱷᱟᱹᱨᱤ ᱨᱮ ᱫᱚᱦᱚᱭ ᱢᱮ: $food, $kcal kcal';
  }

  @override
  String get startPlateOff => 'ᱢᱩᱪᱟᱹᱫ ᱟᱜ ᱚᱪᱚᱜ ᱢᱮ';

  @override
  String get startAte => 'ᱥᱟᱹᱨᱤ ᱜᱮ ᱱᱚᱣᱟ ᱤᱧ ᱡᱚᱢ ᱠᱮᱫᱟ';

  @override
  String get startPlaying => 'ᱮᱱᱮᱡ ᱜᱮ ᱛᱟᱦᱮᱸ ᱠᱟᱱᱟ';

  @override
  String get startAteSaved => 'ᱱᱚᱣᱟ ᱫᱚ ᱟᱢᱟᱜ ᱰᱟᱭᱨᱤ ᱨᱮ ᱢᱮᱱᱟᱜᱼᱟ᱾';

  @override
  String get startKitchen => 'ᱚᱠᱟ ᱡᱚᱢᱟᱜ ᱚᱲᱟᱜ ᱨᱮᱱᱟᱜ ᱞᱮᱠᱟ ᱵᱩᱡᱷᱟᱹᱣᱚᱜᱼᱟ?';

  @override
  String get startKitchenNote =>
      'ᱱᱚᱣᱟ ᱫᱚ ᱟᱢᱟᱜ ᱡᱚᱢᱟᱜ ᱪᱤᱱᱷᱟᱹᱣ ᱨᱮ ᱜᱚᱲᱚ ᱮᱢᱟ᱾ ᱮᱴᱟᱜ ᱡᱚᱛᱚ ᱦᱚᱸ ᱡᱚᱢ ᱢᱮ᱾';

  @override
  String get startBothKitchens => 'ᱵᱟᱱᱟᱨ';

  @override
  String get startAge => 'ᱟᱢᱟᱜ ᱩᱢᱮᱨ ᱛᱤᱱᱟᱹᱜ ᱠᱟᱱᱟ?';

  @override
  String get startAgeNote => 'ᱠᱮᱠ ᱫᱚ ᱥᱟᱡᱟᱣ ᱞᱟᱹᱜᱤᱫ ᱜᱮ᱾';

  @override
  String get startYoung =>
      'ᱠᱮᱞᱚᱨᱤ ᱦᱤᱥᱟᱹᱵ ᱫᱚ ᱦᱟᱨᱟ ᱟᱠᱟᱱ ᱦᱚᱲ ᱞᱟᱹᱜᱤᱫ ᱮᱥᱠᱟᱨ, ᱚᱱᱟᱛᱮ ᱚᱱᱟ ᱠᱩᱠᱞᱤ ᱠᱚ ᱞᱮ ᱵᱟᱹᱜᱤ ᱮᱫᱟ᱾ ᱮᱴᱟᱜ ᱡᱚᱛᱚ ᱟᱢ ᱞᱟᱹᱜᱤᱫ ᱦᱚᱸ ᱢᱮᱱᱟᱜᱼᱟ᱾';

  @override
  String get startHeight => 'ᱟᱢᱟᱜ ᱩᱥᱩᱞ ᱛᱤᱱᱟᱹᱜ ᱠᱟᱱᱟ?';

  @override
  String get startHeightNote => 'ᱡᱚᱛᱚ ᱴᱤᱯᱤᱡ ᱨᱮ ᱟᱨᱦᱚᱸ ᱩᱥᱩᱞ᱾';

  @override
  String get startWeight => 'ᱟᱢᱟᱜ ᱚᱡᱚᱱ ᱛᱤᱱᱟᱹᱜ ᱠᱟᱱᱟ?';

  @override
  String get startWeightNote => 'ᱮᱦᱚᱵ ᱞᱟᱹᱜᱤᱫ ᱢᱤᱫ ᱮᱞ, ᱚᱱᱟ ᱜᱮ᱾';

  @override
  String get startFat => 'ᱟᱨ ᱦᱚᱲᱢᱚ ᱨᱮᱱᱟᱜ ᱤᱛᱤᱞ?';

  @override
  String get startFatNote =>
      'ᱟᱱᱫᱟᱡ ᱮᱞ ᱛᱮ ᱦᱚᱸ ᱦᱩᱭᱩᱜᱼᱟ᱾ ᱱᱚᱣᱟ ᱫᱚ ᱴᱷᱤᱠ ᱯᱨᱚᱴᱤᱱ ᱴᱷᱟᱹᱣᱠᱟᱹ ᱨᱮ ᱜᱚᱲᱚ ᱮᱢᱟ᱾';

  @override
  String get startFatEstimate => 'ᱤᱧ ᱞᱟᱹᱜᱤᱫ ᱟᱱᱫᱟᱡ ᱢᱮ';

  @override
  String get startFatChoose => 'ᱵᱟᱪᱷᱟᱣ ᱥᱮ ᱡᱚᱠᱷᱟ ᱢᱮ';

  @override
  String get startMove => 'ᱟᱢ ᱛᱤᱱᱟᱹᱜ ᱮᱢ ᱛᱟᱲᱟᱢᱟ?';

  @override
  String get startTraining => 'ᱟᱢ ᱣᱮᱴ ᱴᱨᱮᱱᱤᱝ ᱮᱢ ᱠᱚᱨᱟᱣ ᱮᱫᱟ ᱥᱮ ᱵᱟᱝ?';

  @override
  String get startTrainingNote => 'ᱟᱲᱟᱜ ᱛᱷᱮᱞᱟ ᱠᱚ ᱵᱟᱝ ᱞᱮᱠᱷᱟᱜᱼᱟ᱾ ᱱᱤᱛ ᱦᱟᱹᱵᱤᱡ᱾';

  @override
  String startTrainingDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'ᱦᱟᱯᱛᱟ ᱨᱮ $days ᱢᱟᱦᱟᱸ',
      zero: 'ᱱᱤᱛᱚᱜ ᱵᱟᱝ',
    );
    return '$_temp0';
  }

  @override
  String get startPlan => 'ᱣᱟᱨᱠᱟᱣᱩᱴ ᱯᱞᱟᱱ ᱞᱟᱹᱠᱛᱤ ᱠᱟᱱᱟ ᱥᱮ ᱵᱟᱝ?';

  @override
  String get startPlanNote => 'ᱚᱠᱟ ᱢᱟᱦᱟᱸ ᱪᱮᱫ ᱠᱚᱨᱟᱣ ᱦᱩᱭᱩᱜᱼᱟ, ᱱᱚᱣᱟ ᱞᱟᱹᱭᱟ᱾';

  @override
  String get startPlanFits => 'ᱟᱢᱟᱜ ᱢᱟᱦᱟᱸ ᱥᱟᱞᱟᱜ ᱢᱤᱞᱟᱹᱣᱚᱜᱼᱟ';

  @override
  String get startPlanTake => 'ᱱᱚᱣᱟ ᱯᱞᱟᱱ ᱵᱮᱵᱷᱟᱨ ᱢᱮ';

  @override
  String get startNoPlan => 'ᱯᱞᱟᱱ ᱵᱟᱝ';

  @override
  String get startAim => 'ᱟᱢ ᱪᱮᱫ ᱮᱢ ᱠᱷᱚᱡᱚᱜ ᱠᱟᱱᱟ?';

  @override
  String get startOwnNumber => 'ᱤᱧ ᱴᱷᱮᱱ ᱟᱹᱯᱱᱟᱹᱨ ᱮᱞ ᱢᱮᱱᱟᱜᱼᱟ';

  @override
  String get startCalculate => 'ᱤᱧ ᱞᱟᱹᱜᱤᱫ ᱦᱤᱥᱟᱹᱵ ᱢᱮ';

  @override
  String get startOwnNote =>
      'ᱥᱟᱫᱷᱟᱨᱚᱱ ᱢᱟᱦᱟᱸ ᱨᱮ ᱟᱢ ᱛᱤᱱᱟᱹᱜ ᱠᱮᱞᱚᱨᱤ ᱡᱚᱢ ᱮᱢ ᱠᱷᱚᱡᱚᱜ ᱠᱟᱱᱟ᱾';

  @override
  String get startGoal => 'ᱢᱤᱫ ᱮᱞ ᱨᱮ ᱟᱢᱟᱜ ᱢᱟᱦᱟᱸ';

  @override
  String get startApp => 'ᱟᱢᱟᱜ ᱞᱮᱠᱟ ᱛᱮᱭᱟᱨ ᱢᱮ';

  @override
  String get startAppNote => 'ᱯᱮ ᱥᱩᱣᱤᱪ, ᱢᱤᱢᱤᱫ ᱨᱮ ᱢᱤᱫ ᱴᱩᱰᱟᱹᱜ᱾';

  @override
  String get startLock => 'ᱵᱮᱠᱟᱯ ᱯᱷᱟᱭᱤᱞ ᱠᱚ ᱠᱩᱞᱩᱯ ᱢᱮ';

  @override
  String get startAi => 'ᱞᱟᱹᱭ ᱢᱮ ᱥᱮ ᱯᱷᱚᱴᱚ ᱛᱩᱞ ᱢᱮ';

  @override
  String get startAiNote =>
      'ᱢᱤᱫ ᱟᱹᱭᱟᱹᱛ ᱥᱮ ᱯᱷᱚᱴᱚ ᱠᱷᱚᱱ ᱡᱚᱢᱟᱜ ᱚᱞᱚᱜᱼᱟ᱾ ᱱᱚᱣᱟ ᱞᱟᱹᱜᱤᱫ ᱢᱤᱫ AI ᱥᱮᱣᱟ ᱨᱮᱱᱟᱜ ᱪᱟᱹᱵᱤ ᱞᱟᱹᱠᱛᱤ ᱠᱟᱱᱟ᱾ ᱟᱢ ᱡᱟᱦᱟᱸ ᱮᱢ ᱵᱷᱮᱡᱟᱭᱟ, ᱚᱱᱟ ᱮᱥᱠᱟᱨ ᱮ ᱧᱟᱢᱟ᱾';

  @override
  String get startAiConnect => 'ᱡᱚᱲᱟᱣ ᱢᱮ';

  @override
  String startAiConnected(String name) {
    return '$name ᱡᱚᱲᱟᱣ ᱮᱱᱟ᱾';
  }

  @override
  String get startReady => 'ᱡᱚᱛᱚ ᱛᱮᱭᱟᱨ᱾';

  @override
  String get startReadyNote =>
      'ᱴᱩᱰᱟᱹᱜ ᱠᱚ ᱱᱤᱛ ᱛᱷᱚᱲᱟ ᱠᱚ ᱡᱟᱹᱯᱤᱫᱟ᱾ ᱟᱢ ᱮᱦᱚᱵ ᱫᱟᱲᱮᱭᱟᱜᱼᱟᱢ᱾';

  @override
  String get startNoGoal =>
      'ᱱᱤᱛ ᱦᱟᱹᱵᱤᱡ ᱪᱮᱫ ᱴᱟᱨᱜᱮᱴ ᱦᱚᱸ ᱵᱟᱹᱱᱩᱜᱼᱟ᱾ ᱱᱚᱣᱟ ᱥᱮᱴᱤᱝ ᱨᱮ ᱧᱟᱢᱚᱜᱼᱟ᱾';

  @override
  String get startAgain => 'ᱮᱦᱚᱵ ᱫᱚᱦᱲᱟ ᱪᱟᱞᱟᱣ ᱢᱮ';

  @override
  String get startAgainNote =>
      'ᱟᱢᱟᱜ ᱛᱮᱞᱟ ᱠᱚ ᱯᱮᱨᱮᱡ ᱛᱟᱦᱮᱱᱟ, ᱟᱢᱟᱜ ᱡᱚᱢᱟᱜ ᱦᱚᱸ ᱚᱱᱠᱟ ᱜᱮ ᱛᱟᱦᱮᱱᱟ᱾';

  @override
  String get logHoldTip =>
      'ᱴᱤᱯ: “ᱚᱞ ᱢᱮ” ᱚᱛᱟ ᱫᱚᱦᱚ ᱠᱟᱛᱮ ᱪᱮᱛᱟᱱ ᱥᱮᱫ ᱚᱨ ᱢᱮ, ᱞᱚᱜᱚᱱ ᱵᱟᱪᱷᱟᱣ ᱫᱟᱲᱮᱭᱟᱜᱼᱟᱢ᱾';

  @override
  String get notifications => 'ᱱᱚᱴᱤᱯᱷᱤᱠᱮᱥᱚᱱ';

  @override
  String get notificationsOff => 'ᱡᱚᱛᱚ ᱵᱚᱸᱫᱚ ᱢᱮᱱᱟᱜᱼᱟ';

  @override
  String get notificationsNote => 'ᱡᱚᱢ ᱧᱩ, ᱣᱟᱨᱠᱟᱣᱩᱴ, ᱚᱡᱚᱱ ᱟᱨ ᱵᱮᱠᱟᱯ';

  @override
  String get notificationsIntro =>
      'ᱨᱤᱢᱟᱭᱤᱱᱰᱟᱨ ᱱᱚᱣᱟ ᱯᱷᱚᱱ ᱨᱮᱜᱮ ᱛᱮᱭᱟᱨᱚᱜᱼᱟ᱾ ᱟᱢᱟᱜ ᱡᱚᱢᱟᱜ ᱥᱮ ᱟᱢᱟᱜ ᱚᱡᱚᱱ ᱛᱤᱥ ᱦᱚᱸ ᱵᱟᱝ ᱩᱫᱩᱜᱟ᱾';

  @override
  String get remindMeals => 'ᱱᱤᱛ ᱦᱟᱹᱵᱤᱡ ᱵᱟᱝ ᱚᱞ ᱟᱠᱟᱱ ᱡᱚᱢ ᱧᱩ';

  @override
  String get remindMealsNote => 'ᱚᱱᱟ ᱡᱚᱢ ᱧᱩ ᱠᱷᱟᱹᱞᱤ ᱛᱟᱦᱮᱱ ᱠᱷᱟᱱ ᱜᱮ';

  @override
  String remindAt(String time) {
    return '$time ᱨᱮ';
  }

  @override
  String remindUsual(String time) {
    return '$time ᱨᱮ, ᱟᱢᱟᱜ ᱥᱟᱫᱷᱟᱨᱚᱬ ᱚᱠᱛᱚ ᱛᱟᱭᱚᱢ';
  }

  @override
  String get remindNever => 'ᱱᱚᱣᱟ ᱡᱚᱢ ᱧᱩ ᱟᱢ ᱵᱟᱢ ᱚᱞᱟ';

  @override
  String get remindFollow => 'ᱤᱧᱟᱜ ᱥᱟᱫᱷᱟᱨᱚᱬ ᱚᱠᱛᱚ ᱵᱮᱵᱷᱟᱨ ᱢᱮ';

  @override
  String get remindWorkout => 'ᱣᱟᱨᱠᱟᱣᱩᱴ ᱢᱟᱦᱟᱸ';

  @override
  String get remindWorkoutNote => 'ᱟᱢᱟᱜ ᱯᱞᱟᱱ ᱨᱮᱱᱟᱜ ᱢᱟᱦᱟᱸ ᱨᱮ';

  @override
  String get remindNoPlan => 'ᱯᱞᱟᱱ ᱵᱮᱵᱷᱟᱨ ᱞᱮᱠᱷᱟᱱ ᱮᱦᱚᱵᱚᱜᱼᱟ';

  @override
  String get remindRest => 'ᱡᱤᱨᱟᱹᱣ ᱪᱟᱵᱟᱜ ᱡᱚᱠᱷᱮᱡ';

  @override
  String get remindRestNote =>
      'ᱵᱟᱨ ᱥᱮᱴ ᱛᱟᱞᱟ ᱨᱮ ᱢᱤᱫᱴᱟᱝ ᱥᱤᱜᱱᱟᱞ, ᱥᱠᱨᱤᱱ ᱵᱚᱸᱫᱚ ᱨᱮ ᱦᱚᱸ';

  @override
  String get remindRestOpen =>
      'ᱥᱩᱢᱩᱝ ᱮᱯ ᱡᱷᱤᱡ ᱛᱟᱦᱮᱱ ᱡᱚᱠᱷᱮᱡ᱾ ᱥᱠᱨᱤᱱ ᱵᱚᱸᱫᱚ ᱨᱮ ᱦᱚᱸ ᱥᱤᱜᱱᱟᱞ ᱧᱟᱢ ᱞᱟᱹᱜᱤᱫ, ᱴᱷᱤᱠ ᱚᱠᱛᱚ ᱨᱮ ᱠᱷᱚᱵᱚᱨ ᱮᱢ ᱨᱮᱱᱟᱜ ᱟᱹᱱᱩᱢᱚᱛᱤ ᱯᱷᱚᱱ ᱨᱮ ᱮᱢ ᱞᱟᱹᱠᱛᱤᱭᱟ᱾';

  @override
  String get remindAllow => 'ᱟᱹᱱᱩᱢᱚᱛᱤ ᱮᱢ ᱢᱮ';

  @override
  String get remindWeight => 'ᱦᱟᱯᱛᱟ ᱨᱮ ᱢᱤᱫ ᱫᱷᱟᱣ ᱚᱡᱚᱱ';

  @override
  String get remindWeightNote => '7 ᱢᱟᱦᱟᱸ ᱦᱟᱹᱵᱤᱡ ᱚᱡᱚᱱ ᱵᱟᱢ ᱡᱚᱠᱷᱟ ᱞᱮᱠᱷᱟᱱ ᱜᱮ';

  @override
  String get remindCheckIn => 'ᱵᱟᱨ ᱦᱟᱯᱛᱟ ᱨᱮ ᱢᱤᱫ ᱫᱷᱟᱣ ᱴᱟᱨᱜᱮᱴ ᱧᱮᱞ ᱵᱤᱰᱟᱹᱣ';

  @override
  String get remindCheckInNote => 'ᱟᱸᱴᱟᱣ ᱞᱮᱠᱟᱱ ᱡᱚᱢ ᱧᱩ ᱟᱨ ᱚᱡᱚᱱ ᱚᱞ ᱛᱟᱦᱮᱱ ᱠᱷᱟᱱ ᱜᱮ';

  @override
  String get remindBackup => 'ᱢᱤᱫ ᱪᱟᱸᱫᱚ ᱨᱮ ᱢᱤᱫ ᱫᱷᱟᱣ ᱵᱮᱠᱟᱯ';

  @override
  String get remindBackupNote => 'ᱢᱩᱪᱟᱹᱫ ᱵᱮᱠᱟᱯ ᱛᱟᱭᱚᱢ ᱱᱟᱶᱟ ᱡᱚᱢ ᱧᱩ ᱛᱟᱦᱮᱱ ᱠᱷᱟᱱ ᱜᱮ';

  @override
  String get remindBlocked =>
      'ᱟᱢᱟᱜ ᱯᱷᱚᱱ CaloLens ᱨᱮᱱᱟᱜ ᱱᱚᱴᱤᱯᱷᱤᱠᱮᱥᱚᱱ ᱵᱟᱭ ᱩᱫᱩᱜ ᱮᱫᱟ᱾ ᱯᱷᱚᱱ ᱥᱮᱴᱤᱝ ᱨᱮ ᱟᱹᱱᱩᱢᱚᱛᱤ ᱮᱢ ᱢᱮ᱾';

  @override
  String get remindTest => 'ᱢᱤᱫᱴᱟᱝ ᱠᱩᱞ ᱠᱟᱛᱮ ᱧᱮᱞ ᱢᱮ';

  @override
  String get remindTestTitle => 'ᱱᱚᱣᱟ ᱫᱚ ᱢᱤᱫᱴᱟᱝ ᱴᱮᱥᱴ ᱠᱟᱱᱟ';

  @override
  String get remindTestBody => 'ᱟᱢᱟᱜ ᱨᱤᱢᱟᱭᱤᱱᱰᱟᱨ ᱱᱚᱝᱠᱟ ᱧᱮᱞᱚᱜᱼᱟ᱾';

  @override
  String get remindMissing => 'ᱨᱤᱢᱟᱭᱤᱱᱰᱟᱨ ᱵᱟᱝ ᱦᱮᱡ ᱞᱮᱱᱟ?';

  @override
  String get remindMissingBody =>
      'ᱛᱤᱢᱤᱱ ᱜᱟᱱ ᱯᱷᱚᱱ ᱵᱮᱴᱨᱤ ᱵᱟᱧᱪᱟᱣ ᱞᱟᱹᱜᱤᱫ ᱨᱤᱢᱟᱭᱤᱱᱰᱟᱨ ᱮᱥᱮᱫᱟ᱾ ᱯᱷᱚᱱ ᱥᱮᱴᱤᱝ ᱡᱷᱤᱡ ᱢᱮ, CaloLens ᱵᱟᱪᱷᱟᱣ ᱢᱮ, ᱟᱨ ᱟᱡ ᱛᱮ ᱮᱦᱚᱵ ᱟᱨ ᱵᱮᱜᱚᱨ ᱵᱮᱴᱨᱤ ᱞᱤᱢᱤᱴ ᱛᱮ ᱪᱟᱞᱟᱜ ᱨᱮᱱᱟᱜ ᱟᱹᱱᱩᱢᱚᱛᱤ ᱮᱢ ᱢᱮ᱾ ᱨᱤᱢᱟᱭᱤᱱᱰᱟᱨ ᱢᱤᱫ ᱴᱟᱲᱟᱝ ᱦᱟᱹᱵᱤᱡ ᱛᱟᱭᱚᱢ ᱦᱚᱸ ᱦᱮᱡ ᱫᱟᱲᱮᱭᱟᱜᱼᱟ᱾';

  @override
  String get noticeMealBody => 'ᱪᱮᱫ ᱮᱢ ᱡᱚᱢ ᱠᱮᱫᱟ? ᱞᱟᱹᱭ ᱢᱮ, ᱥᱮ ᱯᱷᱚᱴᱚ ᱛᱩᱞ ᱢᱮ᱾';

  @override
  String get noticeWorkout => 'ᱛᱮᱦᱮᱧ ᱣᱟᱨᱠᱟᱣᱩᱴ ᱢᱟᱦᱟᱸ';

  @override
  String noticeWorkoutBody(String name) {
    return 'ᱛᱟᱭᱚᱢ ᱨᱮᱱᱟᱜ: $name';
  }

  @override
  String get noticeRest => 'ᱡᱤᱨᱟᱹᱣ ᱪᱟᱵᱟ ᱮᱱᱟ';

  @override
  String get noticeRestBody => 'ᱛᱟᱭᱚᱢ ᱥᱮᱴ ᱨᱮᱱᱟᱜ ᱚᱠᱛᱚ ᱦᱩᱭ ᱮᱱᱟ';

  @override
  String get noticeWeight => 'ᱚᱡᱚᱱ ᱡᱚᱠᱷᱟ ᱨᱮᱱᱟᱜ ᱚᱠᱛᱚ ᱦᱩᱭ ᱮᱱᱟ';

  @override
  String get noticeWeightBody =>
      'ᱦᱟᱯᱛᱟ ᱨᱮ ᱢᱤᱫ ᱫᱷᱟᱣ ᱜᱮ ᱟᱸᱴᱟᱣᱚᱜᱼᱟ᱾ ᱛᱤᱢᱤᱱ ᱜᱟᱱ ᱦᱟᱯᱛᱟ ᱨᱮᱱᱟᱜ ᱵᱚᱫᱚᱞ ᱜᱮ ᱢᱟᱨᱟᱝ ᱠᱟᱛᱷᱟ ᱠᱟᱱᱟ᱾';

  @override
  String get noticeCheckIn => 'ᱵᱟᱨ ᱦᱟᱯᱛᱟ ᱯᱩᱨᱟᱹᱣ ᱮᱱᱟ';

  @override
  String get noticeCheckInBody => 'ᱟᱢᱟᱜ ᱴᱟᱨᱜᱮᱴ ᱪᱮᱫ ᱞᱮᱠᱟ ᱪᱟᱞᱟᱜ ᱠᱟᱱᱟ, ᱧᱮᱞ ᱢᱮ᱾';

  @override
  String get noticeBackup => 'ᱵᱮᱠᱟᱯ ᱥᱟᱧᱪᱟᱣ ᱢᱮ';

  @override
  String get noticeBackupBody => 'ᱟᱢᱟᱜ ᱰᱟᱭᱨᱤ ᱥᱩᱢᱩᱝ ᱱᱚᱣᱟ ᱯᱷᱚᱱ ᱨᱮ ᱢᱮᱱᱟᱜᱼᱟ᱾';

  @override
  String get startRemind => 'ᱡᱚᱢ ᱧᱩ ᱚᱞ ᱞᱟᱹᱜᱤᱫ ᱫᱤᱥᱟᱹ ᱚᱪᱚᱧ ᱢᱮ';

  @override
  String restLeft(String time) {
    return 'ᱡᱤᱨᱟᱹᱣ: $time';
  }

  @override
  String restOver(String time) {
    return '$time ᱢᱟᱲᱟᱝ ᱡᱤᱨᱟᱹᱣ ᱪᱟᱵᱟ ᱮᱱᱟ';
  }

  @override
  String restLength(String time) {
    return 'ᱡᱤᱨᱟᱹᱣ $time᱾ ᱵᱚᱫᱚᱞ ᱞᱟᱹᱜᱤᱫ ᱚᱛᱟᱭ ᱢᱮ᱾';
  }

  @override
  String get timeHour => 'Hour';

  @override
  String get timeMinutes => 'Minutes';

  @override
  String get timeHalf => 'Half of the day';

  @override
  String remindFollows(String name) {
    return '$name follows your usual time';
  }

  @override
  String get startNew => 'ᱠᱮᱞᱚᱨᱤ ᱞᱮᱠᱷᱟ ᱟᱢ ᱞᱟᱹᱜᱤᱫ ᱱᱟᱶᱟ ᱠᱟᱱᱟ ᱥᱮ ᱵᱟᱝ?';

  @override
  String get startNewYes => 'ᱦᱮᱸ, ᱵᱩᱡᱷᱟᱹᱣ ᱟᱹᱧ ᱢᱮ';

  @override
  String get startNewYesNote => '5 ᱠᱷᱟᱴᱚ ᱥᱟᱦᱴᱟ';

  @override
  String get startNewNo => 'ᱢᱟᱲᱟᱝ ᱤᱧ ᱞᱮᱠᱷᱟ ᱟᱠᱟᱫᱟ';

  @override
  String get startNewNoNote => 'ᱥᱩᱢᱩᱝ ᱡᱚᱢ ᱧᱩ ᱪᱮᱫ ᱞᱮᱠᱟ ᱚᱞᱚᱜᱼᱟ';

  @override
  String get startEnergy => 'ᱠᱮᱞᱚᱨᱤ ᱫᱚ ᱪᱮᱫ ᱠᱟᱱᱟ?';

  @override
  String get startEnergyNote =>
      'ᱛᱷᱚᱲᱟ ᱫᱟᱲᱮ᱾ ᱱᱚᱣᱟ ᱫᱚ ᱡᱚᱢᱟᱜ ᱠᱷᱚᱱ ᱧᱟᱢᱚᱜᱼᱟ, ᱟᱨ ᱟᱢᱟᱜ ᱦᱚᱲᱢᱚ ᱱᱚᱣᱟ ᱠᱷᱚᱨᱚᱪᱟ, ᱡᱟᱹᱯᱤᱫ ᱡᱚᱠᱷᱮᱡ ᱦᱚᱸ᱾ ᱮᱯ ᱨᱮ ᱱᱚᱣᱟ ᱫᱚ kcal ᱚᱞ ᱢᱮᱱᱟᱜᱼᱟ᱾';

  @override
  String get startEnergySame =>
      'ᱢᱤᱫ ᱪᱟᱢᱚᱪ ᱥᱩᱱᱩᱢ ᱨᱮ ᱛᱤᱱᱟᱹᱜ ᱫᱟᱲᱮ ᱢᱮᱱᱟᱜᱼᱟ, ᱱᱚᱣᱟ ᱠᱚ ᱢᱩᱫ ᱨᱮ ᱢᱤᱢᱤᱫ ᱨᱮ ᱟᱱᱫᱟᱡᱽ ᱩᱱᱟᱹᱜ ᱜᱮ ᱢᱮᱱᱟᱜᱼᱟ:';

  @override
  String get startBalance => 'ᱠᱚᱢ, ᱥᱚᱢᱟᱱ ᱥᱮ ᱵᱟᱹᱲᱛᱤ ᱡᱚᱢ?';

  @override
  String get startBalanceNote =>
      'ᱟᱢᱟᱜ ᱦᱚᱲᱢᱚ ᱛᱤᱱᱟᱹᱜ ᱠᱷᱚᱨᱚᱪᱟ, ᱚᱱᱟ ᱥᱟᱶ ᱛᱩᱞᱟᱹ ᱠᱟᱛᱮ᱾';

  @override
  String get startLess => 'ᱠᱚᱢ';

  @override
  String get startSame => 'ᱥᱚᱢᱟᱱ';

  @override
  String get startMore => 'ᱵᱟᱹᱲᱛᱤ';

  @override
  String get startLessNote =>
      'ᱛᱤᱢᱤᱱ ᱜᱟᱱ ᱦᱟᱯᱛᱟ ᱨᱮ ᱟᱢᱟᱜ ᱚᱡᱚᱱ ᱵᱟᱹᱭ ᱵᱟᱹᱭ ᱛᱮ ᱠᱚᱢᱚᱜᱼᱟ᱾';

  @override
  String get startSameNote => 'ᱟᱢᱟᱜ ᱚᱡᱚᱱ ᱟᱱᱫᱟᱡᱽ ᱥᱚᱢᱟᱱ ᱜᱮ ᱛᱟᱦᱮᱱᱟ᱾';

  @override
  String get startMoreNote =>
      'ᱛᱤᱢᱤᱱ ᱜᱟᱱ ᱦᱟᱯᱛᱟ ᱨᱮ ᱟᱢᱟᱜ ᱚᱡᱚᱱ ᱵᱟᱹᱭ ᱵᱟᱹᱭ ᱛᱮ ᱵᱟᱹᱲᱛᱤᱜᱼᱟ᱾';

  @override
  String get startOneDay =>
      'ᱢᱤᱫ ᱢᱟᱦᱟᱸ ᱛᱮ ᱟᱹᱰᱤ ᱛᱷᱚᱲᱟ ᱜᱮ ᱵᱚᱫᱚᱞᱚᱜᱼᱟ᱾ ᱵᱩᱞᱩᱝ ᱟᱨ ᱫᱟᱜ ᱛᱮ ᱦᱚᱸ ᱚᱡᱚᱱ ᱠᱚᱢ ᱥᱮ ᱵᱟᱹᱲᱛᱤᱜᱼᱟ᱾';

  @override
  String get startThree => 'ᱟᱞᱮ ᱫᱚ ᱯᱨᱚᱴᱤᱱ, ᱠᱟᱨᱵ ᱟᱨ ᱤᱛᱤᱞ ᱠᱟᱱᱟ ᱞᱮ᱾';

  @override
  String get startThreeNote =>
      'ᱡᱚᱢᱟᱜ ᱨᱮ ᱟᱞᱮ ᱢᱮᱥᱟ ᱢᱮᱱᱟᱜ ᱞᱮᱭᱟ᱾ ᱮᱯ ᱨᱮ ᱡᱚᱛᱚ ᱡᱟᱭᱜᱟ ᱨᱮ ᱟᱞᱮᱭᱟᱜ ᱨᱚᱝ ᱮᱢ ᱧᱮᱞᱟ᱾';

  @override
  String get startProtein =>
      'ᱦᱚᱲᱢᱚ ᱵᱮᱱᱟᱣᱟ ᱟᱨ ᱥᱟᱯᱲᱟᱣᱟ᱾ ᱫᱟᱞ, ᱫᱟᱦᱮ, ᱵᱤᱞᱤ, ᱯᱚᱱᱤᱨ, ᱦᱟᱹᱠᱩ᱾';

  @override
  String get startCarbs => 'ᱞᱚᱜᱚᱱ ᱧᱟᱢᱚᱜ ᱫᱟᱲᱮ᱾ ᱫᱟᱠᱟ, ᱨᱩᱴᱤ, ᱡᱚ, ᱪᱤᱱᱤ᱾';

  @override
  String get startFatIs => 'ᱦᱩᱰᱤᱧ ᱡᱟᱭᱜᱟ ᱨᱮ ᱟᱭᱢᱟ ᱫᱟᱲᱮ᱾ ᱥᱩᱱᱩᱢ, ᱜᱷᱤ, ᱵᱟᱫᱟᱢ᱾';

  @override
  String get startDay => 'ᱢᱤᱫ ᱢᱟᱦᱟᱸ ᱞᱟᱹᱜᱤᱫ ᱢᱤᱫ ᱮᱞ';

  @override
  String get startDayNote =>
      'ᱢᱤᱫ ᱢᱟᱦᱟᱸ ᱨᱮ ᱟᱱᱫᱟᱡᱽ ᱛᱤᱱᱟᱹᱜ ᱡᱚᱢ ᱦᱩᱭᱩᱜᱼᱟ, ᱚᱱᱟ ᱜᱮ ᱟᱢᱟᱜ ᱴᱟᱨᱜᱮᱴ ᱠᱟᱱᱟ᱾ ᱱᱚᱣᱟ ᱫᱚ ᱥᱩᱢᱩᱝ ᱢᱤᱫᱴᱟᱝ ᱱᱟᱢᱩᱱᱟ᱾';

  @override
  String startDayOf(Object kcal) {
    return '$kcal ᱢᱩᱫ ᱨᱮ';
  }

  @override
  String get startDayWeek =>
      'ᱛᱷᱚᱲᱟ ᱠᱚᱢ ᱥᱮ ᱵᱟᱹᱲᱛᱤ ᱞᱮᱠᱷᱟᱱ ᱦᱚᱸ ᱴᱷᱤᱠ ᱜᱮᱭᱟ᱾ ᱢᱤᱫ ᱢᱟᱦᱟᱸ ᱫᱚ ᱵᱟᱝ, ᱯᱩᱨᱟᱹ ᱦᱟᱯᱛᱟ ᱜᱮ ᱞᱮᱠᱷᱟᱜᱼᱟ᱾';

  @override
  String startLog(Object log) {
    return 'ᱡᱚᱢ ᱛᱟᱭᱚᱢ “$log” ᱚᱛᱟᱭ ᱢᱮ';
  }

  @override
  String get startLogNote =>
      'ᱱᱚᱣᱟ ᱫᱚ ᱮᱯ ᱨᱮᱱᱟᱜ ᱞᱟᱛᱟᱨ ᱨᱮ ᱢᱮᱱᱟᱜ ᱦᱟᱹᱨᱭᱟᱹᱲ ᱵᱟᱴᱚᱱ ᱠᱟᱱᱟ᱾ ᱱᱚᱸᱰᱮ ᱵᱤᱰᱟᱹᱣ ᱢᱮ᱾ ᱪᱮᱫ ᱦᱚᱸ ᱵᱟᱝ ᱥᱟᱧᱪᱟᱣᱚᱜᱼᱟ᱾';

  @override
  String get startLogEmpty => 'ᱱᱚᱸᱰᱮ ᱱᱤᱛ ᱦᱟᱹᱵᱤᱡ ᱪᱮᱫ ᱦᱚᱸ ᱵᱟᱹᱱᱩᱜᱼᱟ';

  @override
  String get startWay => 'ᱢᱤᱫᱴᱟᱝ ᱩᱯᱟᱹᱭ ᱵᱟᱪᱷᱟᱣ ᱢᱮ';

  @override
  String get startWayNote =>
      'ᱟᱲᱟᱝ ᱟᱨ ᱯᱷᱚᱴᱚ ᱞᱟᱹᱜᱤᱫ ᱢᱤᱫ AI ᱥᱮᱣᱟ ᱨᱮᱱᱟᱜ ᱪᱟᱹᱵᱤ ᱞᱟᱹᱠᱛᱤᱭᱟ᱾ ᱚᱱᱟ ᱵᱟᱵᱚᱛ ᱛᱟᱭᱚᱢ ᱛᱮ ᱞᱮ ᱞᱟᱹᱭᱟ᱾';

  @override
  String get startCheck => 'ᱧᱮᱞ ᱵᱤᱰᱟᱹᱣ ᱢᱮ';

  @override
  String get startCheckSaid => 'ᱟᱢ ᱮᱢ ᱢᱮᱱ ᱠᱮᱫᱟ: “ᱫᱟᱞ ᱟᱨ ᱵᱟᱨᱭᱟ ᱨᱩᱴᱤ᱾”';

  @override
  String get startCheckPhoto => 'ᱟᱢ ᱟᱢᱟᱜ ᱛᱷᱟᱹᱨᱤ ᱨᱮᱱᱟᱜ ᱯᱷᱚᱴᱚ ᱮᱢ ᱛᱩᱞ ᱠᱮᱫᱟ᱾';

  @override
  String get startCheckSearch => 'ᱟᱢ “ᱫᱟᱞ” ᱮᱢ ᱴᱟᱭᱤᱯ ᱠᱮᱫᱟ᱾';

  @override
  String get startCheckScan => 'ᱟᱢ ᱠᱮᱢᱨᱟ ᱢᱤᱫ ᱯᱮᱠᱮᱴ ᱥᱮᱡ ᱮᱢ ᱫᱚᱦᱚ ᱠᱮᱫᱟ᱾';

  @override
  String get startCheckNote =>
      'ᱠᱮᱞᱚᱨᱤ ᱫᱚ ᱡᱚᱢᱟᱜ ᱛᱟᱹᱞᱠᱟᱹ ᱠᱷᱚᱱ ᱦᱤᱡᱩᱜᱼᱟ᱾ ᱮᱯ ᱨᱮ ᱡᱚᱢᱟᱜ ᱥᱮ ᱚᱱᱟ ᱨᱮᱱᱟᱜ ᱯᱚᱨᱤᱢᱟᱬ ᱵᱚᱫᱚᱞ ᱞᱟᱹᱜᱤᱫ ᱡᱚᱢᱟᱜ ᱚᱛᱟᱭ ᱢᱮ᱾';

  @override
  String get startLogged => 'ᱱᱩᱱᱟᱹᱜ ᱜᱮ᱾';

  @override
  String get startLoggedNote =>
      'ᱡᱚᱛᱚ ᱡᱚᱢ, ᱱᱟᱥᱛᱟ ᱟᱨ ᱧᱩᱭᱟᱜ ᱛᱟᱭᱚᱢ ᱱᱚᱱᱠᱟ ᱜᱮ᱾ ᱪᱮᱫ ᱦᱚᱸ ᱵᱟᱝ ᱚᱞ ᱠᱷᱚᱱ ᱟᱱᱫᱟᱡᱽ ᱛᱮ ᱚᱞ ᱵᱮᱥ ᱜᱮᱭᱟ᱾';

  @override
  String get startOtherWay => 'ᱮᱴᱟᱜ ᱩᱯᱟᱹᱭ ᱵᱤᱰᱟᱹᱣ ᱢᱮ';

  @override
  String get takePhoto => 'Take the photo';

  @override
  String get liveCamera => 'Live picture of the camera';

  @override
  String get lamp => 'Light';

  @override
  String get hintLight => 'More light';

  @override
  String get hintTilt => 'Tilt the phone a little, so the height shows';

  @override
  String get hintAbove => 'A little more from above';

  @override
  String get noteAsk => 'Anything to add?';

  @override
  String get noteHomeMade => 'Home-made';

  @override
  String get noteRestaurant => 'Restaurant';

  @override
  String get noteLittleOil => 'Little oil';

  @override
  String get noteNoSugar => 'No sugar';

  @override
  String get noteWrite => 'Write';

  @override
  String get phoneCamera => 'Use the phone’s camera app';

  @override
  String get typeInstead => 'Type instead';

  @override
  String get sameAsYesterday => 'Same as yesterday';
}
