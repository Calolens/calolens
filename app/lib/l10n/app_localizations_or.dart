// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Oriya (`or`).
class AppLocalizationsOr extends AppLocalizations {
  AppLocalizationsOr([String locale = 'or']) : super(locale);

  @override
  String get today => 'ଆଜି';

  @override
  String get yesterday => 'ଗତକାଲି';

  @override
  String get diary => 'ଡାଏରୀ';

  @override
  String get trends => 'ଟ୍ରେଣ୍ଡ୍';

  @override
  String get settings => 'ସେଟିଂସ୍';

  @override
  String get slotBreakfast => 'ଜଳଖିଆ';

  @override
  String get slotLunch => 'ମଧ୍ୟାହ୍ନ ଭୋଜନ';

  @override
  String get slotSnack => 'ସ୍ନାକ୍ସ';

  @override
  String get slotDinner => 'ରାତ୍ରି ଭୋଜନ';

  @override
  String kcal(String value) {
    return '$value kcal';
  }

  @override
  String get protein => 'ପ୍ରୋଟିନ୍';

  @override
  String get carbs => 'କାର୍ବୋହାଇଡ୍ରେଟ୍';

  @override
  String get fatName => 'ଫ୍ୟାଟ୍';

  @override
  String get fiber => 'ଫାଇବର୍';

  @override
  String get energy => 'ଶକ୍ତି';

  @override
  String unitPiece(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'ପିସ୍',
      one: 'ପିସ୍',
    );
    return '$_temp0';
  }

  @override
  String unitKatori(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'ଗିନା',
      one: 'ଗିନା',
    );
    return '$_temp0';
  }

  @override
  String unitBowl(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'ବାଉଲ୍',
      one: 'ବାଉଲ୍',
    );
    return '$_temp0';
  }

  @override
  String unitCup(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'କପ୍',
      one: 'କପ୍',
    );
    return '$_temp0';
  }

  @override
  String unitGlass(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'ଗ୍ଲାସ୍',
      one: 'ଗ୍ଲାସ୍',
    );
    return '$_temp0';
  }

  @override
  String unitPlate(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'ପ୍ଲେଟ୍',
      one: 'ପ୍ଲେଟ୍',
    );
    return '$_temp0';
  }

  @override
  String unitLadle(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'ଡଙ୍କି',
      one: 'ଡଙ୍କି',
    );
    return '$_temp0';
  }

  @override
  String get unitTablespoon => 'ବଡ଼ ଚାମଚ';

  @override
  String get unitTeaspoon => 'ଛୋଟ ଚାମଚ';

  @override
  String unitSlice(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'ସ୍ଲାଇସ୍',
      one: 'ସ୍ଲାଇସ୍',
    );
    return '$_temp0';
  }

  @override
  String unitServing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'ସର୍ଭିଂ',
      one: 'ସର୍ଭିଂ',
    );
    return '$_temp0';
  }

  @override
  String get fatNone => 'ଆଦୌ ନାହିଁ';

  @override
  String get fatLittle => 'ଅଳ୍ପ';

  @override
  String get fatNormal => 'ସାଧାରଣ';

  @override
  String get fatLots => 'ବହୁତ';

  @override
  String get fatQuestion => 'କେତେ ତେଲ, ଘିଅ କିମ୍ବା ବଟର୍ ପଡ଼ିଛି?';

  @override
  String get sourceUsda => 'USDA';

  @override
  String get sourceUk => 'ବ୍ରିଟେନର ଖାଦ୍ୟ ତଥ୍ୟ';

  @override
  String get sourceRecipe => 'ଆମ ରେସିପି, ଏକ ଅନୁମାନ';

  @override
  String get sourceOff => 'Open Food Facts';

  @override
  String get sourceUser => 'ଆପଣଙ୍କ ଖାଦ୍ୟ';

  @override
  String get sourceAi => 'AI ଅନୁମାନ';

  @override
  String get cancel => 'ବାତିଲ୍ କରନ୍ତୁ';

  @override
  String get save => 'ସେଭ୍ କରନ୍ତୁ';

  @override
  String get done => 'ହୋଇଗଲା';

  @override
  String get undo => 'ପୂର୍ବବତ୍ କରନ୍ତୁ';

  @override
  String get delete => 'ଡିଲିଟ୍ କରନ୍ତୁ';

  @override
  String get remove => 'ହଟାନ୍ତୁ';

  @override
  String get add => 'ଯୋଗ କରନ୍ତୁ';

  @override
  String get search => 'ଖୋଜନ୍ତୁ';

  @override
  String get clear => 'ଖାଲି କରନ୍ତୁ';

  @override
  String get tryAgain => 'ପୁଣି ଚେଷ୍ଟା କରନ୍ତୁ';

  @override
  String mealsLogged(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ଭୋଜନ ଲେଖାଯାଇଛି',
      one: 'ଭୋଜନ ଲେଖାଯାଇଛି',
    );
    return '$_temp0';
  }

  @override
  String get setGoal => 'ଦୈନିକ ଲକ୍ଷ୍ୟ ସ୍ଥିର କରନ୍ତୁ';

  @override
  String copyPreviousDay(int count, String day) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$day ଦିନର $countଟି ଭୋଜନ କପି କରନ୍ତୁ',
      one: '$day ଦିନର $countଟି ଭୋଜନ କପି କରନ୍ତୁ',
    );
    return '$_temp0';
  }

  @override
  String copied(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countଟି ଭୋଜନ କପି ହେଲା',
      one: '$countଟି ଭୋଜନ କପି ହେଲା',
    );
    return '$_temp0';
  }

  @override
  String get logSpeak => 'କୁହନ୍ତୁ ବା ଲେଖନ୍ତୁ';

  @override
  String get logPhoto => 'ଫଟୋ';

  @override
  String get logSearch => 'ଖୋଜନ୍ତୁ';

  @override
  String added(String food) {
    return '$food ଯୋଗ ହେଲା';
  }

  @override
  String get amount => 'ପରିମାଣ';

  @override
  String amountInvalid(String least, String most) {
    return '$least ରୁ $most ମଧ୍ୟରେ ଏକ ପରିମାଣ ଲେଖନ୍ତୁ।';
  }

  @override
  String get addFavourite => 'ପସନ୍ଦ ତାଲିକାରେ ଯୋଗ କରନ୍ତୁ';

  @override
  String get removeFavourite => 'ପସନ୍ଦ ତାଲିକାରୁ ହଟାନ୍ତୁ';

  @override
  String get searchHint => 'ଖାଦ୍ୟ ଖୋଜନ୍ତୁ';

  @override
  String get favourites => 'ପସନ୍ଦ ତାଲିକା';

  @override
  String get recent => 'ସାମ୍ପ୍ରତିକ';

  @override
  String get searchFailed => 'ଖୋଜିବା କାମ କଲା ନାହିଁ।';

  @override
  String noResults(String query) {
    return '“$query” ପାଇଁ କିଛି ମିଳିଲା ନାହିଁ';
  }

  @override
  String get addOwnFood => 'ନିଜ ଖାଦ୍ୟ ଯୋଗ କରନ୍ତୁ';

  @override
  String get editFood => 'ଖାଦ୍ୟ ବଦଳାନ୍ତୁ';

  @override
  String get notANumber => 'ଏକ ସଂଖ୍ୟା ଲେଖନ୍ତୁ।';

  @override
  String get valuesImplausible =>
      'ଏଗୁଡ଼ିକର ମୋଟ ଓଜନ ଖାଦ୍ୟର ଓଜନଠାରୁ ବି ଅଧିକ। ସଂଖ୍ୟାଗୁଡ଼ିକ ଯାଞ୍ଚ କରନ୍ତୁ।';

  @override
  String get aiEstimateNote =>
      'ଏହି ସଂଖ୍ୟାଗୁଡ଼ିକ AI ର ଅନୁମାନ, କୌଣସି ଖାଦ୍ୟ ଡାଟାବେସରୁ ନୁହେଁ। ସେଭ୍ କରିବା ପୂର୍ବରୁ ଯାଞ୍ଚ କରନ୍ତୁ।';

  @override
  String get foodName => 'ଖାଦ୍ୟର ନାମ';

  @override
  String get usualMeasure => 'ସାଧାରଣ ମାପ';

  @override
  String get speakTitle => 'କୁହନ୍ତୁ ବା ଲେଖନ୍ତୁ';

  @override
  String get speakHint => '2ଟି ଇଡଲି, ସମ୍ବର ଆଉ ଚିନି ଦିଆ ଫିଲ୍ଟର କଫି';

  @override
  String get listeningStops => 'Listening. It stops when you are quiet.';

  @override
  String transcribing(String provider) {
    return '$provider ଆପଣଙ୍କ କଥାକୁ ଲେଖାରେ ବଦଳାଉଛି';
  }

  @override
  String analysing(String provider) {
    return '$provider ଖାଦ୍ୟଗୁଡ଼ିକୁ ଚିହ୍ନୁଛି';
  }

  @override
  String get matching => 'ଖାଦ୍ୟ ଚିହ୍ନଟ ହେଉଛି';

  @override
  String get speakNeedsProvider =>
      'ଏଥିପାଇଁ ଏକ AI ପ୍ରଦାନକାରୀ ଦରକାର। ବାଛିବାକୁ ଟାପ୍ କରନ୍ତୁ।';

  @override
  String get micDenied =>
      'CaloLens କୁ ମାଇକ୍ରୋଫୋନ୍ ବ୍ୟବହାର କରିବାର ଅନୁମତି ନାହିଁ। ଫୋନର ସେଟିଂସରେ ଅନୁମତି ଦିଅନ୍ତୁ, କିମ୍ବା ଆପଣଙ୍କ ଭୋଜନ ଲେଖନ୍ତୁ।';

  @override
  String get micFailed => 'ପୁଣି ଚେଷ୍ଟା କରନ୍ତୁ, କିମ୍ବା ଆପଣଙ୍କ ଭୋଜନ ଲେଖନ୍ତୁ।';

  @override
  String get noFoodInText =>
      'ସେଥିରେ କୌଣସି ଖାଦ୍ୟ ମିଳିଲା ନାହିଁ। ବ୍ୟଞ୍ଜନର ନାମ କହି ଦେଖନ୍ତୁ, ଯେପରି “2ଟି ଇଡଲି ଆଉ ସମ୍ବର”।';

  @override
  String get workOffline => 'ଏହି ଫୋନରେ ଚିହ୍ନନ୍ତୁ';

  @override
  String get findFoods => 'ଖାଦ୍ୟ ଚିହ୍ନନ୍ତୁ';

  @override
  String get staysOnPhone => 'ଏହି ଫୋନରେ ହିଁ ଚିହ୍ନଟ ହୁଏ। କିଛି ପଠାଯାଏ ନାହିଁ।';

  @override
  String textGoesTo(String provider) {
    return 'ଆପଣଙ୍କ କଥା ଆପଣଙ୍କ API କୀ ସହ $provider ପାଖକୁ ଯାଏ।';
  }

  @override
  String get openAiSettings => 'AI ସେଟିଂସ୍ ଖୋଲନ୍ତୁ';

  @override
  String get photoTitle => 'ଭୋଜନର ଫଟୋ';

  @override
  String get photoTips => 'ଟିକେ ଉପରୁ, ଭଲ ଆଲୁଅରେ।';

  @override
  String get camera => 'କ୍ୟାମେରା';

  @override
  String get gallery => 'ଗ୍ୟାଲେରୀ';

  @override
  String get noteOptional => 'ଟିପ୍ପଣୀ (ଇଚ୍ଛାଧୀନ)';

  @override
  String get noteHint => 'ଘିଅରେ ରନ୍ଧା, ଅଧା ଖାଇଛି';

  @override
  String get cameraFailed =>
      'ପୁଣି ଚେଷ୍ଟା କରନ୍ତୁ, କିମ୍ବା ଗ୍ୟାଲେରୀରୁ ଏକ ଫଟୋ ବାଛନ୍ତୁ।';

  @override
  String get photoUnreadable => 'ଏହି ଫାଇଲଟି ଆପ୍ ପଢ଼ିପାରୁଥିବା ଫଟୋ ନୁହେଁ।';

  @override
  String get noFoodInPhoto =>
      'ଅନ୍ୟ ଏକ ଫଟୋ ଦେଇ ଦେଖନ୍ତୁ, କିମ୍ବା ଖାଦ୍ୟଟି ଖୋଜନ୍ତୁ।';

  @override
  String photoGoesTo(String provider) {
    return 'ଫଟୋଟି ଆପଣଙ୍କ API କୀ ସହ $provider ପାଖକୁ ଯାଏ, କିନ୍ତୁ ଫଟୋର ଲୋକେସନ୍ ଯାଏ ନାହିଁ।';
  }

  @override
  String get mealPhoto => 'ଆପଣଙ୍କ ଭୋଜନର ଫଟୋ';

  @override
  String get reviewTitle => 'ଆପଣଙ୍କ ଭୋଜନ ଯାଞ୍ଚ କରନ୍ତୁ';

  @override
  String get editMeal => 'ଭୋଜନ ବଦଳାନ୍ତୁ';

  @override
  String pleaseCheck(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countଟି ଯାଞ୍ଚ କରନ୍ତୁ',
      one: 'ଦୟାକରି ଯାଞ୍ଚ କରନ୍ତୁ',
    );
    return '$_temp0';
  }

  @override
  String get decisionsFailed =>
      'AI ଅଧାରେ ଅଟକିଗଲା, ତେଣୁ ପ୍ରତ୍ୟେକ ଖାଦ୍ୟ ଯାଞ୍ଚ କରନ୍ତୁ।';

  @override
  String youSaid(String text) {
    return '“$text”';
  }

  @override
  String get workedOutHere => 'ଏହି ଫୋନରେ ହିସାବ ହୋଇଛି';

  @override
  String sentTo(String provider) {
    return 'ଆପଣଙ୍କ API କୀ ସହ $provider ପାଖକୁ ପଠାଯାଇଛି';
  }

  @override
  String get addFood => 'ଖାଦ୍ୟ ଯୋଗ କରନ୍ତୁ';

  @override
  String get photoLimits =>
      'ଲୁଚି ରହିଥିବା ତେଲ କିମ୍ବା ତଳେ ଥିବା ଖାଦ୍ୟ ଫଟୋରେ ଦେଖାଯାଏ ନାହିଁ, ତେଣୁ ପରିମାଣଗୁଡ଼ିକ ଅନୁମାନ।';

  @override
  String removed(String food) {
    return '$food ହଟାଗଲା';
  }

  @override
  String get mealDeleted => 'ଭୋଜନ ଡିଲିଟ୍ ହେଲା';

  @override
  String get mealNotDeleted => 'ଭୋଜନଟି ଡିଲିଟ୍ ହେଲା ନାହିଁ। ପୁଣି ଚେଷ୍ଟା କରନ୍ତୁ।';

  @override
  String get changeFood => 'ଅନ୍ୟ ଖାଦ୍ୟ ବାଛନ୍ତୁ';

  @override
  String heardAs(String name) {
    return '“$name” ରୁ';
  }

  @override
  String askFood(String name) {
    return '“$name” କେଉଁଟି?';
  }

  @override
  String get somethingElse => 'ଅନ୍ୟ କିଛି';

  @override
  String get askAmount => 'କେତେ ପରିମାଣ ଥିଲା?';

  @override
  String get askHidden => 'କିଛି ଅଂଶ ଲୁଚି ରହିଥାଇପାରେ। କେତେ ପରିମାଣ ଥିଲା?';

  @override
  String noMatch(String name) {
    return '“$name” ପାଇଁ କିଛି ମିଳିଲା ନାହିଁ';
  }

  @override
  String chooseFirst(String name) {
    return '“$name” ପାଇଁ ଏକ ଖାଦ୍ୟ ବାଛନ୍ତୁ କିମ୍ବା ଏହାକୁ ହଟାନ୍ତୁ।';
  }

  @override
  String askForEstimate(String provider) {
    return '$provider କୁ ଅନୁମାନ ପଚାରନ୍ତୁ';
  }

  @override
  String rangeAndMacros(String low, String high, String protein) {
    return 'ସମ୍ଭବତଃ $low ରୁ $high, ପ୍ରୋଟିନ୍ $protein g';
  }

  @override
  String get saveMeal => 'ଭୋଜନ ସେଭ୍ କରନ୍ତୁ';

  @override
  String get mealMissing => 'ଏହି ଭୋଜନ ଆଉ ଆପଣଙ୍କ ଡାଏରୀରେ ନାହିଁ।';

  @override
  String get savedTitle => 'ଭୋଜନ ସେଭ୍ ହେଲା';

  @override
  String get writingSummary => 'ସାରାଂଶ ଲେଖାଯାଉଛି';

  @override
  String writtenBy(String provider) {
    return 'ଆପଣ ନିଶ୍ଚିତ କରିଥିବା ସଂଖ୍ୟାରୁ $provider ଲେଖିଛି';
  }

  @override
  String get readAloud => 'ପଢ଼ି ଶୁଣାନ୍ତୁ';

  @override
  String get preparingVoice => 'ଅଡିଓ ପ୍ରସ୍ତୁତ ହେଉଛି';

  @override
  String summaryPlain(String foods) {
    return 'ଆପଣ ଡାଏରୀରେ ଲେଖିଲେ: $foods।';
  }

  @override
  String summaryTemplate(
    String foods,
    String kcal,
    String protein,
    String carbs,
    String fat,
  ) {
    return '$foods: $kcal kcal, ପ୍ରୋଟିନ୍ $protein g, କାର୍ବୋହାଇଡ୍ରେଟ୍ $carbs g ଓ ଫ୍ୟାଟ୍ $fat g।';
  }

  @override
  String get lookUp => 'ଖୋଜନ୍ତୁ';

  @override
  String get barcodeInvalid => 'ଖାଦ୍ୟର ବାରକୋଡରେ 8 ରୁ 14ଟି ଅଙ୍କ ଥାଏ।';

  @override
  String get barcodeOffline =>
      'ଆପଣଙ୍କ ଇଣ୍ଟରନେଟ୍ ସଂଯୋଗ ଯାଞ୍ଚ କରନ୍ତୁ। ଆପଣ ପୂର୍ବରୁ ସ୍କାନ୍ କରିଥିବା ପ୍ରଡକ୍ଟ ଅଫଲାଇନରେ ମଧ୍ୟ କାମ କରେ।';

  @override
  String get barcodeUnavailable =>
      'Open Food Facts ରୁ ଉତ୍ତର ମିଳୁନାହିଁ। ପରେ ପୁଣି ଚେଷ୍ଟା କରନ୍ତୁ।';

  @override
  String get barcodeOff =>
      'ଏହି ପ୍ରଡକ୍ଟ ଆପଣଙ୍କ ଫୋନରେ ସେଭ୍ ନାହିଁ। ଏହାକୁ ଖୋଜିଲେ କେବଳ ବାରକୋଡ୍ ନମ୍ବର Open Food Facts ପାଖକୁ ପଠାଯାଏ।';

  @override
  String lastDays(int count) {
    return '$count ଦିନ';
  }

  @override
  String get trendsEmpty => 'ଏହି ପୃଷ୍ଠା ଭରିବାକୁ କିଛି ଭୋଜନ ଡାଏରୀରେ ଲେଖନ୍ତୁ।';

  @override
  String get weight => 'ଓଜନ';

  @override
  String weightInvalid(String least, String most) {
    return '$least ରୁ $most ମଧ୍ୟରେ ଏକ ଓଜନ ଲେଖନ୍ତୁ।';
  }

  @override
  String get goalTitle => 'ଦୈନିକ ଲକ୍ଷ୍ୟ';

  @override
  String get goalCalculate => 'ହିସାବ କରନ୍ତୁ';

  @override
  String get goalOwn => 'ମୋ ସଂଖ୍ୟା';

  @override
  String get dailyEnergy => 'ମୋ ଲକ୍ଷ୍ୟ';

  @override
  String get age => 'ବୟସ';

  @override
  String get height => 'ଉଚ୍ଚତା';

  @override
  String get sex => 'ଲିଙ୍ଗ';

  @override
  String get sexHelp =>
      'କେବଳ ହିସାବର ସୂତ୍ର ପାଇଁ। ଉତ୍ତର ନ ଦେଲେ ମଝି ମୂଲ୍ୟ ବ୍ୟବହାର ହୁଏ।';

  @override
  String get female => 'ମହିଳା';

  @override
  String get male => 'ପୁରୁଷ';

  @override
  String get preferNotToSay => 'ଉତ୍ତର ନାହିଁ';

  @override
  String get activity => 'ମୁଁ କେତେ ଚଳପ୍ରଚଳ କରେ';

  @override
  String get activitySedentary => 'ଅଧିକାଂଶ ସମୟ ବସି ରହେ';

  @override
  String get pace => 'ମୁଁ ଚାହେଁ';

  @override
  String get goalAdultsOnly =>
      'ଏହି ହିସାବ ବୟସ୍କଙ୍କ ପାଇଁ ତିଆରି। ଆପଣଙ୍କ ବୟସ 18 ବର୍ଷରୁ କମ୍ ହୋଇଥିଲେ, ଦୟାକରି ଡାକ୍ତର କିମ୍ବା ଡାଏଟିସିଆନଙ୍କୁ ପଚାରନ୍ତୁ।';

  @override
  String perDay(String kcal) {
    return 'ଦିନକୁ $kcal kcal';
  }

  @override
  String maintenance(String kcal) {
    return 'ଆପଣ ବୋଧହୁଏ ଦିନକୁ ପ୍ରାୟ $kcal kcal ଖର୍ଚ୍ଚ କରନ୍ତି।';
  }

  @override
  String warnFloor(String kcal) {
    return 'ଏହି ଆପ୍ $kcal kcal ରୁ କମ୍ ଲକ୍ଷ୍ୟ ସ୍ଥିର କରେ ନାହିଁ। ଏହାଠାରୁ କମ୍ ଖାଇବାକୁ ହେଲେ ଡାକ୍ତରଙ୍କ ସହ ମିଶି ଯୋଜନା କରନ୍ତୁ।';
  }

  @override
  String get warnDeficit =>
      'ଆପଣ ବୋଧହୁଏ ଯେତିକି ଖର୍ଚ୍ଚ କରନ୍ତି, ଏହା ତା’ଠାରୁ ବହୁତ କମ୍। ଧୀର ଗତିରେ ଆଗେଇଲେ ଜାରି ରଖିବା ସହଜ ହୁଏ।';

  @override
  String get warnUnderweight =>
      'ଆପଣଙ୍କ ଉଚ୍ଚତା ତୁଳନାରେ ଆପଣଙ୍କ ଓଜନ ଏବେ ହିଁ କମ୍ ଅଛି। ଆହୁରି ଓଜନ କମାଇବା ପୂର୍ବରୁ ଦୟାକରି ଡାକ୍ତରଙ୍କ ସହ କଥା ହୁଅନ୍ତୁ।';

  @override
  String get notMedical =>
      'CaloLens ଅନୁମାନ ଦିଏ, ଡାକ୍ତରୀ ପରାମର୍ଶ ନୁହେଁ। ଆପଣ ଗର୍ଭବତୀ କିମ୍ବା ଅସୁସ୍ଥ ଥିଲେ, କିମ୍ବା ଆପଣଙ୍କର କେବେ ଖାଇବା ସମ୍ବନ୍ଧୀୟ ରୋଗ (ଇଟିଂ ଡିସଅର୍ଡର) ହୋଇଥିଲେ, ଦୟାକରି ପ୍ରଥମେ ଜଣେ ବିଶେଷଜ୍ଞଙ୍କୁ ପଚାରନ୍ତୁ।';

  @override
  String get saveGoal => 'ଲକ୍ଷ୍ୟ ସେଭ୍ କରନ୍ତୁ';

  @override
  String get inUse => 'ବ୍ୟବହାରରେ ଅଛି';

  @override
  String get offlineNow => 'କେବଳ ଏହି ଫୋନ୍';

  @override
  String agreeAgain(String provider) {
    return 'ଆପଣ ଆଉ ଥରେ ସମ୍ମତି ଦେବା ପର୍ଯ୍ୟନ୍ତ $provider ଅପେକ୍ଷା କରିବ';
  }

  @override
  String get customServer => 'ଆପଣଙ୍କ ନିଜ ସର୍ଭର୍';

  @override
  String get sarvamNote => 'ସବୁକିଛି, ଭାରତୀୟ ଭାଷା ପାଇଁ ତିଆରି';

  @override
  String get openaiNote => 'ଫଟୋ ଓ କଥା, ପଢ଼ି ଶୁଣାଏ ନାହିଁ';

  @override
  String get anthropicNote => 'ଫଟୋ ଓ ଲେଖା, କଥା ନାହିଁ';

  @override
  String get customNote => 'OpenAI ସହ ମେଳ ଖାଉଥିବା ଯେକୌଣସି ଠିକଣା';

  @override
  String get sarvamData =>
      'ଫଟୋ ପାଇଁ Sarvam ନିଜ ସର୍ଭରରେ ଚଲାଉଥିବା ଓପନ୍ ମଡେଲ୍ ବ୍ୟବହାର ହୁଏ। AI ଟ୍ରେନିଂ ବିଷୟରେ Sarvam ର ଡକୁମେଣ୍ଟଗୁଡ଼ିକ ଭିନ୍ନ ଭିନ୍ନ କଥା କହେ। ଏହାର ଗୋପନୀୟତା ନୀତି କହେ ଯେ ଆପଣ ମନା ନ କଲେ ବିଷୟବସ୍ତୁ ବ୍ୟବହାର ହୁଏ। ଏହାର ଲାଇସେନ୍ସ କହେ ଯେ ଆପଣ ଅନୁମତି ନ ଦେଲେ ଏହା ବ୍ୟବହାର ହୁଏ ନାହିଁ। ଆପଣଙ୍କ Sarvam ଆକାଉଣ୍ଟରେ ଏହି ସେଟିଂ ଯାଞ୍ଚ କରନ୍ତୁ।';

  @override
  String get openaiData =>
      'ଆପଣଙ୍କ ତଥ୍ୟ କେତେ ଦିନ ରଖାଯିବ ଓ କିପରି ବ୍ୟବହାର ହେବ, ତାହା OpenAI ର ନିଜ ନିୟମ ସ୍ଥିର କରେ। ସମ୍ମତି ଦେବା ପୂର୍ବରୁ ଏହାର ଗୋପନୀୟତା ନୀତି ପଢ଼ନ୍ତୁ।';

  @override
  String get anthropicData =>
      'ଆପଣଙ୍କ ତଥ୍ୟ କେତେ ଦିନ ରଖାଯିବ ଓ କିପରି ବ୍ୟବହାର ହେବ, ତାହା Anthropic ର ନିଜ ନିୟମ ସ୍ଥିର କରେ। ଡିଫଲ୍ଟ ମଡେଲ୍ ପାଇଁ ତଥ୍ୟ 30 ଦିନ ରଖିବା ଆବଶ୍ୟକ। ସମ୍ମତି ଦେବା ପୂର୍ବରୁ ଏହାର ଗୋପନୀୟତା ନୀତି ପଢ଼ନ୍ତୁ।';

  @override
  String get customData =>
      'ଏହି ସର୍ଭର୍ ଯିଏ ଚଲାନ୍ତି, ସେ ଆପଣ ପଠାଉଥିବା ସବୁକିଛି ପଢ଼ିପାରିବେ। କେବଳ ଆପଣ ବିଶ୍ୱାସ କରୁଥିବା ସର୍ଭର୍ ବ୍ୟବହାର କରନ୍ତୁ।';

  @override
  String get sendsPhoto =>
      'ଖାଦ୍ୟ ଚିହ୍ନଟ ପାଇଁ ଆପଣ ବାଛିଥିବା ଭୋଜନର ଫଟୋ, ଛୋଟ କରାଯାଇ ଓ ଲୋକେସନ୍ ବିନା';

  @override
  String get sendsVoice =>
      'ଭଏସ୍ ରେକର୍ଡିଂ, ଯାହାକୁ ଏହି ଫୋନ୍ ପଠାଇବା ପରେ ସଙ୍ଗେ ସଙ୍ଗେ ଡିଲିଟ୍ କରେ';

  @override
  String get sendsNumbers =>
      'ଆପଣ ଯାହା ଲେଖନ୍ତି ଓ ଆପଣ ସବୁଠାରୁ ଅଧିକ ଖାଉଥିବା ଖାଦ୍ୟ। ସାରାଂଶ ପାଇଁ: ସେଭ୍ ହୋଇଥିବା ଭୋଜନ, ଦିନର ମୋଟ ଓ ଆପଣଙ୍କ ଲକ୍ଷ୍ୟ';

  @override
  String get neverSends =>
      'ଆପଣଙ୍କ ଓଜନ କିମ୍ବା ଅନ୍ୟ ଦିନର ଭୋଜନ କେବେ ବି ପଠାଯାଏ ନାହିଁ';

  @override
  String get getKey => 'API କୀ ନିଅନ୍ତୁ';

  @override
  String get readPrivacyPolicy => 'ଗୋପନୀୟତା ନୀତି';

  @override
  String get serverAddress => 'ସର୍ଭର୍ ଠିକଣା';

  @override
  String get apiKey => 'API କୀ';

  @override
  String get apiKeyOptional => 'API କୀ, ଯଦି ଥାଏ';

  @override
  String get keySaved => 'ଗୋଟିଏ API କୀ ସେଭ୍ ଅଛି। ତାହାକୁ ରଖିବାକୁ ଖାଲି ଛାଡ଼ନ୍ତୁ।';

  @override
  String get keyStored =>
      'କେବଳ ଏହି ଫୋନର ସୁରକ୍ଷିତ ଷ୍ଟୋରେଜରେ ରହେ। ବ୍ୟବହାର ପାଇଁ ଆପଣଙ୍କ ପ୍ରଦାନକାରୀ ଆପଣଙ୍କଠାରୁ ପଇସା ନିଅନ୍ତି।';

  @override
  String get jobPhoto => 'ଫଟୋ';

  @override
  String get jobText => 'ଲେଖା';

  @override
  String get jobPhotoDecision => 'ଫଟୋରୁ ବାଛିବା';

  @override
  String get jobTextDecision => 'ଲେଖାରୁ ବାଛିବା';

  @override
  String get jobSummary => 'ସାରାଂଶ';

  @override
  String get jobSpeech => 'କଥାରୁ ଲେଖା';

  @override
  String get jobVoice => 'ପଢ଼ି ଶୁଣାଇବା';

  @override
  String get adultConfirm => 'ମୋ ବୟସ 18 ବର୍ଷ ବା ତା’ଠାରୁ ଅଧିକ';

  @override
  String consent(String provider) {
    return 'ଏହି ତଥ୍ୟ $provider ପାଖକୁ ପଠାଇବାକୁ ମୁଁ ସମ୍ମତ';
  }

  @override
  String get httpsNeeded => 'https:// ରୁ ଆରମ୍ଭ ହେଉଥିବା ଏକ ଠିକଣା ଲେଖନ୍ତୁ';

  @override
  String get modelNeeded =>
      'ଏହି ସର୍ଭର୍ କୌଣସି ତାଲିକା ଦେଲା ନାହିଁ। ଏକ ମଡେଲର ନାମ ଲେଖନ୍ତୁ।';

  @override
  String get keyNeeded => 'ଆପଣଙ୍କ API କୀ ଲେଖନ୍ତୁ।';

  @override
  String get checkingKey => 'API କୀ ଯାଞ୍ଚ ହେଉଛି';

  @override
  String get checkAndUse => 'API କୀ ଯାଞ୍ଚ କରି ବ୍ୟବହାର କରନ୍ତୁ';

  @override
  String providerReady(String provider) {
    return '$provider ପ୍ରସ୍ତୁତ ଅଛି';
  }

  @override
  String get keyRemoved => 'ଏହି ଫୋନରୁ API କୀ ହଟାଗଲା';

  @override
  String get removeKey => 'API କୀ ଓ ସମ୍ମତି ହଟାନ୍ତୁ';

  @override
  String errorAuth(String provider) {
    return '$provider ଏହି API କୀ ଗ୍ରହଣ କଲା ନାହିଁ। ଏହା ସମ୍ପୂର୍ଣ୍ଣ ଅଛି ଓ ଏବେ ବି ସକ୍ରିୟ ଅଛି କି ନାହିଁ ଯାଞ୍ଚ କରନ୍ତୁ।';
  }

  @override
  String errorPayment(String provider) {
    return 'ଆପଣଙ୍କ $provider ଆକାଉଣ୍ଟରେ କ୍ରେଡିଟ୍ ଶେଷ ହୋଇଯାଇଛି।';
  }

  @override
  String errorRateLimited(String provider) {
    return 'ଆପଣଙ୍କ ଆକାଉଣ୍ଟରୁ $provider ପାଖକୁ ଅତ୍ୟଧିକ ଅନୁରୋଧ ଯାଉଛି। ଏକ ମିନିଟ୍ ଅପେକ୍ଷା କରି ପୁଣି ଚେଷ୍ଟା କରନ୍ତୁ।';
  }

  @override
  String errorModel(String provider) {
    return 'ଆପରେ ସେଟ୍ ହୋଇଥିବା ମଡେଲକୁ $provider ଜାଣେ ନାହିଁ। ଅନ୍ୟ ଏକ ମଡେଲ୍ ବାଛନ୍ତୁ।';
  }

  @override
  String errorRefused(String provider) {
    return '$provider ଉତ୍ତର ଦେବାକୁ ମନା କଲା। ଅନ୍ୟ ଉପାୟରେ ଚେଷ୍ଟା କରନ୍ତୁ।';
  }

  @override
  String get errorTooLarge =>
      'ଏହା ପଠାଇବା ପାଇଁ ବହୁତ ବଡ଼। ଛୋଟ ସାଇଜର ଫଟୋ ଦେଇ ଦେଖନ୍ତୁ।';

  @override
  String errorNetwork(String provider) {
    return '$provider ସହ ସଂଯୋଗ ହୋଇପାରିଲା ନାହିଁ। ଆପଣଙ୍କ ଇଣ୍ଟରନେଟ୍ ସଂଯୋଗ ଯାଞ୍ଚ କରନ୍ତୁ।';
  }

  @override
  String errorTimeout(String provider) {
    return '$provider ଉତ୍ତର ଦେବାକୁ ବହୁତ ସମୟ ନେଲା। ପୁଣି ଚେଷ୍ଟା କରନ୍ତୁ।';
  }

  @override
  String get errorNoSpeech =>
      'ଫୋନକୁ ଆଉ ଟିକେ ପାଖରେ ଧରି ପୁଣି ଚେଷ୍ଟା କରନ୍ତୁ, କିମ୍ବା ଆପଣଙ୍କ ଭୋଜନ ଲେଖନ୍ତୁ।';

  @override
  String errorBadResponse(String provider) {
    return '$provider ଦେଇଥିବା ଉତ୍ତରକୁ ଆପ୍ ବ୍ୟବହାର କରିପାରିଲା ନାହିଁ। ପୁଣି ଚେଷ୍ଟା କରନ୍ତୁ।';
  }

  @override
  String errorServer(String provider) {
    return '$provider ରେ ଏବେ କିଛି ସମସ୍ୟା ଅଛି। ପରେ ପୁଣି ଚେଷ୍ଟା କରନ୍ତୁ।';
  }

  @override
  String get errorNotFood =>
      'AI ଏହି ଖାଦ୍ୟକୁ ଜାଣେ ନାହିଁ। ଏହାକୁ ନିଜେ ଯୋଗ କରନ୍ତୁ।';

  @override
  String get errorCancelled => 'ବନ୍ଦ ହେଲା।';

  @override
  String get backupTitle => 'ବ୍ୟାକଅପ୍';

  @override
  String get backupIntro =>
      'ସୁରକ୍ଷିତ ରଖିବା କିମ୍ବା ନୂଆ ଫୋନକୁ ନେବା ପାଇଁ ଗୋଟିଏ ଫାଇଲ୍।';

  @override
  String get passphrase => 'ପାସୱାର୍ଡ';

  @override
  String get passphraseAgain => 'ସେହି ପାସୱାର୍ଡ ପୁଣି ଥରେ';

  @override
  String passphraseShort(int count) {
    return 'ଅତି କମରେ $countଟି ଅକ୍ଷର ବ୍ୟବହାର କରନ୍ତୁ।';
  }

  @override
  String get passphraseMismatch => 'ଦୁଇଟି ପାସୱାର୍ଡ ସମାନ ନୁହେଁ।';

  @override
  String get passphraseNeeded => 'ବ୍ୟାକଅପର ପାସୱାର୍ଡ ଲେଖନ୍ତୁ।';

  @override
  String get passphraseWarning =>
      'ହଜିଯାଇଥିବା ପାସୱାର୍ଡ କେହି ଫେରାଇ ଆଣିପାରିବେ ନାହିଁ। ଏହାକୁ କୌଣସି ସୁରକ୍ଷିତ ସ୍ଥାନରେ ଲେଖି ରଖନ୍ତୁ।';

  @override
  String get showPassphrase => 'ପାସୱାର୍ଡ ଦେଖାନ୍ତୁ';

  @override
  String get hidePassphrase => 'ପାସୱାର୍ଡ ଲୁଚାନ୍ତୁ';

  @override
  String get createBackup => 'ଫାଇଲ୍ ସେଭ୍ କରନ୍ତୁ';

  @override
  String get restoreBackup => 'ବ୍ୟାକଅପ୍ ଫେରାଇ ଆଣନ୍ତୁ';

  @override
  String get backupNotABackup =>
      'ଏହା CaloLens ର ବ୍ୟାକଅପ୍ ନୁହେଁ। ଅନ୍ୟ ଏକ ଫାଇଲ୍ ବାଛନ୍ତୁ।';

  @override
  String get backupTooNew =>
      'ଏହି ବ୍ୟାକଅପ୍ ଆପର ନୂଆ ସଂସ୍କରଣରେ ତିଆରି। ପ୍ରଥମେ CaloLens ଅପଡେଟ୍ କରନ୍ତୁ।';

  @override
  String get backupWrongPassphrase =>
      'ପାସୱାର୍ଡ ଭୁଲ ଅଛି, କିମ୍ବା ଫାଇଲଟି ବଦଳାଯାଇଛି।';

  @override
  String get backupDamaged => 'ବ୍ୟାକଅପ୍ ଖରାପ ହୋଇଯାଇଛି। କିଛି ବଦଳାଯାଇ ନାହିଁ।';

  @override
  String get summaries => 'ସାରାଂଶ';

  @override
  String get aiSummaries => 'AI ସାରାଂଶ';

  @override
  String get aiSummariesNote =>
      'ଆପଣ ନିଶ୍ଚିତ କରିଥିବା ସଂଖ୍ୟାରୁ ଆପଣଙ୍କ AI ପ୍ରଦାନକାରୀ ଲେଖନ୍ତି';

  @override
  String get summaryLanguage => 'ସାରାଂଶର ଭାଷା';

  @override
  String get foodISeeMost => 'ମୁଁ ସବୁଠାରୁ ଅଧିକ ଖାଉଥିବା ଖାଦ୍ୟ';

  @override
  String get southIndian => 'ଦକ୍ଷିଣ ଭାରତୀୟ';

  @override
  String get northIndian => 'ଉତ୍ତର ଭାରତୀୟ';

  @override
  String get privacyAndNumbers => 'ଗୋପନୀୟତା ଓ ସଂଖ୍ୟା';

  @override
  String get hideNumbers => 'ସଂଖ୍ୟା ଲୁଚାନ୍ତୁ';

  @override
  String get hideNumbersNote => 'କ୍ୟାଲୋରୀ ନ ଦେଖି ନିଜ ଖାଦ୍ୟ ଡାଏରୀରେ ଲେଖନ୍ତୁ';

  @override
  String get keepPhotos => 'ଭୋଜନର ଫଟୋ ରଖନ୍ତୁ';

  @override
  String get keepPhotosNote =>
      'କେବଳ ଏହି ଫୋନରେ। ଆପଣ ପ୍ରତ୍ୟେକଟିକୁ ଡିଲିଟ୍ କରିପାରିବେ।';

  @override
  String get barcodeLookup => 'ପ୍ୟାକେଟ୍ ଖାଦ୍ୟ ଅନଲାଇନରେ ଖୋଜନ୍ତୁ';

  @override
  String get barcodeLookupNote =>
      'ବାରକୋଡ୍ ନମ୍ବର, କିମ୍ବା ଆପଣ ଖୋଜୁଥିବା ଶବ୍ଦ, Open Food Facts ପାଖକୁ ପଠାଏ';

  @override
  String get dataTitle => 'ତଥ୍ୟ';

  @override
  String get aiActivity => 'AI ପାଖକୁ କ’ଣ ପଠାଯାଇଛି';

  @override
  String get privacyIntro =>
      'ଏହି ତାଲିକା ଆପଣଙ୍କ ଫୋନରେ ହିଁ ରହେ। ଏଥିରେ ଫଟୋ ଓ ରେକର୍ଡିଂ ରଖାଯାଏ ନାହିଁ।';

  @override
  String get nothingSent => 'ତାଲିକା ଖାଲି ଅଛି।';

  @override
  String requests(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countଟି ଅନୁରୋଧ',
      one: '$countଟି ଅନୁରୋଧ',
    );
    return '$_temp0';
  }

  @override
  String get latestRequests => 'ସଦ୍ୟତମ ଅନୁରୋଧ';

  @override
  String get failed => 'ବିଫଳ';

  @override
  String get kindPhoto => 'ଭୋଜନର ଫଟୋ';

  @override
  String get kindText => 'ଲେଖାଯାଇଥିବା କିମ୍ବା କୁହାଯାଇଥିବା କଥା';

  @override
  String get kindDecide => 'ଭୋଜନ ବିଷୟରେ ପ୍ରଶ୍ନ';

  @override
  String get kindSummary => 'ସାରାଂଶ ପାଇଁ ଭୋଜନର ସଂଖ୍ୟା';

  @override
  String get kindSpeech => 'ଭଏସ୍ ରେକର୍ଡିଂ';

  @override
  String get kindVoice => 'ପଢ଼ି ଶୁଣାଇବା ପାଇଁ ସାରାଂଶର ଲେଖା';

  @override
  String get kindEstimate => 'ଗୋଟିଏ ଖାଦ୍ୟର ନାମ';

  @override
  String get deleteHistory => 'ଏହି ଇତିହାସ ଡିଲିଟ୍ କରନ୍ତୁ';

  @override
  String get deleteHistoryBody =>
      'ଏହାକୁ ଡିଲିଟ୍ କଲେ ମଧ୍ୟ, କୌଣସି ପ୍ରଦାନକାରୀ ନିଜ ପାଖରେ ତଥ୍ୟ ରଖିଥିଲେ ତାହା ଡିଲିଟ୍ ହୁଏ ନାହିଁ।';

  @override
  String get sourcesTitle => 'ତଥ୍ୟ ଓ ଲାଇସେନ୍ସ';

  @override
  String get usdaBody =>
      'ଅନେକ ମୌଳିକ ଖାଦ୍ୟର ତଥ୍ୟ ଆମେରିକାର କୃଷି ବିଭାଗ (USDA) ରୁ ଆସିଛି। ଏହି ତଥ୍ୟ ପବ୍ଲିକ୍ ଡୋମେନରେ ଅଛି (CC0)। USDA ଏହି ଆପକୁ ଅନୁମୋଦନ କରେ ନାହିଁ।';

  @override
  String get recipesTitle => 'CaloLens ରେସିପି';

  @override
  String get recipesBody =>
      'ଭାରତୀୟ ବ୍ୟଞ୍ଜନଗୁଡ଼ିକର ହିସାବ ଆମ ନିଜ ରେସିପି ଏବଂ USDA ଓ ବ୍ରିଟେନ ତଥ୍ୟର ସାମଗ୍ରୀରୁ ହୋଇଛି। ଏଗୁଡ଼ିକ ପ୍ରାଥମିକ ଡ୍ରାଫ୍ଟ, ଯାହାକୁ ଏପର୍ଯ୍ୟନ୍ତ କେହି ଓଜନ କରି ଯାଞ୍ଚ କରିନାହାନ୍ତି। ଆପଣଙ୍କ ରନ୍ଧା ବହୁତ ଅଲଗା ହୋଇପାରେ, ବିଶେଷକରି ତେଲରେ।';

  @override
  String get offBody =>
      'ପ୍ୟାକେଟ୍ ଖାଦ୍ୟର ତଥ୍ୟ Open Food Facts ଓ ଏହାର ସ୍ୱେଚ୍ଛାସେବୀମାନଙ୍କଠାରୁ ଆସେ, Open Database License (ODbL) ଅଧୀନରେ। ଏଗୁଡ଼ିକୁ ଅନ୍ୟ ଖାଦ୍ୟଠାରୁ ଅଲଗା ରଖାଯାଏ।';

  @override
  String get rangesTitle => 'କ୍ୟାଲୋରୀ ପରିସର ବିଷୟରେ';

  @override
  String get rangesBody =>
      'ଭୋଜନ ଯାଞ୍ଚ କରିବା ବେଳେ ଆପଣ ଦେଖୁଥିବା ପରିସର ଏକ ଧାରଣା, ମପାଯାଇଥିବା ତ୍ରୁଟି ନୁହେଁ: ଓଜନ କରାଯାଇଥିବା ଖାଦ୍ୟ ପାଇଁ ପ୍ରାୟ 10%, ଘରୋଇ ମାପ ପାଇଁ 20%, ଲେଖାଯାଇଥିବା କିମ୍ବା କୁହାଯାଇଥିବା ପରିମାଣ ପାଇଁ 25% ଓ ଫଟୋ ପାଇଁ 35%।';

  @override
  String databaseVersion(String version) {
    return 'ଖାଦ୍ୟ ଡାଟାବେସ୍ $version';
  }

  @override
  String get softwareLicences => 'ସଫ୍ଟୱେର୍ ଲାଇସେନ୍ସ';

  @override
  String get legalese => 'AGPL-3.0 ଲାଇସେନ୍ସ ଅଧୀନରେ ମୁକ୍ତ ସଫ୍ଟୱେର୍।';

  @override
  String get welcomeBody =>
      'ଭାରତୀୟ ଓ ଅନ୍ୟ ଭୋଜନର କ୍ୟାଲୋରୀ, ଏହି ଫୋନରେ ଏନକ୍ରିପ୍ଟ ହୋଇ ରହେ। କୌଣସି ଆକାଉଣ୍ଟ ନାହିଁ, କୌଣସି CaloLens ସର୍ଭର୍ ନାହିଁ।';

  @override
  String get quickMatch => 'ଶୀଘ୍ର ଚିହ୍ନଟ';

  @override
  String get quickMatchBody =>
      'ଏହି ଫୋନରେ ହିଁ ଫଟୋରୁ ସମ୍ଭାବ୍ୟ ବ୍ୟଞ୍ଜନର ନାମ ଦେଖାଏ, AI ପ୍ରଦାନକାରୀ ଓ ଇଣ୍ଟରନେଟ୍ ବିନା। ଠିକ୍ ବ୍ୟଞ୍ଜନ ଓ ପରିମାଣ ଆପଣ ବାଛନ୍ତି।';

  @override
  String get quickMatchAskBody =>
      'ଫାଇଲଟି Hugging Face ରୁ ଆସେ ଓ ଆପଣଙ୍କ ଫୋନରେ ସେତିକି ଜାଗା ନିଏ। ଆପଣଙ୍କ ଡାଟା ସୀମିତ ଥିଲେ Wi-⁠Fi ବ୍ୟବହାର କରନ୍ତୁ।';

  @override
  String get quickMatchFailed =>
      'ଡାଉନଲୋଡ୍ ଅଟକିଗଲା। ଆପଣଙ୍କ ଇଣ୍ଟରନେଟ୍ ସଂଯୋଗ ଯାଞ୍ଚ କରନ୍ତୁ, ତା’ପରେ ଯେଉଁଠାରେ ଅଟକିଥିଲା ସେଠାରୁ ଜାରି ରଖନ୍ତୁ।';

  @override
  String quickMatchRemove(int mb) {
    return 'ହଟାନ୍ତୁ ($mb MB)';
  }

  @override
  String get quickMatchUse => 'ଏହି ଫୋନରେ ଚିହ୍ନନ୍ତୁ';

  @override
  String get quickMatchPick => 'ଏଥିରୁ କେଉଁଟି?';

  @override
  String get quickMatchBroken =>
      'ଶୀଘ୍ର ଚିହ୍ନଟ ଏହି ଫୋନରେ କାମ କଲା ନାହିଁ। ତା’ ବଦଳରେ ଖାଦ୍ୟଟି ଖୋଜନ୍ତୁ।';

  @override
  String get textSource =>
      'ପୁଷ୍ଟି ତାଲିକା PaddlePaddle ର PP-OCRv6 ଦ୍ୱାରା ପଢ଼ାଯାଏ, Apache 2.0 ଲାଇସେନ୍ସ ଅଧୀନରେ। CaloLens ଏହାକୁ ଫୋନ୍ ପାଇଁ ରୂପାନ୍ତର କରିଛି।';

  @override
  String get quickMatchSource =>
      'ଫଟୋରୁ ସମ୍ଭାବ୍ୟ ବ୍ୟଞ୍ଜନ ଦେଖାଇବା ପାଇଁ Google ର SigLIP 2 ବ୍ୟବହାର ହୁଏ, ଯାହାକୁ litert-community ଫୋନ୍ ପାଇଁ ରୂପାନ୍ତର କରିଛି, Apache 2.0 ଲାଇସେନ୍ସ ଅଧୀନରେ।';

  @override
  String downloaded(int percent, int mb) {
    return '$mb MB ର $percent%';
  }

  @override
  String get startFailedTitle => 'ଆପଣଙ୍କ ଡାଏରୀ ଖୋଲିଲା ନାହିଁ';

  @override
  String get startFailed =>
      'ଆପର ତଥ୍ୟ ଖୋଲିବା ବେଳେ କିଛି ଭୁଲ ହେଲା। ଆପଣଙ୍କ ଡାଏରୀ ବଦଳି ନାହିଁ।';

  @override
  String get startKeyLost =>
      'ଆପଣଙ୍କ ଡାଏରୀର ଲକ୍ ଖୋଲୁଥିବା ଚାବି ମିଳୁନାହିଁ କିମ୍ବା ମେଳ ଖାଉନାହିଁ। ଫୋନ୍ ରିଷ୍ଟାର୍ଟ କଲେ ବେଳେବେଳେ ଠିକ୍ ହୋଇଯାଏ। ଆପଣଙ୍କ ଡାଏରୀ ଫାଇଲ୍ ବଦଳି ନାହିଁ।';

  @override
  String get startOver => 'ନୂଆ ଡାଏରୀ ଆରମ୍ଭ କରନ୍ତୁ';

  @override
  String get startOverTitle => 'ନୂଆ ଡାଏରୀ ଆରମ୍ଭ କରିବେ?';

  @override
  String get startOverBody =>
      'ପୁରୁଣା ଡାଏରୀକୁ ଅଲଗା ରଖାଯାଏ, ଡିଲିଟ୍ କରାଯାଏ ନାହିଁ, କିନ୍ତୁ ଆପ୍ ଆଉ ତାହାକୁ ପଢ଼ିପାରିବ ନାହିଁ। ଆପଣଙ୍କ ପାଖରେ ବ୍ୟାକଅପ୍ ଫାଇଲ୍ ଥିଲେ, ତାହାକୁ ନୂଆ ଡାଏରୀକୁ ଫେରାଇ ଆଣିପାରିବେ।';

  @override
  String get addAgain => 'ପୁଣି ଯୋଗ କରନ୍ତୁ';

  @override
  String addedMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countଟି ଖାଦ୍ୟ ଯୋଗ ହେଲା',
      one: '$countଟି ଖାଦ୍ୟ ଯୋଗ ହେଲା',
    );
    return '$_temp0';
  }

  @override
  String addTo(String slot) {
    return '$slot ପାଇଁ ଯୋଗ କରନ୍ତୁ';
  }

  @override
  String chosen(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countଟି ଖାଦ୍ୟ',
      one: '$countଟି ଖାଦ୍ୟ',
    );
    return '$_temp0';
  }

  @override
  String lessOf(String food) {
    return '$food କମାନ୍ତୁ';
  }

  @override
  String moreOf(String food) {
    return '$food ବଢ଼ାନ୍ତୁ';
  }

  @override
  String quickAdd(String food) {
    return '$food ଯୋଗ କରନ୍ତୁ';
  }

  @override
  String quickRemove(String food) {
    return '$food କାଢ଼ନ୍ତୁ';
  }

  @override
  String get chooseDay => 'ଦିନ ବାଛନ୍ତୁ';

  @override
  String dayLogged(String day) {
    return '$day, କିଛି ଲେଖାଯାଇଛି';
  }

  @override
  String get setGoalNote => 'ପ୍ରତିଦିନ ଲକ୍ଷ୍ୟ ତୁଳନାରେ କେତେ ଖାଇଲେ ଦେଖନ୍ତୁ';

  @override
  String get tryExample => 'ଏଥିରୁ ଗୋଟିଏ ଚେଷ୍ଟା କରନ୍ତୁ';

  @override
  String get example1 => '2ଟି ଇଡଲି ଆଉ ସମ୍ବର';

  @override
  String get example2 => 'ଡାଲି ଆଉ 2ଟି ରୁଟି';

  @override
  String get example3 => '1 ପ୍ଲେଟ୍ ଚିକେନ୍ ବିରିୟାନି';

  @override
  String get log => 'ଲେଖନ୍ତୁ';

  @override
  String ofGrams(String grams) {
    return '/ $grams g';
  }

  @override
  String get eatenToday => 'kcal ଆଜି ଖାଇଛନ୍ତି';

  @override
  String get eatenThen => 'kcal ଖାଇଥିଲେ';

  @override
  String kcalLeft(String kcal) {
    return '$kcal kcal ବାକି ଅଛି';
  }

  @override
  String kcalOver(String kcal) {
    return '$kcal kcal ଅଧିକ';
  }

  @override
  String goalOf(String kcal) {
    return 'ଲକ୍ଷ୍ୟ $kcal';
  }

  @override
  String get offlineChoice => 'କେବଳ ଏହି ଫୋନ୍';

  @override
  String get offlineChoiceNote =>
      'କିଛି ପଠାଯାଏ ନାହିଁ। ଲେଖନ୍ତୁ, ଖୋଜନ୍ତୁ କିମ୍ବା ସ୍କାନ୍ କରନ୍ତୁ';

  @override
  String get aiOff => 'AI ବନ୍ଦ ଅଛି';

  @override
  String nowInUse(String provider) {
    return '$provider ବ୍ୟବହାରରେ ଅଛି';
  }

  @override
  String whatItGets(String provider) {
    return '$provider କ’ଣ ପାଏ';
  }

  @override
  String get whatServerGets => 'ଆପଣଙ୍କ ସର୍ଭର୍ କ’ଣ ପାଏ';

  @override
  String get yourKey => 'ଆପଣଙ୍କ API କୀ';

  @override
  String get yourServer => 'ଆପଣଙ୍କ ସର୍ଭର୍';

  @override
  String get paste => 'ପେଷ୍ଟ କରନ୍ତୁ';

  @override
  String get nothingToPaste =>
      'ପେଷ୍ଟ କରିବାକୁ କିଛି ନାହିଁ। ପ୍ରଥମେ ଆପଣଙ୍କ API କୀ କପି କରନ୍ତୁ।';

  @override
  String get showKey => 'API କୀ ଦେଖାନ୍ତୁ';

  @override
  String get hideKey => 'API କୀ ଲୁଚାନ୍ତୁ';

  @override
  String get modelName => 'ମଡେଲର ନାମ';

  @override
  String get modelNameHelp =>
      'ଆପଣଙ୍କ ସର୍ଭରର ତାଲିକାରୁ ବାଛିବାକୁ ଏହାକୁ ଖାଲି ଛାଡ଼ନ୍ତୁ';

  @override
  String get checkAndSave => 'ଯାଞ୍ଚ କରି ସେଭ୍ କରନ୍ତୁ';

  @override
  String get tickBoth => 'ଆଗକୁ ଯିବାକୁ ଦୁଇଟିଯାକ ବକ୍ସରେ ଟିକ୍ ଦିଅନ୍ତୁ';

  @override
  String get startDiary => 'ମୋ ଡାଏରୀ ଆରମ୍ଭ କରନ୍ତୁ';

  @override
  String get quickMatchOffer => 'ଫଟୋରୁ ବ୍ୟଞ୍ଜନ ଚିହ୍ନଟ, ଅଫଲାଇନ୍';

  @override
  String get quickMatchOn => 'ପ୍ରସ୍ତୁତ, ଅଫଲାଇନରେ କାମ କରେ';

  @override
  String get quickMatchStopped => 'ଶେଷ ହୋଇନାହିଁ';

  @override
  String downloadSize(int mb) {
    return '$mb MB ଡାଉନଲୋଡ୍ କରନ୍ତୁ';
  }

  @override
  String get continueDownload => 'ଡାଉନଲୋଡ୍ ଜାରି ରଖନ୍ତୁ';

  @override
  String get quickMatchRemoveTitle => 'ଶୀଘ୍ର ଚିହ୍ନଟ ହଟାଇବେ?';

  @override
  String quickMatchRemoveBody(int mb) {
    return 'ଏହାକୁ ପୁଣି ବ୍ୟବହାର କରିବାକୁ ଆପଣଙ୍କୁ ଆଉ ଥରେ $mb MB ଡାଉନଲୋଡ୍ କରିବାକୁ ହେବ।';
  }

  @override
  String get whatDidYouEat => 'ଆପଣ କ’ଣ ଖାଇଲେ?';

  @override
  String get typeHint => 'କିମ୍ବା ଲେଖନ୍ତୁ, ଯେପରି 3ଟି ଦୋସା ଆଉ ଚଟଣି';

  @override
  String get speakReady => 'ଟାପ୍ କରି କୁହନ୍ତୁ';

  @override
  String get speakReadyNote => 'ଆପଣ କ’ଣ ଖାଇଲେ, ନିଜ ଭାଷାରେ କୁହନ୍ତୁ';

  @override
  String secondsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ସେକେଣ୍ଡ ବାକି',
      one: '$count ସେକେଣ୍ଡ ବାକି',
    );
    return '$_temp0';
  }

  @override
  String get writingDown => 'ଲେଖାଯାଉଛି';

  @override
  String get speakInstead => 'ଲେଖିବା ବଦଳରେ କୁହନ୍ତୁ';

  @override
  String get speakSetUp => 'ଆପଣଙ୍କ ଭୋଜନ କୁହନ୍ତୁ';

  @override
  String get speakAgain => 'ପୁଣି କୁହନ୍ତୁ';

  @override
  String get noMicrophone => 'ମାଇକ୍ରୋଫୋନ୍ ବନ୍ଦ ଅଛି';

  @override
  String get photoTipTitle => 'ପୂରା ପ୍ଲେଟ୍ ଫଟୋରେ ରଖନ୍ତୁ';

  @override
  String get photoLoading => 'ପ୍ରସ୍ତୁତ ହେଉଛି';

  @override
  String get otherPhoto => 'ଅନ୍ୟ ଫଟୋ ବାଛନ୍ତୁ';

  @override
  String get newPhoto => 'ନୂଆ ଫଟୋ ନିଅନ୍ତୁ';

  @override
  String get photoReaders => 'ଆପଣଙ୍କ ଫଟୋ କିଏ ଦେଖିବ?';

  @override
  String get photoAi => 'ଏକ AI ପ୍ରଦାନକାରୀ';

  @override
  String get photoAiNote =>
      'ପ୍ରତ୍ୟେକ ଖାଦ୍ୟ ଓ ତା’ର ପରିମାଣ ଚିହ୍ନେ। ଆପଣଙ୍କ ନିଜ API କୀ ଦରକାର।';

  @override
  String get searchTheFood => 'ଖାଦ୍ୟ ଖୋଜନ୍ତୁ';

  @override
  String get noneOfThese => 'ଏଥିରୁ କୌଣସିଟି ନୁହେଁ? ଖୋଜନ୍ତୁ';

  @override
  String get noFoodTitle => 'କୌଣସି ଖାଦ୍ୟ ମିଳିଲା ନାହିଁ';

  @override
  String get cameraClosed => 'କ୍ୟାମେରା ଖୋଲିଲା ନାହିଁ';

  @override
  String get lookingUp => 'ଖୋଜାଯାଉଛି';

  @override
  String get chooseAmount => 'ପରିମାଣ ବାଛନ୍ତୁ';

  @override
  String get cameraStarting => 'କ୍ୟାମେରା ଖୋଲୁଛି';

  @override
  String get scannerDenied =>
      'CaloLens କୁ କ୍ୟାମେରା ବ୍ୟବହାର କରିବାର ଅନୁମତି ନାହିଁ। ଫୋନର ସେଟିଂସରେ ଅନୁମତି ଦିଅନ୍ତୁ, କିମ୍ବା ନମ୍ବରଟି ଲେଖନ୍ତୁ।';

  @override
  String get scannerFailed => 'ପୁଣି ଚେଷ୍ଟା କରନ୍ତୁ, କିମ୍ବା ନମ୍ବରଟି ଲେଖନ୍ତୁ।';

  @override
  String get lightOn => 'ଲାଇଟ୍ ଅନ୍ କରନ୍ତୁ';

  @override
  String get lightOff => 'ଲାଇଟ୍ ଅଫ୍ କରନ୍ତୁ';

  @override
  String get barcodeDigits => '8 ରୁ 14ଟି ଅଙ୍କ';

  @override
  String get barcodeOffTitle => 'ଅନଲାଇନ୍ ଖୋଜିବା ବନ୍ଦ ଅଛି';

  @override
  String get barcodeTurnOn => 'ଅନ୍ କରି ଖୋଜନ୍ତୁ';

  @override
  String get failedKey => 'API କୀ କାମ କରୁନାହିଁ';

  @override
  String get failedCredit => 'କ୍ରେଡିଟ୍ ଶେଷ';

  @override
  String get failedBusy => 'ଅତ୍ୟଧିକ ଅନୁରୋଧ';

  @override
  String get failedModel => 'ଅଜଣା ମଡେଲ୍';

  @override
  String get failedNetwork => 'ସଂଯୋଗ ନାହିଁ';

  @override
  String get failedSlow => 'ବହୁତ ସମୟ ଲାଗିଲା';

  @override
  String get failedSpeech => 'କିଛି କଥା ଶୁଣାଗଲା ନାହିଁ';

  @override
  String get failedOther => 'ତାହା କାମ କଲା ନାହିଁ';

  @override
  String quickMatchNote(int mb) {
    return 'ଏହି ଫୋନରେ ସମ୍ଭାବ୍ୟ ବ୍ୟଞ୍ଜନର ନାମ ଦେଖାଏ, AI କିମ୍ବା ଇଣ୍ଟରନେଟ୍ ବିନା। $mb MB।';
  }

  @override
  String get quickMatchLooking => 'ଏହି ଫୋନରେ ଖୋଜାଯାଉଛି';

  @override
  String get kcalInMeal => 'kcal ଏହି ଭୋଜନରେ';

  @override
  String foodsInMeal(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ଖାଦ୍ୟ ଏହି ଭୋଜନରେ',
      one: 'ଖାଦ୍ୟ ଏହି ଭୋଜନରେ',
    );
    return '$_temp0';
  }

  @override
  String get foods => 'ଖାଦ୍ୟ';

  @override
  String get mealNotSaved => 'ଭୋଜନ ସେଭ୍ ହୋଇନାହିଁ';

  @override
  String get changesNotSaved => 'ପରିବର୍ତ୍ତନ ସେଭ୍ ହୋଇନାହିଁ';

  @override
  String get saveFailed => 'ଭୋଜନଟି ସେଭ୍ ହେଲା ନାହିଁ। ପୁଣି ଚେଷ୍ଟା କରନ୍ତୁ।';

  @override
  String fatNote(String level) {
    return 'ତେଲ କିମ୍ବା ଘିଅ: $level';
  }

  @override
  String ourGuess(String amount) {
    return 'ଆମ ଅନୁମାନ: $amount';
  }

  @override
  String get otherAmount => 'ଅନ୍ୟ';

  @override
  String get noFoodsLeft =>
      'ଏହି ଭୋଜନ ଖାଲି ଅଛି। ସେଭ୍ କରିବାକୁ ଏକ ଖାଦ୍ୟ ଯୋଗ କରନ୍ତୁ।';

  @override
  String get searchFood => 'ଏହାକୁ ଖୋଜନ୍ତୁ';

  @override
  String kcalFrom(String foods) {
    return 'kcal, $foods ରୁ';
  }

  @override
  String leftToday(String kcal) {
    return 'ଆଜି ଆଉ $kcal kcal ବାକି ଅଛି';
  }

  @override
  String noSummary(String reason) {
    return 'ଏଥର ସାରାଂଶ ନାହିଁ। $reason';
  }

  @override
  String get stopReading => 'ପଢ଼ିବା ବନ୍ଦ କରନ୍ତୁ';

  @override
  String get kcalUnit => 'kcal';

  @override
  String get searchAnyLanguage => 'ଯେକୌଣସି ଖାଦ୍ୟ, ଯେକୌଣସି ଭାଷା';

  @override
  String get searchAnyLanguageBody =>
      'ଇଣ୍ଟରନେଟ୍ ବିନା ମଧ୍ୟ ଖୋଜିହୁଏ। ଗୋଟିଏ ଚେଷ୍ଟା କରନ୍ତୁ:';

  @override
  String get tryEnglish => 'idli';

  @override
  String get tryMalayalam => 'ചോറ്';

  @override
  String get tryHindi => 'दाल';

  @override
  String get noResultsBody =>
      'କମ୍ ଅକ୍ଷର କିମ୍ବା ଅନ୍ୟ ବନାନ ଚେଷ୍ଟା କରନ୍ତୁ। କିମ୍ବା ଏହାକୁ ଥରେ ଯୋଗ କରନ୍ତୁ, ପରବର୍ତ୍ତୀ ଥର ଏହା ଏଠାରେ ମିଳିବ।';

  @override
  String get dishesNote =>
      'ବ୍ୟଞ୍ଜନଗୁଡ଼ିକ ଆମ ନିଜ ରେସିପିରୁ ଆସେ, ଯାହା ଏବେ ବି ଡ୍ରାଫ୍ଟ। ମୌଳିକ ଖାଦ୍ୟଗୁଡ଼ିକ USDA ଓ ବ୍ରିଟେନରୁ ଆସେ।';

  @override
  String get tagYours => 'ଆପଣଙ୍କ';

  @override
  String editNamed(String food) {
    return '$food ବଦଳାନ୍ତୁ';
  }

  @override
  String get chosenFoods => 'ବଛାଯାଇଥିବା ଖାଦ୍ୟ';

  @override
  String get showChosen => 'ବଛାଯାଇଥିବା ଖାଦ୍ୟ ଦେଖାନ୍ତୁ';

  @override
  String takenOut(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countଟି ଖାଦ୍ୟ କଢ଼ାଗଲା',
      one: '$countଟି ଖାଦ୍ୟ କଢ଼ାଗଲା',
    );
    return '$_temp0';
  }

  @override
  String get newFood => 'ନୂଆ ଖାଦ୍ୟ';

  @override
  String get saveFood => 'ଖାଦ୍ୟ ସେଭ୍ କରନ୍ତୁ';

  @override
  String get foodDeleted => 'ଖାଦ୍ୟ ଡିଲିଟ୍ ହେଲା। ଡାଏରୀରେ ଲେଖାଯାଇଥିବା ଭୋଜନ ରହିବ।';

  @override
  String get nameNeeded => 'ଖାଦ୍ୟଟିର ଏକ ନାମ ଦିଅନ୍ତୁ।';

  @override
  String get kcalNeeded => 'kcal ଲେଖନ୍ତୁ।';

  @override
  String get energyIn => 'ଶକ୍ତିର ପରିମାଣ';

  @override
  String get hundredGrams => '100 g';

  @override
  String oneOf(String unit) {
    return '1 $unit';
  }

  @override
  String oneWeighs(String unit) {
    return '1 $unit ର ଓଜନ';
  }

  @override
  String get usualWeight => 'ଏହା ସାଧାରଣ ଓଜନ। ଆପଣଙ୍କର ଅଲଗା ହେଲେ ବଦଳାନ୍ତୁ।';

  @override
  String get energyWorkedOut =>
      'ପ୍ରୋଟିନ୍, କାର୍ବୋହାଇଡ୍ରେଟ୍ ଓ ଫ୍ୟାଟରୁ ହିସାବ ହୋଇଛି';

  @override
  String kcalTooHigh(String grams, String max) {
    return '$grams g ଖାଦ୍ୟରେ ସର୍ବାଧିକ $max kcal ଥାଏ।';
  }

  @override
  String isForOne(String unit) {
    return 'ଏହା 1 $unit ପାଇଁ';
  }

  @override
  String get macros => 'ପ୍ରୋଟିନ୍, କାର୍ବୋହାଇଡ୍ରେଟ୍ ଓ ଫ୍ୟାଟ୍';

  @override
  String get optional => 'ଇଚ୍ଛାଧୀନ';

  @override
  String macrosAddUp(String kcal, String typed) {
    return 'ଏଗୁଡ଼ିକର ମୋଟ ପ୍ରାୟ $kcal kcal ହୁଏ, $typed ନୁହେଁ।';
  }

  @override
  String useKcal(String kcal) {
    return '$kcal kcal ବ୍ୟବହାର କରନ୍ତୁ';
  }

  @override
  String get brandAndMeasure => 'ବ୍ରାଣ୍ଡ ଓ ମାପ';

  @override
  String get brand => 'ବ୍ରାଣ୍ଡ';

  @override
  String get trendsAverage => 'kcal ଦିନକୁ, ହାରାହାରି';

  @override
  String get trendsTodayOnly => 'kcal ଆଜି ଏପର୍ଯ୍ୟନ୍ତ';

  @override
  String trendsOneDay(String day) {
    return '$day ଦିନର kcal';
  }

  @override
  String nearGoal(String goal) {
    return 'ଆପଣଙ୍କ ଲକ୍ଷ୍ୟ $goal ର ପାଖାପାଖି।';
  }

  @override
  String underGoal(String kcal, String goal) {
    return 'ଆପଣଙ୍କ ଲକ୍ଷ୍ୟ $goal ଠାରୁ $kcal kcal କମ୍।';
  }

  @override
  String overGoal(String kcal, String goal) {
    return 'ଆପଣଙ୍କ ଲକ୍ଷ୍ୟ $goal ଠାରୁ $kcal kcal ଅଧିକ।';
  }

  @override
  String betweenDays(String low, String high) {
    return 'ଦିନ ଅନୁସାରେ $low ରୁ $high kcal ମଧ୍ୟରେ।';
  }

  @override
  String get averageSoon => 'ପ୍ରଥମ ପୂରା ଦିନ ପରେ ଆପଣଙ୍କ ହାରାହାରି ଦେଖାଯିବ।';

  @override
  String fromFullDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countଟି ପୂରା ଦିନର ହିସାବରୁ।',
      one: '$countଟି ପୂରା ଦିନର ହିସାବରୁ।',
    );
    return '$_temp0';
  }

  @override
  String get todayLater => 'ଆଜିର ଦିନ ସରିଲା ପରେ ହିସାବକୁ ନିଆଯିବ।';

  @override
  String factsSoon(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'କ’ଣ ବିଶେଷ ଅଛି ଦେଖିବାକୁ ଆଉ $count ଦିନ ଡାଏରୀରେ ଲେଖନ୍ତୁ।',
      one: 'କ’ଣ ବିଶେଷ ଅଛି ଦେଖିବାକୁ ଆଉ $count ଦିନ ଡାଏରୀରେ ଲେଖନ୍ତୁ।',
    );
    return '$_temp0';
  }

  @override
  String factTarget(int hit, int days) {
    return '$days ଦିନରୁ $hit ଦିନ ଲକ୍ଷ୍ୟରେ';
  }

  @override
  String factTargetNote(String goal) {
    return '$goal ଠାରୁ ସର୍ବାଧିକ 10% କମ୍ ବା ଅଧିକ';
  }

  @override
  String factMore(String kcal) {
    return 'ଦିନକୁ $kcal kcal ଅଧିକ';
  }

  @override
  String factLess(String kcal) {
    return 'ଦିନକୁ $kcal kcal କମ୍';
  }

  @override
  String factThanBefore(int count) {
    return 'ପୂର୍ବ $count ଦିନ ତୁଳନାରେ';
  }

  @override
  String get factSame => 'ପ୍ରାୟ ସମାନ ଶକ୍ତି';

  @override
  String factAsBefore(int count) {
    return 'ପୂର୍ବ $count ଦିନ ଭଳି';
  }

  @override
  String factWeekendMore(String kcal) {
    return 'ସପ୍ତାହାନ୍ତରେ $kcal kcal ଅଧିକ';
  }

  @override
  String factWeekendLess(String kcal) {
    return 'ସପ୍ତାହାନ୍ତରେ $kcal kcal କମ୍';
  }

  @override
  String get factWeekendNote => 'ସପ୍ତାହର ଅନ୍ୟ ଦିନ ତୁଳନାରେ';

  @override
  String factHighest(String day) {
    return 'ସବୁଠାରୁ ଅଧିକ $day ଦିନ';
  }

  @override
  String get factHighestToday => 'ସବୁଠାରୁ ଅଧିକ ଆଜି';

  @override
  String factProtein(String grams) {
    return 'ଦିନକୁ $grams g ପ୍ରୋଟିନ୍';
  }

  @override
  String factProteinShort(String grams) {
    return 'ଲକ୍ଷ୍ୟଠାରୁ $grams g କମ୍';
  }

  @override
  String get factProteinNear => 'ଆପଣଙ୍କ ଲକ୍ଷ୍ୟର ପାଖାପାଖି';

  @override
  String get factProteinReached => 'ଲକ୍ଷ୍ୟ ପୂରଣ ହେଲା';

  @override
  String get touchBar => 'କୌଣସି ଦିନ ଦେଖିବାକୁ ଚାର୍ଟରେ ତା’ର ସ୍ତମ୍ଭକୁ ଛୁଅନ୍ତୁ';

  @override
  String get notLogged => 'ଲେଖାଯାଇ ନାହିଁ';

  @override
  String get todaySoFar => 'ଆଜି ଏପର୍ଯ୍ୟନ୍ତ';

  @override
  String get goalWord => 'ଲକ୍ଷ୍ୟ';

  @override
  String get averageWord => 'ହାରାହାରି';

  @override
  String openDay(String day) {
    return '$day ଖୋଲନ୍ତୁ';
  }

  @override
  String barsWords(int days, String said, int empty) {
    String _temp0 = intl.Intl.pluralLogic(
      empty,
      locale: localeName,
      other: '$empty ଦିନ କିଛି ଲେଖାଯାଇ ନାହିଁ।',
      one: '$empty ଦିନ କିଛି ଲେଖାଯାଇ ନାହିଁ।',
      zero: 'ପ୍ରତ୍ୟେକ ଦିନ କିଛି ଲେଖାଯାଇଛି।',
    );
    return '$days ଦିନର ସ୍ତମ୍ଭ ଚାର୍ଟ। $said। $_temp0';
  }

  @override
  String get averageDay => 'ଏକ ହାରାହାରି ଦିନ';

  @override
  String get macroShare =>
      'ଆପଣଙ୍କ ଶକ୍ତିରେ ଯାହାର ଯେତିକି ଭାଗ, ତା’ର କାର୍ଡ ସେତିକି ଭରେ।';

  @override
  String daysWithMeals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ଦିନ ଭୋଜନ ଲେଖାଯାଇଛି',
      one: 'ଦିନ ଭୋଜନ ଲେଖାଯାଇଛି',
    );
    return '$_temp0';
  }

  @override
  String ofLastDays(int count) {
    return 'ଗତ $count ଦିନ ମଧ୍ୟରୁ।';
  }

  @override
  String factInARow(int count) {
    return 'ଲଗାତାର $count ଦିନ ଲେଖାଯାଇଛି';
  }

  @override
  String get upToToday => 'ଆଜି ପର୍ଯ୍ୟନ୍ତ';

  @override
  String get upToYesterday => 'ଗତକାଲି ପର୍ଯ୍ୟନ୍ତ';

  @override
  String factMost(String meal) {
    return '$meal ସବୁଠାରୁ ଅଧିକ ଥର ଲେଖାଯାଇଛି';
  }

  @override
  String onDays(int count) {
    return '$count ଦିନ';
  }

  @override
  String mealCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countଟି ଭୋଜନ',
      one: '$countଟି ଭୋଜନ',
    );
    return '$_temp0';
  }

  @override
  String get trendsEmptyTitle => 'ଆପଣଙ୍କ ସପ୍ତାହକୁ ଜାଣନ୍ତୁ';

  @override
  String get lookBack =>
      'ଆହୁରି ପୂର୍ବର ଦିନ ଦେଖନ୍ତୁ, କିମ୍ବା ଡାଏରୀରେ ଏକ ଭୋଜନ ଲେଖନ୍ତୁ।';

  @override
  String get highestWord => 'ସର୍ବାଧିକ କ୍ୟାଲୋରୀର ଦିନ';

  @override
  String get logMeal => 'ଭୋଜନ ଲେଖନ୍ତୁ';

  @override
  String nothingInDays(int count) {
    return 'ଗତ $count ଦିନରେ କିଛି ନାହିଁ';
  }

  @override
  String showDays(int count) {
    return '$count ଦିନ ଦେଖାନ୍ତୁ';
  }

  @override
  String get trendsFailed =>
      'ଆପଣଙ୍କ ଦିନଗୁଡ଼ିକ ଲୋଡ୍ ହେଲା ନାହିଁ। ଆପଣଙ୍କ ଡାଏରୀ ବଦଳି ନାହିଁ।';

  @override
  String get weightFailed => 'ଆପଣଙ୍କ ଓଜନ ଲୋଡ୍ ହେଲା ନାହିଁ।';

  @override
  String get weightFirst => 'ଆପଣଙ୍କ ଓଜନ ଯୋଗ କରନ୍ତୁ';

  @override
  String get weightFirstNote => 'ସମୟ ସହ ଏହା କିପରି ବଦଳୁଛି ଦେଖନ୍ତୁ';

  @override
  String weightLess(String weight, String day) {
    return '$day ତୁଳନାରେ $weight କମ୍';
  }

  @override
  String weightMore(String weight, String day) {
    return '$day ତୁଳନାରେ $weight ଅଧିକ';
  }

  @override
  String weightSame(String day) {
    return '$day ତୁଳନାରେ ପ୍ରାୟ ସମାନ';
  }

  @override
  String get weightNow => 'ଆଜିର ଓଜନ';

  @override
  String get weightChangeToday => 'ଆଜିର ଓଜନ ବଦଳାନ୍ତୁ';

  @override
  String get weightSaved => 'ଓଜନ ସେଭ୍ ହେଲା';

  @override
  String get weightDeleted => 'ଓଜନ ଡିଲିଟ୍ ହେଲା';

  @override
  String weightDelete(String day) {
    return '$day ଦିନର ଓଜନ ଡିଲିଟ୍ କରନ୍ତୁ';
  }

  @override
  String weightWords(int count, String low, String high) {
    return 'ଆପଣଙ୍କ ଓଜନର ଲାଇନ୍ ଚାର୍ଟ। $low ରୁ $high ମଧ୍ୟରେ $countଟି ଓଜନ ଲେଖାଯାଇଛି।';
  }

  @override
  String get goalNotSet => 'ଏପର୍ଯ୍ୟନ୍ତ ସ୍ଥିର ହୋଇନାହିଁ';

  @override
  String get goalIs => 'ମୋ ଦୈନିକ ଲକ୍ଷ୍ୟ, kcal ରେ';

  @override
  String get goalExample => 'ଏକ ଉଦାହରଣ, ଦିନକୁ kcal ରେ';

  @override
  String get goalExampleNote => 'ତଳେ ଆପଣଙ୍କ ବୟସ, ଉଚ୍ଚତା ଓ ଓଜନ ଦିଅନ୍ତୁ।';

  @override
  String get goalExampleOwn => 'ଆପଣ ବ୍ୟବହାର କରିବାକୁ ଚାହୁଁଥିବା ସଂଖ୍ୟା ଦିଅନ୍ତୁ।';

  @override
  String get goalOwnNote => 'ଏହି ସଂଖ୍ୟା ଆପଣ ନିଜେ ବାଛିଛନ୍ତି।';

  @override
  String get goalSplit =>
      'ଏକ ସନ୍ତୁଳିତ ଦିନ: ଶକ୍ତିର 20% ପ୍ରୋଟିନରୁ, 50% କାର୍ବୋହାଇଡ୍ରେଟରୁ, 30% ଫ୍ୟାଟରୁ।';

  @override
  String get forAdults => 'ଏହି ହିସାବ ବୟସ୍କଙ୍କ ପାଇଁ';

  @override
  String get aboutMe => 'ମୋ ବିଷୟରେ';

  @override
  String get unitYears => 'ବର୍ଷ';

  @override
  String get unitKcal => 'kcal ଦିନକୁ';

  @override
  String unitHeight(String feet, String inches) {
    return 'cm ($feet ft $inches in)';
  }

  @override
  String get typeYours => 'ଆପଣଙ୍କର ଏଠାରେ ଦିଅନ୍ତୁ।';

  @override
  String typeBetween(String min, String max) {
    return '$min ରୁ $max ମଧ୍ୟରେ ଏକ ସଂଖ୍ୟା ଦିଅନ୍ତୁ।';
  }

  @override
  String get aimLose => 'କମାଇବା';

  @override
  String get aimKeep => 'ସମାନ ରଖିବା';

  @override
  String get aimGain => 'ବଢ଼ାଇବା';

  @override
  String goalSaved(String kcal) {
    return 'ଆପଣଙ୍କ ଲକ୍ଷ୍ୟ ଦିନକୁ $kcal kcal';
  }

  @override
  String get removeGoal => 'ଲକ୍ଷ୍ୟ ହଟାନ୍ତୁ';

  @override
  String get goalRemoved => 'ଲକ୍ଷ୍ୟ ହଟାଗଲା';

  @override
  String get backupNote =>
      'ଆପଣଙ୍କ ଡାଏରୀକୁ ଫାଇଲରେ ସେଭ୍ କରନ୍ତୁ, କିମ୍ବା ଫେରାଇ ଆଣନ୍ତୁ';

  @override
  String get backupSave => 'ସେଭ୍ କରନ୍ତୁ';

  @override
  String get backupRestore => 'ଫେରାଇ ଆଣନ୍ତୁ';

  @override
  String get backupHolds => 'ଫାଇଲରେ ଅଛି';

  @override
  String get backupHoldsList => 'ଡାଏରୀ ଓ ଖାଦ୍ୟ\nଲକ୍ଷ୍ୟ ଓ ଓଜନ\nସେଟିଂସ୍';

  @override
  String get backupLeavesOut => 'ଫାଇଲରେ ନାହିଁ';

  @override
  String get backupLeavesOutList => 'API କୀ\nAI ଇତିହାସ';

  @override
  String get restoreIntro =>
      'ଆପଣଙ୍କ ଡାଏରୀରେ ଏକ ବ୍ୟାକଅପ୍ ଯୋଗ କରେ। କିଛି ଡିଲିଟ୍ ହୁଏ ନାହିଁ।';

  @override
  String get restoreAdds => 'ଯୋଗ ହୁଏ';

  @override
  String get restoreAddsList => 'ଭୋଜନ ଓ ଖାଦ୍ୟ\nଲକ୍ଷ୍ୟ ଓ ଓଜନ';

  @override
  String get restoreKeeps => 'ସେମିତି ରହେ';

  @override
  String get restoreKeepsList => 'ଆପଣଙ୍କ ନୂଆ ଭୋଜନ\nଆପଣଙ୍କ API କୀ\nଆପଣଙ୍କ ଫଟୋ';

  @override
  String get chooseBackup => 'ଫାଇଲ୍ ବାଛନ୍ତୁ';

  @override
  String get chooseOtherBackup => 'ଅନ୍ୟ ଫାଇଲ୍ ବାଛିବାକୁ ଟାପ୍ କରନ୍ତୁ';

  @override
  String get passphraseRepeat =>
      'ଏହାକୁ ଦ୍ୱିତୀୟ ଥର ଲେଖନ୍ତୁ, କିମ୍ବା ଯାଞ୍ଚ କରିବାକୁ ଆଖି ଚିହ୍ନରେ ଟାପ୍ କରନ୍ତୁ।';

  @override
  String passphraseHint(int count) {
    return '$countଟି ବା ଅଧିକ ଅକ୍ଷର। ଏକ ଛୋଟ ବାକ୍ୟ ଭଲ କାମ କରେ।';
  }

  @override
  String passphraseLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ଆଉ $countଟି ଅକ୍ଷର',
      one: 'ଆଉ $countଟି ଅକ୍ଷର',
    );
    return '$_temp0';
  }

  @override
  String get passphraseGood => 'ଯଥେଷ୍ଟ ଲମ୍ବା। ଯେତେ ଲମ୍ବା, ସେତେ ସୁରକ୍ଷିତ।';

  @override
  String get backupLocking => 'ଲକ୍ ହେଉଛି';

  @override
  String get backupOpening => 'ଖୋଲୁଛି';

  @override
  String get backupIs => 'ଆପଣଙ୍କ ବ୍ୟାକଅପ୍';

  @override
  String get backupSavedWord => 'ସେଭ୍ ହେଲା';

  @override
  String backupSavedNote(String file) {
    return '$file\nଫାଇଲ୍ ଓ ଏହାର ପାସୱାର୍ଡକୁ ଦୁଇଟି ଅଲଗା ସୁରକ୍ଷିତ ସ୍ଥାନରେ ରଖନ୍ତୁ।';
  }

  @override
  String mealsRestored(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ଭୋଜନ ଫେରାଇ ଅଣାଗଲା',
      one: 'ଭୋଜନ ଫେରାଇ ଅଣାଗଲା',
    );
    return '$_temp0';
  }

  @override
  String get backupNothingNew =>
      'ଏହି ବ୍ୟାକଅପର ପ୍ରତ୍ୟେକ ଭୋଜନ ଓ ଖାଦ୍ୟ ଆପଣଙ୍କ ଡାଏରୀରେ ପୂର୍ବରୁ ଥିଲା।';

  @override
  String backupUpToDate(int foods) {
    String _temp0 = intl.Intl.pluralLogic(
      foods,
      locale: localeName,
      other: ', ଆପଣଙ୍କ ନିଜର $foodsଟି ଖାଦ୍ୟ ସହ',
      one: ', ଆପଣଙ୍କ ନିଜର $foodsଟି ଖାଦ୍ୟ ସହ',
      zero: '',
    );
    return 'ଆପଣଙ୍କ ଡାଏରୀ ଅପଡେଟ୍ ହୋଇଛି$_temp0।';
  }

  @override
  String get aiSummariesOffline => 'କିଏ ଲେଖିବ ତାହା ଆପଣ ବାଛିଲେ ଆରମ୍ଭ ହୁଏ';

  @override
  String get foodISeeMostNote => 'ଆପଣ ଖୋଜିଲେ ଏହି ବ୍ୟଞ୍ଜନଗୁଡ଼ିକ ପ୍ରଥମେ ଆସେ।';

  @override
  String get aiActivityNote =>
      'ପ୍ରତ୍ୟେକ ଅନୁରୋଧ, ଏବଂ Sarvam AI ପାଇଁ ଆନୁମାନିକ ଖର୍ଚ୍ଚ';

  @override
  String get requestsSoFar => 'ଏହି ତାଲିକାରେ ଥିବା AI ଅନୁରୋଧ';

  @override
  String get costSoFar => 'ଏହି ଅନୁରୋଧଗୁଡ଼ିକର ଆନୁମାନିକ ଖର୍ଚ୍ଚ';

  @override
  String rupees(String amount) {
    return '₹$amount';
  }

  @override
  String get costNote =>
      'କେବଳ Sarvam, ଟିକସ ପୂର୍ବରୁ, ଏହାର ଡିସେମ୍ବର 2026 ଦର ଅନୁସାରେ। ପ୍ରକୃତ ଖର୍ଚ୍ଚ ଆପଣଙ୍କ Sarvam ଆକାଉଣ୍ଟରେ ଦେଖାଯାଏ।';

  @override
  String get showOlder => 'ପୁରୁଣା ଅନୁରୋଧ ଦେଖାନ୍ତୁ';

  @override
  String get historyDeleted => 'ଇତିହାସ ଡିଲିଟ୍ ହେଲା';

  @override
  String get historyFailed => 'ତାଲିକାଟି ପଢ଼ିହେଲା ନାହିଁ।';

  @override
  String get sourcesIntro =>
      'ସଂଖ୍ୟାଗୁଡ଼ିକ କେଉଁଠୁ ଆସେ, ଓ ସେଗୁଡ଼ିକ କେତେ ନିଶ୍ଚିତ।';

  @override
  String get barcodeFoundNote => 'ମିଳିଲା। ପରିମାଣ ବାଛିବାକୁ ଟାପ୍ କରନ୍ତୁ।';

  @override
  String goalMacros(String protein, String carbs, String fat) {
    return 'ପ୍ରୋଟିନ୍ $protein g, କାର୍ବୋହାଇଡ୍ରେଟ୍ $carbs g, ଫ୍ୟାଟ୍ $fat g';
  }

  @override
  String quickMatchAskTitle(int mb) {
    return '$mb MB ଡାଉନଲୋଡ୍ କରିବେ?';
  }

  @override
  String get download => 'ଡାଉନଲୋଡ୍ କରନ୍ତୁ';

  @override
  String get openingDiary => 'ଆପଣଙ୍କ ଡାଏରୀ ଖୋଲୁଛି';

  @override
  String get startFailedAgain =>
      'ଫୋନ୍ ରିଷ୍ଟାର୍ଟ କରନ୍ତୁ, ତା’ପରେ ପୁଣି ଚେଷ୍ଟା କରନ୍ତୁ। ଆପଣଙ୍କ ଡାଏରୀ ଫାଇଲ୍ ବଦଳି ନାହିଁ।';

  @override
  String get foodGone => 'ଏହି ଖାଦ୍ୟ ଆଉ ଆପଣଙ୍କ ଫୋନରେ ନାହିଁ।';

  @override
  String get goBack => 'ପଛକୁ ଯାଆନ୍ତୁ';

  @override
  String get checkServerAndUse => 'ସର୍ଭର୍ ଯାଞ୍ଚ କରି ବ୍ୟବହାର କରନ୍ତୁ';

  @override
  String get checkingServer => 'ସର୍ଭର୍ ଯାଞ୍ଚ ହେଉଛି';

  @override
  String get serverKeyStored =>
      'କେବଳ ଆପଣଙ୍କ ସର୍ଭର୍ ମାଗିଲେ ଦିଅନ୍ତୁ। ଏହି ଫୋନର ସୁରକ୍ଷିତ ଷ୍ଟୋରେଜରେ ରହେ।';

  @override
  String get removeServer => 'ଏହି ସର୍ଭର୍ ହଟାନ୍ତୁ';

  @override
  String get serverRemoved => 'ଏହି ଫୋନରୁ ସର୍ଭର୍ ହଟାଗଲା';

  @override
  String get adultConfirmed => 'ଆପଣଙ୍କ ବୟସ 18 ବର୍ଷ ବା ତା’ଠାରୁ ଅଧିକ';

  @override
  String consented(String provider) {
    return 'ଏହି ତଥ୍ୟ $provider ପାଖକୁ ପଠାଇବାକୁ ଆପଣ ସମ୍ମତି ଦେଇଛନ୍ତି';
  }

  @override
  String get quickMatchDamaged =>
      'ଫାଇଲଟି ଖରାପ ଅବସ୍ଥାରେ ଆସିଲା। ଏହାକୁ ପୁଣି ଡାଉନଲୋଡ୍ କରନ୍ତୁ।';

  @override
  String quickMatchFull(int mb) {
    return 'ଏହି ଫୋନରେ ଜାଗା ବହୁତ କମ୍ ଅଛି। $mb MB ଖାଲି କରନ୍ତୁ, ତା’ପରେ ଜାରି ରଖନ୍ତୁ।';
  }

  @override
  String get cancelDownload => 'ଡାଉନଲୋଡ୍ ବାତିଲ୍ କରନ୍ତୁ';

  @override
  String get restoreKeepsSettings => 'ଆପଣଙ୍କ ସେଟିଂସ୍';

  @override
  String get goalNotSaved => 'ଲକ୍ଷ୍ୟ ସେଭ୍ ହୋଇନାହିଁ';

  @override
  String goalSavedWeight(String kcal, String weight) {
    return 'ଆପଣଙ୍କ ଲକ୍ଷ୍ୟ ଦିନକୁ $kcal kcal। ଓଜନ ସେଭ୍ ହେଲା: $weight।';
  }

  @override
  String get todayWord => 'ଆଜି';

  @override
  String barsOnly(String day) {
    return 'କେବଳ $day ଦିନ ଲେଖାଯାଇଛି';
  }

  @override
  String barsOneFull(String day) {
    return 'କେବଳ $day ହିଁ ପୂରା ଦିନ';
  }

  @override
  String barsEnds(String high, String low) {
    return 'ସର୍ବାଧିକ $high, ସର୍ବନିମ୍ନ $low';
  }

  @override
  String get barsSame => 'ପ୍ରତ୍ୟେକ ପୂରା ଦିନରେ ସମାନ';

  @override
  String barsMeals(int low, int high) {
    return 'ଦିନକୁ $low ରୁ $highଟି ଭୋଜନ';
  }

  @override
  String barsMealsSame(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countଟି ଭୋଜନ',
      one: '$countଟି ଭୋଜନ',
    );
    return 'ଦିନକୁ $_temp0';
  }

  @override
  String get weightAboveZero => '0 g ରୁ ଅଧିକ ଓଜନ ଲେଖନ୍ତୁ।';

  @override
  String get foodNotSaved => 'ଖାଦ୍ୟ ସେଭ୍ ହୋଇନାହିଁ';

  @override
  String get searching => 'ଖୋଜାଯାଉଛି';

  @override
  String foodsFound(int count, String query) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countଟି ଖାଦ୍ୟ',
      one: '$countଟି ଖାଦ୍ୟ',
    );
    return '“$query” ପାଇଁ $_temp0';
  }

  @override
  String saveMealOpen(int count) {
    return 'ଭୋଜନ ସେଭ୍ କରନ୍ତୁ, $countଟି ଯାଞ୍ଚ କରିବା ବାକି';
  }

  @override
  String get deleteMeal => 'ଭୋଜନ ଡିଲିଟ୍ କରନ୍ତୁ';

  @override
  String get savedMealEmpty =>
      'ଏହି ଭୋଜନ ଖାଲି ଅଛି। ଏକ ଖାଦ୍ୟ ଯୋଗ କରନ୍ତୁ କିମ୍ବା ଏହାକୁ ଡିଲିଟ୍ କରନ୍ତୁ।';

  @override
  String get whichMeal => 'ଏହା କେଉଁ ସମୟର ଭୋଜନ?';

  @override
  String get micFailedTitle => 'ମାଇକ୍ରୋଫୋନ୍ ଚାଲୁ ହେଲା ନାହିଁ';

  @override
  String get micStarting => 'ଟିକେ ଅପେକ୍ଷା କରନ୍ତୁ';

  @override
  String get micStartingNote => 'ମାଇକ୍ରୋଫୋନ୍ ଚାଲୁ ହେଉଛି';

  @override
  String get recordingLost =>
      'ରେକର୍ଡିଂକୁ ବ୍ୟବହାର କରିହେଲା ନାହିଁ। ପୁଣି ଚେଷ୍ଟା କରନ୍ତୁ, କିମ୍ବା ଆପଣଙ୍କ ଭୋଜନ ଲେଖନ୍ତୁ।';

  @override
  String get speakMore => 'କହି ଯୋଗ କରନ୍ତୁ';

  @override
  String get openPhoneSettings => 'ଫୋନ୍ ସେଟିଂସ୍ ଖୋଲନ୍ତୁ';

  @override
  String get noCamera => 'କ୍ୟାମେରା ବନ୍ଦ ଅଛି';

  @override
  String get cameraDenied =>
      'CaloLens କୁ କ୍ୟାମେରା ବ୍ୟବହାର କରିବାର ଅନୁମତି ନାହିଁ। ଫୋନର ସେଟିଂସରେ ଅନୁମତି ଦିଅନ୍ତୁ, କିମ୍ବା ଗ୍ୟାଲେରୀରୁ ଏକ ଫଟୋ ବାଛନ୍ତୁ।';

  @override
  String get galleryClosed => 'ଗ୍ୟାଲେରୀ ଖୋଲିଲା ନାହିଁ';

  @override
  String get galleryFailed => 'ପୁଣି ଚେଷ୍ଟା କରନ୍ତୁ, କିମ୍ବା ଏକ ଫଟୋ ନିଅନ୍ତୁ।';

  @override
  String get photoStays => 'ଏହି ଫୋନରେ ହିଁ ଚିହ୍ନଟ ହୁଏ। କିଛି ପଠାଯାଏ ନାହିଁ।';

  @override
  String get appFailed => 'ଆପରେ କିଛି ଭୁଲ ହେଲା। ପୁଣି ଚେଷ୍ଟା କରନ୍ତୁ।';

  @override
  String photoAsk(String provider) {
    return 'ତା’ ବଦଳରେ $provider କୁ ପଚାରନ୍ତୁ';
  }

  @override
  String dayEmpty(String day) {
    return '$day, କିଛି ଲେଖାଯାଇ ନାହିଁ';
  }

  @override
  String dayKcal(String day, String kcal) {
    return '$day, $kcal kcal';
  }

  @override
  String dayKcalOf(String day, String kcal, String goal) {
    return '$day, $goal kcal ମଧ୍ୟରୁ $kcal';
  }

  @override
  String get whatDidYouEatYesterday => 'ଆପଣ ଗତକାଲି କ’ଣ ଖାଇଥିଲେ?';

  @override
  String whatDidYouEatOn(String day) {
    return 'ଆପଣ $day ଦିନ କ’ଣ ଖାଇଥିଲେ?';
  }

  @override
  String foodChanged(String food) {
    return '$food ବଦଳାଗଲା';
  }

  @override
  String triedTimes(int count) {
    return '$count ଥର ଚେଷ୍ଟା ହେଲା।';
  }

  @override
  String get serverNeedsKey => 'ଆପଣଙ୍କ ସର୍ଭର୍ API କୀ ମାଗୁଛି। ଏଠାରେ ଲେଖନ୍ତୁ।';

  @override
  String get noServerHere =>
      'ଏହି ଠିକଣାରେ କୌଣସି AI ସେବା ନାହିଁ। ଠିକଣାର ଶେଷରେ ପ୍ରାୟତଃ /v1 ଥାଏ।';

  @override
  String setupNotSaved(String provider) {
    return '$provider କାମ କରୁଛି, କିନ୍ତୁ ଏହି ଫୋନ୍ ଆପଣଙ୍କ ସେଟଅପ୍ ସେଭ୍ କରିପାରିଲା ନାହିଁ। ପୁଣି ଚେଷ୍ଟା କରନ୍ତୁ।';
  }

  @override
  String get aiNotOpened => 'ଆପଣଙ୍କ AI ସେଟିଂସ୍ ଖୋଲିଲା ନାହିଁ।';

  @override
  String get keyNotRemoved => 'API କୀ ହଟିଲା ନାହିଁ।';

  @override
  String get serverNotRemoved => 'ସର୍ଭର୍ ହଟିଲା ନାହିଁ।';

  @override
  String get setupNotRestored => 'ଫେରାଇ ଅଣାଗଲା ନାହିଁ। ପୁଣି ସେଟଅପ୍ କରନ୍ତୁ।';

  @override
  String get backupSaveFailed =>
      'ବ୍ୟାକଅପ୍ ସେଭ୍ ହେଲା ନାହିଁ। ପୁଣି ଚେଷ୍ଟା କରନ୍ତୁ, କିମ୍ବା ଅନ୍ୟ ସ୍ଥାନ ବାଛନ୍ତୁ।';

  @override
  String get backupReadFailed => 'ଫାଇଲଟି ପଢ଼ିହେଲା ନାହିଁ। ଏହାକୁ ପୁଣି ବାଛନ୍ତୁ।';

  @override
  String get backupRestoreFailed =>
      'ବ୍ୟାକଅପ୍ ଫେରାଇ ଅଣାଗଲା ନାହିଁ। କିଛି ବଦଳାଯାଇ ନାହିଁ। ପୁଣି ଚେଷ୍ଟା କରନ୍ତୁ।';

  @override
  String get backupSaved => 'ବ୍ୟାକଅପ୍ ସେଭ୍ ହେଲା';

  @override
  String get backupNotSaved => 'ବ୍ୟାକଅପ୍ ସେଭ୍ ହୋଇନାହିଁ';

  @override
  String get backupRestored => 'ବ୍ୟାକଅପ୍ ଫେରାଇ ଅଣାଗଲା';

  @override
  String get backupNotRestored => 'ବ୍ୟାକଅପ୍ ଫେରାଇ ଅଣାଯାଇ ନାହିଁ';

  @override
  String get openAgain => 'ଖୋଲନ୍ତୁ';

  @override
  String get shortcutsFailed =>
      'ଆପଣଙ୍କ ପସନ୍ଦ ତାଲିକା ଓ ସାମ୍ପ୍ରତିକ ଖାଦ୍ୟ ଲୋଡ୍ ହେଲା ନାହିଁ।';

  @override
  String foodsNotAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countଟି ଖାଦ୍ୟ ଯୋଗ ହୋଇନାହିଁ',
      one: '$countଟି ଖାଦ୍ୟ ଯୋଗ ହୋଇନାହିଁ',
    );
    return '$_temp0';
  }

  @override
  String get checkEstimate => 'ଅନୁମାନ ଯାଞ୍ଚ କରନ୍ତୁ';

  @override
  String withProtein(String protein) {
    return '$protein g ପ୍ରୋଟିନ୍ ସହ';
  }

  @override
  String get mealChanged => 'ଭୋଜନ ବଦଳାଗଲା';

  @override
  String get micLeftTitle => 'ରେକର୍ଡିଂ ବନ୍ଦ ହୋଇଗଲା';

  @override
  String get micLeft =>
      'ଆପଣ ଆପ୍ ଛାଡ଼ିଲେ କିମ୍ବା ସ୍କ୍ରିନ୍ ବନ୍ଦ ହେଲେ ରେକର୍ଡିଂ ବନ୍ଦ ହୋଇଯାଏ। କିଛି ପଠାଯାଇ ନାହିଁ।';

  @override
  String get setupLeft => 'ସେଟଅପ୍ ସେଭ୍ ହୋଇନାହିଁ';

  @override
  String get photosTitle => 'ଭୋଜନର ଫଟୋ';

  @override
  String get photosNote => 'ଆପଣ ଫଟୋ ନେଇଥିବା ସମସ୍ତ ଭୋଜନ';

  @override
  String get photosEmpty => 'ଏପର୍ଯ୍ୟନ୍ତ କୌଣସି ଫଟୋ ନାହିଁ';

  @override
  String get photosEmptyBody =>
      'ଫଟୋ ସହ ଏକ ଭୋଜନ ଡାଏରୀରେ ଲେଖନ୍ତୁ, ତା’ପରେ ଆପଣ ତାହାକୁ ଏଠାରେ ପୁଣି ଦେଖିପାରିବେ।';

  @override
  String get photosOff => 'ଫଟୋ ରଖାଯାଏ ନାହିଁ';

  @override
  String get photosOffBody =>
      'ଏହାକୁ ଅନ୍ କଲେ, ଆପଣ ଡାଏରୀରେ ଲେଖୁଥିବା ପ୍ରତ୍ୟେକ ଭୋଜନର ଫଟୋ ଏହି ଫୋନରେ ରହେ।';

  @override
  String get photosFailed => 'ଆପଣଙ୍କ ଫଟୋଗୁଡ଼ିକ ପଢ଼ିହେଲା ନାହିଁ।';

  @override
  String get photosWhere =>
      'ଆପଣଙ୍କ ଫଟୋ କେବଳ ଏହି ଫୋନରେ ଅଛି। ଚାହିଁଲେ ବ୍ୟାକଅପରେ ଏଗୁଡ଼ିକୁ ମଧ୍ୟ ନେଇପାରିବେ।';

  @override
  String get photosDeleteAll => 'ସବୁ ଫଟୋ ଡିଲିଟ୍ କରନ୍ତୁ';

  @override
  String get photosDeleteAllTitle => 'ଭୋଜନର ସବୁ ଫଟୋ ଡିଲିଟ୍ କରିବେ?';

  @override
  String get photosDeleteAllBody =>
      'ଆପଣଙ୍କ ଭୋଜନ ଓ ସେଗୁଡ଼ିକର କ୍ୟାଲୋରୀ ରହିବ। ଫଟୋଗୁଡ଼ିକୁ ଆଉ ଫେରାଇ ଆଣିହେବ ନାହିଁ।';

  @override
  String get photosDeleted => 'ସବୁ ଫଟୋ ଡିଲିଟ୍ ହେଲା';

  @override
  String get photosNotDeleted =>
      'ଫଟୋଗୁଡ଼ିକ ଡିଲିଟ୍ ହେଲା ନାହିଁ। ପୁଣି ଚେଷ୍ଟା କରନ୍ତୁ।';

  @override
  String get photoDelete => 'ଫଟୋ ଡିଲିଟ୍ କରନ୍ତୁ';

  @override
  String get photoDeleted => 'ଫଟୋ ଡିଲିଟ୍ ହେଲା';

  @override
  String get photoNotDeleted => 'ଫଟୋଟି ଡିଲିଟ୍ ହେଲା ନାହିଁ। ପୁଣି ଚେଷ୍ଟା କରନ୍ତୁ।';

  @override
  String get photoKept => 'ଫଟୋ ସେଭ୍ ହେଲା';

  @override
  String get photoKeptNote => 'ଆପଣଙ୍କ ଭୋଜନର ସବୁ ଫଟୋ ଦେଖନ୍ତୁ';

  @override
  String get photoOpen => 'ଆପଣଙ୍କ ଭୋଜନର ଫଟୋ, ଖୋଲନ୍ତୁ';

  @override
  String photoOf(int n, int count) {
    return '$countଟି ମଧ୍ୟରୁ ଫଟୋ $n';
  }

  @override
  String get engineTitle => 'ଇଞ୍ଜିନ୍';

  @override
  String get engineQuestion => 'କିଏ କ’ଣ କରେ?';

  @override
  String get engineIntro =>
      'CaloLens ର ନିଜର କୌଣସି ସର୍ଭର୍ କିମ୍ବା AI ନାହିଁ। ଆପଣ ବାଛୁଥିବା ପ୍ରଦାନକାରୀଙ୍କ ପାଖରେ ଥିବା ଆପଣଙ୍କ ଆକାଉଣ୍ଟରେ ଏହା କାମ କରେ, ଓ ପ୍ରତ୍ୟେକ କାମ ଅଲଗା ଅଲଗା ପ୍ରଦାନକାରୀଙ୍କୁ ଦିଆଯାଇପାରେ।';

  @override
  String get readAgain => 'ପଢ଼ି ସମ୍ମତି ଦିଅନ୍ତୁ';

  @override
  String get setupTitle => 'ଆପଣଙ୍କ API କୀ ପାଇଁ ପରାମର୍ଶ';

  @override
  String get setupBest => 'ସର୍ବୋତ୍ତମ ଫଳାଫଳ';

  @override
  String get setupLow => 'ସବୁଠାରୁ କମ୍ ଦର';

  @override
  String get setupOne => 'କେବଳ ଗୋଟିଏ କମ୍ପାନୀ';

  @override
  String get setupOneNote => 'ଆପଣ ବାଛିଥିବା କମ୍ପାନୀ ପାଖକୁ ସବୁକିଛି ଯାଏ';

  @override
  String setupOnly(String provider) {
    return 'କେବଳ $provider';
  }

  @override
  String get setupOwn => 'ଆପଣଙ୍କ ନିଜ ପସନ୍ଦ';

  @override
  String setupAll(String provider) {
    return '$provider: ସବୁକିଛି।';
  }

  @override
  String setupAllBut(String provider, String jobs) {
    return '$provider: $jobs ଛଡ଼ା ସବୁକିଛି।';
  }

  @override
  String setupPart(String provider, String jobs) {
    return '$provider: $jobs।';
  }

  @override
  String setupRest(String provider) {
    return '$provider: ବାକି ସବୁ।';
  }

  @override
  String andJoin(String first, String last) {
    return '$first ଓ $last';
  }

  @override
  String get jobsTitle => 'ପ୍ରତ୍ୟେକ କାମ';

  @override
  String get jobsUnderstand => 'ଭୋଜନକୁ ବୁଝିବା';

  @override
  String get jobsDecide => 'ଠିକ୍ ଖାଦ୍ୟ ଓ ପରିମାଣ ବାଛିବା';

  @override
  String get jobsTell => 'ଆପଣଙ୍କୁ ଏ ବିଷୟରେ କହିବା';

  @override
  String modelBy(String model, String provider) {
    return '$model, $provider';
  }

  @override
  String get keysTitle => 'ଆପଣଙ୍କ API କୀ';

  @override
  String get keyReady => 'API କୀ ସେଭ୍ ହୋଇଛି';

  @override
  String get googleNote => 'ଫଟୋ, କଥା ଓ ପଢ଼ି ଶୁଣାଇବା';

  @override
  String get googleData =>
      'Google ର ସର୍ତ୍ତାବଳୀ କହେ ଯେ ଏହି ସେବା ବୃତ୍ତିଗତ କିମ୍ବା ବ୍ୟବସାୟିକ ବ୍ୟବହାର ପାଇଁ, ସାଧାରଣ ଗ୍ରାହକଙ୍କ ପାଇଁ ନୁହେଁ, ଏବଂ କେବଳ ବୟସ୍କଙ୍କ ପାଇଁ। ମାଗଣା API କୀ ଥିଲେ, Google ନିଜ ପ୍ରଡକ୍ଟର ଉନ୍ନତି ପାଇଁ ଆପଣଙ୍କ ଫଟୋ ଓ କଥା ବ୍ୟବହାର କରିପାରେ, ଏବଂ ଲୋକେ ସେଗୁଡ଼ିକ ପଢ଼ିପାରନ୍ତି। ବିଲିଂ ଅନ୍ ଥିଲେ ଏହା ସେପରି କରେ ନାହିଁ। ୟୁରୋପୀୟ ଅର୍ଥନୈତିକ ଅଞ୍ଚଳ (EEA), ସ୍ୱିଜରଲ୍ୟାଣ୍ଡ ଓ ବ୍ରିଟେନରେ ଆପଣଙ୍କର ବିଲିଂ ଦରକାର। ସମ୍ମତି ଦେବା ପୂର୍ବରୁ ସର୍ତ୍ତାବଳୀ ପଢ଼ନ୍ତୁ।';

  @override
  String get readTerms => 'ସର୍ତ୍ତାବଳୀ ପଢ଼ନ୍ତୁ';

  @override
  String get whichKey => 'ମୁଁ କେଉଁ API କୀ ନେବି?';

  @override
  String get whichKeySarvam =>
      'ଗୋଟିଏ API କୀ: Sarvam AI ପ୍ରତ୍ୟେକ କାମ କରେ ଓ ଭାରତୀୟ ଭାଷା ପାଇଁ ତିଆରି। କେବଳ ଏହି ପ୍ରଦାନକାରୀଙ୍କୁ ଆମେ ପ୍ରକୃତ ଭୋଜନ ସହ ପରୀକ୍ଷା କରିଛୁ।';

  @override
  String get whichKeyGoogle =>
      'ଗୋଟିଏ API କୀ: Google ମଧ୍ୟ ପ୍ରତ୍ୟେକ କାମ କରେ ଓ ଏହାର ଏକ ମାଗଣା ସ୍ତର ଅଛି। ମାଗଣା API କୀ ଥିଲେ, ଆପଣ ଯାହା ପଠାନ୍ତି ତାହାକୁ Google ବ୍ୟବହାର କରିପାରେ ଓ ଲୋକେ ତାହା ପଢ଼ିପାରନ୍ତି।';

  @override
  String get whichKeyTwo =>
      'ଦୁଇଟି API କୀ: Sarvam AI ଓ Google। Google ଫଟୋ ଦେଖେ, Sarvam AI ବାକି କାମ କରେ।';

  @override
  String get whichKeyOthers =>
      'ଏଠାରେ OpenAI ପଢ଼ି ଶୁଣାଏ ନାହିଁ, ଓ Anthropic ରେ କଥା ସମ୍ବନ୍ଧୀୟ କୌଣସି ସୁବିଧା ଆଦୌ ନାହିଁ। ଉଭୟ Sarvam AI କିମ୍ବା Google ସହ ମିଶି ସବୁଠାରୁ ଭଲ କାମ କରନ୍ତି।';

  @override
  String get whichKeyHonest =>
      'ଏହି ପରାମର୍ଶ ପ୍ରଦାନକାରୀମାନେ ନିଜ ମଡେଲ୍ ବିଷୟରେ ଯାହା କହନ୍ତି ଓ Sarvam AI ଉପରେ ଆମ ନିଜ ପରୀକ୍ଷାରୁ ଆସିଛି। ଆମେ ବିଭିନ୍ନ ପ୍ରଦାନକାରୀଙ୍କ ମଧ୍ୟରେ ଫଟୋର ତୁଳନା କରିନାହୁଁ।';

  @override
  String get howTitle => 'CaloLens କିପରି କାମ କରେ';

  @override
  String get howNote => 'ଫଟୋରୁ ସଂଖ୍ୟା ପର୍ଯ୍ୟନ୍ତ, ପର୍ଯ୍ୟାୟକ୍ରମେ';

  @override
  String get jobPhotoAbout =>
      'ଆପଣଙ୍କ ଫଟୋ ଦେଖି ପ୍ରତ୍ୟେକ ଖାଦ୍ୟର ନାମ ଓ ପରିମାଣ କହେ।';

  @override
  String get jobTextAbout =>
      'ଆପଣ ଯାହା ଲେଖିଲେ ବା କହିଲେ ତାହା ପଢ଼ି ଖାଦ୍ୟଗୁଡ଼ିକର ନାମ କହେ। ଖାଦ୍ୟ ତାଲିକାରେ ନ ଥିବା ଖାଦ୍ୟର ଅନୁମାନ ମଧ୍ୟ କରେ।';

  @override
  String get jobPhotoDecisionAbout =>
      'ଫଟୋକୁ ପୁଣି ଥରେ ଦେଖି ଛୋଟ ପ୍ରଶ୍ନର ଉତ୍ତର ଦିଏ। ଏହା ତାଲିକାର କେଉଁ ଖାଦ୍ୟ? କେତେ ପରିମାଣ? କେତେ ତେଲ? ଏହା ନିଶ୍ଚିତ ନ ଥିଲେ, ଆପ୍ ଆପଣଙ୍କୁ ପଚାରେ।';

  @override
  String get jobTextDecisionAbout =>
      'ଆପଣଙ୍କ କଥାକୁ ପୁଣି ଥରେ ପଢ଼ି ଛୋଟ ପ୍ରଶ୍ନର ଉତ୍ତର ଦିଏ। ଏହା ତାଲିକାର କେଉଁ ଖାଦ୍ୟ? କେତେ ତେଲ? ଏହା ନିଶ୍ଚିତ ନ ଥିଲେ, ଆପ୍ ଆପଣଙ୍କୁ ପଚାରେ।';

  @override
  String get jobSummaryAbout =>
      'ସେଭ୍ ହୋଇଥିବା ଭୋଜନ ବିଷୟରେ କିଛି ବାକ୍ୟ ଲେଖେ, କେବଳ ଆପଣ ନିଶ୍ଚିତ କରିଥିବା ସଂଖ୍ୟାରୁ।';

  @override
  String get jobSpeechAbout => 'ଆପଣ ଯାହା କହନ୍ତି ତାହା ଲେଖେ।';

  @override
  String get jobVoiceAbout => 'ଆପଣଙ୍କୁ ସାରାଂଶ ପଢ଼ି ଶୁଣାଏ।';

  @override
  String get jobPhotoOff =>
      'ଖାଦ୍ୟ ଆପଣ ବାଛନ୍ତି, କିମ୍ବା ଶୀଘ୍ର ଚିହ୍ନଟ ସମ୍ଭାବ୍ୟ ନାମ ଦେଖାଏ';

  @override
  String get jobTextOff => 'ଏହି ଫୋନରେ ଥିବା ସରଳ ନିୟମ ଖାଦ୍ୟ ଚିହ୍ନେ';

  @override
  String get jobDecisionOff => 'ସରଳ ନିୟମ ବାଛେ, ଓ ଆପ୍ ଆପଣଙ୍କୁ ଅଧିକ ପଚାରେ';

  @override
  String get jobSummaryOff => 'ଆପ୍ ଗୋଟିଏ ସରଳ ଧାଡ଼ି ଲେଖେ';

  @override
  String get jobSpeechOff => 'ଆପଣ କହିବା ବଦଳରେ ଲେଖନ୍ତି';

  @override
  String get jobVoiceOff => 'ପଢ଼ି ଶୁଣାଯାଏ ନାହିଁ';

  @override
  String jobIsOff(String job) {
    return '$job: ବନ୍ଦ';
  }

  @override
  String jobNowBy(String job, String model) {
    return '$job: $model';
  }

  @override
  String get withoutAi => 'AI ବିନା';

  @override
  String get moreProviders => 'ଅଧିକ ପ୍ରଦାନକାରୀ';

  @override
  String get addKey => 'ଆପଣଙ୍କ API କୀ ଯୋଗ କରନ୍ତୁ';

  @override
  String get addServer => 'ଏହାର ଠିକଣା ଯୋଗ କରନ୍ତୁ';

  @override
  String get suggested => 'ପରାମର୍ଶିତ';

  @override
  String get freeTier => 'ମାଗଣା ସ୍ତର';

  @override
  String get traitStrongest => 'ସବୁଠାରୁ ସକ୍ଷମ, ଧୀର ଓ ଅଧିକ ଦାମୀ';

  @override
  String get traitBalanced => 'ଏକ ଭଲ ସନ୍ତୁଳନ';

  @override
  String get traitFast => 'ଦ୍ରୁତ, କମ୍ ଦରରେ';

  @override
  String get traitDecides => 'ବାଛିବା ପାଇଁ ତିଆରି, କେତେ ନିଶ୍ଚିତ ତାହା କହେ';

  @override
  String get traitIndian => 'ଭାରତୀୟ ଭାଷା ପାଇଁ ତିଆରି';

  @override
  String priceTokens(String input, String output) {
    return 'ପଠାଇଲେ $input, ଉତ୍ତର $output';
  }

  @override
  String priceTokensIn(String input) {
    return 'ପଠାଇଲେ $input, ଉତ୍ତର ମାଗଣା';
  }

  @override
  String priceMinute(String price) {
    return 'ମିନିଟକୁ $price';
  }

  @override
  String priceCharacters(String price) {
    return '1,000 ଅକ୍ଷରକୁ $price';
  }

  @override
  String get priceNote =>
      'ଡିସେମ୍ବର 2026 ର ତାଲିକା ଦର, ଟିକସ ପୂର୍ବରୁ। ଆଜିର ଦର ଆପଣଙ୍କ ପ୍ରଦାନକାରୀଙ୍କ ନିଜ ପୃଷ୍ଠାରେ ଅଛି।';

  @override
  String get openaiNoVoice =>
      'OpenAI ପଢ଼ି ଶୁଣାଇବା ପାଇଁ ଥିବା ନିଜ ମଡେଲଗୁଡ଼ିକୁ 6 ଜାନୁଆରୀ 2027 ରେ ବନ୍ଦ କରୁଛି, ତେଣୁ CaloLens ସେଗୁଡ଼ିକୁ ବାଛିବାକୁ ଦିଏ ନାହିଁ।';

  @override
  String cannotDo(String provider) {
    return '$provider ପାଖରେ ଏଥିପାଇଁ କୌଣସି ମଡେଲ୍ ନାହିଁ।';
  }

  @override
  String otherModelsOf(String provider) {
    return '$provider ର ଅନ୍ୟ ମଡେଲ୍';
  }

  @override
  String modelCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nଟି ମଡେଲ୍',
      one: '$nଟି ମଡେଲ୍',
    );
    return '$_temp0';
  }

  @override
  String get otherModelsNote =>
      'ଆଜି ଆପଣଙ୍କ ପ୍ରଦାନକାରୀଙ୍କ ତାଲିକାରେ ଅଛି। CaloLens ସହ ଏଗୁଡ଼ିକୁ କେହି ପରୀକ୍ଷା କରିନାହାନ୍ତି।';

  @override
  String get loadingModels => 'ଆଜିର ମଡେଲଗୁଡ଼ିକ ଖୋଜାଯାଉଛି';

  @override
  String get listNotLoaded =>
      'ଆଜିର ତାଲିକା ଲୋଡ୍ ହେଲା ନାହିଁ। ଆପର ଏହି ସଂସ୍କରଣ ଜାଣିଥିବା ମଡେଲ୍ ଏଗୁଡ଼ିକ।';

  @override
  String get serverNoList =>
      'ଏହି ସର୍ଭର୍ ନିଜ ମଡେଲଗୁଡ଼ିକର କୌଣସି ତାଲିକା ଦେଲା ନାହିଁ।';

  @override
  String get modelGone =>
      'ଆଉ ପ୍ରଦାନକାରୀଙ୍କ ତାଲିକାରେ ନାହିଁ। ଅନ୍ୟ ଏକ ମଡେଲ୍ ବାଛନ୍ତୁ।';

  @override
  String get modelNameServer => 'ଆପଣଙ୍କ ସର୍ଭରରେ ଯେପରି ନାମ ଅଛି, ଠିକ୍ ସେହିପରି';

  @override
  String get useIt => 'ବ୍ୟବହାର କରନ୍ତୁ';

  @override
  String get pickMainModel => 'କେଉଁ ମଡେଲ୍?';

  @override
  String get speakNotSet =>
      'କଥାକୁ ଲେଖାରେ ବଦଳାଇବା କାମ ଏପର୍ଯ୍ୟନ୍ତ କେହି କରୁନାହାନ୍ତି। କିଏ କରିବ ବାଛନ୍ତୁ।';

  @override
  String get placePhone => 'ଏହି ଫୋନରେ';

  @override
  String get placeProvider => 'ପ୍ରଦାନକାରୀଙ୍କ ପାଖକୁ';

  @override
  String get placeYou => 'ଆପଣ';

  @override
  String get mapTable => 'ଖାଦ୍ୟ ତାଲିକା';

  @override
  String get mapMaths => 'ହିସାବ';

  @override
  String get mapDiary => 'ଡାଏରୀ';

  @override
  String get mapPhoto => 'ଫଟୋ';

  @override
  String get mapVoice => 'ସ୍ୱର';

  @override
  String get mapWordsIn => 'ଲେଖା';

  @override
  String mapWords(String providers) {
    return 'ଏକ ଚିତ୍ର। ଆପଣ ଫୋନକୁ ଏକ ଫଟୋ, ଆପଣଙ୍କ ସ୍ୱର କିମ୍ବା ଲେଖା ଦିଅନ୍ତି। ଖାଦ୍ୟ ତାଲିକା, ହିସାବ ଓ ଡାଏରୀ ଫୋନରେ ଅଛି। ଏହା $providers ଠାରୁ ସାହାଯ୍ୟ ମାଗେ ଓ ଉତ୍ତରରେ ଲେଖା ପାଏ।';
  }

  @override
  String get mapWordsOffline =>
      'ଏକ ଚିତ୍ର। ଆପଣ ଫୋନକୁ ଏକ ଫଟୋ, ଆପଣଙ୍କ ସ୍ୱର କିମ୍ବା ଲେଖା ଦିଅନ୍ତି। ଖାଦ୍ୟ ତାଲିକା, ହିସାବ ଓ ଡାଏରୀ ଫୋନରେ ଅଛି। ଫୋନରୁ କିଛି ବାହାରକୁ ଯାଏ ନାହିଁ।';

  @override
  String get mapNote =>
      'ଫୋନରୁ ଯାଏ ଏକ ଫଟୋ, ଆପଣଙ୍କ ସ୍ୱର କିମ୍ବା ଲେଖା। ଫେରି ଆସେ ନାମ, ବାଛିଥିବା ଉତ୍ତର ଓ ବାକ୍ୟ। କ୍ୟାଲୋରୀର ହିସାବ ଫୋନ୍ କରେ।';

  @override
  String get mapNoteOffline =>
      'ଏବେ ଫୋନରୁ କିଛି ବାହାରକୁ ଯାଏ ନାହିଁ। API କୀ ଥିଲେ, ଏହା ତଳେ ଏକ ପ୍ରଦାନକାରୀ ରହିଥାନ୍ତା।';

  @override
  String get howHeadline => 'AI ଖାଦ୍ୟର ନାମ କହେ। ଫୋନ୍ ହିସାବ କରେ।';

  @override
  String get howIntro =>
      'ପ୍ଲେଟରେ କ’ଣ ଅଛି ତାହା AI ଭଲ ଭାବେ ଦେଖିପାରେ, କିନ୍ତୁ ସେଥିରେ କେତେ କ୍ୟାଲୋରୀ ଅଛି ତାହା ଭଲ ଭାବେ ଜାଣେ ନାହିଁ। ତେଣୁ CaloLens ତାହାକୁ ନାମ ପଚାରେ ଓ ବାଛିବାକୁ କହେ, ଏବଂ ସଂଖ୍ୟାଗୁଡ଼ିକ ଏକ ଖାଦ୍ୟ ତାଲିକାରେ ଖୋଜେ।';

  @override
  String get howSteps => 'ଗୋଟିଏ ଭୋଜନ, ପର୍ଯ୍ୟାୟକ୍ରମେ';

  @override
  String jobIs(String what, String who) {
    return '$what: $who';
  }

  @override
  String get how1 => 'ଆପଣ ଭୋଜନ ଦେଖାନ୍ତି';

  @override
  String get how1Note => 'ଏକ ଫଟୋ, ଆପଣଙ୍କ ସ୍ୱର କିମ୍ବା କିଛି ଶବ୍ଦରେ।';

  @override
  String get how1Photo =>
      'ଫୋନ୍ ଫଟୋକୁ ଛୋଟ କରେ ଓ ଫଟୋ ନିଆଯାଇଥିବା ସ୍ଥାନର ତଥ୍ୟ କାଢ଼ିଦିଏ।';

  @override
  String get how1Voice =>
      'ଗୋଟିଏ ରେକର୍ଡିଂ ସର୍ବାଧିକ 30 ସେକେଣ୍ଡର ହୁଏ, ଓ ପଠାଯିବା ପରେ ସଙ୍ଗେ ସଙ୍ଗେ ଫୋନରୁ ଡିଲିଟ୍ ହୋଇଯାଏ।';

  @override
  String get how1Other =>
      'ଖୋଜିବା, ବାରକୋଡ୍ ଓ ଆପଣଙ୍କ ସାମ୍ପ୍ରତିକ ଖାଦ୍ୟ ପାଇଁ AI ଆଦୌ ଦରକାର ନାହିଁ।';

  @override
  String get how1Scan =>
      'ପ୍ୟାକେଟର ପୁଷ୍ଟି ତାଲିକା ଫୋନରେ ହିଁ ପଢ଼ାଯାଏ। ସେଭ୍ କରିବା ପୂର୍ବରୁ ଆପଣ ସଂଖ୍ୟାଗୁଡ଼ିକୁ ଫଟୋ ସହ ମିଳାଇ ଦେଖନ୍ତି।';

  @override
  String get how2 => 'ଖାଦ୍ୟଗୁଡ଼ିକ ନାମ ପାଆନ୍ତି';

  @override
  String get how2Note => 'AI ଭୋଜନ ଦେଖି କହେ, ଯେପରି “ଡାଲି ତଡ଼କା, 1 ଗିନା”।';

  @override
  String get how2More =>
      'ଏହା ଫଟୋ କିମ୍ବା ଲେଖା, ଦିନର କେଉଁ ଭୋଜନ, ଓ ଆପଣ ବାଛିଥିବା ରନ୍ଧନଶୈଳୀ ପାଏ। ଏହା ନାମ, ପରିମାଣ ଓ ଖାଦ୍ୟ କିପରି ରନ୍ଧାଯାଇଛି ତାହା ଉତ୍ତରରେ ଦିଏ।';

  @override
  String get how3 => 'ଫୋନ୍ ସେଗୁଡ଼ିକୁ ଖୋଜେ';

  @override
  String get how3Note => 'ଆପ୍ ଭିତରେ ଥିବା 13,000 ରୁ ଅଧିକ ଖାଦ୍ୟର ଏକ ତାଲିକାରେ।';

  @override
  String get how3More =>
      'ଅଧିକାଂଶ ଆମେରିକାର କୃଷି ବିଭାଗର ଖାଦ୍ୟ ତଥ୍ୟରୁ ଆସେ। ଭାରତୀୟ ବ୍ୟଞ୍ଜନଗୁଡ଼ିକ ଆମ ନିଜ ରେସିପି, ଯାହାର ହିସାବ ସେହି ତଥ୍ୟରୁ ହୋଇଛି ଓ ଏପର୍ଯ୍ୟନ୍ତ ଓଜନ କରି ଯାଞ୍ଚ ହୋଇନାହିଁ।';

  @override
  String get how3Names =>
      'ବ୍ୟଞ୍ଜନଗୁଡ଼ିକ ଅନେକ ଭାରତୀୟ ଭାଷାର ନାମରେ ମଧ୍ୟ ମିଳେ, ଏବଂ ଇଣ୍ଟରନେଟ୍ ସଂଯୋଗ ବିନା।';

  @override
  String get how3Missing =>
      'କୌଣସି ଖାଦ୍ୟ ତାଲିକାରେ ନ ଥିଲେ, ଆପଣ AI କୁ ତା’ର ଅନୁମାନ କରିବାକୁ କହିପାରିବେ। ଏପରି ସଂଖ୍ୟାରେ ସର୍ବଦା AI ଅନୁମାନ ବୋଲି ଲେଖା ରହେ।';

  @override
  String get how4 => 'ସବୁଠାରୁ ଭଲ ମେଳ ବଛାଯାଏ';

  @override
  String get how4Note =>
      'ଏହା ଡାଲି ତଡ଼କା ନା ଡାଲି ମଖନୀ? ଗୋଟିଏ ଗିନା ନା ଦୁଇଟି? AI ବାଛେ।';

  @override
  String get how4More =>
      'ଏହା କେବଳ ତାଲିକାର ଖାଦ୍ୟ, ପରିମାଣ ଓ ତେଲର ଚାରିଟି ସ୍ତର ମଧ୍ୟରୁ ବାଛିପାରେ। ପ୍ରତ୍ୟେକ ଥର ବାଛିବା ସହ ଏହା କେତେ ନିଶ୍ଚିତ ତାହା ମଧ୍ୟ କହେ।';

  @override
  String get how4Judge =>
      'ବାଛିବା ପାଇଁ ତିଆରି ମଡେଲଗୁଡ଼ିକ ପ୍ରକୃତ ସମ୍ଭାବନା କହନ୍ତି। ଅନ୍ୟ ସବୁ ମଡେଲ୍ ନିଜେ କେତେ ନିଶ୍ଚିତ ତାହା କେବଳ ଅନୁମାନ କରନ୍ତି, ତେଣୁ ସେତେବେଳେ ଆପ୍ ଆପଣଙ୍କୁ ଅଧିକ ଥର ପଚାରେ।';

  @override
  String get how5 => 'ବାକି ଉତ୍ତର ଆପଣ ଦିଅନ୍ତି';

  @override
  String get how5Note => 'ଯାହା ନିଶ୍ଚିତ ନୁହେଁ, ତାହା ଏକ ଛୋଟ ପ୍ରଶ୍ନ ହୋଇଯାଏ।';

  @override
  String get how5More =>
      'ସେଭ୍ କରିବା ପୂର୍ବରୁ ଆପଣ ପ୍ରତ୍ୟେକ ଖାଦ୍ୟ ଓ ପ୍ରତ୍ୟେକ ପରିମାଣ ବଦଳାଇପାରିବେ। ଆପଣ ସେଭ୍ ନ କରିବା ପର୍ଯ୍ୟନ୍ତ କିଛି ସେଭ୍ ହୁଏ ନାହିଁ।';

  @override
  String get how6 => 'ଫୋନ୍ ହିସାବ କରେ';

  @override
  String get how6Note => 'ଖାଦ୍ୟର ଓଜନକୁ ତା’ର 100 g ରେ ଥିବା ପରିମାଣ ସହ ଗୁଣାଯାଏ।';

  @override
  String get how6Hidden =>
      'ଆପଣ ସଂଖ୍ୟା ଲୁଚାଇଛନ୍ତି, ତେଣୁ ଏଠାରେ କୌଣସି ଉଦାହରଣ ଦେଖାଯାଏ ନାହିଁ।';

  @override
  String how6Sum(String portion, String food, String per100, String kcal) {
    return '$portion $food: 100 g ରେ $per100 kcal ହିସାବରେ, ମୋଟ $kcal kcal ହୁଏ।';
  }

  @override
  String get how6Oil =>
      'ତେଲ ଓ ଘିଅ ସବୁଠାରୁ ଅଧିକ ଫରକ ଆଣେ ଓ ଏହାକୁ ଦେଖିବା ସବୁଠାରୁ କଷ୍ଟ। ସେହି ଡାଲି, ଏତିକି ତେଲ କିମ୍ବା ଘିଅ ସହ:';

  @override
  String get how7 => 'ଡାଏରୀ ଏହାକୁ ରଖେ';

  @override
  String get how7Note => 'ଏନକ୍ରିପ୍ଟ ହୋଇ, ଓ କେବଳ ଏହି ଫୋନରେ।';

  @override
  String get how7More =>
      'କୌଣସି ଆକାଉଣ୍ଟ ନାହିଁ ଓ ଅନ୍ୟ କେଉଁଠି କୌଣସି କପି ନାହିଁ। ବ୍ୟାକଅପ୍ ହେଉଛି ଆପଣ ନିଜେ ତିଆରି କରୁଥିବା ଏକ ଫାଇଲ୍।';

  @override
  String get how8 => 'ଆପଣ ଏକ ସାରାଂଶ ପାଆନ୍ତି';

  @override
  String get how8Note =>
      'ଆପଣଙ୍କ ଭାଷାରେ କିଛି ବାକ୍ୟ, ଓ ତାହାକୁ ପଢ଼ି ଶୁଣାଇବାକୁ ଏକ ସ୍ୱର।';

  @override
  String get how8More =>
      'ଏହା କେବଳ ଆପଣ ନିଶ୍ଚିତ କରିଥିବା ସଂଖ୍ୟା ପାଏ। ଏହାର ଲେଖାରେ ଅନ୍ୟ କୌଣସି ସଂଖ୍ୟା କିମ୍ବା ଅନ୍ୟ ଭାଷା ଥିଲେ, ଆପ୍ ତାହାକୁ ବାଦ୍ ଦେଇ ନିଜେ ଏକ ସରଳ ଧାଡ଼ି ଲେଖେ।';

  @override
  String get howLeaves => 'ଫୋନରୁ କ’ଣ ବାହାରକୁ ଯାଏ';

  @override
  String get leavesPhoto => 'ଭୋଜନର ଫଟୋ';

  @override
  String get leavesVoice => 'ଆପଣଙ୍କ ସ୍ୱର';

  @override
  String get leavesWords => 'ଆପଣଙ୍କ ଲେଖା';

  @override
  String get leavesNumbers => 'ସାରାଂଶ ପାଇଁ ଭୋଜନର ସଂଖ୍ୟା ଓ ଆପଣଙ୍କ ଲକ୍ଷ୍ୟ';

  @override
  String get leavesNobody => 'ଏଠାରେ ରହେ';

  @override
  String get howLimits => 'ଏହା କ’ଣ କରିପାରେ ନାହିଁ';

  @override
  String get howLimit1 =>
      'ଫଟୋରେ ତେଲ, ଚିନି କିମ୍ବା ତଳେ ଥିବା ଜିନିଷ ଦେଖାଯାଏ ନାହିଁ। ସେଥିପାଇଁ ଆପ୍ ପଚାରେ।';

  @override
  String get howLimit2 =>
      'ଘରେ ରନ୍ଧା ବ୍ୟଞ୍ଜନ କେବେ ବି ତାଲିକାର ବ୍ୟଞ୍ଜନ ସହ ପୂରା ସମାନ ନୁହେଁ। ଆହୁରି ସଠିକ୍ ହିସାବ ପାଇଁ ଖାଦ୍ୟକୁ ଥରେ ଓଜନ କରି ନିଜ ଖାଦ୍ୟ ଭାବେ ସେଭ୍ କରନ୍ତୁ।';

  @override
  String get howLimit3 =>
      'AI ଖାଦ୍ୟର ଭୁଲ ନାମ କହିପାରେ, ଅଥଚ ନିଶ୍ଚିତ ଥିବା ଭଳି ଲାଗିପାରେ। ସେଭ୍ କରିବା ପୂର୍ବରୁ ନାମଗୁଡ଼ିକ ଦେଖନ୍ତୁ।';

  @override
  String sureWords(int share) {
    return '$share ପ୍ରତିଶତ ପର୍ଯ୍ୟନ୍ତ ନିଶ୍ଚିତ ଥିଲେ, ଆପ୍ ଆପଣଙ୍କୁ ପଚାରେ। ତା’ଠାରୁ ଅଧିକ ହେଲେ ଏହା ନିଜେ ବାଛେ, ଓ ଆପଣ ତଥାପି ବଦଳାଇପାରିବେ।';
  }

  @override
  String sureBelow(int share) {
    return '$share% ରୁ କମ୍ ନିଶ୍ଚିତ: ଆପଣଙ୍କୁ ପଚରାଯାଏ';
  }

  @override
  String sureAbove(int share) {
    return '$share% ବା ଅଧିକ: ଆପଣଙ୍କ ପାଇଁ ବଛାଯାଏ';
  }

  @override
  String get priceNoteTokens =>
      '“ପଠାଇଲେ” ଓ “ଉତ୍ତର” ର ଦର ଦଶ ଲକ୍ଷ ଟୋକେନ୍ ପାଇଁ। ଟୋକେନ୍ ହେଉଛି ଶବ୍ଦ କିମ୍ବା ଫଟୋର ଛୋଟ ଛୋଟ ଅଂଶ।';

  @override
  String get appLanguage => 'ଆପର ଭାଷା';

  @override
  String get languageAuto => 'ଫୋନର ଭାଷା ସହ ସମାନ';

  @override
  String get languageBeta => 'ବିଟା';

  @override
  String get languageChanges =>
      'ଆପଣ ଭାଷା ବାଛିଲେ ଆପର ଲେଖା, ଆମର ଭାରତୀୟ ବ୍ୟଞ୍ଜନର ନାମ ଓ ଭୋଜନର ସାରାଂଶ ବଦଳେ। ଅନ୍ୟ ଖାଦ୍ୟ ଇଂରାଜୀରେ ରହେ।';

  @override
  String languageSummaryStays(String language) {
    return 'ସାରାଂଶ $language ଭାଷାରେ ହିଁ ରହେ। ଏହି ଭାଷାରେ ଏହା ଏପର୍ଯ୍ୟନ୍ତ ଉପଲବ୍ଧ ନାହିଁ।';
  }

  @override
  String get languageByAi =>
      'ଏହି ଅନୁବାଦଗୁଡ଼ିକ AI ଲେଖିଛି, ଓ ଏପର୍ଯ୍ୟନ୍ତ କୌଣସି ମାତୃଭାଷୀ ଏହାକୁ ଯାଞ୍ଚ କରିନାହାନ୍ତି। ବିଟା ଚିହ୍ନ ଥିବା ଭାଷାରେ ବୋଧହୁଏ ଅଧିକ ଭୁଲ ଅଛି।';

  @override
  String get languageReport => 'ଭୁଲ ଜଣାନ୍ତୁ';

  @override
  String dishName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'roti': 'ରୁଟି (ଚପାତି)',
      'ghee_roti': 'ଘିଅ ଲଗା ରୁଟି',
      'paratha': 'ସାଦା ପରଟା',
      'aloo_paratha': 'ଆଳୁ ପରଟା',
      'naan': 'ନାନ୍',
      'poori': 'ପୁରି',
      'jeera_rice': 'ଜିରା ରାଇସ୍',
      'veg_pulao': 'ଭେଜ୍ ପଲାଉ',
      'chicken_biryani': 'ଚିକେନ୍ ବିରିୟାନି',
      'veg_biryani': 'ଭେଜ୍ ବିରିୟାନି',
      'khichdi': 'ମୁଗ ଡାଲି ଖେଚୁଡ଼ି',
      'dal_tadka': 'ଡାଲି ତଡ଼କା',
      'dal_makhani': 'ଡାଲି ମଖନୀ',
      'rajma': 'ରାଜମା ମସଲା',
      'chole': 'ଛୋଲେ (ଚଣା ମସଲା)',
      'kadhi': 'କଢ଼ି',
      'palak_paneer': 'ପାଳଙ୍ଗ ପନିର',
      'paneer_butter_masala': 'ପନିର ବଟର୍ ମସଲା',
      'matar_paneer': 'ମଟର ପନିର',
      'aloo_gobi': 'ଆଳୁ ଫୁଲକୋବି',
      'aloo_sabzi': 'ଆଳୁ ତରକାରୀ',
      'bhindi_masala': 'ଭେଣ୍ଡି ମସଲା',
      'baingan_bharta': 'ବାଇଗଣ ଭର୍ତ୍ତା',
      'chicken_curry': 'ଚିକେନ୍ ତରକାରୀ',
      'butter_chicken': 'ବଟର୍ ଚିକେନ୍',
      'tandoori_chicken': 'ତନ୍ଦୁରୀ ଚିକେନ୍',
      'mutton_curry': 'ମଟନ୍ ତରକାରୀ',
      'raita': 'କାକୁଡ଼ି ରାଇତା',
      'chicken_65': 'ଚିକେନ୍ 65',
      'poha': 'ପୋହା (ଚୁଡ଼ା)',
      'samosa': 'ସିଙ୍ଗଡ଼ା',
      'pakora': 'ପିଆଜ ପକୋଡ଼ି',
      'parippu_vada': 'ଡାଲି ବରା',
      'dhokla': 'ଢୋକଲା',
      'besan_chilla': 'ବେସନ ଚିଲା',
      'pav_bhaji': 'ପାଓ ଭାଜି (କେବଳ ଭାଜି)',
      'masala_omelette': 'ମସଲା ଅମଲେଟ୍',
      'gulab_jamun': 'ଗୁଲାବ ଜାମୁନ',
      'kheer': 'ଚାଉଳ କ୍ଷୀରି',
      'gajar_halwa': 'ଗାଜର ହାଲୁଆ',
      'sooji_halwa': 'ସୁଜି ହାଲୁଆ',
      'besan_ladoo': 'ବେସନ ଲଡ଼ୁ',
      'masala_chai_sugar': 'ଚିନି ଦିଆ କ୍ଷୀର ଚା',
      'masala_chai_plain': 'ଚିନି ବିନା କ୍ଷୀର ଚା',
      'sweet_lassi': 'ମିଠା ଲସି',
      'buttermilk': 'ଲୁଣ ଦିଆ ଘୋଳ (ଛାଛ)',
      'idli': 'ଇଡଲି',
      'dosa': 'ସାଦା ଦୋସା',
      'masala_dosa': 'ମସଲା ଦୋସା',
      'uttapam': 'ପିଆଜ ଉତ୍ତପମ୍',
      'medu_vada': 'ବିରି ବରା',
      'upma': 'ସୁଜି ଉପମା',
      'ven_pongal': 'ଭେନ୍ ପୋଙ୍ଗଲ୍',
      'sambar': 'ସମ୍ବର',
      'rasam': 'ରସମ୍',
      'coconut_chutney': 'ନଡ଼ିଆ ଚଟଣି',
      'lemon_rice': 'ଲେମ୍ବୁ ଭାତ',
      'curd_rice': 'ଦହି ଭାତ',
      'puttu': 'ପୁଟ୍ଟୁ',
      'kadala_curry': 'କଡଲା କରି (କଳା ଚଣା)',
      'appam': 'ଆପ୍ପମ୍',
      'idiyappam': 'ଇଡିଆପ୍ପମ୍',
      'vegetable_stew': 'କେରଳ ଭେଜ୍ ଷ୍ଟୁ',
      'avial': 'ଅଭିୟଲ୍',
      'cabbage_thoran': 'ବନ୍ଧାକୋବି ଥୋରନ୍',
      'beans_thoran': 'ବିନ୍ସ ଥୋରନ୍',
      'kerala_parotta': 'କେରଳ ପରୋଟା',
      'kerala_fish_curry': 'କେରଳ ମାଛ ତରକାରୀ',
      'fish_fry': 'ମାଛ ଭଜା',
      'beef_ularthiyathu': 'କେରଳ ବିଫ୍ ଫ୍ରାଏ',
      'egg_curry': 'ଅଣ୍ଡା ତରକାରୀ',
      'pazham_pori': 'ପଳମ୍ ପୋରି (କଦଳୀ ପକୋଡ଼ି)',
      'banana_chips': 'କେରଳ କଦଳୀ ଚିପ୍ସ',
      'semiya_payasam': 'ସିମେଇ କ୍ଷୀରି',
      'filter_coffee_sugar': 'ଚିନି ଦିଆ ଫିଲ୍ଟର କଫି',
      'filter_coffee_plain': 'ଚିନି ବିନା ଫିଲ୍ଟର କଫି',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get changeAmount => 'ପରିମାଣ ବଦଳାନ୍ତୁ';

  @override
  String get activityWalks => 'କିଛି ଚଲାବୁଲା କିମ୍ବା ହାଲୁକା ଖେଳକୁଦ';

  @override
  String get activityFeet =>
      'ବହୁତ ସମୟ ଠିଆ ହୋଇ ବା ଚାଲି କଟେ, କିମ୍ବା ଅଧିକାଂଶ ଦିନ ଖେଳକୁଦ';

  @override
  String get activityJob => 'ଶାରୀରିକ ପରିଶ୍ରମର କାମ କିମ୍ବା କଠିନ ଖେଳକୁଦ';

  @override
  String get activityHardest => 'ଶାରୀରିକ ପରିଶ୍ରମର କାମ ଓ କଠିନ ଖେଳକୁଦ, ଦୁଇଟି ଯାକ';

  @override
  String get activityNote => 'ୱେଟ୍ ଟ୍ରେନିଂକୁ ଛାଡ଼ି। ତାହା ଏହା ପରର ପ୍ରଶ୍ନ।';

  @override
  String get weightTraining => 'ୱେଟ୍ ଟ୍ରେନିଂ';

  @override
  String get trainingAge => 'କେତେ ଦିନ ହେଲା ଟ୍ରେନିଂ କରୁଛି';

  @override
  String get trainingUnder2 => '2 ବର୍ଷରୁ କମ୍';

  @override
  String get training2to5 => '2 ରୁ 5 ବର୍ଷ';

  @override
  String get trainingOver5 => '5 ବର୍ଷରୁ ଅଧିକ';

  @override
  String get aimLoseFat => 'ଫ୍ୟାଟ୍ କମାଇବା';

  @override
  String get aimBoth => 'ଉଭୟ';

  @override
  String get aimMuscle => 'ମାଂସପେଶୀ ବଢ଼ାଇବା';

  @override
  String get aimBothNote =>
      'ଓଜନ ସମାନ, କିନ୍ତୁ ଫ୍ୟାଟ୍ କମ୍ ଓ ମାଂସପେଶୀ ଅଧିକ। ଯେଉଁମାନେ ନୂଆ କରି ଆରମ୍ଭ କରୁଛନ୍ତି ଓ ଯେଉଁମାନଙ୍କ ଶରୀରରେ ଫ୍ୟାଟ୍ ଅଧିକ, ସେମାନଙ୍କ ପାଇଁ ଏହା ସବୁଠାରୁ ଭଲ କାମ କରେ।';

  @override
  String get paceGentle => 'ଧୀରେ';

  @override
  String get paceSteady => 'ମଧ୍ୟମ';

  @override
  String get paceFast => 'ଶୀଘ୍ର';

  @override
  String loseAbout(String weight, String percent) {
    return 'ସପ୍ତାହକୁ ପ୍ରାୟ $weight କମାଇବା, ଆପଣ ବୋଧହୁଏ ଯେତିକି ଶକ୍ତି ଖର୍ଚ୍ଚ କରନ୍ତି ତା’ଠାରୁ $percent% କମ୍ ଖାଇ।';
  }

  @override
  String gainAbout(String weight, String percent) {
    return 'ସପ୍ତାହକୁ ପ୍ରାୟ $weight ବଢ଼ାଇବା, ଆପଣ ବୋଧହୁଏ ଯେତିକି ଶକ୍ତି ଖର୍ଚ୍ଚ କରନ୍ତି ତା’ଠାରୁ $percent% ଅଧିକ ଖାଇ।';
  }

  @override
  String get gainFastNote =>
      'ଗୋଟିଏ ଛୋଟ ଗବେଷଣାରୁ ମନେହୁଏ ଯେ ଶୀଘ୍ର ଓଜନ ବଢ଼ାଇଲେ ମୁଖ୍ୟତଃ ଫ୍ୟାଟ୍ ହିଁ ବଢ଼େ। ଅନେକଙ୍କ ପାଇଁ ଧୀରେ ବଢ଼ାଇବା ଯଥେଷ୍ଟ।';

  @override
  String get bodyFat => 'ଶରୀରର ଫ୍ୟାଟ୍';

  @override
  String bodyFatEstimated(String percent) {
    return 'ପ୍ରାୟ $percent%, ଅନୁମାନ';
  }

  @override
  String bodyFatTape(String percent) {
    return 'ପ୍ରାୟ $percent%, ଫିତା ମାପରୁ';
  }

  @override
  String bodyFatOwn(String percent) {
    return '$percent%, ଆପଣ ଦେଇଥିବା ସଂଖ୍ୟା';
  }

  @override
  String bodyFatDrawn(String percent) {
    return 'ପ୍ରାୟ $percent%, ଚିତ୍ରରୁ';
  }

  @override
  String get fromEstimate => 'ଅନୁମାନ';

  @override
  String get fromTape => 'ଫିତା ମାପ';

  @override
  String get fromDrawing => 'ଚିତ୍ର';

  @override
  String get bodyFatWhy =>
      'ପ୍ରୋଟିନର ହିସାବ ପାଇଁ ଲକ୍ଷ୍ୟରେ ଆପଣଙ୍କର ଫ୍ୟାଟ୍ ବାଦ୍ ଦେଇ ବାକି ଓଜନ ନିଆଯାଏ।';

  @override
  String get bodyFatEstimateNote =>
      'ଆପଣଙ୍କ ଉଚ୍ଚତା, ଓଜନ, ବୟସ ଓ ଲିଙ୍ଗରୁ ହିସାବ ହୋଇଛି। ଏହି ସୂତ୍ର ୟୁରୋପର ଲୋକଙ୍କୁ ନେଇ ତିଆରି, ତେଣୁ ଭାରତୀୟଙ୍କ ପାଇଁ ଫଳ ଅନେକ ସମୟରେ ପ୍ରକୃତଠାରୁ କମ୍ ଆସେ। ଫିତାରେ ମାପିବା ଆହୁରି ଭଲ।';

  @override
  String get tapeHelp =>
      'ବେକ: କଣ୍ଠମଣିର (ବେକ ଆଗରେ ଥିବା ଉଚ୍ଚ ଅଂଶ) ଠିକ୍ ତଳେ। ଅଣ୍ଟା: ପୁରୁଷଙ୍କ ପାଇଁ ନାଭି ସହ ସମାନ ଉଚ୍ଚତାରେ, ମହିଳାଙ୍କ ପାଇଁ ସବୁଠାରୁ ସରୁ ଜାଗାରେ। ହିପ୍: ସବୁଠାରୁ ଚଉଡ଼ା ଜାଗାରେ। ଫିତାକୁ ସମତଳ ଭାବେ ଦେହରେ ଲଗାଇ ରଖନ୍ତୁ, କିନ୍ତୁ ଟାଇଟ୍ କରନ୍ତୁ ନାହିଁ।';

  @override
  String get tapeWrong =>
      'ଏହି ସଂଖ୍ୟାଗୁଡ଼ିକ ପରସ୍ପର ସହ ମେଳ ଖାଉନାହିଁ। ଦୟାକରି ଆଉ ଥରେ ମାପନ୍ତୁ।';

  @override
  String get bodyFatOwnNote =>
      'ସ୍କାନ୍ କିମ୍ବା ଓଜନ ମେସିନରୁ ମିଳିଥିବା ସଂଖ୍ୟା। ଘରର ମେସିନରେ ଫଳ କିଛି ପ୍ରତିଶତ ପଏଣ୍ଟ କମ୍ ବା ଅଧିକ ହୋଇପାରେ।';

  @override
  String get drawingNote =>
      'ଯେଉଁଟି ଆପଣଙ୍କ ସହ ସବୁଠାରୁ ଅଧିକ ମିଶୁଛି, ତାହା ବାଛନ୍ତୁ। ଏହା କେବଳ ଏକ ମୋଟାମୋଟି ଅନ୍ଦାଜ।';

  @override
  String bodyDrawing(String percent) {
    return 'ପ୍ରାୟ $percent% ଫ୍ୟାଟ୍ ଥିବା ଶରୀରର ରେଖାଚିତ୍ର';
  }

  @override
  String useBodyFat(String percent) {
    return '$percent% ବ୍ୟବହାର କରନ୍ତୁ';
  }

  @override
  String get waist => 'ଅଣ୍ଟା';

  @override
  String get neck => 'ବେକ';

  @override
  String get hips => 'ହିପ୍';

  @override
  String get unitPercent => 'ପ୍ରତିଶତ';

  @override
  String get editMacros => 'ପ୍ରୋଟିନ୍, କାର୍ବୋହାଇଡ୍ରେଟ୍, ଫ୍ୟାଟ୍';

  @override
  String macroPart(String percent, String grams, String unit) {
    return 'ଶକ୍ତିର $percent%\nପ୍ରତି $unit ଓଜନକୁ $grams g';
  }

  @override
  String macroPartShort(String percent) {
    return 'ଶକ୍ତିର $percent%';
  }

  @override
  String energyStays(String kcal) {
    return 'ଦିନର ମୋଟ $kcal kcal ହିଁ ରହେ। ଗୋଟିଏ ପରିମାଣ ବଦଳିଲେ ଅନ୍ୟ ଗୋଟିଏ କମେ ବା ବଢ଼େ।';
  }

  @override
  String get backToSuggested => 'ପରାମର୍ଶିତ ପରିମାଣକୁ ଫେରନ୍ତୁ';

  @override
  String get noteProteinLow =>
      'ଅଧିକାଂଶ ବୟସ୍କଙ୍କର ଯେତିକି ପ୍ରୋଟିନ୍ ଦରକାର, ଏହା ତା’ଠାରୁ କମ୍।';

  @override
  String get noteProteinHigh =>
      'ଅଧିକାଂଶ ଲୋକଙ୍କ ପାଇଁ ଏହାଠାରୁ ଅଧିକ ପ୍ରୋଟିନରୁ କୌଣସି ଅତିରିକ୍ତ ଲାଭ ମିଳେ ନାହିଁ।';

  @override
  String get noteFatLow =>
      'ଶକ୍ତିର 20% ରୁ କମ୍ ଫ୍ୟାଟରୁ ଆସିଲେ ଶରୀରରେ ଅତ୍ୟାବଶ୍ୟକ ଫ୍ୟାଟ୍ ଓ ଭିଟାମିନର ଅଭାବ ହୋଇପାରେ।';

  @override
  String get noteFatHigh =>
      'ଏତେ ଫ୍ୟାଟ୍ ଖାଇଲେ କାର୍ବୋହାଇଡ୍ରେଟ୍ ପାଇଁ ଜାଗା କମିଯାଏ, ଅଥଚ ଟ୍ରେନିଂ ଓ ଦୈନନ୍ଦିନ ଜୀବନ କାର୍ବୋହାଇଡ୍ରେଟର ଶକ୍ତିରେ ହିଁ ଚାଲେ।';

  @override
  String get goalTapMacro => 'କୌଣସି ପରିମାଣ ବଦଳାଇବାକୁ ତା’ ଉପରେ ଟାପ୍ କରନ୍ତୁ।';

  @override
  String get goalLifterProtein =>
      'ପ୍ରୋଟିନ୍ ଅଧିକ, କାରଣ ଆପଣ ୱେଟ୍ ଟ୍ରେନିଂ କରନ୍ତି। କୌଣସି ପରିମାଣ ବଦଳାଇବାକୁ ତା’ ଉପରେ ଟାପ୍ କରନ୍ତୁ।';

  @override
  String get goalOwnMacros =>
      'ଏହି ପରିମାଣଗୁଡ଼ିକ ଆପଣ ବଦଳାଇଛନ୍ତି। ପୁଣି ବଦଳାଇବାକୁ ଯେକୌଣସି ଗୋଟିଏ ଉପରେ ଟାପ୍ କରନ୍ତୁ।';

  @override
  String get goalAskDoctor =>
      'କିଡନୀ ରୋଗ କିମ୍ବା ଡାଇବେଟିସ୍ ଥିଲେ, ଅଧିକ ପ୍ରୋଟିନ୍ ଖାଇବା କିମ୍ବା କାର୍ବୋହାଇଡ୍ରେଟର ପରିମାଣ ବଦଳାଇବା ପୂର୍ବରୁ ଡାକ୍ତରଙ୍କୁ ପଚାରନ୍ତୁ।';

  @override
  String get warnLean =>
      'ଆପଣଙ୍କ ଶରୀରରେ ଏବେ ହିଁ ଫ୍ୟାଟ୍ କମ୍ ଅଛି। ଆହୁରି କମାଇଲେ ମାଂସପେଶୀ କମିଯାଇପାରେ ଓ ସ୍ୱାସ୍ଥ୍ୟର କ୍ଷତି ହୋଇପାରେ।';

  @override
  String get moreCarbs => 'ଟ୍ରେନିଂ ଦିନରେ ଅଧିକ କାର୍ବୋହାଇଡ୍ରେଟ୍';

  @override
  String moreCarbsNote(String training, String rest) {
    return 'ଟ୍ରେନିଂ ଦିନରେ $training kcal, ଅନ୍ୟ ଦିନରେ $rest kcal';
  }

  @override
  String get trainingDaysName => 'ଟ୍ରେନିଂ ଦିନ';

  @override
  String get unitAWeek => 'ସପ୍ତାହକୁ';

  @override
  String get workout => 'ୱାର୍କଆଉଟ୍';

  @override
  String workoutGoOn(String name) {
    return 'ଜାରି ରଖନ୍ତୁ: $name';
  }

  @override
  String workoutToday(String name) {
    return 'ଆଜି: $name';
  }

  @override
  String setsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nଟି ସେଟ୍',
      one: '$nଟି ସେଟ୍',
    );
    return '$_temp0';
  }

  @override
  String minutesShort(String n) {
    return '$n ମିନିଟ୍';
  }

  @override
  String get workoutRunning => 'ଚାଲୁଛି';

  @override
  String get startWorkout => 'ଆରମ୍ଭ କରନ୍ତୁ';

  @override
  String get continueWorkout => 'ଜାରି ରଖନ୍ତୁ';

  @override
  String get finishWorkout => 'ୱାର୍କଆଉଟ୍ ଶେଷ କରନ୍ତୁ';

  @override
  String get repeatLast => 'ଗତ ଥରର ୱାର୍କଆଉଟ୍ ପୁଣି କରନ୍ତୁ';

  @override
  String get emptyWorkout => 'ଖାଲି ୱାର୍କଆଉଟ୍';

  @override
  String get emptyWorkoutNote => 'କରୁ କରୁ ବ୍ୟାୟାମ ବାଛନ୍ତୁ';

  @override
  String get nextWorkout => 'ଆପଣଙ୍କ ପ୍ଲାନରେ ଏହା ପରେ';

  @override
  String get otherWorkouts => 'କିମ୍ବା ଅନ୍ୟ ଗୋଟିଏ';

  @override
  String get plans => 'ପ୍ଲାନ୍';

  @override
  String get plansNote =>
      'କୌଣସି ପ୍ଲାନ୍ ଅନୁସରଣ କରିବାକୁ ତା’ ଉପରେ ଟାପ୍ କରନ୍ତୁ। ଆପଣ ପ୍ରତ୍ୟେକଟିକୁ ବଦଳାଇପାରିବେ।';

  @override
  String get planFullBody => 'ପୂରା ଶରୀର';

  @override
  String get planFullBodyNote =>
      'ସପ୍ତାହକୁ 3 ଦିନ, ଜିମରେ। ନୂଆ କରି ଆରମ୍ଭ କରୁଥିବା ଲୋକଙ୍କ ପାଇଁ ଭଲ।';

  @override
  String get planUpperLower => 'ଶରୀରର ଉପର ଓ ତଳ ଭାଗ';

  @override
  String get planUpperLowerNote =>
      'ସପ୍ତାହକୁ 4 ଦିନ, ଜିମରେ। କିଛି ମାସ ଟ୍ରେନିଂ କରିସାରିଥିବା ଲୋକଙ୍କ ପାଇଁ।';

  @override
  String get planPushPull => 'ପୁଶ୍, ପୁଲ୍, ଗୋଡ଼';

  @override
  String get planPushPullNote =>
      'ସପ୍ତାହକୁ 6 ଦିନ, ଜିମରେ। ଅଭିଜ୍ଞତା ଓ ସମୟ ଥିବା ଲୋକଙ୍କ ପାଇଁ।';

  @override
  String get planHome => 'ଘରେ';

  @override
  String get planHomeNote =>
      'ସପ୍ତାହକୁ 3 ଦିନ, ନିଜ ଶରୀରର ଓଜନ, ଗୋଟିଏ ବ୍ୟାକପ୍ୟାକ୍ ଓ ଗୋଟିଏ ଚେୟାର୍ ସହ।';

  @override
  String get ownPlan => 'ମୋ ନିଜ ପ୍ଲାନ୍';

  @override
  String get ownPlanNote => 'ପ୍ରତ୍ୟେକ ବ୍ୟାୟାମ ନିଜେ ବାଛନ୍ତୁ';

  @override
  String get sessionUpper => 'ଶରୀରର ଉପର ଭାଗ';

  @override
  String get sessionLower => 'ଶରୀରର ତଳ ଭାଗ';

  @override
  String get sessionPush => 'ପୁଶ୍';

  @override
  String get sessionPull => 'ପୁଲ୍';

  @override
  String get sessionLegs => 'ଗୋଡ଼';

  @override
  String planFollowed(String name) {
    return 'ଆପଣ ଏବେ ଏହି ପ୍ଲାନ୍ ଅନୁସରଣ କରୁଛନ୍ତି: $name';
  }

  @override
  String get planStopped => 'ଆପଣ ଏବେ କୌଣସି ପ୍ଲାନ୍ ଅନୁସରଣ କରୁନାହାନ୍ତି';

  @override
  String get planDeleted => 'ପ୍ଲାନ୍ ଡିଲିଟ୍ ହେଲା';

  @override
  String get deletePlan => 'ପ୍ଲାନ୍ ଡିଲିଟ୍ କରନ୍ତୁ';

  @override
  String get copyPlan => 'ପ୍ଲାନ୍ କପି କରନ୍ତୁ';

  @override
  String copyName(String name) {
    return '$name (କପି)';
  }

  @override
  String editPlan(String name) {
    return '$name ବଦଳାନ୍ତୁ';
  }

  @override
  String get planName => 'ନାମ';

  @override
  String get workoutName => 'ନାମ';

  @override
  String get addWorkout => 'ୱାର୍କଆଉଟ୍ ଯୋଗ କରନ୍ତୁ';

  @override
  String get removeWorkout => 'ଏହି ୱାର୍କଆଉଟ୍ ହଟାନ୍ତୁ';

  @override
  String get workoutRemoved => 'ୱାର୍କଆଉଟ୍ ହଟାଗଲା';

  @override
  String get addExercise => 'ବ୍ୟାୟାମ ଯୋଗ କରନ୍ତୁ';

  @override
  String get exercises => 'ବ୍ୟାୟାମ';

  @override
  String get searchExercise => 'ବ୍ୟାୟାମ ଖୋଜନ୍ତୁ';

  @override
  String get noEquipment => 'ଉପକରଣ ବିନା';

  @override
  String ownExercise(String name) {
    return '“$name” ଯୋଗ କରନ୍ତୁ';
  }

  @override
  String get ownExerciseNote => 'ଆପଣଙ୍କ ନିଜ ବ୍ୟାୟାମ ଭାବେ';

  @override
  String get ownExerciseMuscle => 'ଏହା କେଉଁ ମାଂସପେଶୀ ପାଇଁ?';

  @override
  String get ownExerciseKind => 'ଆପଣ କ’ଣ ଲେଖି ରଖିବେ?';

  @override
  String get kindLoad => 'ଓଜନ';

  @override
  String get kindBody => 'କେତେ ଥର';

  @override
  String get kindHold => 'ସେକେଣ୍ଡ';

  @override
  String get kindCardio => 'ମିନିଟ୍';

  @override
  String get muscleChest => 'ଛାତି';

  @override
  String get muscleBack => 'ପିଠି';

  @override
  String get muscleShoulders => 'କାନ୍ଧ';

  @override
  String get muscleBiceps => 'ବାଇସେପ୍ସ';

  @override
  String get muscleTriceps => 'ଟ୍ରାଇସେପ୍ସ';

  @override
  String get muscleQuads => 'ଜଙ୍ଘର ଆଗପଟ';

  @override
  String get muscleHamstrings => 'ଜଙ୍ଘର ପଛପଟ';

  @override
  String get muscleGlutes => 'ନିତମ୍ବ';

  @override
  String get muscleCalves => 'ଗୋଡ଼ ପେଣ୍ଡା';

  @override
  String get muscleCore => 'କୋର୍';

  @override
  String get muscleCardio => 'କାର୍ଡିଓ';

  @override
  String muscleAlso(String main, String others) {
    return '$main, ସାହାଯ୍ୟ କରେ $others';
  }

  @override
  String repsShort(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ଥର',
      one: '$n ଥର',
    );
    return '$_temp0';
  }

  @override
  String secondsShort(String n) {
    return '$n ସେକେଣ୍ଡ';
  }

  @override
  String extraWeightShort(String weight) {
    return '+$weight';
  }

  @override
  String get extraWeight => 'ଅତିରିକ୍ତ ଓଜନ';

  @override
  String setNumber(String n) {
    return 'ସେଟ୍ $n';
  }

  @override
  String rangeReps(String low, String high) {
    return '$low ରୁ $high ଥର';
  }

  @override
  String rangeSeconds(String low, String high) {
    return '$low ରୁ $high ସେକେଣ୍ଡ';
  }

  @override
  String rangeMinutes(String low, String high) {
    return '$low ରୁ $high ମିନିଟ୍';
  }

  @override
  String get heavierNote =>
      'ଗତ ଥର ଆପଣ ପ୍ରତ୍ୟେକ ସେଟରେ ଯେତେ ଥର କରିବାର ଥିଲା, ସେତେ ଥର କରିଥିଲେ। ଆଜି ଓଜନ ଟିକେ ଅଧିକ।';

  @override
  String get addSet => 'ସେଟ୍ ଯୋଗ କରନ୍ତୁ';

  @override
  String get deleteSet => 'ଏହି ସେଟ୍ ଡିଲିଟ୍ କରନ୍ତୁ';

  @override
  String get setDeleted => 'ସେଟ୍ ଡିଲିଟ୍ ହେଲା';

  @override
  String exerciseRemoved(String name) {
    return '$name ହଟାଗଲା';
  }

  @override
  String removeExercise(String name) {
    return '$name ହଟାନ୍ତୁ';
  }

  @override
  String setDone(String n, String name, String amount) {
    return '$name, ସେଟ୍ $n, $amount';
  }

  @override
  String changeSet(String n, String name) {
    return '$name, ସେଟ୍ $n ବଦଳାନ୍ତୁ';
  }

  @override
  String workoutSaved(String sets) {
    return 'ୱାର୍କଆଉଟ୍ ସେଭ୍ ହେଲା: $sets';
  }

  @override
  String get workoutNothing =>
      'କୌଣସି ସେଟ୍ କରାଯାଇନାହିଁ, ତେଣୁ କିଛି ସେଭ୍ ହେଲା ନାହିଁ';

  @override
  String get workoutDeleted => 'ୱାର୍କଆଉଟ୍ ଡିଲିଟ୍ ହେଲା';

  @override
  String get deleteWorkout => 'ୱାର୍କଆଉଟ୍ ଡିଲିଟ୍ କରନ୍ତୁ';

  @override
  String get workoutNotInGoal =>
      'ଟ୍ରେନିଂରେ ଖର୍ଚ୍ଚ ହେଉଥିବା ଶକ୍ତି ଆପଣ ଖାଇପାରିବା ଖାଦ୍ୟର ପରିମାଣରେ ଯୋଗ ହୁଏ ନାହିଁ। ଆପଣଙ୍କ ଦୈନିକ ଲକ୍ଷ୍ୟରେ ଟ୍ରେନିଂ ଦିନ ପାଇଁ ଏକ ସ୍ଥାନ ଅଛି।';

  @override
  String get workoutCare =>
      'କେଉଁଠି ଯନ୍ତ୍ରଣା ହେଲେ ବନ୍ଦ କରନ୍ତୁ। କୌଣସି ରୋଗ କିମ୍ବା ଆଘାତ ଥିଲେ, କିମ୍ବା ଗର୍ଭାବସ୍ଥାରେ, ଆରମ୍ଭ କରିବା ପୂର୍ବରୁ ଡାକ୍ତରଙ୍କୁ ପଚାରନ୍ତୁ।';

  @override
  String get workoutNoExercises => 'ପ୍ରଥମ ବ୍ୟାୟାମ ଯୋଗ କରନ୍ତୁ';

  @override
  String get sets => 'ସେଟ୍';

  @override
  String get least => 'ସର୍ବନିମ୍ନ';

  @override
  String get most => 'ସର୍ବାଧିକ';

  @override
  String get workoutFailed => 'ଆପଣଙ୍କ ୱାର୍କଆଉଟ୍ ଲୋଡ୍ ହେଲା ନାହିଁ।';

  @override
  String get workoutGone => 'ଏହି ୱାର୍କଆଉଟ୍ ଆଉ ନାହିଁ।';

  @override
  String get trainingTitle => 'ଟ୍ରେନିଂ';

  @override
  String trainingCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nଟି ୱାର୍କଆଉଟ୍',
      one: '$nଟି ୱାର୍କଆଉଟ୍',
    );
    return '$_temp0';
  }

  @override
  String get setsPerWeek => 'ସପ୍ତାହରେ ପ୍ରତି ମାଂସପେଶୀର ସେଟ୍';

  @override
  String setsRangeNote(String low, String high) {
    return 'ଦୁଇଟି ରେଖା $low ରୁ $high ସେଟ୍ ଦର୍ଶାଏ, ଯାହା ଆପଣଙ୍କ ପାଇଁ ଭଲ ପରିମାଣ। ଯେଉଁ ମାଂସପେଶୀ କେବଳ ସାହାଯ୍ୟ କରେ, ତା’ର ସେଟ୍ ଅଧା ଗଣାଯାଏ।';
  }

  @override
  String muscleSets(String muscle, String sets) {
    return '$muscle: ସପ୍ତାହକୁ $sets ସେଟ୍';
  }

  @override
  String get progress => 'ଅଗ୍ରଗତି';

  @override
  String progressLoad(String unit) {
    return 'କେବଳ ଥରେ ଉଠାଇଲେ ସବୁଠାରୁ ଅଧିକ ଯେତେ ଓଜନ ଉଠାଇପାରିବେ ତା’ର ଅନୁମାନ, $unit ରେ';
  }

  @override
  String get progressReps => 'ଗୋଟିଏ ସେଟରେ ସବୁଠାରୁ ଅଧିକ କେତେ ଥର';

  @override
  String get progressSeconds => 'ସବୁଠାରୁ ଲମ୍ବା ସେଟ୍, ସେକେଣ୍ଡରେ';

  @override
  String get progressMinutes => 'ସବୁଠାରୁ ଲମ୍ବା ସେସନ୍, ମିନିଟରେ';

  @override
  String get progressSoon =>
      'ଏହି ବ୍ୟାୟାମ ଥିବା ଦ୍ୱିତୀୟ ୱାର୍କଆଉଟ୍ ପରେ ରେଖା ଆରମ୍ଭ ହୁଏ।';

  @override
  String get chooseExercise => 'ବ୍ୟାୟାମ';

  @override
  String progressWords(String n, String low, String high) {
    return '$nଟି ୱାର୍କଆଉଟ୍, $low ରୁ $high';
  }

  @override
  String get weightMissing => 'ଓଜନ ଲେଖନ୍ତୁ';

  @override
  String get checkIn => 'ଅଗ୍ରଗତି ଯାଞ୍ଚ';

  @override
  String checkInFrom(String day) {
    return 'ଆପଣଙ୍କ ପରବର୍ତ୍ତୀ ଅଗ୍ରଗତି ଯାଞ୍ଚର ଦିନ: $day।';
  }

  @override
  String checkInNeeds(String days, String first, String second) {
    return 'ଆପଣଙ୍କ ଲକ୍ଷ୍ୟ କାମ କରୁଛି କି ନାହିଁ, CaloLens ପ୍ରତି ଦୁଇ ସପ୍ତାହରେ ଯାଞ୍ଚ କରିପାରିବ। ଏଥିପାଇଁ ଗତ 14 ଦିନ ମଧ୍ୟରୁ 10 ଦିନର ଭୋଜନ (ଏବେ $days) ଓ ପ୍ରତି ସପ୍ତାହରେ 4 ଦିନ ସକାଳର ଓଜନ (ଏବେ $first ଓ $second) ଦରକାର।';
  }

  @override
  String get checkInKeep => 'ଏମିତି ଜାରି ରଖନ୍ତୁ';

  @override
  String get checkInLess => 'ଟିକେ କମ୍ ଖାଆନ୍ତୁ';

  @override
  String get checkInMore => 'ଟିକେ ଅଧିକ ଖାଆନ୍ତୁ';

  @override
  String get checkInMove => 'ଟିକେ ଅଧିକ ଚଳପ୍ରଚଳ କରନ୍ତୁ';

  @override
  String get checkInMeet => 'ପ୍ରଥମେ ଲକ୍ଷ୍ୟ ପୂରଣ କରନ୍ତୁ';

  @override
  String get checkInNumbers => 'ଆପଣଙ୍କ ଗତ ଦୁଇ ସପ୍ତାହ';

  @override
  String checkInDown(String weight) {
    return 'ଗୋଟିଏ ସପ୍ତାହରେ ଆପଣଙ୍କ ହାରାହାରି ଓଜନ $weight କମିଲା।';
  }

  @override
  String checkInUp(String weight) {
    return 'ଗୋଟିଏ ସପ୍ତାହରେ ଆପଣଙ୍କ ହାରାହାରି ଓଜନ $weight ବଢ଼ିଲା।';
  }

  @override
  String get checkInSame => 'ଆପଣଙ୍କ ହାରାହାରି ଓଜନ ସମାନ ରହିଲା।';

  @override
  String checkInWaist(String length) {
    return 'ଆପଣଙ୍କ ଅଣ୍ଟା ମାପ $length କମିଛି।';
  }

  @override
  String get checkInWhyKeep =>
      'ଏହା ଆପଣଙ୍କ ଲକ୍ଷ୍ୟ ସହ ମେଳ ଖାଉଛି, ତେଣୁ କିଛି ବଦଳାଇବା ଦରକାର ନାହିଁ।';

  @override
  String get checkInWhyStuck =>
      'ଆପଣ ଲକ୍ଷ୍ୟ ପୂରଣ କରିଛନ୍ତି, କିନ୍ତୁ ଏଥିରେ ଓଜନ ପ୍ରାୟ କମୁନାହିଁ। ପ୍ରୋଟିନ୍ ସମାନ ରହିବ, କାର୍ବୋହାଇଡ୍ରେଟ୍ ଓ ଫ୍ୟାଟ୍ ଟିକେ କମିବ।';

  @override
  String get checkInWhyGain =>
      'ମାଂସପେଶୀ ଯେତେ ଶୀଘ୍ର ବଢ଼ିପାରେ, ଏହା ତା’ଠାରୁ ଶୀଘ୍ର। ପ୍ରୋଟିନ୍ ସମାନ ରହିବ, କାର୍ବୋହାଇଡ୍ରେଟ୍ ଓ ଫ୍ୟାଟ୍ ଟିକେ କମିବ।';

  @override
  String get checkInWhyKeepLess =>
      'ଆପଣ ଓଜନ ପ୍ରାୟ ସମାନ ରଖିବାକୁ ଚାହାନ୍ତି। ପ୍ରୋଟିନ୍ ସମାନ ରହିବ, କାର୍ବୋହାଇଡ୍ରେଟ୍ ଓ ଫ୍ୟାଟ୍ ଟିକେ କମିବ।';

  @override
  String get checkInWhyFast =>
      'ଏହା ଏତେ ଶୀଘ୍ର ଯେ ମାଂସପେଶୀ ମଧ୍ୟ କମିଯାଇପାରେ। ଟିକେ ଅଧିକ ଖାଇଲେ ମାଂସପେଶୀ ବଜାୟ ରଖିବାରେ ସାହାଯ୍ୟ ହୁଏ।';

  @override
  String get checkInWhySlow =>
      'ମାଂସପେଶୀ ବିଶେଷ ବଢ଼ାଇବା ପାଇଁ ଏହା ବହୁତ ଧୀର। ଟିକେ ଅଧିକ ଖାଇଲେ ସାହାଯ୍ୟ ହୁଏ।';

  @override
  String get checkInWhyMove =>
      'ଆପଣଙ୍କ ଲକ୍ଷ୍ୟ ପୂର୍ବରୁ ସବୁଠାରୁ କମ୍ ନିରାପଦ ପରିମାଣରେ ଅଛି। ଦିନକୁ ପ୍ରାୟ 2,000 ପାହୁଣ୍ଡ ଅଧିକ ଚାଲିବାକୁ ଚେଷ୍ଟା କରନ୍ତୁ, କିମ୍ବା ସପ୍ତାହକୁ ଦୁଇ ଥର 30 ମିନିଟ୍ ଲେଖାଏଁ ଆରାମରେ ଚାଲନ୍ତୁ।';

  @override
  String checkInWhyMeet(String eaten, String goal) {
    return 'ଆପଣ ଦିନକୁ $eaten kcal ଖାଇଛନ୍ତି, ଓ ଆପଣଙ୍କ ଲକ୍ଷ୍ୟ $goal। ଲକ୍ଷ୍ୟ ବଦଳାଇବା ପୂର୍ବରୁ ଦୁଇ ସପ୍ତାହ ଧରି ତା’ର ଆହୁରି ପାଖକୁ ଯିବାକୁ ଚେଷ୍ଟା କରନ୍ତୁ।';
  }

  @override
  String get checkInAverage => 'ହାରାହାରି ଓଜନ';

  @override
  String checkInWeights(String before, String after) {
    return 'ଆଗେ $before, ପରେ $after';
  }

  @override
  String get checkInEaten => 'ଆପଣ ଦିନକୁ ଖାଇଛନ୍ତି';

  @override
  String get checkInUses => 'ଆପଣଙ୍କ ଶରୀର ଦିନକୁ ଖର୍ଚ୍ଚ କରେ, ପ୍ରାୟ';

  @override
  String checkInSet(String kcal) {
    return 'ଲକ୍ଷ୍ୟ $kcal kcal କରନ୍ତୁ';
  }

  @override
  String get checkInStay => 'ମୋ ଲକ୍ଷ୍ୟ ସମାନ ରଖନ୍ତୁ';

  @override
  String get checkInNote =>
      'ଆପଣ ଡାଏରୀରେ ଲେଖିଥିବା ତଥ୍ୟରୁ ଏହି ଫୋନରେ ହିସାବ ହୋଇଛି। ଏହା ଏକ ଅନୁମାନ, ଡାକ୍ତରୀ ପରାମର୍ଶ ନୁହେଁ।';

  @override
  String get waistAdd => 'ଆପଣଙ୍କ ଅଣ୍ଟା ମାପ ଯୋଗ କରନ୍ତୁ';

  @override
  String get waistNote =>
      'ପୁରୁଷଙ୍କ ପାଇଁ ନାଭି ସହ ସମାନ ଉଚ୍ଚତାରେ, ମହିଳାଙ୍କ ପାଇଁ ସବୁଠାରୁ ସରୁ ଜାଗାରେ। ସକାଳେ, ମାସକୁ ଥରେ ବା ଦୁଇ ଥର।';

  @override
  String waistSaved(String length) {
    return 'ଅଣ୍ଟା ମାପ ସେଭ୍ ହେଲା: $length';
  }

  @override
  String waistOn(String length, String day) {
    return '$length, $day';
  }

  @override
  String learnedKcal(String kcal) {
    return 'ଏଥିରେ ଦିନକୁ $kcal kcal ଧରାଯାଇଛି, ଯାହା ଆପଣଙ୍କ ଅଗ୍ରଗତି ଯାଞ୍ଚରୁ ଜଣାପଡ଼ିଛି।';
  }

  @override
  String get guides => 'ଗାଇଡ୍';

  @override
  String get guide => 'ଗାଇଡ୍';

  @override
  String get guidesIntro =>
      'ଖାଇବା ଓ ଟ୍ରେନିଂ ବିଷୟରେ ଛୋଟ ଛୋଟ ଲେଖା, ଓ ତା’ ପଛରେ ଥିବା ଗବେଷଣା।';

  @override
  String guideMinutes(String n) {
    return 'ପଢ଼ିବାକୁ $n ମିନିଟ୍';
  }

  @override
  String get guideStudies => 'ଏହି ଲେଖା ପଛରେ ଥିବା ଗବେଷଣା';

  @override
  String get guideNext => 'ଏହା ପରେ';

  @override
  String get guideBoth => 'ଫ୍ୟାଟ୍ କମାଇବା ଓ ମାଂସପେଶୀ ବଢ଼ାଇବା';

  @override
  String get guideCalories => 'କ୍ୟାଲୋରୀ କିପରି କାମ କରେ';

  @override
  String get guideProtein => 'ଭାରତୀୟ ଖାଦ୍ୟରୁ ପ୍ରୋଟିନ୍';

  @override
  String get guideCarbsFat => 'କାର୍ବୋହାଇଡ୍ରେଟ୍ ଓ ଫ୍ୟାଟ୍';

  @override
  String get guideAround => 'ୱାର୍କଆଉଟ୍ ପୂର୍ବରୁ ଓ ପରେ ଖାଇବା';

  @override
  String get guideTraining => 'କିପରି ଟ୍ରେନିଂ କରିବେ';

  @override
  String get guideCardio => 'କାର୍ଡିଓ ଓ ଚାଲିବା';

  @override
  String get guideSleep => 'ନିଦ ଓ ମାନସିକ ଚାପ';

  @override
  String get guideSupplements => 'ସପ୍ଲିମେଣ୍ଟ';

  @override
  String get guideProgress => 'ଅଗ୍ରଗତି ମାପିବା';

  @override
  String get guidesNote => 'ଖାଇବା, ଟ୍ରେନିଂ, ନିଦ ଓ ଆହୁରି ଅନେକ କିଛି';

  @override
  String get foodPictures => 'ଖାଦ୍ୟର ଫଟୋ ଡାଉନଲୋଡ୍ କରନ୍ତୁ';

  @override
  String get foodPicturesNote =>
      'ଛୋଟ ଫଟୋଗୁଡ଼ିକ ଏକାଠି ଆସେ, ତେଣୁ ଆପଣ କ’ଣ ଖାଆନ୍ତି ତାହା କେହି ଜାଣିପାରନ୍ତି ନାହିଁ। ଆପଣ କୌଣସି ଖାଦ୍ୟ ଖୋଲିଲେ ତା’ର ବଡ଼ ଫଟୋଟି ଲୋଡ୍ ହୁଏ।';

  @override
  String pictureBy(String author, String licence) {
    return 'ଫଟୋ: $author, $licence';
  }

  @override
  String get pictureCredits => 'ଖାଦ୍ୟର ଫଟୋ କିଏ ଉଠାଇଛନ୍ତି';

  @override
  String get pictureCreditsIntro =>
      'ଫଟୋଗୁଡ଼ିକ Wikimedia Commons ର ସ୍ୱେଚ୍ଛାସେବୀମାନଙ୍କଠାରୁ ଆସିଛି। ଏଗୁଡ଼ିକୁ ଛୋଟ କରାଯାଇଛି, ଓ କେତେକର ଧାର କଟାଯାଇଛି। ଲାଇସେନ୍ସ ଦେଖିବାକୁ ଗୋଟିଏ ଫଟୋ ଉପରେ ଟାପ୍ କରନ୍ତୁ।';

  @override
  String get leavesFood => 'ଆପଣ କେଉଁ ଖାଦ୍ୟର ଫଟୋ ଖୋଲନ୍ତି';

  @override
  String get foodDatabase => 'ଖାଦ୍ୟ ଡାଟାବେସ୍';

  @override
  String get foodDatabaseNote => 'ପ୍ରତ୍ୟେକ ଖାଦ୍ୟ, ତା’ର ସଂଖ୍ୟା ଓ ଫଟୋ';

  @override
  String get allFoods => 'ସବୁ ଖାଦ୍ୟ';

  @override
  String foodCount(int count, String shown) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$shownଟି ଖାଦ୍ୟ',
      one: '$countଟି ଖାଦ୍ୟ',
    );
    return '$_temp0';
  }

  @override
  String get foodSources => 'ଉତ୍ସ';

  @override
  String get foodSourcesNote =>
      'ଦୁଇଟି ଉତ୍ସରେ ସମାନ ଖାଦ୍ୟ ଥିଲେ, ତାଲିକାରେ ଯେଉଁ ଉତ୍ସ ଉପରେ ଅଛି, ଖୋଜିବା ବେଳେ ତାହାର ଖାଦ୍ୟ ଦେଖାଯାଏ। ଆପଣ ଡାଏରୀରେ ଲେଖିଥିବା ଭୋଜନ ଯେମିତି ଅଛି ସେମିତି ରହେ।';

  @override
  String get yourFoods => 'ଆପଣଙ୍କ ଖାଦ୍ୟ';

  @override
  String get yourFoodsNote => 'ସବୁବେଳେ ଅନ୍, ସବୁବେଳେ ପ୍ରଥମେ';

  @override
  String get indianDishes => 'ଭାରତୀୟ ବ୍ୟଞ୍ଜନ';

  @override
  String get packagedFoods => 'ପ୍ୟାକେଟ୍ ଖାଦ୍ୟ';

  @override
  String get sourceUsdaLong => 'USDA ଖାଦ୍ୟ ତଥ୍ୟ';

  @override
  String moveUp(String name) {
    return '$name ଉପରକୁ ନିଅନ୍ତୁ';
  }

  @override
  String moveDown(String name) {
    return '$name ତଳକୁ ନିଅନ୍ତୁ';
  }

  @override
  String get pictures => 'ଫଟୋ';

  @override
  String get picturesAll => 'ସବୁ ଫଟୋ ଏହି ଫୋନରେ ରଖନ୍ତୁ';

  @override
  String picturesAllNote(String mb) {
    return '$mb MB, Wi-Fi ରେ କଲେ ଭଲ। ନୂଆ ଫଟୋ ଆପେ ଆପେ ଆସିବ।';
  }

  @override
  String picturesComing(String here, String total) {
    return '$totalଟିରୁ $hereଟି ଆସିଛି';
  }

  @override
  String picturesHere(String total, String mb) {
    return 'ସବୁ $totalଟି ଆସିଯାଇଛି, $mb MB';
  }

  @override
  String get picturesStopped =>
      'ଡାଉନଲୋଡ୍ ଅଟକିଗଲା। ଆପଣଙ୍କ ଇଣ୍ଟରନେଟ୍ ସଂଯୋଗ ଯାଞ୍ଚ କରନ୍ତୁ, ତା’ପରେ ପୁଣି ଚେଷ୍ଟା କରନ୍ତୁ।';

  @override
  String get picturesLook => 'ନୂଆ ଫଟୋ ଖୋଜନ୍ତୁ';

  @override
  String get picturesFresh => 'ନୂଆ ଫଟୋ ଆସିଯାଇଛି';

  @override
  String get picturesSame => 'ଆପଣଙ୍କ ପାଖରେ ସବୁଠାରୁ ନୂଆ ଫଟୋ ଅଛି';

  @override
  String get picturesFailed =>
      'ଫଟୋଗୁଡ଼ିକ ଲୋଡ୍ ହେଲା ନାହିଁ। ଆପଣଙ୍କ ଇଣ୍ଟରନେଟ୍ ସଂଯୋଗ ଯାଞ୍ଚ କରନ୍ତୁ।';

  @override
  String get picturesDelete => 'ବଡ଼ ଫଟୋ ଡିଲିଟ୍ କରନ୍ତୁ';

  @override
  String get picturesDeleted => 'ବଡ଼ ଫଟୋ ଡିଲିଟ୍ ହେଲା';

  @override
  String get nutrientsShown => 'ଦେଖାଇବାକୁ ଥିବା ପୋଷକ ତତ୍ତ୍ୱ';

  @override
  String get nutrientsShownNote =>
      'ପ୍ରୋଟିନ୍, କାର୍ବୋହାଇଡ୍ରେଟ୍ ଓ ଫ୍ୟାଟ୍ ସହ। ଏଥିମଧ୍ୟରୁ କେତେକର ତଥ୍ୟ ଅନେକ ଖାଦ୍ୟରେ ନାହିଁ।';

  @override
  String get sugar => 'ଚିନି';

  @override
  String get satFat => 'ସାଚୁରେଟେଡ୍ ଫ୍ୟାଟ୍';

  @override
  String get sodium => 'ସୋଡିୟମ୍';

  @override
  String get filter => 'ଫିଲ୍ଟର';

  @override
  String get filterAll => 'ସବୁ';

  @override
  String get filterEdited => 'ବଦଳାଯାଇଥିବା';

  @override
  String get filterHidden => 'ଲୁଚାଯାଇଥିବା';

  @override
  String filtersOn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countଟି ଫିଲ୍ଟର',
      one: '$countଟି ଫିଲ୍ଟର',
    );
    return '$_temp0';
  }

  @override
  String get filterClear => 'ଫିଲ୍ଟର ହଟାନ୍ତୁ';

  @override
  String filterShow(int count, String shown) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$shownଟି ଖାଦ୍ୟ ଦେଖାନ୍ତୁ',
      one: '$countଟି ଖାଦ୍ୟ ଦେଖାନ୍ତୁ',
      zero: 'କୌଣସି ଖାଦ୍ୟ ନାହିଁ',
    );
    return '$_temp0';
  }

  @override
  String get foodKind => 'ଖାଦ୍ୟର ପ୍ରକାର';

  @override
  String get foodSource => 'ଉତ୍ସ';

  @override
  String get foodOrder => 'ସଜାଇବା କ୍ରମ';

  @override
  String get orderName => 'ନାମ';

  @override
  String get orderKcal => 'ଅଧିକ କ୍ୟାଲୋରୀ ଆଗେ';

  @override
  String get orderProtein => 'ଅଧିକ ପ୍ରୋଟିନ୍ ଆଗେ';

  @override
  String get kindFlatbread => 'ରୁଟି ଓ ଦୋସା';

  @override
  String get kindBread => 'ପାଉଁରୁଟି';

  @override
  String get kindGrain => 'ଭାତ ଓ ଶସ୍ୟ';

  @override
  String get kindCurry => 'ଡାଲି ଓ ତରକାରୀ';

  @override
  String get kindMeat => 'ମାଂସ';

  @override
  String get kindFish => 'ମାଛ';

  @override
  String get kindEgg => 'ଅଣ୍ଡା';

  @override
  String get kindDairy => 'କ୍ଷୀର ଓ ଦହି';

  @override
  String get kindVegetable => 'ପନିପରିବା';

  @override
  String get kindFruit => 'ଫଳ';

  @override
  String get kindNut => 'ବାଦାମ ଓ ମଞ୍ଜି';

  @override
  String get kindSweet => 'ମିଠା';

  @override
  String get kindSnack => 'ସ୍ନାକ୍ସ';

  @override
  String get kindFastFood => 'ଫାଷ୍ଟ ଫୁଡ୍';

  @override
  String get kindHotDrink => 'ଚା ଓ କଫି';

  @override
  String get kindDrink => 'ଥଣ୍ଡା ପାନୀୟ';

  @override
  String get kindFat => 'ତେଲ ଓ ଘିଅ';

  @override
  String get kindOther => 'ଅନ୍ୟ';

  @override
  String get noFoodsHere => 'ଏଠାରେ କିଛି ନାହିଁ';

  @override
  String get noFoodsYours => 'ଆପଣ ନିଜେ ଯୋଗ କରୁଥିବା ଖାଦ୍ୟ ଏଠାରେ ରହେ।';

  @override
  String get noFoodsEdited =>
      'ଯେକୌଣସି ଖାଦ୍ୟର ସଂଖ୍ୟା, ନାମ କିମ୍ବା ଫଟୋ ବଦଳାଇବାକୁ ତାହାକୁ ଖୋଲି “ଖାଦ୍ୟ ବଦଳାନ୍ତୁ” ଉପରେ ଟାପ୍ କରନ୍ତୁ।';

  @override
  String get noFoodsFavourites => 'ଖାଦ୍ୟର ତାରା ଉପରେ ଟାପ୍ କଲେ ତାହା ଏଠାରେ ମିଳିବ।';

  @override
  String get noFoodsHidden =>
      'ଆପଣ ଲୁଚାଉଥିବା ଖାଦ୍ୟ ସବୁ ତାଲିକା ଓ ସର୍ଚ୍ଚରୁ ହଟିଯାଏ, ଓ ଏଠାରେ ରହେ।';

  @override
  String get noFoodsFilter =>
      'କୌଣସି ଖାଦ୍ୟ ମେଳ ଖାଉନାହିଁ। କମ୍ ଫିଲ୍ଟର କିମ୍ବା ଅନ୍ୟ ଶବ୍ଦ ଦେଇ ଦେଖନ୍ତୁ।';

  @override
  String get noData => 'ତଥ୍ୟ ନାହିଁ';

  @override
  String get hideFood => 'ଲୁଚାନ୍ତୁ';

  @override
  String get unhideFood => 'ପୁଣି ଦେଖାନ୍ତୁ';

  @override
  String get foodHidden => 'ଲୁଚାଗଲା। ଡାଏରୀରେ ଲେଖାଯାଇଥିବା ଭୋଜନ ରହିବ।';

  @override
  String get foodShown => 'ଖାଦ୍ୟଟି ପୁଣି ଦେଖାଯିବ';

  @override
  String get addToMeal => 'ଭୋଜନରେ ଯୋଗ କରନ୍ତୁ';

  @override
  String get backToOriginal => 'ମୂଳ ତଥ୍ୟକୁ ଫେରନ୍ତୁ';

  @override
  String get originalBack => 'ମୂଳ ତଥ୍ୟ ଫେରିଆସିଲା';

  @override
  String get similarFood => 'ଏହି ଭଳି ଅନ୍ୟ ଏକ ଖାଦ୍ୟ';

  @override
  String updateOldMeals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countଟି ପୁରୁଣା ଭୋଜନରେ ଅଲଗା ସଂଖ୍ୟା ଅଛି।',
      one: '$countଟି ପୁରୁଣା ଭୋଜନରେ ଅଲଗା ସଂଖ୍ୟା ଅଛି।',
    );
    return '$_temp0';
  }

  @override
  String get updateOldMealsYes => 'ଅପଡେଟ୍ କରନ୍ତୁ';

  @override
  String oldMealsUpdated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countଟି ଭୋଜନ ଅପଡେଟ୍ ହେଲା',
      one: '$countଟି ଭୋଜନ ଅପଡେଟ୍ ହେଲା',
    );
    return '$_temp0';
  }

  @override
  String get picture => 'ଫଟୋ';

  @override
  String get pictureTake => 'ଫଟୋ ନିଅନ୍ତୁ';

  @override
  String get pictureChoose => 'ଆପରୁ ବାଛନ୍ତୁ';

  @override
  String get pictureNone => 'ଫଟୋ ବିନା';

  @override
  String get pictureUsual => 'ଆପର ନିଜ ଫଟୋ';

  @override
  String get pictureYours => 'ଆପଣଙ୍କ ଫଟୋ';

  @override
  String get searchPictures => 'ଫଟୋ ଖୋଜନ୍ତୁ';

  @override
  String get searchPackaged => 'ପ୍ୟାକେଟ୍ ଖାଦ୍ୟ ଅନଲାଇନରେ ଖୋଜନ୍ତୁ';

  @override
  String get searchPackagedNote => 'କେବଳ ଏହି ଶବ୍ଦଟି Open Food Facts ପାଖକୁ ପଠାଏ';

  @override
  String packagedNone(String query) {
    return 'Open Food Facts ରେ “$query” ପାଇଁ ସମ୍ପୂର୍ଣ୍ଣ ତଥ୍ୟ ଥିବା କୌଣସି ପ୍ରଡକ୍ଟ ନାହିଁ।';
  }

  @override
  String get packagedBusy =>
      'Open Food Facts ରେ ଏବେ ଅତ୍ୟଧିକ ସର୍ଚ୍ଚ ହେଉଛି। ଏକ ମିନିଟ୍ ପରେ ପୁଣି ଚେଷ୍ଟା କରନ୍ତୁ।';

  @override
  String get ukBody =>
      'ଅନେକ ଖାଦ୍ୟର ତଥ୍ୟ ବ୍ରିଟେନ ସରକାରଙ୍କ ଦ୍ୱାରା ପ୍ରକାଶିତ McCance and Widdowson’s Composition of Foods ରୁ ଆସିଛି। ଏଥିରେ Open Government Licence v3.0 ଅଧୀନରେ ଲାଇସେନ୍ସ ପ୍ରାପ୍ତ ସରକାରୀ କ୍ଷେତ୍ରର ତଥ୍ୟ ଅଛି। ବ୍ରିଟେନ ଏହି ଆପକୁ ଅନୁମୋଦନ କରେ ନାହିଁ। ଏହାର କାର୍ବୋହାଇଡ୍ରେଟ୍ ହିସାବରେ ଫାଇବର୍ ଧରାଯାଇ ନାହିଁ, USDA ହିସାବରେ ଧରାଯାଇଛି।';

  @override
  String howToDo(String name) {
    return '$name କିପରି କରିବେ';
  }

  @override
  String figureOf(String name, String muscles) {
    return '$nameର ଚିତ୍ର। $muscles।';
  }

  @override
  String get worksMost => 'ସବୁଠାରୁ ଅଧିକ କାମ';

  @override
  String get helps => 'ସାହାଯ୍ୟ';

  @override
  String get youNeed => 'କ’ଣ ଦରକାର';

  @override
  String get gearDumbbell => 'ଡମ୍ବେଲ୍';

  @override
  String get gearBarbell => 'ବାରବେଲ୍';

  @override
  String get gearMachine => 'ମେସିନ୍ କିମ୍ବା କେବୁଲ୍';

  @override
  String get stopFigure => 'ଚିତ୍ରର ଗତି ବନ୍ଦ କରନ୍ତୁ';

  @override
  String get playFigure => 'ଚିତ୍ରର ଗତି ଦେଖାନ୍ତୁ';

  @override
  String get figureStart => 'ଆରମ୍ଭ';

  @override
  String get figureEnd => 'ଶେଷ';

  @override
  String get tipsUnchecked =>
      'ଚିତ୍ର ଓ ପରାମର୍ଶ CaloLens ତିଆରି କରିଛି। ଏପର୍ଯ୍ୟନ୍ତ କୌଣସି ପ୍ରଶିକ୍ଷକ ଏଗୁଡ଼ିକୁ ଯାଞ୍ଚ କରିନାହାନ୍ତି।';

  @override
  String get tipsInEnglish => 'ପରାମର୍ଶ ଏବେ କେବଳ ଇଂରାଜୀ ଓ ହିନ୍ଦୀରେ ଅଛି।';

  @override
  String get logScan => 'ସ୍କାନ୍';

  @override
  String get scanTitle => 'ପ୍ୟାକେଟ୍ ସ୍କାନ୍ କରନ୍ତୁ';

  @override
  String get scanPoint => 'ବାରକୋଡ୍ କିମ୍ବା ପୁଷ୍ଟି ତାଲିକା';

  @override
  String get scanPointTable => 'କ୍ୟାମେରାରେ ପୁଷ୍ଟି ତାଲିକା ଦେଖାନ୍ତୁ';

  @override
  String get scanReading => 'ତାଲିକା ପଢ଼ାଯାଉଛି, ଫୋନ୍ ସ୍ଥିର ରଖନ୍ତୁ';

  @override
  String get scanReadingPhoto => 'ଫଟୋ ପଢ଼ାଯାଉଛି';

  @override
  String get scanReadTable => 'ତା’ ବଦଳରେ ତାଲିକା ପଢ଼ନ୍ତୁ';

  @override
  String get scanNowTable => 'ଏବେ ପୁଷ୍ଟି ତାଲିକା';

  @override
  String get scanNotFound =>
      'Open Food Facts ରେ ଏହି ବାରକୋଡ୍ ଏପର୍ଯ୍ୟନ୍ତ ନାହିଁ। କ୍ୟାମେରାରେ ପୁଷ୍ଟି ତାଲିକା ଦେଖାନ୍ତୁ। ତା’ପରେ ଏହା ଆପଣଙ୍କ ନିଜ ଖାଦ୍ୟ ଭାବେ ରହିବ, ଏବଂ ଆପଣ ଏହାକୁ ପୁଣି ବ୍ୟବହାର କରିପାରିବେ।';

  @override
  String get scanNoValues =>
      'Open Food Facts ରେ ଏହି ପ୍ରଡକ୍ଟ ଅଛି, କିନ୍ତୁ ଏହାର ପୁଷ୍ଟି ସଂଖ୍ୟାଗୁଡ଼ିକ ନାହିଁ କିମ୍ବା ଭୁଲ ଅଛି। କ୍ୟାମେରାରେ ପ୍ୟାକେଟର ପୁଷ୍ଟି ତାଲିକା ଦେଖାନ୍ତୁ।';

  @override
  String get scanTableOffline =>
      'କିମ୍ବା କ୍ୟାମେରାରେ ପୁଷ୍ଟି ତାଲିକା ଦେଖାନ୍ତୁ। ଏହା ଇଣ୍ଟରନେଟ୍ ବିନା ଚାଲେ।';

  @override
  String get scanType => 'ପୁଷ୍ଟି ସଂଖ୍ୟା ଲେଖନ୍ତୁ';

  @override
  String get scanUnclear => 'ତାଲିକା ପଢ଼ିବା କଷ୍ଟକର';

  @override
  String get scanUnclearTip =>
      'ଫୋନ୍ ପାଖରେ ଓ ସିଧା ଧରନ୍ତୁ, ଯେପରି ଆଲୁଅ ଚମକିବ ନାହିଁ।';

  @override
  String scanMissing(String names) {
    return 'ମିଳିଲା ନାହିଁ: $names।';
  }

  @override
  String get scanNoTable => 'ପୁଷ୍ଟି ତାଲିକା ମିଳିଲା ନାହିଁ';

  @override
  String get scanNoTableTip =>
      'ଫଟୋରେ ପୂରା ତାଲିକା ରହିବା ଦରକାର। ଲେଖା ଇଂରାଜୀରେ ଓ ସ୍ପଷ୍ଟ ହୋଇଥିବା ଦରକାର।';

  @override
  String scanReadWith(String provider) {
    return '$provider ଦ୍ୱାରା ପଢ଼ାନ୍ତୁ';
  }

  @override
  String scanAsking(String provider) {
    return '$provider ତାଲିକା ପଢ଼ୁଛି';
  }

  @override
  String get scanTableRead => 'ତାଲିକା ପଢ଼ାଗଲା';

  @override
  String get scanNumber => 'କିମ୍ବା ବାରକୋଡ୍ ଲେଖନ୍ତୁ';

  @override
  String get scanAgain => 'ପୁଣି ସ୍କାନ୍ କରନ୍ତୁ';

  @override
  String get scanTableOpen => 'ସଂଖ୍ୟା ଯାଞ୍ଚ କରିବାକୁ ଟାପ୍ କରନ୍ତୁ।';

  @override
  String get scanPrivacy =>
      'ତାଲିକା ଏହି ଫୋନରେ ହିଁ ପଢ଼ାଯାଏ। କେବଳ ବାରକୋଡ୍ ନମ୍ବର ପଠାଯାଏ, Open Food Facts ପାଖକୁ। ଏହାର ତଥ୍ୟ ସ୍ୱେଚ୍ଛାସେବୀମାନେ ଦିଅନ୍ତି, ତେଣୁ ଲେବଲ୍ ସହ ମିଳାଇ ଦେଖନ୍ତୁ।';

  @override
  String get scanRowNote => 'ପୁଷ୍ଟି ତାଲିକାରୁ ଏହି ଫର୍ମ ପୂରଣ କରେ';

  @override
  String get labelPhoto => 'ପୁଷ୍ଟି ତାଲିକା';

  @override
  String get labelPhotoOpen => 'ପୁଷ୍ଟି ତାଲିକାର ଫଟୋ, ଖୋଲନ୍ତୁ';

  @override
  String get labelCompare => 'ସଂଖ୍ୟାଗୁଡ଼ିକୁ ଫଟୋ ସହ ମିଳାଇ ଦେଖନ୍ତୁ।';

  @override
  String labelDoubts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ଫଟୋ ସହ ମିଳାଇ ଦେଖନ୍ତୁ। $countଟି ସଂଖ୍ୟା ଯାଞ୍ଚ କରିବା ଦରକାର।',
      one: 'ଫଟୋ ସହ ମିଳାଇ ଦେଖନ୍ତୁ। 1ଟି ସଂଖ୍ୟା ଯାଞ୍ଚ କରିବା ଦରକାର।',
    );
    return '$_temp0';
  }

  @override
  String get labelCheck => 'ଯାଞ୍ଚ କରନ୍ତୁ';

  @override
  String get labelNotRead => 'ପଢ଼ିହେଲା ନାହିଁ। ଲେଖନ୍ତୁ।';

  @override
  String get hundredMl => '100 ml';

  @override
  String get frontPhoto => 'ସାମନା ପଟର ଫଟୋ';

  @override
  String get frontNoName =>
      'ନାମ ପଢ଼ିହେଲା ନାହିଁ। କିନ୍ତୁ ଏହି ଫଟୋ ଏବେ ଖାଦ୍ୟର ଫଟୋ ଭାବେ ରହିବ।';

  @override
  String get units => 'ମାପର ଏକକ';

  @override
  String get unitsMetric => 'ମେଟ୍ରିକ୍';

  @override
  String get unitsUs => 'ଆମେରିକୀୟ';

  @override
  String get lockBackup => 'ପାସୱାର୍ଡ ଦେଇ ଲକ୍ କରନ୍ତୁ';

  @override
  String get lockBackupOn => 'ଯାହାଙ୍କୁ ପାସୱାର୍ଡ ଜଣା, କେବଳ ସେ ଫାଇଲ୍ ଖୋଲିପାରିବେ।';

  @override
  String get lockBackupOff => 'ଯାହାଙ୍କ ପାଖରେ ଫାଇଲ୍ ଥିବ, ସେ ଏହାକୁ ପଢ଼ିପାରିବେ।';

  @override
  String get backupPhotos => 'ଭୋଜନର ଫଟୋ ଯୋଡ଼ନ୍ତୁ';

  @override
  String backupPhotosNote(int count, String size) {
    return '$countଟି ଫଟୋ, ପ୍ରାୟ $size';
  }

  @override
  String get backupNoPhotos => 'ଏପର୍ଯ୍ୟନ୍ତ ଭୋଜନର କୌଣସି ଫଟୋ ରଖାଯାଇନାହିଁ';

  @override
  String get backupSaving => 'ସେଭ୍ ହେଉଛି';

  @override
  String backupSavedOpen(String file) {
    return '$file\nଏହାକୁ ସୁରକ୍ଷିତ ସ୍ଥାନରେ ରଖନ୍ତୁ। ଯାହାଙ୍କ ପାଖରେ ଏହା ଥିବ, ସେ ଏହାକୁ ପଢ଼ିପାରିବେ।';
  }

  @override
  String photosRestored(int count) {
    return '$countଟି ଫଟୋ ପୁଣି ନିଜ ଭୋଜନ ପାଖକୁ ଫେରିଆସିଛି।';
  }

  @override
  String get startSkip => 'ଛାଡ଼ନ୍ତୁ';

  @override
  String get startNext => 'ଆଗକୁ';

  @override
  String get startNotNow => 'ଏବେ ନୁହେଁ';

  @override
  String get startLater => 'ପରେ';

  @override
  String startPageOf(int n, int all) {
    return '$allଟି ମଧ୍ୟରୁ ପୃଷ୍ଠା $n';
  }

  @override
  String get startSkipped =>
      'ଆପଣଙ୍କ ଉତ୍ତରଗୁଡ଼ିକ ରଖାଯାଇଛି। ସେଟିଂସ୍‌ରୁ ଯେକୌଣସି ସମୟରେ ଆଗକୁ ବଢ଼ିପାରିବେ।';

  @override
  String get typeNumber => 'ଲେଖିବାକୁ ଟାପ୍ କରନ୍ତୁ';

  @override
  String get startHello => 'ନମସ୍କାର।';

  @override
  String get startHelloNote =>
      'ଆମେ ତିନୋଟି ବିନ୍ଦୁ ଏବଂ ଆମର କିଛି ପ୍ରଶ୍ନ ଅଛି। ପ୍ରତ୍ୟେକ ଉତ୍ତର ପରେ ବଦଳାଯାଇପାରିବ।';

  @override
  String get startHaveBackup => 'ମୋ ପାଖରେ ବ୍ୟାକଅପ୍ ଅଛି';

  @override
  String get startPlate => 'ଆପଣଙ୍କ ଥାଳିରେ କ’ଣ ଅଛି?';

  @override
  String get startPlateNote =>
      'କିଛି ଖାଦ୍ୟ ଉପରେ ଟାପ୍ କରନ୍ତୁ। ଚା’ ମଧ୍ୟ ଗଣାଯାଏ। କ୍ଷମା କରିବେ।';

  @override
  String startPlateAdd(String food, String kcal) {
    return 'ଥାଳିରେ ରଖନ୍ତୁ: $food, $kcal kcal';
  }

  @override
  String get startPlateOff => 'ଶେଷଟି କାଢ଼ି ଦିଅନ୍ତୁ';

  @override
  String get startAte => 'ମୁଁ ପ୍ରକୃତରେ ଏହା ଖାଇଛି';

  @override
  String get startPlaying => 'କେବଳ ଖେଳୁଥିଲି';

  @override
  String get startAteSaved => 'ଏହା ଆପଣଙ୍କ ଡାଏରୀରେ ଅଛି।';

  @override
  String get startKitchen => 'କେଉଁ ରୋଷେଇରେ ଘରର ସ୍ୱାଦ ମିଳେ?';

  @override
  String get startKitchenNote =>
      'ଏହା ଆପଣଙ୍କ ଖାଦ୍ୟ ଚିହ୍ନିବାରେ ସାହାଯ୍ୟ କରେ। ଅନ୍ୟ ଖାଦ୍ୟ ବି ନିଶ୍ଚିନ୍ତରେ ଖାଆନ୍ତୁ।';

  @override
  String get startBothKitchens => 'ଦୁଇଟିଯାକ';

  @override
  String get startAge => 'ଆପଣଙ୍କ ବୟସ କେତେ?';

  @override
  String get startAgeNote => 'କେକ୍‌ଟି କେବଳ ସାଜସଜ୍ଜା ପାଇଁ।';

  @override
  String get startYoung =>
      'କ୍ୟାଲୋରୀ ହିସାବ କେବଳ ବୟସ୍କଙ୍କ ପାଇଁ, ତେଣୁ ସେହି ପ୍ରଶ୍ନଗୁଡ଼ିକ ଆମେ ଛାଡ଼ି ଦେଉଛୁ। ବାକି ସବୁ ଆପଣଙ୍କ ପାଇଁ ମଧ୍ୟ।';

  @override
  String get startHeight => 'ଆପଣଙ୍କ ଉଚ୍ଚତା କେତେ?';

  @override
  String get startHeightNote => 'ପ୍ରତି ମୁହୂର୍ତ୍ତରେ ଆହୁରି ଡେଙ୍ଗା।';

  @override
  String get startWeight => 'ଆପଣଙ୍କ ଓଜନ କେତେ?';

  @override
  String get startWeightNote => 'ଆରମ୍ଭ ପାଇଁ ଗୋଟିଏ ସଂଖ୍ୟା, ସେତିକି।';

  @override
  String get startFat => 'ଆଉ ଶରୀରର ଫ୍ୟାଟ୍?';

  @override
  String get startFatNote =>
      'ଆନୁମାନିକ ସଂଖ୍ୟା ଯଥେଷ୍ଟ। କେତେ ପ୍ରୋଟିନ୍ ଦରକାର, ତାହା ଜାଣିବାରେ ଏହା ସାହାଯ୍ୟ କରେ।';

  @override
  String get startFatEstimate => 'ଅନୁମାନ କରି ଦିଅନ୍ତୁ';

  @override
  String get startFatChoose => 'ବାଛନ୍ତୁ ବା ମାପନ୍ତୁ';

  @override
  String get startMove => 'ଆପଣ କେତେ ଚଳପ୍ରଚଳ କରନ୍ତି?';

  @override
  String get startTraining => 'ଆପଣ ୱେଟ୍ ଟ୍ରେନିଂ କରନ୍ତି କି?';

  @override
  String get startTrainingNote =>
      'ବଜାର ବ୍ୟାଗ୍ ଉଠାଇବା ଏଥିରେ ଗଣାଯାଏ ନାହିଁ। ଏପର୍ଯ୍ୟନ୍ତ।';

  @override
  String startTrainingDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'ସପ୍ତାହକୁ $days ଦିନ',
      zero: 'ଏବେ କରୁନାହିଁ',
    );
    return '$_temp0';
  }

  @override
  String get startPlan => 'ୱର୍କଆଉଟ୍ ପ୍ଲାନ୍ ଦରକାର କି?';

  @override
  String get startPlanNote => 'କେଉଁ ଦିନ କ’ଣ କରିବେ, ଏହା କହିଦିଏ।';

  @override
  String get startPlanFits => 'ଆପଣଙ୍କ ଦିନ ସହ ମେଳ ଖାଏ';

  @override
  String get startPlanTake => 'ଏହି ପ୍ଲାନ୍ ଅନୁସରଣ କରନ୍ତୁ';

  @override
  String get startNoPlan => 'ପ୍ଲାନ୍ ଦରକାର ନାହିଁ';

  @override
  String get startAim => 'ଆପଣ କ’ଣ ଚାହାଁନ୍ତି?';

  @override
  String get startOwnNumber => 'ମୋର ନିଜର ସଂଖ୍ୟା ଅଛି';

  @override
  String get startCalculate => 'ମୋ ପାଇଁ ହିସାବ କରନ୍ତୁ';

  @override
  String get startOwnNote =>
      'ସାଧାରଣ ଦିନରେ ଆପଣ ଯେତେ କ୍ୟାଲୋରୀ ଖାଇବାକୁ ଚାହାଁନ୍ତି।';

  @override
  String get startGoal => 'ଗୋଟିଏ ସଂଖ୍ୟାରେ ଆପଣଙ୍କ ଦିନ';

  @override
  String get startApp => 'ନିଜ ପସନ୍ଦରେ ସଜାନ୍ତୁ';

  @override
  String get startAppNote => 'ତିନୋଟି ସ୍ୱିଚ୍, ପ୍ରତି ବିନ୍ଦୁ ପାଇଁ ଗୋଟିଏ।';

  @override
  String get startLock => 'ବ୍ୟାକଅପ୍ ଫାଇଲ୍ ଲକ୍ କରନ୍ତୁ';

  @override
  String get startAi => 'କୁହନ୍ତୁ ବା ଫଟୋ ନିଅନ୍ତୁ';

  @override
  String get startAiNote =>
      'ଗୋଟିଏ ବାକ୍ୟ ବା ଫଟୋରୁ ଖାଦ୍ୟ ଲେଖା ହୋଇଯାଏ। ଏଥିପାଇଁ ଏକ AI ସେବାର API କୀ ଦରକାର। ଆପଣ ଯାହା ପଠାନ୍ତି, ସେହି ସେବାକୁ କେବଳ ସେତିକି ମିଳେ।';

  @override
  String get startAiConnect => 'ସଂଯୋଗ କରନ୍ତୁ';

  @override
  String startAiConnected(String name) {
    return '$name ସଂଯୁକ୍ତ ହୋଇଛି।';
  }

  @override
  String get startReady => 'ସବୁ ପ୍ରସ୍ତୁତ।';

  @override
  String get startReadyNote =>
      'ବିନ୍ଦୁମାନେ ଏବେ ଟିକେ ଶୋଇବେ। ଆପଣ ଆରମ୍ଭ କରିପାରିବେ।';

  @override
  String get startNoGoal =>
      'ଏପର୍ଯ୍ୟନ୍ତ କୌଣସି ଲକ୍ଷ୍ୟ ନାହିଁ। ଏହା ସେଟିଂସ୍‌ରେ ମିଳିବ।';

  @override
  String get startAgain => 'ଆରମ୍ଭ ଅଂଶ ପୁଣି ଦେଖନ୍ତୁ';

  @override
  String get startAgainNote =>
      'ଆପଣଙ୍କ ଉତ୍ତରଗୁଡ଼ିକ ଭରା ଥିବ ଏବଂ ଡାଏରୀର ଖାଦ୍ୟ ସେମିତି ରହିବ।';

  @override
  String get logHoldTip =>
      'ଟିପ୍: ଶୀଘ୍ର ବାଛିବାକୁ “ଲେଖନ୍ତୁ”କୁ ଦବାଇ ରଖି ଆଙ୍ଗୁଠି ଉପରକୁ ନିଅନ୍ତୁ।';

  @override
  String get notifications => 'ନୋଟିଫିକେସନ୍';

  @override
  String get notificationsOff => 'ସବୁ ବନ୍ଦ';

  @override
  String get notificationsNote => 'ଭୋଜନ, ୱାର୍କଆଉଟ୍, ଓଜନ ଓ ବ୍ୟାକଅପ୍';

  @override
  String get notificationsIntro =>
      'ରିମାଇଣ୍ଡର୍ ଏହି ଫୋନରେ ହିଁ ତିଆରି ହୁଏ। ଆପଣ କ’ଣ ଖାଇଲେ ବା ଆପଣଙ୍କ ଓଜନ କେତେ, ତାହା ସେଥିରେ କେବେ ବି ଦେଖାଯାଏ ନାହିଁ।';

  @override
  String get remindMeals => 'ଏପର୍ଯ୍ୟନ୍ତ ଲେଖାଯାଇନଥିବା ଭୋଜନ';

  @override
  String get remindMealsNote => 'କେବଳ ଭୋଜନଟି ଏପର୍ଯ୍ୟନ୍ତ ଖାଲି ଥିଲେ';

  @override
  String remindAt(String time) {
    return '$time ରେ';
  }

  @override
  String remindUsual(String time) {
    return '$time ରେ, ଆପଣଙ୍କ ସବୁଦିନର ସମୟ ପରେ';
  }

  @override
  String get remindNever => 'ଆପଣ ଏହି ଭୋଜନ ଲେଖନ୍ତି ନାହିଁ';

  @override
  String get remindFollow => 'ମୋ ସବୁଦିନର ସମୟ ଅନୁସାରେ ରଖନ୍ତୁ';

  @override
  String get remindWorkout => 'ୱାର୍କଆଉଟ୍ ଦିନ';

  @override
  String get remindWorkoutNote => 'ଆପଣଙ୍କ ପ୍ଲାନର ଦିନଗୁଡ଼ିକରେ';

  @override
  String get remindNoPlan => 'ଆପଣ ଏକ ପ୍ଲାନ୍ ଅନୁସରଣ କଲେ ଆରମ୍ଭ ହେବ';

  @override
  String get remindRest => 'ବିରତି ଶେଷ ହେଲେ';

  @override
  String get remindRestNote => 'ଦୁଇ ସେଟ୍ ମଝିରେ ସଙ୍କେତ, ସ୍କ୍ରିନ୍ ବନ୍ଦ ଥିଲେ ମଧ୍ୟ';

  @override
  String get remindRestOpen =>
      'କେବଳ ଆପ୍ ଖୋଲା ଥିବା ବେଳେ। ସ୍କ୍ରିନ୍ ବନ୍ଦ ଥିଲେ ମଧ୍ୟ ସଙ୍କେତ ପାଇବାକୁ, ଫୋନରେ ଠିକ୍ ସମୟରେ ସଙ୍କେତ ଦେବାର ଅନୁମତି ଦରକାର।';

  @override
  String get remindAllow => 'ଅନୁମତି ଦିଅନ୍ତୁ';

  @override
  String get remindWeight => 'ସପ୍ତାହକୁ ଥରେ ଓଜନ';

  @override
  String get remindWeightNote => 'କେବଳ 7 ଦିନ ଧରି ଓଜନ ମପାଯାଇନଥିଲେ';

  @override
  String get remindCheckIn => 'ପ୍ରତି ଦୁଇ ସପ୍ତାହରେ ଅଗ୍ରଗତି ଯାଞ୍ଚ';

  @override
  String get remindCheckInNote => 'କେବଳ ଯଥେଷ୍ଟ ଭୋଜନ ଓ ଓଜନ ଲେଖାଯାଇଥିଲେ';

  @override
  String get remindBackup => 'ମାସକୁ ଥରେ ବ୍ୟାକଅପ୍';

  @override
  String get remindBackupNote => 'କେବଳ ଗତ ବ୍ୟାକଅପ୍ ପରେ ନୂଆ ଭୋଜନ ଥିଲେ';

  @override
  String get remindBlocked =>
      'ଆପଣଙ୍କ ଫୋନ୍ CaloLens ର ନୋଟିଫିକେସନ୍ ଦେଖାଉନାହିଁ। ଫୋନର ସେଟିଂସରେ ଏଥିପାଇଁ ଅନୁମତି ଦିଅନ୍ତୁ।';

  @override
  String get remindTest => 'ଟେଷ୍ଟ ପଠାନ୍ତୁ';

  @override
  String get remindTestTitle => 'ଏହା ଏକ ଟେଷ୍ଟ';

  @override
  String get remindTestBody => 'ଆପଣଙ୍କ ରିମାଇଣ୍ଡର୍ ଏହିପରି ଦେଖାଯିବ।';

  @override
  String get remindMissing => 'ରିମାଇଣ୍ଡର୍ ଆସିଲା ନାହିଁ?';

  @override
  String get remindMissingBody =>
      'କିଛି ଫୋନ୍ ବ୍ୟାଟେରୀ ବଞ୍ଚାଇବାକୁ ରିମାଇଣ୍ଡର୍ ଅଟକାଇ ରଖେ। ଫୋନ୍ ସେଟିଂସ୍ ଖୋଲନ୍ତୁ, CaloLens ବାଛନ୍ତୁ ଓ ଏହାକୁ ନିଜେ ଆରମ୍ଭ ହେବା ଏବଂ ବ୍ୟାଟେରୀ ସୀମା ବିନା ଚାଲିବା ପାଇଁ ଅନୁମତି ଦିଅନ୍ତୁ। ରିମାଇଣ୍ଡର୍ ଏକ ଘଣ୍ଟା ପର୍ଯ୍ୟନ୍ତ ଡେରିରେ ମଧ୍ୟ ଆସିପାରେ।';

  @override
  String get noticeMealBody => 'ଆପଣ କ’ଣ ଖାଇଲେ? କୁହନ୍ତୁ, କିମ୍ବା ଏକ ଫଟୋ ନିଅନ୍ତୁ।';

  @override
  String get noticeWorkout => 'ଆଜି ୱାର୍କଆଉଟ୍ ଦିନ';

  @override
  String noticeWorkoutBody(String name) {
    return 'ଏହା ପରେ: $name';
  }

  @override
  String get noticeRest => 'ବିରତି ଶେଷ ହେଲା';

  @override
  String get noticeRestBody => 'ପରବର୍ତ୍ତୀ ସେଟର ସମୟ ହେଲା';

  @override
  String get noticeWeight => 'ଓଜନ ମାପିବାର ସମୟ ହେଲା';

  @override
  String get noticeWeightBody =>
      'ସପ୍ତାହକୁ ଥରେ ଯଥେଷ୍ଟ। ଓଜନ କେଉଁ ଆଡ଼କୁ ଯାଉଛି, ତାହା ହିଁ ବଡ଼ କଥା।';

  @override
  String get noticeCheckIn => 'ଦୁଇ ସପ୍ତାହ ପୂରଣ ହେଲା';

  @override
  String get noticeCheckInBody => 'ଆପଣଙ୍କ ଲକ୍ଷ୍ୟ କେମିତି ଚାଲିଛି ଦେଖନ୍ତୁ।';

  @override
  String get noticeBackup => 'ବ୍ୟାକଅପ୍ ସେଭ୍ କରନ୍ତୁ';

  @override
  String get noticeBackupBody => 'ଆପଣଙ୍କ ଡାଏରୀ କେବଳ ଏହି ଫୋନରେ ଅଛି।';

  @override
  String get startRemind => 'ମୋତେ ଭୋଜନ ଲେଖିବାକୁ ମନେ ପକାଇ ଦିଅନ୍ତୁ';

  @override
  String restLeft(String time) {
    return 'ବିରତି: $time';
  }

  @override
  String restOver(String time) {
    return 'ବିରତି ଶେଷ ହେବା ପରେ $time';
  }

  @override
  String restLength(String time) {
    return '$time ର ବିରତି। ବଦଳାଇବାକୁ ଟାପ୍ କରନ୍ତୁ।';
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
  String get startNew => 'କ୍ୟାଲୋରୀ ହିସାବ ଆପଣଙ୍କ ପାଇଁ ନୂଆ କି?';

  @override
  String get startNewYes => 'ହଁ, ମୋତେ ବୁଝାନ୍ତୁ';

  @override
  String get startNewYesNote => '5ଟି ଛୋଟ ପୃଷ୍ଠା';

  @override
  String get startNewNo => 'ମୁଁ ଆଗରୁ ହିସାବ କରିଛି';

  @override
  String get startNewNoNote => 'କେବଳ ଭୋଜନ କିପରି ଲେଖିବେ';

  @override
  String get startEnergy => 'କ୍ୟାଲୋରୀ କ’ଣ?';

  @override
  String get startEnergyNote =>
      'ଅଳ୍ପ ଶକ୍ତି। ଏହା ଖାଦ୍ୟରୁ ମିଳେ, ଆଉ ଶରୀର ଏହାକୁ ଖର୍ଚ୍ଚ କରେ, ଶୋଇଥିବା ବେଳେ ବି। ଆପ୍‌ରେ ଏହାକୁ kcal ଲେଖାଯାଏ।';

  @override
  String get startEnergySame =>
      'ଏକ ଚାମଚ ତେଲରେ ଯେତିକି ଶକ୍ତି, ଏଥିରୁ ଯେକୌଣସି ଗୋଟିକରେ ବି ପ୍ରାୟ ସେତିକି:';

  @override
  String get startBalance => 'କମ୍, ସମାନ ନା ଅଧିକ ଖାଇବେ?';

  @override
  String get startBalanceNote => 'ଆପଣଙ୍କ ଶରୀର ଯେତିକି ଖର୍ଚ୍ଚ କରେ, ତା’ ତୁଳନାରେ।';

  @override
  String get startLess => 'କମ୍';

  @override
  String get startSame => 'ସମାନ';

  @override
  String get startMore => 'ଅଧିକ';

  @override
  String get startLessNote => 'କିଛି ସପ୍ତାହ ଧରି ଆପଣଙ୍କ ଓଜନ ଧୀରେ ଧୀରେ କମେ।';

  @override
  String get startSameNote => 'ଆପଣଙ୍କ ଓଜନ ପ୍ରାୟ ସମାନ ରହେ।';

  @override
  String get startMoreNote => 'କିଛି ସପ୍ତାହ ଧରି ଆପଣଙ୍କ ଓଜନ ଧୀରେ ଧୀରେ ବଢ଼େ।';

  @override
  String get startOneDay =>
      'ଗୋଟିଏ ଦିନରେ ବହୁତ କମ୍ ବଦଳେ। ଲୁଣ ଓ ପାଣି ଯୋଗୁଁ ବି ଓଜନ କମ୍ ବା ଅଧିକ ହୁଏ।';

  @override
  String get startThree => 'ଆମେ ପ୍ରୋଟିନ୍, କାର୍ବୋହାଇଡ୍ରେଟ୍ ଓ ଫ୍ୟାଟ୍।';

  @override
  String get startThreeNote =>
      'ଖାଦ୍ୟରେ ଆମେ ମିଶି ରହୁ। ଆପ୍‌ରେ ସବୁଠି ଆମ ରଙ୍ଗ ଦେଖିବେ।';

  @override
  String get startProtein =>
      'ଶରୀର ଗଢ଼େ ଓ ମରାମତି କରେ। ଡାଲି, ଦହି, ଅଣ୍ଡା, ପନିର, ମାଛ।';

  @override
  String get startCarbs => 'ଶୀଘ୍ର ଶକ୍ତି ଦିଏ। ଭାତ, ରୁଟି, ଫଳ, ଚିନି।';

  @override
  String get startFatIs => 'ଅଳ୍ପ ଜାଗାରେ ବହୁତ ଶକ୍ତି। ତେଲ, ଘିଅ, ବାଦାମ।';

  @override
  String get startDay => 'ଦିନକୁ ଗୋଟିଏ ସଂଖ୍ୟା';

  @override
  String get startDayNote =>
      'ଦିନକୁ ମୋଟାମୋଟି କେତେ ଖାଇବେ, ତାହା ହିଁ ଆପଣଙ୍କ ଲକ୍ଷ୍ୟ। ଏହି ସଂଖ୍ୟା କେବଳ ଏକ ଉଦାହରଣ।';

  @override
  String startDayOf(Object kcal) {
    return '$kcal ମଧ୍ୟରୁ';
  }

  @override
  String get startDayWeek =>
      'ଟିକେ କମ୍ ବା ଅଧିକ ହେଲେ ଚଳିବ। ଗୋଟିଏ ଦିନ ନୁହେଁ, ପୂରା ସପ୍ତାହ ହିଁ ଆସଲ କଥା।';

  @override
  String startLog(Object log) {
    return 'ଖାଇବା ପରେ “$log” ଉପରେ ଟାପ୍ କରନ୍ତୁ';
  }

  @override
  String get startLogNote =>
      'ଏହା ଆପ୍ ତଳେ ଥିବା ସବୁଜ ବଟନ୍। ଏଠାରେ ଚେଷ୍ଟା କରି ଦେଖନ୍ତୁ। କିଛି ସେଭ୍ ହେବ ନାହିଁ।';

  @override
  String get startLogEmpty => 'ଏପର୍ଯ୍ୟନ୍ତ କିଛି ନାହିଁ';

  @override
  String get startWay => 'ଗୋଟିଏ ଉପାୟ ବାଛନ୍ତୁ';

  @override
  String get startWayNote =>
      'ସ୍ୱର ଓ ଫଟୋ ପାଇଁ ଏକ AI ସେବାର API କୀ ଦରକାର। ସେ କଥା ପରେ କହିବୁ।';

  @override
  String get startCheck => 'ମିଳାଇ ଦେଖନ୍ତୁ';

  @override
  String get startCheckSaid => 'ଆପଣ କହିଲେ: “ଡାଲି ଆଉ ଦୁଇଟି ରୁଟି।”';

  @override
  String get startCheckPhoto => 'ଆପଣ ନିଜ ଥାଳିର ଫଟୋ ନେଲେ।';

  @override
  String get startCheckSearch => 'ଆପଣ “ଡାଲି” ଲେଖିଲେ।';

  @override
  String get startCheckScan => 'ଆପଣ କ୍ୟାମେରାରେ ଗୋଟିଏ ପ୍ୟାକେଟ୍ ଦେଖାଇଲେ।';

  @override
  String get startCheckNote =>
      'କ୍ୟାଲୋରୀ ଖାଦ୍ୟ ତାଲିକାରୁ ଆସେ। ଆପ୍‌ରେ କୌଣସି ଖାଦ୍ୟ ବା ତା’ର ପରିମାଣ ବଦଳାଇବାକୁ ତା’ ଉପରେ ଟାପ୍ କରନ୍ତୁ।';

  @override
  String get startLogged => 'ବାସ୍, ଏତିକି।';

  @override
  String get startLoggedNote =>
      'ପ୍ରତ୍ୟେକ ଭୋଜନ, ସ୍ନାକ୍ସ ଓ ପାନୀୟ ପରେ ଏମିତି ହିଁ କରନ୍ତୁ। କିଛି ନ ଲେଖିବା ଅପେକ୍ଷା ଅନୁମାନ କରି ଲେଖିବା ଭଲ।';

  @override
  String get startOtherWay => 'ଅନ୍ୟ ଉପାୟ ଦେଖନ୍ତୁ';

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
