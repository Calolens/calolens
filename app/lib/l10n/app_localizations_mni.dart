// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Manipuri (`mni`).
class AppLocalizationsMni extends AppLocalizations {
  AppLocalizationsMni([String locale = 'mni']) : super(locale);

  @override
  String get today => 'ꯉꯁꯤ';

  @override
  String get yesterday => 'ꯉꯔꯥꯡ';

  @override
  String get diary => 'ꯗꯥꯌꯔꯤ';

  @override
  String get trends => 'ꯇ꯭ꯔꯦꯟꯗ';

  @override
  String get settings => 'ꯁꯦꯇꯤꯡꯁ';

  @override
  String get slotBreakfast => 'ꯑꯌꯨꯛꯀꯤ ꯆꯥꯛ';

  @override
  String get slotLunch => 'ꯅꯨꯡꯊꯤꯜꯒꯤ ꯆꯥꯛ';

  @override
  String get slotSnack => 'ꯁ꯭ꯅꯦꯛꯁ';

  @override
  String get slotDinner => 'ꯅꯨꯃꯤꯗꯥꯡꯒꯤ ꯆꯥꯛ';

  @override
  String kcal(String value) {
    return '$value kcal';
  }

  @override
  String get protein => 'ꯄ꯭ꯔꯣꯇꯤꯟ';

  @override
  String get carbs => 'ꯀꯥꯔꯕ';

  @override
  String get fatName => 'ꯐꯦꯠ';

  @override
  String get fiber => 'ꯐꯥꯏꯕꯔ';

  @override
  String get energy => 'ꯑꯦꯅꯔꯖꯤ';

  @override
  String unitPiece(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'ꯄꯤꯁ',
      one: 'ꯄꯤꯁ',
    );
    return '$_temp0';
  }

  @override
  String unitKatori(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'ꯀꯇꯣꯔꯤ',
      one: 'ꯀꯇꯣꯔꯤ',
    );
    return '$_temp0';
  }

  @override
  String unitBowl(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'ꯕꯣꯜ',
      one: 'ꯕꯣꯜ',
    );
    return '$_temp0';
  }

  @override
  String unitCup(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'ꯀꯞ',
      one: 'ꯀꯞ',
    );
    return '$_temp0';
  }

  @override
  String unitGlass(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'ꯒ꯭ꯂꯥꯁ',
      one: 'ꯒ꯭ꯂꯥꯁ',
    );
    return '$_temp0';
  }

  @override
  String unitPlate(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'ꯄ꯭ꯂꯦꯠ',
      one: 'ꯄ꯭ꯂꯦꯠ',
    );
    return '$_temp0';
  }

  @override
  String unitLadle(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'ꯂꯦꯗꯜ',
      one: 'ꯂꯦꯗꯜ',
    );
    return '$_temp0';
  }

  @override
  String get unitTablespoon => 'ꯆꯥꯃꯆ ꯑꯆꯧꯕ';

  @override
  String get unitTeaspoon => 'ꯆꯥꯃꯆ ꯃꯆꯥ';

  @override
  String unitSlice(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'ꯁ꯭ꯂꯥꯏꯁ',
      one: 'ꯁ꯭ꯂꯥꯏꯁ',
    );
    return '$_temp0';
  }

  @override
  String unitServing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'ꯁꯔꯚꯤꯡ',
      one: 'ꯁꯔꯚꯤꯡ',
    );
    return '$_temp0';
  }

  @override
  String get fatNone => 'ꯌꯥꯎꯗꯦ';

  @override
  String get fatLittle => 'ꯈꯔꯗꯪ';

  @override
  String get fatNormal => 'ꯅꯣꯔꯃꯦꯜ';

  @override
  String get fatLots => 'ꯌꯥꯝꯅ';

  @override
  String get fatQuestion => 'ꯊꯥꯎ, ꯘꯤ ꯅꯠꯇ꯭ꯔꯒ ꯕꯇꯔ ꯀꯌꯥ ꯌꯥꯎꯕꯒꯦ?';

  @override
  String get sourceUsda => 'USDA';

  @override
  String get sourceUk => 'UK ꯒꯤ ꯆꯤꯟꯖꯥꯛꯀꯤ ꯗꯦꯇꯥ';

  @override
  String get sourceRecipe => 'ꯑꯩꯈꯣꯌꯒꯤ ꯔꯦꯁꯤꯄꯤ, ꯆꯥꯎꯔꯥꯛꯀꯤ ꯃꯁꯤꯡ';

  @override
  String get sourceOff => 'Open Food Facts';

  @override
  String get sourceUser => 'ꯑꯗꯣꯝꯒꯤ ꯆꯤꯟꯖꯥꯛ';

  @override
  String get sourceAi => 'AI ꯒꯤ ꯆꯥꯎꯔꯥꯛꯀꯤ ꯃꯁꯤꯡ';

  @override
  String get cancel => 'ꯀꯦꯟꯁꯜ ꯇꯧꯕꯤꯌꯨ';

  @override
  String get save => 'ꯁꯦꯚ ꯇꯧꯕꯤꯌꯨ';

  @override
  String get done => 'ꯂꯣꯢꯔꯦ';

  @override
  String get undo => 'ꯑꯟꯗꯨ ꯇꯧꯕꯤꯌꯨ';

  @override
  String get delete => 'ꯗꯤꯂꯤꯠ ꯇꯧꯕꯤꯌꯨ';

  @override
  String get remove => 'ꯂꯧꯊꯣꯛꯄꯤꯌꯨ';

  @override
  String get add => 'ꯍꯥꯞꯆꯤꯟꯕꯤꯌꯨ';

  @override
  String get search => 'ꯊꯤꯕꯤꯌꯨ';

  @override
  String get clear => 'ꯁꯦꯡꯗꯣꯛꯄꯤꯌꯨ';

  @override
  String get tryAgain => 'ꯑꯃꯨꯛ ꯍꯟꯅ ꯍꯣꯠꯅꯕꯤꯌꯨ';

  @override
  String mealsLogged(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ꯆꯥꯛ ꯏꯁꯤꯟꯈ꯭ꯔꯦ',
      one: 'ꯆꯥꯛ ꯏꯁꯤꯟꯈ꯭ꯔꯦ',
    );
    return '$_temp0';
  }

  @override
  String get setGoal => 'ꯅꯨꯃꯤꯠ ꯈꯨꯗꯤꯡꯒꯤ ꯄꯥꯟꯗꯝ ꯊꯝꯕꯤꯌꯨ';

  @override
  String copyPreviousDay(int count, String day) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$day ꯆꯥꯈꯤꯕ ꯆꯥꯛ $count ꯀꯣꯄꯤ ꯇꯧꯕꯤꯌꯨ',
      one: '$day ꯆꯥꯈꯤꯕ ꯆꯥꯛ $count ꯀꯣꯄꯤ ꯇꯧꯕꯤꯌꯨ',
    );
    return '$_temp0';
  }

  @override
  String copied(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ꯆꯥꯛ $count ꯀꯣꯄꯤ ꯇꯧꯔꯦ',
      one: 'ꯆꯥꯛ $count ꯀꯣꯄꯤ ꯇꯧꯔꯦ',
    );
    return '$_temp0';
  }

  @override
  String get logSpeak => 'ꯉꯥꯡꯕꯤꯌꯨ ꯅꯠꯇ꯭ꯔꯒ ꯏꯕꯤꯌꯨ';

  @override
  String get logPhoto => 'ꯐꯣꯇꯣ';

  @override
  String get logSearch => 'ꯊꯤꯕꯤꯌꯨ';

  @override
  String added(String food) {
    return '$food ꯍꯥꯞꯆꯤꯜꯂꯦ';
  }

  @override
  String get amount => 'ꯆꯥꯡ';

  @override
  String amountInvalid(String least, String most) {
    return '$least ꯗꯒꯤ $most ꯐꯥꯎꯕꯒꯤ ꯃꯔꯛꯇ ꯆꯥꯡ ꯑꯃ ꯏꯕꯤꯌꯨ꯫';
  }

  @override
  String get addFavourite => 'ꯐꯦꯚꯔꯤꯠꯇ ꯍꯥꯞꯆꯤꯟꯕꯤꯌꯨ';

  @override
  String get removeFavourite => 'ꯐꯦꯚꯔꯤꯠꯇꯒꯤ ꯂꯧꯊꯣꯛꯄꯤꯌꯨ';

  @override
  String get searchHint => 'ꯆꯤꯟꯖꯥꯛ ꯊꯤꯕꯤꯌꯨ';

  @override
  String get favourites => 'ꯐꯦꯚꯔꯤꯠ';

  @override
  String get recent => 'ꯍꯧꯈꯤꯕ ꯅꯨꯃꯤꯠ ꯈꯔꯒꯤ';

  @override
  String get searchFailed => 'ꯊꯤꯕ ꯉꯝꯈꯤꯗꯦ꯫';

  @override
  String noResults(String query) {
    return '“$query” ꯐꯪꯗꯦ';
  }

  @override
  String get addOwnFood => 'ꯑꯗꯣꯝꯒꯤ ꯆꯤꯟꯖꯥꯛ ꯍꯥꯞꯆꯤꯟꯕꯤꯌꯨ';

  @override
  String get editFood => 'ꯆꯤꯟꯖꯥꯛ ꯁꯦꯝꯗꯣꯛꯄꯤꯌꯨ';

  @override
  String get notANumber => 'ꯃꯁꯤꯡ ꯑꯃ ꯏꯕꯤꯌꯨ꯫';

  @override
  String get valuesImplausible =>
      'ꯃꯁꯤꯡꯁꯤꯡ ꯑꯁꯤ ꯄꯨꯟꯅ ꯆꯤꯟꯖꯥꯛ ꯑꯗꯨꯗꯒꯤ ꯍꯦꯟꯅ ꯂꯨꯝꯃꯤ꯫ ꯃꯁꯤꯡꯁꯤꯡ ꯑꯗꯨ ꯌꯦꯡꯁꯤꯟꯕꯤꯌꯨ꯫';

  @override
  String get aiEstimateNote =>
      'ꯃꯁꯤꯡꯁꯤꯡ ꯑꯁꯤ AI ꯒꯤ ꯆꯥꯎꯔꯥꯛꯀꯤ ꯃꯁꯤꯡꯅꯤ, ꯆꯤꯟꯖꯥꯛꯀꯤ ꯗꯦꯇꯥꯕꯦꯖꯇꯒꯤ ꯅꯠꯇꯦ꯫ ꯁꯦꯚ ꯇꯧꯗ꯭ꯔꯤꯉꯩꯗ ꯌꯦꯡꯁꯤꯟꯕꯤꯌꯨ꯫';

  @override
  String get foodName => 'ꯆꯤꯟꯖꯥꯛꯀꯤ ꯃꯃꯤꯡ';

  @override
  String get usualMeasure => 'ꯁꯤꯖꯤꯟꯅꯒꯅꯕ ꯆꯥꯡ';

  @override
  String get speakTitle => 'ꯉꯥꯡꯕꯤꯌꯨ ꯅꯠꯇ꯭ꯔꯒ ꯏꯕꯤꯌꯨ';

  @override
  String get speakHint => 'ꯏꯗꯂꯤ 2, ꯁꯥꯝꯕꯔ ꯑꯃꯁꯨꯡ ꯆꯤꯅꯤ ꯌꯥꯎꯕ ꯐꯤꯜꯇꯔ ꯀꯣꯐꯤ';

  @override
  String get listeningStops => 'Listening. It stops when you are quiet.';

  @override
  String transcribing(String provider) {
    return '$provider ꯑꯁꯤꯅ ꯑꯗꯣꯝꯒꯤ ꯈꯣꯟꯖꯦꯜ ꯇꯦꯛꯁꯇ ꯑꯣꯟꯊꯣꯛꯂꯤ';
  }

  @override
  String analysing(String provider) {
    return '$provider ꯑꯁꯤꯅ ꯆꯤꯟꯖꯥꯛ ꯊꯤꯔꯤ';
  }

  @override
  String get matching => 'ꯆꯤꯟꯖꯥꯛ ꯊꯤꯔꯤ';

  @override
  String get speakNeedsProvider => 'AI ꯁꯔꯚꯤꯁ ꯑꯃ ꯃꯊꯧ ꯇꯥꯢ꯫ ꯈꯟꯅꯕ ꯅꯝꯕꯤꯌꯨ꯫';

  @override
  String get micDenied =>
      'CaloLens ꯅ ꯃꯥꯏꯛ ꯁꯤꯖꯤꯟꯅꯕ ꯌꯥꯗꯦ꯫ ꯑꯗꯣꯝꯒꯤ ꯐꯣꯟꯒꯤ ꯁꯦꯇꯤꯡꯁꯇ ꯑꯌꯥꯕ ꯄꯤꯕꯤꯌꯨ, ꯅꯠꯇ꯭ꯔꯒ ꯑꯗꯣꯝꯒꯤ ꯆꯥꯛ ꯇꯥꯏꯞ ꯇꯧꯕꯤꯌꯨ꯫';

  @override
  String get micFailed => 'ꯑꯃꯨꯛ ꯍꯟꯅ ꯍꯣꯠꯅꯕꯤꯌꯨ, ꯅꯠꯇ꯭ꯔꯒ ꯑꯗꯣꯝꯒꯤ ꯆꯥꯛ ꯇꯥꯏꯞ ꯇꯧꯕꯤꯌꯨ꯫';

  @override
  String get noFoodInText =>
      'ꯃꯁꯤꯗ ꯆꯤꯟꯖꯥꯛ ꯑꯃꯠꯇ ꯐꯪꯗꯦ꯫ ꯆꯤꯟꯖꯥꯛꯀꯤ ꯃꯃꯤꯡ ꯍꯥꯢꯕꯤꯌꯨ, ꯈꯨꯗꯝ ꯑꯣꯢꯅ “ꯏꯗꯂꯤ 2 ꯑꯃꯁꯨꯡ ꯁꯥꯝꯕꯔ”꯫';

  @override
  String get workOffline => 'ꯐꯣꯟ ꯑꯁꯤꯗ ꯊꯤꯕꯤꯌꯨ';

  @override
  String get findFoods => 'ꯆꯤꯟꯖꯥꯛ ꯊꯤꯕꯤꯌꯨ';

  @override
  String get staysOnPhone => 'ꯐꯣꯟ ꯑꯁꯤꯗ ꯊꯤꯔꯦ꯫ ꯀꯔꯤꯃꯠꯇ ꯊꯥꯗꯦ꯫';

  @override
  String textGoesTo(String provider) {
    return 'ꯑꯗꯣꯝꯒꯤ ꯋꯥꯍꯩꯁꯤꯡ ꯑꯗꯣꯝꯒꯤ API ꯀꯤ ꯁꯤꯖꯤꯟꯅꯗꯨꯅ $provider ꯑꯁꯤꯗ ꯊꯥꯢ꯫';
  }

  @override
  String get openAiSettings => 'AI ꯁꯦꯇꯤꯡꯁ ꯍꯥꯡꯗꯣꯛꯄꯤꯌꯨ';

  @override
  String get photoTitle => 'ꯆꯥꯛꯀꯤ ꯐꯣꯇꯣ';

  @override
  String get photoTips => 'ꯃꯊꯛ ꯈꯔꯗꯒꯤ, ꯃꯉꯥꯜ ꯐꯕ ꯃꯐꯝꯗ ꯂꯧꯕꯤꯌꯨ꯫';

  @override
  String get camera => 'ꯀꯦꯃꯦꯔꯥ';

  @override
  String get gallery => 'ꯒꯦꯂꯔꯤ';

  @override
  String get noteOptional => 'ꯅꯣꯠ (ꯄꯥꯝꯂꯕꯗꯤ)';

  @override
  String get noteHint => 'ꯘꯤꯗ ꯊꯣꯡꯕ, ꯇꯪꯈꯥꯢ ꯆꯥꯔꯦ';

  @override
  String get cameraFailed =>
      'ꯑꯃꯨꯛ ꯍꯟꯅ ꯍꯣꯠꯅꯕꯤꯌꯨ, ꯅꯠꯇ꯭ꯔꯒ ꯒꯦꯂꯔꯤꯗꯒꯤ ꯐꯣꯇꯣ ꯑꯃ ꯈꯟꯕꯤꯌꯨ꯫';

  @override
  String get photoUnreadable => 'ꯐꯥꯏꯜ ꯑꯁꯤ ꯑꯦꯞ ꯑꯁꯤꯅ ꯄꯥꯕ ꯉꯝꯕ ꯐꯣꯇꯣ ꯅꯠꯇꯦ꯫';

  @override
  String get noFoodInPhoto =>
      'ꯑꯇꯣꯞꯄ ꯐꯣꯇꯣ ꯑꯃ ꯍꯣꯠꯅꯕꯤꯌꯨ, ꯅꯠꯇ꯭ꯔꯒ ꯆꯤꯟꯖꯥꯛ ꯑꯗꯨ ꯊꯤꯕꯤꯌꯨ꯫';

  @override
  String photoGoesTo(String provider) {
    return 'ꯐꯣꯇꯣ ꯑꯁꯤ ꯂꯣꯀꯦꯁꯟ ꯌꯥꯎꯗꯅ ꯑꯗꯣꯝꯒꯤ API ꯀꯤ ꯁꯤꯖꯤꯟꯅꯗꯨꯅ $provider ꯑꯁꯤꯗ ꯊꯥꯢ꯫';
  }

  @override
  String get mealPhoto => 'ꯑꯗꯣꯝꯒꯤ ꯆꯥꯛꯀꯤ ꯐꯣꯇꯣ';

  @override
  String get reviewTitle => 'ꯑꯗꯣꯝꯒꯤ ꯆꯥꯛ ꯌꯦꯡꯁꯤꯟꯕꯤꯌꯨ';

  @override
  String get editMeal => 'ꯆꯥꯛ ꯁꯦꯝꯗꯣꯛꯄꯤꯌꯨ';

  @override
  String pleaseCheck(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ꯌꯦꯡꯁꯤꯟꯕꯤꯌꯨ',
      one: 'ꯌꯦꯡꯁꯤꯟꯕꯤꯌꯨ',
    );
    return '$_temp0';
  }

  @override
  String get decisionsFailed =>
      'AI ꯑꯁꯤ ꯂꯣꯢꯗ꯭ꯔꯤꯉꯩꯗ ꯂꯦꯞꯈ꯭ꯔꯦ, ꯃꯔꯝ ꯑꯗꯨꯅ ꯆꯤꯟꯖꯥꯛ ꯈꯨꯗꯤꯡꯃꯛ ꯌꯦꯡꯁꯤꯟꯕꯤꯌꯨ꯫';

  @override
  String youSaid(String text) {
    return '“$text”';
  }

  @override
  String get workedOutHere => 'ꯐꯣꯟ ꯑꯁꯤꯗ ꯍꯤꯁꯥꯕ ꯇꯧꯔꯦ';

  @override
  String sentTo(String provider) {
    return 'ꯑꯗꯣꯝꯒꯤ API ꯀꯤ ꯁꯤꯖꯤꯟꯅꯗꯨꯅ $provider ꯑꯁꯤꯗ ꯊꯥꯈ꯭ꯔꯦ';
  }

  @override
  String get addFood => 'ꯆꯤꯟꯖꯥꯛ ꯍꯥꯞꯆꯤꯟꯕꯤꯌꯨ';

  @override
  String get photoLimits =>
      'ꯐꯣꯇꯣꯅ ꯑꯔꯣꯠꯄ ꯊꯥꯎ ꯅꯠꯇ꯭ꯔꯒ ꯃꯈꯥꯗ ꯂꯩꯕ ꯆꯤꯟꯖꯥꯛ ꯎꯠꯄ ꯉꯝꯗꯦ, ꯃꯔꯝ ꯑꯗꯨꯅ ꯆꯥꯡꯁꯤꯡ ꯑꯁꯤ ꯆꯥꯎꯔꯥꯛꯀꯤ ꯃꯁꯤꯡꯅꯤ꯫';

  @override
  String removed(String food) {
    return '$food ꯂꯧꯊꯣꯛꯂꯦ';
  }

  @override
  String get mealDeleted => 'ꯆꯥꯛ ꯗꯤꯂꯤꯠ ꯇꯧꯔꯦ';

  @override
  String get mealNotDeleted => 'ꯆꯥꯛ ꯑꯁꯤ ꯗꯤꯂꯤꯠ ꯇꯧꯈꯤꯗꯦ꯫ ꯑꯃꯨꯛ ꯍꯟꯅ ꯍꯣꯠꯅꯕꯤꯌꯨ꯫';

  @override
  String get changeFood => 'ꯆꯤꯟꯖꯥꯛ ꯍꯣꯡꯗꯣꯛꯄꯤꯌꯨ';

  @override
  String heardAs(String name) {
    return '“$name” ꯗꯒꯤ';
  }

  @override
  String askFood(String name) {
    return '“$name” ꯑꯁꯤ ꯀꯔꯝꯕꯅꯣ?';
  }

  @override
  String get somethingElse => 'ꯑꯇꯣꯞꯄ ꯑꯃ';

  @override
  String get askAmount => 'ꯀꯌꯥ ꯌꯥꯝꯕꯒꯦ?';

  @override
  String get askHidden => 'ꯈꯔ ꯂꯣꯠꯇꯨꯅ ꯂꯩꯕ ꯌꯥꯢ꯫ ꯀꯌꯥ ꯌꯥꯝꯕꯒꯦ?';

  @override
  String noMatch(String name) {
    return '“$name” ꯐꯪꯗꯦ';
  }

  @override
  String chooseFirst(String name) {
    return '“$name” ꯒꯤꯗꯃꯛ ꯆꯤꯟꯖꯥꯛ ꯑꯃ ꯈꯟꯕꯤꯌꯨ ꯅꯠꯇ꯭ꯔꯒ ꯂꯧꯊꯣꯛꯄꯤꯌꯨ꯫';
  }

  @override
  String askForEstimate(String provider) {
    return '$provider ꯑꯁꯤꯗ ꯆꯥꯎꯔꯥꯛꯀꯤ ꯃꯁꯤꯡ ꯍꯪꯕꯤꯌꯨ';
  }

  @override
  String rangeAndMacros(String low, String high, String protein) {
    return '$low ꯗꯒꯤ $high ꯐꯥꯎꯕ ꯑꯣꯢꯕ ꯌꯥꯢ, ꯄ꯭ꯔꯣꯇꯤꯟ $protein g ꯌꯥꯎꯏ';
  }

  @override
  String get saveMeal => 'ꯆꯥꯛ ꯁꯦꯚ ꯇꯧꯕꯤꯌꯨ';

  @override
  String get mealMissing => 'ꯆꯥꯛ ꯑꯁꯤ ꯑꯗꯣꯝꯒꯤ ꯗꯥꯌꯔꯤꯗ ꯂꯩꯇ꯭ꯔꯦ꯫';

  @override
  String get savedTitle => 'ꯆꯥꯛ ꯁꯦꯚ ꯇꯧꯔꯦ';

  @override
  String get writingSummary => 'ꯁꯝꯃꯔꯤ ꯏꯔꯤ';

  @override
  String writtenBy(String provider) {
    return 'ꯑꯗꯣꯝꯅ ꯀꯟꯐꯔꯝ ꯇꯧꯔꯕ ꯃꯁꯤꯡꯁꯤꯡꯗꯒꯤ $provider ꯑꯁꯤꯅ ꯏꯕꯅꯤ';
  }

  @override
  String get readAloud => 'ꯈꯣꯟꯖꯦꯜ ꯊꯣꯛꯅ ꯄꯥꯕꯤꯌꯨ';

  @override
  String get preparingVoice => 'ꯑꯣꯗꯤꯑꯣ ꯁꯦꯝꯂꯤ';

  @override
  String summaryPlain(String foods) {
    return 'ꯑꯗꯣꯝꯅ ꯗꯥꯌꯔꯤꯗ $foods ꯏꯁꯤꯟꯈ꯭ꯔꯦ꯫';
  }

  @override
  String summaryTemplate(
    String foods,
    String kcal,
    String protein,
    String carbs,
    String fat,
  ) {
    return '$foods: $kcal kcal, ꯄ꯭ꯔꯣꯇꯤꯟ $protein g, ꯀꯥꯔꯕ $carbs g ꯑꯃꯁꯨꯡ ꯐꯦꯠ $fat g ꯌꯥꯎꯏ꯫';
  }

  @override
  String get lookUp => 'ꯊꯤꯕꯤꯌꯨ';

  @override
  String get barcodeInvalid => 'ꯆꯤꯟꯖꯥꯛꯀꯤ ꯕꯥꯔꯀꯣꯗꯇ ꯗꯤꯖꯤꯠ 8 ꯗꯒꯤ 14 ꯐꯥꯎꯕ ꯌꯥꯎꯏ꯫';

  @override
  String get barcodeOffline =>
      'ꯑꯗꯣꯝꯒꯤ ꯏꯟꯇꯔꯅꯦꯠ ꯌꯦꯡꯁꯤꯟꯕꯤꯌꯨ꯫ ꯃꯃꯥꯡꯗ ꯁ꯭ꯀꯦꯟ ꯇꯧꯈꯤꯕ ꯄ꯭ꯔꯣꯗꯛꯇꯁꯤꯡꯗꯤ ꯏꯟꯇꯔꯅꯦꯠ ꯌꯥꯎꯗꯅꯁꯨ ꯁꯤꯖꯤꯟꯅꯕ ꯌꯥꯢ꯫';

  @override
  String get barcodeUnavailable =>
      'Open Food Facts ꯅ ꯄꯥꯎꯈꯨꯝ ꯄꯤꯗꯦ꯫ ꯃꯇꯨꯡꯗ ꯑꯃꯨꯛ ꯍꯟꯅ ꯍꯣꯠꯅꯕꯤꯌꯨ꯫';

  @override
  String get barcodeOff =>
      'ꯄ꯭ꯔꯣꯗꯛꯠ ꯑꯁꯤ ꯑꯗꯣꯝꯒꯤ ꯐꯣꯟꯗ ꯁꯦꯚ ꯇꯧꯗ꯭ꯔꯤ꯫ ꯃꯁꯤ ꯊꯤꯕꯗ ꯕꯥꯔꯀꯣꯗꯀꯤ ꯃꯁꯤꯡ ꯈꯛꯇ Open Food Facts ꯇ ꯊꯥꯢ꯫';

  @override
  String lastDays(int count) {
    return 'ꯅꯨꯃꯤꯠ $count';
  }

  @override
  String get trendsEmpty => 'ꯄꯦꯖ ꯑꯁꯤꯗ ꯎꯅꯕ ꯆꯥꯛ ꯈꯔ ꯏꯁꯤꯟꯕꯤꯌꯨ꯫';

  @override
  String get weight => 'ꯑꯔꯨꯝꯕ';

  @override
  String weightInvalid(String least, String most) {
    return '$least ꯗꯒꯤ $most ꯐꯥꯎꯕꯒꯤ ꯃꯔꯛꯇ ꯑꯔꯨꯝꯕ ꯏꯕꯤꯌꯨ꯫';
  }

  @override
  String get goalTitle => 'ꯅꯨꯃꯤꯠ ꯈꯨꯗꯤꯡꯒꯤ ꯄꯥꯟꯗꯝ';

  @override
  String get goalCalculate => 'ꯍꯤꯁꯥꯕ ꯇꯧꯕꯤꯌꯨ';

  @override
  String get goalOwn => 'ꯑꯩꯒꯤ ꯃꯁꯤꯡ';

  @override
  String get dailyEnergy => 'ꯑꯩꯒꯤ ꯄꯥꯟꯗꯝ';

  @override
  String get age => 'ꯆꯍꯤ';

  @override
  String get height => 'ꯑꯋꯥꯡꯕ';

  @override
  String get sex => 'ꯖꯦꯟꯗꯔ';

  @override
  String get sexHelp =>
      'ꯐꯣꯔꯃꯨꯂꯥ ꯈꯛꯇꯒꯤꯗꯃꯛꯅꯤ꯫ ꯄꯥꯎꯈꯨꯝ ꯄꯤꯗ꯭ꯔꯕꯗꯤ ꯃꯌꯥꯢꯒꯤ ꯃꯁꯤꯡ ꯁꯤꯖꯤꯟꯅꯩ꯫';

  @override
  String get female => 'ꯅꯨꯄꯤ';

  @override
  String get male => 'ꯅꯨꯄꯥ';

  @override
  String get preferNotToSay => 'ꯄꯥꯎꯈꯨꯝ ꯄꯤꯔꯣꯢ';

  @override
  String get activity => 'ꯑꯩꯒꯤ ꯂꯦꯡꯕ ꯆꯠꯄꯒꯤ ꯆꯥꯡ';

  @override
  String get activitySedentary => 'ꯑꯌꯥꯝꯕ ꯃꯇꯝ ꯐꯝꯗꯨꯅ ꯂꯩꯕ';

  @override
  String get pace => 'ꯑꯩꯅ ꯄꯥꯝꯕ';

  @override
  String get goalAdultsOnly =>
      'ꯀꯦꯂꯀꯨꯂꯦꯇꯔ ꯑꯁꯤ ꯆꯍꯤ ꯁꯨꯔꯕ ꯃꯤꯑꯣꯢꯁꯤꯡꯒꯤꯗꯃꯛ ꯁꯦꯝꯕꯅꯤ꯫ ꯑꯗꯣꯝ ꯆꯍꯤ 18 ꯁꯨꯗ꯭ꯔꯤꯕ ꯑꯣꯢꯔꯕꯗꯤ, ꯆꯥꯅꯕꯤꯗꯨꯅ ꯗꯣꯛꯇꯔ ꯅꯠꯇ꯭ꯔꯒ ꯗꯥꯏꯇꯤꯁꯤꯌꯟ ꯑꯃꯗ ꯍꯪꯕꯤꯌꯨ꯫';

  @override
  String perDay(String kcal) {
    return 'ꯅꯨꯃꯤꯠ ꯑꯃꯗ $kcal kcal';
  }

  @override
  String maintenance(String kcal) {
    return 'ꯑꯗꯣꯝꯅ ꯅꯨꯃꯤꯠ ꯑꯃꯗ ꯆꯥꯎꯔꯥꯛꯅ $kcal kcal ꯁꯤꯖꯤꯟꯅꯔꯝꯒꯅꯤ꯫';
  }

  @override
  String warnFloor(String kcal) {
    return 'ꯑꯦꯞ ꯑꯁꯤꯅ $kcal kcal ꯗꯒꯤ ꯍꯦꯟꯅ ꯅꯦꯝꯕ ꯄꯥꯟꯗꯝ ꯊꯝꯗꯦ꯫ ꯃꯁꯤꯗꯒꯤ ꯍꯦꯟꯅ ꯌꯥꯝꯗꯅ ꯆꯥꯕ ꯍꯥꯢꯕꯁꯤ ꯗꯣꯛꯇꯔ ꯑꯃꯒ ꯂꯣꯌꯅꯅ ꯄ꯭ꯂꯥꯟ ꯇꯧꯒꯗꯕ ꯋꯥꯐꯃꯅꯤ꯫';
  }

  @override
  String get warnDeficit =>
      'ꯃꯁꯤ ꯑꯗꯣꯝꯅ ꯁꯤꯖꯤꯟꯅꯔꯝꯒꯗꯕ ꯆꯥꯡꯗꯒꯤ ꯌꯥꯝꯅ ꯅꯦꯝꯃꯤ꯫ ꯇꯞꯅ ꯇꯧꯕꯅ ꯃꯈꯥ ꯆꯠꯊꯕ ꯍꯦꯟꯅ ꯂꯥꯢ꯫';

  @override
  String get warnUnderweight =>
      'ꯑꯗꯣꯝꯒꯤ ꯑꯔꯨꯝꯕ ꯑꯁꯤ ꯑꯗꯣꯝꯒꯤ ꯑꯋꯥꯡꯕꯒꯤꯗꯃꯛ ꯍꯥꯟꯅꯗꯒꯤ ꯅꯦꯝꯃꯤ꯫ ꯑꯃꯨꯛ ꯍꯦꯟꯅ ꯍꯟꯊꯗ꯭ꯔꯤꯉꯩꯗ ꯆꯥꯅꯕꯤꯗꯨꯅ ꯗꯣꯛꯇꯔ ꯑꯃꯒ ꯋꯥ ꯉꯥꯡꯅꯕꯤꯌꯨ꯫';

  @override
  String get notMedical =>
      'CaloLens ꯅ ꯆꯥꯎꯔꯥꯛꯀꯤ ꯃꯁꯤꯡ ꯄꯤꯢ, ꯂꯥꯌꯦꯡꯒꯤ ꯄꯥꯎꯇꯥꯛ ꯅꯠꯇꯦ꯫ ꯑꯗꯣꯝꯅ ꯃꯤꯔꯣꯟꯂꯕꯗꯤ, ꯅꯥꯔꯕꯗꯤ ꯅꯠꯇ꯭ꯔꯒ ꯆꯥꯕꯒꯤ ꯂꯥꯌꯅꯥ (ꯏꯇꯤꯡ ꯗꯤꯁꯑꯣꯔꯗꯔ) ꯂꯩꯔꯝꯂꯕꯗꯤ, ꯆꯥꯅꯕꯤꯗꯨꯅ ꯍꯥꯟꯅ ꯗꯣꯛꯇꯔ ꯅꯠꯇ꯭ꯔꯒ ꯑꯦꯛꯁꯄꯔꯠ ꯑꯃꯗ ꯍꯪꯕꯤꯌꯨ꯫';

  @override
  String get saveGoal => 'ꯄꯥꯟꯗꯝ ꯁꯦꯚ ꯇꯧꯕꯤꯌꯨ';

  @override
  String get inUse => 'ꯁꯤꯖꯤꯟꯅꯔꯤ';

  @override
  String get offlineNow => 'ꯐꯣꯟ ꯑꯁꯤ ꯈꯛꯇ';

  @override
  String agreeAgain(String provider) {
    return '$provider ꯑꯁꯤꯅ ꯑꯗꯣꯝꯅ ꯑꯃꯨꯛ ꯍꯟꯅ ꯌꯥꯕ ꯐꯥꯎꯕ ꯉꯥꯢꯔꯤ';
  }

  @override
  String get customServer => 'ꯑꯗꯣꯝꯒꯤ ꯁꯔꯚꯔ';

  @override
  String get sarvamNote => 'ꯄꯨꯝꯅꯃꯛ ꯌꯥꯎꯏ, ꯏꯟꯗꯤꯌꯥꯒꯤ ꯂꯣꯟꯁꯤꯡꯒꯤꯗꯃꯛ ꯁꯦꯝꯕꯅꯤ';

  @override
  String get openaiNote => 'ꯐꯣꯇꯣ ꯑꯃꯁꯨꯡ ꯈꯣꯟꯖꯦꯜ, ꯈꯣꯟꯖꯦꯜ ꯊꯣꯛꯅ ꯄꯥꯕ ꯌꯥꯎꯗꯦ';

  @override
  String get anthropicNote => 'ꯐꯣꯇꯣ ꯑꯃꯁꯨꯡ ꯇꯦꯛꯁꯠ, ꯈꯣꯟꯖꯦꯜ ꯌꯥꯎꯗꯦ';

  @override
  String get customNote => 'OpenAI ꯒ ꯆꯨꯅꯕ ꯑꯦꯗ꯭ꯔꯦꯁ ꯑꯃꯍꯦꯛꯇ';

  @override
  String get sarvamData =>
      'ꯐꯣꯇꯣꯒꯤꯗꯃꯛ Sarvam ꯅ ꯆꯂꯥꯢꯕ ꯑꯣꯄꯦꯟ ꯃꯣꯗꯦꯜꯁꯤꯡ ꯁꯤꯖꯤꯟꯅꯩ꯫ AI ꯇ꯭ꯔꯦꯅꯤꯡꯒꯤ ꯃꯇꯥꯡꯗ Sarvam ꯒꯤ ꯗꯣꯀꯨꯃꯦꯟꯇꯁꯤꯡ ꯃꯥꯟꯅꯗꯦ꯫ ꯃꯁꯤꯒꯤ ꯄ꯭ꯔꯥꯏꯚꯦꯁꯤ ꯄꯣꯂꯤꯁꯤꯅ ꯍꯥꯢ, ꯑꯗꯣꯝꯅ ꯌꯥꯗꯦ ꯍꯥꯢꯗ꯭ꯔꯕꯗꯤ ꯀꯟꯇꯦꯟꯠ ꯁꯤꯖꯤꯟꯅꯩ꯫ ꯃꯁꯤꯒꯤ ꯂꯥꯏꯁꯦꯟꯁꯅ ꯍꯥꯢ, ꯑꯗꯣꯝꯅ ꯌꯥꯢ ꯍꯥꯢꯗ꯭ꯔꯕꯗꯤ ꯁꯤꯖꯤꯟꯅꯗꯦ꯫ ꯑꯗꯣꯝꯒꯤ Sarvam ꯑꯦꯀꯥꯎꯟꯠꯇ ꯁꯦꯇꯤꯡ ꯑꯗꯨ ꯌꯦꯡꯁꯤꯟꯕꯤꯌꯨ꯫';

  @override
  String get openaiData =>
      'ꯑꯗꯣꯝꯒꯤ ꯗꯦꯇꯥ ꯀꯌꯥ ꯀꯨꯢꯅ ꯊꯝꯒꯅꯤ ꯑꯃꯁꯨꯡ ꯀꯔꯝꯅ ꯁꯤꯖꯤꯟꯅꯒꯅꯤ ꯍꯥꯢꯕꯁꯤ OpenAI ꯃꯁꯥꯒꯤ ꯔꯨꯜꯁꯤꯡꯅ ꯂꯦꯞꯄꯅꯤ꯫ ꯑꯗꯣꯝꯅ ꯌꯥꯗ꯭ꯔꯤꯉꯩꯗ ꯃꯁꯤꯒꯤ ꯄ꯭ꯔꯥꯏꯚꯦꯁꯤ ꯄꯣꯂꯤꯁꯤ ꯄꯥꯕꯤꯌꯨ꯫';

  @override
  String get anthropicData =>
      'ꯑꯗꯣꯝꯒꯤ ꯗꯦꯇꯥ ꯀꯌꯥ ꯀꯨꯢꯅ ꯊꯝꯒꯅꯤ ꯑꯃꯁꯨꯡ ꯀꯔꯝꯅ ꯁꯤꯖꯤꯟꯅꯒꯅꯤ ꯍꯥꯢꯕꯁꯤ Anthropic ꯃꯁꯥꯒꯤ ꯔꯨꯜꯁꯤꯡꯅ ꯂꯦꯞꯄꯅꯤ꯫ ꯗꯤꯐꯣꯜꯠ ꯃꯣꯗꯦꯜ ꯑꯁꯤꯒꯤꯗꯃꯛ ꯗꯦꯇꯥ ꯅꯨꯃꯤꯠ 30 ꯊꯝꯕ ꯃꯊꯧ ꯇꯥꯢ꯫ ꯑꯗꯣꯝꯅ ꯌꯥꯗ꯭ꯔꯤꯉꯩꯗ ꯃꯁꯤꯒꯤ ꯄ꯭ꯔꯥꯏꯚꯦꯁꯤ ꯄꯣꯂꯤꯁꯤ ꯄꯥꯕꯤꯌꯨ꯫';

  @override
  String get customData =>
      'ꯁꯔꯚꯔ ꯑꯁꯤ ꯆꯂꯥꯢꯕ ꯃꯤꯑꯣꯢ ꯑꯗꯨꯅ ꯑꯗꯣꯝꯅ ꯊꯥꯕ ꯑꯗꯨ ꯄꯥꯕ ꯉꯝꯃꯤ꯫ ꯑꯗꯣꯝꯅ ꯊꯥꯖꯕ ꯁꯔꯚꯔ ꯈꯛꯇ ꯁꯤꯖꯤꯟꯅꯕꯤꯌꯨ꯫';

  @override
  String get sendsPhoto =>
      'ꯑꯗꯣꯝꯅ ꯌꯦꯡꯍꯟꯅꯕ ꯈꯟꯕ ꯆꯥꯛꯀꯤ ꯐꯣꯇꯣꯁꯤꯡ, ꯑꯄꯤꯛꯄ ꯑꯣꯢꯍꯟꯂꯕ ꯑꯃꯁꯨꯡ ꯂꯣꯀꯦꯁꯟ ꯌꯥꯎꯗꯕ';

  @override
  String get sendsVoice =>
      'ꯈꯣꯟꯖꯦꯜ ꯔꯦꯀꯣꯔꯗꯤꯡꯁꯤꯡ, ꯊꯥꯔꯕ ꯃꯇꯨꯡꯗ ꯐꯣꯟ ꯑꯁꯤꯅ ꯈꯨꯗꯛꯇ ꯗꯤꯂꯤꯠ ꯇꯧꯢ';

  @override
  String get sendsNumbers =>
      'ꯑꯗꯣꯝꯅ ꯇꯥꯏꯞ ꯇꯧꯕ ꯑꯃꯁꯨꯡ ꯑꯗꯣꯝꯅ ꯈ꯭ꯋꯥꯢꯗꯒꯤ ꯌꯥꯝꯅ ꯆꯥꯕ ꯆꯤꯟꯖꯥꯛ꯫ ꯁꯝꯃꯔꯤꯒꯤꯗꯃꯛ: ꯁꯦꯚ ꯇꯧꯔꯕ ꯆꯥꯛ, ꯅꯨꯃꯤꯠ ꯑꯗꯨꯒꯤ ꯑꯄꯨꯟꯕ ꯃꯁꯤꯡ ꯑꯃꯁꯨꯡ ꯑꯗꯣꯝꯒꯤ ꯄꯥꯟꯗꯝ';

  @override
  String get neverSends => 'ꯑꯗꯣꯝꯒꯤ ꯑꯔꯨꯝꯕ ꯅꯠꯇ꯭ꯔꯒ ꯑꯇꯩ ꯅꯨꯃꯤꯠꯀꯤ ꯆꯥꯛ ꯀꯩꯗꯧꯉꯩꯗꯁꯨ ꯊꯥꯗꯦ';

  @override
  String get getKey => 'API ꯀꯤ ꯂꯧꯕꯤꯌꯨ';

  @override
  String get readPrivacyPolicy => 'ꯄ꯭ꯔꯥꯏꯚꯦꯁꯤ ꯄꯣꯂꯤꯁꯤ';

  @override
  String get serverAddress => 'ꯁꯔꯚꯔꯒꯤ ꯑꯦꯗ꯭ꯔꯦꯁ';

  @override
  String get apiKey => 'API ꯀꯤ';

  @override
  String get apiKeyOptional => 'API ꯀꯤ, ꯂꯩꯔꯕꯗꯤ';

  @override
  String get keySaved => 'API ꯀꯤ ꯑꯃ ꯁꯦꯚ ꯇꯧꯔꯦ꯫ ꯃꯁꯤ ꯊꯝꯅꯕ ꯀꯔꯤꯃꯠꯇ ꯏꯕꯤꯒꯅꯨ꯫';

  @override
  String get keyStored =>
      'ꯐꯣꯟ ꯑꯁꯤꯒꯤ ꯁꯤꯀ꯭ꯌꯣꯔ ꯁ꯭ꯇꯣꯔꯦꯖ ꯈꯛꯇꯗ ꯊꯝꯃꯤ꯫ ꯁꯤꯖꯤꯟꯅꯕꯒꯤ ꯄꯩꯁꯥ ꯑꯗꯣꯝꯒꯤ AI ꯁꯔꯚꯤꯁꯅ ꯂꯧꯢ꯫';

  @override
  String get jobPhoto => 'ꯐꯣꯇꯣ';

  @override
  String get jobText => 'ꯋꯥꯍꯩ';

  @override
  String get jobPhotoDecision => 'ꯐꯣꯇꯣꯗꯒꯤ ꯈꯟꯕ';

  @override
  String get jobTextDecision => 'ꯋꯥꯍꯩꯗꯒꯤ ꯈꯟꯕ';

  @override
  String get jobSummary => 'ꯁꯝꯃꯔꯤ';

  @override
  String get jobSpeech => 'ꯈꯣꯟꯖꯦꯜ ꯇꯦꯛꯁꯇ ꯑꯣꯟꯊꯣꯛꯄ';

  @override
  String get jobVoice => 'ꯈꯣꯟꯖꯦꯜ ꯊꯣꯛꯅ ꯄꯥꯕ';

  @override
  String get adultConfirm => 'ꯑꯩ ꯆꯍꯤ 18 ꯅꯠꯇ꯭ꯔꯒ ꯃꯗꯨꯗꯒꯤ ꯍꯦꯟꯅ ꯁꯨꯔꯦ';

  @override
  String consent(String provider) {
    return 'ꯗꯦꯇꯥ ꯑꯁꯤ $provider ꯑꯁꯤꯗ ꯊꯥꯕ ꯑꯩꯅ ꯌꯥꯔꯦ';
  }

  @override
  String get httpsNeeded => 'https:// ꯅ ꯍꯧꯕ ꯑꯦꯗ꯭ꯔꯦꯁ ꯑꯃ ꯏꯕꯤꯌꯨ';

  @override
  String get modelNeeded => 'ꯁꯔꯚꯔ ꯑꯁꯤꯅ ꯂꯤꯁꯠ ꯄꯤꯗꯦ꯫ ꯃꯣꯗꯦꯜ ꯑꯃꯒꯤ ꯃꯃꯤꯡ ꯏꯕꯤꯌꯨ꯫';

  @override
  String get keyNeeded => 'ꯑꯗꯣꯝꯒꯤ API ꯀꯤ ꯏꯕꯤꯌꯨ꯫';

  @override
  String get checkingKey => 'API ꯀꯤ ꯌꯦꯡꯁꯤꯜꯂꯤ';

  @override
  String get checkAndUse => 'API ꯀꯤ ꯌꯦꯡꯁꯤꯟꯗꯨꯅ ꯁꯤꯖꯤꯟꯅꯕꯤꯌꯨ';

  @override
  String providerReady(String provider) {
    return '$provider ꯁꯤꯖꯤꯟꯅꯕ ꯌꯥꯔꯦ';
  }

  @override
  String get keyRemoved => 'API ꯀꯤ ꯐꯣꯟ ꯑꯁꯤꯗꯒꯤ ꯂꯧꯊꯣꯛꯂꯦ';

  @override
  String get removeKey => 'API ꯀꯤ ꯑꯃꯁꯨꯡ ꯑꯌꯥꯕ ꯂꯧꯊꯣꯛꯄꯤꯌꯨ';

  @override
  String errorAuth(String provider) {
    return '$provider ꯑꯁꯤꯅ API ꯀꯤ ꯑꯁꯤ ꯌꯥꯈꯤꯗꯦ꯫ ꯃꯁꯤ ꯃꯄꯨꯡ ꯐꯥꯕꯔ ꯑꯃꯁꯨꯡ ꯍꯧꯖꯤꯛꯁꯨ ꯁꯤꯖꯤꯟꯅꯕ ꯌꯥꯕꯔ ꯌꯦꯡꯁꯤꯟꯕꯤꯌꯨ꯫';
  }

  @override
  String errorPayment(String provider) {
    return 'ꯑꯗꯣꯝꯒꯤ $provider ꯑꯦꯀꯥꯎꯟꯠꯇ ꯀ꯭ꯔꯦꯗꯤꯠ ꯂꯣꯢꯔꯦ꯫';
  }

  @override
  String errorRateLimited(String provider) {
    return 'ꯑꯗꯣꯝꯒꯤ ꯑꯦꯀꯥꯎꯟꯠꯇꯒꯤ $provider ꯑꯁꯤꯗ ꯔꯤꯀ꯭ꯋꯦꯁꯠ ꯌꯥꯝꯅ ꯂꯥꯛꯂꯤ꯫ ꯃꯤꯅꯤꯠ 1 ꯉꯥꯢꯗꯨꯅ ꯑꯃꯨꯛ ꯍꯟꯅ ꯍꯣꯠꯅꯕꯤꯌꯨ꯫';
  }

  @override
  String errorModel(String provider) {
    return 'ꯑꯦꯞ ꯑꯁꯤꯗ ꯈꯟꯈ꯭ꯔꯕ ꯃꯣꯗꯦꯜ ꯑꯁꯤ $provider ꯑꯁꯤꯅ ꯈꯪꯗꯦ꯫ ꯑꯇꯣꯞꯄ ꯑꯃ ꯈꯟꯕꯤꯌꯨ꯫';
  }

  @override
  String errorRefused(String provider) {
    return '$provider ꯑꯁꯤꯅ ꯄꯥꯎꯈꯨꯝ ꯄꯤꯕ ꯌꯥꯈꯤꯗꯦ꯫ ꯑꯇꯣꯞꯄ ꯃꯑꯣꯡ ꯑꯃꯗ ꯍꯣꯠꯅꯕꯤꯌꯨ꯫';
  }

  @override
  String get errorTooLarge =>
      'ꯃꯁꯤ ꯌꯥꯝꯅ ꯆꯥꯎꯕꯅ ꯊꯥꯕ ꯉꯝꯗꯦ꯫ ꯍꯦꯟꯅ ꯑꯄꯤꯛꯄ ꯐꯣꯇꯣ ꯑꯃ ꯍꯣꯠꯅꯕꯤꯌꯨ꯫';

  @override
  String errorNetwork(String provider) {
    return '$provider ꯑꯁꯤꯒ ꯀꯅꯦꯛꯠ ꯇꯧꯕ ꯉꯝꯈꯤꯗꯦ꯫ ꯑꯗꯣꯝꯒꯤ ꯏꯟꯇꯔꯅꯦꯠ ꯌꯦꯡꯁꯤꯟꯕꯤꯌꯨ꯫';
  }

  @override
  String errorTimeout(String provider) {
    return '$provider ꯑꯁꯤꯅ ꯄꯥꯎꯈꯨꯝ ꯄꯤꯕꯗ ꯃꯇꯝ ꯌꯥꯝꯅ ꯆꯪꯂꯦ꯫ ꯑꯃꯨꯛ ꯍꯟꯅ ꯍꯣꯠꯅꯕꯤꯌꯨ꯫';
  }

  @override
  String get errorNoSpeech =>
      'ꯐꯣꯟ ꯑꯗꯨ ꯍꯦꯟꯅ ꯅꯛꯅ ꯄꯥꯢꯗꯨꯅ ꯑꯃꯨꯛ ꯍꯟꯅ ꯍꯣꯠꯅꯕꯤꯌꯨ, ꯅꯠꯇ꯭ꯔꯒ ꯑꯗꯣꯝꯒꯤ ꯆꯥꯛ ꯇꯥꯏꯞ ꯇꯧꯕꯤꯌꯨ꯫';

  @override
  String errorBadResponse(String provider) {
    return '$provider ꯑꯁꯤꯅ ꯄꯤꯕ ꯄꯥꯎꯈꯨꯝ ꯑꯗꯨ ꯑꯦꯞ ꯑꯁꯤꯅ ꯁꯤꯖꯤꯟꯅꯕ ꯉꯝꯈꯤꯗꯦ꯫ ꯑꯃꯨꯛ ꯍꯟꯅ ꯍꯣꯠꯅꯕꯤꯌꯨ꯫';
  }

  @override
  String errorServer(String provider) {
    return '$provider ꯑꯁꯤꯗ ꯍꯧꯖꯤꯛ ꯄ꯭ꯔꯣꯕ꯭ꯂꯦꯝ ꯑꯃ ꯂꯩ꯫ ꯃꯇꯨꯡꯗ ꯑꯃꯨꯛ ꯍꯟꯅ ꯍꯣꯠꯅꯕꯤꯌꯨ꯫';
  }

  @override
  String get errorNotFood => 'AI ꯅ ꯆꯤꯟꯖꯥꯛ ꯑꯁꯤ ꯈꯪꯗꯦ꯫ ꯑꯗꯣꯝꯅ ꯍꯥꯞꯆꯤꯟꯕꯤꯌꯨ꯫';

  @override
  String get errorCancelled => 'ꯂꯦꯞꯂꯦ꯫';

  @override
  String get backupTitle => 'ꯕꯦꯀꯑꯞ';

  @override
  String get backupIntro => 'ꯐꯥꯏꯜ ꯑꯃ, ꯁꯦꯐ ꯑꯣꯢꯅ ꯊꯝꯅꯕ ꯅꯠꯇ꯭ꯔꯒ ꯑꯅꯧꯕ ꯐꯣꯟ ꯑꯃꯗ ꯄꯨꯅꯕ꯫';

  @override
  String get passphrase => 'ꯄꯥꯁꯋꯥꯔꯗ';

  @override
  String get passphraseAgain => 'ꯃꯗꯨꯃꯛ ꯑꯃꯨꯛ ꯍꯟꯅ';

  @override
  String passphraseShort(int count) {
    return 'ꯌꯥꯝꯗ꯭ꯔꯕꯗ ꯃꯌꯦꯛ $count ꯁꯤꯖꯤꯟꯅꯕꯤꯌꯨ꯫';
  }

  @override
  String get passphraseMismatch => 'ꯄꯥꯁꯋꯥꯔꯗ ꯑꯅꯤ ꯑꯁꯤ ꯃꯥꯟꯅꯗꯦ꯫';

  @override
  String get passphraseNeeded => 'ꯕꯦꯀꯑꯞ ꯑꯁꯤꯒꯤ ꯄꯥꯁꯋꯥꯔꯗ ꯏꯕꯤꯌꯨ꯫';

  @override
  String get passphraseWarning =>
      'ꯃꯥꯡꯈ꯭ꯔꯕ ꯄꯥꯁꯋꯥꯔꯗ ꯀꯅꯥꯅꯁꯨ ꯍꯟꯅ ꯐꯪꯍꯟꯕ ꯉꯝꯗꯦ꯫ ꯁꯦꯐ ꯑꯣꯢꯕ ꯃꯐꯝ ꯑꯃꯗ ꯏꯗꯨꯅ ꯊꯝꯕꯤꯌꯨ꯫';

  @override
  String get showPassphrase => 'ꯄꯥꯁꯋꯥꯔꯗ ꯎꯠꯄꯤꯌꯨ';

  @override
  String get hidePassphrase => 'ꯄꯥꯁꯋꯥꯔꯗ ꯂꯣꯠꯄꯤꯌꯨ';

  @override
  String get createBackup => 'ꯐꯥꯏꯜ ꯁꯦꯚ ꯇꯧꯕꯤꯌꯨ';

  @override
  String get restoreBackup => 'ꯔꯤꯁ꯭ꯇꯣꯔ ꯇꯧꯕꯤꯌꯨ';

  @override
  String get backupNotABackup =>
      'ꯃꯁꯤ CaloLens ꯀꯤ ꯕꯦꯀꯑꯞ ꯅꯠꯇꯦ꯫ ꯑꯇꯣꯞꯄ ꯐꯥꯏꯜ ꯑꯃ ꯈꯟꯕꯤꯌꯨ꯫';

  @override
  String get backupTooNew =>
      'ꯕꯦꯀꯑꯞ ꯑꯁꯤ ꯍꯦꯟꯅ ꯑꯅꯧꯕ ꯚꯔꯖꯟꯗꯒꯤꯅꯤ꯫ ꯍꯥꯟꯅ CaloLens ꯑꯞꯗꯦꯠ ꯇꯧꯕꯤꯌꯨ꯫';

  @override
  String get backupWrongPassphrase =>
      'ꯄꯥꯁꯋꯥꯔꯗ ꯑꯁꯤ ꯆꯨꯝꯗꯦ, ꯅꯠꯇ꯭ꯔꯒ ꯐꯥꯏꯜ ꯑꯁꯤ ꯍꯣꯡꯈ꯭ꯔꯦ꯫';

  @override
  String get backupDamaged => 'ꯕꯦꯀꯑꯞ ꯑꯁꯤ ꯁꯣꯛꯂꯦ꯫ ꯀꯔꯤꯃꯠꯇ ꯍꯣꯡꯈꯤꯗꯦ꯫';

  @override
  String get summaries => 'ꯁꯝꯃꯔꯤ';

  @override
  String get aiSummaries => 'AI ꯁꯝꯃꯔꯤ';

  @override
  String get aiSummariesNote =>
      'ꯑꯗꯣꯝꯅ ꯀꯟꯐꯔꯝ ꯇꯧꯔꯕ ꯃꯁꯤꯡꯁꯤꯡꯗꯒꯤ ꯑꯗꯣꯝꯒꯤ AI ꯁꯔꯚꯤꯁꯅ ꯏꯕꯅꯤ';

  @override
  String get summaryLanguage => 'ꯁꯝꯃꯔꯤꯒꯤ ꯂꯣꯟ';

  @override
  String get foodISeeMost => 'ꯑꯩꯅ ꯈ꯭ꯋꯥꯢꯗꯒꯤ ꯌꯥꯝꯅ ꯆꯥꯕ ꯆꯤꯟꯖꯥꯛ';

  @override
  String get southIndian => 'ꯈꯥ ꯏꯟꯗꯤꯌꯥꯒꯤ';

  @override
  String get northIndian => 'ꯑꯋꯥꯡ ꯏꯟꯗꯤꯌꯥꯒꯤ';

  @override
  String get privacyAndNumbers => 'ꯄ꯭ꯔꯥꯏꯚꯦꯁꯤ ꯑꯃꯁꯨꯡ ꯃꯁꯤꯡ';

  @override
  String get hideNumbers => 'ꯃꯁꯤꯡꯁꯤꯡ ꯂꯣꯠꯄ';

  @override
  String get hideNumbersNote => 'ꯀꯦꯂꯣꯔꯤ ꯎꯗꯅ ꯑꯗꯣꯝꯅ ꯆꯥꯕ ꯏꯁꯤꯟꯕꯤꯌꯨ';

  @override
  String get keepPhotos => 'ꯆꯥꯛꯀꯤ ꯐꯣꯇꯣ ꯊꯝꯕ';

  @override
  String get keepPhotosNote => 'ꯐꯣꯟ ꯑꯁꯤ ꯈꯛꯇꯗꯅꯤ꯫ ꯑꯗꯣꯝꯅ ꯑꯃꯃꯝ ꯗꯤꯂꯤꯠ ꯇꯧꯕ ꯌꯥꯢ꯫';

  @override
  String get barcodeLookup => 'ꯄꯦꯀꯦꯠꯀꯤ ꯆꯤꯟꯖꯥꯛ ꯑꯣꯟꯂꯥꯏꯟꯗ ꯊꯤꯕ';

  @override
  String get barcodeLookupNote =>
      'ꯕꯥꯔꯀꯣꯗꯀꯤ ꯃꯁꯤꯡ, ꯅꯠꯇ꯭ꯔꯒ ꯑꯗꯣꯝꯅ ꯊꯤꯕ ꯋꯥꯍꯩ, Open Food Facts ꯇ ꯊꯥꯢ';

  @override
  String get dataTitle => 'ꯗꯦꯇꯥ';

  @override
  String get aiActivity => 'AI ꯗ ꯀꯔꯤ ꯊꯥꯈꯤꯕꯒꯦ';

  @override
  String get privacyIntro =>
      'ꯂꯤꯁꯠ ꯑꯁꯤ ꯑꯗꯣꯝꯒꯤ ꯐꯣꯟꯗ ꯂꯩ꯫ ꯐꯣꯇꯣ ꯑꯃꯁꯨꯡ ꯔꯦꯀꯣꯔꯗꯤꯡ ꯃꯁꯤꯗ ꯊꯝꯗꯦ꯫';

  @override
  String get nothingSent => 'ꯂꯤꯁꯠ ꯑꯁꯤ ꯑꯍꯥꯡꯕꯅꯤ꯫';

  @override
  String requests(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ꯔꯤꯀ꯭ꯋꯦꯁꯠ $count',
      one: 'ꯔꯤꯀ꯭ꯋꯦꯁꯠ $count',
    );
    return '$_temp0';
  }

  @override
  String get latestRequests => 'ꯈ꯭ꯋꯥꯢꯗꯒꯤ ꯑꯅꯧꯕ ꯔꯤꯀ꯭ꯋꯦꯁꯠ';

  @override
  String get failed => 'ꯃꯥꯏ ꯄꯥꯛꯇꯦ';

  @override
  String get kindPhoto => 'ꯆꯥꯛ ꯑꯃꯒꯤ ꯐꯣꯇꯣ';

  @override
  String get kindText => 'ꯇꯥꯏꯞ ꯇꯧꯕ ꯅꯠꯇ꯭ꯔꯒ ꯉꯥꯡꯕ ꯋꯥꯍꯩ';

  @override
  String get kindDecide => 'ꯆꯥꯛ ꯑꯃꯒꯤ ꯃꯔꯃꯗ ꯋꯥꯍꯪ';

  @override
  String get kindSummary => 'ꯁꯝꯃꯔꯤꯒꯤꯗꯃꯛ ꯆꯥꯛꯀꯤ ꯃꯁꯤꯡ';

  @override
  String get kindSpeech => 'ꯈꯣꯟꯖꯦꯜ ꯔꯦꯀꯣꯔꯗꯤꯡ';

  @override
  String get kindVoice => 'ꯈꯣꯟꯖꯦꯜ ꯊꯣꯛꯅ ꯄꯥꯅꯕ ꯁꯝꯃꯔꯤꯒꯤ ꯋꯥꯍꯩ';

  @override
  String get kindEstimate => 'ꯆꯤꯟꯖꯥꯛ ꯑꯃꯒꯤ ꯃꯃꯤꯡ';

  @override
  String get deleteHistory => 'ꯍꯤꯁ꯭ꯇꯣꯔꯤ ꯑꯁꯤ ꯗꯤꯂꯤꯠ ꯇꯧꯕꯤꯌꯨ';

  @override
  String get deleteHistoryBody =>
      'ꯃꯁꯤ ꯗꯤꯂꯤꯠ ꯇꯧꯕꯅ AI ꯁꯔꯚꯤꯁꯅ ꯊꯝꯂꯝꯕ ꯌꯥꯕ ꯗꯦꯇꯥꯗꯤ ꯗꯤꯂꯤꯠ ꯇꯧꯗꯦ꯫';

  @override
  String get sourcesTitle => 'ꯗꯦꯇꯥ ꯑꯃꯁꯨꯡ ꯂꯥꯏꯁꯦꯟꯁ';

  @override
  String get usdaBody =>
      'ꯕꯦꯁꯤꯛ ꯆꯤꯟꯖꯥꯛ ꯀꯌꯥ ꯑꯃꯒꯤ ꯗꯦꯇꯥ ꯑꯃꯦꯔꯤꯀꯥꯒꯤ ꯂꯧꯎ ꯁꯤꯡꯎ ꯗꯤꯄꯥꯔꯠꯃꯦꯟꯠꯇꯒꯤ (USDA) ꯂꯥꯛꯄꯅꯤ꯫ ꯗꯦꯇꯥ ꯑꯁꯤ ꯄꯕ꯭ꯂꯤꯛ ꯗꯣꯃꯦꯟꯗ (CC0) ꯂꯩ꯫ USDA ꯅ ꯑꯦꯞ ꯑꯁꯤꯕꯨ ꯁꯧꯒꯠꯇꯦ꯫';

  @override
  String get recipesTitle => 'CaloLens ꯀꯤ ꯔꯦꯁꯤꯄꯤ';

  @override
  String get recipesBody =>
      'ꯏꯟꯗꯤꯌꯥꯒꯤ ꯊꯣꯡꯂꯕ ꯆꯤꯟꯖꯥꯛꯁꯤꯡ ꯑꯁꯤ ꯑꯩꯈꯣꯌꯒꯤ ꯔꯦꯁꯤꯄꯤ ꯑꯃꯁꯨꯡ USDA ꯑꯃꯁꯨꯡ UK ꯒꯤ ꯗꯦꯇꯥꯒꯤ ꯏꯟꯒ꯭ꯔꯦꯗꯤꯌꯟꯇꯁꯤꯡꯗꯒꯤ ꯍꯤꯁꯥꯕ ꯇꯧꯕꯅꯤ꯫ ꯃꯁꯤ ꯑꯍꯥꯟꯕ ꯗ꯭ꯔꯥꯐꯠꯅꯤ, ꯍꯧꯖꯤꯛ ꯐꯥꯎꯕ ꯀꯅꯥꯅꯁꯨ ꯑꯔꯨꯝꯕ ꯑꯣꯟꯗꯨꯅ ꯌꯦꯡꯁꯤꯟꯗ꯭ꯔꯤ꯫ ꯑꯗꯣꯝꯅ ꯊꯣꯡꯕ ꯑꯗꯨ ꯌꯥꯝꯅ ꯈꯦꯟꯅꯕ ꯌꯥꯢ, ꯃꯔꯨꯑꯣꯢꯅ ꯊꯥꯎꯗ꯫';

  @override
  String get offBody =>
      'ꯄꯦꯀꯦꯠꯀꯤ ꯆꯤꯟꯖꯥꯛꯁꯤꯡ Open Food Facts ꯑꯃꯁꯨꯡ ꯃꯁꯤꯒꯤ ꯚꯣꯂꯟꯇꯤꯌꯔꯁꯤꯡꯗꯒꯤ Open Database License (ODbL) ꯒꯤ ꯃꯈꯥꯗ ꯂꯥꯛꯄꯅꯤ꯫ ꯃꯗꯨ ꯑꯇꯩ ꯆꯤꯟꯖꯥꯛꯁꯤꯡꯗꯒꯤ ꯇꯣꯉꯥꯟꯅ ꯊꯝꯃꯤ꯫';

  @override
  String get rangesTitle => 'ꯀꯦꯂꯣꯔꯤꯒꯤ ꯔꯦꯟꯖꯒꯤ ꯃꯔꯃꯗ';

  @override
  String get rangesBody =>
      'ꯆꯥꯛ ꯑꯃ ꯌꯦꯡꯁꯤꯟꯕꯗ ꯑꯗꯣꯝꯅ ꯎꯕ ꯔꯦꯟꯖ ꯑꯁꯤ ꯑꯩꯈꯣꯌꯅ ꯈꯟꯗꯨꯅ ꯂꯧꯕꯅꯤ, ꯆꯥꯡ ꯌꯦꯡꯗꯨꯅ ꯐꯪꯕ ꯑꯁꯣꯢꯕ ꯅꯠꯇꯦ: ꯑꯔꯨꯝꯕ ꯑꯣꯟꯂꯕ ꯆꯤꯟꯖꯥꯛꯇ ꯆꯥꯎꯔꯥꯛꯅ 10%, ꯌꯨꯝꯒꯤ ꯆꯥꯡꯗ 20%, ꯇꯥꯏꯞ ꯇꯧꯕ ꯅꯠꯇ꯭ꯔꯒ ꯉꯥꯡꯕ ꯆꯥꯡꯗ 25% ꯑꯃꯁꯨꯡ ꯐꯣꯇꯣꯗ 35%꯫';

  @override
  String databaseVersion(String version) {
    return 'ꯆꯤꯟꯖꯥꯛꯀꯤ ꯗꯦꯇꯥꯕꯦꯖ $version';
  }

  @override
  String get softwareLicences => 'ꯁꯣꯐꯠꯋꯦꯔꯒꯤ ꯂꯥꯏꯁꯦꯟꯁ';

  @override
  String get legalese => 'AGPL-3.0 ꯂꯥꯏꯁꯦꯟꯁꯀꯤ ꯃꯈꯥꯗ ꯂꯩꯕ ꯐ꯭ꯔꯤ ꯁꯣꯐꯠꯋꯦꯔꯅꯤ꯫';

  @override
  String get welcomeBody =>
      'ꯏꯟꯗꯤꯌꯥꯒꯤ ꯑꯃꯁꯨꯡ ꯑꯇꯩ ꯆꯥꯛꯁꯤꯡꯒꯤ ꯀꯦꯂꯣꯔꯤ, ꯐꯣꯟ ꯑꯁꯤꯗ ꯏꯅꯀ꯭ꯔꯤꯞꯇ ꯇꯧꯗꯨꯅ ꯊꯝꯃꯤ꯫ ꯑꯦꯀꯥꯎꯟꯠ ꯂꯩꯇꯦ, CaloLens ꯁꯔꯚꯔ ꯂꯩꯇꯦ꯫';

  @override
  String get quickMatch => 'ꯊꯨꯅ ꯊꯤꯕ';

  @override
  String get quickMatchBody =>
      'ꯐꯣꯟ ꯑꯁꯤꯗ ꯐꯣꯇꯣ ꯑꯃꯗꯒꯤ ꯆꯤꯟꯖꯥꯛꯀꯤ ꯃꯃꯤꯡ ꯇꯥꯛꯀꯅꯤ, AI ꯁꯔꯚꯤꯁ ꯌꯥꯎꯗꯅ ꯑꯃꯁꯨꯡ ꯏꯟꯇꯔꯅꯦꯠ ꯌꯥꯎꯗꯅ꯫ ꯑꯆꯨꯝꯕ ꯑꯗꯨ ꯑꯃꯁꯨꯡ ꯆꯥꯡ ꯑꯗꯣꯝꯅ ꯈꯟꯕꯤꯌꯨ꯫';

  @override
  String get quickMatchAskBody =>
      'ꯐꯥꯏꯜ ꯑꯁꯤ Hugging Face ꯇꯒꯤ ꯂꯥꯛꯄꯅꯤ ꯑꯃꯁꯨꯡ ꯑꯗꯣꯝꯒꯤ ꯐꯣꯟꯗꯁꯨ ꯆꯥꯎꯕ ꯃꯥꯟꯅꯕ ꯃꯐꯝ ꯂꯧꯢ꯫ ꯑꯗꯣꯝꯒꯤ ꯗꯦꯇꯥ ꯌꯥꯝꯗ꯭ꯔꯕꯗꯤ Wi-Fi ꯁꯤꯖꯤꯟꯅꯕꯤꯌꯨ꯫';

  @override
  String get quickMatchFailed =>
      'ꯗꯥꯎꯅꯂꯣꯗ ꯂꯦꯞꯈ꯭ꯔꯦ꯫ ꯑꯗꯣꯝꯒꯤ ꯏꯟꯇꯔꯅꯦꯠ ꯌꯦꯡꯁꯤꯟꯕꯤꯌꯨ, ꯑꯗꯨꯒ ꯂꯦꯞꯈꯤꯕ ꯃꯐꯝ ꯑꯗꯨꯗꯒꯤ ꯃꯈꯥ ꯆꯠꯊꯕꯤꯌꯨ꯫';

  @override
  String quickMatchRemove(int mb) {
    return 'ꯂꯧꯊꯣꯛꯄꯤꯌꯨ ($mb MB)';
  }

  @override
  String get quickMatchUse => 'ꯐꯣꯟ ꯑꯁꯤꯗ ꯊꯤꯕꯤꯌꯨ';

  @override
  String get quickMatchPick => 'ꯃꯁꯤ ꯀꯔꯝꯕꯅꯣ?';

  @override
  String get quickMatchBroken =>
      'ꯊꯨꯅ ꯊꯤꯕ ꯑꯁꯤ ꯐꯣꯟ ꯑꯁꯤꯗ ꯃꯥꯏ ꯄꯥꯛꯈꯤꯗꯦ꯫ ꯃꯗꯨꯒꯤ ꯃꯍꯨꯠꯇ ꯆꯤꯟꯖꯥꯛ ꯑꯗꯨ ꯊꯤꯕꯤꯌꯨ꯫';

  @override
  String get textSource =>
      'ꯅ꯭ꯌꯨꯇ꯭ꯔꯤꯁꯟ ꯇꯦꯕꯜꯁꯤꯡ PaddlePaddle ꯒꯤ PP-OCRv6 ꯅ ꯄꯥꯢ, Apache 2.0 ꯂꯥꯏꯁꯦꯟꯁꯀꯤ ꯃꯈꯥꯗ꯫ CaloLens ꯅ ꯃꯁꯤ ꯐꯣꯟꯒꯤꯗꯃꯛ ꯑꯣꯟꯊꯣꯛꯄꯅꯤ꯫';

  @override
  String get quickMatchSource =>
      'ꯐꯣꯇꯣꯗꯒꯤ ꯃꯃꯤꯡ ꯇꯥꯛꯄꯗ Google ꯒꯤ SigLIP 2 ꯁꯤꯖꯤꯟꯅꯩ, ꯃꯁꯤ litert-community ꯅ ꯐꯣꯟꯒꯤꯗꯃꯛ ꯑꯣꯟꯊꯣꯛꯄꯅꯤ, Apache 2.0 ꯂꯥꯏꯁꯦꯟꯁꯀꯤ ꯃꯈꯥꯗ꯫';

  @override
  String downloaded(int percent, int mb) {
    return '$mb MB ꯒꯤ $percent%';
  }

  @override
  String get startFailedTitle => 'ꯑꯗꯣꯝꯒꯤ ꯗꯥꯌꯔꯤ ꯍꯥꯡꯗꯣꯛꯄ ꯉꯝꯈꯤꯗꯦ';

  @override
  String get startFailed =>
      'ꯑꯦꯞ ꯑꯁꯤꯒꯤ ꯗꯦꯇꯥ ꯍꯥꯡꯗꯣꯛꯄꯗ ꯑꯁꯣꯢꯕ ꯑꯃ ꯊꯣꯛꯈ꯭ꯔꯦ꯫ ꯑꯗꯣꯝꯒꯤ ꯗꯥꯌꯔꯤ ꯍꯣꯡꯈꯤꯗꯦ꯫';

  @override
  String get startKeyLost =>
      'ꯑꯗꯣꯝꯒꯤ ꯗꯥꯌꯔꯤ ꯍꯥꯡꯗꯣꯛꯄ ꯗꯤꯖꯤꯇꯦꯜ ꯀꯤ ꯑꯗꯨ ꯂꯩꯇꯦ ꯅꯠꯇ꯭ꯔꯒ ꯆꯨꯅꯗꯦ꯫ ꯐꯣꯟ ꯔꯤꯁ꯭ꯇꯥꯔꯠ ꯇꯧꯕꯅ ꯃꯇꯝ ꯈꯔꯗ ꯃꯇꯦꯡ ꯄꯥꯡꯉꯤ꯫ ꯑꯗꯣꯝꯒꯤ ꯗꯥꯌꯔꯤ ꯐꯥꯏꯜ ꯍꯣꯡꯈꯤꯗꯦ꯫';

  @override
  String get startOver => 'ꯑꯅꯧꯕ ꯗꯥꯌꯔꯤ ꯍꯧꯕꯤꯌꯨ';

  @override
  String get startOverTitle => 'ꯑꯅꯧꯕ ꯗꯥꯌꯔꯤ ꯍꯧꯒꯗ꯭ꯔꯥ?';

  @override
  String get startOverBody =>
      'ꯑꯔꯤꯕ ꯗꯥꯌꯔꯤ ꯑꯗꯨ ꯇꯣꯉꯥꯟꯅ ꯊꯝꯒꯅꯤ, ꯗꯤꯂꯤꯠ ꯇꯧꯔꯣꯢ, ꯑꯗꯨꯕꯨ ꯑꯦꯞ ꯑꯁꯤꯅ ꯃꯗꯨ ꯄꯥꯕ ꯉꯝꯂꯔꯣꯢ꯫ ꯕꯦꯀꯑꯞ ꯐꯥꯏꯜ ꯂꯩꯔꯕꯗꯤ, ꯃꯗꯨ ꯑꯅꯧꯕ ꯗꯥꯌꯔꯤꯗ ꯔꯤꯁ꯭ꯇꯣꯔ ꯇꯧꯕ ꯌꯥꯢ꯫';

  @override
  String get addAgain => 'ꯑꯃꯨꯛ ꯍꯟꯅ ꯍꯥꯞꯆꯤꯟꯕꯤꯌꯨ';

  @override
  String addedMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ꯆꯤꯟꯖꯥꯛ $count ꯍꯥꯞꯆꯤꯜꯂꯦ',
      one: 'ꯆꯤꯟꯖꯥꯛ $count ꯍꯥꯞꯆꯤꯜꯂꯦ',
    );
    return '$_temp0';
  }

  @override
  String addTo(String slot) {
    return '$slot ꯑꯁꯤꯗ ꯍꯥꯞꯆꯤꯟꯕꯤꯌꯨ';
  }

  @override
  String chosen(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ꯆꯤꯟꯖꯥꯛ $count',
      one: 'ꯆꯤꯟꯖꯥꯛ $count',
    );
    return '$_temp0';
  }

  @override
  String lessOf(String food) {
    return '$food ꯍꯟꯊꯕꯤꯌꯨ';
  }

  @override
  String moreOf(String food) {
    return '$food ꯍꯦꯟꯒꯠꯄꯤꯌꯨ';
  }

  @override
  String quickAdd(String food) {
    return '$food ꯍꯥꯞꯆꯤꯟꯕꯤꯌꯨ';
  }

  @override
  String quickRemove(String food) {
    return '$food ꯂꯧꯊꯣꯛꯄꯤꯌꯨ';
  }

  @override
  String get chooseDay => 'ꯅꯨꯃꯤꯠ ꯑꯃ ꯈꯟꯕꯤꯌꯨ';

  @override
  String dayLogged(String day) {
    return '$day, ꯆꯥꯛ ꯏꯁꯤꯟꯈ꯭ꯔꯦ';
  }

  @override
  String get setGoalNote => 'ꯅꯨꯃꯤꯠ ꯈꯨꯗꯤꯡꯃꯛ ꯆꯥꯡꯗꯝꯅꯗꯨꯅ ꯌꯦꯡꯕꯤꯌꯨ';

  @override
  String get tryExample => 'ꯃꯈꯣꯢ ꯑꯁꯤꯗꯒꯤ ꯑꯃ ꯍꯣꯠꯅꯕꯤꯌꯨ';

  @override
  String get example1 => 'ꯏꯗꯂꯤ 2 ꯑꯃꯁꯨꯡ ꯁꯥꯝꯕꯔ';

  @override
  String get example2 => 'ꯗꯥꯜ ꯑꯃꯁꯨꯡ ꯔꯣꯇꯤ 2';

  @override
  String get example3 => 'ꯆꯤꯀꯦꯟ ꯕꯤꯔꯌꯥꯅꯤ ꯄ꯭ꯂꯦꯠ 1';

  @override
  String get log => 'ꯏꯁꯤꯟꯕꯤꯌꯨ';

  @override
  String ofGrams(String grams) {
    return '$grams g ꯒꯤ';
  }

  @override
  String get eatenToday => 'kcal ꯉꯁꯤ ꯆꯥꯔꯦ';

  @override
  String get eatenThen => 'kcal ꯆꯥꯈ꯭ꯔꯦ';

  @override
  String kcalLeft(String kcal) {
    return '$kcal kcal ꯂꯦꯝꯂꯤ';
  }

  @override
  String kcalOver(String kcal) {
    return '$kcal kcal ꯍꯦꯜꯂꯦ';
  }

  @override
  String goalOf(String kcal) {
    return 'ꯄꯥꯟꯗꯝ $kcal';
  }

  @override
  String get offlineChoice => 'ꯐꯣꯟ ꯑꯁꯤ ꯈꯛꯇ';

  @override
  String get offlineChoiceNote =>
      'ꯀꯔꯤꯃꯠꯇ ꯊꯥꯗꯦ꯫ ꯇꯥꯏꯞ ꯇꯧꯕꯤꯌꯨ, ꯊꯤꯕꯤꯌꯨ ꯅꯠꯇ꯭ꯔꯒ ꯁ꯭ꯀꯦꯟ ꯇꯧꯕꯤꯌꯨ';

  @override
  String get aiOff => 'AI ꯑꯣꯐ ꯇꯧꯔꯦ';

  @override
  String nowInUse(String provider) {
    return '$provider ꯁꯤꯖꯤꯟꯅꯔꯤ';
  }

  @override
  String whatItGets(String provider) {
    return '$provider ꯑꯁꯤꯅ ꯐꯪꯕ ꯗꯦꯇꯥ';
  }

  @override
  String get whatServerGets => 'ꯑꯗꯣꯝꯒꯤ ꯁꯔꯚꯔꯅ ꯐꯪꯕ ꯗꯦꯇꯥ';

  @override
  String get yourKey => 'ꯑꯗꯣꯝꯒꯤ API ꯀꯤ';

  @override
  String get yourServer => 'ꯑꯗꯣꯝꯒꯤ ꯁꯔꯚꯔ';

  @override
  String get paste => 'ꯄꯦꯁ꯭ꯇ ꯇꯧꯕꯤꯌꯨ';

  @override
  String get nothingToPaste =>
      'ꯄꯦꯁ꯭ꯇ ꯇꯧꯅꯕ ꯀꯔꯤꯃꯠꯇ ꯂꯩꯇꯦ꯫ ꯍꯥꯟꯅ ꯑꯗꯣꯝꯒꯤ API ꯀꯤ ꯀꯣꯄꯤ ꯇꯧꯕꯤꯌꯨ꯫';

  @override
  String get showKey => 'API ꯀꯤ ꯎꯠꯄꯤꯌꯨ';

  @override
  String get hideKey => 'API ꯀꯤ ꯂꯣꯠꯄꯤꯌꯨ';

  @override
  String get modelName => 'ꯃꯣꯗꯦꯜꯒꯤ ꯃꯃꯤꯡ';

  @override
  String get modelNameHelp => 'ꯑꯗꯣꯝꯒꯤ ꯁꯔꯚꯔꯒꯤ ꯂꯤꯁꯠꯇꯒꯤ ꯈꯟꯅꯕ ꯃꯁꯤ ꯑꯍꯥꯡꯕ ꯊꯝꯕꯤꯌꯨ';

  @override
  String get checkAndSave => 'ꯌꯦꯡꯁꯤꯟꯗꯨꯅ ꯁꯦꯚ ꯇꯧꯕꯤꯌꯨ';

  @override
  String get tickBoth => 'ꯃꯈꯥ ꯆꯠꯊꯅꯕ ꯕꯣꯛꯁ ꯑꯅꯤꯃꯛ ꯇꯤꯛ ꯇꯧꯕꯤꯌꯨ';

  @override
  String get startDiary => 'ꯑꯩꯒꯤ ꯗꯥꯌꯔꯤ ꯍꯧꯕ';

  @override
  String get quickMatchOffer => 'ꯐꯣꯇꯣꯗꯒꯤ ꯆꯤꯟꯖꯥꯛ ꯊꯤꯕ, ꯏꯟꯇꯔꯅꯦꯠ ꯌꯥꯎꯗꯅ';

  @override
  String get quickMatchOn => 'ꯁꯤꯖꯤꯟꯅꯕ ꯌꯥꯔꯦ, ꯏꯟꯇꯔꯅꯦꯠ ꯃꯊꯧ ꯇꯥꯗꯦ';

  @override
  String get quickMatchStopped => 'ꯂꯣꯢꯗ꯭ꯔꯤ';

  @override
  String downloadSize(int mb) {
    return '$mb MB ꯗꯥꯎꯅꯂꯣꯗ ꯇꯧꯕꯤꯌꯨ';
  }

  @override
  String get continueDownload => 'ꯗꯥꯎꯅꯂꯣꯗ ꯃꯈꯥ ꯆꯠꯊꯕꯤꯌꯨ';

  @override
  String get quickMatchRemoveTitle => 'ꯊꯨꯅ ꯊꯤꯕ ꯂꯧꯊꯣꯛꯀꯗ꯭ꯔꯥ?';

  @override
  String quickMatchRemoveBody(int mb) {
    return 'ꯃꯁꯤ ꯑꯃꯨꯛ ꯁꯤꯖꯤꯟꯅꯅꯕ $mb MB ꯑꯃꯨꯛ ꯍꯟꯅ ꯗꯥꯎꯅꯂꯣꯗ ꯇꯧꯕ ꯃꯊꯧ ꯇꯥꯢ꯫';
  }

  @override
  String get whatDidYouEat => 'ꯑꯗꯣꯝꯅ ꯀꯔꯤ ꯆꯥꯈꯤꯕꯒꯦ?';

  @override
  String get typeHint => 'ꯅꯠꯇ꯭ꯔꯒ ꯇꯥꯏꯞ ꯇꯧꯕꯤꯌꯨ, ꯗꯣꯁꯥ 3 ꯑꯃꯁꯨꯡ ꯆꯇꯅꯤ ꯍꯥꯢꯕꯒꯨꯝꯅ';

  @override
  String get speakReady => 'ꯅꯝꯗꯨꯅ ꯉꯥꯡꯕꯤꯌꯨ';

  @override
  String get speakReadyNote => 'ꯑꯗꯣꯝꯅ ꯆꯥꯈꯤꯕ ꯑꯗꯨ ꯑꯗꯣꯝꯒꯤ ꯂꯣꯟꯗ ꯍꯥꯢꯕꯤꯌꯨ';

  @override
  String secondsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ꯁꯦꯀꯦꯟꯗ $count ꯂꯦꯝꯂꯤ',
      one: 'ꯁꯦꯀꯦꯟꯗ $count ꯂꯦꯝꯂꯤ',
    );
    return '$_temp0';
  }

  @override
  String get writingDown => 'ꯋꯥꯍꯩ ꯏꯔꯤ';

  @override
  String get speakInstead => 'ꯃꯗꯨꯒꯤ ꯃꯍꯨꯠꯇ ꯉꯥꯡꯕꯤꯌꯨ';

  @override
  String get speakSetUp => 'ꯑꯗꯣꯝꯒꯤ ꯆꯥꯛ ꯉꯥꯡꯗꯨꯅ ꯍꯥꯢꯕꯤꯌꯨ';

  @override
  String get speakAgain => 'ꯑꯃꯨꯛ ꯍꯟꯅ ꯉꯥꯡꯕꯤꯌꯨ';

  @override
  String get noMicrophone => 'ꯃꯥꯏꯛ ꯑꯣꯐ ꯇꯧꯔꯦ';

  @override
  String get photoTipTitle => 'ꯄ꯭ꯂꯦꯠ ꯑꯄꯨꯟꯕ ꯐꯣꯇꯣꯗ ꯌꯥꯎꯍꯟꯕꯤꯌꯨ';

  @override
  String get photoLoading => 'ꯁꯦꯝ ꯁꯥꯔꯤ';

  @override
  String get otherPhoto => 'ꯑꯇꯣꯞꯄ ꯐꯣꯇꯣ ꯑꯃ ꯈꯟꯕꯤꯌꯨ';

  @override
  String get newPhoto => 'ꯑꯅꯧꯕ ꯐꯣꯇꯣ ꯑꯃ ꯂꯧꯕꯤꯌꯨ';

  @override
  String get photoReaders => 'ꯑꯗꯣꯝꯒꯤ ꯐꯣꯇꯣ ꯀꯅꯥꯅ ꯌꯦꯡꯒꯗꯒꯦ?';

  @override
  String get photoAi => 'AI ꯁꯔꯚꯤꯁ ꯑꯃ';

  @override
  String get photoAiNote =>
      'ꯆꯤꯟꯖꯥꯛ ꯈꯨꯗꯤꯡꯃꯛ ꯑꯃꯁꯨꯡ ꯃꯁꯤꯒꯤ ꯆꯥꯡ ꯊꯤꯢ꯫ ꯑꯗꯣꯝꯒꯤ API ꯀꯤ ꯃꯊꯧ ꯇꯥꯢ꯫';

  @override
  String get searchTheFood => 'ꯆꯤꯟꯖꯥꯛ ꯊꯤꯕꯤꯌꯨ';

  @override
  String get noneOfThese => 'ꯃꯈꯣꯢ ꯑꯁꯤꯗ ꯌꯥꯎꯗ꯭ꯔꯥ? ꯊꯤꯕꯤꯌꯨ';

  @override
  String get noFoodTitle => 'ꯆꯤꯟꯖꯥꯛ ꯐꯪꯗꯦ';

  @override
  String get cameraClosed => 'ꯀꯦꯃꯦꯔꯥ ꯍꯥꯡꯗꯣꯛꯄ ꯉꯝꯈꯤꯗꯦ';

  @override
  String get lookingUp => 'ꯊꯤꯔꯤ';

  @override
  String get chooseAmount => 'ꯆꯥꯡ ꯈꯟꯕꯤꯌꯨ';

  @override
  String get cameraStarting => 'ꯀꯦꯃꯦꯔꯥ ꯍꯧꯔꯤ';

  @override
  String get scannerDenied =>
      'CaloLens ꯅ ꯀꯦꯃꯦꯔꯥ ꯁꯤꯖꯤꯟꯅꯕ ꯌꯥꯗꯦ꯫ ꯑꯗꯣꯝꯒꯤ ꯐꯣꯟꯒꯤ ꯁꯦꯇꯤꯡꯁꯇ ꯑꯌꯥꯕ ꯄꯤꯕꯤꯌꯨ, ꯅꯠꯇ꯭ꯔꯒ ꯃꯁꯤꯡ ꯑꯗꯨ ꯇꯥꯏꯞ ꯇꯧꯕꯤꯌꯨ꯫';

  @override
  String get scannerFailed => 'ꯑꯃꯨꯛ ꯍꯟꯅ ꯍꯣꯠꯅꯕꯤꯌꯨ, ꯅꯠꯇ꯭ꯔꯒ ꯃꯁꯤꯡ ꯑꯗꯨ ꯇꯥꯏꯞ ꯇꯧꯕꯤꯌꯨ꯫';

  @override
  String get lightOn => 'ꯂꯥꯏꯠ ꯑꯣꯟ ꯇꯧꯕꯤꯌꯨ';

  @override
  String get lightOff => 'ꯂꯥꯏꯠ ꯑꯣꯐ ꯇꯧꯕꯤꯌꯨ';

  @override
  String get barcodeDigits => 'ꯗꯤꯖꯤꯠ 8 ꯗꯒꯤ 14 ꯐꯥꯎꯕ';

  @override
  String get barcodeOffTitle => 'ꯑꯣꯟꯂꯥꯏꯟꯗ ꯊꯤꯕ ꯑꯣꯐ ꯇꯧꯔꯦ';

  @override
  String get barcodeTurnOn => 'ꯑꯣꯟ ꯇꯧꯗꯨꯅ ꯊꯤꯕꯤꯌꯨ';

  @override
  String get failedKey => 'API ꯀꯤ ꯑꯁꯤ ꯁꯤꯖꯤꯟꯅꯕ ꯌꯥꯗꯦ';

  @override
  String get failedCredit => 'ꯀ꯭ꯔꯦꯗꯤꯠ ꯂꯣꯢꯔꯦ';

  @override
  String get failedBusy => 'ꯔꯤꯀ꯭ꯋꯦꯁꯠ ꯌꯥꯝꯍꯟꯂꯦ';

  @override
  String get failedModel => 'ꯃꯣꯗꯦꯜ ꯑꯁꯤ ꯈꯪꯗꯦ';

  @override
  String get failedNetwork => 'ꯏꯟꯇꯔꯅꯦꯠ ꯂꯩꯇꯦ';

  @override
  String get failedSlow => 'ꯃꯇꯝ ꯌꯥꯝꯅ ꯆꯪꯂꯦ';

  @override
  String get failedSpeech => 'ꯋꯥꯍꯩ ꯑꯃꯠꯇ ꯇꯥꯗꯦ';

  @override
  String get failedOther => 'ꯃꯁꯤ ꯃꯥꯏ ꯄꯥꯛꯈꯤꯗꯦ';

  @override
  String quickMatchNote(int mb) {
    return 'ꯐꯣꯟ ꯑꯁꯤꯗ ꯆꯤꯟꯖꯥꯛꯀꯤ ꯃꯃꯤꯡ ꯇꯥꯛꯀꯅꯤ, AI ꯅꯠꯇ꯭ꯔꯒ ꯏꯟꯇꯔꯅꯦꯠ ꯌꯥꯎꯗꯅ꯫ $mb MB꯫';
  }

  @override
  String get quickMatchLooking => 'ꯐꯣꯟ ꯑꯁꯤꯗ ꯊꯤꯔꯤ';

  @override
  String get kcalInMeal => 'kcal ꯆꯥꯛ ꯑꯁꯤꯗ ꯌꯥꯎꯏ';

  @override
  String foodsInMeal(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ꯆꯤꯟꯖꯥꯛ ꯆꯥꯛ ꯑꯁꯤꯗ ꯌꯥꯎꯏ',
      one: 'ꯆꯤꯟꯖꯥꯛ ꯆꯥꯛ ꯑꯁꯤꯗ ꯌꯥꯎꯏ',
    );
    return '$_temp0';
  }

  @override
  String get foods => 'ꯆꯤꯟꯖꯥꯛ';

  @override
  String get mealNotSaved => 'ꯆꯥꯛ ꯁꯦꯚ ꯇꯧꯗꯦ';

  @override
  String get changesNotSaved => 'ꯍꯣꯡꯗꯣꯛꯄ ꯑꯗꯨ ꯁꯦꯚ ꯇꯧꯗꯦ';

  @override
  String get saveFailed => 'ꯆꯥꯛ ꯑꯁꯤ ꯁꯦꯚ ꯇꯧꯈꯤꯗꯦ꯫ ꯑꯃꯨꯛ ꯍꯟꯅ ꯍꯣꯠꯅꯕꯤꯌꯨ꯫';

  @override
  String fatNote(String level) {
    return 'ꯊꯥꯎ ꯅꯠꯇ꯭ꯔꯒ ꯘꯤ: $level';
  }

  @override
  String ourGuess(String amount) {
    return 'ꯑꯩꯈꯣꯌꯅ ꯈꯜꯂꯤꯕ: $amount';
  }

  @override
  String get otherAmount => 'ꯑꯇꯣꯞꯄ';

  @override
  String get noFoodsLeft =>
      'ꯆꯥꯛ ꯑꯁꯤꯗ ꯆꯤꯟꯖꯥꯛ ꯌꯥꯎꯗꯦ꯫ ꯁꯦꯚ ꯇꯧꯅꯕ ꯆꯤꯟꯖꯥꯛ ꯑꯃ ꯍꯥꯞꯆꯤꯟꯕꯤꯌꯨ꯫';

  @override
  String get searchFood => 'ꯃꯁꯤ ꯊꯤꯕꯤꯌꯨ';

  @override
  String kcalFrom(String foods) {
    return 'kcal, $foods ꯗꯒꯤ';
  }

  @override
  String leftToday(String kcal) {
    return 'ꯉꯁꯤ $kcal kcal ꯂꯦꯝꯂꯤ';
  }

  @override
  String noSummary(String reason) {
    return 'ꯍꯧꯖꯤꯛ ꯁꯝꯃꯔꯤ ꯂꯩꯇꯦ꯫ $reason';
  }

  @override
  String get stopReading => 'ꯄꯥꯕ ꯂꯦꯞꯄꯤꯌꯨ';

  @override
  String get kcalUnit => 'kcal';

  @override
  String get searchAnyLanguage => 'ꯆꯤꯟꯖꯥꯛ ꯑꯃꯍꯦꯛꯇ, ꯂꯣꯟ ꯑꯃꯍꯦꯛꯇ';

  @override
  String get searchAnyLanguageBody => 'ꯏꯟꯇꯔꯅꯦꯠ ꯌꯥꯎꯗꯅꯁꯨ ꯊꯤꯕ ꯌꯥꯢ꯫ ꯑꯃ ꯍꯣꯠꯅꯕꯤꯌꯨ:';

  @override
  String get tryEnglish => 'idli';

  @override
  String get tryMalayalam => 'ചോറ്';

  @override
  String get tryHindi => 'दाल';

  @override
  String get noResultsBody =>
      'ꯃꯌꯦꯛ ꯌꯥꯝꯗꯅ ꯅꯠꯇ꯭ꯔꯒ ꯑꯇꯣꯞꯄ ꯁ꯭ꯄꯦꯂꯤꯡꯗ ꯍꯣꯠꯅꯕꯤꯌꯨ꯫ ꯅꯠꯇ꯭ꯔꯒ ꯑꯃꯨꯛꯇꯪ ꯍꯥꯞꯆꯤꯟꯕꯤꯌꯨ, ꯃꯊꯪꯗ ꯃꯐꯝ ꯑꯁꯤꯗ ꯐꯪꯒꯅꯤ꯫';

  @override
  String get dishesNote =>
      'ꯊꯣꯡꯂꯕ ꯆꯤꯟꯖꯥꯛꯁꯤꯡ ꯑꯩꯈꯣꯌꯒꯤ ꯔꯦꯁꯤꯄꯤꯗꯒꯤ ꯂꯥꯛꯄꯅꯤ, ꯃꯁꯤ ꯍꯧꯖꯤꯛꯁꯨ ꯗ꯭ꯔꯥꯐꯠꯅꯤ꯫ ꯕꯦꯁꯤꯛ ꯆꯤꯟꯖꯥꯛꯁꯤꯡ USDA ꯑꯃꯁꯨꯡ UK ꯗꯒꯤ ꯂꯥꯛꯄꯅꯤ꯫';

  @override
  String get tagYours => 'ꯑꯗꯣꯝꯒꯤ';

  @override
  String editNamed(String food) {
    return '$food ꯁꯦꯝꯗꯣꯛꯄꯤꯌꯨ';
  }

  @override
  String get chosenFoods => 'ꯈꯟꯈ꯭ꯔꯕ ꯆꯤꯟꯖꯥꯛ';

  @override
  String get showChosen => 'ꯈꯟꯈ꯭ꯔꯕ ꯆꯤꯟꯖꯥꯛ ꯎꯠꯄꯤꯌꯨ';

  @override
  String takenOut(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ꯆꯤꯟꯖꯥꯛ $count ꯂꯧꯊꯣꯛꯂꯦ',
      one: 'ꯆꯤꯟꯖꯥꯛ $count ꯂꯧꯊꯣꯛꯂꯦ',
    );
    return '$_temp0';
  }

  @override
  String get newFood => 'ꯑꯅꯧꯕ ꯆꯤꯟꯖꯥꯛ';

  @override
  String get saveFood => 'ꯆꯤꯟꯖꯥꯛ ꯁꯦꯚ ꯇꯧꯕꯤꯌꯨ';

  @override
  String get foodDeleted => 'ꯆꯤꯟꯖꯥꯛ ꯗꯤꯂꯤꯠ ꯇꯧꯔꯦ꯫ ꯏꯁꯤꯟꯈ꯭ꯔꯕ ꯆꯥꯛꯁꯤꯡꯗꯤ ꯂꯩꯒꯅꯤ꯫';

  @override
  String get nameNeeded => 'ꯆꯤꯟꯖꯥꯛ ꯑꯁꯤꯗ ꯃꯃꯤꯡ ꯑꯃ ꯄꯤꯕꯤꯌꯨ꯫';

  @override
  String get kcalNeeded => 'kcal ꯏꯕꯤꯌꯨ꯫';

  @override
  String get energyIn => 'ꯑꯦꯅꯔꯖꯤꯒꯤ ꯆꯥꯡ';

  @override
  String get hundredGrams => '100 g';

  @override
  String oneOf(String unit) {
    return '1 $unit';
  }

  @override
  String oneWeighs(String unit) {
    return '1 $unit ꯒꯤ ꯑꯔꯨꯝꯕ';
  }

  @override
  String get usualWeight => 'ꯃꯁꯤ ꯅꯣꯔꯃꯦꯜ ꯑꯔꯨꯝꯕꯅꯤ꯫ ꯑꯗꯣꯝꯒꯤ ꯈꯦꯟꯅꯔꯕꯗꯤ ꯍꯣꯡꯗꯣꯛꯄꯤꯌꯨ꯫';

  @override
  String get energyWorkedOut => 'ꯄ꯭ꯔꯣꯇꯤꯟ, ꯀꯥꯔꯕ ꯑꯃꯁꯨꯡ ꯐꯦꯠꯇꯒꯤ ꯍꯤꯁꯥꯕ ꯇꯧꯔꯦ';

  @override
  String kcalTooHigh(String grams, String max) {
    return 'ꯆꯤꯟꯖꯥꯛ $grams g ꯗ ꯈ꯭ꯋꯥꯢꯗꯒꯤ ꯌꯥꯝꯕꯗ $max kcal ꯌꯥꯎꯏ꯫';
  }

  @override
  String isForOne(String unit) {
    return 'ꯃꯁꯤ 1 $unit ꯒꯤꯅꯤ';
  }

  @override
  String get macros => 'ꯄ꯭ꯔꯣꯇꯤꯟ, ꯀꯥꯔꯕ ꯑꯃꯁꯨꯡ ꯐꯦꯠ';

  @override
  String get optional => 'ꯄꯥꯝꯂꯕꯗꯤ';

  @override
  String macrosAddUp(String kcal, String typed) {
    return 'ꯃꯈꯣꯢ ꯑꯁꯤ ꯄꯨꯟꯕꯗ ꯆꯥꯎꯔꯥꯛꯅ $kcal kcal ꯑꯣꯢ, $typed ꯅꯠꯇꯦ꯫';
  }

  @override
  String useKcal(String kcal) {
    return '$kcal kcal ꯁꯤꯖꯤꯟꯅꯕꯤꯌꯨ';
  }

  @override
  String get brandAndMeasure => 'ꯕ꯭ꯔꯥꯟꯗ ꯑꯃꯁꯨꯡ ꯆꯥꯡ';

  @override
  String get brand => 'ꯕ꯭ꯔꯥꯟꯗ';

  @override
  String get trendsAverage => 'kcal, ꯅꯨꯃꯤꯠ ꯑꯃꯒꯤ ꯑꯦꯚꯔꯦꯖ';

  @override
  String get trendsTodayOnly => 'kcal ꯉꯁꯤ ꯍꯧꯖꯤꯛ ꯐꯥꯎꯕ';

  @override
  String trendsOneDay(String day) {
    return 'kcal $day ꯆꯥꯈ꯭ꯔꯦ';
  }

  @override
  String nearGoal(String goal) {
    return 'ꯑꯗꯣꯝꯒꯤ ꯄꯥꯟꯗꯝ $goal ꯒ ꯅꯛꯅꯔꯦ꯫';
  }

  @override
  String underGoal(String kcal, String goal) {
    return 'ꯑꯗꯣꯝꯒꯤ ꯄꯥꯟꯗꯝ $goal ꯗꯒꯤ $kcal kcal ꯋꯥꯠꯂꯤ꯫';
  }

  @override
  String overGoal(String kcal, String goal) {
    return 'ꯑꯗꯣꯝꯒꯤ ꯄꯥꯟꯗꯝ $goal ꯗꯒꯤ $kcal kcal ꯍꯦꯜꯂꯦ꯫';
  }

  @override
  String betweenDays(String low, String high) {
    return 'ꯅꯨꯃꯤꯠꯇ ꯌꯨꯝꯐꯝ ꯑꯣꯢꯔꯒ $low ꯗꯒꯤ $high kcal ꯐꯥꯎꯕ꯫';
  }

  @override
  String get averageSoon =>
      'ꯑꯍꯥꯟꯕ ꯃꯄꯨꯡ ꯐꯥꯕ ꯅꯨꯃꯤꯠꯀꯤ ꯃꯇꯨꯡꯗ ꯑꯗꯣꯝꯒꯤ ꯑꯦꯚꯔꯦꯖ ꯎꯕ ꯐꯪꯒꯅꯤ꯫';

  @override
  String fromFullDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ꯃꯄꯨꯡ ꯐꯥꯕ ꯅꯨꯃꯤꯠ $count ꯗꯒꯤꯅꯤ꯫',
      one: 'ꯃꯄꯨꯡ ꯐꯥꯕ ꯅꯨꯃꯤꯠ $count ꯗꯒꯤꯅꯤ꯫',
    );
    return '$_temp0';
  }

  @override
  String get todayLater => 'ꯉꯁꯤꯗꯤ ꯅꯨꯃꯤꯠ ꯂꯣꯢꯔꯕ ꯃꯇꯨꯡꯗ ꯍꯥꯞꯆꯤꯟꯒꯅꯤ꯫';

  @override
  String factsSoon(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ꯃꯔꯨꯑꯣꯢꯕ ꯋꯥꯐꯃꯁꯤꯡ ꯎꯅꯕ ꯅꯨꯃꯤꯠ $count ꯑꯃꯨꯛꯁꯨ ꯏꯁꯤꯟꯕꯤꯌꯨ꯫',
      one: 'ꯃꯔꯨꯑꯣꯢꯕ ꯋꯥꯐꯃꯁꯤꯡ ꯎꯅꯕ ꯅꯨꯃꯤꯠ $count ꯑꯃꯨꯛꯁꯨ ꯏꯁꯤꯟꯕꯤꯌꯨ꯫',
    );
    return '$_temp0';
  }

  @override
  String factTarget(int hit, int days) {
    return 'ꯅꯨꯃꯤꯠ $days ꯒꯤ ꯃꯅꯨꯡꯗ $hit ꯗ ꯄꯥꯟꯗꯝ ꯌꯧꯔꯦ';
  }

  @override
  String factTargetNote(String goal) {
    return '$goal ꯒꯤ 10% ꯒꯤ ꯃꯅꯨꯡꯗ';
  }

  @override
  String factMore(String kcal) {
    return 'ꯅꯨꯃꯤꯠ ꯑꯃꯗ $kcal kcal ꯍꯦꯜꯂꯦ';
  }

  @override
  String factLess(String kcal) {
    return 'ꯅꯨꯃꯤꯠ ꯑꯃꯗ $kcal kcal ꯍꯟꯊꯔꯦ';
  }

  @override
  String factThanBefore(int count) {
    return 'ꯃꯃꯥꯡꯒꯤ ꯅꯨꯃꯤꯠ $count ꯒ ꯆꯥꯡꯗꯝꯅꯕꯗ';
  }

  @override
  String get factSame => 'ꯑꯦꯅꯔꯖꯤ ꯆꯥꯎꯔꯥꯛꯅ ꯃꯥꯟꯅꯩ';

  @override
  String factAsBefore(int count) {
    return 'ꯃꯃꯥꯡꯒꯤ ꯅꯨꯃꯤꯠ $count ꯒ ꯆꯥꯡꯗꯝꯅꯕꯗ';
  }

  @override
  String factWeekendMore(String kcal) {
    return 'ꯋꯤꯛꯑꯦꯟꯗꯇ $kcal kcal ꯍꯦꯜꯂꯤ';
  }

  @override
  String factWeekendLess(String kcal) {
    return 'ꯋꯤꯛꯑꯦꯟꯗꯇ $kcal kcal ꯍꯟꯊꯢ';
  }

  @override
  String get factWeekendNote => 'ꯋꯤꯛꯗꯦꯒ ꯆꯥꯡꯗꯝꯅꯕꯗ';

  @override
  String factHighest(String day) {
    return 'ꯈ꯭ꯋꯥꯢꯗꯒꯤ ꯌꯥꯝꯕ: $day';
  }

  @override
  String get factHighestToday => 'ꯉꯁꯤ ꯈ꯭ꯋꯥꯢꯗꯒꯤ ꯌꯥꯝꯃꯤ';

  @override
  String factProtein(String grams) {
    return 'ꯅꯨꯃꯤꯠ ꯑꯃꯗ ꯄ꯭ꯔꯣꯇꯤꯟ $grams g';
  }

  @override
  String factProteinShort(String grams) {
    return '$grams g ꯋꯥꯠꯂꯤ';
  }

  @override
  String get factProteinNear => 'ꯑꯗꯣꯝꯒꯤ ꯄꯥꯟꯗꯝꯒ ꯅꯛꯅꯔꯦ';

  @override
  String get factProteinReached => 'ꯄꯥꯟꯗꯝ ꯌꯧꯔꯦ';

  @override
  String get touchBar => 'ꯅꯨꯃꯤꯠ ꯑꯗꯨ ꯎꯅꯕ ꯕꯥꯔ ꯑꯃ ꯅꯝꯕꯤꯌꯨ';

  @override
  String get notLogged => 'ꯏꯁꯤꯟꯗ꯭ꯔꯤ';

  @override
  String get todaySoFar => 'ꯉꯁꯤ ꯍꯧꯖꯤꯛ ꯐꯥꯎꯕ';

  @override
  String get goalWord => 'ꯄꯥꯟꯗꯝ';

  @override
  String get averageWord => 'ꯑꯦꯚꯔꯦꯖ';

  @override
  String openDay(String day) {
    return '$day ꯍꯥꯡꯗꯣꯛꯄꯤꯌꯨ';
  }

  @override
  String barsWords(int days, String said, int empty) {
    String _temp0 = intl.Intl.pluralLogic(
      empty,
      locale: localeName,
      other: 'ꯅꯨꯃꯤꯠ $empty ꯗ ꯑꯦꯟꯠꯔꯤ ꯂꯩꯇꯦ꯫',
      one: 'ꯅꯨꯃꯤꯠ $empty ꯗ ꯑꯦꯟꯠꯔꯤ ꯂꯩꯇꯦ꯫',
      zero: 'ꯅꯨꯃꯤꯠ ꯈꯨꯗꯤꯡꯃꯛꯇ ꯑꯦꯟꯠꯔꯤ ꯂꯩ꯫',
    );
    return 'ꯅꯨꯃꯤꯠ $days ꯒꯤ ꯕꯥꯔ ꯆꯥꯔꯠ꯫ $said꯫ $_temp0';
  }

  @override
  String get averageDay => 'ꯑꯦꯚꯔꯦꯖ ꯅꯨꯃꯤꯠ ꯑꯃ';

  @override
  String get macroShare =>
      'ꯀꯥꯔꯗ ꯈꯨꯗꯤꯡꯃꯛ ꯑꯗꯣꯝꯒꯤ ꯑꯦꯅꯔꯖꯤꯗ ꯃꯁꯤꯒꯤ ꯁꯔꯨꯛ ꯀꯌꯥ ꯌꯥꯎꯕꯒꯦ ꯍꯥꯢꯕ ꯎꯠꯂꯤ꯫';

  @override
  String daysWithMeals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ꯅꯨꯃꯤꯠ, ꯆꯥꯛ ꯏꯁꯤꯟꯈꯤꯕ',
      one: 'ꯅꯨꯃꯤꯠ, ꯆꯥꯛ ꯏꯁꯤꯟꯈꯤꯕ',
    );
    return '$_temp0';
  }

  @override
  String ofLastDays(int count) {
    return 'ꯍꯧꯈꯤꯕ ꯅꯨꯃꯤꯠ $count ꯒꯤ ꯃꯅꯨꯡꯗ꯫';
  }

  @override
  String factInARow(int count) {
    return 'ꯅꯨꯃꯤꯠ $count ꯃꯈꯥ ꯇꯥꯅ ꯏꯁꯤꯟꯈ꯭ꯔꯦ';
  }

  @override
  String get upToToday => 'ꯉꯁꯤ ꯐꯥꯎꯕ';

  @override
  String get upToYesterday => 'ꯉꯔꯥꯡ ꯐꯥꯎꯕ';

  @override
  String factMost(String meal) {
    return '$meal ꯈ꯭ꯋꯥꯢꯗꯒꯤ ꯌꯥꯝꯅ ꯏꯁꯤꯜꯂꯤ';
  }

  @override
  String onDays(int count) {
    return 'ꯅꯨꯃꯤꯠ $count ꯗ';
  }

  @override
  String mealCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ꯆꯥꯛ $count',
      one: 'ꯆꯥꯛ $count',
    );
    return '$_temp0';
  }

  @override
  String get trendsEmptyTitle => 'ꯑꯗꯣꯝꯒꯤ ꯆꯌꯣꯜ ꯌꯦꯡꯕꯤꯌꯨ';

  @override
  String get lookBack =>
      'ꯍꯦꯟꯅ ꯃꯃꯥꯡꯒꯤ ꯅꯨꯃꯤꯠꯁꯤꯡ ꯌꯦꯡꯕꯤꯌꯨ, ꯅꯠꯇ꯭ꯔꯒ ꯆꯥꯛ ꯑꯃ ꯏꯁꯤꯟꯕꯤꯌꯨ꯫';

  @override
  String get highestWord => 'ꯈ꯭ꯋꯥꯢꯗꯒꯤ ꯌꯥꯝꯕ ꯅꯨꯃꯤꯠ';

  @override
  String get logMeal => 'ꯆꯥꯛ ꯏꯁꯤꯟꯕꯤꯌꯨ';

  @override
  String nothingInDays(int count) {
    return 'ꯍꯧꯈꯤꯕ ꯅꯨꯃꯤꯠ $count ꯗ ꯀꯔꯤꯃꯠꯇ ꯂꯩꯇꯦ';
  }

  @override
  String showDays(int count) {
    return 'ꯅꯨꯃꯤꯠ $count ꯎꯠꯄꯤꯌꯨ';
  }

  @override
  String get trendsFailed =>
      'ꯑꯗꯣꯝꯒꯤ ꯅꯨꯃꯤꯠꯁꯤꯡ ꯂꯣꯗ ꯇꯧꯕ ꯉꯝꯈꯤꯗꯦ꯫ ꯑꯗꯣꯝꯒꯤ ꯗꯥꯌꯔꯤ ꯍꯣꯡꯈꯤꯗꯦ꯫';

  @override
  String get weightFailed => 'ꯑꯗꯣꯝꯒꯤ ꯑꯔꯨꯝꯕ ꯂꯣꯗ ꯇꯧꯕ ꯉꯝꯈꯤꯗꯦ꯫';

  @override
  String get weightFirst => 'ꯑꯗꯣꯝꯒꯤ ꯑꯔꯨꯝꯕ ꯍꯥꯞꯆꯤꯟꯕꯤꯌꯨ';

  @override
  String get weightFirstNote => 'ꯃꯇꯝ ꯆꯠꯄꯒ ꯂꯣꯌꯅꯅ ꯀꯔꯝꯅ ꯍꯣꯡꯕꯒꯦ ꯌꯦꯡꯕꯤꯌꯨ';

  @override
  String weightLess(String weight, String day) {
    return '$day ꯗꯒꯤ $weight ꯍꯟꯊꯔꯦ';
  }

  @override
  String weightMore(String weight, String day) {
    return '$day ꯗꯒꯤ $weight ꯍꯦꯟꯒꯠꯂꯦ';
  }

  @override
  String weightSame(String day) {
    return '$day ꯒ ꯆꯥꯎꯔꯥꯛꯅ ꯃꯥꯟꯅꯩ';
  }

  @override
  String get weightNow => 'ꯉꯁꯤꯒꯤ ꯑꯔꯨꯝꯕ';

  @override
  String get weightChangeToday => 'ꯉꯁꯤꯒꯤ ꯑꯔꯨꯝꯕ ꯍꯣꯡꯗꯣꯛꯄꯤꯌꯨ';

  @override
  String get weightSaved => 'ꯑꯔꯨꯝꯕ ꯁꯦꯚ ꯇꯧꯔꯦ';

  @override
  String get weightDeleted => 'ꯑꯔꯨꯝꯕ ꯗꯤꯂꯤꯠ ꯇꯧꯔꯦ';

  @override
  String weightDelete(String day) {
    return '$day ꯒꯤ ꯑꯔꯨꯝꯕ ꯗꯤꯂꯤꯠ ꯇꯧꯕꯤꯌꯨ';
  }

  @override
  String weightWords(int count, String low, String high) {
    return 'ꯑꯗꯣꯝꯒꯤ ꯑꯔꯨꯝꯕꯒꯤ ꯂꯥꯏꯟ ꯆꯥꯔꯠ꯫ $low ꯗꯒꯤ $high ꯐꯥꯎꯕꯒꯤ ꯃꯔꯛꯇ ꯑꯦꯟꯠꯔꯤ $count꯫';
  }

  @override
  String get goalNotSet => 'ꯍꯧꯖꯤꯛ ꯐꯥꯎꯕ ꯊꯝꯗ꯭ꯔꯤ';

  @override
  String get goalIs => 'ꯅꯨꯃꯤꯠ ꯈꯨꯗꯤꯡꯒꯤ ꯑꯩꯒꯤ ꯄꯥꯟꯗꯝ, kcal ꯗ';

  @override
  String get goalExample => 'ꯈꯨꯗꯝ ꯑꯃ, ꯅꯨꯃꯤꯠ ꯑꯃꯗ kcal';

  @override
  String get goalExampleNote => 'ꯑꯗꯣꯝꯒꯤ ꯆꯍꯤ, ꯑꯋꯥꯡꯕ ꯑꯃꯁꯨꯡ ꯑꯔꯨꯝꯕ ꯃꯈꯥꯗ ꯏꯕꯤꯌꯨ꯫';

  @override
  String get goalExampleOwn => 'ꯑꯗꯣꯝꯅ ꯁꯤꯖꯤꯟꯅꯕ ꯄꯥꯝꯕ ꯃꯁꯤꯡ ꯑꯗꯨ ꯏꯕꯤꯌꯨ꯫';

  @override
  String get goalOwnNote => 'ꯃꯁꯤꯡ ꯑꯁꯤ ꯑꯗꯣꯝꯅ ꯈꯟꯕꯅꯤ꯫';

  @override
  String get goalSplit =>
      'ꯆꯥꯡ ꯅꯥꯢꯕ ꯅꯨꯃꯤꯠ ꯑꯃ: ꯑꯦꯅꯔꯖꯤꯒꯤ 20% ꯄ꯭ꯔꯣꯇꯤꯟꯗꯒꯤ, 50% ꯀꯥꯔꯕꯗꯒꯤ, 30% ꯐꯦꯠꯇꯒꯤ꯫';

  @override
  String get forAdults => 'ꯀꯦꯂꯀꯨꯂꯦꯇꯔ ꯑꯁꯤ ꯆꯍꯤ ꯁꯨꯔꯕ ꯃꯤꯑꯣꯢꯁꯤꯡꯒꯤꯅꯤ';

  @override
  String get aboutMe => 'ꯑꯩꯒꯤ ꯃꯔꯃꯗ';

  @override
  String get unitYears => 'ꯆꯍꯤ';

  @override
  String get unitKcal => 'kcal ꯅꯨꯃꯤꯠ ꯑꯃꯗ';

  @override
  String unitHeight(String feet, String inches) {
    return 'cm ($feet ft $inches in)';
  }

  @override
  String get typeYours => 'ꯑꯗꯣꯝꯒꯤ ꯃꯐꯝ ꯑꯁꯤꯗ ꯏꯕꯤꯌꯨ꯫';

  @override
  String typeBetween(String min, String max) {
    return '$min ꯗꯒꯤ $max ꯐꯥꯎꯕꯒꯤ ꯃꯁꯤꯡ ꯑꯃ ꯁꯤꯖꯤꯟꯅꯕꯤꯌꯨ꯫';
  }

  @override
  String get aimLose => 'ꯍꯟꯊꯕ';

  @override
  String get aimKeep => 'ꯃꯥꯟꯅꯅ ꯊꯝꯕ';

  @override
  String get aimGain => 'ꯍꯦꯟꯒꯠꯄ';

  @override
  String goalSaved(String kcal) {
    return 'ꯑꯗꯣꯝꯒꯤ ꯄꯥꯟꯗꯝ ꯅꯨꯃꯤꯠ ꯑꯃꯗ $kcal kcal ꯅꯤ';
  }

  @override
  String get removeGoal => 'ꯄꯥꯟꯗꯝ ꯂꯧꯊꯣꯛꯄꯤꯌꯨ';

  @override
  String get goalRemoved => 'ꯄꯥꯟꯗꯝ ꯂꯧꯊꯣꯛꯂꯦ';

  @override
  String get backupNote =>
      'ꯑꯗꯣꯝꯒꯤ ꯗꯥꯌꯔꯤ ꯐꯥꯏꯜ ꯑꯃꯗ ꯁꯦꯚ ꯇꯧꯕꯤꯌꯨ, ꯅꯠꯇ꯭ꯔꯒ ꯍꯟꯅ ꯄꯨꯔꯛꯄꯤꯌꯨ';

  @override
  String get backupSave => 'ꯁꯦꯚ ꯇꯧꯕ';

  @override
  String get backupRestore => 'ꯔꯤꯁ꯭ꯇꯣꯔ ꯇꯧꯕ';

  @override
  String get backupHolds => 'ꯐꯥꯏꯜꯗ ꯌꯥꯎꯕ';

  @override
  String get backupHoldsList => 'ꯗꯥꯌꯔꯤ ꯑꯃꯁꯨꯡ ꯆꯤꯟꯖꯥꯛ\nꯄꯥꯟꯗꯝ ꯑꯃꯁꯨꯡ ꯑꯔꯨꯝꯕ\nꯁꯦꯇꯤꯡꯁ';

  @override
  String get backupLeavesOut => 'ꯌꯥꯎꯗꯕ';

  @override
  String get backupLeavesOutList => 'API ꯀꯤ\nAI ꯍꯤꯁ꯭ꯇꯣꯔꯤ';

  @override
  String get restoreIntro =>
      'ꯑꯗꯣꯝꯒꯤ ꯗꯥꯌꯔꯤꯗ ꯕꯦꯀꯑꯞ ꯑꯃ ꯍꯥꯞꯆꯤꯟꯒꯅꯤ꯫ ꯀꯔꯤꯃꯠꯇ ꯗꯤꯂꯤꯠ ꯇꯧꯔꯣꯢ꯫';

  @override
  String get restoreAdds => 'ꯍꯥꯞꯆꯤꯟꯕ';

  @override
  String get restoreAddsList => 'ꯆꯥꯛ ꯑꯃꯁꯨꯡ ꯆꯤꯟꯖꯥꯛ\nꯄꯥꯟꯗꯝ ꯑꯃꯁꯨꯡ ꯑꯔꯨꯝꯕ';

  @override
  String get restoreKeeps => 'ꯃꯗꯨꯃꯛ ꯊꯝꯕ';

  @override
  String get restoreKeepsList =>
      'ꯑꯗꯣꯝꯒꯤ ꯍꯦꯟꯅ ꯑꯅꯧꯕ ꯆꯥꯛꯁꯤꯡ\nꯑꯗꯣꯝꯒꯤ API ꯀꯤ\nꯑꯗꯣꯝꯒꯤ ꯐꯣꯇꯣ';

  @override
  String get chooseBackup => 'ꯐꯥꯏꯜ ꯈꯟꯕꯤꯌꯨ';

  @override
  String get chooseOtherBackup => 'ꯑꯇꯣꯞꯄ ꯐꯥꯏꯜ ꯑꯃ ꯈꯟꯅꯕ ꯅꯝꯕꯤꯌꯨ';

  @override
  String get passphraseRepeat =>
      'ꯑꯅꯤꯁꯨꯕ ꯑꯣꯢꯅ ꯇꯥꯏꯞ ꯇꯧꯕꯤꯌꯨ, ꯅꯠꯇ꯭ꯔꯒ ꯌꯦꯡꯁꯤꯟꯅꯕ ꯃꯤꯠꯀꯤ ꯁꯛꯇꯝ ꯑꯗꯨ ꯅꯝꯕꯤꯌꯨ꯫';

  @override
  String passphraseHint(int count) {
    return 'ꯃꯌꯦꯛ $count ꯅꯠꯇ꯭ꯔꯒ ꯍꯦꯟꯅ꯫ ꯑꯇꯦꯟꯕ ꯋꯥꯍꯩ ꯄꯔꯦꯡ ꯑꯃ ꯑꯣꯢꯔꯕꯗꯤ ꯐꯩ꯫';
  }

  @override
  String passphraseLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ꯃꯌꯦꯛ $count ꯑꯃꯨꯛꯁꯨ ꯃꯊꯧ ꯇꯥꯢ',
      one: 'ꯃꯌꯦꯛ $count ꯑꯃꯨꯛꯁꯨ ꯃꯊꯧ ꯇꯥꯢ',
    );
    return '$_temp0';
  }

  @override
  String get passphraseGood => 'ꯁꯥꯡꯕ ꯃꯔꯥꯡ ꯀꯥꯢꯔꯦ꯫ ꯍꯦꯟꯅ ꯁꯥꯡꯂꯕꯗꯤ ꯍꯦꯟꯅ ꯁꯦꯐ ꯑꯣꯢ꯫';

  @override
  String get backupLocking => 'ꯂꯣꯛ ꯇꯧꯔꯤ';

  @override
  String get backupOpening => 'ꯍꯥꯡꯗꯣꯛꯂꯤ';

  @override
  String get backupIs => 'ꯑꯗꯣꯝꯒꯤ ꯕꯦꯀꯑꯞ';

  @override
  String get backupSavedWord => 'ꯁꯦꯚ ꯇꯧꯔꯦ';

  @override
  String backupSavedNote(String file) {
    return '$file\nꯐꯥꯏꯜ ꯑꯁꯤ ꯑꯃꯁꯨꯡ ꯃꯁꯤꯒꯤ ꯄꯥꯁꯋꯥꯔꯗ ꯁꯦꯐ ꯑꯣꯢꯕ ꯃꯐꯝ ꯑꯅꯤꯗ ꯊꯝꯕꯤꯌꯨ꯫';
  }

  @override
  String mealsRestored(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ꯆꯥꯛ ꯔꯤꯁ꯭ꯇꯣꯔ ꯇꯧꯔꯦ',
      one: 'ꯆꯥꯛ ꯔꯤꯁ꯭ꯇꯣꯔ ꯇꯧꯔꯦ',
    );
    return '$_temp0';
  }

  @override
  String get backupNothingNew =>
      'ꯕꯦꯀꯑꯞ ꯑꯁꯤꯗ ꯂꯩꯕ ꯆꯥꯛ ꯑꯃꯁꯨꯡ ꯆꯤꯟꯖꯥꯛ ꯄꯨꯝꯅꯃꯛ ꯑꯗꯣꯝꯒꯤ ꯗꯥꯌꯔꯤꯗ ꯍꯥꯟꯅꯗꯒꯤ ꯂꯩꯔꯦ꯫';

  @override
  String backupUpToDate(int foods) {
    String _temp0 = intl.Intl.pluralLogic(
      foods,
      locale: localeName,
      other: ', ꯑꯗꯣꯝꯒꯤ ꯆꯤꯟꯖꯥꯛ $foods ꯌꯥꯎꯅ',
      one: ', ꯑꯗꯣꯝꯒꯤ ꯆꯤꯟꯖꯥꯛ $foods ꯌꯥꯎꯅ',
      zero: '',
    );
    return 'ꯑꯗꯣꯝꯒꯤ ꯗꯥꯌꯔꯤ ꯑꯞꯗꯦꯠ ꯑꯣꯢꯔꯦ$_temp0꯫';
  }

  @override
  String get aiSummariesOffline => 'ꯀꯅꯥꯅ ꯏꯒꯗꯒꯦ ꯍꯥꯢꯕ ꯑꯗꯣꯝꯅ ꯈꯟꯂꯕꯗ ꯍꯧꯒꯅꯤ';

  @override
  String get foodISeeMostNote => 'ꯊꯤꯕ ꯃꯇꯝꯗ ꯃꯈꯣꯢ ꯑꯁꯤ ꯑꯍꯥꯟꯕꯗ ꯎꯠꯀꯅꯤ꯫';

  @override
  String get aiActivityNote =>
      'ꯔꯤꯀ꯭ꯋꯦꯁꯠ ꯈꯨꯗꯤꯡꯃꯛ, ꯑꯃꯁꯨꯡ Sarvam AI ꯒꯤꯗꯃꯛ ꯆꯥꯎꯔꯥꯛꯀꯤ ꯆꯥꯗꯤꯡ';

  @override
  String get requestsSoFar => 'AI ꯔꯤꯀ꯭ꯋꯦꯁꯠ ꯂꯤꯁꯠ ꯑꯁꯤꯗ ꯂꯩ';

  @override
  String get costSoFar => 'ꯔꯤꯀ꯭ꯋꯦꯁꯠ ꯑꯁꯤꯒꯤ ꯆꯥꯎꯔꯥꯛꯀꯤ ꯆꯥꯗꯤꯡ';

  @override
  String rupees(String amount) {
    return '₹$amount';
  }

  @override
  String get costNote =>
      'Sarvam ꯈꯛꯇꯅꯤ, ꯇꯦꯛꯁ ꯍꯥꯞꯇ꯭ꯔꯤꯉꯩꯒꯤꯅꯤ, ꯃꯁꯤꯒꯤ ꯗꯤꯁꯦꯝꯕꯔ 2026 ꯒꯤ ꯃꯃꯜꯗꯒꯤꯅꯤ꯫ ꯑꯁꯦꯡꯕ ꯆꯥꯗꯤꯡ ꯑꯗꯣꯝꯒꯤ Sarvam ꯑꯦꯀꯥꯎꯟꯠꯇ ꯎꯕ ꯐꯪꯒꯅꯤ꯫';

  @override
  String get showOlder => 'ꯍꯦꯟꯅ ꯑꯔꯤꯕ ꯔꯤꯀ꯭ꯋꯦꯁꯠ ꯎꯠꯄꯤꯌꯨ';

  @override
  String get historyDeleted => 'ꯍꯤꯁ꯭ꯇꯣꯔꯤ ꯗꯤꯂꯤꯠ ꯇꯧꯔꯦ';

  @override
  String get historyFailed => 'ꯂꯤꯁꯠ ꯑꯁꯤ ꯄꯥꯕ ꯉꯝꯈꯤꯗꯦ꯫';

  @override
  String get sourcesIntro =>
      'ꯃꯁꯤꯡꯁꯤꯡ ꯑꯁꯤ ꯀꯗꯥꯏꯗꯒꯤ ꯂꯥꯛꯄꯒꯦ, ꯑꯃꯁꯨꯡ ꯀꯌꯥ ꯊꯥꯖꯕ ꯌꯥꯕꯒꯦ꯫';

  @override
  String get barcodeFoundNote => 'ꯐꯪꯂꯦ꯫ ꯆꯥꯡ ꯈꯟꯅꯕ ꯅꯝꯕꯤꯌꯨ꯫';

  @override
  String goalMacros(String protein, String carbs, String fat) {
    return 'ꯄ꯭ꯔꯣꯇꯤꯟ $protein g, ꯀꯥꯔꯕ $carbs g, ꯐꯦꯠ $fat g';
  }

  @override
  String quickMatchAskTitle(int mb) {
    return '$mb MB ꯗꯥꯎꯅꯂꯣꯗ ꯇꯧꯒꯗ꯭ꯔꯥ?';
  }

  @override
  String get download => 'ꯗꯥꯎꯅꯂꯣꯗ ꯇꯧꯕꯤꯌꯨ';

  @override
  String get openingDiary => 'ꯑꯗꯣꯝꯒꯤ ꯗꯥꯌꯔꯤ ꯍꯥꯡꯗꯣꯛꯂꯤ';

  @override
  String get startFailedAgain =>
      'ꯐꯣꯟ ꯔꯤꯁ꯭ꯇꯥꯔꯠ ꯇꯧꯕꯤꯌꯨ, ꯑꯗꯨꯒ ꯑꯃꯨꯛ ꯍꯟꯅ ꯍꯣꯠꯅꯕꯤꯌꯨ꯫ ꯑꯗꯣꯝꯒꯤ ꯗꯥꯌꯔꯤ ꯐꯥꯏꯜ ꯍꯣꯡꯈꯤꯗꯦ꯫';

  @override
  String get foodGone => 'ꯆꯤꯟꯖꯥꯛ ꯑꯁꯤ ꯑꯗꯣꯝꯒꯤ ꯐꯣꯟꯗ ꯂꯩꯇ꯭ꯔꯦ꯫';

  @override
  String get goBack => 'ꯍꯟꯕꯤꯌꯨ';

  @override
  String get checkServerAndUse => 'ꯁꯔꯚꯔ ꯌꯦꯡꯁꯤꯟꯗꯨꯅ ꯁꯤꯖꯤꯟꯅꯕꯤꯌꯨ';

  @override
  String get checkingServer => 'ꯁꯔꯚꯔ ꯌꯦꯡꯁꯤꯜꯂꯤ';

  @override
  String get serverKeyStored =>
      'ꯑꯗꯣꯝꯒꯤ ꯁꯔꯚꯔꯅ API ꯀꯤ ꯍꯪꯂꯕꯗꯤ ꯈꯛꯇꯅꯤ꯫ ꯐꯣꯟ ꯑꯁꯤꯒꯤ ꯁꯤꯀ꯭ꯌꯣꯔ ꯁ꯭ꯇꯣꯔꯦꯖꯇ ꯊꯝꯃꯤ꯫';

  @override
  String get removeServer => 'ꯁꯔꯚꯔ ꯑꯁꯤ ꯂꯧꯊꯣꯛꯄꯤꯌꯨ';

  @override
  String get serverRemoved => 'ꯁꯔꯚꯔ ꯐꯣꯟ ꯑꯁꯤꯗꯒꯤ ꯂꯧꯊꯣꯛꯂꯦ';

  @override
  String get adultConfirmed => 'ꯑꯗꯣꯝ ꯆꯍꯤ 18 ꯅꯠꯇ꯭ꯔꯒ ꯃꯗꯨꯗꯒꯤ ꯍꯦꯟꯅ ꯁꯨꯔꯦ';

  @override
  String consented(String provider) {
    return 'ꯗꯦꯇꯥ ꯑꯁꯤ $provider ꯑꯁꯤꯗ ꯊꯥꯕ ꯑꯗꯣꯝꯅ ꯌꯥꯈ꯭ꯔꯦ';
  }

  @override
  String get quickMatchDamaged =>
      'ꯂꯥꯛꯈꯤꯕ ꯐꯥꯏꯜ ꯑꯗꯨ ꯁꯣꯛꯂꯦ꯫ ꯑꯃꯨꯛ ꯍꯟꯅ ꯗꯥꯎꯅꯂꯣꯗ ꯇꯧꯕꯤꯌꯨ꯫';

  @override
  String quickMatchFull(int mb) {
    return 'ꯐꯣꯟ ꯑꯁꯤꯗ ꯃꯐꯝ ꯌꯥꯝꯅ ꯋꯥꯠꯂꯤ꯫ $mb MB ꯒꯤ ꯃꯐꯝ ꯍꯥꯡꯍꯟꯕꯤꯌꯨ, ꯑꯗꯨꯒ ꯃꯈꯥ ꯆꯠꯊꯕꯤꯌꯨ꯫';
  }

  @override
  String get cancelDownload => 'ꯗꯥꯎꯅꯂꯣꯗ ꯀꯦꯟꯁꯜ ꯇꯧꯕꯤꯌꯨ';

  @override
  String get restoreKeepsSettings => 'ꯑꯗꯣꯝꯒꯤ ꯁꯦꯇꯤꯡꯁ';

  @override
  String get goalNotSaved => 'ꯄꯥꯟꯗꯝ ꯁꯦꯚ ꯇꯧꯗꯦ';

  @override
  String goalSavedWeight(String kcal, String weight) {
    return 'ꯑꯗꯣꯝꯒꯤ ꯄꯥꯟꯗꯝ ꯅꯨꯃꯤꯠ ꯑꯃꯗ $kcal kcal ꯅꯤ꯫ ꯑꯔꯨꯝꯕ ꯁꯦꯚ ꯇꯧꯔꯦ: $weight꯫';
  }

  @override
  String get todayWord => 'ꯉꯁꯤ';

  @override
  String barsOnly(String day) {
    return '$day ꯈꯛꯇ ꯏꯁꯤꯟꯈ꯭ꯔꯦ';
  }

  @override
  String barsOneFull(String day) {
    return '$day ꯈꯛꯇ ꯃꯄꯨꯡ ꯐꯥꯕ ꯅꯨꯃꯤꯠꯅꯤ';
  }

  @override
  String barsEnds(String high, String low) {
    return 'ꯈ꯭ꯋꯥꯢꯗꯒꯤ ꯌꯥꯝꯕ $high, ꯈ꯭ꯋꯥꯢꯗꯒꯤ ꯌꯥꯝꯗꯕ $low';
  }

  @override
  String get barsSame => 'ꯃꯄꯨꯡ ꯐꯥꯕ ꯅꯨꯃꯤꯠ ꯈꯨꯗꯤꯡꯃꯛꯇ ꯃꯥꯟꯅꯩ';

  @override
  String barsMeals(int low, int high) {
    return 'ꯅꯨꯃꯤꯠ ꯑꯃꯗ ꯆꯥꯛ $low ꯗꯒꯤ $high ꯐꯥꯎꯕ';
  }

  @override
  String barsMealsSame(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ꯆꯥꯛ $count',
      one: 'ꯆꯥꯛ $count',
    );
    return 'ꯅꯨꯃꯤꯠ ꯑꯃꯗ $_temp0';
  }

  @override
  String get weightAboveZero => '0 g ꯗꯒꯤ ꯍꯦꯟꯕ ꯑꯔꯨꯝꯕ ꯑꯃ ꯏꯕꯤꯌꯨ꯫';

  @override
  String get foodNotSaved => 'ꯆꯤꯟꯖꯥꯛ ꯁꯦꯚ ꯇꯧꯗꯦ';

  @override
  String get searching => 'ꯊꯤꯔꯤ';

  @override
  String foodsFound(int count, String query) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ꯆꯤꯟꯖꯥꯛ $count',
      one: 'ꯆꯤꯟꯖꯥꯛ $count',
    );
    return '“$query” ꯒꯤꯗꯃꯛ $_temp0';
  }

  @override
  String saveMealOpen(int count) {
    return 'ꯆꯥꯛ ꯁꯦꯚ ꯇꯧꯕꯤꯌꯨ, $count ꯌꯦꯡꯁꯤꯟꯕ ꯂꯦꯝꯂꯤ';
  }

  @override
  String get deleteMeal => 'ꯆꯥꯛ ꯗꯤꯂꯤꯠ ꯇꯧꯕꯤꯌꯨ';

  @override
  String get savedMealEmpty =>
      'ꯆꯥꯛ ꯑꯁꯤꯗ ꯆꯤꯟꯖꯥꯛ ꯌꯥꯎꯗꯦ꯫ ꯆꯤꯟꯖꯥꯛ ꯑꯃ ꯍꯥꯞꯆꯤꯟꯕꯤꯌꯨ ꯅꯠꯇ꯭ꯔꯒ ꯗꯤꯂꯤꯠ ꯇꯧꯕꯤꯌꯨ꯫';

  @override
  String get whichMeal => 'ꯃꯁꯤ ꯀꯔꯝꯕ ꯆꯥꯛꯅꯣ?';

  @override
  String get micFailedTitle => 'ꯃꯥꯏꯛ ꯍꯧꯕ ꯉꯝꯈꯤꯗꯦ';

  @override
  String get micStarting => 'ꯈꯔꯗꯪ ꯉꯥꯢꯕꯤꯌꯨ';

  @override
  String get micStartingNote => 'ꯃꯥꯏꯛ ꯍꯧꯔꯤ';

  @override
  String get recordingLost =>
      'ꯔꯦꯀꯣꯔꯗꯤꯡ ꯑꯁꯤ ꯁꯤꯖꯤꯟꯅꯕ ꯉꯝꯈꯤꯗꯦ꯫ ꯑꯃꯨꯛ ꯍꯟꯅ ꯍꯣꯠꯅꯕꯤꯌꯨ, ꯅꯠꯇ꯭ꯔꯒ ꯑꯗꯣꯝꯒꯤ ꯆꯥꯛ ꯇꯥꯏꯞ ꯇꯧꯕꯤꯌꯨ꯫';

  @override
  String get speakMore => 'ꯉꯥꯡꯗꯨꯅ ꯍꯥꯞꯆꯤꯟꯕꯤꯌꯨ';

  @override
  String get openPhoneSettings => 'ꯐꯣꯟꯒꯤ ꯁꯦꯇꯤꯡꯁ ꯍꯥꯡꯗꯣꯛꯄꯤꯌꯨ';

  @override
  String get noCamera => 'ꯀꯦꯃꯦꯔꯥ ꯑꯣꯐ ꯇꯧꯔꯦ';

  @override
  String get cameraDenied =>
      'CaloLens ꯅ ꯀꯦꯃꯦꯔꯥ ꯁꯤꯖꯤꯟꯅꯕ ꯌꯥꯗꯦ꯫ ꯑꯗꯣꯝꯒꯤ ꯐꯣꯟꯒꯤ ꯁꯦꯇꯤꯡꯁꯇ ꯑꯌꯥꯕ ꯄꯤꯕꯤꯌꯨ, ꯅꯠꯇ꯭ꯔꯒ ꯒꯦꯂꯔꯤꯗꯒꯤ ꯐꯣꯇꯣ ꯑꯃ ꯈꯟꯕꯤꯌꯨ꯫';

  @override
  String get galleryClosed => 'ꯒꯦꯂꯔꯤ ꯍꯥꯡꯗꯣꯛꯄ ꯉꯝꯈꯤꯗꯦ';

  @override
  String get galleryFailed => 'ꯑꯃꯨꯛ ꯍꯟꯅ ꯍꯣꯠꯅꯕꯤꯌꯨ, ꯅꯠꯇ꯭ꯔꯒ ꯐꯣꯇꯣ ꯑꯃ ꯂꯧꯕꯤꯌꯨ꯫';

  @override
  String get photoStays => 'ꯐꯣꯟ ꯑꯁꯤꯗ ꯌꯦꯡꯉꯤ꯫ ꯀꯔꯤꯃꯠꯇ ꯊꯥꯗꯦ꯫';

  @override
  String get appFailed => 'ꯑꯦꯞ ꯑꯁꯤꯗ ꯑꯁꯣꯢꯕ ꯑꯃ ꯊꯣꯛꯈ꯭ꯔꯦ꯫ ꯑꯃꯨꯛ ꯍꯟꯅ ꯍꯣꯠꯅꯕꯤꯌꯨ꯫';

  @override
  String photoAsk(String provider) {
    return 'ꯃꯗꯨꯒꯤ ꯃꯍꯨꯠꯇ $provider ꯑꯁꯤꯗ ꯍꯪꯕꯤꯌꯨ';
  }

  @override
  String dayEmpty(String day) {
    return '$day, ꯆꯥꯛ ꯏꯁꯤꯟꯗ꯭ꯔꯤ';
  }

  @override
  String dayKcal(String day, String kcal) {
    return '$day, $kcal kcal';
  }

  @override
  String dayKcalOf(String day, String kcal, String goal) {
    return '$day, $goal kcal ꯒꯤ $kcal';
  }

  @override
  String get whatDidYouEatYesterday => 'ꯉꯔꯥꯡ ꯑꯗꯣꯝꯅ ꯀꯔꯤ ꯆꯥꯈꯤꯕꯒꯦ?';

  @override
  String whatDidYouEatOn(String day) {
    return '$day ꯑꯗꯣꯝꯅ ꯀꯔꯤ ꯆꯥꯈꯤꯕꯒꯦ?';
  }

  @override
  String foodChanged(String food) {
    return '$food ꯍꯣꯡꯗꯣꯛꯂꯦ';
  }

  @override
  String triedTimes(int count) {
    return 'ꯍꯣꯠꯅꯈꯤꯕ: $count꯫';
  }

  @override
  String get serverNeedsKey => 'ꯑꯗꯣꯝꯒꯤ ꯁꯔꯚꯔꯅ API ꯀꯤ ꯍꯪꯉꯤ꯫ ꯃꯐꯝ ꯑꯁꯤꯗ ꯏꯕꯤꯌꯨ꯫';

  @override
  String get noServerHere =>
      'ꯑꯦꯗ꯭ꯔꯦꯁ ꯑꯁꯤꯗ AI ꯁꯔꯚꯤꯁ ꯂꯩꯇꯦ꯫ ꯑꯦꯗ꯭ꯔꯦꯁ ꯑꯁꯤ ꯑꯌꯥꯝꯕꯅ /v1 ꯗ ꯂꯣꯢ꯫';

  @override
  String setupNotSaved(String provider) {
    return '$provider ꯁꯤꯖꯤꯟꯅꯕ ꯌꯥꯢ, ꯑꯗꯨꯕꯨ ꯐꯣꯟ ꯑꯁꯤꯅ ꯑꯗꯣꯝꯒꯤ ꯁꯦꯠꯑꯞ ꯁꯦꯚ ꯇꯧꯕ ꯉꯝꯈꯤꯗꯦ꯫ ꯑꯃꯨꯛ ꯍꯟꯅ ꯍꯣꯠꯅꯕꯤꯌꯨ꯫';
  }

  @override
  String get aiNotOpened => 'ꯑꯗꯣꯝꯒꯤ AI ꯁꯦꯇꯤꯡꯁ ꯍꯥꯡꯗꯣꯛꯄ ꯉꯝꯈꯤꯗꯦ꯫';

  @override
  String get keyNotRemoved => 'API ꯀꯤ ꯂꯧꯊꯣꯛꯈꯤꯗꯦ꯫';

  @override
  String get serverNotRemoved => 'ꯁꯔꯚꯔ ꯂꯧꯊꯣꯛꯈꯤꯗꯦ꯫';

  @override
  String get setupNotRestored => 'ꯔꯤꯁ꯭ꯇꯣꯔ ꯇꯧꯈꯤꯗꯦ꯫ ꯑꯃꯨꯛ ꯍꯟꯅ ꯁꯦꯠꯑꯞ ꯇꯧꯕꯤꯌꯨ꯫';

  @override
  String get backupSaveFailed =>
      'ꯕꯦꯀꯑꯞ ꯁꯦꯚ ꯇꯧꯈꯤꯗꯦ꯫ ꯑꯃꯨꯛ ꯍꯟꯅ ꯍꯣꯠꯅꯕꯤꯌꯨ, ꯅꯠꯇ꯭ꯔꯒ ꯑꯇꯣꯞꯄ ꯃꯐꯝ ꯑꯃ ꯈꯟꯕꯤꯌꯨ꯫';

  @override
  String get backupReadFailed => 'ꯐꯥꯏꯜ ꯑꯁꯤ ꯄꯥꯕ ꯉꯝꯈꯤꯗꯦ꯫ ꯑꯃꯨꯛ ꯍꯟꯅ ꯈꯟꯕꯤꯌꯨ꯫';

  @override
  String get backupRestoreFailed =>
      'ꯕꯦꯀꯑꯞ ꯔꯤꯁ꯭ꯇꯣꯔ ꯇꯧꯈꯤꯗꯦ꯫ ꯀꯔꯤꯃꯠꯇ ꯍꯣꯡꯈꯤꯗꯦ꯫ ꯑꯃꯨꯛ ꯍꯟꯅ ꯍꯣꯠꯅꯕꯤꯌꯨ꯫';

  @override
  String get backupSaved => 'ꯕꯦꯀꯑꯞ ꯁꯦꯚ ꯇꯧꯔꯦ';

  @override
  String get backupNotSaved => 'ꯕꯦꯀꯑꯞ ꯁꯦꯚ ꯇꯧꯗꯦ';

  @override
  String get backupRestored => 'ꯕꯦꯀꯑꯞ ꯔꯤꯁ꯭ꯇꯣꯔ ꯇꯧꯔꯦ';

  @override
  String get backupNotRestored => 'ꯕꯦꯀꯑꯞ ꯔꯤꯁ꯭ꯇꯣꯔ ꯇꯧꯗꯦ';

  @override
  String get openAgain => 'ꯍꯥꯡꯗꯣꯛꯄꯤꯌꯨ';

  @override
  String get shortcutsFailed =>
      'ꯑꯗꯣꯝꯒꯤ ꯐꯦꯚꯔꯤꯠ ꯑꯃꯁꯨꯡ ꯍꯧꯈꯤꯕ ꯅꯨꯃꯤꯠ ꯈꯔꯒꯤ ꯆꯤꯟꯖꯥꯛ ꯂꯣꯗ ꯇꯧꯕ ꯉꯝꯈꯤꯗꯦ꯫';

  @override
  String foodsNotAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ꯆꯤꯟꯖꯥꯛ $count ꯍꯥꯞꯆꯤꯟꯗꯦ',
      one: 'ꯆꯤꯟꯖꯥꯛ $count ꯍꯥꯞꯆꯤꯟꯗꯦ',
    );
    return '$_temp0';
  }

  @override
  String get checkEstimate => 'ꯆꯥꯎꯔꯥꯛꯀꯤ ꯃꯁꯤꯡ ꯌꯦꯡꯁꯤꯟꯕꯤꯌꯨ';

  @override
  String withProtein(String protein) {
    return 'ꯄ꯭ꯔꯣꯇꯤꯟ $protein g ꯌꯥꯎꯏ';
  }

  @override
  String get mealChanged => 'ꯆꯥꯛ ꯍꯣꯡꯗꯣꯛꯂꯦ';

  @override
  String get micLeftTitle => 'ꯔꯦꯀꯣꯔꯗꯤꯡ ꯂꯦꯞꯈ꯭ꯔꯦ';

  @override
  String get micLeft =>
      'ꯑꯗꯣꯝꯅ ꯑꯦꯞ ꯑꯁꯤ ꯊꯥꯗꯣꯛꯂꯕꯗꯤ ꯅꯠꯇ꯭ꯔꯒ ꯁ꯭ꯀ꯭ꯔꯤꯟ ꯃꯨꯠꯂꯕꯗꯤ ꯃꯁꯤ ꯂꯣꯢ꯫ ꯀꯔꯤꯃꯠꯇ ꯊꯥꯈꯤꯗꯦ꯫';

  @override
  String get setupLeft => 'ꯁꯦꯠꯑꯞ ꯁꯦꯚ ꯇꯧꯗꯦ';

  @override
  String get photosTitle => 'ꯆꯥꯛꯀꯤ ꯐꯣꯇꯣ';

  @override
  String get photosNote => 'ꯑꯗꯣꯝꯅ ꯐꯣꯇꯣ ꯂꯧꯈꯤꯕ ꯆꯥꯛ ꯄꯨꯝꯅꯃꯛ';

  @override
  String get photosEmpty => 'ꯍꯧꯖꯤꯛ ꯐꯥꯎꯕ ꯐꯣꯇꯣ ꯂꯩꯇ꯭ꯔꯤ';

  @override
  String get photosEmptyBody =>
      'ꯐꯣꯇꯣ ꯑꯃꯒ ꯂꯣꯌꯅꯅ ꯆꯥꯛ ꯑꯃ ꯏꯁꯤꯟꯕꯤꯌꯨ, ꯃꯇꯨꯡꯗ ꯃꯐꯝ ꯑꯁꯤꯗ ꯌꯦꯡꯕ ꯌꯥꯒꯅꯤ꯫';

  @override
  String get photosOff => 'ꯐꯣꯇꯣ ꯊꯝꯗꯦ';

  @override
  String get photosOffBody =>
      'ꯃꯁꯤ ꯑꯣꯟ ꯇꯧꯕꯤꯌꯨ, ꯑꯗꯨꯗꯤ ꯑꯗꯣꯝꯅ ꯏꯁꯤꯟꯕ ꯆꯥꯛ ꯈꯨꯗꯤꯡꯃꯛꯀꯤ ꯐꯣꯇꯣ ꯐꯣꯟ ꯑꯁꯤꯗ ꯂꯩꯒꯅꯤ꯫';

  @override
  String get photosFailed => 'ꯑꯗꯣꯝꯒꯤ ꯐꯣꯇꯣꯁꯤꯡ ꯄꯥꯕ ꯉꯝꯈꯤꯗꯦ꯫';

  @override
  String get photosWhere =>
      'ꯑꯗꯣꯝꯒꯤ ꯐꯣꯇꯣꯁꯤꯡ ꯐꯣꯟ ꯑꯁꯤ ꯈꯛꯇꯗ ꯂꯩ꯫ ꯕꯦꯀꯑꯞꯇ ꯃꯈꯣꯌꯁꯨ ꯍꯥꯞꯄ ꯌꯥꯏ꯫';

  @override
  String get photosDeleteAll => 'ꯐꯣꯇꯣ ꯄꯨꯝꯅꯃꯛ ꯗꯤꯂꯤꯠ ꯇꯧꯕꯤꯌꯨ';

  @override
  String get photosDeleteAllTitle => 'ꯆꯥꯛꯀꯤ ꯐꯣꯇꯣ ꯄꯨꯝꯅꯃꯛ ꯗꯤꯂꯤꯠ ꯇꯧꯒꯗ꯭ꯔꯥ?';

  @override
  String get photosDeleteAllBody =>
      'ꯑꯗꯣꯝꯒꯤ ꯆꯥꯛ ꯑꯃꯁꯨꯡ ꯃꯈꯣꯌꯒꯤ ꯀꯦꯂꯣꯔꯤꯗꯤ ꯂꯩꯒꯅꯤ꯫ ꯐꯣꯇꯣꯁꯤꯡꯗꯤ ꯍꯟꯅ ꯐꯪꯕ ꯉꯝꯂꯔꯣꯢ꯫';

  @override
  String get photosDeleted => 'ꯐꯣꯇꯣ ꯄꯨꯝꯅꯃꯛ ꯗꯤꯂꯤꯠ ꯇꯧꯔꯦ';

  @override
  String get photosNotDeleted => 'ꯐꯣꯇꯣꯁꯤꯡ ꯗꯤꯂꯤꯠ ꯇꯧꯈꯤꯗꯦ꯫ ꯑꯃꯨꯛ ꯍꯟꯅ ꯍꯣꯠꯅꯕꯤꯌꯨ꯫';

  @override
  String get photoDelete => 'ꯐꯣꯇꯣ ꯗꯤꯂꯤꯠ ꯇꯧꯕꯤꯌꯨ';

  @override
  String get photoDeleted => 'ꯐꯣꯇꯣ ꯗꯤꯂꯤꯠ ꯇꯧꯔꯦ';

  @override
  String get photoNotDeleted => 'ꯐꯣꯇꯣ ꯑꯁꯤ ꯗꯤꯂꯤꯠ ꯇꯧꯈꯤꯗꯦ꯫ ꯑꯃꯨꯛ ꯍꯟꯅ ꯍꯣꯠꯅꯕꯤꯌꯨ꯫';

  @override
  String get photoKept => 'ꯐꯣꯇꯣ ꯁꯦꯚ ꯇꯧꯔꯦ';

  @override
  String get photoKeptNote => 'ꯑꯗꯣꯝꯒꯤ ꯆꯥꯛꯀꯤ ꯐꯣꯇꯣ ꯄꯨꯝꯅꯃꯛ ꯌꯦꯡꯕꯤꯌꯨ';

  @override
  String get photoOpen => 'ꯑꯗꯣꯝꯒꯤ ꯆꯥꯛꯀꯤ ꯐꯣꯇꯣ, ꯍꯥꯡꯗꯣꯛꯄꯤꯌꯨ';

  @override
  String photoOf(int n, int count) {
    return 'ꯐꯣꯇꯣ $count ꯒꯤ $n';
  }

  @override
  String get engineTitle => 'ꯏꯟꯖꯤꯟ';

  @override
  String get engineQuestion => 'ꯀꯅꯥꯅ ꯀꯔꯤ ꯇꯧꯕꯒꯦ?';

  @override
  String get engineIntro =>
      'CaloLens ꯀꯤ ꯃꯁꯥꯒꯤ ꯁꯔꯚꯔ ꯂꯩꯇꯦ, ꯃꯁꯥꯒꯤ AI ꯁꯨ ꯂꯩꯇꯦ꯫ ꯃꯁꯤ ꯑꯗꯣꯝꯅ ꯈꯟꯕ AI ꯁꯔꯚꯤꯁꯁꯤꯡꯗ ꯑꯗꯣꯝꯒꯤ ꯑꯦꯀꯥꯎꯟꯠ ꯁꯤꯖꯤꯟꯅꯗꯨꯅ ꯊꯕꯛ ꯇꯧꯢ, ꯑꯃꯁꯨꯡ ꯊꯕꯛ ꯈꯨꯗꯤꯡꯃꯛ ꯇꯣꯉꯥꯟꯕ ꯁꯔꯚꯤꯁ ꯑꯃꯗ ꯄꯤꯕ ꯌꯥꯢ꯫';

  @override
  String get readAgain => 'ꯄꯥꯗꯨꯅ ꯌꯥꯕꯤꯌꯨ';

  @override
  String get setupTitle => 'ꯑꯗꯣꯝꯒꯤ API ꯀꯤꯒꯤꯗꯃꯛ ꯇꯥꯛꯄ';

  @override
  String get setupBest => 'ꯈ꯭ꯋꯥꯢꯗꯒꯤ ꯐꯕ ꯔꯤꯖꯜꯠ';

  @override
  String get setupLow => 'ꯈ꯭ꯋꯥꯢꯗꯒꯤ ꯍꯣꯡꯕ ꯃꯃꯜ';

  @override
  String get setupOne => 'ꯀꯝꯄꯦꯅꯤ ꯑꯃ ꯈꯛꯇ';

  @override
  String get setupOneNote => 'ꯄꯨꯝꯅꯃꯛ ꯑꯗꯣꯝꯅ ꯈꯟꯕ ꯀꯝꯄꯦꯅꯤ ꯑꯗꯨꯗ ꯊꯥꯢ';

  @override
  String setupOnly(String provider) {
    return '$provider ꯈꯛꯇ';
  }

  @override
  String get setupOwn => 'ꯑꯗꯣꯝꯅ ꯈꯟꯖꯕ';

  @override
  String setupAll(String provider) {
    return '$provider: ꯄꯨꯝꯅꯃꯛ꯫';
  }

  @override
  String setupAllBut(String provider, String jobs) {
    return '$provider: $jobs ꯅꯠꯇꯅ ꯑꯇꯩ ꯄꯨꯝꯅꯃꯛ꯫';
  }

  @override
  String setupPart(String provider, String jobs) {
    return '$provider: $jobs꯫';
  }

  @override
  String setupRest(String provider) {
    return '$provider: ꯂꯦꯝꯍꯧꯔꯤꯕ ꯄꯨꯝꯅꯃꯛ꯫';
  }

  @override
  String andJoin(String first, String last) {
    return '$first ꯑꯃꯁꯨꯡ $last';
  }

  @override
  String get jobsTitle => 'ꯊꯕꯛ ꯈꯨꯗꯤꯡꯃꯛ';

  @override
  String get jobsUnderstand => 'ꯆꯥꯛ ꯑꯁꯤ ꯈꯪꯕ';

  @override
  String get jobsDecide => 'ꯑꯆꯨꯝꯕ ꯆꯤꯟꯖꯥꯛ ꯑꯃꯁꯨꯡ ꯆꯥꯡ ꯈꯟꯕ';

  @override
  String get jobsTell => 'ꯃꯗꯨꯒꯤ ꯃꯔꯃꯗ ꯑꯗꯣꯝꯗ ꯍꯥꯢꯕ';

  @override
  String modelBy(String model, String provider) {
    return '$model, $provider';
  }

  @override
  String get keysTitle => 'ꯑꯗꯣꯝꯒꯤ API ꯀꯤ';

  @override
  String get keyReady => 'API ꯀꯤ ꯁꯦꯚ ꯇꯧꯔꯦ';

  @override
  String get googleNote => 'ꯐꯣꯇꯣ, ꯈꯣꯟꯖꯦꯜ ꯑꯃꯁꯨꯡ ꯈꯣꯟꯖꯦꯜ ꯊꯣꯛꯅ ꯄꯥꯕ';

  @override
  String get googleData =>
      'Google ꯒꯤ ꯇꯔꯝꯁꯅ ꯍꯥꯢ, ꯁꯔꯚꯤꯁ ꯑꯁꯤ ꯄ꯭ꯔꯣꯐꯦꯁꯅꯦꯜ ꯅꯠꯇ꯭ꯔꯒ ꯕꯤꯖꯤꯅꯦꯁ ꯑꯣꯢꯅ ꯁꯤꯖꯤꯟꯅꯅꯕꯅꯤ, ꯀꯟꯁ꯭ꯌꯨꯃꯔꯁꯤꯡꯒꯤꯗꯃꯛ ꯅꯠꯇꯦ, ꯑꯃꯁꯨꯡ ꯆꯍꯤ ꯁꯨꯔꯕ ꯃꯤꯑꯣꯢꯁꯤꯡ ꯈꯛꯇꯒꯤꯅꯤ꯫ ꯐ꯭ꯔꯤ API ꯀꯤ ꯁꯤꯖꯤꯟꯅꯔꯕꯗꯤ, Google ꯅ ꯃꯁꯤꯒꯤ ꯄ꯭ꯔꯣꯗꯛꯇꯁꯤꯡ ꯐꯒꯠꯍꯟꯅꯕ ꯑꯗꯣꯝꯒꯤ ꯐꯣꯇꯣ ꯑꯃꯁꯨꯡ ꯋꯥꯍꯩ ꯁꯤꯖꯤꯟꯅꯕ ꯌꯥꯢ, ꯑꯃꯁꯨꯡ ꯃꯤꯑꯣꯢꯁꯤꯡꯅ ꯃꯗꯨ ꯄꯥꯕ ꯌꯥꯢ꯫ ꯕꯤꯂꯤꯡ ꯑꯣꯟ ꯇꯧꯔꯕꯗꯤ ꯃꯁꯤ ꯇꯧꯗꯦ꯫ ꯌꯨꯔꯣꯄꯤꯌꯟ ꯏꯀꯣꯅꯣꯃꯤꯛ ꯑꯦꯔꯤꯌꯥ (EEA), ꯁ꯭ꯋꯤꯠꯖꯔꯂꯦꯟꯗ ꯑꯃꯁꯨꯡ ꯌꯨꯅꯥꯏꯇꯦꯗ ꯀꯤꯡꯗꯝꯗ ꯕꯤꯂꯤꯡ ꯃꯊꯧ ꯇꯥꯢ꯫ ꯑꯗꯣꯝꯅ ꯌꯥꯗ꯭ꯔꯤꯉꯩꯗ ꯇꯔꯝꯁ ꯄꯥꯕꯤꯌꯨ꯫';

  @override
  String get readTerms => 'ꯇꯔꯝꯁ ꯄꯥꯕꯤꯌꯨ';

  @override
  String get whichKey => 'API ꯀꯤ ꯀꯔꯝꯕ ꯑꯃ ꯂꯧꯒꯗꯒꯦ?';

  @override
  String get whichKeySarvam =>
      'API ꯀꯤ ꯑꯃ: Sarvam AI ꯅ ꯊꯕꯛ ꯈꯨꯗꯤꯡꯃꯛ ꯇꯧꯢ, ꯑꯃꯁꯨꯡ ꯃꯁꯤ ꯏꯟꯗꯤꯌꯥꯒꯤ ꯂꯣꯟꯁꯤꯡꯒꯤꯗꯃꯛ ꯁꯦꯝꯕꯅꯤ꯫ ꯑꯩꯈꯣꯌꯅ ꯑꯁꯦꯡꯕ ꯆꯥꯛꯇ ꯍꯣꯠꯅꯈ꯭ꯔꯕ AI ꯁꯔꯚꯤꯁ ꯃꯁꯤ ꯈꯛꯇꯅꯤ꯫';

  @override
  String get whichKeyGoogle =>
      'API ꯀꯤ ꯑꯃ: Google ꯅꯁꯨ ꯊꯕꯛ ꯈꯨꯗꯤꯡꯃꯛ ꯇꯧꯢ, ꯑꯃꯁꯨꯡ ꯐ꯭ꯔꯤ ꯄ꯭ꯂꯥꯟ ꯑꯃ ꯂꯩ꯫ ꯐ꯭ꯔꯤ API ꯀꯤ ꯁꯤꯖꯤꯟꯅꯔꯕꯗꯤ, ꯑꯗꯣꯝꯅ ꯊꯥꯕ ꯑꯗꯨ Google ꯅ ꯁꯤꯖꯤꯟꯅꯕ ꯌꯥꯢ ꯑꯃꯁꯨꯡ ꯃꯤꯑꯣꯢꯁꯤꯡꯅ ꯄꯥꯕ ꯌꯥꯢ꯫';

  @override
  String get whichKeyTwo =>
      'API ꯀꯤ ꯑꯅꯤ: Sarvam AI ꯑꯃꯁꯨꯡ Google꯫ Google ꯅ ꯐꯣꯇꯣ ꯌꯦꯡꯉꯤ, ꯂꯦꯝꯍꯧꯔꯤꯕ ꯄꯨꯝꯅꯃꯛ Sarvam AI ꯅ ꯇꯧꯢ꯫';

  @override
  String get whichKeyOthers =>
      'OpenAI ꯗ ꯃꯐꯝ ꯑꯁꯤꯗ ꯈꯣꯟꯖꯦꯜ ꯊꯣꯛꯅ ꯄꯥꯕ ꯌꯥꯎꯗꯦ, ꯑꯃꯁꯨꯡ Anthropic ꯇ ꯈꯣꯟꯖꯦꯜ ꯑꯃꯠꯇ ꯌꯥꯎꯗꯦ꯫ ꯃꯈꯣꯢ ꯑꯅꯤꯃꯛ Sarvam AI ꯅꯠꯇ꯭ꯔꯒ Google ꯒ ꯂꯣꯌꯅꯅ ꯈ꯭ꯋꯥꯢꯗꯒꯤ ꯐꯅ ꯊꯕꯛ ꯇꯧꯢ꯫';

  @override
  String get whichKeyHonest =>
      'ꯄꯥꯎꯇꯥꯛ ꯑꯁꯤ AI ꯁꯔꯚꯤꯁꯁꯤꯡꯅ ꯃꯈꯣꯌꯒꯤ ꯃꯣꯗꯦꯜꯒꯤ ꯃꯔꯃꯗ ꯍꯥꯢꯕ ꯑꯃꯁꯨꯡ Sarvam AI ꯑꯩꯈꯣꯌꯅ ꯌꯦꯡꯁꯤꯟꯕꯗꯒꯤꯅꯤ꯫ AI ꯁꯔꯚꯤꯁꯁꯤꯡꯒꯤ ꯃꯔꯛꯇ ꯐꯣꯇꯣ ꯑꯩꯈꯣꯌꯅ ꯆꯥꯡꯗꯝꯅꯗ꯭ꯔꯤ꯫';

  @override
  String get howTitle => 'CaloLens ꯅ ꯀꯔꯝꯅ ꯊꯕꯛ ꯇꯧꯕꯒꯦ';

  @override
  String get howNote => 'ꯐꯣꯇꯣ ꯑꯃꯗꯒꯤ ꯃꯁꯤꯡ ꯑꯃ ꯐꯥꯎꯕ, ꯈꯣꯡꯊꯥꯡ ꯈꯨꯗꯤꯡꯃꯛ';

  @override
  String get jobPhotoAbout =>
      'ꯑꯗꯣꯝꯒꯤ ꯐꯣꯇꯣ ꯌꯦꯡꯗꯨꯅ ꯆꯤꯟꯖꯥꯛ ꯈꯨꯗꯤꯡꯃꯛꯀꯤ ꯃꯃꯤꯡ ꯑꯃꯁꯨꯡ ꯆꯥꯡ ꯍꯥꯢ꯫';

  @override
  String get jobTextAbout =>
      'ꯑꯗꯣꯝꯅ ꯇꯥꯏꯞ ꯇꯧꯕ ꯅꯠꯇ꯭ꯔꯒ ꯉꯥꯡꯕ ꯑꯗꯨ ꯄꯥꯗꯨꯅ ꯆꯤꯟꯖꯥꯛꯀꯤ ꯃꯃꯤꯡ ꯍꯥꯢ꯫ ꯆꯤꯟꯖꯥꯛꯀꯤ ꯇꯦꯕꯜꯗ ꯌꯥꯎꯗꯕ ꯆꯤꯟꯖꯥꯛ ꯑꯃꯒꯤ ꯆꯥꯎꯔꯥꯛꯀꯤ ꯃꯁꯤꯡꯁꯨ ꯄꯤꯢ꯫';

  @override
  String get jobPhotoDecisionAbout =>
      'ꯐꯣꯇꯣ ꯑꯗꯨ ꯑꯃꯨꯛ ꯍꯟꯅ ꯌꯦꯡꯗꯨꯅ ꯑꯇꯦꯟꯕ ꯋꯥꯍꯪꯁꯤꯡꯒꯤ ꯄꯥꯎꯈꯨꯝ ꯄꯤꯢ꯫ ꯃꯁꯤ ꯇꯦꯕꯜꯒꯤ ꯀꯔꯝꯕ ꯆꯤꯟꯖꯥꯛꯅꯣ? ꯀꯌꯥ ꯌꯥꯝꯕꯒꯦ? ꯊꯥꯎ ꯀꯌꯥ ꯌꯥꯎꯕꯒꯦ? ꯁꯣꯢꯗꯅ ꯈꯪꯗ꯭ꯔꯕꯗꯤ, ꯑꯦꯞ ꯑꯁꯤꯅ ꯑꯗꯣꯝꯗ ꯍꯪꯉꯤ꯫';

  @override
  String get jobTextDecisionAbout =>
      'ꯑꯗꯣꯝꯒꯤ ꯋꯥꯍꯩ ꯑꯃꯨꯛ ꯍꯟꯅ ꯄꯥꯗꯨꯅ ꯑꯇꯦꯟꯕ ꯋꯥꯍꯪꯁꯤꯡꯒꯤ ꯄꯥꯎꯈꯨꯝ ꯄꯤꯢ꯫ ꯃꯁꯤ ꯇꯦꯕꯜꯒꯤ ꯀꯔꯝꯕ ꯆꯤꯟꯖꯥꯛꯅꯣ? ꯊꯥꯎ ꯀꯌꯥ ꯌꯥꯎꯕꯒꯦ? ꯁꯣꯢꯗꯅ ꯈꯪꯗ꯭ꯔꯕꯗꯤ, ꯑꯦꯞ ꯑꯁꯤꯅ ꯑꯗꯣꯝꯗ ꯍꯪꯉꯤ꯫';

  @override
  String get jobSummaryAbout =>
      'ꯁꯦꯚ ꯇꯧꯔꯕ ꯆꯥꯛ ꯑꯃꯒꯤ ꯃꯔꯃꯗ ꯋꯥꯍꯩ ꯄꯔꯦꯡ ꯈꯔ ꯏꯏ, ꯑꯗꯣꯝꯅ ꯀꯟꯐꯔꯝ ꯇꯧꯔꯕ ꯃꯁꯤꯡꯁꯤꯡ ꯈꯛꯇꯗꯒꯤ꯫';

  @override
  String get jobSpeechAbout => 'ꯑꯗꯣꯝꯅ ꯉꯥꯡꯕ ꯑꯗꯨ ꯏꯏ꯫';

  @override
  String get jobVoiceAbout => 'ꯁꯝꯃꯔꯤ ꯑꯗꯨ ꯑꯗꯣꯝꯗ ꯄꯥꯗꯨꯅ ꯇꯥꯍꯟꯂꯤ꯫';

  @override
  String get jobPhotoOff => 'ꯆꯤꯟꯖꯥꯛ ꯑꯗꯣꯝꯅ ꯈꯟꯒꯅꯤ, ꯅꯠꯇ꯭ꯔꯒ ꯊꯨꯅ ꯊꯤꯕꯅ ꯇꯥꯛꯀꯅꯤ';

  @override
  String get jobTextOff => 'ꯐꯣꯟ ꯑꯁꯤꯒꯤ ꯑꯔꯥꯢꯕ ꯔꯨꯜꯁꯤꯡꯅ ꯆꯤꯟꯖꯥꯛ ꯊꯤꯒꯅꯤ';

  @override
  String get jobDecisionOff =>
      'ꯑꯔꯥꯢꯕ ꯔꯨꯜꯁꯤꯡꯅ ꯈꯟꯒꯅꯤ, ꯑꯃꯁꯨꯡ ꯑꯦꯞ ꯑꯁꯤꯅ ꯑꯗꯣꯝꯗ ꯍꯦꯟꯅ ꯍꯪꯒꯅꯤ';

  @override
  String get jobSummaryOff => 'ꯑꯦꯞ ꯑꯁꯤꯅ ꯑꯔꯥꯢꯕ ꯋꯥꯍꯩ ꯄꯔꯦꯡ ꯑꯃ ꯏꯒꯅꯤ';

  @override
  String get jobSpeechOff => 'ꯃꯗꯨꯒꯤ ꯃꯍꯨꯠꯇ ꯑꯗꯣꯝꯅ ꯇꯥꯏꯞ ꯇꯧꯒꯅꯤ';

  @override
  String get jobVoiceOff => 'ꯈꯣꯟꯖꯦꯜ ꯊꯣꯛꯅ ꯄꯥꯔꯣꯢ';

  @override
  String jobIsOff(String job) {
    return '$job: ꯑꯣꯐ';
  }

  @override
  String jobNowBy(String job, String model) {
    return '$job: $model';
  }

  @override
  String get withoutAi => 'AI ꯌꯥꯎꯗꯅ';

  @override
  String get moreProviders => 'ꯑꯇꯩ AI ꯁꯔꯚꯤꯁꯁꯤꯡ';

  @override
  String get addKey => 'ꯑꯗꯣꯝꯒꯤ API ꯀꯤ ꯍꯥꯞꯆꯤꯟꯕꯤꯌꯨ';

  @override
  String get addServer => 'ꯃꯁꯤꯒꯤ ꯑꯦꯗ꯭ꯔꯦꯁ ꯍꯥꯞꯆꯤꯟꯕꯤꯌꯨ';

  @override
  String get suggested => 'ꯇꯥꯛꯄ';

  @override
  String get freeTier => 'ꯐ꯭ꯔꯤ ꯄ꯭ꯂꯥꯟ';

  @override
  String get traitStrongest => 'ꯈ꯭ꯋꯥꯢꯗꯒꯤ ꯍꯩꯕ, ꯍꯦꯟꯅ ꯇꯞꯄ ꯑꯃꯁꯨꯡ ꯍꯦꯟꯅ ꯃꯃꯜ ꯇꯥꯡꯕ';

  @override
  String get traitBalanced => 'ꯆꯥꯡ ꯅꯥꯢꯕ';

  @override
  String get traitFast => 'ꯊꯨꯕ, ꯃꯃꯜ ꯍꯣꯡꯕ';

  @override
  String get traitDecides => 'ꯈꯟꯅꯕ ꯁꯦꯝꯕ, ꯀꯌꯥ ꯁꯣꯢꯗꯕꯒꯦ ꯍꯥꯢ';

  @override
  String get traitIndian => 'ꯏꯟꯗꯤꯌꯥꯒꯤ ꯂꯣꯟꯁꯤꯡꯒꯤꯗꯃꯛ ꯁꯦꯝꯕ';

  @override
  String priceTokens(String input, String output) {
    return 'ꯊꯥꯕ $input, ꯄꯥꯎꯈꯨꯝ $output';
  }

  @override
  String priceTokensIn(String input) {
    return 'ꯊꯥꯕ $input, ꯄꯥꯎꯈꯨꯝ ꯐ꯭ꯔꯤ';
  }

  @override
  String priceMinute(String price) {
    return 'ꯃꯤꯅꯤꯠ ꯑꯃꯗ $price';
  }

  @override
  String priceCharacters(String price) {
    return 'ꯃꯌꯦꯛ 1,000 ꯗ $price';
  }

  @override
  String get priceNote =>
      'ꯗꯤꯁꯦꯝꯕꯔ 2026 ꯒꯤ ꯂꯤꯁꯠꯀꯤ ꯃꯃꯜꯅꯤ, ꯇꯦꯛꯁ ꯍꯥꯞꯇ꯭ꯔꯤꯉꯩꯒꯤꯅꯤ꯫ ꯉꯁꯤꯒꯤ ꯃꯃꯜ ꯑꯗꯣꯝꯒꯤ AI ꯁꯔꯚꯤꯁ ꯃꯁꯥꯒꯤ ꯄꯦꯖꯇ ꯂꯩ꯫';

  @override
  String get openaiNoVoice =>
      'OpenAI ꯅ ꯈꯣꯟꯖꯦꯜ ꯊꯣꯛꯅ ꯄꯥꯕ ꯃꯣꯗꯦꯜꯁꯤꯡ ꯖꯅꯨꯋꯥꯔꯤ 6, 2027 ꯗ ꯂꯣꯢꯁꯤꯟꯒꯅꯤ, ꯃꯔꯝ ꯑꯗꯨꯅ CaloLens ꯅ ꯃꯗꯨ ꯄꯤꯗꯦ꯫';

  @override
  String cannotDo(String provider) {
    return '$provider ꯑꯁꯤꯗ ꯃꯁꯤꯒꯤꯗꯃꯛ ꯃꯣꯗꯦꯜ ꯂꯩꯇꯦ꯫';
  }

  @override
  String otherModelsOf(String provider) {
    return '$provider ꯒꯤ ꯑꯇꯩ ꯃꯣꯗꯦꯜ';
  }

  @override
  String modelCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'ꯃꯣꯗꯦꯜ $n',
      one: 'ꯃꯣꯗꯦꯜ $n',
    );
    return '$_temp0';
  }

  @override
  String get otherModelsNote =>
      'ꯉꯁꯤ ꯑꯗꯣꯝꯒꯤ AI ꯁꯔꯚꯤꯁꯀꯤ ꯂꯤꯁꯠꯇ ꯂꯩ꯫ ꯃꯈꯣꯢ ꯑꯁꯤ CaloLens ꯇ ꯀꯅꯥꯅꯁꯨ ꯍꯣꯠꯅꯗ꯭ꯔꯤ꯫';

  @override
  String get loadingModels => 'ꯉꯁꯤꯒꯤ ꯃꯣꯗꯦꯜꯁꯤꯡ ꯊꯤꯔꯤ';

  @override
  String get listNotLoaded =>
      'ꯉꯁꯤꯒꯤ ꯂꯤꯁꯠ ꯂꯣꯗ ꯇꯧꯕ ꯉꯝꯈꯤꯗꯦ꯫ ꯃꯁꯤ ꯚꯔꯖꯟ ꯑꯁꯤꯅ ꯈꯪꯕ ꯃꯣꯗꯦꯜꯁꯤꯡꯅꯤ꯫';

  @override
  String get serverNoList => 'ꯁꯔꯚꯔ ꯑꯁꯤꯅ ꯃꯁꯤꯒꯤ ꯃꯣꯗꯦꯜꯁꯤꯡꯒꯤ ꯂꯤꯁꯠ ꯄꯤꯗꯦ꯫';

  @override
  String get modelGone => 'AI ꯁꯔꯚꯤꯁꯀꯤ ꯂꯤꯁꯠꯇ ꯂꯩꯇ꯭ꯔꯦ꯫ ꯑꯇꯣꯞꯄ ꯑꯃ ꯈꯟꯕꯤꯌꯨ꯫';

  @override
  String get modelNameServer => 'ꯑꯗꯣꯝꯒꯤ ꯁꯔꯚꯔꯅ ꯀꯧꯕ ꯃꯃꯤꯡ ꯑꯗꯨꯃꯛ';

  @override
  String get useIt => 'ꯁꯤꯖꯤꯟꯅꯕꯤꯌꯨ';

  @override
  String get pickMainModel => 'ꯀꯔꯝꯕ ꯃꯣꯗꯦꯜ?';

  @override
  String get speakNotSet =>
      'ꯈꯣꯟꯖꯦꯜ ꯇꯦꯛꯁꯇ ꯑꯣꯟꯊꯣꯛꯄ ꯍꯧꯖꯤꯛ ꯐꯥꯎꯕ ꯀꯅꯥꯅꯁꯨ ꯇꯧꯗ꯭ꯔꯤ꯫ ꯀꯅꯥꯅ ꯇꯧꯒꯗꯒꯦ ꯈꯟꯕꯤꯌꯨ꯫';

  @override
  String get placePhone => 'ꯐꯣꯟ ꯑꯁꯤꯗ';

  @override
  String get placeProvider => 'AI ꯁꯔꯚꯤꯁꯇ ꯊꯥꯕ';

  @override
  String get placeYou => 'ꯑꯗꯣꯝ';

  @override
  String get mapTable => 'ꯆꯤꯟꯖꯥꯛꯀꯤ ꯇꯦꯕꯜ';

  @override
  String get mapMaths => 'ꯍꯤꯁꯥꯕ';

  @override
  String get mapDiary => 'ꯗꯥꯌꯔꯤ';

  @override
  String get mapPhoto => 'ꯐꯣꯇꯣ';

  @override
  String get mapVoice => 'ꯈꯣꯟꯖꯦꯜ';

  @override
  String get mapWordsIn => 'ꯋꯥꯍꯩ';

  @override
  String mapWords(String providers) {
    return 'ꯗ꯭ꯔꯣꯏꯡ ꯑꯃ꯫ ꯑꯗꯣꯝꯅ ꯐꯣꯟꯗ ꯐꯣꯇꯣ, ꯈꯣꯟꯖꯦꯜ ꯅꯠꯇ꯭ꯔꯒ ꯋꯥꯍꯩ ꯄꯤꯢ꯫ ꯆꯤꯟꯖꯥꯛꯀꯤ ꯇꯦꯕꯜ, ꯍꯤꯁꯥꯕ ꯑꯃꯁꯨꯡ ꯗꯥꯌꯔꯤ ꯐꯣꯟꯗ ꯂꯩ꯫ ꯃꯁꯤꯅ $providers ꯑꯁꯤꯗ ꯃꯇꯦꯡ ꯍꯪꯉꯤ ꯑꯃꯁꯨꯡ ꯋꯥꯍꯩ ꯍꯟꯅ ꯐꯪꯉꯤ꯫';
  }

  @override
  String get mapWordsOffline =>
      'ꯗ꯭ꯔꯣꯏꯡ ꯑꯃ꯫ ꯑꯗꯣꯝꯅ ꯐꯣꯟꯗ ꯐꯣꯇꯣ, ꯈꯣꯟꯖꯦꯜ ꯅꯠꯇ꯭ꯔꯒ ꯋꯥꯍꯩ ꯄꯤꯢ꯫ ꯆꯤꯟꯖꯥꯛꯀꯤ ꯇꯦꯕꯜ, ꯍꯤꯁꯥꯕ ꯑꯃꯁꯨꯡ ꯗꯥꯌꯔꯤ ꯐꯣꯟꯗ ꯂꯩ꯫ ꯐꯣꯟꯗꯒꯤ ꯀꯔꯤꯃꯠꯇ ꯃꯄꯥꯟꯗ ꯊꯣꯛꯇꯦ꯫';

  @override
  String get mapNote =>
      'ꯐꯣꯇꯣ, ꯑꯗꯣꯝꯒꯤ ꯈꯣꯟꯖꯦꯜ ꯅꯠꯇ꯭ꯔꯒ ꯋꯥꯍꯩ ꯃꯄꯥꯟꯗ ꯊꯥꯢ꯫ ꯃꯃꯤꯡ, ꯈꯟꯕ ꯑꯃꯁꯨꯡ ꯋꯥꯍꯩ ꯄꯔꯦꯡꯁꯤꯡ ꯍꯟꯅ ꯐꯪꯉꯤ꯫ ꯀꯦꯂꯣꯔꯤꯒꯤ ꯍꯤꯁꯥꯕ ꯐꯣꯟꯅ ꯇꯧꯢ꯫';

  @override
  String get mapNoteOffline =>
      'ꯍꯧꯖꯤꯛ ꯐꯣꯟꯗꯒꯤ ꯀꯔꯤꯃꯠꯇ ꯃꯄꯥꯟꯗ ꯊꯣꯛꯇꯦ꯫ API ꯀꯤ ꯂꯩꯔꯕꯗꯤ, ꯃꯁꯤꯒꯤ ꯃꯈꯥꯗ AI ꯁꯔꯚꯤꯁ ꯑꯃ ꯎꯠꯀꯅꯤ꯫';

  @override
  String get howHeadline => 'AI ꯅ ꯆꯤꯟꯖꯥꯛꯀꯤ ꯃꯃꯤꯡ ꯍꯥꯢ꯫ ꯐꯣꯟꯅ ꯍꯤꯁꯥꯕ ꯇꯧꯢ꯫';

  @override
  String get howIntro =>
      'ꯄ꯭ꯂꯦꯠꯇ ꯀꯔꯤ ꯂꯩꯕꯒꯦ ꯎꯕꯗ AI ꯍꯩ, ꯑꯗꯨꯕꯨ ꯃꯁꯤꯒꯤ ꯀꯦꯂꯣꯔꯤ ꯈꯪꯕꯗ ꯍꯩꯇꯦ꯫ ꯃꯔꯝ ꯑꯗꯨꯅ CaloLens ꯅ AI ꯗ ꯃꯃꯤꯡ ꯑꯃꯁꯨꯡ ꯈꯟꯕ ꯍꯪꯉꯤ, ꯃꯁꯤꯡꯁꯤꯡꯗꯤ ꯆꯤꯟꯖꯥꯛꯀꯤ ꯇꯦꯕꯜꯗ ꯊꯤꯢ꯫';

  @override
  String get howSteps => 'ꯆꯥꯛ ꯑꯃ, ꯈꯣꯡꯊꯥꯡ ꯈꯨꯗꯤꯡꯃꯛ';

  @override
  String jobIs(String what, String who) {
    return '$what: $who';
  }

  @override
  String get how1 => 'ꯑꯗꯣꯝꯅ ꯆꯥꯛ ꯎꯠꯂꯤ';

  @override
  String get how1Note => 'ꯐꯣꯇꯣ, ꯑꯗꯣꯝꯒꯤ ꯈꯣꯟꯖꯦꯜ ꯅꯠꯇ꯭ꯔꯒ ꯋꯥꯍꯩ ꯈꯔꯅ꯫';

  @override
  String get how1Photo =>
      'ꯐꯣꯟꯅ ꯐꯣꯇꯣ ꯑꯗꯨ ꯄꯤꯛꯍꯟꯂꯤ ꯑꯃꯁꯨꯡ ꯐꯣꯇꯣ ꯂꯧꯈꯤꯕ ꯃꯐꯝꯒꯤ ꯂꯣꯀꯦꯁꯟ ꯂꯧꯊꯣꯛꯂꯤ꯫';

  @override
  String get how1Voice =>
      'ꯔꯦꯀꯣꯔꯗꯤꯡ ꯑꯃ ꯈ꯭ꯋꯥꯢꯗꯒꯤ ꯁꯥꯡꯕꯗ ꯁꯦꯀꯦꯟꯗ 30 ꯅꯤ, ꯑꯃꯁꯨꯡ ꯊꯥꯔꯕ ꯃꯇꯨꯡꯗ ꯐꯣꯟꯗꯒꯤ ꯈꯨꯗꯛꯇ ꯗꯤꯂꯤꯠ ꯇꯧꯢ꯫';

  @override
  String get how1Other =>
      'ꯊꯤꯕ, ꯕꯥꯔꯀꯣꯗ ꯑꯃꯁꯨꯡ ꯍꯧꯈꯤꯕ ꯅꯨꯃꯤꯠ ꯈꯔꯒꯤ ꯆꯤꯟꯖꯥꯛꯀꯤꯗꯃꯛ AI ꯑꯃꯠꯇ ꯃꯊꯧ ꯇꯥꯗꯦ꯫';

  @override
  String get how1Scan =>
      'ꯄꯦꯀꯦꯠꯀꯤ ꯅ꯭ꯌꯨꯇ꯭ꯔꯤꯁꯟ ꯇꯦꯕꯜ ꯐꯣꯟꯗꯃꯛꯇ ꯄꯥꯢ꯫ ꯁꯦꯚ ꯇꯧꯗ꯭ꯔꯤꯉꯩꯗ ꯑꯗꯣꯝꯅ ꯃꯁꯤꯡꯁꯤꯡ ꯐꯣꯇꯣꯒ ꯆꯥꯡꯗꯝꯅꯩ꯫';

  @override
  String get how2 => 'ꯆꯤꯟꯖꯥꯛꯁꯤꯡꯅ ꯃꯃꯤꯡ ꯐꯪꯉꯤ';

  @override
  String get how2Note =>
      'AI ꯅ ꯆꯥꯛ ꯑꯗꯨ ꯌꯦꯡꯗꯨꯅ ꯍꯥꯢ, ꯈꯨꯗꯝ ꯑꯣꯢꯅ, “ꯗꯥꯜ ꯇꯗꯀꯥ, ꯀꯇꯣꯔꯤ 1”꯫';

  @override
  String get how2More =>
      'ꯃꯁꯤꯅ ꯐꯣꯇꯣ ꯅꯠꯇ꯭ꯔꯒ ꯋꯥꯍꯩ, ꯅꯨꯃꯤꯠꯀꯤ ꯀꯔꯝꯕ ꯆꯥꯛꯅꯣ ꯍꯥꯢꯕ ꯑꯃꯁꯨꯡ ꯑꯗꯣꯝꯅ ꯈꯟꯕ ꯆꯤꯟꯖꯥꯛ ꯃꯈꯜ ꯐꯪꯉꯤ꯫ ꯃꯁꯤꯅ ꯃꯃꯤꯡ, ꯆꯥꯡ ꯑꯃꯁꯨꯡ ꯆꯤꯟꯖꯥꯛ ꯑꯗꯨ ꯀꯔꯝꯅ ꯊꯣꯡꯈꯤꯕꯒꯦ ꯍꯥꯢꯕ ꯄꯥꯎꯈꯨꯝ ꯄꯤꯢ꯫';

  @override
  String get how3 => 'ꯐꯣꯟꯅ ꯃꯈꯣꯌꯕꯨ ꯊꯤꯢ';

  @override
  String get how3Note => 'ꯑꯦꯞ ꯑꯁꯤꯗ ꯌꯥꯎꯕ ꯆꯤꯟꯖꯥꯛ 13,000 ꯗꯒꯤ ꯍꯦꯟꯕ ꯇꯦꯕꯜ ꯑꯃꯗ꯫';

  @override
  String get how3More =>
      'ꯑꯌꯥꯝꯕ ꯑꯁꯤ ꯑꯃꯦꯔꯤꯀꯥꯒꯤ ꯂꯧꯎ ꯁꯤꯡꯎ ꯗꯤꯄꯥꯔꯠꯃꯦꯟꯠꯀꯤ ꯆꯤꯟꯖꯥꯛꯀꯤ ꯗꯦꯇꯥꯗꯒꯤ ꯂꯥꯛꯄꯅꯤ꯫ ꯏꯟꯗꯤꯌꯥꯒꯤ ꯊꯣꯡꯂꯕ ꯆꯤꯟꯖꯥꯛꯁꯤꯡꯗꯤ ꯑꯩꯈꯣꯌꯒꯤ ꯔꯦꯁꯤꯄꯤꯅꯤ, ꯗꯦꯇꯥ ꯑꯗꯨꯃꯛꯇꯒꯤ ꯍꯤꯁꯥꯕ ꯇꯧꯕꯅꯤ, ꯍꯧꯖꯤꯛ ꯐꯥꯎꯕ ꯑꯔꯨꯝꯕ ꯑꯣꯟꯗꯨꯅ ꯌꯦꯡꯁꯤꯟꯗ꯭ꯔꯤ꯫';

  @override
  String get how3Names =>
      'ꯊꯣꯡꯂꯕ ꯆꯤꯟꯖꯥꯛꯁꯤꯡ ꯏꯟꯗꯤꯌꯥꯒꯤ ꯂꯣꯟ ꯀꯌꯥꯒꯤ ꯃꯃꯤꯡꯗꯁꯨ ꯊꯤꯕ ꯌꯥꯢ, ꯑꯃꯁꯨꯡ ꯏꯟꯇꯔꯅꯦꯠ ꯌꯥꯎꯗꯅꯁꯨ ꯌꯥꯢ꯫';

  @override
  String get how3Missing =>
      'ꯆꯤꯟꯖꯥꯛ ꯑꯃ ꯇꯦꯕꯜꯗ ꯌꯥꯎꯗ꯭ꯔꯕꯗꯤ, ꯃꯁꯤꯒꯤ ꯆꯥꯎꯔꯥꯛꯀꯤ ꯃꯁꯤꯡ AI ꯗ ꯍꯪꯕ ꯌꯥꯢ꯫ ꯑꯁꯤꯒꯨꯝꯕ ꯃꯁꯤꯡ ꯑꯁꯤ AI ꯒꯤ ꯆꯥꯎꯔꯥꯛꯀꯤ ꯃꯁꯤꯡꯅꯤ ꯍꯥꯢꯅ ꯃꯇꯝ ꯄꯨꯝꯅꯃꯛꯇ ꯈꯨꯗꯝ ꯇꯥꯛꯂꯤ꯫';

  @override
  String get how4 => 'ꯈ꯭ꯋꯥꯢꯗꯒꯤ ꯆꯨꯅꯕ ꯑꯗꯨ ꯈꯟꯕ';

  @override
  String get how4Note =>
      'ꯃꯁꯤ ꯗꯥꯜ ꯇꯗꯀꯥꯔꯥ ꯅꯠꯇ꯭ꯔꯒ ꯗꯥꯜ ꯃꯈꯅꯤꯔꯥ? ꯀꯇꯣꯔꯤ ꯑꯃꯔꯥ ꯅꯠꯇ꯭ꯔꯒ ꯑꯅꯤꯔꯥ? AI ꯅ ꯈꯟꯒꯅꯤ꯫';

  @override
  String get how4More =>
      'ꯃꯁꯤꯅ ꯇꯦꯕꯜꯒꯤ ꯆꯤꯟꯖꯥꯛ, ꯆꯥꯡ ꯑꯃꯁꯨꯡ ꯊꯥꯎꯒꯤ ꯊꯥꯛ ꯃꯔꯤꯒꯤ ꯃꯔꯛꯇ ꯈꯛꯇ ꯈꯟꯕ ꯉꯝꯃꯤ꯫ ꯈꯟꯕ ꯈꯨꯗꯤꯡꯃꯛꯀ ꯂꯣꯌꯅꯅ ꯀꯌꯥ ꯁꯣꯢꯗꯕꯒꯦ ꯍꯥꯢꯕꯁꯨ ꯍꯥꯢ꯫';

  @override
  String get how4Judge =>
      'ꯈꯟꯅꯕ ꯁꯦꯝꯕ ꯃꯣꯗꯦꯜꯁꯤꯡꯅ ꯁꯣꯢꯗꯕꯒꯤ ꯑꯁꯦꯡꯕ ꯆꯥꯡ ꯄꯤꯢ꯫ ꯑꯇꯩ ꯃꯣꯗꯦꯜꯁꯤꯡꯅꯗꯤ ꯀꯌꯥ ꯁꯣꯢꯗꯕꯒꯦ ꯍꯥꯢꯕ ꯈꯟꯗꯨꯅ ꯈꯛꯇ ꯍꯥꯢ, ꯃꯔꯝ ꯑꯗꯨꯅ ꯑꯦꯞ ꯑꯁꯤꯅ ꯑꯗꯣꯝꯗ ꯍꯦꯟꯅ ꯍꯪꯉꯤ꯫';

  @override
  String get how5 => 'ꯂꯦꯝꯍꯧꯔꯤꯕ ꯑꯗꯨ ꯑꯗꯣꯝꯅ ꯄꯥꯎꯈꯨꯝ ꯄꯤꯢ';

  @override
  String get how5Note => 'ꯁꯣꯢꯗꯅ ꯈꯪꯗꯕ ꯈꯨꯗꯤꯡꯃꯛ ꯑꯇꯦꯟꯕ ꯋꯥꯍꯪ ꯑꯃ ꯑꯣꯢ꯫';

  @override
  String get how5More =>
      'ꯁꯦꯚ ꯇꯧꯗ꯭ꯔꯤꯉꯩꯗ ꯑꯗꯣꯝꯅ ꯆꯤꯟꯖꯥꯛ ꯈꯨꯗꯤꯡꯃꯛ ꯑꯃꯁꯨꯡ ꯆꯥꯡ ꯈꯨꯗꯤꯡꯃꯛ ꯍꯣꯡꯗꯣꯛꯄ ꯌꯥꯢ꯫ ꯑꯗꯣꯝꯅ ꯁꯦꯚ ꯇꯧꯗ꯭ꯔꯤꯕ ꯐꯥꯎꯕ ꯀꯔꯤꯃꯠꯇ ꯁꯦꯚ ꯇꯧꯗꯦ꯫';

  @override
  String get how6 => 'ꯐꯣꯟꯅ ꯍꯤꯁꯥꯕ ꯇꯧꯢ';

  @override
  String get how6Note => 'ꯆꯤꯟꯖꯥꯛꯀꯤ ꯑꯔꯨꯝꯕ × ꯃꯁꯤꯒꯤ 100 g ꯗ ꯌꯥꯎꯕ ꯆꯥꯡ꯫';

  @override
  String get how6Hidden => 'ꯑꯗꯣꯝꯅ ꯃꯁꯤꯡꯁꯤꯡ ꯂꯣꯠꯂꯦ, ꯃꯔꯝ ꯑꯗꯨꯅ ꯃꯐꯝ ꯑꯁꯤꯗ ꯈꯨꯗꯝ ꯎꯠꯇꯦ꯫';

  @override
  String how6Sum(String portion, String food, String per100, String kcal) {
    return '$food, $portion: 100 g ꯗ $per100 kcal ꯌꯥꯎꯏ, ꯃꯔꯝ ꯑꯗꯨꯅ $kcal kcal ꯑꯣꯢ꯫';
  }

  @override
  String get how6Oil =>
      'ꯊꯥꯎ ꯑꯃꯁꯨꯡ ꯘꯤꯅ ꯈ꯭ꯋꯥꯢꯗꯒꯤ ꯌꯥꯝꯅ ꯍꯣꯡꯍꯟꯂꯤ, ꯑꯃꯁꯨꯡ ꯎꯕ ꯈ꯭ꯋꯥꯢꯗꯒꯤ ꯂꯨꯢ꯫ ꯗꯥꯜ ꯑꯗꯨꯃꯛ, ꯊꯥꯎꯒꯤ ꯆꯥꯡ ꯑꯁꯤꯒ ꯂꯣꯌꯅꯅ:';

  @override
  String get how7 => 'ꯗꯥꯌꯔꯤꯅ ꯃꯗꯨ ꯊꯝꯃꯤ';

  @override
  String get how7Note => 'ꯏꯅꯀ꯭ꯔꯤꯞꯇ ꯇꯧꯗꯨꯅ, ꯐꯣꯟ ꯑꯁꯤ ꯈꯛꯇꯗ꯫';

  @override
  String get how7More =>
      'ꯑꯦꯀꯥꯎꯟꯠ ꯂꯩꯇꯦ ꯑꯃꯁꯨꯡ ꯑꯇꯣꯞꯄ ꯃꯐꯝ ꯑꯃꯠꯇꯗ ꯀꯣꯄꯤ ꯂꯩꯇꯦ꯫ ꯕꯦꯀꯑꯞ ꯍꯥꯢꯕꯁꯤ ꯑꯗꯣꯝꯅ ꯁꯦꯝꯕ ꯐꯥꯏꯜ ꯑꯃꯅꯤ꯫';

  @override
  String get how8 => 'ꯑꯗꯣꯝꯅ ꯁꯝꯃꯔꯤ ꯑꯃ ꯐꯪꯉꯤ';

  @override
  String get how8Note => 'ꯑꯗꯣꯝꯒꯤ ꯂꯣꯟꯗ ꯋꯥꯍꯩ ꯄꯔꯦꯡ ꯈꯔ, ꯑꯃꯁꯨꯡ ꯃꯗꯨ ꯄꯥꯅꯕ ꯈꯣꯟꯖꯦꯜ ꯑꯃ꯫';

  @override
  String get how8More =>
      'ꯃꯁꯤꯅ ꯑꯗꯣꯝꯅ ꯀꯟꯐꯔꯝ ꯇꯧꯔꯕ ꯃꯁꯤꯡꯁꯤꯡ ꯈꯛꯇ ꯐꯪꯉꯤ꯫ ꯃꯁꯤꯅ ꯏꯕꯗ ꯑꯇꯣꯞꯄ ꯃꯁꯤꯡ ꯅꯠꯇ꯭ꯔꯒ ꯑꯇꯣꯞꯄ ꯂꯣꯟ ꯌꯥꯎꯔꯕꯗꯤ, ꯑꯦꯞ ꯑꯁꯤꯅ ꯃꯗꯨ ꯂꯥꯡꯊꯣꯛꯂꯒ ꯃꯁꯥꯅ ꯑꯔꯥꯢꯕ ꯋꯥꯍꯩ ꯄꯔꯦꯡ ꯑꯃ ꯏꯏ꯫';

  @override
  String get howLeaves => 'ꯐꯣꯟꯗꯒꯤ ꯃꯄꯥꯟꯗ ꯊꯣꯛꯄ';

  @override
  String get leavesPhoto => 'ꯆꯥꯛꯀꯤ ꯐꯣꯇꯣ ꯑꯃ';

  @override
  String get leavesVoice => 'ꯑꯗꯣꯝꯒꯤ ꯈꯣꯟꯖꯦꯜ';

  @override
  String get leavesWords => 'ꯑꯗꯣꯝꯒꯤ ꯋꯥꯍꯩ';

  @override
  String get leavesNumbers => 'ꯁꯝꯃꯔꯤꯒꯤꯗꯃꯛ, ꯆꯥꯛ ꯑꯃꯒꯤ ꯃꯁꯤꯡꯁꯤꯡ ꯑꯃꯁꯨꯡ ꯑꯗꯣꯝꯒꯤ ꯄꯥꯟꯗꯝ';

  @override
  String get leavesNobody => 'ꯐꯣꯟ ꯑꯁꯤꯗ ꯂꯩ';

  @override
  String get howLimits => 'ꯃꯁꯤꯅ ꯇꯧꯕ ꯉꯝꯗꯕ';

  @override
  String get howLimit1 =>
      'ꯐꯣꯇꯣꯅ ꯊꯥꯎ, ꯆꯤꯅꯤ ꯅꯠꯇ꯭ꯔꯒ ꯃꯈꯥꯗ ꯂꯩꯕ ꯑꯗꯨ ꯎꯠꯇꯦ꯫ ꯃꯔꯝ ꯑꯗꯨꯅ ꯑꯦꯞ ꯑꯁꯤꯅ ꯍꯪꯉꯤ꯫';

  @override
  String get howLimit2 =>
      'ꯌꯨꯝꯗ ꯊꯣꯡꯕ ꯆꯤꯟꯖꯥꯛ ꯇꯦꯕꯜꯗ ꯂꯩꯕ ꯑꯗꯨꯒ ꯀꯩꯗꯧꯉꯩꯗꯁꯨ ꯆꯞ ꯃꯥꯟꯅꯗꯦ꯫ ꯍꯦꯟꯅ ꯅꯛꯅꯅꯕ, ꯆꯤꯟꯖꯥꯛ ꯑꯃ ꯑꯃꯨꯛꯇꯪ ꯑꯔꯨꯝꯕ ꯑꯣꯟꯗꯨꯅ ꯑꯗꯣꯝꯒꯤ ꯆꯤꯟꯖꯥꯛ ꯑꯣꯢꯅ ꯁꯦꯚ ꯇꯧꯕꯤꯌꯨ꯫';

  @override
  String get howLimit3 =>
      'AI ꯅ ꯆꯤꯟꯖꯥꯛ ꯑꯃꯒꯤ ꯃꯃꯤꯡ ꯂꯥꯟꯅ ꯍꯥꯢꯕ ꯌꯥꯢ, ꯑꯗꯨꯝ ꯑꯣꯢꯅꯃꯛ ꯁꯣꯢꯗꯕꯒꯨꯝꯅ ꯍꯥꯢ꯫ ꯁꯦꯚ ꯇꯧꯗ꯭ꯔꯤꯉꯩꯗ ꯃꯃꯤꯡꯁꯤꯡ ꯌꯦꯡꯕꯤꯌꯨ꯫';

  @override
  String sureWords(int share) {
    return 'ꯁꯣꯢꯗꯕ ꯄꯔꯁꯦꯟꯠ $share ꯐꯥꯎꯕꯗ, ꯑꯦꯞ ꯑꯁꯤꯅ ꯑꯗꯣꯝꯗ ꯍꯪꯉꯤ꯫ ꯃꯗꯨꯗꯒꯤ ꯍꯦꯟꯂꯕꯗꯤ ꯃꯁꯥꯅ ꯈꯟꯒꯅꯤ, ꯑꯗꯨꯕꯨ ꯑꯗꯣꯝꯅ ꯃꯗꯨ ꯍꯧꯖꯤꯛꯁꯨ ꯍꯣꯡꯗꯣꯛꯄ ꯌꯥꯢ꯫';
  }

  @override
  String sureBelow(int share) {
    return 'ꯁꯣꯢꯗꯕ $share% ꯗꯒꯤ ꯇꯥꯕ: ꯑꯗꯣꯝꯗ ꯍꯪꯉꯤ';
  }

  @override
  String sureAbove(int share) {
    return '$share% ꯅꯠꯇ꯭ꯔꯒ ꯍꯦꯟꯕ: ꯑꯗꯣꯝꯒꯤꯗꯃꯛ ꯈꯟꯒꯅꯤ';
  }

  @override
  String get priceNoteTokens =>
      '“ꯊꯥꯕ” ꯑꯃꯁꯨꯡ “ꯄꯥꯎꯈꯨꯝ” ꯒꯤ ꯃꯃꯜ ꯑꯁꯤ ꯇꯣꯀꯦꯟ ꯃꯤꯂꯤꯌꯟ ꯑꯃꯒꯤꯅꯤ, ꯇꯣꯀꯦꯟ ꯍꯥꯢꯕꯁꯤ ꯋꯥꯍꯩ ꯅꯠꯇ꯭ꯔꯒ ꯐꯣꯇꯣꯒꯤ ꯃꯆꯦꯠꯁꯤꯡꯅꯤ꯫';

  @override
  String get appLanguage => 'ꯑꯦꯞꯀꯤ ꯂꯣꯟ';

  @override
  String get languageAuto => 'ꯐꯣꯟꯒ ꯃꯥꯟꯅꯕ';

  @override
  String get languageBeta => 'ꯕꯦꯇꯥ';

  @override
  String get languageChanges =>
      'ꯑꯗꯣꯝꯅ ꯈꯟꯕ ꯑꯗꯨꯅ ꯑꯦꯞꯀꯤ ꯋꯥꯍꯩ, ꯑꯩꯈꯣꯌꯒꯤ ꯏꯟꯗꯤꯌꯥꯒꯤ ꯊꯣꯡꯂꯕ ꯆꯤꯟꯖꯥꯛꯀꯤ ꯃꯃꯤꯡ ꯑꯃꯁꯨꯡ ꯆꯥꯛꯀꯤ ꯁꯝꯃꯔꯤ ꯍꯣꯡꯗꯣꯛꯀꯅꯤ꯫ ꯑꯇꯩ ꯆꯤꯟꯖꯥꯛꯁꯤꯡꯗꯤ ꯏꯪꯂꯤꯁꯇ ꯂꯩꯒꯅꯤ꯫';

  @override
  String languageSummaryStays(String language) {
    return 'ꯁꯝꯃꯔꯤꯁꯤꯡ $language ꯗ ꯂꯩꯒꯅꯤ꯫ ꯃꯈꯣꯢ ꯂꯣꯟ ꯑꯁꯤꯗ ꯍꯧꯖꯤꯛ ꯐꯥꯎꯕ ꯐꯪꯗ꯭ꯔꯤ꯫';
  }

  @override
  String get languageByAi =>
      'ꯍꯟꯗꯣꯛꯄ ꯑꯁꯤ AI ꯅ ꯏꯕꯅꯤ, ꯑꯃꯁꯨꯡ ꯏꯃꯥꯂꯣꯟ ꯑꯣꯢꯅ ꯉꯥꯡꯕ ꯃꯤꯑꯣꯢ ꯀꯅꯥꯅꯁꯨ ꯍꯧꯖꯤꯛ ꯐꯥꯎꯕ ꯌꯦꯡꯁꯤꯟꯗ꯭ꯔꯤ꯫ ꯕꯦꯇꯥ ꯍꯥꯢꯅ ꯏꯔꯤꯕꯁꯤꯡꯗ ꯑꯁꯣꯢꯕ ꯍꯦꯟꯅ ꯌꯥꯎꯕ ꯌꯥꯢ꯫';

  @override
  String get languageReport => 'ꯑꯁꯣꯢꯕ ꯑꯃ ꯔꯤꯄꯣꯔꯠ ꯇꯧꯕꯤꯌꯨ';

  @override
  String dishName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'roti': 'ꯔꯣꯇꯤ (ꯆꯄꯥꯇꯤ)',
      'ghee_roti': 'ꯘꯤ ꯌꯥꯎꯕ ꯔꯣꯇꯤ',
      'paratha': 'ꯁꯥꯗꯥ ꯄꯔꯥꯊꯥ',
      'aloo_paratha': 'ꯑꯥꯂꯨ ꯄꯔꯥꯊꯥ',
      'naan': 'ꯅꯥꯟ',
      'poori': 'ꯄꯨꯔꯤ',
      'jeera_rice': 'ꯖꯤꯔꯥ ꯔꯥꯏꯁ',
      'veg_pulao': 'ꯚꯦꯖ ꯄꯨꯂꯥꯎ',
      'chicken_biryani': 'ꯆꯤꯀꯦꯟ ꯕꯤꯔꯌꯥꯅꯤ',
      'veg_biryani': 'ꯚꯦꯖ ꯕꯤꯔꯌꯥꯅꯤ',
      'khichdi': 'ꯃꯨꯡ ꯗꯥꯜ ꯈꯤꯆꯗꯤ',
      'dal_tadka': 'ꯗꯥꯜ ꯇꯗꯀꯥ',
      'dal_makhani': 'ꯗꯥꯜ ꯃꯈꯅꯤ',
      'rajma': 'ꯔꯥꯖꯃꯥ ꯃꯁꯥꯂꯥ',
      'chole': 'ꯆꯣꯂꯦ (ꯆꯅꯥ ꯃꯁꯥꯂꯥ)',
      'kadhi': 'ꯀꯗꯤ',
      'palak_paneer': 'ꯄꯥꯂꯛ ꯄꯅꯤꯔ',
      'paneer_butter_masala': 'ꯄꯅꯤꯔ ꯕꯇꯔ ꯃꯁꯥꯂꯥ',
      'matar_paneer': 'ꯃꯇꯔ ꯄꯅꯤꯔ',
      'aloo_gobi': 'ꯑꯥꯂꯨ ꯒꯣꯕꯤ',
      'aloo_sabzi': 'ꯑꯥꯂꯨ ꯁꯕꯖꯤ',
      'bhindi_masala': 'ꯚꯤꯟꯗꯤ ꯃꯁꯥꯂꯥ',
      'baingan_bharta': 'ꯕꯦꯡꯒꯟ ꯚꯔꯇꯥ',
      'chicken_curry': 'ꯌꯦꯟ ꯊꯣꯡꯕ (ꯆꯤꯀꯦꯟ ꯀꯔꯤ)',
      'butter_chicken': 'ꯕꯇꯔ ꯆꯤꯀꯦꯟ',
      'tandoori_chicken': 'ꯇꯟꯗꯨꯔꯤ ꯆꯤꯀꯦꯟ',
      'mutton_curry': 'ꯃꯇꯟ ꯀꯔꯤ',
      'raita': 'ꯊꯕꯤ ꯔꯥꯏꯇꯥ',
      'chicken_65': 'ꯆꯤꯀꯦꯟ 65',
      'poha': 'ꯄꯣꯍꯥ',
      'samosa': 'ꯁꯃꯣꯁꯥ',
      'pakora': 'ꯇꯤꯜꯍꯧ ꯕꯣꯔꯥ',
      'parippu_vada': 'ꯄꯔꯤꯞꯄꯨ ꯚꯗꯥ',
      'dhokla': 'ꯙꯣꯀꯂꯥ',
      'besan_chilla': 'ꯕꯦꯁꯟ ꯆꯤꯂꯥ',
      'pav_bhaji': 'ꯄꯥꯚ ꯚꯥꯖꯤ (ꯚꯥꯖꯤ ꯈꯛꯇ)',
      'masala_omelette': 'ꯃꯁꯥꯂꯥ ꯑꯣꯃꯂꯦꯠ',
      'gulab_jamun': 'ꯒꯨꯂꯥꯕ ꯖꯥꯃꯨꯟ',
      'kheer': 'ꯆꯦꯡꯒꯤ ꯈꯤꯔ',
      'gajar_halwa': 'ꯒꯥꯖꯔ ꯍꯂꯋꯥ',
      'sooji_halwa': 'ꯁꯨꯖꯤ ꯍꯂꯋꯥ',
      'besan_ladoo': 'ꯕꯦꯁꯟ ꯂꯗꯨ',
      'masala_chai_sugar': 'ꯆꯤꯅꯤ ꯌꯥꯎꯕ ꯁꯪꯒꯣꯝ ꯆꯥ',
      'masala_chai_plain': 'ꯆꯤꯅꯤ ꯌꯥꯎꯗꯕ ꯁꯪꯒꯣꯝ ꯆꯥ',
      'sweet_lassi': 'ꯑꯊꯨꯝꯕ ꯂꯁꯤ',
      'buttermilk': 'ꯊꯨꯝ ꯌꯥꯎꯕ ꯆꯥꯁ (ꯕꯇꯔꯃꯤꯜꯛ)',
      'idli': 'ꯏꯗꯂꯤ',
      'dosa': 'ꯁꯥꯗꯥ ꯗꯣꯁꯥ',
      'masala_dosa': 'ꯃꯁꯥꯂꯥ ꯗꯣꯁꯥ',
      'uttapam': 'ꯇꯤꯜꯍꯧ ꯎꯇꯄꯝ',
      'medu_vada': 'ꯃꯦꯗꯨ ꯚꯗꯥ',
      'upma': 'ꯔꯚꯥ ꯎꯄꯃꯥ',
      'ven_pongal': 'ꯚꯦꯟ ꯄꯣꯡꯒꯜ',
      'sambar': 'ꯁꯥꯝꯕꯔ',
      'rasam': 'ꯔꯁꯝ',
      'coconut_chutney': 'ꯌꯨꯕꯤ ꯆꯇꯅꯤ',
      'lemon_rice': 'ꯂꯦꯃꯟ ꯔꯥꯏꯁ',
      'curd_rice': 'ꯀꯔꯗ ꯔꯥꯏꯁ',
      'puttu': 'ꯄꯨꯇꯨ',
      'kadala_curry': 'ꯀꯗꯂꯥ ꯀꯔꯤ',
      'appam': 'ꯑꯞꯄꯝ',
      'idiyappam': 'ꯏꯗꯤꯌꯞꯄꯝ',
      'vegetable_stew': 'ꯀꯦꯔꯂꯥꯒꯤ ꯚꯦꯖ ꯁ꯭ꯇꯨ',
      'avial': 'ꯑꯚꯤꯌꯜ',
      'cabbage_thoran': 'ꯀꯣꯕꯤ ꯊꯣꯔꯟ',
      'beans_thoran': 'ꯕꯤꯟꯁ ꯊꯣꯔꯟ',
      'kerala_parotta': 'ꯀꯦꯔꯂꯥꯒꯤ ꯄꯔꯣꯇꯥ',
      'kerala_fish_curry': 'ꯀꯦꯔꯂꯥꯒꯤ ꯉꯥ ꯊꯣꯡꯕ',
      'fish_fry': 'ꯉꯥ ꯇꯥꯎꯕ',
      'beef_ularthiyathu': 'ꯀꯦꯔꯂꯥꯒꯤ ꯕꯤꯐ ꯐ꯭ꯔꯥꯏ',
      'egg_curry': 'ꯌꯦꯔꯨꯝ ꯊꯣꯡꯕ',
      'pazham_pori': 'ꯄꯓꯝ ꯄꯣꯔꯤ (ꯂꯐꯣꯢ ꯕꯣꯔꯥ)',
      'banana_chips': 'ꯀꯦꯔꯂꯥꯒꯤ ꯂꯐꯣꯢ ꯆꯤꯞꯁ',
      'semiya_payasam': 'ꯁꯦꯃꯤꯌꯥ ꯄꯥꯌꯁꯝ',
      'filter_coffee_sugar': 'ꯆꯤꯅꯤ ꯌꯥꯎꯕ ꯐꯤꯜꯇꯔ ꯀꯣꯐꯤ',
      'filter_coffee_plain': 'ꯆꯤꯅꯤ ꯌꯥꯎꯗꯕ ꯐꯤꯜꯇꯔ ꯀꯣꯐꯤ',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get changeAmount => 'ꯆꯥꯡ ꯍꯣꯡꯗꯣꯛꯄꯤꯌꯨ';

  @override
  String get activityWalks => 'ꯈꯔ ꯆꯠꯄ ꯅꯠꯇ꯭ꯔꯒ ꯑꯌꯥꯡꯕ ꯁꯥꯟꯅ ꯈꯣꯠꯅꯕ';

  @override
  String get activityFeet =>
      'ꯃꯇꯝ ꯌꯥꯝꯅ ꯂꯦꯞꯄ ꯆꯠꯄ, ꯅꯠꯇ꯭ꯔꯒ ꯅꯨꯃꯤꯠ ꯑꯌꯥꯝꯕꯗ ꯁꯥꯟꯅ ꯈꯣꯠꯅꯕ';

  @override
  String get activityJob => 'ꯍꯛꯆꯥꯡꯅ ꯁꯨꯕ ꯊꯕꯛ ꯅꯠꯇ꯭ꯔꯒ ꯑꯀꯟꯕ ꯁꯥꯟꯅ ꯈꯣꯠꯅꯕ';

  @override
  String get activityHardest => 'ꯍꯛꯆꯥꯡꯅ ꯁꯨꯕ ꯊꯕꯛ ꯑꯃꯁꯨꯡ ꯑꯀꯟꯕ ꯁꯥꯟꯅ ꯈꯣꯠꯅꯕ';

  @override
  String get activityNote => 'ꯋꯦꯏꯠ ꯇ꯭ꯔꯦꯅꯤꯡ ꯌꯥꯎꯗꯦ꯫ ꯃꯗꯨꯒꯤ ꯋꯥꯍꯪ ꯃꯊꯪꯗ ꯂꯥꯛꯀꯅꯤ꯫';

  @override
  String get weightTraining => 'ꯋꯦꯏꯠ ꯇ꯭ꯔꯦꯅꯤꯡ';

  @override
  String get trainingAge => 'ꯑꯩꯅ ꯇ꯭ꯔꯦꯅꯤꯡ ꯇꯧꯔꯛꯄ ꯃꯇꯝ';

  @override
  String get trainingUnder2 => 'ꯆꯍꯤ 2 ꯒꯤ ꯃꯈꯥ';

  @override
  String get training2to5 => 'ꯆꯍꯤ 2 ꯗꯒꯤ 5';

  @override
  String get trainingOver5 => 'ꯆꯍꯤ 5 ꯒꯤ ꯃꯊꯛ';

  @override
  String get aimLoseFat => 'ꯐꯦꯠ ꯍꯟꯊꯕ';

  @override
  String get aimBoth => 'ꯑꯅꯤꯃꯛ';

  @override
  String get aimMuscle => 'ꯃꯁꯜ ꯍꯦꯟꯒꯠꯄ';

  @override
  String get aimBothNote =>
      'ꯑꯔꯨꯝꯕ ꯃꯥꯟꯅꯅ ꯂꯩꯒꯅꯤ, ꯑꯗꯨꯕꯨ ꯐꯦꯠ ꯍꯟꯊꯒꯅꯤ ꯑꯃꯁꯨꯡ ꯃꯁꯜ ꯍꯦꯟꯒꯠꯀꯅꯤ꯫ ꯃꯁꯤ ꯑꯅꯧꯕ ꯍꯧꯔꯛꯄ ꯃꯤꯑꯣꯢꯁꯤꯡ ꯑꯃꯁꯨꯡ ꯍꯛꯆꯥꯡꯗ ꯐꯦꯠ ꯍꯦꯟꯅ ꯌꯥꯎꯕ ꯃꯤꯑꯣꯢꯁꯤꯡꯒꯤꯗꯃꯛ ꯈ꯭ꯋꯥꯢꯗꯒꯤ ꯐꯩ꯫';

  @override
  String get paceGentle => 'ꯇꯞꯅ';

  @override
  String get paceSteady => 'ꯃꯌꯥꯢ';

  @override
  String get paceFast => 'ꯊꯨꯅ';

  @override
  String loseAbout(String weight, String percent) {
    return 'ꯆꯌꯣꯜ ꯑꯃꯗ ꯆꯥꯎꯔꯥꯛꯅ $weight ꯍꯟꯊꯒꯅꯤ꯫ ꯑꯦꯅꯔꯖꯤ ꯑꯁꯤ ꯑꯗꯣꯝꯅ ꯁꯤꯖꯤꯟꯅꯔꯝꯒꯗꯕ ꯆꯥꯡꯗꯒꯤ $percent% ꯍꯟꯊꯢ꯫';
  }

  @override
  String gainAbout(String weight, String percent) {
    return 'ꯆꯌꯣꯜ ꯑꯃꯗ ꯆꯥꯎꯔꯥꯛꯅ $weight ꯍꯦꯟꯒꯠꯀꯅꯤ꯫ ꯑꯦꯅꯔꯖꯤ ꯑꯁꯤ ꯑꯗꯣꯝꯅ ꯁꯤꯖꯤꯟꯅꯔꯝꯒꯗꯕ ꯆꯥꯡꯗꯒꯤ $percent% ꯍꯦꯜꯂꯤ꯫';
  }

  @override
  String get gainFastNote =>
      'ꯑꯄꯤꯛꯄ ꯁ꯭ꯇꯗꯤ ꯑꯃꯅ ꯇꯥꯛꯂꯤ ꯃꯗꯨꯗꯤ ꯊꯨꯅ ꯑꯔꯨꯝꯕ ꯍꯦꯟꯒꯠꯂꯕꯗꯤ ꯑꯌꯥꯝꯕ ꯁꯔꯨꯛꯇꯤ ꯐꯦꯠ ꯍꯦꯟꯒꯠꯄ ꯌꯥꯢ꯫ ꯃꯤꯑꯣꯢ ꯀꯌꯥꯒꯤꯗꯃꯛ ꯇꯞꯅ ꯇꯧꯕꯅ ꯃꯔꯥꯡ ꯀꯥꯢ꯫';

  @override
  String get bodyFat => 'ꯍꯛꯆꯥꯡꯒꯤ ꯐꯦꯠ';

  @override
  String bodyFatEstimated(String percent) {
    return 'ꯆꯥꯎꯔꯥꯛꯅ $percent%, ꯍꯤꯁꯥꯕꯇꯒꯤ';
  }

  @override
  String bodyFatTape(String percent) {
    return 'ꯆꯥꯎꯔꯥꯛꯅ $percent%, ꯃꯦꯖꯥꯔꯤꯡ ꯇꯦꯞꯇꯒꯤ';
  }

  @override
  String bodyFatOwn(String percent) {
    return '$percent%, ꯑꯗꯣꯝꯒꯤ ꯃꯁꯤꯡ';
  }

  @override
  String bodyFatDrawn(String percent) {
    return 'ꯆꯥꯎꯔꯥꯛꯅ $percent%, ꯗ꯭ꯔꯣꯏꯡꯗꯒꯤ';
  }

  @override
  String get fromEstimate => 'ꯆꯥꯎꯔꯥꯛꯀꯤ ꯃꯁꯤꯡ';

  @override
  String get fromTape => 'ꯃꯦꯖꯥꯔꯤꯡ ꯇꯦꯞ';

  @override
  String get fromDrawing => 'ꯗ꯭ꯔꯣꯏꯡ';

  @override
  String get bodyFatWhy =>
      'ꯄ꯭ꯔꯣꯇꯤꯟ ꯍꯤꯁꯥꯕ ꯇꯧꯅꯕ ꯄꯥꯟꯗꯝ ꯑꯁꯤꯅ ꯐꯦꯠ ꯌꯥꯎꯗꯕ ꯑꯗꯣꯝꯒꯤ ꯑꯔꯨꯝꯕ ꯁꯤꯖꯤꯟꯅꯩ꯫';

  @override
  String get bodyFatEstimateNote =>
      'ꯑꯗꯣꯝꯒꯤ ꯑꯋꯥꯡꯕ, ꯑꯔꯨꯝꯕ, ꯆꯍꯤ ꯑꯃꯁꯨꯡ ꯖꯦꯟꯗꯔꯗꯒꯤ ꯍꯤꯁꯥꯕ ꯇꯧꯔꯦ꯫ ꯐꯣꯔꯃꯨꯂꯥ ꯑꯁꯤ ꯌꯨꯔꯣꯄꯀꯤ ꯃꯤꯑꯣꯢꯁꯤꯡꯒꯤ ꯗꯦꯇꯥꯗꯒꯤ ꯁꯦꯝꯕꯅꯤ, ꯑꯗꯨꯒ ꯏꯟꯗꯤꯌꯥꯒꯤ ꯃꯤꯑꯣꯢꯁꯤꯡꯗ ꯇꯣꯢꯅ ꯌꯥꯝꯅ ꯅꯦꯝꯅ ꯎꯠꯂꯤ꯫ ꯃꯦꯖꯥꯔꯤꯡ ꯇꯦꯞ ꯍꯦꯟꯅ ꯐꯩ꯫';

  @override
  String get tapeHelp =>
      'ꯉꯛꯁꯝ: ꯈꯧꯔꯤꯒꯤ ꯑꯋꯥꯡꯕ ꯃꯐꯝ (ꯚꯣꯏꯁ ꯕꯣꯛꯁ) ꯑꯗꯨꯒꯤ ꯃꯈꯥ ꯅꯛꯅꯅ꯫ ꯈ꯭ꯋꯥꯡ: ꯅꯨꯄꯥꯒꯤꯗꯃꯛ ꯈꯣꯢꯗꯧꯗ, ꯅꯨꯄꯤꯒꯤꯗꯃꯛ ꯈ꯭ꯋꯥꯢꯗꯒꯤ ꯈꯨꯕ ꯃꯐꯝꯗ꯫ ꯍꯤꯞ: ꯈ꯭ꯋꯥꯢꯗꯒꯤ ꯄꯥꯛꯄ ꯃꯐꯝꯗ꯫ ꯇꯦꯞ ꯑꯗꯨ ꯍꯛꯆꯥꯡꯗ ꯇꯦꯝꯅ ꯊꯝꯕꯤꯌꯨ, ꯑꯗꯨꯕꯨ ꯆꯦꯠꯅ ꯆꯤꯡꯕꯤꯒꯅꯨ꯫';

  @override
  String get tapeWrong =>
      'ꯃꯁꯤꯡꯁꯤꯡ ꯑꯁꯤ ꯑꯃꯒ ꯑꯃꯒ ꯆꯨꯅꯗꯦ꯫ ꯆꯥꯅꯕꯤꯗꯨꯅ ꯑꯃꯨꯛ ꯍꯟꯅ ꯆꯥꯡ ꯌꯦꯡꯕꯤꯌꯨ꯫';

  @override
  String get bodyFatOwnNote =>
      'ꯁ꯭ꯀꯦꯟ ꯅꯠꯇ꯭ꯔꯒ ꯑꯔꯨꯝꯕ ꯌꯦꯡꯕ ꯃꯦꯁꯤꯟꯗꯒꯤ꯫ ꯌꯨꯝꯒꯤ ꯃꯦꯁꯤꯟꯅ ꯄꯔꯁꯦꯟꯠ ꯄꯣꯏꯟꯠ ꯈꯔ ꯂꯥꯟꯅ ꯎꯠꯄ ꯌꯥꯢ꯫';

  @override
  String get drawingNote =>
      'ꯑꯗꯣꯝꯒ ꯈ꯭ꯋꯥꯢꯗꯒꯤ ꯃꯥꯟꯅꯕ ꯑꯗꯨ ꯈꯟꯕꯤꯌꯨ꯫ ꯃꯁꯤ ꯆꯥꯎꯔꯥꯛꯀꯤ ꯃꯁꯤꯡ ꯈꯛꯇꯅꯤ꯫';

  @override
  String bodyDrawing(String percent) {
    return 'ꯐꯦꯠ ꯆꯥꯎꯔꯥꯛꯅ $percent% ꯌꯥꯎꯕ ꯍꯛꯆꯥꯡꯒꯤ ꯗ꯭ꯔꯣꯏꯡ';
  }

  @override
  String useBodyFat(String percent) {
    return '$percent% ꯁꯤꯖꯤꯟꯅꯕꯤꯌꯨ';
  }

  @override
  String get waist => 'ꯈ꯭ꯋꯥꯡ';

  @override
  String get neck => 'ꯉꯛꯁꯝ';

  @override
  String get hips => 'ꯍꯤꯞ';

  @override
  String get unitPercent => 'ꯄꯔꯁꯦꯟꯠ';

  @override
  String get editMacros => 'ꯄ꯭ꯔꯣꯇꯤꯟ, ꯀꯥꯔꯕ, ꯐꯦꯠ';

  @override
  String macroPart(String percent, String grams, String unit) {
    return 'ꯑꯦꯅꯔꯖꯤꯒꯤ $percent%\n$unit ꯈꯨꯗꯤꯡꯗ $grams g';
  }

  @override
  String macroPartShort(String percent) {
    return 'ꯑꯦꯅꯔꯖꯤꯒꯤ $percent%';
  }

  @override
  String energyStays(String kcal) {
    return 'ꯅꯨꯃꯤꯠ ꯑꯗꯨꯒꯤ ꯄꯥꯟꯗꯝ $kcal kcal ꯑꯣꯢꯅ ꯂꯩꯒꯅꯤ꯫ ꯆꯥꯡ ꯑꯃ ꯍꯣꯡꯂꯕꯗꯤ, ꯃꯗꯨꯒ ꯆꯨꯅꯅꯕ ꯑꯇꯣꯞꯄ ꯑꯃꯅ ꯍꯣꯡꯒꯅꯤ꯫';
  }

  @override
  String get backToSuggested => 'ꯇꯥꯛꯄ ꯆꯥꯡꯗ ꯍꯟꯕꯤꯌꯨ';

  @override
  String get noteProteinLow =>
      'ꯃꯁꯤ ꯆꯍꯤ ꯁꯨꯔꯕ ꯃꯤꯑꯣꯢ ꯑꯌꯥꯝꯕꯅ ꯃꯊꯧ ꯇꯥꯕ ꯄ꯭ꯔꯣꯇꯤꯟꯒꯤ ꯆꯥꯡꯗꯒꯤ ꯍꯟꯊꯢ꯫';

  @override
  String get noteProteinHigh =>
      'ꯃꯤꯑꯣꯢ ꯑꯌꯥꯝꯕꯒꯤꯗꯃꯛ, ꯃꯁꯤꯗꯒꯤ ꯍꯦꯟꯅ ꯌꯥꯝꯕ ꯄ꯭ꯔꯣꯇꯤꯟꯅ ꯑꯍꯦꯟꯕ ꯀꯥꯟꯅꯕ ꯀꯔꯤꯃꯠꯇ ꯄꯤꯗꯦ꯫';

  @override
  String get noteFatLow =>
      'ꯐꯦꯠꯇꯒꯤ ꯂꯥꯛꯄ ꯑꯦꯅꯔꯖꯤ 20% ꯗꯒꯤ ꯍꯟꯊꯔꯕꯗꯤ, ꯍꯛꯆꯥꯡꯅ ꯇꯉꯥꯢꯐꯗꯕ ꯐꯦꯠ ꯑꯃꯁꯨꯡ ꯚꯤꯇꯥꯃꯤꯟꯁꯤꯡ ꯐꯪꯗꯕ ꯌꯥꯢ꯫';

  @override
  String get noteFatHigh =>
      'ꯐꯦꯠ ꯑꯁꯨꯛ ꯌꯥꯝꯂꯕꯗꯤ ꯀꯥꯔꯕꯀꯤꯗꯃꯛ ꯃꯐꯝ ꯌꯥꯝꯗꯅ ꯂꯦꯝꯃꯤ꯫ ꯇ꯭ꯔꯦꯅꯤꯡ ꯑꯃꯁꯨꯡ ꯅꯨꯃꯤꯠ ꯈꯨꯗꯤꯡꯒꯤ ꯄꯨꯟꯁꯤ ꯀꯥꯔꯕꯅ ꯆꯂꯥꯢ꯫';

  @override
  String get goalTapMacro => 'ꯍꯣꯡꯗꯣꯛꯅꯕ ꯆꯥꯡ ꯑꯃ ꯅꯝꯕꯤꯌꯨ꯫';

  @override
  String get goalLifterProtein =>
      'ꯑꯗꯣꯝꯅ ꯋꯦꯏꯠ ꯇ꯭ꯔꯦꯅꯤꯡ ꯇꯧꯢ, ꯃꯔꯝ ꯑꯗꯨꯅ ꯄ꯭ꯔꯣꯇꯤꯟ ꯍꯦꯟꯅ ꯌꯥꯎꯏ꯫ ꯍꯣꯡꯗꯣꯛꯅꯕ ꯆꯥꯡ ꯑꯃ ꯅꯝꯕꯤꯌꯨ꯫';

  @override
  String get goalOwnMacros =>
      'ꯆꯥꯡꯁꯤꯡ ꯑꯁꯤ ꯑꯗꯣꯝꯅ ꯍꯣꯡꯗꯣꯛꯂꯦ꯫ ꯑꯃꯨꯛ ꯍꯟꯅ ꯍꯣꯡꯗꯣꯛꯅꯕ ꯑꯃ ꯅꯝꯕꯤꯌꯨ꯫';

  @override
  String get goalAskDoctor =>
      'ꯀꯤꯗꯅꯤꯒꯤ ꯂꯥꯌꯅꯥ ꯅꯠꯇ꯭ꯔꯒ ꯗꯥꯌꯥꯕꯦꯇꯤꯁ ꯂꯩꯔꯕꯗꯤ, ꯄ꯭ꯔꯣꯇꯤꯟ ꯍꯦꯟꯅ ꯆꯥꯗ꯭ꯔꯤꯉꯩꯗ ꯅꯠꯇ꯭ꯔꯒ ꯀꯥꯔꯕ ꯍꯣꯡꯗꯣꯛꯇ꯭ꯔꯤꯉꯩꯗ ꯗꯣꯛꯇꯔ ꯑꯃꯗ ꯍꯪꯕꯤꯌꯨ꯫';

  @override
  String get warnLean =>
      'ꯑꯗꯣꯝꯒꯤ ꯍꯛꯆꯥꯡꯗ ꯐꯦꯠ ꯍꯥꯟꯅꯗꯒꯤ ꯌꯥꯝꯗꯦ꯫ ꯍꯦꯟꯅ ꯍꯟꯊꯔꯕꯗꯤ ꯑꯗꯣꯝꯒꯤ ꯃꯁꯜ ꯍꯟꯊꯕ ꯑꯃꯁꯨꯡ ꯍꯛꯁꯦꯜ ꯁꯣꯛꯄ ꯌꯥꯢ꯫';

  @override
  String get moreCarbs => 'ꯇ꯭ꯔꯦꯅꯤꯡ ꯅꯨꯃꯤꯠꯇ ꯀꯥꯔꯕ ꯍꯦꯟꯅ';

  @override
  String moreCarbsNote(String training, String rest) {
    return 'ꯇ꯭ꯔꯦꯅꯤꯡ ꯅꯨꯃꯤꯠꯇ $training kcal, ꯑꯇꯩ ꯅꯨꯃꯤꯠꯇ $rest kcal';
  }

  @override
  String get trainingDaysName => 'ꯇ꯭ꯔꯦꯅꯤꯡ ꯅꯨꯃꯤꯠ';

  @override
  String get unitAWeek => 'ꯆꯌꯣꯜ ꯑꯃꯗ';

  @override
  String get workout => 'ꯋꯔꯀꯑꯥꯎꯠ';

  @override
  String workoutGoOn(String name) {
    return 'ꯃꯈꯥ ꯆꯠꯊꯕꯤꯌꯨ: $name';
  }

  @override
  String workoutToday(String name) {
    return 'ꯉꯁꯤ: $name';
  }

  @override
  String setsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ꯁꯦꯠ',
      one: '$n ꯁꯦꯠ',
    );
    return '$_temp0';
  }

  @override
  String minutesShort(String n) {
    return '$n ꯃꯤꯅꯤꯠ';
  }

  @override
  String get workoutRunning => 'ꯆꯠꯊꯔꯤ';

  @override
  String get startWorkout => 'ꯍꯧꯕꯤꯌꯨ';

  @override
  String get continueWorkout => 'ꯃꯈꯥ ꯆꯠꯊꯕꯤꯌꯨ';

  @override
  String get finishWorkout => 'ꯋꯔꯀꯑꯥꯎꯠ ꯂꯣꯢꯁꯤꯟꯕꯤꯌꯨ';

  @override
  String get repeatLast => 'ꯍꯧꯈꯤꯕ ꯑꯗꯨ ꯑꯃꯨꯛ ꯍꯟꯅ ꯇꯧꯕꯤꯌꯨ';

  @override
  String get emptyWorkout => 'ꯑꯍꯥꯡꯕ ꯋꯔꯀꯑꯥꯎꯠ';

  @override
  String get emptyWorkoutNote => 'ꯇꯧꯔꯤꯉꯩꯗ ꯑꯦꯛꯁꯔꯁꯥꯏꯖ ꯈꯟꯕꯤꯌꯨ';

  @override
  String get nextWorkout => 'ꯑꯗꯣꯝꯒꯤ ꯄ꯭ꯂꯥꯟꯗ ꯃꯊꯪꯒꯤ';

  @override
  String get otherWorkouts => 'ꯅꯠꯇ꯭ꯔꯒ ꯑꯇꯣꯞꯄ ꯑꯃ';

  @override
  String get plans => 'ꯄ꯭ꯂꯥꯟꯁꯤꯡ';

  @override
  String get plansNote =>
      'ꯄ꯭ꯂꯥꯟ ꯑꯃ ꯁꯤꯖꯤꯟꯅꯅꯕ ꯃꯗꯨ ꯅꯝꯕꯤꯌꯨ꯫ ꯄ꯭ꯂꯥꯟ ꯈꯨꯗꯤꯡꯃꯛ ꯑꯗꯣꯝꯅ ꯍꯣꯡꯗꯣꯛꯄ ꯌꯥꯢ꯫';

  @override
  String get planFullBody => 'ꯍꯛꯆꯥꯡ ꯄꯨꯝꯕ';

  @override
  String get planFullBodyNote =>
      'ꯆꯌꯣꯜ ꯑꯃꯗ ꯅꯨꯃꯤꯠ 3, ꯖꯤꯝꯗ꯫ ꯑꯅꯧꯕ ꯍꯧꯔꯛꯄ ꯃꯤꯑꯣꯢꯁꯤꯡꯒꯤꯗꯃꯛ ꯑꯐꯕ ꯑꯍꯧꯕꯅꯤ꯫';

  @override
  String get planUpperLower => 'ꯍꯛꯆꯥꯡ ꯃꯊꯛ ꯑꯃꯁꯨꯡ ꯃꯈꯥ';

  @override
  String get planUpperLowerNote =>
      'ꯆꯌꯣꯜ ꯑꯃꯗ ꯅꯨꯃꯤꯠ 4, ꯖꯤꯝꯗ꯫ ꯊꯥ ꯈꯔ ꯇ꯭ꯔꯦꯅꯤꯡ ꯇꯧꯔꯕ ꯃꯤꯑꯣꯢꯁꯤꯡꯒꯤꯗꯃꯛꯅꯤ꯫';

  @override
  String get planPushPull => 'ꯄꯨꯁ, ꯄꯨꯜ, ꯈꯣꯡ';

  @override
  String get planPushPullNote =>
      'ꯆꯌꯣꯜ ꯑꯃꯗ ꯅꯨꯃꯤꯠ 6, ꯖꯤꯝꯗ꯫ ꯑꯦꯛꯁꯄꯤꯔꯤꯌꯦꯟꯁ ꯑꯃꯁꯨꯡ ꯃꯇꯝ ꯂꯩꯕ ꯃꯤꯑꯣꯢꯁꯤꯡꯒꯤꯗꯃꯛꯅꯤ꯫';

  @override
  String get planHome => 'ꯌꯨꯝꯗ';

  @override
  String get planHomeNote =>
      'ꯆꯌꯣꯜ ꯑꯃꯗ ꯅꯨꯃꯤꯠ 3, ꯑꯗꯣꯝ ꯃꯁꯥꯒꯤ ꯍꯛꯆꯥꯡ, ꯕꯦꯀꯄꯦꯛ ꯑꯃ ꯑꯃꯁꯨꯡ ꯆꯧꯀꯤ ꯑꯃ ꯁꯤꯖꯤꯟꯅꯗꯨꯅ꯫';

  @override
  String get ownPlan => 'ꯑꯩ ꯃꯁꯥꯒꯤ ꯄ꯭ꯂꯥꯟ';

  @override
  String get ownPlanNote => 'ꯑꯦꯛꯁꯔꯁꯥꯏꯖ ꯈꯨꯗꯤꯡꯃꯛ ꯑꯗꯣꯝ ꯃꯁꯥꯅ ꯈꯟꯕꯤꯌꯨ';

  @override
  String get sessionUpper => 'ꯍꯛꯆꯥꯡ ꯃꯊꯛ';

  @override
  String get sessionLower => 'ꯍꯛꯆꯥꯡ ꯃꯈꯥ';

  @override
  String get sessionPush => 'ꯄꯨꯁ';

  @override
  String get sessionPull => 'ꯄꯨꯜ';

  @override
  String get sessionLegs => 'ꯈꯣꯡ';

  @override
  String planFollowed(String name) {
    return 'ꯑꯗꯣꯝꯅ ꯍꯧꯖꯤꯛ ꯁꯤꯖꯤꯟꯅꯔꯤꯕ ꯄ꯭ꯂꯥꯟ: $name';
  }

  @override
  String get planStopped => 'ꯑꯗꯣꯝꯅ ꯍꯧꯖꯤꯛ ꯄ꯭ꯂꯥꯟ ꯑꯃꯠꯇ ꯁꯤꯖꯤꯟꯅꯗꯦ';

  @override
  String get planDeleted => 'ꯄ꯭ꯂꯥꯟ ꯗꯤꯂꯤꯠ ꯇꯧꯔꯦ';

  @override
  String get deletePlan => 'ꯄ꯭ꯂꯥꯟ ꯗꯤꯂꯤꯠ ꯇꯧꯕꯤꯌꯨ';

  @override
  String get copyPlan => 'ꯄ꯭ꯂꯥꯟ ꯀꯣꯄꯤ ꯇꯧꯕꯤꯌꯨ';

  @override
  String copyName(String name) {
    return '$name (ꯀꯣꯄꯤ)';
  }

  @override
  String editPlan(String name) {
    return '$name ꯍꯣꯡꯗꯣꯛꯄꯤꯌꯨ';
  }

  @override
  String get planName => 'ꯃꯃꯤꯡ';

  @override
  String get workoutName => 'ꯃꯃꯤꯡ';

  @override
  String get addWorkout => 'ꯋꯔꯀꯑꯥꯎꯠ ꯍꯥꯞꯆꯤꯟꯕꯤꯌꯨ';

  @override
  String get removeWorkout => 'ꯋꯔꯀꯑꯥꯎꯠ ꯑꯁꯤ ꯂꯧꯊꯣꯛꯄꯤꯌꯨ';

  @override
  String get workoutRemoved => 'ꯋꯔꯀꯑꯥꯎꯠ ꯂꯧꯊꯣꯛꯂꯦ';

  @override
  String get addExercise => 'ꯑꯦꯛꯁꯔꯁꯥꯏꯖ ꯍꯥꯞꯆꯤꯟꯕꯤꯌꯨ';

  @override
  String get exercises => 'ꯑꯦꯛꯁꯔꯁꯥꯏꯖꯁꯤꯡ';

  @override
  String get searchExercise => 'ꯑꯦꯛꯁꯔꯁꯥꯏꯖ ꯊꯤꯕꯤꯌꯨ';

  @override
  String get noEquipment => 'ꯄꯣꯠꯂꯝ ꯌꯥꯎꯗꯕ';

  @override
  String ownExercise(String name) {
    return '“$name” ꯍꯥꯞꯆꯤꯟꯕꯤꯌꯨ';
  }

  @override
  String get ownExerciseNote => 'ꯑꯗꯣꯝ ꯃꯁꯥꯒꯤ ꯑꯦꯛꯁꯔꯁꯥꯏꯖ ꯑꯣꯢꯅ';

  @override
  String get ownExerciseMuscle => 'ꯃꯁꯤ ꯀꯔꯝꯕ ꯃꯁꯜꯒꯤꯗꯃꯛꯅꯣ?';

  @override
  String get ownExerciseKind => 'ꯑꯗꯣꯝꯅ ꯀꯔꯤ ꯏꯒꯅꯤ?';

  @override
  String get kindLoad => 'ꯑꯔꯨꯝꯕ';

  @override
  String get kindBody => 'ꯀꯌꯥꯔꯛ';

  @override
  String get kindHold => 'ꯁꯦꯀꯦꯟꯗ';

  @override
  String get kindCardio => 'ꯃꯤꯅꯤꯠ';

  @override
  String get muscleChest => 'ꯊꯕꯥꯛ';

  @override
  String get muscleBack => 'ꯅꯝꯒꯟ';

  @override
  String get muscleShoulders => 'ꯂꯦꯡꯕꯥꯟ';

  @override
  String get muscleBiceps => 'ꯕꯥꯏꯁꯦꯞꯁ';

  @override
  String get muscleTriceps => 'ꯇ꯭ꯔꯥꯏꯁꯦꯞꯁ';

  @override
  String get muscleQuads => 'ꯐꯩꯒꯟ ꯃꯃꯥꯡ';

  @override
  String get muscleHamstrings => 'ꯐꯩꯒꯟ ꯃꯇꯨꯡ';

  @override
  String get muscleGlutes => 'ꯍꯤꯞ';

  @override
  String get muscleCalves => 'ꯈꯨꯕꯣꯝ';

  @override
  String get muscleCore => 'ꯄꯨꯛ-ꯈ꯭ꯋꯥꯡ';

  @override
  String get muscleCardio => 'ꯀꯥꯔꯗꯤꯑꯣ';

  @override
  String muscleAlso(String main, String others) {
    return '$main, ꯃꯇꯦꯡ ꯄꯥꯡꯕ: $others';
  }

  @override
  String repsShort(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ꯔꯛ',
      one: '$n ꯔꯛ',
    );
    return '$_temp0';
  }

  @override
  String secondsShort(String n) {
    return '$n ꯁꯦꯛ';
  }

  @override
  String extraWeightShort(String weight) {
    return '+$weight';
  }

  @override
  String get extraWeight => 'ꯑꯍꯦꯟꯕ ꯑꯔꯨꯝꯕ';

  @override
  String setNumber(String n) {
    return 'ꯁꯦꯠ $n';
  }

  @override
  String rangeReps(String low, String high) {
    return '$low ꯗꯒꯤ $high ꯔꯛ';
  }

  @override
  String rangeSeconds(String low, String high) {
    return 'ꯁꯦꯀꯦꯟꯗ $low ꯗꯒꯤ $high';
  }

  @override
  String rangeMinutes(String low, String high) {
    return 'ꯃꯤꯅꯤꯠ $low ꯗꯒꯤ $high';
  }

  @override
  String get heavierNote =>
      'ꯍꯧꯈꯤꯕ ꯋꯔꯀꯑꯥꯎꯠꯇ ꯑꯗꯣꯝꯅ ꯁꯦꯠ ꯈꯨꯗꯤꯡꯃꯛꯇ ꯀꯌꯥꯔꯛ ꯇꯧꯒꯗꯕ ꯑꯗꯨ ꯃꯄꯨꯡ ꯐꯥꯅ ꯇꯧꯔꯦ꯫ ꯉꯁꯤ ꯑꯔꯨꯝꯕ ꯈꯔ ꯍꯦꯜꯂꯤ꯫';

  @override
  String get addSet => 'ꯁꯦꯠ ꯍꯥꯞꯆꯤꯟꯕꯤꯌꯨ';

  @override
  String get deleteSet => 'ꯁꯦꯠ ꯑꯁꯤ ꯗꯤꯂꯤꯠ ꯇꯧꯕꯤꯌꯨ';

  @override
  String get setDeleted => 'ꯁꯦꯠ ꯗꯤꯂꯤꯠ ꯇꯧꯔꯦ';

  @override
  String exerciseRemoved(String name) {
    return '$name ꯂꯧꯊꯣꯛꯂꯦ';
  }

  @override
  String removeExercise(String name) {
    return '$name ꯂꯧꯊꯣꯛꯄꯤꯌꯨ';
  }

  @override
  String setDone(String n, String name, String amount) {
    return '$name, ꯁꯦꯠ $n, $amount';
  }

  @override
  String changeSet(String n, String name) {
    return '$name, ꯁꯦꯠ $n ꯍꯣꯡꯗꯣꯛꯄꯤꯌꯨ';
  }

  @override
  String workoutSaved(String sets) {
    return 'ꯋꯔꯀꯑꯥꯎꯠ ꯁꯦꯚ ꯇꯧꯔꯦ: $sets';
  }

  @override
  String get workoutNothing => 'ꯁꯦꯠ ꯑꯃꯠꯇ ꯇꯧꯈꯤꯗꯦ, ꯃꯔꯝ ꯑꯗꯨꯅ ꯀꯔꯤꯃꯠꯇ ꯁꯦꯚ ꯇꯧꯈꯤꯗꯦ';

  @override
  String get workoutDeleted => 'ꯋꯔꯀꯑꯥꯎꯠ ꯗꯤꯂꯤꯠ ꯇꯧꯔꯦ';

  @override
  String get deleteWorkout => 'ꯋꯔꯀꯑꯥꯎꯠ ꯗꯤꯂꯤꯠ ꯇꯧꯕꯤꯌꯨ';

  @override
  String get workoutNotInGoal =>
      'ꯇ꯭ꯔꯦꯅꯤꯡꯗ ꯁꯤꯖꯤꯟꯅꯕ ꯑꯦꯅꯔꯖꯤ ꯑꯗꯨ ꯑꯗꯣꯝꯅ ꯆꯥꯕ ꯌꯥꯕ ꯆꯤꯟꯖꯥꯛꯇ ꯍꯥꯞꯆꯤꯟꯗꯦ꯫ ꯑꯗꯣꯝꯒꯤ ꯅꯨꯃꯤꯠ ꯈꯨꯗꯤꯡꯒꯤ ꯄꯥꯟꯗꯝꯗ ꯇ꯭ꯔꯦꯅꯤꯡ ꯅꯨꯃꯤꯠꯀꯤꯗꯃꯛ ꯃꯐꯝ ꯍꯥꯟꯅꯗꯒꯤ ꯂꯩ꯫';

  @override
  String get workoutCare =>
      'ꯍꯛꯆꯥꯡꯒꯤ ꯃꯐꯝ ꯑꯃꯗ ꯅꯥꯔꯛꯂꯕꯗꯤ ꯂꯦꯞꯄꯤꯌꯨ꯫ ꯂꯥꯌꯅꯥ ꯂꯩꯔꯕꯗꯤ, ꯁꯣꯛꯂꯕꯗꯤ ꯅꯠꯇ꯭ꯔꯒ ꯃꯤꯔꯣꯟꯂꯕꯗꯤ, ꯍꯧꯗ꯭ꯔꯤꯉꯩꯗ ꯗꯣꯛꯇꯔ ꯑꯃꯗ ꯍꯪꯕꯤꯌꯨ꯫';

  @override
  String get workoutNoExercises => 'ꯑꯍꯥꯟꯕ ꯑꯦꯛꯁꯔꯁꯥꯏꯖ ꯍꯥꯞꯆꯤꯟꯕꯤꯌꯨ';

  @override
  String get sets => 'ꯁꯦꯠ';

  @override
  String get least => 'ꯗꯒꯤ';

  @override
  String get most => 'ꯐꯥꯎꯕ';

  @override
  String get workoutFailed => 'ꯑꯗꯣꯝꯒꯤ ꯋꯔꯀꯑꯥꯎꯠꯁꯤꯡ ꯂꯣꯗ ꯇꯧꯕ ꯉꯝꯈꯤꯗꯦ꯫';

  @override
  String get workoutGone => 'ꯋꯔꯀꯑꯥꯎꯠ ꯑꯁꯤ ꯂꯩꯇ꯭ꯔꯦ꯫';

  @override
  String get trainingTitle => 'ꯇ꯭ꯔꯦꯅꯤꯡ';

  @override
  String trainingCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ꯋꯔꯀꯑꯥꯎꯠ',
      one: '$n ꯋꯔꯀꯑꯥꯎꯠ',
    );
    return '$_temp0';
  }

  @override
  String get setsPerWeek => 'ꯆꯌꯣꯜ ꯑꯃꯗ ꯃꯁꯜ ꯈꯨꯗꯤꯡꯒꯤ ꯁꯦꯠ';

  @override
  String setsRangeNote(String low, String high) {
    return 'ꯂꯥꯏꯟ ꯑꯅꯤ ꯑꯁꯤꯅ ꯁꯦꯠ $low ꯗꯒꯤ $high ꯐꯥꯎꯕ ꯎꯠꯂꯤ, ꯃꯁꯤ ꯑꯗꯣꯝꯒꯤꯗꯃꯛ ꯑꯐꯕ ꯆꯥꯡꯅꯤ꯫ ꯃꯇꯦꯡ ꯄꯥꯡꯕ ꯈꯛꯇ ꯇꯧꯕ ꯃꯁꯜꯗꯤ ꯇꯪꯈꯥꯢ ꯑꯣꯢꯅ ꯃꯁꯤꯡ ꯊꯤꯢ꯫';
  }

  @override
  String muscleSets(String muscle, String sets) {
    return '$muscle: ꯆꯌꯣꯜ ꯑꯃꯗ $sets ꯁꯦꯠ';
  }

  @override
  String get progress => 'ꯄ꯭ꯔꯣꯒ꯭ꯔꯦꯁ';

  @override
  String progressLoad(String unit) {
    return 'ꯑꯃꯨꯛꯇꯪ ꯊꯥꯡꯒꯠꯄ ꯉꯝꯕ ꯈ꯭ꯋꯥꯢꯗꯒꯤ ꯌꯥꯝꯕ ꯑꯔꯨꯝꯕ, ꯆꯥꯎꯔꯥꯛꯀꯤ ꯃꯁꯤꯡ, $unit ꯗ';
  }

  @override
  String get progressReps => 'ꯁꯦꯠ ꯑꯃꯗ ꯈ꯭ꯋꯥꯢꯗꯒꯤ ꯌꯥꯝꯅ ꯀꯌꯥꯔꯛ ꯇꯧꯈꯤꯕꯒꯦ';

  @override
  String get progressSeconds => 'ꯈ꯭ꯋꯥꯢꯗꯒꯤ ꯁꯥꯡꯕ ꯁꯦꯠ, ꯁꯦꯀꯦꯟꯗꯗ';

  @override
  String get progressMinutes => 'ꯈ꯭ꯋꯥꯢꯗꯒꯤ ꯁꯥꯡꯕ ꯋꯔꯀꯑꯥꯎꯠ, ꯃꯤꯅꯤꯠꯇ';

  @override
  String get progressSoon =>
      'ꯑꯦꯛꯁꯔꯁꯥꯏꯖ ꯑꯁꯤ ꯌꯥꯎꯕ ꯑꯅꯤꯁꯨꯕ ꯋꯔꯀꯑꯥꯎꯠꯀꯤ ꯃꯇꯨꯡꯗ ꯂꯥꯏꯟ ꯑꯁꯤ ꯍꯧꯒꯅꯤ꯫';

  @override
  String get chooseExercise => 'ꯑꯦꯛꯁꯔꯁꯥꯏꯖ';

  @override
  String progressWords(String n, String low, String high) {
    return '$n ꯋꯔꯀꯑꯥꯎꯠ, $low ꯗꯒꯤ $high ꯐꯥꯎꯕ';
  }

  @override
  String get weightMissing => 'ꯑꯔꯨꯝꯕ ꯍꯥꯞꯆꯤꯟꯕꯤꯌꯨ';

  @override
  String get checkIn => 'ꯄꯥꯟꯗꯝ ꯌꯦꯡꯁꯤꯟꯕ';

  @override
  String checkInFrom(String day) {
    return 'ꯑꯗꯣꯝꯒꯤ ꯃꯊꯪꯒꯤ ꯄꯥꯟꯗꯝ ꯌꯦꯡꯁꯤꯟꯕ: $day꯫';
  }

  @override
  String checkInNeeds(String days, String first, String second) {
    return 'ꯆꯌꯣꯜ ꯑꯅꯤ ꯈꯨꯗꯤꯡꯒꯤ ꯑꯃꯨꯛ CaloLens ꯅ ꯑꯗꯣꯝꯒꯤ ꯄꯥꯟꯗꯝ ꯑꯁꯤ ꯃꯥꯏ ꯄꯥꯛꯂꯤꯕ꯭ꯔꯥ ꯌꯦꯡꯁꯤꯟꯕ ꯉꯝꯃꯤ꯫ ꯃꯁꯤꯒꯤꯗꯃꯛ ꯍꯧꯈꯤꯕ ꯅꯨꯃꯤꯠ 14 ꯒꯤ ꯃꯅꯨꯡꯗ ꯅꯨꯃꯤꯠ 10 ꯒꯤ ꯆꯥꯛ (ꯍꯧꯖꯤꯛ $days) ꯑꯃꯁꯨꯡ ꯆꯌꯣꯜ ꯈꯨꯗꯤꯡꯒꯤ ꯑꯌꯨꯛ 4 ꯒꯤ ꯑꯔꯨꯝꯕ (ꯍꯧꯖꯤꯛ $first ꯑꯃꯁꯨꯡ $second) ꯃꯊꯧ ꯇꯥꯢ꯫';
  }

  @override
  String get checkInKeep => 'ꯑꯁꯨꯝꯅ ꯃꯈꯥ ꯆꯠꯊꯕꯤꯌꯨ';

  @override
  String get checkInLess => 'ꯈꯔ ꯍꯟꯊꯅ ꯆꯥꯕꯤꯌꯨ';

  @override
  String get checkInMore => 'ꯈꯔ ꯍꯦꯟꯅ ꯆꯥꯕꯤꯌꯨ';

  @override
  String get checkInMove => 'ꯍꯛꯆꯥꯡ ꯈꯔ ꯍꯦꯟꯅ ꯂꯦꯡꯍꯟꯕꯤꯌꯨ';

  @override
  String get checkInMeet => 'ꯍꯥꯟꯅ ꯄꯥꯟꯗꯝ ꯌꯧꯍꯟꯕꯤꯌꯨ';

  @override
  String get checkInNumbers => 'ꯑꯗꯣꯝꯒꯤ ꯍꯧꯈꯤꯕ ꯆꯌꯣꯜ ꯑꯅꯤ';

  @override
  String checkInDown(String weight) {
    return 'ꯆꯌꯣꯜ ꯑꯃꯗ ꯑꯗꯣꯝꯒꯤ ꯑꯦꯚꯔꯦꯖ ꯑꯔꯨꯝꯕ $weight ꯍꯟꯊꯔꯦ꯫';
  }

  @override
  String checkInUp(String weight) {
    return 'ꯆꯌꯣꯜ ꯑꯃꯗ ꯑꯗꯣꯝꯒꯤ ꯑꯦꯚꯔꯦꯖ ꯑꯔꯨꯝꯕ $weight ꯍꯦꯟꯒꯠꯂꯦ꯫';
  }

  @override
  String get checkInSame => 'ꯑꯗꯣꯝꯒꯤ ꯑꯦꯚꯔꯦꯖ ꯑꯔꯨꯝꯕ ꯃꯥꯟꯅꯅ ꯂꯩ꯫';

  @override
  String checkInWaist(String length) {
    return 'ꯑꯗꯣꯝꯒꯤ ꯈ꯭ꯋꯥꯡ $length ꯍꯟꯊꯔꯦ꯫';
  }

  @override
  String get checkInWhyKeep =>
      'ꯃꯁꯤ ꯑꯗꯣꯝꯒꯤ ꯄꯥꯟꯗꯝꯒ ꯆꯨꯅꯩ, ꯃꯔꯝ ꯑꯗꯨꯅ ꯀꯔꯤꯃꯠꯇ ꯍꯣꯡꯗꯣꯛꯄ ꯃꯊꯧ ꯇꯥꯗꯦ꯫';

  @override
  String get checkInWhyStuck =>
      'ꯑꯗꯣꯝꯅ ꯄꯥꯟꯗꯝ ꯌꯧꯔꯦ, ꯑꯗꯨꯕꯨ ꯃꯗꯨꯅ ꯑꯔꯨꯝꯕ ꯌꯥꯝꯅ ꯈꯔꯇꯪ ꯍꯟꯊꯍꯜꯂꯤ꯫ ꯄ꯭ꯔꯣꯇꯤꯟ ꯃꯥꯟꯅꯅ ꯂꯩꯒꯅꯤ, ꯀꯥꯔꯕ ꯑꯃꯁꯨꯡ ꯐꯦꯠ ꯈꯔ ꯍꯟꯊꯒꯅꯤ꯫';

  @override
  String get checkInWhyGain =>
      'ꯃꯁꯤ ꯃꯁꯜ ꯍꯦꯟꯒꯠꯄ ꯉꯝꯕꯗꯒꯤ ꯍꯦꯟꯅ ꯊꯨꯢ꯫ ꯄ꯭ꯔꯣꯇꯤꯟ ꯃꯥꯟꯅꯅ ꯂꯩꯒꯅꯤ, ꯀꯥꯔꯕ ꯑꯃꯁꯨꯡ ꯐꯦꯠ ꯈꯔ ꯍꯟꯊꯒꯅꯤ꯫';

  @override
  String get checkInWhyKeepLess =>
      'ꯑꯗꯣꯝꯅ ꯑꯔꯨꯝꯕ ꯆꯥꯎꯔꯥꯛꯅ ꯃꯥꯟꯅꯅ ꯊꯝꯅꯤꯡꯏ꯫ ꯄ꯭ꯔꯣꯇꯤꯟ ꯃꯥꯟꯅꯅ ꯂꯩꯒꯅꯤ, ꯀꯥꯔꯕ ꯑꯃꯁꯨꯡ ꯐꯦꯠ ꯈꯔ ꯍꯟꯊꯒꯅꯤ꯫';

  @override
  String get checkInWhyFast =>
      'ꯃꯁꯤ ꯌꯥꯝꯅ ꯊꯨꯢ, ꯃꯔꯝ ꯑꯗꯨꯅ ꯑꯗꯣꯝꯒꯤ ꯃꯁꯜꯁꯨ ꯍꯟꯊꯕ ꯌꯥꯢ꯫ ꯈꯔ ꯍꯦꯟꯅ ꯆꯥꯕꯅ ꯃꯁꯜ ꯊꯝꯕꯗ ꯃꯇꯦꯡ ꯄꯥꯡꯏ꯫';

  @override
  String get checkInWhySlow =>
      'ꯃꯁꯜ ꯌꯥꯝꯅ ꯍꯦꯟꯒꯠꯅꯕ ꯃꯁꯤ ꯌꯥꯝꯅ ꯇꯞꯄꯤ꯫ ꯈꯔ ꯍꯦꯟꯅ ꯆꯥꯕꯅ ꯃꯇꯦꯡ ꯄꯥꯡꯏ꯫';

  @override
  String get checkInWhyMove =>
      'ꯑꯗꯣꯝꯒꯤ ꯄꯥꯟꯗꯝ ꯍꯥꯟꯅꯗꯒꯤ ꯁꯦꯐ ꯑꯣꯢꯕ ꯈ꯭ꯋꯥꯢꯗꯒꯤ ꯅꯦꯝꯕ ꯆꯥꯡꯗ ꯂꯩ꯫ ꯅꯨꯃꯤꯠ ꯑꯃꯗ ꯁ꯭ꯇꯦꯞ ꯆꯥꯎꯔꯥꯛꯅ 2,000 ꯍꯦꯟꯅ ꯆꯠꯄ ꯍꯣꯠꯅꯕꯤꯌꯨ, ꯅꯠꯇ꯭ꯔꯒ ꯆꯌꯣꯜ ꯑꯃꯗ ꯑꯅꯤꯔꯛ ꯃꯤꯅꯤꯠ 30 ꯂꯥꯏꯅ ꯆꯠꯄꯤꯌꯨ꯫';

  @override
  String checkInWhyMeet(String eaten, String goal) {
    return 'ꯑꯗꯣꯝꯅ ꯅꯨꯃꯤꯠ ꯑꯃꯗ $eaten kcal ꯆꯥꯔꯦ, ꯑꯃꯁꯨꯡ ꯑꯗꯣꯝꯒꯤ ꯄꯥꯟꯗꯝ $goal ꯅꯤ꯫ ꯄꯥꯟꯗꯝ ꯍꯣꯡꯗꯣꯛꯇ꯭ꯔꯤꯉꯩꯗ ꯆꯌꯣꯜ ꯑꯅꯤ ꯃꯗꯨꯒ ꯍꯦꯟꯅ ꯅꯛꯅꯕ ꯍꯣꯠꯅꯕꯤꯌꯨ꯫';
  }

  @override
  String get checkInAverage => 'ꯑꯦꯚꯔꯦꯖ ꯑꯔꯨꯝꯕ';

  @override
  String checkInWeights(String before, String after) {
    return '$before, ꯃꯇꯨꯡꯗ $after';
  }

  @override
  String get checkInEaten => 'ꯅꯨꯃꯤꯠ ꯑꯃꯗ ꯑꯗꯣꯝꯅ ꯆꯥꯈꯤꯕ';

  @override
  String get checkInUses => 'ꯑꯗꯣꯝꯒꯤ ꯍꯛꯆꯥꯡꯅ ꯅꯨꯃꯤꯠ ꯑꯃꯗ ꯁꯤꯖꯤꯟꯅꯕ, ꯆꯥꯎꯔꯥꯛꯅ';

  @override
  String checkInSet(String kcal) {
    return 'ꯄꯥꯟꯗꯝ $kcal kcal ꯊꯝꯕꯤꯌꯨ';
  }

  @override
  String get checkInStay => 'ꯄꯥꯟꯗꯝ ꯃꯥꯟꯅꯅ ꯊꯝꯕ';

  @override
  String get checkInNote =>
      'ꯑꯗꯣꯝꯅ ꯏꯁꯤꯟꯈ꯭ꯔꯕꯗꯒꯤ ꯐꯣꯟ ꯑꯁꯤꯗ ꯍꯤꯁꯥꯕ ꯇꯧꯔꯦ꯫ ꯃꯁꯤ ꯆꯥꯎꯔꯥꯛꯀꯤ ꯃꯁꯤꯡꯅꯤ, ꯂꯥꯌꯦꯡꯒꯤ ꯄꯥꯎꯇꯥꯛ ꯅꯠꯇꯦ꯫';

  @override
  String get waistAdd => 'ꯑꯗꯣꯝꯒꯤ ꯈ꯭ꯋꯥꯡꯒꯤ ꯆꯥꯡ ꯍꯥꯞꯆꯤꯟꯕꯤꯌꯨ';

  @override
  String get waistNote =>
      'ꯅꯨꯄꯥꯒꯤꯗꯃꯛ ꯈꯣꯢꯗꯧꯗ, ꯅꯨꯄꯤꯒꯤꯗꯃꯛ ꯈ꯭ꯋꯥꯢꯗꯒꯤ ꯈꯨꯕ ꯃꯐꯝꯗ꯫ ꯑꯌꯨꯛꯇ, ꯊꯥ ꯑꯃꯗ ꯑꯃꯨꯛ ꯅꯠꯇ꯭ꯔꯒ ꯑꯅꯤꯔꯛ꯫';

  @override
  String waistSaved(String length) {
    return 'ꯈ꯭ꯋꯥꯡꯒꯤ ꯆꯥꯡ ꯁꯦꯚ ꯇꯧꯔꯦ: $length';
  }

  @override
  String waistOn(String length, String day) {
    return '$length, $day';
  }

  @override
  String learnedKcal(String kcal) {
    return 'ꯃꯁꯤꯗ ꯑꯗꯣꯝꯒꯤ ꯄꯥꯟꯗꯝ ꯌꯦꯡꯁꯤꯟꯕꯗ ꯐꯪꯈꯤꯕ ꯅꯨꯃꯤꯠ ꯑꯃꯒꯤ $kcal kcal ꯌꯥꯎꯏ꯫';
  }

  @override
  String get guides => 'ꯒꯥꯏꯗꯁꯤꯡ';

  @override
  String get guide => 'ꯒꯥꯏꯗ';

  @override
  String get guidesIntro =>
      'ꯆꯥꯕ ꯑꯃꯁꯨꯡ ꯇ꯭ꯔꯦꯅꯤꯡꯒꯤ ꯃꯔꯃꯗ ꯑꯇꯦꯟꯕ ꯋꯥꯔꯦꯡꯁꯤꯡ, ꯃꯈꯣꯢꯒꯤ ꯌꯨꯝꯐꯝ ꯑꯣꯢꯕ ꯁ꯭ꯇꯗꯤꯁꯤꯡꯒ ꯂꯣꯌꯅꯅ꯫';

  @override
  String guideMinutes(String n) {
    return 'ꯄꯥꯅꯕ ꯃꯤꯅꯤꯠ $n';
  }

  @override
  String get guideStudies => 'ꯃꯁꯤꯒꯤ ꯌꯨꯝꯐꯝ ꯑꯣꯢꯕ ꯁ꯭ꯇꯗꯤꯁꯤꯡ';

  @override
  String get guideNext => 'ꯃꯊꯪ';

  @override
  String get guideBoth => 'ꯐꯦꯠ ꯍꯟꯊꯕ ꯑꯃꯁꯨꯡ ꯃꯁꯜ ꯍꯦꯟꯒꯠꯄ';

  @override
  String get guideCalories => 'ꯀꯦꯂꯣꯔꯤꯅ ꯀꯔꯝꯅ ꯊꯕꯛ ꯇꯧꯕꯒꯦ';

  @override
  String get guideProtein => 'ꯏꯟꯗꯤꯌꯥꯒꯤ ꯆꯤꯟꯖꯥꯛꯇꯒꯤ ꯄ꯭ꯔꯣꯇꯤꯟ';

  @override
  String get guideCarbsFat => 'ꯀꯥꯔꯕ ꯑꯃꯁꯨꯡ ꯐꯦꯠ';

  @override
  String get guideAround => 'ꯋꯔꯀꯑꯥꯎꯠꯀꯤ ꯃꯃꯥꯡ ꯑꯃꯁꯨꯡ ꯃꯇꯨꯡꯗ ꯆꯥꯕ';

  @override
  String get guideTraining => 'ꯀꯔꯝꯅ ꯇ꯭ꯔꯦꯅꯤꯡ ꯇꯧꯒꯗꯒꯦ';

  @override
  String get guideCardio => 'ꯀꯥꯔꯗꯤꯑꯣ ꯑꯃꯁꯨꯡ ꯁ꯭ꯇꯦꯞ';

  @override
  String get guideSleep => 'ꯇꯨꯝꯕ ꯑꯃꯁꯨꯡ ꯁ꯭ꯇ꯭ꯔꯦꯁ';

  @override
  String get guideSupplements => 'ꯁꯞꯂꯤꯃꯦꯟꯠ';

  @override
  String get guideProgress => 'ꯄ꯭ꯔꯣꯒ꯭ꯔꯦꯁ ꯌꯦꯡꯕ';

  @override
  String get guidesNote => 'ꯆꯥꯕ, ꯇ꯭ꯔꯦꯅꯤꯡ, ꯇꯨꯝꯕ ꯑꯃꯁꯨꯡ ꯑꯇꯩ';

  @override
  String get foodPictures => 'ꯆꯤꯟꯖꯥꯛꯀꯤ ꯐꯣꯇꯣ ꯗꯥꯎꯅꯂꯣꯗ ꯇꯧꯕ';

  @override
  String get foodPicturesNote =>
      'ꯑꯄꯤꯛꯄ ꯐꯣꯇꯣꯁꯤꯡ ꯄꯨꯟꯅ ꯂꯥꯛꯏ, ꯃꯔꯝ ꯑꯗꯨꯅ ꯑꯗꯣꯝꯅ ꯀꯔꯤ ꯆꯥꯕꯒꯦ ꯍꯥꯢꯕ ꯀꯅꯥꯅꯁꯨ ꯈꯪꯗꯦ꯫ ꯑꯗꯣꯝꯅ ꯆꯤꯟꯖꯥꯛ ꯑꯃ ꯍꯥꯡꯗꯣꯛꯄ ꯃꯇꯝꯗ ꯃꯁꯤꯒꯤ ꯑꯆꯥꯎꯕ ꯐꯣꯇꯣ ꯂꯣꯗ ꯇꯧꯢ꯫';

  @override
  String pictureBy(String author, String licence) {
    return 'ꯐꯣꯇꯣ: $author, $licence';
  }

  @override
  String get pictureCredits => 'ꯆꯤꯟꯖꯥꯛꯀꯤ ꯐꯣꯇꯣ ꯀꯅꯥꯅ ꯂꯧꯈꯤꯕꯅꯣ';

  @override
  String get pictureCreditsIntro =>
      'ꯐꯣꯇꯣꯁꯤꯡ ꯑꯁꯤ Wikimedia Commons ꯀꯤ ꯚꯣꯂꯟꯇꯤꯌꯔꯁꯤꯡꯗꯒꯤ ꯂꯥꯛꯄꯅꯤ꯫ ꯃꯈꯣꯢ ꯑꯁꯤ ꯄꯤꯛꯍꯟꯈ꯭ꯔꯦ, ꯑꯃꯁꯨꯡ ꯈꯔꯗꯤ ꯃꯄꯥꯟ ꯀꯛꯈ꯭ꯔꯦ꯫ ꯂꯥꯏꯁꯦꯟꯁ ꯌꯦꯡꯅꯕ ꯐꯣꯇꯣ ꯑꯃꯗ ꯅꯝꯕꯤꯌꯨ꯫';

  @override
  String get leavesFood => 'ꯑꯗꯣꯝꯅ ꯍꯥꯡꯗꯣꯛꯄ ꯐꯣꯇꯣ ꯑꯗꯨ ꯀꯔꯝꯕ ꯆꯤꯟꯖꯥꯛꯀꯤꯅꯣ ꯍꯥꯢꯕ';

  @override
  String get foodDatabase => 'ꯆꯤꯟꯖꯥꯛꯀꯤ ꯗꯦꯇꯥꯕꯦꯖ';

  @override
  String get foodDatabaseNote => 'ꯆꯤꯟꯖꯥꯛ ꯈꯨꯗꯤꯡꯃꯛ, ꯃꯁꯤꯒꯤ ꯃꯁꯤꯡ ꯑꯃꯁꯨꯡ ꯐꯣꯇꯣ';

  @override
  String get allFoods => 'ꯆꯤꯟꯖꯥꯛ ꯄꯨꯝꯅꯃꯛ';

  @override
  String foodCount(int count, String shown) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ꯆꯤꯟꯖꯥꯛ $shown',
      one: 'ꯆꯤꯟꯖꯥꯛ $count',
    );
    return '$_temp0';
  }

  @override
  String get foodSources => 'ꯁꯣꯔꯁ';

  @override
  String get foodSourcesNote =>
      'ꯁꯣꯔꯁ ꯑꯅꯤꯗ ꯃꯥꯟꯅꯕ ꯆꯤꯟꯖꯥꯛ ꯂꯩꯔꯕꯗꯤ, ꯊꯤꯕ ꯃꯇꯝꯗ ꯂꯤꯁꯠꯇ ꯍꯦꯟꯅ ꯃꯊꯛꯇ ꯂꯩꯕ ꯑꯗꯨ ꯎꯠꯀꯅꯤ꯫ ꯑꯗꯣꯝꯅ ꯏꯁꯤꯟꯈ꯭ꯔꯕ ꯆꯥꯛꯁꯤꯡꯗꯤ ꯍꯣꯡꯗꯦ꯫';

  @override
  String get yourFoods => 'ꯑꯗꯣꯝꯒꯤ ꯆꯤꯟꯖꯥꯛ';

  @override
  String get yourFoodsNote => 'ꯃꯇꯝ ꯄꯨꯝꯅꯃꯛꯇ ꯑꯣꯟ, ꯃꯇꯝ ꯄꯨꯝꯅꯃꯛꯇ ꯑꯍꯥꯟꯕꯗ';

  @override
  String get indianDishes => 'ꯏꯟꯗꯤꯌꯥꯒꯤ ꯊꯣꯡꯂꯕ ꯆꯤꯟꯖꯥꯛ';

  @override
  String get packagedFoods => 'ꯄꯦꯀꯦꯠꯀꯤ ꯆꯤꯟꯖꯥꯛ';

  @override
  String get sourceUsdaLong => 'USDA ꯒꯤ ꯆꯤꯟꯖꯥꯛꯀꯤ ꯗꯦꯇꯥ';

  @override
  String moveUp(String name) {
    return '$name ꯃꯊꯛꯇ ꯄꯨꯕꯤꯌꯨ';
  }

  @override
  String moveDown(String name) {
    return '$name ꯃꯈꯥꯗ ꯄꯨꯕꯤꯌꯨ';
  }

  @override
  String get pictures => 'ꯐꯣꯇꯣ';

  @override
  String get picturesAll => 'ꯐꯣꯇꯣ ꯄꯨꯝꯅꯃꯛ ꯐꯣꯟ ꯑꯁꯤꯗ ꯊꯝꯕ';

  @override
  String picturesAllNote(String mb) {
    return '$mb MB, Wi-Fi ꯗ ꯇꯧꯕꯅ ꯍꯦꯟꯅ ꯐꯩ꯫ ꯑꯅꯧꯕ ꯐꯣꯇꯣꯁꯤꯡ ꯃꯁꯥꯅ ꯂꯥꯛꯀꯅꯤ꯫';
  }

  @override
  String picturesComing(String here, String total) {
    return '$total ꯒꯤ ꯃꯅꯨꯡꯗ $here ꯂꯥꯛꯂꯦ';
  }

  @override
  String picturesHere(String total, String mb) {
    return '$total ꯄꯨꯝꯅꯃꯛ ꯂꯥꯛꯂꯦ, $mb MB';
  }

  @override
  String get picturesStopped =>
      'ꯗꯥꯎꯅꯂꯣꯗ ꯂꯦꯞꯈ꯭ꯔꯦ꯫ ꯑꯗꯣꯝꯒꯤ ꯏꯟꯇꯔꯅꯦꯠ ꯌꯦꯡꯁꯤꯟꯕꯤꯌꯨ, ꯑꯗꯨꯒ ꯑꯃꯨꯛ ꯍꯟꯅ ꯍꯣꯠꯅꯕꯤꯌꯨ꯫';

  @override
  String get picturesLook => 'ꯑꯅꯧꯕ ꯐꯣꯇꯣ ꯊꯤꯕꯤꯌꯨ';

  @override
  String get picturesFresh => 'ꯑꯅꯧꯕ ꯐꯣꯇꯣ ꯂꯥꯛꯂꯦ';

  @override
  String get picturesSame => 'ꯑꯗꯣꯝꯗ ꯈ꯭ꯋꯥꯢꯗꯒꯤ ꯑꯅꯧꯕ ꯐꯣꯇꯣ ꯂꯩꯔꯦ';

  @override
  String get picturesFailed =>
      'ꯐꯣꯇꯣꯁꯤꯡ ꯂꯣꯗ ꯇꯧꯕ ꯉꯝꯈꯤꯗꯦ꯫ ꯑꯗꯣꯝꯒꯤ ꯏꯟꯇꯔꯅꯦꯠ ꯌꯦꯡꯁꯤꯟꯕꯤꯌꯨ꯫';

  @override
  String get picturesDelete => 'ꯑꯆꯥꯎꯕ ꯐꯣꯇꯣ ꯗꯤꯂꯤꯠ ꯇꯧꯕꯤꯌꯨ';

  @override
  String get picturesDeleted => 'ꯑꯆꯥꯎꯕ ꯐꯣꯇꯣ ꯗꯤꯂꯤꯠ ꯇꯧꯔꯦ';

  @override
  String get nutrientsShown => 'ꯎꯠꯀꯗꯕ ꯅ꯭ꯌꯨꯇ꯭ꯔꯤꯌꯟꯇꯁꯤꯡ';

  @override
  String get nutrientsShownNote =>
      'ꯄ꯭ꯔꯣꯇꯤꯟ, ꯀꯥꯔꯕ ꯑꯃꯁꯨꯡ ꯐꯦꯠꯀ ꯂꯣꯌꯅꯅ꯫ ꯆꯤꯟꯖꯥꯛ ꯀꯌꯥ ꯑꯃꯗ ꯃꯁꯤꯒꯤ ꯃꯅꯨꯡꯗ ꯈꯔꯒꯤ ꯗꯦꯇꯥ ꯂꯩꯇꯦ꯫';

  @override
  String get sugar => 'ꯆꯤꯅꯤ';

  @override
  String get satFat => 'ꯁꯦꯆꯨꯔꯦꯇꯦꯗ ꯐꯦꯠ';

  @override
  String get sodium => 'ꯁꯣꯗꯤꯌꯝ';

  @override
  String get filter => 'ꯐꯤꯜꯇꯔ';

  @override
  String get filterAll => 'ꯄꯨꯝꯅꯃꯛ';

  @override
  String get filterEdited => 'ꯁꯦꯝꯗꯣꯛꯂꯕ';

  @override
  String get filterHidden => 'ꯂꯣꯠꯂꯕ';

  @override
  String filtersOn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ꯐꯤꯜꯇꯔ $count',
      one: 'ꯐꯤꯜꯇꯔ $count',
    );
    return '$_temp0';
  }

  @override
  String get filterClear => 'ꯐꯤꯜꯇꯔ ꯂꯧꯊꯣꯛꯄꯤꯌꯨ';

  @override
  String filterShow(int count, String shown) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ꯆꯤꯟꯖꯥꯛ $shown ꯎꯠꯄꯤꯌꯨ',
      one: 'ꯆꯤꯟꯖꯥꯛ $count ꯎꯠꯄꯤꯌꯨ',
      zero: 'ꯆꯤꯟꯖꯥꯛ ꯂꯩꯇꯦ',
    );
    return '$_temp0';
  }

  @override
  String get foodKind => 'ꯆꯤꯟꯖꯥꯛꯀꯤ ꯃꯈꯜ';

  @override
  String get foodSource => 'ꯁꯣꯔꯁ';

  @override
  String get foodOrder => 'ꯄꯔꯦꯡ';

  @override
  String get orderName => 'ꯃꯃꯤꯡ';

  @override
  String get orderKcal => 'ꯈ꯭ꯋꯥꯢꯗꯒꯤ ꯌꯥꯝꯕ ꯀꯦꯂꯣꯔꯤ';

  @override
  String get orderProtein => 'ꯈ꯭ꯋꯥꯢꯗꯒꯤ ꯌꯥꯝꯕ ꯄ꯭ꯔꯣꯇꯤꯟ';

  @override
  String get kindFlatbread => 'ꯔꯣꯇꯤ ꯑꯃꯁꯨꯡ ꯗꯣꯁꯥ';

  @override
  String get kindBread => 'ꯕ꯭ꯔꯦꯗ';

  @override
  String get kindGrain => 'ꯆꯦꯡ ꯑꯃꯁꯨꯡ ꯃꯍꯩ ꯃꯔꯣꯡ';

  @override
  String get kindCurry => 'ꯗꯥꯜ ꯑꯃꯁꯨꯡ ꯑꯦꯟꯁꯥꯡ';

  @override
  String get kindMeat => 'ꯁꯥ';

  @override
  String get kindFish => 'ꯉꯥ';

  @override
  String get kindEgg => 'ꯌꯦꯔꯨꯝ';

  @override
  String get kindDairy => 'ꯁꯪꯒꯣꯝ ꯑꯃꯁꯨꯡ ꯗꯍꯤ';

  @override
  String get kindVegetable => 'ꯃꯅꯥ ꯃꯁꯤꯡ';

  @override
  String get kindFruit => 'ꯎꯍꯩ';

  @override
  String get kindNut => 'ꯕꯥꯗꯥꯝ ꯑꯃꯁꯨꯡ ꯃꯔꯨ';

  @override
  String get kindSweet => 'ꯃꯤꯊꯥꯏ';

  @override
  String get kindSnack => 'ꯁ꯭ꯅꯦꯛꯁ';

  @override
  String get kindFastFood => 'ꯐꯥꯁ꯭ꯇ ꯐꯨꯗ';

  @override
  String get kindHotDrink => 'ꯆꯥ ꯑꯃꯁꯨꯡ ꯀꯣꯐꯤ';

  @override
  String get kindDrink => 'ꯀꯣꯜꯗ ꯗ꯭ꯔꯤꯡꯀꯁ';

  @override
  String get kindFat => 'ꯊꯥꯎ ꯑꯃꯁꯨꯡ ꯘꯤ';

  @override
  String get kindOther => 'ꯑꯇꯩ';

  @override
  String get noFoodsHere => 'ꯃꯐꯝ ꯑꯁꯤꯗ ꯀꯔꯤꯃꯠꯇ ꯂꯩꯇꯦ';

  @override
  String get noFoodsYours => 'ꯑꯗꯣꯝ ꯃꯁꯥꯅ ꯍꯥꯞꯆꯤꯟꯕ ꯆꯤꯟꯖꯥꯛꯁꯤꯡ ꯃꯐꯝ ꯑꯁꯤꯗ ꯂꯩ꯫';

  @override
  String get noFoodsEdited =>
      'ꯆꯤꯟꯖꯥꯛ ꯑꯃꯒꯤ ꯃꯁꯤꯡ, ꯃꯃꯤꯡ ꯅꯠꯇ꯭ꯔꯒ ꯐꯣꯇꯣ ꯍꯣꯡꯗꯣꯛꯅꯕ, ꯃꯗꯨ ꯍꯥꯡꯗꯣꯛꯇꯨꯅ “ꯆꯤꯟꯖꯥꯛ ꯁꯦꯝꯗꯣꯛꯄꯤꯌꯨ” ꯗ ꯅꯝꯕꯤꯌꯨ꯫';

  @override
  String get noFoodsFavourites =>
      'ꯆꯤꯟꯖꯥꯛ ꯑꯃ ꯃꯐꯝ ꯑꯁꯤꯗ ꯐꯪꯅꯕ ꯃꯁꯤꯒꯤ ꯁ꯭ꯇꯥꯔꯗ ꯅꯝꯕꯤꯌꯨ꯫';

  @override
  String get noFoodsHidden =>
      'ꯑꯗꯣꯝꯅ ꯂꯣꯠꯄ ꯆꯤꯟꯖꯥꯛꯁꯤꯡ ꯂꯤꯁꯠ ꯑꯃꯁꯨꯡ ꯊꯤꯕ ꯄꯨꯝꯅꯃꯛꯇ ꯎꯠꯂꯔꯣꯢ, ꯃꯐꯝ ꯑꯁꯤꯗ ꯂꯩꯒꯅꯤ꯫';

  @override
  String get noFoodsFilter =>
      'ꯆꯨꯅꯕ ꯆꯤꯟꯖꯥꯛ ꯂꯩꯇꯦ꯫ ꯐꯤꯜꯇꯔ ꯍꯟꯊꯕꯤꯌꯨ ꯅꯠꯇ꯭ꯔꯒ ꯑꯇꯣꯞꯄ ꯋꯥꯍꯩ ꯑꯃ ꯍꯣꯠꯅꯕꯤꯌꯨ꯫';

  @override
  String get noData => 'ꯗꯦꯇꯥ ꯂꯩꯇꯦ';

  @override
  String get hideFood => 'ꯂꯣꯠꯄꯤꯌꯨ';

  @override
  String get unhideFood => 'ꯑꯃꯨꯛ ꯎꯠꯄꯤꯌꯨ';

  @override
  String get foodHidden => 'ꯂꯣꯠꯂꯦ꯫ ꯏꯁꯤꯟꯈ꯭ꯔꯕ ꯆꯥꯛꯁꯤꯡꯗꯤ ꯂꯩꯒꯅꯤ꯫';

  @override
  String get foodShown => 'ꯆꯤꯟꯖꯥꯛ ꯑꯗꯨ ꯑꯃꯨꯛ ꯍꯟꯅ ꯎꯠꯂꯦ';

  @override
  String get addToMeal => 'ꯆꯥꯛ ꯑꯃꯗ ꯍꯥꯞꯆꯤꯟꯕꯤꯌꯨ';

  @override
  String get backToOriginal => 'ꯑꯣꯔꯤꯖꯤꯅꯦꯜꯗ ꯍꯟꯕꯤꯌꯨ';

  @override
  String get originalBack => 'ꯑꯣꯔꯤꯖꯤꯅꯦꯜ ꯑꯗꯨ ꯍꯟꯂꯛꯂꯦ';

  @override
  String get similarFood => 'ꯃꯥꯟꯅꯕ ꯆꯤꯟꯖꯥꯛ ꯑꯃ';

  @override
  String updateOldMeals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ꯑꯔꯤꯕ ꯆꯥꯛ $count ꯗ ꯇꯣꯉꯥꯟꯕ ꯃꯁꯤꯡ ꯌꯥꯎꯏ꯫',
      one: 'ꯑꯔꯤꯕ ꯆꯥꯛ $count ꯗ ꯇꯣꯉꯥꯟꯕ ꯃꯁꯤꯡ ꯌꯥꯎꯏ꯫',
    );
    return '$_temp0';
  }

  @override
  String get updateOldMealsYes => 'ꯑꯞꯗꯦꯠ ꯇꯧꯕꯤꯌꯨ';

  @override
  String oldMealsUpdated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ꯆꯥꯛ $count ꯑꯞꯗꯦꯠ ꯇꯧꯔꯦ',
      one: 'ꯆꯥꯛ $count ꯑꯞꯗꯦꯠ ꯇꯧꯔꯦ',
    );
    return '$_temp0';
  }

  @override
  String get picture => 'ꯐꯣꯇꯣ';

  @override
  String get pictureTake => 'ꯐꯣꯇꯣ ꯂꯧꯕꯤꯌꯨ';

  @override
  String get pictureChoose => 'ꯑꯦꯞꯇꯒꯤ ꯈꯟꯕꯤꯌꯨ';

  @override
  String get pictureNone => 'ꯐꯣꯇꯣ ꯌꯥꯎꯗꯕ';

  @override
  String get pictureUsual => 'ꯑꯦꯞ ꯃꯁꯥꯒꯤ ꯐꯣꯇꯣ';

  @override
  String get pictureYours => 'ꯑꯗꯣꯝꯒꯤ ꯐꯣꯇꯣ';

  @override
  String get searchPictures => 'ꯐꯣꯇꯣ ꯊꯤꯕꯤꯌꯨ';

  @override
  String get searchPackaged => 'ꯄꯦꯀꯦꯠꯀꯤ ꯆꯤꯟꯖꯥꯛ ꯑꯣꯟꯂꯥꯏꯟꯗ ꯊꯤꯕꯤꯌꯨ';

  @override
  String get searchPackagedNote => 'ꯋꯥꯍꯩ ꯑꯁꯤ ꯈꯛꯇ Open Food Facts ꯇ ꯊꯥꯢ';

  @override
  String packagedNone(String query) {
    return 'Open Food Facts ꯇ “$query” ꯒꯤꯗꯃꯛ ꯗꯦꯇꯥ ꯃꯄꯨꯡ ꯐꯥꯕ ꯄ꯭ꯔꯣꯗꯛꯠ ꯂꯩꯇꯦ꯫';
  }

  @override
  String get packagedBusy =>
      'ꯍꯧꯖꯤꯛ Open Food Facts ꯇ ꯊꯤꯕ ꯌꯥꯝꯅ ꯌꯥꯝꯂꯦ꯫ ꯃꯤꯅꯤꯠ ꯑꯃꯒꯤ ꯃꯇꯨꯡꯗ ꯑꯃꯨꯛ ꯍꯟꯅ ꯍꯣꯠꯅꯕꯤꯌꯨ꯫';

  @override
  String get ukBody =>
      'ꯆꯤꯟꯖꯥꯛ ꯀꯌꯥ ꯑꯃꯒꯤ ꯗꯦꯇꯥ UK ꯁꯔꯀꯥꯔꯅ ꯐꯣꯡꯕ McCance and Widdowson’s Composition of Foods ꯇꯒꯤ ꯂꯥꯛꯄꯅꯤ꯫ ꯃꯁꯤꯗ Open Government Licence v3.0 ꯒꯤ ꯃꯈꯥꯗ ꯂꯥꯏꯁꯦꯟꯁ ꯄꯤꯔꯕ ꯄꯕ꯭ꯂꯤꯛ ꯁꯦꯛꯇꯔꯒꯤ ꯏꯟꯐꯣꯔꯃꯦꯁꯟ ꯌꯥꯎꯏ꯫ UK ꯅ ꯑꯦꯞ ꯑꯁꯤꯕꯨ ꯁꯧꯒꯠꯇꯦ꯫ ꯃꯁꯤꯒꯤ ꯀꯥꯔꯕꯗ ꯐꯥꯏꯕꯔ ꯌꯥꯎꯗꯦ, USDA ꯒꯤ ꯀꯥꯔꯕꯗꯗꯤ ꯌꯥꯎꯏ꯫';

  @override
  String howToDo(String name) {
    return '$name ꯀꯔꯝꯅ ꯇꯧꯒꯗꯒꯦ';
  }

  @override
  String figureOf(String name, String muscles) {
    return '$name ꯒꯤ ꯂꯥꯏꯌꯦꯛ꯫ $muscles꯫';
  }

  @override
  String get worksMost => 'ꯈ꯭ꯋꯥꯏꯗꯒꯤ ꯌꯥꯝꯅ ꯊꯕꯛ ꯇꯧꯕ';

  @override
  String get helps => 'ꯃꯇꯦꯡ';

  @override
  String get youNeed => 'ꯀꯔꯤ ꯃꯊꯧ ꯇꯥꯕꯒꯦ';

  @override
  String get gearDumbbell => 'ꯗꯝꯕꯦꯜ';

  @override
  String get gearBarbell => 'ꯕꯥꯔꯕꯦꯜ';

  @override
  String get gearMachine => 'ꯃꯦꯁꯤꯟ ꯅꯠꯇ꯭ꯔꯒ ꯀꯦꯕꯜ';

  @override
  String get stopFigure => 'ꯂꯦꯡꯕ ꯂꯦꯞꯍꯟꯕꯤꯌꯨ';

  @override
  String get playFigure => 'ꯂꯦꯡꯕ ꯎꯠꯄꯤꯌꯨ';

  @override
  String get figureStart => 'ꯍꯧꯕ';

  @override
  String get figureEnd => 'ꯂꯣꯏꯕ';

  @override
  String get tipsUnchecked =>
      'ꯂꯥꯏꯌꯦꯛ ꯑꯁꯤ ꯑꯃꯁꯨꯡ ꯄꯥꯎꯇꯥꯛꯁꯤꯡ ꯑꯁꯤ CaloLens ꯅ ꯁꯦꯝꯕꯅꯤ꯫ ꯍꯧꯖꯤꯛ ꯐꯥꯎꯕꯗ ꯇ꯭ꯔꯦꯅꯔ ꯀꯅꯥꯒꯨꯝꯕ ꯑꯃꯠꯇꯅ ꯌꯦꯡꯁꯤꯟꯗ꯭ꯔꯤ꯫';

  @override
  String get tipsInEnglish =>
      'ꯄꯥꯎꯇꯥꯛꯁꯤꯡ ꯑꯁꯤ ꯍꯧꯖꯤꯛ ꯐꯥꯎꯕꯗ ꯏꯪꯂꯤꯁ ꯑꯃꯁꯨꯡ ꯍꯤꯟꯗꯤ ꯈꯛꯇꯗ ꯂꯩ꯫';

  @override
  String get logScan => 'ꯁ꯭ꯀꯦꯟ';

  @override
  String get scanTitle => 'ꯄꯦꯀꯦꯠ ꯁ꯭ꯀꯦꯟ ꯇꯧꯕꯤꯌꯨ';

  @override
  String get scanPoint => 'ꯕꯥꯔꯀꯣꯗ ꯅꯠꯇ꯭ꯔꯒ ꯅ꯭ꯌꯨꯇ꯭ꯔꯤꯁꯟ ꯇꯦꯕꯜ';

  @override
  String get scanPointTable => 'ꯀꯦꯃꯦꯔꯥ ꯅ꯭ꯌꯨꯇ꯭ꯔꯤꯁꯟ ꯇꯦꯕꯜꯗ ꯃꯥꯏꯑꯣꯟꯁꯤꯟꯕꯤꯌꯨ';

  @override
  String get scanReading => 'ꯇꯦꯕꯜ ꯄꯥꯔꯤ, ꯐꯣꯟ ꯂꯦꯡꯍꯟꯕꯤꯒꯅꯨ';

  @override
  String get scanReadingPhoto => 'ꯐꯣꯇꯣ ꯄꯥꯔꯤ';

  @override
  String get scanReadTable => 'ꯃꯗꯨꯒꯤ ꯃꯍꯨꯠꯇ ꯇꯦꯕꯜ ꯄꯥꯕꯤꯌꯨ';

  @override
  String get scanNowTable => 'ꯍꯧꯖꯤꯛ ꯅ꯭ꯌꯨꯇ꯭ꯔꯤꯁꯟ ꯇꯦꯕꯜ';

  @override
  String get scanNotFound =>
      'Open Food Facts ꯇ ꯕꯥꯔꯀꯣꯗ ꯑꯁꯤ ꯍꯧꯖꯤꯛ ꯐꯥꯎꯕ ꯂꯩꯇ꯭ꯔꯤ꯫ ꯀꯦꯃꯦꯔꯥ ꯅ꯭ꯌꯨꯇ꯭ꯔꯤꯁꯟ ꯇꯦꯕꯜꯗ ꯃꯥꯏꯑꯣꯟꯁꯤꯟꯕꯤꯌꯨ, ꯑꯗꯨꯗꯤ ꯆꯤꯟꯖꯥꯛ ꯑꯁꯤ ꯑꯗꯣꯝꯅ ꯑꯃꯨꯛ ꯍꯟꯅ ꯁꯤꯖꯤꯟꯅꯕ ꯌꯥꯒꯅꯤ꯫';

  @override
  String get scanNoValues =>
      'Open Food Facts ꯇ ꯄ꯭ꯔꯣꯗꯛꯠ ꯑꯁꯤ ꯂꯩ, ꯑꯗꯨꯕꯨ ꯃꯁꯤꯒꯤ ꯅ꯭ꯌꯨꯇ꯭ꯔꯤꯁꯟꯒꯤ ꯃꯁꯤꯡꯁꯤꯡ ꯌꯥꯎꯗꯦ ꯅꯠꯇ꯭ꯔꯒ ꯆꯨꯝꯗꯦ꯫ ꯀꯦꯃꯦꯔꯥ ꯄꯦꯀꯦꯠꯀꯤ ꯅ꯭ꯌꯨꯇ꯭ꯔꯤꯁꯟ ꯇꯦꯕꯜꯗ ꯃꯥꯏꯑꯣꯟꯁꯤꯟꯕꯤꯌꯨ꯫';

  @override
  String get scanTableOffline =>
      'ꯅꯠꯇ꯭ꯔꯒ ꯀꯦꯃꯦꯔꯥ ꯅ꯭ꯌꯨꯇ꯭ꯔꯤꯁꯟ ꯇꯦꯕꯜꯗ ꯃꯥꯏꯑꯣꯟꯁꯤꯟꯕꯤꯌꯨ꯫ ꯃꯁꯤ ꯏꯟꯇꯔꯅꯦꯠ ꯌꯥꯎꯗꯅꯁꯨ ꯁꯤꯖꯤꯟꯅꯕ ꯌꯥꯢ꯫';

  @override
  String get scanType => 'ꯃꯁꯤꯡꯁꯤꯡ ꯇꯥꯏꯞ ꯇꯧꯕꯤꯌꯨ';

  @override
  String get scanUnclear => 'ꯇꯦꯕꯜ ꯄꯥꯕ ꯂꯨꯢ';

  @override
  String get scanUnclearTip => 'ꯐꯣꯟ ꯅꯛꯅ ꯑꯃꯁꯨꯡ ꯆꯨꯝꯅ ꯄꯥꯢꯕꯤꯌꯨ, ꯃꯉꯥꯜ ꯂꯥꯡꯕꯗꯒꯤ ꯂꯥꯞꯅ꯫';

  @override
  String scanMissing(String names) {
    return 'ꯐꯪꯗꯦ: $names꯫';
  }

  @override
  String get scanNoTable => 'ꯅ꯭ꯌꯨꯇ꯭ꯔꯤꯁꯟ ꯇꯦꯕꯜ ꯐꯪꯗꯦ';

  @override
  String get scanNoTableTip =>
      'ꯐꯣꯇꯣꯗ ꯇꯦꯕꯜ ꯄꯨꯝꯕ ꯌꯥꯎꯒꯗꯕꯅꯤ, ꯏꯪꯂꯤꯁꯇ ꯑꯃꯁꯨꯡ ꯃꯌꯦꯛ ꯁꯦꯡꯅ꯫';

  @override
  String scanReadWith(String provider) {
    return '$provider ꯅ ꯄꯥꯍꯟꯕꯤꯌꯨ';
  }

  @override
  String scanAsking(String provider) {
    return '$provider ꯅ ꯇꯦꯕꯜ ꯄꯥꯔꯤ';
  }

  @override
  String get scanTableRead => 'ꯇꯦꯕꯜ ꯄꯥꯈ꯭ꯔꯦ';

  @override
  String get scanNumber => 'ꯅꯠꯇ꯭ꯔꯒ ꯕꯥꯔꯀꯣꯗ ꯇꯥꯏꯞ ꯇꯧꯕꯤꯌꯨ';

  @override
  String get scanAgain => 'ꯑꯃꯨꯛ ꯍꯟꯅ ꯁ꯭ꯀꯦꯟ ꯇꯧꯕꯤꯌꯨ';

  @override
  String get scanTableOpen => 'ꯃꯁꯤꯡꯁꯤꯡ ꯌꯦꯡꯁꯤꯟꯅꯕ ꯅꯝꯕꯤꯌꯨ꯫';

  @override
  String get scanPrivacy =>
      'ꯇꯦꯕꯜꯁꯤꯡ ꯐꯣꯟ ꯑꯁꯤꯗ ꯄꯥꯢ꯫ ꯕꯥꯔꯀꯣꯗꯀꯤ ꯃꯁꯤꯡ ꯈꯛꯇ Open Food Facts ꯇ ꯊꯥꯢ꯫ ꯃꯁꯤꯒꯤ ꯗꯦꯇꯥ ꯑꯁꯤ ꯚꯣꯂꯟꯇꯤꯌꯔꯁꯤꯡꯅ ꯄꯤꯕꯅꯤ, ꯃꯔꯝ ꯑꯗꯨꯅ ꯂꯦꯕꯦꯜꯒ ꯆꯥꯡꯗꯝꯅꯗꯨꯅ ꯌꯦꯡꯁꯤꯟꯕꯤꯌꯨ꯫';

  @override
  String get scanRowNote => 'ꯅ꯭ꯌꯨꯇ꯭ꯔꯤꯁꯟ ꯇꯦꯕꯜꯗꯒꯤ ꯐꯣꯔꯝ ꯑꯁꯤ ꯃꯦꯟꯁꯤꯜꯂꯤ';

  @override
  String get labelPhoto => 'ꯅ꯭ꯌꯨꯇ꯭ꯔꯤꯁꯟ ꯇꯦꯕꯜ';

  @override
  String get labelPhotoOpen => 'ꯅ꯭ꯌꯨꯇ꯭ꯔꯤꯁꯟ ꯇꯦꯕꯜꯒꯤ ꯐꯣꯇꯣ, ꯍꯥꯡꯗꯣꯛꯄꯤꯌꯨ';

  @override
  String get labelCompare => 'ꯃꯁꯤꯡꯁꯤꯡ ꯐꯣꯇꯣꯒ ꯆꯥꯡꯗꯝꯅꯕꯤꯌꯨ꯫';

  @override
  String labelDoubts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ꯐꯣꯇꯣꯒ ꯆꯥꯡꯗꯝꯅꯕꯤꯌꯨ꯫ ꯃꯁꯤꯡ $count ꯌꯦꯡꯁꯤꯟꯒꯗꯕꯅꯤ꯫',
      one: 'ꯐꯣꯇꯣꯒ ꯆꯥꯡꯗꯝꯅꯕꯤꯌꯨ꯫ ꯃꯁꯤꯡ 1 ꯌꯦꯡꯁꯤꯟꯒꯗꯕꯅꯤ꯫',
    );
    return '$_temp0';
  }

  @override
  String get labelCheck => 'ꯌꯦꯡꯁꯤꯟꯕꯤꯌꯨ';

  @override
  String get labelNotRead => 'ꯄꯥꯕ ꯉꯝꯈꯤꯗꯦ꯫ ꯇꯥꯏꯞ ꯇꯧꯕꯤꯌꯨ꯫';

  @override
  String get hundredMl => '100 ml';

  @override
  String get frontPhoto => 'ꯄꯦꯀꯦꯠꯀꯤ ꯃꯃꯥꯡ ꯃꯥꯏꯀꯩꯒꯤ ꯐꯣꯇꯣ';

  @override
  String get frontNoName =>
      'ꯃꯃꯤꯡ ꯄꯥꯕ ꯉꯝꯈꯤꯗꯦ꯫ ꯐꯣꯇꯣ ꯑꯁꯤ ꯍꯧꯖꯤꯛ ꯆꯤꯟꯖꯥꯛ ꯑꯁꯤꯒꯤ ꯐꯣꯇꯣ ꯑꯣꯢꯔꯦ꯫';

  @override
  String get units => 'ꯌꯨꯅꯤꯠ';

  @override
  String get unitsMetric => 'ꯃꯦꯠꯔꯤꯛ';

  @override
  String get unitsUs => 'ꯑꯃꯦꯔꯤꯀꯥꯒꯤ';

  @override
  String get lockBackup => 'ꯄꯥꯁꯋꯥꯔꯗꯅ ꯂꯣꯛ ꯇꯧꯕꯤꯌꯨ';

  @override
  String get lockBackupOn => 'ꯄꯥꯁꯋꯥꯔꯗ ꯈꯪꯕ ꯃꯤꯑꯣꯏ ꯈꯛꯇꯅ ꯐꯥꯏꯜ ꯑꯁꯤ ꯍꯥꯡꯗꯣꯛꯄ ꯉꯝꯒꯅꯤ꯫';

  @override
  String get lockBackupOff => 'ꯐꯥꯏꯜ ꯑꯁꯤ ꯂꯩꯖꯕ ꯃꯤꯑꯣꯏ ꯈꯨꯗꯤꯡꯃꯛꯅ ꯃꯁꯤ ꯄꯥꯕ ꯉꯝꯒꯅꯤ꯫';

  @override
  String get backupPhotos => 'ꯆꯥꯛꯀꯤ ꯐꯣꯇꯣ ꯍꯥꯞꯆꯤꯜꯂꯨ';

  @override
  String backupPhotosNote(int count, String size) {
    return 'ꯐꯣꯇꯣ $count, ꯆꯥꯎꯔꯥꯛꯅ $size';
  }

  @override
  String get backupNoPhotos => 'ꯍꯧꯖꯤꯛ ꯐꯥꯎꯕ ꯆꯥꯛꯀꯤ ꯐꯣꯇꯣ ꯊꯝꯗ꯭ꯔꯤ';

  @override
  String get backupSaving => 'ꯁꯦꯕ ꯇꯧꯔꯤ';

  @override
  String backupSavedOpen(String file) {
    return '$file\nꯃꯁꯤ ꯁꯦꯐ ꯑꯣꯢꯕ ꯃꯐꯝꯗ ꯊꯝꯕꯤꯌꯨ꯫ ꯃꯁꯤ ꯂꯩꯖꯕ ꯃꯤꯑꯣꯏ ꯈꯨꯗꯤꯡꯃꯛꯅ ꯄꯥꯕ ꯉꯝꯒꯅꯤ꯫';
  }

  @override
  String photosRestored(int count) {
    return 'ꯐꯣꯇꯣ $count ꯃꯁꯥꯒꯤ ꯆꯥꯛꯀ ꯂꯣꯌꯅꯅ ꯍꯟꯅ ꯂꯥꯛꯂꯦ꯫';
  }

  @override
  String get startSkip => 'ꯊꯥꯗꯣꯛꯄꯤꯌꯨ';

  @override
  String get startNext => 'ꯃꯊꯪ';

  @override
  String get startNotNow => 'ꯍꯧꯖꯤꯛ ꯅꯠꯇꯦ';

  @override
  String get startLater => 'ꯀꯣꯟꯅ';

  @override
  String startPageOf(int n, int all) {
    return 'ꯂꯃꯥꯏ $all ꯒꯤ $n';
  }

  @override
  String get startSkipped =>
      'ꯑꯗꯣꯝꯒꯤ ꯄꯥꯎꯈꯨꯝꯁꯤꯡ ꯊꯝꯂꯦ꯫ ꯁꯦꯇꯤꯡꯁꯇꯒꯤ ꯃꯇꯝ ꯑꯃꯍꯦꯛꯇꯗ ꯃꯈꯥ ꯆꯠꯊꯕ ꯌꯥꯢ꯫';

  @override
  String get typeNumber => 'ꯏꯅꯕ ꯅꯝꯕꯤꯌꯨ';

  @override
  String get startHello => 'ꯈꯨꯔꯨꯝꯖꯔꯤ꯫';

  @override
  String get startHelloNote =>
      'ꯑꯩꯈꯣꯌ ꯕꯤꯟꯗꯨ ꯑꯍꯨꯝꯅꯤ, ꯑꯩꯈꯣꯌꯒꯤ ꯋꯥꯍꯪ ꯈꯔ ꯂꯩ꯫ ꯄꯥꯎꯈꯨꯝ ꯈꯨꯗꯤꯡꯃꯛ ꯀꯣꯟꯅ ꯍꯣꯡꯕ ꯌꯥꯢ꯫';

  @override
  String get startHaveBackup => 'ꯑꯩꯒꯤ ꯕꯦꯀꯑꯞ ꯂꯩ';

  @override
  String get startPlate => 'ꯑꯗꯣꯝꯒꯤ ꯊꯥꯂꯤꯗ ꯀꯔꯤ ꯂꯩ?';

  @override
  String get startPlateNote => 'ꯆꯤꯟꯖꯥꯛ ꯈꯔ ꯅꯝꯕꯤꯌꯨ꯫ ꯆꯥꯁꯨ ꯌꯥꯎꯏ꯫ ꯉꯥꯛꯄꯤꯌꯨ꯫';

  @override
  String startPlateAdd(String food, String kcal) {
    return 'ꯊꯥꯂꯤꯗ ꯊꯝꯕꯤꯌꯨ: $food, $kcal kcal';
  }

  @override
  String get startPlateOff => 'ꯑꯔꯣꯏꯕ ꯑꯗꯨ ꯂꯧꯊꯣꯛꯄꯤꯌꯨ';

  @override
  String get startAte => 'ꯑꯩꯅ ꯇꯁꯦꯡꯅ ꯃꯁꯤ ꯆꯥꯔꯦ';

  @override
  String get startPlaying => 'ꯁꯥꯟꯅꯕ ꯈꯛꯇꯅꯤ';

  @override
  String get startAteSaved => 'ꯃꯁꯤ ꯑꯗꯣꯝꯒꯤ ꯗꯥꯏꯔꯤꯗ ꯂꯩ꯫';

  @override
  String get startKitchen => 'ꯀꯔꯝꯕ ꯆꯤꯟꯖꯥꯛꯅ ꯌꯨꯝꯒꯤꯒꯨꯝꯅ ꯐꯥꯎꯏ?';

  @override
  String get startKitchenNote =>
      'ꯃꯁꯤꯅ ꯑꯗꯣꯝꯒꯤ ꯆꯥꯛꯂꯨꯛ ꯃꯁꯛ ꯈꯪꯕꯗ ꯃꯇꯦꯡ ꯄꯥꯡꯏ꯫ ꯑꯇꯣꯞꯄ ꯄꯨꯝꯅꯃꯛꯁꯨ ꯆꯥꯕꯤꯌꯨ꯫';

  @override
  String get startBothKitchens => 'ꯑꯅꯤꯃꯛ';

  @override
  String get startAge => 'ꯑꯗꯣꯝꯒꯤ ꯆꯍꯤ ꯀꯌꯥꯅꯣ?';

  @override
  String get startAgeNote => 'ꯀꯦꯛ ꯑꯁꯤ ꯂꯩꯇꯦꯡꯅꯕ ꯈꯛꯇꯅꯤ꯫';

  @override
  String get startYoung =>
      'ꯀꯦꯂꯣꯔꯤ ꯀꯦꯂꯀꯨꯂꯦꯇꯔ ꯑꯁꯤ ꯆꯍꯤ ꯁꯨꯔꯕ ꯃꯤꯑꯣꯢꯁꯤꯡ ꯈꯛꯇꯒꯤꯅꯤ, ꯃꯔꯝ ꯑꯁꯤꯅ ꯋꯥꯍꯪ ꯑꯗꯨꯁꯤꯡ ꯑꯩꯈꯣꯌꯅ ꯊꯥꯗꯣꯛꯂꯤ꯫ ꯑꯇꯣꯞꯄ ꯄꯨꯝꯅꯃꯛ ꯑꯗꯣꯝꯒꯤꯁꯨꯅꯤ꯫';

  @override
  String get startHeight => 'ꯑꯗꯣꯝꯒꯤ ꯑꯋꯥꯡꯕ ꯀꯌꯥꯅꯣ?';

  @override
  String get startHeightNote => 'ꯃꯤꯀꯨꯞ ꯈꯨꯗꯤꯡꯗ ꯍꯦꯟꯅ ꯋꯥꯡꯏ꯫';

  @override
  String get startWeight => 'ꯑꯗꯣꯝꯒꯤ ꯑꯔꯨꯝꯕ ꯀꯌꯥꯅꯣ?';

  @override
  String get startWeightNote => 'ꯍꯧꯅꯕ ꯃꯁꯤꯡ ꯑꯃ, ꯑꯗꯨ ꯈꯛꯇꯅꯤ꯫';

  @override
  String get startFat => 'ꯍꯛꯆꯥꯡꯒꯤ ꯐꯦꯠꯇꯤ?';

  @override
  String get startFatNote =>
      'ꯆꯥꯎꯔꯥꯛꯅ ꯈꯪꯕ ꯃꯁꯤꯡ ꯌꯥꯔꯦ꯫ ꯃꯁꯤꯅ ꯑꯆꯨꯝꯕ ꯄ꯭ꯔꯣꯇꯤꯟ ꯈꯪꯕꯗ ꯃꯇꯦꯡ ꯄꯥꯡꯏ꯫';

  @override
  String get startFatEstimate => 'ꯆꯥꯎꯔꯥꯛꯅ ꯈꯪꯍꯟꯕꯤꯌꯨ';

  @override
  String get startFatChoose => 'ꯈꯟꯕꯤꯌꯨ ꯅꯠꯇ꯭ꯔꯒ ꯑꯣꯟꯕꯤꯌꯨ';

  @override
  String get startMove => 'ꯑꯗꯣꯝꯅ ꯀꯌꯥꯝ ꯌꯥꯝꯅ ꯆꯠꯊꯣꯛ-ꯆꯠꯁꯤꯟ ꯇꯧꯕꯒꯦ?';

  @override
  String get startTraining => 'ꯑꯗꯣꯝꯅ ꯋꯦꯏꯠ ꯇ꯭ꯔꯦꯅꯤꯡ ꯇꯧꯕꯔ?';

  @override
  String get startTrainingNote => 'ꯑꯦꯟꯁꯥꯡꯒꯤ ꯈꯥꯎꯁꯤꯡ ꯌꯥꯎꯗꯦ꯫ ꯍꯧꯖꯤꯛ ꯐꯥꯎꯕ꯫';

  @override
  String startTrainingDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'ꯆꯌꯣꯜ ꯑꯃꯗ ꯅꯨꯃꯤꯠ $days',
      zero: 'ꯍꯧꯖꯤꯛ ꯇꯧꯗꯦ',
    );
    return '$_temp0';
  }

  @override
  String get startPlan => 'ꯋꯔꯀꯑꯥꯎꯠ ꯄ꯭ꯂꯥꯟ ꯄꯥꯝꯕꯤꯕꯔ?';

  @override
  String get startPlanNote => 'ꯀꯔꯝꯕ ꯅꯨꯃꯤꯠꯇ ꯀꯔꯤ ꯇꯧꯒꯗꯒꯦ ꯍꯥꯏꯕ ꯃꯁꯤꯅ ꯇꯥꯛꯄꯤ꯫';

  @override
  String get startPlanFits => 'ꯑꯗꯣꯝꯒꯤ ꯅꯨꯃꯤꯠꯁꯤꯡꯒ ꯆꯨꯅꯩ';

  @override
  String get startPlanTake => 'ꯄ꯭ꯂꯥꯟ ꯑꯁꯤ ꯁꯤꯖꯤꯟꯅꯕꯤꯌꯨ';

  @override
  String get startNoPlan => 'ꯄ꯭ꯂꯥꯟ ꯄꯥꯝꯗꯦ';

  @override
  String get startAim => 'ꯑꯗꯣꯝꯅ ꯀꯔꯤ ꯄꯥꯝꯕꯤ?';

  @override
  String get startOwnNumber => 'ꯑꯩꯒꯤ ꯏꯁꯥꯒꯤ ꯃꯁꯤꯡ ꯂꯩ';

  @override
  String get startCalculate => 'ꯑꯩꯒꯤꯗꯃꯛ ꯍꯤꯁꯥꯕ ꯇꯧꯕꯤꯌꯨ';

  @override
  String get startOwnNote => 'ꯅꯨꯃꯤꯠ ꯑꯃꯗ ꯑꯗꯣꯝꯅ ꯆꯥꯕ ꯄꯥꯝꯕ ꯀꯦꯂꯣꯔꯤ꯫';

  @override
  String get startGoal => 'ꯃꯁꯤꯡ ꯑꯃꯗ ꯑꯗꯣꯝꯒꯤ ꯅꯨꯃꯤꯠ';

  @override
  String get startApp => 'ꯑꯗꯣꯝꯒꯤ ꯑꯣꯏꯅ ꯁꯦꯝꯕꯤꯌꯨ';

  @override
  String get startAppNote => 'ꯁ꯭ꯋꯤꯆ ꯑꯍꯨꯝ, ꯈꯨꯗꯤꯡꯃꯛꯇ ꯕꯤꯟꯗꯨ ꯑꯃ꯫';

  @override
  String get startLock => 'ꯕꯦꯀꯑꯞ ꯐꯥꯏꯜꯁꯤꯡ ꯂꯣꯛ ꯇꯧꯕꯤꯌꯨ';

  @override
  String get startAi => 'ꯉꯥꯡꯕꯤꯌꯨ ꯅꯠꯇ꯭ꯔꯒ ꯐꯣꯇꯣ ꯂꯧꯕꯤꯌꯨ';

  @override
  String get startAiNote =>
      'ꯋꯥꯍꯩ ꯄꯔꯦꯡ ꯑꯃ ꯅꯠꯇ꯭ꯔꯒ ꯐꯣꯇꯣ ꯑꯃꯗꯒꯤ ꯆꯥꯛꯂꯨꯛ ꯏꯕ ꯌꯥꯢ꯫ ꯃꯁꯤꯒꯤꯗꯃꯛ AI ꯁꯦꯕꯥ ꯑꯃꯒꯤ API ꯀꯤ ꯃꯊꯧ ꯇꯥꯢ꯫ ꯑꯗꯣꯝꯅ ꯊꯥꯕ ꯑꯗꯨ ꯈꯛꯇ ꯃꯗꯨꯅ ꯐꯪꯏ꯫';

  @override
  String get startAiConnect => 'ꯁꯝꯅꯍꯟꯕꯤꯌꯨ';

  @override
  String startAiConnected(String name) {
    return '$name ꯁꯝꯅꯔꯦ꯫';
  }

  @override
  String get startReady => 'ꯄꯨꯝꯅꯃꯛ ꯁꯦꯝ ꯁꯥꯔꯦ꯫';

  @override
  String get startReadyNote => 'ꯕꯤꯟꯗꯨꯁꯤꯡꯅ ꯍꯧꯖꯤꯛ ꯈꯔ ꯇꯨꯝꯂꯒꯅꯤ꯫ ꯑꯗꯣꯝꯅ ꯍꯧꯕ ꯌꯥꯔꯦ꯫';

  @override
  String get startNoGoal => 'ꯍꯧꯖꯤꯛ ꯐꯥꯎꯕ ꯄꯥꯟꯗꯝ ꯂꯩꯇ꯭ꯔꯤ꯫ ꯃꯁꯤ ꯁꯦꯇꯤꯡꯁꯇ ꯐꯪꯒꯅꯤ꯫';

  @override
  String get startAgain => 'ꯑꯍꯧꯕ ꯑꯗꯨ ꯑꯃꯨꯛ ꯍꯟꯅ ꯌꯦꯡꯕꯤꯌꯨ';

  @override
  String get startAgainNote => 'ꯑꯗꯣꯝꯒꯤ ꯄꯥꯎꯈꯨꯝꯁꯤꯡ ꯑꯃꯁꯨꯡ ꯆꯥꯛꯂꯨꯛꯁꯤꯡ ꯃꯗꯨꯃꯛ ꯂꯩꯒꯅꯤ꯫';

  @override
  String get logHoldTip =>
      'ꯇꯤꯞ: “ꯏꯁꯤꯟꯕꯤꯌꯨ” ꯅꯝꯗꯨꯅ ꯊꯝꯂꯒ ꯃꯊꯛꯇ ꯆꯤꯡꯈꯠꯂꯕꯗꯤ ꯍꯦꯟꯅ ꯊꯨꯅ ꯈꯟꯕ ꯌꯥꯢ꯫';

  @override
  String get notifications => 'ꯅꯣꯇꯤꯐꯤꯀꯦꯁꯟ';

  @override
  String get notificationsOff => 'ꯄꯨꯝꯅꯃꯛ ꯑꯣꯐꯅꯤ';

  @override
  String get notificationsNote => 'ꯆꯥꯛ, ꯋꯔꯀꯑꯥꯎꯠ, ꯑꯔꯨꯝꯕ ꯑꯃꯁꯨꯡ ꯕꯦꯀꯑꯞ';

  @override
  String get notificationsIntro =>
      'ꯔꯤꯃꯥꯏꯟꯗꯔꯁꯤꯡ ꯐꯣꯟ ꯑꯁꯤꯃꯛꯇ ꯁꯦꯝꯃꯤ꯫ ꯃꯈꯣꯢꯅ ꯑꯗꯣꯝꯅ ꯆꯥꯈꯤꯕ ꯅꯠꯇ꯭ꯔꯒ ꯑꯗꯣꯝꯒꯤ ꯑꯔꯨꯝꯕ ꯀꯩꯗꯧꯉꯩꯗꯁꯨ ꯎꯠꯇꯦ꯫';

  @override
  String get remindMeals => 'ꯍꯧꯖꯤꯛ ꯐꯥꯎꯕ ꯏꯁꯤꯟꯗ꯭ꯔꯤꯕ ꯆꯥꯛ';

  @override
  String get remindMealsNote => 'ꯆꯥꯛ ꯑꯗꯨ ꯑꯍꯥꯡꯕ ꯑꯣꯢꯔꯤꯉꯩ ꯈꯛꯇꯗ';

  @override
  String remindAt(String time) {
    return '$time ꯗ';
  }

  @override
  String remindUsual(String time) {
    return '$time ꯗ, ꯑꯗꯣꯝꯒꯤ ꯅꯣꯔꯃꯦꯜ ꯃꯇꯝꯒꯤ ꯃꯇꯨꯡꯗ';
  }

  @override
  String get remindNever => 'ꯆꯥꯛ ꯑꯁꯤ ꯑꯗꯣꯝꯅ ꯏꯁꯤꯟꯗꯦ';

  @override
  String get remindFollow => 'ꯑꯩꯒꯤ ꯅꯣꯔꯃꯦꯜ ꯃꯇꯝ ꯁꯤꯖꯤꯟꯅꯕꯤꯌꯨ';

  @override
  String get remindWorkout => 'ꯋꯔꯀꯑꯥꯎꯠꯀꯤ ꯅꯨꯃꯤꯠ';

  @override
  String get remindWorkoutNote => 'ꯑꯗꯣꯝꯒꯤ ꯄ꯭ꯂꯥꯟꯒꯤ ꯅꯨꯃꯤꯠꯁꯤꯡꯗ';

  @override
  String get remindNoPlan => 'ꯑꯗꯣꯝꯅ ꯄ꯭ꯂꯥꯟ ꯑꯃ ꯁꯤꯖꯤꯟꯅꯔꯕꯗ ꯍꯧꯒꯅꯤ';

  @override
  String get remindRest => 'ꯄꯣꯠꯊꯥꯕ ꯂꯣꯢꯔꯕꯗ';

  @override
  String get remindRestNote => 'ꯁꯦꯠ ꯑꯅꯤꯒꯤ ꯃꯔꯛꯇ ꯁꯤꯒꯅꯦꯜ ꯑꯃ, ꯁ꯭ꯀ꯭ꯔꯤꯟ ꯃꯨꯠꯂꯕꯁꯨ';

  @override
  String get remindRestOpen =>
      'ꯑꯦꯞ ꯑꯁꯤ ꯍꯥꯡꯗꯣꯛꯂꯤꯉꯩ ꯈꯛꯇꯗ꯫ ꯁ꯭ꯀ꯭ꯔꯤꯟ ꯃꯨꯠꯂꯕꯁꯨ ꯁꯤꯒꯅꯦꯜ ꯐꯪꯅꯕ, ꯆꯞ ꯆꯥꯕ ꯃꯇꯝꯗ ꯈꯪꯍꯟꯅꯕ ꯐꯣꯟꯅ ꯑꯌꯥꯕ ꯄꯤꯕ ꯃꯊꯧ ꯇꯥꯢ꯫';

  @override
  String get remindAllow => 'ꯑꯌꯥꯕ ꯄꯤꯕꯤꯌꯨ';

  @override
  String get remindWeight => 'ꯆꯌꯣꯜ ꯑꯃꯗ ꯑꯃꯨꯛ ꯑꯔꯨꯝꯕ';

  @override
  String get remindWeightNote => 'ꯅꯨꯃꯤꯠ 7 ꯑꯔꯨꯝꯕ ꯑꯣꯟꯗ꯭ꯔꯕ ꯈꯛꯇꯗ';

  @override
  String get remindCheckIn => 'ꯆꯌꯣꯜ ꯑꯅꯤꯗ ꯑꯃꯨꯛ ꯄꯥꯟꯗꯝ ꯌꯦꯡꯁꯤꯟꯕ';

  @override
  String get remindCheckInNote => 'ꯆꯥꯛ ꯑꯃꯁꯨꯡ ꯑꯔꯨꯝꯕ ꯃꯔꯥꯡ ꯀꯥꯅ ꯏꯁꯤꯟꯂꯕ ꯈꯛꯇꯗ';

  @override
  String get remindBackup => 'ꯊꯥ ꯑꯃꯗ ꯑꯃꯨꯛ ꯕꯦꯀꯑꯞ';

  @override
  String get remindBackupNote => 'ꯑꯔꯣꯢꯕ ꯕꯦꯀꯑꯞꯀꯤ ꯃꯇꯨꯡꯗ ꯑꯅꯧꯕ ꯆꯥꯛ ꯌꯥꯎꯔꯕ ꯈꯛꯇꯗ';

  @override
  String get remindBlocked =>
      'ꯑꯗꯣꯝꯒꯤ ꯐꯣꯟꯅ CaloLens ꯀꯤ ꯅꯣꯇꯤꯐꯤꯀꯦꯁꯟ ꯎꯠꯇꯦ꯫ ꯐꯣꯟꯒꯤ ꯁꯦꯇꯤꯡꯁꯇ ꯑꯌꯥꯕ ꯄꯤꯕꯤꯌꯨ꯫';

  @override
  String get remindTest => 'ꯑꯃ ꯊꯥꯗꯨꯅ ꯌꯦꯡꯕꯤꯌꯨ';

  @override
  String get remindTestTitle => 'ꯃꯁꯤ ꯇꯦꯁꯠ ꯑꯃꯅꯤ';

  @override
  String get remindTestBody => 'ꯑꯗꯣꯝꯒꯤ ꯔꯤꯃꯥꯏꯟꯗꯔꯁꯤꯡ ꯑꯁꯨꯝꯅ ꯎꯕ ꯐꯪꯒꯅꯤ꯫';

  @override
  String get remindMissing => 'ꯔꯤꯃꯥꯏꯟꯗꯔ ꯂꯥꯛꯈꯤꯗ꯭ꯔꯕ꯭ꯔꯥ?';

  @override
  String get remindMissingBody =>
      'ꯐꯣꯟ ꯈꯔꯅ ꯕꯦꯇꯔꯤ ꯀꯟꯅꯕ ꯔꯤꯃꯥꯏꯟꯗꯔ ꯊꯤꯡꯉꯤ꯫ ꯐꯣꯟꯒꯤ ꯁꯦꯇꯤꯡꯁ ꯍꯥꯡꯗꯣꯛꯄꯤꯌꯨ, CaloLens ꯈꯟꯕꯤꯌꯨ, ꯑꯗꯨꯒ ꯃꯁꯥꯅ ꯍꯧꯅꯕ ꯑꯃꯁꯨꯡ ꯕꯦꯇꯔꯤꯒꯤ ꯂꯤꯃꯤꯠ ꯌꯥꯎꯗꯅ ꯆꯠꯅꯕ ꯑꯌꯥꯕ ꯄꯤꯕꯤꯌꯨ꯫ ꯔꯤꯃꯥꯏꯟꯗꯔ ꯑꯁꯤ ꯄꯨꯡ ꯑꯃ ꯐꯥꯎꯕ ꯊꯦꯡꯅ ꯂꯥꯛꯄꯁꯨ ꯌꯥꯢ꯫';

  @override
  String get noticeMealBody =>
      'ꯑꯗꯣꯝꯅ ꯀꯔꯤ ꯆꯥꯈꯤꯕꯒꯦ? ꯍꯥꯢꯕꯤꯌꯨ, ꯅꯠꯇ꯭ꯔꯒ ꯐꯣꯇꯣ ꯑꯃ ꯂꯧꯕꯤꯌꯨ꯫';

  @override
  String get noticeWorkout => 'ꯉꯁꯤ ꯋꯔꯀꯑꯥꯎꯠꯀꯤ ꯅꯨꯃꯤꯠꯅꯤ';

  @override
  String noticeWorkoutBody(String name) {
    return 'ꯃꯊꯪꯒꯤ: $name';
  }

  @override
  String get noticeRest => 'ꯄꯣꯠꯊꯥꯕ ꯂꯣꯢꯔꯦ';

  @override
  String get noticeRestBody => 'ꯃꯊꯪꯒꯤ ꯁꯦꯠꯀꯤ ꯃꯇꯝ ꯌꯧꯔꯦ';

  @override
  String get noticeWeight => 'ꯑꯔꯨꯝꯕ ꯑꯣꯟꯕꯒꯤ ꯃꯇꯝ ꯌꯧꯔꯦ';

  @override
  String get noticeWeightBody =>
      'ꯆꯌꯣꯜ ꯑꯃꯗ ꯑꯃꯨꯛꯅ ꯃꯔꯥꯡ ꯀꯥꯢ꯫ ꯆꯌꯣꯜ ꯈꯔꯒꯤ ꯑꯍꯣꯡꯕ ꯑꯗꯨꯅ ꯃꯔꯨ ꯑꯣꯢ꯫';

  @override
  String get noticeCheckIn => 'ꯆꯌꯣꯜ ꯑꯅꯤ ꯂꯣꯢꯔꯦ';

  @override
  String get noticeCheckInBody => 'ꯑꯗꯣꯝꯒꯤ ꯄꯥꯟꯗꯝ ꯀꯔꯝꯅ ꯆꯠꯂꯤꯕꯒꯦ ꯌꯦꯡꯕꯤꯌꯨ꯫';

  @override
  String get noticeBackup => 'ꯕꯦꯀꯑꯞ ꯑꯃ ꯁꯦꯚ ꯇꯧꯕꯤꯌꯨ';

  @override
  String get noticeBackupBody => 'ꯑꯗꯣꯝꯒꯤ ꯗꯥꯌꯔꯤ ꯐꯣꯟ ꯑꯁꯤ ꯈꯛꯇꯗ ꯂꯩ꯫';

  @override
  String get startRemind => 'ꯆꯥꯛ ꯏꯁꯤꯟꯅꯕ ꯅꯤꯡꯁꯤꯡꯍꯟꯕꯤꯌꯨ';

  @override
  String restLeft(String time) {
    return 'ꯄꯣꯠꯊꯥꯕ: $time';
  }

  @override
  String restOver(String time) {
    return 'ꯄꯣꯠꯊꯥꯕ ꯂꯣꯢꯔꯕ $time ꯁꯨꯔꯦ';
  }

  @override
  String restLength(String time) {
    return 'ꯄꯣꯠꯊꯥꯕ $time꯫ ꯍꯣꯡꯗꯣꯛꯅꯕ ꯅꯝꯕꯤꯌꯨ꯫';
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
  String get startNew => 'ꯀꯦꯂꯣꯔꯤ ꯍꯤꯁꯥꯕ ꯇꯧꯕ ꯑꯗꯣꯝꯒꯤꯗꯃꯛ ꯑꯅꯧꯕꯔꯥ?';

  @override
  String get startNewYes => 'ꯍꯣꯌ, ꯑꯩꯉꯣꯟꯗ ꯇꯥꯛꯄꯤꯌꯨ';

  @override
  String get startNewYesNote => 'ꯑꯇꯦꯟꯕ ꯄꯦꯖ 5';

  @override
  String get startNewNo => 'ꯑꯩꯅ ꯍꯥꯟꯅ ꯍꯤꯁꯥꯕ ꯇꯧꯔꯝꯃꯤ';

  @override
  String get startNewNoNote => 'ꯆꯥꯛ ꯀꯔꯝꯅ ꯏꯁꯤꯟꯒꯗꯒꯦ ꯈꯛꯇ';

  @override
  String get startEnergy => 'ꯀꯦꯂꯣꯔꯤ ꯍꯥꯢꯕꯁꯤ ꯀꯔꯤꯅꯣ?';

  @override
  String get startEnergyNote =>
      'ꯑꯦꯅꯔꯖꯤ ꯈꯔꯅꯤ꯫ ꯃꯁꯤ ꯆꯤꯟꯖꯥꯛꯇꯒꯤ ꯐꯪꯉꯤ, ꯑꯃꯁꯨꯡ ꯑꯗꯣꯝꯒꯤ ꯍꯛꯆꯥꯡꯅ ꯃꯁꯤ ꯁꯤꯖꯤꯟꯅꯩ, ꯇꯨꯝꯂꯤꯉꯩꯗꯁꯨ꯫ ꯑꯦꯞ ꯑꯁꯤꯅ ꯃꯁꯤ kcal ꯍꯥꯢꯅ ꯏꯏ꯫';

  @override
  String get startEnergySame =>
      'ꯊꯥꯎ ꯆꯥꯃꯆ ꯑꯃꯗ ꯌꯥꯎꯕ ꯑꯦꯅꯔꯖꯤ ꯑꯁꯤ ꯃꯈꯥꯗ ꯂꯩꯕ ꯑꯁꯤꯒꯤ ꯑꯃꯍꯦꯛꯇꯗ ꯌꯥꯎꯕꯒ ꯆꯥꯎꯔꯥꯛꯅ ꯃꯥꯟꯅꯩ:';

  @override
  String get startBalance => 'ꯍꯟꯊꯅ, ꯃꯥꯟꯅꯅ ꯅꯠꯇ꯭ꯔꯒ ꯍꯦꯟꯅ ꯆꯥꯕ?';

  @override
  String get startBalanceNote => 'ꯑꯗꯣꯝꯒꯤ ꯍꯛꯆꯥꯡꯅ ꯁꯤꯖꯤꯟꯅꯕ ꯆꯥꯡꯒ ꯆꯥꯡꯗꯝꯅꯕꯗ꯫';

  @override
  String get startLess => 'ꯍꯟꯊꯅ';

  @override
  String get startSame => 'ꯃꯥꯟꯅꯅ';

  @override
  String get startMore => 'ꯍꯦꯟꯅ';

  @override
  String get startLessNote => 'ꯆꯌꯣꯜ ꯈꯔꯒꯤ ꯃꯅꯨꯡꯗ ꯑꯗꯣꯝꯒꯤ ꯑꯔꯨꯝꯕ ꯇꯞꯅ ꯇꯞꯅ ꯍꯟꯊꯢ꯫';

  @override
  String get startSameNote => 'ꯑꯗꯣꯝꯒꯤ ꯑꯔꯨꯝꯕ ꯆꯥꯎꯔꯥꯛꯅ ꯃꯥꯟꯅꯅ ꯂꯩ꯫';

  @override
  String get startMoreNote => 'ꯆꯌꯣꯜ ꯈꯔꯒꯤ ꯃꯅꯨꯡꯗ ꯑꯗꯣꯝꯒꯤ ꯑꯔꯨꯝꯕ ꯇꯞꯅ ꯇꯞꯅ ꯍꯦꯟꯒꯠꯂꯤ꯫';

  @override
  String get startOneDay =>
      'ꯅꯨꯃꯤꯠ ꯑꯃꯅ ꯌꯥꯝꯅ ꯈꯔꯇꯪ ꯍꯣꯡꯍꯜꯂꯤ꯫ ꯊꯨꯝ ꯑꯃꯁꯨꯡ ꯏꯁꯤꯡꯅꯁꯨ ꯑꯔꯨꯝꯕ ꯍꯦꯟꯒꯠꯍꯜꯂꯤ ꯅꯠꯇ꯭ꯔꯒ ꯍꯟꯊꯍꯜꯂꯤ꯫';

  @override
  String get startThree => 'ꯑꯩꯈꯣꯌ ꯄ꯭ꯔꯣꯇꯤꯟ, ꯀꯥꯔꯕ ꯑꯃꯁꯨꯡ ꯐꯦꯠꯅꯤ꯫';

  @override
  String get startThreeNote =>
      'ꯆꯤꯟꯖꯥꯛꯇ ꯑꯩꯈꯣꯌ ꯌꯥꯟꯁꯤꯟꯅꯗꯨꯅ ꯂꯩ꯫ ꯑꯦꯞ ꯄꯨꯝꯕꯗ ꯑꯩꯈꯣꯌꯒꯤ ꯃꯆꯨ ꯎꯒꯅꯤ꯫';

  @override
  String get startProtein =>
      'ꯍꯛꯆꯥꯡ ꯁꯦꯝꯃꯤ ꯑꯃꯁꯨꯡ ꯁꯦꯝꯖꯤꯜꯂꯤ꯫ ꯗꯥꯜ, ꯗꯍꯤ, ꯌꯦꯔꯨꯝ, ꯄꯅꯤꯔ, ꯉꯥ꯫';

  @override
  String get startCarbs => 'ꯊꯨꯅ ꯑꯦꯅꯔꯖꯤ ꯄꯤꯢ꯫ ꯆꯥꯛ, ꯔꯣꯇꯤ, ꯎꯍꯩ, ꯆꯤꯅꯤ꯫';

  @override
  String get startFatIs => 'ꯃꯐꯝ ꯈꯔꯇꯪꯗ ꯑꯦꯅꯔꯖꯤ ꯌꯥꯝꯅ ꯌꯥꯎꯏ꯫ ꯊꯥꯎ, ꯘꯤ, ꯕꯥꯗꯥꯝ꯫';

  @override
  String get startDay => 'ꯅꯨꯃꯤꯠ ꯑꯃꯗ ꯃꯁꯤꯡ ꯑꯃ';

  @override
  String get startDayNote =>
      'ꯅꯨꯃꯤꯠ ꯑꯃꯗ ꯆꯥꯎꯔꯥꯛꯅ ꯀꯌꯥ ꯆꯥꯒꯗꯒꯦ ꯍꯥꯢꯕꯗꯨ ꯑꯗꯣꯝꯒꯤ ꯄꯥꯟꯗꯝꯅꯤ꯫ ꯃꯁꯤꯡ ꯑꯁꯤ ꯈꯨꯗꯝ ꯑꯃ ꯈꯛꯇꯅꯤ꯫';

  @override
  String startDayOf(Object kcal) {
    return '$kcal ꯒꯤ ꯃꯅꯨꯡꯗ';
  }

  @override
  String get startDayWeek =>
      'ꯈꯔ ꯍꯦꯟꯂꯕꯁꯨ ꯍꯟꯊꯔꯕꯁꯨ ꯌꯥꯢ꯫ ꯅꯨꯃꯤꯠ ꯑꯃ ꯅꯠꯇꯦ, ꯆꯌꯣꯜ ꯑꯄꯨꯟꯕꯅ ꯃꯔꯨꯑꯣꯢ꯫';

  @override
  String startLog(Object log) {
    return 'ꯆꯥꯔꯕ ꯃꯇꯨꯡꯗ “$log” ꯅꯝꯕꯤꯌꯨ';
  }

  @override
  String get startLogNote =>
      'ꯃꯁꯤ ꯑꯦꯞ ꯑꯁꯤꯒꯤ ꯃꯈꯥꯗ ꯂꯩꯕ ꯑꯁꯪꯕ ꯕꯇꯟ ꯑꯗꯨꯅꯤ꯫ ꯃꯐꯝ ꯑꯁꯤꯗ ꯍꯣꯠꯅꯕꯤꯌꯨ꯫ ꯀꯔꯤꯃꯠꯇ ꯁꯦꯚ ꯇꯧꯔꯣꯢ꯫';

  @override
  String get startLogEmpty => 'ꯍꯧꯖꯤꯛ ꯐꯥꯎꯕ ꯀꯔꯤꯃꯠꯇ ꯂꯩꯇ꯭ꯔꯤ';

  @override
  String get startWay => 'ꯃꯑꯣꯡ ꯑꯃ ꯈꯟꯕꯤꯌꯨ';

  @override
  String get startWayNote =>
      'ꯈꯣꯟꯖꯦꯜ ꯑꯃꯁꯨꯡ ꯐꯣꯇꯣꯒꯤꯗꯃꯛ AI ꯁꯦꯕꯥ ꯑꯃꯒꯤ API ꯀꯤ ꯃꯊꯧ ꯇꯥꯢ꯫ ꯃꯗꯨꯒꯤ ꯃꯔꯃꯗ ꯃꯇꯨꯡꯗ ꯇꯥꯛꯀꯅꯤ꯫';

  @override
  String get startCheck => 'ꯌꯦꯡꯁꯤꯟꯕꯤꯌꯨ';

  @override
  String get startCheckSaid => 'ꯑꯗꯣꯝꯅ ꯍꯥꯢꯈꯤ: “ꯗꯥꯜ ꯑꯃꯁꯨꯡ ꯔꯣꯇꯤ ꯑꯅꯤ꯫”';

  @override
  String get startCheckPhoto => 'ꯑꯗꯣꯝꯅ ꯑꯗꯣꯝꯒꯤ ꯊꯥꯂꯤꯒꯤ ꯐꯣꯇꯣ ꯂꯧꯈꯤ꯫';

  @override
  String get startCheckSearch => 'ꯑꯗꯣꯝꯅ “ꯗꯥꯜ” ꯇꯥꯏꯞ ꯇꯧꯈꯤ꯫';

  @override
  String get startCheckScan => 'ꯑꯗꯣꯝꯅ ꯀꯦꯃꯦꯔꯥ ꯄꯦꯀꯦꯠ ꯑꯃꯗ ꯃꯥꯏꯑꯣꯟꯁꯤꯟꯈꯤ꯫';

  @override
  String get startCheckNote =>
      'ꯀꯦꯂꯣꯔꯤ ꯑꯁꯤ ꯆꯤꯟꯖꯥꯛꯀꯤ ꯇꯦꯕꯜꯗꯒꯤ ꯂꯧꯢ꯫ ꯑꯦꯞ ꯑꯁꯤꯗ ꯆꯤꯟꯖꯥꯛ ꯅꯠꯇ꯭ꯔꯒ ꯃꯁꯤꯒꯤ ꯆꯥꯡ ꯍꯣꯡꯗꯣꯛꯅꯕ ꯆꯤꯟꯖꯥꯛ ꯑꯗꯨ ꯅꯝꯕꯤꯌꯨ꯫';

  @override
  String get startLogged => 'ꯃꯁꯤ ꯈꯛꯇꯅꯤ꯫';

  @override
  String get startLoggedNote =>
      'ꯆꯥꯛ, ꯁ꯭ꯅꯦꯛꯁ ꯑꯃꯁꯨꯡ ꯊꯛꯅꯕ ꯈꯨꯗꯤꯡꯒꯤ ꯃꯇꯨꯡꯗ ꯃꯁꯤꯒꯨꯝꯅ ꯇꯧꯕꯤꯌꯨ꯫ ꯀꯔꯤꯃꯠꯇ ꯏꯗꯕꯗꯒꯤ ꯈꯟꯗꯨꯅ ꯏꯕꯅ ꯍꯦꯟꯅ ꯐꯩ꯫';

  @override
  String get startOtherWay => 'ꯑꯇꯣꯞꯄ ꯃꯑꯣꯡ ꯍꯣꯠꯅꯕꯤꯌꯨ';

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
