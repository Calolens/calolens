// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Nepali (`ne`).
class AppLocalizationsNe extends AppLocalizations {
  AppLocalizationsNe([String locale = 'ne']) : super(locale);

  @override
  String get today => 'आज';

  @override
  String get yesterday => 'हिजो';

  @override
  String get diary => 'डायरी';

  @override
  String get trends => 'ट्रेन्ड';

  @override
  String get settings => 'सेटिङ';

  @override
  String get slotBreakfast => 'बिहानको नास्ता';

  @override
  String get slotLunch => 'दिउँसोको खाना';

  @override
  String get slotSnack => 'खाजा';

  @override
  String get slotDinner => 'बेलुकाको खाना';

  @override
  String kcal(String value) {
    return '$value kcal';
  }

  @override
  String get protein => 'प्रोटिन';

  @override
  String get carbs => 'कार्ब';

  @override
  String get fatName => 'चिल्लो';

  @override
  String get fiber => 'फाइबर';

  @override
  String get energy => 'ऊर्जा';

  @override
  String unitPiece(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'वटा',
      one: 'वटा',
    );
    return '$_temp0';
  }

  @override
  String unitKatori(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'कचौरा',
      one: 'कचौरा',
    );
    return '$_temp0';
  }

  @override
  String unitBowl(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'बाउल',
      one: 'बाउल',
    );
    return '$_temp0';
  }

  @override
  String unitCup(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'कप',
      one: 'कप',
    );
    return '$_temp0';
  }

  @override
  String unitGlass(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'गिलास',
      one: 'गिलास',
    );
    return '$_temp0';
  }

  @override
  String unitPlate(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'प्लेट',
      one: 'प्लेट',
    );
    return '$_temp0';
  }

  @override
  String unitLadle(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'डाडु',
      one: 'डाडु',
    );
    return '$_temp0';
  }

  @override
  String get unitTablespoon => 'ठूलो चम्चा';

  @override
  String get unitTeaspoon => 'सानो चम्चा';

  @override
  String unitSlice(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'स्लाइस',
      one: 'स्लाइस',
    );
    return '$_temp0';
  }

  @override
  String unitServing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'भाग',
      one: 'भाग',
    );
    return '$_temp0';
  }

  @override
  String get fatNone => 'छैन';

  @override
  String get fatLittle => 'थोरै';

  @override
  String get fatNormal => 'सामान्य';

  @override
  String get fatLots => 'धेरै';

  @override
  String get fatQuestion => 'तेल, घिउ वा बटर कति छ?';

  @override
  String get sourceUsda => 'USDA';

  @override
  String get sourceUk => 'बेलायतको खानेकुरा डेटा';

  @override
  String get sourceRecipe => 'हाम्रो रेसिपी, अनुमान मात्र';

  @override
  String get sourceOff => 'Open Food Facts';

  @override
  String get sourceUser => 'तपाईंको खानेकुरा';

  @override
  String get sourceAi => 'AI को अनुमान';

  @override
  String get cancel => 'रद्द गर्नुहोस्';

  @override
  String get save => 'सेभ गर्नुहोस्';

  @override
  String get done => 'भयो';

  @override
  String get undo => 'अन्डु गर्नुहोस्';

  @override
  String get delete => 'मेटाउनुहोस्';

  @override
  String get remove => 'हटाउनुहोस्';

  @override
  String get add => 'थप्नुहोस्';

  @override
  String get search => 'खोज्नुहोस्';

  @override
  String get clear => 'खाली गर्नुहोस्';

  @override
  String get tryAgain => 'फेरि प्रयास गर्नुहोस्';

  @override
  String mealsLogged(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'छाक खाना लेखियो',
      one: 'छाक खाना लेखियो',
    );
    return '$_temp0';
  }

  @override
  String get setGoal => 'दैनिक लक्ष्य राख्नुहोस्';

  @override
  String copyPreviousDay(int count, String day) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$dayको $count छाक खाना कपी गर्नुहोस्',
      one: '$dayको $count छाक खाना कपी गर्नुहोस्',
    );
    return '$_temp0';
  }

  @override
  String copied(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count छाक खाना कपी भयो',
      one: '$count छाक खाना कपी भयो',
    );
    return '$_temp0';
  }

  @override
  String get logSpeak => 'बोल्नुहोस् वा टाइप गर्नुहोस्';

  @override
  String get logPhoto => 'फोटो';

  @override
  String get logSearch => 'खोज्नुहोस्';

  @override
  String added(String food) {
    return '$food थपियो';
  }

  @override
  String get amount => 'मात्रा';

  @override
  String amountInvalid(String least, String most) {
    return '$least देखि $most सम्मको मात्रा लेख्नुहोस्।';
  }

  @override
  String get addFavourite => 'मनपर्नेमा थप्नुहोस्';

  @override
  String get removeFavourite => 'मनपर्नेबाट हटाउनुहोस्';

  @override
  String get searchHint => 'खानेकुरा खोज्नुहोस्';

  @override
  String get favourites => 'मनपर्ने';

  @override
  String get recent => 'हालैका';

  @override
  String get searchFailed => 'खोज्न सकिएन।';

  @override
  String noResults(String query) {
    return '“$query” सँग मिल्ने केही भेटिएन';
  }

  @override
  String get addOwnFood => 'आफ्नै खानेकुरा थप्नुहोस्';

  @override
  String get editFood => 'खानेकुरा सम्पादन गर्नुहोस्';

  @override
  String get notANumber => 'संख्या लेख्नुहोस्।';

  @override
  String get valuesImplausible =>
      'यी सबैको जोड खानेकुराको आफ्नै तौलभन्दा बढी भयो। संख्याहरू जाँच्नुहोस्।';

  @override
  String get aiEstimateNote =>
      'यी संख्या AI को अनुमान हुन्, खानेकुराको डेटाबेसबाट आएका होइनन्। सेभ गर्नुअघि जाँच्नुहोस्।';

  @override
  String get foodName => 'खानेकुराको नाम';

  @override
  String get usualMeasure => 'सामान्य नाप';

  @override
  String get speakTitle => 'बोल्नुहोस् वा टाइप गर्नुहोस्';

  @override
  String get speakHint => '2 वटा इडली, साम्बर र चिनी हालेको फिल्टर कफी';

  @override
  String get listeningStops => 'Listening. It stops when you are quiet.';

  @override
  String transcribing(String provider) {
    return '$provider ले तपाईंको बोली अक्षरमा उतार्दै छ';
  }

  @override
  String analysing(String provider) {
    return '$provider ले खानेकुरा पत्ता लगाउँदै छ';
  }

  @override
  String get matching => 'खानेकुरा पत्ता लगाउँदै';

  @override
  String get speakNeedsProvider => 'AI सेवा चाहिन्छ। छान्न ट्याप गर्नुहोस्।';

  @override
  String get micDenied =>
      'CaloLens लाई माइक्रोफोन चलाउने अनुमति छैन। फोनको सेटिङमा गएर अनुमति दिनुहोस्, वा आफ्नो खाना टाइप गर्नुहोस्।';

  @override
  String get micFailed =>
      'फेरि प्रयास गर्नुहोस्, वा आफ्नो खाना टाइप गर्नुहोस्।';

  @override
  String get noFoodInText =>
      'त्यसमा कुनै खानेकुरा भेटिएन। परिकारको नाम भनेर हेर्नुहोस्, जस्तै “2 वटा इडली र साम्बर”।';

  @override
  String get workOffline => 'यही फोनमा पत्ता लगाउनुहोस्';

  @override
  String get findFoods => 'खानेकुरा पत्ता लगाउनुहोस्';

  @override
  String get staysOnPhone => 'यही फोनमा पत्ता लगाइयो। केही पनि पठाइँदैन।';

  @override
  String textGoesTo(String provider) {
    return 'तपाईंका शब्द तपाईंकै कुञ्जीबाट $provider मा जान्छन्।';
  }

  @override
  String get openAiSettings => 'AI सेटिङ खोल्नुहोस्';

  @override
  String get photoTitle => 'खानाको फोटो';

  @override
  String get photoTips => 'अलि माथिबाट, राम्रो उज्यालोमा।';

  @override
  String get camera => 'क्यामेरा';

  @override
  String get gallery => 'ग्यालरी';

  @override
  String get noteOptional => 'टिप्पणी (ऐच्छिक)';

  @override
  String get noteHint => 'घिउमा पकाएको, आधा मात्र खाएको';

  @override
  String get cameraFailed =>
      'फेरि प्रयास गर्नुहोस्, वा ग्यालरीबाट फोटो छान्नुहोस्।';

  @override
  String get photoUnreadable => 'यो फाइल एपले पढ्न सक्ने फोटो होइन।';

  @override
  String get noFoodInPhoto =>
      'अर्को फोटो राखेर हेर्नुहोस्, वा खानेकुरा खोज्नुहोस्।';

  @override
  String photoGoesTo(String provider) {
    return 'फोटो तपाईंकै कुञ्जीबाट $provider मा जान्छ, तर फोटो खिचेको ठाउँको जानकारी जाँदैन।';
  }

  @override
  String get mealPhoto => 'तपाईंको खानाको फोटो';

  @override
  String get reviewTitle => 'आफ्नो खाना जाँच्नुहोस्';

  @override
  String get editMeal => 'खाना सम्पादन गर्नुहोस्';

  @override
  String pleaseCheck(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count वटा जाँच्न बाँकी',
      one: 'जाँच्नुहोस्',
    );
    return '$_temp0';
  }

  @override
  String get decisionsFailed =>
      'AI बीचमै रोकियो, त्यसैले हरेक खानेकुरा जाँच्नुहोस्।';

  @override
  String youSaid(String text) {
    return '“$text”';
  }

  @override
  String get workedOutHere => 'यही फोनमा हिसाब गरिएको';

  @override
  String sentTo(String provider) {
    return 'तपाईंकै कुञ्जीबाट $provider मा पठाइयो';
  }

  @override
  String get addFood => 'खानेकुरा थप्नुहोस्';

  @override
  String get photoLimits =>
      'फोटोमा लुकेको तेल वा तलको खानेकुरा देखिँदैन, त्यसैले मात्रा अनुमान मात्र हो।';

  @override
  String removed(String food) {
    return '$food हटाइयो';
  }

  @override
  String get mealDeleted => 'खाना मेटाइयो';

  @override
  String get mealNotDeleted => 'खाना मेटाइएन। फेरि प्रयास गर्नुहोस्।';

  @override
  String get changeFood => 'खानेकुरा बदल्नुहोस्';

  @override
  String heardAs(String name) {
    return '“$name” भनिएको';
  }

  @override
  String askFood(String name) {
    return '“$name” कुन चाहिँ हो?';
  }

  @override
  String get somethingElse => 'अरू नै केही';

  @override
  String get askAmount => 'कति थियो?';

  @override
  String get askHidden => 'केही भाग लुकेको हुन सक्छ। कति थियो?';

  @override
  String noMatch(String name) {
    return '“$name” सँग मिल्ने केही भेटिएन';
  }

  @override
  String chooseFirst(String name) {
    return '“$name” का लागि खानेकुरा छान्नुहोस् वा यसलाई हटाउनुहोस्।';
  }

  @override
  String askForEstimate(String provider) {
    return '$provider सँग अनुमान माग्नुहोस्';
  }

  @override
  String rangeAndMacros(String low, String high, String protein) {
    return 'सम्भवतः $low देखि $high, प्रोटिन $protein g';
  }

  @override
  String get saveMeal => 'खाना सेभ गर्नुहोस्';

  @override
  String get mealMissing => 'यो खाना अब तपाईंको डायरीमा छैन।';

  @override
  String get savedTitle => 'खाना सेभ भयो';

  @override
  String get writingSummary => 'सारांश लेख्दै';

  @override
  String writtenBy(String provider) {
    return 'तपाईंले पक्का गरेका संख्याबाट $provider ले लेखेको';
  }

  @override
  String get readAloud => 'पढेर सुनाउनुहोस्';

  @override
  String get preparingVoice => 'अडियो तयार गर्दै';

  @override
  String summaryPlain(String foods) {
    return 'तपाईंले डायरीमा $foods लेख्नुभयो।';
  }

  @override
  String summaryTemplate(
    String foods,
    String kcal,
    String protein,
    String carbs,
    String fat,
  ) {
    return '$foods: $kcal kcal, प्रोटिन $protein g, कार्ब $carbs g र चिल्लो $fat g।';
  }

  @override
  String get lookUp => 'खोज्नुहोस्';

  @override
  String get barcodeInvalid => 'खानेकुराको बारकोडमा 8 देखि 14 अंक हुन्छन्।';

  @override
  String get barcodeOffline =>
      'आफ्नो इन्टरनेट जाँच्नुहोस्। पहिले स्क्यान गरेका उत्पादन इन्टरनेट नहुँदा पनि चल्छन्।';

  @override
  String get barcodeUnavailable =>
      'Open Food Facts बाट जवाफ आएको छैन। पछि फेरि प्रयास गर्नुहोस्।';

  @override
  String get barcodeOff =>
      'यो उत्पादन तपाईंको फोनमा सेभ छैन। खोज्दा Open Food Facts मा बारकोड नम्बर मात्र पठाइन्छ।';

  @override
  String lastDays(int count) {
    return '$count दिन';
  }

  @override
  String get trendsEmpty => 'यो पेज भर्न केही छाक खाना लेख्नुहोस्।';

  @override
  String get weight => 'तौल';

  @override
  String weightInvalid(String least, String most) {
    return '$least देखि $most सम्मको तौल लेख्नुहोस्।';
  }

  @override
  String get goalTitle => 'दैनिक लक्ष्य';

  @override
  String get goalCalculate => 'हिसाब गर्नुहोस्';

  @override
  String get goalOwn => 'आफ्नै संख्या';

  @override
  String get dailyEnergy => 'मेरो लक्ष्य';

  @override
  String get age => 'उमेर';

  @override
  String get height => 'उचाइ';

  @override
  String get sex => 'लिङ्ग';

  @override
  String get sexHelp => 'सूत्रका लागि मात्र। जवाफ नदिए बीचको मान प्रयोग हुन्छ।';

  @override
  String get female => 'महिला';

  @override
  String get male => 'पुरुष';

  @override
  String get preferNotToSay => 'जवाफ नदिने';

  @override
  String get activity => 'म कति चलफिर गर्छु';

  @override
  String get activitySedentary => 'धेरैजसो बसेर';

  @override
  String get pace => 'म के चाहन्छु';

  @override
  String get goalAdultsOnly =>
      'यो क्याल्कुलेटर वयस्कका लागि बनाइएको हो। तपाईंको उमेर 18 वर्षभन्दा कम छ भने कृपया डाक्टर वा डाइटिसियनलाई सोध्नुहोस्।';

  @override
  String perDay(String kcal) {
    return 'दिनको $kcal kcal';
  }

  @override
  String maintenance(String kcal) {
    return 'तपाईंको शरीरले सम्भवतः दिनमा करिब $kcal kcal खर्च गर्छ।';
  }

  @override
  String warnFloor(String kcal) {
    return 'एपले $kcal kcal भन्दा कमको लक्ष्य राख्दैन। यसभन्दा कम खाने योजना डाक्टरसँग मिलेर बनाउनुपर्छ।';
  }

  @override
  String get warnDeficit =>
      'यो तपाईंको शरीरले सम्भवतः खर्च गर्नेभन्दा धेरै कम हो। अलि बिस्तारै गर्दा निरन्तरता दिन सजिलो हुन्छ।';

  @override
  String get warnUnderweight =>
      'तपाईंको उचाइका हिसाबले तौल पहिल्यै कम छ। अझ घटाउनुअघि कृपया डाक्टरसँग कुरा गर्नुहोस्।';

  @override
  String get notMedical =>
      'CaloLens ले अनुमान दिन्छ, चिकित्सकीय सल्लाह होइन। तपाईं गर्भवती वा बिरामी हुनुहुन्छ, वा तपाईंलाई खानपानसम्बन्धी विकार भएको थियो भने कृपया पहिले विशेषज्ञलाई सोध्नुहोस्।';

  @override
  String get saveGoal => 'लक्ष्य सेभ गर्नुहोस्';

  @override
  String get inUse => 'प्रयोगमा';

  @override
  String get offlineNow => 'यही फोनमा मात्र';

  @override
  String agreeAgain(String provider) {
    return 'तपाईंले फेरि सहमति नदिएसम्म $provider पर्खिन्छ';
  }

  @override
  String get customServer => 'तपाईंको आफ्नै सर्भर';

  @override
  String get sarvamNote => 'सबै काम, भारतीय भाषाका लागि बनाइएको';

  @override
  String get openaiNote => 'फोटो र बोली, पढेर सुनाउँदैन';

  @override
  String get anthropicNote => 'फोटो र टेक्स्ट, बोली चल्दैन';

  @override
  String get customNote => 'OpenAI सँग मिल्ने कुनै पनि ठेगाना';

  @override
  String get sarvamData =>
      'फोटोका लागि Sarvam ले होस्ट गरेका खुला मोडेल प्रयोग हुन्छन्। AI को तालिमबारे Sarvam का कागजातहरू आपसमा मिल्दैनन्। यसको गोपनीयता नीतिमा तपाईंले मनाही नगरेसम्म सामग्री प्रयोग हुन्छ भनिएको छ। यसको लाइसेन्समा तपाईंले अनुमति नदिएसम्म प्रयोग हुँदैन भनिएको छ। आफ्नो Sarvam खातामा यो सेटिङ जाँच्नुहोस्।';

  @override
  String get openaiData =>
      'तपाईंको डेटा कति समय राखिन्छ र कसरी प्रयोग हुन्छ भन्ने कुरा OpenAI कै नियमले तय गर्छ। सहमति दिनुअघि यसको गोपनीयता नीति पढ्नुहोस्।';

  @override
  String get anthropicData =>
      'तपाईंको डेटा कति समय राखिन्छ र कसरी प्रयोग हुन्छ भन्ने कुरा Anthropic कै नियमले तय गर्छ। सुरुमै छानिएको मोडेलका लागि डेटा 30 दिन राखिनु जरुरी छ। सहमति दिनुअघि यसको गोपनीयता नीति पढ्नुहोस्।';

  @override
  String get customData =>
      'यो सर्भर जसले चलाउँछ, उसले तपाईंले पठाएको कुरा पढ्न सक्छ। आफूले भरोसा गर्ने सर्भर मात्र प्रयोग गर्नुहोस्।';

  @override
  String get sendsPhoto =>
      'तपाईंले विश्लेषण गर्न छानेका खानाका फोटो, सानो बनाएर र ठाउँको जानकारी हटाएर';

  @override
  String get sendsVoice =>
      'आवाजको रेकर्डिङ, जुन पठाउनेबित्तिकै यो फोनले मेटाउँछ';

  @override
  String get sendsNumbers =>
      'तपाईंले टाइप गरेको कुरा र तपाईंले सबैभन्दा धेरै खाने खानेकुरा। सारांशका लागि: सेभ गरेको खाना, दिनभरको जम्मा र तपाईंको लक्ष्य';

  @override
  String get neverSends => 'तपाईंको तौल वा अरू दिनको खाना कहिल्यै पठाइँदैन';

  @override
  String get getKey => 'कुञ्जी लिनुहोस्';

  @override
  String get readPrivacyPolicy => 'गोपनीयता नीति';

  @override
  String get serverAddress => 'सर्भरको ठेगाना';

  @override
  String get apiKey => 'API कुञ्जी';

  @override
  String get apiKeyOptional => 'API कुञ्जी, छ भने';

  @override
  String get keySaved => 'एउटा कुञ्जी सेभ छ। त्यही राख्न यहाँ खाली छोड्नुहोस्।';

  @override
  String get keyStored =>
      'यो फोनको सुरक्षित भण्डारमा मात्र राखिन्छ। प्रयोगको पैसा तपाईंको AI सेवाले तपाईंसँग लिन्छ।';

  @override
  String get jobPhoto => 'फोटो';

  @override
  String get jobText => 'शब्द';

  @override
  String get jobPhotoDecision => 'फोटोबाट छनोट';

  @override
  String get jobTextDecision => 'शब्दबाट छनोट';

  @override
  String get jobSummary => 'सारांश';

  @override
  String get jobSpeech => 'बोलीबाट टेक्स्ट';

  @override
  String get jobVoice => 'पढेर सुनाउने काम';

  @override
  String get adultConfirm => 'मेरो उमेर 18 वर्ष वा त्योभन्दा बढी छ';

  @override
  String consent(String provider) {
    return 'म यो डेटा $provider लाई पठाउन सहमत छु';
  }

  @override
  String get httpsNeeded => 'https:// बाट सुरु हुने ठेगाना लेख्नुहोस्';

  @override
  String get modelNeeded => 'यो सर्भरले सूची दिएन। मोडेलको नाम लेख्नुहोस्।';

  @override
  String get keyNeeded => 'आफ्नो API कुञ्जी लेख्नुहोस्।';

  @override
  String get checkingKey => 'कुञ्जी जाँच्दै';

  @override
  String get checkAndUse => 'कुञ्जी जाँचेर प्रयोग गर्नुहोस्';

  @override
  String providerReady(String provider) {
    return '$provider तयार छ';
  }

  @override
  String get keyRemoved => 'यो फोनबाट कुञ्जी हटाइयो';

  @override
  String get removeKey => 'कुञ्जी र सहमति हटाउनुहोस्';

  @override
  String errorAuth(String provider) {
    return '$provider ले कुञ्जी स्वीकार गरेन। कुञ्जी पूरा छ र अझै सक्रिय छ कि छैन, जाँच्नुहोस्।';
  }

  @override
  String errorPayment(String provider) {
    return 'तपाईंको $provider खातामा क्रेडिट सकियो।';
  }

  @override
  String errorRateLimited(String provider) {
    return 'तपाईंको खाताबाट $provider मा धेरै अनुरोध गइरहेका छन्। एक मिनेट पर्खेर फेरि प्रयास गर्नुहोस्।';
  }

  @override
  String errorModel(String provider) {
    return 'एपमा राखिएको मोडेल $provider ले चिनेन। अर्को छान्नुहोस्।';
  }

  @override
  String errorRefused(String provider) {
    return '$provider ले जवाफ दिन मानेन। अर्कै तरिकाले प्रयास गर्नुहोस्।';
  }

  @override
  String get errorTooLarge =>
      'यो पठाउनका लागि धेरै ठूलो भयो। अलि सानो फोटो राखेर हेर्नुहोस्।';

  @override
  String errorNetwork(String provider) {
    return '$provider सँग सम्पर्क हुन सकेन। आफ्नो इन्टरनेट जाँच्नुहोस्।';
  }

  @override
  String errorTimeout(String provider) {
    return '$provider ले जवाफ दिन धेरै समय लगायो। फेरि प्रयास गर्नुहोस्।';
  }

  @override
  String get errorNoSpeech =>
      'फोन अलि नजिक ल्याएर फेरि प्रयास गर्नुहोस्, वा आफ्नो खाना टाइप गर्नुहोस्।';

  @override
  String errorBadResponse(String provider) {
    return '$provider ले दिएको जवाफ एपले प्रयोग गर्न सकेन। फेरि प्रयास गर्नुहोस्।';
  }

  @override
  String errorServer(String provider) {
    return '$provider मा अहिले समस्या छ। पछि फेरि प्रयास गर्नुहोस्।';
  }

  @override
  String get errorNotFood => 'AI लाई यो खानेकुरा थाहा छैन। आफैं थप्नुहोस्।';

  @override
  String get errorCancelled => 'रोकियो।';

  @override
  String get backupTitle => 'ब्याकअप';

  @override
  String get backupIntro => 'सुरक्षित राख्न वा नयाँ फोनमा लैजान एउटै फाइल।';

  @override
  String get passphrase => 'पासफ्रेज';

  @override
  String get passphraseAgain => 'उही फेरि एक पटक';

  @override
  String passphraseShort(int count) {
    return 'कम्तीमा $count वटा अक्षर राख्नुहोस्।';
  }

  @override
  String get passphraseMismatch => 'दुईवटा पासफ्रेज मिलेनन्।';

  @override
  String get passphraseNeeded => 'ब्याकअपको पासफ्रेज लेख्नुहोस्।';

  @override
  String get passphraseWarning =>
      'हराएको पासफ्रेज कसैले पनि फिर्ता ल्याउन सक्दैन। कतै सुरक्षित ठाउँमा लेखेर राख्नुहोस्।';

  @override
  String get showPassphrase => 'पासफ्रेज देखाउनुहोस्';

  @override
  String get hidePassphrase => 'पासफ्रेज लुकाउनुहोस्';

  @override
  String get createBackup => 'फाइल सेभ गर्नुहोस्';

  @override
  String get restoreBackup => 'फिर्ता ल्याउनुहोस्';

  @override
  String get backupNotABackup =>
      'यो CaloLens को ब्याकअप होइन। अर्को फाइल छान्नुहोस्।';

  @override
  String get backupTooNew =>
      'यो ब्याकअप नयाँ संस्करणबाट आएको हो। पहिले CaloLens अपडेट गर्नुहोस्।';

  @override
  String get backupWrongPassphrase => 'पासफ्रेज गलत छ, वा फाइल फेरबदल भएको छ।';

  @override
  String get backupDamaged => 'ब्याकअप बिग्रिएको छ। केही पनि बदलिएको छैन।';

  @override
  String get summaries => 'सारांश';

  @override
  String get aiSummaries => 'AI सारांश';

  @override
  String get aiSummariesNote =>
      'तपाईंले पक्का गरेका संख्याबाट तपाईंको AI सेवाले लेखेको';

  @override
  String get summaryLanguage => 'सारांशको भाषा';

  @override
  String get foodISeeMost => 'म सबैभन्दा धेरै खाने खानेकुरा';

  @override
  String get southIndian => 'दक्षिण भारतीय';

  @override
  String get northIndian => 'उत्तर भारतीय';

  @override
  String get privacyAndNumbers => 'गोपनीयता र संख्या';

  @override
  String get hideNumbers => 'संख्या लुकाउनुहोस्';

  @override
  String get hideNumbersNote => 'क्यालोरी नहेरी आफूले खाएको कुरा लेख्नुहोस्';

  @override
  String get keepPhotos => 'खानाका फोटो राख्नुहोस्';

  @override
  String get keepPhotosNote => 'यही फोनमा मात्र। हरेक फोटो मेटाउन सकिन्छ।';

  @override
  String get barcodeLookup => 'प्याकेटका खानेकुरा अनलाइन खोज्नुहोस्';

  @override
  String get barcodeLookupNote =>
      'बारकोड नम्बर, वा तपाईंले खोज्ने शब्द, Open Food Facts मा पठाउँछ';

  @override
  String get dataTitle => 'डेटा';

  @override
  String get aiActivity => 'AI लाई के पठाइयो';

  @override
  String get privacyIntro =>
      'यो सूची तपाईंको फोनमै रहन्छ। यसमा फोटो र रेकर्डिङ राखिँदैनन्।';

  @override
  String get nothingSent => 'सूची खाली छ।';

  @override
  String requests(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count अनुरोध',
      one: '$count अनुरोध',
    );
    return '$_temp0';
  }

  @override
  String get latestRequests => 'पछिल्ला अनुरोध';

  @override
  String get failed => 'असफल';

  @override
  String get kindPhoto => 'खानाको फोटो';

  @override
  String get kindText => 'टाइप गरेको वा बोलेको कुरा';

  @override
  String get kindDecide => 'खानाबारे प्रश्न';

  @override
  String get kindSummary => 'सारांशका लागि खानाका संख्या';

  @override
  String get kindSpeech => 'आवाजको रेकर्डिङ';

  @override
  String get kindVoice => 'पढेर सुनाउन सारांशको टेक्स्ट';

  @override
  String get kindEstimate => 'खानेकुराको नाम';

  @override
  String get deleteHistory => 'यो इतिहास मेटाउनुहोस्';

  @override
  String get deleteHistoryBody =>
      'यो मेटाउँदा AI सेवाले राखेको हुन सक्ने कुरा मेटिँदैन।';

  @override
  String get sourcesTitle => 'डेटा र लाइसेन्स';

  @override
  String get usdaBody =>
      'धेरै आधारभूत खानेकुराको डेटा अमेरिकाको कृषि विभाग (USDA) बाट आएको हो। यो डेटा सार्वजनिक डोमेन (CC0) मा छ। USDA ले यो एपको समर्थन गर्दैन।';

  @override
  String get recipesTitle => 'CaloLens का रेसिपी';

  @override
  String get recipesBody =>
      'भारतीय परिकारको हिसाब हाम्रै रेसिपी र USDA तथा बेलायतको डेटाका सामग्रीबाट गरिएको हो। यी पहिलो मस्यौदा हुन्, अहिलेसम्म कसैले तौलेर जाँचेको छैन। तपाईंको पकाउने तरिका धेरै फरक हुन सक्छ, खास गरी तेलमा।';

  @override
  String get offBody =>
      'प्याकेटका खानेकुरा Open Food Facts र त्यसका स्वयंसेवकबाट, Open Database License (ODbL) अन्तर्गत आएका हुन्। यी अरू खानेकुराभन्दा छुट्टै राखिन्छन्।';

  @override
  String get rangesTitle => 'क्यालोरीको दायराबारे';

  @override
  String get rangesBody =>
      'खाना जाँच्दा देखिने दायरा हामीले मानेको अन्दाज हो, नापेर निकालिएको त्रुटि होइन: तौलेको खानेकुरामा करिब 10%, घरायसी नापमा 20%, टाइप गरेको वा बोलेको मात्रामा 25% र फोटोमा 35%।';

  @override
  String databaseVersion(String version) {
    return 'खानेकुराको डेटाबेस $version';
  }

  @override
  String get softwareLicences => 'सफ्टवेयर लाइसेन्स';

  @override
  String get legalese => 'AGPL-3.0 लाइसेन्सअन्तर्गतको स्वतन्त्र सफ्टवेयर।';

  @override
  String get welcomeBody =>
      'भारतीय र अरू खानाको क्यालोरी, यही फोनमा इन्क्रिप्ट गरेर। न खाता चाहिन्छ, न CaloLens को सर्भर छ।';

  @override
  String get quickMatch => 'छिटो पहिचान';

  @override
  String get quickMatchBody =>
      'फोटो हेरेर यही फोनमा परिकार सुझाउँछ, AI सेवा र इन्टरनेटबिनै। सही परिकार र मात्रा तपाईं आफैं छान्नुहुन्छ।';

  @override
  String get quickMatchAskBody =>
      'फाइल Hugging Face बाट आउँछ र तपाईंको फोनमा त्यति नै ठाउँ लिन्छ। तपाईंको डेटा सीमित छ भने Wi-Fi प्रयोग गर्नुहोस्।';

  @override
  String get quickMatchFailed =>
      'डाउनलोड रोकियो। इन्टरनेट जाँच्नुहोस्, अनि जहाँ रोकिएको थियो त्यहीँबाट जारी राख्नुहोस्।';

  @override
  String quickMatchRemove(int mb) {
    return 'हटाउनुहोस् ($mb MB)';
  }

  @override
  String get quickMatchUse => 'यही फोनमा सुझाव लिनुहोस्';

  @override
  String get quickMatchPick => 'यो कुन चाहिँ हो?';

  @override
  String get quickMatchBroken =>
      'यो फोनमा छिटो पहिचान चलेन। बरु खानेकुरा खोज्नुहोस्।';

  @override
  String get textSource =>
      'पोषण तालिका PaddlePaddle को PP-OCRv6 ले पढिन्छ, Apache 2.0 लाइसेन्सअन्तर्गत। CaloLens ले यसलाई फोनका लागि रूपान्तरण गरेको हो।';

  @override
  String get quickMatchSource =>
      'फोटोका सुझावमा Google को SigLIP 2 प्रयोग हुन्छ, जसलाई litert-community ले फोनका लागि रूपान्तरण गरेको हो। यो Apache 2.0 लाइसेन्सअन्तर्गत छ।';

  @override
  String downloaded(int percent, int mb) {
    return '$mb MB को $percent%';
  }

  @override
  String get startFailedTitle => 'तपाईंको डायरी खुलेन';

  @override
  String get startFailed =>
      'एपको डेटा खोल्दा केही गडबड भयो। तपाईंको डायरीमा केही बदलिएको छैन।';

  @override
  String get startKeyLost =>
      'तपाईंको डायरी खोल्ने कुञ्जी भेटिएन वा मिलेन। कहिलेकाहीँ फोन रिस्टार्ट गर्दा ठिक हुन्छ। तपाईंको डायरीको फाइलमा केही बदलिएको छैन।';

  @override
  String get startOver => 'नयाँ डायरी सुरु गर्नुहोस्';

  @override
  String get startOverTitle => 'नयाँ डायरी सुरु गर्ने?';

  @override
  String get startOverBody =>
      'पुरानो डायरी मेटाइँदैन, छुट्टै राखिन्छ, तर एपले अब त्यो पढ्न सक्दैन। तपाईंसँग ब्याकअप फाइल छ भने त्यसलाई नयाँ डायरीमा फिर्ता ल्याउन सक्नुहुन्छ।';

  @override
  String get addAgain => 'फेरि थप्नुहोस्';

  @override
  String addedMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count वटा खानेकुरा थपियो',
      one: '$count वटा खानेकुरा थपियो',
    );
    return '$_temp0';
  }

  @override
  String addTo(String slot) {
    return '$slotमा थप्नुहोस्';
  }

  @override
  String chosen(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count वटा खानेकुरा',
      one: '$count वटा खानेकुरा',
    );
    return '$_temp0';
  }

  @override
  String lessOf(String food) {
    return '$food घटाउनुहोस्';
  }

  @override
  String moreOf(String food) {
    return '$food बढाउनुहोस्';
  }

  @override
  String quickAdd(String food) {
    return '$food थप्नुहोस्';
  }

  @override
  String quickRemove(String food) {
    return '$food निकाल्नुहोस्';
  }

  @override
  String get chooseDay => 'दिन छान्नुहोस्';

  @override
  String dayLogged(String day) {
    return '$day, केही लेखिएको छ';
  }

  @override
  String get setGoalNote => 'हरेक दिन कस्तो रह्यो, तुलना गर्नुहोस्';

  @override
  String get tryExample => 'यीमध्ये एउटा भनेर हेर्नुहोस्';

  @override
  String get example1 => '2 वटा इडली र साम्बर';

  @override
  String get example2 => 'दाल र 2 वटा रोटी';

  @override
  String get example3 => '1 प्लेट चिकेन बिरयानी';

  @override
  String get log => 'लेख्नुहोस्';

  @override
  String ofGrams(String grams) {
    return '$grams g मध्ये';
  }

  @override
  String get eatenToday => 'kcal आज खाइयो';

  @override
  String get eatenThen => 'kcal खाइयो';

  @override
  String kcalLeft(String kcal) {
    return '$kcal kcal बाँकी';
  }

  @override
  String kcalOver(String kcal) {
    return '$kcal kcal बढी';
  }

  @override
  String goalOf(String kcal) {
    return 'लक्ष्य $kcal';
  }

  @override
  String get offlineChoice => 'यही फोनमा मात्र';

  @override
  String get offlineChoiceNote =>
      'केही पठाइँदैन। टाइप गर्नुहोस्, खोज्नुहोस् वा स्क्यान गर्नुहोस्';

  @override
  String get aiOff => 'AI बन्द छ';

  @override
  String nowInUse(String provider) {
    return '$provider प्रयोगमा छ';
  }

  @override
  String whatItGets(String provider) {
    return '$provider ले के पाउँछ';
  }

  @override
  String get whatServerGets => 'तपाईंको सर्भरले के पाउँछ';

  @override
  String get yourKey => 'तपाईंको कुञ्जी';

  @override
  String get yourServer => 'तपाईंको सर्भर';

  @override
  String get paste => 'पेस्ट गर्नुहोस्';

  @override
  String get nothingToPaste =>
      'पेस्ट गर्न केही छैन। पहिले आफ्नो कुञ्जी कपी गर्नुहोस्।';

  @override
  String get showKey => 'कुञ्जी देखाउनुहोस्';

  @override
  String get hideKey => 'कुञ्जी लुकाउनुहोस्';

  @override
  String get modelName => 'मोडेलको नाम';

  @override
  String get modelNameHelp =>
      'आफ्नो सर्भरको सूचीबाट छान्न यहाँ खाली छोड्नुहोस्';

  @override
  String get checkAndSave => 'जाँचेर सेभ गर्नुहोस्';

  @override
  String get tickBoth => 'अगाडि बढ्न दुवै बाकसमा चिन्ह लगाउनुहोस्';

  @override
  String get startDiary => 'मेरो डायरी सुरु गर्नुहोस्';

  @override
  String get quickMatchOffer => 'फोटोबाट परिकार, इन्टरनेटबिनै';

  @override
  String get quickMatchOn => 'तयार छ, इन्टरनेटबिनै चल्छ';

  @override
  String get quickMatchStopped => 'पूरा भएको छैन';

  @override
  String downloadSize(int mb) {
    return '$mb MB डाउनलोड गर्नुहोस्';
  }

  @override
  String get continueDownload => 'डाउनलोड जारी राख्नुहोस्';

  @override
  String get quickMatchRemoveTitle => 'छिटो पहिचान हटाउने?';

  @override
  String quickMatchRemoveBody(int mb) {
    return 'फेरि प्रयोग गर्न $mb MB फेरि डाउनलोड गर्नुपर्छ।';
  }

  @override
  String get whatDidYouEat => 'तपाईंले के खानुभयो?';

  @override
  String get typeHint => 'वा टाइप गर्नुहोस्, जस्तै 3 वटा डोसा र चटनी';

  @override
  String get speakReady => 'ट्याप गरेर बोल्नुहोस्';

  @override
  String get speakReadyNote => 'के खानुभयो, आफ्नै भाषामा भन्नुहोस्';

  @override
  String secondsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count सेकेन्ड बाँकी',
      one: '$count सेकेन्ड बाँकी',
    );
    return '$_temp0';
  }

  @override
  String get writingDown => 'लेख्दै छ';

  @override
  String get speakInstead => 'बरु बोल्नुहोस्';

  @override
  String get speakSetUp => 'आफ्नो खाना बोलेर भन्नुहोस्';

  @override
  String get speakAgain => 'फेरि बोल्नुहोस्';

  @override
  String get noMicrophone => 'माइक्रोफोन बन्द छ';

  @override
  String get photoTipTitle => 'पूरै प्लेट फोटोमा अटाउनुहोस्';

  @override
  String get photoLoading => 'तयार गर्दै';

  @override
  String get otherPhoto => 'अर्को फोटो छान्नुहोस्';

  @override
  String get newPhoto => 'नयाँ फोटो खिच्नुहोस्';

  @override
  String get photoReaders => 'तपाईंको फोटो कसले हेर्ने?';

  @override
  String get photoAi => 'AI सेवा';

  @override
  String get photoAiNote =>
      'हरेक खानेकुरा र त्यसको मात्रा पत्ता लगाउँछ। तपाईंकै कुञ्जी चाहिन्छ।';

  @override
  String get searchTheFood => 'खानेकुरा खोज्नुहोस्';

  @override
  String get noneOfThese => 'यीमध्ये कुनै होइन? खोज्नुहोस्';

  @override
  String get noFoodTitle => 'कुनै खानेकुरा भेटिएन';

  @override
  String get cameraClosed => 'क्यामेरा खुलेन';

  @override
  String get lookingUp => 'खोज्दै छ';

  @override
  String get chooseAmount => 'मात्रा छान्नुहोस्';

  @override
  String get cameraStarting => 'क्यामेरा खोल्दै';

  @override
  String get scannerDenied =>
      'CaloLens लाई क्यामेरा चलाउने अनुमति छैन। फोनको सेटिङमा गएर अनुमति दिनुहोस्, वा नम्बर टाइप गर्नुहोस्।';

  @override
  String get scannerFailed => 'फेरि प्रयास गर्नुहोस्, वा नम्बर टाइप गर्नुहोस्।';

  @override
  String get lightOn => 'बत्ती बाल्नुहोस्';

  @override
  String get lightOff => 'बत्ती निभाउनुहोस्';

  @override
  String get barcodeDigits => '8 देखि 14 अंक';

  @override
  String get barcodeOffTitle => 'अनलाइन खोज बन्द छ';

  @override
  String get barcodeTurnOn => 'अन गरेर खोज्नुहोस्';

  @override
  String get failedKey => 'कुञ्जीले काम गरेन';

  @override
  String get failedCredit => 'क्रेडिट सकियो';

  @override
  String get failedBusy => 'धेरै अनुरोध भयो';

  @override
  String get failedModel => 'नचिनेको मोडेल';

  @override
  String get failedNetwork => 'इन्टरनेट छैन';

  @override
  String get failedSlow => 'धेरै समय लाग्यो';

  @override
  String get failedSpeech => 'कुनै शब्द सुनिएन';

  @override
  String get failedOther => 'त्यो काम भएन';

  @override
  String quickMatchNote(int mb) {
    return 'AI र इन्टरनेटबिनै यही फोनमा परिकार सुझाउँछ। $mb MB।';
  }

  @override
  String get quickMatchLooking => 'यही फोनमा हेर्दै';

  @override
  String get kcalInMeal => 'kcal यो खानामा';

  @override
  String foodsInMeal(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'वटा खानेकुरा यो खानामा',
      one: 'वटा खानेकुरा यो खानामा',
    );
    return '$_temp0';
  }

  @override
  String get foods => 'खानेकुरा';

  @override
  String get mealNotSaved => 'खाना सेभ भएन';

  @override
  String get changesNotSaved => 'फेरबदल सेभ भएन';

  @override
  String get saveFailed => 'खाना सेभ भएन। फेरि प्रयास गर्नुहोस्।';

  @override
  String fatNote(String level) {
    return 'तेल वा घिउ: $level';
  }

  @override
  String ourGuess(String amount) {
    return 'हाम्रो अन्दाज: $amount';
  }

  @override
  String get otherAmount => 'अर्कै';

  @override
  String get noFoodsLeft => 'यो खाना खाली छ। सेभ गर्न खानेकुरा थप्नुहोस्।';

  @override
  String get searchFood => 'खोज्नुहोस्';

  @override
  String kcalFrom(String foods) {
    return 'kcal, $foods बाट';
  }

  @override
  String leftToday(String kcal) {
    return 'आज $kcal kcal बाँकी';
  }

  @override
  String noSummary(String reason) {
    return 'यस पटक सारांश छैन। $reason';
  }

  @override
  String get stopReading => 'पढ्न रोक्नुहोस्';

  @override
  String get kcalUnit => 'kcal';

  @override
  String get searchAnyLanguage => 'जुनसुकै खानेकुरा, जुनसुकै भाषा';

  @override
  String get searchAnyLanguageBody =>
      'इन्टरनेट नहुँदा पनि खोज्न मिल्छ। एउटा खोजेर हेर्नुहोस्:';

  @override
  String get tryEnglish => 'idli';

  @override
  String get tryMalayalam => 'ചോറ്';

  @override
  String get tryHindi => 'दाल';

  @override
  String get noResultsBody =>
      'कम अक्षर वा अर्को हिज्जे राखेर हेर्नुहोस्। वा एक पटक थप्नुहोस्, अर्को पटक यहीँ भेटिन्छ।';

  @override
  String get dishesNote =>
      'परिकार हाम्रै रेसिपीबाट आएका हुन्, जुन अझै मस्यौदा हुन्। आधारभूत खानेकुरा USDA र बेलायतको डेटाबाट आएका हुन्।';

  @override
  String get tagYours => 'तपाईंको';

  @override
  String editNamed(String food) {
    return '$food सम्पादन गर्नुहोस्';
  }

  @override
  String get chosenFoods => 'छानिएका खानेकुरा';

  @override
  String get showChosen => 'छानिएका खानेकुरा देखाउनुहोस्';

  @override
  String takenOut(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count वटा खानेकुरा निकालियो',
      one: '$count वटा खानेकुरा निकालियो',
    );
    return '$_temp0';
  }

  @override
  String get newFood => 'नयाँ खानेकुरा';

  @override
  String get saveFood => 'खानेकुरा सेभ गर्नुहोस्';

  @override
  String get foodDeleted => 'खानेकुरा मेटाइयो। डायरीमा लेखिएका खाना रहन्छन्।';

  @override
  String get nameNeeded => 'खानेकुराको नाम राख्नुहोस्।';

  @override
  String get kcalNeeded => 'kcal लेख्नुहोस्।';

  @override
  String get energyIn => 'कति मात्राको ऊर्जा';

  @override
  String get hundredGrams => '100 g';

  @override
  String oneOf(String unit) {
    return '1 $unit';
  }

  @override
  String oneWeighs(String unit) {
    return '1 $unitको तौल';
  }

  @override
  String get usualWeight => 'यो सामान्य तौल हो। तपाईंको फरक छ भने बदल्नुहोस्।';

  @override
  String get energyWorkedOut => 'प्रोटिन, कार्ब र चिल्लोबाट हिसाब गरिएको';

  @override
  String kcalTooHigh(String grams, String max) {
    return '$grams g खानेकुरामा बढीमा $max kcal हुन्छ।';
  }

  @override
  String isForOne(String unit) {
    return 'यो 1 $unitको हो';
  }

  @override
  String get macros => 'प्रोटिन, कार्ब र चिल्लो';

  @override
  String get optional => 'ऐच्छिक';

  @override
  String macrosAddUp(String kcal, String typed) {
    return 'यी जोड्दा करिब $kcal kcal हुन्छ, $typed होइन।';
  }

  @override
  String useKcal(String kcal) {
    return '$kcal kcal राख्नुहोस्';
  }

  @override
  String get brandAndMeasure => 'ब्रान्ड र नाप';

  @override
  String get brand => 'ब्रान्ड';

  @override
  String get trendsAverage => 'kcal प्रतिदिन, औसतमा';

  @override
  String get trendsTodayOnly => 'kcal आज अहिलेसम्म';

  @override
  String trendsOneDay(String day) {
    return '$dayको kcal';
  }

  @override
  String nearGoal(String goal) {
    return 'तपाईंको $goal को लक्ष्यको नजिक।';
  }

  @override
  String underGoal(String kcal, String goal) {
    return 'तपाईंको $goal को लक्ष्यभन्दा $kcal kcal कम।';
  }

  @override
  String overGoal(String kcal, String goal) {
    return 'तपाईंको $goal को लक्ष्यभन्दा $kcal kcal बढी।';
  }

  @override
  String betweenDays(String low, String high) {
    return 'दिनअनुसार $low देखि $high kcal सम्म।';
  }

  @override
  String get averageSoon => 'पहिलो पूरा दिन सकिएपछि तपाईंको औसत देखिन्छ।';

  @override
  String fromFullDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count पूरा दिनको हिसाबबाट।',
      one: '$count पूरा दिनको हिसाबबाट।',
    );
    return '$_temp0';
  }

  @override
  String get todayLater => 'आजको दिन सकिएपछि मात्र गनिन्छ।';

  @override
  String factsSoon(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'के कुरा खास देखिन्छ, हेर्न अझै $count दिन लेख्नुहोस्।',
      one: 'के कुरा खास देखिन्छ, हेर्न अझै $count दिन लेख्नुहोस्।',
    );
    return '$_temp0';
  }

  @override
  String factTarget(int hit, int days) {
    return '$days मध्ये $hit दिन लक्ष्यमा';
  }

  @override
  String factTargetNote(String goal) {
    return '$goal को 10% भित्र';
  }

  @override
  String factMore(String kcal) {
    return 'दिनमा $kcal kcal बढी';
  }

  @override
  String factLess(String kcal) {
    return 'दिनमा $kcal kcal कम';
  }

  @override
  String factThanBefore(int count) {
    return 'त्यसअघिका $count दिनको तुलनामा';
  }

  @override
  String get factSame => 'ऊर्जा लगभग उत्तिकै';

  @override
  String factAsBefore(int count) {
    return 'त्यसअघिका $count दिनको तुलनामा';
  }

  @override
  String factWeekendMore(String kcal) {
    return 'सप्ताहन्तमा $kcal kcal बढी';
  }

  @override
  String factWeekendLess(String kcal) {
    return 'सप्ताहन्तमा $kcal kcal कम';
  }

  @override
  String get factWeekendNote => 'हप्ताका अरू दिनको तुलनामा';

  @override
  String factHighest(String day) {
    return 'सबैभन्दा बढी: $day';
  }

  @override
  String get factHighestToday => 'सबैभन्दा बढी आज';

  @override
  String factProtein(String grams) {
    return 'प्रोटिन दिनको $grams g';
  }

  @override
  String factProteinShort(String grams) {
    return '$grams g पुगेन';
  }

  @override
  String get factProteinNear => 'तपाईंको लक्ष्यको नजिक';

  @override
  String get factProteinReached => 'लक्ष्य पुग्यो';

  @override
  String get touchBar => 'कुनै दिन हेर्न त्यसको बार छुनुहोस्';

  @override
  String get notLogged => 'लेखिएको छैन';

  @override
  String get todaySoFar => 'आज अहिलेसम्म';

  @override
  String get goalWord => 'लक्ष्य';

  @override
  String get averageWord => 'औसत';

  @override
  String openDay(String day) {
    return '$day खोल्नुहोस्';
  }

  @override
  String barsWords(int days, String said, int empty) {
    String _temp0 = intl.Intl.pluralLogic(
      empty,
      locale: localeName,
      other: '$empty दिन केही लेखिएको छैन।',
      one: '$empty दिन केही लेखिएको छैन।',
      zero: 'हरेक दिन केही लेखिएको छ।',
    );
    return '$days दिनको बार चार्ट। $said। $_temp0';
  }

  @override
  String get averageDay => 'औसत दिन';

  @override
  String get macroShare =>
      'हरेक कार्ड तपाईंको ऊर्जामा त्यसको हिस्साअनुसार भरिन्छ।';

  @override
  String daysWithMeals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'दिन खाना लेखियो',
      one: 'दिन खाना लेखियो',
    );
    return '$_temp0';
  }

  @override
  String ofLastDays(int count) {
    return 'पछिल्ला $count दिनमध्ये।';
  }

  @override
  String factInARow(int count) {
    return 'लगातार $count दिन लेखियो';
  }

  @override
  String get upToToday => 'आजसम्म';

  @override
  String get upToYesterday => 'हिजोसम्म';

  @override
  String factMost(String meal) {
    return 'सबैभन्दा धेरै पटक लेखिएको: $meal';
  }

  @override
  String onDays(int count) {
    return '$count दिन';
  }

  @override
  String mealCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count छाक खाना',
      one: '$count छाक खाना',
    );
    return '$_temp0';
  }

  @override
  String get trendsEmptyTitle => 'आफ्नो हप्तालाई चिन्नुहोस्';

  @override
  String get lookBack => 'अझ अघिका दिन हेर्नुहोस्, वा खाना लेख्नुहोस्।';

  @override
  String get highestWord => 'सबैभन्दा बढी भएको दिन';

  @override
  String get logMeal => 'खाना लेख्नुहोस्';

  @override
  String nothingInDays(int count) {
    return 'पछिल्ला $count दिनमा केही छैन';
  }

  @override
  String showDays(int count) {
    return '$count दिन देखाउनुहोस्';
  }

  @override
  String get trendsFailed =>
      'तपाईंका दिनहरू लोड भएनन्। तपाईंको डायरीमा केही बदलिएको छैन।';

  @override
  String get weightFailed => 'तपाईंको तौल लोड भएन।';

  @override
  String get weightFirst => 'आफ्नो तौल थप्नुहोस्';

  @override
  String get weightFirstNote => 'समयसँगै कसरी बदलिन्छ, हेर्नुहोस्';

  @override
  String weightLess(String weight, String day) {
    return '$dayको भन्दा $weight कम';
  }

  @override
  String weightMore(String weight, String day) {
    return '$dayको भन्दा $weight बढी';
  }

  @override
  String weightSame(String day) {
    return 'लगभग $dayको जत्तिकै';
  }

  @override
  String get weightNow => 'आजको तौल';

  @override
  String get weightChangeToday => 'आजको तौल बदल्नुहोस्';

  @override
  String get weightSaved => 'तौल सेभ भयो';

  @override
  String get weightDeleted => 'तौल मेटाइयो';

  @override
  String weightDelete(String day) {
    return '$dayको तौल मेटाउनुहोस्';
  }

  @override
  String weightWords(int count, String low, String high) {
    return 'तपाईंको तौलको लाइन चार्ट। $low देखि $high सम्मका $count विवरण।';
  }

  @override
  String get goalNotSet => 'अझै राखिएको छैन';

  @override
  String get goalIs => 'मेरो दैनिक लक्ष्य, kcal मा';

  @override
  String get goalExample => 'एउटा उदाहरण, kcal प्रतिदिन';

  @override
  String get goalExampleNote => 'तल आफ्नो उमेर, उचाइ र तौल राख्नुहोस्।';

  @override
  String get goalExampleOwn => 'आफूले चाहेको संख्या राख्नुहोस्।';

  @override
  String get goalOwnNote => 'यो संख्या तपाईं आफैंले छान्नुभएको हो।';

  @override
  String get goalSplit =>
      'सन्तुलित दिन: ऊर्जाको 20% प्रोटिनबाट, 50% कार्बबाट, 30% चिल्लोबाट।';

  @override
  String get forAdults => 'यो क्याल्कुलेटर वयस्कका लागि हो';

  @override
  String get aboutMe => 'मेरो बारेमा';

  @override
  String get unitYears => 'वर्ष';

  @override
  String get unitKcal => 'kcal प्रतिदिन';

  @override
  String unitHeight(String feet, String inches) {
    return 'cm ($feet ft $inches in)';
  }

  @override
  String get typeYours => 'आफ्नो यहाँ राख्नुहोस्।';

  @override
  String typeBetween(String min, String max) {
    return '$min देखि $max सम्मको संख्या राख्नुहोस्।';
  }

  @override
  String get aimLose => 'घटाउने';

  @override
  String get aimKeep => 'उत्तिकै';

  @override
  String get aimGain => 'बढाउने';

  @override
  String goalSaved(String kcal) {
    return 'तपाईंको लक्ष्य दिनको $kcal kcal हो';
  }

  @override
  String get removeGoal => 'लक्ष्य हटाउनुहोस्';

  @override
  String get goalRemoved => 'लक्ष्य हटाइयो';

  @override
  String get backupNote =>
      'डायरीलाई फाइलमा सेभ गर्नुहोस्, वा फिर्ता ल्याउनुहोस्';

  @override
  String get backupSave => 'सेभ गर्नुहोस्';

  @override
  String get backupRestore => 'फिर्ता ल्याउनुहोस्';

  @override
  String get backupHolds => 'फाइलमा हुने';

  @override
  String get backupHoldsList => 'डायरी र खानेकुरा\nलक्ष्य र तौल\nसेटिङ';

  @override
  String get backupLeavesOut => 'फाइलमा नहुने';

  @override
  String get backupLeavesOutList => 'API कुञ्जी\nAI को इतिहास';

  @override
  String get restoreIntro =>
      'ब्याकअपलाई तपाईंको डायरीमा थप्छ। केही पनि मेटिँदैन।';

  @override
  String get restoreAdds => 'थपिने';

  @override
  String get restoreAddsList => 'खाना र खानेकुरा\nलक्ष्य र तौल';

  @override
  String get restoreKeeps => 'उस्तै रहने';

  @override
  String get restoreKeepsList =>
      'तपाईंका नयाँ खाना\nतपाईंका API कुञ्जी\nतपाईंका फोटो';

  @override
  String get chooseBackup => 'फाइल छान्नुहोस्';

  @override
  String get chooseOtherBackup => 'अर्को फाइल छान्न ट्याप गर्नुहोस्';

  @override
  String get passphraseRepeat =>
      'दोस्रो पटक टाइप गर्नुहोस्, वा जाँच्न आँखाको चिन्हमा ट्याप गर्नुहोस्।';

  @override
  String passphraseHint(int count) {
    return '$count वा त्योभन्दा बढी अक्षर। छोटो वाक्य राम्रो हुन्छ।';
  }

  @override
  String passphraseLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'अझै $count अक्षर',
      one: 'अझै $count अक्षर',
    );
    return '$_temp0';
  }

  @override
  String get passphraseGood => 'लम्बाइ पुग्यो। जति लामो, उति सुरक्षित।';

  @override
  String get backupLocking => 'ताला लगाउँदै';

  @override
  String get backupOpening => 'खोल्दै';

  @override
  String get backupIs => 'तपाईंको ब्याकअप';

  @override
  String get backupSavedWord => 'सेभ भयो';

  @override
  String backupSavedNote(String file) {
    return '$file\nफाइल र त्यसको पासफ्रेज दुईवटा सुरक्षित ठाउँमा राख्नुहोस्।';
  }

  @override
  String mealsRestored(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'छाक खाना फिर्ता आयो',
      one: 'छाक खाना फिर्ता आयो',
    );
    return '$_temp0';
  }

  @override
  String get backupNothingNew =>
      'यो ब्याकअपका सबै खाना र खानेकुरा तपाईंको डायरीमा पहिल्यै थिए।';

  @override
  String backupUpToDate(int foods) {
    String _temp0 = intl.Intl.pluralLogic(
      foods,
      locale: localeName,
      other: ', तपाईंका आफ्नै $foods वटा खानेकुरासहित',
      one: ', तपाईंको आफ्नै $foods वटा खानेकुरासहित',
      zero: '',
    );
    return 'तपाईंको डायरी अपडेट भइसकेको छ$_temp0।';
  }

  @override
  String get aiSummariesOffline => 'कसले लेख्ने भनेर छानेपछि सुरु हुन्छ';

  @override
  String get foodISeeMostNote => 'खोज्दा यी परिकार पहिले देखिन्छन्।';

  @override
  String get aiActivityNote =>
      'हरेक अनुरोध, अनि Sarvam AI का लागि अनुमानित खर्च';

  @override
  String get requestsSoFar => 'यो सूचीमा AI अनुरोध';

  @override
  String get costSoFar => 'यी अनुरोधको अनुमानित खर्च';

  @override
  String rupees(String amount) {
    return '₹$amount';
  }

  @override
  String get costNote =>
      'Sarvam को मात्र, करबाहेक, यसको डिसेम्बर 2026 को मूल्यअनुसार। वास्तविक खर्च तपाईंको Sarvam खातामा देखिन्छ।';

  @override
  String get showOlder => 'पुराना अनुरोध देखाउनुहोस्';

  @override
  String get historyDeleted => 'इतिहास मेटाइयो';

  @override
  String get historyFailed => 'सूची पढ्न सकिएन।';

  @override
  String get sourcesIntro => 'संख्या कहाँबाट आउँछन्, र कति पक्का छन्।';

  @override
  String get barcodeFoundNote => 'भेटियो। मात्रा छान्न ट्याप गर्नुहोस्।';

  @override
  String goalMacros(String protein, String carbs, String fat) {
    return 'प्रोटिन $protein g, कार्ब $carbs g, चिल्लो $fat g';
  }

  @override
  String quickMatchAskTitle(int mb) {
    return '$mb MB डाउनलोड गर्ने?';
  }

  @override
  String get download => 'डाउनलोड गर्नुहोस्';

  @override
  String get openingDiary => 'तपाईंको डायरी खोल्दै';

  @override
  String get startFailedAgain =>
      'फोन रिस्टार्ट गरेर फेरि प्रयास गर्नुहोस्। तपाईंको डायरीको फाइलमा केही बदलिएको छैन।';

  @override
  String get foodGone => 'यो खानेकुरा अब तपाईंको फोनमा छैन।';

  @override
  String get goBack => 'पछाडि जानुहोस्';

  @override
  String get checkServerAndUse => 'सर्भर जाँचेर प्रयोग गर्नुहोस्';

  @override
  String get checkingServer => 'सर्भर जाँच्दै';

  @override
  String get serverKeyStored =>
      'तपाईंको सर्भरले मागेमा मात्र। यो फोनको सुरक्षित भण्डारमा राखिन्छ।';

  @override
  String get removeServer => 'यो सर्भर हटाउनुहोस्';

  @override
  String get serverRemoved => 'यो फोनबाट सर्भर हटाइयो';

  @override
  String get adultConfirmed => 'तपाईंको उमेर 18 वर्ष वा त्योभन्दा बढी छ';

  @override
  String consented(String provider) {
    return 'तपाईंले यो डेटा $provider लाई पठाउन सहमति दिनुभयो';
  }

  @override
  String get quickMatchDamaged => 'फाइल बिग्रिएर आयो। फेरि डाउनलोड गर्नुहोस्।';

  @override
  String quickMatchFull(int mb) {
    return 'यो फोनमा ठाउँ निकै कम छ। $mb MB खाली गर्नुहोस्, अनि जारी राख्नुहोस्।';
  }

  @override
  String get cancelDownload => 'डाउनलोड रद्द गर्नुहोस्';

  @override
  String get restoreKeepsSettings => 'तपाईंको सेटिङ';

  @override
  String get goalNotSaved => 'लक्ष्य सेभ भएन';

  @override
  String goalSavedWeight(String kcal, String weight) {
    return 'तपाईंको लक्ष्य दिनको $kcal kcal हो। तौल सेभ भयो: $weight।';
  }

  @override
  String get todayWord => 'आज';

  @override
  String barsOnly(String day) {
    return '$dayको मात्र लेखिएको छ';
  }

  @override
  String barsOneFull(String day) {
    return 'पूरा दिन $day मात्र हो';
  }

  @override
  String barsEnds(String high, String low) {
    return 'सबैभन्दा बढी $high, सबैभन्दा कम $low';
  }

  @override
  String get barsSame => 'हरेक पूरा दिन उत्तिकै';

  @override
  String barsMeals(int low, int high) {
    return 'दिनमा $low देखि $high छाक खाना';
  }

  @override
  String barsMealsSame(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count छाक खाना',
      one: '$count छाक खाना',
    );
    return 'दिनमा $_temp0';
  }

  @override
  String get weightAboveZero => '0 g भन्दा बढी तौल लेख्नुहोस्।';

  @override
  String get foodNotSaved => 'खानेकुरा सेभ भएन';

  @override
  String get searching => 'खोज्दै';

  @override
  String foodsFound(int count, String query) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count वटा खानेकुरा',
      one: '$count वटा खानेकुरा',
    );
    return '“$query” का लागि $_temp0';
  }

  @override
  String saveMealOpen(int count) {
    return 'खाना सेभ गर्नुहोस्, $count वटा जाँच्न बाँकी';
  }

  @override
  String get deleteMeal => 'खाना मेटाउनुहोस्';

  @override
  String get savedMealEmpty =>
      'यो खाना खाली छ। खानेकुरा थप्नुहोस् वा यसलाई मेटाउनुहोस्।';

  @override
  String get whichMeal => 'यो कुन बेलाको खाना हो?';

  @override
  String get micFailedTitle => 'माइक्रोफोन सुरु भएन';

  @override
  String get micStarting => 'एकछिन';

  @override
  String get micStartingNote => 'माइक्रोफोन सुरु गर्दै';

  @override
  String get recordingLost =>
      'रेकर्डिङ प्रयोग गर्न सकिएन। फेरि प्रयास गर्नुहोस्, वा आफ्नो खाना टाइप गर्नुहोस्।';

  @override
  String get speakMore => 'बोलेर थप्नुहोस्';

  @override
  String get openPhoneSettings => 'फोनको सेटिङ खोल्नुहोस्';

  @override
  String get noCamera => 'क्यामेरा बन्द छ';

  @override
  String get cameraDenied =>
      'CaloLens लाई क्यामेरा चलाउने अनुमति छैन। फोनको सेटिङमा गएर अनुमति दिनुहोस्, वा ग्यालरीबाट फोटो छान्नुहोस्।';

  @override
  String get galleryClosed => 'ग्यालरी खुलेन';

  @override
  String get galleryFailed => 'फेरि प्रयास गर्नुहोस्, वा फोटो खिच्नुहोस्।';

  @override
  String get photoStays => 'यही फोनमा हेरियो। केही पनि पठाइँदैन।';

  @override
  String get appFailed => 'एपमा केही गडबड भयो। फेरि प्रयास गर्नुहोस्।';

  @override
  String photoAsk(String provider) {
    return 'बरु $provider लाई सोध्नुहोस्';
  }

  @override
  String dayEmpty(String day) {
    return '$day, केही लेखिएको छैन';
  }

  @override
  String dayKcal(String day, String kcal) {
    return '$day, $kcal kcal';
  }

  @override
  String dayKcalOf(String day, String kcal, String goal) {
    return '$day, $goal मध्ये $kcal kcal';
  }

  @override
  String get whatDidYouEatYesterday => 'तपाईंले हिजो के खानुभयो?';

  @override
  String whatDidYouEatOn(String day) {
    return 'तपाईंले $day के खानुभयो?';
  }

  @override
  String foodChanged(String food) {
    return '$food बदलियो';
  }

  @override
  String triedTimes(int count) {
    return '$count पटक प्रयास गरियो।';
  }

  @override
  String get serverNeedsKey => 'तपाईंको सर्भरले कुञ्जी माग्छ। यहाँ लेख्नुहोस्।';

  @override
  String get noServerHere =>
      'यो ठेगानामा कुनै AI सेवा छैन। ठेगाना प्रायः /v1 मा टुङ्गिन्छ।';

  @override
  String setupNotSaved(String provider) {
    return '$provider ले काम गर्छ, तर यो फोनले तपाईंको सेटअप सेभ गर्न सकेन। फेरि प्रयास गर्नुहोस्।';
  }

  @override
  String get aiNotOpened => 'तपाईंको AI सेटिङ खुलेन।';

  @override
  String get keyNotRemoved => 'कुञ्जी हटाइएन।';

  @override
  String get serverNotRemoved => 'सर्भर हटाइएन।';

  @override
  String get setupNotRestored => 'फिर्ता आएन। फेरि सेटअप गर्नुहोस्।';

  @override
  String get backupSaveFailed =>
      'ब्याकअप सेभ भएन। फेरि प्रयास गर्नुहोस्, वा अर्को ठाउँ छान्नुहोस्।';

  @override
  String get backupReadFailed => 'फाइल पढ्न सकिएन। फेरि छान्नुहोस्।';

  @override
  String get backupRestoreFailed =>
      'ब्याकअप फिर्ता आएन। केही पनि बदलिएको छैन। फेरि प्रयास गर्नुहोस्।';

  @override
  String get backupSaved => 'ब्याकअप सेभ भयो';

  @override
  String get backupNotSaved => 'ब्याकअप सेभ भएन';

  @override
  String get backupRestored => 'ब्याकअप फिर्ता आयो';

  @override
  String get backupNotRestored => 'ब्याकअप फिर्ता आएन';

  @override
  String get openAgain => 'खोल्नुहोस्';

  @override
  String get shortcutsFailed => 'तपाईंका मनपर्ने र हालैका खानेकुरा लोड भएनन्।';

  @override
  String foodsNotAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count वटा खानेकुरा थपिएनन्',
      one: '$count वटा खानेकुरा थपिएन',
    );
    return '$_temp0';
  }

  @override
  String get checkEstimate => 'अनुमान जाँच्नुहोस्';

  @override
  String withProtein(String protein) {
    return 'प्रोटिन $protein g';
  }

  @override
  String get mealChanged => 'खाना बदलियो';

  @override
  String get micLeftTitle => 'रेकर्डिङ रोकियो';

  @override
  String get micLeft =>
      'एपबाट बाहिर निस्कँदा वा स्क्रिन निभ्दा रेकर्डिङ रोकिन्छ। केही पनि पठाइएन।';

  @override
  String get setupLeft => 'सेटअप सेभ भएन';

  @override
  String get photosTitle => 'खानाका फोटो';

  @override
  String get photosNote => 'तपाईंले फोटो खिचेका सबै खाना';

  @override
  String get photosEmpty => 'अझै कुनै फोटो छैन';

  @override
  String get photosEmptyBody =>
      'फोटो खिचेर खाना लेख्नुहोस्, अनि पछि यहीँ हेर्न सक्नुहुन्छ।';

  @override
  String get photosOff => 'फोटो राखिँदैनन्';

  @override
  String get photosOffBody =>
      'यो अन गर्नुहोस्, अनि तपाईंले लेखेको हरेक खानाको फोटो यही फोनमा रहन्छ।';

  @override
  String get photosFailed => 'तपाईंका फोटो पढ्न सकिएन।';

  @override
  String get photosWhere =>
      'तपाईंका फोटो यही फोनमा मात्र छन्। चाहनुभयो भने ब्याकअपमा यी पनि लैजान सकिन्छ।';

  @override
  String get photosDeleteAll => 'सबै फोटो मेटाउनुहोस्';

  @override
  String get photosDeleteAllTitle => 'खानाका सबै फोटो मेटाउने?';

  @override
  String get photosDeleteAllBody =>
      'तपाईंका खाना र तिनको क्यालोरी रहन्छन्। फोटो भने फिर्ता ल्याउन सकिँदैन।';

  @override
  String get photosDeleted => 'सबै फोटो मेटाइए';

  @override
  String get photosNotDeleted => 'फोटोहरू मेटाइएनन्। फेरि प्रयास गर्नुहोस्।';

  @override
  String get photoDelete => 'फोटो मेटाउनुहोस्';

  @override
  String get photoDeleted => 'फोटो मेटाइयो';

  @override
  String get photoNotDeleted => 'फोटो मेटाइएन। फेरि प्रयास गर्नुहोस्।';

  @override
  String get photoKept => 'फोटो सेभ भयो';

  @override
  String get photoKeptNote => 'आफ्ना खानाका सबै फोटो हेर्नुहोस्';

  @override
  String get photoOpen => 'तपाईंको खानाको फोटो, खोल्नुहोस्';

  @override
  String photoOf(int n, int count) {
    return '$count मध्ये फोटो $n';
  }

  @override
  String get engineTitle => 'इन्जिन';

  @override
  String get engineQuestion => 'कसले के गर्ने?';

  @override
  String get engineIntro =>
      'CaloLens को आफ्नै सर्भर वा आफ्नै AI छैन। यो तपाईंको खाताबाट, तपाईंले छानेका AI सेवासँग चल्छ, र हरेक काम फरक सेवालाई दिन सकिन्छ।';

  @override
  String get readAgain => 'पढेर सहमति दिनुहोस्';

  @override
  String get setupTitle => 'तपाईंका कुञ्जीका लागि सुझाव';

  @override
  String get setupBest => 'सबैभन्दा राम्रो नतिजा';

  @override
  String get setupLow => 'सबैभन्दा कम मूल्य';

  @override
  String get setupOne => 'एउटै कम्पनी मात्र';

  @override
  String get setupOneNote => 'सबै कुरा तपाईंले छानेको कम्पनीमा जान्छ';

  @override
  String setupOnly(String provider) {
    return '$provider मात्र';
  }

  @override
  String get setupOwn => 'तपाईंको आफ्नै छनोट';

  @override
  String setupAll(String provider) {
    return '$provider: सबै काम।';
  }

  @override
  String setupAllBut(String provider, String jobs) {
    return '$provider: $jobs बाहेक सबै।';
  }

  @override
  String setupPart(String provider, String jobs) {
    return '$provider: $jobs।';
  }

  @override
  String setupRest(String provider) {
    return '$provider: बाँकी सबै।';
  }

  @override
  String andJoin(String first, String last) {
    return '$first र $last';
  }

  @override
  String get jobsTitle => 'सबै काम';

  @override
  String get jobsUnderstand => 'खाना बुझ्ने';

  @override
  String get jobsDecide => 'सही खानेकुरा र मात्रा छान्ने';

  @override
  String get jobsTell => 'तपाईंलाई त्यसबारे बताउने';

  @override
  String modelBy(String model, String provider) {
    return '$model, $provider';
  }

  @override
  String get keysTitle => 'तपाईंका कुञ्जी';

  @override
  String get keyReady => 'कुञ्जी सेभ छ';

  @override
  String get googleNote => 'फोटो, बोली र पढेर सुनाउने काम';

  @override
  String get googleData =>
      'Google का सर्तअनुसार यो सेवा पेसागत वा व्यावसायिक प्रयोगका लागि हो, उपभोक्ताका लागि होइन, र वयस्कका लागि मात्र हो। निःशुल्क कुञ्जी प्रयोग गर्दा Google ले आफ्ना उत्पादन सुधार्न तपाईंका फोटो र शब्द प्रयोग गर्न सक्छ, र मानिसहरूले ती पढ्न सक्छन्। बिलिङ अन गरेको छ भने त्यसो गर्दैन। युरोपेली आर्थिक क्षेत्र, स्विट्जरल्यान्ड र बेलायतमा बिलिङ चाहिन्छ। सहमति दिनुअघि सर्तहरू पढ्नुहोस्।';

  @override
  String get readTerms => 'सर्तहरू पढ्नुहोस्';

  @override
  String get whichKey => 'मैले कुन कुञ्जी लिने?';

  @override
  String get whichKeySarvam =>
      'एउटा कुञ्जी: Sarvam AI ले सबै काम गर्छ र यो भारतीय भाषाका लागि बनाइएको हो। हामीले साँच्चिकै खानामा चलाएर हेरेको AI सेवा यही मात्र हो।';

  @override
  String get whichKeyGoogle =>
      'एउटा कुञ्जी: Google ले पनि सबै काम गर्छ र यसमा निःशुल्क प्लान छ। निःशुल्क कुञ्जी प्रयोग गर्दा तपाईंले पठाएको कुरा Google ले प्रयोग गर्न सक्छ र मानिसहरूले पढ्न सक्छन्।';

  @override
  String get whichKeyTwo =>
      'दुईवटा कुञ्जी: Sarvam AI र Google। फोटो Google ले हेर्छ, बाँकी काम Sarvam AI ले गर्छ।';

  @override
  String get whichKeyOthers =>
      'यहाँ OpenAI ले पढेर सुनाउँदैन, र Anthropic मा बोलीको सुविधा नै छैन। दुवै Sarvam AI वा Google सँगै राख्दा सबैभन्दा राम्रो चल्छन्।';

  @override
  String get whichKeyHonest =>
      'यो सल्लाह AI सेवाहरूले आफ्ना मोडेलबारे भनेका कुरा र Sarvam AI मा हामीले आफैं गरेको जाँचमा आधारित छ। फोटोको काममा हामीले AI सेवाहरूको तुलना गरेका छैनौं।';

  @override
  String get howTitle => 'CaloLens ले कसरी काम गर्छ';

  @override
  String get howNote => 'फोटोदेखि संख्यासम्म, एक एक चरण';

  @override
  String get jobPhotoAbout =>
      'तपाईंको फोटो हेरेर हरेक खानेकुराको नाम र मात्रा बताउँछ।';

  @override
  String get jobTextAbout =>
      'तपाईंले टाइप गरेको वा बोलेको कुरा पढेर खानेकुराको नाम बताउँछ। खानेकुराको तालिकामा नभएको खानेकुराको अनुमान पनि गर्छ।';

  @override
  String get jobPhotoDecisionAbout =>
      'फोटो फेरि हेरेर छोटा प्रश्नको जवाफ दिन्छ। यो तालिकाको कुन खानेकुरा हो? कति छ? तेल कति छ? AI पक्का नभएमा एपले तपाईंलाई सोध्छ।';

  @override
  String get jobTextDecisionAbout =>
      'तपाईंका शब्द फेरि पढेर छोटा प्रश्नको जवाफ दिन्छ। यो तालिकाको कुन खानेकुरा हो? तेल कति छ? AI पक्का नभएमा एपले तपाईंलाई सोध्छ।';

  @override
  String get jobSummaryAbout =>
      'सेभ गरेको खानाबारे केही वाक्य लेख्छ, तपाईंले पक्का गरेका संख्याबाट मात्र।';

  @override
  String get jobSpeechAbout => 'तपाईंले बोलेको कुरा लेख्छ।';

  @override
  String get jobVoiceAbout => 'तपाईंलाई सारांश पढेर सुनाउँछ।';

  @override
  String get jobPhotoOff =>
      'खानेकुरा तपाईं आफैं छान्नुहुन्छ, वा छिटो पहिचानले सुझाउँछ';

  @override
  String get jobTextOff => 'यही फोनका सरल नियमले खानेकुरा पत्ता लगाउँछन्';

  @override
  String get jobDecisionOff => 'सरल नियमले छान्छन्, र एपले तपाईंलाई बढी सोध्छ';

  @override
  String get jobSummaryOff => 'एपले एउटा सादा वाक्य लेख्छ';

  @override
  String get jobSpeechOff => 'बरु तपाईं टाइप गर्नुहुन्छ';

  @override
  String get jobVoiceOff => 'पढेर सुनाइँदैन';

  @override
  String jobIsOff(String job) {
    return '$job: बन्द';
  }

  @override
  String jobNowBy(String job, String model) {
    return '$job: $model';
  }

  @override
  String get withoutAi => 'AI बिना';

  @override
  String get moreProviders => 'अरू AI सेवा';

  @override
  String get addKey => 'आफ्नो कुञ्जी थप्नुहोस्';

  @override
  String get addServer => 'त्यसको ठेगाना थप्नुहोस्';

  @override
  String get suggested => 'सुझाव';

  @override
  String get freeTier => 'निःशुल्क प्लान';

  @override
  String get traitStrongest => 'सबैभन्दा सक्षम, तर ढिलो र महँगो';

  @override
  String get traitBalanced => 'राम्रो सन्तुलन';

  @override
  String get traitFast => 'छिटो, कम मूल्यमा';

  @override
  String get traitDecides =>
      'छनोटका लागि बनाइएको, कति पक्का छ भन्ने पनि बताउँछ';

  @override
  String get traitIndian => 'भारतीय भाषाका लागि बनाइएको';

  @override
  String priceTokens(String input, String output) {
    return 'पठाउँदा $input, जवाफमा $output';
  }

  @override
  String priceTokensIn(String input) {
    return 'पठाउँदा $input, जवाफ निःशुल्क';
  }

  @override
  String priceMinute(String price) {
    return 'मिनेटको $price';
  }

  @override
  String priceCharacters(String price) {
    return '1,000 अक्षरको $price';
  }

  @override
  String get priceNote =>
      'डिसेम्बर 2026 को मूल्यसूचीअनुसार, करबाहेक। आजको मूल्य तपाईंको AI सेवाको आफ्नै पेजमा छ।';

  @override
  String get openaiNoVoice =>
      'OpenAI ले पढेर सुनाउने मोडेलहरू 6 जनवरी 2027 मा बन्द गर्दै छ, त्यसैले CaloLens ले ती दिँदैन।';

  @override
  String cannotDo(String provider) {
    return '$provider सँग यसका लागि मोडेल छैन।';
  }

  @override
  String otherModelsOf(String provider) {
    return '$provider का अरू मोडेल';
  }

  @override
  String modelCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n मोडेल',
      one: '$n मोडेल',
    );
    return '$_temp0';
  }

  @override
  String get otherModelsNote =>
      'आज तपाईंको AI सेवाको सूचीमा छन्। यिनलाई CaloLens सँग कसैले चलाएर हेरेको छैन।';

  @override
  String get loadingModels => 'आजका मोडेल खोज्दै';

  @override
  String get listNotLoaded =>
      'आजको सूची लोड भएन। यी यो संस्करणलाई थाहा भएका मोडेल हुन्।';

  @override
  String get serverNoList => 'यो सर्भरले आफ्ना मोडेलको सूची दिएन।';

  @override
  String get modelGone => 'यो अब AI सेवाको सूचीमा छैन। अर्को छान्नुहोस्।';

  @override
  String get modelNameServer => 'ठ्याक्कै तपाईंको सर्भरले राखेको नाम';

  @override
  String get useIt => 'प्रयोग गर्नुहोस्';

  @override
  String get pickMainModel => 'कुन मोडेल?';

  @override
  String get speakNotSet =>
      'बोलीलाई टेक्स्ट बनाउने कोही छानिएको छैन। कसले गर्ने, छान्नुहोस्।';

  @override
  String get placePhone => 'यही फोनमा';

  @override
  String get placeProvider => 'AI सेवामा पठाइने';

  @override
  String get placeYou => 'तपाईं';

  @override
  String get mapTable => 'खानेकुराको तालिका';

  @override
  String get mapMaths => 'हिसाब';

  @override
  String get mapDiary => 'डायरी';

  @override
  String get mapPhoto => 'फोटो';

  @override
  String get mapVoice => 'आवाज';

  @override
  String get mapWordsIn => 'शब्द';

  @override
  String mapWords(String providers) {
    return 'एउटा चित्र। तपाईं फोनलाई फोटो, आफ्नो आवाज वा शब्द दिनुहुन्छ। खानेकुराको तालिका, हिसाब र डायरी फोनमै छन्। फोनले $providers सँग मद्दत माग्छ र जवाफमा शब्द पाउँछ।';
  }

  @override
  String get mapWordsOffline =>
      'एउटा चित्र। तपाईं फोनलाई फोटो, आफ्नो आवाज वा शब्द दिनुहुन्छ। खानेकुराको तालिका, हिसाब र डायरी फोनमै छन्। फोनबाट केही पनि बाहिर जाँदैन।';

  @override
  String get mapNote =>
      'फोटो, तपाईंको आवाज वा शब्द बाहिर जान्छ। नाम, छनोट र वाक्य फर्केर आउँछन्। क्यालोरीको हिसाब फोनले गर्छ।';

  @override
  String get mapNoteOffline =>
      'अहिले फोनबाट केही पनि बाहिर जाँदैन। कुञ्जी थपेपछि यसको तल एउटा AI सेवा देखिन्छ।';

  @override
  String get howHeadline => 'AI ले खानेकुरा चिन्छ। फोनले हिसाब गर्छ।';

  @override
  String get howIntro =>
      'AI प्लेटमा के छ भनेर चिन्न सिपालु छ, तर त्यसको क्यालोरी बताउन कमजोर छ। त्यसैले CaloLens ले AI सँग नाम र छनोट माग्छ, अनि संख्या खानेकुराको तालिकामा हेर्छ।';

  @override
  String get howSteps => 'एक छाक खाना, एक एक चरण';

  @override
  String jobIs(String what, String who) {
    return '$what: $who';
  }

  @override
  String get how1 => 'तपाईं खाना देखाउनुहुन्छ';

  @override
  String get how1Note => 'फोटो, आफ्नो आवाज वा केही शब्दबाट।';

  @override
  String get how1Photo =>
      'फोनले फोटो सानो बनाउँछ र खिचेको ठाउँको जानकारी हटाउँछ।';

  @override
  String get how1Voice =>
      'रेकर्डिङ बढीमा 30 सेकेन्डको हुन्छ र पठाउनेबित्तिकै फोनबाट मेटाइन्छ।';

  @override
  String get how1Other =>
      'खोज, बारकोड र हालैका खानेकुराका लागि AI चाहिँदै चाहिँदैन।';

  @override
  String get how1Scan =>
      'प्याकेटको पोषण तालिका फोनमै पढिन्छ। सेभ गर्नुअघि तपाईं संख्याहरू फोटोसँग भिडाएर हेर्नुहुन्छ।';

  @override
  String get how2 => 'खानेकुराले नाम पाउँछन्';

  @override
  String get how2Note => 'AI ले खाना हेरेर भन्छ, जस्तै “दाल तड्का, 1 कचौरा”।';

  @override
  String get how2More =>
      'यसले फोटो वा शब्द, कुन बेलाको खाना हो भन्ने कुरा र तपाईंले छानेका खानाका शैली पाउँछ। जवाफमा नाम, मात्रा र खानेकुरा कसरी पकाइएको हो भन्ने दिन्छ।';

  @override
  String get how3 => 'फोनले तिनलाई खोज्छ';

  @override
  String get how3Note => 'एपभित्रै रहेको 13,000 भन्दा बढी खानेकुराको तालिकामा।';

  @override
  String get how3More =>
      'धेरैजसो अमेरिकाको कृषि विभागको खानेकुरासम्बन्धी डेटाबाट आएका हुन्। भारतीय परिकार हाम्रै रेसिपी हुन्, जसको हिसाब त्यही डेटाबाट गरिएको हो र अझै तौलेर जाँचिएको छैन।';

  @override
  String get how3Names =>
      'परिकार धेरै भारतीय भाषाका नामबाट पनि भेटिन्छन्, त्यो पनि इन्टरनेटबिनै।';

  @override
  String get how3Missing =>
      'कुनै खानेकुरा तालिकामा छैन भने AI सँग अनुमान माग्न सक्नुहुन्छ। त्यस्तो संख्यामा सधैं AI को अनुमान भनेर लेखिएको हुन्छ।';

  @override
  String get how4 => 'सबैभन्दा मिल्दो खानेकुरा छानिन्छ';

  @override
  String get how4Note =>
      'दाल तड्का हो कि दाल मखनी? एक कचौरा हो कि दुई? AI ले छान्छ।';

  @override
  String get how4More =>
      'यसले तालिकाका खानेकुरा, मात्रा र तेलका चार तहबाट मात्र छान्न सक्छ। हरेक छनोटसँगै आफू कति पक्का छ भनेर पनि बताउँछ।';

  @override
  String get how4Judge =>
      'छनोटका लागि बनाइएका मोडेलले साँच्चिकै सम्भावना बताउँछन्। अरू मोडेलले आफू कति पक्का छ भन्ने अन्दाज मात्र गर्छन्, त्यसैले त्यतिबेला एपले तपाईंलाई बढी पटक सोध्छ।';

  @override
  String get how5 => 'बाँकीको जवाफ तपाईं दिनुहुन्छ';

  @override
  String get how5Note => 'पक्का नभएको कुरा छोटो प्रश्न बन्छ।';

  @override
  String get how5More =>
      'सेभ गर्नुअघि तपाईं हरेक खानेकुरा र हरेक मात्रा बदल्न सक्नुहुन्छ। तपाईंले सेभ नगरेसम्म केही पनि सेभ हुँदैन।';

  @override
  String get how6 => 'फोनले हिसाब गर्छ';

  @override
  String get how6Note => 'तौललाई 100 g खानेकुरामा हुने मानले गुणन गरेर।';

  @override
  String get how6Hidden =>
      'तपाईंले संख्या लुकाउनुभएको छ, त्यसैले यहाँ उदाहरण देखाइएको छैन।';

  @override
  String how6Sum(String portion, String food, String per100, String kcal) {
    return '$food, $portion: 100 g मा $per100 kcal हुँदा जम्मा $kcal kcal हुन्छ।';
  }

  @override
  String get how6Oil =>
      'तेल र घिउले सबैभन्दा धेरै फरक पार्छन्, र तिनलाई देख्न पनि सबैभन्दा गाह्रो हुन्छ। उही दाल, तेल वा घिउ:';

  @override
  String get how7 => 'डायरीले सम्हालेर राख्छ';

  @override
  String get how7Note => 'इन्क्रिप्ट गरेर, यही फोनमा मात्र।';

  @override
  String get how7More =>
      'यसमा खाता छैन र अरू कतै यसको कपी पनि छैन। ब्याकअप तपाईं आफैंले बनाउने फाइल हो।';

  @override
  String get how8 => 'तपाईं सारांश पाउनुहुन्छ';

  @override
  String get how8Note => 'तपाईंको भाषामा केही वाक्य, र पढेर सुनाउने आवाज।';

  @override
  String get how8More =>
      'सारांश लेख्नेले तपाईंले पक्का गरेका संख्या मात्र पाउँछ। त्यसको लेखाइमा अर्कै संख्या वा अर्कै भाषा भेटिए एपले त्यो हटाउँछ र आफैं एउटा सादा वाक्य लेख्छ।';

  @override
  String get howLeaves => 'फोनबाट बाहिर के जान्छ';

  @override
  String get leavesPhoto => 'खानाको फोटो';

  @override
  String get leavesVoice => 'तपाईंको आवाज';

  @override
  String get leavesWords => 'तपाईंका शब्द';

  @override
  String get leavesNumbers => 'सारांशका लागि खानाका संख्या र तपाईंको लक्ष्य';

  @override
  String get leavesNobody => 'यहीँ रहन्छ';

  @override
  String get howLimits => 'यसले के गर्न सक्दैन';

  @override
  String get howLimit1 =>
      'फोटोमा तेल, चिनी वा तल लुकेको कुरा देखिँदैन। त्यसैले एपले सोध्छ।';

  @override
  String get howLimit2 =>
      'घरमा बनेको परिकार तालिकाको जस्तै ठ्याक्कै कहिल्यै हुँदैन। अझ नजिक पुग्न खानेकुरा एक पटक तौलनुहोस् र आफ्नै खानेकुराका रूपमा सेभ गर्नुहोस्।';

  @override
  String get howLimit3 =>
      'AI ले खानेकुराको नाम गलत बताउँदा पनि पक्का भएजस्तो सुनिन सक्छ। सेभ गर्नुअघि नामहरू हेर्नुहोस्।';

  @override
  String sureWords(int share) {
    return 'AI $share प्रतिशतसम्म पक्का हुँदा एपले तपाईंलाई सोध्छ। त्योभन्दा बढी भए आफैं छान्छ, र तपाईं त्यसलाई पनि बदल्न सक्नुहुन्छ।';
  }

  @override
  String sureBelow(int share) {
    return '$share% भन्दा कम पक्का: तपाईंलाई सोधिन्छ';
  }

  @override
  String sureAbove(int share) {
    return '$share% वा बढी: तपाईंका लागि छानिन्छ';
  }

  @override
  String get priceNoteTokens =>
      '“पठाउँदा” र “जवाफमा” को मूल्य दस लाख टोकनको हो। टोकन भनेको शब्द वा फोटोको सानो टुक्रा हो।';

  @override
  String get appLanguage => 'एपको भाषा';

  @override
  String get languageAuto => 'फोनकै भाषा';

  @override
  String get languageBeta => 'बिटा';

  @override
  String get languageChanges =>
      'तपाईंले छानेको भाषाले एपको टेक्स्ट, हाम्रा भारतीय परिकारका नाम र खानाको सारांश बदल्छ। अरू खानेकुरा अंग्रेजीमै रहन्छन्।';

  @override
  String languageSummaryStays(String language) {
    return 'सारांश $language मै रहन्छ। यो भाषामा सारांश अझै उपलब्ध छैन।';
  }

  @override
  String get languageByAi =>
      'यी अनुवाद AI ले लेखेका हुन्, र कुनै मातृभाषी वक्ताले अझै जाँचेका छैनन्। बिटा लेखिएकामा सम्भवतः बढी गल्ती छन्।';

  @override
  String get languageReport => 'गल्ती रिपोर्ट गर्नुहोस्';

  @override
  String dishName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'roti': 'रोटी (चपाती)',
      'ghee_roti': 'घिउ लगाएको रोटी',
      'paratha': 'सादा पराठा',
      'aloo_paratha': 'आलु पराठा',
      'naan': 'नान',
      'poori': 'पुरी',
      'jeera_rice': 'जिरा राइस',
      'veg_pulao': 'भेज पुलाउ',
      'chicken_biryani': 'चिकेन बिरयानी',
      'veg_biryani': 'भेज बिरयानी',
      'khichdi': 'मुगी दालको खिचडी',
      'dal_tadka': 'दाल तड्का',
      'dal_makhani': 'दाल मखनी',
      'rajma': 'राजमा मसला',
      'chole': 'छोले (चना मसला)',
      'kadhi': 'कढी',
      'palak_paneer': 'पालक पनिर',
      'paneer_butter_masala': 'पनिर बटर मसला',
      'matar_paneer': 'मटर पनिर',
      'aloo_gobi': 'आलु काउली',
      'aloo_sabzi': 'आलुको तरकारी',
      'bhindi_masala': 'भिन्डी मसला',
      'baingan_bharta': 'भन्टाको भर्ता',
      'chicken_curry': 'चिकेन करी',
      'butter_chicken': 'बटर चिकेन',
      'tandoori_chicken': 'तन्दुरी चिकेन',
      'mutton_curry': 'मटन करी',
      'raita': 'काँक्रोको रायता',
      'chicken_65': 'चिकेन 65',
      'poha': 'पोहा',
      'samosa': 'समोसा',
      'pakora': 'प्याजको पकौडा',
      'parippu_vada': 'परिप्पु वडा',
      'dhokla': 'ढोकला',
      'besan_chilla': 'बेसन चिल्ला',
      'pav_bhaji': 'पाउ भाजी (भाजी मात्र)',
      'masala_omelette': 'मसला अम्लेट',
      'gulab_jamun': 'गुलाब जामुन',
      'kheer': 'चामलको खिर',
      'gajar_halwa': 'गाजरको हलुवा',
      'sooji_halwa': 'सुजीको हलुवा',
      'besan_ladoo': 'बेसनको लड्डु',
      'masala_chai_sugar': 'चिनी हालेको दूध चिया',
      'masala_chai_plain': 'चिनी नहालेको दूध चिया',
      'sweet_lassi': 'गुलियो लस्सी',
      'buttermilk': 'नुन हालेको मोही (छाछ)',
      'idli': 'इडली',
      'dosa': 'सादा डोसा',
      'masala_dosa': 'मसला डोसा',
      'uttapam': 'प्याज उत्तपम',
      'medu_vada': 'मेदु वडा',
      'upma': 'सुजीको उपमा',
      'ven_pongal': 'भेन पोङ्गल',
      'sambar': 'साम्बर',
      'rasam': 'रसम',
      'coconut_chutney': 'नरिवलको चटनी',
      'lemon_rice': 'लेमन राइस',
      'curd_rice': 'दही भात',
      'puttu': 'पुट्टु',
      'kadala_curry': 'कडला करी',
      'appam': 'अप्पम',
      'idiyappam': 'इडियप्पम',
      'vegetable_stew': 'केरलाको भेज स्ट्यु',
      'avial': 'अवियल',
      'cabbage_thoran': 'बन्दाकोपी थोरन',
      'beans_thoran': 'सिमी थोरन',
      'kerala_parotta': 'केरला परोटा',
      'kerala_fish_curry': 'केरलाको माछा करी',
      'fish_fry': 'तारेको माछा',
      'beef_ularthiyathu': 'केरलाको बिफ फ्राई',
      'egg_curry': 'अण्डा करी',
      'pazham_pori': 'पजम पोरी (केराको पकौडा)',
      'banana_chips': 'केरलाको केरा चिप्स',
      'semiya_payasam': 'सेमिया पायसम',
      'filter_coffee_sugar': 'चिनी हालेको फिल्टर कफी',
      'filter_coffee_plain': 'चिनी नहालेको फिल्टर कफी',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get changeAmount => 'मात्रा बदल्नुहोस्';

  @override
  String get activityWalks => 'अलिअलि हिँडडुल वा हल्का खेलकुद';

  @override
  String get activityFeet => 'धेरै समय उभिएर वा हिँडेर, वा धेरैजसो दिन खेलकुद';

  @override
  String get activityJob => 'शारीरिक काम वा कडा खेलकुद';

  @override
  String get activityHardest => 'शारीरिक काम र कडा खेलकुद दुवै';

  @override
  String get activityNote => 'वेट ट्रेनिङबाहेक। त्यो यसपछिको प्रश्न हो।';

  @override
  String get weightTraining => 'वेट ट्रेनिङ';

  @override
  String get trainingAge => 'कति समयदेखि ट्रेनिङ गर्दै छु';

  @override
  String get trainingUnder2 => '2 वर्षभन्दा कम';

  @override
  String get training2to5 => '2 देखि 5 वर्ष';

  @override
  String get trainingOver5 => '5 वर्षभन्दा बढी';

  @override
  String get aimLoseFat => 'बोसो घटाउने';

  @override
  String get aimBoth => 'दुवै';

  @override
  String get aimMuscle => 'मांसपेशी बढाउने';

  @override
  String get aimBothNote =>
      'तौल उत्तिकै, तर बोसो कम र मांसपेशी बढी। भर्खर सुरु गर्ने र शरीरमा बोसो बढी भएका मानिसलाई यो सबैभन्दा राम्रो हुन्छ।';

  @override
  String get paceGentle => 'बिस्तारै';

  @override
  String get paceSteady => 'मध्यम';

  @override
  String get paceFast => 'छिटो';

  @override
  String loseAbout(String weight, String percent) {
    return 'हप्तामा करिब $weight घटाउने, तपाईंको शरीरले सम्भवतः खर्च गर्नेभन्दा $percent% कम ऊर्जा खाएर।';
  }

  @override
  String gainAbout(String weight, String percent) {
    return 'हप्तामा करिब $weight बढाउने, तपाईंको शरीरले सम्भवतः खर्च गर्नेभन्दा $percent% बढी ऊर्जा खाएर।';
  }

  @override
  String get gainFastNote =>
      'एउटा सानो अध्ययनले छिटो तौल बढाउँदा धेरैजसो बोसो नै थपिने सङ्केत गर्छ। धेरै मानिसका लागि बिस्तारै बढाए पुग्छ।';

  @override
  String get bodyFat => 'शरीरको बोसो';

  @override
  String bodyFatEstimated(String percent) {
    return 'करिब $percent%, अनुमान';
  }

  @override
  String bodyFatTape(String percent) {
    return 'करिब $percent%, फित्ताको नापबाट';
  }

  @override
  String bodyFatOwn(String percent) {
    return '$percent%, तपाईंले राखेको संख्या';
  }

  @override
  String bodyFatDrawn(String percent) {
    return 'करिब $percent%, चित्रबाट';
  }

  @override
  String get fromEstimate => 'अनुमान';

  @override
  String get fromTape => 'फित्ताको नाप';

  @override
  String get fromDrawing => 'चित्र';

  @override
  String get bodyFatWhy =>
      'प्रोटिनको हिसाब गर्न लक्ष्यले तपाईंको बोसोबाहेकको तौल लिन्छ।';

  @override
  String get bodyFatEstimateNote =>
      'तपाईंको उचाइ, तौल, उमेर र लिङ्गबाट हिसाब गरिएको। यो सूत्र युरोपका मानिसमा आधारित छ, त्यसैले भारतीयका लागि नतिजा प्रायः वास्तविकभन्दा कम आउँछ। फित्ताले नाप्नु अझ राम्रो हो।';

  @override
  String get tapeHelp =>
      'घाँटी: रुद्रघन्टीको (घाँटीको अगाडि उठेको भाग) ठीक मुनि। कम्मर: पुरुषको नाइटोको सिधामा, महिलाको सबैभन्दा साँघुरो ठाउँमा। हिप: सबैभन्दा चौडा ठाउँमा। फित्ता नबटारी शरीरमा टाँसेर राख्नुहोस्, तर नकस्नुहोस्।';

  @override
  String get tapeWrong =>
      'यी संख्याहरू आपसमा मिल्दैनन्। कृपया फेरि एक पटक नाप्नुहोस्।';

  @override
  String get bodyFatOwnNote =>
      'स्क्यान वा तौल नाप्ने मेसिनबाट आएको। घरको मेसिनको नतिजा केही प्रतिशत बिन्दुले तलमाथि हुन सक्छ।';

  @override
  String get drawingNote =>
      'तपाईंसँग सबैभन्दा मिल्ने चित्र छान्नुहोस्। यो मोटामोटी अन्दाज मात्र हो।';

  @override
  String bodyDrawing(String percent) {
    return 'करिब $percent% बोसो भएको शरीरको रेखाचित्र';
  }

  @override
  String useBodyFat(String percent) {
    return '$percent% प्रयोग गर्नुहोस्';
  }

  @override
  String get waist => 'कम्मर';

  @override
  String get neck => 'घाँटी';

  @override
  String get hips => 'हिप';

  @override
  String get unitPercent => 'प्रतिशत';

  @override
  String get editMacros => 'प्रोटिन, कार्ब, चिल्लो';

  @override
  String macroPart(String percent, String grams, String unit) {
    return 'ऊर्जाको $percent%\nतौलको प्रति $unit $grams g';
  }

  @override
  String macroPartShort(String percent) {
    return 'ऊर्जाको $percent%';
  }

  @override
  String energyStays(String kcal) {
    return 'दिनको जम्मा $kcal kcal नै रहन्छ। एउटाको मात्रा बदल्दा अर्को घट्छ वा बढ्छ।';
  }

  @override
  String get backToSuggested => 'सुझाइएकै मात्रामा फर्कनुहोस्';

  @override
  String get noteProteinLow => 'धेरैजसो वयस्कलाई चाहिनेभन्दा यो प्रोटिन कम हो।';

  @override
  String get noteProteinHigh =>
      'धेरैजसो मानिसलाई यसभन्दा बढी प्रोटिनले थप फाइदा गर्दैन।';

  @override
  String get noteFatLow =>
      'ऊर्जाको 20% भन्दा कम चिल्लोबाट आयो भने शरीरमा अत्यावश्यक चिल्लो र भिटामिनको कमी हुन सक्छ।';

  @override
  String get noteFatHigh =>
      'यति धेरै चिल्लो खाँदा कार्बका लागि कम ठाउँ बच्छ, तर ट्रेनिङ र दैनिक जीवन कार्बकै ऊर्जाले चल्छ।';

  @override
  String get goalTapMacro => 'मात्रा बदल्न त्यसमा ट्याप गर्नुहोस्।';

  @override
  String get goalLifterProtein =>
      'प्रोटिन बढी, किनभने तपाईं वेट ट्रेनिङ गर्नुहुन्छ। मात्रा बदल्न त्यसमा ट्याप गर्नुहोस्।';

  @override
  String get goalOwnMacros =>
      'यी मात्रा तपाईंले बदल्नुभएको हो। फेरि बदल्न कुनै एउटामा ट्याप गर्नुहोस्।';

  @override
  String get goalAskDoctor =>
      'मिर्गौलाको रोग वा मधुमेह छ भने, बढी प्रोटिन खानु वा कार्बको मात्रा बदल्नुअघि डाक्टरलाई सोध्नुहोस्।';

  @override
  String get warnLean =>
      'तपाईंको शरीरमा बोसो पहिल्यै कम छ। अझ घटाउँदा मांसपेशी घट्न र स्वास्थ्य बिग्रन सक्छ।';

  @override
  String get moreCarbs => 'ट्रेनिङका दिन बढी कार्ब';

  @override
  String moreCarbsNote(String training, String rest) {
    return 'ट्रेनिङका दिन $training kcal, अरू दिन $rest kcal';
  }

  @override
  String get trainingDaysName => 'ट्रेनिङका दिन';

  @override
  String get unitAWeek => 'हप्तामा';

  @override
  String get workout => 'वर्कआउट';

  @override
  String workoutGoOn(String name) {
    return 'जारी राख्नुहोस्: $name';
  }

  @override
  String workoutToday(String name) {
    return 'आज: $name';
  }

  @override
  String setsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n सेट',
      one: '$n सेट',
    );
    return '$_temp0';
  }

  @override
  String minutesShort(String n) {
    return '$n मिनेट';
  }

  @override
  String get workoutRunning => 'चल्दै छ';

  @override
  String get startWorkout => 'सुरु गर्नुहोस्';

  @override
  String get continueWorkout => 'जारी राख्नुहोस्';

  @override
  String get finishWorkout => 'वर्कआउट सक्नुहोस्';

  @override
  String get repeatLast => 'अघिल्लो वर्कआउट फेरि गर्नुहोस्';

  @override
  String get emptyWorkout => 'खाली वर्कआउट';

  @override
  String get emptyWorkoutNote => 'गर्दै जाँदा व्यायाम छान्नुहोस्';

  @override
  String get nextWorkout => 'तपाईंको प्लानमा यसपछि';

  @override
  String get otherWorkouts => 'वा अर्को कुनै';

  @override
  String get plans => 'प्लान';

  @override
  String get plansNote =>
      'कुनै प्लानअनुसार चल्न त्यसमा ट्याप गर्नुहोस्। हरेक प्लान बदल्न सकिन्छ।';

  @override
  String get planFullBody => 'पूरा शरीर';

  @override
  String get planFullBodyNote =>
      'हप्तामा 3 दिन, जिममा। भर्खर सुरु गर्नेका लागि राम्रो।';

  @override
  String get planUpperLower => 'माथिल्लो र तल्लो शरीर';

  @override
  String get planUpperLowerNote =>
      'हप्तामा 4 दिन, जिममा। केही महिना ट्रेनिङ गरिसकेकाका लागि।';

  @override
  String get planPushPull => 'पुश, पुल, खुट्टा';

  @override
  String get planPushPullNote =>
      'हप्तामा 6 दिन, जिममा। अनुभव र समय भएकाका लागि।';

  @override
  String get planHome => 'घरमा';

  @override
  String get planHomeNote =>
      'हप्तामा 3 दिन, आफ्नै शरीरको तौल, एउटा ब्याकप्याक र एउटा कुर्सीले।';

  @override
  String get ownPlan => 'मेरो आफ्नै प्लान';

  @override
  String get ownPlanNote => 'हरेक व्यायाम आफैं छान्नुहोस्';

  @override
  String get sessionUpper => 'माथिल्लो शरीर';

  @override
  String get sessionLower => 'तल्लो शरीर';

  @override
  String get sessionPush => 'पुश';

  @override
  String get sessionPull => 'पुल';

  @override
  String get sessionLegs => 'खुट्टा';

  @override
  String planFollowed(String name) {
    return 'अब यो प्लानअनुसार चल्दै हुनुहुन्छ: $name';
  }

  @override
  String get planStopped => 'अहिले तपाईं कुनै प्लानमा हुनुहुन्न';

  @override
  String get planDeleted => 'प्लान मेटाइयो';

  @override
  String get deletePlan => 'प्लान मेटाउनुहोस्';

  @override
  String get copyPlan => 'प्लान कपी गर्नुहोस्';

  @override
  String copyName(String name) {
    return '$name (कपी)';
  }

  @override
  String editPlan(String name) {
    return '$name बदल्नुहोस्';
  }

  @override
  String get planName => 'नाम';

  @override
  String get workoutName => 'नाम';

  @override
  String get addWorkout => 'वर्कआउट थप्नुहोस्';

  @override
  String get removeWorkout => 'यो वर्कआउट हटाउनुहोस्';

  @override
  String get workoutRemoved => 'वर्कआउट हटाइयो';

  @override
  String get addExercise => 'व्यायाम थप्नुहोस्';

  @override
  String get exercises => 'व्यायाम';

  @override
  String get searchExercise => 'व्यायाम खोज्नुहोस्';

  @override
  String get noEquipment => 'सामानबिना';

  @override
  String ownExercise(String name) {
    return '“$name” थप्नुहोस्';
  }

  @override
  String get ownExerciseNote => 'तपाईंको आफ्नै व्यायामका रूपमा';

  @override
  String get ownExerciseMuscle => 'यो कुन मांसपेशीका लागि हो?';

  @override
  String get ownExerciseKind => 'के लेखेर राख्ने?';

  @override
  String get kindLoad => 'तौल';

  @override
  String get kindBody => 'कति पटक';

  @override
  String get kindHold => 'सेकेन्ड';

  @override
  String get kindCardio => 'मिनेट';

  @override
  String get muscleChest => 'छाती';

  @override
  String get muscleBack => 'पिठ्यूँ';

  @override
  String get muscleShoulders => 'काँध';

  @override
  String get muscleBiceps => 'बाइसेप्स';

  @override
  String get muscleTriceps => 'ट्राइसेप्स';

  @override
  String get muscleQuads => 'तिघ्राको अगाडि';

  @override
  String get muscleHamstrings => 'तिघ्राको पछाडि';

  @override
  String get muscleGlutes => 'नितम्ब';

  @override
  String get muscleCalves => 'पिँडुला';

  @override
  String get muscleCore => 'कोर';

  @override
  String get muscleCardio => 'कार्डियो';

  @override
  String muscleAlso(String main, String others) {
    return '$main, सघाउने: $others';
  }

  @override
  String repsShort(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n पटक',
      one: '$n पटक',
    );
    return '$_temp0';
  }

  @override
  String secondsShort(String n) {
    return '$n सेकेन्ड';
  }

  @override
  String extraWeightShort(String weight) {
    return '+$weight';
  }

  @override
  String get extraWeight => 'थप तौल';

  @override
  String setNumber(String n) {
    return 'सेट $n';
  }

  @override
  String rangeReps(String low, String high) {
    return '$low देखि $high पटक';
  }

  @override
  String rangeSeconds(String low, String high) {
    return '$low देखि $high सेकेन्ड';
  }

  @override
  String rangeMinutes(String low, String high) {
    return '$low देखि $high मिनेट';
  }

  @override
  String get heavierNote =>
      'अघिल्लो पटक तपाईंले हरेक सेटमा जति पटक गर्नुपर्थ्यो, त्यति नै पटक गर्नुभयो। आज तौल अलि बढी छ।';

  @override
  String get addSet => 'सेट थप्नुहोस्';

  @override
  String get deleteSet => 'यो सेट मेटाउनुहोस्';

  @override
  String get setDeleted => 'सेट मेटाइयो';

  @override
  String exerciseRemoved(String name) {
    return '$name हटाइयो';
  }

  @override
  String removeExercise(String name) {
    return '$name हटाउनुहोस्';
  }

  @override
  String setDone(String n, String name, String amount) {
    return '$name, सेट $n, $amount';
  }

  @override
  String changeSet(String n, String name) {
    return '$name, सेट $n बदल्नुहोस्';
  }

  @override
  String workoutSaved(String sets) {
    return 'वर्कआउट सेभ भयो: $sets';
  }

  @override
  String get workoutNothing => 'कुनै सेट गरिएन, त्यसैले केही सेभ भएन';

  @override
  String get workoutDeleted => 'वर्कआउट मेटाइयो';

  @override
  String get deleteWorkout => 'वर्कआउट मेटाउनुहोस्';

  @override
  String get workoutNotInGoal =>
      'ट्रेनिङमा खर्च भएको ऊर्जा तपाईंले खान मिल्ने मात्रामा थपिँदैन। तपाईंको दैनिक लक्ष्यमा ट्रेनिङका दिन राख्ने ठाउँ छ।';

  @override
  String get workoutCare =>
      'कतै दुख्यो भने रोक्नुहोस्। रोग वा चोट लागेको छ भने, वा गर्भावस्थामा, सुरु गर्नुअघि डाक्टरलाई सोध्नुहोस्।';

  @override
  String get workoutNoExercises => 'पहिलो व्यायाम थप्नुहोस्';

  @override
  String get sets => 'सेट';

  @override
  String get least => 'कम्तीमा';

  @override
  String get most => 'बढीमा';

  @override
  String get workoutFailed => 'तपाईंका वर्कआउट लोड भएनन्।';

  @override
  String get workoutGone => 'यो वर्कआउट अब छैन।';

  @override
  String get trainingTitle => 'ट्रेनिङ';

  @override
  String trainingCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n वर्कआउट',
      one: '$n वर्कआउट',
    );
    return '$_temp0';
  }

  @override
  String get setsPerWeek => 'हप्तामा प्रति मांसपेशी सेट';

  @override
  String setsRangeNote(String low, String high) {
    return 'दुई रेखाले $low देखि $high सेट देखाउँछन्, जुन तपाईंका लागि राम्रो मात्रा हो। सघाउने काम मात्र गर्ने मांसपेशीको सेट आधा गनिन्छ।';
  }

  @override
  String muscleSets(String muscle, String sets) {
    return '$muscle: हप्तामा $sets सेट';
  }

  @override
  String get progress => 'प्रगति';

  @override
  String progressLoad(String unit) {
    return 'एक पटकमा उठाउन सकिने सबैभन्दा बढी तौलको अनुमान, $unit मा';
  }

  @override
  String get progressReps => 'एउटा सेटमा सबैभन्दा धेरै कति पटक';

  @override
  String get progressSeconds => 'सबैभन्दा लामो सेट, सेकेन्डमा';

  @override
  String get progressMinutes => 'सबैभन्दा लामो सेसन, मिनेटमा';

  @override
  String get progressSoon =>
      'यो व्यायाम भएको दोस्रो वर्कआउटपछि रेखा सुरु हुन्छ।';

  @override
  String get chooseExercise => 'व्यायाम';

  @override
  String progressWords(String n, String low, String high) {
    return '$n वर्कआउट, $low देखि $high';
  }

  @override
  String get weightMissing => 'तौल राख्नुहोस्';

  @override
  String get checkIn => 'प्रगति जाँच';

  @override
  String checkInFrom(String day) {
    return 'तपाईंको अर्को प्रगति जाँचको दिन: $day।';
  }

  @override
  String checkInNeeds(String days, String first, String second) {
    return 'तपाईंको लक्ष्यले काम गरिरहेको छ कि छैन, CaloLens ले हरेक दुई हप्तामा जाँच्न सक्छ। त्यसका लागि पछिल्ला 14 दिनमध्ये 10 दिनको खाना (अहिले $days) र हरेक हप्ता 4 बिहानको तौल (अहिले $first र $second) चाहिन्छ।';
  }

  @override
  String get checkInKeep => 'यसरी नै जारी राख्नुहोस्';

  @override
  String get checkInLess => 'अलि कम खानुहोस्';

  @override
  String get checkInMore => 'अलि बढी खानुहोस्';

  @override
  String get checkInMove => 'अलि बढी चलफिर गर्नुहोस्';

  @override
  String get checkInMeet => 'पहिले लक्ष्य पुर्‍याउनुहोस्';

  @override
  String get checkInNumbers => 'तपाईंका पछिल्ला दुई हप्ता';

  @override
  String checkInDown(String weight) {
    return 'एक हप्तामा तपाईंको औसत तौल $weight घट्यो।';
  }

  @override
  String checkInUp(String weight) {
    return 'एक हप्तामा तपाईंको औसत तौल $weight बढ्यो।';
  }

  @override
  String get checkInSame => 'तपाईंको औसत तौल उत्तिकै रह्यो।';

  @override
  String checkInWaist(String length) {
    return 'तपाईंको कम्मरको नाप $length घटेको छ।';
  }

  @override
  String get checkInWhyKeep =>
      'यो तपाईंको लक्ष्यसँग मिल्छ, त्यसैले केही बदल्नु पर्दैन।';

  @override
  String get checkInWhyStuck =>
      'तपाईंले लक्ष्य पुर्‍याउनुभयो, तर त्यसबाट तौल खासै घटेको छैन। प्रोटिन उत्तिकै रहन्छ, कार्ब र चिल्लो अलि घट्छ।';

  @override
  String get checkInWhyGain =>
      'मांसपेशी बढ्न सक्नेभन्दा यो छिटो हो। प्रोटिन उत्तिकै रहन्छ, कार्ब र चिल्लो अलि घट्छ।';

  @override
  String get checkInWhyKeepLess =>
      'तपाईं तौल लगभग उत्तिकै राख्न चाहनुहुन्छ। प्रोटिन उत्तिकै रहन्छ, कार्ब र चिल्लो अलि घट्छ।';

  @override
  String get checkInWhyFast =>
      'यो यति छिटो हो कि मांसपेशी पनि घट्न सक्छ। अलि बढी खाँदा मांसपेशी जोगाउन मद्दत हुन्छ।';

  @override
  String get checkInWhySlow =>
      'मांसपेशी राम्ररी बढाउन यो ज्यादै ढिलो हो। अलि बढी खाँदा मद्दत हुन्छ।';

  @override
  String get checkInWhyMove =>
      'तपाईंको लक्ष्य पहिल्यै सबैभन्दा कम सुरक्षित मात्रामा छ। दिनमा करिब 2,000 पाइला बढी हिँडेर हेर्नुहोस्, वा हप्तामा दुई पटक 30 मिनेट आरामले हिँड्नुहोस्।';

  @override
  String checkInWhyMeet(String eaten, String goal) {
    return 'तपाईंले दिनमा $eaten kcal खानुभयो, र तपाईंको लक्ष्य $goal हो। लक्ष्य बदल्नुअघि दुई हप्ता त्यसको अझ नजिक पुग्ने प्रयास गर्नुहोस्।';
  }

  @override
  String get checkInAverage => 'औसत तौल';

  @override
  String checkInWeights(String before, String after) {
    return 'पहिले $before, पछि $after';
  }

  @override
  String get checkInEaten => 'तपाईंले दिनमा खानुभयो';

  @override
  String get checkInUses => 'तपाईंको शरीरले दिनमा खर्च गर्छ, करिब';

  @override
  String checkInSet(String kcal) {
    return 'लक्ष्य $kcal kcal राख्नुहोस्';
  }

  @override
  String get checkInStay => 'मेरो लक्ष्य उत्तिकै राख्नुहोस्';

  @override
  String get checkInNote =>
      'तपाईंले लेखेका कुराबाट यही फोनमा हिसाब गरिएको। यो अनुमान हो, चिकित्सकीय सल्लाह होइन।';

  @override
  String get waistAdd => 'आफ्नो कम्मरको नाप थप्नुहोस्';

  @override
  String get waistNote =>
      'पुरुषको नाइटोको सिधामा, महिलाको सबैभन्दा साँघुरो ठाउँमा। बिहान, महिनामा एक वा दुई पटक।';

  @override
  String waistSaved(String length) {
    return 'कम्मरको नाप सेभ भयो: $length';
  }

  @override
  String waistOn(String length, String day) {
    return '$length, $day';
  }

  @override
  String learnedKcal(String kcal) {
    return 'यसमा दिनको $kcal kcal समावेश छ, जुन तपाईंको प्रगति जाँचबाट थाहा भएको हो।';
  }

  @override
  String get guides => 'गाइड';

  @override
  String get guide => 'गाइड';

  @override
  String get guidesIntro =>
      'खानपान र ट्रेनिङबारे छोटा लेख, साथमा तिनका आधार बनेका अध्ययन।';

  @override
  String guideMinutes(String n) {
    return 'पढ्न $n मिनेट';
  }

  @override
  String get guideStudies => 'यो लेखका आधार बनेका अध्ययन';

  @override
  String get guideNext => 'यसपछि';

  @override
  String get guideBoth => 'बोसो घटाउने र मांसपेशी बढाउने';

  @override
  String get guideCalories => 'क्यालोरीले कसरी काम गर्छ';

  @override
  String get guideProtein => 'भारतीय खानाबाट प्रोटिन';

  @override
  String get guideCarbsFat => 'कार्ब र चिल्लो';

  @override
  String get guideAround => 'वर्कआउटअघि र पछिको खाना';

  @override
  String get guideTraining => 'ट्रेनिङ कसरी गर्ने';

  @override
  String get guideCardio => 'कार्डियो र हिँडाइ';

  @override
  String get guideSleep => 'निद्रा र तनाव';

  @override
  String get guideSupplements => 'सप्लिमेन्ट';

  @override
  String get guideProgress => 'प्रगति नाप्ने';

  @override
  String get guidesNote => 'खानपान, ट्रेनिङ, निद्रा र अरू धेरै कुरा';

  @override
  String get foodPictures => 'खानेकुराका फोटो डाउनलोड गर्नुहोस्';

  @override
  String get foodPicturesNote =>
      'सबै साना फोटो एकैचोटि आउँछन्, त्यसैले तपाईं के खानुहुन्छ भन्ने कसैलाई थाहा हुँदैन। तपाईंले कुनै खानेकुरा खोल्दा त्यसको ठूलो फोटो लोड हुन्छ।';

  @override
  String pictureBy(String author, String licence) {
    return 'फोटो: $author, $licence';
  }

  @override
  String get pictureCredits => 'खानेकुराका फोटो कसले खिचे';

  @override
  String get pictureCreditsIntro =>
      'यी फोटो Wikimedia Commons का स्वयंसेवकबाट आएका हुन्। यिनलाई सानो बनाइएको छ, र केहीका किनारा काटिएका छन्। लाइसेन्स हेर्न फोटोमा ट्याप गर्नुहोस्।';

  @override
  String get leavesFood => 'तपाईंले कुन खानेकुराको फोटो खोल्नुभयो';

  @override
  String get foodDatabase => 'खानेकुराको डेटाबेस';

  @override
  String get foodDatabaseNote => 'हरेक खानेकुरा, त्यसका संख्या र फोटो';

  @override
  String get allFoods => 'सबै खानेकुरा';

  @override
  String foodCount(int count, String shown) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$shown वटा खानेकुरा',
      one: '$count वटा खानेकुरा',
    );
    return '$_temp0';
  }

  @override
  String get foodSources => 'स्रोतहरू';

  @override
  String get foodSourcesNote =>
      'एउटै खानेकुरा दुई स्रोतमा भएमा खोजले सूचीमा माथि रहेको स्रोतको खानेकुरा देखाउँछ। तपाईंले लेखेका खाना जस्ताको तस्तै रहन्छन्।';

  @override
  String get yourFoods => 'तपाईंका खानेकुरा';

  @override
  String get yourFoodsNote => 'सधैं अन, सधैं सबैभन्दा पहिले';

  @override
  String get indianDishes => 'भारतीय परिकार';

  @override
  String get packagedFoods => 'प्याकेटका खानेकुरा';

  @override
  String get sourceUsdaLong => 'USDA को खानेकुरा डेटा';

  @override
  String moveUp(String name) {
    return '$name लाई माथि सार्नुहोस्';
  }

  @override
  String moveDown(String name) {
    return '$name लाई तल सार्नुहोस्';
  }

  @override
  String get pictures => 'फोटो';

  @override
  String get picturesAll => 'सबै फोटो यही फोनमा राख्नुहोस्';

  @override
  String picturesAllNote(String mb) {
    return '$mb MB, Wi-Fi मा डाउनलोड गर्नु राम्रो। नयाँ फोटो आफैं आउँछन्।';
  }

  @override
  String picturesComing(String here, String total) {
    return '$total मध्ये $here आइसके';
  }

  @override
  String picturesHere(String total, String mb) {
    return 'सबै $total आइसके, $mb MB';
  }

  @override
  String get picturesStopped =>
      'डाउनलोड रोकियो। इन्टरनेट जाँच्नुहोस्, अनि फेरि प्रयास गर्नुहोस्।';

  @override
  String get picturesLook => 'नयाँ फोटो छन् कि हेर्नुहोस्';

  @override
  String get picturesFresh => 'नयाँ फोटो आइसके';

  @override
  String get picturesSame => 'तपाईंसँग सबैभन्दा नयाँ फोटो छन्';

  @override
  String get picturesFailed => 'फोटो लोड भएनन्। आफ्नो इन्टरनेट जाँच्नुहोस्।';

  @override
  String get picturesDelete => 'ठूला फोटो मेटाउनुहोस्';

  @override
  String get picturesDeleted => 'ठूला फोटो मेटाइए';

  @override
  String get nutrientsShown => 'देखाउने पोषक तत्व';

  @override
  String get nutrientsShownNote =>
      'प्रोटिन, कार्ब र चिल्लोबाहेक। धेरै खानेकुरामा यीमध्ये केहीको डेटा छैन।';

  @override
  String get sugar => 'चिनी';

  @override
  String get satFat => 'सन्तृप्त चिल्लो';

  @override
  String get sodium => 'सोडियम';

  @override
  String get filter => 'फिल्टर';

  @override
  String get filterAll => 'सबै';

  @override
  String get filterEdited => 'सम्पादित';

  @override
  String get filterHidden => 'लुकाइएका';

  @override
  String filtersOn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count वटा फिल्टर',
      one: '$count वटा फिल्टर',
    );
    return '$_temp0';
  }

  @override
  String get filterClear => 'फिल्टर हटाउनुहोस्';

  @override
  String filterShow(int count, String shown) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$shown वटा खानेकुरा देखाउनुहोस्',
      one: '$count वटा खानेकुरा देखाउनुहोस्',
      zero: 'खानेकुरा छैन',
    );
    return '$_temp0';
  }

  @override
  String get foodKind => 'खानेकुराको प्रकार';

  @override
  String get foodSource => 'स्रोत';

  @override
  String get foodOrder => 'क्रम';

  @override
  String get orderName => 'नाम';

  @override
  String get orderKcal => 'सबैभन्दा धेरै क्यालोरी';

  @override
  String get orderProtein => 'सबैभन्दा धेरै प्रोटिन';

  @override
  String get kindFlatbread => 'रोटी र डोसा';

  @override
  String get kindBread => 'पाउरोटी';

  @override
  String get kindGrain => 'भात र अन्न';

  @override
  String get kindCurry => 'दाल र करी';

  @override
  String get kindMeat => 'मासु';

  @override
  String get kindFish => 'माछा';

  @override
  String get kindEgg => 'अण्डा';

  @override
  String get kindDairy => 'दूध र दही';

  @override
  String get kindVegetable => 'तरकारी';

  @override
  String get kindFruit => 'फलफूल';

  @override
  String get kindNut => 'काजु, बदाम र बीउ';

  @override
  String get kindSweet => 'मिठाई';

  @override
  String get kindSnack => 'खाजा';

  @override
  String get kindFastFood => 'फास्ट फुड';

  @override
  String get kindHotDrink => 'चिया र कफी';

  @override
  String get kindDrink => 'चिसो पेय';

  @override
  String get kindFat => 'तेल र घिउ';

  @override
  String get kindOther => 'अन्य';

  @override
  String get noFoodsHere => 'यहाँ केही छैन';

  @override
  String get noFoodsYours => 'तपाईं आफैंले थपेका खानेकुरा यहाँ देखिन्छन्।';

  @override
  String get noFoodsEdited =>
      'कुनै खानेकुराको संख्या, नाम वा फोटो बदल्न त्यसलाई खोलेर “खानेकुरा सम्पादन गर्नुहोस्” मा ट्याप गर्नुहोस्।';

  @override
  String get noFoodsFavourites =>
      'खानेकुराको तारामा ट्याप गर्नुहोस्, अनि त्यो यहाँ भेटिन्छ।';

  @override
  String get noFoodsHidden =>
      'तपाईंले लुकाएका खानेकुरा हरेक सूची र खोजबाट हट्छन् र यहाँ रहन्छन्।';

  @override
  String get noFoodsFilter =>
      'कुनै खानेकुरा मिलेन। केही फिल्टर हटाएर वा अर्को शब्द राखेर हेर्नुहोस्।';

  @override
  String get noData => 'डेटा छैन';

  @override
  String get hideFood => 'लुकाउनुहोस्';

  @override
  String get unhideFood => 'फेरि देखाउनुहोस्';

  @override
  String get foodHidden => 'खानेकुरा लुकाइयो। डायरीमा लेखिएका खाना रहन्छन्।';

  @override
  String get foodShown => 'खानेकुरा फेरि देखिनेछ';

  @override
  String get addToMeal => 'खानामा थप्नुहोस्';

  @override
  String get backToOriginal => 'सुरुकै रूपमा फर्काउनुहोस्';

  @override
  String get originalBack => 'सुरुकै रूप फर्कियो';

  @override
  String get similarFood => 'यस्तै अर्को खानेकुरा';

  @override
  String updateOldMeals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count छाक पुरानो खानाको संख्या फरक छ।',
      one: '$count छाक पुरानो खानाको संख्या फरक छ।',
    );
    return '$_temp0';
  }

  @override
  String get updateOldMealsYes => 'अपडेट गर्नुहोस्';

  @override
  String oldMealsUpdated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count छाक खाना अपडेट भयो',
      one: '$count छाक खाना अपडेट भयो',
    );
    return '$_temp0';
  }

  @override
  String get picture => 'फोटो';

  @override
  String get pictureTake => 'फोटो खिच्नुहोस्';

  @override
  String get pictureChoose => 'एपबाट छान्नुहोस्';

  @override
  String get pictureNone => 'फोटो नराख्ने';

  @override
  String get pictureUsual => 'सामान्य फोटो';

  @override
  String get pictureYours => 'तपाईंको फोटो';

  @override
  String get searchPictures => 'फोटो खोज्नुहोस्';

  @override
  String get searchPackaged => 'प्याकेटका खानेकुरा अनलाइन खोज्नुहोस्';

  @override
  String get searchPackagedNote => 'यो शब्द मात्र Open Food Facts मा पठाउँछ';

  @override
  String packagedNone(String query) {
    return '“$query” का लागि Open Food Facts मा पूरा विवरण भएको कुनै उत्पादन छैन।';
  }

  @override
  String get packagedBusy =>
      'Open Food Facts मा अहिले धेरै नै खोज भइरहेका छन्। एक मिनेटपछि फेरि प्रयास गर्नुहोस्।';

  @override
  String get ukBody =>
      'धेरै खानेकुराको डेटा बेलायत सरकारले प्रकाशित गरेको McCance and Widdowson’s Composition of Foods बाट आएको हो। यसमा Open Government Licence v3.0 अन्तर्गत लाइसेन्स दिइएको सार्वजनिक क्षेत्रको जानकारी छ। बेलायतले यो एपको समर्थन गर्दैन। बेलायतको डेटाको कार्बमा फाइबर समावेश छैन, USDA को कार्बमा समावेश छ।';

  @override
  String howToDo(String name) {
    return '$name कसरी गर्ने';
  }

  @override
  String figureOf(String name, String muscles) {
    return '$name को चित्र। $muscles।';
  }

  @override
  String get worksMost => 'सबैभन्दा बढी काम';

  @override
  String get helps => 'सघाउने';

  @override
  String get youNeed => 'के चाहिन्छ';

  @override
  String get gearDumbbell => 'डम्बेल';

  @override
  String get gearBarbell => 'बारबेल';

  @override
  String get gearMachine => 'मेसिन वा केबल';

  @override
  String get stopFigure => 'चाल रोक्नुहोस्';

  @override
  String get playFigure => 'चाल देखाउनुहोस्';

  @override
  String get figureStart => 'सुरु';

  @override
  String get figureEnd => 'अन्त्य';

  @override
  String get tipsUnchecked =>
      'चित्र र सुझावहरू CaloLens ले बनाएका हुन्। अहिलेसम्म कुनै प्रशिक्षकले यी जाँचेका छैनन्।';

  @override
  String get tipsInEnglish =>
      'सुझावहरू अहिलेलाई अङ्ग्रेजी र हिन्दीमा मात्र छन्।';

  @override
  String get logScan => 'स्क्यान';

  @override
  String get scanTitle => 'प्याकेट स्क्यान गर्नुहोस्';

  @override
  String get scanPoint => 'बारकोड वा पोषण तालिका';

  @override
  String get scanPointTable => 'क्यामेरा पोषण तालिकातिर राख्नुहोस्';

  @override
  String get scanReading => 'तालिका पढिँदै छ, फोन नहल्लाउनुहोस्';

  @override
  String get scanReadingPhoto => 'फोटो पढिँदै छ';

  @override
  String get scanReadTable => 'बरु तालिका पढ्नुहोस्';

  @override
  String get scanNowTable => 'अब पोषण तालिका';

  @override
  String get scanNotFound =>
      'Open Food Facts मा यो बारकोड अझै छैन। क्यामेरा पोषण तालिकातिर राख्नुहोस्। त्यसपछि यो खानेकुरा तपाईंको सूचीमा रहन्छ र फेरि प्रयोग गर्न सकिन्छ।';

  @override
  String get scanNoValues =>
      'Open Food Facts मा यो उत्पादन छ, तर यसको पोषण विवरण छैन वा गलत छ। क्यामेरा प्याकेटको पोषण तालिकातिर राख्नुहोस्।';

  @override
  String get scanTableOffline =>
      'वा क्यामेरा पोषण तालिकातिर राख्नुहोस्। यो इन्टरनेटबिना पनि चल्छ।';

  @override
  String get scanType => 'पोषण विवरण टाइप गर्नुहोस्';

  @override
  String get scanUnclear => 'तालिका पढ्न गाह्रो भयो';

  @override
  String get scanUnclearTip =>
      'फोन नजिक र सीधा राख्नुहोस्, उज्यालो नटल्किने गरी।';

  @override
  String scanMissing(String names) {
    return 'भेटिएन: $names।';
  }

  @override
  String get scanNoTable => 'पोषण तालिका भेटिएन';

  @override
  String get scanNoTableTip =>
      'फोटोमा पूरै तालिका आउनुपर्छ। लेखाइ अङ्ग्रेजीमा र स्पष्ट हुनुपर्छ।';

  @override
  String scanReadWith(String provider) {
    return '$provider लाई पढ्न दिनुहोस्';
  }

  @override
  String scanAsking(String provider) {
    return '$provider ले तालिका पढ्दै छ';
  }

  @override
  String get scanTableRead => 'तालिका पढियो';

  @override
  String get scanNumber => 'वा बारकोड टाइप गर्नुहोस्';

  @override
  String get scanAgain => 'फेरि स्क्यान गर्नुहोस्';

  @override
  String get scanTableOpen => 'संख्या जाँच्न ट्याप गर्नुहोस्।';

  @override
  String get scanPrivacy =>
      'तालिकाहरू यही फोनमा पढिन्छन्। बारकोड नम्बर मात्र पठाइन्छ, त्यो पनि Open Food Facts मा। त्यहाँको डेटा स्वयंसेवकहरूले राखेका हुन्, त्यसैले लेबलसँग भिडाएर हेर्नुहोस्।';

  @override
  String get scanRowNote => 'पोषण तालिकाबाट यो फारम भर्छ';

  @override
  String get labelPhoto => 'पोषण तालिका';

  @override
  String get labelPhotoOpen => 'पोषण तालिकाको फोटो, खोल्नुहोस्';

  @override
  String get labelCompare => 'संख्याहरू फोटोसँग भिडाएर हेर्नुहोस्।';

  @override
  String labelDoubts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'फोटोसँग भिडाएर हेर्नुहोस्। $count वटा संख्या जाँच्नुपर्छ।',
      one: 'फोटोसँग भिडाएर हेर्नुहोस्। 1 वटा संख्या जाँच्नुपर्छ।',
    );
    return '$_temp0';
  }

  @override
  String get labelCheck => 'जाँच्नुहोस्';

  @override
  String get labelNotRead => 'पढ्न सकिएन। टाइप गर्नुहोस्।';

  @override
  String get hundredMl => '100 ml';

  @override
  String get frontPhoto => 'अगाडिको फोटो';

  @override
  String get frontNoName =>
      'नाम पढ्न सकिएन। तर यो फोटो अब यस खानेकुराको फोटोका रूपमा रहन्छ।';

  @override
  String get units => 'नापका एकाइ';

  @override
  String get unitsMetric => 'मेट्रिक';

  @override
  String get unitsUs => 'अमेरिकी';

  @override
  String get lockBackup => 'पासफ्रेजले ताला लगाउनुहोस्';

  @override
  String get lockBackupOn =>
      'पासफ्रेज थाहा भएको व्यक्तिले मात्र फाइल खोल्न सक्छ।';

  @override
  String get lockBackupOff => 'फाइल जोसँग हुन्छ, उसले यो पढ्न सक्छ।';

  @override
  String get backupPhotos => 'खानाका फोटो थप्नुहोस्';

  @override
  String backupPhotosNote(int count, String size) {
    return '$count फोटो, लगभग $size';
  }

  @override
  String get backupNoPhotos => 'अझै खानाका कुनै फोटो राखिएका छैनन्';

  @override
  String get backupSaving => 'सेभ गर्दै';

  @override
  String backupSavedOpen(String file) {
    return '$file\nयसलाई सुरक्षित ठाउँमा राख्नुहोस्। यो जोसँग हुन्छ, उसले पढ्न सक्छ।';
  }

  @override
  String photosRestored(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count फोटो फेरि आ-आफ्ना खानासँग आए।',
      one: '1 फोटो फेरि आफ्नो खानासँग आयो।',
    );
    return '$_temp0';
  }

  @override
  String get startSkip => 'छोड्नुहोस्';

  @override
  String get startNext => 'अगाडि';

  @override
  String get startNotNow => 'अहिले होइन';

  @override
  String get startLater => 'पछि';

  @override
  String startPageOf(int n, int all) {
    return '$all मध्ये पृष्ठ $n';
  }

  @override
  String get startSkipped =>
      'तपाईंका उत्तर राखिएका छन्। सेटिङबाट जुनसुकै बेला अगाडि बढ्न सकिन्छ।';

  @override
  String get typeNumber => 'लेख्न ट्याप गर्नुहोस्';

  @override
  String get startHello => 'नमस्ते।';

  @override
  String get startHelloNote =>
      'हामी तीनवटा थोप्ला हौं र हाम्रा केही प्रश्न छन्। हरेक उत्तर पछि बदल्न सकिन्छ।';

  @override
  String get startHaveBackup => 'मसँग ब्याकअप छ';

  @override
  String get startPlate => 'तपाईंको थालमा के छ?';

  @override
  String get startPlateNote =>
      'केही खानेकुरामा ट्याप गर्नुहोस्। चिया पनि गनिन्छ। माफ गर्नुहोस्।';

  @override
  String startPlateAdd(String food, String kcal) {
    return 'थालमा राख्नुहोस्: $food, $kcal kcal';
  }

  @override
  String get startPlateOff => 'अन्तिमको हटाउनुहोस्';

  @override
  String get startAte => 'मैले साँच्चै यो खाएँ';

  @override
  String get startPlaying => 'खेल मात्र थियो';

  @override
  String get startAteSaved => 'यो तपाईंको डायरीमा छ।';

  @override
  String get startKitchen => 'कुन खानामा घरको स्वाद आउँछ?';

  @override
  String get startKitchenNote =>
      'यसले तपाईंको खाना चिन्न मद्दत गर्छ। अरू खाना पनि ढुक्कले खानुहोस्।';

  @override
  String get startBothKitchens => 'दुवै';

  @override
  String get startAge => 'तपाईंको उमेर कति हो?';

  @override
  String get startAgeNote => 'केक सजावट मात्र हो।';

  @override
  String get startYoung =>
      'क्यालोरी क्याल्कुलेटर वयस्कका लागि मात्र हो, त्यसैले ती प्रश्न हामी छोड्छौं। बाँकी सबै तपाईंका लागि पनि हो।';

  @override
  String get startHeight => 'तपाईंको उचाइ कति हो?';

  @override
  String get startHeightNote => 'हरेक क्षण अझ अग्लो।';

  @override
  String get startWeight => 'तपाईंको तौल कति हो?';

  @override
  String get startWeightNote => 'सुरु गर्न एउटा संख्या, त्यति मात्र।';

  @override
  String get startFat => 'अनि शरीरको बोसो?';

  @override
  String get startFatNote =>
      'मोटामोटी संख्या भए पुग्छ। कति प्रोटिन चाहिन्छ भन्ने थाहा पाउन यसले मद्दत गर्छ।';

  @override
  String get startFatEstimate => 'अनुमान गरिदिनुहोस्';

  @override
  String get startFatChoose => 'छान्नुहोस् वा नाप्नुहोस्';

  @override
  String get startMove => 'तपाईं कति हिँडडुल गर्नुहुन्छ?';

  @override
  String get startTraining => 'के तपाईं वेट ट्रेनिङ गर्नुहुन्छ?';

  @override
  String get startTrainingNote => 'तरकारीको झोला बोकेको गनिँदैन। अहिलेलाई।';

  @override
  String startTrainingDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'हप्तामा $days दिन',
      zero: 'अहिले गर्दिनँ',
    );
    return '$_temp0';
  }

  @override
  String get startPlan => 'वर्कआउट प्लान चाहिन्छ?';

  @override
  String get startPlanNote => 'कुन दिन के गर्ने, यसले बताउँछ।';

  @override
  String get startPlanFits => 'तपाईंका दिनसँग मिल्छ';

  @override
  String get startPlanTake => 'यो प्लानअनुसार चल्नुहोस्';

  @override
  String get startNoPlan => 'प्लान चाहिँदैन';

  @override
  String get startAim => 'तपाईं के चाहनुहुन्छ?';

  @override
  String get startOwnNumber => 'मेरो आफ्नै संख्या छ';

  @override
  String get startCalculate => 'मेरा लागि हिसाब गर्नुहोस्';

  @override
  String get startOwnNote => 'सामान्य दिनमा तपाईंले खान चाहेको क्यालोरी।';

  @override
  String get startGoal => 'एउटा संख्यामा तपाईंको दिन';

  @override
  String get startApp => 'आफूअनुसार मिलाउनुहोस्';

  @override
  String get startAppNote => 'तीनवटा स्विच, हरेक थोप्लाको एउटा।';

  @override
  String get startLock => 'ब्याकअप फाइलमा ताला लगाउनुहोस्';

  @override
  String get startAi => 'बोल्नुहोस् वा फोटो खिच्नुहोस्';

  @override
  String get startAiNote =>
      'एउटा वाक्य वा फोटोबाट खाना लेखिन्छ। त्यसका लागि कुनै AI सेवाको API कुञ्जी चाहिन्छ। तपाईंले पठाएको कुरा मात्र त्यहाँ पुग्छ।';

  @override
  String get startAiConnect => 'जोड्नुहोस्';

  @override
  String startAiConnected(String name) {
    return '$name जोडियो।';
  }

  @override
  String get startReady => 'सबै तयार।';

  @override
  String get startReadyNote =>
      'थोप्लाहरू अब एकछिन सुत्छन्। तपाईं सुरु गर्न सक्नुहुन्छ।';

  @override
  String get startNoGoal => 'अहिलेसम्म लक्ष्य छैन। यो सेटिङमा भेटिन्छ।';

  @override
  String get startAgain => 'सुरुआत फेरि चलाउनुहोस्';

  @override
  String get startAgainNote =>
      'तपाईंका उत्तर भरिएका हुनेछन् र डायरीको खाना जस्ताको तस्तै रहनेछ।';

  @override
  String get logHoldTip =>
      'सुझाव: “लेख्नुहोस्” थिचिराखेर औंला माथि सार्नुहोस्, छिटो छान्न सकिन्छ।';

  @override
  String get notifications => 'सूचना';

  @override
  String get notificationsOff => 'सबै बन्द';

  @override
  String get notificationsNote => 'खाना, वर्कआउट, तौल र ब्याकअप';

  @override
  String get notificationsIntro =>
      'रिमाइन्डर यही फोनमा बन्छन्। तपाईंले के खानुभयो वा तपाईंको तौल कति छ, त्यसमा कहिल्यै देखिँदैन।';

  @override
  String get remindMeals => 'खाना अझै नलेखिएको भए';

  @override
  String get remindMealsNote => 'त्यो खाना अझै खाली भए मात्र';

  @override
  String remindAt(String time) {
    return '$time मा';
  }

  @override
  String remindUsual(String time) {
    return '$time मा, तपाईंको सधैंको समयपछि';
  }

  @override
  String get remindNever => 'तपाईं यो खाना लेख्नुहुन्न';

  @override
  String get remindFollow => 'मेरो सधैंको समयमा राख्नुहोस्';

  @override
  String get remindWorkout => 'वर्कआउटका दिन';

  @override
  String get remindWorkoutNote => 'तपाईंको प्लानका दिनमा';

  @override
  String get remindNoPlan => 'कुनै प्लानमा चल्न थालेपछि सुरु हुन्छ';

  @override
  String get remindRest => 'आरामको समय सकिँदा';

  @override
  String get remindRestNote => 'दुई सेटको बीचमा सङ्केत, स्क्रिन बन्द हुँदा पनि';

  @override
  String get remindRestOpen =>
      'एप खुला हुँदा मात्र। स्क्रिन बन्द हुँदा पनि सङ्केत पाउन फोनमा ठ्याक्कै समयमा सूचना दिने अनुमति चाहिन्छ।';

  @override
  String get remindAllow => 'अनुमति दिनुहोस्';

  @override
  String get remindWeight => 'हप्तामा एक पटक तौल';

  @override
  String get remindWeightNote => 'तपाईंले 7 दिनदेखि तौल नलिनुभएको भए मात्र';

  @override
  String get remindCheckIn => 'हरेक दुई हप्तामा प्रगति जाँच';

  @override
  String get remindCheckInNote => 'खाना र तौल पर्याप्त लेखिएका भए मात्र';

  @override
  String get remindBackup => 'महिनामा एक पटक ब्याकअप';

  @override
  String get remindBackupNote =>
      'अघिल्लो ब्याकअपपछि नयाँ खाना लेखिएका भए मात्र';

  @override
  String get remindBlocked =>
      'तपाईंको फोनले CaloLens का सूचना देखाउँदैन। फोनको सेटिङमा गएर अनुमति दिनुहोस्।';

  @override
  String get remindTest => 'टेस्ट सूचना पठाउनुहोस्';

  @override
  String get remindTestTitle => 'यो एउटा टेस्ट हो';

  @override
  String get remindTestBody => 'तपाईंका रिमाइन्डर यस्तै देखिन्छन्।';

  @override
  String get remindMissing => 'रिमाइन्डर आएन?';

  @override
  String get remindMissingBody =>
      'केही फोनले ब्याट्री जोगाउन रिमाइन्डर रोकेर राख्छन्। फोनको सेटिङ खोल्नुहोस्, CaloLens छान्नुहोस्, अनि यसलाई आफैं सुरु हुन र ब्याट्रीको रोकबिना चल्न अनुमति दिनुहोस्। रिमाइन्डर एक घण्टासम्म ढिलो पनि आउन सक्छ।';

  @override
  String get noticeMealBody =>
      'के खानुभयो? बोलेर भन्नुहोस्, वा फोटो खिच्नुहोस्।';

  @override
  String get noticeWorkout => 'वर्कआउटको दिन';

  @override
  String noticeWorkoutBody(String name) {
    return 'यसपछि: $name';
  }

  @override
  String get noticeRest => 'आरामको समय सकियो';

  @override
  String get noticeRestBody => 'अब अर्को सेटको समय';

  @override
  String get noticeWeight => 'तौल लिने समय भयो';

  @override
  String get noticeWeightBody =>
      'हप्तामा एक पटक भए पुग्छ। मुख्य कुरा ट्रेन्ड हो।';

  @override
  String get noticeCheckIn => 'दुई हप्ता पूरा भयो';

  @override
  String get noticeCheckInBody =>
      'तपाईंको लक्ष्य कस्तो चलिरहेको छ, हेर्नुहोस्।';

  @override
  String get noticeBackup => 'ब्याकअप सेभ गर्नुहोस्';

  @override
  String get noticeBackupBody => 'तपाईंको डायरी यही फोनमा मात्र छ।';

  @override
  String get startRemind => 'मलाई खाना लेख्न सम्झाउनुहोस्';

  @override
  String restLeft(String time) {
    return 'आराम: $time';
  }

  @override
  String restOver(String time) {
    return 'आराम $time अघि सकियो';
  }

  @override
  String restLength(String time) {
    return '$time को आराम। बदल्न ट्याप गर्नुहोस्।';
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
  String get startNew => 'क्यालोरी गन्नु तपाईंका लागि नयाँ कुरा हो?';

  @override
  String get startNewYes => 'हो, मलाई बुझाउनुहोस्';

  @override
  String get startNewYesNote => '5 वटा छोटा पेज';

  @override
  String get startNewNo => 'मैले पहिले पनि क्यालोरी गनेको छु';

  @override
  String get startNewNoNote => 'खाना कसरी लेख्ने, त्यति मात्र';

  @override
  String get startEnergy => 'क्यालोरी भनेको के हो?';

  @override
  String get startEnergyNote =>
      'थोरै ऊर्जा। यो खानाबाट पाइन्छ र तपाईंको शरीरले यसलाई खर्च गर्छ, सुतेको बेला पनि। एपमा यसलाई kcal लेखिन्छ।';

  @override
  String get startEnergySame =>
      'एक चम्चा तेलमा लगभग उत्तिकै ऊर्जा हुन्छ, जति यीमध्ये कुनै एउटामा हुन्छ:';

  @override
  String get startBalance => 'कम खाने, उत्तिकै कि बढी?';

  @override
  String get startBalanceNote => 'तपाईंको शरीरले खर्च गर्ने ऊर्जाको तुलनामा।';

  @override
  String get startLess => 'कम';

  @override
  String get startSame => 'उत्तिकै';

  @override
  String get startMore => 'बढी';

  @override
  String get startLessNote => 'केही हप्तामा तपाईंको तौल बिस्तारै घट्छ।';

  @override
  String get startSameNote => 'तपाईंको तौल लगभग उत्तिकै रहन्छ।';

  @override
  String get startMoreNote => 'केही हप्तामा तपाईंको तौल बिस्तारै बढ्छ।';

  @override
  String get startOneDay =>
      'एक दिनले धेरै कम फरक पार्छ। नुन र पानीले पनि तौल तलमाथि हुन्छ।';

  @override
  String get startThree => 'हामी प्रोटिन, कार्ब र चिल्लो हौं।';

  @override
  String get startThreeNote =>
      'खानामा हामी तीनै जना मिसिएका हुन्छौं। हाम्रा रङ तपाईंले एपभरि देख्नुहुनेछ।';

  @override
  String get startProtein =>
      'शरीर बनाउँछ र मर्मत गर्छ। दाल, दही, अण्डा, पनिर, माछा।';

  @override
  String get startCarbs => 'छिटो पाइने ऊर्जा। भात, रोटी, फलफूल, चिनी।';

  @override
  String get startFatIs => 'थोरै ठाउँमा धेरै ऊर्जा। तेल, घिउ, काजु, बदाम।';

  @override
  String get startDay => 'दिनको एउटै संख्या';

  @override
  String get startDayNote =>
      'दिनभरमा करिब कति खाने, तपाईंको लक्ष्यले त्यही बताउँछ। यो उदाहरण मात्र हो।';

  @override
  String startDayOf(Object kcal) {
    return '$kcal मध्ये';
  }

  @override
  String get startDayWeek =>
      'अलि कम वा बढी भए पनि हुन्छ। एक दिन होइन, पूरा हप्ता हेरिन्छ।';

  @override
  String startLog(Object log) {
    return 'खाएपछि “$log” थिच्नुहोस्';
  }

  @override
  String get startLogNote =>
      'यो एपको सबैभन्दा तलको हरियो बटन हो। यहाँ थिचेर हेर्नुहोस्। केही पनि सेभ हुँदैन।';

  @override
  String get startLogEmpty => 'यहाँ अहिलेसम्म केही छैन';

  @override
  String get startWay => 'एउटा तरिका छान्नुहोस्';

  @override
  String get startWayNote =>
      'आवाज र फोटोका लागि AI सेवाको कुञ्जी चाहिन्छ। त्यसबारे हामी पछि बताउँछौं।';

  @override
  String get startCheck => 'एक पटक जाँच्नुहोस्';

  @override
  String get startCheckSaid => 'तपाईंले भन्नुभयो: “दाल र दुइटा रोटी।”';

  @override
  String get startCheckPhoto => 'तपाईंले आफ्नो थालको फोटो खिच्नुभयो।';

  @override
  String get startCheckSearch => 'तपाईंले “दाल” टाइप गर्नुभयो।';

  @override
  String get startCheckScan => 'तपाईंले क्यामेरा प्याकेटतिर राख्नुभयो।';

  @override
  String get startCheckNote =>
      'क्यालोरी खानेकुराको तालिकाबाट आउँछ। एपमा खानेकुरामा ट्याप गरेर त्यसलाई वा त्यसको मात्रा बदल्न सकिन्छ।';

  @override
  String get startLogged => 'बस, यत्ति हो।';

  @override
  String get startLoggedNote =>
      'हरेक खाना, खाजा र पेयपछि यसै गर्नुहोस्। केही नलेख्नुभन्दा अन्दाज लेख्नु राम्रो हो।';

  @override
  String get startOtherWay => 'अर्को तरिका हेर्नुहोस्';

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
