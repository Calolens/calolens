// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Panjabi Punjabi (`pa`).
class AppLocalizationsPa extends AppLocalizations {
  AppLocalizationsPa([String locale = 'pa']) : super(locale);

  @override
  String get today => 'ਅੱਜ';

  @override
  String get yesterday => 'ਕੱਲ੍ਹ';

  @override
  String get diary => 'ਡਾਇਰੀ';

  @override
  String get trends => 'ਰੁਝਾਨ';

  @override
  String get settings => 'ਸੈਟਿੰਗਾਂ';

  @override
  String get slotBreakfast => 'ਨਾਸ਼ਤਾ';

  @override
  String get slotLunch => 'ਦੁਪਹਿਰ ਦਾ ਖਾਣਾ';

  @override
  String get slotSnack => 'ਸਨੈਕ';

  @override
  String get slotDinner => 'ਰਾਤ ਦਾ ਖਾਣਾ';

  @override
  String kcal(String value) {
    return '$value kcal';
  }

  @override
  String get protein => 'ਪ੍ਰੋਟੀਨ';

  @override
  String get carbs => 'ਕਾਰਬਜ਼';

  @override
  String get fatName => 'ਫ਼ੈਟ';

  @override
  String get fiber => 'ਫ਼ਾਈਬਰ';

  @override
  String get energy => 'ਊਰਜਾ';

  @override
  String unitPiece(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'ਪੀਸ',
      one: 'ਪੀਸ',
    );
    return '$_temp0';
  }

  @override
  String unitKatori(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'ਕੌਲੀਆਂ',
      one: 'ਕੌਲੀ',
    );
    return '$_temp0';
  }

  @override
  String unitBowl(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'ਬਾਊਲ',
      one: 'ਬਾਊਲ',
    );
    return '$_temp0';
  }

  @override
  String unitCup(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'ਕੱਪ',
      one: 'ਕੱਪ',
    );
    return '$_temp0';
  }

  @override
  String unitGlass(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'ਗਲਾਸ',
      one: 'ਗਲਾਸ',
    );
    return '$_temp0';
  }

  @override
  String unitPlate(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'ਪਲੇਟਾਂ',
      one: 'ਪਲੇਟ',
    );
    return '$_temp0';
  }

  @override
  String unitLadle(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'ਕੜਛੀਆਂ',
      one: 'ਕੜਛੀ',
    );
    return '$_temp0';
  }

  @override
  String get unitTablespoon => 'ਵੱਡਾ ਚਮਚ';

  @override
  String get unitTeaspoon => 'ਛੋਟਾ ਚਮਚ';

  @override
  String unitSlice(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'ਸਲਾਈਸ',
      one: 'ਸਲਾਈਸ',
    );
    return '$_temp0';
  }

  @override
  String unitServing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'ਸਰਵਿੰਗ',
      one: 'ਸਰਵਿੰਗ',
    );
    return '$_temp0';
  }

  @override
  String get fatNone => 'ਬਿਲਕੁਲ ਨਹੀਂ';

  @override
  String get fatLittle => 'ਥੋੜ੍ਹਾ';

  @override
  String get fatNormal => 'ਆਮ ਜਿੰਨਾ';

  @override
  String get fatLots => 'ਬਹੁਤ';

  @override
  String get fatQuestion => 'ਤੇਲ, ਘਿਓ ਜਾਂ ਮੱਖਣ ਕਿੰਨਾ ਸੀ?';

  @override
  String get sourceUsda => 'USDA';

  @override
  String get sourceUk => 'ਯੂਕੇ ਦਾ ਫ਼ੂਡ ਡਾਟਾ';

  @override
  String get sourceRecipe => 'ਸਾਡੀ ਰੈਸਿਪੀ, ਇੱਕ ਅੰਦਾਜ਼ਾ';

  @override
  String get sourceOff => 'Open Food Facts';

  @override
  String get sourceUser => 'ਤੁਹਾਡੀ ਚੀਜ਼';

  @override
  String get sourceAi => 'AI ਦਾ ਅੰਦਾਜ਼ਾ';

  @override
  String get cancel => 'ਰੱਦ ਕਰੋ';

  @override
  String get save => 'ਸੇਵ ਕਰੋ';

  @override
  String get done => 'ਹੋ ਗਿਆ';

  @override
  String get undo => 'ਵਾਪਸ ਲਓ';

  @override
  String get delete => 'ਮਿਟਾਓ';

  @override
  String get remove => 'ਹਟਾਓ';

  @override
  String get add => 'ਜੋੜੋ';

  @override
  String get search => 'ਖੋਜੋ';

  @override
  String get clear => 'ਸਾਫ਼ ਕਰੋ';

  @override
  String get tryAgain => 'ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ';

  @override
  String mealsLogged(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ਖਾਣੇ ਦਰਜ',
      one: 'ਖਾਣਾ ਦਰਜ',
    );
    return '$_temp0';
  }

  @override
  String get setGoal => 'ਰੋਜ਼ਾਨਾ ਟੀਚਾ ਤੈਅ ਕਰੋ';

  @override
  String copyPreviousDay(int count, String day) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$day ਦੇ $count ਖਾਣੇ ਕਾਪੀ ਕਰੋ',
      one: '$day ਦਾ $count ਖਾਣਾ ਕਾਪੀ ਕਰੋ',
    );
    return '$_temp0';
  }

  @override
  String copied(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਖਾਣੇ ਕਾਪੀ ਹੋਏ',
      one: '$count ਖਾਣਾ ਕਾਪੀ ਹੋਇਆ',
    );
    return '$_temp0';
  }

  @override
  String get logSpeak => 'ਬੋਲੋ ਜਾਂ ਲਿਖੋ';

  @override
  String get logPhoto => 'ਫ਼ੋਟੋ';

  @override
  String get logSearch => 'ਖੋਜੋ';

  @override
  String added(String food) {
    return '$food ਨੂੰ ਜੋੜਿਆ ਗਿਆ';
  }

  @override
  String get amount => 'ਮਾਤਰਾ';

  @override
  String amountInvalid(String least, String most) {
    return '$least ਤੋਂ $most ਤੱਕ ਦੀ ਮਾਤਰਾ ਲਿਖੋ।';
  }

  @override
  String get addFavourite => 'ਮਨਪਸੰਦ ਵਿੱਚ ਜੋੜੋ';

  @override
  String get removeFavourite => 'ਮਨਪਸੰਦ ਵਿੱਚੋਂ ਹਟਾਓ';

  @override
  String get searchHint => 'ਖਾਣ ਵਾਲੀ ਚੀਜ਼ ਖੋਜੋ';

  @override
  String get favourites => 'ਮਨਪਸੰਦ';

  @override
  String get recent => 'ਹਾਲੀਆ';

  @override
  String get searchFailed => 'ਖੋਜ ਨਹੀਂ ਹੋ ਸਕੀ।';

  @override
  String noResults(String query) {
    return '“$query” ਲਈ ਕੁਝ ਨਹੀਂ ਮਿਲਿਆ';
  }

  @override
  String get addOwnFood => 'ਆਪਣੀ ਚੀਜ਼ ਜੋੜੋ';

  @override
  String get editFood => 'ਚੀਜ਼ ਸੋਧੋ';

  @override
  String get notANumber => 'ਕੋਈ ਨੰਬਰ ਲਿਖੋ।';

  @override
  String get valuesImplausible =>
      'ਇਨ੍ਹਾਂ ਦਾ ਭਾਰ ਖਾਣ ਵਾਲੀ ਚੀਜ਼ ਦੇ ਆਪਣੇ ਭਾਰ ਤੋਂ ਵੀ ਵੱਧ ਹੈ। ਅੰਕੜੇ ਜਾਂਚੋ।';

  @override
  String get aiEstimateNote =>
      'ਇਹ ਅੰਕੜੇ AI ਦਾ ਅੰਦਾਜ਼ਾ ਹਨ, ਕਿਸੇ ਫ਼ੂਡ ਡਾਟਾਬੇਸ ਤੋਂ ਨਹੀਂ। ਸੇਵ ਕਰਨ ਤੋਂ ਪਹਿਲਾਂ ਇਨ੍ਹਾਂ ਨੂੰ ਜਾਂਚੋ।';

  @override
  String get foodName => 'ਚੀਜ਼ ਦਾ ਨਾਂ';

  @override
  String get usualMeasure => 'ਆਮ ਮਾਪ';

  @override
  String get speakTitle => 'ਬੋਲੋ ਜਾਂ ਲਿਖੋ';

  @override
  String get speakHint => '2 ਇਡਲੀਆਂ, ਸਾਂਬਰ ਤੇ ਖੰਡ ਵਾਲੀ ਫ਼ਿਲਟਰ ਕੌਫ਼ੀ';

  @override
  String get listeningStops => 'Listening. It stops when you are quiet.';

  @override
  String transcribing(String provider) {
    return '$provider ਤੁਹਾਡੀ ਆਵਾਜ਼ ਨੂੰ ਲਿਖਤ ਵਿੱਚ ਬਦਲ ਰਿਹਾ ਹੈ';
  }

  @override
  String analysing(String provider) {
    return '$provider ਖਾਣ ਵਾਲੀਆਂ ਚੀਜ਼ਾਂ ਲੱਭ ਰਿਹਾ ਹੈ';
  }

  @override
  String get matching => 'ਖਾਣ ਵਾਲੀਆਂ ਚੀਜ਼ਾਂ ਲੱਭ ਰਹੇ ਹਾਂ';

  @override
  String get speakNeedsProvider => 'AI ਕੰਪਨੀ ਦੀ ਲੋੜ ਹੈ। ਚੁਣਨ ਲਈ ਟੈਪ ਕਰੋ।';

  @override
  String get micDenied =>
      'CaloLens ਨੂੰ ਮਾਈਕ੍ਰੋਫ਼ੋਨ ਵਰਤਣ ਦੀ ਇਜਾਜ਼ਤ ਨਹੀਂ ਹੈ। ਫ਼ੋਨ ਦੀਆਂ ਸੈਟਿੰਗਾਂ ਵਿੱਚ ਇਜਾਜ਼ਤ ਦਿਓ, ਜਾਂ ਆਪਣਾ ਖਾਣਾ ਲਿਖੋ।';

  @override
  String get micFailed => 'ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ, ਜਾਂ ਆਪਣਾ ਖਾਣਾ ਲਿਖੋ।';

  @override
  String get noFoodInText =>
      'ਇਸ ਵਿੱਚ ਖਾਣ ਵਾਲੀ ਕੋਈ ਚੀਜ਼ ਨਹੀਂ ਮਿਲੀ। ਪਕਵਾਨਾਂ ਦੇ ਨਾਂ ਦੱਸ ਕੇ ਵੇਖੋ, ਜਿਵੇਂ “2 ਇਡਲੀਆਂ ਤੇ ਸਾਂਬਰ”।';

  @override
  String get workOffline => 'ਇਸੇ ਫ਼ੋਨ ’ਤੇ ਲੱਭੋ';

  @override
  String get findFoods => 'ਚੀਜ਼ਾਂ ਲੱਭੋ';

  @override
  String get staysOnPhone =>
      'ਇਸੇ ਫ਼ੋਨ ’ਤੇ ਲੱਭਿਆ ਜਾਂਦਾ ਹੈ। ਕੁਝ ਵੀ ਭੇਜਿਆ ਨਹੀਂ ਜਾਂਦਾ।';

  @override
  String textGoesTo(String provider) {
    return 'ਤੁਹਾਡੇ ਸ਼ਬਦ ਤੁਹਾਡੀ ਕੁੰਜੀ ਨਾਲ $provider ਨੂੰ ਜਾਂਦੇ ਹਨ।';
  }

  @override
  String get openAiSettings => 'AI ਸੈਟਿੰਗਾਂ ਖੋਲ੍ਹੋ';

  @override
  String get photoTitle => 'ਖਾਣੇ ਦੀ ਫ਼ੋਟੋ';

  @override
  String get photoTips => 'ਥੋੜ੍ਹਾ ਉੱਪਰੋਂ, ਚੰਗੀ ਰੋਸ਼ਨੀ ਵਿੱਚ।';

  @override
  String get camera => 'ਕੈਮਰਾ';

  @override
  String get gallery => 'ਗੈਲਰੀ';

  @override
  String get noteOptional => 'ਨੋਟ (ਮਰਜ਼ੀ ਹੋਵੇ ਤਾਂ)';

  @override
  String get noteHint => 'ਘਿਓ ਵਿੱਚ ਬਣਿਆ, ਅੱਧਾ ਖਾਧਾ';

  @override
  String get cameraFailed => 'ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ, ਜਾਂ ਗੈਲਰੀ ਵਿੱਚੋਂ ਫ਼ੋਟੋ ਚੁਣੋ।';

  @override
  String get photoUnreadable =>
      'ਇਹ ਫ਼ਾਈਲ ਅਜਿਹੀ ਫ਼ੋਟੋ ਨਹੀਂ ਹੈ ਜਿਸ ਨੂੰ ਐਪ ਪੜ੍ਹ ਸਕੇ।';

  @override
  String get noFoodInPhoto => 'ਕੋਈ ਹੋਰ ਫ਼ੋਟੋ ਅਜ਼ਮਾਓ, ਜਾਂ ਚੀਜ਼ ਖੋਜੋ।';

  @override
  String photoGoesTo(String provider) {
    return 'ਫ਼ੋਟੋ ਤੁਹਾਡੀ ਕੁੰਜੀ ਨਾਲ, ਬਿਨਾਂ ਲੋਕੇਸ਼ਨ ਦੇ, $provider ਨੂੰ ਜਾਂਦੀ ਹੈ।';
  }

  @override
  String get mealPhoto => 'ਤੁਹਾਡੇ ਖਾਣੇ ਦੀ ਫ਼ੋਟੋ';

  @override
  String get reviewTitle => 'ਆਪਣਾ ਖਾਣਾ ਜਾਂਚੋ';

  @override
  String get editMeal => 'ਖਾਣਾ ਸੋਧੋ';

  @override
  String pleaseCheck(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਜਾਂਚਣ ਲਈ',
      one: 'ਕਿਰਪਾ ਕਰਕੇ ਜਾਂਚੋ',
    );
    return '$_temp0';
  }

  @override
  String get decisionsFailed => 'AI ਵਿਚਕਾਰ ਹੀ ਰੁਕ ਗਿਆ, ਇਸ ਲਈ ਹਰ ਚੀਜ਼ ਜਾਂਚੋ।';

  @override
  String youSaid(String text) {
    return '“$text”';
  }

  @override
  String get workedOutHere => 'ਇਸੇ ਫ਼ੋਨ ’ਤੇ ਹਿਸਾਬ ਲਗਾਇਆ ਗਿਆ';

  @override
  String sentTo(String provider) {
    return 'ਤੁਹਾਡੀ ਕੁੰਜੀ ਨਾਲ $provider ਨੂੰ ਭੇਜਿਆ ਗਿਆ';
  }

  @override
  String get addFood => 'ਚੀਜ਼ ਜੋੜੋ';

  @override
  String get photoLimits =>
      'ਫ਼ੋਟੋ ਵਿੱਚ ਲੁਕਿਆ ਤੇਲ ਜਾਂ ਹੇਠਾਂ ਪਈਆਂ ਚੀਜ਼ਾਂ ਨਹੀਂ ਦਿਸਦੀਆਂ, ਇਸ ਲਈ ਮਾਤਰਾ ਸਿਰਫ਼ ਇੱਕ ਅੰਦਾਜ਼ਾ ਹੈ।';

  @override
  String removed(String food) {
    return '$food ਨੂੰ ਹਟਾਇਆ ਗਿਆ';
  }

  @override
  String get mealDeleted => 'ਖਾਣਾ ਮਿਟਾਇਆ ਗਿਆ';

  @override
  String get mealNotDeleted => 'ਖਾਣਾ ਮਿਟਾਇਆ ਨਹੀਂ ਗਿਆ। ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ।';

  @override
  String get changeFood => 'ਚੀਜ਼ ਬਦਲੋ';

  @override
  String heardAs(String name) {
    return '“$name” ਤੋਂ';
  }

  @override
  String askFood(String name) {
    return '“$name” ਇਨ੍ਹਾਂ ਵਿੱਚੋਂ ਕਿਹੜੀ ਚੀਜ਼ ਹੈ?';
  }

  @override
  String get somethingElse => 'ਕੁਝ ਹੋਰ';

  @override
  String get askAmount => 'ਕਿੰਨੀ ਮਾਤਰਾ ਸੀ?';

  @override
  String get askHidden => 'ਕੁਝ ਹਿੱਸਾ ਲੁਕਿਆ ਹੋ ਸਕਦਾ ਹੈ। ਕਿੰਨੀ ਮਾਤਰਾ ਸੀ?';

  @override
  String noMatch(String name) {
    return '“$name” ਲਈ ਕੁਝ ਨਹੀਂ ਮਿਲਿਆ';
  }

  @override
  String chooseFirst(String name) {
    return '“$name” ਲਈ ਕੋਈ ਚੀਜ਼ ਚੁਣੋ ਜਾਂ ਇਸ ਨੂੰ ਹਟਾਓ।';
  }

  @override
  String askForEstimate(String provider) {
    return '$provider ਤੋਂ ਅੰਦਾਜ਼ਾ ਪੁੱਛੋ';
  }

  @override
  String rangeAndMacros(String low, String high, String protein) {
    return 'ਸ਼ਾਇਦ $low ਤੋਂ $high, ਨਾਲ $protein g ਪ੍ਰੋਟੀਨ';
  }

  @override
  String get saveMeal => 'ਖਾਣਾ ਸੇਵ ਕਰੋ';

  @override
  String get mealMissing => 'ਇਹ ਖਾਣਾ ਹੁਣ ਤੁਹਾਡੀ ਡਾਇਰੀ ਵਿੱਚ ਨਹੀਂ ਹੈ।';

  @override
  String get savedTitle => 'ਖਾਣਾ ਸੇਵ ਹੋ ਗਿਆ';

  @override
  String get writingSummary => 'ਸਾਰ ਲਿਖਿਆ ਜਾ ਰਿਹਾ ਹੈ';

  @override
  String writtenBy(String provider) {
    return 'ਤੁਹਾਡੇ ਪੱਕੇ ਕੀਤੇ ਅੰਕੜਿਆਂ ਤੋਂ $provider ਨੇ ਲਿਖਿਆ';
  }

  @override
  String get readAloud => 'ਪੜ੍ਹ ਕੇ ਸੁਣਾਓ';

  @override
  String get preparingVoice => 'ਆਡੀਓ ਤਿਆਰ ਹੋ ਰਹੀ ਹੈ';

  @override
  String summaryPlain(String foods) {
    return 'ਤੁਸੀਂ ਇਹ ਦਰਜ ਕੀਤਾ: $foods।';
  }

  @override
  String summaryTemplate(
    String foods,
    String kcal,
    String protein,
    String carbs,
    String fat,
  ) {
    return '$foods: $kcal kcal, ਨਾਲ $protein g ਪ੍ਰੋਟੀਨ, $carbs g ਕਾਰਬਜ਼ ਅਤੇ $fat g ਫ਼ੈਟ।';
  }

  @override
  String get lookUp => 'ਖੋਜੋ';

  @override
  String get barcodeInvalid =>
      'ਖਾਣ ਵਾਲੀਆਂ ਚੀਜ਼ਾਂ ਦੇ ਬਾਰਕੋਡ ਵਿੱਚ 8 ਤੋਂ 14 ਅੰਕ ਹੁੰਦੇ ਹਨ।';

  @override
  String get barcodeOffline =>
      'ਆਪਣਾ ਇੰਟਰਨੈੱਟ ਕਨੈਕਸ਼ਨ ਜਾਂਚੋ। ਪਹਿਲਾਂ ਸਕੈਨ ਕੀਤੇ ਉਤਪਾਦ ਬਿਨਾਂ ਇੰਟਰਨੈੱਟ ਵੀ ਚੱਲਦੇ ਹਨ।';

  @override
  String get barcodeUnavailable =>
      'Open Food Facts ਤੋਂ ਜਵਾਬ ਨਹੀਂ ਆ ਰਿਹਾ। ਬਾਅਦ ਵਿੱਚ ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ।';

  @override
  String get barcodeOff =>
      'ਇਹ ਉਤਪਾਦ ਤੁਹਾਡੇ ਫ਼ੋਨ ’ਤੇ ਸੇਵ ਨਹੀਂ ਹੈ। ਇਸ ਨੂੰ ਖੋਜਣ ’ਤੇ ਸਿਰਫ਼ ਬਾਰਕੋਡ ਨੰਬਰ Open Food Facts ਨੂੰ ਭੇਜਿਆ ਜਾਂਦਾ ਹੈ।';

  @override
  String lastDays(int count) {
    return '$count ਦਿਨ';
  }

  @override
  String get trendsEmpty => 'ਇਹ ਪੰਨਾ ਭਰਨ ਲਈ ਕੁਝ ਖਾਣੇ ਦਰਜ ਕਰੋ।';

  @override
  String get weight => 'ਭਾਰ';

  @override
  String weightInvalid(String least, String most) {
    return '$least ਤੋਂ $most ਤੱਕ ਦਾ ਭਾਰ ਲਿਖੋ।';
  }

  @override
  String get goalTitle => 'ਰੋਜ਼ਾਨਾ ਟੀਚਾ';

  @override
  String get goalCalculate => 'ਹਿਸਾਬ ਲਗਾਓ';

  @override
  String get goalOwn => 'ਮੇਰਾ ਨੰਬਰ';

  @override
  String get dailyEnergy => 'ਮੇਰਾ ਟੀਚਾ';

  @override
  String get age => 'ਉਮਰ';

  @override
  String get height => 'ਕੱਦ';

  @override
  String get sex => 'ਲਿੰਗ';

  @override
  String get sexHelp =>
      'ਸਿਰਫ਼ ਫ਼ਾਰਮੂਲੇ ਲਈ। ਜਵਾਬ ਨਾ ਦੇਣ ’ਤੇ ਵਿਚਕਾਰਲਾ ਮੁੱਲ ਵਰਤਿਆ ਜਾਂਦਾ ਹੈ।';

  @override
  String get female => 'ਔਰਤ';

  @override
  String get male => 'ਮਰਦ';

  @override
  String get preferNotToSay => 'ਕੋਈ ਜਵਾਬ ਨਹੀਂ';

  @override
  String get activity => 'ਮੇਰੀ ਸਰੀਰਕ ਸਰਗਰਮੀ';

  @override
  String get activitySedentary => 'ਜ਼ਿਆਦਾਤਰ ਬੈਠੇ ਰਹਿਣਾ';

  @override
  String get pace => 'ਮੇਰਾ ਇਰਾਦਾ';

  @override
  String get goalAdultsOnly =>
      'ਇਹ ਕੈਲਕੁਲੇਟਰ ਬਾਲਗਾਂ ਲਈ ਬਣਿਆ ਹੈ। ਜੇ ਤੁਹਾਡੀ ਉਮਰ 18 ਸਾਲ ਤੋਂ ਘੱਟ ਹੈ, ਤਾਂ ਕਿਰਪਾ ਕਰਕੇ ਡਾਕਟਰ ਜਾਂ ਡਾਇਟੀਸ਼ੀਅਨ ਨੂੰ ਪੁੱਛੋ।';

  @override
  String perDay(String kcal) {
    return 'ਰੋਜ਼ $kcal kcal';
  }

  @override
  String maintenance(String kcal) {
    return 'ਤੁਹਾਡਾ ਸਰੀਰ ਸ਼ਾਇਦ ਰੋਜ਼ ਲਗਭਗ $kcal kcal ਵਰਤਦਾ ਹੈ।';
  }

  @override
  String warnFloor(String kcal) {
    return 'ਐਪ $kcal kcal ਤੋਂ ਘੱਟ ਦਾ ਟੀਚਾ ਤੈਅ ਨਹੀਂ ਕਰਦੀ। ਇਸ ਤੋਂ ਘੱਟ ਖਾਣ ਦੀ ਯੋਜਨਾ ਡਾਕਟਰ ਨਾਲ ਮਿਲ ਕੇ ਬਣਾਉਣੀ ਚਾਹੀਦੀ ਹੈ।';
  }

  @override
  String get warnDeficit =>
      'ਤੁਹਾਡਾ ਸਰੀਰ ਸ਼ਾਇਦ ਜਿੰਨੀ ਊਰਜਾ ਵਰਤਦਾ ਹੈ, ਇਹ ਉਸ ਤੋਂ ਬਹੁਤ ਘੱਟ ਹੈ। ਹੌਲੀ ਰਫ਼ਤਾਰ ਜਾਰੀ ਰੱਖਣੀ ਸੌਖੀ ਹੁੰਦੀ ਹੈ।';

  @override
  String get warnUnderweight =>
      'ਤੁਹਾਡਾ ਭਾਰ ਤੁਹਾਡੇ ਕੱਦ ਦੇ ਹਿਸਾਬ ਨਾਲ ਪਹਿਲਾਂ ਹੀ ਘੱਟ ਹੈ। ਹੋਰ ਘਟਾਉਣ ਤੋਂ ਪਹਿਲਾਂ ਕਿਰਪਾ ਕਰਕੇ ਡਾਕਟਰ ਨਾਲ ਗੱਲ ਕਰੋ।';

  @override
  String get notMedical =>
      'CaloLens ਅੰਦਾਜ਼ੇ ਦਿੰਦੀ ਹੈ, ਡਾਕਟਰੀ ਸਲਾਹ ਨਹੀਂ। ਜੇ ਤੁਸੀਂ ਗਰਭਵਤੀ ਜਾਂ ਬਿਮਾਰ ਹੋ, ਜਾਂ ਤੁਹਾਨੂੰ ਕਦੇ ਖਾਣ-ਪੀਣ ਦਾ ਵਿਕਾਰ (ਈਟਿੰਗ ਡਿਸਆਰਡਰ) ਰਿਹਾ ਹੈ, ਤਾਂ ਕਿਰਪਾ ਕਰਕੇ ਪਹਿਲਾਂ ਕਿਸੇ ਮਾਹਰ ਨੂੰ ਪੁੱਛੋ।';

  @override
  String get saveGoal => 'ਟੀਚਾ ਸੇਵ ਕਰੋ';

  @override
  String get inUse => 'ਵਰਤੋਂ ਵਿੱਚ';

  @override
  String get offlineNow => 'ਸਿਰਫ਼ ਇਹ ਫ਼ੋਨ';

  @override
  String agreeAgain(String provider) {
    return 'ਤੁਹਾਡੇ ਇੱਕ ਵਾਰ ਫਿਰ ਸਹਿਮਤ ਹੋਣ ਤੱਕ $provider ਰੁਕਿਆ ਰਹੇਗਾ';
  }

  @override
  String get customServer => 'ਤੁਹਾਡਾ ਆਪਣਾ ਸਰਵਰ';

  @override
  String get sarvamNote => 'ਸਭ ਕੁਝ, ਭਾਰਤੀ ਭਾਸ਼ਾਵਾਂ ਲਈ ਬਣਿਆ';

  @override
  String get openaiNote => 'ਫ਼ੋਟੋਆਂ ਅਤੇ ਆਵਾਜ਼, ਪੜ੍ਹ ਕੇ ਸੁਣਾਉਣਾ ਨਹੀਂ';

  @override
  String get anthropicNote => 'ਫ਼ੋਟੋਆਂ ਅਤੇ ਲਿਖਤ, ਆਵਾਜ਼ ਨਹੀਂ';

  @override
  String get customNote => 'OpenAI ਦੇ ਅਨੁਕੂਲ ਕੋਈ ਵੀ ਪਤਾ';

  @override
  String get sarvamData =>
      'ਫ਼ੋਟੋਆਂ ਲਈ Sarvam ਦੇ ਹੋਸਟ ਕੀਤੇ ਓਪਨ ਮਾਡਲ ਵਰਤੇ ਜਾਂਦੇ ਹਨ। AI ਦੀ ਟ੍ਰੇਨਿੰਗ ਬਾਰੇ Sarvam ਦੇ ਦਸਤਾਵੇਜ਼ ਆਪਸ ਵਿੱਚ ਮੇਲ ਨਹੀਂ ਖਾਂਦੇ। ਇਸ ਦੀ ਪਰਦੇਦਾਰੀ ਨੀਤੀ ਕਹਿੰਦੀ ਹੈ ਕਿ ਸਮੱਗਰੀ ਵਰਤੀ ਜਾਂਦੀ ਹੈ, ਜਦੋਂ ਤੱਕ ਤੁਸੀਂ ਮਨ੍ਹਾ ਨਾ ਕਰੋ। ਇਸ ਦਾ ਲਾਇਸੈਂਸ ਕਹਿੰਦਾ ਹੈ ਕਿ ਸਮੱਗਰੀ ਨਹੀਂ ਵਰਤੀ ਜਾਂਦੀ, ਜਦੋਂ ਤੱਕ ਤੁਸੀਂ ਇਜਾਜ਼ਤ ਨਾ ਦਿਓ। ਆਪਣੇ Sarvam ਖਾਤੇ ਵਿੱਚ ਇਹ ਸੈਟਿੰਗ ਜਾਂਚੋ।';

  @override
  String get openaiData =>
      'ਤੁਹਾਡਾ ਡਾਟਾ ਕਿੰਨਾ ਚਿਰ ਰੱਖਿਆ ਜਾਂਦਾ ਹੈ ਅਤੇ ਕਿਵੇਂ ਵਰਤਿਆ ਜਾਂਦਾ ਹੈ, ਇਹ OpenAI ਦੇ ਆਪਣੇ ਨਿਯਮ ਤੈਅ ਕਰਦੇ ਹਨ। ਸਹਿਮਤੀ ਦੇਣ ਤੋਂ ਪਹਿਲਾਂ ਇਸ ਦੀ ਪਰਦੇਦਾਰੀ ਨੀਤੀ ਪੜ੍ਹੋ।';

  @override
  String get anthropicData =>
      'ਤੁਹਾਡਾ ਡਾਟਾ ਕਿੰਨਾ ਚਿਰ ਰੱਖਿਆ ਜਾਂਦਾ ਹੈ ਅਤੇ ਕਿਵੇਂ ਵਰਤਿਆ ਜਾਂਦਾ ਹੈ, ਇਹ Anthropic ਦੇ ਆਪਣੇ ਨਿਯਮ ਤੈਅ ਕਰਦੇ ਹਨ। ਪਹਿਲਾਂ ਤੋਂ ਚੁਣੇ ਮਾਡਲ ਲਈ ਡਾਟਾ 30 ਦਿਨ ਰੱਖਿਆ ਜਾਣਾ ਜ਼ਰੂਰੀ ਹੈ। ਸਹਿਮਤੀ ਦੇਣ ਤੋਂ ਪਹਿਲਾਂ ਇਸ ਦੀ ਪਰਦੇਦਾਰੀ ਨੀਤੀ ਪੜ੍ਹੋ।';

  @override
  String get customData =>
      'ਇਹ ਸਰਵਰ ਜੋ ਵੀ ਚਲਾਉਂਦਾ ਹੈ, ਉਹ ਤੁਹਾਡਾ ਭੇਜਿਆ ਸਭ ਕੁਝ ਪੜ੍ਹ ਸਕਦਾ ਹੈ। ਸਿਰਫ਼ ਉਹੀ ਸਰਵਰ ਵਰਤੋ ਜਿਸ ’ਤੇ ਤੁਹਾਨੂੰ ਭਰੋਸਾ ਹੈ।';

  @override
  String get sendsPhoto =>
      'ਖਾਣੇ ਦੀਆਂ ਉਹ ਫ਼ੋਟੋਆਂ ਜੋ ਤੁਸੀਂ ਜਾਂਚ ਲਈ ਚੁਣਦੇ ਹੋ, ਛੋਟੀਆਂ ਕਰਕੇ ਅਤੇ ਬਿਨਾਂ ਲੋਕੇਸ਼ਨ ਦੇ';

  @override
  String get sendsVoice =>
      'ਆਵਾਜ਼ ਦੀਆਂ ਰਿਕਾਰਡਿੰਗਾਂ, ਜਿਨ੍ਹਾਂ ਨੂੰ ਇਹ ਫ਼ੋਨ ਭੇਜਣ ਤੋਂ ਤੁਰੰਤ ਬਾਅਦ ਮਿਟਾ ਦਿੰਦਾ ਹੈ';

  @override
  String get sendsNumbers =>
      'ਜੋ ਤੁਸੀਂ ਲਿਖਦੇ ਹੋ ਅਤੇ ਜਿਹੋ ਜਿਹਾ ਖਾਣਾ ਤੁਸੀਂ ਸਭ ਤੋਂ ਵੱਧ ਖਾਂਦੇ ਹੋ। ਸਾਰ ਲਈ: ਸੇਵ ਕੀਤਾ ਖਾਣਾ, ਉਸ ਦਿਨ ਦਾ ਕੁੱਲ ਜੋੜ ਅਤੇ ਤੁਹਾਡਾ ਟੀਚਾ';

  @override
  String get neverSends => 'ਤੁਹਾਡਾ ਭਾਰ ਜਾਂ ਦੂਜੇ ਦਿਨਾਂ ਦੇ ਖਾਣੇ ਕਦੇ ਨਹੀਂ';

  @override
  String get getKey => 'ਕੁੰਜੀ ਲਓ';

  @override
  String get readPrivacyPolicy => 'ਪਰਦੇਦਾਰੀ ਨੀਤੀ';

  @override
  String get serverAddress => 'ਸਰਵਰ ਦਾ ਪਤਾ';

  @override
  String get apiKey => 'API ਕੁੰਜੀ';

  @override
  String get apiKeyOptional => 'API ਕੁੰਜੀ, ਜੇ ਹੋਵੇ';

  @override
  String get keySaved => 'ਕੁੰਜੀ ਸੇਵ ਹੈ। ਇਸੇ ਨੂੰ ਰੱਖਣ ਲਈ ਖਾਲੀ ਛੱਡੋ।';

  @override
  String get keyStored =>
      'ਸਿਰਫ਼ ਇਸ ਫ਼ੋਨ ਦੀ ਸੁਰੱਖਿਅਤ ਸਟੋਰੇਜ ਵਿੱਚ ਰੱਖੀ ਜਾਂਦੀ ਹੈ। ਵਰਤੋਂ ਦੇ ਪੈਸੇ ਤੁਹਾਡੀ AI ਕੰਪਨੀ ਤੁਹਾਡੇ ਤੋਂ ਲੈਂਦੀ ਹੈ।';

  @override
  String get jobPhoto => 'ਫ਼ੋਟੋਆਂ';

  @override
  String get jobText => 'ਸ਼ਬਦ';

  @override
  String get jobPhotoDecision => 'ਫ਼ੋਟੋ ਤੋਂ ਚੋਣ';

  @override
  String get jobTextDecision => 'ਸ਼ਬਦਾਂ ਤੋਂ ਚੋਣ';

  @override
  String get jobSummary => 'ਸਾਰ';

  @override
  String get jobSpeech => 'ਆਵਾਜ਼ ਤੋਂ ਲਿਖਤ';

  @override
  String get jobVoice => 'ਪੜ੍ਹ ਕੇ ਸੁਣਾਉਣਾ';

  @override
  String get adultConfirm => 'ਮੇਰੀ ਉਮਰ 18 ਸਾਲ ਜਾਂ ਇਸ ਤੋਂ ਵੱਧ ਹੈ';

  @override
  String consent(String provider) {
    return 'ਮੈਂ ਇਹ ਡਾਟਾ $provider ਨੂੰ ਭੇਜਣ ਲਈ ਸਹਿਮਤ ਹਾਂ';
  }

  @override
  String get httpsNeeded => 'ਅਜਿਹਾ ਪਤਾ ਲਿਖੋ ਜੋ https:// ਨਾਲ ਸ਼ੁਰੂ ਹੁੰਦਾ ਹੋਵੇ';

  @override
  String get modelNeeded => 'ਇਸ ਸਰਵਰ ਨੇ ਕੋਈ ਸੂਚੀ ਨਹੀਂ ਦਿੱਤੀ। ਮਾਡਲ ਦਾ ਨਾਂ ਲਿਖੋ।';

  @override
  String get keyNeeded => 'ਆਪਣੀ API ਕੁੰਜੀ ਲਿਖੋ।';

  @override
  String get checkingKey => 'ਕੁੰਜੀ ਜਾਂਚੀ ਜਾ ਰਹੀ ਹੈ';

  @override
  String get checkAndUse => 'ਕੁੰਜੀ ਜਾਂਚੋ ਅਤੇ ਵਰਤੋ';

  @override
  String providerReady(String provider) {
    return '$provider ਤਿਆਰ ਹੈ';
  }

  @override
  String get keyRemoved => 'ਕੁੰਜੀ ਇਸ ਫ਼ੋਨ ਤੋਂ ਹਟਾਈ ਗਈ';

  @override
  String get removeKey => 'ਕੁੰਜੀ ਅਤੇ ਸਹਿਮਤੀ ਹਟਾਓ';

  @override
  String errorAuth(String provider) {
    return '$provider ਨੇ ਕੁੰਜੀ ਸਵੀਕਾਰ ਨਹੀਂ ਕੀਤੀ। ਜਾਂਚੋ ਕਿ ਕੁੰਜੀ ਪੂਰੀ ਹੈ ਅਤੇ ਅਜੇ ਵੀ ਚਾਲੂ ਹੈ।';
  }

  @override
  String errorPayment(String provider) {
    return 'ਤੁਹਾਡੇ $provider ਖਾਤੇ ਦਾ ਕ੍ਰੈਡਿਟ ਖਤਮ ਹੋ ਗਿਆ ਹੈ।';
  }

  @override
  String errorRateLimited(String provider) {
    return '$provider ਨੂੰ ਤੁਹਾਡੇ ਖਾਤੇ ਤੋਂ ਬਹੁਤ ਜ਼ਿਆਦਾ ਬੇਨਤੀਆਂ ਮਿਲ ਰਹੀਆਂ ਹਨ। ਇੱਕ ਮਿੰਟ ਰੁਕੋ ਅਤੇ ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ।';
  }

  @override
  String errorModel(String provider) {
    return 'ਐਪ ਵਿੱਚ ਚੁਣੇ ਮਾਡਲ ਨੂੰ $provider ਨਹੀਂ ਪਛਾਣਦਾ। ਕੋਈ ਹੋਰ ਚੁਣੋ।';
  }

  @override
  String errorRefused(String provider) {
    return '$provider ਨੇ ਜਵਾਬ ਦੇਣ ਤੋਂ ਇਨਕਾਰ ਕਰ ਦਿੱਤਾ। ਕਿਸੇ ਹੋਰ ਤਰੀਕੇ ਨਾਲ ਕੋਸ਼ਿਸ਼ ਕਰੋ।';
  }

  @override
  String get errorTooLarge => 'ਇਹ ਭੇਜਣ ਲਈ ਬਹੁਤ ਵੱਡੀ ਹੈ। ਛੋਟੀ ਫ਼ੋਟੋ ਅਜ਼ਮਾਓ।';

  @override
  String errorNetwork(String provider) {
    return '$provider ਨਾਲ ਸੰਪਰਕ ਨਹੀਂ ਹੋ ਸਕਿਆ। ਆਪਣਾ ਇੰਟਰਨੈੱਟ ਕਨੈਕਸ਼ਨ ਜਾਂਚੋ।';
  }

  @override
  String errorTimeout(String provider) {
    return '$provider ਨੇ ਜਵਾਬ ਦੇਣ ਵਿੱਚ ਬਹੁਤ ਦੇਰ ਲਾ ਦਿੱਤੀ। ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ।';
  }

  @override
  String get errorNoSpeech =>
      'ਫ਼ੋਨ ਨੂੰ ਨੇੜੇ ਕਰਕੇ ਦੁਬਾਰਾ ਬੋਲੋ, ਜਾਂ ਆਪਣਾ ਖਾਣਾ ਲਿਖੋ।';

  @override
  String errorBadResponse(String provider) {
    return '$provider ਨੇ ਅਜਿਹਾ ਜਵਾਬ ਦਿੱਤਾ ਜੋ ਐਪ ਵਰਤ ਨਹੀਂ ਸਕੀ। ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ।';
  }

  @override
  String errorServer(String provider) {
    return '$provider ਵਿੱਚ ਇਸ ਵੇਲੇ ਕੋਈ ਸਮੱਸਿਆ ਹੈ। ਬਾਅਦ ਵਿੱਚ ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ।';
  }

  @override
  String get errorNotFood => 'AI ਇਸ ਚੀਜ਼ ਨੂੰ ਨਹੀਂ ਜਾਣਦਾ। ਇਸ ਨੂੰ ਖੁਦ ਜੋੜੋ।';

  @override
  String get errorCancelled => 'ਰੋਕ ਦਿੱਤਾ ਗਿਆ।';

  @override
  String get backupTitle => 'ਬੈਕਅੱਪ';

  @override
  String get backupIntro =>
      'ਇੱਕ ਫ਼ਾਈਲ, ਸੰਭਾਲ ਕੇ ਰੱਖਣ ਜਾਂ ਨਵੇਂ ਫ਼ੋਨ ’ਤੇ ਲਿਜਾਣ ਲਈ।';

  @override
  String get passphrase => 'ਪਾਸਫ਼ਰੇਜ਼';

  @override
  String get passphraseAgain => 'ਉਹੀ ਦੁਬਾਰਾ';

  @override
  String passphraseShort(int count) {
    return 'ਘੱਟੋ-ਘੱਟ $count ਅੱਖਰ ਵਰਤੋ।';
  }

  @override
  String get passphraseMismatch => 'ਦੋਵੇਂ ਪਾਸਫ਼ਰੇਜ਼ ਵੱਖ-ਵੱਖ ਹਨ।';

  @override
  String get passphraseNeeded => 'ਬੈਕਅੱਪ ਦਾ ਪਾਸਫ਼ਰੇਜ਼ ਲਿਖੋ।';

  @override
  String get passphraseWarning =>
      'ਗੁਆਚਿਆ ਪਾਸਫ਼ਰੇਜ਼ ਕੋਈ ਵੀ ਵਾਪਸ ਨਹੀਂ ਲਿਆ ਸਕਦਾ। ਇਸ ਨੂੰ ਕਿਸੇ ਸੁਰੱਖਿਅਤ ਥਾਂ ਲਿਖ ਕੇ ਰੱਖੋ।';

  @override
  String get showPassphrase => 'ਪਾਸਫ਼ਰੇਜ਼ ਦਿਖਾਓ';

  @override
  String get hidePassphrase => 'ਪਾਸਫ਼ਰੇਜ਼ ਲੁਕਾਓ';

  @override
  String get createBackup => 'ਫ਼ਾਈਲ ਸੇਵ ਕਰੋ';

  @override
  String get restoreBackup => 'ਰੀਸਟੋਰ ਕਰੋ';

  @override
  String get backupNotABackup =>
      'ਇਹ CaloLens ਦਾ ਬੈਕਅੱਪ ਨਹੀਂ ਹੈ। ਕੋਈ ਹੋਰ ਫ਼ਾਈਲ ਚੁਣੋ।';

  @override
  String get backupTooNew =>
      'ਇਹ ਬੈਕਅੱਪ ਨਵੇਂ ਵਰਜਨ ਦਾ ਹੈ। ਪਹਿਲਾਂ CaloLens ਨੂੰ ਅੱਪਡੇਟ ਕਰੋ।';

  @override
  String get backupWrongPassphrase => 'ਪਾਸਫ਼ਰੇਜ਼ ਗਲਤ ਹੈ, ਜਾਂ ਫ਼ਾਈਲ ਬਦਲੀ ਗਈ ਹੈ।';

  @override
  String get backupDamaged => 'ਬੈਕਅੱਪ ਖਰਾਬ ਹੈ। ਕੁਝ ਵੀ ਬਦਲਿਆ ਨਹੀਂ ਗਿਆ।';

  @override
  String get summaries => 'ਸਾਰ';

  @override
  String get aiSummaries => 'AI ਦੇ ਲਿਖੇ ਸਾਰ';

  @override
  String get aiSummariesNote =>
      'ਤੁਹਾਡੇ ਪੱਕੇ ਕੀਤੇ ਅੰਕੜਿਆਂ ਤੋਂ ਤੁਹਾਡੀ AI ਕੰਪਨੀ ਲਿਖਦੀ ਹੈ';

  @override
  String get summaryLanguage => 'ਸਾਰ ਦੀ ਭਾਸ਼ਾ';

  @override
  String get foodISeeMost => 'ਮੇਰਾ ਆਮ ਖਾਣਾ';

  @override
  String get southIndian => 'ਦੱਖਣੀ ਭਾਰਤ ਦਾ';

  @override
  String get northIndian => 'ਉੱਤਰੀ ਭਾਰਤ ਦਾ';

  @override
  String get privacyAndNumbers => 'ਪਰਦੇਦਾਰੀ ਅਤੇ ਅੰਕੜੇ';

  @override
  String get hideNumbers => 'ਅੰਕੜੇ ਲੁਕਾਓ';

  @override
  String get hideNumbersNote => 'ਕੈਲੋਰੀਆਂ ਵੇਖੇ ਬਿਨਾਂ ਆਪਣਾ ਖਾਣਾ ਦਰਜ ਕਰੋ';

  @override
  String get keepPhotos => 'ਖਾਣੇ ਦੀਆਂ ਫ਼ੋਟੋਆਂ ਰੱਖੋ';

  @override
  String get keepPhotosNote =>
      'ਸਿਰਫ਼ ਇਸ ਫ਼ੋਨ ’ਤੇ। ਤੁਸੀਂ ਹਰ ਫ਼ੋਟੋ ਮਿਟਾ ਸਕਦੇ ਹੋ।';

  @override
  String get barcodeLookup => 'ਪੈਕਟ ਵਾਲੀਆਂ ਚੀਜ਼ਾਂ ਆਨਲਾਈਨ ਖੋਜੋ';

  @override
  String get barcodeLookupNote =>
      'ਬਾਰਕੋਡ ਨੰਬਰ, ਜਾਂ ਉਹ ਸ਼ਬਦ ਜੋ ਤੁਸੀਂ ਖੋਜਦੇ ਹੋ, Open Food Facts ਨੂੰ ਭੇਜਿਆ ਜਾਂਦਾ ਹੈ';

  @override
  String get dataTitle => 'ਡਾਟਾ';

  @override
  String get aiActivity => 'AI ਨੂੰ ਕੀ ਭੇਜਿਆ ਗਿਆ';

  @override
  String get privacyIntro =>
      'ਇਹ ਸੂਚੀ ਤੁਹਾਡੇ ਫ਼ੋਨ ’ਤੇ ਹੀ ਰਹਿੰਦੀ ਹੈ। ਇਸ ਵਿੱਚ ਫ਼ੋਟੋਆਂ ਅਤੇ ਰਿਕਾਰਡਿੰਗਾਂ ਨਹੀਂ ਰੱਖੀਆਂ ਜਾਂਦੀਆਂ।';

  @override
  String get nothingSent => 'ਸੂਚੀ ਖਾਲੀ ਹੈ।';

  @override
  String requests(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਬੇਨਤੀਆਂ',
      one: '$count ਬੇਨਤੀ',
    );
    return '$_temp0';
  }

  @override
  String get latestRequests => 'ਤਾਜ਼ਾ ਬੇਨਤੀਆਂ';

  @override
  String get failed => 'ਅਸਫਲ';

  @override
  String get kindPhoto => 'ਖਾਣੇ ਦੀ ਫ਼ੋਟੋ';

  @override
  String get kindText => 'ਲਿਖੇ ਜਾਂ ਬੋਲੇ ਸ਼ਬਦ';

  @override
  String get kindDecide => 'ਖਾਣੇ ਬਾਰੇ ਸਵਾਲ';

  @override
  String get kindSummary => 'ਸਾਰ ਲਈ ਖਾਣੇ ਦੇ ਅੰਕੜੇ';

  @override
  String get kindSpeech => 'ਆਵਾਜ਼ ਦੀ ਰਿਕਾਰਡਿੰਗ';

  @override
  String get kindVoice => 'ਪੜ੍ਹ ਕੇ ਸੁਣਾਉਣ ਲਈ ਸਾਰ ਦੀ ਲਿਖਤ';

  @override
  String get kindEstimate => 'ਖਾਣ ਵਾਲੀ ਚੀਜ਼ ਦਾ ਨਾਂ';

  @override
  String get deleteHistory => 'ਇਹ ਹਿਸਟਰੀ ਮਿਟਾਓ';

  @override
  String get deleteHistoryBody =>
      'ਇਸ ਨੂੰ ਮਿਟਾਉਣ ਨਾਲ ਉਹ ਨਹੀਂ ਮਿਟਦਾ ਜੋ ਸ਼ਾਇਦ ਕਿਸੇ AI ਕੰਪਨੀ ਨੇ ਰੱਖਿਆ ਹੋਵੇ।';

  @override
  String get sourcesTitle => 'ਡਾਟਾ ਅਤੇ ਲਾਇਸੈਂਸ';

  @override
  String get usdaBody =>
      'ਬਹੁਤ ਸਾਰੀਆਂ ਬੁਨਿਆਦੀ ਚੀਜ਼ਾਂ ਦਾ ਡਾਟਾ ਅਮਰੀਕਾ ਦੇ ਖੇਤੀਬਾੜੀ ਵਿਭਾਗ (USDA) ਤੋਂ ਆਉਂਦਾ ਹੈ। ਇਹ ਡਾਟਾ ਪਬਲਿਕ ਡੋਮੇਨ (CC0) ਵਿੱਚ ਹੈ। USDA ਇਸ ਐਪ ਦਾ ਸਮਰਥਨ ਨਹੀਂ ਕਰਦਾ।';

  @override
  String get recipesTitle => 'CaloLens ਦੀਆਂ ਰੈਸਿਪੀਆਂ';

  @override
  String get recipesBody =>
      'ਭਾਰਤੀ ਪਕਵਾਨਾਂ ਦਾ ਹਿਸਾਬ ਸਾਡੀਆਂ ਆਪਣੀਆਂ ਰੈਸਿਪੀਆਂ ਅਤੇ USDA ਤੇ ਯੂਕੇ ਦੇ ਡਾਟਾ ਵਿਚਲੀ ਸਮੱਗਰੀ ਤੋਂ ਲਗਾਇਆ ਜਾਂਦਾ ਹੈ। ਇਹ ਪਹਿਲੇ ਖਰੜੇ ਹਨ, ਜਿਨ੍ਹਾਂ ਨੂੰ ਅਜੇ ਤੱਕ ਕਿਸੇ ਨੇ ਤੋਲ ਕੇ ਨਹੀਂ ਜਾਂਚਿਆ। ਤੁਹਾਡਾ ਬਣਾਇਆ ਖਾਣਾ ਇਨ੍ਹਾਂ ਤੋਂ ਕਾਫ਼ੀ ਵੱਖਰਾ ਹੋ ਸਕਦਾ ਹੈ, ਖਾਸ ਕਰਕੇ ਤੇਲ ਵਿੱਚ।';

  @override
  String get offBody =>
      'ਪੈਕਟ ਵਾਲੀਆਂ ਚੀਜ਼ਾਂ Open Food Facts ਅਤੇ ਇਸ ਦੇ ਵਲੰਟੀਅਰਾਂ ਤੋਂ ਆਉਂਦੀਆਂ ਹਨ, Open Database License (ODbL) ਹੇਠ। ਇਹ ਬਾਕੀ ਚੀਜ਼ਾਂ ਤੋਂ ਵੱਖਰੀਆਂ ਰੱਖੀਆਂ ਜਾਂਦੀਆਂ ਹਨ।';

  @override
  String get rangesTitle => 'ਕੈਲੋਰੀ ਰੇਂਜ ਬਾਰੇ';

  @override
  String get rangesBody =>
      'ਖਾਣਾ ਜਾਂਚਣ ਵੇਲੇ ਜੋ ਰੇਂਜ ਦਿਸਦੀ ਹੈ, ਉਹ ਅਸੀਂ ਮੰਨ ਕੇ ਰੱਖੀ ਹੈ, ਉਹ ਮਾਪੀ ਹੋਈ ਗਲਤੀ ਨਹੀਂ ਹੈ: ਤੋਲੇ ਹੋਏ ਖਾਣੇ ਲਈ ਲਗਭਗ 10%, ਘਰੇਲੂ ਮਾਪਾਂ ਲਈ 20%, ਲਿਖੀ ਜਾਂ ਬੋਲੀ ਮਾਤਰਾ ਲਈ 25% ਅਤੇ ਫ਼ੋਟੋਆਂ ਲਈ 35%।';

  @override
  String databaseVersion(String version) {
    return 'ਫ਼ੂਡ ਡਾਟਾਬੇਸ $version';
  }

  @override
  String get softwareLicences => 'ਸਾਫ਼ਟਵੇਅਰ ਲਾਇਸੈਂਸ';

  @override
  String get legalese => 'AGPL-3.0 ਲਾਇਸੈਂਸ ਹੇਠ ਆਜ਼ਾਦ ਸਾਫ਼ਟਵੇਅਰ।';

  @override
  String get welcomeBody =>
      'ਭਾਰਤੀ ਅਤੇ ਹੋਰ ਖਾਣਿਆਂ ਦੀਆਂ ਕੈਲੋਰੀਆਂ, ਇਸ ਫ਼ੋਨ ’ਤੇ ਇਨਕ੍ਰਿਪਟ ਕੀਤੀਆਂ। ਨਾ ਕੋਈ ਖਾਤਾ, ਨਾ CaloLens ਦਾ ਕੋਈ ਸਰਵਰ।';

  @override
  String get quickMatch => 'ਝਟਪਟ ਪਛਾਣ';

  @override
  String get quickMatchBody =>
      'ਬਿਨਾਂ AI ਕੰਪਨੀ ਅਤੇ ਬਿਨਾਂ ਇੰਟਰਨੈੱਟ, ਇਸੇ ਫ਼ੋਨ ’ਤੇ ਫ਼ੋਟੋ ਤੋਂ ਪਕਵਾਨ ਸੁਝਾਉਂਦੀ ਹੈ। ਸਹੀ ਪਕਵਾਨ ਅਤੇ ਮਾਤਰਾ ਤੁਸੀਂ ਚੁਣਦੇ ਹੋ।';

  @override
  String get quickMatchAskBody =>
      'ਫ਼ਾਈਲ Hugging Face ਤੋਂ ਆਉਂਦੀ ਹੈ ਅਤੇ ਤੁਹਾਡੇ ਫ਼ੋਨ ’ਤੇ ਓਨੀ ਹੀ ਥਾਂ ਲੈਂਦੀ ਹੈ। ਜੇ ਤੁਹਾਡਾ ਡਾਟਾ ਸੀਮਤ ਹੈ ਤਾਂ Wi-⁠Fi ਵਰਤੋ।';

  @override
  String get quickMatchFailed =>
      'ਡਾਊਨਲੋਡ ਰੁਕ ਗਿਆ। ਆਪਣਾ ਇੰਟਰਨੈੱਟ ਕਨੈਕਸ਼ਨ ਜਾਂਚੋ, ਫਿਰ ਜਿੱਥੇ ਰੁਕਿਆ ਸੀ ਉੱਥੋਂ ਜਾਰੀ ਰੱਖੋ।';

  @override
  String quickMatchRemove(int mb) {
    return 'ਹਟਾਓ ($mb MB)';
  }

  @override
  String get quickMatchUse => 'ਇਸੇ ਫ਼ੋਨ ’ਤੇ ਸੁਝਾਅ ਲਓ';

  @override
  String get quickMatchPick => 'ਇਨ੍ਹਾਂ ਵਿੱਚੋਂ ਕਿਹੜਾ ਹੈ?';

  @override
  String get quickMatchBroken =>
      'ਝਟਪਟ ਪਛਾਣ ਇਸ ਫ਼ੋਨ ’ਤੇ ਨਹੀਂ ਚੱਲੀ। ਇਸ ਦੀ ਥਾਂ ਚੀਜ਼ ਖੋਜੋ।';

  @override
  String get textSource =>
      'ਪੋਸ਼ਣ ਸਾਰਣੀਆਂ PaddlePaddle ਦੇ PP-OCRv6 ਨਾਲ ਪੜ੍ਹੀਆਂ ਜਾਂਦੀਆਂ ਹਨ, Apache 2.0 ਲਾਇਸੈਂਸ ਹੇਠ। CaloLens ਨੇ ਇਸ ਨੂੰ ਫ਼ੋਨਾਂ ਲਈ ਬਦਲਿਆ ਹੈ।';

  @override
  String get quickMatchSource =>
      'ਫ਼ੋਟੋ ਤੋਂ ਸੁਝਾਅ Google ਦੇ SigLIP 2 ਨਾਲ ਮਿਲਦੇ ਹਨ, ਜਿਸ ਨੂੰ litert-community ਨੇ ਫ਼ੋਨਾਂ ਲਈ ਬਦਲਿਆ ਹੈ, Apache 2.0 ਲਾਇਸੈਂਸ ਹੇਠ।';

  @override
  String downloaded(int percent, int mb) {
    return '$mb MB ਵਿੱਚੋਂ $percent%';
  }

  @override
  String get startFailedTitle => 'ਤੁਹਾਡੀ ਡਾਇਰੀ ਨਹੀਂ ਖੁੱਲ੍ਹੀ';

  @override
  String get startFailed =>
      'ਐਪ ਦਾ ਡਾਟਾ ਖੋਲ੍ਹਣ ਵੇਲੇ ਕੁਝ ਗੜਬੜ ਹੋ ਗਈ। ਤੁਹਾਡੀ ਡਾਇਰੀ ਵਿੱਚ ਕੁਝ ਨਹੀਂ ਬਦਲਿਆ।';

  @override
  String get startKeyLost =>
      'ਤੁਹਾਡੀ ਡਾਇਰੀ ਖੋਲ੍ਹਣ ਵਾਲੀ ਕੁੰਜੀ ਗਾਇਬ ਹੈ ਜਾਂ ਮੇਲ ਨਹੀਂ ਖਾਂਦੀ। ਕਈ ਵਾਰ ਫ਼ੋਨ ਰੀਸਟਾਰਟ ਕਰਨ ਨਾਲ ਗੱਲ ਬਣ ਜਾਂਦੀ ਹੈ। ਤੁਹਾਡੀ ਡਾਇਰੀ ਦੀ ਫ਼ਾਈਲ ਵਿੱਚ ਕੁਝ ਨਹੀਂ ਬਦਲਿਆ।';

  @override
  String get startOver => 'ਨਵੀਂ ਡਾਇਰੀ ਸ਼ੁਰੂ ਕਰੋ';

  @override
  String get startOverTitle => 'ਨਵੀਂ ਡਾਇਰੀ ਸ਼ੁਰੂ ਕਰਨੀ ਹੈ?';

  @override
  String get startOverBody =>
      'ਪੁਰਾਣੀ ਡਾਇਰੀ ਇੱਕ ਪਾਸੇ ਰੱਖ ਦਿੱਤੀ ਜਾਂਦੀ ਹੈ, ਮਿਟਾਈ ਨਹੀਂ ਜਾਂਦੀ, ਪਰ ਐਪ ਹੁਣ ਇਸ ਨੂੰ ਪੜ੍ਹ ਨਹੀਂ ਸਕਦੀ। ਜੇ ਤੁਹਾਡੇ ਕੋਲ ਬੈਕਅੱਪ ਫ਼ਾਈਲ ਹੈ, ਤਾਂ ਤੁਸੀਂ ਉਸ ਨੂੰ ਨਵੀਂ ਡਾਇਰੀ ਵਿੱਚ ਰੀਸਟੋਰ ਕਰ ਸਕਦੇ ਹੋ।';

  @override
  String get addAgain => 'ਦੁਬਾਰਾ ਜੋੜੋ';

  @override
  String addedMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਚੀਜ਼ਾਂ ਜੋੜੀਆਂ ਗਈਆਂ',
      one: '$count ਚੀਜ਼ ਜੋੜੀ ਗਈ',
    );
    return '$_temp0';
  }

  @override
  String addTo(String slot) {
    return 'ਇੱਥੇ ਜੋੜੋ: $slot';
  }

  @override
  String chosen(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਚੀਜ਼ਾਂ',
      one: '$count ਚੀਜ਼',
    );
    return '$_temp0';
  }

  @override
  String lessOf(String food) {
    return '$food ਘਟਾਓ';
  }

  @override
  String moreOf(String food) {
    return '$food ਵਧਾਓ';
  }

  @override
  String quickAdd(String food) {
    return '$food ਜੋੜੋ';
  }

  @override
  String quickRemove(String food) {
    return '$food ਕੱਢੋ';
  }

  @override
  String get chooseDay => 'ਦਿਨ ਚੁਣੋ';

  @override
  String dayLogged(String day) {
    return '$day, ਕੁਝ ਦਰਜ ਹੈ';
  }

  @override
  String get setGoalNote => 'ਵੇਖੋ ਹਰ ਦਿਨ ਟੀਚੇ ਦੇ ਮੁਕਾਬਲੇ ਕਿਵੇਂ ਰਿਹਾ';

  @override
  String get tryExample => 'ਇਨ੍ਹਾਂ ਵਿੱਚੋਂ ਕੋਈ ਅਜ਼ਮਾਓ';

  @override
  String get example1 => '2 ਇਡਲੀਆਂ ਤੇ ਸਾਂਬਰ';

  @override
  String get example2 => 'ਦਾਲ ਤੇ 2 ਰੋਟੀਆਂ';

  @override
  String get example3 => '1 ਪਲੇਟ ਚਿਕਨ ਬਿਰਿਆਨੀ';

  @override
  String get log => 'ਦਰਜ ਕਰੋ';

  @override
  String ofGrams(String grams) {
    return '$grams g ਵਿੱਚੋਂ';
  }

  @override
  String get eatenToday => 'kcal ਅੱਜ ਖਾਧੀਆਂ';

  @override
  String get eatenThen => 'kcal ਖਾਧੀਆਂ';

  @override
  String kcalLeft(String kcal) {
    return '$kcal kcal ਬਾਕੀ';
  }

  @override
  String kcalOver(String kcal) {
    return '$kcal kcal ਵੱਧ';
  }

  @override
  String goalOf(String kcal) {
    return 'ਟੀਚਾ $kcal';
  }

  @override
  String get offlineChoice => 'ਸਿਰਫ਼ ਇਹ ਫ਼ੋਨ';

  @override
  String get offlineChoiceNote =>
      'ਕੁਝ ਵੀ ਭੇਜਿਆ ਨਹੀਂ ਜਾਂਦਾ। ਲਿਖੋ, ਖੋਜੋ ਜਾਂ ਸਕੈਨ ਕਰੋ';

  @override
  String get aiOff => 'AI ਬੰਦ ਹੈ';

  @override
  String nowInUse(String provider) {
    return '$provider ਵਰਤੋਂ ਵਿੱਚ ਹੈ';
  }

  @override
  String whatItGets(String provider) {
    return '$provider ਨੂੰ ਕੀ ਮਿਲਦਾ ਹੈ';
  }

  @override
  String get whatServerGets => 'ਤੁਹਾਡੇ ਸਰਵਰ ਨੂੰ ਕੀ ਮਿਲਦਾ ਹੈ';

  @override
  String get yourKey => 'ਤੁਹਾਡੀ ਕੁੰਜੀ';

  @override
  String get yourServer => 'ਤੁਹਾਡਾ ਸਰਵਰ';

  @override
  String get paste => 'ਪੇਸਟ ਕਰੋ';

  @override
  String get nothingToPaste =>
      'ਪੇਸਟ ਕਰਨ ਲਈ ਕੁਝ ਨਹੀਂ ਹੈ। ਪਹਿਲਾਂ ਆਪਣੀ ਕੁੰਜੀ ਕਾਪੀ ਕਰੋ।';

  @override
  String get showKey => 'ਕੁੰਜੀ ਦਿਖਾਓ';

  @override
  String get hideKey => 'ਕੁੰਜੀ ਲੁਕਾਓ';

  @override
  String get modelName => 'ਮਾਡਲ ਦਾ ਨਾਂ';

  @override
  String get modelNameHelp =>
      'ਆਪਣੇ ਸਰਵਰ ਦੀ ਸੂਚੀ ਵਿੱਚੋਂ ਚੁਣਨ ਲਈ ਇਸ ਨੂੰ ਖਾਲੀ ਛੱਡੋ';

  @override
  String get checkAndSave => 'ਜਾਂਚੋ ਅਤੇ ਸੇਵ ਕਰੋ';

  @override
  String get tickBoth => 'ਅੱਗੇ ਵਧਣ ਲਈ ਦੋਵਾਂ ਡੱਬਿਆਂ ’ਤੇ ਟਿਕ ਕਰੋ';

  @override
  String get startDiary => 'ਮੇਰੀ ਡਾਇਰੀ ਸ਼ੁਰੂ ਕਰੋ';

  @override
  String get quickMatchOffer => 'ਫ਼ੋਟੋ ਤੋਂ ਪਕਵਾਨ, ਬਿਨਾਂ ਇੰਟਰਨੈੱਟ';

  @override
  String get quickMatchOn => 'ਤਿਆਰ ਹੈ, ਬਿਨਾਂ ਇੰਟਰਨੈੱਟ ਚੱਲਦੀ ਹੈ';

  @override
  String get quickMatchStopped => 'ਪੂਰਾ ਨਹੀਂ ਹੋਇਆ';

  @override
  String downloadSize(int mb) {
    return '$mb MB ਡਾਊਨਲੋਡ ਕਰੋ';
  }

  @override
  String get continueDownload => 'ਡਾਊਨਲੋਡ ਜਾਰੀ ਰੱਖੋ';

  @override
  String get quickMatchRemoveTitle => 'ਝਟਪਟ ਪਛਾਣ ਹਟਾਉਣੀ ਹੈ?';

  @override
  String quickMatchRemoveBody(int mb) {
    return 'ਇਸ ਨੂੰ ਦੁਬਾਰਾ ਵਰਤਣ ਲਈ ਤੁਹਾਨੂੰ $mb MB ਮੁੜ ਡਾਊਨਲੋਡ ਕਰਨੇ ਪੈਣਗੇ।';
  }

  @override
  String get whatDidYouEat => 'ਤੁਸੀਂ ਕੀ ਖਾਧਾ?';

  @override
  String get typeHint => 'ਜਾਂ ਲਿਖੋ, ਜਿਵੇਂ 3 ਡੋਸੇ ਤੇ ਚਟਣੀ';

  @override
  String get speakReady => 'ਟੈਪ ਕਰੋ ਅਤੇ ਬੋਲੋ';

  @override
  String get speakReadyNote => 'ਆਪਣੀ ਭਾਸ਼ਾ ਵਿੱਚ ਦੱਸੋ ਕਿ ਤੁਸੀਂ ਕੀ ਖਾਧਾ';

  @override
  String secondsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਸਕਿੰਟ ਬਾਕੀ',
      one: '$count ਸਕਿੰਟ ਬਾਕੀ',
    );
    return '$_temp0';
  }

  @override
  String get writingDown => 'ਲਿਖ ਰਹੇ ਹਾਂ';

  @override
  String get speakInstead => 'ਲਿਖਣ ਦੀ ਥਾਂ ਬੋਲੋ';

  @override
  String get speakSetUp => 'ਆਪਣਾ ਖਾਣਾ ਬੋਲ ਕੇ ਦੱਸੋ';

  @override
  String get speakAgain => 'ਦੁਬਾਰਾ ਬੋਲੋ';

  @override
  String get noMicrophone => 'ਮਾਈਕ੍ਰੋਫ਼ੋਨ ਬੰਦ ਹੈ';

  @override
  String get photoTipTitle => 'ਪੂਰੀ ਪਲੇਟ ਫ਼ੋਟੋ ਵਿੱਚ ਲਿਆਓ';

  @override
  String get photoLoading => 'ਤਿਆਰ ਹੋ ਰਹੀ ਹੈ';

  @override
  String get otherPhoto => 'ਕੋਈ ਹੋਰ ਫ਼ੋਟੋ ਚੁਣੋ';

  @override
  String get newPhoto => 'ਨਵੀਂ ਫ਼ੋਟੋ ਖਿੱਚੋ';

  @override
  String get photoReaders => 'ਤੁਹਾਡੀ ਫ਼ੋਟੋ ਕੌਣ ਪੜ੍ਹੇ?';

  @override
  String get photoAi => 'ਕੋਈ AI ਕੰਪਨੀ';

  @override
  String get photoAiNote =>
      'ਹਰ ਚੀਜ਼ ਅਤੇ ਉਸ ਦੀ ਮਾਤਰਾ ਲੱਭਦੀ ਹੈ। ਤੁਹਾਡੀ ਆਪਣੀ ਕੁੰਜੀ ਚਾਹੀਦੀ ਹੈ।';

  @override
  String get searchTheFood => 'ਚੀਜ਼ਾਂ ਖੋਜੋ';

  @override
  String get noneOfThese => 'ਇਨ੍ਹਾਂ ਵਿੱਚੋਂ ਕੋਈ ਨਹੀਂ? ਖੋਜੋ';

  @override
  String get noFoodTitle => 'ਖਾਣ ਵਾਲੀ ਕੋਈ ਚੀਜ਼ ਨਹੀਂ ਮਿਲੀ';

  @override
  String get cameraClosed => 'ਕੈਮਰਾ ਨਹੀਂ ਖੁੱਲ੍ਹਿਆ';

  @override
  String get lookingUp => 'ਖੋਜ ਰਹੇ ਹਾਂ';

  @override
  String get chooseAmount => 'ਮਾਤਰਾ ਚੁਣੋ';

  @override
  String get cameraStarting => 'ਕੈਮਰਾ ਚਾਲੂ ਹੋ ਰਿਹਾ ਹੈ';

  @override
  String get scannerDenied =>
      'CaloLens ਨੂੰ ਕੈਮਰਾ ਵਰਤਣ ਦੀ ਇਜਾਜ਼ਤ ਨਹੀਂ ਹੈ। ਫ਼ੋਨ ਦੀਆਂ ਸੈਟਿੰਗਾਂ ਵਿੱਚ ਇਜਾਜ਼ਤ ਦਿਓ, ਜਾਂ ਨੰਬਰ ਲਿਖੋ।';

  @override
  String get scannerFailed => 'ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ, ਜਾਂ ਨੰਬਰ ਲਿਖੋ।';

  @override
  String get lightOn => 'ਲਾਈਟ ਜਗਾਓ';

  @override
  String get lightOff => 'ਲਾਈਟ ਬੰਦ ਕਰੋ';

  @override
  String get barcodeDigits => '8 ਤੋਂ 14 ਅੰਕ';

  @override
  String get barcodeOffTitle => 'ਆਨਲਾਈਨ ਖੋਜ ਬੰਦ ਹੈ';

  @override
  String get barcodeTurnOn => 'ਚਾਲੂ ਕਰੋ ਅਤੇ ਖੋਜੋ';

  @override
  String get failedKey => 'ਕੁੰਜੀ ਕੰਮ ਨਹੀਂ ਕਰਦੀ';

  @override
  String get failedCredit => 'ਕ੍ਰੈਡਿਟ ਖਤਮ';

  @override
  String get failedBusy => 'ਬਹੁਤ ਜ਼ਿਆਦਾ ਬੇਨਤੀਆਂ';

  @override
  String get failedModel => 'ਅਣਜਾਣ ਮਾਡਲ';

  @override
  String get failedNetwork => 'ਕਨੈਕਸ਼ਨ ਨਹੀਂ ਹੈ';

  @override
  String get failedSlow => 'ਬਹੁਤ ਦੇਰ ਲੱਗ ਗਈ';

  @override
  String get failedSpeech => 'ਕੋਈ ਸ਼ਬਦ ਸੁਣਾਈ ਨਹੀਂ ਦਿੱਤਾ';

  @override
  String get failedOther => 'ਇਹ ਨਹੀਂ ਹੋ ਸਕਿਆ';

  @override
  String quickMatchNote(int mb) {
    return 'ਬਿਨਾਂ AI ਅਤੇ ਬਿਨਾਂ ਇੰਟਰਨੈੱਟ, ਇਸੇ ਫ਼ੋਨ ’ਤੇ ਪਕਵਾਨ ਸੁਝਾਉਂਦੀ ਹੈ। $mb MB।';
  }

  @override
  String get quickMatchLooking => 'ਇਸੇ ਫ਼ੋਨ ’ਤੇ ਲੱਭ ਰਹੇ ਹਾਂ';

  @override
  String get kcalInMeal => 'kcal ਇਸ ਖਾਣੇ ਵਿੱਚ';

  @override
  String foodsInMeal(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ਚੀਜ਼ਾਂ ਇਸ ਖਾਣੇ ਵਿੱਚ',
      one: 'ਚੀਜ਼ ਇਸ ਖਾਣੇ ਵਿੱਚ',
    );
    return '$_temp0';
  }

  @override
  String get foods => 'ਚੀਜ਼ਾਂ';

  @override
  String get mealNotSaved => 'ਖਾਣਾ ਸੇਵ ਨਹੀਂ ਹੋਇਆ';

  @override
  String get changesNotSaved => 'ਤਬਦੀਲੀਆਂ ਸੇਵ ਨਹੀਂ ਹੋਈਆਂ';

  @override
  String get saveFailed => 'ਖਾਣਾ ਸੇਵ ਨਹੀਂ ਹੋਇਆ। ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ।';

  @override
  String fatNote(String level) {
    return 'ਤੇਲ ਜਾਂ ਘਿਓ: $level';
  }

  @override
  String ourGuess(String amount) {
    return 'ਸਾਡਾ ਅੰਦਾਜ਼ਾ: $amount';
  }

  @override
  String get otherAmount => 'ਹੋਰ';

  @override
  String get noFoodsLeft => 'ਇਹ ਖਾਣਾ ਖਾਲੀ ਹੈ। ਸੇਵ ਕਰਨ ਲਈ ਕੋਈ ਚੀਜ਼ ਜੋੜੋ।';

  @override
  String get searchFood => 'ਇਸ ਨੂੰ ਖੋਜੋ';

  @override
  String kcalFrom(String foods) {
    return 'kcal, ਇਨ੍ਹਾਂ ਤੋਂ: $foods';
  }

  @override
  String leftToday(String kcal) {
    return 'ਅੱਜ $kcal kcal ਬਾਕੀ';
  }

  @override
  String noSummary(String reason) {
    return 'ਇਸ ਵਾਰ ਕੋਈ ਸਾਰ ਨਹੀਂ। $reason';
  }

  @override
  String get stopReading => 'ਪੜ੍ਹਨਾ ਬੰਦ ਕਰੋ';

  @override
  String get kcalUnit => 'kcal';

  @override
  String get searchAnyLanguage => 'ਕੋਈ ਵੀ ਚੀਜ਼, ਕੋਈ ਵੀ ਭਾਸ਼ਾ';

  @override
  String get searchAnyLanguageBody =>
      'ਖੋਜ ਬਿਨਾਂ ਇੰਟਰਨੈੱਟ ਚੱਲਦੀ ਹੈ। ਕੋਈ ਇੱਕ ਅਜ਼ਮਾਓ:';

  @override
  String get tryEnglish => 'idli';

  @override
  String get tryMalayalam => 'ചോറ്';

  @override
  String get tryHindi => 'दाल';

  @override
  String get noResultsBody =>
      'ਘੱਟ ਅੱਖਰ ਜਾਂ ਵੱਖਰੇ ਸ਼ਬਦ-ਜੋੜ ਅਜ਼ਮਾਓ। ਜਾਂ ਇਸ ਨੂੰ ਇੱਕ ਵਾਰ ਜੋੜੋ, ਅਗਲੀ ਵਾਰ ਇਹ ਇੱਥੇ ਮਿਲ ਜਾਵੇਗੀ।';

  @override
  String get dishesNote =>
      'ਪਕਵਾਨ ਸਾਡੀਆਂ ਆਪਣੀਆਂ ਰੈਸਿਪੀਆਂ ਤੋਂ ਹਨ, ਜੋ ਅਜੇ ਖਰੜੇ ਹਨ। ਬੁਨਿਆਦੀ ਚੀਜ਼ਾਂ USDA ਅਤੇ ਯੂਕੇ ਤੋਂ ਹਨ।';

  @override
  String get tagYours => 'ਤੁਹਾਡੀ';

  @override
  String editNamed(String food) {
    return '$food ਸੋਧੋ';
  }

  @override
  String get chosenFoods => 'ਚੁਣੀਆਂ ਚੀਜ਼ਾਂ';

  @override
  String get showChosen => 'ਚੁਣੀਆਂ ਚੀਜ਼ਾਂ ਦਿਖਾਓ';

  @override
  String takenOut(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਚੀਜ਼ਾਂ ਕੱਢੀਆਂ ਗਈਆਂ',
      one: '$count ਚੀਜ਼ ਕੱਢੀ ਗਈ',
    );
    return '$_temp0';
  }

  @override
  String get newFood => 'ਨਵੀਂ ਚੀਜ਼';

  @override
  String get saveFood => 'ਚੀਜ਼ ਸੇਵ ਕਰੋ';

  @override
  String get foodDeleted => 'ਚੀਜ਼ ਮਿਟਾਈ ਗਈ। ਦਰਜ ਕੀਤੇ ਖਾਣੇ ਬਣੇ ਰਹਿਣਗੇ।';

  @override
  String get nameNeeded => 'ਚੀਜ਼ ਨੂੰ ਕੋਈ ਨਾਂ ਦਿਓ।';

  @override
  String get kcalNeeded => 'kcal ਲਿਖੋ।';

  @override
  String get energyIn => 'ਇਸ ਮਾਤਰਾ ਵਿੱਚ ਊਰਜਾ';

  @override
  String get hundredGrams => '100 g';

  @override
  String oneOf(String unit) {
    return '1 $unit';
  }

  @override
  String oneWeighs(String unit) {
    return '1 $unit ਦਾ ਭਾਰ';
  }

  @override
  String get usualWeight => 'ਇਹ ਆਮ ਭਾਰ ਹੈ। ਜੇ ਤੁਹਾਡਾ ਵੱਖਰਾ ਹੈ ਤਾਂ ਇਸ ਨੂੰ ਬਦਲੋ।';

  @override
  String get energyWorkedOut => 'ਪ੍ਰੋਟੀਨ, ਕਾਰਬਜ਼ ਅਤੇ ਫ਼ੈਟ ਤੋਂ ਹਿਸਾਬ ਲਗਾਇਆ';

  @override
  String kcalTooHigh(String grams, String max) {
    return '$grams g ਖਾਣੇ ਵਿੱਚ ਵੱਧ ਤੋਂ ਵੱਧ $max kcal ਹੁੰਦੀਆਂ ਹਨ।';
  }

  @override
  String isForOne(String unit) {
    return 'ਇਹ 1 $unit ਲਈ ਹੈ';
  }

  @override
  String get macros => 'ਪ੍ਰੋਟੀਨ, ਕਾਰਬਜ਼ ਅਤੇ ਫ਼ੈਟ';

  @override
  String get optional => 'ਮਰਜ਼ੀ ਹੋਵੇ ਤਾਂ';

  @override
  String macrosAddUp(String kcal, String typed) {
    return 'ਇਨ੍ਹਾਂ ਦਾ ਜੋੜ ਲਗਭਗ $kcal kcal ਬਣਦਾ ਹੈ, $typed ਨਹੀਂ।';
  }

  @override
  String useKcal(String kcal) {
    return '$kcal kcal ਵਰਤੋ';
  }

  @override
  String get brandAndMeasure => 'ਬ੍ਰਾਂਡ ਅਤੇ ਮਾਪ';

  @override
  String get brand => 'ਬ੍ਰਾਂਡ';

  @override
  String get trendsAverage => 'kcal ਰੋਜ਼, ਔਸਤਨ';

  @override
  String get trendsTodayOnly => 'kcal ਅੱਜ ਹੁਣ ਤੱਕ';

  @override
  String trendsOneDay(String day) {
    return 'kcal, $day';
  }

  @override
  String nearGoal(String goal) {
    return 'ਤੁਹਾਡੇ $goal ਦੇ ਟੀਚੇ ਦੇ ਨੇੜੇ।';
  }

  @override
  String underGoal(String kcal, String goal) {
    return 'ਤੁਹਾਡੇ $goal ਦੇ ਟੀਚੇ ਤੋਂ $kcal kcal ਘੱਟ।';
  }

  @override
  String overGoal(String kcal, String goal) {
    return 'ਤੁਹਾਡੇ $goal ਦੇ ਟੀਚੇ ਤੋਂ $kcal kcal ਵੱਧ।';
  }

  @override
  String betweenDays(String low, String high) {
    return 'ਦਿਨ ਦੇ ਹਿਸਾਬ ਨਾਲ $low ਤੋਂ $high kcal ਤੱਕ।';
  }

  @override
  String get averageSoon => 'ਤੁਹਾਡੀ ਔਸਤ ਪਹਿਲੇ ਪੂਰੇ ਦਿਨ ਤੋਂ ਬਾਅਦ ਦਿਸੇਗੀ।';

  @override
  String fromFullDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਪੂਰੇ ਦਿਨਾਂ ਤੋਂ।',
      one: '$count ਪੂਰੇ ਦਿਨ ਤੋਂ।',
    );
    return '$_temp0';
  }

  @override
  String get todayLater => 'ਅੱਜ ਦਾ ਦਿਨ ਪੂਰਾ ਹੋਣ ਤੋਂ ਬਾਅਦ ਗਿਣਿਆ ਜਾਵੇਗਾ।';

  @override
  String factsSoon(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ਖਾਸ ਗੱਲਾਂ ਵੇਖਣ ਲਈ $count ਹੋਰ ਦਿਨ ਖਾਣਾ ਦਰਜ ਕਰੋ।',
      one: 'ਖਾਸ ਗੱਲਾਂ ਵੇਖਣ ਲਈ $count ਹੋਰ ਦਿਨ ਖਾਣਾ ਦਰਜ ਕਰੋ।',
    );
    return '$_temp0';
  }

  @override
  String factTarget(int hit, int days) {
    return '$days ਵਿੱਚੋਂ $hit ਦਿਨ ਟੀਚੇ ’ਤੇ';
  }

  @override
  String factTargetNote(String goal) {
    return '$goal ਤੋਂ 10% ਤੱਕ ਵੱਧ ਜਾਂ ਘੱਟ';
  }

  @override
  String factMore(String kcal) {
    return 'ਰੋਜ਼ $kcal kcal ਵੱਧ';
  }

  @override
  String factLess(String kcal) {
    return 'ਰੋਜ਼ $kcal kcal ਘੱਟ';
  }

  @override
  String factThanBefore(int count) {
    return 'ਉਸ ਤੋਂ ਪਹਿਲੇ $count ਦਿਨਾਂ ਦੇ ਮੁਕਾਬਲੇ';
  }

  @override
  String get factSame => 'ਲਗਭਗ ਓਨੀ ਹੀ ਊਰਜਾ';

  @override
  String factAsBefore(int count) {
    return 'ਜਿੰਨੀ ਉਸ ਤੋਂ ਪਹਿਲੇ $count ਦਿਨਾਂ ਵਿੱਚ ਸੀ';
  }

  @override
  String factWeekendMore(String kcal) {
    return 'ਵੀਕਐਂਡ ’ਤੇ $kcal kcal ਵੱਧ';
  }

  @override
  String factWeekendLess(String kcal) {
    return 'ਵੀਕਐਂਡ ’ਤੇ $kcal kcal ਘੱਟ';
  }

  @override
  String get factWeekendNote => 'ਹਫ਼ਤੇ ਦੇ ਬਾਕੀ ਦਿਨਾਂ ਦੇ ਮੁਕਾਬਲੇ';

  @override
  String factHighest(String day) {
    return 'ਸਭ ਤੋਂ ਵੱਧ: $day';
  }

  @override
  String get factHighestToday => 'ਸਭ ਤੋਂ ਵੱਧ: ਅੱਜ';

  @override
  String factProtein(String grams) {
    return 'ਰੋਜ਼ $grams g ਪ੍ਰੋਟੀਨ';
  }

  @override
  String factProteinShort(String grams) {
    return '$grams g ਘੱਟ';
  }

  @override
  String get factProteinNear => 'ਤੁਹਾਡੇ ਟੀਚੇ ਦੇ ਨੇੜੇ';

  @override
  String get factProteinReached => 'ਟੀਚਾ ਪੂਰਾ ਹੋਇਆ';

  @override
  String get touchBar => 'ਕਿਸੇ ਦਿਨ ਬਾਰੇ ਵੇਖਣ ਲਈ ਉਸ ਦੀ ਬਾਰ ਨੂੰ ਛੂਹੋ';

  @override
  String get notLogged => 'ਦਰਜ ਨਹੀਂ';

  @override
  String get todaySoFar => 'ਅੱਜ ਹੁਣ ਤੱਕ';

  @override
  String get goalWord => 'ਟੀਚਾ';

  @override
  String get averageWord => 'ਔਸਤ';

  @override
  String openDay(String day) {
    return '$day ਖੋਲ੍ਹੋ';
  }

  @override
  String barsWords(int days, String said, int empty) {
    String _temp0 = intl.Intl.pluralLogic(
      empty,
      locale: localeName,
      other: '$empty ਦਿਨ ਕੁਝ ਦਰਜ ਨਹੀਂ ਹੈ।',
      one: '$empty ਦਿਨ ਕੁਝ ਦਰਜ ਨਹੀਂ ਹੈ।',
      zero: 'ਹਰ ਦਿਨ ਕੁਝ ਦਰਜ ਹੈ।',
    );
    return '$days ਦਿਨਾਂ ਦਾ ਬਾਰ ਚਾਰਟ। $said। $_temp0';
  }

  @override
  String get averageDay => 'ਇੱਕ ਔਸਤ ਦਿਨ';

  @override
  String get macroShare =>
      'ਹਰ ਕਾਰਡ ਓਨਾ ਭਰਦਾ ਹੈ ਜਿੰਨਾ ਤੁਹਾਡੀ ਊਰਜਾ ਵਿੱਚ ਉਸ ਦਾ ਹਿੱਸਾ ਹੈ।';

  @override
  String daysWithMeals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ਦਿਨ ਖਾਣਾ ਦਰਜ ਹੋਇਆ',
      one: 'ਦਿਨ ਖਾਣਾ ਦਰਜ ਹੋਇਆ',
    );
    return '$_temp0';
  }

  @override
  String ofLastDays(int count) {
    return 'ਪਿਛਲੇ $count ਦਿਨਾਂ ਵਿੱਚੋਂ।';
  }

  @override
  String factInARow(int count) {
    return 'ਲਗਾਤਾਰ $count ਦਿਨ ਖਾਣਾ ਦਰਜ';
  }

  @override
  String get upToToday => 'ਅੱਜ ਤੱਕ';

  @override
  String get upToYesterday => 'ਕੱਲ੍ਹ ਤੱਕ';

  @override
  String factMost(String meal) {
    return 'ਸਭ ਤੋਂ ਵੱਧ ਦਰਜ: $meal';
  }

  @override
  String onDays(int count) {
    return '$count ਦਿਨ';
  }

  @override
  String mealCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਖਾਣੇ',
      one: '$count ਖਾਣਾ',
    );
    return '$_temp0';
  }

  @override
  String get trendsEmptyTitle => 'ਇੱਥੇ ਦਿਸੇਗਾ ਤੁਹਾਡਾ ਹਫ਼ਤਾ';

  @override
  String get lookBack => 'ਹੋਰ ਪਿੱਛੇ ਵੇਖੋ, ਜਾਂ ਕੋਈ ਖਾਣਾ ਦਰਜ ਕਰੋ।';

  @override
  String get highestWord => 'ਸਭ ਤੋਂ ਵੱਧ ਵਾਲਾ ਦਿਨ';

  @override
  String get logMeal => 'ਖਾਣਾ ਦਰਜ ਕਰੋ';

  @override
  String nothingInDays(int count) {
    return 'ਪਿਛਲੇ $count ਦਿਨਾਂ ਵਿੱਚ ਕੁਝ ਨਹੀਂ';
  }

  @override
  String showDays(int count) {
    return '$count ਦਿਨ ਦਿਖਾਓ';
  }

  @override
  String get trendsFailed =>
      'ਤੁਹਾਡੇ ਦਿਨ ਲੋਡ ਨਹੀਂ ਹੋਏ। ਤੁਹਾਡੀ ਡਾਇਰੀ ਵਿੱਚ ਕੁਝ ਨਹੀਂ ਬਦਲਿਆ।';

  @override
  String get weightFailed => 'ਤੁਹਾਡਾ ਭਾਰ ਲੋਡ ਨਹੀਂ ਹੋਇਆ।';

  @override
  String get weightFirst => 'ਆਪਣਾ ਭਾਰ ਜੋੜੋ';

  @override
  String get weightFirstNote => 'ਵੇਖੋ ਸਮੇਂ ਨਾਲ ਇਹ ਕਿਵੇਂ ਬਦਲਦਾ ਹੈ';

  @override
  String weightLess(String weight, String day) {
    return '$day ਦੇ ਮੁਕਾਬਲੇ $weight ਘੱਟ';
  }

  @override
  String weightMore(String weight, String day) {
    return '$day ਦੇ ਮੁਕਾਬਲੇ $weight ਵੱਧ';
  }

  @override
  String weightSame(String day) {
    return 'ਲਗਭਗ $day ਜਿੰਨਾ ਹੀ';
  }

  @override
  String get weightNow => 'ਅੱਜ ਦਾ ਭਾਰ';

  @override
  String get weightChangeToday => 'ਅੱਜ ਦਾ ਭਾਰ ਬਦਲੋ';

  @override
  String get weightSaved => 'ਭਾਰ ਸੇਵ ਹੋ ਗਿਆ';

  @override
  String get weightDeleted => 'ਭਾਰ ਮਿਟਾਇਆ ਗਿਆ';

  @override
  String weightDelete(String day) {
    return '$day ਦਾ ਭਾਰ ਮਿਟਾਓ';
  }

  @override
  String weightWords(int count, String low, String high) {
    return 'ਤੁਹਾਡੇ ਭਾਰ ਦਾ ਲਾਈਨ ਚਾਰਟ। $low ਤੋਂ $high ਤੱਕ, ਕੁੱਲ ਐਂਟਰੀਆਂ: $count।';
  }

  @override
  String get goalNotSet => 'ਅਜੇ ਤੈਅ ਨਹੀਂ';

  @override
  String get goalIs => 'ਮੇਰਾ ਰੋਜ਼ਾਨਾ ਟੀਚਾ, kcal ਵਿੱਚ';

  @override
  String get goalExample => 'ਇੱਕ ਉਦਾਹਰਨ, ਰੋਜ਼ ਦੀਆਂ kcal';

  @override
  String get goalExampleNote => 'ਹੇਠਾਂ ਆਪਣੀ ਉਮਰ, ਕੱਦ ਅਤੇ ਭਾਰ ਭਰੋ।';

  @override
  String get goalExampleOwn => 'ਜੋ ਨੰਬਰ ਤੁਸੀਂ ਵਰਤਣਾ ਚਾਹੁੰਦੇ ਹੋ, ਉਹ ਭਰੋ।';

  @override
  String get goalOwnNote => 'ਇਹ ਨੰਬਰ ਤੁਸੀਂ ਖੁਦ ਚੁਣਿਆ ਹੈ।';

  @override
  String get goalSplit =>
      'ਇੱਕ ਸੰਤੁਲਿਤ ਦਿਨ: 20% ਊਰਜਾ ਪ੍ਰੋਟੀਨ ਤੋਂ, 50% ਕਾਰਬਜ਼ ਤੋਂ, 30% ਫ਼ੈਟ ਤੋਂ।';

  @override
  String get forAdults => 'ਇਹ ਕੈਲਕੁਲੇਟਰ ਬਾਲਗਾਂ ਲਈ ਹੈ';

  @override
  String get aboutMe => 'ਮੇਰੇ ਬਾਰੇ';

  @override
  String get unitYears => 'ਸਾਲ';

  @override
  String get unitKcal => 'kcal ਰੋਜ਼';

  @override
  String unitHeight(String feet, String inches) {
    return 'cm ($feet ft $inches in)';
  }

  @override
  String get typeYours => 'ਆਪਣਾ ਇੱਥੇ ਭਰੋ।';

  @override
  String typeBetween(String min, String max) {
    return '$min ਤੋਂ $max ਤੱਕ ਦਾ ਨੰਬਰ ਵਰਤੋ।';
  }

  @override
  String get aimLose => 'ਘਟਾਉਣਾ';

  @override
  String get aimKeep => 'ਇੰਨਾ ਹੀ';

  @override
  String get aimGain => 'ਵਧਾਉਣਾ';

  @override
  String goalSaved(String kcal) {
    return 'ਤੁਹਾਡਾ ਟੀਚਾ ਰੋਜ਼ $kcal kcal ਹੈ';
  }

  @override
  String get removeGoal => 'ਟੀਚਾ ਹਟਾਓ';

  @override
  String get goalRemoved => 'ਟੀਚਾ ਹਟਾਇਆ ਗਿਆ';

  @override
  String get backupNote => 'ਆਪਣੀ ਡਾਇਰੀ ਫ਼ਾਈਲ ਵਿੱਚ ਸੇਵ ਕਰੋ, ਜਾਂ ਵਾਪਸ ਲਿਆਓ';

  @override
  String get backupSave => 'ਸੇਵ ਕਰੋ';

  @override
  String get backupRestore => 'ਰੀਸਟੋਰ ਕਰੋ';

  @override
  String get backupHolds => 'ਫ਼ਾਈਲ ਵਿੱਚ ਹੈ';

  @override
  String get backupHoldsList => 'ਡਾਇਰੀ ਅਤੇ ਚੀਜ਼ਾਂ\nਟੀਚਾ ਅਤੇ ਭਾਰ\nਸੈਟਿੰਗਾਂ';

  @override
  String get backupLeavesOut => 'ਸ਼ਾਮਲ ਨਹੀਂ';

  @override
  String get backupLeavesOutList => 'API ਕੁੰਜੀਆਂ\nAI ਹਿਸਟਰੀ';

  @override
  String get restoreIntro =>
      'ਬੈਕਅੱਪ ਤੁਹਾਡੀ ਡਾਇਰੀ ਵਿੱਚ ਜੋੜਿਆ ਜਾਂਦਾ ਹੈ। ਕੁਝ ਵੀ ਮਿਟਾਇਆ ਨਹੀਂ ਜਾਂਦਾ।';

  @override
  String get restoreAdds => 'ਜੁੜੇਗਾ';

  @override
  String get restoreAddsList => 'ਖਾਣੇ ਅਤੇ ਚੀਜ਼ਾਂ\nਟੀਚੇ ਅਤੇ ਭਾਰ';

  @override
  String get restoreKeeps => 'ਬਣਿਆ ਰਹੇਗਾ';

  @override
  String get restoreKeepsList =>
      'ਤੁਹਾਡੇ ਨਵੇਂ ਖਾਣੇ\nਤੁਹਾਡੀਆਂ API ਕੁੰਜੀਆਂ\nਤੁਹਾਡੀਆਂ ਫ਼ੋਟੋਆਂ';

  @override
  String get chooseBackup => 'ਫ਼ਾਈਲ ਚੁਣੋ';

  @override
  String get chooseOtherBackup => 'ਕੋਈ ਹੋਰ ਫ਼ਾਈਲ ਚੁਣਨ ਲਈ ਟੈਪ ਕਰੋ';

  @override
  String get passphraseRepeat =>
      'ਇਸ ਨੂੰ ਦੂਜੀ ਵਾਰ ਲਿਖੋ, ਜਾਂ ਜਾਂਚਣ ਲਈ ਅੱਖ ’ਤੇ ਟੈਪ ਕਰੋ।';

  @override
  String passphraseHint(int count) {
    return '$count ਜਾਂ ਵੱਧ ਅੱਖਰ। ਇੱਕ ਛੋਟਾ ਵਾਕ ਵਧੀਆ ਰਹਿੰਦਾ ਹੈ।';
  }

  @override
  String passphraseLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਹੋਰ ਅੱਖਰ',
      one: '$count ਹੋਰ ਅੱਖਰ',
    );
    return '$_temp0';
  }

  @override
  String get passphraseGood =>
      'ਲੰਬਾਈ ਕਾਫ਼ੀ ਹੈ। ਹੋਰ ਲੰਬਾ ਹੋਵੇ ਤਾਂ ਵੱਧ ਸੁਰੱਖਿਅਤ ਹੈ।';

  @override
  String get backupLocking => 'ਲਾਕ ਹੋ ਰਿਹਾ ਹੈ';

  @override
  String get backupOpening => 'ਖੁੱਲ੍ਹ ਰਿਹਾ ਹੈ';

  @override
  String get backupIs => 'ਤੁਹਾਡਾ ਬੈਕਅੱਪ';

  @override
  String get backupSavedWord => 'ਸੇਵ ਹੋ ਗਿਆ';

  @override
  String backupSavedNote(String file) {
    return '$file\nਫ਼ਾਈਲ ਅਤੇ ਇਸ ਦੇ ਪਾਸਫ਼ਰੇਜ਼ ਨੂੰ ਦੋ ਵੱਖ-ਵੱਖ ਸੁਰੱਖਿਅਤ ਥਾਵਾਂ ’ਤੇ ਰੱਖੋ।';
  }

  @override
  String mealsRestored(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ਖਾਣੇ ਰੀਸਟੋਰ ਹੋਏ',
      one: 'ਖਾਣਾ ਰੀਸਟੋਰ ਹੋਇਆ',
    );
    return '$_temp0';
  }

  @override
  String get backupNothingNew =>
      'ਇਸ ਬੈਕਅੱਪ ਦਾ ਹਰ ਖਾਣਾ ਅਤੇ ਹਰ ਚੀਜ਼ ਤੁਹਾਡੀ ਡਾਇਰੀ ਵਿੱਚ ਪਹਿਲਾਂ ਹੀ ਸੀ।';

  @override
  String backupUpToDate(int foods) {
    String _temp0 = intl.Intl.pluralLogic(
      foods,
      locale: localeName,
      other: ', ਤੁਹਾਡੀਆਂ ਆਪਣੀਆਂ $foods ਚੀਜ਼ਾਂ ਸਮੇਤ',
      one: ', ਤੁਹਾਡੀ ਆਪਣੀ $foods ਚੀਜ਼ ਸਮੇਤ',
      zero: '',
    );
    return 'ਤੁਹਾਡੀ ਡਾਇਰੀ ਅੱਪ ਟੂ ਡੇਟ ਹੈ$_temp0।';
  }

  @override
  String get aiSummariesOffline =>
      'ਜਦੋਂ ਤੁਸੀਂ ਚੁਣੋਗੇ ਕਿ ਸਾਰ ਕੌਣ ਲਿਖੇ, ਉਦੋਂ ਸ਼ੁਰੂ ਹੋਣਗੇ';

  @override
  String get foodISeeMostNote => 'ਖੋਜਣ ਵੇਲੇ ਇਹ ਪਕਵਾਨ ਪਹਿਲਾਂ ਆਉਂਦੇ ਹਨ।';

  @override
  String get aiActivityNote => 'ਹਰ ਬੇਨਤੀ, ਅਤੇ Sarvam AI ਲਈ ਅੰਦਾਜ਼ਨ ਖਰਚਾ';

  @override
  String get requestsSoFar => 'ਇਸ ਸੂਚੀ ਵਿੱਚ AI ਬੇਨਤੀਆਂ';

  @override
  String get costSoFar => 'ਇਨ੍ਹਾਂ ਬੇਨਤੀਆਂ ਦਾ ਅੰਦਾਜ਼ਨ ਖਰਚਾ';

  @override
  String rupees(String amount) {
    return '₹$amount';
  }

  @override
  String get costNote =>
      'ਸਿਰਫ਼ Sarvam, ਟੈਕਸ ਤੋਂ ਪਹਿਲਾਂ, ਇਸ ਦੀਆਂ ਦਸੰਬਰ 2026 ਦੀਆਂ ਕੀਮਤਾਂ ਦੇ ਹਿਸਾਬ ਨਾਲ। ਅਸਲ ਖਰਚਾ ਤੁਹਾਡੇ Sarvam ਖਾਤੇ ਵਿੱਚ ਦਿਸਦਾ ਹੈ।';

  @override
  String get showOlder => 'ਪੁਰਾਣੀਆਂ ਬੇਨਤੀਆਂ ਦਿਖਾਓ';

  @override
  String get historyDeleted => 'ਹਿਸਟਰੀ ਮਿਟਾਈ ਗਈ';

  @override
  String get historyFailed => 'ਸੂਚੀ ਪੜ੍ਹੀ ਨਹੀਂ ਜਾ ਸਕੀ।';

  @override
  String get sourcesIntro => 'ਅੰਕੜੇ ਕਿੱਥੋਂ ਆਉਂਦੇ ਹਨ, ਅਤੇ ਉਹ ਕਿੰਨੇ ਪੱਕੇ ਹਨ।';

  @override
  String get barcodeFoundNote => 'ਮਿਲ ਗਿਆ। ਮਾਤਰਾ ਚੁਣਨ ਲਈ ਟੈਪ ਕਰੋ।';

  @override
  String goalMacros(String protein, String carbs, String fat) {
    return '$protein g ਪ੍ਰੋਟੀਨ, $carbs g ਕਾਰਬਜ਼, $fat g ਫ਼ੈਟ';
  }

  @override
  String quickMatchAskTitle(int mb) {
    return '$mb MB ਡਾਊਨਲੋਡ ਕਰਨੇ ਹਨ?';
  }

  @override
  String get download => 'ਡਾਊਨਲੋਡ ਕਰੋ';

  @override
  String get openingDiary => 'ਤੁਹਾਡੀ ਡਾਇਰੀ ਖੁੱਲ੍ਹ ਰਹੀ ਹੈ';

  @override
  String get startFailedAgain =>
      'ਫ਼ੋਨ ਰੀਸਟਾਰਟ ਕਰੋ, ਫਿਰ ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ। ਤੁਹਾਡੀ ਡਾਇਰੀ ਦੀ ਫ਼ਾਈਲ ਵਿੱਚ ਕੁਝ ਨਹੀਂ ਬਦਲਿਆ।';

  @override
  String get foodGone => 'ਇਹ ਚੀਜ਼ ਹੁਣ ਤੁਹਾਡੇ ਫ਼ੋਨ ’ਤੇ ਨਹੀਂ ਹੈ।';

  @override
  String get goBack => 'ਵਾਪਸ ਜਾਓ';

  @override
  String get checkServerAndUse => 'ਸਰਵਰ ਜਾਂਚੋ ਅਤੇ ਵਰਤੋ';

  @override
  String get checkingServer => 'ਸਰਵਰ ਜਾਂਚਿਆ ਜਾ ਰਿਹਾ ਹੈ';

  @override
  String get serverKeyStored =>
      'ਸਿਰਫ਼ ਉਦੋਂ, ਜਦੋਂ ਤੁਹਾਡਾ ਸਰਵਰ ਕੁੰਜੀ ਮੰਗੇ। ਇਸ ਫ਼ੋਨ ਦੀ ਸੁਰੱਖਿਅਤ ਸਟੋਰੇਜ ਵਿੱਚ ਰੱਖੀ ਜਾਂਦੀ ਹੈ।';

  @override
  String get removeServer => 'ਇਹ ਸਰਵਰ ਹਟਾਓ';

  @override
  String get serverRemoved => 'ਸਰਵਰ ਇਸ ਫ਼ੋਨ ਤੋਂ ਹਟਾਇਆ ਗਿਆ';

  @override
  String get adultConfirmed => 'ਤੁਹਾਡੀ ਉਮਰ 18 ਸਾਲ ਜਾਂ ਇਸ ਤੋਂ ਵੱਧ ਹੈ';

  @override
  String consented(String provider) {
    return 'ਤੁਸੀਂ ਇਹ ਡਾਟਾ $provider ਨੂੰ ਭੇਜਣ ਲਈ ਸਹਿਮਤੀ ਦਿੱਤੀ ਹੈ';
  }

  @override
  String get quickMatchDamaged =>
      'ਫ਼ਾਈਲ ਖਰਾਬ ਹੋ ਕੇ ਪਹੁੰਚੀ। ਇਸ ਨੂੰ ਦੁਬਾਰਾ ਡਾਊਨਲੋਡ ਕਰੋ।';

  @override
  String quickMatchFull(int mb) {
    return 'ਇਸ ਫ਼ੋਨ ਵਿੱਚ ਥਾਂ ਬਹੁਤ ਘੱਟ ਹੈ। $mb MB ਖਾਲੀ ਕਰੋ, ਫਿਰ ਜਾਰੀ ਰੱਖੋ।';
  }

  @override
  String get cancelDownload => 'ਡਾਊਨਲੋਡ ਰੱਦ ਕਰੋ';

  @override
  String get restoreKeepsSettings => 'ਤੁਹਾਡੀਆਂ ਸੈਟਿੰਗਾਂ';

  @override
  String get goalNotSaved => 'ਟੀਚਾ ਸੇਵ ਨਹੀਂ ਹੋਇਆ';

  @override
  String goalSavedWeight(String kcal, String weight) {
    return 'ਤੁਹਾਡਾ ਟੀਚਾ ਰੋਜ਼ $kcal kcal ਹੈ। ਭਾਰ ਸੇਵ ਹੋ ਗਿਆ: $weight।';
  }

  @override
  String get todayWord => 'ਅੱਜ';

  @override
  String barsOnly(String day) {
    return 'ਸਿਰਫ਼ $day ਦਰਜ ਹੈ';
  }

  @override
  String barsOneFull(String day) {
    return 'ਪੂਰਾ ਦਿਨ ਸਿਰਫ਼ ਇੱਕ ਹੈ: $day';
  }

  @override
  String barsEnds(String high, String low) {
    return 'ਸਭ ਤੋਂ ਵੱਧ $high, ਸਭ ਤੋਂ ਘੱਟ $low';
  }

  @override
  String get barsSame => 'ਹਰ ਪੂਰੇ ਦਿਨ ਇੱਕੋ ਜਿੰਨਾ';

  @override
  String barsMeals(int low, int high) {
    return 'ਰੋਜ਼ $low ਤੋਂ $high ਖਾਣੇ';
  }

  @override
  String barsMealsSame(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਖਾਣੇ',
      one: '$count ਖਾਣਾ',
    );
    return 'ਰੋਜ਼ $_temp0';
  }

  @override
  String get weightAboveZero => '0 g ਤੋਂ ਵੱਧ ਭਾਰ ਲਿਖੋ।';

  @override
  String get foodNotSaved => 'ਚੀਜ਼ ਸੇਵ ਨਹੀਂ ਹੋਈ';

  @override
  String get searching => 'ਖੋਜ ਰਹੇ ਹਾਂ';

  @override
  String foodsFound(int count, String query) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਚੀਜ਼ਾਂ',
      one: '$count ਚੀਜ਼',
    );
    return '“$query” ਲਈ $_temp0';
  }

  @override
  String saveMealOpen(int count) {
    return 'ਖਾਣਾ ਸੇਵ ਕਰੋ, $count ਜਾਂਚਣ ਲਈ';
  }

  @override
  String get deleteMeal => 'ਖਾਣਾ ਮਿਟਾਓ';

  @override
  String get savedMealEmpty =>
      'ਇਹ ਖਾਣਾ ਖਾਲੀ ਹੈ। ਕੋਈ ਚੀਜ਼ ਜੋੜੋ ਜਾਂ ਇਸ ਨੂੰ ਮਿਟਾਓ।';

  @override
  String get whichMeal => 'ਇਹ ਕਿਹੜੇ ਵੇਲੇ ਦਾ ਖਾਣਾ ਹੈ?';

  @override
  String get micFailedTitle => 'ਮਾਈਕ੍ਰੋਫ਼ੋਨ ਚਾਲੂ ਨਹੀਂ ਹੋਇਆ';

  @override
  String get micStarting => 'ਬੱਸ ਇੱਕ ਪਲ';

  @override
  String get micStartingNote => 'ਮਾਈਕ੍ਰੋਫ਼ੋਨ ਚਾਲੂ ਹੋ ਰਿਹਾ ਹੈ';

  @override
  String get recordingLost =>
      'ਰਿਕਾਰਡਿੰਗ ਵਰਤੀ ਨਹੀਂ ਜਾ ਸਕੀ। ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ, ਜਾਂ ਆਪਣਾ ਖਾਣਾ ਲਿਖੋ।';

  @override
  String get speakMore => 'ਬੋਲ ਕੇ ਜੋੜੋ';

  @override
  String get openPhoneSettings => 'ਫ਼ੋਨ ਦੀਆਂ ਸੈਟਿੰਗਾਂ ਖੋਲ੍ਹੋ';

  @override
  String get noCamera => 'ਕੈਮਰਾ ਬੰਦ ਹੈ';

  @override
  String get cameraDenied =>
      'CaloLens ਨੂੰ ਕੈਮਰਾ ਵਰਤਣ ਦੀ ਇਜਾਜ਼ਤ ਨਹੀਂ ਹੈ। ਫ਼ੋਨ ਦੀਆਂ ਸੈਟਿੰਗਾਂ ਵਿੱਚ ਇਜਾਜ਼ਤ ਦਿਓ, ਜਾਂ ਗੈਲਰੀ ਵਿੱਚੋਂ ਫ਼ੋਟੋ ਚੁਣੋ।';

  @override
  String get galleryClosed => 'ਗੈਲਰੀ ਨਹੀਂ ਖੁੱਲ੍ਹੀ';

  @override
  String get galleryFailed => 'ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ, ਜਾਂ ਫ਼ੋਟੋ ਖਿੱਚੋ।';

  @override
  String get photoStays =>
      'ਇਸੇ ਫ਼ੋਨ ’ਤੇ ਪੜ੍ਹੀ ਜਾਂਦੀ ਹੈ। ਕੁਝ ਵੀ ਭੇਜਿਆ ਨਹੀਂ ਜਾਂਦਾ।';

  @override
  String get appFailed => 'ਐਪ ਵਿੱਚ ਕੁਝ ਗੜਬੜ ਹੋ ਗਈ। ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ।';

  @override
  String photoAsk(String provider) {
    return 'ਇਸ ਦੀ ਥਾਂ $provider ਨੂੰ ਪੁੱਛੋ';
  }

  @override
  String dayEmpty(String day) {
    return '$day, ਕੁਝ ਦਰਜ ਨਹੀਂ';
  }

  @override
  String dayKcal(String day, String kcal) {
    return '$day, $kcal kcal';
  }

  @override
  String dayKcalOf(String day, String kcal, String goal) {
    return '$day, $goal ਵਿੱਚੋਂ $kcal kcal';
  }

  @override
  String get whatDidYouEatYesterday => 'ਤੁਸੀਂ ਕੱਲ੍ਹ ਕੀ ਖਾਧਾ?';

  @override
  String whatDidYouEatOn(String day) {
    return 'ਤੁਸੀਂ $day ਨੂੰ ਕੀ ਖਾਧਾ?';
  }

  @override
  String foodChanged(String food) {
    return '$food ਨੂੰ ਬਦਲਿਆ ਗਿਆ';
  }

  @override
  String triedTimes(int count) {
    return '$count ਵਾਰ ਕੋਸ਼ਿਸ਼ ਕੀਤੀ।';
  }

  @override
  String get serverNeedsKey => 'ਤੁਹਾਡਾ ਸਰਵਰ ਕੁੰਜੀ ਮੰਗਦਾ ਹੈ। ਇਸ ਨੂੰ ਇੱਥੇ ਲਿਖੋ।';

  @override
  String get noServerHere =>
      'ਇਸ ਪਤੇ ’ਤੇ ਕੋਈ AI ਸੇਵਾ ਨਹੀਂ ਹੈ। ਪਤੇ ਦੇ ਅਖੀਰ ਵਿੱਚ ਅਕਸਰ /v1 ਹੁੰਦਾ ਹੈ।';

  @override
  String setupNotSaved(String provider) {
    return '$provider ਕੰਮ ਕਰਦਾ ਹੈ, ਪਰ ਇਹ ਫ਼ੋਨ ਤੁਹਾਡਾ ਸੈੱਟਅੱਪ ਸੇਵ ਨਹੀਂ ਕਰ ਸਕਿਆ। ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ।';
  }

  @override
  String get aiNotOpened => 'ਤੁਹਾਡੀਆਂ AI ਸੈਟਿੰਗਾਂ ਨਹੀਂ ਖੁੱਲ੍ਹੀਆਂ।';

  @override
  String get keyNotRemoved => 'ਕੁੰਜੀ ਹਟਾਈ ਨਹੀਂ ਗਈ।';

  @override
  String get serverNotRemoved => 'ਸਰਵਰ ਹਟਾਇਆ ਨਹੀਂ ਗਿਆ।';

  @override
  String get setupNotRestored => 'ਵਾਪਸ ਨਹੀਂ ਆਇਆ। ਇਸ ਨੂੰ ਦੁਬਾਰਾ ਸੈੱਟ ਕਰੋ।';

  @override
  String get backupSaveFailed =>
      'ਬੈਕਅੱਪ ਸੇਵ ਨਹੀਂ ਹੋਇਆ। ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ, ਜਾਂ ਕੋਈ ਹੋਰ ਥਾਂ ਚੁਣੋ।';

  @override
  String get backupReadFailed => 'ਫ਼ਾਈਲ ਪੜ੍ਹੀ ਨਹੀਂ ਜਾ ਸਕੀ। ਇਸ ਨੂੰ ਦੁਬਾਰਾ ਚੁਣੋ।';

  @override
  String get backupRestoreFailed =>
      'ਬੈਕਅੱਪ ਰੀਸਟੋਰ ਨਹੀਂ ਹੋਇਆ। ਕੁਝ ਵੀ ਬਦਲਿਆ ਨਹੀਂ ਗਿਆ। ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ।';

  @override
  String get backupSaved => 'ਬੈਕਅੱਪ ਸੇਵ ਹੋ ਗਿਆ';

  @override
  String get backupNotSaved => 'ਬੈਕਅੱਪ ਸੇਵ ਨਹੀਂ ਹੋਇਆ';

  @override
  String get backupRestored => 'ਬੈਕਅੱਪ ਰੀਸਟੋਰ ਹੋ ਗਿਆ';

  @override
  String get backupNotRestored => 'ਬੈਕਅੱਪ ਰੀਸਟੋਰ ਨਹੀਂ ਹੋਇਆ';

  @override
  String get openAgain => 'ਖੋਲ੍ਹੋ';

  @override
  String get shortcutsFailed =>
      'ਤੁਹਾਡੀਆਂ ਮਨਪਸੰਦ ਅਤੇ ਹਾਲੀਆ ਚੀਜ਼ਾਂ ਲੋਡ ਨਹੀਂ ਹੋਈਆਂ।';

  @override
  String foodsNotAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਚੀਜ਼ਾਂ ਜੋੜੀਆਂ ਨਹੀਂ ਗਈਆਂ',
      one: '$count ਚੀਜ਼ ਜੋੜੀ ਨਹੀਂ ਗਈ',
    );
    return '$_temp0';
  }

  @override
  String get checkEstimate => 'ਅੰਦਾਜ਼ਾ ਜਾਂਚੋ';

  @override
  String withProtein(String protein) {
    return 'ਨਾਲ $protein g ਪ੍ਰੋਟੀਨ';
  }

  @override
  String get mealChanged => 'ਖਾਣਾ ਬਦਲਿਆ ਗਿਆ';

  @override
  String get micLeftTitle => 'ਰਿਕਾਰਡਿੰਗ ਰੁਕ ਗਈ';

  @override
  String get micLeft =>
      'ਐਪ ਤੋਂ ਬਾਹਰ ਜਾਣ ਜਾਂ ਸਕ੍ਰੀਨ ਬੰਦ ਹੋਣ ’ਤੇ ਰਿਕਾਰਡਿੰਗ ਖਤਮ ਹੋ ਜਾਂਦੀ ਹੈ। ਕੁਝ ਵੀ ਭੇਜਿਆ ਨਹੀਂ ਗਿਆ।';

  @override
  String get setupLeft => 'ਸੈੱਟਅੱਪ ਸੇਵ ਨਹੀਂ ਹੋਇਆ';

  @override
  String get photosTitle => 'ਖਾਣੇ ਦੀਆਂ ਫ਼ੋਟੋਆਂ';

  @override
  String get photosNote => 'ਉਹ ਸਾਰੇ ਖਾਣੇ ਜਿਨ੍ਹਾਂ ਦੀ ਤੁਸੀਂ ਫ਼ੋਟੋ ਖਿੱਚੀ';

  @override
  String get photosEmpty => 'ਅਜੇ ਕੋਈ ਫ਼ੋਟੋ ਨਹੀਂ';

  @override
  String get photosEmptyBody =>
      'ਫ਼ੋਟੋ ਨਾਲ ਖਾਣਾ ਦਰਜ ਕਰੋ, ਫਿਰ ਤੁਸੀਂ ਉਸ ਨੂੰ ਇੱਥੇ ਮੁੜ ਵੇਖ ਸਕੋਗੇ।';

  @override
  String get photosOff => 'ਫ਼ੋਟੋਆਂ ਰੱਖੀਆਂ ਨਹੀਂ ਜਾਂਦੀਆਂ';

  @override
  String get photosOffBody =>
      'ਇਸ ਨੂੰ ਚਾਲੂ ਕਰੋ, ਫਿਰ ਤੁਹਾਡੇ ਦਰਜ ਕੀਤੇ ਹਰ ਖਾਣੇ ਦੀ ਫ਼ੋਟੋ ਇਸ ਫ਼ੋਨ ’ਤੇ ਰਹੇਗੀ।';

  @override
  String get photosFailed => 'ਤੁਹਾਡੀਆਂ ਫ਼ੋਟੋਆਂ ਪੜ੍ਹੀਆਂ ਨਹੀਂ ਜਾ ਸਕੀਆਂ।';

  @override
  String get photosWhere =>
      'ਤੁਹਾਡੀਆਂ ਫ਼ੋਟੋਆਂ ਸਿਰਫ਼ ਇਸ ਫ਼ੋਨ ’ਤੇ ਹਨ। ਚਾਹੋ ਤਾਂ ਬੈਕਅੱਪ ਵਿੱਚ ਇਹ ਵੀ ਲੈ ਸਕਦੇ ਹੋ।';

  @override
  String get photosDeleteAll => 'ਸਾਰੀਆਂ ਫ਼ੋਟੋਆਂ ਮਿਟਾਓ';

  @override
  String get photosDeleteAllTitle => 'ਖਾਣੇ ਦੀਆਂ ਸਾਰੀਆਂ ਫ਼ੋਟੋਆਂ ਮਿਟਾਉਣੀਆਂ ਹਨ?';

  @override
  String get photosDeleteAllBody =>
      'ਤੁਹਾਡੇ ਖਾਣੇ ਅਤੇ ਉਨ੍ਹਾਂ ਦੀਆਂ ਕੈਲੋਰੀਆਂ ਬਣੀਆਂ ਰਹਿਣਗੀਆਂ। ਫ਼ੋਟੋਆਂ ਵਾਪਸ ਨਹੀਂ ਲਿਆਂਦੀਆਂ ਜਾ ਸਕਦੀਆਂ।';

  @override
  String get photosDeleted => 'ਸਾਰੀਆਂ ਫ਼ੋਟੋਆਂ ਮਿਟਾਈਆਂ ਗਈਆਂ';

  @override
  String get photosNotDeleted =>
      'ਫ਼ੋਟੋਆਂ ਮਿਟਾਈਆਂ ਨਹੀਂ ਗਈਆਂ। ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ।';

  @override
  String get photoDelete => 'ਫ਼ੋਟੋ ਮਿਟਾਓ';

  @override
  String get photoDeleted => 'ਫ਼ੋਟੋ ਮਿਟਾਈ ਗਈ';

  @override
  String get photoNotDeleted => 'ਫ਼ੋਟੋ ਮਿਟਾਈ ਨਹੀਂ ਗਈ। ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ।';

  @override
  String get photoKept => 'ਫ਼ੋਟੋ ਸੇਵ ਹੋ ਗਈ';

  @override
  String get photoKeptNote => 'ਖਾਣੇ ਦੀਆਂ ਆਪਣੀਆਂ ਸਾਰੀਆਂ ਫ਼ੋਟੋਆਂ ਵੇਖੋ';

  @override
  String get photoOpen => 'ਤੁਹਾਡੇ ਖਾਣੇ ਦੀ ਫ਼ੋਟੋ, ਇਸ ਨੂੰ ਖੋਲ੍ਹੋ';

  @override
  String photoOf(int n, int count) {
    return '$count ਵਿੱਚੋਂ ਫ਼ੋਟੋ $n';
  }

  @override
  String get engineTitle => 'AI ਇੰਜਣ';

  @override
  String get engineQuestion => 'ਕਿਹੜਾ ਕੰਮ ਕੌਣ ਕਰੇ?';

  @override
  String get engineIntro =>
      'CaloLens ਦਾ ਆਪਣਾ ਕੋਈ ਸਰਵਰ ਜਾਂ AI ਨਹੀਂ ਹੈ। ਇਹ ਤੁਹਾਡੀਆਂ ਚੁਣੀਆਂ AI ਕੰਪਨੀਆਂ ਨਾਲ ਤੁਹਾਡੇ ਖਾਤੇ ’ਤੇ ਕੰਮ ਕਰਦੀ ਹੈ, ਅਤੇ ਹਰ ਕੰਮ ਵੱਖਰੀ ਕੰਪਨੀ ਨੂੰ ਦਿੱਤਾ ਜਾ ਸਕਦਾ ਹੈ।';

  @override
  String get readAgain => 'ਪੜ੍ਹੋ ਅਤੇ ਸਹਿਮਤੀ ਦਿਓ';

  @override
  String get setupTitle => 'ਤੁਹਾਡੀਆਂ ਕੁੰਜੀਆਂ ਲਈ ਸੁਝਾਅ';

  @override
  String get setupBest => 'ਸਭ ਤੋਂ ਵਧੀਆ ਨਤੀਜੇ';

  @override
  String get setupLow => 'ਸਭ ਤੋਂ ਘੱਟ ਕੀਮਤ';

  @override
  String get setupOne => 'ਸਿਰਫ਼ ਇੱਕ ਕੰਪਨੀ';

  @override
  String get setupOneNote => 'ਸਭ ਕੁਝ ਤੁਹਾਡੀ ਚੁਣੀ ਕੰਪਨੀ ਨੂੰ ਜਾਂਦਾ ਹੈ';

  @override
  String setupOnly(String provider) {
    return 'ਸਿਰਫ਼ $provider';
  }

  @override
  String get setupOwn => 'ਤੁਹਾਡੀ ਆਪਣੀ ਚੋਣ';

  @override
  String setupAll(String provider) {
    return '$provider: ਸਭ ਕੁਝ।';
  }

  @override
  String setupAllBut(String provider, String jobs) {
    return '$provider: ਸਭ ਕੁਝ, ਸਿਵਾਏ ਇਨ੍ਹਾਂ ਦੇ: $jobs।';
  }

  @override
  String setupPart(String provider, String jobs) {
    return '$provider: $jobs।';
  }

  @override
  String setupRest(String provider) {
    return '$provider: ਬਾਕੀ ਸਭ।';
  }

  @override
  String andJoin(String first, String last) {
    return '$first ਅਤੇ $last';
  }

  @override
  String get jobsTitle => 'ਹਰ ਕੰਮ';

  @override
  String get jobsUnderstand => 'ਖਾਣੇ ਨੂੰ ਸਮਝਣਾ';

  @override
  String get jobsDecide => 'ਸਹੀ ਚੀਜ਼ ਅਤੇ ਮਾਤਰਾ ਚੁਣਨਾ';

  @override
  String get jobsTell => 'ਤੁਹਾਨੂੰ ਇਸ ਬਾਰੇ ਦੱਸਣਾ';

  @override
  String modelBy(String model, String provider) {
    return '$model, $provider';
  }

  @override
  String get keysTitle => 'ਤੁਹਾਡੀਆਂ ਕੁੰਜੀਆਂ';

  @override
  String get keyReady => 'ਕੁੰਜੀ ਸੇਵ ਹੈ';

  @override
  String get googleNote => 'ਫ਼ੋਟੋਆਂ, ਆਵਾਜ਼ ਅਤੇ ਪੜ੍ਹ ਕੇ ਸੁਣਾਉਣਾ';

  @override
  String get googleData =>
      'Google ਦੀਆਂ ਸ਼ਰਤਾਂ ਕਹਿੰਦੀਆਂ ਹਨ ਕਿ ਇਹ ਸੇਵਾ ਪੇਸ਼ੇਵਰ ਜਾਂ ਕਾਰੋਬਾਰੀ ਵਰਤੋਂ ਲਈ ਹੈ, ਆਮ ਖਪਤਕਾਰਾਂ ਲਈ ਨਹੀਂ, ਅਤੇ ਸਿਰਫ਼ ਬਾਲਗਾਂ ਲਈ ਹੈ। ਮੁਫ਼ਤ ਕੁੰਜੀ ਨਾਲ Google ਤੁਹਾਡੀਆਂ ਫ਼ੋਟੋਆਂ ਅਤੇ ਸ਼ਬਦਾਂ ਨੂੰ ਆਪਣੇ ਉਤਪਾਦ ਬਿਹਤਰ ਬਣਾਉਣ ਲਈ ਵਰਤ ਸਕਦਾ ਹੈ, ਅਤੇ ਲੋਕ ਇਨ੍ਹਾਂ ਨੂੰ ਪੜ੍ਹ ਸਕਦੇ ਹਨ। ਬਿਲਿੰਗ ਚਾਲੂ ਹੋਣ ’ਤੇ ਉਹ ਅਜਿਹਾ ਨਹੀਂ ਕਰਦਾ। ਯੂਰਪੀ ਆਰਥਿਕ ਖੇਤਰ (EEA), ਸਵਿਟਜ਼ਰਲੈਂਡ ਅਤੇ ਯੂਕੇ ਵਿੱਚ ਬਿਲਿੰਗ ਜ਼ਰੂਰੀ ਹੈ। ਸਹਿਮਤੀ ਦੇਣ ਤੋਂ ਪਹਿਲਾਂ ਸ਼ਰਤਾਂ ਪੜ੍ਹੋ।';

  @override
  String get readTerms => 'ਸ਼ਰਤਾਂ ਪੜ੍ਹੋ';

  @override
  String get whichKey => 'ਮੈਨੂੰ ਕਿਹੜੀ ਕੁੰਜੀ ਲੈਣੀ ਚਾਹੀਦੀ ਹੈ?';

  @override
  String get whichKeySarvam =>
      'ਇੱਕ ਕੁੰਜੀ: Sarvam AI ਹਰ ਕੰਮ ਕਰਦਾ ਹੈ ਅਤੇ ਭਾਰਤੀ ਭਾਸ਼ਾਵਾਂ ਲਈ ਬਣਿਆ ਹੈ। ਇਹ ਇਕੱਲੀ ਕੰਪਨੀ ਹੈ ਜਿਸ ਨੂੰ ਅਸੀਂ ਅਸਲ ਖਾਣਿਆਂ ਨਾਲ ਅਜ਼ਮਾਇਆ ਹੈ।';

  @override
  String get whichKeyGoogle =>
      'ਇੱਕ ਕੁੰਜੀ: Google ਵੀ ਹਰ ਕੰਮ ਕਰਦਾ ਹੈ ਅਤੇ ਇਸ ਦਾ ਮੁਫ਼ਤ ਪਲਾਨ ਹੈ। ਮੁਫ਼ਤ ਕੁੰਜੀ ਨਾਲ Google ਤੁਹਾਡੀ ਭੇਜੀ ਸਮੱਗਰੀ ਵਰਤ ਸਕਦਾ ਹੈ ਅਤੇ ਲੋਕ ਉਸ ਨੂੰ ਪੜ੍ਹ ਸਕਦੇ ਹਨ।';

  @override
  String get whichKeyTwo =>
      'ਦੋ ਕੁੰਜੀਆਂ: Sarvam AI ਅਤੇ Google। Google ਫ਼ੋਟੋਆਂ ਵੇਖਦਾ ਹੈ, ਬਾਕੀ ਸਭ Sarvam AI ਕਰਦਾ ਹੈ।';

  @override
  String get whichKeyOthers =>
      'OpenAI ਇੱਥੇ ਪੜ੍ਹ ਕੇ ਨਹੀਂ ਸੁਣਾਉਂਦਾ, ਅਤੇ Anthropic ਆਵਾਜ਼ ਵਾਲਾ ਕੋਈ ਵੀ ਕੰਮ ਨਹੀਂ ਕਰਦਾ। ਦੋਵੇਂ Sarvam AI ਜਾਂ Google ਦੇ ਨਾਲ ਮਿਲ ਕੇ ਸਭ ਤੋਂ ਵਧੀਆ ਕੰਮ ਕਰਦੇ ਹਨ।';

  @override
  String get whichKeyHonest =>
      'ਇਹ ਸਲਾਹ AI ਕੰਪਨੀਆਂ ਦੀ ਆਪਣੇ ਮਾਡਲਾਂ ਬਾਰੇ ਦਿੱਤੀ ਜਾਣਕਾਰੀ ਅਤੇ Sarvam AI ਦੀ ਸਾਡੀ ਆਪਣੀ ਜਾਂਚ ’ਤੇ ਅਧਾਰਤ ਹੈ। ਅਸੀਂ ਵੱਖ-ਵੱਖ ਕੰਪਨੀਆਂ ਵਿੱਚ ਫ਼ੋਟੋਆਂ ਦੀ ਤੁਲਨਾ ਨਹੀਂ ਕੀਤੀ ਹੈ।';

  @override
  String get howTitle => 'CaloLens ਕਿਵੇਂ ਕੰਮ ਕਰਦੀ ਹੈ';

  @override
  String get howNote => 'ਫ਼ੋਟੋ ਤੋਂ ਅੰਕੜੇ ਤੱਕ, ਕਦਮ-ਦਰ-ਕਦਮ';

  @override
  String get jobPhotoAbout =>
      'ਤੁਹਾਡੀ ਫ਼ੋਟੋ ਵੇਖ ਕੇ ਹਰ ਚੀਜ਼ ਦਾ ਨਾਂ ਅਤੇ ਮਾਤਰਾ ਦੱਸਦਾ ਹੈ।';

  @override
  String get jobTextAbout =>
      'ਜੋ ਤੁਸੀਂ ਲਿਖਿਆ ਜਾਂ ਬੋਲਿਆ, ਉਸ ਨੂੰ ਪੜ੍ਹ ਕੇ ਚੀਜ਼ਾਂ ਦੇ ਨਾਂ ਦੱਸਦਾ ਹੈ। ਜੋ ਚੀਜ਼ ਫ਼ੂਡ ਟੇਬਲ ਵਿੱਚ ਨਹੀਂ ਹੈ, ਉਸ ਦਾ ਅੰਦਾਜ਼ਾ ਵੀ ਲਗਾਉਂਦਾ ਹੈ।';

  @override
  String get jobPhotoDecisionAbout =>
      'ਫ਼ੋਟੋ ਨੂੰ ਦੁਬਾਰਾ ਵੇਖ ਕੇ ਛੋਟੇ ਸਵਾਲਾਂ ਦੇ ਜਵਾਬ ਦਿੰਦਾ ਹੈ। ਇਹ ਫ਼ੂਡ ਟੇਬਲ ਦੀ ਕਿਹੜੀ ਚੀਜ਼ ਹੈ? ਕਿੰਨੀ ਹੈ? ਤੇਲ ਕਿੰਨਾ ਹੈ? ਜਦੋਂ ਇਸ ਨੂੰ ਯਕੀਨ ਨਾ ਹੋਵੇ, ਐਪ ਤੁਹਾਨੂੰ ਪੁੱਛਦੀ ਹੈ।';

  @override
  String get jobTextDecisionAbout =>
      'ਤੁਹਾਡੇ ਸ਼ਬਦ ਦੁਬਾਰਾ ਪੜ੍ਹ ਕੇ ਛੋਟੇ ਸਵਾਲਾਂ ਦੇ ਜਵਾਬ ਦਿੰਦਾ ਹੈ। ਇਹ ਫ਼ੂਡ ਟੇਬਲ ਦੀ ਕਿਹੜੀ ਚੀਜ਼ ਹੈ? ਤੇਲ ਕਿੰਨਾ ਹੈ? ਜਦੋਂ ਇਸ ਨੂੰ ਯਕੀਨ ਨਾ ਹੋਵੇ, ਐਪ ਤੁਹਾਨੂੰ ਪੁੱਛਦੀ ਹੈ।';

  @override
  String get jobSummaryAbout =>
      'ਸੇਵ ਕੀਤੇ ਖਾਣੇ ਬਾਰੇ ਕੁਝ ਵਾਕ ਲਿਖਦਾ ਹੈ, ਸਿਰਫ਼ ਤੁਹਾਡੇ ਪੱਕੇ ਕੀਤੇ ਅੰਕੜਿਆਂ ਤੋਂ।';

  @override
  String get jobSpeechAbout => 'ਜੋ ਤੁਸੀਂ ਬੋਲਦੇ ਹੋ, ਉਹ ਲਿਖਦਾ ਹੈ।';

  @override
  String get jobVoiceAbout => 'ਤੁਹਾਨੂੰ ਸਾਰ ਪੜ੍ਹ ਕੇ ਸੁਣਾਉਂਦਾ ਹੈ।';

  @override
  String get jobPhotoOff =>
      'ਚੀਜ਼ਾਂ ਤੁਸੀਂ ਚੁਣਦੇ ਹੋ, ਜਾਂ ਝਟਪਟ ਪਛਾਣ ਉਨ੍ਹਾਂ ਦਾ ਸੁਝਾਅ ਦਿੰਦੀ ਹੈ';

  @override
  String get jobTextOff => 'ਇਸ ਫ਼ੋਨ ਦੇ ਸਧਾਰਨ ਨਿਯਮ ਚੀਜ਼ਾਂ ਲੱਭਦੇ ਹਨ';

  @override
  String get jobDecisionOff =>
      'ਸਧਾਰਨ ਨਿਯਮ ਚੋਣ ਕਰਦੇ ਹਨ, ਅਤੇ ਐਪ ਤੁਹਾਨੂੰ ਵੱਧ ਸਵਾਲ ਪੁੱਛਦੀ ਹੈ';

  @override
  String get jobSummaryOff => 'ਐਪ ਇੱਕ ਸਾਦੀ ਲਾਈਨ ਲਿਖਦੀ ਹੈ';

  @override
  String get jobSpeechOff => 'ਬੋਲਣ ਦੀ ਥਾਂ ਤੁਸੀਂ ਲਿਖਦੇ ਹੋ';

  @override
  String get jobVoiceOff => 'ਪੜ੍ਹ ਕੇ ਨਹੀਂ ਸੁਣਾਇਆ ਜਾਂਦਾ';

  @override
  String jobIsOff(String job) {
    return '$job: ਬੰਦ';
  }

  @override
  String jobNowBy(String job, String model) {
    return '$job: $model';
  }

  @override
  String get withoutAi => 'AI ਤੋਂ ਬਿਨਾਂ';

  @override
  String get moreProviders => 'ਹੋਰ AI ਕੰਪਨੀਆਂ';

  @override
  String get addKey => 'ਆਪਣੀ ਕੁੰਜੀ ਜੋੜੋ';

  @override
  String get addServer => 'ਇਸ ਦਾ ਪਤਾ ਜੋੜੋ';

  @override
  String get suggested => 'ਸੁਝਾਅ';

  @override
  String get freeTier => 'ਮੁਫ਼ਤ ਪਲਾਨ';

  @override
  String get traitStrongest => 'ਸਭ ਤੋਂ ਕਾਬਲ, ਪਰ ਹੌਲੀ ਅਤੇ ਮਹਿੰਗਾ';

  @override
  String get traitBalanced => 'ਚੰਗਾ ਸੰਤੁਲਨ';

  @override
  String get traitFast => 'ਤੇਜ਼, ਘੱਟ ਕੀਮਤ ’ਤੇ';

  @override
  String get traitDecides => 'ਚੋਣ ਕਰਨ ਲਈ ਬਣਿਆ, ਦੱਸਦਾ ਹੈ ਕਿ ਕਿੰਨਾ ਯਕੀਨ ਹੈ';

  @override
  String get traitIndian => 'ਭਾਰਤੀ ਭਾਸ਼ਾਵਾਂ ਲਈ ਬਣਿਆ';

  @override
  String priceTokens(String input, String output) {
    return 'ਭੇਜਣਾ $input, ਜਵਾਬ $output';
  }

  @override
  String priceTokensIn(String input) {
    return 'ਭੇਜਣਾ $input, ਜਵਾਬ ਮੁਫ਼ਤ';
  }

  @override
  String priceMinute(String price) {
    return '$price ਪ੍ਰਤੀ ਮਿੰਟ';
  }

  @override
  String priceCharacters(String price) {
    return '1,000 ਅੱਖਰਾਂ ਲਈ $price';
  }

  @override
  String get priceNote =>
      'ਦਸੰਬਰ 2026 ਦੀਆਂ ਐਲਾਨੀਆਂ ਕੀਮਤਾਂ, ਟੈਕਸ ਤੋਂ ਪਹਿਲਾਂ। ਅੱਜ ਦੀ ਕੀਮਤ ਤੁਹਾਡੀ AI ਕੰਪਨੀ ਦੇ ਆਪਣੇ ਪੰਨੇ ’ਤੇ ਹੈ।';

  @override
  String get openaiNoVoice =>
      'OpenAI ਪੜ੍ਹ ਕੇ ਸੁਣਾਉਣ ਵਾਲੇ ਆਪਣੇ ਮਾਡਲ 6 ਜਨਵਰੀ 2027 ਨੂੰ ਬੰਦ ਕਰ ਰਿਹਾ ਹੈ, ਇਸ ਲਈ CaloLens ਇਹ ਨਹੀਂ ਦਿੰਦੀ।';

  @override
  String cannotDo(String provider) {
    return '$provider ਕੋਲ ਇਸ ਲਈ ਕੋਈ ਮਾਡਲ ਨਹੀਂ ਹੈ।';
  }

  @override
  String otherModelsOf(String provider) {
    return '$provider ਦੇ ਹੋਰ ਮਾਡਲ';
  }

  @override
  String modelCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ਮਾਡਲ',
      one: '$n ਮਾਡਲ',
    );
    return '$_temp0';
  }

  @override
  String get otherModelsNote =>
      'ਅੱਜ ਤੁਹਾਡੀ AI ਕੰਪਨੀ ਦੀ ਸੂਚੀ ਵਿੱਚ ਹਨ। ਇਨ੍ਹਾਂ ਨੂੰ CaloLens ਨਾਲ ਕਿਸੇ ਨੇ ਨਹੀਂ ਅਜ਼ਮਾਇਆ।';

  @override
  String get loadingModels => 'ਅੱਜ ਦੇ ਮਾਡਲ ਖੋਜੇ ਜਾ ਰਹੇ ਹਨ';

  @override
  String get listNotLoaded =>
      'ਅੱਜ ਦੀ ਸੂਚੀ ਲੋਡ ਨਹੀਂ ਹੋਈ। ਇਹ ਉਹ ਮਾਡਲ ਹਨ ਜੋ ਇਹ ਵਰਜਨ ਜਾਣਦਾ ਹੈ।';

  @override
  String get serverNoList => 'ਇਸ ਸਰਵਰ ਨੇ ਆਪਣੇ ਮਾਡਲਾਂ ਦੀ ਕੋਈ ਸੂਚੀ ਨਹੀਂ ਦਿੱਤੀ।';

  @override
  String get modelGone => 'ਹੁਣ AI ਕੰਪਨੀ ਦੀ ਸੂਚੀ ਵਿੱਚ ਨਹੀਂ ਹੈ। ਕੋਈ ਹੋਰ ਚੁਣੋ।';

  @override
  String get modelNameServer => 'ਬਿਲਕੁਲ ਉਹੀ ਨਾਂ ਜੋ ਤੁਹਾਡਾ ਸਰਵਰ ਵਰਤਦਾ ਹੈ';

  @override
  String get useIt => 'ਵਰਤੋ';

  @override
  String get pickMainModel => 'ਕਿਹੜਾ ਮਾਡਲ?';

  @override
  String get speakNotSet =>
      'ਆਵਾਜ਼ ਨੂੰ ਲਿਖਤ ਵਿੱਚ ਬਦਲਣ ਵਾਲਾ ਅਜੇ ਕੋਈ ਨਹੀਂ ਹੈ। ਚੁਣੋ ਕਿ ਇਹ ਕੰਮ ਕੌਣ ਕਰੇ।';

  @override
  String get placePhone => 'ਇਸ ਫ਼ੋਨ ’ਤੇ';

  @override
  String get placeProvider => 'AI ਕੰਪਨੀ ਨੂੰ ਭੇਜਿਆ';

  @override
  String get placeYou => 'ਤੁਸੀਂ';

  @override
  String get mapTable => 'ਫ਼ੂਡ ਟੇਬਲ';

  @override
  String get mapMaths => 'ਹਿਸਾਬ';

  @override
  String get mapDiary => 'ਡਾਇਰੀ';

  @override
  String get mapPhoto => 'ਫ਼ੋਟੋ';

  @override
  String get mapVoice => 'ਆਵਾਜ਼';

  @override
  String get mapWordsIn => 'ਸ਼ਬਦ';

  @override
  String mapWords(String providers) {
    return 'ਇੱਕ ਚਿੱਤਰ। ਤੁਸੀਂ ਫ਼ੋਨ ਨੂੰ ਫ਼ੋਟੋ, ਆਪਣੀ ਆਵਾਜ਼ ਜਾਂ ਸ਼ਬਦ ਦਿੰਦੇ ਹੋ। ਫ਼ੂਡ ਟੇਬਲ, ਹਿਸਾਬ ਅਤੇ ਡਾਇਰੀ ਫ਼ੋਨ ’ਤੇ ਹਨ। ਫ਼ੋਨ $providers ਤੋਂ ਮਦਦ ਮੰਗਦਾ ਹੈ ਅਤੇ ਬਦਲੇ ਵਿੱਚ ਸ਼ਬਦ ਮਿਲਦੇ ਹਨ।';
  }

  @override
  String get mapWordsOffline =>
      'ਇੱਕ ਚਿੱਤਰ। ਤੁਸੀਂ ਫ਼ੋਨ ਨੂੰ ਫ਼ੋਟੋ, ਆਪਣੀ ਆਵਾਜ਼ ਜਾਂ ਸ਼ਬਦ ਦਿੰਦੇ ਹੋ। ਫ਼ੂਡ ਟੇਬਲ, ਹਿਸਾਬ ਅਤੇ ਡਾਇਰੀ ਫ਼ੋਨ ’ਤੇ ਹਨ। ਫ਼ੋਨ ਤੋਂ ਬਾਹਰ ਕੁਝ ਨਹੀਂ ਜਾਂਦਾ।';

  @override
  String get mapNote =>
      'ਬਾਹਰ ਜਾਂਦੀ ਹੈ ਫ਼ੋਟੋ, ਤੁਹਾਡੀ ਆਵਾਜ਼ ਜਾਂ ਸ਼ਬਦ। ਵਾਪਸ ਆਉਂਦੇ ਹਨ ਨਾਂ, ਚੋਣ ਅਤੇ ਵਾਕ। ਕੈਲੋਰੀਆਂ ਦਾ ਹਿਸਾਬ ਫ਼ੋਨ ਲਗਾਉਂਦਾ ਹੈ।';

  @override
  String get mapNoteOffline =>
      'ਇਸ ਵੇਲੇ ਫ਼ੋਨ ਤੋਂ ਬਾਹਰ ਕੁਝ ਨਹੀਂ ਜਾਂਦਾ। ਕੁੰਜੀ ਜੋੜਨ ’ਤੇ ਇਸ ਦੇ ਹੇਠਾਂ AI ਕੰਪਨੀ ਦਿਸੇਗੀ।';

  @override
  String get howHeadline => 'AI ਖਾਣਾ ਪਛਾਣਦਾ ਹੈ। ਗਿਣਤੀ ਫ਼ੋਨ ਕਰਦਾ ਹੈ।';

  @override
  String get howIntro =>
      'AI ਇਹ ਵੇਖਣ ਵਿੱਚ ਚੰਗਾ ਹੈ ਕਿ ਪਲੇਟ ਵਿੱਚ ਕੀ ਹੈ, ਪਰ ਉਸ ਦੀਆਂ ਕੈਲੋਰੀਆਂ ਦੱਸਣ ਵਿੱਚ ਮਾੜਾ ਹੈ। ਇਸ ਲਈ CaloLens ਇਸ ਤੋਂ ਨਾਂ ਅਤੇ ਚੋਣ ਪੁੱਛਦੀ ਹੈ, ਅਤੇ ਅੰਕੜੇ ਫ਼ੂਡ ਟੇਬਲ ਵਿੱਚੋਂ ਲੱਭਦੀ ਹੈ।';

  @override
  String get howSteps => 'ਇੱਕ ਖਾਣਾ, ਕਦਮ-ਦਰ-ਕਦਮ';

  @override
  String jobIs(String what, String who) {
    return '$what: $who';
  }

  @override
  String get how1 => 'ਤੁਸੀਂ ਖਾਣਾ ਦਿਖਾਉਂਦੇ ਹੋ';

  @override
  String get how1Note => 'ਫ਼ੋਟੋ, ਆਪਣੀ ਆਵਾਜ਼ ਜਾਂ ਕੁਝ ਸ਼ਬਦਾਂ ਨਾਲ।';

  @override
  String get how1Photo =>
      'ਫ਼ੋਨ ਫ਼ੋਟੋ ਨੂੰ ਛੋਟਾ ਕਰਦਾ ਹੈ ਅਤੇ ਉਸ ਵਿੱਚੋਂ ਲੋਕੇਸ਼ਨ ਹਟਾ ਦਿੰਦਾ ਹੈ, ਯਾਨੀ ਇਹ ਕਿੱਥੇ ਖਿੱਚੀ ਗਈ ਸੀ।';

  @override
  String get how1Voice =>
      'ਰਿਕਾਰਡਿੰਗ ਵੱਧ ਤੋਂ ਵੱਧ 30 ਸਕਿੰਟ ਦੀ ਹੁੰਦੀ ਹੈ ਅਤੇ ਭੇਜਣ ਤੋਂ ਤੁਰੰਤ ਬਾਅਦ ਫ਼ੋਨ ਤੋਂ ਮਿਟਾ ਦਿੱਤੀ ਜਾਂਦੀ ਹੈ।';

  @override
  String get how1Other =>
      'ਖੋਜ, ਬਾਰਕੋਡ ਅਤੇ ਤੁਹਾਡੀਆਂ ਹਾਲੀਆ ਚੀਜ਼ਾਂ ਲਈ AI ਦੀ ਬਿਲਕੁਲ ਲੋੜ ਨਹੀਂ।';

  @override
  String get how1Scan =>
      'ਪੈਕਟ ਦੀ ਪੋਸ਼ਣ ਸਾਰਣੀ ਫ਼ੋਨ ’ਤੇ ਹੀ ਪੜ੍ਹੀ ਜਾਂਦੀ ਹੈ। ਸੇਵ ਕਰਨ ਤੋਂ ਪਹਿਲਾਂ ਤੁਸੀਂ ਅੰਕੜੇ ਫ਼ੋਟੋ ਨਾਲ ਮਿਲਾਉਂਦੇ ਹੋ।';

  @override
  String get how2 => 'ਚੀਜ਼ਾਂ ਨੂੰ ਨਾਂ ਮਿਲਦੇ ਹਨ';

  @override
  String get how2Note => 'AI ਖਾਣਾ ਵੇਖ ਕੇ ਦੱਸਦਾ ਹੈ, ਜਿਵੇਂ “ਦਾਲ ਤੜਕਾ, 1 ਕੌਲੀ”।';

  @override
  String get how2More =>
      'ਇਸ ਨੂੰ ਫ਼ੋਟੋ ਜਾਂ ਸ਼ਬਦ ਮਿਲਦੇ ਹਨ, ਨਾਲ ਇਹ ਵੀ ਕਿ ਖਾਣਾ ਕਿਹੜੇ ਵੇਲੇ ਦਾ ਹੈ ਅਤੇ ਤੁਸੀਂ ਕਿਹੜੀ ਕਿਸਮ ਦਾ ਖਾਣਾ ਚੁਣਿਆ ਹੈ। ਜਵਾਬ ਵਿੱਚ ਇਹ ਨਾਂ, ਮਾਤਰਾ ਅਤੇ ਪਕਾਉਣ ਦਾ ਤਰੀਕਾ ਦੱਸਦਾ ਹੈ।';

  @override
  String get how3 => 'ਫ਼ੋਨ ਉਨ੍ਹਾਂ ਨੂੰ ਖੋਜਦਾ ਹੈ';

  @override
  String get how3Note =>
      '13,000 ਤੋਂ ਵੱਧ ਚੀਜ਼ਾਂ ਵਾਲੇ ਫ਼ੂਡ ਟੇਬਲ ਵਿੱਚ, ਜੋ ਐਪ ਦਾ ਹਿੱਸਾ ਹੈ।';

  @override
  String get how3More =>
      'ਜ਼ਿਆਦਾਤਰ ਚੀਜ਼ਾਂ ਅਮਰੀਕਾ ਦੇ ਖੇਤੀਬਾੜੀ ਵਿਭਾਗ ਦੇ ਫ਼ੂਡ ਡਾਟਾ ਤੋਂ ਹਨ। ਭਾਰਤੀ ਪਕਵਾਨ ਸਾਡੀਆਂ ਆਪਣੀਆਂ ਰੈਸਿਪੀਆਂ ਹਨ, ਜਿਨ੍ਹਾਂ ਦਾ ਹਿਸਾਬ ਉਸੇ ਡਾਟਾ ਤੋਂ ਲਗਾਇਆ ਗਿਆ ਹੈ ਅਤੇ ਜਿਨ੍ਹਾਂ ਨੂੰ ਅਜੇ ਤੋਲ ਕੇ ਨਹੀਂ ਜਾਂਚਿਆ ਗਿਆ।';

  @override
  String get how3Names =>
      'ਪਕਵਾਨ ਕਈ ਭਾਰਤੀ ਭਾਸ਼ਾਵਾਂ ਵਿੱਚ ਆਪਣੇ ਨਾਂ ਨਾਲ ਵੀ ਲੱਭ ਜਾਂਦੇ ਹਨ, ਅਤੇ ਬਿਨਾਂ ਇੰਟਰਨੈੱਟ ਦੇ ਵੀ।';

  @override
  String get how3Missing =>
      'ਜੇ ਕੋਈ ਚੀਜ਼ ਫ਼ੂਡ ਟੇਬਲ ਵਿੱਚ ਨਹੀਂ ਹੈ, ਤਾਂ ਤੁਸੀਂ AI ਤੋਂ ਅੰਦਾਜ਼ਾ ਪੁੱਛ ਸਕਦੇ ਹੋ। ਅਜਿਹੇ ਅੰਕੜੇ ’ਤੇ ਹਮੇਸ਼ਾ ਲਿਖਿਆ ਹੁੰਦਾ ਹੈ ਕਿ ਇਹ AI ਦਾ ਅੰਦਾਜ਼ਾ ਹੈ।';

  @override
  String get how4 => 'ਸਭ ਤੋਂ ਸਹੀ ਮੇਲ ਚੁਣਿਆ ਜਾਂਦਾ ਹੈ';

  @override
  String get how4Note =>
      'ਦਾਲ ਤੜਕਾ ਹੈ ਜਾਂ ਦਾਲ ਮੱਖਣੀ? ਇੱਕ ਕੌਲੀ ਜਾਂ ਦੋ? AI ਚੁਣਦਾ ਹੈ।';

  @override
  String get how4More =>
      'ਇਹ ਸਿਰਫ਼ ਫ਼ੂਡ ਟੇਬਲ ਦੀਆਂ ਚੀਜ਼ਾਂ, ਮਾਤਰਾਵਾਂ ਅਤੇ ਤੇਲ ਦੇ ਚਾਰ ਪੱਧਰਾਂ ਵਿੱਚੋਂ ਚੁਣ ਸਕਦਾ ਹੈ। ਹਰ ਚੋਣ ਦੇ ਨਾਲ ਇਹ ਦੱਸਦਾ ਹੈ ਕਿ ਇਸ ਨੂੰ ਕਿੰਨਾ ਯਕੀਨ ਹੈ।';

  @override
  String get how4Judge =>
      'ਚੋਣ ਕਰਨ ਲਈ ਬਣੇ ਮਾਡਲ ਅਸਲ ਸੰਭਾਵਨਾ ਦੱਸਦੇ ਹਨ। ਬਾਕੀ ਮਾਡਲ ਆਪਣੇ ਯਕੀਨ ਦਾ ਸਿਰਫ਼ ਅੰਦਾਜ਼ਾ ਲਗਾਉਂਦੇ ਹਨ, ਇਸ ਲਈ ਐਪ ਤੁਹਾਨੂੰ ਵੱਧ ਵਾਰ ਪੁੱਛਦੀ ਹੈ।';

  @override
  String get how5 => 'ਬਾਕੀ ਜਵਾਬ ਤੁਸੀਂ ਦਿੰਦੇ ਹੋ';

  @override
  String get how5Note => 'ਜੋ ਵੀ ਪੱਕਾ ਨਹੀਂ ਹੁੰਦਾ, ਉਹ ਇੱਕ ਛੋਟਾ ਸਵਾਲ ਬਣ ਜਾਂਦਾ ਹੈ।';

  @override
  String get how5More =>
      'ਸੇਵ ਕਰਨ ਤੋਂ ਪਹਿਲਾਂ ਤੁਸੀਂ ਹਰ ਚੀਜ਼ ਅਤੇ ਹਰ ਮਾਤਰਾ ਬਦਲ ਸਕਦੇ ਹੋ। ਜਦੋਂ ਤੱਕ ਤੁਸੀਂ ਸੇਵ ਨਹੀਂ ਕਰਦੇ, ਕੁਝ ਵੀ ਸੇਵ ਨਹੀਂ ਹੁੰਦਾ।';

  @override
  String get how6 => 'ਹਿਸਾਬ ਫ਼ੋਨ ਕਰਦਾ ਹੈ';

  @override
  String get how6Note =>
      'ਚੀਜ਼ ਦੇ ਭਾਰ ਨੂੰ ਉਸ ਨਾਲ ਗੁਣਾ ਕਰਕੇ, ਜੋ ਉਸ ਦੇ 100 g ਵਿੱਚ ਹੁੰਦਾ ਹੈ।';

  @override
  String get how6Hidden =>
      'ਤੁਸੀਂ ਅੰਕੜੇ ਲੁਕਾਏ ਹੋਏ ਹਨ, ਇਸ ਲਈ ਇੱਥੇ ਕੋਈ ਉਦਾਹਰਨ ਨਹੀਂ ਦਿਖਾਈ ਗਈ।';

  @override
  String how6Sum(String portion, String food, String per100, String kcal) {
    return '$food, $portion: 100 g ਵਿੱਚ $per100 kcal ਦੇ ਹਿਸਾਬ ਨਾਲ $kcal kcal ਬਣਦੀਆਂ ਹਨ।';
  }

  @override
  String get how6Oil =>
      'ਤੇਲ ਅਤੇ ਘਿਓ ਨਾਲ ਸਭ ਤੋਂ ਵੱਧ ਫ਼ਰਕ ਪੈਂਦਾ ਹੈ, ਅਤੇ ਇਹੀ ਵੇਖਣੇ ਸਭ ਤੋਂ ਔਖੇ ਹਨ। ਉਹੀ ਦਾਲ, ਇੰਨੇ ਤੇਲ ਨਾਲ:';

  @override
  String get how7 => 'ਡਾਇਰੀ ਇਸ ਨੂੰ ਸਾਂਭਦੀ ਹੈ';

  @override
  String get how7Note => 'ਇਨਕ੍ਰਿਪਟ ਕੀਤਾ, ਅਤੇ ਸਿਰਫ਼ ਇਸ ਫ਼ੋਨ ’ਤੇ।';

  @override
  String get how7More =>
      'ਨਾ ਕੋਈ ਖਾਤਾ ਹੈ ਅਤੇ ਨਾ ਕਿਤੇ ਹੋਰ ਕੋਈ ਕਾਪੀ। ਬੈਕਅੱਪ ਇੱਕ ਫ਼ਾਈਲ ਹੈ ਜੋ ਤੁਸੀਂ ਬਣਾਉਂਦੇ ਹੋ।';

  @override
  String get how8 => 'ਤੁਹਾਨੂੰ ਸਾਰ ਮਿਲਦਾ ਹੈ';

  @override
  String get how8Note =>
      'ਤੁਹਾਡੀ ਭਾਸ਼ਾ ਵਿੱਚ ਕੁਝ ਵਾਕ, ਅਤੇ ਉਨ੍ਹਾਂ ਨੂੰ ਪੜ੍ਹਨ ਲਈ ਇੱਕ ਆਵਾਜ਼।';

  @override
  String get how8More =>
      'AI ਨੂੰ ਸਿਰਫ਼ ਤੁਹਾਡੇ ਪੱਕੇ ਕੀਤੇ ਅੰਕੜੇ ਮਿਲਦੇ ਹਨ। ਜੇ ਉਸ ਦੀ ਲਿਖਤ ਵਿੱਚ ਕੋਈ ਹੋਰ ਅੰਕੜਾ ਜਾਂ ਕੋਈ ਹੋਰ ਭਾਸ਼ਾ ਹੋਵੇ, ਤਾਂ ਐਪ ਉਸ ਨੂੰ ਰੱਦ ਕਰਕੇ ਖੁਦ ਇੱਕ ਸਾਦੀ ਲਾਈਨ ਲਿਖਦੀ ਹੈ।';

  @override
  String get howLeaves => 'ਫ਼ੋਨ ਤੋਂ ਬਾਹਰ ਕੀ ਜਾਂਦਾ ਹੈ';

  @override
  String get leavesPhoto => 'ਖਾਣੇ ਦੀ ਫ਼ੋਟੋ';

  @override
  String get leavesVoice => 'ਤੁਹਾਡੀ ਆਵਾਜ਼';

  @override
  String get leavesWords => 'ਤੁਹਾਡੇ ਸ਼ਬਦ';

  @override
  String get leavesNumbers => 'ਸਾਰ ਲਈ, ਖਾਣੇ ਦੇ ਅੰਕੜੇ ਅਤੇ ਤੁਹਾਡਾ ਟੀਚਾ';

  @override
  String get leavesNobody => 'ਇੱਥੇ ਹੀ ਰਹਿੰਦਾ ਹੈ';

  @override
  String get howLimits => 'ਇਹ ਕੀ ਨਹੀਂ ਕਰ ਸਕਦੀ';

  @override
  String get howLimit1 =>
      'ਫ਼ੋਟੋ ਵਿੱਚ ਤੇਲ, ਖੰਡ ਜਾਂ ਹੇਠਾਂ ਪਈਆਂ ਚੀਜ਼ਾਂ ਨਹੀਂ ਦਿਸਦੀਆਂ। ਇਸੇ ਲਈ ਐਪ ਪੁੱਛਦੀ ਹੈ।';

  @override
  String get howLimit2 =>
      'ਘਰ ਦਾ ਬਣਿਆ ਪਕਵਾਨ ਕਦੇ ਵੀ ਬਿਲਕੁਲ ਫ਼ੂਡ ਟੇਬਲ ਵਾਲੇ ਪਕਵਾਨ ਵਰਗਾ ਨਹੀਂ ਹੁੰਦਾ। ਸਹੀ ਅੰਕੜੇ ਦੇ ਹੋਰ ਨੇੜੇ ਪਹੁੰਚਣ ਲਈ ਚੀਜ਼ ਨੂੰ ਇੱਕ ਵਾਰ ਤੋਲੋ ਅਤੇ ਆਪਣੀ ਚੀਜ਼ ਵਜੋਂ ਸੇਵ ਕਰੋ।';

  @override
  String get howLimit3 =>
      'AI ਚੀਜ਼ ਦਾ ਗਲਤ ਨਾਂ ਵੀ ਪੂਰੇ ਯਕੀਨ ਨਾਲ ਦੱਸ ਸਕਦਾ ਹੈ। ਸੇਵ ਕਰਨ ਤੋਂ ਪਹਿਲਾਂ ਨਾਂ ਵੇਖ ਲਓ।';

  @override
  String sureWords(int share) {
    return '$share ਫ਼ੀਸਦੀ ਤੱਕ ਯਕੀਨ ਹੋਵੇ ਤਾਂ ਐਪ ਤੁਹਾਨੂੰ ਪੁੱਛਦੀ ਹੈ। ਇਸ ਤੋਂ ਵੱਧ ਹੋਵੇ ਤਾਂ ਖੁਦ ਚੁਣ ਲੈਂਦੀ ਹੈ, ਅਤੇ ਤੁਸੀਂ ਫਿਰ ਵੀ ਇਸ ਨੂੰ ਬਦਲ ਸਕਦੇ ਹੋ।';
  }

  @override
  String sureBelow(int share) {
    return '$share% ਤੋਂ ਘੱਟ ਯਕੀਨ: ਤੁਹਾਨੂੰ ਪੁੱਛਿਆ ਜਾਂਦਾ ਹੈ';
  }

  @override
  String sureAbove(int share) {
    return '$share% ਜਾਂ ਵੱਧ: ਤੁਹਾਡੇ ਲਈ ਚੁਣਿਆ ਜਾਂਦਾ ਹੈ';
  }

  @override
  String get priceNoteTokens =>
      '“ਭੇਜਣਾ” ਅਤੇ “ਜਵਾਬ” ਦੀਆਂ ਕੀਮਤਾਂ ਦਸ ਲੱਖ ਟੋਕਨਾਂ ਲਈ ਹਨ। ਟੋਕਨ ਸ਼ਬਦਾਂ ਜਾਂ ਫ਼ੋਟੋ ਦੇ ਟੁਕੜੇ ਹੁੰਦੇ ਹਨ।';

  @override
  String get appLanguage => 'ਐਪ ਦੀ ਭਾਸ਼ਾ';

  @override
  String get languageAuto => 'ਫ਼ੋਨ ਵਾਲੀ ਭਾਸ਼ਾ';

  @override
  String get languageBeta => 'ਬੀਟਾ';

  @override
  String get languageChanges =>
      'ਤੁਹਾਡੀ ਚੋਣ ਨਾਲ ਐਪ ਦੀ ਲਿਖਤ, ਸਾਡੇ ਭਾਰਤੀ ਪਕਵਾਨਾਂ ਦੇ ਨਾਂ ਅਤੇ ਖਾਣੇ ਦਾ ਸਾਰ ਬਦਲਦੇ ਹਨ। ਬਾਕੀ ਚੀਜ਼ਾਂ ਅੰਗਰੇਜ਼ੀ ਵਿੱਚ ਹੀ ਰਹਿੰਦੀਆਂ ਹਨ।';

  @override
  String languageSummaryStays(String language) {
    return 'ਸਾਰ $language ਵਿੱਚ ਹੀ ਰਹਿਣਗੇ। ਇਸ ਭਾਸ਼ਾ ਵਿੱਚ ਇਹ ਅਜੇ ਉਪਲਬਧ ਨਹੀਂ ਹਨ।';
  }

  @override
  String get languageByAi =>
      'ਇਹ ਅਨੁਵਾਦ AI ਨੇ ਲਿਖੇ ਹਨ, ਅਤੇ ਇਨ੍ਹਾਂ ਨੂੰ ਅਜੇ ਅਜਿਹੇ ਕਿਸੇ ਵਿਅਕਤੀ ਨੇ ਨਹੀਂ ਜਾਂਚਿਆ ਜਿਸ ਦੀ ਇਹ ਮਾਂ-ਬੋਲੀ ਹੋਵੇ। ਜਿਨ੍ਹਾਂ ’ਤੇ ਬੀਟਾ ਲਿਖਿਆ ਹੈ, ਉਨ੍ਹਾਂ ਵਿੱਚ ਸ਼ਾਇਦ ਵੱਧ ਗਲਤੀਆਂ ਹਨ।';

  @override
  String get languageReport => 'ਗਲਤੀ ਬਾਰੇ ਦੱਸੋ';

  @override
  String dishName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'roti': 'ਰੋਟੀ (ਫੁਲਕਾ)',
      'ghee_roti': 'ਘਿਓ ਵਾਲੀ ਰੋਟੀ',
      'paratha': 'ਸਾਦਾ ਪਰੌਂਠਾ',
      'aloo_paratha': 'ਆਲੂ ਵਾਲਾ ਪਰੌਂਠਾ',
      'naan': 'ਨਾਨ',
      'poori': 'ਪੂਰੀ',
      'jeera_rice': 'ਜੀਰਾ ਰਾਈਸ',
      'veg_pulao': 'ਵੈੱਜ ਪੁਲਾਓ',
      'chicken_biryani': 'ਚਿਕਨ ਬਿਰਿਆਨੀ',
      'veg_biryani': 'ਵੈੱਜ ਬਿਰਿਆਨੀ',
      'khichdi': 'ਮੂੰਗ ਦਾਲ ਦੀ ਖਿਚੜੀ',
      'dal_tadka': 'ਦਾਲ ਤੜਕਾ',
      'dal_makhani': 'ਦਾਲ ਮੱਖਣੀ',
      'rajma': 'ਰਾਜਮਾਂਹ ਮਸਾਲਾ',
      'chole': 'ਛੋਲੇ (ਚਨਾ ਮਸਾਲਾ)',
      'kadhi': 'ਕੜ੍ਹੀ',
      'palak_paneer': 'ਪਾਲਕ ਪਨੀਰ',
      'paneer_butter_masala': 'ਪਨੀਰ ਬਟਰ ਮਸਾਲਾ',
      'matar_paneer': 'ਮਟਰ ਪਨੀਰ',
      'aloo_gobi': 'ਆਲੂ ਗੋਭੀ',
      'aloo_sabzi': 'ਆਲੂ ਦੀ ਸਬਜ਼ੀ',
      'bhindi_masala': 'ਭਿੰਡੀ ਮਸਾਲਾ',
      'baingan_bharta': 'ਬੈਂਗਣ ਦਾ ਭੜਥਾ',
      'chicken_curry': 'ਚਿਕਨ ਕਰੀ',
      'butter_chicken': 'ਬਟਰ ਚਿਕਨ',
      'tandoori_chicken': 'ਤੰਦੂਰੀ ਚਿਕਨ',
      'mutton_curry': 'ਮਟਨ ਕਰੀ',
      'raita': 'ਖੀਰੇ ਦਾ ਰਾਇਤਾ',
      'chicken_65': 'ਚਿਕਨ 65',
      'poha': 'ਪੋਹਾ',
      'samosa': 'ਸਮੋਸਾ',
      'pakora': 'ਪਿਆਜ਼ ਦੇ ਪਕੌੜੇ',
      'parippu_vada': 'ਪਰਿੱਪੂ ਵੜਾ (ਦਾਲ ਵੜਾ)',
      'dhokla': 'ਢੋਕਲਾ',
      'besan_chilla': 'ਵੇਸਣ ਦਾ ਚਿੱਲਾ',
      'pav_bhaji': 'ਪਾਵ ਭਾਜੀ (ਸਿਰਫ਼ ਭਾਜੀ)',
      'masala_omelette': 'ਮਸਾਲਾ ਆਮਲੇਟ',
      'gulab_jamun': 'ਗੁਲਾਬ ਜਾਮਣ',
      'kheer': 'ਚੌਲਾਂ ਦੀ ਖੀਰ',
      'gajar_halwa': 'ਗਾਜਰ ਦਾ ਹਲਵਾ (ਗਜਰੇਲਾ)',
      'sooji_halwa': 'ਸੂਜੀ ਦਾ ਹਲਵਾ',
      'besan_ladoo': 'ਵੇਸਣ ਦਾ ਲੱਡੂ',
      'masala_chai_sugar': 'ਦੁੱਧ ਵਾਲੀ ਚਾਹ, ਖੰਡ ਸਮੇਤ',
      'masala_chai_plain': 'ਦੁੱਧ ਵਾਲੀ ਚਾਹ, ਬਿਨਾਂ ਖੰਡ',
      'sweet_lassi': 'ਮਿੱਠੀ ਲੱਸੀ',
      'buttermilk': 'ਨਮਕੀਨ ਲੱਸੀ (ਛਾਛ)',
      'idli': 'ਇਡਲੀ',
      'dosa': 'ਸਾਦਾ ਡੋਸਾ',
      'masala_dosa': 'ਮਸਾਲਾ ਡੋਸਾ',
      'uttapam': 'ਪਿਆਜ਼ ਵਾਲਾ ਉਤਪਮ',
      'medu_vada': 'ਮੇਦੂ ਵੜਾ',
      'upma': 'ਰਵਾ ਉਪਮਾ',
      'ven_pongal': 'ਵੇਨ ਪੋਂਗਲ',
      'sambar': 'ਸਾਂਬਰ',
      'rasam': 'ਰਸਮ',
      'coconut_chutney': 'ਨਾਰੀਅਲ ਦੀ ਚਟਣੀ',
      'lemon_rice': 'ਲੈਮਨ ਰਾਈਸ',
      'curd_rice': 'ਦਹੀਂ ਚੌਲ',
      'puttu': 'ਪੁੱਟੂ',
      'kadala_curry': 'ਕਡਲਾ ਕਰੀ (ਕਾਲੇ ਛੋਲੇ)',
      'appam': 'ਅੱਪਮ',
      'idiyappam': 'ਇਡੀਅੱਪਮ',
      'vegetable_stew': 'ਕੇਰਲ ਵੈੱਜ ਸਟੂ',
      'avial': 'ਅਵੀਅਲ',
      'cabbage_thoran': 'ਬੰਦ ਗੋਭੀ ਥੋਰਨ',
      'beans_thoran': 'ਬੀਨਜ਼ ਥੋਰਨ',
      'kerala_parotta': 'ਕੇਰਲ ਪਰੋਟਾ',
      'kerala_fish_curry': 'ਕੇਰਲ ਫ਼ਿਸ਼ ਕਰੀ',
      'fish_fry': 'ਫ਼ਿਸ਼ ਫ਼ਰਾਈ',
      'beef_ularthiyathu': 'ਕੇਰਲ ਬੀਫ਼ ਫ਼ਰਾਈ',
      'egg_curry': 'ਅੰਡਾ ਕਰੀ',
      'pazham_pori': 'ਪਜ਼ਮ ਪੋਰੀ (ਕੇਲੇ ਦੇ ਪਕੌੜੇ)',
      'banana_chips': 'ਕੇਰਲ ਕੇਲਾ ਚਿਪਸ',
      'semiya_payasam': 'ਸੇਵੀਆਂ ਦੀ ਖੀਰ (ਪਾਇਸਮ)',
      'filter_coffee_sugar': 'ਫ਼ਿਲਟਰ ਕੌਫ਼ੀ, ਖੰਡ ਸਮੇਤ',
      'filter_coffee_plain': 'ਫ਼ਿਲਟਰ ਕੌਫ਼ੀ, ਬਿਨਾਂ ਖੰਡ',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get changeAmount => 'ਮਾਤਰਾ ਬਦਲੋ';

  @override
  String get activityWalks => 'ਥੋੜ੍ਹਾ ਤੁਰਨਾ ਜਾਂ ਹਲਕੀ ਖੇਡ';

  @override
  String get activityFeet =>
      'ਕਾਫ਼ੀ ਸਮਾਂ ਖੜ੍ਹੇ ਰਹਿਣਾ ਜਾਂ ਤੁਰਨਾ, ਜਾਂ ਜ਼ਿਆਦਾਤਰ ਦਿਨ ਖੇਡ';

  @override
  String get activityJob => 'ਮਿਹਨਤ ਵਾਲਾ ਕੰਮ ਜਾਂ ਸਖ਼ਤ ਖੇਡ';

  @override
  String get activityHardest => 'ਮਿਹਨਤ ਵਾਲਾ ਕੰਮ ਅਤੇ ਸਖ਼ਤ ਖੇਡ';

  @override
  String get activityNote => 'ਵੇਟ ਟ੍ਰੇਨਿੰਗ ਤੋਂ ਬਿਨਾਂ। ਉਹ ਅੱਗੇ ਪੁੱਛਿਆ ਗਿਆ ਹੈ।';

  @override
  String get weightTraining => 'ਵੇਟ ਟ੍ਰੇਨਿੰਗ';

  @override
  String get trainingAge => 'ਮੇਰਾ ਟ੍ਰੇਨਿੰਗ ਦਾ ਤਜਰਬਾ';

  @override
  String get trainingUnder2 => '2 ਸਾਲ ਤੋਂ ਘੱਟ';

  @override
  String get training2to5 => '2 ਤੋਂ 5 ਸਾਲ';

  @override
  String get trainingOver5 => '5 ਸਾਲ ਤੋਂ ਵੱਧ';

  @override
  String get aimLoseFat => 'ਫ਼ੈਟ ਘਟਾਉਣਾ';

  @override
  String get aimBoth => 'ਦੋਵੇਂ';

  @override
  String get aimMuscle => 'ਮਸਲ ਬਣਾਉਣਾ';

  @override
  String get aimBothNote =>
      'ਭਾਰ ਓਨਾ ਹੀ, ਪਰ ਫ਼ੈਟ ਘੱਟ ਅਤੇ ਮਸਲ ਵੱਧ। ਇਹ ਨਵੀਂ ਸ਼ੁਰੂਆਤ ਕਰਨ ਵਾਲਿਆਂ ਅਤੇ ਜ਼ਿਆਦਾ ਬਾਡੀ ਫ਼ੈਟ ਵਾਲੇ ਲੋਕਾਂ ਲਈ ਸਭ ਤੋਂ ਵਧੀਆ ਕੰਮ ਕਰਦਾ ਹੈ।';

  @override
  String get paceGentle => 'ਹੌਲੀ';

  @override
  String get paceSteady => 'ਦਰਮਿਆਨੀ';

  @override
  String get paceFast => 'ਤੇਜ਼';

  @override
  String loseAbout(String weight, String percent) {
    return 'ਹਫ਼ਤੇ ਵਿੱਚ ਲਗਭਗ $weight ਘੱਟ। ਇਸ ਲਈ ਤੁਸੀਂ ਸ਼ਾਇਦ ਜਿੰਨੀ ਊਰਜਾ ਵਰਤਦੇ ਹੋ, ਉਸ ਤੋਂ $percent% ਘੱਟ ਊਰਜਾ।';
  }

  @override
  String gainAbout(String weight, String percent) {
    return 'ਹਫ਼ਤੇ ਵਿੱਚ ਲਗਭਗ $weight ਵੱਧ। ਇਸ ਲਈ ਤੁਸੀਂ ਸ਼ਾਇਦ ਜਿੰਨੀ ਊਰਜਾ ਵਰਤਦੇ ਹੋ, ਉਸ ਤੋਂ $percent% ਵੱਧ ਊਰਜਾ।';
  }

  @override
  String get gainFastNote =>
      'ਇੱਕ ਛੋਟੇ ਅਧਿਐਨ ਤੋਂ ਲੱਗਦਾ ਹੈ ਕਿ ਤੇਜ਼ੀ ਨਾਲ ਭਾਰ ਵਧਾਉਣ ’ਤੇ ਜ਼ਿਆਦਾਤਰ ਫ਼ੈਟ ਹੀ ਵਧਦੀ ਹੈ। ਬਹੁਤ ਸਾਰੇ ਲੋਕਾਂ ਲਈ ਹੌਲੀ ਰਫ਼ਤਾਰ ਕਾਫ਼ੀ ਹੈ।';

  @override
  String get bodyFat => 'ਬਾਡੀ ਫ਼ੈਟ';

  @override
  String bodyFatEstimated(String percent) {
    return 'ਲਗਭਗ $percent%, ਅੰਦਾਜ਼ਨ';
  }

  @override
  String bodyFatTape(String percent) {
    return 'ਲਗਭਗ $percent%, ਇੰਚੀ ਟੇਪ ਨਾਲ';
  }

  @override
  String bodyFatOwn(String percent) {
    return '$percent%, ਤੁਹਾਡਾ ਨੰਬਰ';
  }

  @override
  String bodyFatDrawn(String percent) {
    return 'ਲਗਭਗ $percent%, ਚਿੱਤਰ ਤੋਂ';
  }

  @override
  String get fromEstimate => 'ਅੰਦਾਜ਼ਾ';

  @override
  String get fromTape => 'ਇੰਚੀ ਟੇਪ';

  @override
  String get fromDrawing => 'ਚਿੱਤਰ';

  @override
  String get bodyFatWhy =>
      'ਪ੍ਰੋਟੀਨ ਦਾ ਹਿਸਾਬ ਲਗਾਉਣ ਲਈ ਟੀਚਾ ਤੁਹਾਡਾ ਫ਼ੈਟ ਤੋਂ ਬਿਨਾਂ ਭਾਰ ਵਰਤਦਾ ਹੈ।';

  @override
  String get bodyFatEstimateNote =>
      'ਤੁਹਾਡੇ ਕੱਦ, ਭਾਰ, ਉਮਰ ਅਤੇ ਲਿੰਗ ਤੋਂ ਹਿਸਾਬ ਲਗਾਇਆ। ਇਹ ਫ਼ਾਰਮੂਲਾ ਯੂਰਪੀ ਲੋਕਾਂ ਤੋਂ ਬਣਿਆ ਹੈ ਅਤੇ ਭਾਰਤੀਆਂ ਲਈ ਅਕਸਰ ਬਹੁਤ ਘੱਟ ਨੰਬਰ ਦਿੰਦਾ ਹੈ। ਇੰਚੀ ਟੇਪ ਨਾਲ ਮਾਪਣਾ ਬਿਹਤਰ ਹੈ।';

  @override
  String get tapeHelp =>
      'ਗਰਦਨ: ਘੰਡੀ ਦੇ ਠੀਕ ਹੇਠਾਂ। ਕਮਰ: ਮਰਦਾਂ ਲਈ ਧੁੰਨੀ ’ਤੇ, ਔਰਤਾਂ ਲਈ ਸਭ ਤੋਂ ਪਤਲੀ ਥਾਂ ’ਤੇ। ਕੁੱਲ੍ਹੇ: ਸਭ ਤੋਂ ਚੌੜੀ ਥਾਂ ’ਤੇ। ਟੇਪ ਨੂੰ ਪੱਧਰਾ ਰੱਖੋ, ਪਰ ਕੱਸੋ ਨਾ।';

  @override
  String get tapeWrong =>
      'ਇਹ ਨੰਬਰ ਆਪਸ ਵਿੱਚ ਮੇਲ ਨਹੀਂ ਖਾਂਦੇ। ਕਿਰਪਾ ਕਰਕੇ ਇੱਕ ਵਾਰ ਫਿਰ ਮਾਪੋ।';

  @override
  String get bodyFatOwnNote =>
      'ਕਿਸੇ ਸਕੈਨ ਜਾਂ ਭਾਰ ਤੋਲਣ ਵਾਲੀ ਮਸ਼ੀਨ ਤੋਂ। ਘਰ ਦੀਆਂ ਮਸ਼ੀਨਾਂ ਦਾ ਨੰਬਰ ਕਈ ਫ਼ੀਸਦੀ ਉੱਪਰ-ਹੇਠਾਂ ਹੋ ਸਕਦਾ ਹੈ।';

  @override
  String get drawingNote =>
      'ਉਹ ਚਿੱਤਰ ਚੁਣੋ ਜੋ ਤੁਹਾਡੇ ਸਰੀਰ ਨਾਲ ਸਭ ਤੋਂ ਵੱਧ ਮਿਲਦਾ ਹੈ। ਇਹ ਸਿਰਫ਼ ਮੋਟਾ ਜਿਹਾ ਅੰਦਾਜ਼ਾ ਹੈ।';

  @override
  String bodyDrawing(String percent) {
    return 'ਲਗਭਗ $percent% ਫ਼ੈਟ ਵਾਲੇ ਸਰੀਰ ਦੀ ਰੂਪਰੇਖਾ';
  }

  @override
  String useBodyFat(String percent) {
    return '$percent% ਵਰਤੋ';
  }

  @override
  String get waist => 'ਕਮਰ';

  @override
  String get neck => 'ਗਰਦਨ';

  @override
  String get hips => 'ਕੁੱਲ੍ਹੇ';

  @override
  String get unitPercent => 'ਫ਼ੀਸਦੀ';

  @override
  String get editMacros => 'ਪ੍ਰੋਟੀਨ, ਕਾਰਬਜ਼, ਫ਼ੈਟ';

  @override
  String macroPart(String percent, String grams, String unit) {
    return 'ਊਰਜਾ ਦਾ $percent%\n$grams g ਪ੍ਰਤੀ $unit';
  }

  @override
  String macroPartShort(String percent) {
    return 'ਊਰਜਾ ਦਾ $percent%';
  }

  @override
  String energyStays(String kcal) {
    return 'ਦਿਨ ਦੀ ਕੁੱਲ ਊਰਜਾ $kcal kcal ਹੀ ਰਹਿੰਦੀ ਹੈ। ਇੱਕ ਮਾਤਰਾ ਬਦਲਣ ’ਤੇ ਦੂਜੀ ਉਸੇ ਹਿਸਾਬ ਨਾਲ ਵਧ-ਘਟ ਜਾਂਦੀ ਹੈ।';
  }

  @override
  String get backToSuggested => 'ਮੁੜ ਸੁਝਾਈ ਮਾਤਰਾ ਵਰਤੋ';

  @override
  String get noteProteinLow => 'ਇਹ ਪ੍ਰੋਟੀਨ ਜ਼ਿਆਦਾਤਰ ਬਾਲਗਾਂ ਦੀ ਲੋੜ ਤੋਂ ਘੱਟ ਹੈ।';

  @override
  String get noteProteinHigh =>
      'ਜ਼ਿਆਦਾਤਰ ਲੋਕਾਂ ਨੂੰ ਇਸ ਤੋਂ ਵੱਧ ਪ੍ਰੋਟੀਨ ਦਾ ਕੋਈ ਵਾਧੂ ਫ਼ਾਇਦਾ ਨਹੀਂ ਹੁੰਦਾ।';

  @override
  String get noteFatLow =>
      'ਜੇ ਫ਼ੈਟ ਤੋਂ 20% ਤੋਂ ਘੱਟ ਊਰਜਾ ਮਿਲੇ, ਤਾਂ ਸਰੀਰ ਵਿੱਚ ਜ਼ਰੂਰੀ ਫ਼ੈਟ ਅਤੇ ਵਿਟਾਮਿਨਾਂ ਦੀ ਕਮੀ ਹੋ ਸਕਦੀ ਹੈ।';

  @override
  String get noteFatHigh =>
      'ਇੰਨੀ ਫ਼ੈਟ ਨਾਲ ਕਾਰਬਜ਼ ਲਈ ਘੱਟ ਥਾਂ ਬਚਦੀ ਹੈ, ਜਦਕਿ ਟ੍ਰੇਨਿੰਗ ਅਤੇ ਰੋਜ਼ਾਨਾ ਜ਼ਿੰਦਗੀ ਕਾਰਬਜ਼ ’ਤੇ ਚੱਲਦੀ ਹੈ।';

  @override
  String get goalTapMacro => 'ਮਾਤਰਾ ਬਦਲਣ ਲਈ ਉਸ ’ਤੇ ਟੈਪ ਕਰੋ।';

  @override
  String get goalLifterProtein =>
      'ਪ੍ਰੋਟੀਨ ਵੱਧ ਹੈ, ਕਿਉਂਕਿ ਤੁਸੀਂ ਵੇਟ ਟ੍ਰੇਨਿੰਗ ਕਰਦੇ ਹੋ। ਮਾਤਰਾ ਬਦਲਣ ਲਈ ਉਸ ’ਤੇ ਟੈਪ ਕਰੋ।';

  @override
  String get goalOwnMacros =>
      'ਇਹ ਮਾਤਰਾਵਾਂ ਤੁਸੀਂ ਬਦਲੀਆਂ ਹਨ। ਦੁਬਾਰਾ ਬਦਲਣ ਲਈ ਕਿਸੇ ’ਤੇ ਟੈਪ ਕਰੋ।';

  @override
  String get goalAskDoctor =>
      'ਜੇ ਤੁਹਾਨੂੰ ਗੁਰਦੇ ਦੀ ਬਿਮਾਰੀ ਜਾਂ ਸ਼ੂਗਰ ਹੈ, ਤਾਂ ਵੱਧ ਪ੍ਰੋਟੀਨ ਖਾਣ ਜਾਂ ਕਾਰਬਜ਼ ਬਦਲਣ ਤੋਂ ਪਹਿਲਾਂ ਡਾਕਟਰ ਨੂੰ ਪੁੱਛੋ।';

  @override
  String get warnLean =>
      'ਤੁਹਾਡੇ ਸਰੀਰ ਵਿੱਚ ਪਹਿਲਾਂ ਹੀ ਘੱਟ ਫ਼ੈਟ ਹੈ। ਹੋਰ ਘਟਾਉਣ ਨਾਲ ਮਸਲ ਅਤੇ ਸਿਹਤ ਦਾ ਨੁਕਸਾਨ ਹੋ ਸਕਦਾ ਹੈ।';

  @override
  String get moreCarbs => 'ਟ੍ਰੇਨਿੰਗ ਵਾਲੇ ਦਿਨ ਵੱਧ ਕਾਰਬਜ਼';

  @override
  String moreCarbsNote(String training, String rest) {
    return 'ਟ੍ਰੇਨਿੰਗ ਵਾਲੇ ਦਿਨ $training kcal, ਬਾਕੀ ਦਿਨ $rest kcal';
  }

  @override
  String get trainingDaysName => 'ਟ੍ਰੇਨਿੰਗ ਦੇ ਦਿਨ';

  @override
  String get unitAWeek => 'ਹਫ਼ਤੇ ਵਿੱਚ';

  @override
  String get workout => 'ਵਰਕਆਊਟ';

  @override
  String workoutGoOn(String name) {
    return 'ਜਾਰੀ ਰੱਖੋ: $name';
  }

  @override
  String workoutToday(String name) {
    return 'ਅੱਜ: $name';
  }

  @override
  String setsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ਸੈੱਟ',
      one: '$n ਸੈੱਟ',
    );
    return '$_temp0';
  }

  @override
  String minutesShort(String n) {
    return '$n ਮਿੰਟ';
  }

  @override
  String get workoutRunning => 'ਚੱਲ ਰਿਹਾ ਹੈ';

  @override
  String get startWorkout => 'ਸ਼ੁਰੂ ਕਰੋ';

  @override
  String get continueWorkout => 'ਜਾਰੀ ਰੱਖੋ';

  @override
  String get finishWorkout => 'ਵਰਕਆਊਟ ਪੂਰਾ ਕਰੋ';

  @override
  String get repeatLast => 'ਪਿਛਲਾ ਦੁਬਾਰਾ ਕਰੋ';

  @override
  String get emptyWorkout => 'ਖਾਲੀ ਵਰਕਆਊਟ';

  @override
  String get emptyWorkoutNote => 'ਨਾਲ-ਨਾਲ ਕਸਰਤਾਂ ਚੁਣਦੇ ਜਾਓ';

  @override
  String get nextWorkout => 'ਤੁਹਾਡੇ ਪਲਾਨ ਵਿੱਚ ਅਗਲਾ';

  @override
  String get otherWorkouts => 'ਜਾਂ ਕੋਈ ਹੋਰ';

  @override
  String get plans => 'ਪਲਾਨ';

  @override
  String get plansNote =>
      'ਪਲਾਨ ਸ਼ੁਰੂ ਕਰਨ ਲਈ ਉਸ ’ਤੇ ਟੈਪ ਕਰੋ। ਤੁਸੀਂ ਹਰ ਪਲਾਨ ਨੂੰ ਬਦਲ ਸਕਦੇ ਹੋ।';

  @override
  String get planFullBody => 'ਫੁੱਲ ਬਾਡੀ';

  @override
  String get planFullBodyNote =>
      'ਹਫ਼ਤੇ ਵਿੱਚ 3 ਦਿਨ, ਜਿਮ ਵਿੱਚ। ਨਵੇਂ ਲੋਕਾਂ ਲਈ ਚੰਗੀ ਸ਼ੁਰੂਆਤ।';

  @override
  String get planUpperLower => 'ਅੱਪਰ ਅਤੇ ਲੋਅਰ ਬਾਡੀ';

  @override
  String get planUpperLowerNote =>
      'ਹਫ਼ਤੇ ਵਿੱਚ 4 ਦਿਨ, ਜਿਮ ਵਿੱਚ। ਉਨ੍ਹਾਂ ਲਈ ਜੋ ਕੁਝ ਮਹੀਨੇ ਟ੍ਰੇਨਿੰਗ ਕਰ ਚੁੱਕੇ ਹਨ।';

  @override
  String get planPushPull => 'ਪੁਸ਼, ਪੁੱਲ, ਲੱਤਾਂ';

  @override
  String get planPushPullNote =>
      'ਹਫ਼ਤੇ ਵਿੱਚ 6 ਦਿਨ, ਜਿਮ ਵਿੱਚ। ਉਨ੍ਹਾਂ ਲਈ ਜਿਨ੍ਹਾਂ ਕੋਲ ਤਜਰਬਾ ਅਤੇ ਸਮਾਂ ਹੈ।';

  @override
  String get planHome => 'ਘਰ ਵਿੱਚ';

  @override
  String get planHomeNote =>
      'ਹਫ਼ਤੇ ਵਿੱਚ 3 ਦਿਨ, ਆਪਣੇ ਸਰੀਰ, ਇੱਕ ਬੈਕਪੈਕ ਅਤੇ ਇੱਕ ਕੁਰਸੀ ਨਾਲ।';

  @override
  String get ownPlan => 'ਮੇਰਾ ਆਪਣਾ ਪਲਾਨ';

  @override
  String get ownPlanNote => 'ਹਰ ਕਸਰਤ ਖੁਦ ਚੁਣੋ';

  @override
  String get sessionUpper => 'ਅੱਪਰ ਬਾਡੀ';

  @override
  String get sessionLower => 'ਲੋਅਰ ਬਾਡੀ';

  @override
  String get sessionPush => 'ਪੁਸ਼';

  @override
  String get sessionPull => 'ਪੁੱਲ';

  @override
  String get sessionLegs => 'ਲੱਤਾਂ';

  @override
  String planFollowed(String name) {
    return 'ਹੁਣ ਤੁਹਾਡਾ ਪਲਾਨ: $name';
  }

  @override
  String get planStopped => 'ਹੁਣ ਤੁਹਾਡਾ ਕੋਈ ਪਲਾਨ ਨਹੀਂ ਚੱਲ ਰਿਹਾ';

  @override
  String get planDeleted => 'ਪਲਾਨ ਮਿਟਾਇਆ ਗਿਆ';

  @override
  String get deletePlan => 'ਪਲਾਨ ਮਿਟਾਓ';

  @override
  String get copyPlan => 'ਪਲਾਨ ਕਾਪੀ ਕਰੋ';

  @override
  String copyName(String name) {
    return '$name (ਕਾਪੀ)';
  }

  @override
  String editPlan(String name) {
    return '$name ਸੋਧੋ';
  }

  @override
  String get planName => 'ਨਾਂ';

  @override
  String get workoutName => 'ਨਾਂ';

  @override
  String get addWorkout => 'ਵਰਕਆਊਟ ਜੋੜੋ';

  @override
  String get removeWorkout => 'ਇਹ ਵਰਕਆਊਟ ਹਟਾਓ';

  @override
  String get workoutRemoved => 'ਵਰਕਆਊਟ ਹਟਾਇਆ ਗਿਆ';

  @override
  String get addExercise => 'ਕਸਰਤ ਜੋੜੋ';

  @override
  String get exercises => 'ਕਸਰਤਾਂ';

  @override
  String get searchExercise => 'ਕਸਰਤ ਖੋਜੋ';

  @override
  String get noEquipment => 'ਬਿਨਾਂ ਸਾਮਾਨ';

  @override
  String ownExercise(String name) {
    return '“$name” ਜੋੜੋ';
  }

  @override
  String get ownExerciseNote => 'ਤੁਹਾਡੀ ਆਪਣੀ ਕਸਰਤ ਵਜੋਂ';

  @override
  String get ownExerciseMuscle => 'ਇਹ ਕਿਸ ਮਸਲ ਲਈ ਹੈ?';

  @override
  String get ownExerciseKind => 'ਤੁਸੀਂ ਕੀ ਦਰਜ ਕਰਦੇ ਹੋ?';

  @override
  String get kindLoad => 'ਭਾਰ';

  @override
  String get kindBody => 'ਕਿੰਨੀ ਵਾਰ';

  @override
  String get kindHold => 'ਸਕਿੰਟ';

  @override
  String get kindCardio => 'ਮਿੰਟ';

  @override
  String get muscleChest => 'ਛਾਤੀ';

  @override
  String get muscleBack => 'ਪਿੱਠ';

  @override
  String get muscleShoulders => 'ਮੋਢੇ';

  @override
  String get muscleBiceps => 'ਬਾਈਸੈਪਸ';

  @override
  String get muscleTriceps => 'ਟ੍ਰਾਈਸੈਪਸ';

  @override
  String get muscleQuads => 'ਪੱਟਾਂ ਦਾ ਅਗਲਾ ਪਾਸਾ';

  @override
  String get muscleHamstrings => 'ਪੱਟਾਂ ਦਾ ਪਿਛਲਾ ਪਾਸਾ';

  @override
  String get muscleGlutes => 'ਕੁੱਲ੍ਹੇ';

  @override
  String get muscleCalves => 'ਪਿੰਨੀਆਂ';

  @override
  String get muscleCore => 'ਕੋਰ';

  @override
  String get muscleCardio => 'ਕਾਰਡੀਓ';

  @override
  String muscleAlso(String main, String others) {
    return '$main, ਨਾਲ ਮਦਦ: $others';
  }

  @override
  String repsShort(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ਵਾਰ',
      one: '$n ਵਾਰ',
    );
    return '$_temp0';
  }

  @override
  String secondsShort(String n) {
    return '$n ਸਕਿੰਟ';
  }

  @override
  String extraWeightShort(String weight) {
    return '+$weight';
  }

  @override
  String get extraWeight => 'ਵਾਧੂ ਭਾਰ';

  @override
  String setNumber(String n) {
    return 'ਸੈੱਟ $n';
  }

  @override
  String rangeReps(String low, String high) {
    return '$low ਤੋਂ $high ਵਾਰ';
  }

  @override
  String rangeSeconds(String low, String high) {
    return '$low ਤੋਂ $high ਸਕਿੰਟ';
  }

  @override
  String rangeMinutes(String low, String high) {
    return '$low ਤੋਂ $high ਮਿੰਟ';
  }

  @override
  String get heavierNote =>
      'ਪਿਛਲੀ ਵਾਰ ਤੁਸੀਂ ਹਰ ਸੈੱਟ ਪੂਰਾ ਕੀਤਾ, ਜਿੰਨੀ ਵਾਰ ਕਰਨਾ ਸੀ ਓਨੀ ਵਾਰ। ਅੱਜ ਭਾਰ ਥੋੜ੍ਹਾ ਵੱਧ ਹੈ।';

  @override
  String get addSet => 'ਸੈੱਟ ਜੋੜੋ';

  @override
  String get deleteSet => 'ਇਹ ਸੈੱਟ ਮਿਟਾਓ';

  @override
  String get setDeleted => 'ਸੈੱਟ ਮਿਟਾਇਆ ਗਿਆ';

  @override
  String exerciseRemoved(String name) {
    return '$name ਨੂੰ ਹਟਾਇਆ ਗਿਆ';
  }

  @override
  String removeExercise(String name) {
    return '$name ਹਟਾਓ';
  }

  @override
  String setDone(String n, String name, String amount) {
    return '$name, ਸੈੱਟ $n, $amount';
  }

  @override
  String changeSet(String n, String name) {
    return '$name, ਸੈੱਟ $n ਬਦਲੋ';
  }

  @override
  String workoutSaved(String sets) {
    return 'ਵਰਕਆਊਟ ਸੇਵ ਹੋ ਗਿਆ: $sets';
  }

  @override
  String get workoutNothing =>
      'ਕੋਈ ਸੈੱਟ ਨਹੀਂ ਕੀਤਾ ਗਿਆ, ਇਸ ਲਈ ਕੁਝ ਸੇਵ ਨਹੀਂ ਹੋਇਆ';

  @override
  String get workoutDeleted => 'ਵਰਕਆਊਟ ਮਿਟਾਇਆ ਗਿਆ';

  @override
  String get deleteWorkout => 'ਵਰਕਆਊਟ ਮਿਟਾਓ';

  @override
  String get workoutNotInGoal =>
      'ਟ੍ਰੇਨਿੰਗ ਵਿੱਚ ਵਰਤੀ ਊਰਜਾ ਤੁਹਾਡੇ ਖਾਣੇ ਦੀ ਮਾਤਰਾ ਵਿੱਚ ਨਹੀਂ ਜੋੜੀ ਜਾਂਦੀ। ਤੁਹਾਡੇ ਰੋਜ਼ਾਨਾ ਟੀਚੇ ਵਿੱਚ ਟ੍ਰੇਨਿੰਗ ਦੇ ਦਿਨ ਪਹਿਲਾਂ ਹੀ ਗਿਣੇ ਹੋਏ ਹਨ।';

  @override
  String get workoutCare =>
      'ਜੇ ਕਿਤੇ ਦਰਦ ਹੋਵੇ ਤਾਂ ਰੁਕ ਜਾਓ। ਬਿਮਾਰੀ, ਸੱਟ ਜਾਂ ਗਰਭ ਅਵਸਥਾ ਵਿੱਚ, ਸ਼ੁਰੂ ਕਰਨ ਤੋਂ ਪਹਿਲਾਂ ਡਾਕਟਰ ਨੂੰ ਪੁੱਛੋ।';

  @override
  String get workoutNoExercises => 'ਪਹਿਲੀ ਕਸਰਤ ਜੋੜੋ';

  @override
  String get sets => 'ਸੈੱਟ';

  @override
  String get least => 'ਘੱਟੋ-ਘੱਟ';

  @override
  String get most => 'ਵੱਧ ਤੋਂ ਵੱਧ';

  @override
  String get workoutFailed => 'ਤੁਹਾਡੇ ਵਰਕਆਊਟ ਲੋਡ ਨਹੀਂ ਹੋਏ।';

  @override
  String get workoutGone => 'ਇਹ ਵਰਕਆਊਟ ਹੁਣ ਇੱਥੇ ਨਹੀਂ ਹੈ।';

  @override
  String get trainingTitle => 'ਟ੍ਰੇਨਿੰਗ';

  @override
  String trainingCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ਵਰਕਆਊਟ',
      one: '$n ਵਰਕਆਊਟ',
    );
    return '$_temp0';
  }

  @override
  String get setsPerWeek => 'ਹਫ਼ਤੇ ਵਿੱਚ ਹਰ ਮਸਲ ਦੇ ਸੈੱਟ';

  @override
  String setsRangeNote(String low, String high) {
    return 'ਦੋ ਲਕੀਰਾਂ $low ਤੋਂ $high ਸੈੱਟ ਦਿਖਾਉਂਦੀਆਂ ਹਨ, ਜੋ ਤੁਹਾਡੇ ਲਈ ਚੰਗੀ ਮਾਤਰਾ ਹੈ। ਜੋ ਮਸਲ ਸਿਰਫ਼ ਮਦਦ ਕਰਦਾ ਹੈ, ਉਸ ਦਾ ਸੈੱਟ ਅੱਧਾ ਗਿਣਿਆ ਜਾਂਦਾ ਹੈ।';
  }

  @override
  String muscleSets(String muscle, String sets) {
    return '$muscle: ਹਫ਼ਤੇ ਵਿੱਚ $sets ਸੈੱਟ';
  }

  @override
  String get progress => 'ਤਰੱਕੀ';

  @override
  String progressLoad(String unit) {
    return 'ਇੱਕ ਵਾਰ ਵਿੱਚ ਚੁੱਕਿਆ ਜਾ ਸਕਣ ਵਾਲਾ ਸਭ ਤੋਂ ਵੱਧ ਭਾਰ, ਅੰਦਾਜ਼ਨ, $unit ਵਿੱਚ';
  }

  @override
  String get progressReps => 'ਇੱਕ ਸੈੱਟ ਵਿੱਚ ਸਭ ਤੋਂ ਵੱਧ ਕਿੰਨੀ ਵਾਰ';

  @override
  String get progressSeconds => 'ਸਭ ਤੋਂ ਲੰਮਾ ਸੈੱਟ, ਸਕਿੰਟਾਂ ਵਿੱਚ';

  @override
  String get progressMinutes => 'ਸਭ ਤੋਂ ਲੰਮੀ ਕਸਰਤ, ਮਿੰਟਾਂ ਵਿੱਚ';

  @override
  String get progressSoon =>
      'ਇਸ ਕਸਰਤ ਵਾਲੇ ਦੂਜੇ ਵਰਕਆਊਟ ਤੋਂ ਬਾਅਦ ਲਕੀਰ ਸ਼ੁਰੂ ਹੁੰਦੀ ਹੈ।';

  @override
  String get chooseExercise => 'ਕਸਰਤ';

  @override
  String progressWords(String n, String low, String high) {
    return '$n ਵਰਕਆਊਟ, $low ਤੋਂ $high ਤੱਕ';
  }

  @override
  String get weightMissing => 'ਭਾਰ ਜੋੜੋ';

  @override
  String get checkIn => 'ਤਰੱਕੀ ਦੀ ਜਾਂਚ';

  @override
  String checkInFrom(String day) {
    return 'ਤੁਹਾਡੀ ਤਰੱਕੀ ਦੀ ਅਗਲੀ ਜਾਂਚ: $day।';
  }

  @override
  String checkInNeeds(String days, String first, String second) {
    return 'ਹਰ ਦੋ ਹਫ਼ਤਿਆਂ ਬਾਅਦ CaloLens ਜਾਂਚ ਸਕਦੀ ਹੈ ਕਿ ਤੁਹਾਡਾ ਟੀਚਾ ਕੰਮ ਕਰ ਰਿਹਾ ਹੈ ਜਾਂ ਨਹੀਂ। ਇਸ ਲਈ ਪਿਛਲੇ 14 ਦਿਨਾਂ ਵਿੱਚ 10 ਦਿਨਾਂ ਦੇ ਖਾਣੇ (ਹੁਣ $days) ਅਤੇ ਹਰ ਹਫ਼ਤੇ 4 ਸਵੇਰਾਂ ਦਾ ਭਾਰ (ਹੁਣ $first ਅਤੇ $second) ਦਰਜ ਹੋਣਾ ਚਾਹੀਦਾ ਹੈ।';
  }

  @override
  String get checkInKeep => 'ਇਸੇ ਤਰ੍ਹਾਂ ਜਾਰੀ ਰੱਖੋ';

  @override
  String get checkInLess => 'ਥੋੜ੍ਹਾ ਘੱਟ ਖਾਓ';

  @override
  String get checkInMore => 'ਥੋੜ੍ਹਾ ਵੱਧ ਖਾਓ';

  @override
  String get checkInMove => 'ਥੋੜ੍ਹਾ ਵੱਧ ਤੁਰੋ-ਫਿਰੋ';

  @override
  String get checkInMeet => 'ਪਹਿਲਾਂ ਟੀਚਾ ਪੂਰਾ ਕਰੋ';

  @override
  String get checkInNumbers => 'ਤੁਹਾਡੇ ਪਿਛਲੇ ਦੋ ਹਫ਼ਤੇ';

  @override
  String checkInDown(String weight) {
    return 'ਇੱਕ ਹਫ਼ਤੇ ਵਿੱਚ ਤੁਹਾਡਾ ਔਸਤ ਭਾਰ $weight ਘਟਿਆ।';
  }

  @override
  String checkInUp(String weight) {
    return 'ਇੱਕ ਹਫ਼ਤੇ ਵਿੱਚ ਤੁਹਾਡਾ ਔਸਤ ਭਾਰ $weight ਵਧਿਆ।';
  }

  @override
  String get checkInSame => 'ਤੁਹਾਡਾ ਔਸਤ ਭਾਰ ਓਨਾ ਹੀ ਰਿਹਾ।';

  @override
  String checkInWaist(String length) {
    return 'ਤੁਹਾਡੀ ਕਮਰ $length ਘਟੀ ਹੈ।';
  }

  @override
  String get checkInWhyKeep =>
      'ਇਹ ਤੁਹਾਡੇ ਟੀਚੇ ਨਾਲ ਮੇਲ ਖਾਂਦਾ ਹੈ, ਇਸ ਲਈ ਕੁਝ ਬਦਲਣ ਦੀ ਲੋੜ ਨਹੀਂ।';

  @override
  String get checkInWhyStuck =>
      'ਤੁਸੀਂ ਆਪਣਾ ਟੀਚਾ ਪੂਰਾ ਕੀਤਾ, ਪਰ ਇਸ ਨਾਲ ਭਾਰ ਬਹੁਤਾ ਨਹੀਂ ਘਟ ਰਿਹਾ। ਪ੍ਰੋਟੀਨ ਓਨਾ ਹੀ ਰਹਿੰਦਾ ਹੈ, ਕਾਰਬਜ਼ ਅਤੇ ਫ਼ੈਟ ਥੋੜ੍ਹੇ ਘਟਦੇ ਹਨ।';

  @override
  String get checkInWhyGain =>
      'ਮਸਲ ਜਿੰਨੀ ਤੇਜ਼ੀ ਨਾਲ ਵਧ ਸਕਦੇ ਹਨ, ਇਹ ਰਫ਼ਤਾਰ ਉਸ ਤੋਂ ਵੱਧ ਹੈ। ਪ੍ਰੋਟੀਨ ਓਨਾ ਹੀ ਰਹਿੰਦਾ ਹੈ, ਕਾਰਬਜ਼ ਅਤੇ ਫ਼ੈਟ ਥੋੜ੍ਹੇ ਘਟਦੇ ਹਨ।';

  @override
  String get checkInWhyKeepLess =>
      'ਤੁਸੀਂ ਭਾਰ ਲਗਭਗ ਓਨਾ ਹੀ ਰੱਖਣਾ ਚਾਹੁੰਦੇ ਹੋ। ਪ੍ਰੋਟੀਨ ਓਨਾ ਹੀ ਰਹਿੰਦਾ ਹੈ, ਕਾਰਬਜ਼ ਅਤੇ ਫ਼ੈਟ ਥੋੜ੍ਹੇ ਘਟਦੇ ਹਨ।';

  @override
  String get checkInWhyFast =>
      'ਇਹ ਰਫ਼ਤਾਰ ਇੰਨੀ ਤੇਜ਼ ਹੈ ਕਿ ਤੁਹਾਡੇ ਮਸਲ ਵੀ ਘਟ ਸਕਦੇ ਹਨ। ਥੋੜ੍ਹਾ ਵੱਧ ਖਾਣਾ ਉਨ੍ਹਾਂ ਨੂੰ ਬਚਾਉਣ ਵਿੱਚ ਮਦਦ ਕਰਦਾ ਹੈ।';

  @override
  String get checkInWhySlow =>
      'ਚੰਗੇ ਮਸਲ ਬਣਾਉਣ ਲਈ ਇਹ ਰਫ਼ਤਾਰ ਬਹੁਤ ਹੌਲੀ ਹੈ। ਥੋੜ੍ਹਾ ਵੱਧ ਖਾਣਾ ਮਦਦ ਕਰਦਾ ਹੈ।';

  @override
  String get checkInWhyMove =>
      'ਤੁਹਾਡਾ ਟੀਚਾ ਪਹਿਲਾਂ ਹੀ ਸਭ ਤੋਂ ਘੱਟ ਸੁਰੱਖਿਅਤ ਮਾਤਰਾ ’ਤੇ ਹੈ। ਰੋਜ਼ ਲਗਭਗ 2,000 ਕਦਮ ਵੱਧ ਤੁਰੋ, ਜਾਂ ਹਫ਼ਤੇ ਵਿੱਚ ਦੋ ਵਾਰ 30 ਮਿੰਟ ਦੀ ਆਰਾਮ ਵਾਲੀ ਸੈਰ ਅਜ਼ਮਾਓ।';

  @override
  String checkInWhyMeet(String eaten, String goal) {
    return 'ਤੁਸੀਂ ਰੋਜ਼ $eaten kcal ਖਾਧੀਆਂ, ਅਤੇ ਤੁਹਾਡਾ ਟੀਚਾ $goal ਹੈ। ਇਸ ਨੂੰ ਬਦਲਣ ਤੋਂ ਪਹਿਲਾਂ ਦੋ ਹਫ਼ਤੇ ਇਸ ਦੇ ਹੋਰ ਨੇੜੇ ਰਹਿਣ ਦੀ ਕੋਸ਼ਿਸ਼ ਕਰੋ।';
  }

  @override
  String get checkInAverage => 'ਔਸਤ ਭਾਰ';

  @override
  String checkInWeights(String before, String after) {
    return '$before, ਫਿਰ $after';
  }

  @override
  String get checkInEaten => 'ਤੁਸੀਂ ਰੋਜ਼ ਖਾਧਾ';

  @override
  String get checkInUses => 'ਤੁਹਾਡਾ ਸਰੀਰ ਰੋਜ਼ ਵਰਤਦਾ ਹੈ, ਲਗਭਗ';

  @override
  String checkInSet(String kcal) {
    return 'ਟੀਚਾ $kcal kcal ਤੈਅ ਕਰੋ';
  }

  @override
  String get checkInStay => 'ਮੇਰਾ ਟੀਚਾ ਉਹੀ ਰੱਖੋ';

  @override
  String get checkInNote =>
      'ਤੁਹਾਡੀਆਂ ਦਰਜ ਕੀਤੀਆਂ ਚੀਜ਼ਾਂ ਤੋਂ ਇਸੇ ਫ਼ੋਨ ’ਤੇ ਹਿਸਾਬ ਲਗਾਇਆ। ਇਹ ਅੰਦਾਜ਼ਾ ਹੈ, ਡਾਕਟਰੀ ਸਲਾਹ ਨਹੀਂ।';

  @override
  String get waistAdd => 'ਆਪਣੀ ਕਮਰ ਦਾ ਮਾਪ ਜੋੜੋ';

  @override
  String get waistNote =>
      'ਮਰਦਾਂ ਲਈ ਧੁੰਨੀ ’ਤੇ, ਔਰਤਾਂ ਲਈ ਸਭ ਤੋਂ ਪਤਲੀ ਥਾਂ ’ਤੇ। ਸਵੇਰੇ, ਮਹੀਨੇ ਵਿੱਚ ਇੱਕ ਜਾਂ ਦੋ ਵਾਰ।';

  @override
  String waistSaved(String length) {
    return 'ਕਮਰ ਦਾ ਮਾਪ ਸੇਵ ਹੋ ਗਿਆ: $length';
  }

  @override
  String waistOn(String length, String day) {
    return '$length, $day';
  }

  @override
  String learnedKcal(String kcal) {
    return 'ਤੁਹਾਡੀ ਤਰੱਕੀ ਦੀ ਜਾਂਚ ਤੋਂ ਪਤਾ ਲੱਗੀਆਂ ਰੋਜ਼ ਦੀਆਂ $kcal kcal ਇਸ ਵਿੱਚ ਸ਼ਾਮਲ ਹਨ।';
  }

  @override
  String get guides => 'ਲੇਖ';

  @override
  String get guide => 'ਲੇਖ';

  @override
  String get guidesIntro =>
      'ਖਾਣ-ਪੀਣ ਅਤੇ ਟ੍ਰੇਨਿੰਗ ਬਾਰੇ ਛੋਟੇ ਲੇਖ, ਉਨ੍ਹਾਂ ਦੇ ਪਿੱਛੇ ਦੇ ਅਧਿਐਨਾਂ ਸਮੇਤ।';

  @override
  String guideMinutes(String n) {
    return 'ਪੜ੍ਹਨ ਲਈ $n ਮਿੰਟ';
  }

  @override
  String get guideStudies => 'ਇਸ ਦੇ ਪਿੱਛੇ ਦੇ ਅਧਿਐਨ';

  @override
  String get guideNext => 'ਅਗਲਾ';

  @override
  String get guideBoth => 'ਫ਼ੈਟ ਘਟਾਓ ਅਤੇ ਮਸਲ ਬਣਾਓ';

  @override
  String get guideCalories => 'ਕੈਲੋਰੀਆਂ ਕਿਵੇਂ ਕੰਮ ਕਰਦੀਆਂ ਹਨ';

  @override
  String get guideProtein => 'ਭਾਰਤੀ ਖਾਣੇ ਤੋਂ ਪ੍ਰੋਟੀਨ';

  @override
  String get guideCarbsFat => 'ਕਾਰਬਜ਼ ਅਤੇ ਫ਼ੈਟ';

  @override
  String get guideAround => 'ਵਰਕਆਊਟ ਤੋਂ ਪਹਿਲਾਂ ਅਤੇ ਬਾਅਦ ਦਾ ਖਾਣਾ';

  @override
  String get guideTraining => 'ਟ੍ਰੇਨਿੰਗ ਕਿਵੇਂ ਕਰੀਏ';

  @override
  String get guideCardio => 'ਕਾਰਡੀਓ ਅਤੇ ਕਦਮ';

  @override
  String get guideSleep => 'ਨੀਂਦ ਅਤੇ ਤਣਾਅ';

  @override
  String get guideSupplements => 'ਸਪਲੀਮੈਂਟ';

  @override
  String get guideProgress => 'ਤਰੱਕੀ ਮਾਪਣਾ';

  @override
  String get guidesNote => 'ਖਾਣਾ, ਟ੍ਰੇਨਿੰਗ, ਨੀਂਦ ਅਤੇ ਹੋਰ ਬਹੁਤ ਕੁਝ';

  @override
  String get foodPictures => 'ਖਾਣ ਵਾਲੀਆਂ ਚੀਜ਼ਾਂ ਦੀਆਂ ਫ਼ੋਟੋਆਂ ਡਾਊਨਲੋਡ ਕਰੋ';

  @override
  String get foodPicturesNote =>
      'ਛੋਟੀਆਂ ਫ਼ੋਟੋਆਂ ਇਕੱਠੀਆਂ ਆਉਂਦੀਆਂ ਹਨ, ਇਸ ਲਈ ਕਿਸੇ ਨੂੰ ਪਤਾ ਨਹੀਂ ਲੱਗਦਾ ਕਿ ਤੁਸੀਂ ਕੀ ਖਾਂਦੇ ਹੋ। ਵੱਡੀ ਫ਼ੋਟੋ ਉਦੋਂ ਲੋਡ ਹੁੰਦੀ ਹੈ ਜਦੋਂ ਤੁਸੀਂ ਖਾਣ ਵਾਲੀ ਕੋਈ ਚੀਜ਼ ਖੋਲ੍ਹਦੇ ਹੋ।';

  @override
  String pictureBy(String author, String licence) {
    return 'ਫ਼ੋਟੋ: $author, $licence';
  }

  @override
  String get pictureCredits => 'ਫ਼ੋਟੋਆਂ ਕਿਸ ਨੇ ਖਿੱਚੀਆਂ';

  @override
  String get pictureCreditsIntro =>
      'ਇਹ ਫ਼ੋਟੋਆਂ Wikimedia Commons ਦੇ ਵਲੰਟੀਅਰਾਂ ਤੋਂ ਆਉਂਦੀਆਂ ਹਨ। ਇਨ੍ਹਾਂ ਨੂੰ ਛੋਟਾ ਕੀਤਾ ਗਿਆ ਹੈ, ਅਤੇ ਕੁਝ ਦੇ ਕਿਨਾਰੇ ਕੱਟੇ ਗਏ ਹਨ। ਲਾਇਸੈਂਸ ਵੇਖਣ ਲਈ ਕਿਸੇ ਫ਼ੋਟੋ ’ਤੇ ਟੈਪ ਕਰੋ।';

  @override
  String get leavesFood => 'ਤੁਸੀਂ ਖਾਣ ਵਾਲੀ ਕਿਹੜੀ ਚੀਜ਼ ਦੀ ਫ਼ੋਟੋ ਖੋਲ੍ਹਦੇ ਹੋ';

  @override
  String get foodDatabase => 'ਫ਼ੂਡ ਡਾਟਾਬੇਸ';

  @override
  String get foodDatabaseNote => 'ਹਰ ਚੀਜ਼, ਉਸ ਦੇ ਅੰਕੜੇ ਅਤੇ ਉਸ ਦੀ ਫ਼ੋਟੋ';

  @override
  String get allFoods => 'ਸਾਰੀਆਂ ਚੀਜ਼ਾਂ';

  @override
  String foodCount(int count, String shown) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$shown ਚੀਜ਼ਾਂ',
      one: '$count ਚੀਜ਼',
    );
    return '$_temp0';
  }

  @override
  String get foodSources => 'ਸਰੋਤ';

  @override
  String get foodSourcesNote =>
      'ਜਦੋਂ ਦੋ ਸਰੋਤਾਂ ਵਿੱਚ ਇੱਕੋ ਚੀਜ਼ ਹੋਵੇ, ਤਾਂ ਖੋਜ ਵਿੱਚ ਉੱਪਰਲੇ ਸਰੋਤ ਵਾਲੀ ਦਿਸਦੀ ਹੈ। ਤੁਹਾਡੇ ਦਰਜ ਕੀਤੇ ਖਾਣੇ ਉਵੇਂ ਹੀ ਰਹਿੰਦੇ ਹਨ।';

  @override
  String get yourFoods => 'ਤੁਹਾਡੀਆਂ ਚੀਜ਼ਾਂ';

  @override
  String get yourFoodsNote => 'ਹਮੇਸ਼ਾ ਚਾਲੂ, ਹਮੇਸ਼ਾ ਸਭ ਤੋਂ ਪਹਿਲਾਂ';

  @override
  String get indianDishes => 'ਭਾਰਤੀ ਪਕਵਾਨ';

  @override
  String get packagedFoods => 'ਪੈਕਟ ਵਾਲੀਆਂ ਚੀਜ਼ਾਂ';

  @override
  String get sourceUsdaLong => 'USDA ਦਾ ਫ਼ੂਡ ਡਾਟਾ';

  @override
  String moveUp(String name) {
    return '$name ਨੂੰ ਉੱਪਰ ਕਰੋ';
  }

  @override
  String moveDown(String name) {
    return '$name ਨੂੰ ਹੇਠਾਂ ਕਰੋ';
  }

  @override
  String get pictures => 'ਫ਼ੋਟੋਆਂ';

  @override
  String get picturesAll => 'ਸਾਰੀਆਂ ਫ਼ੋਟੋਆਂ ਇਸ ਫ਼ੋਨ ’ਤੇ ਰੱਖੋ';

  @override
  String picturesAllNote(String mb) {
    return '$mb MB, Wi-Fi ’ਤੇ ਬਿਹਤਰ। ਨਵੀਆਂ ਫ਼ੋਟੋਆਂ ਆਪਣੇ ਆਪ ਆਉਂਦੀਆਂ ਰਹਿਣਗੀਆਂ।';
  }

  @override
  String picturesComing(String here, String total) {
    return '$total ਵਿੱਚੋਂ $here ਆ ਗਈਆਂ';
  }

  @override
  String picturesHere(String total, String mb) {
    return 'ਸਾਰੀਆਂ $total ਆ ਗਈਆਂ, $mb MB';
  }

  @override
  String get picturesStopped =>
      'ਡਾਊਨਲੋਡ ਰੁਕ ਗਿਆ। ਆਪਣਾ ਇੰਟਰਨੈੱਟ ਕਨੈਕਸ਼ਨ ਜਾਂਚੋ, ਫਿਰ ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ।';

  @override
  String get picturesLook => 'ਨਵੀਆਂ ਫ਼ੋਟੋਆਂ ਖੋਜੋ';

  @override
  String get picturesFresh => 'ਨਵੀਆਂ ਫ਼ੋਟੋਆਂ ਆ ਗਈਆਂ';

  @override
  String get picturesSame => 'ਤੁਹਾਡੇ ਕੋਲ ਸਭ ਤੋਂ ਨਵੀਆਂ ਫ਼ੋਟੋਆਂ ਹਨ';

  @override
  String get picturesFailed =>
      'ਫ਼ੋਟੋਆਂ ਲੋਡ ਨਹੀਂ ਹੋਈਆਂ। ਆਪਣਾ ਇੰਟਰਨੈੱਟ ਕਨੈਕਸ਼ਨ ਜਾਂਚੋ।';

  @override
  String get picturesDelete => 'ਵੱਡੀਆਂ ਫ਼ੋਟੋਆਂ ਮਿਟਾਓ';

  @override
  String get picturesDeleted => 'ਵੱਡੀਆਂ ਫ਼ੋਟੋਆਂ ਮਿਟਾਈਆਂ ਗਈਆਂ';

  @override
  String get nutrientsShown => 'ਕਿਹੜੇ ਪੋਸ਼ਕ ਤੱਤ ਦਿਖਾਉਣੇ ਹਨ';

  @override
  String get nutrientsShownNote =>
      'ਪ੍ਰੋਟੀਨ, ਕਾਰਬਜ਼ ਅਤੇ ਫ਼ੈਟ ਤੋਂ ਇਲਾਵਾ। ਇਨ੍ਹਾਂ ਵਿੱਚੋਂ ਕੁਝ ਲਈ ਬਹੁਤ ਸਾਰੀਆਂ ਚੀਜ਼ਾਂ ਦਾ ਡਾਟਾ ਨਹੀਂ ਹੈ।';

  @override
  String get sugar => 'ਖੰਡ';

  @override
  String get satFat => 'ਸੈਚੁਰੇਟਿਡ ਫ਼ੈਟ';

  @override
  String get sodium => 'ਸੋਡੀਅਮ';

  @override
  String get filter => 'ਫ਼ਿਲਟਰ';

  @override
  String get filterAll => 'ਸਾਰੀਆਂ';

  @override
  String get filterEdited => 'ਸੋਧੀਆਂ';

  @override
  String get filterHidden => 'ਲੁਕਾਈਆਂ';

  @override
  String filtersOn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਫ਼ਿਲਟਰ',
      one: '$count ਫ਼ਿਲਟਰ',
    );
    return '$_temp0';
  }

  @override
  String get filterClear => 'ਫ਼ਿਲਟਰ ਹਟਾਓ';

  @override
  String filterShow(int count, String shown) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$shown ਚੀਜ਼ਾਂ ਦਿਖਾਓ',
      one: '$count ਚੀਜ਼ ਦਿਖਾਓ',
      zero: 'ਕੋਈ ਚੀਜ਼ ਨਹੀਂ',
    );
    return '$_temp0';
  }

  @override
  String get foodKind => 'ਚੀਜ਼ ਦੀ ਕਿਸਮ';

  @override
  String get foodSource => 'ਸਰੋਤ';

  @override
  String get foodOrder => 'ਤਰਤੀਬ';

  @override
  String get orderName => 'ਨਾਂ';

  @override
  String get orderKcal => 'ਸਭ ਤੋਂ ਵੱਧ ਕੈਲੋਰੀਆਂ';

  @override
  String get orderProtein => 'ਸਭ ਤੋਂ ਵੱਧ ਪ੍ਰੋਟੀਨ';

  @override
  String get kindFlatbread => 'ਰੋਟੀ ਅਤੇ ਡੋਸਾ';

  @override
  String get kindBread => 'ਬ੍ਰੈੱਡ';

  @override
  String get kindGrain => 'ਚੌਲ ਅਤੇ ਅਨਾਜ';

  @override
  String get kindCurry => 'ਦਾਲ ਅਤੇ ਕਰੀ';

  @override
  String get kindMeat => 'ਮੀਟ';

  @override
  String get kindFish => 'ਮੱਛੀ';

  @override
  String get kindEgg => 'ਅੰਡਾ';

  @override
  String get kindDairy => 'ਦੁੱਧ ਅਤੇ ਦਹੀਂ';

  @override
  String get kindVegetable => 'ਸਬਜ਼ੀਆਂ';

  @override
  String get kindFruit => 'ਫਲ';

  @override
  String get kindNut => 'ਗਿਰੀਆਂ ਅਤੇ ਬੀਜ';

  @override
  String get kindSweet => 'ਮਿਠਾਈਆਂ';

  @override
  String get kindSnack => 'ਸਨੈਕਸ';

  @override
  String get kindFastFood => 'ਫ਼ਾਸਟ ਫ਼ੂਡ';

  @override
  String get kindHotDrink => 'ਚਾਹ ਅਤੇ ਕੌਫ਼ੀ';

  @override
  String get kindDrink => 'ਠੰਢੇ ਡਰਿੰਕ';

  @override
  String get kindFat => 'ਤੇਲ ਅਤੇ ਘਿਓ';

  @override
  String get kindOther => 'ਹੋਰ';

  @override
  String get noFoodsHere => 'ਇੱਥੇ ਕੁਝ ਨਹੀਂ ਹੈ';

  @override
  String get noFoodsYours =>
      'ਜਿਹੜੀਆਂ ਚੀਜ਼ਾਂ ਤੁਸੀਂ ਖੁਦ ਜੋੜਦੇ ਹੋ, ਉਹ ਇੱਥੇ ਦਿਸਦੀਆਂ ਹਨ।';

  @override
  String get noFoodsEdited =>
      'ਕੋਈ ਵੀ ਚੀਜ਼ ਖੋਲ੍ਹੋ ਅਤੇ ਉਸ ਦੇ ਅੰਕੜੇ, ਨਾਂ ਜਾਂ ਫ਼ੋਟੋ ਬਦਲਣ ਲਈ “ਚੀਜ਼ ਸੋਧੋ” ’ਤੇ ਟੈਪ ਕਰੋ।';

  @override
  String get noFoodsFavourites =>
      'ਕਿਸੇ ਚੀਜ਼ ਦੇ ਤਾਰੇ ’ਤੇ ਟੈਪ ਕਰੋ, ਫਿਰ ਉਹ ਇੱਥੇ ਮਿਲੇਗੀ।';

  @override
  String get noFoodsHidden =>
      'ਜਿਹੜੀਆਂ ਚੀਜ਼ਾਂ ਤੁਸੀਂ ਲੁਕਾਉਂਦੇ ਹੋ, ਉਹ ਹਰ ਸੂਚੀ ਅਤੇ ਖੋਜ ਵਿੱਚੋਂ ਹਟ ਜਾਂਦੀਆਂ ਹਨ ਅਤੇ ਇੱਥੇ ਰਹਿੰਦੀਆਂ ਹਨ।';

  @override
  String get noFoodsFilter =>
      'ਕੋਈ ਚੀਜ਼ ਨਹੀਂ ਮਿਲੀ। ਘੱਟ ਫ਼ਿਲਟਰ ਜਾਂ ਕੋਈ ਹੋਰ ਸ਼ਬਦ ਅਜ਼ਮਾਓ।';

  @override
  String get noData => 'ਡਾਟਾ ਨਹੀਂ';

  @override
  String get hideFood => 'ਲੁਕਾਓ';

  @override
  String get unhideFood => 'ਮੁੜ ਦਿਖਾਓ';

  @override
  String get foodHidden => 'ਚੀਜ਼ ਲੁਕਾਈ ਗਈ। ਦਰਜ ਕੀਤੇ ਖਾਣੇ ਬਣੇ ਰਹਿਣਗੇ।';

  @override
  String get foodShown => 'ਚੀਜ਼ ਵਾਪਸ ਆ ਗਈ';

  @override
  String get addToMeal => 'ਖਾਣੇ ਵਿੱਚ ਜੋੜੋ';

  @override
  String get backToOriginal => 'ਅਸਲ ਵਾਪਸ ਲਿਆਓ';

  @override
  String get originalBack => 'ਅਸਲ ਚੀਜ਼ ਵਾਪਸ ਆ ਗਈ';

  @override
  String get similarFood => 'ਮਿਲਦੀ-ਜੁਲਦੀ ਚੀਜ਼';

  @override
  String updateOldMeals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਪੁਰਾਣੇ ਖਾਣਿਆਂ ਵਿੱਚ ਵੱਖਰੇ ਅੰਕੜੇ ਹਨ।',
      one: '$count ਪੁਰਾਣੇ ਖਾਣੇ ਵਿੱਚ ਵੱਖਰੇ ਅੰਕੜੇ ਹਨ।',
    );
    return '$_temp0';
  }

  @override
  String get updateOldMealsYes => 'ਅੱਪਡੇਟ ਕਰੋ';

  @override
  String oldMealsUpdated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਖਾਣੇ ਅੱਪਡੇਟ ਹੋਏ',
      one: '$count ਖਾਣਾ ਅੱਪਡੇਟ ਹੋਇਆ',
    );
    return '$_temp0';
  }

  @override
  String get picture => 'ਫ਼ੋਟੋ';

  @override
  String get pictureTake => 'ਫ਼ੋਟੋ ਖਿੱਚੋ';

  @override
  String get pictureChoose => 'ਐਪ ਵਿੱਚੋਂ ਚੁਣੋ';

  @override
  String get pictureNone => 'ਕੋਈ ਫ਼ੋਟੋ ਨਹੀਂ';

  @override
  String get pictureUsual => 'ਆਮ ਫ਼ੋਟੋ';

  @override
  String get pictureYours => 'ਤੁਹਾਡੀ ਫ਼ੋਟੋ';

  @override
  String get searchPictures => 'ਫ਼ੋਟੋਆਂ ਖੋਜੋ';

  @override
  String get searchPackaged => 'ਪੈਕਟ ਵਾਲੀਆਂ ਚੀਜ਼ਾਂ ਆਨਲਾਈਨ ਖੋਜੋ';

  @override
  String get searchPackagedNote =>
      'ਸਿਰਫ਼ ਇਹ ਸ਼ਬਦ Open Food Facts ਨੂੰ ਭੇਜਿਆ ਜਾਂਦਾ ਹੈ';

  @override
  String packagedNone(String query) {
    return 'Open Food Facts ਕੋਲ “$query” ਲਈ ਪੂਰੀ ਜਾਣਕਾਰੀ ਵਾਲਾ ਕੋਈ ਉਤਪਾਦ ਨਹੀਂ ਹੈ।';
  }

  @override
  String get packagedBusy =>
      'Open Food Facts ’ਤੇ ਇਸ ਵੇਲੇ ਬਹੁਤ ਜ਼ਿਆਦਾ ਖੋਜਾਂ ਹੋ ਰਹੀਆਂ ਹਨ। ਇੱਕ ਮਿੰਟ ਬਾਅਦ ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ।';

  @override
  String get ukBody =>
      'ਬਹੁਤ ਸਾਰੀਆਂ ਚੀਜ਼ਾਂ ਦਾ ਡਾਟਾ McCance and Widdowson’s Composition of Foods ਤੋਂ ਆਉਂਦਾ ਹੈ, ਜਿਸ ਨੂੰ ਯੂਕੇ ਸਰਕਾਰ ਨੇ ਪ੍ਰਕਾਸ਼ਿਤ ਕੀਤਾ ਹੈ। ਇਸ ਵਿੱਚ ਜਨਤਕ ਖੇਤਰ (ਪਬਲਿਕ ਸੈਕਟਰ) ਦੀ ਜਾਣਕਾਰੀ ਸ਼ਾਮਲ ਹੈ, ਜੋ Open Government Licence v3.0 ਹੇਠ ਲਾਇਸੈਂਸਸ਼ੁਦਾ ਹੈ। ਯੂਕੇ ਇਸ ਐਪ ਦਾ ਸਮਰਥਨ ਨਹੀਂ ਕਰਦਾ। ਇਸ ਡਾਟਾ ਦੇ ਕਾਰਬਜ਼ ਵਿੱਚ ਫ਼ਾਈਬਰ ਸ਼ਾਮਲ ਨਹੀਂ ਹੈ, USDA ਦੇ ਕਾਰਬਜ਼ ਵਿੱਚ ਸ਼ਾਮਲ ਹੈ।';

  @override
  String howToDo(String name) {
    return '$name ਕਿਵੇਂ ਕਰੀਏ';
  }

  @override
  String figureOf(String name, String muscles) {
    return '$name ਦਾ ਚਿੱਤਰ। $muscles।';
  }

  @override
  String get worksMost => 'ਸਭ ਤੋਂ ਵੱਧ ਕੰਮ';

  @override
  String get helps => 'ਮਦਦ';

  @override
  String get youNeed => 'ਕੀ ਚਾਹੀਦਾ ਹੈ';

  @override
  String get gearDumbbell => 'ਡੰਬਲ';

  @override
  String get gearBarbell => 'ਬਾਰਬੈੱਲ';

  @override
  String get gearMachine => 'ਮਸ਼ੀਨ ਜਾਂ ਕੇਬਲ';

  @override
  String get stopFigure => 'ਹਰਕਤ ਰੋਕੋ';

  @override
  String get playFigure => 'ਹਰਕਤ ਦਿਖਾਓ';

  @override
  String get figureStart => 'ਸ਼ੁਰੂਆਤ';

  @override
  String get figureEnd => 'ਅੰਤ';

  @override
  String get tipsUnchecked =>
      'ਚਿੱਤਰ ਅਤੇ ਸੁਝਾਅ CaloLens ਨੇ ਬਣਾਏ ਹਨ। ਅਜੇ ਕਿਸੇ ਟ੍ਰੇਨਰ ਨੇ ਇਹਨਾਂ ਦੀ ਜਾਂਚ ਨਹੀਂ ਕੀਤੀ।';

  @override
  String get tipsInEnglish => 'ਸੁਝਾਅ ਫ਼ਿਲਹਾਲ ਸਿਰਫ਼ ਅੰਗਰੇਜ਼ੀ ਅਤੇ ਹਿੰਦੀ ਵਿੱਚ ਹਨ।';

  @override
  String get logScan => 'ਸਕੈਨ';

  @override
  String get scanTitle => 'ਪੈਕਟ ਸਕੈਨ ਕਰੋ';

  @override
  String get scanPoint => 'ਬਾਰਕੋਡ ਜਾਂ ਪੋਸ਼ਣ ਸਾਰਣੀ';

  @override
  String get scanPointTable => 'ਕੈਮਰਾ ਪੋਸ਼ਣ ਸਾਰਣੀ ਵੱਲ ਕਰੋ';

  @override
  String get scanReading => 'ਸਾਰਣੀ ਪੜ੍ਹੀ ਜਾ ਰਹੀ ਹੈ, ਫ਼ੋਨ ਨਾ ਹਿਲਾਓ';

  @override
  String get scanReadingPhoto => 'ਫ਼ੋਟੋ ਪੜ੍ਹੀ ਜਾ ਰਹੀ ਹੈ';

  @override
  String get scanReadTable => 'ਇਸ ਦੀ ਥਾਂ ਸਾਰਣੀ ਪੜ੍ਹੋ';

  @override
  String get scanNowTable => 'ਹੁਣ ਪੋਸ਼ਣ ਸਾਰਣੀ';

  @override
  String get scanNotFound =>
      'Open Food Facts ਵਿੱਚ ਇਹ ਬਾਰਕੋਡ ਅਜੇ ਨਹੀਂ ਹੈ। ਕੈਮਰਾ ਪੋਸ਼ਣ ਸਾਰਣੀ ਵੱਲ ਕਰੋ। ਫਿਰ ਇਹ ਚੀਜ਼ ਤੁਹਾਡੀ ਸੂਚੀ ਵਿੱਚ ਰਹੇਗੀ ਅਤੇ ਦੁਬਾਰਾ ਵਰਤੀ ਜਾ ਸਕੇਗੀ।';

  @override
  String get scanNoValues =>
      'Open Food Facts ਵਿੱਚ ਇਹ ਉਤਪਾਦ ਹੈ, ਪਰ ਇਸ ਦੇ ਪੋਸ਼ਣ ਦੇ ਅੰਕੜੇ ਗਾਇਬ ਜਾਂ ਗਲਤ ਹਨ। ਕੈਮਰਾ ਪੈਕਟ ਦੀ ਪੋਸ਼ਣ ਸਾਰਣੀ ਵੱਲ ਕਰੋ।';

  @override
  String get scanTableOffline =>
      'ਜਾਂ ਕੈਮਰਾ ਪੋਸ਼ਣ ਸਾਰਣੀ ਵੱਲ ਕਰੋ। ਇਹ ਇੰਟਰਨੈੱਟ ਤੋਂ ਬਿਨਾਂ ਵੀ ਚੱਲਦਾ ਹੈ।';

  @override
  String get scanType => 'ਅੰਕੜੇ ਲਿਖੋ';

  @override
  String get scanUnclear => 'ਸਾਰਣੀ ਪੜ੍ਹਨੀ ਔਖੀ ਹੈ';

  @override
  String get scanUnclearTip => 'ਫ਼ੋਨ ਨੇੜੇ ਅਤੇ ਸਿੱਧਾ ਰੱਖੋ, ਚਮਕ ਤੋਂ ਬਚਾ ਕੇ।';

  @override
  String scanMissing(String names) {
    return 'ਨਹੀਂ ਮਿਲਿਆ: $names।';
  }

  @override
  String get scanNoTable => 'ਪੋਸ਼ਣ ਸਾਰਣੀ ਨਹੀਂ ਮਿਲੀ';

  @override
  String get scanNoTableTip =>
      'ਫ਼ੋਟੋ ਵਿੱਚ ਪੂਰੀ ਸਾਰਣੀ ਹੋਣੀ ਚਾਹੀਦੀ ਹੈ, ਅੰਗਰੇਜ਼ੀ ਵਿੱਚ ਅਤੇ ਸਾਫ਼।';

  @override
  String scanReadWith(String provider) {
    return '$provider ਤੋਂ ਪੜ੍ਹਵਾਓ';
  }

  @override
  String scanAsking(String provider) {
    return '$provider ਸਾਰਣੀ ਪੜ੍ਹ ਰਿਹਾ ਹੈ';
  }

  @override
  String get scanTableRead => 'ਸਾਰਣੀ ਪੜ੍ਹ ਲਈ ਗਈ';

  @override
  String get scanNumber => 'ਜਾਂ ਬਾਰਕੋਡ ਲਿਖੋ';

  @override
  String get scanAgain => 'ਦੁਬਾਰਾ ਸਕੈਨ ਕਰੋ';

  @override
  String get scanTableOpen => 'ਅੰਕੜੇ ਜਾਂਚਣ ਲਈ ਟੈਪ ਕਰੋ।';

  @override
  String get scanPrivacy =>
      'ਸਾਰਣੀਆਂ ਇਸੇ ਫ਼ੋਨ ’ਤੇ ਪੜ੍ਹੀਆਂ ਜਾਂਦੀਆਂ ਹਨ। ਸਿਰਫ਼ ਬਾਰਕੋਡ ਨੰਬਰ ਭੇਜਿਆ ਜਾਂਦਾ ਹੈ, Open Food Facts ਨੂੰ। ਇਸ ਦਾ ਡਾਟਾ ਵਲੰਟੀਅਰ ਦਿੰਦੇ ਹਨ, ਇਸ ਲਈ ਇਸ ਨੂੰ ਲੇਬਲ ਨਾਲ ਮਿਲਾ ਕੇ ਜਾਂਚੋ।';

  @override
  String get scanRowNote => 'ਪੋਸ਼ਣ ਸਾਰਣੀ ਤੋਂ ਇਹ ਫ਼ਾਰਮ ਭਰਦਾ ਹੈ';

  @override
  String get labelPhoto => 'ਪੋਸ਼ਣ ਸਾਰਣੀ';

  @override
  String get labelPhotoOpen => 'ਪੋਸ਼ਣ ਸਾਰਣੀ ਦੀ ਫ਼ੋਟੋ, ਖੋਲ੍ਹੋ';

  @override
  String get labelCompare => 'ਅੰਕੜੇ ਫ਼ੋਟੋ ਨਾਲ ਮਿਲਾਓ।';

  @override
  String labelDoubts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ਫ਼ੋਟੋ ਨਾਲ ਮਿਲਾਓ। $count ਅੰਕੜੇ ਜਾਂਚਣੇ ਹਨ।',
      one: 'ਫ਼ੋਟੋ ਨਾਲ ਮਿਲਾਓ। 1 ਅੰਕੜਾ ਜਾਂਚਣਾ ਹੈ।',
    );
    return '$_temp0';
  }

  @override
  String get labelCheck => 'ਜਾਂਚੋ';

  @override
  String get labelNotRead => 'ਪੜ੍ਹਿਆ ਨਹੀਂ ਗਿਆ। ਲਿਖੋ।';

  @override
  String get hundredMl => '100 ml';

  @override
  String get frontPhoto => 'ਸਾਹਮਣੇ ਵਾਲੇ ਪਾਸੇ ਦੀ ਫ਼ੋਟੋ';

  @override
  String get frontNoName =>
      'ਨਾਂ ਪੜ੍ਹਿਆ ਨਹੀਂ ਜਾ ਸਕਿਆ। ਹੁਣ ਇਹੀ ਇਸ ਚੀਜ਼ ਦੀ ਫ਼ੋਟੋ ਹੈ।';

  @override
  String get units => 'ਮਾਪ ਦੀਆਂ ਇਕਾਈਆਂ';

  @override
  String get unitsMetric => 'ਮੀਟ੍ਰਿਕ';

  @override
  String get unitsUs => 'ਅਮਰੀਕੀ';

  @override
  String get lockBackup => 'ਪਾਸਫ਼ਰੇਜ਼ ਨਾਲ ਲਾਕ ਕਰੋ';

  @override
  String get lockBackupOn =>
      'ਜਿਸ ਨੂੰ ਪਾਸਫ਼ਰੇਜ਼ ਪਤਾ ਹੈ, ਸਿਰਫ਼ ਉਹੀ ਫ਼ਾਈਲ ਖੋਲ੍ਹ ਸਕਦਾ ਹੈ।';

  @override
  String get lockBackupOff => 'ਜਿਸ ਕੋਲ ਫ਼ਾਈਲ ਹੋਵੇ, ਉਹ ਇਸ ਨੂੰ ਪੜ੍ਹ ਸਕਦਾ ਹੈ।';

  @override
  String get backupPhotos => 'ਖਾਣੇ ਦੀਆਂ ਫ਼ੋਟੋਆਂ ਜੋੜੋ';

  @override
  String backupPhotosNote(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਫ਼ੋਟੋਆਂ, ਲਗਭਗ $size',
      one: '1 ਫ਼ੋਟੋ, ਲਗਭਗ $size',
    );
    return '$_temp0';
  }

  @override
  String get backupNoPhotos => 'ਅਜੇ ਖਾਣੇ ਦੀ ਕੋਈ ਫ਼ੋਟੋ ਨਹੀਂ ਰੱਖੀ ਗਈ';

  @override
  String get backupSaving => 'ਸੇਵ ਹੋ ਰਿਹਾ ਹੈ';

  @override
  String backupSavedOpen(String file) {
    return '$file\nਇਸ ਨੂੰ ਸੁਰੱਖਿਅਤ ਥਾਂ ’ਤੇ ਰੱਖੋ। ਜਿਸ ਕੋਲ ਇਹ ਹੋਵੇ, ਉਹ ਇਸ ਨੂੰ ਪੜ੍ਹ ਸਕਦਾ ਹੈ।';
  }

  @override
  String photosRestored(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਫ਼ੋਟੋਆਂ ਮੁੜ ਆਪਣੇ ਖਾਣੇ ਨਾਲ ਆ ਗਈਆਂ ਹਨ।',
      one: '1 ਫ਼ੋਟੋ ਮੁੜ ਆਪਣੇ ਖਾਣੇ ਨਾਲ ਆ ਗਈ ਹੈ।',
    );
    return '$_temp0';
  }

  @override
  String get startSkip => 'ਛੱਡੋ';

  @override
  String get startNext => 'ਅੱਗੇ';

  @override
  String get startNotNow => 'ਹੁਣ ਨਹੀਂ';

  @override
  String get startLater => 'ਬਾਅਦ ਵਿੱਚ';

  @override
  String startPageOf(int n, int all) {
    return '$all ਵਿੱਚੋਂ ਪੰਨਾ $n';
  }

  @override
  String get startSkipped =>
      'ਤੁਹਾਡੇ ਜਵਾਬ ਸਾਂਭ ਲਏ ਗਏ ਹਨ। ਸੈਟਿੰਗਾਂ ਤੋਂ ਕਦੇ ਵੀ ਅੱਗੇ ਵਧ ਸਕਦੇ ਹੋ।';

  @override
  String get typeNumber => 'ਲਿਖਣ ਲਈ ਟੈਪ ਕਰੋ';

  @override
  String get startHello => 'ਸਤਿ ਸ੍ਰੀ ਅਕਾਲ।';

  @override
  String get startHelloNote =>
      'ਅਸੀਂ ਤਿੰਨ ਬਿੰਦੀਆਂ ਹਾਂ ਅਤੇ ਸਾਡੇ ਕੁਝ ਸਵਾਲ ਹਨ। ਹਰ ਜਵਾਬ ਬਾਅਦ ਵਿੱਚ ਬਦਲਿਆ ਜਾ ਸਕਦਾ ਹੈ।';

  @override
  String get startHaveBackup => 'ਮੇਰੇ ਕੋਲ ਬੈਕਅੱਪ ਹੈ';

  @override
  String get startPlate => 'ਤੁਹਾਡੀ ਥਾਲੀ ਵਿੱਚ ਕੀ ਹੈ?';

  @override
  String get startPlateNote =>
      'ਕੁਝ ਚੀਜ਼ਾਂ ’ਤੇ ਟੈਪ ਕਰੋ। ਚਾਹ ਵੀ ਗਿਣੀ ਜਾਂਦੀ ਹੈ। ਮਾਫ਼ ਕਰਨਾ।';

  @override
  String startPlateAdd(String food, String kcal) {
    return 'ਥਾਲੀ ਵਿੱਚ ਰੱਖੋ: $food, $kcal kcal';
  }

  @override
  String get startPlateOff => 'ਆਖ਼ਰੀ ਚੀਜ਼ ਹਟਾਓ';

  @override
  String get startAte => 'ਮੈਂ ਸੱਚਮੁੱਚ ਇਹ ਖਾਧਾ';

  @override
  String get startPlaying => 'ਬੱਸ ਖੇਡ ਸੀ';

  @override
  String get startAteSaved => 'ਇਹ ਤੁਹਾਡੀ ਡਾਇਰੀ ਵਿੱਚ ਹੈ।';

  @override
  String get startKitchen => 'ਕਿਹੜੀ ਰਸੋਈ ਘਰ ਵਰਗੀ ਲੱਗਦੀ ਹੈ?';

  @override
  String get startKitchenNote =>
      'ਇਸ ਨਾਲ ਤੁਹਾਡਾ ਖਾਣਾ ਪਛਾਣਨ ਵਿੱਚ ਮਦਦ ਮਿਲਦੀ ਹੈ। ਬਾਕੀ ਸਭ ਵੀ ਖਾਓ।';

  @override
  String get startBothKitchens => 'ਦੋਵੇਂ';

  @override
  String get startAge => 'ਤੁਹਾਡੀ ਉਮਰ ਕਿੰਨੀ ਹੈ?';

  @override
  String get startAgeNote => 'ਕੇਕ ਸਿਰਫ਼ ਸਜਾਵਟ ਲਈ ਹੈ।';

  @override
  String get startYoung =>
      'ਕੈਲੋਰੀ ਕੈਲਕੁਲੇਟਰ ਸਿਰਫ਼ ਬਾਲਗਾਂ ਲਈ ਹੈ, ਇਸ ਲਈ ਅਸੀਂ ਉਹ ਸਵਾਲ ਛੱਡ ਦਿੰਦੇ ਹਾਂ। ਬਾਕੀ ਸਭ ਤੁਹਾਡੇ ਲਈ ਵੀ ਹੈ।';

  @override
  String get startHeight => 'ਤੁਹਾਡਾ ਕੱਦ ਕਿੰਨਾ ਹੈ?';

  @override
  String get startHeightNote => 'ਹਰ ਪਲ ਹੋਰ ਲੰਮੇ।';

  @override
  String get startWeight => 'ਤੁਹਾਡਾ ਭਾਰ ਕਿੰਨਾ ਹੈ?';

  @override
  String get startWeightNote => 'ਸ਼ੁਰੂਆਤ ਲਈ ਇੱਕ ਅੰਕੜਾ, ਬੱਸ ਇੰਨਾ ਹੀ।';

  @override
  String get startFat => 'ਅਤੇ ਬਾਡੀ ਫ਼ੈਟ?';

  @override
  String get startFatNote =>
      'ਇੱਕ ਅੰਦਾਜ਼ਾ ਹੀ ਕਾਫ਼ੀ ਹੈ। ਇਸ ਨਾਲ ਸਹੀ ਪ੍ਰੋਟੀਨ ਤੈਅ ਕਰਨ ਵਿੱਚ ਮਦਦ ਮਿਲਦੀ ਹੈ।';

  @override
  String get startFatEstimate => 'ਅੰਦਾਜ਼ਾ ਲਾ ਦਿਓ';

  @override
  String get startFatChoose => 'ਚੁਣੋ ਜਾਂ ਮਾਪੋ';

  @override
  String get startMove => 'ਤੁਸੀਂ ਕਿੰਨਾ ਤੁਰਦੇ-ਫਿਰਦੇ ਹੋ?';

  @override
  String get startTraining => 'ਕੀ ਤੁਸੀਂ ਵੇਟ ਟ੍ਰੇਨਿੰਗ ਕਰਦੇ ਹੋ?';

  @override
  String get startTrainingNote => 'ਸਬਜ਼ੀ ਦੇ ਥੈਲੇ ਨਹੀਂ ਗਿਣੇ ਜਾਂਦੇ। ਫ਼ਿਲਹਾਲ।';

  @override
  String startTrainingDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'ਹਫ਼ਤੇ ਵਿੱਚ $days ਦਿਨ',
      zero: 'ਫ਼ਿਲਹਾਲ ਨਹੀਂ',
    );
    return '$_temp0';
  }

  @override
  String get startPlan => 'ਵਰਕਆਉਟ ਪਲਾਨ ਚਾਹੀਦਾ ਹੈ?';

  @override
  String get startPlanNote => 'ਇਹ ਦੱਸਦਾ ਹੈ ਕਿ ਕਿਸ ਦਿਨ ਕੀ ਕਰਨਾ ਹੈ।';

  @override
  String get startPlanFits => 'ਤੁਹਾਡੇ ਦਿਨਾਂ ਮੁਤਾਬਕ';

  @override
  String get startPlanTake => 'ਇਹ ਪਲਾਨ ਅਪਣਾਓ';

  @override
  String get startNoPlan => 'ਕੋਈ ਪਲਾਨ ਨਹੀਂ';

  @override
  String get startAim => 'ਤੁਸੀਂ ਕੀ ਚਾਹੁੰਦੇ ਹੋ?';

  @override
  String get startOwnNumber => 'ਮੈਨੂੰ ਆਪਣੀਆਂ ਕੈਲੋਰੀਆਂ ਪਤਾ ਹਨ';

  @override
  String get startCalculate => 'ਮੇਰੇ ਲਈ ਹਿਸਾਬ ਕਰੋ';

  @override
  String get startOwnNote =>
      'ਤੁਸੀਂ ਆਮ ਦਿਨ ਵਿੱਚ ਕਿੰਨੀਆਂ ਕੈਲੋਰੀਆਂ ਖਾਣੀਆਂ ਚਾਹੁੰਦੇ ਹੋ?';

  @override
  String get startGoal => 'ਤੁਹਾਡਾ ਦਿਨ ਇੱਕ ਅੰਕੜੇ ਵਿੱਚ';

  @override
  String get startApp => 'ਇਸਨੂੰ ਆਪਣਾ ਬਣਾਓ';

  @override
  String get startAppNote => 'ਤਿੰਨ ਸਵਿੱਚ, ਹਰ ਬਿੰਦੀ ਲਈ ਇੱਕ।';

  @override
  String get startLock => 'ਬੈਕਅੱਪ ਫ਼ਾਈਲਾਂ ਲਾਕ ਕਰੋ';

  @override
  String get startAi => 'ਬੋਲੋ ਜਾਂ ਫ਼ੋਟੋ ਖਿੱਚੋ';

  @override
  String get startAiNote =>
      'ਇੱਕ ਵਾਕ ਜਾਂ ਫ਼ੋਟੋ ਤੋਂ ਖਾਣਾ ਦਰਜ ਹੋ ਜਾਂਦਾ ਹੈ। ਇਸ ਲਈ ਕਿਸੇ AI ਸੇਵਾ ਦੀ ਕੁੰਜੀ ਚਾਹੀਦੀ ਹੈ। ਉਸਨੂੰ ਸਿਰਫ਼ ਉਹੀ ਮਿਲਦਾ ਹੈ ਜੋ ਤੁਸੀਂ ਭੇਜਦੇ ਹੋ।';

  @override
  String get startAiConnect => 'ਜੋੜੋ';

  @override
  String startAiConnected(String name) {
    return '$name ਜੁੜ ਗਿਆ ਹੈ।';
  }

  @override
  String get startReady => 'ਸਭ ਤਿਆਰ।';

  @override
  String get startReadyNote => 'ਬਿੰਦੀਆਂ ਹੁਣ ਥੋੜ੍ਹਾ ਸੌਣਗੀਆਂ। ਤੁਸੀਂ ਸ਼ੁਰੂ ਕਰੋ।';

  @override
  String get startNoGoal => 'ਅਜੇ ਕੋਈ ਟੀਚਾ ਨਹੀਂ। ਇਹ ਸੈਟਿੰਗਾਂ ਵਿੱਚ ਮਿਲੇਗਾ।';

  @override
  String get startAgain => 'ਸ਼ੁਰੂਆਤ ਮੁੜ ਚਲਾਓ';

  @override
  String get startAgainNote =>
      'ਤੁਹਾਡੇ ਜਵਾਬ ਭਰੇ ਹੋਣਗੇ ਅਤੇ ਦਰਜ ਕੀਤਾ ਖਾਣਾ ਸਾਂਭਿਆ ਰਹੇਗਾ।';

  @override
  String get logHoldTip =>
      'ਸੁਝਾਅ: ਜਲਦੀ ਚੁਣਨ ਲਈ “ਦਰਜ ਕਰੋ” ਨੂੰ ਦਬਾ ਕੇ ਰੱਖੋ ਅਤੇ ਉਂਗਲ ਉੱਪਰ ਸਰਕਾਓ।';

  @override
  String get notifications => 'ਨੋਟੀਫ਼ਿਕੇਸ਼ਨ';

  @override
  String get notificationsOff => 'ਸਭ ਬੰਦ';

  @override
  String get notificationsNote => 'ਖਾਣੇ, ਵਰਕਆਊਟ, ਭਾਰ ਅਤੇ ਬੈਕਅੱਪ';

  @override
  String get notificationsIntro =>
      'ਰਿਮਾਈਂਡਰ ਇਸੇ ਫ਼ੋਨ ’ਤੇ ਬਣਦੇ ਹਨ। ਇਨ੍ਹਾਂ ਵਿੱਚ ਕਦੇ ਨਹੀਂ ਦਿਸਦਾ ਕਿ ਤੁਸੀਂ ਕੀ ਖਾਧਾ ਜਾਂ ਤੁਹਾਡਾ ਭਾਰ ਕਿੰਨਾ ਹੈ।';

  @override
  String get remindMeals => 'ਖਾਣੇ ਜੋ ਅਜੇ ਦਰਜ ਨਹੀਂ ਹੋਏ';

  @override
  String get remindMealsNote => 'ਸਿਰਫ਼ ਜੇ ਖਾਣਾ ਅਜੇ ਖਾਲੀ ਹੋਵੇ';

  @override
  String remindAt(String time) {
    return '$time ’ਤੇ';
  }

  @override
  String remindUsual(String time) {
    return '$time ’ਤੇ, ਤੁਹਾਡੇ ਆਮ ਸਮੇਂ ਤੋਂ ਬਾਅਦ';
  }

  @override
  String get remindNever => 'ਤੁਸੀਂ ਇਹ ਖਾਣਾ ਦਰਜ ਨਹੀਂ ਕਰਦੇ';

  @override
  String get remindFollow => 'ਮੇਰੇ ਆਮ ਸਮੇਂ ਮੁਤਾਬਕ ਰੱਖੋ';

  @override
  String get remindWorkout => 'ਵਰਕਆਊਟ ਦੇ ਦਿਨ';

  @override
  String get remindWorkoutNote => 'ਤੁਹਾਡੇ ਪਲਾਨ ਵਾਲੇ ਦਿਨ';

  @override
  String get remindNoPlan => 'ਤੁਹਾਡੇ ਪਲਾਨ ਸ਼ੁਰੂ ਕਰਨ ’ਤੇ ਚਾਲੂ ਹੋਵੇਗਾ';

  @override
  String get remindRest => 'ਆਰਾਮ ਪੂਰਾ ਹੋਣ ’ਤੇ';

  @override
  String get remindRestNote => 'ਦੋ ਸੈੱਟਾਂ ਵਿਚਕਾਰ ਇਸ਼ਾਰਾ, ਸਕ੍ਰੀਨ ਬੰਦ ਹੋਣ ’ਤੇ ਵੀ';

  @override
  String get remindRestOpen =>
      'ਸਿਰਫ਼ ਜਦੋਂ ਐਪ ਖੁੱਲ੍ਹੀ ਹੋਵੇ। ਸਕ੍ਰੀਨ ਬੰਦ ਹੋਣ ’ਤੇ ਵੀ ਇਸ਼ਾਰਾ ਮਿਲੇ, ਇਸ ਲਈ ਫ਼ੋਨ ਵਿੱਚ ਠੀਕ ਸਮੇਂ ’ਤੇ ਇਸ਼ਾਰਾ ਦੇਣ ਦੀ ਇਜਾਜ਼ਤ ਚਾਹੀਦੀ ਹੈ।';

  @override
  String get remindAllow => 'ਇਜਾਜ਼ਤ ਦਿਓ';

  @override
  String get remindWeight => 'ਹਫ਼ਤੇ ਵਿੱਚ ਇੱਕ ਵਾਰ ਭਾਰ';

  @override
  String get remindWeightNote => 'ਸਿਰਫ਼ ਜੇ 7 ਦਿਨਾਂ ਤੋਂ ਭਾਰ ਨਹੀਂ ਤੋਲਿਆ';

  @override
  String get remindCheckIn => 'ਹਰ ਦੋ ਹਫ਼ਤਿਆਂ ਬਾਅਦ ਤਰੱਕੀ ਦੀ ਜਾਂਚ';

  @override
  String get remindCheckInNote => 'ਸਿਰਫ਼ ਜੇ ਕਾਫ਼ੀ ਖਾਣੇ ਅਤੇ ਭਾਰ ਦਰਜ ਹੋਣ';

  @override
  String get remindBackup => 'ਮਹੀਨੇ ਵਿੱਚ ਇੱਕ ਵਾਰ ਬੈਕਅੱਪ';

  @override
  String get remindBackupNote => 'ਸਿਰਫ਼ ਜੇ ਪਿਛਲੇ ਬੈਕਅੱਪ ਤੋਂ ਬਾਅਦ ਨਵੇਂ ਖਾਣੇ ਹੋਣ';

  @override
  String get remindBlocked =>
      'ਤੁਹਾਡਾ ਫ਼ੋਨ CaloLens ਦੇ ਨੋਟੀਫ਼ਿਕੇਸ਼ਨ ਨਹੀਂ ਵਿਖਾਉਂਦਾ। ਫ਼ੋਨ ਦੀਆਂ ਸੈਟਿੰਗਾਂ ਵਿੱਚ ਇਨ੍ਹਾਂ ਦੀ ਇਜਾਜ਼ਤ ਦਿਓ।';

  @override
  String get remindTest => 'ਟੈਸਟ ਭੇਜੋ';

  @override
  String get remindTestTitle => 'ਇਹ ਇੱਕ ਟੈਸਟ ਹੈ';

  @override
  String get remindTestBody => 'ਤੁਹਾਡੇ ਰਿਮਾਈਂਡਰ ਇਸ ਤਰ੍ਹਾਂ ਦੇ ਦਿਸਣਗੇ।';

  @override
  String get remindMissing => 'ਰਿਮਾਈਂਡਰ ਨਹੀਂ ਆਇਆ?';

  @override
  String get remindMissingBody =>
      'ਕੁਝ ਫ਼ੋਨ ਬੈਟਰੀ ਬਚਾਉਣ ਲਈ ਰਿਮਾਈਂਡਰ ਰੋਕ ਲੈਂਦੇ ਹਨ। ਫ਼ੋਨ ਦੀਆਂ ਸੈਟਿੰਗਾਂ ਖੋਲ੍ਹੋ, CaloLens ਚੁਣੋ ਅਤੇ ਇਸ ਨੂੰ ਆਪਣੇ ਆਪ ਸ਼ੁਰੂ ਹੋਣ ਅਤੇ ਬੈਟਰੀ ਦੀ ਹੱਦ ਤੋਂ ਬਿਨਾਂ ਚੱਲਣ ਦੀ ਇਜਾਜ਼ਤ ਦਿਓ। ਰਿਮਾਈਂਡਰ ਇੱਕ ਘੰਟੇ ਤੱਕ ਦੇਰ ਨਾਲ ਵੀ ਆ ਸਕਦਾ ਹੈ।';

  @override
  String get noticeMealBody => 'ਤੁਸੀਂ ਕੀ ਖਾਧਾ? ਬੋਲ ਕੇ ਦੱਸੋ, ਜਾਂ ਫ਼ੋਟੋ ਖਿੱਚੋ।';

  @override
  String get noticeWorkout => 'ਵਰਕਆਊਟ ਦਾ ਦਿਨ';

  @override
  String noticeWorkoutBody(String name) {
    return 'ਅਗਲਾ: $name';
  }

  @override
  String get noticeRest => 'ਆਰਾਮ ਪੂਰਾ ਹੋਇਆ';

  @override
  String get noticeRestBody => 'ਅਗਲੇ ਸੈੱਟ ਦਾ ਵੇਲਾ';

  @override
  String get noticeWeight => 'ਭਾਰ ਤੋਲਣ ਦਾ ਵੇਲਾ';

  @override
  String get noticeWeightBody =>
      'ਹਫ਼ਤੇ ਵਿੱਚ ਇੱਕ ਵਾਰ ਕਾਫ਼ੀ ਹੈ। ਅਸਲ ਗੱਲ ਇਹ ਹੈ ਕਿ ਭਾਰ ਕਿਸ ਪਾਸੇ ਜਾ ਰਿਹਾ ਹੈ।';

  @override
  String get noticeCheckIn => 'ਦੋ ਹਫ਼ਤੇ ਪੂਰੇ ਹੋਏ';

  @override
  String get noticeCheckInBody => 'ਵੇਖੋ ਕਿ ਤੁਹਾਡਾ ਟੀਚਾ ਕਿਵੇਂ ਚੱਲ ਰਿਹਾ ਹੈ।';

  @override
  String get noticeBackup => 'ਬੈਕਅੱਪ ਸੇਵ ਕਰੋ';

  @override
  String get noticeBackupBody => 'ਤੁਹਾਡੀ ਡਾਇਰੀ ਸਿਰਫ਼ ਇਸ ਫ਼ੋਨ ’ਤੇ ਹੈ।';

  @override
  String get startRemind => 'ਮੈਨੂੰ ਖਾਣਾ ਦਰਜ ਕਰਨਾ ਯਾਦ ਕਰਵਾਓ';

  @override
  String restLeft(String time) {
    return 'ਆਰਾਮ: $time';
  }

  @override
  String restOver(String time) {
    return 'ਆਰਾਮ ਪੂਰਾ ਹੋਏ ਨੂੰ $time';
  }

  @override
  String restLength(String time) {
    return '$time ਦਾ ਆਰਾਮ। ਬਦਲਣ ਲਈ ਟੈਪ ਕਰੋ।';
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
  String get startNew => 'ਕੀ ਕੈਲੋਰੀਆਂ ਗਿਣਨਾ ਤੁਹਾਡੇ ਲਈ ਨਵਾਂ ਹੈ?';

  @override
  String get startNewYes => 'ਹਾਂ, ਮੈਨੂੰ ਸਮਝਾਓ';

  @override
  String get startNewYesNote => '5 ਛੋਟੇ ਪੰਨੇ';

  @override
  String get startNewNo => 'ਮੈਂ ਪਹਿਲਾਂ ਕੈਲੋਰੀਆਂ ਗਿਣੀਆਂ ਹਨ';

  @override
  String get startNewNoNote => 'ਸਿਰਫ਼ ਇਹ ਕਿ ਖਾਣਾ ਕਿਵੇਂ ਦਰਜ ਕਰਨਾ ਹੈ';

  @override
  String get startEnergy => 'ਕੈਲੋਰੀ ਕੀ ਹੁੰਦੀ ਹੈ?';

  @override
  String get startEnergyNote =>
      'ਥੋੜ੍ਹੀ ਜਿਹੀ ਊਰਜਾ। ਇਹ ਖਾਣੇ ਤੋਂ ਮਿਲਦੀ ਹੈ ਅਤੇ ਤੁਹਾਡਾ ਸਰੀਰ ਇਸ ਨੂੰ ਵਰਤਦਾ ਹੈ, ਸੌਂਦੇ ਵੇਲੇ ਵੀ। ਐਪ ਇਸ ਨੂੰ kcal ਲਿਖਦੀ ਹੈ।';

  @override
  String get startEnergySame =>
      'ਇੱਕ ਚਮਚ ਤੇਲ ਵਿੱਚ ਲਗਭਗ ਓਨੀ ਹੀ ਊਰਜਾ ਹੁੰਦੀ ਹੈ ਜਿੰਨੀ ਇਨ੍ਹਾਂ ਵਿੱਚੋਂ ਕਿਸੇ ਇੱਕ ਵਿੱਚ:';

  @override
  String get startBalance => 'ਘੱਟ, ਓਨਾ ਹੀ ਜਾਂ ਵੱਧ ਖਾਓ ਤਾਂ?';

  @override
  String get startBalanceNote =>
      'ਤੁਹਾਡਾ ਸਰੀਰ ਜਿੰਨੀ ਊਰਜਾ ਵਰਤਦਾ ਹੈ, ਉਸ ਦੇ ਮੁਕਾਬਲੇ।';

  @override
  String get startLess => 'ਘੱਟ';

  @override
  String get startSame => 'ਓਨਾ ਹੀ';

  @override
  String get startMore => 'ਵੱਧ';

  @override
  String get startLessNote => 'ਹਫ਼ਤੇ ਲੰਘਣ ਨਾਲ ਤੁਹਾਡਾ ਭਾਰ ਹੌਲੀ ਹੌਲੀ ਘਟਦਾ ਹੈ।';

  @override
  String get startSameNote => 'ਤੁਹਾਡਾ ਭਾਰ ਲਗਭਗ ਓਨਾ ਹੀ ਰਹਿੰਦਾ ਹੈ।';

  @override
  String get startMoreNote => 'ਹਫ਼ਤੇ ਲੰਘਣ ਨਾਲ ਤੁਹਾਡਾ ਭਾਰ ਹੌਲੀ ਹੌਲੀ ਵਧਦਾ ਹੈ।';

  @override
  String get startOneDay =>
      'ਇੱਕ ਦਿਨ ਨਾਲ ਬਹੁਤ ਘੱਟ ਫ਼ਰਕ ਪੈਂਦਾ ਹੈ। ਲੂਣ ਅਤੇ ਪਾਣੀ ਨਾਲ ਵੀ ਭਾਰ ਵਧਦਾ-ਘਟਦਾ ਹੈ।';

  @override
  String get startThree => 'ਅਸੀਂ ਪ੍ਰੋਟੀਨ, ਕਾਰਬਜ਼ ਅਤੇ ਫ਼ੈਟ ਹਾਂ।';

  @override
  String get startThreeNote =>
      'ਖਾਣਾ ਸਾਡੇ ਮੇਲ ਨਾਲ ਬਣਦਾ ਹੈ। ਸਾਡੇ ਰੰਗ ਤੁਹਾਨੂੰ ਪੂਰੀ ਐਪ ਵਿੱਚ ਦਿਸਣਗੇ।';

  @override
  String get startProtein =>
      'ਤੁਹਾਡੇ ਸਰੀਰ ਨੂੰ ਬਣਾਉਂਦਾ ਅਤੇ ਉਸ ਦੀ ਮੁਰੰਮਤ ਕਰਦਾ ਹੈ। ਦਾਲ, ਦਹੀਂ, ਅੰਡੇ, ਪਨੀਰ, ਮੱਛੀ।';

  @override
  String get startCarbs => 'ਛੇਤੀ ਮਿਲਣ ਵਾਲੀ ਊਰਜਾ। ਚੌਲ, ਰੋਟੀ, ਫਲ, ਖੰਡ।';

  @override
  String get startFatIs =>
      'ਥੋੜ੍ਹੀ ਥਾਂ ਵਿੱਚ ਬਹੁਤ ਸਾਰੀ ਊਰਜਾ। ਤੇਲ, ਘਿਓ, ਮੂੰਗਫਲੀ, ਬਦਾਮ।';

  @override
  String get startDay => 'ਰੋਜ਼ ਦਾ ਇੱਕ ਅੰਕੜਾ';

  @override
  String get startDayNote =>
      'ਤੁਹਾਡਾ ਟੀਚਾ ਦੱਸਦਾ ਹੈ ਕਿ ਦਿਨ ਵਿੱਚ ਲਗਭਗ ਕਿੰਨਾ ਖਾਣਾ ਹੈ। ਇਹ ਅੰਕੜਾ ਸਿਰਫ਼ ਇੱਕ ਉਦਾਹਰਨ ਹੈ।';

  @override
  String startDayOf(Object kcal) {
    return '$kcal ਵਿੱਚੋਂ';
  }

  @override
  String get startDayWeek =>
      'ਥੋੜ੍ਹਾ ਵੱਧ ਜਾਂ ਘੱਟ ਹੋਵੇ ਤਾਂ ਠੀਕ ਹੈ। ਗੱਲ ਪੂਰੇ ਹਫ਼ਤੇ ਦੀ ਹੈ, ਇੱਕ ਦਿਨ ਦੀ ਨਹੀਂ।';

  @override
  String startLog(Object log) {
    return 'ਖਾਣ ਤੋਂ ਬਾਅਦ “$log” ’ਤੇ ਟੈਪ ਕਰੋ';
  }

  @override
  String get startLogNote =>
      'ਇਹ ਐਪ ਵਿੱਚ ਸਭ ਤੋਂ ਹੇਠਾਂ ਹਰਾ ਬਟਨ ਹੈ। ਇੱਥੇ ਅਜ਼ਮਾ ਕੇ ਵੇਖੋ। ਕੁਝ ਵੀ ਸੇਵ ਨਹੀਂ ਹੁੰਦਾ।';

  @override
  String get startLogEmpty => 'ਇੱਥੇ ਅਜੇ ਕੁਝ ਨਹੀਂ';

  @override
  String get startWay => 'ਇੱਕ ਤਰੀਕਾ ਚੁਣੋ';

  @override
  String get startWayNote =>
      'ਆਵਾਜ਼ ਅਤੇ ਫ਼ੋਟੋ ਲਈ ਕਿਸੇ AI ਸੇਵਾ ਦੀ ਕੁੰਜੀ ਚਾਹੀਦੀ ਹੈ। ਇਸ ਦੀ ਗੱਲ ਬਾਅਦ ਵਿੱਚ ਕਰਾਂਗੇ।';

  @override
  String get startCheck => 'ਜਾਂਚ ਲਓ';

  @override
  String get startCheckSaid => 'ਤੁਸੀਂ ਕਿਹਾ: “ਦਾਲ ਤੇ ਦੋ ਰੋਟੀਆਂ।”';

  @override
  String get startCheckPhoto => 'ਤੁਸੀਂ ਆਪਣੀ ਥਾਲੀ ਦੀ ਫ਼ੋਟੋ ਖਿੱਚੀ।';

  @override
  String get startCheckSearch => 'ਤੁਸੀਂ “ਦਾਲ” ਲਿਖਿਆ।';

  @override
  String get startCheckScan => 'ਤੁਸੀਂ ਕੈਮਰਾ ਪੈਕਟ ਦੇ ਸਾਹਮਣੇ ਰੱਖਿਆ।';

  @override
  String get startCheckNote =>
      'ਕੈਲੋਰੀਆਂ ਫ਼ੂਡ ਟੇਬਲ ਤੋਂ ਆਉਂਦੀਆਂ ਹਨ। ਐਪ ਵਿੱਚ ਕੋਈ ਚੀਜ਼ ਜਾਂ ਉਸ ਦੀ ਮਾਤਰਾ ਬਦਲਣ ਲਈ ਉਸ ’ਤੇ ਟੈਪ ਕਰੋ।';

  @override
  String get startLogged => 'ਬੱਸ, ਇੰਨਾ ਹੀ।';

  @override
  String get startLoggedNote =>
      'ਹਰ ਖਾਣੇ, ਸਨੈਕ ਅਤੇ ਪੀਣ ਵਾਲੀ ਚੀਜ਼ ਤੋਂ ਬਾਅਦ ਇਸੇ ਤਰ੍ਹਾਂ ਕਰੋ। ਕੁਝ ਨਾ ਲਿਖਣ ਨਾਲੋਂ ਅੰਦਾਜ਼ਾ ਚੰਗਾ ਹੈ।';

  @override
  String get startOtherWay => 'ਹੋਰ ਤਰੀਕਾ ਅਜ਼ਮਾਓ';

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
