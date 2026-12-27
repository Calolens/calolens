// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Tamil (`ta`).
class AppLocalizationsTa extends AppLocalizations {
  AppLocalizationsTa([String locale = 'ta']) : super(locale);

  @override
  String get today => 'இன்று';

  @override
  String get yesterday => 'நேற்று';

  @override
  String get diary => 'டைரி';

  @override
  String get trends => 'நிலவரம்';

  @override
  String get settings => 'அமைப்புகள்';

  @override
  String get slotBreakfast => 'காலை உணவு';

  @override
  String get slotLunch => 'மதிய உணவு';

  @override
  String get slotSnack => 'ஸ்நாக்ஸ்';

  @override
  String get slotDinner => 'இரவு உணவு';

  @override
  String kcal(String value) {
    return '$value kcal';
  }

  @override
  String get protein => 'புரதம்';

  @override
  String get carbs => 'மாவுச்சத்து';

  @override
  String get fatName => 'கொழுப்பு';

  @override
  String get fiber => 'நார்ச்சத்து';

  @override
  String get energy => 'ஆற்றல்';

  @override
  String unitPiece(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'பீஸ்',
      one: 'பீஸ்',
    );
    return '$_temp0';
  }

  @override
  String unitKatori(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'சிறு கிண்ணம்',
      one: 'சிறு கிண்ணம்',
    );
    return '$_temp0';
  }

  @override
  String unitBowl(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'கிண்ணம்',
      one: 'கிண்ணம்',
    );
    return '$_temp0';
  }

  @override
  String unitCup(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'கப்',
      one: 'கப்',
    );
    return '$_temp0';
  }

  @override
  String unitGlass(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'கிளாஸ்',
      one: 'கிளாஸ்',
    );
    return '$_temp0';
  }

  @override
  String unitPlate(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'பிளேட்',
      one: 'பிளேட்',
    );
    return '$_temp0';
  }

  @override
  String unitLadle(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'கரண்டி',
      one: 'கரண்டி',
    );
    return '$_temp0';
  }

  @override
  String get unitTablespoon => 'டேபிள்ஸ்பூன்';

  @override
  String get unitTeaspoon => 'டீஸ்பூன்';

  @override
  String unitSlice(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'துண்டு',
      one: 'துண்டு',
    );
    return '$_temp0';
  }

  @override
  String unitServing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'சர்விங்',
      one: 'சர்விங்',
    );
    return '$_temp0';
  }

  @override
  String get fatNone => 'இல்லை';

  @override
  String get fatLittle => 'கொஞ்சம்';

  @override
  String get fatNormal => 'வழக்கம்போல்';

  @override
  String get fatLots => 'அதிகம்';

  @override
  String get fatQuestion => 'எண்ணெய், நெய் அல்லது வெண்ணெய் எவ்வளவு?';

  @override
  String get sourceUsda => 'USDA';

  @override
  String get sourceRecipe => 'எங்கள் செய்முறை, தோராய மதிப்பு';

  @override
  String get sourceOff => 'Open Food Facts';

  @override
  String get sourceUser => 'உங்கள் உணவு';

  @override
  String get sourceAi => 'AI தோராய மதிப்பு';

  @override
  String get cancel => 'ரத்து செய்';

  @override
  String get save => 'சேமி';

  @override
  String get done => 'முடிந்தது';

  @override
  String get undo => 'செயல்தவிர்';

  @override
  String get delete => 'நீக்கு';

  @override
  String get remove => 'அகற்று';

  @override
  String get add => 'சேர்';

  @override
  String get search => 'தேடு';

  @override
  String get clear => 'அழி';

  @override
  String get tryAgain => 'மீண்டும் முயற்சி செய்';

  @override
  String mealsLogged(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'வேளை சாப்பாடு பதிவானது',
      one: 'வேளை சாப்பாடு பதிவானது',
    );
    return '$_temp0';
  }

  @override
  String get setGoal => 'தினசரி இலக்கை அமை';

  @override
  String copyPreviousDay(int count, String day) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$day சாப்பிட்ட $count வேளை சாப்பாட்டை நகலெடு',
      one: '$day சாப்பிட்ட $count வேளை சாப்பாட்டை நகலெடு',
    );
    return '$_temp0';
  }

  @override
  String copied(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count வேளை சாப்பாடு நகலெடுக்கப்பட்டது',
      one: '$count வேளை சாப்பாடு நகலெடுக்கப்பட்டது',
    );
    return '$_temp0';
  }

  @override
  String get logSpeak => 'பேச அல்லது டைப் செய்ய';

  @override
  String get logPhoto => 'போட்டோ';

  @override
  String get logSearch => 'தேடு';

  @override
  String get logBarcode => 'பார்கோடு';

  @override
  String added(String food) {
    return '$food சேர்க்கப்பட்டது';
  }

  @override
  String get amount => 'அளவு';

  @override
  String get amountInvalid => '1 g முதல் 2 kg வரை உள்ள ஒரு அளவை உள்ளிடுங்கள்.';

  @override
  String get addFavourite => 'பிடித்தவையில் சேர்';

  @override
  String get removeFavourite => 'பிடித்தவையிலிருந்து அகற்று';

  @override
  String get searchHint => 'உணவுகளைத் தேடுங்கள்';

  @override
  String get favourites => 'பிடித்தவை';

  @override
  String get recent => 'சமீபத்தியவை';

  @override
  String get searchFailed => 'தேடல் வேலை செய்யவில்லை.';

  @override
  String noResults(String query) {
    return '“$query” என்பதற்குப் பொருத்தம் எதுவும் இல்லை';
  }

  @override
  String get addOwnFood => 'உங்கள் சொந்த உணவைச் சேர்';

  @override
  String get editFood => 'உணவைத் திருத்து';

  @override
  String get notANumber => 'ஒரு எண்ணை உள்ளிடுங்கள்.';

  @override
  String get valuesImplausible =>
      'இவற்றின் மொத்த எடை உணவின் எடையைவிட அதிகமாக உள்ளது. எண்களைச் சரிபாருங்கள்.';

  @override
  String get aiEstimateNote =>
      'இந்த எண்கள் AI தந்த தோராய மதிப்புகள், உணவுத் தரவுத்தளத்திலிருந்து வந்தவை அல்ல. சேமிக்கும் முன் அவற்றைச் சரிபாருங்கள்.';

  @override
  String get foodName => 'உணவின் பெயர்';

  @override
  String get usualMeasure => 'வழக்கமாக அளக்கும் முறை';

  @override
  String get speakTitle => 'பேச அல்லது டைப் செய்ய';

  @override
  String get speakHint => '2 இட்லி, சாம்பார், சர்க்கரை போட்ட ஃபில்டர் காபி';

  @override
  String get listening => 'கேட்டுக்கொண்டிருக்கிறது. நிறுத்தத் தட்டுங்கள்.';

  @override
  String transcribing(String provider) {
    return '$provider உங்கள் பேச்சை எழுத்தாக மாற்றுகிறது';
  }

  @override
  String analysing(String provider) {
    return '$provider உணவுகளைக் கண்டறிகிறது';
  }

  @override
  String get matching => 'உணவுகளைக் கண்டறிகிறது';

  @override
  String get speakNeedsProvider =>
      'ஒரு AI சேவை தேவை. தேர்ந்தெடுக்கத் தட்டுங்கள்.';

  @override
  String get micDenied =>
      'மைக்கைப் பயன்படுத்த CaloLens ஆப்புக்கு அனுமதி இல்லை. உங்கள் போனின் அமைப்புகளில் அனுமதி கொடுங்கள், அல்லது சாப்பிட்டதை டைப் செய்யுங்கள்.';

  @override
  String get micFailed =>
      'மீண்டும் முயலுங்கள், அல்லது சாப்பிட்டதை டைப் செய்யுங்கள்.';

  @override
  String get noFoodInText =>
      'அதில் உணவு எதுவும் கிடைக்கவில்லை. உணவு வகைகளின் பெயரைச் சொல்லிப் பாருங்கள், உதாரணமாக “2 இட்லி, சாம்பார்”.';

  @override
  String get workOffline => 'இந்தப் போனிலேயே கண்டறி';

  @override
  String get findFoods => 'உணவுகளைக் கண்டறி';

  @override
  String get staysOnPhone =>
      'இந்தப் போனிலேயே கண்டறியப்படும். எதுவும் அனுப்பப்படாது.';

  @override
  String textGoesTo(String provider) {
    return 'உங்கள் வார்த்தைகள் உங்கள் விசையுடன் $provider சேவைக்குப் போகும்.';
  }

  @override
  String get openAiSettings => 'AI அமைப்புகளைத் திற';

  @override
  String get photoTitle => 'சாப்பாட்டுப் போட்டோ';

  @override
  String get photoTips => 'சற்று மேலிருந்து, நல்ல வெளிச்சத்தில்.';

  @override
  String get camera => 'கேமரா';

  @override
  String get gallery => 'கேலரி';

  @override
  String get noteOptional => 'குறிப்பு (விரும்பினால்)';

  @override
  String get noteHint => 'நெய்யில் செய்தது, பாதிதான் சாப்பிட்டேன்';

  @override
  String get cameraFailed =>
      'மீண்டும் முயலுங்கள், அல்லது கேலரியிலிருந்து ஒரு போட்டோவைத் தேர்ந்தெடுங்கள்.';

  @override
  String get photoUnreadable => 'இந்த ஃபைல், ஆப் படிக்கக்கூடிய போட்டோ அல்ல.';

  @override
  String get noFoodInPhoto =>
      'வேறு போட்டோவை முயலுங்கள், அல்லது உணவைத் தேடுங்கள்.';

  @override
  String photoGoesTo(String provider) {
    return 'போட்டோ, எடுத்த இடத்தின் தகவல் இல்லாமல், உங்கள் விசையுடன் $provider சேவைக்குப் போகும்.';
  }

  @override
  String get mealPhoto => 'உங்கள் சாப்பாட்டுப் போட்டோ';

  @override
  String get reviewTitle => 'சாப்பாட்டைச் சரிபாருங்கள்';

  @override
  String get editMeal => 'சாப்பாட்டைத் திருத்து';

  @override
  String pleaseCheck(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count சரிபார்க்க வேண்டும்',
      one: 'சரிபாருங்கள்',
    );
    return '$_temp0';
  }

  @override
  String get decisionsFailed =>
      'AI பாதியிலேயே நின்றுவிட்டது, அதனால் ஒவ்வொரு உணவையும் சரிபாருங்கள்.';

  @override
  String youSaid(String text) {
    return '“$text”';
  }

  @override
  String get workedOutHere => 'இந்தப் போனிலேயே கணக்கிடப்பட்டது';

  @override
  String sentTo(String provider) {
    return 'உங்கள் விசையுடன் $provider சேவைக்கு அனுப்பப்பட்டது';
  }

  @override
  String get addFood => 'உணவைச் சேர்';

  @override
  String get photoLimits =>
      'மறைந்திருக்கும் எண்ணெயையோ அடியில் உள்ள உணவையோ போட்டோ காட்டாது, அதனால் அளவுகள் தோராயமானவை.';

  @override
  String removed(String food) {
    return '$food அகற்றப்பட்டது';
  }

  @override
  String get mealDeleted => 'சாப்பாடு நீக்கப்பட்டது';

  @override
  String get mealNotDeleted => 'சாப்பாடு நீக்கப்படவில்லை. மீண்டும் முயலுங்கள்.';

  @override
  String get changeFood => 'உணவை மாற்று';

  @override
  String heardAs(String name) {
    return '“$name” என்பதிலிருந்து';
  }

  @override
  String askFood(String name) {
    return '“$name” என்பது இவற்றில் எது?';
  }

  @override
  String get somethingElse => 'வேறு ஏதோ';

  @override
  String get askAmount => 'எவ்வளவு இருந்தது?';

  @override
  String get askHidden => 'கொஞ்சம் மறைந்திருக்கலாம். எவ்வளவு இருந்தது?';

  @override
  String noMatch(String name) {
    return '“$name” என்பதற்குப் பொருத்தம் எதுவும் இல்லை';
  }

  @override
  String chooseFirst(String name) {
    return '“$name” என்பதற்கு ஒரு உணவைத் தேர்ந்தெடுங்கள் அல்லது அதை அகற்றுங்கள்.';
  }

  @override
  String askForEstimate(String provider) {
    return '$provider சேவையிடம் தோராய மதிப்பைக் கேள்';
  }

  @override
  String rangeAndMacros(String low, String high, String protein) {
    return 'அநேகமாக $low முதல் $high வரை, $protein g புரதத்துடன்';
  }

  @override
  String get saveMeal => 'சாப்பாட்டைச் சேமி';

  @override
  String get mealMissing => 'இந்தச் சாப்பாடு இப்போது உங்கள் டைரியில் இல்லை.';

  @override
  String get savedTitle => 'சாப்பாடு சேமிக்கப்பட்டது';

  @override
  String get writingSummary => 'சுருக்கம் எழுதப்படுகிறது';

  @override
  String writtenBy(String provider) {
    return 'நீங்கள் உறுதிசெய்த எண்களிலிருந்து $provider எழுதியது';
  }

  @override
  String get readAloud => 'வாசித்துக் காட்டு';

  @override
  String get preparingVoice => 'ஆடியோ தயாராகிறது';

  @override
  String summaryPlain(String foods) {
    return '$foods பதிவு செய்தீர்கள்.';
  }

  @override
  String summaryTemplate(
    String foods,
    String kcal,
    String protein,
    String carbs,
    String fat,
  ) {
    return '$foods: $kcal kcal, இதில் $protein g புரதம், $carbs g மாவுச்சத்து, $fat g கொழுப்பு உள்ளன.';
  }

  @override
  String get barcodeTitle => 'பார்கோடை ஸ்கேன் செய்யுங்கள்';

  @override
  String get barcodeNumber => 'அல்லது டைப் செய்யுங்கள்';

  @override
  String get lookUp => 'தேடிப் பார்';

  @override
  String get barcodeInvalid =>
      'உணவு பார்கோடில் 8 முதல் 14 இலக்கங்கள் இருக்கும்.';

  @override
  String get barcodeNotFound =>
      'இது இன்னும் Open Food Facts தளத்தில் இல்லை. லேபிளில் உள்ள மதிப்புகளைப் பார்த்து உள்ளிடுங்கள், பிறகு அதை நீங்கள் மீண்டும் பயன்படுத்தலாம்.';

  @override
  String get barcodeIncomplete =>
      'இந்தப் பொருள் Open Food Facts தளத்தில் உள்ளது, ஆனால் அதன் ஊட்டச்சத்து மதிப்புகள் இல்லை அல்லது தவறாக உள்ளன.';

  @override
  String get barcodeOffline =>
      'உங்கள் இணைய இணைப்பைச் சரிபாருங்கள். நீங்கள் முன்பு ஸ்கேன் செய்த பொருட்கள் இணையம் இல்லாமலும் வேலை செய்யும்.';

  @override
  String get barcodeUnavailable =>
      'Open Food Facts பதிலளிக்கவில்லை. பிறகு மீண்டும் முயலுங்கள்.';

  @override
  String get barcodeOff =>
      'இந்தப் பொருள் உங்கள் போனில் சேமிக்கப்படவில்லை. இதைத் தேடும்போது பார்கோடு எண் மட்டுமே Open Food Facts தளத்துக்கு அனுப்பப்படும்.';

  @override
  String get barcodePrivacy =>
      'பார்கோடு எண் மட்டுமே Open Food Facts தளத்துக்கு அனுப்பப்படும். அதன் தரவு தன்னார்வலர்களிடமிருந்து வருகிறது, அதனால் லேபிளுடன் ஒப்பிட்டுச் சரிபாருங்கள்.';

  @override
  String get addFromLabel => 'லேபிளைப் பார்த்துச் சேர்';

  @override
  String lastDays(int count) {
    return '$count நாட்கள்';
  }

  @override
  String get trendsEmpty =>
      'இந்தப் பக்கத்தை நிரப்ப, சில வேளை சாப்பாட்டைப் பதிவு செய்யுங்கள்.';

  @override
  String get weight => 'எடை';

  @override
  String weightInvalid(String least, String most) {
    return '$least முதல் $most kg வரை உள்ள ஒரு எடையை உள்ளிடுங்கள்.';
  }

  @override
  String get goalTitle => 'தினசரி இலக்கு';

  @override
  String get goalCalculate => 'கணக்கிடு';

  @override
  String get goalOwn => 'என் எண்';

  @override
  String get dailyEnergy => 'என் இலக்கு';

  @override
  String get age => 'வயது';

  @override
  String get height => 'உயரம்';

  @override
  String get sex => 'பாலினம்';

  @override
  String get sexHelp =>
      'கணக்கிடும் சூத்திரத்துக்கு மட்டுமே. பதில் சொல்லாவிட்டால் நடு மதிப்பு பயன்படுத்தப்படும்.';

  @override
  String get female => 'பெண்';

  @override
  String get male => 'ஆண்';

  @override
  String get preferNotToSay => 'பதில் இல்லை';

  @override
  String get activity => 'என் உடல் உழைப்பு';

  @override
  String get activitySedentary => 'பெரும்பாலும் உட்கார்ந்திருப்பேன்';

  @override
  String get pace => 'எனக்கு வேண்டியது';

  @override
  String get goalAdultsOnly =>
      'இந்தக் கணிப்பான் பெரியவர்களுக்காக உருவாக்கப்பட்டது. நீங்கள் 18 வயதுக்குக் குறைவானவர் என்றால், தயவுசெய்து மருத்துவரிடம் அல்லது உணவியல் நிபுணரிடம் கேளுங்கள்.';

  @override
  String perDay(String kcal) {
    return 'ஒரு நாளுக்கு $kcal kcal';
  }

  @override
  String maintenance(String kcal) {
    return 'நீங்கள் ஒரு நாளுக்கு அநேகமாகச் சுமார் $kcal kcal செலவிடுகிறீர்கள்.';
  }

  @override
  String warnFloor(String kcal) {
    return '$kcal kcal அளவுக்குக் கீழே இந்த ஆப் இலக்கு அமைப்பதில்லை. இதைவிடக் குறைவாகச் சாப்பிடுவது மருத்துவருடன் சேர்ந்து திட்டமிட வேண்டிய ஒன்று.';
  }

  @override
  String get warnDeficit =>
      'இது நீங்கள் அநேகமாகச் செலவிடும் அளவைவிட மிகவும் குறைவு. மெதுவான வேகத்தைத் தொடர்ந்து கடைப்பிடிப்பது இன்னும் எளிது.';

  @override
  String get warnUnderweight =>
      'உங்கள் உயரத்துக்கு உங்கள் எடை ஏற்கனவே குறைவாக உள்ளது. மேலும் எடையைக் குறைக்கும் முன் மருத்துவரிடம் பேசுங்கள்.';

  @override
  String get notMedical =>
      'CaloLens தருவது தோராய மதிப்புகள், மருத்துவ ஆலோசனை அல்ல. நீங்கள் கர்ப்பமாக இருந்தால், உடல்நலம் சரியில்லாமல் இருந்தால் அல்லது உண்ணுதல் சார்ந்த கோளாறு இருந்திருந்தால், முதலில் ஒரு நிபுணரிடம் கேளுங்கள்.';

  @override
  String get saveGoal => 'இலக்கைச் சேமி';

  @override
  String get inUse => 'பயன்பாட்டில்';

  @override
  String get offlineNow => 'இந்தப் போன் மட்டும்';

  @override
  String agreeAgain(String provider) {
    return 'நீங்கள் மீண்டும் ஒருமுறை சம்மதிக்கும் வரை $provider காத்திருக்கும்';
  }

  @override
  String get customServer => 'உங்கள் சொந்த சர்வர்';

  @override
  String get sarvamNote => 'எல்லாம் உண்டு, இந்திய மொழிகளுக்காக உருவானது';

  @override
  String get openaiNote =>
      'போட்டோவும் பேச்சும் உண்டு, வாசித்துக் காட்டுதல் இல்லை';

  @override
  String get anthropicNote => 'போட்டோவும் எழுத்தும் உண்டு, பேச்சு இல்லை';

  @override
  String get customNote => 'OpenAI முறையில் இயங்கும் எந்த முகவரியும்';

  @override
  String get sarvamData =>
      'போட்டோக்களுக்கு Sarvam நடத்தும் திறந்த மாடல்கள் பயன்படுத்தப்படுகின்றன. AI பயிற்சி பற்றி Sarvam ஆவணங்கள் ஒன்றுக்கொன்று முரண்படுகின்றன. நீங்கள் வேண்டாம் என்று தேர்வு செய்யாவிட்டால் உள்ளடக்கம் பயன்படுத்தப்படும் என்று அதன் தனியுரிமைக் கொள்கை சொல்கிறது. நீங்கள் சம்மதம் என்று தேர்வு செய்யாவிட்டால் அது பயன்படுத்தப்படாது என்று அதன் உரிமம் சொல்கிறது. உங்கள் Sarvam கணக்கில் இந்த அமைப்பைச் சரிபாருங்கள்.';

  @override
  String get openaiData =>
      'உங்கள் தரவு எவ்வளவு காலம் வைக்கப்படும், எப்படிப் பயன்படுத்தப்படும் என்பதை OpenAI நிறுவனத்தின் சொந்த விதிகள் முடிவு செய்கின்றன. சம்மதிக்கும் முன் அதன் தனியுரிமைக் கொள்கையைப் படியுங்கள்.';

  @override
  String get anthropicData =>
      'உங்கள் தரவு எவ்வளவு காலம் வைக்கப்படும், எப்படிப் பயன்படுத்தப்படும் என்பதை Anthropic நிறுவனத்தின் சொந்த விதிகள் முடிவு செய்கின்றன. இயல்பாக அமைந்துள்ள மாடலுக்கு, தரவு 30 நாட்கள் வைக்கப்பட வேண்டும். சம்மதிக்கும் முன் அதன் தனியுரிமைக் கொள்கையைப் படியுங்கள்.';

  @override
  String get customData =>
      'இந்தச் சர்வரை நடத்துபவரால் நீங்கள் அனுப்புவதைப் படிக்க முடியும். நீங்கள் நம்பும் சர்வரை மட்டுமே பயன்படுத்துங்கள்.';

  @override
  String get sendsPhoto =>
      'ஆராய நீங்கள் தேர்ந்தெடுக்கும் சாப்பாட்டுப் போட்டோக்கள், சிறிதாக்கப்பட்டு, எடுத்த இடத்தின் தகவல் இல்லாமல்';

  @override
  String get sendsVoice =>
      'குரல் பதிவுகள். அனுப்பியவுடனே இந்தப் போன் அவற்றை நீக்கிவிடும்';

  @override
  String get sendsNumbers =>
      'நீங்கள் டைப் செய்வதும், நீங்கள் அதிகம் சாப்பிடும் உணவும். சுருக்கத்துக்கு: சேமித்த சாப்பாடு, அன்றைய மொத்தம், உங்கள் இலக்கு';

  @override
  String get neverSends =>
      'உங்கள் எடையோ மற்ற நாட்களின் சாப்பாடோ ஒருபோதும் அனுப்பப்படாது';

  @override
  String get getKey => 'விசையைப் பெறு';

  @override
  String get readPrivacyPolicy => 'தனியுரிமைக் கொள்கை';

  @override
  String get serverAddress => 'சர்வர் முகவரி';

  @override
  String get apiKey => 'API விசை';

  @override
  String get apiKeyOptional => 'API விசை, இருந்தால்';

  @override
  String get keySaved =>
      'ஒரு விசை சேமிக்கப்பட்டுள்ளது. அதையே வைத்திருக்க, காலியாக விடுங்கள்.';

  @override
  String get keyStored =>
      'இந்தப் போனின் பாதுகாப்பான சேமிப்பகத்தில் மட்டுமே வைக்கப்படும். பயன்பாட்டுக்கு உங்கள் AI சேவை உங்களிடம் கட்டணம் வசூலிக்கும்.';

  @override
  String get jobPhoto => 'போட்டோக்கள்';

  @override
  String get jobText => 'வார்த்தைகள்';

  @override
  String get jobPhotoDecision => 'போட்டோவிலிருந்து தேர்வு';

  @override
  String get jobTextDecision => 'வார்த்தைகளிலிருந்து தேர்வு';

  @override
  String get jobSummary => 'சுருக்கங்கள்';

  @override
  String get jobSpeech => 'பேச்சை எழுத்தாக்குதல்';

  @override
  String get jobVoice => 'வாசித்துக் காட்டுதல்';

  @override
  String get adultConfirm => 'எனக்கு 18 வயது அல்லது அதற்கு மேல்';

  @override
  String consent(String provider) {
    return 'இந்தத் தரவை $provider சேவைக்கு அனுப்ப நான் சம்மதிக்கிறேன்';
  }

  @override
  String get httpsNeeded => 'https:// என்று தொடங்கும் முகவரியை உள்ளிடுங்கள்';

  @override
  String get modelNeeded =>
      'இந்தச் சர்வர் பட்டியல் எதுவும் தரவில்லை. ஒரு மாடல் பெயரை உள்ளிடுங்கள்.';

  @override
  String get keyNeeded => 'உங்கள் API விசையை உள்ளிடுங்கள்.';

  @override
  String get checkingKey => 'விசை சரிபார்க்கப்படுகிறது';

  @override
  String get checkAndUse => 'விசையைச் சரிபார்த்துப் பயன்படுத்து';

  @override
  String providerReady(String provider) {
    return '$provider தயார்';
  }

  @override
  String get keyRemoved => 'இந்தப் போனிலிருந்து விசை அகற்றப்பட்டது';

  @override
  String get removeKey => 'விசையையும் சம்மதத்தையும் அகற்று';

  @override
  String errorAuth(String provider) {
    return '$provider இந்த விசையை ஏற்கவில்லை. அது முழுமையாக உள்ளதா, இன்னும் செயலில் உள்ளதா என்று சரிபாருங்கள்.';
  }

  @override
  String errorPayment(String provider) {
    return 'உங்கள் $provider கணக்கில் பணம் தீர்ந்துவிட்டது.';
  }

  @override
  String errorRateLimited(String provider) {
    return 'உங்கள் கணக்கிலிருந்து $provider சேவைக்கு மிக அதிகமான கோரிக்கைகள் வருகின்றன. ஒரு நிமிடம் காத்திருந்து மீண்டும் முயலுங்கள்.';
  }

  @override
  String errorModel(String provider) {
    return 'ஆப்பில் அமைத்துள்ள மாடல் $provider சேவைக்குத் தெரியவில்லை. வேறு ஒன்றைத் தேர்ந்தெடுங்கள்.';
  }

  @override
  String errorRefused(String provider) {
    return '$provider பதிலளிக்க மறுத்துவிட்டது. வேறு விதமாக முயலுங்கள்.';
  }

  @override
  String get errorTooLarge =>
      'இது அனுப்ப முடியாத அளவுக்குப் பெரியதாக உள்ளது. சிறிய போட்டோவை முயலுங்கள்.';

  @override
  String errorNetwork(String provider) {
    return '$provider சேவையுடன் இணைய முடியவில்லை. உங்கள் இணைய இணைப்பைச் சரிபாருங்கள்.';
  }

  @override
  String errorTimeout(String provider) {
    return '$provider பதிலளிக்க அதிக நேரம் எடுத்துக்கொண்டது. மீண்டும் முயலுங்கள்.';
  }

  @override
  String get errorNoSpeech =>
      'போனை இன்னும் அருகில் வைத்து மீண்டும் முயலுங்கள், அல்லது சாப்பிட்டதை டைப் செய்யுங்கள்.';

  @override
  String errorBadResponse(String provider) {
    return '$provider தந்த பதிலை ஆப்பால் பயன்படுத்த முடியவில்லை. மீண்டும் முயலுங்கள்.';
  }

  @override
  String errorServer(String provider) {
    return '$provider சேவையில் இப்போது ஒரு சிக்கல் உள்ளது. பிறகு மீண்டும் முயலுங்கள்.';
  }

  @override
  String get errorNotFood =>
      'இந்த உணவு AI-க்குத் தெரியவில்லை. நீங்களே சேர்த்துக்கொள்ளுங்கள்.';

  @override
  String get errorCancelled => 'நிறுத்தப்பட்டது.';

  @override
  String get backupTitle => 'பேக்கப்';

  @override
  String get backupIntro =>
      'பத்திரமாக வைக்க அல்லது புதிய போனுக்குக் கொண்டுபோக, பூட்டப்பட்ட ஒரே ஃபைல்.';

  @override
  String get passphrase => 'கடவுச்சொற்றொடர்';

  @override
  String get passphraseAgain => 'மீண்டும் அதையே';

  @override
  String passphraseShort(int count) {
    return 'குறைந்தது $count எழுத்துகளைப் பயன்படுத்துங்கள்.';
  }

  @override
  String get passphraseMismatch =>
      'இரண்டு கடவுச்சொற்றொடர்களும் வேறு வேறாக உள்ளன.';

  @override
  String get passphraseNeeded => 'பேக்கப்பின் கடவுச்சொற்றொடரை உள்ளிடுங்கள்.';

  @override
  String get passphraseWarning =>
      'தொலைந்த கடவுச்சொற்றொடரை யாராலும் மீட்க முடியாது. அதைப் பாதுகாப்பான இடத்தில் எழுதி வையுங்கள்.';

  @override
  String get showPassphrase => 'கடவுச்சொற்றொடரைக் காட்டு';

  @override
  String get hidePassphrase => 'கடவுச்சொற்றொடரை மறை';

  @override
  String get createBackup => 'ஃபைலைச் சேமி';

  @override
  String get restoreBackup => 'மீட்டெடு';

  @override
  String get backupNotABackup =>
      'இது CaloLens பேக்கப் அல்ல. வேறு ஃபைலைத் தேர்ந்தெடுங்கள்.';

  @override
  String get backupTooNew =>
      'இந்தப் பேக்கப் புதிய பதிப்பில் உருவானது. முதலில் CaloLens ஆப்பை அப்டேட் செய்யுங்கள்.';

  @override
  String get backupWrongPassphrase =>
      'கடவுச்சொற்றொடர் தவறு, அல்லது ஃபைல் மாற்றப்பட்டுள்ளது.';

  @override
  String get backupDamaged =>
      'பேக்கப் சேதமடைந்துள்ளது. எதுவும் மாற்றப்படவில்லை.';

  @override
  String get summaries => 'சுருக்கங்கள்';

  @override
  String get aiSummaries => 'AI சுருக்கங்கள்';

  @override
  String get aiSummariesNote =>
      'நீங்கள் உறுதிசெய்த எண்களிலிருந்து உங்கள் AI சேவை எழுதுவது';

  @override
  String get summaryLanguage => 'சுருக்கத்தின் மொழி';

  @override
  String get foodISeeMost => 'நான் அதிகம் சாப்பிடும் உணவு';

  @override
  String get southIndian => 'தென்னிந்திய உணவு';

  @override
  String get northIndian => 'வட இந்திய உணவு';

  @override
  String get privacyAndNumbers => 'தனியுரிமையும் எண்களும்';

  @override
  String get hideNumbers => 'எண்களை மறை';

  @override
  String get hideNumbersNote =>
      'கலோரிகளைப் பார்க்காமலேயே சாப்பிட்டதைப் பதிவு செய்யுங்கள்';

  @override
  String get keepPhotos => 'சாப்பாட்டுப் போட்டோக்களை வைத்திரு';

  @override
  String get keepPhotosNote =>
      'இந்தப் போனில் மட்டுமே. ஒவ்வொன்றையும் நீங்கள் நீக்கலாம்.';

  @override
  String get barcodeLookup => 'பார்கோடுகளை ஆன்லைனில் தேடு';

  @override
  String get barcodeLookupNote =>
      'பார்கோடு எண்ணை Open Food Facts தளத்துக்கு அனுப்பும்';

  @override
  String get dataTitle => 'தரவு';

  @override
  String get aiActivity => 'AI-க்கு அனுப்பப்பட்டவை';

  @override
  String get privacyIntro =>
      'இந்தப் பட்டியல் உங்கள் போனிலேயே இருக்கும். போட்டோக்களும் குரல் பதிவுகளும் இதில் வைக்கப்படுவதில்லை.';

  @override
  String get nothingSent => 'பட்டியல் காலியாக உள்ளது.';

  @override
  String requests(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count கோரிக்கைகள்',
      one: '$count கோரிக்கை',
    );
    return '$_temp0';
  }

  @override
  String get latestRequests => 'சமீபத்திய கோரிக்கைகள்';

  @override
  String get failed => 'தோல்வி';

  @override
  String get kindPhoto => 'சாப்பாட்டின் போட்டோ';

  @override
  String get kindText => 'டைப் செய்த அல்லது பேசிய வார்த்தைகள்';

  @override
  String get kindDecide => 'ஒரு சாப்பாடு பற்றிய கேள்விகள்';

  @override
  String get kindSummary => 'சுருக்கத்துக்கான சாப்பாட்டு எண்கள்';

  @override
  String get kindSpeech => 'குரல் பதிவு';

  @override
  String get kindVoice => 'வாசித்துக் காட்ட வேண்டிய சுருக்கம்';

  @override
  String get kindEstimate => 'ஒரு உணவின் பெயர்';

  @override
  String get deleteHistory => 'இந்த வரலாற்றை நீக்கு';

  @override
  String get deleteHistoryBody =>
      'இதை நீக்கினாலும், ஒரு AI சேவை வைத்திருக்கக்கூடியவை நீக்கப்படாது.';

  @override
  String get sourcesTitle => 'தரவும் உரிமங்களும்';

  @override
  String get usdaBody =>
      'அடிப்படை உணவுகளின் தரவு அமெரிக்க வேளாண்மைத் துறையிடமிருந்து (USDA) வருகிறது. இந்தத் தரவு பொது உரிமையில் உள்ளது (CC0). USDA இந்த ஆப்பைப் பரிந்துரைப்பதில்லை.';

  @override
  String get recipesTitle => 'CaloLens செய்முறைகள்';

  @override
  String get recipesBody =>
      'இந்திய உணவு வகைகள் எங்கள் சொந்தச் செய்முறைகளையும் USDA மூலப்பொருட்களையும் வைத்துக் கணக்கிடப்படுகின்றன. இவை முதல் வரைவுகள், இன்னும் யாரும் எடைபோட்டுச் சரிபார்க்கவில்லை. உங்கள் சமையல் பெரிதும் மாறுபடலாம், குறிப்பாக எண்ணெயில்.';

  @override
  String get offBody =>
      'ஸ்கேன் செய்த பொருட்களின் தரவு Open Food Facts மற்றும் அதன் தன்னார்வலர்களிடமிருந்து, Open Database License (ODbL) உரிமத்தின் கீழ் வருகிறது. இவை மற்ற உணவுகளிலிருந்து தனியாகச் சேமிக்கப்படுகின்றன.';

  @override
  String get rangesTitle => 'கலோரி வரம்புகள் பற்றி';

  @override
  String get rangesBody =>
      'சாப்பாட்டைச் சரிபார்க்கும்போது தெரியும் வரம்பு (இவ்வளவு முதல் இவ்வளவு வரை) ஒரு அனுமானம்தான், அளந்து கண்டறிந்த பிழை அல்ல: எடைபோட்ட உணவுக்குச் சுமார் 10%, வீட்டு அளவுகளுக்கு 20%, டைப் செய்த அல்லது பேசிய அளவுகளுக்கு 25%, போட்டோக்களுக்கு 35%.';

  @override
  String databaseVersion(String version) {
    return 'உணவுத் தரவுத்தளம் $version';
  }

  @override
  String get softwareLicences => 'மென்பொருள் உரிமங்கள்';

  @override
  String get legalese => 'AGPL-3.0 உரிமத்தின் கீழ் வரும் கட்டற்ற மென்பொருள்.';

  @override
  String get welcomeTitle => 'சொல்லுங்கள்.\nபடமெடுங்கள்.';

  @override
  String get welcomeBody =>
      'இந்திய உணவுகள் மற்றும் பிற உணவுகளின் கலோரிகள், இந்தப் போனில் என்க்ரிப்ட் செய்யப்பட்டு இருக்கும். கணக்கு தேவையில்லை, CaloLens சர்வர் எதுவும் இல்லை.';

  @override
  String get quickMatch => 'விரைவுக் கண்டறிதல்';

  @override
  String get quickMatchBody =>
      'AI சேவையும் இணையமும் இல்லாமல், இந்தப் போனிலேயே போட்டோவைப் பார்த்து உணவு வகைகளைப் பரிந்துரைக்கும். சரியானதையும் அளவையும் நீங்கள் தேர்ந்தெடுப்பீர்கள்.';

  @override
  String get quickMatchAskBody =>
      'இந்த ஃபைல் Hugging Face தளத்திலிருந்து வருகிறது, உங்கள் போனிலும் அதே அளவு இடத்தை எடுத்துக்கொள்ளும். உங்கள் மொபைல் டேட்டா குறைவாக இருந்தால் Wi-⁠Fi பயன்படுத்துங்கள்.';

  @override
  String get quickMatchFailed =>
      'டவுன்லோடு நின்றுவிட்டது. உங்கள் இணைய இணைப்பைச் சரிபார்த்து, விட்ட இடத்திலிருந்து தொடருங்கள்.';

  @override
  String quickMatchRemove(int mb) {
    return 'அகற்று ($mb MB)';
  }

  @override
  String get quickMatchUse => 'இந்தப் போனிலேயே பரிந்துரை செய்';

  @override
  String get quickMatchPick => 'இவற்றில் எது?';

  @override
  String get quickMatchBroken =>
      'விரைவுக் கண்டறிதல் இந்தப் போனில் வேலை செய்யவில்லை. அதற்குப் பதிலாக உணவைத் தேடுங்கள்.';

  @override
  String get quickMatchSource =>
      'போட்டோ பரிந்துரைகள் Google உருவாக்கிய SigLIP 2 மாடலைப் பயன்படுத்துகின்றன. அதைப் போன்களுக்காக மாற்றியது litert-community, Apache 2.0 உரிமத்தின் கீழ்.';

  @override
  String downloaded(int percent, int mb) {
    return '$mb MB அளவில் $percent%';
  }

  @override
  String get startFailedTitle => 'உங்கள் டைரி திறக்கவில்லை';

  @override
  String get startFailed =>
      'ஆப்பின் தரவைத் திறக்கும்போது ஏதோ தவறு நடந்தது. உங்கள் டைரி மாற்றப்படவில்லை.';

  @override
  String get startKeyLost =>
      'உங்கள் டைரியைத் திறக்கும் சாவி இல்லை அல்லது பொருந்தவில்லை. போனை ரீஸ்டார்ட் செய்தால் சில நேரம் சரியாகும். உங்கள் டைரி ஃபைல் மாற்றப்படவில்லை.';

  @override
  String get startOver => 'புதிய டைரியைத் தொடங்கு';

  @override
  String get startOverTitle => 'புதிய டைரியைத் தொடங்கவா?';

  @override
  String get startOverBody =>
      'பழைய டைரி தனியாக எடுத்து வைக்கப்படும், நீக்கப்படாது, ஆனால் ஆப்பால் அதை இனி படிக்க முடியாது. உங்களிடம் பேக்கப் ஃபைல் இருந்தால், அதைப் புதிய டைரியில் மீட்டெடுக்கலாம்.';

  @override
  String get addAgain => 'மீண்டும் சேர்';

  @override
  String addedMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count உணவுகள் சேர்க்கப்பட்டன',
      one: '$count உணவு சேர்க்கப்பட்டது',
    );
    return '$_temp0';
  }

  @override
  String addTo(String slot) {
    return '$slot பகுதியில் சேர்';
  }

  @override
  String chosen(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count உணவுகள்',
      one: '$count உணவு',
    );
    return '$_temp0';
  }

  @override
  String lessOf(String food) {
    return '$food: குறை';
  }

  @override
  String moreOf(String food) {
    return '$food: அதிகமாக்கு';
  }

  @override
  String quickAdd(String food) {
    return '$food: சேர்';
  }

  @override
  String quickRemove(String food) {
    return '$food: வெளியே எடு';
  }

  @override
  String get chooseDay => 'ஒரு நாளைத் தேர்ந்தெடுங்கள்';

  @override
  String dayLogged(String day) {
    return '$day, பதிவு உள்ளது';
  }

  @override
  String get setGoalNote => 'ஒவ்வொரு நாளையும் ஒப்பிட்டுப் பாருங்கள்';

  @override
  String get tryExample => 'இவற்றில் ஒன்றை முயலுங்கள்';

  @override
  String get example1 => '2 இட்லி, சாம்பார்';

  @override
  String get example2 => 'பருப்பும் 2 சப்பாத்தியும்';

  @override
  String get example3 => '1 பிளேட் சிக்கன் பிரியாணி';

  @override
  String get log => 'சேர்';

  @override
  String ofGrams(String grams) {
    return 'இலக்கு $grams g';
  }

  @override
  String get eatenToday => 'kcal இன்று சாப்பிட்டது';

  @override
  String get eatenThen => 'kcal சாப்பிட்டது';

  @override
  String kcalLeft(String kcal) {
    return '$kcal kcal மீதம்';
  }

  @override
  String kcalOver(String kcal) {
    return '$kcal kcal அதிகம்';
  }

  @override
  String goalOf(String kcal) {
    return 'இலக்கு $kcal';
  }

  @override
  String get offlineChoice => 'இந்தப் போன் மட்டும்';

  @override
  String get offlineChoiceNote =>
      'எதுவும் அனுப்பப்படாது. டைப் செய்யுங்கள், தேடுங்கள் அல்லது ஸ்கேன் செய்யுங்கள்';

  @override
  String get aiOff => 'AI ஆஃபில் உள்ளது';

  @override
  String nowInUse(String provider) {
    return '$provider பயன்பாட்டில் உள்ளது';
  }

  @override
  String whatItGets(String provider) {
    return '$provider சேவைக்கு என்ன கிடைக்கும்';
  }

  @override
  String get whatServerGets => 'உங்கள் சர்வருக்கு என்ன கிடைக்கும்';

  @override
  String get yourKey => 'உங்கள் விசை';

  @override
  String get yourServer => 'உங்கள் சர்வர்';

  @override
  String get paste => 'ஒட்டு';

  @override
  String get nothingToPaste =>
      'ஒட்டுவதற்கு எதுவும் இல்லை. முதலில் உங்கள் விசையை நகலெடுங்கள்.';

  @override
  String get showKey => 'விசையைக் காட்டு';

  @override
  String get hideKey => 'விசையை மறை';

  @override
  String get modelName => 'மாடல் பெயர்';

  @override
  String get modelNameHelp =>
      'உங்கள் சர்வரின் பட்டியலிலிருந்து தேர்ந்தெடுக்க, காலியாக விடுங்கள்';

  @override
  String get checkAndSave => 'சரிபார்த்துச் சேமி';

  @override
  String get tickBoth => 'தொடர, இரண்டு பெட்டிகளிலும் டிக் செய்யுங்கள்';

  @override
  String get startDiary => 'என் டைரியைத் தொடங்கு';

  @override
  String get connectSarvam => 'போட்டோ, பேச்சுக்கு AI';

  @override
  String get connectSarvamNote => 'விரும்பினால் மட்டும், Sarvam AI விசையுடன்';

  @override
  String get previewLabel =>
      'டைரியின் ஒரு முன்னோட்டம்: இன்று சாப்பிட்டது 615 kcal, காலை உணவும் மதிய உணவும் உள்ளன. சுற்றியுள்ள ஸ்டிக்கர்களில் 2 இட்லி, பருப்பும் சாதமும், கூடுதலாக 118 kcal என்று எழுதியுள்ளது.';

  @override
  String get previewBreakfast => 'இட்லி, சாம்பார்';

  @override
  String get previewLunch => 'தால் தட்கா, சாதம்';

  @override
  String get previewSay => '2 இட்லி';

  @override
  String get previewSnap => 'பருப்பும் சாதமும்';

  @override
  String get previewAdd => '+118 kcal';

  @override
  String get quickMatchOffer => 'போட்டோவிலிருந்து உணவு வகை, இணையம் இல்லாமல்';

  @override
  String get quickMatchOn => 'தயார், இணையம் இல்லாமல் வேலை செய்யும்';

  @override
  String get quickMatchStopped => 'இன்னும் முடியவில்லை';

  @override
  String downloadSize(int mb) {
    return '$mb MB டவுன்லோடு செய்';
  }

  @override
  String get continueDownload => 'டவுன்லோடைத் தொடர்';

  @override
  String get quickMatchRemoveTitle => 'விரைவுக் கண்டறிதலை அகற்றவா?';

  @override
  String quickMatchRemoveBody(int mb) {
    return 'இதை மீண்டும் பயன்படுத்த, $mb MB மறுபடியும் டவுன்லோடு செய்ய வேண்டும்.';
  }

  @override
  String get whatDidYouEat => 'என்ன சாப்பிட்டீர்கள்?';

  @override
  String get typeHint => 'அல்லது டைப் செய்யுங்கள், உதாரணமாக 3 தோசை, சட்னி';

  @override
  String get speakReady => 'தட்டிவிட்டுப் பேசுங்கள்';

  @override
  String get speakReadyNote =>
      'என்ன சாப்பிட்டீர்கள் என்று உங்கள் மொழியில் சொல்லுங்கள்';

  @override
  String secondsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count வினாடிகள் மீதம்',
      one: '$count வினாடி மீதம்',
    );
    return '$_temp0';
  }

  @override
  String get writingDown => 'எழுதிக்கொண்டிருக்கிறது';

  @override
  String get speakInstead => 'அதற்குப் பதிலாகப் பேசு';

  @override
  String get speakSetUp => 'சாப்பிட்டதைப் பேசிச் சொல்லுங்கள்';

  @override
  String get speakAgain => 'மீண்டும் பேசு';

  @override
  String get noMicrophone => 'மைக் ஆஃபில் உள்ளது';

  @override
  String get photoTipTitle => 'முழுத் தட்டும் தெரியும்படி எடுங்கள்';

  @override
  String get photoLoading => 'தயாராகிறது';

  @override
  String get otherPhoto => 'வேறு போட்டோவைத் தேர்ந்தெடு';

  @override
  String get newPhoto => 'புதிய போட்டோ எடு';

  @override
  String get photoReaders => 'உங்கள் போட்டோவை யார் பார்க்க வேண்டும்?';

  @override
  String get photoAi => 'ஒரு AI சேவை';

  @override
  String get photoAiNote =>
      'ஒவ்வொரு உணவையும் அதன் அளவையும் கண்டறியும். உங்கள் சொந்த விசை தேவை.';

  @override
  String get searchTheFood => 'உணவுகளைத் தேடு';

  @override
  String get noneOfThese => 'இவற்றில் எதுவும் இல்லையா? தேடு';

  @override
  String get noFoodTitle => 'உணவு எதுவும் கிடைக்கவில்லை';

  @override
  String get cameraClosed => 'கேமரா திறக்கவில்லை';

  @override
  String get pointAtBarcode => 'பார்கோடுக்கு நேராகப் பிடியுங்கள்';

  @override
  String get lookingUp => 'தேடிக்கொண்டிருக்கிறது';

  @override
  String get chooseAmount => 'அளவைத் தேர்ந்தெடுங்கள்';

  @override
  String get cameraStarting => 'கேமரா திறக்கிறது';

  @override
  String get scannerDenied =>
      'கேமராவைப் பயன்படுத்த CaloLens ஆப்புக்கு அனுமதி இல்லை. உங்கள் போனின் அமைப்புகளில் அனுமதி கொடுங்கள், அல்லது எண்ணை டைப் செய்யுங்கள்.';

  @override
  String get scannerFailed =>
      'மீண்டும் முயலுங்கள், அல்லது எண்ணை டைப் செய்யுங்கள்.';

  @override
  String get lightOn => 'லைட்டை ஆன் செய்';

  @override
  String get lightOff => 'லைட்டை ஆஃப் செய்';

  @override
  String get barcodeDigits => '8 முதல் 14 இலக்கங்கள்';

  @override
  String get barcodeNotFoundTitle => 'கிடைக்கவில்லை';

  @override
  String get barcodeNoValues => 'மதிப்புகள் இல்லை';

  @override
  String get barcodeOffTitle => 'ஆன்லைன் தேடல் ஆஃபில் உள்ளது';

  @override
  String get barcodeTurnOn => 'ஆன் செய்து தேடு';

  @override
  String get failedKey => 'விசை வேலை செய்யவில்லை';

  @override
  String get failedCredit => 'கணக்கில் பணம் தீர்ந்துவிட்டது';

  @override
  String get failedBusy => 'மிக அதிகமான கோரிக்கைகள்';

  @override
  String get failedModel => 'தெரியாத மாடல்';

  @override
  String get failedNetwork => 'இணைய இணைப்பு இல்லை';

  @override
  String get failedSlow => 'மிக அதிக நேரம் ஆனது';

  @override
  String get failedSpeech => 'பேச்சு எதுவும் கேட்கவில்லை';

  @override
  String get failedOther => 'அது வேலை செய்யவில்லை';

  @override
  String quickMatchNote(int mb) {
    return 'AI-யும் இணையமும் இல்லாமல், இந்தப் போனிலேயே உணவு வகைகளைப் பரிந்துரைக்கும். $mb MB.';
  }

  @override
  String get quickMatchLooking => 'இந்தப் போனிலேயே தேடுகிறது';

  @override
  String get kcalInMeal => 'kcal இந்தச் சாப்பாட்டில்';

  @override
  String foodsInMeal(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'உணவுகள் இந்தச் சாப்பாட்டில் உள்ளன',
      one: 'உணவு இந்தச் சாப்பாட்டில் உள்ளது',
    );
    return '$_temp0';
  }

  @override
  String get foods => 'உணவுகள்';

  @override
  String get mealNotSaved => 'சாப்பாடு சேமிக்கப்படவில்லை';

  @override
  String get changesNotSaved => 'மாற்றங்கள் சேமிக்கப்படவில்லை';

  @override
  String get saveFailed => 'சாப்பாடு சேமிக்கப்படவில்லை. மீண்டும் முயலுங்கள்.';

  @override
  String fatNote(String level) {
    return 'எண்ணெய் அல்லது நெய்: $level';
  }

  @override
  String ourGuess(String amount) {
    return 'எங்கள் ஊகம்: $amount';
  }

  @override
  String get otherAmount => 'வேறு';

  @override
  String get noFoodsLeft =>
      'இந்தச் சாப்பாடு காலியாக உள்ளது. சேமிக்க ஒரு உணவைச் சேருங்கள்.';

  @override
  String get searchFood => 'அதைத் தேடு';

  @override
  String kcalFrom(String foods) {
    return 'kcal, $foods மூலம்';
  }

  @override
  String leftToday(String kcal) {
    return 'இன்று $kcal kcal மீதம்';
  }

  @override
  String noSummary(String reason) {
    return 'இந்த முறை சுருக்கம் இல்லை. $reason';
  }

  @override
  String get stopReading => 'வாசிப்பதை நிறுத்து';

  @override
  String get kcalUnit => 'kcal';

  @override
  String get searchAnyLanguage => 'எந்த உணவும், எந்த மொழியிலும்';

  @override
  String get searchAnyLanguageBody =>
      'இணையம் இல்லாமலும் தேடல் வேலை செய்யும். ஒன்றை முயன்று பாருங்கள்:';

  @override
  String get tryEnglish => 'idli';

  @override
  String get tryMalayalam => 'ചോറ്';

  @override
  String get tryHindi => 'दाल';

  @override
  String get noResultsBody =>
      'குறைவான எழுத்துகளை அல்லது வேறு எழுத்துக்கூட்டலை முயலுங்கள். அல்லது ஒருமுறை சேர்த்துவிட்டால், அடுத்த முறை இங்கேயே கிடைக்கும்.';

  @override
  String get dishesNote =>
      'உணவு வகைகள் எங்கள் சொந்தச் செய்முறைகளிலிருந்து வருகின்றன, அவை இன்னும் வரைவுகள்தான். அடிப்படை உணவுகள் USDA தரவிலிருந்து வருகின்றன.';

  @override
  String get tagYours => 'உங்களது';

  @override
  String get tagScanned => 'ஸ்கேன் செய்தது';

  @override
  String editNamed(String food) {
    return '$food: திருத்து';
  }

  @override
  String get chosenFoods => 'தேர்ந்தெடுத்த உணவுகள்';

  @override
  String get showChosen => 'தேர்ந்தெடுத்த உணவுகளைக் காட்டு';

  @override
  String takenOut(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count உணவுகள் வெளியே எடுக்கப்பட்டன',
      one: '$count உணவு வெளியே எடுக்கப்பட்டது',
    );
    return '$_temp0';
  }

  @override
  String get newFood => 'புதிய உணவு';

  @override
  String get saveFood => 'உணவைச் சேமி';

  @override
  String get foodDeleted =>
      'உணவு நீக்கப்பட்டது. பதிவு செய்த சாப்பாடு அப்படியே இருக்கும்.';

  @override
  String get nameNeeded => 'உணவுக்கு ஒரு பெயர் கொடுங்கள்.';

  @override
  String get kcalNeeded => 'kcal அளவை உள்ளிடுங்கள்.';

  @override
  String get energyIn => 'இதிலுள்ள ஆற்றல்';

  @override
  String get hundredGrams => '100 g';

  @override
  String oneOf(String unit) {
    return '1 $unit';
  }

  @override
  String oneWeighs(String unit) {
    return '1 $unit எடை';
  }

  @override
  String get usualWeight =>
      'இது வழக்கமான எடை. உங்களுடையது வேறுபட்டால் மாற்றுங்கள்.';

  @override
  String get energyWorkedOut =>
      'புரதம், மாவுச்சத்து, கொழுப்பிலிருந்து கணக்கிடப்பட்டது';

  @override
  String kcalTooHigh(String grams, String max) {
    return '$grams g உணவில் $max kcal அளவுக்கு மேல் இருக்க முடியாது.';
  }

  @override
  String isForOne(String unit) {
    return 'இது 1 $unit அளவுக்கு';
  }

  @override
  String get macros => 'புரதம், மாவுச்சத்து, கொழுப்பு';

  @override
  String get optional => 'விரும்பினால்';

  @override
  String macrosAddUp(String kcal, String typed) {
    return 'இவற்றைக் கூட்டினால் சுமார் $kcal kcal வருகிறது, $typed அல்ல.';
  }

  @override
  String useKcal(String kcal) {
    return '$kcal kcal பயன்படுத்து';
  }

  @override
  String get brandAndMeasure => 'பிராண்டும் அளக்கும் முறையும்';

  @override
  String get brand => 'பிராண்ட்';

  @override
  String get trendsAverage => 'kcal ஒரு நாளுக்கு, சராசரியாக';

  @override
  String get trendsTodayOnly => 'kcal இன்று இதுவரை';

  @override
  String trendsOneDay(String day) {
    return 'kcal $day சாப்பிட்டது';
  }

  @override
  String nearGoal(String goal) {
    return 'உங்கள் இலக்கான $goal அளவுக்கு அருகில்.';
  }

  @override
  String underGoal(String kcal, String goal) {
    return 'உங்கள் இலக்கான $goal அளவைவிட $kcal kcal குறைவு.';
  }

  @override
  String overGoal(String kcal, String goal) {
    return 'உங்கள் இலக்கான $goal அளவைவிட $kcal kcal அதிகம்.';
  }

  @override
  String betweenDays(String low, String high) {
    return 'நாளைப் பொறுத்து $low முதல் $high kcal வரை.';
  }

  @override
  String get averageSoon =>
      'முதல் முழு நாளுக்குப் பிறகு உங்கள் சராசரி தெரியும்.';

  @override
  String fromFullDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count முழு நாட்களிலிருந்து.',
      one: '$count முழு நாளிலிருந்து.',
    );
    return '$_temp0';
  }

  @override
  String get todayLater => 'இன்றைய நாள் முடிந்த பிறகே அது கணக்கில் சேரும்.';

  @override
  String factsSoon(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'எது தனித்துத் தெரிகிறது என்று பார்க்க, இன்னும் $count நாட்கள் பதிவு செய்யுங்கள்.',
      one:
          'எது தனித்துத் தெரிகிறது என்று பார்க்க, இன்னும் $count நாள் பதிவு செய்யுங்கள்.',
    );
    return '$_temp0';
  }

  @override
  String factTarget(int hit, int days) {
    return '$days நாட்களில் $hit நாள் இலக்கை ஒட்டி';
  }

  @override
  String factTargetNote(String goal) {
    return '$goal அளவைவிட 10% வரை கூடவோ குறையவோ';
  }

  @override
  String factMore(String kcal) {
    return 'ஒரு நாளுக்கு $kcal kcal அதிகம்';
  }

  @override
  String factLess(String kcal) {
    return 'ஒரு நாளுக்கு $kcal kcal குறைவு';
  }

  @override
  String factThanBefore(int count) {
    return 'அதற்கு முந்தைய $count நாட்களைவிட';
  }

  @override
  String get factSame => 'கிட்டத்தட்ட அதே ஆற்றல்';

  @override
  String factAsBefore(int count) {
    return 'அதற்கு முந்தைய $count நாட்களைப் போலவே';
  }

  @override
  String factWeekendMore(String kcal) {
    return 'வார இறுதியில் $kcal kcal அதிகம்';
  }

  @override
  String factWeekendLess(String kcal) {
    return 'வார இறுதியில் $kcal kcal குறைவு';
  }

  @override
  String get factWeekendNote => 'வார நாட்களைவிட';

  @override
  String factHighest(String day) {
    return 'மிக அதிகம்: $day';
  }

  @override
  String get factHighestToday => 'இன்றுதான் மிக அதிகம்';

  @override
  String factProtein(String grams) {
    return 'ஒரு நாளுக்கு $grams g புரதம்';
  }

  @override
  String factProteinShort(String grams) {
    return '$grams g குறைவு';
  }

  @override
  String get factProteinNear => 'உங்கள் இலக்குக்கு அருகில்';

  @override
  String get factProteinReached => 'இலக்கை எட்டியாயிற்று';

  @override
  String get touchBar => 'ஒரு நாளைப் பார்க்க, அதன் பட்டையைத் தொடுங்கள்';

  @override
  String get notLogged => 'பதிவு இல்லை';

  @override
  String get todaySoFar => 'இன்று இதுவரை';

  @override
  String get goalWord => 'இலக்கு';

  @override
  String get averageWord => 'சராசரி';

  @override
  String openDay(String day) {
    return '$day: திற';
  }

  @override
  String barsWords(int days, String said, int empty) {
    String _temp0 = intl.Intl.pluralLogic(
      empty,
      locale: localeName,
      other: '$empty நாட்களில் பதிவு இல்லை.',
      one: '$empty நாளில் பதிவு இல்லை.',
      zero: 'எல்லா நாட்களிலும் பதிவு உள்ளது.',
    );
    return '$days நாட்களின் பட்டை வரைபடம். $said. $_temp0';
  }

  @override
  String get averageDay => 'ஒரு சராசரி நாள்';

  @override
  String get macroShare =>
      'உங்கள் ஆற்றலில் அதன் பங்குக்கு ஏற்ப ஒவ்வொரு கார்டும் நிரம்பும்.';

  @override
  String daysWithMeals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'நாட்களில் சாப்பாடு பதிவாகியுள்ளது',
      one: 'நாளில் சாப்பாடு பதிவாகியுள்ளது',
    );
    return '$_temp0';
  }

  @override
  String ofLastDays(int count) {
    return 'கடந்த $count நாட்களில்.';
  }

  @override
  String factInARow(int count) {
    return 'தொடர்ந்து $count நாட்கள் பதிவு';
  }

  @override
  String get upToToday => 'இன்று வரை';

  @override
  String get upToYesterday => 'நேற்று வரை';

  @override
  String factMost(String meal) {
    return 'அதிக முறை பதிவானது $meal';
  }

  @override
  String onDays(int count) {
    return '$count நாட்களில்';
  }

  @override
  String mealCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count வேளை சாப்பாடு',
      one: '$count வேளை சாப்பாடு',
    );
    return '$_temp0';
  }

  @override
  String get trendsEmptyTitle => 'உங்கள் வாரத்தைப் பாருங்கள்';

  @override
  String get lookBack =>
      'இன்னும் முந்தைய நாட்களைப் பாருங்கள், அல்லது ஒரு சாப்பாட்டைப் பதிவு செய்யுங்கள்.';

  @override
  String get highestWord => 'மிக அதிகமான நாள்';

  @override
  String get logMeal => 'சாப்பாட்டைப் பதிவு செய்';

  @override
  String nothingInDays(int count) {
    return 'கடந்த $count நாட்களில் எதுவும் இல்லை';
  }

  @override
  String showDays(int count) {
    return '$count நாட்களைக் காட்டு';
  }

  @override
  String get trendsFailed =>
      'உங்கள் நாட்களின் விவரங்கள் திறக்கவில்லை. உங்கள் டைரி மாற்றப்படவில்லை.';

  @override
  String kg(String value) {
    return '$value kg';
  }

  @override
  String get weightFailed => 'உங்கள் எடை விவரம் திறக்கவில்லை.';

  @override
  String get weightFirst => 'உங்கள் எடையைச் சேர்';

  @override
  String get weightFirstNote =>
      'காலப்போக்கில் அது எப்படி மாறுகிறது என்று பாருங்கள்';

  @override
  String weightLess(String kg, String day) {
    return '$day இருந்ததைவிட $kg kg குறைவு';
  }

  @override
  String weightMore(String kg, String day) {
    return '$day இருந்ததைவிட $kg kg அதிகம்';
  }

  @override
  String weightSame(String day) {
    return 'கிட்டத்தட்ட $day இருந்த அதே எடை';
  }

  @override
  String get weightNow => 'இன்றைய எடை';

  @override
  String get weightChangeToday => 'இன்றைய எடையை மாற்று';

  @override
  String get weightSaved => 'எடை சேமிக்கப்பட்டது';

  @override
  String get weightDeleted => 'எடை நீக்கப்பட்டது';

  @override
  String weightDelete(String day) {
    return '$day பதிவான எடையை நீக்கு';
  }

  @override
  String weightWords(int count, String low, String high) {
    return 'உங்கள் எடையின் கோட்டு வரைபடம். $low முதல் $high kg வரை $count பதிவுகள்.';
  }

  @override
  String get goalNotSet => 'இன்னும் அமைக்கவில்லை';

  @override
  String get goalIs => 'என் தினசரி இலக்கு, kcal அளவில்';

  @override
  String get goalExample => 'ஒரு உதாரணம், ஒரு நாளுக்கான kcal';

  @override
  String get goalExampleNote =>
      'உங்கள் வயது, உயரம், எடையைக் கீழே உள்ளிடுங்கள்.';

  @override
  String get goalExampleOwn =>
      'நீங்கள் பயன்படுத்த விரும்பும் எண்ணை உள்ளிடுங்கள்.';

  @override
  String get goalOwnNote => 'இந்த எண்ணை நீங்களே தேர்ந்தெடுத்தீர்கள்.';

  @override
  String get goalSplit =>
      'சமநிலையான ஒரு நாள்: ஆற்றலில் 20% புரதத்திலிருந்து, 50% மாவுச்சத்திலிருந்து, 30% கொழுப்பிலிருந்து.';

  @override
  String get forAdults => 'இந்தக் கணிப்பான் பெரியவர்களுக்கானது';

  @override
  String get aboutMe => 'என்னைப் பற்றி';

  @override
  String get unitYears => 'ஆண்டுகள்';

  @override
  String get unitKg => 'kg';

  @override
  String get unitKcal => 'kcal ஒரு நாளுக்கு';

  @override
  String unitHeight(String feet, String inches) {
    return 'cm ($feet ft $inches in)';
  }

  @override
  String get typeYours => 'உங்களுடையதை இங்கே உள்ளிடுங்கள்.';

  @override
  String typeBetween(String min, String max) {
    return '$min முதல் $max வரை உள்ள ஒரு எண்ணைப் பயன்படுத்துங்கள்.';
  }

  @override
  String get aimLose => 'குறைக்க';

  @override
  String get aimKeep => 'அப்படியே';

  @override
  String get aimGain => 'கூட்ட';

  @override
  String goalSaved(String kcal) {
    return 'உங்கள் இலக்கு ஒரு நாளுக்கு $kcal kcal';
  }

  @override
  String get removeGoal => 'இலக்கை அகற்று';

  @override
  String get goalRemoved => 'இலக்கு அகற்றப்பட்டது';

  @override
  String get backupNote =>
      'உங்கள் டைரியை ஒரு ஃபைலில் சேமியுங்கள், அல்லது திரும்பக் கொண்டுவாருங்கள்';

  @override
  String get backupSave => 'சேமி';

  @override
  String get backupRestore => 'மீட்டெடு';

  @override
  String get backupHolds => 'ஃபைலில் இருப்பவை';

  @override
  String get backupHoldsList =>
      'டைரியும் உணவுகளும்\nஇலக்கும் எடையும்\nஅமைப்புகள்';

  @override
  String get backupLeavesOut => 'ஃபைலில் இல்லாதவை';

  @override
  String get backupLeavesOutList => 'போட்டோக்கள்\nAPI விசைகள்\nAI வரலாறு';

  @override
  String get restoreIntro =>
      'ஒரு பேக்கப்பை உங்கள் டைரியில் சேர்க்கும். எதுவும் நீக்கப்படாது.';

  @override
  String get restoreAdds => 'சேர்க்கப்படுபவை';

  @override
  String get restoreAddsList => 'சாப்பாடும் உணவுகளும்\nஇலக்குகளும் எடையும்';

  @override
  String get restoreKeeps => 'அப்படியே இருப்பவை';

  @override
  String get restoreKeepsList =>
      'உங்கள் புதிய சாப்பாட்டுப் பதிவுகள்\nஉங்கள் API விசைகள்\nஉங்கள் போட்டோக்கள்';

  @override
  String get chooseBackup => 'ஃபைலைத் தேர்ந்தெடு';

  @override
  String get chooseOtherBackup => 'வேறு ஃபைலைத் தேர்ந்தெடுக்கத் தட்டுங்கள்';

  @override
  String get passphraseRepeat =>
      'இரண்டாவது முறை டைப் செய்யுங்கள், அல்லது சரிபார்க்கக் கண் படத்தைத் தட்டுங்கள்.';

  @override
  String passphraseHint(int count) {
    return '$count எழுத்துகள் அல்லது அதற்கு மேல். ஒரு சிறிய வாக்கியம் நன்றாக இருக்கும்.';
  }

  @override
  String passphraseLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'இன்னும் $count எழுத்துகள்',
      one: 'இன்னும் $count எழுத்து',
    );
    return '$_temp0';
  }

  @override
  String get passphraseGood =>
      'போதுமான நீளம். இன்னும் நீளமாக இருந்தால் கூடுதல் பாதுகாப்பு.';

  @override
  String get backupLocking => 'பூட்டப்படுகிறது';

  @override
  String get backupOpening => 'திறக்கப்படுகிறது';

  @override
  String get backupIs => 'உங்கள் பேக்கப்';

  @override
  String get backupSavedWord => 'சேமிக்கப்பட்டது';

  @override
  String backupSavedNote(String file) {
    return '$file\nஃபைலையும் அதன் கடவுச்சொற்றொடரையும் இரண்டு பாதுகாப்பான இடங்களில் வையுங்கள்.';
  }

  @override
  String mealsRestored(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'வேளை சாப்பாடு மீட்டெடுக்கப்பட்டது',
      one: 'வேளை சாப்பாடு மீட்டெடுக்கப்பட்டது',
    );
    return '$_temp0';
  }

  @override
  String get backupNothingNew =>
      'இந்தப் பேக்கப்பில் உள்ள எல்லாச் சாப்பாடும் உணவுகளும் ஏற்கனவே உங்கள் டைரியில் இருந்தன.';

  @override
  String backupUpToDate(int foods) {
    String _temp0 = intl.Intl.pluralLogic(
      foods,
      locale: localeName,
      other: ', உங்கள் சொந்த $foods உணவுகளும் அதில் உள்ளன',
      one: ', உங்கள் சொந்த $foods உணவும் அதில் உள்ளது',
      zero: '',
    );
    return 'உங்கள் டைரி புதுப்பித்த நிலையில் உள்ளது$_temp0.';
  }

  @override
  String get aiSummariesOffline =>
      'யார் எழுதுவது என்று நீங்கள் தேர்ந்தெடுத்ததும் தொடங்கும்';

  @override
  String get foodISeeMostNote =>
      'நீங்கள் தேடும்போது இந்த உணவு வகைகள் முதலில் வரும்.';

  @override
  String get aiActivityNote =>
      'ஒவ்வொரு கோரிக்கையும், Sarvam AI என்றால் தோராயச் செலவும்';

  @override
  String get requestsSoFar => 'இந்தப் பட்டியலில் உள்ள AI கோரிக்கைகள்';

  @override
  String get costSoFar => 'இந்தக் கோரிக்கைகளின் தோராயச் செலவு';

  @override
  String rupees(String amount) {
    return '₹$amount';
  }

  @override
  String get costNote =>
      'Sarvam மட்டும், வரிக்கு முன், அதன் டிசம்பர் 2026 விலைகளின்படி. உண்மையான செலவை உங்கள் Sarvam கணக்கில் பார்க்கலாம்.';

  @override
  String get showOlder => 'பழைய கோரிக்கைகளைக் காட்டு';

  @override
  String get historyDeleted => 'வரலாறு நீக்கப்பட்டது';

  @override
  String get historyFailed => 'பட்டியலைப் படிக்க முடியவில்லை.';

  @override
  String get sourcesIntro =>
      'எண்கள் எங்கிருந்து வருகின்றன, அவை எவ்வளவு உறுதியானவை.';

  @override
  String get barcodeFoundNote =>
      'கிடைத்தது. அளவைத் தேர்ந்தெடுக்கத் தட்டுங்கள்.';

  @override
  String goalMacros(String protein, String carbs, String fat) {
    return '$protein g புரதம், $carbs g மாவுச்சத்து, $fat g கொழுப்பு';
  }

  @override
  String quickMatchAskTitle(int mb) {
    return '$mb MB டவுன்லோடு செய்யவா?';
  }

  @override
  String get download => 'டவுன்லோடு செய்';

  @override
  String get openingDiary => 'உங்கள் டைரி திறக்கிறது';

  @override
  String get startFailedAgain =>
      'போனை ரீஸ்டார்ட் செய்து, பிறகு மீண்டும் முயலுங்கள். உங்கள் டைரி ஃபைல் மாற்றப்படவில்லை.';

  @override
  String get foodGone => 'இந்த உணவு இப்போது உங்கள் போனில் இல்லை.';

  @override
  String get goBack => 'திரும்பிச் செல்';

  @override
  String get checkServerAndUse => 'சர்வரைச் சரிபார்த்துப் பயன்படுத்து';

  @override
  String get checkingServer => 'சர்வர் சரிபார்க்கப்படுகிறது';

  @override
  String get serverKeyStored =>
      'உங்கள் சர்வர் கேட்டால் மட்டுமே தேவை. இந்தப் போனின் பாதுகாப்பான சேமிப்பகத்தில் வைக்கப்படும்.';

  @override
  String get removeServer => 'இந்தச் சர்வரை அகற்று';

  @override
  String get serverRemoved => 'இந்தப் போனிலிருந்து சர்வர் அகற்றப்பட்டது';

  @override
  String get adultConfirmed => 'உங்களுக்கு 18 வயது அல்லது அதற்கு மேல்';

  @override
  String consented(String provider) {
    return 'இந்தத் தரவை $provider சேவைக்கு அனுப்பச் சம்மதித்தீர்கள்';
  }

  @override
  String get quickMatchDamaged =>
      'ஃபைல் சேதமடைந்து வந்துள்ளது. அதை மீண்டும் டவுன்லோடு செய்யுங்கள்.';

  @override
  String quickMatchFull(int mb) {
    return 'இந்தப் போனில் இடம் போதவில்லை. $mb MB இடத்தைக் காலி செய்துவிட்டுத் தொடருங்கள்.';
  }

  @override
  String get cancelDownload => 'டவுன்லோடை ரத்து செய்';

  @override
  String get restoreKeepsSettings => 'உங்கள் அமைப்புகள்';

  @override
  String get unitCm => 'cm';

  @override
  String get goalNotSaved => 'இலக்கு சேமிக்கப்படவில்லை';

  @override
  String goalSavedWeight(String kcal, String kg) {
    return 'உங்கள் இலக்கு ஒரு நாளுக்கு $kcal kcal. எடை சேமிக்கப்பட்டது: $kg kg.';
  }

  @override
  String get todayWord => 'இன்று';

  @override
  String barsOnly(String day) {
    return '$day மட்டுமே பதிவாகியுள்ளது';
  }

  @override
  String barsOneFull(String day) {
    return '$day மட்டுமே முழு நாள்';
  }

  @override
  String barsEnds(String high, String low) {
    return 'அதிகபட்சம் $high, குறைந்தபட்சம் $low';
  }

  @override
  String get barsSame => 'ஒவ்வொரு முழு நாளிலும் ஒரே அளவு';

  @override
  String barsMeals(int low, int high) {
    return 'ஒரு நாளுக்கு $low முதல் $high வேளை சாப்பாடு';
  }

  @override
  String barsMealsSame(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count வேளை சாப்பாடு',
      one: '$count வேளை சாப்பாடு',
    );
    return 'ஒரு நாளுக்கு $_temp0';
  }

  @override
  String get weightAboveZero => '0 g அளவுக்கு மேலான எடையை உள்ளிடுங்கள்.';

  @override
  String get foodNotSaved => 'உணவு சேமிக்கப்படவில்லை';

  @override
  String get searching => 'தேடுகிறது';

  @override
  String foodsFound(int count, String query) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count உணவுகள்',
      one: '$count உணவு',
    );
    return '“$query” தேடலுக்கு $_temp0';
  }

  @override
  String saveMealOpen(int count) {
    return 'சாப்பாட்டைச் சேமி, சரிபார்க்க வேண்டியவை $count';
  }

  @override
  String get deleteMeal => 'சாப்பாட்டை நீக்கு';

  @override
  String get savedMealEmpty =>
      'இந்தச் சாப்பாடு காலியாக உள்ளது. ஒரு உணவைச் சேருங்கள் அல்லது இதை நீக்குங்கள்.';

  @override
  String get whichMeal => 'இது எந்த வேளைச் சாப்பாடு?';

  @override
  String get micFailedTitle => 'மைக் தொடங்கவில்லை';

  @override
  String get micStarting => 'ஒரு நிமிடம்';

  @override
  String get micStartingNote => 'மைக் தொடங்குகிறது';

  @override
  String get recordingLost =>
      'குரல் பதிவைப் பயன்படுத்த முடியவில்லை. மீண்டும் முயலுங்கள், அல்லது சாப்பிட்டதை டைப் செய்யுங்கள்.';

  @override
  String get speakMore => 'பேசிச் சேர்';

  @override
  String get openPhoneSettings => 'போன் அமைப்புகளைத் திற';

  @override
  String get noCamera => 'கேமரா ஆஃபில் உள்ளது';

  @override
  String get cameraDenied =>
      'கேமராவைப் பயன்படுத்த CaloLens ஆப்புக்கு அனுமதி இல்லை. உங்கள் போனின் அமைப்புகளில் அனுமதி கொடுங்கள், அல்லது கேலரியிலிருந்து ஒரு போட்டோவைத் தேர்ந்தெடுங்கள்.';

  @override
  String get galleryClosed => 'கேலரி திறக்கவில்லை';

  @override
  String get galleryFailed =>
      'மீண்டும் முயலுங்கள், அல்லது ஒரு போட்டோ எடுங்கள்.';

  @override
  String get photoStays =>
      'இந்தப் போனிலேயே பார்க்கப்படும். எதுவும் அனுப்பப்படாது.';

  @override
  String get appFailed => 'ஆப்பில் ஏதோ தவறு நடந்தது. மீண்டும் முயலுங்கள்.';

  @override
  String photoAsk(String provider) {
    return 'அதற்குப் பதிலாக $provider சேவையிடம் கேள்';
  }

  @override
  String dayEmpty(String day) {
    return '$day, பதிவு எதுவும் இல்லை';
  }

  @override
  String dayKcal(String day, String kcal) {
    return '$day, $kcal kcal';
  }

  @override
  String dayKcalOf(String day, String kcal, String goal) {
    return '$day, $goal kcal இலக்கில் $kcal';
  }

  @override
  String get whatDidYouEatYesterday => 'நேற்று என்ன சாப்பிட்டீர்கள்?';

  @override
  String whatDidYouEatOn(String day) {
    return '$day என்ன சாப்பிட்டீர்கள்?';
  }

  @override
  String foodChanged(String food) {
    return '$food மாற்றப்பட்டது';
  }

  @override
  String triedTimes(int count) {
    return '$count முறை முயற்சி செய்யப்பட்டது.';
  }

  @override
  String get serverNeedsKey =>
      'உங்கள் சர்வர் ஒரு விசையைக் கேட்கிறது. அதை இங்கே உள்ளிடுங்கள்.';

  @override
  String get noServerHere =>
      'இந்த முகவரியில் AI சேவை எதுவும் இல்லை. முகவரி பெரும்பாலும் /v1 என்று முடியும்.';

  @override
  String setupNotSaved(String provider) {
    return '$provider வேலை செய்கிறது, ஆனால் இந்தப் போனால் உங்கள் அமைப்பைச் சேமிக்க முடியவில்லை. மீண்டும் முயலுங்கள்.';
  }

  @override
  String get aiNotOpened => 'உங்கள் AI அமைப்புகள் திறக்கவில்லை.';

  @override
  String get keyNotRemoved => 'விசை அகற்றப்படவில்லை.';

  @override
  String get serverNotRemoved => 'சர்வர் அகற்றப்படவில்லை.';

  @override
  String get setupNotRestored => 'மீட்டெடுக்கப்படவில்லை. மீண்டும் அமையுங்கள்.';

  @override
  String get backupSaveFailed =>
      'பேக்கப் சேமிக்கப்படவில்லை. மீண்டும் முயலுங்கள், அல்லது வேறு இடத்தைத் தேர்ந்தெடுங்கள்.';

  @override
  String get backupReadFailed =>
      'ஃபைலைப் படிக்க முடியவில்லை. அதை மீண்டும் தேர்ந்தெடுங்கள்.';

  @override
  String get backupRestoreFailed =>
      'பேக்கப் மீட்டெடுக்கப்படவில்லை. எதுவும் மாற்றப்படவில்லை. மீண்டும் முயலுங்கள்.';

  @override
  String get backupSaved => 'பேக்கப் சேமிக்கப்பட்டது';

  @override
  String get backupNotSaved => 'பேக்கப் சேமிக்கப்படவில்லை';

  @override
  String get backupRestored => 'பேக்கப் மீட்டெடுக்கப்பட்டது';

  @override
  String get backupNotRestored => 'பேக்கப் மீட்டெடுக்கப்படவில்லை';

  @override
  String get openAgain => 'திற';

  @override
  String get shortcutsFailed =>
      'உங்களுக்குப் பிடித்த உணவுகளும் சமீபத்திய உணவுகளும் திறக்கவில்லை.';

  @override
  String foodsNotAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count உணவுகள் சேர்க்கப்படவில்லை',
      one: '$count உணவு சேர்க்கப்படவில்லை',
    );
    return '$_temp0';
  }

  @override
  String get checkEstimate => 'தோராய மதிப்பைச் சரிபாருங்கள்';

  @override
  String withProtein(String protein) {
    return '$protein g புரதத்துடன்';
  }

  @override
  String get mealChanged => 'சாப்பாடு மாற்றப்பட்டது';

  @override
  String get barcodeStays =>
      'இந்தப் போனிலேயே தேடப்படும். எதுவும் அனுப்பப்படாது.';

  @override
  String get micLeftTitle => 'குரல் பதிவு நின்றுவிட்டது';

  @override
  String get micLeft =>
      'நீங்கள் ஆப்பைவிட்டு வெளியேறினாலோ திரை அணைந்தாலோ குரல் பதிவு முடிந்துவிடும். எதுவும் அனுப்பப்படவில்லை.';

  @override
  String get setupLeft => 'அமைப்பு சேமிக்கப்படவில்லை';

  @override
  String get photosTitle => 'சாப்பாட்டுப் போட்டோக்கள்';

  @override
  String get photosNote => 'நீங்கள் போட்டோ எடுத்த எல்லாச் சாப்பாடும்';

  @override
  String get photosEmpty => 'இன்னும் போட்டோ எதுவும் இல்லை';

  @override
  String get photosEmptyBody =>
      'ஒரு சாப்பாட்டைப் போட்டோவுடன் பதிவு செய்யுங்கள், பிறகு அதை இங்கே திரும்பப் பார்க்கலாம்.';

  @override
  String get photosOff => 'போட்டோக்கள் வைக்கப்படுவதில்லை';

  @override
  String get photosOffBody =>
      'இதை ஆன் செய்தால், நீங்கள் பதிவு செய்யும் ஒவ்வொரு சாப்பாட்டின் போட்டோவும் இந்தப் போனிலேயே இருக்கும்.';

  @override
  String get photosFailed => 'உங்கள் போட்டோக்களைப் படிக்க முடியவில்லை.';

  @override
  String get photosWhere =>
      'உங்கள் போட்டோக்கள் இந்தப் போனில் மட்டுமே உள்ளன. பேக்கப் ஃபைலில் அவை இல்லை.';

  @override
  String get photosDeleteAll => 'எல்லாப் போட்டோக்களையும் நீக்கு';

  @override
  String get photosDeleteAllTitle =>
      'சாப்பாட்டுப் போட்டோக்கள் எல்லாவற்றையும் நீக்கவா?';

  @override
  String get photosDeleteAllBody =>
      'உங்கள் சாப்பாட்டுப் பதிவுகளும் அவற்றின் கலோரிகளும் அப்படியே இருக்கும். போட்டோக்களைத் திரும்பக் கொண்டுவர முடியாது.';

  @override
  String get photosDeleted => 'எல்லாப் போட்டோக்களும் நீக்கப்பட்டன';

  @override
  String get photosNotDeleted =>
      'போட்டோக்கள் நீக்கப்படவில்லை. மீண்டும் முயலுங்கள்.';

  @override
  String get photoDelete => 'போட்டோவை நீக்கு';

  @override
  String get photoDeleted => 'போட்டோ நீக்கப்பட்டது';

  @override
  String get photoNotDeleted => 'போட்டோ நீக்கப்படவில்லை. மீண்டும் முயலுங்கள்.';

  @override
  String get photoKept => 'போட்டோ சேமிக்கப்பட்டது';

  @override
  String get photoKeptNote =>
      'உங்கள் எல்லாச் சாப்பாட்டுப் போட்டோக்களையும் பாருங்கள்';

  @override
  String get photoOpen => 'உங்கள் சாப்பாட்டுப் போட்டோ, அதைத் திற';

  @override
  String photoOf(int n, int count) {
    return 'போட்டோ $n / $count';
  }

  @override
  String get engineTitle => 'இன்ஜின்';

  @override
  String get engineQuestion => 'யாருக்கு என்ன வேலை?';

  @override
  String get engineIntro =>
      'CaloLens ஆப்புக்குச் சொந்தமாக சர்வரும் இல்லை, AI-யும் இல்லை. நீங்கள் தேர்ந்தெடுக்கும் AI சேவைகளுடன் உங்கள் கணக்கில் இது வேலை செய்கிறது, ஒவ்வொரு வேலையையும் வேறு வேறு சேவைக்குக் கொடுக்கலாம்.';

  @override
  String get readAgain => 'படித்துச் சம்மதி';

  @override
  String get setupTitle => 'உங்கள் விசைகளுக்கு ஏற்ற பரிந்துரை';

  @override
  String get setupBest => 'சிறந்த முடிவுகள்';

  @override
  String get setupLow => 'மிகக் குறைந்த விலை';

  @override
  String get setupOne => 'ஒரே நிறுவனம் மட்டும்';

  @override
  String get setupOneNote =>
      'எல்லாம் நீங்கள் தேர்ந்தெடுக்கும் ஒன்றுக்கே போகும்';

  @override
  String setupOnly(String provider) {
    return '$provider மட்டும்';
  }

  @override
  String get setupOwn => 'உங்கள் சொந்தத் தேர்வு';

  @override
  String setupAll(String provider) {
    return '$provider: எல்லாம்.';
  }

  @override
  String setupAllBut(String provider, String jobs) {
    return '$provider: $jobs தவிர மற்ற எல்லாம்.';
  }

  @override
  String setupPart(String provider, String jobs) {
    return '$provider: $jobs.';
  }

  @override
  String setupRest(String provider) {
    return '$provider: மீதி எல்லாம்.';
  }

  @override
  String andJoin(String first, String last) {
    return '$first மற்றும் $last';
  }

  @override
  String get jobsTitle => 'எல்லா வேலைகளும்';

  @override
  String get jobsUnderstand => 'சாப்பாட்டைப் புரிந்துகொள்வது';

  @override
  String get jobsDecide => 'சரியான உணவையும் அளவையும் தேர்ந்தெடுப்பது';

  @override
  String get jobsTell => 'அதைப் பற்றி உங்களுக்குச் சொல்வது';

  @override
  String modelBy(String model, String provider) {
    return '$model, $provider';
  }

  @override
  String get keysTitle => 'உங்கள் விசைகள்';

  @override
  String get keyReady => 'விசை சேமிக்கப்பட்டுள்ளது';

  @override
  String get googleNote => 'போட்டோ, பேச்சு, வாசித்துக் காட்டுதல்';

  @override
  String get googleData =>
      'இந்தச் சேவை தொழில்முறை அல்லது வணிகப் பயன்பாட்டுக்கானது, தனிப்பட்ட நுகர்வோருக்கானது அல்ல, பெரியவர்களுக்கு மட்டுமே என்று Google விதிமுறைகள் சொல்கின்றன. இலவச விசையுடன் பயன்படுத்தினால், Google தன் தயாரிப்புகளை மேம்படுத்த உங்கள் போட்டோக்களையும் வார்த்தைகளையும் பயன்படுத்தலாம், மனிதர்கள் அவற்றைப் படிக்கலாம். பில்லிங் ஆன் செய்திருந்தால் அப்படிப் பயன்படுத்தாது. ஐரோப்பியப் பொருளாதாரப் பகுதி (EEA), சுவிட்சர்லாந்து, பிரிட்டன் ஆகியவற்றில் பில்லிங் கட்டாயம் தேவை. சம்மதிக்கும் முன் விதிமுறைகளைப் படியுங்கள்.';

  @override
  String get readTerms => 'விதிமுறைகளைப் படி';

  @override
  String get whichKey => 'எந்த விசையைப் பெற வேண்டும்?';

  @override
  String get whichKeySarvam =>
      'ஒரு விசை: Sarvam AI எல்லா வேலைகளையும் செய்யும், இந்திய மொழிகளுக்காக உருவானது. உண்மையான சாப்பாட்டை வைத்து நாங்கள் சோதித்துப் பார்த்த ஒரே AI சேவை இதுதான்.';

  @override
  String get whichKeyGoogle =>
      'ஒரு விசை: Google சேவையும் எல்லா வேலைகளையும் செய்யும், இலவசத் திட்டமும் உண்டு. இலவச விசையுடன் பயன்படுத்தினால், நீங்கள் அனுப்புவதை Google பயன்படுத்தலாம், மனிதர்கள் அதைப் படிக்கலாம்.';

  @override
  String get whichKeyTwo =>
      'இரண்டு விசைகள்: Sarvam AI மற்றும் Google. போட்டோக்களை Google பார்க்கும், மீதியை Sarvam AI செய்யும்.';

  @override
  String get whichKeyOthers =>
      'இங்கே OpenAI சேவையில் வாசித்துக் காட்டுதல் இல்லை, Anthropic சேவையில் பேச்சு வசதி எதுவுமே இல்லை. இரண்டும் Sarvam AI அல்லது Google உடன் சேர்ந்தால் சிறப்பாக வேலை செய்யும்.';

  @override
  String get whichKeyHonest =>
      'இந்த ஆலோசனை, AI சேவைகள் தங்கள் மாடல்களைப் பற்றிச் சொல்வதையும், Sarvam AI சேவையை நாங்களே சோதித்துப் பார்த்ததையும் வைத்துச் சொல்லப்படுகிறது. போட்டோக்களில் AI சேவைகளை நாங்கள் ஒப்பிட்டுப் பார்க்கவில்லை.';

  @override
  String get howTitle => 'CaloLens எப்படி வேலை செய்கிறது';

  @override
  String get howNote => 'போட்டோவிலிருந்து எண் வரை, படிப்படியாக';

  @override
  String get jobPhotoAbout =>
      'உங்கள் போட்டோவைப் பார்த்து, ஒவ்வொரு உணவின் பெயரையும் அளவையும் சொல்லும்.';

  @override
  String get jobTextAbout =>
      'நீங்கள் டைப் செய்ததை அல்லது சொன்னதைப் படித்து, உணவுகளின் பெயரைச் சொல்லும். உணவுப் பட்டியலில் இல்லாத உணவுக்குத் தோராய மதிப்பும் தரும்.';

  @override
  String get jobPhotoDecisionAbout =>
      'போட்டோவை மீண்டும் பார்த்து, சிறிய கேள்விகளுக்குப் பதில் சொல்லும். இது பட்டியலில் உள்ள எந்த உணவு? எவ்வளவு? எண்ணெய் எவ்வளவு? அதற்கு உறுதியாகத் தெரியாதபோது, ஆப் உங்களிடம் கேட்கும்.';

  @override
  String get jobTextDecisionAbout =>
      'உங்கள் வார்த்தைகளை மீண்டும் படித்து, சிறிய கேள்விகளுக்குப் பதில் சொல்லும். இது பட்டியலில் உள்ள எந்த உணவு? எண்ணெய் எவ்வளவு? அதற்கு உறுதியாகத் தெரியாதபோது, ஆப் உங்களிடம் கேட்கும்.';

  @override
  String get jobSummaryAbout =>
      'சேமித்த சாப்பாட்டைப் பற்றிச் சில வாக்கியங்கள் எழுதும், நீங்கள் உறுதிசெய்த எண்களிலிருந்து மட்டுமே.';

  @override
  String get jobSpeechAbout => 'நீங்கள் சொல்வதை எழுதும்.';

  @override
  String get jobVoiceAbout => 'சுருக்கத்தை உங்களுக்கு வாசித்துக் காட்டும்.';

  @override
  String get jobPhotoOff =>
      'உணவுகளை நீங்கள் தேர்ந்தெடுப்பீர்கள், அல்லது விரைவுக் கண்டறிதல் பரிந்துரைக்கும்';

  @override
  String get jobTextOff =>
      'இந்தப் போனில் உள்ள எளிய விதிகள் உணவுகளைக் கண்டறியும்';

  @override
  String get jobDecisionOff =>
      'எளிய விதிகள் தேர்ந்தெடுக்கும், ஆப் உங்களிடம் கூடுதலாகக் கேட்கும்';

  @override
  String get jobSummaryOff => 'ஆப் ஒரு எளிய வரியை எழுதும்';

  @override
  String get jobSpeechOff => 'அதற்குப் பதிலாக நீங்கள் டைப் செய்வீர்கள்';

  @override
  String get jobVoiceOff => 'வாசித்துக் காட்டுதல் இல்லை';

  @override
  String jobIsOff(String job) {
    return '$job: ஆஃப்';
  }

  @override
  String jobNowBy(String job, String model) {
    return '$job: $model';
  }

  @override
  String get withoutAi => 'AI இல்லாமல்';

  @override
  String get moreProviders => 'மேலும் AI சேவைகள்';

  @override
  String get addKey => 'உங்கள் விசையைச் சேர்';

  @override
  String get addServer => 'அதன் முகவரியைச் சேர்';

  @override
  String get suggested => 'பரிந்துரை';

  @override
  String get freeTier => 'இலவசத் திட்டம்';

  @override
  String get traitStrongest =>
      'மிகத் திறமையானது, ஆனால் வேகம் குறைவு, விலை அதிகம்';

  @override
  String get traitBalanced => 'நல்ல சமநிலை';

  @override
  String get traitFast => 'வேகமானது, குறைந்த விலை';

  @override
  String get traitDecides =>
      'தேர்வு செய்வதற்காக உருவானது, எவ்வளவு உறுதி என்றும் சொல்லும்';

  @override
  String get traitIndian => 'இந்திய மொழிகளுக்காக உருவானது';

  @override
  String priceTokens(String input, String output) {
    return 'உள்ளீடு $input, வெளியீடு $output';
  }

  @override
  String priceTokensIn(String input) {
    return 'உள்ளீடு $input, பதில்கள் இலவசம்';
  }

  @override
  String priceMinute(String price) {
    return 'ஒரு நிமிடத்துக்கு $price';
  }

  @override
  String priceCharacters(String price) {
    return '1,000 எழுத்துகளுக்கு $price';
  }

  @override
  String get priceNote =>
      'டிசம்பர் 2026 பட்டியல் விலைகள், வரிக்கு முன். இன்றைய விலை உங்கள் AI சேவையின் சொந்தப் பக்கத்தில் இருக்கும்.';

  @override
  String get openaiNoVoice =>
      'வாசித்துக் காட்டும் மாடல்களை OpenAI 2027 ஜனவரி 6 அன்று நிறுத்துகிறது, அதனால் CaloLens அவற்றை வழங்கவில்லை.';

  @override
  String cannotDo(String provider) {
    return '$provider சேவையில் இதற்கான மாடல் இல்லை.';
  }

  @override
  String otherModelsOf(String provider) {
    return '$provider தரும் மற்றவை';
  }

  @override
  String modelCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n மாடல்கள்',
      one: '$n மாடல்',
    );
    return '$_temp0';
  }

  @override
  String get otherModelsNote =>
      'இன்று உங்கள் AI சேவையின் பட்டியலில் உள்ளவை. இவற்றை CaloLens உடன் யாரும் சோதித்துப் பார்க்கவில்லை.';

  @override
  String get loadingModels => 'இன்றைய மாடல்களைத் தேடுகிறது';

  @override
  String get listNotLoaded =>
      'இன்றைய பட்டியல் கிடைக்கவில்லை. இவை இந்தப் பதிப்புக்குத் தெரிந்த மாடல்கள்.';

  @override
  String get serverNoList =>
      'இந்தச் சர்வர் தன் மாடல்களின் பட்டியலைத் தரவில்லை.';

  @override
  String get modelGone =>
      'இது இப்போது AI சேவையின் பட்டியலில் இல்லை. வேறு ஒன்றைத் தேர்ந்தெடுங்கள்.';

  @override
  String get modelNameServer => 'உங்கள் சர்வரில் உள்ள அதே பெயரில்';

  @override
  String get useIt => 'பயன்படுத்து';

  @override
  String get pickMainModel => 'எந்த மாடல்?';

  @override
  String get speakNotSet =>
      'பேச்சை எழுத்தாக மாற்ற இன்னும் யாரும் இல்லை. யார் செய்ய வேண்டும் என்று தேர்ந்தெடுங்கள்.';

  @override
  String get placePhone => 'இந்தப் போனில்';

  @override
  String get placeProvider => 'AI சேவைக்குப் போவது';

  @override
  String get placeYou => 'நீங்கள்';

  @override
  String get mapTable => 'உணவுப் பட்டியல்';

  @override
  String get mapMaths => 'கணக்கீடு';

  @override
  String get mapDiary => 'டைரி';

  @override
  String get mapPhoto => 'போட்டோ';

  @override
  String get mapVoice => 'குரல்';

  @override
  String get mapWordsIn => 'வார்த்தைகள்';

  @override
  String mapWords(String providers) {
    return 'ஒரு வரைபடம். நீங்கள் ஒரு போட்டோவை, உங்கள் குரலை அல்லது வார்த்தைகளைப் போனுக்குக் கொடுக்கிறீர்கள். உணவுப் பட்டியல், கணக்கீடு, டைரி ஆகியவை போனில் உள்ளன. போன் $providers சேவையிடம் உதவி கேட்டு, வார்த்தைகளைத் திரும்பப் பெறுகிறது.';
  }

  @override
  String get mapWordsOffline =>
      'ஒரு வரைபடம். நீங்கள் ஒரு போட்டோவை, உங்கள் குரலை அல்லது வார்த்தைகளைப் போனுக்குக் கொடுக்கிறீர்கள். உணவுப் பட்டியல், கணக்கீடு, டைரி ஆகியவை போனில் உள்ளன. எதுவும் போனைவிட்டு வெளியே போகாது.';

  @override
  String get mapNote =>
      'வெளியே போவது ஒரு போட்டோ, உங்கள் குரல் அல்லது வார்த்தைகள். திரும்பி வருவது பெயர்கள், தேர்வுகள், வாக்கியங்கள். கலோரிகளைக் கணக்கிடுவது போன்.';

  @override
  String get mapNoteOffline =>
      'இப்போது எதுவும் போனைவிட்டு வெளியே போவதில்லை. விசை இருந்தால், போனுக்குக் கீழே ஒரு AI சேவை இருக்கும்.';

  @override
  String get howHeadline => 'பெயர் சொல்வது AI. கணக்குப் போடுவது போன்.';

  @override
  String get howIntro =>
      'தட்டில் என்ன இருக்கிறது என்று பார்ப்பதில் AI சிறந்தது, ஆனால் அதன் கலோரிகளை அறிவதில் மோசம். அதனால் CaloLens அதனிடம் பெயர்களையும் தேர்வுகளையும் கேட்டு, எண்களை ஒரு உணவுப் பட்டியலில் தேடுகிறது.';

  @override
  String get howSteps => 'ஒரு சாப்பாடு, படிப்படியாக';

  @override
  String jobIs(String what, String who) {
    return '$what: $who';
  }

  @override
  String get how1 => 'சாப்பாட்டைக் காட்டுகிறீர்கள்';

  @override
  String get how1Note => 'போட்டோ, உங்கள் குரல் அல்லது சில வார்த்தைகள் மூலம்.';

  @override
  String get how1Photo =>
      'போன் போட்டோவைச் சிறிதாக்கி, அது எடுக்கப்பட்ட இடத்தின் தகவலை அகற்றுகிறது.';

  @override
  String get how1Voice =>
      'ஒரு குரல் பதிவு அதிகபட்சம் 30 வினாடிகள் இருக்கும், அனுப்பியவுடனே போனிலிருந்து நீக்கப்படும்.';

  @override
  String get how1Other =>
      'தேடல், பார்கோடு, சமீபத்திய உணவுகள் ஆகியவற்றுக்கு AI தேவையே இல்லை.';

  @override
  String get how2 => 'உணவுகளுக்குப் பெயர் கிடைக்கிறது';

  @override
  String get how2Note =>
      'AI சாப்பாட்டைப் பார்த்து, உதாரணமாக “தால் தட்கா, 1 சிறு கிண்ணம்” என்று சொல்கிறது.';

  @override
  String get how2More =>
      'போட்டோ அல்லது வார்த்தைகள், எந்த வேளைச் சாப்பாடு, நீங்கள் தேர்ந்தெடுத்த சமையல் வகைகள் ஆகியவை அதற்குக் கிடைக்கும். பெயர்கள், அளவுகள், உணவு சமைக்கப்பட்ட விதம் ஆகியவற்றை அது பதிலாகத் தரும்.';

  @override
  String get how3 => 'போன் அவற்றைத் தேடுகிறது';

  @override
  String get how3Note =>
      'ஆப்பிலேயே உள்ள, 13,000 உணவுகளுக்கும் மேல் கொண்ட பட்டியலில்.';

  @override
  String get how3More =>
      'பெரும்பாலானவை அமெரிக்க வேளாண்மைத் துறையின் உணவுத் தரவிலிருந்து வருகின்றன. இந்திய உணவு வகைகள் எங்கள் சொந்தச் செய்முறைகள், அதே தரவிலிருந்து கணக்கிடப்பட்டவை, இன்னும் எடைபோட்டுச் சரிபார்க்கப்படவில்லை.';

  @override
  String get how3Names =>
      'உணவு வகைகளைப் பல இந்திய மொழிகளில் உள்ள பெயர்களாலும், இணைய இணைப்பு இல்லாமலும் கண்டறியலாம்.';

  @override
  String get how3Missing =>
      'ஒரு உணவு பட்டியலில் இல்லையென்றால், AI-யிடம் அதன் தோராய மதிப்பைக் கேட்கலாம். அப்படிப்பட்ட எண் எப்போதும் AI தோராய மதிப்பு என்று குறிக்கப்படும்.';

  @override
  String get how4 => 'சிறந்த பொருத்தம் தேர்வாகிறது';

  @override
  String get how4Note =>
      'அது தால் தட்காவா, தால் மக்கனியா? ஒரு சிறு கிண்ணமா, இரண்டா? AI தேர்ந்தெடுக்கிறது.';

  @override
  String get how4More =>
      'பட்டியலில் உள்ள உணவுகள், அளவுகள், எண்ணெயின் நான்கு நிலைகள் ஆகியவற்றுக்குள் மட்டுமே அது தேர்ந்தெடுக்க முடியும். ஒவ்வொரு தேர்வுடனும் அது எவ்வளவு உறுதி என்றும் சொல்லும்.';

  @override
  String get how4Judge =>
      'தேர்வு செய்வதற்காக உருவான மாடல்கள் உண்மையான வாய்ப்பு விகிதத்தைத் தரும். மற்ற எந்த மாடலும் தான் எவ்வளவு உறுதி என்று ஊகிக்க மட்டுமே செய்யும், அதனால் அப்போது ஆப் உங்களிடம் அடிக்கடி கேட்கும்.';

  @override
  String get how5 => 'மீதிக்கு நீங்கள் பதில் சொல்கிறீர்கள்';

  @override
  String get how5Note => 'உறுதியில்லாத ஒவ்வொன்றும் ஒரு சிறிய கேள்வியாகிறது.';

  @override
  String get how5More =>
      'சேமிக்கும் முன் ஒவ்வொரு உணவையும் ஒவ்வொரு அளவையும் நீங்கள் மாற்றலாம். நீங்கள் சேமிக்கும் வரை எதுவும் சேமிக்கப்படாது.';

  @override
  String get how6 => 'போன் கணக்குப் போடுகிறது';

  @override
  String get how6Note =>
      'உணவின் எடையை, அதன் 100 g அளவில் உள்ளதுடன் பெருக்கும்.';

  @override
  String get how6Hidden =>
      'நீங்கள் எண்களை மறைத்துள்ளீர்கள், அதனால் இங்கே உதாரணம் எதுவும் காட்டப்படவில்லை.';

  @override
  String how6Sum(String portion, String food, String per100, String kcal) {
    return '$food, $portion: 100 g அளவில் $per100 kcal என்றால், மொத்தம் $kcal kcal.';
  }

  @override
  String get how6Oil =>
      'எண்ணெயும் நெய்யும்தான் அதிக மாற்றத்தைத் தருகின்றன, அவற்றைப் பார்த்துக் கண்டுபிடிப்பதும் மிகக் கடினம். அதே பருப்பு, எண்ணெயின் அளவுக்கு ஏற்ப:';

  @override
  String get how7 => 'டைரி அதை வைத்திருக்கிறது';

  @override
  String get how7Note => 'என்க்ரிப்ட் செய்யப்பட்டு, இந்தப் போனில் மட்டுமே.';

  @override
  String get how7More =>
      'கணக்கு எதுவும் இல்லை, வேறு எங்கும் நகலும் இல்லை. பேக்கப் என்பது நீங்கள் உருவாக்கும் ஒரு ஃபைல், அதன் கடவுச்சொற்றொடர் உங்களுக்கு மட்டுமே தெரியும்.';

  @override
  String get how8 => 'உங்களுக்கு ஒரு சுருக்கம் கிடைக்கிறது';

  @override
  String get how8Note =>
      'உங்கள் மொழியில் சில வாக்கியங்களும், அவற்றை வாசிக்க ஒரு குரலும்.';

  @override
  String get how8More =>
      'நீங்கள் உறுதிசெய்த எண்கள் மட்டுமே அதற்குக் கிடைக்கும். அது எழுதியதில் வேறு எண்ணோ வேறு மொழியோ இருந்தால், ஆப் அதை நிராகரித்துவிட்டு, தானே ஒரு எளிய வரியை எழுதும்.';

  @override
  String get howLeaves => 'போனைவிட்டு வெளியே போவது';

  @override
  String get leavesPhoto => 'ஒரு சாப்பாட்டுப் போட்டோ';

  @override
  String get leavesVoice => 'உங்கள் குரல்';

  @override
  String get leavesWords => 'உங்கள் வார்த்தைகள்';

  @override
  String get leavesNumbers =>
      'சுருக்கத்துக்காக, ஒரு சாப்பாட்டின் எண்களும் உங்கள் இலக்கும்';

  @override
  String get leavesNobody => 'இங்கேயே இருக்கும்';

  @override
  String get howLimits => 'இதனால் முடியாதவை';

  @override
  String get howLimit1 =>
      'எண்ணெய், சர்க்கரை, அடியில் இருப்பது ஆகியவற்றைப் போட்டோ காட்டாது. அதனால்தான் ஆப் கேட்கிறது.';

  @override
  String get howLimit2 =>
      'வீட்டில் செய்த உணவு ஒருபோதும் பட்டியலில் உள்ளதைப் போலவே அப்படியே இருக்காது. இன்னும் துல்லியமாக அறிய, ஒரு உணவை ஒருமுறை எடைபோட்டு, உங்கள் சொந்த உணவாகச் சேமியுங்கள்.';

  @override
  String get howLimit3 =>
      'AI ஒரு உணவின் பெயரைத் தவறாகச் சொல்லிவிட்டு, உறுதியாகத் தெரிந்ததுபோல் பேசலாம். சேமிக்கும் முன் பெயர்களைப் பாருங்கள்.';

  @override
  String sureWords(int share) {
    return 'AI $share சதவீதம் வரை உறுதியாக இருந்தால், ஆப் உங்களிடம் கேட்கும். அதற்கு மேல் என்றால் தானே தேர்ந்தெடுக்கும், அப்போதும் நீங்கள் அதை மாற்றலாம்.';
  }

  @override
  String sureBelow(int share) {
    return '$share% அளவைவிடக் குறைந்த உறுதி: உங்களிடம் கேட்கும்';
  }

  @override
  String sureAbove(int share) {
    return '$share% அல்லது அதற்கு மேல்: தானே தேர்ந்தெடுக்கும்';
  }

  @override
  String get priceNoteTokens =>
      '“உள்ளீடு”, “வெளியீடு” விலைகள் பத்து லட்சம் டோக்கன்களுக்கானவை. டோக்கன் என்பது வார்த்தையின் அல்லது போட்டோவின் ஒரு சிறு துண்டு.';

  @override
  String get appLanguage => 'ஆப்பின் மொழி';

  @override
  String get languageAuto => 'போனில் உள்ள மொழியே';

  @override
  String get languageBeta => 'பீட்டா';

  @override
  String get languageChanges =>
      'உங்கள் தேர்வு ஆப்பின் வார்த்தைகள், எங்கள் இந்திய உணவு வகைகளின் பெயர்கள், சாப்பாட்டுச் சுருக்கம் ஆகியவற்றை மாற்றும். மற்ற உணவுகள் ஆங்கிலத்திலேயே இருக்கும்.';

  @override
  String languageSummaryStays(String language) {
    return 'சுருக்கங்கள் $language மொழியிலேயே இருக்கும். இந்த மொழியில் அவை இன்னும் இல்லை.';
  }

  @override
  String get languageByAi =>
      'இந்த மொழிபெயர்ப்புகளை AI எழுதியது, தாய்மொழியாகப் பேசும் யாரும் இவற்றை இன்னும் சரிபார்க்கவில்லை. பீட்டா என்று குறிக்கப்பட்டவற்றில் அநேகமாக அதிகத் தவறுகள் இருக்கும்.';

  @override
  String get languageReport => 'தவறைத் தெரிவி';

  @override
  String dishName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'roti': 'சப்பாத்தி (ரொட்டி)',
      'ghee_roti': 'நெய் சப்பாத்தி',
      'paratha': 'சாதா பராத்தா',
      'aloo_paratha': 'ஆலு பராத்தா',
      'naan': 'நான் ரொட்டி',
      'poori': 'பூரி',
      'jeera_rice': 'ஜீரா ரைஸ்',
      'veg_pulao': 'வெஜிடபிள் புலாவ்',
      'chicken_biryani': 'சிக்கன் பிரியாணி',
      'veg_biryani': 'வெஜிடபிள் பிரியாணி',
      'khichdi': 'பாசிப்பருப்பு கிச்சடி',
      'dal_tadka': 'தால் தட்கா',
      'dal_makhani': 'தால் மக்கனி',
      'rajma': 'ராஜ்மா மசாலா',
      'chole': 'சன்னா மசாலா (சோலே)',
      'kadhi': 'கடி (வட இந்திய மோர்க்குழம்பு)',
      'palak_paneer': 'பாலக் பன்னீர்',
      'paneer_butter_masala': 'பன்னீர் பட்டர் மசாலா',
      'matar_paneer': 'மட்டர் பன்னீர்',
      'aloo_gobi': 'ஆலு கோபி',
      'aloo_sabzi': 'உருளைக்கிழங்கு மசாலா',
      'bhindi_masala': 'வெண்டைக்காய் மசாலா',
      'baingan_bharta': 'கத்தரிக்காய் பர்தா',
      'chicken_curry': 'சிக்கன் குழம்பு',
      'butter_chicken': 'பட்டர் சிக்கன்',
      'tandoori_chicken': 'தந்தூரி சிக்கன்',
      'mutton_curry': 'மட்டன் குழம்பு',
      'raita': 'வெள்ளரிக்காய் ரைத்தா',
      'chicken_65': 'சிக்கன் 65',
      'poha': 'அவல் உப்புமா',
      'samosa': 'சமோசா',
      'pakora': 'வெங்காய பக்கோடா',
      'parippu_vada': 'பருப்பு வடை',
      'dhokla': 'டோக்ளா',
      'besan_chilla': 'கடலை மாவு தோசை (பேசன் சில்லா)',
      'pav_bhaji': 'பாவ் பாஜி (பாஜி மட்டும்)',
      'masala_omelette': 'மசாலா ஆம்லெட்',
      'gulab_jamun': 'குலாப் ஜாமுன்',
      'kheer': 'அரிசி பாயசம்',
      'gajar_halwa': 'கேரட் அல்வா',
      'sooji_halwa': 'ரவா கேசரி',
      'besan_ladoo': 'கடலை மாவு லட்டு',
      'masala_chai_sugar': 'சர்க்கரை போட்ட பால் டீ',
      'masala_chai_plain': 'சர்க்கரை இல்லாத பால் டீ',
      'sweet_lassi': 'இனிப்பு லஸ்ஸி',
      'buttermilk': 'உப்பு போட்ட மோர்',
      'idli': 'இட்லி',
      'dosa': 'சாதா தோசை',
      'masala_dosa': 'மசாலா தோசை',
      'uttapam': 'வெங்காய ஊத்தப்பம்',
      'medu_vada': 'உளுந்து வடை',
      'upma': 'ரவா உப்புமா',
      'ven_pongal': 'வெண் பொங்கல்',
      'sambar': 'சாம்பார்',
      'rasam': 'ரசம்',
      'coconut_chutney': 'தேங்காய் சட்னி',
      'lemon_rice': 'எலுமிச்சை சாதம்',
      'curd_rice': 'தயிர் சாதம்',
      'puttu': 'புட்டு',
      'kadala_curry': 'கடலை கறி',
      'appam': 'ஆப்பம்',
      'idiyappam': 'இடியாப்பம்',
      'vegetable_stew': 'கேரள காய்கறி ஸ்டூ',
      'avial': 'அவியல்',
      'cabbage_thoran': 'முட்டைக்கோஸ் பொரியல்',
      'beans_thoran': 'பீன்ஸ் பொரியல்',
      'kerala_parotta': 'கேரள பரோட்டா',
      'kerala_fish_curry': 'கேரள மீன் குழம்பு',
      'fish_fry': 'மீன் வறுவல்',
      'beef_ularthiyathu': 'கேரள பீஃப் வறுவல்',
      'egg_curry': 'முட்டை குழம்பு',
      'pazham_pori': 'பழம்பொரி',
      'banana_chips': 'நேந்திரம் சிப்ஸ்',
      'semiya_payasam': 'சேமியா பாயசம்',
      'filter_coffee_sugar': 'சர்க்கரை போட்ட ஃபில்டர் காபி',
      'filter_coffee_plain': 'சர்க்கரை இல்லாத ஃபில்டர் காபி',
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
