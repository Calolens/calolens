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
  String get logBarcode => 'ବାରକୋଡ୍';

  @override
  String added(String food) {
    return '$food ଯୋଗ ହେଲା';
  }

  @override
  String get amount => 'ପରିମାଣ';

  @override
  String get amountInvalid => '1 g ରୁ 2 kg ମଧ୍ୟରେ ଏକ ପରିମାଣ ଲେଖନ୍ତୁ।';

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
  String get listening => 'ଶୁଣୁଛି। ବନ୍ଦ କରିବାକୁ ଟାପ୍ କରନ୍ତୁ।';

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
  String get barcodeTitle => 'ବାରକୋଡ୍ ସ୍କାନ୍ କରନ୍ତୁ';

  @override
  String get barcodeNumber => 'କିମ୍ବା ଏଠାରେ ଲେଖନ୍ତୁ';

  @override
  String get lookUp => 'ଖୋଜନ୍ତୁ';

  @override
  String get barcodeInvalid => 'ଖାଦ୍ୟର ବାରକୋଡରେ 8 ରୁ 14ଟି ଅଙ୍କ ଥାଏ।';

  @override
  String get barcodeNotFound =>
      'Open Food Facts ରେ ଏହା ଏପର୍ଯ୍ୟନ୍ତ ନାହିଁ। ଲେବଲରୁ ସଂଖ୍ୟାଗୁଡ଼ିକ ଦେଖି ଲେଖନ୍ତୁ, ତା’ପରେ ଆପଣ ଏହାକୁ ପୁଣି ବ୍ୟବହାର କରିପାରିବେ।';

  @override
  String get barcodeIncomplete =>
      'Open Food Facts ରେ ଏହି ପ୍ରଡକ୍ଟ ଅଛି, କିନ୍ତୁ ଏହାର ପୁଷ୍ଟି ସଂଖ୍ୟାଗୁଡ଼ିକ ନାହିଁ କିମ୍ବା ଭୁଲ ଅଛି।';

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
  String get barcodePrivacy =>
      'କେବଳ ବାରକୋଡ୍ ନମ୍ବର ପଠାଯାଏ, Open Food Facts ପାଖକୁ। ଏହାର ତଥ୍ୟ ସ୍ୱେଚ୍ଛାସେବୀମାନେ ଦିଅନ୍ତି, ତେଣୁ ଲେବଲ୍ ସହ ମିଳାଇ ଦେଖନ୍ତୁ।';

  @override
  String get addFromLabel => 'ଲେବଲରୁ ଯୋଗ କରନ୍ତୁ';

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
    return '$least ରୁ $most kg ମଧ୍ୟରେ ଏକ ଓଜନ ଲେଖନ୍ତୁ।';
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
      'ଆପଣଙ୍କ ଉଚ୍ଚତା ତୁଳନାରେ ଆପଣଙ୍କ ଓଜନ ପୂର୍ବରୁ କମ୍ ଅଛି। ଆହୁରି ଓଜନ କମାଇବା ପୂର୍ବରୁ ଦୟାକରି ଡାକ୍ତରଙ୍କ ସହ କଥା ହୁଅନ୍ତୁ।';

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
      'ସୁରକ୍ଷିତ ରଖିବା କିମ୍ବା ନୂଆ ଫୋନକୁ ନେବା ପାଇଁ ଲକ୍ ହୋଇଥିବା ଗୋଟିଏ ଫାଇଲ୍।';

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
  String get barcodeLookup => 'ବାରକୋଡ୍ ଅନଲାଇନରେ ଖୋଜନ୍ତୁ';

  @override
  String get barcodeLookupNote => 'ବାରକୋଡ୍ ନମ୍ବର Open Food Facts ପାଖକୁ ପଠାଏ';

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
      'ମୌଳିକ ଖାଦ୍ୟଗୁଡ଼ିକର ତଥ୍ୟ ଆମେରିକାର କୃଷି ବିଭାଗ (USDA) ରୁ ଆସିଛି। ଏହି ତଥ୍ୟ ପବ୍ଲିକ୍ ଡୋମେନରେ ଅଛି (CC0)। USDA ଏହି ଆପକୁ ଅନୁମୋଦନ କରେ ନାହିଁ।';

  @override
  String get recipesTitle => 'CaloLens ରେସିପି';

  @override
  String get recipesBody =>
      'ଭାରତୀୟ ବ୍ୟଞ୍ଜନଗୁଡ଼ିକର ହିସାବ ଆମ ନିଜ ରେସିପି ଓ USDA ର ସାମଗ୍ରୀ ତଥ୍ୟରୁ ହୋଇଛି। ଏଗୁଡ଼ିକ ପ୍ରାଥମିକ ଡ୍ରାଫ୍ଟ, ଯାହାକୁ ଏପର୍ଯ୍ୟନ୍ତ କେହି ଓଜନ କରି ଯାଞ୍ଚ କରିନାହାନ୍ତି। ଆପଣଙ୍କ ରନ୍ଧା ବହୁତ ଅଲଗା ହୋଇପାରେ, ବିଶେଷକରି ତେଲରେ।';

  @override
  String get offBody =>
      'ସ୍କାନ୍ ହୋଇଥିବା ପ୍ରଡକ୍ଟର ତଥ୍ୟ Open Food Facts ଓ ଏହାର ସ୍ୱେଚ୍ଛାସେବୀମାନଙ୍କଠାରୁ ଆସେ, Open Database License (ODbL) ଅଧୀନରେ। ଏଗୁଡ଼ିକୁ ଅନ୍ୟ ଖାଦ୍ୟଠାରୁ ଅଲଗା ରଖାଯାଏ।';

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
  String get welcomeTitle => 'କୁହନ୍ତୁ।\nଫଟୋ ନିଅନ୍ତୁ।';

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
  String get connectSarvam => 'ଫଟୋ ଓ କଥା ପାଇଁ AI';

  @override
  String get connectSarvamNote => 'ଇଚ୍ଛାଧୀନ, Sarvam AI ର API କୀ ସହ';

  @override
  String get previewLabel =>
      'ଡାଏରୀର ଏକ ନମୁନା: ଆଜି 615 kcal ଖିଆଯାଇଛି, ଜଳଖିଆ ଓ ମଧ୍ୟାହ୍ନ ଭୋଜନ ସହ। ଚାରିପାଖର ଷ୍ଟିକରରେ ଲେଖା ଅଛି 2ଟି ଇଡଲି, ଡାଲି ଓ ଭାତ, ଏବଂ ପ୍ଲସ୍ 118 kcal।';

  @override
  String get previewBreakfast => 'ଇଡଲି, ସମ୍ବର';

  @override
  String get previewLunch => 'ଡାଲି ତଡ଼କା, ଭାତ';

  @override
  String get previewSay => '2ଟି ଇଡଲି';

  @override
  String get previewSnap => 'ଡାଲି ଓ ଭାତ';

  @override
  String get previewAdd => '+118 kcal';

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
  String get pointAtBarcode => 'କ୍ୟାମେରାରେ ବାରକୋଡ୍ ଦେଖାନ୍ତୁ';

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
  String get barcodeNotFoundTitle => 'ମିଳିଲା ନାହିଁ';

  @override
  String get barcodeNoValues => 'ପୁଷ୍ଟି ସଂଖ୍ୟା ନାହିଁ';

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
      'ବ୍ୟଞ୍ଜନଗୁଡ଼ିକ ଆମ ନିଜ ରେସିପିରୁ ଆସେ, ଯାହା ଏବେ ବି ଡ୍ରାଫ୍ଟ। ମୌଳିକ ଖାଦ୍ୟଗୁଡ଼ିକ USDA ରୁ ଆସେ।';

  @override
  String get tagYours => 'ଆପଣଙ୍କ';

  @override
  String get tagScanned => 'ସ୍କାନ୍ ହୋଇଛି';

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
  String kg(String value) {
    return '$value kg';
  }

  @override
  String get weightFailed => 'ଆପଣଙ୍କ ଓଜନ ଲୋଡ୍ ହେଲା ନାହିଁ।';

  @override
  String get weightFirst => 'ଆପଣଙ୍କ ଓଜନ ଯୋଗ କରନ୍ତୁ';

  @override
  String get weightFirstNote => 'ସମୟ ସହ ଏହା କିପରି ବଦଳୁଛି ଦେଖନ୍ତୁ';

  @override
  String weightLess(String kg, String day) {
    return '$day ତୁଳନାରେ $kg kg କମ୍';
  }

  @override
  String weightMore(String kg, String day) {
    return '$day ତୁଳନାରେ $kg kg ଅଧିକ';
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
    return 'ଆପଣଙ୍କ ଓଜନର ଲାଇନ୍ ଚାର୍ଟ। $low ରୁ $high kg ମଧ୍ୟରେ $countଟି ଓଜନ ଲେଖାଯାଇଛି।';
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
  String get unitKg => 'kg';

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
  String get backupLeavesOutList => 'ଫଟୋ\nAPI କୀ\nAI ଇତିହାସ';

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
  String get unitCm => 'cm';

  @override
  String get goalNotSaved => 'ଲକ୍ଷ୍ୟ ସେଭ୍ ହୋଇନାହିଁ';

  @override
  String goalSavedWeight(String kcal, String kg) {
    return 'ଆପଣଙ୍କ ଲକ୍ଷ୍ୟ ଦିନକୁ $kcal kcal। ଓଜନ ସେଭ୍ ହେଲା: $kg kg।';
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
  String get barcodeStays => 'ଏହି ଫୋନରେ ହିଁ ଖୋଜାଯାଏ। କିଛି ପଠାଯାଏ ନାହିଁ।';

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
      'ଆପଣଙ୍କ ଫଟୋ କେବଳ ଏହି ଫୋନରେ ଅଛି। ବ୍ୟାକଅପ୍ ଫାଇଲରେ ଏଗୁଡ଼ିକ ନାହିଁ।';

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
      'କୌଣସି ଆକାଉଣ୍ଟ ନାହିଁ ଓ ଅନ୍ୟ କେଉଁଠି କୌଣସି କପି ନାହିଁ। ବ୍ୟାକଅପ୍ ହେଉଛି ଆପଣ ନିଜେ ତିଆରି କରୁଥିବା ଏକ ଫାଇଲ୍, ଯାହାର ପାସୱାର୍ଡ କେବଳ ଆପଣ ଜାଣନ୍ତି।';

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
