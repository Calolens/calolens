// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Kannada (`kn`).
class AppLocalizationsKn extends AppLocalizations {
  AppLocalizationsKn([String locale = 'kn']) : super(locale);

  @override
  String get today => 'ಇಂದು';

  @override
  String get yesterday => 'ನಿನ್ನೆ';

  @override
  String get diary => 'ಡೈರಿ';

  @override
  String get trends => 'ಟ್ರೆಂಡ್ಸ್';

  @override
  String get settings => 'ಸೆಟ್ಟಿಂಗ್ಸ್';

  @override
  String get slotBreakfast => 'ಬೆಳಗಿನ ತಿಂಡಿ';

  @override
  String get slotLunch => 'ಮಧ್ಯಾಹ್ನದ ಊಟ';

  @override
  String get slotSnack => 'ಸಂಜೆ ತಿಂಡಿ';

  @override
  String get slotDinner => 'ರಾತ್ರಿ ಊಟ';

  @override
  String kcal(String value) {
    return '$value kcal';
  }

  @override
  String get protein => 'ಪ್ರೋಟೀನ್';

  @override
  String get carbs => 'ಕಾರ್ಬ್ಸ್';

  @override
  String get fatName => 'ಕೊಬ್ಬು';

  @override
  String get fiber => 'ನಾರಿನಂಶ';

  @override
  String get energy => 'ಶಕ್ತಿ';

  @override
  String unitPiece(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'ಪೀಸ್',
      one: 'ಪೀಸ್',
    );
    return '$_temp0';
  }

  @override
  String unitKatori(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'ಬಟ್ಟಲು',
      one: 'ಬಟ್ಟಲು',
    );
    return '$_temp0';
  }

  @override
  String unitBowl(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'ಬೌಲ್',
      one: 'ಬೌಲ್',
    );
    return '$_temp0';
  }

  @override
  String unitCup(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'ಕಪ್',
      one: 'ಕಪ್',
    );
    return '$_temp0';
  }

  @override
  String unitGlass(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'ಲೋಟ',
      one: 'ಲೋಟ',
    );
    return '$_temp0';
  }

  @override
  String unitPlate(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'ಪ್ಲೇಟ್',
      one: 'ಪ್ಲೇಟ್',
    );
    return '$_temp0';
  }

  @override
  String unitLadle(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'ಸೌಟು',
      one: 'ಸೌಟು',
    );
    return '$_temp0';
  }

  @override
  String get unitTablespoon => 'ಟೇಬಲ್ ಚಮಚ';

  @override
  String get unitTeaspoon => 'ಟೀ ಚಮಚ';

  @override
  String unitSlice(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'ಸ್ಲೈಸ್',
      one: 'ಸ್ಲೈಸ್',
    );
    return '$_temp0';
  }

  @override
  String unitServing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'ಸರ್ವಿಂಗ್',
      one: 'ಸರ್ವಿಂಗ್',
    );
    return '$_temp0';
  }

  @override
  String get fatNone => 'ಇಲ್ಲ';

  @override
  String get fatLittle => 'ಸ್ವಲ್ಪ';

  @override
  String get fatNormal => 'ಎಂದಿನಷ್ಟು';

  @override
  String get fatLots => 'ತುಂಬಾ';

  @override
  String get fatQuestion => 'ಎಣ್ಣೆ, ತುಪ್ಪ ಅಥವಾ ಬೆಣ್ಣೆ ಎಷ್ಟಿತ್ತು?';

  @override
  String get sourceUsda => 'USDA';

  @override
  String get sourceUk => 'ಯುಕೆ ಆಹಾರ ಡೇಟಾ';

  @override
  String get sourceRecipe => 'ನಮ್ಮ ರೆಸಿಪಿ, ಅಂದಾಜು';

  @override
  String get sourceOff => 'Open Food Facts';

  @override
  String get sourceUser => 'ನಿಮ್ಮ ಆಹಾರ';

  @override
  String get sourceAi => 'AI ಅಂದಾಜು';

  @override
  String get cancel => 'ರದ್ದುಮಾಡಿ';

  @override
  String get save => 'ಉಳಿಸಿ';

  @override
  String get done => 'ಮುಗಿಯಿತು';

  @override
  String get undo => 'ಹಿಂಪಡೆಯಿರಿ';

  @override
  String get delete => 'ಅಳಿಸಿ';

  @override
  String get remove => 'ತೆಗೆಯಿರಿ';

  @override
  String get add => 'ಸೇರಿಸಿ';

  @override
  String get search => 'ಹುಡುಕಿ';

  @override
  String get clear => 'ತೆರವುಗೊಳಿಸಿ';

  @override
  String get tryAgain => 'ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ';

  @override
  String mealsLogged(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ಊಟಗಳು ದಾಖಲಾಗಿವೆ',
      one: 'ಊಟ ದಾಖಲಾಗಿದೆ',
    );
    return '$_temp0';
  }

  @override
  String get setGoal => 'ದಿನದ ಗುರಿ ಹೊಂದಿಸಿ';

  @override
  String copyPreviousDay(int count, String day) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$day ಮಾಡಿದ $count ಊಟಗಳನ್ನು ನಕಲಿಸಿ',
      one: '$day ಮಾಡಿದ $count ಊಟವನ್ನು ನಕಲಿಸಿ',
    );
    return '$_temp0';
  }

  @override
  String copied(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಊಟಗಳನ್ನು ನಕಲಿಸಲಾಗಿದೆ',
      one: '$count ಊಟವನ್ನು ನಕಲಿಸಲಾಗಿದೆ',
    );
    return '$_temp0';
  }

  @override
  String get logSpeak => 'ಹೇಳಿ ಅಥವಾ ಟೈಪ್ ಮಾಡಿ';

  @override
  String get logPhoto => 'ಫೋಟೋ';

  @override
  String get logSearch => 'ಹುಡುಕಿ';

  @override
  String added(String food) {
    return '$food ಸೇರಿಸಲಾಗಿದೆ';
  }

  @override
  String get amount => 'ಪ್ರಮಾಣ';

  @override
  String amountInvalid(String least, String most) {
    return '$least ಮತ್ತು $most ನಡುವಿನ ಪ್ರಮಾಣವನ್ನು ನಮೂದಿಸಿ.';
  }

  @override
  String get addFavourite => 'ಮೆಚ್ಚಿನವುಗಳಿಗೆ ಸೇರಿಸಿ';

  @override
  String get removeFavourite => 'ಮೆಚ್ಚಿನವುಗಳಿಂದ ತೆಗೆಯಿರಿ';

  @override
  String get searchHint => 'ಆಹಾರಗಳನ್ನು ಹುಡುಕಿ';

  @override
  String get favourites => 'ಮೆಚ್ಚಿನವು';

  @override
  String get recent => 'ಇತ್ತೀಚಿನವು';

  @override
  String get searchFailed => 'ಹುಡುಕಲು ಆಗಲಿಲ್ಲ.';

  @override
  String noResults(String query) {
    return '“$query” ಸಿಗಲಿಲ್ಲ';
  }

  @override
  String get addOwnFood => 'ನಿಮ್ಮದೇ ಆಹಾರ ಸೇರಿಸಿ';

  @override
  String get editFood => 'ಆಹಾರ ತಿದ್ದಿ';

  @override
  String get notANumber => 'ಒಂದು ಸಂಖ್ಯೆ ನಮೂದಿಸಿ.';

  @override
  String get valuesImplausible =>
      'ಇವುಗಳ ತೂಕ ಆಹಾರದ ತೂಕಕ್ಕಿಂತಲೂ ಹೆಚ್ಚಾಗಿದೆ. ಸಂಖ್ಯೆಗಳನ್ನು ಪರಿಶೀಲಿಸಿ.';

  @override
  String get aiEstimateNote =>
      'ಈ ಸಂಖ್ಯೆಗಳು AI ಅಂದಾಜು, ಆಹಾರ ಡೇಟಾಬೇಸ್‌ನಿಂದ ಬಂದವಲ್ಲ. ಉಳಿಸುವ ಮೊದಲು ಅವುಗಳನ್ನು ಪರಿಶೀಲಿಸಿ.';

  @override
  String get foodName => 'ಆಹಾರದ ಹೆಸರು';

  @override
  String get usualMeasure => 'ಸಾಮಾನ್ಯ ಅಳತೆ';

  @override
  String get speakTitle => 'ಹೇಳಿ ಅಥವಾ ಟೈಪ್ ಮಾಡಿ';

  @override
  String get speakHint => '2 ಇಡ್ಲಿ, ಸಾಂಬಾರ್, ಸಕ್ಕರೆ ಹಾಕಿದ ಫಿಲ್ಟರ್ ಕಾಫಿ';

  @override
  String get listeningStops =>
      'ಕೇಳಿಸಿಕೊಳ್ಳುತ್ತಿದೆ. ನೀವು ಮಾತು ನಿಲ್ಲಿಸಿದರೆ ತಾನಾಗಿಯೇ ನಿಲ್ಲುತ್ತದೆ.';

  @override
  String transcribing(String provider) {
    return '$provider ನಿಮ್ಮ ಮಾತನ್ನು ಬರಹಕ್ಕೆ ಇಳಿಸುತ್ತಿದೆ';
  }

  @override
  String analysing(String provider) {
    return '$provider ಆಹಾರಗಳನ್ನು ಗುರುತಿಸುತ್ತಿದೆ';
  }

  @override
  String get matching => 'ಆಹಾರಗಳನ್ನು ಗುರುತಿಸಲಾಗುತ್ತಿದೆ';

  @override
  String get speakNeedsProvider =>
      'ಇದಕ್ಕೆ AI ಸೇವೆ ಬೇಕು. ಒಂದನ್ನು ಆರಿಸಲು ಟ್ಯಾಪ್ ಮಾಡಿ.';

  @override
  String get micDenied =>
      'ಮೈಕ್ರೋಫೋನ್ ಬಳಸಲು CaloLens ಗೆ ಅನುಮತಿ ಇಲ್ಲ. ನಿಮ್ಮ ಫೋನ್‌ನ ಸೆಟ್ಟಿಂಗ್ಸ್‌ನಲ್ಲಿ ಅನುಮತಿ ನೀಡಿ, ಅಥವಾ ನಿಮ್ಮ ಊಟವನ್ನು ಟೈಪ್ ಮಾಡಿ.';

  @override
  String get micFailed => 'ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ, ಅಥವಾ ನಿಮ್ಮ ಊಟವನ್ನು ಟೈಪ್ ಮಾಡಿ.';

  @override
  String get noFoodInText =>
      'ಅದರಲ್ಲಿ ಯಾವ ಆಹಾರವೂ ಸಿಗಲಿಲ್ಲ. ಖಾದ್ಯಗಳ ಹೆಸರು ಹೇಳಿ ನೋಡಿ, ಉದಾಹರಣೆಗೆ “2 ಇಡ್ಲಿ ಮತ್ತು ಸಾಂಬಾರ್”.';

  @override
  String get workOffline => 'ಈ ಫೋನ್‌ನಲ್ಲೇ ಗುರುತಿಸಿ';

  @override
  String get findFoods => 'ಆಹಾರಗಳನ್ನು ಗುರುತಿಸಿ';

  @override
  String get staysOnPhone =>
      'ಈ ಫೋನ್‌ನಲ್ಲೇ ಗುರುತಿಸಲಾಗುತ್ತದೆ. ಏನನ್ನೂ ಕಳುಹಿಸುವುದಿಲ್ಲ.';

  @override
  String textGoesTo(String provider) {
    return 'ನಿಮ್ಮ ಪದಗಳು ನಿಮ್ಮ ಕೀ ಮೂಲಕ $provider ಸೇವೆಗೆ ಹೋಗುತ್ತವೆ.';
  }

  @override
  String get openAiSettings => 'AI ಸೆಟ್ಟಿಂಗ್ಸ್ ತೆರೆಯಿರಿ';

  @override
  String get photoTitle => 'ಊಟದ ಫೋಟೋ';

  @override
  String get camera => 'ಕ್ಯಾಮೆರಾ';

  @override
  String get gallery => 'ಗ್ಯಾಲರಿ';

  @override
  String get noteOptional => 'ಟಿಪ್ಪಣಿ (ಐಚ್ಛಿಕ)';

  @override
  String get noteHint => 'ತುಪ್ಪದಲ್ಲಿ ಮಾಡಿದ್ದು, ಅರ್ಧ ಮಾತ್ರ ತಿಂದೆ';

  @override
  String get cameraFailed => 'ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ, ಅಥವಾ ಗ್ಯಾಲರಿಯಿಂದ ಫೋಟೋ ಆರಿಸಿ.';

  @override
  String get photoUnreadable => 'ಈ ಫೈಲ್ ಆ್ಯಪ್ ಓದಬಲ್ಲ ಫೋಟೋ ಅಲ್ಲ.';

  @override
  String get noFoodInPhoto => 'ಬೇರೆ ಫೋಟೋ ಪ್ರಯತ್ನಿಸಿ, ಅಥವಾ ಆಹಾರವನ್ನು ಹುಡುಕಿ.';

  @override
  String photoGoesTo(String provider) {
    return 'ಫೋಟೋ ನಿಮ್ಮ ಕೀ ಮೂಲಕ $provider ಸೇವೆಗೆ ಹೋಗುತ್ತದೆ, ತೆಗೆದ ಸ್ಥಳದ ಮಾಹಿತಿ ಇಲ್ಲದೆ.';
  }

  @override
  String get mealPhoto => 'ನಿಮ್ಮ ಊಟದ ಫೋಟೋ';

  @override
  String get reviewTitle => 'ನಿಮ್ಮ ಊಟವನ್ನು ಪರಿಶೀಲಿಸಿ';

  @override
  String get editMeal => 'ಊಟ ತಿದ್ದಿ';

  @override
  String pleaseCheck(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಪರಿಶೀಲಿಸಬೇಕು',
      one: 'ದಯವಿಟ್ಟು ಪರಿಶೀಲಿಸಿ',
    );
    return '$_temp0';
  }

  @override
  String get decisionsFailed =>
      'AI ಅರ್ಧದಲ್ಲೇ ನಿಂತಿತು, ಆದ್ದರಿಂದ ಪ್ರತಿಯೊಂದು ಆಹಾರವನ್ನೂ ಪರಿಶೀಲಿಸಿ.';

  @override
  String youSaid(String text) {
    return '“$text”';
  }

  @override
  String get workedOutHere => 'ಈ ಫೋನ್‌ನಲ್ಲೇ ಲೆಕ್ಕ ಹಾಕಲಾಗಿದೆ';

  @override
  String sentTo(String provider) {
    return 'ನಿಮ್ಮ ಕೀ ಮೂಲಕ $provider ಸೇವೆಗೆ ಕಳುಹಿಸಲಾಗಿದೆ';
  }

  @override
  String get addFood => 'ಆಹಾರ ಸೇರಿಸಿ';

  @override
  String get photoLimits =>
      'ಮರೆಯಾಗಿರುವ ಎಣ್ಣೆ ಅಥವಾ ಅಡಿಯಲ್ಲಿರುವ ಆಹಾರವನ್ನು ಫೋಟೋ ತೋರಿಸಲಾರದು, ಆದ್ದರಿಂದ ಪ್ರಮಾಣಗಳು ಅಂದಾಜು ಮಾತ್ರ.';

  @override
  String removed(String food) {
    return '$food ತೆಗೆಯಲಾಗಿದೆ';
  }

  @override
  String get mealDeleted => 'ಊಟ ಅಳಿಸಲಾಗಿದೆ';

  @override
  String get mealNotDeleted => 'ಊಟ ಅಳಿಸಲು ಆಗಲಿಲ್ಲ. ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get changeFood => 'ಆಹಾರ ಬದಲಿಸಿ';

  @override
  String heardAs(String name) {
    return '“$name” ಎಂಬುದರಿಂದ';
  }

  @override
  String askFood(String name) {
    return '“$name” ಇವುಗಳಲ್ಲಿ ಯಾವುದು?';
  }

  @override
  String get somethingElse => 'ಬೇರೆ ಏನೋ';

  @override
  String get askAmount => 'ಎಷ್ಟಿತ್ತು?';

  @override
  String get askHidden => 'ಸ್ವಲ್ಪ ಭಾಗ ಕಾಣದೇ ಇರಬಹುದು. ಎಷ್ಟಿತ್ತು?';

  @override
  String noMatch(String name) {
    return '“$name” ಸಿಗಲಿಲ್ಲ';
  }

  @override
  String chooseFirst(String name) {
    return '“$name” ಎಂಬುದಕ್ಕೆ ಒಂದು ಆಹಾರ ಆರಿಸಿ, ಅಥವಾ ಅದನ್ನು ತೆಗೆಯಿರಿ.';
  }

  @override
  String askForEstimate(String provider) {
    return '$provider ಸೇವೆಯಿಂದ ಅಂದಾಜು ಕೇಳಿ';
  }

  @override
  String rangeAndMacros(String low, String high, String protein) {
    return 'ಬಹುಶಃ $low ರಿಂದ $high, ಜೊತೆಗೆ $protein g ಪ್ರೋಟೀನ್';
  }

  @override
  String get saveMeal => 'ಊಟ ಉಳಿಸಿ';

  @override
  String get mealMissing => 'ಈ ಊಟ ಈಗ ನಿಮ್ಮ ಡೈರಿಯಲ್ಲಿ ಇಲ್ಲ.';

  @override
  String get savedTitle => 'ಊಟ ಉಳಿಸಲಾಗಿದೆ';

  @override
  String get writingSummary => 'ಸಾರಾಂಶ ಬರೆಯಲಾಗುತ್ತಿದೆ';

  @override
  String writtenBy(String provider) {
    return 'ನೀವು ದೃಢಪಡಿಸಿದ ಸಂಖ್ಯೆಗಳಿಂದ $provider ಬರೆದದ್ದು';
  }

  @override
  String get readAloud => 'ಓದಿ ಹೇಳಿ';

  @override
  String get preparingVoice => 'ಧ್ವನಿ ಸಿದ್ಧವಾಗುತ್ತಿದೆ';

  @override
  String summaryPlain(String foods) {
    return 'ನೀವು $foods ದಾಖಲಿಸಿದ್ದೀರಿ.';
  }

  @override
  String summaryTemplate(
    String foods,
    String kcal,
    String protein,
    String carbs,
    String fat,
  ) {
    return '$foods: $kcal kcal, ಜೊತೆಗೆ $protein g ಪ್ರೋಟೀನ್, $carbs g ಕಾರ್ಬ್ಸ್ ಮತ್ತು $fat g ಕೊಬ್ಬು.';
  }

  @override
  String get lookUp => 'ಹುಡುಕಿ';

  @override
  String get barcodeInvalid =>
      'ಆಹಾರದ ಬಾರ್‌ಕೋಡ್‌ನಲ್ಲಿ 8 ರಿಂದ 14 ಅಂಕಿಗಳು ಇರುತ್ತವೆ.';

  @override
  String get barcodeOffline =>
      'ನಿಮ್ಮ ಇಂಟರ್ನೆಟ್ ಸಂಪರ್ಕ ಪರಿಶೀಲಿಸಿ. ನೀವು ಮೊದಲು ಸ್ಕ್ಯಾನ್ ಮಾಡಿದ ಉತ್ಪನ್ನಗಳು ಆಫ್‌ಲೈನ್‌ನಲ್ಲೂ ಸಿಗುತ್ತವೆ.';

  @override
  String get barcodeUnavailable =>
      'Open Food Facts ಉತ್ತರಿಸುತ್ತಿಲ್ಲ. ಸ್ವಲ್ಪ ಸಮಯದ ನಂತರ ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get barcodeOff =>
      'ಈ ಉತ್ಪನ್ನವನ್ನು ನಿಮ್ಮ ಫೋನ್‌ನಲ್ಲಿ ಉಳಿಸಿಲ್ಲ. ಹುಡುಕುವಾಗ ಬಾರ್‌ಕೋಡ್ ಸಂಖ್ಯೆಯನ್ನು ಮಾತ್ರ Open Food Facts ಗೆ ಕಳುಹಿಸಲಾಗುತ್ತದೆ.';

  @override
  String lastDays(int count) {
    return '$count ದಿನಗಳು';
  }

  @override
  String get trendsEmpty => 'ಈ ಪುಟ ತುಂಬಲು ಕೆಲವು ಊಟಗಳನ್ನು ದಾಖಲಿಸಿ.';

  @override
  String get weight => 'ತೂಕ';

  @override
  String weightInvalid(String least, String most) {
    return '$least ಮತ್ತು $most ನಡುವಿನ ತೂಕವನ್ನು ನಮೂದಿಸಿ.';
  }

  @override
  String get goalTitle => 'ದಿನದ ಗುರಿ';

  @override
  String get goalCalculate => 'ಲೆಕ್ಕ ಹಾಕಿ';

  @override
  String get goalOwn => 'ನನ್ನ ಸಂಖ್ಯೆ';

  @override
  String get dailyEnergy => 'ನನ್ನ ಗುರಿ';

  @override
  String get age => 'ವಯಸ್ಸು';

  @override
  String get height => 'ಎತ್ತರ';

  @override
  String get sex => 'ಲಿಂಗ';

  @override
  String get sexHelp =>
      'ಸೂತ್ರಕ್ಕಾಗಿ ಮಾತ್ರ. ಉತ್ತರಿಸದಿದ್ದರೆ ಅದು ಮಧ್ಯದ ಮೌಲ್ಯವನ್ನು ಬಳಸುತ್ತದೆ.';

  @override
  String get female => 'ಹೆಣ್ಣು';

  @override
  String get male => 'ಗಂಡು';

  @override
  String get preferNotToSay => 'ಉತ್ತರ ಇಲ್ಲ';

  @override
  String get activity => 'ನನ್ನ ದೈಹಿಕ ಚಟುವಟಿಕೆ';

  @override
  String get activitySedentary => 'ಹೆಚ್ಚಾಗಿ ಕುಳಿತೇ ಇರುವುದು';

  @override
  String get pace => 'ನನಗೆ ಬೇಕಾಗಿರುವುದು';

  @override
  String get goalAdultsOnly =>
      'ಈ ಲೆಕ್ಕಾಚಾರ ವಯಸ್ಕರಿಗಾಗಿ ಮಾಡಿದ್ದು. ನಿಮಗೆ 18 ವರ್ಷ ತುಂಬಿಲ್ಲದಿದ್ದರೆ, ದಯವಿಟ್ಟು ವೈದ್ಯರನ್ನು ಅಥವಾ ಆಹಾರ ತಜ್ಞರನ್ನು ಕೇಳಿ.';

  @override
  String perDay(String kcal) {
    return 'ದಿನಕ್ಕೆ $kcal kcal';
  }

  @override
  String maintenance(String kcal) {
    return 'ನೀವು ಬಹುಶಃ ದಿನಕ್ಕೆ ಸುಮಾರು $kcal kcal ಬಳಸುತ್ತೀರಿ.';
  }

  @override
  String warnFloor(String kcal) {
    return 'ಈ ಆ್ಯಪ್ $kcal kcal ಗಿಂತ ಕಡಿಮೆ ಗುರಿಯನ್ನು ಹೊಂದಿಸುವುದಿಲ್ಲ. ಇದಕ್ಕಿಂತ ಕಡಿಮೆ ತಿನ್ನುವುದನ್ನು ವೈದ್ಯರ ಜೊತೆ ಸೇರಿ ಯೋಜಿಸಬೇಕು.';
  }

  @override
  String get warnDeficit =>
      'ನೀವು ಬಹುಶಃ ಬಳಸುವುದಕ್ಕಿಂತ ಇದು ತುಂಬಾ ಕಡಿಮೆ. ನಿಧಾನವಾಗಿ ಮಾಡಿದರೆ ಮುಂದುವರಿಸಿಕೊಂಡು ಹೋಗುವುದು ಸುಲಭ.';

  @override
  String get warnUnderweight =>
      'ನಿಮ್ಮ ಎತ್ತರಕ್ಕೆ ನಿಮ್ಮ ತೂಕ ಈಗಾಗಲೇ ಕಡಿಮೆ ಇದೆ. ಇನ್ನಷ್ಟು ಇಳಿಸುವ ಮೊದಲು ದಯವಿಟ್ಟು ವೈದ್ಯರ ಜೊತೆ ಮಾತನಾಡಿ.';

  @override
  String get notMedical =>
      'CaloLens ಅಂದಾಜುಗಳನ್ನು ನೀಡುತ್ತದೆ, ವೈದ್ಯಕೀಯ ಸಲಹೆಯನ್ನಲ್ಲ. ನೀವು ಗರ್ಭಿಣಿಯಾಗಿದ್ದರೆ, ಅನಾರೋಗ್ಯದಲ್ಲಿದ್ದರೆ ಅಥವಾ ನಿಮಗೆ ಯಾವಾಗಲಾದರೂ ಆಹಾರ ಸೇವನೆಯ ಅಸ್ವಸ್ಥತೆ (ಈಟಿಂಗ್ ಡಿಸಾರ್ಡರ್) ಉಂಟಾಗಿದ್ದರೆ, ದಯವಿಟ್ಟು ಮೊದಲು ತಜ್ಞರನ್ನು ಕೇಳಿ.';

  @override
  String get saveGoal => 'ಗುರಿ ಉಳಿಸಿ';

  @override
  String get inUse => 'ಬಳಕೆಯಲ್ಲಿದೆ';

  @override
  String get offlineNow => 'ಈ ಫೋನ್ ಮಾತ್ರ';

  @override
  String agreeAgain(String provider) {
    return 'ನೀವು ಮತ್ತೊಮ್ಮೆ ಒಪ್ಪುವವರೆಗೆ $provider ಕಾಯುತ್ತದೆ';
  }

  @override
  String get customServer => 'ನಿಮ್ಮ ಸ್ವಂತ ಸರ್ವರ್';

  @override
  String get sarvamNote => 'ಎಲ್ಲವೂ, ಭಾರತೀಯ ಭಾಷೆಗಳಿಗಾಗಿ ಮಾಡಿದ್ದು';

  @override
  String get openaiNote => 'ಫೋಟೋ ಮತ್ತು ಮಾತು, ಓದಿ ಹೇಳುವುದಿಲ್ಲ';

  @override
  String get anthropicNote => 'ಫೋಟೋ ಮತ್ತು ಬರಹ, ಮಾತು ಇಲ್ಲ';

  @override
  String get customNote => 'OpenAI ಜೊತೆ ಹೊಂದಿಕೊಳ್ಳುವ ಯಾವುದೇ ವಿಳಾಸ';

  @override
  String get sarvamData =>
      'ಫೋಟೋಗಳಿಗೆ Sarvam ಹೋಸ್ಟ್ ಮಾಡುವ ಓಪನ್ ಮಾಡೆಲ್‌ಗಳನ್ನು ಬಳಸಲಾಗುತ್ತದೆ. AI ತರಬೇತಿಯ ಬಗ್ಗೆ Sarvam ನ ದಾಖಲೆಗಳು ಒಂದಕ್ಕೊಂದು ಹೊಂದುವುದಿಲ್ಲ. ನೀವು ಬೇಡ ಎಂದು ಆರಿಸದಿದ್ದರೆ ವಿಷಯವನ್ನು ಬಳಸಲಾಗುತ್ತದೆ ಎಂದು ಅದರ ಗೌಪ್ಯತಾ ನೀತಿ ಹೇಳುತ್ತದೆ. ನೀವು ಬೇಕು ಎಂದು ಆರಿಸದಿದ್ದರೆ ಬಳಸಲಾಗುವುದಿಲ್ಲ ಎಂದು ಅದರ ಪರವಾನಗಿ ಹೇಳುತ್ತದೆ. ನಿಮ್ಮ Sarvam ಖಾತೆಯಲ್ಲಿ ಈ ಸೆಟ್ಟಿಂಗ್ ಪರಿಶೀಲಿಸಿ.';

  @override
  String get openaiData =>
      'ನಿಮ್ಮ ಡೇಟಾವನ್ನು ಎಷ್ಟು ಕಾಲ ಇಟ್ಟುಕೊಳ್ಳಲಾಗುತ್ತದೆ ಮತ್ತು ಹೇಗೆ ಬಳಸಲಾಗುತ್ತದೆ ಎಂಬುದನ್ನು OpenAI ನ ಸ್ವಂತ ನಿಯಮಗಳು ನಿರ್ಧರಿಸುತ್ತವೆ. ಒಪ್ಪುವ ಮೊದಲು ಅದರ ಗೌಪ್ಯತಾ ನೀತಿಯನ್ನು ಓದಿ.';

  @override
  String get anthropicData =>
      'ನಿಮ್ಮ ಡೇಟಾವನ್ನು ಎಷ್ಟು ಕಾಲ ಇಟ್ಟುಕೊಳ್ಳಲಾಗುತ್ತದೆ ಮತ್ತು ಹೇಗೆ ಬಳಸಲಾಗುತ್ತದೆ ಎಂಬುದನ್ನು Anthropic ನ ಸ್ವಂತ ನಿಯಮಗಳು ನಿರ್ಧರಿಸುತ್ತವೆ. ಡೀಫಾಲ್ಟ್ ಮಾಡೆಲ್‌ಗೆ ಡೇಟಾವನ್ನು 30 ದಿನ ಇಟ್ಟುಕೊಳ್ಳುವುದು ಅಗತ್ಯ. ಒಪ್ಪುವ ಮೊದಲು ಅದರ ಗೌಪ್ಯತಾ ನೀತಿಯನ್ನು ಓದಿ.';

  @override
  String get customData =>
      'ಈ ಸರ್ವರ್ ನಡೆಸುವವರು ನೀವು ಕಳುಹಿಸುವುದನ್ನು ಓದಬಹುದು. ನಿಮಗೆ ನಂಬಿಕೆ ಇರುವ ಸರ್ವರ್ ಅನ್ನು ಮಾತ್ರ ಬಳಸಿ.';

  @override
  String get sendsPhoto =>
      'ವಿಶ್ಲೇಷಿಸಲು ನೀವು ಆರಿಸುವ ಊಟದ ಫೋಟೋಗಳು, ಗಾತ್ರ ಕಡಿಮೆ ಮಾಡಿ, ಸ್ಥಳದ ಮಾಹಿತಿ ಇಲ್ಲದೆ';

  @override
  String get sendsVoice =>
      'ಧ್ವನಿ ರೆಕಾರ್ಡಿಂಗ್‌ಗಳು, ಕಳುಹಿಸಿದ ತಕ್ಷಣ ಈ ಫೋನ್ ಅವುಗಳನ್ನು ಅಳಿಸುತ್ತದೆ';

  @override
  String get sendsNumbers =>
      'ನೀವು ಟೈಪ್ ಮಾಡುವುದು ಮತ್ತು ನೀವು ಹೆಚ್ಚಾಗಿ ತಿನ್ನುವ ಆಹಾರ. ಸಾರಾಂಶಕ್ಕಾಗಿ: ಉಳಿಸಿದ ಊಟ, ಆ ದಿನದ ಒಟ್ಟು ಮೊತ್ತ ಮತ್ತು ನಿಮ್ಮ ಗುರಿ';

  @override
  String get neverSends =>
      'ನಿಮ್ಮ ತೂಕ ಅಥವಾ ಬೇರೆ ದಿನಗಳ ಊಟಗಳನ್ನು ಎಂದಿಗೂ ಕಳುಹಿಸುವುದಿಲ್ಲ';

  @override
  String get getKey => 'ಕೀ ಪಡೆಯಿರಿ';

  @override
  String get readPrivacyPolicy => 'ಗೌಪ್ಯತಾ ನೀತಿ';

  @override
  String get serverAddress => 'ಸರ್ವರ್ ವಿಳಾಸ';

  @override
  String get apiKey => 'API ಕೀ';

  @override
  String get apiKeyOptional => 'API ಕೀ, ಇದ್ದರೆ';

  @override
  String get keySaved => 'ಒಂದು ಕೀ ಉಳಿಸಲಾಗಿದೆ. ಅದನ್ನೇ ಇಟ್ಟುಕೊಳ್ಳಲು ಖಾಲಿ ಬಿಡಿ.';

  @override
  String get keyStored =>
      'ಈ ಫೋನ್‌ನ ಸುರಕ್ಷಿತ ಸಂಗ್ರಹದಲ್ಲಿ ಮಾತ್ರ ಇರುತ್ತದೆ. ಬಳಕೆಯ ಶುಲ್ಕವನ್ನು ನಿಮ್ಮ AI ಸೇವೆ ನಿಮಗೆ ವಿಧಿಸುತ್ತದೆ.';

  @override
  String get jobPhoto => 'ಫೋಟೋಗಳು';

  @override
  String get jobText => 'ಪದಗಳು';

  @override
  String get jobPhotoDecision => 'ಫೋಟೋದಿಂದ ಆಯ್ಕೆಗಳು';

  @override
  String get jobTextDecision => 'ಪದಗಳಿಂದ ಆಯ್ಕೆಗಳು';

  @override
  String get jobSummary => 'ಸಾರಾಂಶಗಳು';

  @override
  String get jobSpeech => 'ಮಾತಿನಿಂದ ಬರಹ';

  @override
  String get jobVoice => 'ಓದಿ ಹೇಳುವುದು';

  @override
  String get adultConfirm => 'ನನ್ನ ವಯಸ್ಸು 18 ಅಥವಾ ಅದಕ್ಕಿಂತ ಹೆಚ್ಚು';

  @override
  String consent(String provider) {
    return 'ಈ ಡೇಟಾವನ್ನು $provider ಸೇವೆಗೆ ಕಳುಹಿಸಲು ನಾನು ಒಪ್ಪುತ್ತೇನೆ';
  }

  @override
  String get httpsNeeded => 'https:// ಎಂದು ಶುರುವಾಗುವ ವಿಳಾಸ ನಮೂದಿಸಿ';

  @override
  String get modelNeeded => 'ಈ ಸರ್ವರ್ ಪಟ್ಟಿ ನೀಡಲಿಲ್ಲ. ಮಾಡೆಲ್ ಹೆಸರನ್ನು ನಮೂದಿಸಿ.';

  @override
  String get keyNeeded => 'ನಿಮ್ಮ API ಕೀ ನಮೂದಿಸಿ.';

  @override
  String get checkingKey => 'ಕೀ ಪರಿಶೀಲಿಸಲಾಗುತ್ತಿದೆ';

  @override
  String get checkAndUse => 'ಕೀ ಪರಿಶೀಲಿಸಿ ಬಳಸಿ';

  @override
  String providerReady(String provider) {
    return '$provider ಸಿದ್ಧವಾಗಿದೆ';
  }

  @override
  String get keyRemoved => 'ಈ ಫೋನ್‌ನಿಂದ ಕೀ ತೆಗೆಯಲಾಗಿದೆ';

  @override
  String get removeKey => 'ಕೀ ಮತ್ತು ಒಪ್ಪಿಗೆ ತೆಗೆಯಿರಿ';

  @override
  String errorAuth(String provider) {
    return '$provider ಈ ಕೀಯನ್ನು ಸ್ವೀಕರಿಸಲಿಲ್ಲ. ಅದು ಪೂರ್ತಿಯಾಗಿದೆಯೇ ಮತ್ತು ಇನ್ನೂ ಸಕ್ರಿಯವಾಗಿದೆಯೇ ಎಂದು ಪರಿಶೀಲಿಸಿ.';
  }

  @override
  String errorPayment(String provider) {
    return 'ನಿಮ್ಮ $provider ಖಾತೆಯಲ್ಲಿ ಕ್ರೆಡಿಟ್ ಮುಗಿದಿದೆ.';
  }

  @override
  String errorRateLimited(String provider) {
    return 'ನಿಮ್ಮ ಖಾತೆಯಿಂದ $provider ಸೇವೆಗೆ ತುಂಬಾ ವಿನಂತಿಗಳು ಹೋಗುತ್ತಿವೆ. ಒಂದು ನಿಮಿಷ ಕಾದು ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';
  }

  @override
  String errorModel(String provider) {
    return 'ಆ್ಯಪ್‌ನಲ್ಲಿ ಹೊಂದಿಸಿದ ಮಾಡೆಲ್ $provider ಸೇವೆಗೆ ಗೊತ್ತಿಲ್ಲ. ಬೇರೊಂದನ್ನು ಆರಿಸಿ.';
  }

  @override
  String errorRefused(String provider) {
    return '$provider ಉತ್ತರಿಸಲು ನಿರಾಕರಿಸಿತು. ಬೇರೆ ರೀತಿಯಲ್ಲಿ ಪ್ರಯತ್ನಿಸಿ.';
  }

  @override
  String get errorTooLarge =>
      'ಕಳುಹಿಸಲು ಇದು ತುಂಬಾ ದೊಡ್ಡದಾಗಿದೆ. ಚಿಕ್ಕ ಫೋಟೋ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String errorNetwork(String provider) {
    return '$provider ಸೇವೆಯನ್ನು ತಲುಪಲು ಆಗಲಿಲ್ಲ. ನಿಮ್ಮ ಇಂಟರ್ನೆಟ್ ಸಂಪರ್ಕ ಪರಿಶೀಲಿಸಿ.';
  }

  @override
  String errorTimeout(String provider) {
    return '$provider ಉತ್ತರಿಸಲು ತುಂಬಾ ಸಮಯ ತೆಗೆದುಕೊಂಡಿತು. ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';
  }

  @override
  String get errorNoSpeech =>
      'ಫೋನ್ ಅನ್ನು ಹತ್ತಿರ ಹಿಡಿದು ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ, ಅಥವಾ ನಿಮ್ಮ ಊಟವನ್ನು ಟೈಪ್ ಮಾಡಿ.';

  @override
  String errorBadResponse(String provider) {
    return '$provider ನೀಡಿದ ಉತ್ತರವನ್ನು ಆ್ಯಪ್ ಬಳಸಲು ಆಗಲಿಲ್ಲ. ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';
  }

  @override
  String errorServer(String provider) {
    return '$provider ಸೇವೆಯಲ್ಲಿ ಈಗ ಸಮಸ್ಯೆ ಇದೆ. ಸ್ವಲ್ಪ ಸಮಯದ ನಂತರ ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';
  }

  @override
  String get errorNotFood => 'ಈ ಆಹಾರ AI ಗೆ ಗೊತ್ತಿಲ್ಲ. ನೀವೇ ಅದನ್ನು ಸೇರಿಸಿ.';

  @override
  String get errorCancelled => 'ನಿಲ್ಲಿಸಲಾಗಿದೆ.';

  @override
  String get backupTitle => 'ಬ್ಯಾಕಪ್';

  @override
  String get backupIntro =>
      'ಸುರಕ್ಷಿತವಾಗಿ ಇಡಲು ಅಥವಾ ಹೊಸ ಫೋನ್‌ಗೆ ಒಯ್ಯಲು ಒಂದು ಫೈಲ್.';

  @override
  String get passphrase => 'ಪಾಸ್‌ವರ್ಡ್';

  @override
  String get passphraseAgain => 'ಅದನ್ನೇ ಮತ್ತೊಮ್ಮೆ';

  @override
  String passphraseShort(int count) {
    return 'ಕನಿಷ್ಠ $count ಅಕ್ಷರಗಳನ್ನು ಬಳಸಿ.';
  }

  @override
  String get passphraseMismatch => 'ಎರಡೂ ಪಾಸ್‌ವರ್ಡ್‌ಗಳು ಬೇರೆ ಬೇರೆ ಆಗಿವೆ.';

  @override
  String get passphraseNeeded => 'ಬ್ಯಾಕಪ್‌ನ ಪಾಸ್‌ವರ್ಡ್ ನಮೂದಿಸಿ.';

  @override
  String get passphraseWarning =>
      'ಕಳೆದುಹೋದ ಪಾಸ್‌ವರ್ಡ್ ಅನ್ನು ಯಾರಿಂದಲೂ ಮರಳಿ ಪಡೆಯಲು ಆಗುವುದಿಲ್ಲ. ಅದನ್ನು ಸುರಕ್ಷಿತ ಜಾಗದಲ್ಲಿ ಬರೆದಿಡಿ.';

  @override
  String get showPassphrase => 'ಪಾಸ್‌ವರ್ಡ್ ತೋರಿಸಿ';

  @override
  String get hidePassphrase => 'ಪಾಸ್‌ವರ್ಡ್ ಮರೆಮಾಡಿ';

  @override
  String get createBackup => 'ಫೈಲ್ ಉಳಿಸಿ';

  @override
  String get restoreBackup => 'ಮರುಸ್ಥಾಪಿಸಿ';

  @override
  String get backupNotABackup => 'ಇದು CaloLens ಬ್ಯಾಕಪ್ ಅಲ್ಲ. ಬೇರೆ ಫೈಲ್ ಆರಿಸಿ.';

  @override
  String get backupTooNew =>
      'ಈ ಬ್ಯಾಕಪ್ ಹೊಸ ಆವೃತ್ತಿಯದ್ದು. ಮೊದಲು CaloLens ಅಪ್‌ಡೇಟ್ ಮಾಡಿ.';

  @override
  String get backupWrongPassphrase =>
      'ಪಾಸ್‌ವರ್ಡ್ ತಪ್ಪಾಗಿದೆ, ಅಥವಾ ಫೈಲ್ ಬದಲಾಗಿದೆ.';

  @override
  String get backupDamaged => 'ಬ್ಯಾಕಪ್ ಹಾಳಾಗಿದೆ. ಏನನ್ನೂ ಬದಲಿಸಿಲ್ಲ.';

  @override
  String get summaries => 'ಸಾರಾಂಶಗಳು';

  @override
  String get aiSummaries => 'AI ಸಾರಾಂಶಗಳು';

  @override
  String get aiSummariesNote =>
      'ನೀವು ದೃಢಪಡಿಸಿದ ಸಂಖ್ಯೆಗಳಿಂದ ನಿಮ್ಮ AI ಸೇವೆ ಬರೆಯುತ್ತದೆ';

  @override
  String get summaryLanguage => 'ಸಾರಾಂಶದ ಭಾಷೆ';

  @override
  String get foodISeeMost => 'ನಾನು ಹೆಚ್ಚಾಗಿ ತಿನ್ನುವ ಆಹಾರ';

  @override
  String get southIndian => 'ದಕ್ಷಿಣ ಭಾರತೀಯ';

  @override
  String get northIndian => 'ಉತ್ತರ ಭಾರತೀಯ';

  @override
  String get privacyAndNumbers => 'ಗೌಪ್ಯತೆ ಮತ್ತು ಸಂಖ್ಯೆಗಳು';

  @override
  String get hideNumbers => 'ಸಂಖ್ಯೆಗಳನ್ನು ಮರೆಮಾಡಿ';

  @override
  String get hideNumbersNote => 'ಕ್ಯಾಲೊರಿ ನೋಡದೆಯೇ ನೀವು ತಿಂದದ್ದನ್ನು ದಾಖಲಿಸಿ';

  @override
  String get keepPhotos => 'ಊಟದ ಫೋಟೋಗಳನ್ನು ಇಟ್ಟುಕೊಳ್ಳಿ';

  @override
  String get keepPhotosNote =>
      'ಈ ಫೋನ್‌ನಲ್ಲಿ ಮಾತ್ರ. ನೀವು ಪ್ರತಿಯೊಂದನ್ನೂ ಅಳಿಸಬಹುದು.';

  @override
  String get barcodeLookup => 'ಪ್ಯಾಕೆಟ್ ಆಹಾರಗಳನ್ನು ಆನ್‌ಲೈನ್‌ನಲ್ಲಿ ಹುಡುಕಿ';

  @override
  String get barcodeLookupNote =>
      'ಬಾರ್‌ಕೋಡ್ ಸಂಖ್ಯೆಯನ್ನು ಅಥವಾ ನೀವು ಹುಡುಕುವ ಪದವನ್ನು Open Food Facts ಗೆ ಕಳುಹಿಸುತ್ತದೆ';

  @override
  String get dataTitle => 'ಡೇಟಾ';

  @override
  String get aiActivity => 'AI ಗೆ ಕಳುಹಿಸಿದ್ದು';

  @override
  String get privacyIntro =>
      'ಈ ಪಟ್ಟಿ ನಿಮ್ಮ ಫೋನ್‌ನಲ್ಲೇ ಇರುತ್ತದೆ. ಫೋಟೋಗಳು ಮತ್ತು ರೆಕಾರ್ಡಿಂಗ್‌ಗಳನ್ನು ಇದರಲ್ಲಿ ಇಟ್ಟುಕೊಳ್ಳುವುದಿಲ್ಲ.';

  @override
  String get nothingSent => 'ಪಟ್ಟಿ ಖಾಲಿ ಇದೆ.';

  @override
  String requests(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ವಿನಂತಿಗಳು',
      one: '$count ವಿನಂತಿ',
    );
    return '$_temp0';
  }

  @override
  String get latestRequests => 'ಇತ್ತೀಚಿನ ವಿನಂತಿಗಳು';

  @override
  String get failed => 'ವಿಫಲ';

  @override
  String get kindPhoto => 'ಊಟದ ಫೋಟೋ';

  @override
  String get kindText => 'ಟೈಪ್ ಮಾಡಿದ ಅಥವಾ ಹೇಳಿದ ಪದಗಳು';

  @override
  String get kindDecide => 'ಊಟದ ಬಗ್ಗೆ ಪ್ರಶ್ನೆಗಳು';

  @override
  String get kindSummary => 'ಸಾರಾಂಶಕ್ಕಾಗಿ ಊಟದ ಸಂಖ್ಯೆಗಳು';

  @override
  String get kindSpeech => 'ಧ್ವನಿ ರೆಕಾರ್ಡಿಂಗ್';

  @override
  String get kindVoice => 'ಓದಿ ಹೇಳಲು ಸಾರಾಂಶದ ಬರಹ';

  @override
  String get kindEstimate => 'ಒಂದು ಆಹಾರದ ಹೆಸರು';

  @override
  String get deleteHistory => 'ಈ ಇತಿಹಾಸ ಅಳಿಸಿ';

  @override
  String get deleteHistoryBody =>
      'ಇದನ್ನು ಅಳಿಸಿದರೆ, AI ಸೇವೆಯೊಂದು ಇಟ್ಟುಕೊಂಡಿರಬಹುದಾದ ಮಾಹಿತಿ ಅಳಿಸಿಹೋಗುವುದಿಲ್ಲ.';

  @override
  String get sourcesTitle => 'ಡೇಟಾ ಮತ್ತು ಪರವಾನಗಿಗಳು';

  @override
  String get usdaBody =>
      'ಹಲವು ಮೂಲ ಆಹಾರಗಳ ಡೇಟಾ ಅಮೆರಿಕದ ಕೃಷಿ ಇಲಾಖೆಯಿಂದ (USDA) ಬಂದಿದೆ. ಈ ಡೇಟಾ ಸಾರ್ವಜನಿಕ ಸ್ವತ್ತು (CC0). USDA ಈ ಆ್ಯಪ್ ಅನ್ನು ಅನುಮೋದಿಸುವುದಿಲ್ಲ.';

  @override
  String get recipesTitle => 'CaloLens ರೆಸಿಪಿಗಳು';

  @override
  String get recipesBody =>
      'ಭಾರತೀಯ ಖಾದ್ಯಗಳನ್ನು ನಮ್ಮದೇ ರೆಸಿಪಿಗಳು ಮತ್ತು USDA ಹಾಗೂ ಯುಕೆ ಡೇಟಾದ ಪದಾರ್ಥಗಳಿಂದ ಲೆಕ್ಕ ಹಾಕಲಾಗಿದೆ. ಇವು ಮೊದಲ ಕರಡುಗಳು, ಇನ್ನೂ ಯಾರೂ ತೂಕ ಮಾಡಿ ಪರಿಶೀಲಿಸಿಲ್ಲ. ನಿಮ್ಮ ಅಡುಗೆ ತುಂಬಾ ಭಿನ್ನವಾಗಿರಬಹುದು, ಅದರಲ್ಲೂ ಎಣ್ಣೆಯ ಪ್ರಮಾಣದಲ್ಲಿ.';

  @override
  String get offBody =>
      'ಪ್ಯಾಕೆಟ್ ಆಹಾರಗಳ ಡೇಟಾ Open Food Facts ಮತ್ತು ಅದರ ಸ್ವಯಂಸೇವಕರಿಂದ, Open Database License (ODbL) ಅಡಿಯಲ್ಲಿ ಬರುತ್ತದೆ. ಅವುಗಳನ್ನು ಬೇರೆ ಆಹಾರಗಳಿಂದ ಪ್ರತ್ಯೇಕವಾಗಿ ಇಡಲಾಗುತ್ತದೆ.';

  @override
  String get rangesTitle => 'ಕ್ಯಾಲೊರಿ ವ್ಯಾಪ್ತಿಗಳ ಬಗ್ಗೆ';

  @override
  String get rangesBody =>
      'ಊಟ ಪರಿಶೀಲಿಸುವಾಗ ನೀವು ನೋಡುವ ವ್ಯಾಪ್ತಿ ಒಂದು ಊಹೆ, ಅಳೆದು ಕಂಡುಕೊಂಡ ದೋಷವಲ್ಲ: ತೂಕ ಮಾಡಿದ ಆಹಾರಕ್ಕೆ ಸುಮಾರು 10%, ಮನೆಯ ಅಳತೆಗಳಿಗೆ 20%, ಟೈಪ್ ಮಾಡಿದ ಅಥವಾ ಹೇಳಿದ ಪ್ರಮಾಣಗಳಿಗೆ 25% ಮತ್ತು ಫೋಟೋಗಳಿಗೆ 35%.';

  @override
  String databaseVersion(String version) {
    return 'ಆಹಾರ ಡೇಟಾಬೇಸ್ $version';
  }

  @override
  String get softwareLicences => 'ಸಾಫ್ಟ್‌ವೇರ್ ಪರವಾನಗಿಗಳು';

  @override
  String get legalese => 'AGPL-3.0 ಪರವಾನಗಿಯ ಅಡಿಯಲ್ಲಿ ಮುಕ್ತ ಸಾಫ್ಟ್‌ವೇರ್.';

  @override
  String get welcomeBody =>
      'ಭಾರತೀಯ ಮತ್ತು ಇತರ ಊಟಗಳ ಕ್ಯಾಲೊರಿಗಳು, ಈ ಫೋನ್‌ನಲ್ಲಿ ಎನ್‌ಕ್ರಿಪ್ಟ್ ಆಗಿರುತ್ತವೆ. ಖಾತೆ ಇಲ್ಲ, CaloLens ಸರ್ವರ್ ಇಲ್ಲ.';

  @override
  String get quickMatch => 'ತ್ವರಿತ ಪತ್ತೆ';

  @override
  String get quickMatchBody =>
      'AI ಸೇವೆ ಇಲ್ಲದೆ, ಇಂಟರ್ನೆಟ್ ಇಲ್ಲದೆ, ಈ ಫೋನ್‌ನಲ್ಲೇ ಫೋಟೋ ನೋಡಿ ಖಾದ್ಯಗಳನ್ನು ಸೂಚಿಸುತ್ತದೆ. ಸರಿಯಾದದ್ದನ್ನು ಮತ್ತು ಪ್ರಮಾಣವನ್ನು ನೀವು ಆರಿಸುತ್ತೀರಿ.';

  @override
  String get quickMatchAskBody =>
      'ಈ ಫೈಲ್ Hugging Face ನಿಂದ ಬರುತ್ತದೆ ಮತ್ತು ನಿಮ್ಮ ಫೋನ್‌ನಲ್ಲಿ ಅಷ್ಟೇ ಜಾಗ ತೆಗೆದುಕೊಳ್ಳುತ್ತದೆ. ನಿಮ್ಮ ಮೊಬೈಲ್ ಡೇಟಾ ಸೀಮಿತವಾಗಿದ್ದರೆ Wi-⁠Fi ಬಳಸಿ.';

  @override
  String get quickMatchFailed =>
      'ಡೌನ್‌ಲೋಡ್ ನಿಂತಿತು. ನಿಮ್ಮ ಇಂಟರ್ನೆಟ್ ಸಂಪರ್ಕ ಪರಿಶೀಲಿಸಿ, ನಂತರ ನಿಂತಲ್ಲಿಂದಲೇ ಮುಂದುವರಿಸಿ.';

  @override
  String quickMatchRemove(int mb) {
    return 'ತೆಗೆಯಿರಿ ($mb MB)';
  }

  @override
  String get quickMatchUse => 'ಈ ಫೋನ್‌ನಲ್ಲೇ ಸೂಚಿಸಿ';

  @override
  String get quickMatchPick => 'ಇವುಗಳಲ್ಲಿ ಯಾವುದು?';

  @override
  String get quickMatchBroken =>
      'ತ್ವರಿತ ಪತ್ತೆ ಈ ಫೋನ್‌ನಲ್ಲಿ ಕೆಲಸ ಮಾಡಲಿಲ್ಲ. ಬದಲಿಗೆ ಆಹಾರವನ್ನು ಹುಡುಕಿ.';

  @override
  String get textSource =>
      'ಪೋಷಕಾಂಶ ಪಟ್ಟಿಗಳನ್ನು PaddlePaddle ನ PP-OCRv6 ಬಳಸಿ ಓದಲಾಗುತ್ತದೆ, Apache 2.0 ಪರವಾನಗಿಯ ಅಡಿಯಲ್ಲಿ. ಅದನ್ನು CaloLens ಫೋನ್‌ಗಳಿಗಾಗಿ ಪರಿವರ್ತಿಸಿದೆ.';

  @override
  String get quickMatchSource =>
      'ಫೋಟೋ ಸಲಹೆಗಳು Google ನ SigLIP 2 ಬಳಸುತ್ತವೆ. ಅದನ್ನು litert-community ಫೋನ್‌ಗಳಿಗಾಗಿ ಪರಿವರ್ತಿಸಿದೆ, Apache 2.0 ಪರವಾನಗಿಯ ಅಡಿಯಲ್ಲಿ.';

  @override
  String downloaded(int percent, int mb) {
    return '$mb MB ಯಲ್ಲಿ $percent%';
  }

  @override
  String get startFailedTitle => 'ನಿಮ್ಮ ಡೈರಿ ತೆರೆಯಲಿಲ್ಲ';

  @override
  String get startFailed =>
      'ಆ್ಯಪ್‌ನ ಡೇಟಾ ತೆರೆಯುವಾಗ ಏನೋ ತಪ್ಪಾಯಿತು. ನಿಮ್ಮ ಡೈರಿಯನ್ನು ಬದಲಿಸಿಲ್ಲ.';

  @override
  String get startKeyLost =>
      'ನಿಮ್ಮ ಡೈರಿಯನ್ನು ತೆರೆಯುವ ಕೀ ಇಲ್ಲ ಅಥವಾ ಹೊಂದುತ್ತಿಲ್ಲ. ಫೋನ್ ರೀಸ್ಟಾರ್ಟ್ ಮಾಡಿದರೆ ಕೆಲವೊಮ್ಮೆ ಸರಿಹೋಗುತ್ತದೆ. ನಿಮ್ಮ ಡೈರಿ ಫೈಲ್ ಅನ್ನು ಬದಲಿಸಿಲ್ಲ.';

  @override
  String get startOver => 'ಹೊಸ ಡೈರಿ ಶುರು ಮಾಡಿ';

  @override
  String get startOverTitle => 'ಹೊಸ ಡೈರಿ ಶುರು ಮಾಡಬೇಕೇ?';

  @override
  String get startOverBody =>
      'ಹಳೆಯ ಡೈರಿಯನ್ನು ಪಕ್ಕಕ್ಕೆ ಇಡಲಾಗುತ್ತದೆ, ಅಳಿಸುವುದಿಲ್ಲ, ಆದರೆ ಆ್ಯಪ್ ಅದನ್ನು ಇನ್ನು ಓದಲಾರದು. ನಿಮ್ಮ ಬಳಿ ಬ್ಯಾಕಪ್ ಫೈಲ್ ಇದ್ದರೆ, ಅದನ್ನು ಹೊಸ ಡೈರಿಗೆ ಮರುಸ್ಥಾಪಿಸಬಹುದು.';

  @override
  String get addAgain => 'ಮತ್ತೆ ಸೇರಿಸಿ';

  @override
  String addedMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಆಹಾರಗಳನ್ನು ಸೇರಿಸಲಾಗಿದೆ',
      one: '$count ಆಹಾರ ಸೇರಿಸಲಾಗಿದೆ',
    );
    return '$_temp0';
  }

  @override
  String addTo(String slot) {
    return '$slot ಪಟ್ಟಿಗೆ ಸೇರಿಸಿ';
  }

  @override
  String chosen(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಆಹಾರಗಳು',
      one: '$count ಆಹಾರ',
    );
    return '$_temp0';
  }

  @override
  String lessOf(String food) {
    return '$food ಕಡಿಮೆ ಮಾಡಿ';
  }

  @override
  String moreOf(String food) {
    return '$food ಹೆಚ್ಚು ಮಾಡಿ';
  }

  @override
  String quickAdd(String food) {
    return '$food ಸೇರಿಸಿ';
  }

  @override
  String quickRemove(String food) {
    return '$food ತೆಗೆಯಿರಿ';
  }

  @override
  String get chooseDay => 'ದಿನ ಆರಿಸಿ';

  @override
  String dayLogged(String day) {
    return '$day, ದಾಖಲೆ ಇದೆ';
  }

  @override
  String get setGoalNote => 'ಪ್ರತಿ ದಿನ ಗುರಿಗೆ ಎಷ್ಟು ಹತ್ತಿರವಿದೆ ಎಂದು ನೋಡಿ';

  @override
  String get tryExample => 'ಇವುಗಳಲ್ಲಿ ಒಂದನ್ನು ಪ್ರಯತ್ನಿಸಿ';

  @override
  String get example1 => '2 ಇಡ್ಲಿ ಮತ್ತು ಸಾಂಬಾರ್';

  @override
  String get example2 => 'ದಾಲ್ ಮತ್ತು 2 ರೋಟಿ';

  @override
  String get example3 => '1 ಪ್ಲೇಟ್ ಚಿಕನ್ ಬಿರಿಯಾನಿ';

  @override
  String get log => 'ದಾಖಲಿಸಿ';

  @override
  String ofGrams(String grams) {
    return '$grams g ನಲ್ಲಿ';
  }

  @override
  String get eatenToday => 'kcal ಇಂದು ಸೇವಿಸಿದ್ದೀರಿ';

  @override
  String get eatenThen => 'kcal ಸೇವಿಸಿದ್ದೀರಿ';

  @override
  String kcalLeft(String kcal) {
    return '$kcal kcal ಉಳಿದಿದೆ';
  }

  @override
  String kcalOver(String kcal) {
    return '$kcal kcal ಹೆಚ್ಚಾಗಿದೆ';
  }

  @override
  String goalOf(String kcal) {
    return 'ಗುರಿ $kcal';
  }

  @override
  String get offlineChoice => 'ಈ ಫೋನ್ ಮಾತ್ರ';

  @override
  String get offlineChoiceNote =>
      'ಏನನ್ನೂ ಕಳುಹಿಸುವುದಿಲ್ಲ. ಟೈಪ್ ಮಾಡಿ, ಹುಡುಕಿ ಅಥವಾ ಸ್ಕ್ಯಾನ್ ಮಾಡಿ';

  @override
  String get aiOff => 'AI ಆಫ್ ಆಗಿದೆ';

  @override
  String nowInUse(String provider) {
    return '$provider ಬಳಕೆಯಲ್ಲಿದೆ';
  }

  @override
  String whatItGets(String provider) {
    return '$provider ಸೇವೆಗೆ ಏನು ಸಿಗುತ್ತದೆ';
  }

  @override
  String get whatServerGets => 'ನಿಮ್ಮ ಸರ್ವರ್‌ಗೆ ಏನು ಸಿಗುತ್ತದೆ';

  @override
  String get yourKey => 'ನಿಮ್ಮ ಕೀ';

  @override
  String get yourServer => 'ನಿಮ್ಮ ಸರ್ವರ್';

  @override
  String get paste => 'ಅಂಟಿಸಿ';

  @override
  String get nothingToPaste => 'ಅಂಟಿಸಲು ಏನೂ ಇಲ್ಲ. ಮೊದಲು ನಿಮ್ಮ ಕೀಯನ್ನು ನಕಲಿಸಿ.';

  @override
  String get showKey => 'ಕೀ ತೋರಿಸಿ';

  @override
  String get hideKey => 'ಕೀ ಮರೆಮಾಡಿ';

  @override
  String get modelName => 'ಮಾಡೆಲ್ ಹೆಸರು';

  @override
  String get modelNameHelp => 'ನಿಮ್ಮ ಸರ್ವರ್‌ನ ಪಟ್ಟಿಯಿಂದ ಆರಿಸಲು ಖಾಲಿ ಬಿಡಿ';

  @override
  String get checkAndSave => 'ಪರಿಶೀಲಿಸಿ ಉಳಿಸಿ';

  @override
  String get tickBoth => 'ಮುಂದುವರಿಯಲು ಎರಡೂ ಬಾಕ್ಸ್‌ಗಳಿಗೆ ಟಿಕ್ ಮಾಡಿ';

  @override
  String get startDiary => 'ನನ್ನ ಡೈರಿ ಶುರು ಮಾಡಿ';

  @override
  String get quickMatchOffer => 'ಫೋಟೋದಿಂದ ಖಾದ್ಯಗಳು, ಆಫ್‌ಲೈನ್';

  @override
  String get quickMatchOn => 'ಸಿದ್ಧವಾಗಿದೆ, ಆಫ್‌ಲೈನ್‌ನಲ್ಲೂ ಕೆಲಸ ಮಾಡುತ್ತದೆ';

  @override
  String get quickMatchStopped => 'ಪೂರ್ಣವಾಗಿಲ್ಲ';

  @override
  String downloadSize(int mb) {
    return '$mb MB ಡೌನ್‌ಲೋಡ್ ಮಾಡಿ';
  }

  @override
  String get continueDownload => 'ಡೌನ್‌ಲೋಡ್ ಮುಂದುವರಿಸಿ';

  @override
  String get quickMatchRemoveTitle => 'ತ್ವರಿತ ಪತ್ತೆ ತೆಗೆಯಬೇಕೇ?';

  @override
  String quickMatchRemoveBody(int mb) {
    return 'ಅದನ್ನು ಮತ್ತೆ ಬಳಸಲು, ನೀವು $mb MB ಮತ್ತೆ ಡೌನ್‌ಲೋಡ್ ಮಾಡಬೇಕಾಗುತ್ತದೆ.';
  }

  @override
  String get whatDidYouEat => 'ನೀವು ಏನು ತಿಂದಿರಿ?';

  @override
  String get typeHint => 'ಅಥವಾ ಟೈಪ್ ಮಾಡಿ, ಉದಾ. 3 ದೋಸೆ ಮತ್ತು ಚಟ್ನಿ';

  @override
  String get speakReady => 'ಟ್ಯಾಪ್ ಮಾಡಿ ಮಾತನಾಡಿ';

  @override
  String get speakReadyNote => 'ನೀವು ತಿಂದದ್ದನ್ನು ನಿಮ್ಮ ಭಾಷೆಯಲ್ಲೇ ಹೇಳಿ';

  @override
  String secondsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಸೆಕೆಂಡ್‌ಗಳು ಉಳಿದಿವೆ',
      one: '$count ಸೆಕೆಂಡ್ ಉಳಿದಿದೆ',
    );
    return '$_temp0';
  }

  @override
  String get writingDown => 'ಬರೆದುಕೊಳ್ಳಲಾಗುತ್ತಿದೆ';

  @override
  String get speakInstead => 'ಬದಲಿಗೆ ಮಾತನಾಡಿ';

  @override
  String get speakSetUp => 'ನಿಮ್ಮ ಊಟವನ್ನು ಹೇಳಿ';

  @override
  String get speakAgain => 'ಮತ್ತೆ ಮಾತನಾಡಿ';

  @override
  String get noMicrophone => 'ಮೈಕ್ರೋಫೋನ್ ಆಫ್ ಆಗಿದೆ';

  @override
  String get photoTipTitle => 'ಇಡೀ ತಟ್ಟೆ ಫೋಟೋದಲ್ಲಿ ಕಾಣಲಿ';

  @override
  String get photoLoading => 'ಸಿದ್ಧವಾಗುತ್ತಿದೆ';

  @override
  String get otherPhoto => 'ಬೇರೆ ಫೋಟೋ ಆರಿಸಿ';

  @override
  String get newPhoto => 'ಹೊಸ ಫೋಟೋ ತೆಗೆಯಿರಿ';

  @override
  String get photoReaders => 'ನಿಮ್ಮ ಫೋಟೋವನ್ನು ಯಾರು ಓದಬೇಕು?';

  @override
  String get photoAi => 'AI ಸೇವೆ';

  @override
  String get photoAiNote =>
      'ಪ್ರತಿಯೊಂದು ಆಹಾರವನ್ನೂ ಅದರ ಪ್ರಮಾಣವನ್ನೂ ಗುರುತಿಸುತ್ತದೆ. ಇದಕ್ಕೆ ನಿಮ್ಮ ಸ್ವಂತ ಕೀ ಬೇಕು.';

  @override
  String get searchTheFood => 'ಆಹಾರಗಳನ್ನು ಹುಡುಕಿ';

  @override
  String get noneOfThese => 'ಇವುಗಳಲ್ಲಿ ಯಾವುದೂ ಅಲ್ಲವೇ? ಹುಡುಕಿ';

  @override
  String get noFoodTitle => 'ಯಾವ ಆಹಾರವೂ ಸಿಗಲಿಲ್ಲ';

  @override
  String get cameraClosed => 'ಕ್ಯಾಮೆರಾ ತೆರೆಯಲಿಲ್ಲ';

  @override
  String get lookingUp => 'ಹುಡುಕಲಾಗುತ್ತಿದೆ';

  @override
  String get chooseAmount => 'ಪ್ರಮಾಣ ಆರಿಸಿ';

  @override
  String get cameraStarting => 'ಕ್ಯಾಮೆರಾ ಶುರುವಾಗುತ್ತಿದೆ';

  @override
  String get scannerDenied =>
      'ಕ್ಯಾಮೆರಾ ಬಳಸಲು CaloLens ಗೆ ಅನುಮತಿ ಇಲ್ಲ. ನಿಮ್ಮ ಫೋನ್‌ನ ಸೆಟ್ಟಿಂಗ್ಸ್‌ನಲ್ಲಿ ಅನುಮತಿ ನೀಡಿ, ಅಥವಾ ಸಂಖ್ಯೆಯನ್ನು ಟೈಪ್ ಮಾಡಿ.';

  @override
  String get scannerFailed => 'ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ, ಅಥವಾ ಸಂಖ್ಯೆಯನ್ನು ಟೈಪ್ ಮಾಡಿ.';

  @override
  String get lightOn => 'ಲೈಟ್ ಆನ್ ಮಾಡಿ';

  @override
  String get lightOff => 'ಲೈಟ್ ಆಫ್ ಮಾಡಿ';

  @override
  String get barcodeDigits => '8 ರಿಂದ 14 ಅಂಕಿಗಳು';

  @override
  String get barcodeOffTitle => 'ಆನ್‌ಲೈನ್ ಹುಡುಕಾಟ ಆಫ್ ಆಗಿದೆ';

  @override
  String get barcodeTurnOn => 'ಆನ್ ಮಾಡಿ ಹುಡುಕಿ';

  @override
  String get failedKey => 'ಈ ಕೀ ಕೆಲಸ ಮಾಡುತ್ತಿಲ್ಲ';

  @override
  String get failedCredit => 'ಕ್ರೆಡಿಟ್ ಮುಗಿದಿದೆ';

  @override
  String get failedBusy => 'ತುಂಬಾ ವಿನಂತಿಗಳು';

  @override
  String get failedModel => 'ಗೊತ್ತಿಲ್ಲದ ಮಾಡೆಲ್';

  @override
  String get failedNetwork => 'ಇಂಟರ್ನೆಟ್ ಸಂಪರ್ಕ ಇಲ್ಲ';

  @override
  String get failedSlow => 'ತುಂಬಾ ಸಮಯ ಹಿಡಿಯಿತು';

  @override
  String get failedSpeech => 'ಯಾವ ಮಾತೂ ಕೇಳಿಸಲಿಲ್ಲ';

  @override
  String get failedOther => 'ಅದು ಆಗಲಿಲ್ಲ';

  @override
  String quickMatchNote(int mb) {
    return 'AI ಅಥವಾ ಇಂಟರ್ನೆಟ್ ಇಲ್ಲದೆ, ಈ ಫೋನ್‌ನಲ್ಲೇ ಖಾದ್ಯಗಳನ್ನು ಸೂಚಿಸುತ್ತದೆ. $mb MB.';
  }

  @override
  String get quickMatchLooking => 'ಈ ಫೋನ್‌ನಲ್ಲೇ ಹುಡುಕಲಾಗುತ್ತಿದೆ';

  @override
  String get kcalInMeal => 'kcal ಈ ಊಟದಲ್ಲಿದೆ';

  @override
  String foodsInMeal(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ಆಹಾರಗಳು ಈ ಊಟದಲ್ಲಿವೆ',
      one: 'ಆಹಾರ ಈ ಊಟದಲ್ಲಿದೆ',
    );
    return '$_temp0';
  }

  @override
  String get foods => 'ಆಹಾರಗಳು';

  @override
  String get mealNotSaved => 'ಊಟ ಉಳಿಸಲು ಆಗಲಿಲ್ಲ';

  @override
  String get changesNotSaved => 'ಬದಲಾವಣೆ ಉಳಿಸಲು ಆಗಲಿಲ್ಲ';

  @override
  String get saveFailed => 'ಊಟ ಉಳಿಸಲು ಆಗಲಿಲ್ಲ. ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String fatNote(String level) {
    return 'ಎಣ್ಣೆ ಅಥವಾ ತುಪ್ಪ: $level';
  }

  @override
  String ourGuess(String amount) {
    return 'ನಮ್ಮ ಊಹೆ: $amount';
  }

  @override
  String get otherAmount => 'ಬೇರೆ';

  @override
  String get noFoodsLeft => 'ಈ ಊಟ ಖಾಲಿ ಇದೆ. ಉಳಿಸಲು ಒಂದು ಆಹಾರ ಸೇರಿಸಿ.';

  @override
  String get searchFood => 'ಅದನ್ನು ಹುಡುಕಿ';

  @override
  String kcalFrom(String foods) {
    return 'kcal, $foods ಸೇವನೆಯಿಂದ';
  }

  @override
  String leftToday(String kcal) {
    return 'ಇಂದಿಗೆ $kcal kcal ಉಳಿದಿದೆ';
  }

  @override
  String noSummary(String reason) {
    return 'ಈ ಬಾರಿ ಸಾರಾಂಶ ಇಲ್ಲ. $reason';
  }

  @override
  String get stopReading => 'ಓದುವುದನ್ನು ನಿಲ್ಲಿಸಿ';

  @override
  String get kcalUnit => 'kcal';

  @override
  String get searchAnyLanguage => 'ಯಾವುದೇ ಆಹಾರ, ಯಾವುದೇ ಭಾಷೆ';

  @override
  String get searchAnyLanguageBody =>
      'ಇಂಟರ್ನೆಟ್ ಇಲ್ಲದೆಯೂ ಹುಡುಕಬಹುದು. ಒಂದನ್ನು ಪ್ರಯತ್ನಿಸಿ:';

  @override
  String get tryEnglish => 'idli';

  @override
  String get tryMalayalam => 'ചോറ്';

  @override
  String get tryHindi => 'दाल';

  @override
  String get noResultsBody =>
      'ಕಡಿಮೆ ಅಕ್ಷರಗಳಲ್ಲಿ ಅಥವಾ ಬೇರೆ ಕಾಗುಣಿತದಲ್ಲಿ ಹುಡುಕಿ ನೋಡಿ. ಇಲ್ಲವೇ ಒಮ್ಮೆ ಸೇರಿಸಿ, ಮುಂದಿನ ಬಾರಿ ಅದು ಇಲ್ಲೇ ಸಿಗುತ್ತದೆ.';

  @override
  String get dishesNote =>
      'ಖಾದ್ಯಗಳು ನಮ್ಮದೇ ರೆಸಿಪಿಗಳಿಂದ ಬಂದಿವೆ, ಅವು ಇನ್ನೂ ಕರಡುಗಳು. ಮೂಲ ಆಹಾರಗಳು USDA ಮತ್ತು ಯುಕೆ ಡೇಟಾದಿಂದ ಬಂದಿವೆ.';

  @override
  String get tagYours => 'ನಿಮ್ಮದು';

  @override
  String editNamed(String food) {
    return '$food ತಿದ್ದಿ';
  }

  @override
  String get chosenFoods => 'ಆರಿಸಿದ ಆಹಾರಗಳು';

  @override
  String get showChosen => 'ಆರಿಸಿದ ಆಹಾರಗಳನ್ನು ತೋರಿಸಿ';

  @override
  String takenOut(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಆಹಾರಗಳನ್ನು ತೆಗೆಯಲಾಗಿದೆ',
      one: '$count ಆಹಾರ ತೆಗೆಯಲಾಗಿದೆ',
    );
    return '$_temp0';
  }

  @override
  String get newFood => 'ಹೊಸ ಆಹಾರ';

  @override
  String get saveFood => 'ಆಹಾರ ಉಳಿಸಿ';

  @override
  String get foodDeleted => 'ಆಹಾರ ಅಳಿಸಲಾಗಿದೆ. ದಾಖಲಿಸಿದ ಊಟಗಳು ಹಾಗೇ ಇರುತ್ತವೆ.';

  @override
  String get nameNeeded => 'ಆಹಾರಕ್ಕೆ ಒಂದು ಹೆಸರು ಕೊಡಿ.';

  @override
  String get kcalNeeded => 'kcal ಸಂಖ್ಯೆಯನ್ನು ನಮೂದಿಸಿ.';

  @override
  String get energyIn => 'ಇಷ್ಟರಲ್ಲಿರುವ ಶಕ್ತಿ';

  @override
  String get hundredGrams => '100 g';

  @override
  String oneOf(String unit) {
    return '1 $unit';
  }

  @override
  String oneWeighs(String unit) {
    return '1 $unit ತೂಕ';
  }

  @override
  String get usualWeight => 'ಇದು ಸಾಮಾನ್ಯ ತೂಕ. ನಿಮ್ಮದು ಬೇರೆ ಇದ್ದರೆ ಬದಲಿಸಿ.';

  @override
  String get energyWorkedOut =>
      'ಪ್ರೋಟೀನ್, ಕಾರ್ಬ್ಸ್ ಮತ್ತು ಕೊಬ್ಬಿನಿಂದ ಲೆಕ್ಕ ಹಾಕಲಾಗಿದೆ';

  @override
  String kcalTooHigh(String grams, String max) {
    return '$grams g ಆಹಾರದಲ್ಲಿ ಹೆಚ್ಚೆಂದರೆ $max kcal ಇರುತ್ತದೆ.';
  }

  @override
  String isForOne(String unit) {
    return 'ಇದು 1 $unit ಪ್ರಮಾಣಕ್ಕೆ';
  }

  @override
  String get macros => 'ಪ್ರೋಟೀನ್, ಕಾರ್ಬ್ಸ್ ಮತ್ತು ಕೊಬ್ಬು';

  @override
  String get optional => 'ಐಚ್ಛಿಕ';

  @override
  String macrosAddUp(String kcal, String typed) {
    return 'ಇವುಗಳ ಒಟ್ಟು ಮೊತ್ತ ಸುಮಾರು $kcal kcal, $typed ಅಲ್ಲ.';
  }

  @override
  String useKcal(String kcal) {
    return '$kcal kcal ಬಳಸಿ';
  }

  @override
  String get brandAndMeasure => 'ಬ್ರ್ಯಾಂಡ್ ಮತ್ತು ಅಳತೆ';

  @override
  String get brand => 'ಬ್ರ್ಯಾಂಡ್';

  @override
  String get trendsAverage => 'kcal ದಿನಕ್ಕೆ, ಸರಾಸರಿ';

  @override
  String get trendsTodayOnly => 'kcal ಇಂದು ಇಲ್ಲಿಯವರೆಗೆ';

  @override
  String trendsOneDay(String day) {
    return 'kcal $day ಸೇವಿಸಿದ್ದೀರಿ';
  }

  @override
  String nearGoal(String goal) {
    return 'ನಿಮ್ಮ $goal ಗುರಿಗೆ ಹತ್ತಿರವಿದೆ.';
  }

  @override
  String underGoal(String kcal, String goal) {
    return 'ನಿಮ್ಮ $goal ಗುರಿಗಿಂತ $kcal kcal ಕಡಿಮೆ.';
  }

  @override
  String overGoal(String kcal, String goal) {
    return 'ನಿಮ್ಮ $goal ಗುರಿಗಿಂತ $kcal kcal ಹೆಚ್ಚು.';
  }

  @override
  String betweenDays(String low, String high) {
    return 'ದಿನಕ್ಕೆ ತಕ್ಕಂತೆ $low ಮತ್ತು $high kcal ನಡುವೆ.';
  }

  @override
  String get averageSoon => 'ಮೊದಲ ಪೂರ್ಣ ದಿನದ ನಂತರ ನಿಮ್ಮ ಸರಾಸರಿ ಕಾಣಿಸುತ್ತದೆ.';

  @override
  String fromFullDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಪೂರ್ಣ ದಿನಗಳಿಂದ.',
      one: '$count ಪೂರ್ಣ ದಿನದಿಂದ.',
    );
    return '$_temp0';
  }

  @override
  String get todayLater => 'ಇಂದಿನ ದಿನ ಮುಗಿದ ಮೇಲೆ ಲೆಕ್ಕಕ್ಕೆ ಸೇರುತ್ತದೆ.';

  @override
  String factsSoon(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ವಿಶೇಷ ಏನಿದೆ ಎಂದು ನೋಡಲು ಇನ್ನೂ $count ದಿನ ದಾಖಲಿಸಿ.',
      one: 'ವಿಶೇಷ ಏನಿದೆ ಎಂದು ನೋಡಲು ಇನ್ನೂ $count ದಿನ ದಾಖಲಿಸಿ.',
    );
    return '$_temp0';
  }

  @override
  String factTarget(int hit, int days) {
    return '$days ದಿನಗಳಲ್ಲಿ $hit ದಿನ ಗುರಿಗೆ ತಕ್ಕಂತೆ';
  }

  @override
  String factTargetNote(String goal) {
    return '$goal ಗುರಿಯಿಂದ 10% ಒಳಗೆ';
  }

  @override
  String factMore(String kcal) {
    return 'ದಿನಕ್ಕೆ $kcal kcal ಹೆಚ್ಚು';
  }

  @override
  String factLess(String kcal) {
    return 'ದಿನಕ್ಕೆ $kcal kcal ಕಡಿಮೆ';
  }

  @override
  String factThanBefore(int count) {
    return 'ಅದರ ಹಿಂದಿನ $count ದಿನಗಳಿಗಿಂತ';
  }

  @override
  String get factSame => 'ಸುಮಾರು ಅಷ್ಟೇ ಶಕ್ತಿ';

  @override
  String factAsBefore(int count) {
    return 'ಅದರ ಹಿಂದಿನ $count ದಿನಗಳಂತೆಯೇ';
  }

  @override
  String factWeekendMore(String kcal) {
    return 'ವಾರಾಂತ್ಯದಲ್ಲಿ $kcal kcal ಹೆಚ್ಚು';
  }

  @override
  String factWeekendLess(String kcal) {
    return 'ವಾರಾಂತ್ಯದಲ್ಲಿ $kcal kcal ಕಡಿಮೆ';
  }

  @override
  String get factWeekendNote => 'ವಾರದ ಇತರ ದಿನಗಳಿಗಿಂತ';

  @override
  String factHighest(String day) {
    return 'ಅತಿ ಹೆಚ್ಚು: $day';
  }

  @override
  String get factHighestToday => 'ಇಂದು ಅತಿ ಹೆಚ್ಚು';

  @override
  String factProtein(String grams) {
    return 'ದಿನಕ್ಕೆ $grams g ಪ್ರೋಟೀನ್';
  }

  @override
  String factProteinShort(String grams) {
    return '$grams g ಕಡಿಮೆ ಇದೆ';
  }

  @override
  String get factProteinNear => 'ನಿಮ್ಮ ಗುರಿಗೆ ಹತ್ತಿರ';

  @override
  String get factProteinReached => 'ಗುರಿ ತಲುಪಿದೆ';

  @override
  String get touchBar => 'ಆ ದಿನವನ್ನು ನೋಡಲು ಅದರ ಕಂಬವನ್ನು ಮುಟ್ಟಿ';

  @override
  String get notLogged => 'ದಾಖಲಿಸಿಲ್ಲ';

  @override
  String get todaySoFar => 'ಇಂದು ಇಲ್ಲಿಯವರೆಗೆ';

  @override
  String get goalWord => 'ಗುರಿ';

  @override
  String get averageWord => 'ಸರಾಸರಿ';

  @override
  String openDay(String day) {
    return '$day ತೆರೆಯಿರಿ';
  }

  @override
  String barsWords(int days, String said, int empty) {
    String _temp0 = intl.Intl.pluralLogic(
      empty,
      locale: localeName,
      other: '$empty ದಿನಗಳಲ್ಲಿ ದಾಖಲೆ ಇಲ್ಲ.',
      one: '$empty ದಿನ ದಾಖಲೆ ಇಲ್ಲ.',
      zero: 'ಪ್ರತಿ ದಿನವೂ ದಾಖಲೆ ಇದೆ.',
    );
    return '$days ದಿನಗಳ ಬಾರ್ ಚಾರ್ಟ್. $said. $_temp0';
  }

  @override
  String get averageDay => 'ಒಂದು ಸರಾಸರಿ ದಿನ';

  @override
  String get macroShare =>
      'ನಿಮ್ಮ ಶಕ್ತಿಯಲ್ಲಿ ಪ್ರತಿಯೊಂದರ ಪಾಲು ಎಷ್ಟೋ ಅಷ್ಟು ಅದರ ಕಾರ್ಡ್ ತುಂಬುತ್ತದೆ.';

  @override
  String daysWithMeals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ದಿನಗಳಲ್ಲಿ ಊಟ ದಾಖಲಾಗಿದೆ',
      one: 'ದಿನ ಊಟ ದಾಖಲಾಗಿದೆ',
    );
    return '$_temp0';
  }

  @override
  String ofLastDays(int count) {
    return 'ಕಳೆದ $count ದಿನಗಳ ಪೈಕಿ.';
  }

  @override
  String factInARow(int count) {
    return 'ಸತತ $count ದಿನ ದಾಖಲಿಸಿದ್ದೀರಿ';
  }

  @override
  String get upToToday => 'ಇಂದಿನವರೆಗೆ';

  @override
  String get upToYesterday => 'ನಿನ್ನೆಯವರೆಗೆ';

  @override
  String factMost(String meal) {
    return '$meal ಅತಿ ಹೆಚ್ಚು ಬಾರಿ ದಾಖಲಾಗಿದೆ';
  }

  @override
  String onDays(int count) {
    return '$count ದಿನಗಳಲ್ಲಿ';
  }

  @override
  String mealCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಊಟಗಳು',
      one: '$count ಊಟ',
    );
    return '$_temp0';
  }

  @override
  String get trendsEmptyTitle => 'ನಿಮ್ಮ ವಾರ ಹೇಗಿದೆ ನೋಡಿ';

  @override
  String get lookBack => 'ಇನ್ನೂ ಹಿಂದಿನ ದಿನಗಳನ್ನು ನೋಡಿ, ಅಥವಾ ಊಟ ದಾಖಲಿಸಿ.';

  @override
  String get highestWord => 'ಅತಿ ಹೆಚ್ಚಿನ ದಿನ';

  @override
  String get logMeal => 'ಊಟ ದಾಖಲಿಸಿ';

  @override
  String nothingInDays(int count) {
    return 'ಕಳೆದ $count ದಿನಗಳಲ್ಲಿ ಏನೂ ಇಲ್ಲ';
  }

  @override
  String showDays(int count) {
    return '$count ದಿನಗಳನ್ನು ತೋರಿಸಿ';
  }

  @override
  String get trendsFailed =>
      'ನಿಮ್ಮ ದಿನಗಳ ಮಾಹಿತಿ ಲೋಡ್ ಆಗಲಿಲ್ಲ. ನಿಮ್ಮ ಡೈರಿಯನ್ನು ಬದಲಿಸಿಲ್ಲ.';

  @override
  String get weightFailed => 'ನಿಮ್ಮ ತೂಕ ಲೋಡ್ ಆಗಲಿಲ್ಲ.';

  @override
  String get weightFirst => 'ನಿಮ್ಮ ತೂಕ ಸೇರಿಸಿ';

  @override
  String get weightFirstNote => 'ಕಾಲಕ್ರಮೇಣ ಅದು ಹೇಗೆ ಬದಲಾಗುತ್ತದೆ ನೋಡಿ';

  @override
  String weightLess(String weight, String day) {
    return '$day ಇದ್ದುದಕ್ಕಿಂತ $weight ಕಡಿಮೆ';
  }

  @override
  String weightMore(String weight, String day) {
    return '$day ಇದ್ದುದಕ್ಕಿಂತ $weight ಹೆಚ್ಚು';
  }

  @override
  String weightSame(String day) {
    return 'ಬಹುತೇಕ $day ಇದ್ದಷ್ಟೇ ಇದೆ';
  }

  @override
  String get weightNow => 'ಇಂದಿನ ತೂಕ';

  @override
  String get weightChangeToday => 'ಇಂದಿನ ತೂಕ ಬದಲಿಸಿ';

  @override
  String get weightSaved => 'ತೂಕ ಉಳಿಸಲಾಗಿದೆ';

  @override
  String get weightDeleted => 'ತೂಕ ಅಳಿಸಲಾಗಿದೆ';

  @override
  String weightDelete(String day) {
    return '$day ದಿನದ ತೂಕ ಅಳಿಸಿ';
  }

  @override
  String weightWords(int count, String low, String high) {
    return 'ನಿಮ್ಮ ತೂಕದ ರೇಖಾ ಚಾರ್ಟ್. $low ಮತ್ತು $high ನಡುವೆ $count ದಾಖಲೆಗಳು.';
  }

  @override
  String get goalNotSet => 'ಇನ್ನೂ ಹೊಂದಿಸಿಲ್ಲ';

  @override
  String get goalIs => 'ನನ್ನ ದಿನದ ಗುರಿ, kcal ಲೆಕ್ಕದಲ್ಲಿ';

  @override
  String get goalExample => 'ಒಂದು ಉದಾಹರಣೆ, ದಿನಕ್ಕೆ kcal ಲೆಕ್ಕದಲ್ಲಿ';

  @override
  String get goalExampleNote =>
      'ನಿಮ್ಮ ವಯಸ್ಸು, ಎತ್ತರ ಮತ್ತು ತೂಕವನ್ನು ಕೆಳಗೆ ಹೊಂದಿಸಿ.';

  @override
  String get goalExampleOwn => 'ನೀವು ಬಳಸಲು ಬಯಸುವ ಸಂಖ್ಯೆಯನ್ನು ಹೊಂದಿಸಿ.';

  @override
  String get goalOwnNote => 'ಈ ಸಂಖ್ಯೆಯನ್ನು ನೀವೇ ಆರಿಸಿದ್ದೀರಿ.';

  @override
  String get goalSplit =>
      'ಸಮತೋಲಿತ ದಿನ: ಶಕ್ತಿಯ 20% ಪ್ರೋಟೀನ್‌ನಿಂದ, 50% ಕಾರ್ಬ್ಸ್‌ನಿಂದ, 30% ಕೊಬ್ಬಿನಿಂದ.';

  @override
  String get forAdults => 'ಈ ಲೆಕ್ಕಾಚಾರ ವಯಸ್ಕರಿಗೆ';

  @override
  String get aboutMe => 'ನನ್ನ ಬಗ್ಗೆ';

  @override
  String get unitYears => 'ವರ್ಷ';

  @override
  String get unitKcal => 'kcal ದಿನಕ್ಕೆ';

  @override
  String unitHeight(String feet, String inches) {
    return 'cm ($feet ft $inches in)';
  }

  @override
  String get typeYours => 'ನಿಮ್ಮದನ್ನು ಇಲ್ಲಿ ಹೊಂದಿಸಿ.';

  @override
  String typeBetween(String min, String max) {
    return '$min ರಿಂದ $max ವರೆಗಿನ ಸಂಖ್ಯೆ ಬಳಸಿ.';
  }

  @override
  String get aimLose => 'ಇಳಿಸಿ';

  @override
  String get aimKeep => 'ಹಾಗೇ ಇರಲಿ';

  @override
  String get aimGain => 'ಹೆಚ್ಚಿಸಿ';

  @override
  String goalSaved(String kcal) {
    return 'ನಿಮ್ಮ ಗುರಿ ದಿನಕ್ಕೆ $kcal kcal';
  }

  @override
  String get removeGoal => 'ಗುರಿ ತೆಗೆಯಿರಿ';

  @override
  String get goalRemoved => 'ಗುರಿ ತೆಗೆಯಲಾಗಿದೆ';

  @override
  String get backupNote => 'ನಿಮ್ಮ ಡೈರಿಯನ್ನು ಫೈಲ್‌ನಲ್ಲಿ ಉಳಿಸಿ, ಅಥವಾ ಮರಳಿ ತನ್ನಿ';

  @override
  String get backupSave => 'ಉಳಿಸಿ';

  @override
  String get backupRestore => 'ಮರುಸ್ಥಾಪಿಸಿ';

  @override
  String get backupHolds => 'ಫೈಲ್‌ನಲ್ಲಿ ಇರುವುದು';

  @override
  String get backupHoldsList =>
      'ಡೈರಿ ಮತ್ತು ಆಹಾರಗಳು\nಗುರಿ ಮತ್ತು ತೂಕ\nಸೆಟ್ಟಿಂಗ್ಸ್';

  @override
  String get backupLeavesOut => 'ಫೈಲ್‌ನಲ್ಲಿ ಇಲ್ಲದ್ದು';

  @override
  String get backupLeavesOutList => 'API ಕೀಗಳು\nAI ಇತಿಹಾಸ';

  @override
  String get restoreIntro =>
      'ನಿಮ್ಮ ಡೈರಿಗೆ ಬ್ಯಾಕಪ್ ಅನ್ನು ಸೇರಿಸುತ್ತದೆ. ಏನನ್ನೂ ಅಳಿಸುವುದಿಲ್ಲ.';

  @override
  String get restoreAdds => 'ಸೇರುವುದು';

  @override
  String get restoreAddsList => 'ಊಟಗಳು ಮತ್ತು ಆಹಾರಗಳು\nಗುರಿಗಳು ಮತ್ತು ತೂಕ';

  @override
  String get restoreKeeps => 'ಹಾಗೇ ಉಳಿಯುವುದು';

  @override
  String get restoreKeepsList =>
      'ನಿಮ್ಮ ಹೊಸ ಊಟಗಳು\nನಿಮ್ಮ API ಕೀಗಳು\nನಿಮ್ಮ ಫೋಟೋಗಳು';

  @override
  String get chooseBackup => 'ಫೈಲ್ ಆರಿಸಿ';

  @override
  String get chooseOtherBackup => 'ಬೇರೆ ಫೈಲ್ ಆರಿಸಲು ಟ್ಯಾಪ್ ಮಾಡಿ';

  @override
  String get passphraseRepeat =>
      'ಎರಡನೇ ಬಾರಿ ಟೈಪ್ ಮಾಡಿ, ಅಥವಾ ಅದನ್ನು ಪರಿಶೀಲಿಸಲು ಕಣ್ಣಿನ ಚಿಹ್ನೆ ಟ್ಯಾಪ್ ಮಾಡಿ.';

  @override
  String passphraseHint(int count) {
    return '$count ಅಥವಾ ಹೆಚ್ಚು ಅಕ್ಷರಗಳು. ಒಂದು ಚಿಕ್ಕ ವಾಕ್ಯವಾದರೆ ಒಳ್ಳೆಯದು.';
  }

  @override
  String passphraseLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ಇನ್ನೂ $count ಅಕ್ಷರಗಳು',
      one: 'ಇನ್ನೂ $count ಅಕ್ಷರ',
    );
    return '$_temp0';
  }

  @override
  String get passphraseGood => 'ಉದ್ದ ಸಾಕು. ಇನ್ನೂ ಉದ್ದವಿದ್ದರೆ ಹೆಚ್ಚು ಸುರಕ್ಷಿತ.';

  @override
  String get backupLocking => 'ಲಾಕ್ ಮಾಡಲಾಗುತ್ತಿದೆ';

  @override
  String get backupOpening => 'ತೆರೆಯಲಾಗುತ್ತಿದೆ';

  @override
  String get backupIs => 'ನಿಮ್ಮ ಬ್ಯಾಕಪ್';

  @override
  String get backupSavedWord => 'ಉಳಿಸಲಾಗಿದೆ';

  @override
  String backupSavedNote(String file) {
    return '$file\nಫೈಲ್ ಮತ್ತು ಅದರ ಪಾಸ್‌ವರ್ಡ್ ಅನ್ನು ಎರಡು ಸುರಕ್ಷಿತ ಜಾಗಗಳಲ್ಲಿ ಇಡಿ.';
  }

  @override
  String mealsRestored(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ಊಟಗಳನ್ನು ಮರುಸ್ಥಾಪಿಸಲಾಗಿದೆ',
      one: 'ಊಟ ಮರುಸ್ಥಾಪಿಸಲಾಗಿದೆ',
    );
    return '$_temp0';
  }

  @override
  String get backupNothingNew =>
      'ಈ ಬ್ಯಾಕಪ್‌ನಲ್ಲಿರುವ ಎಲ್ಲಾ ಊಟಗಳು ಮತ್ತು ಆಹಾರಗಳು ನಿಮ್ಮ ಡೈರಿಯಲ್ಲಿ ಈಗಾಗಲೇ ಇದ್ದವು.';

  @override
  String backupUpToDate(int foods) {
    String _temp0 = intl.Intl.pluralLogic(
      foods,
      locale: localeName,
      other: ', ನಿಮ್ಮ ಸ್ವಂತ $foods ಆಹಾರಗಳೂ ಸೇರಿ',
      one: ', ನಿಮ್ಮ ಸ್ವಂತ $foods ಆಹಾರವೂ ಸೇರಿ',
      zero: '',
    );
    return 'ನಿಮ್ಮ ಡೈರಿ ಈಗ ಪೂರ್ತಿ ಅಪ್‌ಡೇಟ್ ಆಗಿದೆ$_temp0.';
  }

  @override
  String get aiSummariesOffline =>
      'ಅವುಗಳನ್ನು ಯಾರು ಬರೆಯಬೇಕೆಂದು ನೀವು ಆರಿಸಿದಾಗ ಶುರುವಾಗುತ್ತದೆ';

  @override
  String get foodISeeMostNote => 'ನೀವು ಹುಡುಕಿದಾಗ ಈ ಖಾದ್ಯಗಳು ಮೊದಲು ಬರುತ್ತವೆ.';

  @override
  String get aiActivityNote =>
      'ಪ್ರತಿಯೊಂದು ವಿನಂತಿ, ಮತ್ತು Sarvam AI ಗೆ ಅಂದಾಜು ವೆಚ್ಚ';

  @override
  String get requestsSoFar => 'ಈ ಪಟ್ಟಿಯಲ್ಲಿರುವ AI ವಿನಂತಿಗಳು';

  @override
  String get costSoFar => 'ಈ ವಿನಂತಿಗಳ ಅಂದಾಜು ವೆಚ್ಚ';

  @override
  String rupees(String amount) {
    return '₹$amount';
  }

  @override
  String get costNote =>
      'Sarvam ಮಾತ್ರ, ತೆರಿಗೆಗೆ ಮುಂಚಿನ ಮೊತ್ತ, ಅದರ ಡಿಸೆಂಬರ್ 2026 ರ ದರಗಳ ಪ್ರಕಾರ. ನಿಜವಾದ ವೆಚ್ಚ ನಿಮ್ಮ Sarvam ಖಾತೆಯಲ್ಲಿ ಕಾಣುತ್ತದೆ.';

  @override
  String get showOlder => 'ಹಳೆಯ ವಿನಂತಿಗಳನ್ನು ತೋರಿಸಿ';

  @override
  String get historyDeleted => 'ಇತಿಹಾಸ ಅಳಿಸಲಾಗಿದೆ';

  @override
  String get historyFailed => 'ಪಟ್ಟಿಯನ್ನು ಓದಲು ಆಗಲಿಲ್ಲ.';

  @override
  String get sourcesIntro =>
      'ಸಂಖ್ಯೆಗಳು ಎಲ್ಲಿಂದ ಬರುತ್ತವೆ, ಮತ್ತು ಅವು ಎಷ್ಟು ಖಚಿತ.';

  @override
  String get barcodeFoundNote => 'ಸಿಕ್ಕಿತು. ಪ್ರಮಾಣ ಆರಿಸಲು ಟ್ಯಾಪ್ ಮಾಡಿ.';

  @override
  String goalMacros(String protein, String carbs, String fat) {
    return '$protein g ಪ್ರೋಟೀನ್, $carbs g ಕಾರ್ಬ್ಸ್, $fat g ಕೊಬ್ಬು';
  }

  @override
  String quickMatchAskTitle(int mb) {
    return '$mb MB ಡೌನ್‌ಲೋಡ್ ಮಾಡಬೇಕೇ?';
  }

  @override
  String get download => 'ಡೌನ್‌ಲೋಡ್ ಮಾಡಿ';

  @override
  String get openingDiary => 'ನಿಮ್ಮ ಡೈರಿ ತೆರೆಯಲಾಗುತ್ತಿದೆ';

  @override
  String get startFailedAgain =>
      'ಫೋನ್ ರೀಸ್ಟಾರ್ಟ್ ಮಾಡಿ, ನಂತರ ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ. ನಿಮ್ಮ ಡೈರಿ ಫೈಲ್ ಅನ್ನು ಬದಲಿಸಿಲ್ಲ.';

  @override
  String get foodGone => 'ಈ ಆಹಾರ ಈಗ ನಿಮ್ಮ ಫೋನ್‌ನಲ್ಲಿ ಇಲ್ಲ.';

  @override
  String get goBack => 'ಹಿಂದೆ ಹೋಗಿ';

  @override
  String get checkServerAndUse => 'ಸರ್ವರ್ ಪರಿಶೀಲಿಸಿ ಬಳಸಿ';

  @override
  String get checkingServer => 'ಸರ್ವರ್ ಪರಿಶೀಲಿಸಲಾಗುತ್ತಿದೆ';

  @override
  String get serverKeyStored =>
      'ನಿಮ್ಮ ಸರ್ವರ್ ಕೇಳಿದರೆ ಮಾತ್ರ. ಈ ಫೋನ್‌ನ ಸುರಕ್ಷಿತ ಸಂಗ್ರಹದಲ್ಲಿ ಇರುತ್ತದೆ.';

  @override
  String get removeServer => 'ಈ ಸರ್ವರ್ ತೆಗೆಯಿರಿ';

  @override
  String get serverRemoved => 'ಈ ಫೋನ್‌ನಿಂದ ಸರ್ವರ್ ತೆಗೆಯಲಾಗಿದೆ';

  @override
  String get adultConfirmed => 'ನಿಮ್ಮ ವಯಸ್ಸು 18 ಅಥವಾ ಅದಕ್ಕಿಂತ ಹೆಚ್ಚು';

  @override
  String consented(String provider) {
    return 'ಈ ಡೇಟಾವನ್ನು $provider ಸೇವೆಗೆ ಕಳುಹಿಸಲು ನೀವು ಒಪ್ಪಿದ್ದೀರಿ';
  }

  @override
  String get quickMatchDamaged =>
      'ಬಂದ ಫೈಲ್ ಹಾಳಾಗಿದೆ. ಅದನ್ನು ಮತ್ತೆ ಡೌನ್‌ಲೋಡ್ ಮಾಡಿ.';

  @override
  String quickMatchFull(int mb) {
    return 'ಈ ಫೋನ್‌ನಲ್ಲಿ ಸಾಕಷ್ಟು ಜಾಗ ಇಲ್ಲ. $mb MB ಖಾಲಿ ಮಾಡಿ, ನಂತರ ಮುಂದುವರಿಸಿ.';
  }

  @override
  String get cancelDownload => 'ಡೌನ್‌ಲೋಡ್ ರದ್ದುಮಾಡಿ';

  @override
  String get restoreKeepsSettings => 'ನಿಮ್ಮ ಸೆಟ್ಟಿಂಗ್ಸ್';

  @override
  String get goalNotSaved => 'ಗುರಿ ಉಳಿಸಲು ಆಗಲಿಲ್ಲ';

  @override
  String goalSavedWeight(String kcal, String weight) {
    return 'ನಿಮ್ಮ ಗುರಿ ದಿನಕ್ಕೆ $kcal kcal. ಉಳಿಸಿದ ತೂಕ: $weight.';
  }

  @override
  String get todayWord => 'ಇಂದು';

  @override
  String barsOnly(String day) {
    return '$day ಮಾತ್ರ ದಾಖಲಾಗಿದೆ';
  }

  @override
  String barsOneFull(String day) {
    return '$day ಮಾತ್ರ ಪೂರ್ಣ ದಿನ';
  }

  @override
  String barsEnds(String high, String low) {
    return 'ಅತಿ ಹೆಚ್ಚು $high, ಅತಿ ಕಡಿಮೆ $low';
  }

  @override
  String get barsSame => 'ಪ್ರತಿ ಪೂರ್ಣ ದಿನವೂ ಒಂದೇ ಸಮನಾಗಿದೆ';

  @override
  String barsMeals(int low, int high) {
    return 'ದಿನಕ್ಕೆ $low ರಿಂದ $high ಊಟಗಳು';
  }

  @override
  String barsMealsSame(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಊಟಗಳು',
      one: '$count ಊಟ',
    );
    return 'ದಿನಕ್ಕೆ $_temp0';
  }

  @override
  String get weightAboveZero => '0 g ಗಿಂತ ಹೆಚ್ಚಿನ ತೂಕ ನಮೂದಿಸಿ.';

  @override
  String get foodNotSaved => 'ಆಹಾರ ಉಳಿಸಲು ಆಗಲಿಲ್ಲ';

  @override
  String get searching => 'ಹುಡುಕಲಾಗುತ್ತಿದೆ';

  @override
  String foodsFound(int count, String query) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಆಹಾರಗಳು',
      one: '$count ಆಹಾರ',
    );
    return '“$query” ಹುಡುಕಾಟಕ್ಕೆ $_temp0';
  }

  @override
  String saveMealOpen(int count) {
    return 'ಊಟ ಉಳಿಸಿ, $count ಪರಿಶೀಲಿಸಬೇಕು';
  }

  @override
  String get deleteMeal => 'ಊಟ ಅಳಿಸಿ';

  @override
  String get savedMealEmpty =>
      'ಈ ಊಟ ಖಾಲಿ ಇದೆ. ಒಂದು ಆಹಾರ ಸೇರಿಸಿ ಅಥವಾ ಊಟವನ್ನು ಅಳಿಸಿ.';

  @override
  String get whichMeal => 'ಇದು ಯಾವ ಹೊತ್ತಿನ ಊಟ?';

  @override
  String get micFailedTitle => 'ಮೈಕ್ರೋಫೋನ್ ಶುರುವಾಗಲಿಲ್ಲ';

  @override
  String get micStarting => 'ಒಂದು ಕ್ಷಣ';

  @override
  String get micStartingNote => 'ಮೈಕ್ರೋಫೋನ್ ಶುರುವಾಗುತ್ತಿದೆ';

  @override
  String get recordingLost =>
      'ರೆಕಾರ್ಡಿಂಗ್ ಬಳಸಲು ಆಗಲಿಲ್ಲ. ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ, ಅಥವಾ ನಿಮ್ಮ ಊಟವನ್ನು ಟೈಪ್ ಮಾಡಿ.';

  @override
  String get speakMore => 'ಮಾತನಾಡಿ ಸೇರಿಸಿ';

  @override
  String get openPhoneSettings => 'ಫೋನ್ ಸೆಟ್ಟಿಂಗ್ಸ್ ತೆರೆಯಿರಿ';

  @override
  String get noCamera => 'ಕ್ಯಾಮೆರಾ ಆಫ್ ಆಗಿದೆ';

  @override
  String get cameraDenied =>
      'ಕ್ಯಾಮೆರಾ ಬಳಸಲು CaloLens ಗೆ ಅನುಮತಿ ಇಲ್ಲ. ನಿಮ್ಮ ಫೋನ್‌ನ ಸೆಟ್ಟಿಂಗ್ಸ್‌ನಲ್ಲಿ ಅನುಮತಿ ನೀಡಿ, ಅಥವಾ ಗ್ಯಾಲರಿಯಿಂದ ಫೋಟೋ ಆರಿಸಿ.';

  @override
  String get galleryClosed => 'ಗ್ಯಾಲರಿ ತೆರೆಯಲಿಲ್ಲ';

  @override
  String get galleryFailed => 'ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ, ಅಥವಾ ಫೋಟೋ ತೆಗೆಯಿರಿ.';

  @override
  String get photoStays => 'ಈ ಫೋನ್‌ನಲ್ಲೇ ಓದಲಾಗುತ್ತದೆ. ಏನನ್ನೂ ಕಳುಹಿಸುವುದಿಲ್ಲ.';

  @override
  String get appFailed => 'ಆ್ಯಪ್‌ನಲ್ಲಿ ಏನೋ ತಪ್ಪಾಯಿತು. ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String photoAsk(String provider) {
    return 'ಬದಲಿಗೆ $provider ಸೇವೆಯನ್ನು ಕೇಳಿ';
  }

  @override
  String dayEmpty(String day) {
    return '$day, ಏನೂ ದಾಖಲಾಗಿಲ್ಲ';
  }

  @override
  String dayKcal(String day, String kcal) {
    return '$day, $kcal kcal';
  }

  @override
  String dayKcalOf(String day, String kcal, String goal) {
    return '$day, $goal kcal ಗುರಿಯಲ್ಲಿ $kcal';
  }

  @override
  String get whatDidYouEatYesterday => 'ನಿನ್ನೆ ನೀವು ಏನು ತಿಂದಿರಿ?';

  @override
  String whatDidYouEatOn(String day) {
    return '$day ನೀವು ಏನು ತಿಂದಿರಿ?';
  }

  @override
  String foodChanged(String food) {
    return '$food ಬದಲಿಸಲಾಗಿದೆ';
  }

  @override
  String triedTimes(int count) {
    return '$count ಬಾರಿ ಪ್ರಯತ್ನಿಸಲಾಗಿದೆ.';
  }

  @override
  String get serverNeedsKey =>
      'ನಿಮ್ಮ ಸರ್ವರ್ ಕೀ ಕೇಳುತ್ತಿದೆ. ಅದನ್ನು ಇಲ್ಲಿ ನಮೂದಿಸಿ.';

  @override
  String get noServerHere =>
      'ಈ ವಿಳಾಸದಲ್ಲಿ ಯಾವುದೇ AI ಸೇವೆ ಇಲ್ಲ. ವಿಳಾಸ ಸಾಮಾನ್ಯವಾಗಿ /v1 ಎಂದು ಕೊನೆಯಾಗುತ್ತದೆ.';

  @override
  String setupNotSaved(String provider) {
    return '$provider ಕೆಲಸ ಮಾಡುತ್ತಿದೆ, ಆದರೆ ಈ ಫೋನ್‌ಗೆ ನಿಮ್ಮ ಸೆಟಪ್ ಉಳಿಸಲು ಆಗಲಿಲ್ಲ. ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';
  }

  @override
  String get aiNotOpened => 'ನಿಮ್ಮ AI ಸೆಟ್ಟಿಂಗ್ಸ್ ತೆರೆಯಲಿಲ್ಲ.';

  @override
  String get keyNotRemoved => 'ಕೀಯನ್ನು ತೆಗೆಯಲು ಆಗಲಿಲ್ಲ.';

  @override
  String get serverNotRemoved => 'ಸರ್ವರ್ ಅನ್ನು ತೆಗೆಯಲು ಆಗಲಿಲ್ಲ.';

  @override
  String get setupNotRestored => 'ಮರಳಿ ತರಲು ಆಗಲಿಲ್ಲ. ಅದನ್ನು ಮತ್ತೆ ಸೆಟಪ್ ಮಾಡಿ.';

  @override
  String get backupSaveFailed =>
      'ಬ್ಯಾಕಪ್ ಉಳಿಸಲು ಆಗಲಿಲ್ಲ. ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ, ಅಥವಾ ಬೇರೆ ಜಾಗ ಆರಿಸಿ.';

  @override
  String get backupReadFailed => 'ಫೈಲ್ ಓದಲು ಆಗಲಿಲ್ಲ. ಅದನ್ನು ಮತ್ತೆ ಆರಿಸಿ.';

  @override
  String get backupRestoreFailed =>
      'ಬ್ಯಾಕಪ್ ಮರುಸ್ಥಾಪಿಸಲು ಆಗಲಿಲ್ಲ. ಏನನ್ನೂ ಬದಲಿಸಿಲ್ಲ. ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get backupSaved => 'ಬ್ಯಾಕಪ್ ಉಳಿಸಲಾಗಿದೆ';

  @override
  String get backupNotSaved => 'ಬ್ಯಾಕಪ್ ಉಳಿಸಲು ಆಗಲಿಲ್ಲ';

  @override
  String get backupRestored => 'ಬ್ಯಾಕಪ್ ಮರುಸ್ಥಾಪಿಸಲಾಗಿದೆ';

  @override
  String get backupNotRestored => 'ಬ್ಯಾಕಪ್ ಮರುಸ್ಥಾಪಿಸಲು ಆಗಲಿಲ್ಲ';

  @override
  String get openAgain => 'ತೆರೆಯಿರಿ';

  @override
  String get shortcutsFailed =>
      'ನಿಮ್ಮ ಮೆಚ್ಚಿನ ಮತ್ತು ಇತ್ತೀಚಿನ ಆಹಾರಗಳು ಲೋಡ್ ಆಗಲಿಲ್ಲ.';

  @override
  String foodsNotAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಆಹಾರಗಳನ್ನು ಸೇರಿಸಲು ಆಗಲಿಲ್ಲ',
      one: '$count ಆಹಾರ ಸೇರಿಸಲು ಆಗಲಿಲ್ಲ',
    );
    return '$_temp0';
  }

  @override
  String get checkEstimate => 'ಅಂದಾಜು ಪರಿಶೀಲಿಸಿ';

  @override
  String withProtein(String protein) {
    return 'ಜೊತೆಗೆ $protein g ಪ್ರೋಟೀನ್';
  }

  @override
  String get mealChanged => 'ಊಟ ಬದಲಿಸಲಾಗಿದೆ';

  @override
  String get micLeftTitle => 'ರೆಕಾರ್ಡಿಂಗ್ ನಿಂತಿತು';

  @override
  String get micLeft =>
      'ನೀವು ಆ್ಯಪ್‌ನಿಂದ ಹೊರಹೋದಾಗ ಅಥವಾ ಸ್ಕ್ರೀನ್ ಆಫ್ ಆದಾಗ ಅದು ನಿಲ್ಲುತ್ತದೆ. ಏನನ್ನೂ ಕಳುಹಿಸಿಲ್ಲ.';

  @override
  String get setupLeft => 'ಸೆಟಪ್ ಉಳಿಸಿಲ್ಲ';

  @override
  String get photosTitle => 'ಊಟದ ಫೋಟೋಗಳು';

  @override
  String get photosNote => 'ನೀವು ಫೋಟೋ ತೆಗೆದ ಎಲ್ಲಾ ಊಟಗಳು';

  @override
  String get photosEmpty => 'ಇನ್ನೂ ಯಾವ ಫೋಟೋವೂ ಇಲ್ಲ';

  @override
  String get photosEmptyBody =>
      'ಫೋಟೋ ತೆಗೆದು ಊಟ ದಾಖಲಿಸಿ, ನಂತರ ಅದನ್ನು ಇಲ್ಲಿ ಮತ್ತೆ ನೋಡಬಹುದು.';

  @override
  String get photosOff => 'ಫೋಟೋಗಳನ್ನು ಇಟ್ಟುಕೊಳ್ಳುತ್ತಿಲ್ಲ';

  @override
  String get photosOffBody =>
      'ಇದನ್ನು ಆನ್ ಮಾಡಿ, ಆಗ ನೀವು ದಾಖಲಿಸುವ ಪ್ರತಿ ಊಟದ ಫೋಟೋ ಈ ಫೋನ್‌ನಲ್ಲಿ ಇರುತ್ತದೆ.';

  @override
  String get photosFailed => 'ನಿಮ್ಮ ಫೋಟೋಗಳನ್ನು ಓದಲು ಆಗಲಿಲ್ಲ.';

  @override
  String get photosWhere =>
      'ನಿಮ್ಮ ಫೋಟೋಗಳು ಈ ಫೋನ್‌ನಲ್ಲಿ ಮಾತ್ರ ಇವೆ. ಬ್ಯಾಕಪ್‌ನಲ್ಲಿ ಅವನ್ನೂ ಸೇರಿಸಬಹುದು.';

  @override
  String get photosDeleteAll => 'ಎಲ್ಲಾ ಫೋಟೋಗಳನ್ನು ಅಳಿಸಿ';

  @override
  String get photosDeleteAllTitle => 'ಎಲ್ಲಾ ಊಟದ ಫೋಟೋಗಳನ್ನು ಅಳಿಸಬೇಕೇ?';

  @override
  String get photosDeleteAllBody =>
      'ನಿಮ್ಮ ಊಟಗಳು ಮತ್ತು ಅವುಗಳ ಕ್ಯಾಲೊರಿಗಳು ಹಾಗೇ ಇರುತ್ತವೆ. ಫೋಟೋಗಳನ್ನು ಮರಳಿ ತರಲು ಆಗುವುದಿಲ್ಲ.';

  @override
  String get photosDeleted => 'ಎಲ್ಲಾ ಫೋಟೋಗಳನ್ನು ಅಳಿಸಲಾಗಿದೆ';

  @override
  String get photosNotDeleted => 'ಫೋಟೋಗಳನ್ನು ಅಳಿಸಲು ಆಗಲಿಲ್ಲ. ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get photoDelete => 'ಫೋಟೋ ಅಳಿಸಿ';

  @override
  String get photoDeleted => 'ಫೋಟೋ ಅಳಿಸಲಾಗಿದೆ';

  @override
  String get photoNotDeleted => 'ಫೋಟೋ ಅಳಿಸಲು ಆಗಲಿಲ್ಲ. ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get photoKept => 'ಫೋಟೋ ಉಳಿಸಲಾಗಿದೆ';

  @override
  String get photoKeptNote => 'ನಿಮ್ಮ ಎಲ್ಲಾ ಊಟದ ಫೋಟೋಗಳನ್ನು ನೋಡಿ';

  @override
  String get photoOpen => 'ನಿಮ್ಮ ಊಟದ ಫೋಟೋ, ತೆರೆಯಿರಿ';

  @override
  String photoOf(int n, int count) {
    return 'ಫೋಟೋ $n / $count';
  }

  @override
  String get engineTitle => 'AI ಎಂಜಿನ್';

  @override
  String get engineQuestion => 'ಯಾರು ಏನು ಮಾಡುತ್ತಾರೆ?';

  @override
  String get engineIntro =>
      'CaloLens ಗೆ ಸ್ವಂತ ಸರ್ವರ್ ಇಲ್ಲ, ಸ್ವಂತ AI ಕೂಡ ಇಲ್ಲ. ನೀವು ಆರಿಸುವ AI ಸೇವೆಗಳಲ್ಲಿರುವ ನಿಮ್ಮ ಖಾತೆಯ ಮೂಲಕ ಅದು ಕೆಲಸ ಮಾಡುತ್ತದೆ, ಮತ್ತು ಪ್ರತಿ ಕೆಲಸವನ್ನೂ ಬೇರೆ ಬೇರೆ ಸೇವೆಗೆ ಕೊಡಬಹುದು.';

  @override
  String get readAgain => 'ಓದಿ ಒಪ್ಪಿಕೊಳ್ಳಿ';

  @override
  String get setupTitle => 'ನಿಮ್ಮ ಕೀಗಳಿಗೆ ಸಲಹೆ';

  @override
  String get setupBest => 'ಅತ್ಯುತ್ತಮ ಫಲಿತಾಂಶ';

  @override
  String get setupLow => 'ಅತಿ ಕಡಿಮೆ ಬೆಲೆ';

  @override
  String get setupOne => 'ಒಂದೇ ಕಂಪನಿ';

  @override
  String get setupOneNote => 'ಎಲ್ಲವೂ ನೀವು ಆರಿಸಿದ ಕಂಪನಿಗೆ ಹೋಗುತ್ತದೆ';

  @override
  String setupOnly(String provider) {
    return '$provider ಮಾತ್ರ';
  }

  @override
  String get setupOwn => 'ನಿಮ್ಮದೇ ಜೋಡಣೆ';

  @override
  String setupAll(String provider) {
    return '$provider: ಎಲ್ಲವೂ.';
  }

  @override
  String setupAllBut(String provider, String jobs) {
    return '$provider: $jobs ಬಿಟ್ಟು ಉಳಿದ ಎಲ್ಲವೂ.';
  }

  @override
  String setupPart(String provider, String jobs) {
    return '$provider: $jobs.';
  }

  @override
  String setupRest(String provider) {
    return '$provider: ಉಳಿದದ್ದು.';
  }

  @override
  String andJoin(String first, String last) {
    return '$first ಮತ್ತು $last';
  }

  @override
  String get jobsTitle => 'ಎಲ್ಲಾ ಕೆಲಸಗಳು';

  @override
  String get jobsUnderstand => 'ಊಟವನ್ನು ಅರ್ಥಮಾಡಿಕೊಳ್ಳುವುದು';

  @override
  String get jobsDecide => 'ಸರಿಯಾದ ಆಹಾರ ಮತ್ತು ಪ್ರಮಾಣ ಆರಿಸುವುದು';

  @override
  String get jobsTell => 'ಅದರ ಬಗ್ಗೆ ನಿಮಗೆ ಹೇಳುವುದು';

  @override
  String modelBy(String model, String provider) {
    return '$model, $provider';
  }

  @override
  String get keysTitle => 'ನಿಮ್ಮ ಕೀಗಳು';

  @override
  String get keyReady => 'ಕೀ ಉಳಿಸಲಾಗಿದೆ';

  @override
  String get googleNote => 'ಫೋಟೋ, ಮಾತು ಮತ್ತು ಓದಿ ಹೇಳುವುದು';

  @override
  String get googleData =>
      'ಈ ಸೇವೆ ವೃತ್ತಿಪರ ಅಥವಾ ವ್ಯಾಪಾರ ಬಳಕೆಗೆ, ಸಾಮಾನ್ಯ ಗ್ರಾಹಕರಿಗಲ್ಲ, ಮತ್ತು ವಯಸ್ಕರಿಗೆ ಮಾತ್ರ ಎಂದು Google ನ ನಿಯಮಗಳು ಹೇಳುತ್ತವೆ. ಉಚಿತ ಕೀ ಬಳಸಿದರೆ, Google ತನ್ನ ಉತ್ಪನ್ನಗಳನ್ನು ಉತ್ತಮಪಡಿಸಲು ನಿಮ್ಮ ಫೋಟೋಗಳನ್ನು ಮತ್ತು ಪದಗಳನ್ನು ಬಳಸಬಹುದು, ಮತ್ತು ಜನರು ಅವುಗಳನ್ನು ಓದಬಹುದು. ಬಿಲ್ಲಿಂಗ್ ಆನ್ ಇದ್ದರೆ ಅದು ಹಾಗೆ ಮಾಡುವುದಿಲ್ಲ. ಯುರೋಪಿಯನ್ ಆರ್ಥಿಕ ಪ್ರದೇಶ (EEA), ಸ್ವಿಟ್ಜರ್ಲೆಂಡ್ ಮತ್ತು ಬ್ರಿಟನ್‌ನಲ್ಲಿ (UK) ನಿಮಗೆ ಬಿಲ್ಲಿಂಗ್ ಅಗತ್ಯ. ಒಪ್ಪುವ ಮೊದಲು ನಿಯಮಗಳನ್ನು ಓದಿ.';

  @override
  String get readTerms => 'ನಿಯಮಗಳನ್ನು ಓದಿ';

  @override
  String get whichKey => 'ನಾನು ಯಾವ ಕೀ ಪಡೆಯಬೇಕು?';

  @override
  String get whichKeySarvam =>
      'ಒಂದು ಕೀ: Sarvam AI ಎಲ್ಲಾ ಕೆಲಸಗಳನ್ನೂ ಮಾಡುತ್ತದೆ ಮತ್ತು ಭಾರತೀಯ ಭಾಷೆಗಳಿಗಾಗಿಯೇ ರೂಪಿಸಲಾಗಿದೆ. ನಾವು ನಿಜವಾದ ಊಟಗಳೊಂದಿಗೆ ಪ್ರಯತ್ನಿಸಿರುವ ಏಕೈಕ AI ಸೇವೆ ಇದು.';

  @override
  String get whichKeyGoogle =>
      'ಒಂದು ಕೀ: Google ಕೂಡ ಎಲ್ಲಾ ಕೆಲಸಗಳನ್ನೂ ಮಾಡುತ್ತದೆ ಮತ್ತು ಅದರಲ್ಲಿ ಉಚಿತ ಪ್ಲಾನ್ ಇದೆ. ಉಚಿತ ಕೀ ಬಳಸಿದರೆ, ನೀವು ಕಳುಹಿಸುವುದನ್ನು Google ಬಳಸಬಹುದು ಮತ್ತು ಜನರು ಅದನ್ನು ಓದಬಹುದು.';

  @override
  String get whichKeyTwo =>
      'ಎರಡು ಕೀಗಳು: Sarvam AI ಮತ್ತು Google. ಫೋಟೋಗಳನ್ನು Google ನೋಡುತ್ತದೆ, ಉಳಿದದ್ದನ್ನು Sarvam AI ಮಾಡುತ್ತದೆ.';

  @override
  String get whichKeyOthers =>
      'ಇಲ್ಲಿ OpenAI ಓದಿ ಹೇಳುವುದಿಲ್ಲ, ಮತ್ತು Anthropic ನಲ್ಲಿ ಮಾತಿನ ಸೌಲಭ್ಯವೇ ಇಲ್ಲ. ಇವೆರಡೂ Sarvam AI ಅಥವಾ Google ಜೊತೆಗಿದ್ದರೆ ಹೆಚ್ಚು ಚೆನ್ನಾಗಿ ಕೆಲಸ ಮಾಡುತ್ತವೆ.';

  @override
  String get whichKeyHonest =>
      'ಈ ಸಲಹೆಗೆ ಆಧಾರ, AI ಸೇವೆಗಳು ತಮ್ಮ ಮಾಡೆಲ್‌ಗಳ ಬಗ್ಗೆ ಹೇಳುವುದು ಮತ್ತು Sarvam AI ಮೇಲೆ ನಾವೇ ಮಾಡಿದ ಪರೀಕ್ಷೆಗಳು. ಬೇರೆ ಬೇರೆ ಸೇವೆಗಳು ಫೋಟೋಗಳನ್ನು ಹೇಗೆ ಗುರುತಿಸುತ್ತವೆ ಎಂದು ನಾವು ಹೋಲಿಸಿ ನೋಡಿಲ್ಲ.';

  @override
  String get howTitle => 'CaloLens ಹೇಗೆ ಕೆಲಸ ಮಾಡುತ್ತದೆ';

  @override
  String get howNote => 'ಫೋಟೋದಿಂದ ಸಂಖ್ಯೆಯವರೆಗೆ, ಹಂತ ಹಂತವಾಗಿ';

  @override
  String get jobPhotoAbout =>
      'ನಿಮ್ಮ ಫೋಟೋ ನೋಡಿ ಪ್ರತಿಯೊಂದು ಆಹಾರದ ಹೆಸರು ಮತ್ತು ಪ್ರಮಾಣ ಹೇಳುತ್ತದೆ.';

  @override
  String get jobTextAbout =>
      'ನೀವು ಟೈಪ್ ಮಾಡಿದ್ದನ್ನು ಅಥವಾ ಹೇಳಿದ್ದನ್ನು ಓದಿ ಆಹಾರಗಳ ಹೆಸರು ಹೇಳುತ್ತದೆ. ಆಹಾರ ಪಟ್ಟಿಯಲ್ಲಿ ಇಲ್ಲದ ಆಹಾರವನ್ನೂ ಅದು ಅಂದಾಜು ಮಾಡುತ್ತದೆ.';

  @override
  String get jobPhotoDecisionAbout =>
      'ಫೋಟೋವನ್ನು ಮತ್ತೊಮ್ಮೆ ನೋಡಿ ಚಿಕ್ಕ ಪ್ರಶ್ನೆಗಳಿಗೆ ಉತ್ತರಿಸುತ್ತದೆ. ಪಟ್ಟಿಯಲ್ಲಿರುವ ಯಾವ ಆಹಾರ ಇದು? ಎಷ್ಟು? ಎಣ್ಣೆ ಎಷ್ಟು? ಅದಕ್ಕೆ ಖಚಿತವಿಲ್ಲದಿದ್ದರೆ, ಆ್ಯಪ್ ನಿಮ್ಮನ್ನು ಕೇಳುತ್ತದೆ.';

  @override
  String get jobTextDecisionAbout =>
      'ನಿಮ್ಮ ಪದಗಳನ್ನು ಮತ್ತೊಮ್ಮೆ ಓದಿ ಚಿಕ್ಕ ಪ್ರಶ್ನೆಗಳಿಗೆ ಉತ್ತರಿಸುತ್ತದೆ. ಪಟ್ಟಿಯಲ್ಲಿರುವ ಯಾವ ಆಹಾರ ಇದು? ಎಣ್ಣೆ ಎಷ್ಟು? ಅದಕ್ಕೆ ಖಚಿತವಿಲ್ಲದಿದ್ದರೆ, ಆ್ಯಪ್ ನಿಮ್ಮನ್ನು ಕೇಳುತ್ತದೆ.';

  @override
  String get jobSummaryAbout =>
      'ಉಳಿಸಿದ ಊಟದ ಬಗ್ಗೆ ಕೆಲವು ವಾಕ್ಯಗಳನ್ನು ಬರೆಯುತ್ತದೆ, ನೀವು ದೃಢಪಡಿಸಿದ ಸಂಖ್ಯೆಗಳಿಂದ ಮಾತ್ರ.';

  @override
  String get jobSpeechAbout => 'ನೀವು ಹೇಳುವುದನ್ನು ಬರೆದುಕೊಳ್ಳುತ್ತದೆ.';

  @override
  String get jobVoiceAbout => 'ಸಾರಾಂಶವನ್ನು ನಿಮಗೆ ಓದಿ ಹೇಳುತ್ತದೆ.';

  @override
  String get jobPhotoOff =>
      'ಆಹಾರಗಳನ್ನು ನೀವೇ ಆರಿಸುತ್ತೀರಿ, ಅಥವಾ ತ್ವರಿತ ಪತ್ತೆ ಅವುಗಳನ್ನು ಸೂಚಿಸುತ್ತದೆ';

  @override
  String get jobTextOff =>
      'ಈ ಫೋನ್‌ನಲ್ಲಿರುವ ಸರಳ ನಿಯಮಗಳು ಆಹಾರಗಳನ್ನು ಗುರುತಿಸುತ್ತವೆ';

  @override
  String get jobDecisionOff =>
      'ಸರಳ ನಿಯಮಗಳು ಆರಿಸುತ್ತವೆ, ಮತ್ತು ಆ್ಯಪ್ ನಿಮ್ಮನ್ನು ಹೆಚ್ಚು ಕೇಳುತ್ತದೆ';

  @override
  String get jobSummaryOff => 'ಆ್ಯಪ್ ಒಂದು ಸರಳ ಸಾಲು ಬರೆಯುತ್ತದೆ';

  @override
  String get jobSpeechOff => 'ಬದಲಿಗೆ ನೀವು ಟೈಪ್ ಮಾಡುತ್ತೀರಿ';

  @override
  String get jobVoiceOff => 'ಓದಿ ಹೇಳುವುದಿಲ್ಲ';

  @override
  String jobIsOff(String job) {
    return '$job: ಆಫ್';
  }

  @override
  String jobNowBy(String job, String model) {
    return '$job: $model';
  }

  @override
  String get withoutAi => 'AI ಇಲ್ಲದೆ';

  @override
  String get moreProviders => 'ಇನ್ನಷ್ಟು AI ಸೇವೆಗಳು';

  @override
  String get addKey => 'ನಿಮ್ಮ ಕೀ ಸೇರಿಸಿ';

  @override
  String get addServer => 'ಅದರ ವಿಳಾಸ ಸೇರಿಸಿ';

  @override
  String get suggested => 'ಸಲಹೆ';

  @override
  String get freeTier => 'ಉಚಿತ ಪ್ಲಾನ್';

  @override
  String get traitStrongest => 'ಅತ್ಯಂತ ಸಮರ್ಥ, ಆದರೆ ನಿಧಾನ ಮತ್ತು ದುಬಾರಿ';

  @override
  String get traitBalanced => 'ಒಳ್ಳೆಯ ಸಮತೋಲನ';

  @override
  String get traitFast => 'ವೇಗ, ಕಡಿಮೆ ಬೆಲೆಯಲ್ಲಿ';

  @override
  String get traitDecides => 'ಆಯ್ಕೆಗಳಿಗಾಗಿ ಮಾಡಿದ್ದು, ಎಷ್ಟು ಖಚಿತ ಎಂದು ಹೇಳುತ್ತದೆ';

  @override
  String get traitIndian => 'ಭಾರತೀಯ ಭಾಷೆಗಳಿಗಾಗಿ ಮಾಡಿದ್ದು';

  @override
  String priceTokens(String input, String output) {
    return 'ಕಳುಹಿಸಲು $input, ಉತ್ತರಕ್ಕೆ $output';
  }

  @override
  String priceTokensIn(String input) {
    return 'ಕಳುಹಿಸಲು $input, ಉತ್ತರ ಉಚಿತ';
  }

  @override
  String priceMinute(String price) {
    return 'ನಿಮಿಷಕ್ಕೆ $price';
  }

  @override
  String priceCharacters(String price) {
    return '1,000 ಅಕ್ಷರಗಳಿಗೆ $price';
  }

  @override
  String get priceNote =>
      'ಡಿಸೆಂಬರ್ 2026 ರ ಪಟ್ಟಿ ಬೆಲೆಗಳು, ತೆರಿಗೆ ಸೇರಿಲ್ಲ. ಇಂದಿನ ಬೆಲೆ ನಿಮ್ಮ AI ಸೇವೆಯ ಸ್ವಂತ ಪುಟದಲ್ಲಿದೆ.';

  @override
  String get openaiNoVoice =>
      'OpenAI ಓದಿ ಹೇಳುವ ತನ್ನ ಮಾಡೆಲ್‌ಗಳನ್ನು 6 ಜನವರಿ 2027 ರಂದು ನಿಲ್ಲಿಸುತ್ತದೆ, ಆದ್ದರಿಂದ CaloLens ಅವುಗಳನ್ನು ನೀಡುವುದಿಲ್ಲ.';

  @override
  String cannotDo(String provider) {
    return 'ಇದಕ್ಕೆ $provider ಬಳಿ ಯಾವ ಮಾಡೆಲ್ ಕೂಡ ಇಲ್ಲ.';
  }

  @override
  String otherModelsOf(String provider) {
    return '$provider ಸೇವೆಯ ಇನ್ನಷ್ಟು ಮಾಡೆಲ್‌ಗಳು';
  }

  @override
  String modelCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ಮಾಡೆಲ್‌ಗಳು',
      one: '$n ಮಾಡೆಲ್',
    );
    return '$_temp0';
  }

  @override
  String get otherModelsNote =>
      'ಇಂದು ನಿಮ್ಮ AI ಸೇವೆಯ ಪಟ್ಟಿಯಲ್ಲಿವೆ. ಇವುಗಳನ್ನು CaloLens ಜೊತೆ ಯಾರೂ ಪ್ರಯತ್ನಿಸಿಲ್ಲ.';

  @override
  String get loadingModels => 'ಇಂದಿನ ಮಾಡೆಲ್‌ಗಳನ್ನು ಹುಡುಕಲಾಗುತ್ತಿದೆ';

  @override
  String get listNotLoaded =>
      'ಇಂದಿನ ಪಟ್ಟಿ ಲೋಡ್ ಆಗಲಿಲ್ಲ. ಇವು ಈ ಆವೃತ್ತಿಗೆ ಗೊತ್ತಿರುವ ಮಾಡೆಲ್‌ಗಳು.';

  @override
  String get serverNoList => 'ಈ ಸರ್ವರ್ ತನ್ನ ಮಾಡೆಲ್‌ಗಳ ಪಟ್ಟಿ ನೀಡಲಿಲ್ಲ.';

  @override
  String get modelGone => 'ಇದು ಈಗ AI ಸೇವೆಯ ಪಟ್ಟಿಯಲ್ಲಿ ಇಲ್ಲ. ಬೇರೊಂದನ್ನು ಆರಿಸಿ.';

  @override
  String get modelNameServer => 'ನಿಮ್ಮ ಸರ್ವರ್ ಕರೆಯುವ ಹೆಸರನ್ನೇ ಬರೆಯಿರಿ';

  @override
  String get useIt => 'ಬಳಸಿ';

  @override
  String get pickMainModel => 'ಯಾವ ಮಾಡೆಲ್?';

  @override
  String get speakNotSet =>
      'ಮಾತನ್ನು ಬರಹಕ್ಕೆ ಇಳಿಸುವವರು ಇನ್ನೂ ಯಾರೂ ಇಲ್ಲ. ಅದನ್ನು ಯಾರು ಮಾಡಬೇಕೆಂದು ಆರಿಸಿ.';

  @override
  String get placePhone => 'ಈ ಫೋನ್‌ನಲ್ಲಿ';

  @override
  String get placeProvider => 'AI ಸೇವೆಗೆ ಕಳುಹಿಸಿದ್ದು';

  @override
  String get placeYou => 'ನೀವು';

  @override
  String get mapTable => 'ಆಹಾರ ಪಟ್ಟಿ';

  @override
  String get mapMaths => 'ಲೆಕ್ಕ';

  @override
  String get mapDiary => 'ಡೈರಿ';

  @override
  String get mapPhoto => 'ಫೋಟೋ';

  @override
  String get mapVoice => 'ಧ್ವನಿ';

  @override
  String get mapWordsIn => 'ಪದಗಳು';

  @override
  String mapWords(String providers) {
    return 'ಒಂದು ಚಿತ್ರ. ನೀವು ಫೋನ್‌ಗೆ ಫೋಟೋ, ನಿಮ್ಮ ಧ್ವನಿ ಅಥವಾ ಪದಗಳನ್ನು ಕೊಡುತ್ತೀರಿ. ಆಹಾರ ಪಟ್ಟಿ, ಲೆಕ್ಕ ಮತ್ತು ಡೈರಿ ಫೋನ್‌ನಲ್ಲಿವೆ. ಫೋನ್ ಸಹಾಯಕ್ಕಾಗಿ $providers ಸೇವೆಯನ್ನು ಕೇಳುತ್ತದೆ ಮತ್ತು ಪದಗಳನ್ನು ಮರಳಿ ಪಡೆಯುತ್ತದೆ.';
  }

  @override
  String get mapWordsOffline =>
      'ಒಂದು ಚಿತ್ರ. ನೀವು ಫೋನ್‌ಗೆ ಫೋಟೋ, ನಿಮ್ಮ ಧ್ವನಿ ಅಥವಾ ಪದಗಳನ್ನು ಕೊಡುತ್ತೀರಿ. ಆಹಾರ ಪಟ್ಟಿ, ಲೆಕ್ಕ ಮತ್ತು ಡೈರಿ ಫೋನ್‌ನಲ್ಲಿವೆ. ಅದರಿಂದ ಏನೂ ಹೊರಹೋಗುವುದಿಲ್ಲ.';

  @override
  String get mapNote =>
      'ಹೊರಹೋಗುವುದು ಫೋಟೋ, ನಿಮ್ಮ ಧ್ವನಿ ಅಥವಾ ಪದಗಳು. ಮರಳಿ ಬರುವುದು ಹೆಸರುಗಳು, ಆಯ್ಕೆಗಳು ಮತ್ತು ವಾಕ್ಯಗಳು. ಕ್ಯಾಲೊರಿಗಳನ್ನು ಫೋನ್ ಲೆಕ್ಕ ಹಾಕುತ್ತದೆ.';

  @override
  String get mapNoteOffline =>
      'ಈಗ ಫೋನ್‌ನಿಂದ ಏನೂ ಹೊರಹೋಗುವುದಿಲ್ಲ. ಕೀ ಇದ್ದರೆ, ಚಿತ್ರದಲ್ಲಿ ಫೋನ್‌ನ ಕೆಳಗೆ ಒಂದು AI ಸೇವೆ ಇರುತ್ತದೆ.';

  @override
  String get howHeadline => 'AI ಆಹಾರದ ಹೆಸರು ಹೇಳುತ್ತದೆ. ಫೋನ್ ಲೆಕ್ಕ ಹಾಕುತ್ತದೆ.';

  @override
  String get howIntro =>
      'ತಟ್ಟೆಯಲ್ಲಿ ಏನಿದೆ ಎಂದು ನೋಡುವುದರಲ್ಲಿ AI ಜಾಣ, ಆದರೆ ಅದರ ಕ್ಯಾಲೊರಿ ಹೇಳುವುದರಲ್ಲಿ ಅಲ್ಲ. ಆದ್ದರಿಂದ CaloLens ಅದನ್ನು ಹೆಸರುಗಳು ಮತ್ತು ಆಯ್ಕೆಗಳಿಗಾಗಿ ಕೇಳುತ್ತದೆ, ಮತ್ತು ಸಂಖ್ಯೆಗಳನ್ನು ಆಹಾರ ಪಟ್ಟಿಯಲ್ಲಿ ನೋಡುತ್ತದೆ.';

  @override
  String get howSteps => 'ಒಂದು ಊಟ, ಹಂತ ಹಂತವಾಗಿ';

  @override
  String jobIs(String what, String who) {
    return '$what: $who';
  }

  @override
  String get how1 => 'ನೀವು ಊಟವನ್ನು ತೋರಿಸುತ್ತೀರಿ';

  @override
  String get how1Note => 'ಫೋಟೋ, ನಿಮ್ಮ ಧ್ವನಿ ಅಥವಾ ಕೆಲವು ಪದಗಳ ಮೂಲಕ.';

  @override
  String get how1Photo =>
      'ಫೋನ್ ಫೋಟೋವನ್ನು ಚಿಕ್ಕದಾಗಿಸುತ್ತದೆ ಮತ್ತು ಅದನ್ನು ತೆಗೆದ ಸ್ಥಳದ ಮಾಹಿತಿಯನ್ನು ತೆಗೆದುಹಾಕುತ್ತದೆ.';

  @override
  String get how1Voice =>
      'ರೆಕಾರ್ಡಿಂಗ್ ಹೆಚ್ಚೆಂದರೆ 30 ಸೆಕೆಂಡ್ ಇರುತ್ತದೆ ಮತ್ತು ಕಳುಹಿಸಿದ ತಕ್ಷಣ ಫೋನ್‌ನಿಂದ ಅಳಿಸಲಾಗುತ್ತದೆ.';

  @override
  String get how1Other =>
      'ಹುಡುಕಾಟ, ಬಾರ್‌ಕೋಡ್ ಮತ್ತು ನಿಮ್ಮ ಇತ್ತೀಚಿನ ಆಹಾರಗಳಿಗೆ AI ಬೇಕೇ ಇಲ್ಲ.';

  @override
  String get how1Scan =>
      'ಪ್ಯಾಕೆಟ್ ಮೇಲಿನ ಪೋಷಕಾಂಶ ಪಟ್ಟಿಯನ್ನು ಫೋನ್‌ನಲ್ಲೇ ಓದಲಾಗುತ್ತದೆ. ಉಳಿಸುವ ಮೊದಲು ನೀವು ಸಂಖ್ಯೆಗಳನ್ನು ಫೋಟೋ ಜೊತೆ ಹೋಲಿಸುತ್ತೀರಿ.';

  @override
  String get how2 => 'ಆಹಾರಗಳಿಗೆ ಹೆಸರು ಸಿಗುತ್ತದೆ';

  @override
  String get how2Note =>
      'AI ಊಟವನ್ನು ನೋಡಿ, ಉದಾಹರಣೆಗೆ “ದಾಲ್ ತಡ್ಕಾ, 1 ಬಟ್ಟಲು” ಎಂದು ಹೇಳುತ್ತದೆ.';

  @override
  String get how2More =>
      'ಅದಕ್ಕೆ ಫೋಟೋ ಅಥವಾ ಪದಗಳು, ಅದು ಯಾವ ಹೊತ್ತಿನ ಊಟ ಮತ್ತು ನೀವು ಆರಿಸಿದ ಅಡುಗೆ ಶೈಲಿಗಳು ಸಿಗುತ್ತವೆ. ಅದು ಹೆಸರುಗಳು, ಪ್ರಮಾಣಗಳು ಮತ್ತು ಆಹಾರವನ್ನು ಹೇಗೆ ಬೇಯಿಸಲಾಗಿದೆ ಎಂಬುದನ್ನು ಉತ್ತರವಾಗಿ ಹೇಳುತ್ತದೆ.';

  @override
  String get how3 => 'ಫೋನ್ ಅವುಗಳನ್ನು ಹುಡುಕುತ್ತದೆ';

  @override
  String get how3Note =>
      'ಆ್ಯಪ್‌ನ ಒಳಗೇ ಇರುವ, 13,000 ಕ್ಕೂ ಹೆಚ್ಚು ಆಹಾರಗಳ ಪಟ್ಟಿಯಲ್ಲಿ.';

  @override
  String get how3More =>
      'ಹೆಚ್ಚಿನವು ಅಮೆರಿಕದ ಕೃಷಿ ಇಲಾಖೆಯ ಆಹಾರ ಡೇಟಾದಿಂದ ಬಂದಿವೆ. ಭಾರತೀಯ ಖಾದ್ಯಗಳು ನಮ್ಮದೇ ರೆಸಿಪಿಗಳು, ಅದೇ ಡೇಟಾದಿಂದ ಲೆಕ್ಕ ಹಾಕಿದವು, ಇನ್ನೂ ತೂಕ ಮಾಡಿ ಪರಿಶೀಲಿಸಿಲ್ಲ.';

  @override
  String get how3Names =>
      'ಖಾದ್ಯಗಳನ್ನು ಹಲವು ಭಾರತೀಯ ಭಾಷೆಗಳ ಹೆಸರುಗಳಿಂದಲೂ, ಇಂಟರ್ನೆಟ್ ಸಂಪರ್ಕ ಇಲ್ಲದೆಯೂ ಹುಡುಕಬಹುದು.';

  @override
  String get how3Missing =>
      'ಆಹಾರವೊಂದು ಪಟ್ಟಿಯಲ್ಲಿ ಇಲ್ಲದಿದ್ದರೆ, ಅದನ್ನು ಅಂದಾಜು ಮಾಡಲು ನೀವು AI ಯನ್ನು ಕೇಳಬಹುದು. ಅಂತಹ ಸಂಖ್ಯೆಗೆ ಯಾವಾಗಲೂ AI ಅಂದಾಜು ಎಂಬ ಗುರುತು ಇರುತ್ತದೆ.';

  @override
  String get how4 => 'ಹೆಚ್ಚು ಹೊಂದುವ ಆಹಾರದ ಆಯ್ಕೆ';

  @override
  String get how4Note =>
      'ಇದು ಯಾವುದು, ದಾಲ್ ತಡ್ಕಾ ಅಥವಾ ದಾಲ್ ಮಖನಿ? ಎಷ್ಟು, ಒಂದು ಬಟ್ಟಲು ಅಥವಾ ಎರಡು? AI ಆರಿಸುತ್ತದೆ.';

  @override
  String get how4More =>
      'ಅದು ಪಟ್ಟಿಯಲ್ಲಿರುವ ಆಹಾರಗಳು, ಪ್ರಮಾಣಗಳು ಮತ್ತು ಎಣ್ಣೆಯ ನಾಲ್ಕು ಮಟ್ಟಗಳಿಂದ ಮಾತ್ರ ಆರಿಸಬಹುದು. ಪ್ರತಿ ಆಯ್ಕೆಯ ಜೊತೆಗೆ ಅದು ಎಷ್ಟು ಖಚಿತ ಎಂದೂ ಹೇಳುತ್ತದೆ.';

  @override
  String get how4Judge =>
      'ಆಯ್ಕೆಗಳಿಗಾಗಿ ಮಾಡಿದ ಮಾಡೆಲ್‌ಗಳು ನಿಜವಾದ ಸಾಧ್ಯತೆಯನ್ನು ಹೇಳುತ್ತವೆ. ಬೇರೆ ಯಾವುದೇ ಮಾಡೆಲ್ ತಾನು ಎಷ್ಟು ಖಚಿತ ಎಂದು ಊಹಿಸುತ್ತದೆ ಅಷ್ಟೇ, ಆದ್ದರಿಂದ ಆಗ ಆ್ಯಪ್ ನಿಮ್ಮನ್ನು ಹೆಚ್ಚು ಬಾರಿ ಕೇಳುತ್ತದೆ.';

  @override
  String get how5 => 'ಉಳಿದದ್ದಕ್ಕೆ ನಿಮ್ಮ ಉತ್ತರ';

  @override
  String get how5Note => 'ಖಚಿತವಿಲ್ಲದ ಪ್ರತಿಯೊಂದೂ ಒಂದು ಚಿಕ್ಕ ಪ್ರಶ್ನೆಯಾಗುತ್ತದೆ.';

  @override
  String get how5More =>
      'ಉಳಿಸುವ ಮೊದಲು ನೀವು ಪ್ರತಿ ಆಹಾರವನ್ನೂ ಪ್ರತಿ ಪ್ರಮಾಣವನ್ನೂ ಬದಲಿಸಬಹುದು. ನೀವು ಉಳಿಸುವವರೆಗೆ ಏನನ್ನೂ ಉಳಿಸಲಾಗುವುದಿಲ್ಲ.';

  @override
  String get how6 => 'ಫೋನ್ ಲೆಕ್ಕ ಮಾಡುತ್ತದೆ';

  @override
  String get how6Note =>
      'ಆಹಾರದ ತೂಕವನ್ನು, ಅದರ 100 g ನಲ್ಲಿರುವ ಕ್ಯಾಲೊರಿ ಮತ್ತು ಪೌಷ್ಟಿಕಾಂಶಗಳಿಂದ ಗುಣಿಸುತ್ತದೆ.';

  @override
  String get how6Hidden =>
      'ನೀವು ಸಂಖ್ಯೆಗಳನ್ನು ಮರೆಮಾಡಿದ್ದೀರಿ, ಆದ್ದರಿಂದ ಇಲ್ಲಿ ಉದಾಹರಣೆ ತೋರಿಸಿಲ್ಲ.';

  @override
  String how6Sum(String portion, String food, String per100, String kcal) {
    return '$food, $portion: 100 g ನಲ್ಲಿ $per100 kcal ಇದ್ದರೆ, ಒಟ್ಟು $kcal kcal ಆಗುತ್ತದೆ.';
  }

  @override
  String get how6Oil =>
      'ಎಣ್ಣೆ ಮತ್ತು ತುಪ್ಪದಿಂದ ಅತಿ ಹೆಚ್ಚು ವ್ಯತ್ಯಾಸ ಆಗುತ್ತದೆ, ಆದರೆ ಅವುಗಳನ್ನು ನೋಡಿ ಗುರುತಿಸುವುದೇ ಅತಿ ಕಷ್ಟ. ಅದೇ ದಾಲ್, ಎಣ್ಣೆಯ ಪ್ರಮಾಣಕ್ಕೆ ತಕ್ಕಂತೆ:';

  @override
  String get how7 => 'ಡೈರಿಯಲ್ಲಿ ಉಳಿಯುತ್ತದೆ';

  @override
  String get how7Note => 'ಎನ್‌ಕ್ರಿಪ್ಟ್ ಆಗಿ, ಈ ಫೋನ್‌ನಲ್ಲಿ ಮಾತ್ರ.';

  @override
  String get how7More =>
      'ಖಾತೆ ಇಲ್ಲ, ಬೇರೆಲ್ಲೂ ಪ್ರತಿ ಇಲ್ಲ. ಬ್ಯಾಕಪ್ ಎಂದರೆ ನೀವೇ ಮಾಡುವ ಫೈಲ್.';

  @override
  String get how8 => 'ನಿಮಗೆ ಸಾರಾಂಶ ಸಿಗುತ್ತದೆ';

  @override
  String get how8Note =>
      'ನಿಮ್ಮ ಭಾಷೆಯಲ್ಲಿ ಕೆಲವು ವಾಕ್ಯಗಳು, ಮತ್ತು ಅವುಗಳನ್ನು ಓದಿ ಹೇಳುವ ಧ್ವನಿ.';

  @override
  String get how8More =>
      'ಅದಕ್ಕೆ ನೀವು ದೃಢಪಡಿಸಿದ ಸಂಖ್ಯೆಗಳು ಮಾತ್ರ ಸಿಗುತ್ತವೆ. ಅದರ ಬರಹದಲ್ಲಿ ಬೇರೆ ಸಂಖ್ಯೆ ಅಥವಾ ಬೇರೆ ಭಾಷೆ ಇದ್ದರೆ, ಆ್ಯಪ್ ಅದನ್ನು ಎಸೆದು ತಾನೇ ಒಂದು ಸರಳ ಸಾಲು ಬರೆಯುತ್ತದೆ.';

  @override
  String get howLeaves => 'ಫೋನ್‌ನಿಂದ ಹೊರಹೋಗುವುದು';

  @override
  String get leavesPhoto => 'ಊಟದ ಫೋಟೋ';

  @override
  String get leavesVoice => 'ನಿಮ್ಮ ಧ್ವನಿ';

  @override
  String get leavesWords => 'ನಿಮ್ಮ ಪದಗಳು';

  @override
  String get leavesNumbers =>
      'ಸಾರಾಂಶಕ್ಕಾಗಿ, ಒಂದು ಊಟದ ಸಂಖ್ಯೆಗಳು ಮತ್ತು ನಿಮ್ಮ ಗುರಿ';

  @override
  String get leavesNobody => 'ಇಲ್ಲೇ ಇರುತ್ತದೆ';

  @override
  String get howLimits => 'ಇದರಿಂದ ಆಗದಿರುವುದು';

  @override
  String get howLimit1 =>
      'ಎಣ್ಣೆ, ಸಕ್ಕರೆ ಅಥವಾ ಅಡಿಯಲ್ಲಿ ಇರುವುದನ್ನು ಫೋಟೋ ತೋರಿಸುವುದಿಲ್ಲ. ಅದಕ್ಕಾಗಿಯೇ ಆ್ಯಪ್ ಕೇಳುತ್ತದೆ.';

  @override
  String get howLimit2 =>
      'ಮನೆಯ ಖಾದ್ಯ ಎಂದಿಗೂ ಪಟ್ಟಿಯಲ್ಲಿರುವುದರಂತೆಯೇ ಇರುವುದಿಲ್ಲ. ಇನ್ನೂ ನಿಖರವಾಗಿರಲು, ಆಹಾರವನ್ನು ಒಮ್ಮೆ ತೂಕ ಮಾಡಿ ನಿಮ್ಮದಾಗಿ ಉಳಿಸಿ.';

  @override
  String get howLimit3 =>
      'AI ಆಹಾರಕ್ಕೆ ತಪ್ಪು ಹೆಸರು ಹೇಳಿ, ಖಚಿತವಾಗಿ ಹೇಳಿದಂತೆ ಕಾಣಿಸಬಹುದು. ಉಳಿಸುವ ಮೊದಲು ಹೆಸರುಗಳನ್ನು ನೋಡಿ.';

  @override
  String sureWords(int share) {
    return 'ಶೇಕಡಾ $share ವರೆಗೆ ಖಚಿತವಿದ್ದರೆ, ಆ್ಯಪ್ ನಿಮ್ಮನ್ನು ಕೇಳುತ್ತದೆ. ಅದಕ್ಕಿಂತ ಹೆಚ್ಚಿದ್ದರೆ ತಾನೇ ಆರಿಸುತ್ತದೆ, ಆಗಲೂ ನೀವು ಅದನ್ನು ಬದಲಿಸಬಹುದು.';
  }

  @override
  String sureBelow(int share) {
    return '$share% ಗಿಂತ ಕಡಿಮೆ ಖಚಿತ: ನಿಮ್ಮನ್ನು ಕೇಳಲಾಗುತ್ತದೆ';
  }

  @override
  String sureAbove(int share) {
    return '$share% ಅಥವಾ ಹೆಚ್ಚು: ನಿಮಗಾಗಿ ಆರಿಸಲಾಗುತ್ತದೆ';
  }

  @override
  String get priceNoteTokens =>
      '“ಕಳುಹಿಸಲು” ಮತ್ತು “ಉತ್ತರಕ್ಕೆ” ಬೆಲೆಗಳು ಹತ್ತು ಲಕ್ಷ ಟೋಕನ್‌ಗಳಿಗೆ. ಟೋಕನ್ ಎಂದರೆ ಪದಗಳ ಅಥವಾ ಫೋಟೋದ ಚಿಕ್ಕ ತುಣುಕು.';

  @override
  String get appLanguage => 'ಆ್ಯಪ್ ಭಾಷೆ';

  @override
  String get languageAuto => 'ಫೋನ್‌ನ ಭಾಷೆಯೇ';

  @override
  String get languageBeta => 'ಬೀಟಾ';

  @override
  String get languageChanges =>
      'ನಿಮ್ಮ ಆಯ್ಕೆ ಆ್ಯಪ್‌ನ ಬರಹ, ನಮ್ಮ ಭಾರತೀಯ ಖಾದ್ಯಗಳ ಹೆಸರುಗಳು ಮತ್ತು ಊಟದ ಸಾರಾಂಶವನ್ನು ಬದಲಿಸುತ್ತದೆ. ಇತರ ಆಹಾರಗಳು ಇಂಗ್ಲಿಷ್‌ನಲ್ಲೇ ಇರುತ್ತವೆ.';

  @override
  String languageSummaryStays(String language) {
    return 'ಸಾರಾಂಶಗಳು $language ಭಾಷೆಯಲ್ಲೇ ಇರುತ್ತವೆ. ಅವು ಈ ಭಾಷೆಯಲ್ಲಿ ಇನ್ನೂ ಲಭ್ಯವಿಲ್ಲ.';
  }

  @override
  String get languageByAi =>
      'ಈ ಅನುವಾದಗಳನ್ನು AI ಬರೆದಿದೆ, ಮತ್ತು ಈ ಭಾಷೆಗಳನ್ನು ಮಾತೃಭಾಷೆಯಾಗಿ ಮಾತನಾಡುವ ಯಾರೂ ಇನ್ನೂ ಅವುಗಳನ್ನು ಪರಿಶೀಲಿಸಿಲ್ಲ. ಬೀಟಾ ಎಂದು ಗುರುತಿಸಿದವುಗಳಲ್ಲಿ ಬಹುಶಃ ಹೆಚ್ಚು ತಪ್ಪುಗಳಿವೆ.';

  @override
  String get languageReport => 'ತಪ್ಪನ್ನು ವರದಿ ಮಾಡಿ';

  @override
  String dishName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'roti': 'ರೋಟಿ (ಚಪಾತಿ)',
      'ghee_roti': 'ತುಪ್ಪ ಹಚ್ಚಿದ ರೋಟಿ',
      'paratha': 'ಸಾದಾ ಪರಾಠಾ',
      'aloo_paratha': 'ಆಲೂ ಪರಾಠಾ',
      'naan': 'ನಾನ್',
      'poori': 'ಪೂರಿ',
      'jeera_rice': 'ಜೀರಾ ರೈಸ್',
      'veg_pulao': 'ವೆಜಿಟೆಬಲ್ ಪುಲಾವ್',
      'chicken_biryani': 'ಚಿಕನ್ ಬಿರಿಯಾನಿ',
      'veg_biryani': 'ವೆಜಿಟೆಬಲ್ ಬಿರಿಯಾನಿ',
      'khichdi': 'ಹೆಸರುಬೇಳೆ ಕಿಚಡಿ',
      'dal_tadka': 'ದಾಲ್ ತಡ್ಕಾ',
      'dal_makhani': 'ದಾಲ್ ಮಖನಿ',
      'rajma': 'ರಾಜ್ಮಾ ಮಸಾಲ',
      'chole': 'ಛೋಲೆ (ಚನ್ನಾ ಮಸಾಲ)',
      'kadhi': 'ಕಢಿ',
      'palak_paneer': 'ಪಾಲಕ್ ಪನೀರ್',
      'paneer_butter_masala': 'ಪನೀರ್ ಬಟರ್ ಮಸಾಲ',
      'matar_paneer': 'ಮಟರ್ ಪನೀರ್',
      'aloo_gobi': 'ಆಲೂ ಗೋಬಿ',
      'aloo_sabzi': 'ಆಲೂಗಡ್ಡೆ ಪಲ್ಯ',
      'bhindi_masala': 'ಬೆಂಡೆಕಾಯಿ ಮಸಾಲ',
      'baingan_bharta': 'ಬೈಂಗನ್ ಭರ್ತಾ',
      'chicken_curry': 'ಚಿಕನ್ ಕರಿ',
      'butter_chicken': 'ಬಟರ್ ಚಿಕನ್',
      'tandoori_chicken': 'ತಂದೂರಿ ಚಿಕನ್',
      'mutton_curry': 'ಮಟನ್ ಕರಿ',
      'raita': 'ಸೌತೆಕಾಯಿ ರಾಯಿತ',
      'chicken_65': 'ಚಿಕನ್ 65',
      'poha': 'ಒಗ್ಗರಣೆ ಅವಲಕ್ಕಿ',
      'samosa': 'ಸಮೋಸಾ',
      'pakora': 'ಈರುಳ್ಳಿ ಪಕೋಡ',
      'parippu_vada': 'ಮಸಾಲ ವಡೆ',
      'dhokla': 'ಢೋಕ್ಲಾ',
      'besan_chilla': 'ಬೇಸನ್ ಚಿಲ್ಲಾ',
      'pav_bhaji': 'ಪಾವ್ ಭಾಜಿ (ಭಾಜಿ ಮಾತ್ರ)',
      'masala_omelette': 'ಮಸಾಲ ಆಮ್ಲೆಟ್',
      'gulab_jamun': 'ಗುಲಾಬ್ ಜಾಮೂನ್',
      'kheer': 'ಅಕ್ಕಿ ಪಾಯಸ',
      'gajar_halwa': 'ಕ್ಯಾರೆಟ್ ಹಲ್ವಾ',
      'sooji_halwa': 'ಕೇಸರಿಬಾತ್',
      'besan_ladoo': 'ಬೇಸನ್ ಲಾಡು',
      'masala_chai_sugar': 'ಸಕ್ಕರೆ ಹಾಕಿದ ಹಾಲಿನ ಚಹಾ',
      'masala_chai_plain': 'ಸಕ್ಕರೆ ಇಲ್ಲದ ಹಾಲಿನ ಚಹಾ',
      'sweet_lassi': 'ಸಿಹಿ ಲಸ್ಸಿ',
      'buttermilk': 'ಉಪ್ಪು ಹಾಕಿದ ಮಜ್ಜಿಗೆ',
      'idli': 'ಇಡ್ಲಿ',
      'dosa': 'ಸಾದಾ ದೋಸೆ',
      'masala_dosa': 'ಮಸಾಲೆ ದೋಸೆ',
      'uttapam': 'ಈರುಳ್ಳಿ ಉತ್ತಪ್ಪ',
      'medu_vada': 'ಉದ್ದಿನ ವಡೆ',
      'upma': 'ರವೆ ಉಪ್ಪಿಟ್ಟು',
      'ven_pongal': 'ಖಾರ ಪೊಂಗಲ್',
      'sambar': 'ಸಾಂಬಾರ್',
      'rasam': 'ತಿಳಿ ಸಾರು (ರಸಂ)',
      'coconut_chutney': 'ತೆಂಗಿನಕಾಯಿ ಚಟ್ನಿ',
      'lemon_rice': 'ನಿಂಬೆಹಣ್ಣಿನ ಚಿತ್ರಾನ್ನ',
      'curd_rice': 'ಮೊಸರನ್ನ',
      'puttu': 'ಪುಟ್ಟು',
      'kadala_curry': 'ಕೇರಳ ಕಡಲೆಕಾಳು ಕರಿ',
      'appam': 'ಅಪ್ಪಂ',
      'idiyappam': 'ಒತ್ತು ಶಾವಿಗೆ (ಇಡಿಯಪ್ಪಂ)',
      'vegetable_stew': 'ಕೇರಳ ವೆಜಿಟೆಬಲ್ ಸ್ಟ್ಯೂ',
      'avial': 'ಅವಿಯಲ್',
      'cabbage_thoran': 'ಎಲೆಕೋಸು ಪಲ್ಯ',
      'beans_thoran': 'ಬೀನ್ಸ್ ಪಲ್ಯ',
      'kerala_parotta': 'ಕೇರಳ ಪರೋಟ',
      'kerala_fish_curry': 'ಕೇರಳ ಮೀನು ಕರಿ',
      'fish_fry': 'ಮೀನು ಫ್ರೈ',
      'beef_ularthiyathu': 'ಕೇರಳ ಬೀಫ್ ಫ್ರೈ',
      'egg_curry': 'ಮೊಟ್ಟೆ ಕರಿ',
      'pazham_pori': 'ಬಾಳೆಹಣ್ಣಿನ ಬಜ್ಜಿ',
      'banana_chips': 'ಕೇರಳ ಬಾಳೆಕಾಯಿ ಚಿಪ್ಸ್',
      'semiya_payasam': 'ಶಾವಿಗೆ ಪಾಯಸ',
      'filter_coffee_sugar': 'ಸಕ್ಕರೆ ಹಾಕಿದ ಫಿಲ್ಟರ್ ಕಾಫಿ',
      'filter_coffee_plain': 'ಸಕ್ಕರೆ ಇಲ್ಲದ ಫಿಲ್ಟರ್ ಕಾಫಿ',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get changeAmount => 'ಪ್ರಮಾಣ ಬದಲಿಸಿ';

  @override
  String get activityWalks => 'ಸ್ವಲ್ಪ ನಡಿಗೆ ಅಥವಾ ಹಗುರ ಆಟೋಟ';

  @override
  String get activityFeet =>
      'ಹೆಚ್ಚು ಹೊತ್ತು ನಿಂತು, ನಡೆದಾಡಿಕೊಂಡಿರುವುದು, ಅಥವಾ ಹೆಚ್ಚಿನ ದಿನ ಆಟೋಟ';

  @override
  String get activityJob => 'ದೈಹಿಕ ಶ್ರಮದ ಕೆಲಸ ಅಥವಾ ಕಠಿಣ ಆಟೋಟ';

  @override
  String get activityHardest => 'ದೈಹಿಕ ಶ್ರಮದ ಕೆಲಸ ಮತ್ತು ಕಠಿಣ ಆಟೋಟ ಎರಡೂ';

  @override
  String get activityNote => 'ವೇಟ್ ಟ್ರೈನಿಂಗ್ ಬಿಟ್ಟು. ಅದು ಮುಂದಿನ ಪ್ರಶ್ನೆ.';

  @override
  String get weightTraining => 'ವೇಟ್ ಟ್ರೈನಿಂಗ್';

  @override
  String get trainingAge => 'ಎಷ್ಟು ಕಾಲದಿಂದ ಟ್ರೈನಿಂಗ್ ಮಾಡುತ್ತಿದ್ದೇನೆ';

  @override
  String get trainingUnder2 => '2 ವರ್ಷಕ್ಕಿಂತ ಕಡಿಮೆ';

  @override
  String get training2to5 => '2 ರಿಂದ 5 ವರ್ಷ';

  @override
  String get trainingOver5 => '5 ವರ್ಷಕ್ಕಿಂತ ಹೆಚ್ಚು';

  @override
  String get aimLoseFat => 'ಕೊಬ್ಬು ಇಳಿಸಲು';

  @override
  String get aimBoth => 'ಎರಡೂ';

  @override
  String get aimMuscle => 'ಸ್ನಾಯು ಬೆಳೆಸಲು';

  @override
  String get aimBothNote =>
      'ತೂಕ ಅಷ್ಟೇ ಇರುತ್ತದೆ, ಆದರೆ ಕೊಬ್ಬು ಕಡಿಮೆ, ಸ್ನಾಯು ಹೆಚ್ಚು. ಹೊಸದಾಗಿ ಶುರು ಮಾಡುವವರಿಗೆ ಮತ್ತು ದೇಹದಲ್ಲಿ ಕೊಬ್ಬು ಹೆಚ್ಚಿರುವವರಿಗೆ ಇದು ಅತ್ಯುತ್ತಮವಾಗಿ ಕೆಲಸ ಮಾಡುತ್ತದೆ.';

  @override
  String get paceGentle => 'ನಿಧಾನ';

  @override
  String get paceSteady => 'ಮಧ್ಯಮ';

  @override
  String get paceFast => 'ವೇಗ';

  @override
  String loseAbout(String weight, String percent) {
    return 'ವಾರಕ್ಕೆ ಸುಮಾರು $weight ಇಳಿಯುತ್ತದೆ. ನೀವು ಬಹುಶಃ ಬಳಸುವುದಕ್ಕಿಂತ $percent% ಕಡಿಮೆ ಶಕ್ತಿಯೊಂದಿಗೆ.';
  }

  @override
  String gainAbout(String weight, String percent) {
    return 'ವಾರಕ್ಕೆ ಸುಮಾರು $weight ಹೆಚ್ಚುತ್ತದೆ. ನೀವು ಬಹುಶಃ ಬಳಸುವುದಕ್ಕಿಂತ $percent% ಹೆಚ್ಚು ಶಕ್ತಿಯೊಂದಿಗೆ.';
  }

  @override
  String get gainFastNote =>
      'ವೇಗವಾಗಿ ತೂಕ ಹೆಚ್ಚಿಸಿಕೊಂಡರೆ ಹೆಚ್ಚಾಗಿ ಕೊಬ್ಬೇ ಸೇರುತ್ತದೆ ಎಂದು ಒಂದು ಸಣ್ಣ ಅಧ್ಯಯನ ಸೂಚಿಸುತ್ತದೆ. ಅನೇಕರಿಗೆ “ನಿಧಾನ” ಸಾಕು.';

  @override
  String get bodyFat => 'ದೇಹದ ಕೊಬ್ಬು';

  @override
  String bodyFatEstimated(String percent) {
    return 'ಸುಮಾರು $percent%, ಅಂದಾಜು';
  }

  @override
  String bodyFatTape(String percent) {
    return 'ಸುಮಾರು $percent%, ಟೇಪ್‌ನಿಂದ ಅಳೆದದ್ದು';
  }

  @override
  String bodyFatOwn(String percent) {
    return '$percent%, ನೀವು ಕೊಟ್ಟ ಸಂಖ್ಯೆ';
  }

  @override
  String bodyFatDrawn(String percent) {
    return 'ಸುಮಾರು $percent%, ಚಿತ್ರ ನೋಡಿ';
  }

  @override
  String get fromEstimate => 'ಅಂದಾಜು';

  @override
  String get fromTape => 'ಅಳತೆ ಟೇಪ್';

  @override
  String get fromDrawing => 'ಚಿತ್ರ';

  @override
  String get bodyFatWhy =>
      'ಕೊಬ್ಬನ್ನು ಬಿಟ್ಟು ಉಳಿದ ನಿಮ್ಮ ತೂಕದಿಂದ ಗುರಿಯ ಪ್ರೋಟೀನ್ ಲೆಕ್ಕ ಹಾಕಲಾಗುತ್ತದೆ.';

  @override
  String get bodyFatEstimateNote =>
      'ನಿಮ್ಮ ಎತ್ತರ, ತೂಕ, ವಯಸ್ಸು ಮತ್ತು ಲಿಂಗದಿಂದ ಲೆಕ್ಕ ಹಾಕಲಾಗಿದೆ. ಈ ಸೂತ್ರವನ್ನು ಯುರೋಪಿನ ಜನರನ್ನು ಆಧರಿಸಿ ಮಾಡಲಾಗಿದೆ, ಭಾರತೀಯರಿಗೆ ಇದು ಅನೇಕ ಸಲ ನಿಜಕ್ಕಿಂತ ಕಡಿಮೆ ತೋರಿಸುತ್ತದೆ. ಅಳತೆ ಟೇಪ್ ಇದಕ್ಕಿಂತ ಉತ್ತಮ.';

  @override
  String get tapeHelp =>
      'ಕುತ್ತಿಗೆ: ಧ್ವನಿಪೆಟ್ಟಿಗೆಯ ಸ್ವಲ್ಪವೇ ಕೆಳಗೆ. ಸೊಂಟ: ಗಂಡಸರಿಗೆ ಹೊಕ್ಕುಳಿನ ಬಳಿ, ಹೆಂಗಸರಿಗೆ ಅತ್ಯಂತ ಕಿರಿದಾದ ಜಾಗದಲ್ಲಿ. ನಿತಂಬ: ಅತ್ಯಂತ ಅಗಲವಾದ ಜಾಗದಲ್ಲಿ. ಟೇಪ್ ಅನ್ನು ಸಮವಾಗಿ ಹಿಡಿಯಿರಿ, ಆದರೆ ಬಿಗಿ ಮಾಡಬೇಡಿ.';

  @override
  String get tapeWrong =>
      'ಈ ಸಂಖ್ಯೆಗಳು ಒಂದಕ್ಕೊಂದು ಹೊಂದುತ್ತಿಲ್ಲ. ದಯವಿಟ್ಟು ಇನ್ನೊಮ್ಮೆ ಅಳೆಯಿರಿ.';

  @override
  String get bodyFatOwnNote =>
      'ಸ್ಕ್ಯಾನ್ ಅಥವಾ ತೂಕದ ಯಂತ್ರದಿಂದ ಸಿಕ್ಕಿದ್ದು. ಮನೆಯಲ್ಲಿರುವ ಯಂತ್ರಗಳಲ್ಲಿ ಹಲವು ಶೇಕಡಾ ಅಂಶಗಳಷ್ಟು ವ್ಯತ್ಯಾಸ ಇರಬಹುದು.';

  @override
  String get drawingNote =>
      'ನಿಮ್ಮನ್ನು ಹೆಚ್ಚು ಹೋಲುವ ಚಿತ್ರವನ್ನು ಆರಿಸಿ. ಇದು ಸ್ಥೂಲ ಊಹೆ ಮಾತ್ರ.';

  @override
  String bodyDrawing(String percent) {
    return 'ಸುಮಾರು $percent% ಕೊಬ್ಬಿರುವ ದೇಹದ ರೇಖಾಚಿತ್ರ';
  }

  @override
  String useBodyFat(String percent) {
    return '$percent% ಬಳಸಿ';
  }

  @override
  String get waist => 'ಸೊಂಟ';

  @override
  String get neck => 'ಕುತ್ತಿಗೆ';

  @override
  String get hips => 'ನಿತಂಬ';

  @override
  String get unitPercent => 'ಶೇಕಡಾ';

  @override
  String get editMacros => 'ಪ್ರೋಟೀನ್, ಕಾರ್ಬ್ಸ್, ಕೊಬ್ಬು';

  @override
  String macroPart(String percent, String grams, String unit) {
    return 'ಶಕ್ತಿಯ $percent%\nಪ್ರತಿ $unit ತೂಕಕ್ಕೆ $grams g';
  }

  @override
  String macroPartShort(String percent) {
    return 'ಶಕ್ತಿಯ $percent%';
  }

  @override
  String energyStays(String kcal) {
    return 'ದಿನದ ಒಟ್ಟು $kcal kcal ಆಗಿಯೇ ಉಳಿಯುತ್ತದೆ. ಒಂದು ಪ್ರಮಾಣ ಬದಲಾದಾಗ, ಅದಕ್ಕೆ ತಕ್ಕಂತೆ ಇನ್ನೊಂದು ಬದಲಾಗುತ್ತದೆ.';
  }

  @override
  String get backToSuggested => 'ಸಲಹೆಗೆ ಹಿಂತಿರುಗಿ';

  @override
  String get noteProteinLow =>
      'ಹೆಚ್ಚಿನ ವಯಸ್ಕರಿಗೆ ಬೇಕಾಗುವುದಕ್ಕಿಂತ ಈ ಪ್ರೋಟೀನ್ ಕಡಿಮೆ.';

  @override
  String get noteProteinHigh =>
      'ಹೆಚ್ಚಿನವರಿಗೆ, ಇದಕ್ಕಿಂತ ಹೆಚ್ಚು ಪ್ರೋಟೀನ್‌ನಿಂದ ಹೆಚ್ಚುವರಿ ಪ್ರಯೋಜನ ಏನೂ ಇಲ್ಲ.';

  @override
  String get noteFatLow =>
      'ಶಕ್ತಿಯ 20% ಗಿಂತ ಕಡಿಮೆ ಕೊಬ್ಬಿನಿಂದ ಬಂದರೆ, ದೇಹಕ್ಕೆ ಅಗತ್ಯ ಕೊಬ್ಬುಗಳು ಮತ್ತು ವಿಟಮಿನ್‌ಗಳು ಸಿಗದೇ ಹೋಗಬಹುದು.';

  @override
  String get noteFatHigh =>
      'ಇಷ್ಟು ಕೊಬ್ಬು ಇದ್ದರೆ ಕಾರ್ಬ್ಸ್‌ಗೆ ಜಾಗ ಕಡಿಮೆಯಾಗುತ್ತದೆ. ಟ್ರೈನಿಂಗ್‌ಗೆ ಮತ್ತು ದಿನನಿತ್ಯದ ಬದುಕಿಗೆ ಶಕ್ತಿ ಕೊಡುವುದು ಕಾರ್ಬ್ಸ್.';

  @override
  String get goalTapMacro => 'ಪ್ರಮಾಣ ಬದಲಿಸಲು ಅದರ ಮೇಲೆ ಟ್ಯಾಪ್ ಮಾಡಿ.';

  @override
  String get goalLifterProtein =>
      'ನೀವು ವೇಟ್ ಟ್ರೈನಿಂಗ್ ಮಾಡುವುದರಿಂದ ಪ್ರೋಟೀನ್ ಹೆಚ್ಚು. ಪ್ರಮಾಣ ಬದಲಿಸಲು ಅದರ ಮೇಲೆ ಟ್ಯಾಪ್ ಮಾಡಿ.';

  @override
  String get goalOwnMacros =>
      'ಈ ಪ್ರಮಾಣಗಳನ್ನು ನೀವು ಬದಲಿಸಿದ್ದೀರಿ. ಮತ್ತೆ ಬದಲಿಸಲು ಒಂದರ ಮೇಲೆ ಟ್ಯಾಪ್ ಮಾಡಿ.';

  @override
  String get goalAskDoctor =>
      'ಮೂತ್ರಪಿಂಡದ (ಕಿಡ್ನಿ) ಕಾಯಿಲೆ ಅಥವಾ ಮಧುಮೇಹ ಇದ್ದರೆ, ಹೆಚ್ಚು ಪ್ರೋಟೀನ್ ತಿನ್ನುವ ಅಥವಾ ಕಾರ್ಬ್ಸ್ ಬದಲಿಸುವ ಮೊದಲು ವೈದ್ಯರನ್ನು ಕೇಳಿ.';

  @override
  String get warnLean =>
      'ನಿಮ್ಮ ದೇಹದಲ್ಲಿ ಈಗಾಗಲೇ ಕೊಬ್ಬು ಕಡಿಮೆ ಇದೆ. ಇನ್ನಷ್ಟು ಇಳಿಸಿದರೆ ಸ್ನಾಯು ಮತ್ತು ಆರೋಗ್ಯವನ್ನು ಕಳೆದುಕೊಳ್ಳಬಹುದು.';

  @override
  String get moreCarbs => 'ಟ್ರೈನಿಂಗ್ ದಿನಗಳಲ್ಲಿ ಹೆಚ್ಚು ಕಾರ್ಬ್ಸ್';

  @override
  String moreCarbsNote(String training, String rest) {
    return 'ಟ್ರೈನಿಂಗ್ ದಿನಗಳಲ್ಲಿ $training kcal, ಉಳಿದ ದಿನಗಳಲ್ಲಿ $rest kcal';
  }

  @override
  String get trainingDaysName => 'ಟ್ರೈನಿಂಗ್ ದಿನಗಳು';

  @override
  String get unitAWeek => 'ವಾರಕ್ಕೆ';

  @override
  String get workout => 'ವರ್ಕೌಟ್';

  @override
  String workoutGoOn(String name) {
    return 'ಮುಂದುವರಿಸಿ: $name';
  }

  @override
  String workoutToday(String name) {
    return 'ಇಂದು: $name';
  }

  @override
  String setsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ಸೆಟ್',
      one: '$n ಸೆಟ್',
    );
    return '$_temp0';
  }

  @override
  String minutesShort(String n) {
    return '$n ನಿಮಿಷ';
  }

  @override
  String get workoutRunning => 'ನಡೆಯುತ್ತಿದೆ';

  @override
  String get startWorkout => 'ಶುರು ಮಾಡಿ';

  @override
  String get continueWorkout => 'ಮುಂದುವರಿಸಿ';

  @override
  String get finishWorkout => 'ವರ್ಕೌಟ್ ಮುಗಿಸಿ';

  @override
  String get repeatLast => 'ಕಳೆದ ಬಾರಿಯದನ್ನೇ ಮತ್ತೆ ಮಾಡಿ';

  @override
  String get emptyWorkout => 'ಪ್ಲಾನ್ ಇಲ್ಲದ ವರ್ಕೌಟ್';

  @override
  String get emptyWorkoutNote => 'ಮಾಡುತ್ತಾ ವ್ಯಾಯಾಮಗಳನ್ನು ಆರಿಸಿ';

  @override
  String get nextWorkout => 'ನಿಮ್ಮ ಪ್ಲಾನ್‌ನಲ್ಲಿ ಮುಂದಿನದು';

  @override
  String get otherWorkouts => 'ಅಥವಾ ಬೇರೆಯದು';

  @override
  String get plans => 'ಪ್ಲಾನ್‌ಗಳು';

  @override
  String get plansNote =>
      'ಪ್ಲಾನ್ ಅನುಸರಿಸಲು ಅದರ ಮೇಲೆ ಟ್ಯಾಪ್ ಮಾಡಿ. ಪ್ರತಿಯೊಂದನ್ನೂ ನೀವು ಬದಲಿಸಬಹುದು.';

  @override
  String get planFullBody => 'ಫುಲ್ ಬಾಡಿ';

  @override
  String get planFullBodyNote =>
      'ವಾರಕ್ಕೆ 3 ದಿನ, ಜಿಮ್‌ನಲ್ಲಿ. ಹೊಸಬರಿಗೆ ಒಳ್ಳೆಯ ಆರಂಭ.';

  @override
  String get planUpperLower => 'ಅಪ್ಪರ್ ಮತ್ತು ಲೋವರ್ ಬಾಡಿ';

  @override
  String get planUpperLowerNote =>
      'ವಾರಕ್ಕೆ 4 ದಿನ, ಜಿಮ್‌ನಲ್ಲಿ. ಕೆಲವು ತಿಂಗಳಿಂದ ಟ್ರೈನಿಂಗ್ ಮಾಡುತ್ತಿರುವವರಿಗೆ.';

  @override
  String get planPushPull => 'ಪುಶ್, ಪುಲ್, ಕಾಲುಗಳು';

  @override
  String get planPushPullNote =>
      'ವಾರಕ್ಕೆ 6 ದಿನ, ಜಿಮ್‌ನಲ್ಲಿ. ಅನುಭವ ಮತ್ತು ಸಮಯ ಇರುವವರಿಗೆ.';

  @override
  String get planHome => 'ಮನೆಯಲ್ಲಿ';

  @override
  String get planHomeNote =>
      'ವಾರಕ್ಕೆ 3 ದಿನ, ನಿಮ್ಮದೇ ದೇಹದ ತೂಕ, ಒಂದು ಬ್ಯಾಗ್ ಮತ್ತು ಒಂದು ಕುರ್ಚಿಯೊಂದಿಗೆ.';

  @override
  String get ownPlan => 'ನನ್ನದೇ ಪ್ಲಾನ್';

  @override
  String get ownPlanNote => 'ಪ್ರತಿ ವ್ಯಾಯಾಮವನ್ನೂ ನೀವೇ ಆರಿಸಿ';

  @override
  String get sessionUpper => 'ಅಪ್ಪರ್ ಬಾಡಿ';

  @override
  String get sessionLower => 'ಲೋವರ್ ಬಾಡಿ';

  @override
  String get sessionPush => 'ಪುಶ್';

  @override
  String get sessionPull => 'ಪುಲ್';

  @override
  String get sessionLegs => 'ಕಾಲುಗಳು';

  @override
  String planFollowed(String name) {
    return 'ಈಗ ನೀವು ಅನುಸರಿಸುತ್ತಿರುವುದು: $name';
  }

  @override
  String get planStopped => 'ಈಗ ನೀವು ಯಾವ ಪ್ಲಾನ್ ಅನ್ನೂ ಅನುಸರಿಸುತ್ತಿಲ್ಲ';

  @override
  String get planDeleted => 'ಪ್ಲಾನ್ ಅಳಿಸಲಾಗಿದೆ';

  @override
  String get deletePlan => 'ಪ್ಲಾನ್ ಅಳಿಸಿ';

  @override
  String get copyPlan => 'ಪ್ಲಾನ್ ನಕಲಿಸಿ';

  @override
  String copyName(String name) {
    return '$name (ನಕಲು)';
  }

  @override
  String editPlan(String name) {
    return '$name ಬದಲಿಸಿ';
  }

  @override
  String get planName => 'ಹೆಸರು';

  @override
  String get workoutName => 'ಹೆಸರು';

  @override
  String get addWorkout => 'ವರ್ಕೌಟ್ ಸೇರಿಸಿ';

  @override
  String get removeWorkout => 'ಈ ವರ್ಕೌಟ್ ತೆಗೆಯಿರಿ';

  @override
  String get workoutRemoved => 'ವರ್ಕೌಟ್ ತೆಗೆಯಲಾಗಿದೆ';

  @override
  String get addExercise => 'ವ್ಯಾಯಾಮ ಸೇರಿಸಿ';

  @override
  String get exercises => 'ವ್ಯಾಯಾಮಗಳು';

  @override
  String get searchExercise => 'ವ್ಯಾಯಾಮಗಳನ್ನು ಹುಡುಕಿ';

  @override
  String get noEquipment => 'ಸಲಕರಣೆ ಬೇಡ';

  @override
  String ownExercise(String name) {
    return '“$name” ಸೇರಿಸಿ';
  }

  @override
  String get ownExerciseNote => 'ನಿಮ್ಮದೇ ವ್ಯಾಯಾಮವಾಗಿ';

  @override
  String get ownExerciseMuscle => 'ಇದು ಯಾವ ಸ್ನಾಯುವಿಗೆ?';

  @override
  String get ownExerciseKind => 'ನೀವು ಏನನ್ನು ಬರೆದುಕೊಳ್ಳುತ್ತೀರಿ?';

  @override
  String get kindLoad => 'ತೂಕ';

  @override
  String get kindBody => 'ಎಷ್ಟು ಬಾರಿ';

  @override
  String get kindHold => 'ಸೆಕೆಂಡ್';

  @override
  String get kindCardio => 'ನಿಮಿಷ';

  @override
  String get muscleChest => 'ಎದೆ';

  @override
  String get muscleBack => 'ಬೆನ್ನು';

  @override
  String get muscleShoulders => 'ಭುಜಗಳು';

  @override
  String get muscleBiceps => 'ಬೈಸೆಪ್ಸ್';

  @override
  String get muscleTriceps => 'ಟ್ರೈಸೆಪ್ಸ್';

  @override
  String get muscleQuads => 'ತೊಡೆಯ ಮುಂಭಾಗ';

  @override
  String get muscleHamstrings => 'ತೊಡೆಯ ಹಿಂಭಾಗ';

  @override
  String get muscleGlutes => 'ನಿತಂಬ';

  @override
  String get muscleCalves => 'ಮೀನಖಂಡ';

  @override
  String get muscleCore => 'ಕೋರ್';

  @override
  String get muscleCardio => 'ಕಾರ್ಡಿಯೋ';

  @override
  String muscleAlso(String main, String others) {
    return '$main, ಸಹಾಯಕ್ಕೆ $others';
  }

  @override
  String repsShort(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ಬಾರಿ',
      one: '$n ಬಾರಿ',
    );
    return '$_temp0';
  }

  @override
  String secondsShort(String n) {
    return '$n ಸೆಕೆಂಡ್';
  }

  @override
  String extraWeightShort(String weight) {
    return '+$weight';
  }

  @override
  String get extraWeight => 'ಹೆಚ್ಚುವರಿ ತೂಕ';

  @override
  String setNumber(String n) {
    return 'ಸೆಟ್ $n';
  }

  @override
  String rangeReps(String low, String high) {
    return '$low ರಿಂದ $high ಬಾರಿ';
  }

  @override
  String rangeSeconds(String low, String high) {
    return '$low ರಿಂದ $high ಸೆಕೆಂಡ್';
  }

  @override
  String rangeMinutes(String low, String high) {
    return '$low ರಿಂದ $high ನಿಮಿಷ';
  }

  @override
  String get heavierNote =>
      'ಕಳೆದ ಸಲ ಪ್ರತಿ ಸೆಟ್‌ನಲ್ಲೂ ಅಷ್ಟೂ ಬಾರಿ ಪೂರ್ತಿಯಾಗಿ ಮಾಡಿದಿರಿ. ಇಂದು ತೂಕ ಸ್ವಲ್ಪ ಹೆಚ್ಚು.';

  @override
  String get addSet => 'ಸೆಟ್ ಸೇರಿಸಿ';

  @override
  String get deleteSet => 'ಈ ಸೆಟ್ ಅಳಿಸಿ';

  @override
  String get setDeleted => 'ಸೆಟ್ ಅಳಿಸಲಾಗಿದೆ';

  @override
  String exerciseRemoved(String name) {
    return '$name ತೆಗೆಯಲಾಗಿದೆ';
  }

  @override
  String removeExercise(String name) {
    return '$name ತೆಗೆಯಿರಿ';
  }

  @override
  String setDone(String n, String name, String amount) {
    return '$name, ಸೆಟ್ $n, $amount';
  }

  @override
  String changeSet(String n, String name) {
    return '$name, ಸೆಟ್ $n ಬದಲಿಸಿ';
  }

  @override
  String workoutSaved(String sets) {
    return 'ವರ್ಕೌಟ್ ಉಳಿಸಲಾಗಿದೆ: $sets';
  }

  @override
  String get workoutNothing => 'ಯಾವ ಸೆಟ್ ಕೂಡ ಮಾಡಿಲ್ಲ, ಆದ್ದರಿಂದ ಏನನ್ನೂ ಉಳಿಸಿಲ್ಲ';

  @override
  String get workoutDeleted => 'ವರ್ಕೌಟ್ ಅಳಿಸಲಾಗಿದೆ';

  @override
  String get deleteWorkout => 'ವರ್ಕೌಟ್ ಅಳಿಸಿ';

  @override
  String get workoutNotInGoal =>
      'ಟ್ರೈನಿಂಗ್‌ನಲ್ಲಿ ಖರ್ಚಾಗುವ ಶಕ್ತಿಯನ್ನು ನೀವು ತಿನ್ನಬಹುದಾದ ಆಹಾರಕ್ಕೆ ಸೇರಿಸುವುದಿಲ್ಲ. ನಿಮ್ಮ ಟ್ರೈನಿಂಗ್ ದಿನಗಳಿಗೆ ನಿಮ್ಮ ದಿನದ ಗುರಿಯಲ್ಲೇ ಜಾಗವಿದೆ.';

  @override
  String get workoutCare =>
      'ನೋವಾದರೆ ನಿಲ್ಲಿಸಿ. ಕಾಯಿಲೆ ಅಥವಾ ಗಾಯ ಇದ್ದರೆ, ಅಥವಾ ಗರ್ಭಾವಸ್ಥೆಯಲ್ಲಿ, ಶುರು ಮಾಡುವ ಮೊದಲು ವೈದ್ಯರನ್ನು ಕೇಳಿ.';

  @override
  String get workoutNoExercises => 'ಮೊದಲ ವ್ಯಾಯಾಮ ಸೇರಿಸಿ';

  @override
  String get sets => 'ಸೆಟ್';

  @override
  String get least => 'ಕನಿಷ್ಠ';

  @override
  String get most => 'ಗರಿಷ್ಠ';

  @override
  String get workoutFailed => 'ನಿಮ್ಮ ವರ್ಕೌಟ್‌ಗಳು ಲೋಡ್ ಆಗಲಿಲ್ಲ.';

  @override
  String get workoutGone => 'ಈ ವರ್ಕೌಟ್ ಈಗ ಇಲ್ಲ.';

  @override
  String get trainingTitle => 'ಟ್ರೈನಿಂಗ್';

  @override
  String trainingCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ವರ್ಕೌಟ್‌ಗಳು',
      one: '$n ವರ್ಕೌಟ್',
    );
    return '$_temp0';
  }

  @override
  String get setsPerWeek => 'ವಾರದಲ್ಲಿ ಪ್ರತಿ ಸ್ನಾಯುವಿಗೆ ಸೆಟ್';

  @override
  String setsRangeNote(String low, String high) {
    return 'ಎರಡು ಗೆರೆಗಳು $low ರಿಂದ $high ಸೆಟ್ ತೋರಿಸುತ್ತವೆ, ಇದು ನಿಮಗೆ ಒಳ್ಳೆಯ ಪ್ರಮಾಣ. ಸಹಾಯ ಮಾತ್ರ ಮಾಡುವ ಸ್ನಾಯುವಿಗೆ ಅರ್ಧ ಎಂದು ಲೆಕ್ಕ.';
  }

  @override
  String muscleSets(String muscle, String sets) {
    return '$muscle: ವಾರಕ್ಕೆ $sets ಸೆಟ್';
  }

  @override
  String get progress => 'ಪ್ರಗತಿ';

  @override
  String progressLoad(String unit) {
    return 'ಒಂದೇ ಬಾರಿ ಎತ್ತಬಹುದಾದ ಗರಿಷ್ಠ ತೂಕ, ಅಂದಾಜು, $unit ನಲ್ಲಿ';
  }

  @override
  String get progressReps => 'ಒಂದು ಸೆಟ್‌ನಲ್ಲಿ ಅತಿ ಹೆಚ್ಚು ಬಾರಿ ಮಾಡಿದ್ದು';

  @override
  String get progressSeconds => 'ಅತಿ ಹೆಚ್ಚು ಹೊತ್ತಿನ ಸೆಟ್, ಸೆಕೆಂಡ್‌ಗಳಲ್ಲಿ';

  @override
  String get progressMinutes => 'ಅತಿ ಹೆಚ್ಚು ಹೊತ್ತು ಮಾಡಿದ್ದು, ನಿಮಿಷಗಳಲ್ಲಿ';

  @override
  String get progressSoon =>
      'ಈ ವ್ಯಾಯಾಮ ಇರುವ ಎರಡನೇ ವರ್ಕೌಟ್ ನಂತರ ಗೆರೆ ಶುರುವಾಗುತ್ತದೆ.';

  @override
  String get chooseExercise => 'ವ್ಯಾಯಾಮ';

  @override
  String progressWords(String n, String low, String high) {
    return '$n ವರ್ಕೌಟ್‌ಗಳು, $low ರಿಂದ $high ವರೆಗೆ';
  }

  @override
  String get weightMissing => 'ತೂಕ ಸೇರಿಸಿ';

  @override
  String get checkIn => 'ಪ್ರಗತಿ ಪರಿಶೀಲನೆ';

  @override
  String checkInFrom(String day) {
    return 'ನಿಮ್ಮ ಮುಂದಿನ ಪ್ರಗತಿ ಪರಿಶೀಲನೆ: $day.';
  }

  @override
  String checkInNeeds(String days, String first, String second) {
    return 'ಎರಡು ವಾರಕ್ಕೊಮ್ಮೆ, ನಿಮ್ಮ ಗುರಿ ಕೆಲಸ ಮಾಡುತ್ತಿದೆಯೇ ಎಂದು CaloLens ಪರಿಶೀಲಿಸಬಹುದು. ಅದಕ್ಕೆ ಕಳೆದ 14 ದಿನಗಳಲ್ಲಿ 10 ದಿನಗಳ ಊಟ (ಈಗ $days) ಮತ್ತು ಪ್ರತಿ ವಾರ 4 ದಿನ ಬೆಳಿಗ್ಗೆ ನೋಡಿದ ನಿಮ್ಮ ತೂಕ (ಈಗ $first ಮತ್ತು $second) ಬೇಕು.';
  }

  @override
  String get checkInKeep => 'ಹೀಗೇ ಮುಂದುವರಿಸಿ';

  @override
  String get checkInLess => 'ಸ್ವಲ್ಪ ಕಡಿಮೆ ತಿನ್ನಿ';

  @override
  String get checkInMore => 'ಸ್ವಲ್ಪ ಹೆಚ್ಚು ತಿನ್ನಿ';

  @override
  String get checkInMove => 'ಸ್ವಲ್ಪ ಹೆಚ್ಚು ಓಡಾಡಿ';

  @override
  String get checkInMeet => 'ಮೊದಲು ನಿಮ್ಮ ಗುರಿಯ ಪ್ರಕಾರ ತಿನ್ನಿ';

  @override
  String get checkInNumbers => 'ನಿಮ್ಮ ಕಳೆದ ಎರಡು ವಾರ';

  @override
  String checkInDown(String weight) {
    return 'ಒಂದು ವಾರದಲ್ಲಿ ನಿಮ್ಮ ಸರಾಸರಿ ತೂಕ $weight ಇಳಿದಿದೆ.';
  }

  @override
  String checkInUp(String weight) {
    return 'ಒಂದು ವಾರದಲ್ಲಿ ನಿಮ್ಮ ಸರಾಸರಿ ತೂಕ $weight ಹೆಚ್ಚಾಗಿದೆ.';
  }

  @override
  String get checkInSame => 'ನಿಮ್ಮ ಸರಾಸರಿ ತೂಕ ಹಾಗೇ ಇದೆ.';

  @override
  String checkInWaist(String length) {
    return 'ನಿಮ್ಮ ಸೊಂಟದ ಸುತ್ತಳತೆ $length ಕಡಿಮೆಯಾಗಿದೆ.';
  }

  @override
  String get checkInWhyKeep =>
      'ಅದು ನಿಮ್ಮ ಗುರಿಗೆ ಹೊಂದುತ್ತದೆ, ಆದ್ದರಿಂದ ಏನನ್ನೂ ಬದಲಿಸಬೇಕಿಲ್ಲ.';

  @override
  String get checkInWhyStuck =>
      'ನೀವು ನಿಮ್ಮ ಗುರಿಯ ಪ್ರಕಾರವೇ ತಿಂದಿದ್ದೀರಿ, ಆದರೆ ಅದರಿಂದ ತೂಕ ಅಷ್ಟಾಗಿ ಇಳಿಯುತ್ತಿಲ್ಲ. ಪ್ರೋಟೀನ್ ಹಾಗೇ ಇರುತ್ತದೆ, ಕಾರ್ಬ್ಸ್ ಮತ್ತು ಕೊಬ್ಬು ಸ್ವಲ್ಪ ಕಡಿಮೆಯಾಗುತ್ತವೆ.';

  @override
  String get checkInWhyGain =>
      'ಅದು ಸ್ನಾಯು ಬೆಳೆಯಬಲ್ಲ ವೇಗಕ್ಕಿಂತ ಹೆಚ್ಚು. ಪ್ರೋಟೀನ್ ಹಾಗೇ ಇರುತ್ತದೆ, ಕಾರ್ಬ್ಸ್ ಮತ್ತು ಕೊಬ್ಬು ಸ್ವಲ್ಪ ಕಡಿಮೆಯಾಗುತ್ತವೆ.';

  @override
  String get checkInWhyKeepLess =>
      'ನೀವು ಸುಮಾರು ಇಷ್ಟೇ ತೂಕ ಕಾಯ್ದುಕೊಳ್ಳಲು ಬಯಸುತ್ತೀರಿ. ಪ್ರೋಟೀನ್ ಹಾಗೇ ಇರುತ್ತದೆ, ಕಾರ್ಬ್ಸ್ ಮತ್ತು ಕೊಬ್ಬು ಸ್ವಲ್ಪ ಕಡಿಮೆಯಾಗುತ್ತವೆ.';

  @override
  String get checkInWhyFast =>
      'ಅದು ಎಷ್ಟು ವೇಗವಾಗಿದೆ ಎಂದರೆ, ನೀವು ಸ್ನಾಯುವನ್ನೂ ಕಳೆದುಕೊಳ್ಳಬಹುದು. ಸ್ವಲ್ಪ ಹೆಚ್ಚು ಆಹಾರ ಸ್ನಾಯುವನ್ನು ಉಳಿಸಿಕೊಳ್ಳಲು ಸಹಾಯ ಮಾಡುತ್ತದೆ.';

  @override
  String get checkInWhySlow =>
      'ಸ್ನಾಯು ಚೆನ್ನಾಗಿ ಬೆಳೆಯಲು ಈ ವೇಗ ಸಾಲದು. ಸ್ವಲ್ಪ ಹೆಚ್ಚು ಆಹಾರ ಸಹಾಯ ಮಾಡುತ್ತದೆ.';

  @override
  String get checkInWhyMove =>
      'ನಿಮ್ಮ ಗುರಿ ಈಗಾಗಲೇ ಸುರಕ್ಷಿತವಾದ ಅತಿ ಕಡಿಮೆ ಪ್ರಮಾಣದಲ್ಲಿದೆ. ದಿನಕ್ಕೆ ಸುಮಾರು 2,000 ಹೆಜ್ಜೆ ಹೆಚ್ಚು ನಡೆಯಲು, ಅಥವಾ ವಾರಕ್ಕೆ ಎರಡು ಬಾರಿ 30 ನಿಮಿಷ ಆರಾಮವಾಗಿ ನಡೆಯಲು ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String checkInWhyMeet(String eaten, String goal) {
    return 'ನೀವು ದಿನಕ್ಕೆ $eaten kcal ತಿಂದಿದ್ದೀರಿ, ನಿಮ್ಮ ಗುರಿ $goal kcal. ಗುರಿಯನ್ನು ಬದಲಿಸುವ ಮೊದಲು, ಎರಡು ವಾರ ಅದಕ್ಕೆ ಇನ್ನಷ್ಟು ಹತ್ತಿರವಾಗಲು ಪ್ರಯತ್ನಿಸಿ.';
  }

  @override
  String get checkInAverage => 'ಸರಾಸರಿ ತೂಕ';

  @override
  String checkInWeights(String before, String after) {
    return '$before, ನಂತರ $after';
  }

  @override
  String get checkInEaten => 'ನೀವು ದಿನಕ್ಕೆ ತಿಂದದ್ದು';

  @override
  String get checkInUses => 'ನಿಮ್ಮ ದೇಹ ದಿನಕ್ಕೆ ಬಳಸುವುದು, ಸುಮಾರು';

  @override
  String checkInSet(String kcal) {
    return 'ಗುರಿಯನ್ನು $kcal kcal ಮಾಡಿ';
  }

  @override
  String get checkInStay => 'ನನ್ನ ಗುರಿ ಹಾಗೇ ಇರಲಿ';

  @override
  String get checkInNote =>
      'ನೀವು ದಾಖಲಿಸಿದ ಮಾಹಿತಿಯಿಂದ ಈ ಫೋನ್‌ನಲ್ಲೇ ಲೆಕ್ಕ ಹಾಕಲಾಗಿದೆ. ಇದು ಅಂದಾಜು, ವೈದ್ಯಕೀಯ ಸಲಹೆಯಲ್ಲ.';

  @override
  String get waistAdd => 'ನಿಮ್ಮ ಸೊಂಟದ ಅಳತೆ ಸೇರಿಸಿ';

  @override
  String get waistNote =>
      'ಗಂಡಸರಿಗೆ ಹೊಕ್ಕುಳಿನ ಬಳಿ, ಹೆಂಗಸರಿಗೆ ಅತ್ಯಂತ ಕಿರಿದಾದ ಜಾಗದಲ್ಲಿ. ಬೆಳಿಗ್ಗೆ, ತಿಂಗಳಿಗೆ ಒಂದು ಅಥವಾ ಎರಡು ಬಾರಿ.';

  @override
  String waistSaved(String length) {
    return 'ಸೊಂಟದ ಅಳತೆ ಉಳಿಸಲಾಗಿದೆ: $length';
  }

  @override
  String waistOn(String length, String day) {
    return '$length, $day';
  }

  @override
  String learnedKcal(String kcal) {
    return 'ನಿಮ್ಮ ಪ್ರಗತಿ ಪರಿಶೀಲನೆಗಳಲ್ಲಿ ಕಂಡುಬಂದ, ದಿನಕ್ಕೆ $kcal kcal ಇದರಲ್ಲಿ ಸೇರಿದೆ.';
  }

  @override
  String get guides => 'ಮಾರ್ಗದರ್ಶಿಗಳು';

  @override
  String get guide => 'ಮಾರ್ಗದರ್ಶಿ';

  @override
  String get guidesIntro =>
      'ಆಹಾರ ಮತ್ತು ಟ್ರೈನಿಂಗ್ ಬಗ್ಗೆ ಚಿಕ್ಕ ಲೇಖನಗಳು, ಅವುಗಳಿಗೆ ಆಧಾರವಾದ ಅಧ್ಯಯನಗಳೊಂದಿಗೆ.';

  @override
  String guideMinutes(String n) {
    return 'ಓದಲು $n ನಿಮಿಷ';
  }

  @override
  String get guideStudies => 'ಇದಕ್ಕೆ ಆಧಾರವಾದ ಅಧ್ಯಯನಗಳು';

  @override
  String get guideNext => 'ಮುಂದಿನದು';

  @override
  String get guideBoth => 'ಕೊಬ್ಬು ಇಳಿಸಿ, ಸ್ನಾಯು ಬೆಳೆಸುವುದು';

  @override
  String get guideCalories => 'ಕ್ಯಾಲೊರಿಗಳು ಹೇಗೆ ಕೆಲಸ ಮಾಡುತ್ತವೆ';

  @override
  String get guideProtein => 'ಭಾರತೀಯ ಆಹಾರದಿಂದ ಪ್ರೋಟೀನ್';

  @override
  String get guideCarbsFat => 'ಕಾರ್ಬ್ಸ್ ಮತ್ತು ಕೊಬ್ಬು';

  @override
  String get guideAround => 'ವರ್ಕೌಟ್‌ಗೆ ಮೊದಲು ಮತ್ತು ನಂತರದ ಆಹಾರ';

  @override
  String get guideTraining => 'ಟ್ರೈನಿಂಗ್ ಮಾಡುವುದು ಹೇಗೆ';

  @override
  String get guideCardio => 'ಕಾರ್ಡಿಯೋ ಮತ್ತು ಹೆಜ್ಜೆಗಳು';

  @override
  String get guideSleep => 'ನಿದ್ರೆ ಮತ್ತು ಒತ್ತಡ';

  @override
  String get guideSupplements => 'ಸಪ್ಲಿಮೆಂಟ್‌ಗಳು';

  @override
  String get guideProgress => 'ಪ್ರಗತಿ ಅಳೆಯುವುದು';

  @override
  String get guidesNote => 'ಆಹಾರ, ಟ್ರೈನಿಂಗ್, ನಿದ್ರೆ ಮತ್ತು ಇನ್ನಷ್ಟು';

  @override
  String get foodPictures => 'ಆಹಾರಗಳ ಚಿತ್ರಗಳನ್ನು ಡೌನ್‌ಲೋಡ್ ಮಾಡಿ';

  @override
  String get foodPicturesNote =>
      'ಚಿಕ್ಕ ಚಿತ್ರಗಳು ಒಟ್ಟಿಗೆ ಬರುತ್ತವೆ, ಆದ್ದರಿಂದ ನೀವು ಏನು ತಿನ್ನುತ್ತೀರಿ ಎಂದು ಯಾರಿಗೂ ತಿಳಿಯುವುದಿಲ್ಲ. ನೀವು ಒಂದು ಆಹಾರವನ್ನು ತೆರೆದಾಗ ಅದರ ದೊಡ್ಡ ಚಿತ್ರ ಲೋಡ್ ಆಗುತ್ತದೆ.';

  @override
  String pictureBy(String author, String licence) {
    return 'ಫೋಟೋ: $author, $licence';
  }

  @override
  String get pictureCredits => 'ಆಹಾರದ ಫೋಟೋಗಳನ್ನು ತೆಗೆದವರು';

  @override
  String get pictureCreditsIntro =>
      'ಈ ಚಿತ್ರಗಳು Wikimedia Commons ನ ಸ್ವಯಂಸೇವಕರಿಂದ ಬಂದಿವೆ. ಅವುಗಳನ್ನು ಚಿಕ್ಕದಾಗಿಸಲಾಗಿದೆ, ಕೆಲವುಗಳ ಅಂಚುಗಳನ್ನು ಕತ್ತರಿಸಲಾಗಿದೆ. ಪರವಾನಗಿ ನೋಡಲು ಒಂದರ ಮೇಲೆ ಟ್ಯಾಪ್ ಮಾಡಿ.';

  @override
  String get leavesFood => 'ನೀವು ಯಾವ ಆಹಾರದ ಚಿತ್ರ ತೆರೆಯುತ್ತೀರಿ ಎಂಬುದು';

  @override
  String get foodDatabase => 'ಆಹಾರ ಡೇಟಾಬೇಸ್';

  @override
  String get foodDatabaseNote =>
      'ಎಲ್ಲಾ ಆಹಾರಗಳು, ಅವುಗಳ ಸಂಖ್ಯೆಗಳು ಮತ್ತು ಚಿತ್ರಗಳು';

  @override
  String get allFoods => 'ಎಲ್ಲಾ ಆಹಾರಗಳು';

  @override
  String foodCount(int count, String shown) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$shown ಆಹಾರಗಳು',
      one: '$count ಆಹಾರ',
    );
    return '$_temp0';
  }

  @override
  String get foodSources => 'ಡೇಟಾ ಮೂಲಗಳು';

  @override
  String get foodSourcesNote =>
      'ಒಂದೇ ಆಹಾರ ಎರಡು ಮೂಲಗಳಲ್ಲಿ ಇದ್ದರೆ, ಈ ಪಟ್ಟಿಯಲ್ಲಿ ಮೇಲಿರುವ ಮೂಲದ ಆಹಾರವನ್ನು ಹುಡುಕಾಟ ತೋರಿಸುತ್ತದೆ. ನೀವು ದಾಖಲಿಸಿದ ಊಟಗಳು ಹಾಗೇ ಇರುತ್ತವೆ.';

  @override
  String get yourFoods => 'ನಿಮ್ಮ ಆಹಾರಗಳು';

  @override
  String get yourFoodsNote => 'ಯಾವಾಗಲೂ ಆನ್, ಯಾವಾಗಲೂ ಮೊದಲು';

  @override
  String get indianDishes => 'ಭಾರತೀಯ ಖಾದ್ಯಗಳು';

  @override
  String get packagedFoods => 'ಪ್ಯಾಕೆಟ್ ಆಹಾರಗಳು';

  @override
  String get sourceUsdaLong => 'USDA ಆಹಾರ ಡೇಟಾ';

  @override
  String moveUp(String name) {
    return '$name ಮೇಲಕ್ಕೆ ಸರಿಸಿ';
  }

  @override
  String moveDown(String name) {
    return '$name ಕೆಳಕ್ಕೆ ಸರಿಸಿ';
  }

  @override
  String get pictures => 'ಚಿತ್ರಗಳು';

  @override
  String get picturesAll => 'ಎಲ್ಲಾ ಚಿತ್ರಗಳನ್ನು ಈ ಫೋನ್‌ನಲ್ಲಿ ಇಟ್ಟುಕೊಳ್ಳಿ';

  @override
  String picturesAllNote(String mb) {
    return '$mb MB, Wi-Fi ಬಳಸುವುದು ಒಳ್ಳೆಯದು. ಹೊಸವು ತಾವಾಗಿಯೇ ಬರುತ್ತವೆ.';
  }

  @override
  String picturesComing(String here, String total) {
    return '$total ಚಿತ್ರಗಳಲ್ಲಿ $here ಬಂದಿವೆ';
  }

  @override
  String picturesHere(String total, String mb) {
    return 'ಎಲ್ಲಾ $total ಚಿತ್ರಗಳು ಬಂದಿವೆ, $mb MB';
  }

  @override
  String get picturesStopped =>
      'ಡೌನ್‌ಲೋಡ್ ನಿಂತಿತು. ನಿಮ್ಮ ಇಂಟರ್ನೆಟ್ ಸಂಪರ್ಕ ಪರಿಶೀಲಿಸಿ, ನಂತರ ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get picturesLook => 'ಹೊಸ ಚಿತ್ರಗಳಿವೆಯೇ ನೋಡಿ';

  @override
  String get picturesFresh => 'ಹೊಸ ಚಿತ್ರಗಳು ಬಂದಿವೆ';

  @override
  String get picturesSame => 'ನಿಮ್ಮಲ್ಲಿ ಅತಿ ಹೊಸ ಚಿತ್ರಗಳೇ ಇವೆ';

  @override
  String get picturesFailed =>
      'ಚಿತ್ರಗಳು ಲೋಡ್ ಆಗಲಿಲ್ಲ. ನಿಮ್ಮ ಇಂಟರ್ನೆಟ್ ಸಂಪರ್ಕ ಪರಿಶೀಲಿಸಿ.';

  @override
  String get picturesDelete => 'ದೊಡ್ಡ ಚಿತ್ರಗಳನ್ನು ಅಳಿಸಿ';

  @override
  String get picturesDeleted => 'ದೊಡ್ಡ ಚಿತ್ರಗಳನ್ನು ಅಳಿಸಲಾಗಿದೆ';

  @override
  String get nutrientsShown => 'ತೋರಿಸಬೇಕಾದ ಪೋಷಕಾಂಶಗಳು';

  @override
  String get nutrientsShownNote =>
      'ಪ್ರೋಟೀನ್, ಕಾರ್ಬ್ಸ್ ಮತ್ತು ಕೊಬ್ಬಿನ ಜೊತೆಗೆ. ಹಲವು ಆಹಾರಗಳಿಗೆ ಇವುಗಳಲ್ಲಿ ಕೆಲವುಗಳ ಡೇಟಾ ಇಲ್ಲ.';

  @override
  String get sugar => 'ಸಕ್ಕರೆ';

  @override
  String get satFat => 'ಸ್ಯಾಚುರೇಟೆಡ್ ಕೊಬ್ಬು';

  @override
  String get sodium => 'ಸೋಡಿಯಂ';

  @override
  String get filter => 'ಫಿಲ್ಟರ್';

  @override
  String get filterAll => 'ಎಲ್ಲಾ';

  @override
  String get filterEdited => 'ತಿದ್ದಿದ್ದು';

  @override
  String get filterHidden => 'ಮರೆಮಾಡಿದ್ದು';

  @override
  String filtersOn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಫಿಲ್ಟರ್‌ಗಳು',
      one: '$count ಫಿಲ್ಟರ್',
    );
    return '$_temp0';
  }

  @override
  String get filterClear => 'ಫಿಲ್ಟರ್‌ಗಳನ್ನು ತೆಗೆಯಿರಿ';

  @override
  String filterShow(int count, String shown) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$shown ಆಹಾರಗಳನ್ನು ತೋರಿಸಿ',
      one: '$count ಆಹಾರ ತೋರಿಸಿ',
      zero: 'ಆಹಾರಗಳಿಲ್ಲ',
    );
    return '$_temp0';
  }

  @override
  String get foodKind => 'ಆಹಾರದ ಬಗೆ';

  @override
  String get foodSource => 'ಡೇಟಾ ಮೂಲ';

  @override
  String get foodOrder => 'ಕ್ರಮ';

  @override
  String get orderName => 'ಹೆಸರು';

  @override
  String get orderKcal => 'ಹೆಚ್ಚು ಕ್ಯಾಲೊರಿ';

  @override
  String get orderProtein => 'ಹೆಚ್ಚು ಪ್ರೋಟೀನ್';

  @override
  String get kindFlatbread => 'ರೊಟ್ಟಿ, ದೋಸೆ';

  @override
  String get kindBread => 'ಬ್ರೆಡ್';

  @override
  String get kindGrain => 'ಅನ್ನ, ಧಾನ್ಯಗಳು';

  @override
  String get kindCurry => 'ದಾಲ್, ಕರಿ';

  @override
  String get kindMeat => 'ಮಾಂಸ';

  @override
  String get kindFish => 'ಮೀನು';

  @override
  String get kindEgg => 'ಮೊಟ್ಟೆ';

  @override
  String get kindDairy => 'ಹಾಲು, ಮೊಸರು';

  @override
  String get kindVegetable => 'ತರಕಾರಿಗಳು';

  @override
  String get kindFruit => 'ಹಣ್ಣುಗಳು';

  @override
  String get kindNut => 'ನಟ್ಸ್, ಬೀಜಗಳು';

  @override
  String get kindSweet => 'ಸಿಹಿತಿಂಡಿ';

  @override
  String get kindSnack => 'ಸ್ನ್ಯಾಕ್ಸ್';

  @override
  String get kindFastFood => 'ಫಾಸ್ಟ್ ಫುಡ್';

  @override
  String get kindHotDrink => 'ಚಹಾ, ಕಾಫಿ';

  @override
  String get kindDrink => 'ತಂಪು ಪಾನೀಯ';

  @override
  String get kindFat => 'ಎಣ್ಣೆ, ತುಪ್ಪ';

  @override
  String get kindOther => 'ಇತರೆ';

  @override
  String get noFoodsHere => 'ಇಲ್ಲಿ ಏನೂ ಇಲ್ಲ';

  @override
  String get noFoodsYours => 'ನೀವೇ ಸೇರಿಸುವ ಆಹಾರಗಳು ಇಲ್ಲಿ ಇರುತ್ತವೆ.';

  @override
  String get noFoodsEdited =>
      'ಸಂಖ್ಯೆಗಳು, ಹೆಸರು ಅಥವಾ ಚಿತ್ರ ಬದಲಿಸಲು, ಯಾವುದಾದರೂ ಆಹಾರ ತೆರೆದು “ಆಹಾರ ತಿದ್ದಿ” ಮೇಲೆ ಟ್ಯಾಪ್ ಮಾಡಿ.';

  @override
  String get noFoodsFavourites =>
      'ಆಹಾರದ ನಕ್ಷತ್ರದ ಮೇಲೆ ಟ್ಯಾಪ್ ಮಾಡಿದರೆ, ಅದು ಇಲ್ಲಿ ಸಿಗುತ್ತದೆ.';

  @override
  String get noFoodsHidden =>
      'ನೀವು ಮರೆಮಾಡುವ ಆಹಾರಗಳು ಯಾವ ಪಟ್ಟಿಯಲ್ಲೂ ಹುಡುಕಾಟದಲ್ಲೂ ಕಾಣುವುದಿಲ್ಲ, ಇಲ್ಲಿ ಇರುತ್ತವೆ.';

  @override
  String get noFoodsFilter =>
      'ಹೊಂದುವ ಆಹಾರ ಯಾವುದೂ ಇಲ್ಲ. ಫಿಲ್ಟರ್‌ಗಳನ್ನು ಕಡಿಮೆ ಮಾಡಿ ಅಥವಾ ಬೇರೆ ಪದ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get noData => 'ಡೇಟಾ ಇಲ್ಲ';

  @override
  String get hideFood => 'ಮರೆಮಾಡಿ';

  @override
  String get unhideFood => 'ಮತ್ತೆ ತೋರಿಸಿ';

  @override
  String get foodHidden => 'ಮರೆಮಾಡಲಾಗಿದೆ. ದಾಖಲಿಸಿದ ಊಟಗಳು ಹಾಗೇ ಇರುತ್ತವೆ.';

  @override
  String get foodShown => 'ಆಹಾರ ಮತ್ತೆ ಕಾಣಿಸುತ್ತದೆ';

  @override
  String get addToMeal => 'ಊಟಕ್ಕೆ ಸೇರಿಸಿ';

  @override
  String get backToOriginal => 'ಮೂಲ ರೂಪಕ್ಕೆ ಮರಳಿಸಿ';

  @override
  String get originalBack => 'ಮೂಲ ರೂಪ ಮರಳಿ ಬಂದಿದೆ';

  @override
  String get similarFood => 'ಇದೇ ರೀತಿಯ ಆಹಾರ';

  @override
  String updateOldMeals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಹಳೆಯ ಊಟಗಳಲ್ಲಿ ಬೇರೆ ಸಂಖ್ಯೆಗಳಿವೆ.',
      one: '$count ಹಳೆಯ ಊಟದಲ್ಲಿ ಬೇರೆ ಸಂಖ್ಯೆಗಳಿವೆ.',
    );
    return '$_temp0';
  }

  @override
  String get updateOldMealsYes => 'ಅಪ್‌ಡೇಟ್ ಮಾಡಿ';

  @override
  String oldMealsUpdated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಊಟಗಳು ಅಪ್‌ಡೇಟ್ ಆಗಿವೆ',
      one: '$count ಊಟ ಅಪ್‌ಡೇಟ್ ಆಗಿದೆ',
    );
    return '$_temp0';
  }

  @override
  String get picture => 'ಚಿತ್ರ';

  @override
  String get pictureTake => 'ಫೋಟೋ ತೆಗೆಯಿರಿ';

  @override
  String get pictureChoose => 'ಆ್ಯಪ್‌ನಿಂದ ಆರಿಸಿ';

  @override
  String get pictureNone => 'ಚಿತ್ರ ಬೇಡ';

  @override
  String get pictureUsual => 'ಸಾಮಾನ್ಯ ಚಿತ್ರ';

  @override
  String get pictureYours => 'ನಿಮ್ಮ ಫೋಟೋ';

  @override
  String get searchPictures => 'ಚಿತ್ರಗಳನ್ನು ಹುಡುಕಿ';

  @override
  String get searchPackaged => 'ಪ್ಯಾಕೆಟ್ ಆಹಾರಗಳನ್ನು ಆನ್‌ಲೈನ್‌ನಲ್ಲಿ ಹುಡುಕಿ';

  @override
  String get searchPackagedNote =>
      'ಈ ಪದವನ್ನು ಮಾತ್ರ Open Food Facts ಗೆ ಕಳುಹಿಸುತ್ತದೆ';

  @override
  String packagedNone(String query) {
    return '“$query” ಗಾಗಿ ಪೂರ್ಣ ಮಾಹಿತಿಯಿರುವ ಉತ್ಪನ್ನ ಯಾವುದೂ Open Food Facts ನಲ್ಲಿ ಇಲ್ಲ.';
  }

  @override
  String get packagedBusy =>
      'Open Food Facts ಗೆ ಈಗ ತುಂಬಾ ಹುಡುಕಾಟಗಳು ಬರುತ್ತಿವೆ. ಒಂದು ನಿಮಿಷ ಕಾದು ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get ukBody =>
      'ಹಲವು ಆಹಾರಗಳ ಡೇಟಾ ಯುಕೆ ಸರ್ಕಾರ ಪ್ರಕಟಿಸಿದ McCance and Widdowson’s Composition of Foods ನಿಂದ ಬಂದಿದೆ. ಇದರಲ್ಲಿ Open Government Licence v3.0 ಅಡಿಯಲ್ಲಿ ಪರವಾನಗಿ ನೀಡಲಾದ ಸಾರ್ವಜನಿಕ ವಲಯದ ಮಾಹಿತಿ ಇದೆ. ಯುಕೆ ಈ ಆ್ಯಪ್ ಅನ್ನು ಅನುಮೋದಿಸುವುದಿಲ್ಲ. ಇದರ ಕಾರ್ಬ್ಸ್‌ನಲ್ಲಿ ನಾರಿನಂಶ ಸೇರಿಲ್ಲ, USDA ಕಾರ್ಬ್ಸ್‌ನಲ್ಲಿ ಅದು ಸೇರಿದೆ.';

  @override
  String howToDo(String name) {
    return '$name ಮಾಡುವ ವಿಧಾನ';
  }

  @override
  String figureOf(String name, String muscles) {
    return '$name ಚಿತ್ರ. $muscles.';
  }

  @override
  String get worksMost => 'ಹೆಚ್ಚು ಕೆಲಸ ಮಾಡುವುದು';

  @override
  String get helps => 'ಸಹಾಯ';

  @override
  String get youNeed => 'ಬೇಕಾಗಿರುವುದು';

  @override
  String get gearDumbbell => 'ಡಂಬೆಲ್';

  @override
  String get gearBarbell => 'ಬಾರ್‌ಬೆಲ್';

  @override
  String get gearMachine => 'ಯಂತ್ರ ಅಥವಾ ಕೇಬಲ್';

  @override
  String get stopFigure => 'ಚಲನೆ ನಿಲ್ಲಿಸಿ';

  @override
  String get playFigure => 'ಚಲನೆ ತೋರಿಸಿ';

  @override
  String get figureStart => 'ಆರಂಭ';

  @override
  String get figureEnd => 'ಕೊನೆ';

  @override
  String get tipsUnchecked =>
      'ಚಿತ್ರ ಮತ್ತು ಸಲಹೆಗಳನ್ನು CaloLens ತಯಾರಿಸಿದೆ. ಯಾವ ತರಬೇತುದಾರರೂ ಇವನ್ನು ಇನ್ನೂ ಪರಿಶೀಲಿಸಿಲ್ಲ.';

  @override
  String get tipsInEnglish =>
      'ಸಲಹೆಗಳು ಸದ್ಯಕ್ಕೆ ಇಂಗ್ಲಿಷ್ ಮತ್ತು ಹಿಂದಿಯಲ್ಲಿ ಮಾತ್ರ ಇವೆ.';

  @override
  String get logScan => 'ಸ್ಕ್ಯಾನ್';

  @override
  String get scanTitle => 'ಪ್ಯಾಕೆಟ್ ಸ್ಕ್ಯಾನ್ ಮಾಡಿ';

  @override
  String get scanPoint => 'ಬಾರ್‌ಕೋಡ್ ಅಥವಾ ಪೋಷಕಾಂಶ ಪಟ್ಟಿ';

  @override
  String get scanPointTable => 'ಪೋಷಕಾಂಶ ಪಟ್ಟಿಯ ಕಡೆಗೆ ಹಿಡಿಯಿರಿ';

  @override
  String get scanReading => 'ಪಟ್ಟಿ ಓದಲಾಗುತ್ತಿದೆ, ಫೋನ್ ಅಲುಗಾಡಿಸಬೇಡಿ';

  @override
  String get scanReadingPhoto => 'ಫೋಟೋ ಓದಲಾಗುತ್ತಿದೆ';

  @override
  String get scanReadTable => 'ಬದಲಿಗೆ ಪಟ್ಟಿಯನ್ನು ಸ್ಕ್ಯಾನ್ ಮಾಡಿ';

  @override
  String get scanNowTable => 'ಈಗ ಪೋಷಕಾಂಶ ಪಟ್ಟಿ';

  @override
  String get scanNotFound =>
      'Open Food Facts ನಲ್ಲಿ ಈ ಬಾರ್‌ಕೋಡ್ ಇನ್ನೂ ಇಲ್ಲ. ಕ್ಯಾಮೆರಾವನ್ನು ಪೋಷಕಾಂಶ ಪಟ್ಟಿಯ ಕಡೆಗೆ ಹಿಡಿಯಿರಿ. ನಂತರ ಈ ಆಹಾರ ನಿಮ್ಮ ಪಟ್ಟಿಯಲ್ಲಿ ಇರುತ್ತದೆ, ಮತ್ತೆ ಬಳಸಬಹುದು.';

  @override
  String get scanNoValues =>
      'Open Food Facts ನಲ್ಲಿ ಈ ಉತ್ಪನ್ನ ಇದೆ, ಆದರೆ ಅದರ ಪೋಷಕಾಂಶ ಮೌಲ್ಯಗಳು ಇಲ್ಲ ಅಥವಾ ತಪ್ಪಾಗಿವೆ. ಕ್ಯಾಮೆರಾವನ್ನು ಪ್ಯಾಕೆಟ್ ಮೇಲಿನ ಪೋಷಕಾಂಶ ಪಟ್ಟಿಯ ಕಡೆಗೆ ಹಿಡಿಯಿರಿ.';

  @override
  String get scanTableOffline =>
      'ಅಥವಾ ಕ್ಯಾಮೆರಾವನ್ನು ಪೋಷಕಾಂಶ ಪಟ್ಟಿಯ ಕಡೆಗೆ ಹಿಡಿಯಿರಿ. ಇದು ಇಂಟರ್ನೆಟ್ ಇಲ್ಲದೆಯೂ ಕೆಲಸ ಮಾಡುತ್ತದೆ.';

  @override
  String get scanType => 'ಮೌಲ್ಯಗಳನ್ನು ಟೈಪ್ ಮಾಡಿ';

  @override
  String get scanUnclear => 'ಪಟ್ಟಿಯನ್ನು ಓದುವುದು ಕಷ್ಟವಾಗಿದೆ';

  @override
  String get scanUnclearTip =>
      'ಫೋನ್ ಅನ್ನು ಹತ್ತಿರ, ನೇರವಾಗಿ ಹಿಡಿಯಿರಿ. ಪ್ಯಾಕೆಟ್ ಮೇಲೆ ಬೆಳಕು ಹೊಳೆಯದಂತೆ ನೋಡಿಕೊಳ್ಳಿ.';

  @override
  String scanMissing(String names) {
    return 'ಸಿಗಲಿಲ್ಲ: $names.';
  }

  @override
  String get scanNoTable => 'ಪೋಷಕಾಂಶ ಪಟ್ಟಿ ಸಿಗಲಿಲ್ಲ';

  @override
  String get scanNoTableTip =>
      'ಇಡೀ ಪಟ್ಟಿ ಫೋಟೋದಲ್ಲಿ ಸ್ಪಷ್ಟವಾಗಿ ಕಾಣಬೇಕು, ಇಂಗ್ಲಿಷ್‌ನಲ್ಲಿ ಇರಬೇಕು.';

  @override
  String scanReadWith(String provider) {
    return '$provider ಮೂಲಕ ಓದಿಸಿ';
  }

  @override
  String scanAsking(String provider) {
    return '$provider ಪಟ್ಟಿಯನ್ನು ಓದುತ್ತಿದೆ';
  }

  @override
  String get scanTableRead => 'ಪಟ್ಟಿಯನ್ನು ಓದಲಾಗಿದೆ';

  @override
  String get scanNumber => 'ಅಥವಾ ಬಾರ್‌ಕೋಡ್ ಟೈಪ್ ಮಾಡಿ';

  @override
  String get scanAgain => 'ಮತ್ತೆ ಸ್ಕ್ಯಾನ್ ಮಾಡಿ';

  @override
  String get scanTableOpen => 'ಸಂಖ್ಯೆಗಳನ್ನು ಪರಿಶೀಲಿಸಲು ಟ್ಯಾಪ್ ಮಾಡಿ.';

  @override
  String get scanPrivacy =>
      'ಪಟ್ಟಿಗಳನ್ನು ಈ ಫೋನ್‌ನಲ್ಲೇ ಓದಲಾಗುತ್ತದೆ. Open Food Facts ಗೆ ಬಾರ್‌ಕೋಡ್ ಸಂಖ್ಯೆಯನ್ನು ಮಾತ್ರ ಕಳುಹಿಸಲಾಗುತ್ತದೆ. ಅದರ ಡೇಟಾ ಸ್ವಯಂಸೇವಕರಿಂದ ಬರುತ್ತದೆ, ಆದ್ದರಿಂದ ಲೇಬಲ್ ಜೊತೆ ಹೋಲಿಸಿ ನೋಡಿ.';

  @override
  String get scanRowNote => 'ಪೋಷಕಾಂಶ ಪಟ್ಟಿಯಿಂದ ಈ ಫಾರ್ಮ್ ತುಂಬುತ್ತದೆ';

  @override
  String get labelPhoto => 'ಪೋಷಕಾಂಶ ಪಟ್ಟಿ';

  @override
  String get labelPhotoOpen => 'ಪೋಷಕಾಂಶ ಪಟ್ಟಿಯ ಫೋಟೋ, ತೆರೆಯಿರಿ';

  @override
  String get labelCompare => 'ಸಂಖ್ಯೆಗಳನ್ನು ಫೋಟೋ ಜೊತೆ ಹೋಲಿಸಿ ನೋಡಿ.';

  @override
  String labelDoubts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ಫೋಟೋ ಜೊತೆ ಹೋಲಿಸಿ ನೋಡಿ. $count ಸಂಖ್ಯೆಗಳನ್ನು ಪರಿಶೀಲಿಸಬೇಕು.',
      one: 'ಫೋಟೋ ಜೊತೆ ಹೋಲಿಸಿ ನೋಡಿ. 1 ಸಂಖ್ಯೆಯನ್ನು ಪರಿಶೀಲಿಸಬೇಕು.',
    );
    return '$_temp0';
  }

  @override
  String get labelCheck => 'ಪರಿಶೀಲಿಸಿ';

  @override
  String get labelNotRead => 'ಓದಲು ಆಗಲಿಲ್ಲ. ಟೈಪ್ ಮಾಡಿ.';

  @override
  String get hundredMl => '100 ml';

  @override
  String get frontPhoto => 'ಮುಂಭಾಗದ ಫೋಟೋ';

  @override
  String get frontNoName =>
      'ಹೆಸರನ್ನು ಓದಲು ಆಗಲಿಲ್ಲ. ಈ ಫೋಟೋ ಈಗ ಈ ಆಹಾರದ ಚಿತ್ರವಾಗಿದೆ.';

  @override
  String get units => 'ಅಳತೆಯ ಘಟಕಗಳು';

  @override
  String get unitsMetric => 'ಮೆಟ್ರಿಕ್';

  @override
  String get unitsUs => 'ಅಮೆರಿಕನ್';

  @override
  String get lockBackup => 'ಪಾಸ್‌ವರ್ಡ್‌ನಿಂದ ಲಾಕ್ ಮಾಡಿ';

  @override
  String get lockBackupOn => 'ಪಾಸ್‌ವರ್ಡ್ ಗೊತ್ತಿರುವವರು ಮಾತ್ರ ಫೈಲ್ ತೆರೆಯಬಹುದು.';

  @override
  String get lockBackupOff => 'ಫೈಲ್ ಯಾರ ಬಳಿ ಇದೆಯೋ ಅವರು ಅದನ್ನು ಓದಬಹುದು.';

  @override
  String get backupPhotos => 'ಊಟದ ಫೋಟೋಗಳನ್ನು ಸೇರಿಸಿ';

  @override
  String backupPhotosNote(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಫೋಟೋಗಳು, ಸುಮಾರು $size',
      one: '1 ಫೋಟೋ, ಸುಮಾರು $size',
    );
    return '$_temp0';
  }

  @override
  String get backupNoPhotos => 'ಇನ್ನೂ ಊಟದ ಯಾವ ಫೋಟೋವನ್ನೂ ಉಳಿಸಿಲ್ಲ';

  @override
  String get backupSaving => 'ಉಳಿಸಲಾಗುತ್ತಿದೆ';

  @override
  String backupSavedOpen(String file) {
    return '$file\nಇದನ್ನು ಸುರಕ್ಷಿತ ಜಾಗದಲ್ಲಿ ಇಡಿ. ಇದು ಯಾರ ಬಳಿ ಇದೆಯೋ ಅವರು ಓದಬಹುದು.';
  }

  @override
  String photosRestored(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಫೋಟೋಗಳು ಮತ್ತೆ ತಮ್ಮ ಊಟದ ಜೊತೆ ಸೇರಿವೆ.',
      one: '1 ಫೋಟೋ ಮತ್ತೆ ತನ್ನ ಊಟದ ಜೊತೆ ಸೇರಿದೆ.',
    );
    return '$_temp0';
  }

  @override
  String get startSkip => 'ಬಿಟ್ಟುಬಿಡಿ';

  @override
  String get startNext => 'ಮುಂದೆ';

  @override
  String get startNotNow => 'ಈಗ ಬೇಡ';

  @override
  String get startLater => 'ನಂತರ';

  @override
  String startPageOf(int n, int all) {
    return '$all ಪುಟಗಳಲ್ಲಿ $n';
  }

  @override
  String get startSkipped =>
      'ನಿಮ್ಮ ಉತ್ತರಗಳನ್ನು ಉಳಿಸಲಾಗಿದೆ. ಸೆಟ್ಟಿಂಗ್ಸ್‌ನಲ್ಲಿ ಯಾವಾಗ ಬೇಕಾದರೂ ಮುಂದುವರಿಸಬಹುದು.';

  @override
  String get typeNumber => 'ಟೈಪ್ ಮಾಡಲು ಟ್ಯಾಪ್ ಮಾಡಿ';

  @override
  String get startHello => 'ನಮಸ್ಕಾರ.';

  @override
  String get startHelloNote =>
      'ನಾವು ಮೂರು ಚುಕ್ಕೆಗಳು, ನಮ್ಮ ಬಳಿ ಕೆಲವು ಪ್ರಶ್ನೆಗಳಿವೆ. ಪ್ರತಿ ಉತ್ತರವನ್ನೂ ನಂತರ ಬದಲಿಸಬಹುದು.';

  @override
  String get startHaveBackup => 'ನನ್ನ ಬಳಿ ಬ್ಯಾಕಪ್ ಇದೆ';

  @override
  String get startPlate => 'ನಿಮ್ಮ ತಟ್ಟೆಯಲ್ಲಿ ಏನಿದೆ?';

  @override
  String get startPlateNote =>
      'ಕೆಲವು ತಿನಿಸುಗಳನ್ನು ಟ್ಯಾಪ್ ಮಾಡಿ. ಚಹಾ ಕೂಡ ಲೆಕ್ಕಕ್ಕೆ ಬರುತ್ತದೆ. ಕ್ಷಮಿಸಿ.';

  @override
  String startPlateAdd(String food, String kcal) {
    return 'ತಟ್ಟೆಗೆ ಹಾಕಿ: $food, $kcal kcal';
  }

  @override
  String get startPlateOff => 'ಕೊನೆಯದನ್ನು ತೆಗೆಯಿರಿ';

  @override
  String get startAte => 'ನಾನು ಇದನ್ನು ನಿಜವಾಗಿ ತಿಂದೆ';

  @override
  String get startPlaying => 'ಸುಮ್ಮನೆ ಆಡಿದೆ';

  @override
  String get startAteSaved => 'ಇದು ನಿಮ್ಮ ಡೈರಿಯಲ್ಲಿದೆ.';

  @override
  String get startKitchen => 'ಯಾವ ಅಡುಗೆ ಮನೆಯೂಟದಂತೆ ಅನಿಸುತ್ತದೆ?';

  @override
  String get startKitchenNote =>
      'ನಿಮ್ಮ ಊಟವನ್ನು ಗುರುತಿಸಲು ಇದು ಸಹಾಯ ಮಾಡುತ್ತದೆ. ಬೇರೆ ಅಡುಗೆಗಳನ್ನೂ ತಿನ್ನಬಹುದು.';

  @override
  String get startBothKitchens => 'ಎರಡೂ';

  @override
  String get startAge => 'ನಿಮ್ಮ ವಯಸ್ಸು ಎಷ್ಟು?';

  @override
  String get startAgeNote => 'ಕೇಕ್ ಬರೀ ಅಲಂಕಾರಕ್ಕೆ.';

  @override
  String get startYoung =>
      'ಕ್ಯಾಲೊರಿ ಲೆಕ್ಕಾಚಾರ ವಯಸ್ಕರಿಗೆ ಮಾತ್ರ, ಹಾಗಾಗಿ ಆ ಪ್ರಶ್ನೆಗಳನ್ನು ಬಿಡುತ್ತೇವೆ. ಉಳಿದೆಲ್ಲವೂ ನಿಮಗೂ ಉಪಯೋಗವಾಗುತ್ತದೆ.';

  @override
  String get startHeight => 'ನಿಮ್ಮ ಎತ್ತರ ಎಷ್ಟು?';

  @override
  String get startHeightNote => 'ಕ್ಷಣಕ್ಷಣಕ್ಕೂ ಎತ್ತರ ಹೆಚ್ಚುತ್ತಿದೆ.';

  @override
  String get startWeight => 'ನಿಮ್ಮ ತೂಕ ಎಷ್ಟು?';

  @override
  String get startWeightNote => 'ಶುರು ಮಾಡಲು ಒಂದು ಸಂಖ್ಯೆ, ಅಷ್ಟೇ.';

  @override
  String get startFat => 'ದೇಹದ ಕೊಬ್ಬು ಎಷ್ಟು?';

  @override
  String get startFatNote =>
      'ಅಂದಾಜು ಸಂಖ್ಯೆ ಸಾಕು. ಸರಿಯಾದ ಪ್ರೋಟೀನ್ ಪ್ರಮಾಣ ತಿಳಿಯಲು ಇದು ಸಹಾಯ ಮಾಡುತ್ತದೆ.';

  @override
  String get startFatEstimate => 'ನನಗಾಗಿ ಅಂದಾಜಿಸಿ';

  @override
  String get startFatChoose => 'ಆರಿಸಿ ಅಥವಾ ಅಳೆಯಿರಿ';

  @override
  String get startMove => 'ನೀವು ಎಷ್ಟು ಓಡಾಡುತ್ತೀರಿ?';

  @override
  String get startTraining => 'ನೀವು ವೇಟ್ ಟ್ರೈನಿಂಗ್ ಮಾಡುತ್ತೀರಾ?';

  @override
  String get startTrainingNote => 'ತರಕಾರಿ ಚೀಲಗಳು ಲೆಕ್ಕಕ್ಕಿಲ್ಲ. ಸದ್ಯಕ್ಕೆ.';

  @override
  String startTrainingDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'ವಾರಕ್ಕೆ $days ದಿನ',
      zero: 'ಸದ್ಯಕ್ಕೆ ಇಲ್ಲ',
    );
    return '$_temp0';
  }

  @override
  String get startPlan => 'ವರ್ಕೌಟ್ ಪ್ಲಾನ್ ಬೇಕೇ?';

  @override
  String get startPlanNote => 'ಯಾವ ದಿನ ಏನು ಮಾಡಬೇಕೆಂದು ಇದು ಹೇಳುತ್ತದೆ.';

  @override
  String get startPlanFits => 'ನಿಮ್ಮ ದಿನಗಳಿಗೆ ಹೊಂದುತ್ತದೆ';

  @override
  String get startPlanTake => 'ಈ ಪ್ಲಾನ್ ಅನುಸರಿಸಿ';

  @override
  String get startNoPlan => 'ಪ್ಲಾನ್ ಬೇಡ';

  @override
  String get startAim => 'ನಿಮಗೆ ಏನು ಬೇಕು?';

  @override
  String get startOwnNumber => 'ನನ್ನದೇ ಸಂಖ್ಯೆ ಇದೆ';

  @override
  String get startCalculate => 'ನನಗಾಗಿ ಲೆಕ್ಕ ಹಾಕಿ';

  @override
  String get startOwnNote => 'ಸಾಮಾನ್ಯ ದಿನದಲ್ಲಿ ನೀವು ತಿನ್ನಬಯಸುವ ಕ್ಯಾಲೊರಿಗಳು.';

  @override
  String get startGoal => 'ನಿಮ್ಮ ದಿನ ಒಂದೇ ಸಂಖ್ಯೆಯಲ್ಲಿ';

  @override
  String get startApp => 'ನಿಮಗೆ ಬೇಕಾದಂತೆ ಬದಲಿಸಿ';

  @override
  String get startAppNote => 'ಮೂರು ಸ್ವಿಚ್‌ಗಳು, ಚುಕ್ಕೆಗೊಂದು.';

  @override
  String get startLock => 'ಬ್ಯಾಕಪ್ ಫೈಲ್‌ಗಳನ್ನು ಲಾಕ್ ಮಾಡಿ';

  @override
  String get startAi => 'ಹೇಳಿ ಅಥವಾ ಫೋಟೋ ತೆಗೆಯಿರಿ';

  @override
  String get startAiNote =>
      'ಒಂದು ವಾಕ್ಯ ಅಥವಾ ಫೋಟೋ ಊಟವಾಗಿ ದಾಖಲಾಗುತ್ತದೆ. ಅದಕ್ಕೆ ಒಂದು AI ಸೇವೆಯ ಕೀ ಬೇಕು. ನೀವು ಕಳುಹಿಸಿದ್ದು ಮಾತ್ರ ಅದಕ್ಕೆ ಸಿಗುತ್ತದೆ.';

  @override
  String get startAiConnect => 'ಸಂಪರ್ಕಿಸಿ';

  @override
  String startAiConnected(String name) {
    return '$name ಸಂಪರ್ಕಗೊಂಡಿದೆ.';
  }

  @override
  String get startReady => 'ಎಲ್ಲವೂ ಸಿದ್ಧ.';

  @override
  String get startReadyNote =>
      'ಚುಕ್ಕೆಗಳು ಈಗ ಸ್ವಲ್ಪ ನಿದ್ದೆ ಮಾಡಬೇಕು. ನೀವು ಶುರು ಮಾಡಬಹುದು.';

  @override
  String get startNoGoal =>
      'ಇನ್ನೂ ಗುರಿ ಇಲ್ಲ. ಅದನ್ನು ಸೆಟ್ಟಿಂಗ್ಸ್‌ನಲ್ಲಿ ಹೊಂದಿಸಬಹುದು.';

  @override
  String get startAgain => 'ಆರಂಭವನ್ನು ಮತ್ತೆ ನೋಡಿ';

  @override
  String get startAgainNote =>
      'ನಿಮ್ಮ ಉತ್ತರಗಳು ತುಂಬಿರುತ್ತವೆ, ನಿಮ್ಮ ಊಟಗಳು ಹಾಗೆಯೇ ಇರುತ್ತವೆ.';

  @override
  String get logHoldTip =>
      'ಸಲಹೆ: “ದಾಖಲಿಸಿ” ಬಟನ್ ಒತ್ತಿ ಹಿಡಿದು ಮೇಲಕ್ಕೆ ಸರಿಸಿದರೆ ಬೇಗ ಆರಿಸಬಹುದು.';

  @override
  String get notifications => 'ನೋಟಿಫಿಕೇಶನ್‌ಗಳು';

  @override
  String get notificationsOff => 'ಎಲ್ಲವೂ ಆಫ್ ಆಗಿವೆ';

  @override
  String get notificationsNote => 'ಊಟ, ವರ್ಕೌಟ್, ತೂಕ ಮತ್ತು ಬ್ಯಾಕಪ್';

  @override
  String get notificationsIntro =>
      'ರಿಮೈಂಡರ್‌ಗಳು ಈ ಫೋನ್‌ನಲ್ಲೇ ತಯಾರಾಗುತ್ತವೆ. ನೀವು ತಿಂದದ್ದನ್ನು ಅಥವಾ ನಿಮ್ಮ ತೂಕವನ್ನು ಅವು ಎಂದಿಗೂ ತೋರಿಸುವುದಿಲ್ಲ.';

  @override
  String get remindMeals => 'ಇನ್ನೂ ದಾಖಲಾಗದ ಊಟಗಳು';

  @override
  String get remindMealsNote => 'ಆ ಊಟ ಇನ್ನೂ ಖಾಲಿ ಇದ್ದರೆ ಮಾತ್ರ';

  @override
  String remindAt(String time) {
    return '$time ಗೆ';
  }

  @override
  String remindUsual(String time) {
    return '$time ಗೆ, ನಿಮ್ಮ ಎಂದಿನ ಸಮಯದ ನಂತರ';
  }

  @override
  String get remindNever => 'ಈ ಊಟವನ್ನು ನೀವು ದಾಖಲಿಸುವುದಿಲ್ಲ';

  @override
  String get remindFollow => 'ನನ್ನ ಎಂದಿನ ಸಮಯ ಅನುಸರಿಸಿ';

  @override
  String get remindWorkout => 'ವರ್ಕೌಟ್ ದಿನಗಳು';

  @override
  String get remindWorkoutNote => 'ನಿಮ್ಮ ಪ್ಲಾನ್‌ನ ದಿನಗಳಲ್ಲಿ';

  @override
  String get remindNoPlan => 'ನೀವು ಪ್ಲಾನ್ ಅನುಸರಿಸಿದಾಗ ಶುರುವಾಗುತ್ತದೆ';

  @override
  String get remindRest => 'ವಿಶ್ರಾಂತಿ ಮುಗಿದಾಗ';

  @override
  String get remindRestNote =>
      'ಎರಡು ಸೆಟ್‌ಗಳ ನಡುವೆ ಒಂದು ಸೂಚನೆ, ಸ್ಕ್ರೀನ್ ಆಫ್ ಇದ್ದರೂ ಬರುತ್ತದೆ';

  @override
  String get remindRestOpen =>
      'ಆ್ಯಪ್ ತೆರೆದಿರುವಾಗ ಮಾತ್ರ. ಸ್ಕ್ರೀನ್ ಆಫ್ ಇದ್ದಾಗಲೂ ಸೂಚನೆ ಬರಬೇಕಾದರೆ, ಸರಿಯಾದ ಸಮಯಕ್ಕೆ ತಿಳಿಸಲು ಫೋನ್ ಅನುಮತಿ ನೀಡಬೇಕು.';

  @override
  String get remindAllow => 'ಅನುಮತಿ ನೀಡಿ';

  @override
  String get remindWeight => 'ವಾರಕ್ಕೊಮ್ಮೆ ತೂಕ';

  @override
  String get remindWeightNote => 'ನೀವು 7 ದಿನಗಳಿಂದ ತೂಕ ನೋಡಿಲ್ಲದಿದ್ದರೆ ಮಾತ್ರ';

  @override
  String get remindCheckIn => 'ಎರಡು ವಾರಕ್ಕೊಮ್ಮೆ ಪ್ರಗತಿ ಪರಿಶೀಲನೆ';

  @override
  String get remindCheckInNote => 'ಸಾಕಷ್ಟು ಊಟ ಮತ್ತು ತೂಕ ದಾಖಲಾಗಿದ್ದರೆ ಮಾತ್ರ';

  @override
  String get remindBackup => 'ತಿಂಗಳಿಗೊಮ್ಮೆ ಬ್ಯಾಕಪ್';

  @override
  String get remindBackupNote => 'ಕಳೆದ ಬ್ಯಾಕಪ್ ನಂತರ ಹೊಸ ಊಟಗಳಿದ್ದರೆ ಮಾತ್ರ';

  @override
  String get remindBlocked =>
      'ನಿಮ್ಮ ಫೋನ್ CaloLens ನೋಟಿಫಿಕೇಶನ್‌ಗಳನ್ನು ತೋರಿಸುತ್ತಿಲ್ಲ. ಫೋನ್ ಸೆಟ್ಟಿಂಗ್ಸ್‌ನಲ್ಲಿ ಅವಕ್ಕೆ ಅನುಮತಿ ನೀಡಿ.';

  @override
  String get remindTest => 'ಒಂದನ್ನು ಕಳುಹಿಸಿ ನೋಡಿ';

  @override
  String get remindTestTitle => 'ಇದು ಪರೀಕ್ಷೆಗಾಗಿ ಮಾತ್ರ';

  @override
  String get remindTestBody => 'ನಿಮ್ಮ ರಿಮೈಂಡರ್‌ಗಳು ಹೀಗೆ ಕಾಣಿಸುತ್ತವೆ.';

  @override
  String get remindMissing => 'ರಿಮೈಂಡರ್ ಬರಲಿಲ್ಲವೇ?';

  @override
  String get remindMissingBody =>
      'ಕೆಲವು ಫೋನ್‌ಗಳು ಬ್ಯಾಟರಿ ಉಳಿಸಲು ರಿಮೈಂಡರ್‌ಗಳನ್ನು ತಡೆಹಿಡಿಯುತ್ತವೆ. ಫೋನ್ ಸೆಟ್ಟಿಂಗ್ಸ್ ತೆರೆದು, CaloLens ಆರಿಸಿ. ಅದು ತಾನಾಗಿಯೇ ಶುರುವಾಗಲು ಮತ್ತು ಬ್ಯಾಟರಿ ಮಿತಿ ಇಲ್ಲದೆ ಕೆಲಸ ಮಾಡಲು ಅನುಮತಿ ನೀಡಿ. ರಿಮೈಂಡರ್ ಹೆಚ್ಚೆಂದರೆ ಒಂದು ಗಂಟೆ ತಡವಾಗಿಯೂ ಬರಬಹುದು.';

  @override
  String get noticeMealBody => 'ನೀವು ಏನು ತಿಂದಿರಿ? ಹೇಳಿ, ಅಥವಾ ಫೋಟೋ ತೆಗೆಯಿರಿ.';

  @override
  String get noticeWorkout => 'ಇಂದು ವರ್ಕೌಟ್ ದಿನ';

  @override
  String noticeWorkoutBody(String name) {
    return 'ಮುಂದಿನದು: $name';
  }

  @override
  String get noticeRest => 'ವಿಶ್ರಾಂತಿ ಮುಗಿಯಿತು';

  @override
  String get noticeRestBody => 'ಮುಂದಿನ ಸೆಟ್‌ಗೆ ಸಮಯವಾಯಿತು';

  @override
  String get noticeWeight => 'ತೂಕ ನೋಡುವ ಸಮಯ';

  @override
  String get noticeWeightBody =>
      'ವಾರಕ್ಕೊಮ್ಮೆ ಸಾಕು. ಕೆಲವು ವಾರಗಳಲ್ಲಿ ಆಗುವ ಬದಲಾವಣೆಯೇ ಮುಖ್ಯ.';

  @override
  String get noticeCheckIn => 'ಎರಡು ವಾರ ಪೂರ್ಣವಾಗಿದೆ';

  @override
  String get noticeCheckInBody => 'ನಿಮ್ಮ ಗುರಿ ಹೇಗೆ ಸಾಗುತ್ತಿದೆ ನೋಡಿ.';

  @override
  String get noticeBackup => 'ಬ್ಯಾಕಪ್ ಉಳಿಸಿ';

  @override
  String get noticeBackupBody => 'ನಿಮ್ಮ ಡೈರಿ ಈ ಫೋನ್‌ನಲ್ಲಿ ಮಾತ್ರ ಇದೆ.';

  @override
  String get startRemind => 'ಊಟ ದಾಖಲಿಸಲು ನನಗೆ ನೆನಪಿಸಿ';

  @override
  String restLeft(String time) {
    return 'ವಿಶ್ರಾಂತಿ: $time';
  }

  @override
  String restOver(String time) {
    return 'ವಿಶ್ರಾಂತಿ ಮುಗಿದು $time';
  }

  @override
  String restLength(String time) {
    return 'ವಿಶ್ರಾಂತಿ $time. ಬದಲಿಸಲು ಟ್ಯಾಪ್ ಮಾಡಿ.';
  }

  @override
  String get timeHour => 'ಗಂಟೆ';

  @override
  String get timeMinutes => 'ನಿಮಿಷ';

  @override
  String get timeHalf => 'ಮಧ್ಯಾಹ್ನಕ್ಕೆ ಮೊದಲು ಅಥವಾ ನಂತರ';

  @override
  String remindFollows(String name) {
    return '$name: ಇನ್ನು ಮುಂದೆ ನಿಮ್ಮ ಎಂದಿನ ಸಮಯಕ್ಕೆ ತಕ್ಕಂತೆ ನೆನಪಿಸುತ್ತದೆ';
  }

  @override
  String get startNew => 'ಕ್ಯಾಲೊರಿ ಲೆಕ್ಕ ಹಾಕುವುದು ನಿಮಗೆ ಹೊಸದೇ?';

  @override
  String get startNewYes => 'ಹೌದು, ನನಗೆ ವಿವರಿಸಿ';

  @override
  String get startNewYesNote => '5 ಚಿಕ್ಕ ಪುಟಗಳು';

  @override
  String get startNewNo => 'ನಾನು ಈ ಮೊದಲು ಲೆಕ್ಕ ಹಾಕಿದ್ದೇನೆ';

  @override
  String get startNewNoNote => 'ಊಟ ದಾಖಲಿಸುವುದು ಹೇಗೆ ಎಂಬುದು ಮಾತ್ರ';

  @override
  String get startEnergy => 'ಕ್ಯಾಲೊರಿ ಎಂದರೇನು?';

  @override
  String get startEnergyNote =>
      'ಸ್ವಲ್ಪ ಪ್ರಮಾಣದ ಶಕ್ತಿ. ಅದನ್ನು ಆಹಾರ ಕೊಡುತ್ತದೆ, ನಿಮ್ಮ ದೇಹ ಬಳಸುತ್ತದೆ, ನೀವು ನಿದ್ದೆ ಮಾಡುವಾಗಲೂ ಸಹ. ಆ್ಯಪ್ ಇದನ್ನು kcal ಎಂದು ಬರೆಯುತ್ತದೆ.';

  @override
  String get startEnergySame =>
      'ಒಂದು ಚಮಚ ಎಣ್ಣೆಯಲ್ಲಿರುವ ಶಕ್ತಿ, ಇವುಗಳಲ್ಲಿ ಯಾವುದಾದರೂ ಒಂದರಲ್ಲಿರುವ ಶಕ್ತಿಗೆ ಸುಮಾರು ಸಮ:';

  @override
  String get startBalance => 'ಕಡಿಮೆ, ಸಮನಾಗಿ ಅಥವಾ ಹೆಚ್ಚು ತಿಂದರೆ?';

  @override
  String get startBalanceNote => 'ನಿಮ್ಮ ದೇಹ ಬಳಸುವುದಕ್ಕೆ ಹೋಲಿಸಿದರೆ.';

  @override
  String get startLess => 'ಕಡಿಮೆ';

  @override
  String get startSame => 'ಸಮನಾಗಿ';

  @override
  String get startMore => 'ಹೆಚ್ಚು';

  @override
  String get startLessNote => 'ವಾರಗಳು ಕಳೆದಂತೆ, ನಿಮ್ಮ ತೂಕ ನಿಧಾನವಾಗಿ ಇಳಿಯುತ್ತದೆ.';

  @override
  String get startSameNote => 'ನಿಮ್ಮ ತೂಕ ಬಹುತೇಕ ಹಾಗೇ ಇರುತ್ತದೆ.';

  @override
  String get startMoreNote =>
      'ವಾರಗಳು ಕಳೆದಂತೆ, ನಿಮ್ಮ ತೂಕ ನಿಧಾನವಾಗಿ ಹೆಚ್ಚುತ್ತದೆ.';

  @override
  String get startOneDay =>
      'ಒಂದೇ ದಿನದಲ್ಲಿ ಹೆಚ್ಚೇನೂ ಬದಲಾಗುವುದಿಲ್ಲ. ಉಪ್ಪು ಮತ್ತು ನೀರಿನಿಂದಲೂ ತೂಕ ಏರಿಳಿಯುತ್ತದೆ.';

  @override
  String get startThree => 'ನಾವು ಪ್ರೋಟೀನ್, ಕಾರ್ಬ್ಸ್ ಮತ್ತು ಕೊಬ್ಬು.';

  @override
  String get startThreeNote =>
      'ಆಹಾರ ಎಂದರೆ ನಮ್ಮ ಮಿಶ್ರಣ. ಆ್ಯಪ್‌ನಲ್ಲಿ ಎಲ್ಲೆಡೆ ನಮ್ಮ ಬಣ್ಣಗಳು ಕಾಣಿಸುತ್ತವೆ.';

  @override
  String get startProtein =>
      'ನಿಮ್ಮ ದೇಹವನ್ನು ಕಟ್ಟುತ್ತದೆ, ಸರಿಪಡಿಸುತ್ತದೆ. ದಾಲ್, ಮೊಸರು, ಮೊಟ್ಟೆ, ಪನೀರ್, ಮೀನು.';

  @override
  String get startCarbs => 'ಬೇಗ ಸಿಗುವ ಶಕ್ತಿ. ಅನ್ನ, ರೋಟಿ, ಹಣ್ಣು, ಸಕ್ಕರೆ.';

  @override
  String get startFatIs => 'ಸ್ವಲ್ಪದರಲ್ಲೇ ತುಂಬಾ ಶಕ್ತಿ. ಎಣ್ಣೆ, ತುಪ್ಪ, ನಟ್ಸ್.';

  @override
  String get startDay => 'ದಿನಕ್ಕೆ ಒಂದೇ ಸಂಖ್ಯೆ';

  @override
  String get startDayNote =>
      'ದಿನಕ್ಕೆ ಸುಮಾರು ಎಷ್ಟು ತಿನ್ನಬೇಕು ಎಂಬುದೇ ನಿಮ್ಮ ಗುರಿ. ಇದು ಒಂದು ಉದಾಹರಣೆ ಮಾತ್ರ.';

  @override
  String startDayOf(Object kcal) {
    return 'ಗುರಿ $kcal';
  }

  @override
  String get startDayWeek =>
      'ಸ್ವಲ್ಪ ಹೆಚ್ಚಾದರೂ ಕಡಿಮೆಯಾದರೂ ಪರವಾಗಿಲ್ಲ. ಒಂದು ದಿನವಲ್ಲ, ಇಡೀ ವಾರ ಮುಖ್ಯ.';

  @override
  String startLog(Object log) {
    return 'ತಿಂದ ನಂತರ “$log” ಒತ್ತಿ';
  }

  @override
  String get startLogNote =>
      'ಅದು ಆ್ಯಪ್‌ನ ಕೆಳಭಾಗದಲ್ಲಿರುವ ಹಸಿರು ಬಟನ್. ಇಲ್ಲಿ ಪ್ರಯತ್ನಿಸಿ ನೋಡಿ. ಏನನ್ನೂ ಉಳಿಸುವುದಿಲ್ಲ.';

  @override
  String get startLogEmpty => 'ಇನ್ನೂ ಏನೂ ಇಲ್ಲ';

  @override
  String get startWay => 'ಒಂದು ವಿಧಾನ ಆರಿಸಿ';

  @override
  String get startWayNote =>
      'ಧ್ವನಿ ಮತ್ತು ಫೋಟೋಗಳಿಗೆ ಒಂದು AI ಸೇವೆಯ ಕೀ ಬೇಕು. ಅದನ್ನು ನಂತರ ನೋಡೋಣ.';

  @override
  String get startCheck => 'ಸರಿಯಾಗಿದೆಯೇ ನೋಡಿ';

  @override
  String get startCheckSaid => 'ನೀವು ಹೇಳಿದ್ದು: “ದಾಲ್ ಮತ್ತು ಎರಡು ರೋಟಿ.”';

  @override
  String get startCheckPhoto => 'ನೀವು ನಿಮ್ಮ ತಟ್ಟೆಯ ಫೋಟೋ ತೆಗೆದಿರಿ.';

  @override
  String get startCheckSearch => 'ನೀವು “ದಾಲ್” ಎಂದು ಟೈಪ್ ಮಾಡಿದಿರಿ.';

  @override
  String get startCheckScan =>
      'ನೀವು ಕ್ಯಾಮೆರಾವನ್ನು ಒಂದು ಪ್ಯಾಕೆಟ್ ಕಡೆಗೆ ಹಿಡಿದಿರಿ.';

  @override
  String get startCheckNote =>
      'ಕ್ಯಾಲೊರಿಗಳು ಒಂದು ಆಹಾರ ಪಟ್ಟಿಯಿಂದ ಬರುತ್ತವೆ. ಆ್ಯಪ್‌ನಲ್ಲಿ ಒಂದು ಆಹಾರವನ್ನು ಟ್ಯಾಪ್ ಮಾಡಿ, ಅದನ್ನು ಅಥವಾ ಅದರ ಪ್ರಮಾಣವನ್ನು ಬದಲಿಸಬಹುದು.';

  @override
  String get startLogged => 'ಅಷ್ಟೇ.';

  @override
  String get startLoggedNote =>
      'ಪ್ರತಿ ಊಟ, ತಿಂಡಿ ಮತ್ತು ಪಾನೀಯದ ನಂತರ ಹೀಗೆಯೇ ಮಾಡಿ. ಏನೂ ದಾಖಲಿಸದೇ ಇರುವುದಕ್ಕಿಂತ ಅಂದಾಜಾಗಿ ದಾಖಲಿಸುವುದು ಒಳ್ಳೆಯದು.';

  @override
  String get startOtherWay => 'ಬೇರೆ ವಿಧಾನ ಪ್ರಯತ್ನಿಸಿ';

  @override
  String get takePhoto => 'ಫೋಟೋ ತೆಗೆಯಿರಿ';

  @override
  String get liveCamera => 'ಕ್ಯಾಮೆರಾದಲ್ಲಿ ಈಗ ಕಾಣುತ್ತಿರುವ ದೃಶ್ಯ';

  @override
  String get lamp => 'ಲೈಟ್';

  @override
  String get hintLight => 'ಇನ್ನಷ್ಟು ಬೆಳಕು ಬೇಕು';

  @override
  String get hintTilt => 'ಫೋನನ್ನು ಸ್ವಲ್ಪ ಓರೆಯಾಗಿ ಹಿಡಿಯಿರಿ, ಆಹಾರದ ಎತ್ತರ ಕಾಣಲಿ';

  @override
  String get hintAbove => 'ಇನ್ನೂ ಸ್ವಲ್ಪ ಮೇಲಿನಿಂದ ತೆಗೆಯಿರಿ';

  @override
  String get noteAsk => 'ಇನ್ನೇನಾದರೂ ಹೇಳಬೇಕೇ?';

  @override
  String get noteHomeMade => 'ಮನೆ ಅಡುಗೆ';

  @override
  String get noteRestaurant => 'ಹೋಟೆಲ್ ಅಡುಗೆ';

  @override
  String get noteLittleOil => 'ಕಡಿಮೆ ಎಣ್ಣೆ';

  @override
  String get noteNoSugar => 'ಸಕ್ಕರೆ ಇಲ್ಲ';

  @override
  String get noteWrite => 'ಬರೆಯಿರಿ';

  @override
  String get phoneCamera => 'ಫೋನ್‌ನ ಕ್ಯಾಮೆರಾ ಆ್ಯಪ್ ಬಳಸಿ';

  @override
  String get typeInstead => 'ಟೈಪ್ ಮಾಡಿ';

  @override
  String get sameAsYesterday => 'ನಿನ್ನೆ ತಿಂದದ್ದೇ';
}
