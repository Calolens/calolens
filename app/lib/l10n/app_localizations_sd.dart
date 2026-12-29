// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Sindhi (`sd`).
class AppLocalizationsSd extends AppLocalizations {
  AppLocalizationsSd([String locale = 'sd']) : super(locale);

  @override
  String get today => 'अॼु';

  @override
  String get yesterday => 'काल्ह';

  @override
  String get diary => 'डायरी';

  @override
  String get trends => 'रुझान';

  @override
  String get settings => 'सेटिंगूं';

  @override
  String get slotBreakfast => 'नेरनि';

  @override
  String get slotLunch => 'मंझंदि जी मानी';

  @override
  String get slotSnack => 'शाम जो नाश्तो';

  @override
  String get slotDinner => 'रात जी मानी';

  @override
  String kcal(String value) {
    return '$value kcal';
  }

  @override
  String get protein => 'प्रोटीन';

  @override
  String get carbs => 'कार्ब';

  @override
  String get fatName => 'चरॿी';

  @override
  String get fiber => 'फ़ाइबर';

  @override
  String get energy => 'ऊर्जा';

  @override
  String unitPiece(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'पीस',
      one: 'पीस',
    );
    return '$_temp0';
  }

  @override
  String unitKatori(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'कटोरियूं',
      one: 'कटोरी',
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
      other: 'प्लेटूं',
      one: 'प्लेट',
    );
    return '$_temp0';
  }

  @override
  String unitLadle(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'कड़छियूं',
      one: 'कड़छी',
    );
    return '$_temp0';
  }

  @override
  String get unitTablespoon => 'टेबलस्पून';

  @override
  String get unitTeaspoon => 'टीस्पून';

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
      other: 'सर्विंग',
      one: 'सर्विंग',
    );
    return '$_temp0';
  }

  @override
  String get fatNone => 'बिल्कुल न';

  @override
  String get fatLittle => 'थोरो';

  @override
  String get fatNormal => 'हमेशा जेतिरो';

  @override
  String get fatLots => 'घणो';

  @override
  String get fatQuestion => 'तेलु, गीहु या मखणु केतिरो हो?';

  @override
  String get sourceUsda => 'USDA';

  @override
  String get sourceUk => 'यूके जो खाधे जो डेटा';

  @override
  String get sourceRecipe => 'असां जी रेसिपी, हिकु अंदाज़ो';

  @override
  String get sourceOff => 'Open Food Facts';

  @override
  String get sourceUser => 'तव्हां जो खाधो';

  @override
  String get sourceAi => 'AI जो अंदाज़ो';

  @override
  String get cancel => 'रद्द करियो';

  @override
  String get save => 'सेव करियो';

  @override
  String get done => 'थी वियो';

  @override
  String get undo => 'अॻु जहिड़ो करियो';

  @override
  String get delete => 'मिटायो';

  @override
  String get remove => 'हटायो';

  @override
  String get add => 'शामिल करियो';

  @override
  String get search => 'ॻोल्हियो';

  @override
  String get clear => 'साफ़ करियो';

  @override
  String get tryAgain => 'वरी कोशिश करियो';

  @override
  String mealsLogged(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'भोजन लिखियल',
      one: 'भोजन लिखियल',
    );
    return '$_temp0';
  }

  @override
  String get setGoal => 'रोज़ जो लक्ष्य रखो';

  @override
  String copyPreviousDay(int count, String day) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$day जा $count भोजन कॉपी करियो',
      one: '$day जो $count भोजन कॉपी करियो',
    );
    return '$_temp0';
  }

  @override
  String copied(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count भोजन कॉपी थिया',
      one: '$count भोजन कॉपी थियो',
    );
    return '$_temp0';
  }

  @override
  String get logSpeak => 'ॻाल्हायो या टाइप करियो';

  @override
  String get logPhoto => 'फ़ोटो';

  @override
  String get logSearch => 'ॻोल्हियो';

  @override
  String added(String food) {
    return '$food: शामिल कयो वियो';
  }

  @override
  String get amount => 'मात्रा';

  @override
  String amountInvalid(String least, String most) {
    return '$least ऐं $most जे विच में मात्रा लिखो।';
  }

  @override
  String get addFavourite => 'पसंदीदा में शामिल करियो';

  @override
  String get removeFavourite => 'पसंदीदा मां हटायो';

  @override
  String get searchHint => 'खाधो ॻोल्हियो';

  @override
  String get favourites => 'पसंदीदा';

  @override
  String get recent => 'हाल ई में खाधल';

  @override
  String get searchFailed => 'ॻोल्हा न थी सघी।';

  @override
  String noResults(String query) {
    return '“$query” लाइ कुझु न मिलियो';
  }

  @override
  String get addOwnFood => 'पंहिंजो खाधो शामिल करियो';

  @override
  String get editFood => 'खाधो बदिलायो';

  @override
  String get notANumber => 'को अंगु लिखो।';

  @override
  String get valuesImplausible =>
      'इन्हनि जो वज़नु खाधे जे पंहिंजे वज़न खां बि वधीक आहे। अंग जांचियो।';

  @override
  String get aiEstimateNote =>
      'ही अंग AI जो अंदाज़ो आहिनि, खाधे जे डेटाबेस मां न आहिनि। सेव करण खां अॻु इन्हनि खे जांचियो।';

  @override
  String get foodName => 'खाधे जो नालो';

  @override
  String get usualMeasure => 'आम माप';

  @override
  String get speakTitle => 'ॻाल्हायो या टाइप करियो';

  @override
  String get speakHint => '2 इडलियूं, सांभर ऐं खंडु वारी फ़िल्टर कॉफ़ी';

  @override
  String get listeningStops => 'Listening. It stops when you are quiet.';

  @override
  String transcribing(String provider) {
    return '$provider तव्हां जी ॻाल्हि खे लिखत में बदिलाए रहियो आहे';
  }

  @override
  String analysing(String provider) {
    return '$provider खाधे जूं शयूं सुञाणे रहियो आहे';
  }

  @override
  String get matching => 'खाधे जी ॻोल्हा चालू आहे';

  @override
  String get speakNeedsProvider => 'AI प्रोवाइडर घुरिजे। चूंडण लाइ टैप करियो।';

  @override
  String get micDenied =>
      'CaloLens खे माइक इस्तेमाल करण जी इजाज़त न आहे। फ़ोन जी सेटिंगुनि में इजाज़त ॾियो, या पंहिंजो भोजन टाइप करियो।';

  @override
  String get micFailed => 'वरी कोशिश करियो, या पंहिंजो भोजन टाइप करियो।';

  @override
  String get noFoodInText =>
      'इन में को खाधो न मिलियो। डिशुनि जा नाला लिखो, जीअं “2 इडलियूं ऐं सांभर”।';

  @override
  String get workOffline => 'हिन फ़ोन ते ई सुञाणियो';

  @override
  String get findFoods => 'खाधो ॻोल्हियो';

  @override
  String get staysOnPhone =>
      'हिन फ़ोन ते सुञातो वियो। कुझु बि नथो मोकिलियो वञे।';

  @override
  String textGoesTo(String provider) {
    return 'तव्हां जा लफ़्ज़ तव्हां जी कुंजीअ सां $provider खे वञनि था।';
  }

  @override
  String get openAiSettings => 'AI सेटिंगूं खोलियो';

  @override
  String get photoTitle => 'भोजन जो फ़ोटो';

  @override
  String get photoTips => 'थोरो मथां खां, सुठी रोशनीअ में।';

  @override
  String get camera => 'कैमरा';

  @override
  String get gallery => 'गैलरी';

  @override
  String get noteOptional => 'नोट (ज़रूरी न)';

  @override
  String get noteHint => 'गीह में रधल, अधु खाधल';

  @override
  String get cameraFailed => 'वरी कोशिश करियो, या गैलरीअ मां फ़ोटो चूंडियो।';

  @override
  String get photoUnreadable =>
      'हीअ फ़ाइल अहिड़ो फ़ोटो न आहे, जंहिं खे ऐप पढ़ी सघे।';

  @override
  String get noFoodInPhoto => 'ॿियो फ़ोटो आज़मायो, या खाधो ॻोल्हियो।';

  @override
  String photoGoesTo(String provider) {
    return 'फ़ोटो तव्हां जी कुंजीअ सां $provider खे वञे थो, जॻह जी ॼाण खां सवाइ।';
  }

  @override
  String get mealPhoto => 'तव्हां जे भोजन जो फ़ोटो';

  @override
  String get reviewTitle => 'पंहिंजो भोजन जांचियो';

  @override
  String get editMeal => 'भोजन बदिलायो';

  @override
  String pleaseCheck(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count जी जांच बाक़ी',
      one: 'महरबानी करे जांचियो',
    );
    return '$_temp0';
  }

  @override
  String get decisionsFailed => 'AI अध में रुकिजी वियो, इनकरे हर शइ जांचियो।';

  @override
  String youSaid(String text) {
    return '“$text”';
  }

  @override
  String get workedOutHere => 'हिन फ़ोन ते हिसाबु कयल';

  @override
  String sentTo(String provider) {
    return 'तव्हां जी कुंजीअ सां $provider खे मोकिलियल';
  }

  @override
  String get addFood => 'खाधो शामिल करियो';

  @override
  String get photoLimits =>
      'फ़ोटो में लिकल तेलु या हेठां रखियल खाधो नथो ॾिसिजे, इनकरे मात्राऊं अंदाज़ो आहिनि।';

  @override
  String removed(String food) {
    return '$food: हटायो वियो';
  }

  @override
  String get mealDeleted => 'भोजन मिटायो वियो';

  @override
  String get mealNotDeleted => 'भोजन न मिटियो। वरी कोशिश करियो।';

  @override
  String get changeFood => 'खाधो बदिलायो';

  @override
  String heardAs(String name) {
    return '“$name” मां';
  }

  @override
  String askFood(String name) {
    return '“$name” इन्हनि मां कहिड़ी शइ आहे?';
  }

  @override
  String get somethingElse => 'का ॿी शइ';

  @override
  String get askAmount => 'केतिरो हो?';

  @override
  String get askHidden => 'थी सघे थो त कुझु लिकल हुजे। केतिरो हो?';

  @override
  String noMatch(String name) {
    return '“$name” लाइ कुझु न मिलियो';
  }

  @override
  String chooseFirst(String name) {
    return '“$name” लाइ खाधो चूंडियो या उन खे हटायो।';
  }

  @override
  String askForEstimate(String provider) {
    return '$provider खां अंदाज़ो पुछो';
  }

  @override
  String rangeAndMacros(String low, String high, String protein) {
    return 'शायद $low खां $high, $protein g प्रोटीन सां';
  }

  @override
  String get saveMeal => 'भोजन सेव करियो';

  @override
  String get mealMissing => 'हीउ भोजन हाणे तव्हां जी डायरीअ में न आहे।';

  @override
  String get savedTitle => 'भोजन सेव थी वियो';

  @override
  String get writingSummary => 'सारु लिखिजी रहियो आहे';

  @override
  String writtenBy(String provider) {
    return 'तव्हां जे पक्के कयल अंगनि मां $provider जो लिखियल';
  }

  @override
  String get readAloud => 'पढ़ी ॿुधायो';

  @override
  String get preparingVoice => 'आवाज़ु तैयार थी रहियो आहे';

  @override
  String summaryPlain(String foods) {
    return 'तव्हां डायरीअ में लिखियो: $foods।';
  }

  @override
  String summaryTemplate(
    String foods,
    String kcal,
    String protein,
    String carbs,
    String fat,
  ) {
    return '$foods: $kcal kcal, जंहिं में $protein g प्रोटीन, $carbs g कार्ब ऐं $fat g चरॿी आहे।';
  }

  @override
  String get lookUp => 'ॻोल्हियो';

  @override
  String get barcodeInvalid => 'खाधे जे बारकोड में 8 खां 14 अंग हूंदा आहिनि।';

  @override
  String get barcodeOffline =>
      'पंहिंजो कनेक्शन जांचियो। अॻु स्कैन कयल प्रोडक्ट इंटरनेट खां सवाइ बि हलनि था।';

  @override
  String get barcodeUnavailable =>
      'Open Food Facts जवाबु नथो ॾिए। थोरी देर खां पोइ वरी कोशिश करियो।';

  @override
  String get barcodeOff =>
      'हीउ प्रोडक्ट तव्हां जे फ़ोन में सेव थियल न आहे। ॻोल्हण सां सिर्फ़ बारकोड नंबर Open Food Facts खे मोकिलियो वञे थो।';

  @override
  String lastDays(int count) {
    return '$count ॾींहं';
  }

  @override
  String get trendsEmpty => 'हिन पेज खे भरण लाइ कुझु भोजन लिखो।';

  @override
  String get weight => 'वज़नु';

  @override
  String weightInvalid(String least, String most) {
    return '$least ऐं $most जे विच में वज़नु लिखो।';
  }

  @override
  String get goalTitle => 'रोज़ जो लक्ष्य';

  @override
  String get goalCalculate => 'हिसाबु करियो';

  @override
  String get goalOwn => 'मुंहिंजो अंगु';

  @override
  String get dailyEnergy => 'मुंहिंजो लक्ष्य';

  @override
  String get age => 'उमिरि';

  @override
  String get height => 'क़दु';

  @override
  String get sex => 'लिंग';

  @override
  String get sexHelp =>
      'सिर्फ़ फ़ॉर्मूले लाइ। जवाबु न हुजे त फ़ॉर्मूलो विच वारो अंगु वठे थो।';

  @override
  String get female => 'औरत';

  @override
  String get male => 'मर्दु';

  @override
  String get preferNotToSay => 'जवाबु न';

  @override
  String get activity => 'मुंहिंजी हलचल';

  @override
  String get activitySedentary => 'घणो करे वेही रहणु';

  @override
  String get pace => 'मूंखे छा खपे';

  @override
  String get goalAdultsOnly =>
      'हीउ कैलकुलेटर बालिग़नि लाइ ठहियल आहे। जेकॾहिं तव्हां जी उमिरि 18 सालनि खां घटि आहे, त महरबानी करे डॉक्टर या डाइटीशियन खां पुछो।';

  @override
  String perDay(String kcal) {
    return 'रोज़ु $kcal kcal';
  }

  @override
  String maintenance(String kcal) {
    return 'तव्हां शायद रोज़ु अटिकल $kcal kcal ख़र्च करियो था।';
  }

  @override
  String warnFloor(String kcal) {
    return 'ऐप $kcal kcal खां घटि लक्ष्य नथी रखे। इन खां घटि खाइणो हुजे, त डॉक्टर सां गॾिजी योजना ठाहियो।';
  }

  @override
  String get warnDeficit =>
      'तव्हां शायद जेतिरी ऊर्जा ख़र्च करियो था, हीउ उन खां तमामु घटि आहे। धीमी रफ़्तार क़ाइमु रखणु वधीक सवलो आहे।';

  @override
  String get warnUnderweight =>
      'तव्हां जो वज़नु तव्हां जे क़द जे हिसाब सां अॻु ई घटि आहे। वधीक घटाइण खां अॻु महरबानी करे डॉक्टर सां ॻाल्हायो।';

  @override
  String get notMedical =>
      'CaloLens अंदाज़ा ॾिए थी, डॉक्टरी सलाह न। जेकॾहिं तव्हां गर्भवती या बीमार आहियो, या तव्हां खे कॾहिं ईटिंग डिसऑर्डर रहियो आहे, त महरबानी करे पहिरीं कंहिं माहिर खां पुछो।';

  @override
  String get saveGoal => 'लक्ष्य सेव करियो';

  @override
  String get inUse => 'इस्तेमाल में';

  @override
  String get offlineNow => 'सिर्फ़ हीउ फ़ोन';

  @override
  String agreeAgain(String provider) {
    return '$provider हिकु भेरो वरी तव्हां जी मंज़ूरीअ जे इंतज़ार में आहे';
  }

  @override
  String get customServer => 'तव्हां जो पंहिंजो सर्वर';

  @override
  String get sarvamNote => 'सभु कुझु, भारती ॿोलियुनि लाइ ठहियल';

  @override
  String get openaiNote => 'फ़ोटो ऐं आवाज़ु, पढ़ी ॿुधाइणु न';

  @override
  String get anthropicNote => 'फ़ोटो ऐं लिखत, आवाज़ु न';

  @override
  String get customNote => 'OpenAI सां ठहिकंदड़ को बि पतो';

  @override
  String get sarvamData =>
      'फ़ोटो लाइ Sarvam जे सर्वरनि ते हलंदड़ ओपन मॉडल इस्तेमाल थियनि था। ट्रेनिंग बाबत Sarvam जा दस्तावेज़ हिक ॿिए सां नथा मिलनि। उन जी प्राइवेसी पॉलिसी चवे थी त जेसिताईं तव्हां मना न करियो, सामग्री इस्तेमाल थिए थी। उन जो लाइसेंस चवे थो त जेसिताईं तव्हां इजाज़त न ॾियो, सामग्री इस्तेमाल नथी थिए। पंहिंजे Sarvam खाते में सेटिंग जांचियो।';

  @override
  String get openaiData =>
      'तव्हां जो डेटा केतिरो वक़्तु रखियो वेंदो ऐं कीअं इस्तेमाल थींदो, इहो OpenAI जा पंहिंजा नियम तय कनि था। मंज़ूरी ॾियण खां अॻु उन जी प्राइवेसी पॉलिसी पढ़ो।';

  @override
  String get anthropicData =>
      'तव्हां जो डेटा केतिरो वक़्तु रखियो वेंदो ऐं कीअं इस्तेमाल थींदो, इहो Anthropic जा पंहिंजा नियम तय कनि था। डिफ़ॉल्ट मॉडल लाइ डेटा 30 ॾींहं रखणु ज़रूरी आहे। मंज़ूरी ॾियण खां अॻु उन जी प्राइवेसी पॉलिसी पढ़ो।';

  @override
  String get customData =>
      'जेको बि हीउ सर्वर हलाए थो, उहो तव्हां जो मोकिलियल डेटा पढ़ी सघे थो। सिर्फ़ उहो सर्वर इस्तेमाल करियो, जंहिं ते तव्हां खे भरोसो हुजे।';

  @override
  String get sendsPhoto =>
      'भोजन जा उहे फ़ोटो, जेके तव्हां जांच लाइ चूंडियो था, नंढा करे ऐं जॻह जी ॼाण खां सवाइ';

  @override
  String get sendsVoice =>
      'आवाज़ जूं रिकॉर्डिंगूं, जेके हीउ फ़ोन मोकिलण खां तुरंतु पोइ मिटाए थो';

  @override
  String get sendsNumbers =>
      'जेको तव्हां टाइप करियो था, ऐं जेको खाधो तव्हां सभ खां घणो खाओ था। सार लाइ: सेव थियल भोजन, सॼे ॾींहं जो जोड़ु ऐं तव्हां जो लक्ष्य';

  @override
  String get neverSends => 'तव्हां जो वज़नु या ॿियनि ॾींहनि जा भोजन कॾहिं बि न';

  @override
  String get getKey => 'कुंजी वठो';

  @override
  String get readPrivacyPolicy => 'प्राइवेसी पॉलिसी';

  @override
  String get serverAddress => 'सर्वर जो पतो';

  @override
  String get apiKey => 'API कुंजी';

  @override
  String get apiKeyOptional => 'API कुंजी, जेकॾहिं हुजे';

  @override
  String get keySaved => 'हिक कुंजी सेव थियल आहे। उहा ई रखण लाइ ख़ाली छॾियो।';

  @override
  String get keyStored =>
      'सिर्फ़ हिन फ़ोन जी सुरक्षित स्टोरेज में रखियल। इस्तेमाल जा पैसा तव्हां जो प्रोवाइडर वठंदो आहे।';

  @override
  String get jobPhoto => 'फ़ोटो';

  @override
  String get jobText => 'लफ़्ज़';

  @override
  String get jobPhotoDecision => 'फ़ोटो मां चूंड';

  @override
  String get jobTextDecision => 'लफ़्ज़नि मां चूंड';

  @override
  String get jobSummary => 'सार';

  @override
  String get jobSpeech => 'आवाज़ मां लिखत';

  @override
  String get jobVoice => 'पढ़ी ॿुधाइणु';

  @override
  String get adultConfirm => 'मुंहिंजी उमिरि 18 साल या वधीक आहे';

  @override
  String consent(String provider) {
    return '$provider खे हीउ डेटा मोकिलणु मूंखे मंज़ूर आहे';
  }

  @override
  String get httpsNeeded => 'अहिड़ो पतो लिखो, जेको https:// सां शुरू थिए';

  @override
  String get modelNeeded => 'हिन सर्वर का बि लिस्ट न ॾिनी। मॉडल जो नालो लिखो।';

  @override
  String get keyNeeded => 'पंहिंजी API कुंजी लिखो।';

  @override
  String get checkingKey => 'कुंजीअ जी जांच थी रही आहे';

  @override
  String get checkAndUse => 'कुंजी जांचे इस्तेमाल करियो';

  @override
  String providerReady(String provider) {
    return '$provider तैयार आहे';
  }

  @override
  String get keyRemoved => 'कुंजी हिन फ़ोन तां हटाई वई';

  @override
  String get removeKey => 'कुंजी ऐं मंज़ूरी हटायो';

  @override
  String errorAuth(String provider) {
    return '$provider कुंजी क़बूल न कई। जांचियो त कुंजी पूरी ऐं अञा चालू आहे।';
  }

  @override
  String errorPayment(String provider) {
    return 'तव्हां जे $provider खाते में क्रेडिट ख़तम थी वियो आहे।';
  }

  @override
  String errorRateLimited(String provider) {
    return '$provider खे तव्हां जे खाते मां तमामु घणियूं रिक्वेस्टूं मिली रहियूं आहिनि। हिकु मिंटु तरसो ऐं वरी कोशिश करियो।';
  }

  @override
  String errorModel(String provider) {
    return 'ऐप में रखियल मॉडल खे $provider नथो सुञाणे। ॿियो मॉडल चूंडियो।';
  }

  @override
  String errorRefused(String provider) {
    return '$provider जवाबु ॾियण खां इनकार कयो। ॿिए नमूने कोशिश करियो।';
  }

  @override
  String get errorTooLarge =>
      'हीउ मोकिलण लाइ तमामु वॾो आहे। नंढो फ़ोटो आज़मायो।';

  @override
  String errorNetwork(String provider) {
    return '$provider सां कनेक्शन न थी सघियो। पंहिंजो कनेक्शन जांचियो।';
  }

  @override
  String errorTimeout(String provider) {
    return '$provider जवाबु ॾियण में घणो वक़्तु लॻायो। वरी कोशिश करियो।';
  }

  @override
  String get errorNoSpeech =>
      'फ़ोन खे वधीक वेझो रखी वरी कोशिश करियो, या पंहिंजो भोजन टाइप करियो।';

  @override
  String errorBadResponse(String provider) {
    return '$provider जो जवाबु ऐप इस्तेमाल न करे सघी। वरी कोशिश करियो।';
  }

  @override
  String errorServer(String provider) {
    return '$provider में हिन वक़्त को मसइलो आहे। थोरी देर खां पोइ वरी कोशिश करियो।';
  }

  @override
  String get errorNotFood => 'AI हिन खाधे खे नथो सुञाणे। इहो पाण शामिल करियो।';

  @override
  String get errorCancelled => 'रोकियो वियो।';

  @override
  String get backupTitle => 'बैकअप';

  @override
  String get backupIntro =>
      'हिक फ़ाइल, जेका सुरक्षित रखो या नएं फ़ोन में खणी वञो।';

  @override
  String get passphrase => 'पासवर्ड';

  @override
  String get passphraseAgain => 'साॻियो पासवर्ड वरी';

  @override
  String passphraseShort(int count) {
    return 'घटि में घटि $count अखर लिखो।';
  }

  @override
  String get passphraseMismatch => 'ॿई पासवर्ड अलॻ आहिनि।';

  @override
  String get passphraseNeeded => 'बैकअप जो पासवर्ड लिखो।';

  @override
  String get passphraseWarning =>
      'विञायल पासवर्ड को बि वापसि आणे नथो सघे। उन खे कंहिं सुरक्षित जॻह ते लिखी रखो।';

  @override
  String get showPassphrase => 'पासवर्ड ॾेखारियो';

  @override
  String get hidePassphrase => 'पासवर्ड लिकायो';

  @override
  String get createBackup => 'फ़ाइल सेव करियो';

  @override
  String get restoreBackup => 'वापसि आणियो';

  @override
  String get backupNotABackup =>
      'हीउ CaloLens जो बैकअप न आहे। ॿी फ़ाइल चूंडियो।';

  @override
  String get backupTooNew =>
      'हीउ बैकअप वधीक नएं वर्ज़न जो आहे। पहिरीं CaloLens खे अपडेट करियो।';

  @override
  String get backupWrongPassphrase =>
      'पासवर्ड ग़लत आहे, या फ़ाइल बदिलाई वई आहे।';

  @override
  String get backupDamaged => 'बैकअप ख़राब आहे। कुझु बि न बदिलियो आहे।';

  @override
  String get summaries => 'सार';

  @override
  String get aiSummaries => 'AI जा सार';

  @override
  String get aiSummariesNote =>
      'तव्हां जे पक्के कयल अंगनि मां तव्हां जे AI प्रोवाइडर जा लिखियल';

  @override
  String get summaryLanguage => 'सार जी ॿोली';

  @override
  String get foodISeeMost => 'मुंहिंजो आम खाधो';

  @override
  String get southIndian => 'ॾखिण भारती';

  @override
  String get northIndian => 'उतर भारती';

  @override
  String get privacyAndNumbers => 'प्राइवेसी ऐं अंग';

  @override
  String get hideNumbers => 'अंग लिकायो';

  @override
  String get hideNumbersNote => 'कैलोरियूं ॾिसण खां सवाइ पंहिंजो खाधो लिखो';

  @override
  String get keepPhotos => 'भोजन जा फ़ोटो रखो';

  @override
  String get keepPhotosNote =>
      'सिर्फ़ हिन फ़ोन ते। तव्हां हर फ़ोटो मिटाए सघो था।';

  @override
  String get barcodeLookup => 'पैकेट वारो खाधो ऑनलाइन ॻोल्हियो';

  @override
  String get barcodeLookupNote =>
      'बारकोड नंबर, या उहो लफ़्ज़ जेको तव्हां ॻोल्हियो था, Open Food Facts खे मोकिलियो वञे थो';

  @override
  String get dataTitle => 'डेटा';

  @override
  String get aiActivity => 'AI खे छा मोकिलियो वियो';

  @override
  String get privacyIntro =>
      'हीअ लिस्ट तव्हां जे फ़ोन ते ई रहे थी। फ़ोटो ऐं रिकॉर्डिंगूं इन में नथियूं रखियूं वञनि।';

  @override
  String get nothingSent => 'लिस्ट ख़ाली आहे।';

  @override
  String requests(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count रिक्वेस्टूं',
      one: '$count रिक्वेस्ट',
    );
    return '$_temp0';
  }

  @override
  String get latestRequests => 'ताज़ियूं रिक्वेस्टूं';

  @override
  String get failed => 'नाकाम';

  @override
  String get kindPhoto => 'भोजन जो फ़ोटो';

  @override
  String get kindText => 'टाइप कयल या ॻाल्हायल लफ़्ज़';

  @override
  String get kindDecide => 'भोजन बाबत सवाल';

  @override
  String get kindSummary => 'सार लाइ भोजन जा अंग';

  @override
  String get kindSpeech => 'आवाज़ जी रिकॉर्डिंग';

  @override
  String get kindVoice => 'पढ़ी ॿुधाइण लाइ सार जी लिखत';

  @override
  String get kindEstimate => 'खाधे जो नालो';

  @override
  String get deleteHistory => 'हीअ हिस्ट्री मिटायो';

  @override
  String get deleteHistoryBody =>
      'इन खे मिटाइण सां उहो नथो मिटिजे, जेको शायद प्रोवाइडर पाण वटि रखियो हुजे।';

  @override
  String get sourcesTitle => 'डेटा ऐं लाइसेंस';

  @override
  String get usdaBody =>
      'घणे बुनियादी खाधे जो डेटा अमेरिका जे कृषि विभाग (USDA) खां आहे। हीउ डेटा पब्लिक डोमेन (CC0) में आहे। USDA हिन ऐप जी ताईद नथो करे।';

  @override
  String get recipesTitle => 'CaloLens जूं रेसिपियूं';

  @override
  String get recipesBody =>
      'भारती डिशुनि जो हिसाबु असां जी पंहिंजियुनि रेसिपियुनि ऐं USDA ऐं यूके जे डेटा जी सामग्रीअ मां कयल आहे। इहे पहिरियां ड्राफ़्ट आहिनि, जिनि खे अञा कंहिं बि तोरे न जांचियो आहे। तव्हां जो पचाइणु घणो अलॻ थी सघे थो, सभ खां वधीक तेल में।';

  @override
  String get offBody =>
      'पैकेट वारो खाधो Open Food Facts ऐं उन जे स्वयंसेवकनि खां अचे थो, Open Database License (ODbL) हेठि। उहो ॿिए खाधे खां अलॻ रखियो वञे थो।';

  @override
  String get rangesTitle => 'कैलोरियुनि जे दायरे बाबत';

  @override
  String get rangesBody =>
      'भोजन जांचण वक़्त जेको दायरो ॾिसिजे थो, उहो हिकु अनुमान आहे, मापियल ग़लती न: तोरियल खाधे लाइ अटिकल 10%, घर जे मापनि लाइ 20%, टाइप कयल या ॻाल्हायल मात्रा लाइ 25% ऐं फ़ोटो लाइ 35%।';

  @override
  String databaseVersion(String version) {
    return 'खाधे जो डेटाबेस $version';
  }

  @override
  String get softwareLicences => 'सॉफ़्टवेयर जा लाइसेंस';

  @override
  String get legalese => 'AGPL-3.0 लाइसेंस हेठि आज़ाद सॉफ़्टवेयर।';

  @override
  String get welcomeBody =>
      'भारती ऐं ॿियनि भोजननि जूं कैलोरियूं, हिन फ़ोन ते एन्क्रिप्ट थियल। न को खातो, न CaloLens जो को सर्वर।';

  @override
  String get quickMatch => 'झटपट सुञाण';

  @override
  String get quickMatchBody =>
      'हिन फ़ोन ते ई फ़ोटो मां डिशुनि जा नाला सुझाए थी, AI प्रोवाइडर ऐं इंटरनेट खां सवाइ। सही डिश ऐं मात्रा तव्हां चूंडियो था।';

  @override
  String get quickMatchAskBody =>
      'फ़ाइल Hugging Face तां अचे थी ऐं तव्हां जे फ़ोन में ओतिरी ई जॻह वठे थी। डेटा घटि हुजे त Wi-Fi इस्तेमाल करियो।';

  @override
  String get quickMatchFailed =>
      'डाउनलोड रुकिजी वियो। पंहिंजो कनेक्शन जांचियो, पोइ जिते रुकियो हो, उतां अॻिते हलायो।';

  @override
  String quickMatchRemove(int mb) {
    return 'हटायो ($mb MB)';
  }

  @override
  String get quickMatchUse => 'हिन फ़ोन ते सुझायो';

  @override
  String get quickMatchPick => 'इन्हनि मां कहिड़ी आहे?';

  @override
  String get quickMatchBroken =>
      'झटपट सुञाण हिन फ़ोन ते न हली। उन जे बदिरां खाधो ॻोल्हियो।';

  @override
  String get textSource =>
      'पोषण टेबलूं PaddlePaddle जे PP-OCRv6 सां पढ़ियूं वञनि थियूं, Apache 2.0 लाइसेंस हेठि। CaloLens उन खे फ़ोन लाइ बदिलायो आहे।';

  @override
  String get quickMatchSource =>
      'फ़ोटो मां सुझाव Google जे SigLIP 2 सां ॾिना वञनि था, जंहिं खे litert-community फ़ोन लाइ बदिलायो आहे, Apache 2.0 लाइसेंस हेठि।';

  @override
  String downloaded(int percent, int mb) {
    return '$mb MB मां $percent%';
  }

  @override
  String get startFailedTitle => 'तव्हां जी डायरी न खुली';

  @override
  String get startFailed =>
      'ऐप जो डेटा खोलण वक़्त का गड़बड़ थी। तव्हां जी डायरीअ में का बि तब्दीली न थी आहे।';

  @override
  String get startKeyLost =>
      'तव्हां जी डायरी खोलण वारी कुंजी मौजूद न आहे या नथी लॻे। फ़ोन रीस्टार्ट करण सां कॾहिं कॾहिं ठीकु थी वञे थो। तव्हां जी डायरीअ जी फ़ाइल में का बि तब्दीली न थी आहे।';

  @override
  String get startOver => 'नईं डायरी शुरू करियो';

  @override
  String get startOverTitle => 'नईं डायरी शुरू करियूं?';

  @override
  String get startOverBody =>
      'पुराणी डायरी मिटाई नथी वञे, पासे ते रखी वञे थी, पर ऐप हाणे उन खे पढ़ी न सघंदी। जेकॾहिं तव्हां वटि बैकअप फ़ाइल आहे, त उहा नईं डायरीअ में वापसि आणे सघो था।';

  @override
  String get addAgain => 'वरी शामिल करियो';

  @override
  String addedMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'खाधे जूं $count शयूं शामिल थियूं',
      one: 'खाधे जी $count शइ शामिल थी',
    );
    return '$_temp0';
  }

  @override
  String addTo(String slot) {
    return '$slot में शामिल करियो';
  }

  @override
  String chosen(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'खाधे जूं $count शयूं',
      one: 'खाधे जी $count शइ',
    );
    return '$_temp0';
  }

  @override
  String lessOf(String food) {
    return '$food: घटायो';
  }

  @override
  String moreOf(String food) {
    return '$food: वधायो';
  }

  @override
  String quickAdd(String food) {
    return '$food: शामिल करियो';
  }

  @override
  String quickRemove(String food) {
    return '$food: कढो';
  }

  @override
  String get chooseDay => 'ॾींहुं चूंडियो';

  @override
  String dayLogged(String day) {
    return '$day, कुझु लिखियल आहे';
  }

  @override
  String get setGoalNote => 'ॾिसो त हर ॾींहुं लक्ष्य जी भेट में कीअं रहियो';

  @override
  String get tryExample => 'इन्हनि मां को हिकु आज़मायो';

  @override
  String get example1 => '2 इडलियूं ऐं सांभर';

  @override
  String get example2 => 'दालि ऐं 2 रोटियूं';

  @override
  String get example3 => '1 प्लेट चिकन बिरयानी';

  @override
  String get log => 'लिखो';

  @override
  String ofGrams(String grams) {
    return '$grams g मां';
  }

  @override
  String get eatenToday => 'kcal अॼु खाधल';

  @override
  String get eatenThen => 'kcal खाधल';

  @override
  String kcalLeft(String kcal) {
    return '$kcal kcal बाक़ी';
  }

  @override
  String kcalOver(String kcal) {
    return '$kcal kcal वधीक';
  }

  @override
  String goalOf(String kcal) {
    return 'लक्ष्य $kcal';
  }

  @override
  String get offlineChoice => 'सिर्फ़ हीउ फ़ोन';

  @override
  String get offlineChoiceNote =>
      'कुझु बि नथो मोकिलियो वञे। टाइप करियो, ॻोल्हियो या स्कैन करियो';

  @override
  String get aiOff => 'AI बंद आहे';

  @override
  String nowInUse(String provider) {
    return '$provider इस्तेमाल में आहे';
  }

  @override
  String whatItGets(String provider) {
    return '$provider खे छा मिले थो';
  }

  @override
  String get whatServerGets => 'तव्हां जे सर्वर खे छा मिले थो';

  @override
  String get yourKey => 'तव्हां जी कुंजी';

  @override
  String get yourServer => 'तव्हां जो सर्वर';

  @override
  String get paste => 'पेस्ट करियो';

  @override
  String get nothingToPaste =>
      'पेस्ट करण लाइ कुझु बि न आहे। पहिरीं पंहिंजी कुंजी कॉपी करियो।';

  @override
  String get showKey => 'कुंजी ॾेखारियो';

  @override
  String get hideKey => 'कुंजी लिकायो';

  @override
  String get modelName => 'मॉडल जो नालो';

  @override
  String get modelNameHelp =>
      'पंहिंजे सर्वर जी लिस्ट मां चूंडण लाइ ख़ाली छॾियो';

  @override
  String get checkAndSave => 'जांचे सेव करियो';

  @override
  String get tickBoth => 'अॻिते वधण लाइ ॿिन्हीं ख़ाननि ते निशानु लॻायो';

  @override
  String get startDiary => 'मुंहिंजी डायरी शुरू करियो';

  @override
  String get quickMatchOffer => 'फ़ोटो मां डिशूं, इंटरनेट खां सवाइ';

  @override
  String get quickMatchOn => 'तैयार, इंटरनेट खां सवाइ हले थी';

  @override
  String get quickMatchStopped => 'पूरो न थियो';

  @override
  String downloadSize(int mb) {
    return '$mb MB डाउनलोड करियो';
  }

  @override
  String get continueDownload => 'डाउनलोड अॻिते हलायो';

  @override
  String get quickMatchRemoveTitle => 'झटपट सुञाण हटायूं?';

  @override
  String quickMatchRemoveBody(int mb) {
    return 'इन खे वरी इस्तेमाल करण लाइ $mb MB वरी डाउनलोड करिणा पवंदा।';
  }

  @override
  String get whatDidYouEat => 'तव्हां छा खाधो?';

  @override
  String get typeHint => 'या टाइप करियो, जीअं 3 डोसा ऐं चटणी';

  @override
  String get speakReady => 'टैप करियो ऐं ॻाल्हायो';

  @override
  String get speakReadyNote => 'पंहिंजी ॿोलीअ में ॿुधायो त छा खाधो';

  @override
  String secondsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count सेकंड बाक़ी',
      one: '$count सेकंड बाक़ी',
    );
    return '$_temp0';
  }

  @override
  String get writingDown => 'लिखिजी रहियो आहे';

  @override
  String get speakInstead => 'टाइप करण बदिरां ॻाल्हायो';

  @override
  String get speakSetUp => 'पंहिंजो भोजन ॻाल्हाए ॿुधायो';

  @override
  String get speakAgain => 'वरी ॻाल्हायो';

  @override
  String get noMicrophone => 'माइक बंद आहे';

  @override
  String get photoTipTitle => 'सॼी प्लेट फ़ोटो में आणियो';

  @override
  String get photoLoading => 'तैयार थी रहियो आहे';

  @override
  String get otherPhoto => 'ॿियो फ़ोटो चूंडियो';

  @override
  String get newPhoto => 'नओं फ़ोटो कढो';

  @override
  String get photoReaders => 'तव्हां जो फ़ोटो केरु ॾिसे?';

  @override
  String get photoAi => 'AI प्रोवाइडर';

  @override
  String get photoAiNote =>
      'हर खाधो ऐं उन जी मात्रा ॻोल्हे थो। तव्हां जी पंहिंजी कुंजी घुरिजे।';

  @override
  String get searchTheFood => 'खाधो ॻोल्हियो';

  @override
  String get noneOfThese => 'इन्हनि मां को न? ॻोल्हियो';

  @override
  String get noFoodTitle => 'को खाधो न मिलियो';

  @override
  String get cameraClosed => 'कैमरा न खुली';

  @override
  String get lookingUp => 'ॻोल्हा चालू आहे';

  @override
  String get chooseAmount => 'मात्रा चूंडियो';

  @override
  String get cameraStarting => 'कैमरा शुरू थी रही आहे';

  @override
  String get scannerDenied =>
      'CaloLens खे कैमरा इस्तेमाल करण जी इजाज़त न आहे। फ़ोन जी सेटिंगुनि में इजाज़त ॾियो, या नंबर टाइप करियो।';

  @override
  String get scannerFailed => 'वरी कोशिश करियो, या नंबर टाइप करियो।';

  @override
  String get lightOn => 'लाइट चालू करियो';

  @override
  String get lightOff => 'लाइट बंद करियो';

  @override
  String get barcodeDigits => '8 खां 14 अंग';

  @override
  String get barcodeOffTitle => 'ऑनलाइन ॻोल्हा बंद आहे';

  @override
  String get barcodeTurnOn => 'चालू करे ॻोल्हियो';

  @override
  String get failedKey => 'कुंजी नथी हले';

  @override
  String get failedCredit => 'क्रेडिट ख़तम';

  @override
  String get failedBusy => 'तमामु घणियूं रिक्वेस्टूं';

  @override
  String get failedModel => 'अणॼातल मॉडल';

  @override
  String get failedNetwork => 'कनेक्शन न आहे';

  @override
  String get failedSlow => 'घणो वक़्तु लॻी वियो';

  @override
  String get failedSpeech => 'को लफ़्ज़ु न ॿुधो वियो';

  @override
  String get failedOther => 'इहो न थी सघियो';

  @override
  String quickMatchNote(int mb) {
    return 'हिन फ़ोन ते डिशूं सुझाए थी, AI या इंटरनेट खां सवाइ। $mb MB।';
  }

  @override
  String get quickMatchLooking => 'हिन फ़ोन ते ॻोल्हा चालू आहे';

  @override
  String get kcalInMeal => 'kcal हिन भोजन में';

  @override
  String foodsInMeal(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'खाधे जूं शयूं हिन भोजन में',
      one: 'खाधे जी शइ हिन भोजन में',
    );
    return '$_temp0';
  }

  @override
  String get foods => 'खाधे जूं शयूं';

  @override
  String get mealNotSaved => 'भोजन सेव न थियो';

  @override
  String get changesNotSaved => 'तब्दीलियूं सेव न थियूं';

  @override
  String get saveFailed => 'भोजन सेव न थियो। वरी कोशिश करियो।';

  @override
  String fatNote(String level) {
    return 'तेलु या गीहु: $level';
  }

  @override
  String ourGuess(String amount) {
    return 'असां जो अंदाज़ो: $amount';
  }

  @override
  String get otherAmount => 'ॿी मात्रा';

  @override
  String get noFoodsLeft => 'हीउ भोजन ख़ाली आहे। सेव करण लाइ खाधो शामिल करियो।';

  @override
  String get searchFood => 'इहो ॻोल्हियो';

  @override
  String kcalFrom(String foods) {
    return 'kcal, हिननि मां: $foods';
  }

  @override
  String leftToday(String kcal) {
    return 'अॼु $kcal kcal बाक़ी';
  }

  @override
  String noSummary(String reason) {
    return 'हिन भेरे सारु न ठहियो। $reason';
  }

  @override
  String get stopReading => 'पढ़णु बंद करियो';

  @override
  String get kcalUnit => 'kcal';

  @override
  String get searchAnyLanguage => 'को बि खाधो, का बि ॿोली';

  @override
  String get searchAnyLanguageBody =>
      'ॻोल्हा इंटरनेट खां सवाइ हले थी। को हिकु आज़मायो:';

  @override
  String get tryEnglish => 'idli';

  @override
  String get tryMalayalam => 'ചോറ്';

  @override
  String get tryHindi => 'दाल';

  @override
  String get noResultsBody =>
      'घटि अखर या ॿी स्पेलिंग आज़मायो। या हिकु भेरो शामिल करियो, त अॻिते हिते ई मिलंदो।';

  @override
  String get dishesNote =>
      'डिशूं असां जी पंहिंजियुनि रेसिपियुनि मां आहिनि, जेके अञा ड्राफ़्ट आहिनि। बुनियादी खाधो USDA ऐं यूके मां आहे।';

  @override
  String get tagYours => 'तव्हां जो';

  @override
  String editNamed(String food) {
    return '$food: बदिलायो';
  }

  @override
  String get chosenFoods => 'चूंडियल शयूं';

  @override
  String get showChosen => 'चूंडियल शयूं ॾेखारियो';

  @override
  String takenOut(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'खाधे जूं $count शयूं कढियूं वयूं',
      one: 'खाधे जी $count शइ कढी वई',
    );
    return '$_temp0';
  }

  @override
  String get newFood => 'नओं खाधो';

  @override
  String get saveFood => 'खाधो सेव करियो';

  @override
  String get foodDeleted => 'खाधो मिटायो वियो। लिखियल भोजन रहनि था।';

  @override
  String get nameNeeded => 'खाधे खे को नालो ॾियो।';

  @override
  String get kcalNeeded => 'kcal लिखो।';

  @override
  String get energyIn => 'ऊर्जा';

  @override
  String get hundredGrams => '100 g';

  @override
  String oneOf(String unit) {
    return '1 $unit';
  }

  @override
  String oneWeighs(String unit) {
    return '1 $unit: वज़नु';
  }

  @override
  String get usualWeight => 'हीउ आम वज़नु आहे। तव्हां जो अलॻ हुजे त बदिलायो।';

  @override
  String get energyWorkedOut => 'प्रोटीन, कार्ब ऐं चरॿीअ मां हिसाबु कयल';

  @override
  String kcalTooHigh(String grams, String max) {
    return '$grams g खाधे में वधि में वधि $max kcal थी सघनि थियूं।';
  }

  @override
  String isForOne(String unit) {
    return 'इहो 1 $unit लाइ आहे';
  }

  @override
  String get macros => 'प्रोटीन, कार्ब ऐं चरॿी';

  @override
  String get optional => 'ज़रूरी न';

  @override
  String macrosAddUp(String kcal, String typed) {
    return 'इन्हनि जो जोड़ु अटिकल $kcal kcal आहे, $typed न।';
  }

  @override
  String useKcal(String kcal) {
    return '$kcal kcal रखो';
  }

  @override
  String get brandAndMeasure => 'ब्रांड ऐं माप';

  @override
  String get brand => 'ब्रांड';

  @override
  String get trendsAverage => 'kcal रोज़ु, सरासरी';

  @override
  String get trendsTodayOnly => 'kcal अॼु हिन वक़्त ताईं';

  @override
  String trendsOneDay(String day) {
    return 'kcal, $day';
  }

  @override
  String nearGoal(String goal) {
    return 'तव्हां जे लक्ष्य $goal जे वेझो।';
  }

  @override
  String underGoal(String kcal, String goal) {
    return 'तव्हां जे लक्ष्य $goal खां $kcal kcal घटि।';
  }

  @override
  String overGoal(String kcal, String goal) {
    return 'तव्हां जे लक्ष्य $goal खां $kcal kcal वधीक।';
  }

  @override
  String betweenDays(String low, String high) {
    return 'ॾींहं मूजिबु $low खां $high kcal जे विच में।';
  }

  @override
  String get averageSoon =>
      'तव्हां जी सरासरी पहिरिएं पूरे ॾींहं खां पोइ ॾिसिजे थी।';

  @override
  String fromFullDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count पूरनि ॾींहनि मां।',
      one: '$count पूरे ॾींहं मां।',
    );
    return '$_temp0';
  }

  @override
  String get todayLater => 'अॼु जो ॾींहुं पूरो थियण खां पोइ ॻणिबो।';

  @override
  String factsSoon(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ख़ास ॻाल्हियूं ॾिसण लाइ $count ॾींहं वधीक लिखो।',
      one: 'ख़ास ॻाल्हियूं ॾिसण लाइ $count ॾींहुं वधीक लिखो।',
    );
    return '$_temp0';
  }

  @override
  String factTarget(int hit, int days) {
    return '$days मां $hit ॾींहं लक्ष्य ते';
  }

  @override
  String factTargetNote(String goal) {
    return '$goal जे 10% अंदरि';
  }

  @override
  String factMore(String kcal) {
    return 'रोज़ु $kcal kcal वधीक';
  }

  @override
  String factLess(String kcal) {
    return 'रोज़ु $kcal kcal घटि';
  }

  @override
  String factThanBefore(int count) {
    return 'अॻु जे $count ॾींहनि जी भेट में';
  }

  @override
  String get factSame => 'अटिकल साॻी ऊर्जा';

  @override
  String factAsBefore(int count) {
    return 'अॻु जे $count ॾींहनि जेतिरी';
  }

  @override
  String factWeekendMore(String kcal) {
    return 'वीकएंड ते $kcal kcal वधीक';
  }

  @override
  String factWeekendLess(String kcal) {
    return 'वीकएंड ते $kcal kcal घटि';
  }

  @override
  String get factWeekendNote => 'हफ़्ते जे ॿियनि ॾींहनि जी भेट में';

  @override
  String factHighest(String day) {
    return 'सभ खां वधीक: $day';
  }

  @override
  String get factHighestToday => 'अॼु सभ खां वधीक';

  @override
  String factProtein(String grams) {
    return 'रोज़ु $grams g प्रोटीन';
  }

  @override
  String factProteinShort(String grams) {
    return '$grams g घटि';
  }

  @override
  String get factProteinNear => 'तव्हां जे लक्ष्य जे वेझो';

  @override
  String get factProteinReached => 'लक्ष्य पूरो थियो';

  @override
  String get touchBar => 'कंहिं ॾींहं खे ॾिसण लाइ उन जे बार खे छुहो';

  @override
  String get notLogged => 'लिखियल न आहे';

  @override
  String get todaySoFar => 'अॼु हिन वक़्त ताईं';

  @override
  String get goalWord => 'लक्ष्य';

  @override
  String get averageWord => 'सरासरी';

  @override
  String openDay(String day) {
    return '$day: खोलियो';
  }

  @override
  String barsWords(int days, String said, int empty) {
    String _temp0 = intl.Intl.pluralLogic(
      empty,
      locale: localeName,
      other: '$empty ॾींहं कुझु बि लिखियल न आहे।',
      one: '$empty ॾींहं कुझु बि लिखियल न आहे।',
      zero: 'हर ॾींहं कुझु लिखियल आहे।',
    );
    return '$days ॾींहनि जो बार चार्ट। $said। $_temp0';
  }

  @override
  String get averageDay => 'सरासरी ॾींहुं';

  @override
  String get macroShare =>
      'हर कार्ड ओतिरो भरिजे थो, जेतिरो तव्हां जी ऊर्जा में उन जो हिसो आहे।';

  @override
  String daysWithMeals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ॾींहं, जिनि में भोजन लिखियल आहे',
      one: 'ॾींहुं, जंहिं में भोजन लिखियल आहे',
    );
    return '$_temp0';
  }

  @override
  String ofLastDays(int count) {
    return 'पोयनि $count ॾींहनि मां।';
  }

  @override
  String factInARow(int count) {
    return 'लाॻीतो $count ॾींहं लिखियल';
  }

  @override
  String get upToToday => 'अॼु ताईं';

  @override
  String get upToYesterday => 'काल्ह ताईं';

  @override
  String factMost(String meal) {
    return 'सभ खां घणा भेरा लिखियल: $meal';
  }

  @override
  String onDays(int count) {
    return '$count ॾींहं';
  }

  @override
  String mealCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count भोजन',
      one: '$count भोजन',
    );
    return '$_temp0';
  }

  @override
  String get trendsEmptyTitle => 'पंहिंजे हफ़्ते सां मिलो';

  @override
  String get lookBack => 'वधीक पुराणा ॾींहं ॾिसो, या भोजन लिखो।';

  @override
  String get highestWord => 'सभ खां वधीक वारो ॾींहुं';

  @override
  String get logMeal => 'भोजन लिखो';

  @override
  String nothingInDays(int count) {
    return 'पोयनि $count ॾींहनि में कुझु बि न';
  }

  @override
  String showDays(int count) {
    return '$count ॾींहं ॾेखारियो';
  }

  @override
  String get trendsFailed =>
      'तव्हां जा ॾींहं लोड न थिया। तव्हां जी डायरीअ में का बि तब्दीली न थी आहे।';

  @override
  String get weightFailed => 'तव्हां जो वज़नु लोड न थियो।';

  @override
  String get weightFirst => 'पंहिंजो वज़नु शामिल करियो';

  @override
  String get weightFirstNote => 'ॾिसो त वक़्त सां कीअं बदिलिजे थो';

  @override
  String weightLess(String weight, String day) {
    return '$day खां $weight घटि';
  }

  @override
  String weightMore(String weight, String day) {
    return '$day खां $weight वधीक';
  }

  @override
  String weightSame(String day) {
    return 'अटिकल ओतिरो ई, जेतिरो $day ते हो';
  }

  @override
  String get weightNow => 'अॼु जो वज़नु';

  @override
  String get weightChangeToday => 'अॼु जो वज़नु बदिलायो';

  @override
  String get weightSaved => 'वज़नु सेव थी वियो';

  @override
  String get weightDeleted => 'वज़नु मिटायो वियो';

  @override
  String weightDelete(String day) {
    return '$day जो वज़नु मिटायो';
  }

  @override
  String weightWords(int count, String low, String high) {
    return 'तव्हां जे वज़न जो लाइन चार्ट। $low ऐं $high जे विच में, लिखियल वज़न: $count।';
  }

  @override
  String get goalNotSet => 'अञा रखियो न वियो आहे';

  @override
  String get goalIs => 'मुंहिंजो रोज़ जो लक्ष्य, kcal में';

  @override
  String get goalExample => 'हिकु मिसालु, रोज़ु kcal में';

  @override
  String get goalExampleNote => 'हेठि पंहिंजी उमिरि, क़दु ऐं वज़नु लिखो।';

  @override
  String get goalExampleOwn => 'जेको अंगु इस्तेमाल करणु चाहियो था, उहो लिखो।';

  @override
  String get goalOwnNote => 'हीउ अंगु तव्हां पाण चूंडियो आहे।';

  @override
  String get goalSplit =>
      'संतुलित ॾींहुं: 20% ऊर्जा प्रोटीन मां, 50% कार्ब मां, 30% चरॿीअ मां।';

  @override
  String get forAdults => 'कैलकुलेटर बालिग़नि लाइ आहे';

  @override
  String get aboutMe => 'मुंहिंजे बारे में';

  @override
  String get unitYears => 'साल';

  @override
  String get unitKcal => 'kcal रोज़ु';

  @override
  String unitHeight(String feet, String inches) {
    return 'cm ($feet ft $inches in)';
  }

  @override
  String get typeYours => 'पंहिंजो अंगु हिते लिखो।';

  @override
  String typeBetween(String min, String max) {
    return '$min खां $max ताईं को अंगु लिखो।';
  }

  @override
  String get aimLose => 'घटाइणु';

  @override
  String get aimKeep => 'साॻियो रखणु';

  @override
  String get aimGain => 'वधाइणु';

  @override
  String goalSaved(String kcal) {
    return 'तव्हां जो लक्ष्य रोज़ु $kcal kcal आहे';
  }

  @override
  String get removeGoal => 'लक्ष्य हटायो';

  @override
  String get goalRemoved => 'लक्ष्य हटायो वियो';

  @override
  String get backupNote => 'पंहिंजी डायरी फ़ाइल में सेव करियो, या वापसि आणियो';

  @override
  String get backupSave => 'सेव करियो';

  @override
  String get backupRestore => 'वापसि आणियो';

  @override
  String get backupHolds => 'फ़ाइल में';

  @override
  String get backupHoldsList => 'डायरी ऐं खाधो\nलक्ष्य ऐं वज़नु\nसेटिंगूं';

  @override
  String get backupLeavesOut => 'शामिल न आहिनि';

  @override
  String get backupLeavesOutList => 'API कुंजियूं\nAI जी हिस्ट्री';

  @override
  String get restoreIntro =>
      'बैकअप खे तव्हां जी डायरीअ में शामिल करे थो। कुझु बि नथो मिटायो वञे।';

  @override
  String get restoreAdds => 'शामिल करे थो';

  @override
  String get restoreAddsList => 'भोजन ऐं खाधो\nलक्ष्य ऐं वज़नु';

  @override
  String get restoreKeeps => 'क़ाइमु रखे थो';

  @override
  String get restoreKeepsList =>
      'तव्हां जा वधीक नवां भोजन\nतव्हां जूं API कुंजियूं\nतव्हां जा फ़ोटो';

  @override
  String get chooseBackup => 'फ़ाइल चूंडियो';

  @override
  String get chooseOtherBackup => 'ॿी फ़ाइल चूंडण लाइ टैप करियो';

  @override
  String get passphraseRepeat =>
      'ॿियो भेरो टाइप करियो, या जांचण लाइ अखि ते टैप करियो।';

  @override
  String passphraseHint(int count) {
    return '$count या वधीक अखर। हिकु नंढो जुमलो सुठो रहंदो आहे।';
  }

  @override
  String passphraseLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count अखर वधीक',
      one: '$count अखरु वधीक',
    );
    return '$_temp0';
  }

  @override
  String get passphraseGood => 'काफ़ी डिघो आहे। वधीक डिघो वधीक सुरक्षित आहे।';

  @override
  String get backupLocking => 'लॉक थी रहियो आहे';

  @override
  String get backupOpening => 'खुली रहियो आहे';

  @override
  String get backupIs => 'तव्हां जो बैकअप';

  @override
  String get backupSavedWord => 'सेव थी वियो';

  @override
  String backupSavedNote(String file) {
    return '$file\nफ़ाइल ऐं उन जो पासवर्ड ॿिनि सुरक्षित जॻहनि ते रखो।';
  }

  @override
  String mealsRestored(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'भोजन वापसि आया',
      one: 'भोजन वापसि आयो',
    );
    return '$_temp0';
  }

  @override
  String get backupNothingNew =>
      'हिन बैकअप जो हर भोजन ऐं खाधो तव्हां जी डायरीअ में अॻु ई मौजूद हो।';

  @override
  String backupUpToDate(int foods) {
    String _temp0 = intl.Intl.pluralLogic(
      foods,
      locale: localeName,
      other: ', ऐं उन में तव्हां जे पंहिंजे खाधे जूं $foods शयूं बि आहिनि',
      one: ', ऐं उन में तव्हां जे पंहिंजे खाधे जी $foods शइ बि आहे',
      zero: '',
    );
    return 'तव्हां जी डायरी अप टू डेट आहे$_temp0।';
  }

  @override
  String get aiSummariesOffline =>
      'तॾहिं शुरू थींदा, जॾहिं तव्हां लिखण वारो चूंडींदा';

  @override
  String get foodISeeMostNote => 'ॻोल्हण वक़्त इहे डिशूं पहिरीं अचनि थियूं।';

  @override
  String get aiActivityNote => 'हर रिक्वेस्ट, ऐं Sarvam AI लाइ अंदाज़न ख़र्चु';

  @override
  String get requestsSoFar => 'हिन लिस्ट में AI रिक्वेस्टूं';

  @override
  String get costSoFar => 'इन्हनि रिक्वेस्टुनि जो अंदाज़न ख़र्चु';

  @override
  String rupees(String amount) {
    return '₹$amount';
  }

  @override
  String get costNote =>
      'सिर्फ़ Sarvam, टैक्स खां अॻु, डिसंबर 2026 जी क़ीमतुनि मूजिबु। असुली ख़र्चु तव्हां जे Sarvam खाते में ॾिसिजे थो।';

  @override
  String get showOlder => 'वधीक पुराणियूं रिक्वेस्टूं ॾेखारियो';

  @override
  String get historyDeleted => 'हिस्ट्री मिटाई वई';

  @override
  String get historyFailed => 'लिस्ट पढ़िजी न सघी।';

  @override
  String get sourcesIntro => 'अंग किथां अचनि था, ऐं केतिरा पक्का आहिनि।';

  @override
  String get barcodeFoundNote => 'मिली वियो। मात्रा चूंडण लाइ टैप करियो।';

  @override
  String goalMacros(String protein, String carbs, String fat) {
    return '$protein g प्रोटीन, $carbs g कार्ब, $fat g चरॿी';
  }

  @override
  String quickMatchAskTitle(int mb) {
    return '$mb MB डाउनलोड करियूं?';
  }

  @override
  String get download => 'डाउनलोड करियो';

  @override
  String get openingDiary => 'तव्हां जी डायरी खुली रही आहे';

  @override
  String get startFailedAgain =>
      'फ़ोन रीस्टार्ट करियो, पोइ वरी कोशिश करियो। तव्हां जी डायरीअ जी फ़ाइल में का बि तब्दीली न थी आहे।';

  @override
  String get foodGone => 'हीउ खाधो हाणे तव्हां जे फ़ोन ते न आहे।';

  @override
  String get goBack => 'वापसि वञो';

  @override
  String get checkServerAndUse => 'सर्वर जांचे इस्तेमाल करियो';

  @override
  String get checkingServer => 'सर्वर जी जांच थी रही आहे';

  @override
  String get serverKeyStored =>
      'सिर्फ़ तॾहिं, जॾहिं तव्हां जो सर्वर कुंजी घुरे। हिन फ़ोन जी सुरक्षित स्टोरेज में रखी वेंदी आहे।';

  @override
  String get removeServer => 'हीउ सर्वर हटायो';

  @override
  String get serverRemoved => 'सर्वर हिन फ़ोन तां हटायो वियो';

  @override
  String get adultConfirmed => 'तव्हां जी उमिरि 18 साल या वधीक आहे';

  @override
  String consented(String provider) {
    return 'तव्हां $provider खे हीउ डेटा मोकिलण जी मंज़ूरी ॾिनी';
  }

  @override
  String get quickMatchDamaged => 'फ़ाइल ख़राब पहुती। उहा वरी डाउनलोड करियो।';

  @override
  String quickMatchFull(int mb) {
    return 'हिन फ़ोन में जॻह तमामु घटि आहे। $mb MB ख़ाली करियो, पोइ अॻिते हलायो।';
  }

  @override
  String get cancelDownload => 'डाउनलोड रद्द करियो';

  @override
  String get restoreKeepsSettings => 'तव्हां जूं सेटिंगूं';

  @override
  String get goalNotSaved => 'लक्ष्य सेव न थियो';

  @override
  String goalSavedWeight(String kcal, String weight) {
    return 'तव्हां जो लक्ष्य रोज़ु $kcal kcal आहे। वज़नु सेव थी वियो: $weight।';
  }

  @override
  String get todayWord => 'अॼु';

  @override
  String barsOnly(String day) {
    return 'सिर्फ़ $day लिखियल आहे';
  }

  @override
  String barsOneFull(String day) {
    return 'सिर्फ़ $day पूरो ॾींहुं आहे';
  }

  @override
  String barsEnds(String high, String low) {
    return 'सभ खां वधीक $high, सभ खां घटि $low';
  }

  @override
  String get barsSame => 'हर पूरे ॾींहं साॻियो';

  @override
  String barsMeals(int low, int high) {
    return 'रोज़ु $low खां $high भोजन';
  }

  @override
  String barsMealsSame(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count भोजन',
      one: '$count भोजन',
    );
    return 'रोज़ु $_temp0';
  }

  @override
  String get weightAboveZero => '0 g खां वधीक वज़नु लिखो।';

  @override
  String get foodNotSaved => 'खाधो सेव न थियो';

  @override
  String get searching => 'ॻोल्हा चालू आहे';

  @override
  String foodsFound(int count, String query) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'खाधे जूं $count शयूं',
      one: 'खाधे जी $count शइ',
    );
    return '“$query” लाइ $_temp0';
  }

  @override
  String saveMealOpen(int count) {
    return 'भोजन सेव करियो, $count जी जांच बाक़ी';
  }

  @override
  String get deleteMeal => 'भोजन मिटायो';

  @override
  String get savedMealEmpty =>
      'हीउ भोजन ख़ाली आहे। खाधो शामिल करियो या इन खे मिटायो।';

  @override
  String get whichMeal => 'हीउ कहिड़ो भोजन आहे?';

  @override
  String get micFailedTitle => 'माइक शुरू न थियो';

  @override
  String get micStarting => 'हिकु मिंटु';

  @override
  String get micStartingNote => 'माइक शुरू थी रहियो आहे';

  @override
  String get recordingLost =>
      'रिकॉर्डिंग इस्तेमाल न थी सघी। वरी कोशिश करियो, या पंहिंजो भोजन टाइप करियो।';

  @override
  String get speakMore => 'ॻाल्हाए शामिल करियो';

  @override
  String get openPhoneSettings => 'फ़ोन जूं सेटिंगूं खोलियो';

  @override
  String get noCamera => 'कैमरा बंद आहे';

  @override
  String get cameraDenied =>
      'CaloLens खे कैमरा इस्तेमाल करण जी इजाज़त न आहे। फ़ोन जी सेटिंगुनि में इजाज़त ॾियो, या गैलरीअ मां फ़ोटो चूंडियो।';

  @override
  String get galleryClosed => 'गैलरी न खुली';

  @override
  String get galleryFailed => 'वरी कोशिश करियो, या फ़ोटो कढो।';

  @override
  String get photoStays => 'हिन फ़ोन ते पढ़ियो वियो। कुझु बि नथो मोकिलियो वञे।';

  @override
  String get appFailed => 'ऐप में का गड़बड़ थी। वरी कोशिश करियो।';

  @override
  String photoAsk(String provider) {
    return 'इन बदिरां $provider खां पुछो';
  }

  @override
  String dayEmpty(String day) {
    return '$day, कुझु बि लिखियल न आहे';
  }

  @override
  String dayKcal(String day, String kcal) {
    return '$day, $kcal kcal';
  }

  @override
  String dayKcalOf(String day, String kcal, String goal) {
    return '$day, $goal मां $kcal kcal';
  }

  @override
  String get whatDidYouEatYesterday => 'तव्हां काल्ह छा खाधो?';

  @override
  String whatDidYouEatOn(String day) {
    return '$day: तव्हां छा खाधो?';
  }

  @override
  String foodChanged(String food) {
    return '$food: बदिलायो वियो';
  }

  @override
  String triedTimes(int count) {
    return '$count भेरा कोशिश कई वई।';
  }

  @override
  String get serverNeedsKey => 'तव्हां जो सर्वर कुंजी घुरे थो। उहा हिते लिखो।';

  @override
  String get noServerHere =>
      'हिन पते ते का बि AI सेवा न आहे। पतो अक्सर /v1 ते ख़तम थींदो आहे।';

  @override
  String setupNotSaved(String provider) {
    return '$provider हले थो, पर हीउ फ़ोन तव्हां जो सेटअप सेव न करे सघियो। वरी कोशिश करियो।';
  }

  @override
  String get aiNotOpened => 'तव्हां जूं AI सेटिंगूं न खुलियूं।';

  @override
  String get keyNotRemoved => 'कुंजी न हटी।';

  @override
  String get serverNotRemoved => 'सर्वर न हटियो।';

  @override
  String get setupNotRestored => 'वापसि न आयो। वरी सेटअप करियो।';

  @override
  String get backupSaveFailed =>
      'बैकअप सेव न थियो। वरी कोशिश करियो, या ॿी जॻह चूंडियो।';

  @override
  String get backupReadFailed => 'फ़ाइल पढ़िजी न सघी। उहा वरी चूंडियो।';

  @override
  String get backupRestoreFailed =>
      'बैकअप वापसि न आयो। कुझु बि न बदिलियो आहे। वरी कोशिश करियो।';

  @override
  String get backupSaved => 'बैकअप सेव थी वियो';

  @override
  String get backupNotSaved => 'बैकअप सेव न थियो';

  @override
  String get backupRestored => 'बैकअप वापसि आयो';

  @override
  String get backupNotRestored => 'बैकअप वापसि न आयो';

  @override
  String get openAgain => 'खोलियो';

  @override
  String get shortcutsFailed =>
      'तव्हां जूं पसंदीदा ऐं हाल ई में खाधल शयूं लोड न थियूं।';

  @override
  String foodsNotAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'खाधे जूं $count शयूं शामिल न थियूं',
      one: 'खाधे जी $count शइ शामिल न थी',
    );
    return '$_temp0';
  }

  @override
  String get checkEstimate => 'अंदाज़ो जांचियो';

  @override
  String withProtein(String protein) {
    return '$protein g प्रोटीन सां';
  }

  @override
  String get mealChanged => 'भोजन बदिलायो वियो';

  @override
  String get micLeftTitle => 'रिकॉर्डिंग रुकिजी वई';

  @override
  String get micLeft =>
      'ऐप छॾण या स्क्रीन बंद थियण ते रिकॉर्डिंग ख़तम थी वञे थी। कुझु बि न मोकिलियो वियो।';

  @override
  String get setupLeft => 'सेटअप सेव न थियो';

  @override
  String get photosTitle => 'भोजन जा फ़ोटो';

  @override
  String get photosNote => 'उहे सभु भोजन, जिनि जो तव्हां फ़ोटो कढियो';

  @override
  String get photosEmpty => 'अञा को फ़ोटो न आहे';

  @override
  String get photosEmptyBody =>
      'फ़ोटो सां भोजन लिखो, पोइ उहो हिते वरी ॾिसी सघो था।';

  @override
  String get photosOff => 'फ़ोटो नथा रखिया वञनि';

  @override
  String get photosOffBody =>
      'इहो चालू करियो, त हर लिखियल भोजन जो फ़ोटो हिन फ़ोन ते रहंदो।';

  @override
  String get photosFailed => 'तव्हां जा फ़ोटो पढ़िजी न सघिया।';

  @override
  String get photosWhere =>
      'तव्हां जा फ़ोटो सिर्फ़ हिन फ़ोन ते आहिनि। चाहियो त बैकअप में उहे बि खणी सघो था।';

  @override
  String get photosDeleteAll => 'सभु फ़ोटो मिटायो';

  @override
  String get photosDeleteAllTitle => 'भोजन जा सभु फ़ोटो मिटायूं?';

  @override
  String get photosDeleteAllBody =>
      'तव्हां जा भोजन ऐं उन्हनि जूं कैलोरियूं रहंदियूं। फ़ोटो वापसि नथा आणे सघिजनि।';

  @override
  String get photosDeleted => 'सभु फ़ोटो मिटाया विया';

  @override
  String get photosNotDeleted => 'फ़ोटो न मिटिया। वरी कोशिश करियो।';

  @override
  String get photoDelete => 'फ़ोटो मिटायो';

  @override
  String get photoDeleted => 'फ़ोटो मिटायो वियो';

  @override
  String get photoNotDeleted => 'फ़ोटो न मिटियो। वरी कोशिश करियो।';

  @override
  String get photoKept => 'फ़ोटो सेव थी वियो';

  @override
  String get photoKeptNote => 'पंहिंजे भोजन जा सभु फ़ोटो ॾिसो';

  @override
  String get photoOpen => 'तव्हां जे भोजन जो फ़ोटो, खोलियो';

  @override
  String photoOf(int n, int count) {
    return '$count मां फ़ोटो $n';
  }

  @override
  String get engineTitle => 'इंजन';

  @override
  String get engineQuestion => 'केरु छा करे?';

  @override
  String get engineIntro =>
      'CaloLens वटि न पंहिंजो सर्वर आहे, न पंहिंजो AI। हीअ ऐप तव्हां जे चूंडियल प्रोवाइडरनि वटि तव्हां जे खाते ते हले थी, ऐं हर कमु अलॻ प्रोवाइडर खे ॾेई सघिजे थो।';

  @override
  String get readAgain => 'पढ़ो ऐं मंज़ूरी ॾियो';

  @override
  String get setupTitle => 'तव्हां जी कुंजियुनि लाइ सुझाव';

  @override
  String get setupBest => 'सभ खां सुठा नतीजा';

  @override
  String get setupLow => 'सभ खां घटि क़ीमत';

  @override
  String get setupOne => 'सिर्फ़ हिक कंपनी';

  @override
  String get setupOneNote => 'सभु कुझु उन खे वञे थो, जंहिं खे तव्हां चूंडियो';

  @override
  String setupOnly(String provider) {
    return 'सिर्फ़ $provider';
  }

  @override
  String get setupOwn => 'तव्हां जी पंहिंजी चूंड';

  @override
  String setupAll(String provider) {
    return '$provider: सभु कुझु।';
  }

  @override
  String setupAllBut(String provider, String jobs) {
    return '$provider: सभु कुझु, हिननि खां सवाइ: $jobs।';
  }

  @override
  String setupPart(String provider, String jobs) {
    return '$provider: $jobs।';
  }

  @override
  String setupRest(String provider) {
    return '$provider: बाक़ी सभु।';
  }

  @override
  String andJoin(String first, String last) {
    return '$first ऐं $last';
  }

  @override
  String get jobsTitle => 'हर कमु';

  @override
  String get jobsUnderstand => 'भोजन खे समुझणु';

  @override
  String get jobsDecide => 'सही खाधो ऐं मात्रा चूंडणु';

  @override
  String get jobsTell => 'तव्हां खे उन बाबत ॿुधाइणु';

  @override
  String modelBy(String model, String provider) {
    return '$model, $provider';
  }

  @override
  String get keysTitle => 'तव्हां जूं कुंजियूं';

  @override
  String get keyReady => 'कुंजी सेव थियल';

  @override
  String get googleNote => 'फ़ोटो, आवाज़ु ऐं पढ़ी ॿुधाइणु';

  @override
  String get googleData =>
      'Google जूं शर्तूं चवनि थियूं त हीअ सेवा पेशेवर या कारोबारी इस्तेमाल लाइ आहे, आम ग्राहकनि लाइ न, ऐं सिर्फ़ बालिग़नि लाइ आहे। मुफ़्त कुंजीअ सां Google तव्हां जा फ़ोटो ऐं लफ़्ज़ पंहिंजा प्रोडक्ट सुधारण लाइ इस्तेमाल करे सघे थो, ऐं माण्हू उन्हनि खे पढ़ी सघनि था। बिलिंग चालू हुजे त Google ईअं नथो करे। यूरोपियन इकोनॉमिक एरिया (EEA), स्विट्ज़रलैंड ऐं यूनाइटेड किंगडम में बिलिंग ज़रूरी आहे। मंज़ूरी ॾियण खां अॻु शर्तूं पढ़ो।';

  @override
  String get readTerms => 'शर्तूं पढ़ो';

  @override
  String get whichKey => 'मां कहिड़ी कुंजी वठां?';

  @override
  String get whichKeySarvam =>
      'हिक कुंजी: Sarvam AI हर कमु करे थो ऐं भारती ॿोलियुनि लाइ ठहियल आहे। इहो ई हिकु प्रोवाइडर आहे, जंहिं खे असां असुली भोजन सां आज़मायो आहे।';

  @override
  String get whichKeyGoogle =>
      'हिक कुंजी: Google बि हर कमु करे थो ऐं उन वटि मुफ़्त प्लान आहे। मुफ़्त कुंजीअ सां, जेको तव्हां मोकिलियो था, उन खे Google इस्तेमाल करे सघे थो ऐं माण्हू पढ़ी सघनि था।';

  @override
  String get whichKeyTwo =>
      'ॿ कुंजियूं: Sarvam AI ऐं Google। Google फ़ोटो ॾिसे थो, बाक़ी कमु Sarvam AI करे थो।';

  @override
  String get whichKeyOthers =>
      'OpenAI वटि हिते पढ़ी ॿुधाइणु न आहे, ऐं Anthropic वटि आवाज़ जो को बि कमु न आहे। ॿई Sarvam AI या Google सां गॾु सभ खां सुठो हलनि था।';

  @override
  String get whichKeyHonest =>
      'हीअ सलाह इन ते ॿधल आहे त प्रोवाइडर पंहिंजे मॉडलनि बाबत छा चवनि था, ऐं Sarvam AI जी असां जी पंहिंजी जांच ते। असां प्रोवाइडरनि जे विच में फ़ोटो जी भेट न कई आहे।';

  @override
  String get howTitle => 'CaloLens कीअं कमु करे थी';

  @override
  String get howNote => 'फ़ोटो खां अंग ताईं, क़दम बि क़दम';

  @override
  String get jobPhotoAbout =>
      'तव्हां जो फ़ोटो ॾिसे थो ऐं हर खाधे जो नालो ऐं मात्रा ॿुधाए थो।';

  @override
  String get jobTextAbout =>
      'तव्हां जो टाइप कयल या ॻाल्हायल पढ़े थो ऐं खाधे जा नाला ॿुधाए थो। जेको खाधो खाधे जी टेबल में न आहे, उन जो अंदाज़ो बि लॻाए थो।';

  @override
  String get jobPhotoDecisionAbout =>
      'फ़ोटो वरी ॾिसे थो ऐं नंढनि सवालनि जा जवाब ॾिए थो। टेबल जो कहिड़ो खाधो आहे? केतिरो? तेलु केतिरो? जॾहिं पक न हुजे, त ऐप तव्हां खां पुछे थी।';

  @override
  String get jobTextDecisionAbout =>
      'तव्हां जा लफ़्ज़ वरी पढ़े थो ऐं नंढनि सवालनि जा जवाब ॾिए थो। टेबल जो कहिड़ो खाधो आहे? तेलु केतिरो? जॾहिं पक न हुजे, त ऐप तव्हां खां पुछे थी।';

  @override
  String get jobSummaryAbout =>
      'सेव थियल भोजन बाबत कुझु जुमला लिखे थो, सिर्फ़ तव्हां जे पक्के कयल अंगनि मां।';

  @override
  String get jobSpeechAbout => 'जेको तव्हां ॻाल्हायो था, उहो लिखे थो।';

  @override
  String get jobVoiceAbout => 'सारु तव्हां खे पढ़ी ॿुधाए थो।';

  @override
  String get jobPhotoOff => 'खाधो तव्हां चूंडियो था, या झटपट सुञाण सुझाए थी';

  @override
  String get jobTextOff => 'हिन फ़ोन जा सादा नियम खाधो ॻोल्हीनि था';

  @override
  String get jobDecisionOff =>
      'सादा नियम चूंडीनि था, ऐं ऐप तव्हां खां वधीक पुछे थी';

  @override
  String get jobSummaryOff => 'ऐप हिक सादी सिट लिखे थी';

  @override
  String get jobSpeechOff => 'तव्हां ॻाल्हाइण बदिरां टाइप करियो था';

  @override
  String get jobVoiceOff => 'पढ़ी ॿुधाइणु न';

  @override
  String jobIsOff(String job) {
    return '$job: बंद';
  }

  @override
  String jobNowBy(String job, String model) {
    return '$job: $model';
  }

  @override
  String get withoutAi => 'AI खां सवाइ';

  @override
  String get moreProviders => 'ॿिया प्रोवाइडर';

  @override
  String get addKey => 'पंहिंजी कुंजी शामिल करियो';

  @override
  String get addServer => 'उन जो पतो शामिल करियो';

  @override
  String get suggested => 'सुझायल';

  @override
  String get freeTier => 'मुफ़्त प्लान';

  @override
  String get traitStrongest => 'सभ खां क़ाबिल, धीमो ऐं वधीक महांगो';

  @override
  String get traitBalanced => 'सुठो संतुलन';

  @override
  String get traitFast => 'तेज़ु, घटि क़ीमत ते';

  @override
  String get traitDecides => 'चूंड लाइ ठहियल, ॿुधाए थो त केतिरी पक आहे';

  @override
  String get traitIndian => 'भारती ॿोलियुनि लाइ ठहियल';

  @override
  String priceTokens(String input, String output) {
    return 'मोकिलणु $input, जवाबु $output';
  }

  @override
  String priceTokensIn(String input) {
    return 'मोकिलणु $input, जवाब मुफ़्त';
  }

  @override
  String priceMinute(String price) {
    return 'हिक मिंट जा $price';
  }

  @override
  String priceCharacters(String price) {
    return '1,000 अखरनि जा $price';
  }

  @override
  String get priceNote =>
      'डिसंबर 2026 जूं लिस्ट क़ीमतूं, टैक्स खां अॻु। अॼु जी क़ीमत तव्हां जे प्रोवाइडर जे पंहिंजे पेज ते आहे।';

  @override
  String get openaiNoVoice =>
      'OpenAI पढ़ी ॿुधाइण वारा पंहिंजा मॉडल 6 जनवरी 2027 ते बंद करे थो, इनकरे CaloLens उहे नथी ॾिए।';

  @override
  String cannotDo(String provider) {
    return '$provider वटि इन कम लाइ को मॉडल न आहे।';
  }

  @override
  String otherModelsOf(String provider) {
    return '$provider जा ॿिया मॉडल';
  }

  @override
  String modelCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n मॉडल',
      one: '$n मॉडल',
    );
    return '$_temp0';
  }

  @override
  String get otherModelsNote =>
      'अॼु तव्हां जे प्रोवाइडर जी लिस्ट में आहिनि। CaloLens सां इहे अञा कंहिं बि न आज़माया आहिनि।';

  @override
  String get loadingModels => 'अॼु जा मॉडल ॻोल्हिजी रहिया आहिनि';

  @override
  String get listNotLoaded =>
      'अॼु जी लिस्ट लोड न थी। ही उहे मॉडल आहिनि, जिनि खे हीउ वर्ज़न सुञाणे थो।';

  @override
  String get serverNoList => 'हिन सर्वर पंहिंजे मॉडलनि जी का बि लिस्ट न ॾिनी।';

  @override
  String get modelGone =>
      'हाणे प्रोवाइडर जी लिस्ट में न आहे। ॿियो मॉडल चूंडियो।';

  @override
  String get modelNameServer => 'बिल्कुल उहो नालो, जेको तव्हां जो सर्वर ॾिए थो';

  @override
  String get useIt => 'इस्तेमाल करियो';

  @override
  String get pickMainModel => 'कहिड़ो मॉडल?';

  @override
  String get speakNotSet =>
      'आवाज़ खे लिखत में बदिलाइण लाइ अञा को बि चूंडियल न आहे। चूंडियो त इहो केरु करे।';

  @override
  String get placePhone => 'हिन फ़ोन ते';

  @override
  String get placeProvider => 'प्रोवाइडर खे मोकिलियल';

  @override
  String get placeYou => 'तव्हां';

  @override
  String get mapTable => 'खाधे जी टेबल';

  @override
  String get mapMaths => 'हिसाबु';

  @override
  String get mapDiary => 'डायरी';

  @override
  String get mapPhoto => 'फ़ोटो';

  @override
  String get mapVoice => 'आवाज़ु';

  @override
  String get mapWordsIn => 'लफ़्ज़';

  @override
  String mapWords(String providers) {
    return 'हिक तस्वीर। तव्हां फ़ोन खे फ़ोटो, पंहिंजो आवाज़ु या लफ़्ज़ ॾियो था। खाधे जी टेबल, हिसाबु ऐं डायरी फ़ोन ते आहिनि। फ़ोन $providers खां मदद घुरे थो ऐं मोट में लफ़्ज़ मिलनि था।';
  }

  @override
  String get mapWordsOffline =>
      'हिक तस्वीर। तव्हां फ़ोन खे फ़ोटो, पंहिंजो आवाज़ु या लफ़्ज़ ॾियो था। खाधे जी टेबल, हिसाबु ऐं डायरी फ़ोन ते आहिनि। फ़ोन मां कुझु बि ॿाहिर नथो वञे।';

  @override
  String get mapNote =>
      'फ़ोटो, तव्हां जो आवाज़ु या लफ़्ज़ ॿाहिर वञनि था। नाला, चूंड ऐं जुमला मोटी अचनि था। कैलोरियुनि जो हिसाबु फ़ोन करे थो।';

  @override
  String get mapNoteOffline =>
      'हाणे फ़ोन मां कुझु बि ॿाहिर नथो वञे। कुंजी हुजे हा त हेठि प्रोवाइडर बि ॾिसिजे हा।';

  @override
  String get howHeadline => 'AI खाधे जो नालो ॿुधाए थो। हिसाबु फ़ोन करे थो।';

  @override
  String get howIntro =>
      'प्लेट में छा आहे, इहो ॾिसण में AI सुठो आहे, पर उन जूं कैलोरियूं ॿुधाइण में कमज़ोर आहे। इनकरे CaloLens उन खां नाला ऐं चूंड पुछे थी, ऐं अंग खाधे जी टेबल मां ॾिसे थी।';

  @override
  String get howSteps => 'हिकु भोजन, क़दम बि क़दम';

  @override
  String jobIs(String what, String who) {
    return '$what: $who';
  }

  @override
  String get how1 => 'तव्हां भोजन ॾेखारियो था';

  @override
  String get how1Note => 'फ़ोटो, पंहिंजे आवाज़ या कुझु लफ़्ज़नि सां।';

  @override
  String get how1Photo =>
      'फ़ोन फ़ोटो खे नंढो करे थो ऐं उन मां उहा जॻह हटाए थो, जिते फ़ोटो कढियो वियो हो।';

  @override
  String get how1Voice =>
      'रिकॉर्डिंग वधि में वधि 30 सेकंडनि जी थिए थी ऐं मोकिलण खां तुरंतु पोइ फ़ोन तां मिटाई वञे थी।';

  @override
  String get how1Other =>
      'ॻोल्हा, बारकोड ऐं हाल ई में खाधल शयुनि लाइ AI जी बिल्कुल ज़रूरत न आहे।';

  @override
  String get how1Scan =>
      'पैकेट जी पोषण टेबल फ़ोन ते ई पढ़ी वञे थी। सेव करण खां अॻु तव्हां अंगनि खे फ़ोटो सां मिलाए ॾिसो था।';

  @override
  String get how2 => 'खाधे खे नाला मिलनि था';

  @override
  String get how2Note =>
      'AI भोजन ॾिसे थो ऐं चवे थो, जीअं “दालि तड़का, 1 कटोरी”।';

  @override
  String get how2More =>
      'उन खे फ़ोटो या लफ़्ज़, ॾींहं जो कहिड़ो भोजन आहे, ऐं खाधे जा उहे क़िस्म मिलनि था, जेके तव्हां चूंडिया। उहो जवाब में नाला, मात्राऊं ऐं इहो ॿुधाए थो त खाधो कीअं रधो वियो।';

  @override
  String get how3 => 'फ़ोन उन्हनि खे ॻोल्हे थो';

  @override
  String get how3Note =>
      'खाधे जी 13,000 खां वधीक शयुनि जी टेबल में, जेका ऐप जो हिसो आहे।';

  @override
  String get how3More =>
      'घणियूं शयूं अमेरिका जे कृषि विभाग (USDA) जे खाधे जे डेटा मां आहिनि। भारती डिशूं असां जूं पंहिंजूं रेसिपियूं आहिनि, जिनि जो हिसाबु साॻिए डेटा मां कयल आहे ऐं जिनि खे अञा तोरे न जांचियो वियो आहे।';

  @override
  String get how3Names =>
      'डिशूं केतिरियुनि ई भारती ॿोलियुनि में पंहिंजे नालनि सां बि मिलनि थियूं, ऐं इंटरनेट खां सवाइ।';

  @override
  String get how3Missing =>
      'जेकॾहिं को खाधो टेबल में न आहे, त तव्हां AI खां उन जो अंदाज़ो पुछी सघो था। अहिड़े अंग ते हमेशा AI जो अंदाज़ो लिखियल हूंदो आहे।';

  @override
  String get how4 => 'सभ खां वेझो खाधो चूंडियो वञे थो';

  @override
  String get how4Note =>
      'दालि तड़का आहे या दालि मखनी? हिक कटोरी या ॿ? AI चूंडे थो।';

  @override
  String get how4More =>
      'उहो सिर्फ़ टेबल जे खाधे, मात्राउनि ऐं तेल जे चइनि दर्जनि मां ई चूंडे सघे थो। हर चूंड सां गॾु उहो ॿुधाए थो त उन खे केतिरी पक आहे।';

  @override
  String get how4Judge =>
      'चूंड लाइ ठहियल मॉडल असुली संभावना ॿुधाईनि था। ॿियो को बि मॉडल सिर्फ़ अंदाज़ो लॻाए थो त उन खे केतिरी पक आहे, इनकरे ऐप तव्हां खां वधीक भेरा पुछे थी।';

  @override
  String get how5 => 'बाक़ी जवाब तव्हां ॾियो था';

  @override
  String get how5Note => 'जंहिं ॻाल्हि जी पक न हुजे, उहा नंढो सवालु बणिजे थी।';

  @override
  String get how5More =>
      'सेव करण खां अॻु तव्हां हर खाधो ऐं हर मात्रा बदिलाए सघो था। जेसिताईं तव्हां सेव न करियो, कुझु बि सेव नथो थिए।';

  @override
  String get how6 => 'हिसाबु फ़ोन करे थो';

  @override
  String get how6Note =>
      '100 g खाधे में जेको आहे, उन खे वज़न सां गुणा कयो वञे थो।';

  @override
  String get how6Hidden =>
      'तव्हां अंग लिकाया आहिनि, इनकरे हिते को मिसालु नथो ॾेखारियो वञे।';

  @override
  String how6Sum(String portion, String food, String per100, String kcal) {
    return '$food, $portion: 100 g में $per100 kcal, त कुल $kcal kcal।';
  }

  @override
  String get how6Oil =>
      'तेलु ऐं गीहु सभ खां वधीक फ़र्क़ु आणीनि था ऐं उन्हनि खे ॾिसणु सभ खां ॾुखियो आहे। साॻी दालि, हिन सां:';

  @override
  String get how7 => 'डायरी उन खे सांढे रखे थी';

  @override
  String get how7Note => 'एन्क्रिप्ट थियल, ऐं सिर्फ़ हिन फ़ोन ते।';

  @override
  String get how7More =>
      'को खातो न आहे ऐं ॿिए किथे बि का कॉपी न आहे। बैकअप उहा फ़ाइल आहे, जेका तव्हां ठाहियो था।';

  @override
  String get how8 => 'तव्हां खे सारु मिले थो';

  @override
  String get how8Note =>
      'तव्हां जी ॿोलीअ में कुझु जुमला, ऐं उन्हनि खे पढ़ण लाइ हिकु आवाज़ु।';

  @override
  String get how8More =>
      'AI खे सिर्फ़ उहे अंग मिलनि था, जेके तव्हां पक्का कया। जेकॾहिं उन जी लिखत में को ॿियो अंगु या ॿी ॿोली हुजे, त ऐप उन खे रद्द करे थी ऐं पाण हिक सादी सिट लिखे थी।';

  @override
  String get howLeaves => 'फ़ोन मां छा ॿाहिर वञे थो';

  @override
  String get leavesPhoto => 'भोजन जो फ़ोटो';

  @override
  String get leavesVoice => 'तव्हां जो आवाज़ु';

  @override
  String get leavesWords => 'तव्हां जा लफ़्ज़';

  @override
  String get leavesNumbers => 'सार लाइ, भोजन जा अंग ऐं तव्हां जो लक्ष्य';

  @override
  String get leavesNobody => 'हिते ई रहे थो';

  @override
  String get howLimits => 'ऐप छा नथी करे सघे';

  @override
  String get howLimit1 =>
      'फ़ोटो में तेलु, खंडु या हेठां रखियल शइ नथी ॾिसिजे। इनकरे ई ऐप पुछे थी।';

  @override
  String get howLimit2 =>
      'घर जी डिश कॾहिं बि बिल्कुल टेबल वारी डिश जहिड़ी न हूंदी आहे। वधीक सही अंग लाइ खाधे खे हिकु भेरो तोरियो ऐं पंहिंजे खाधे तौर सेव करियो।';

  @override
  String get howLimit3 =>
      'AI खाधे जो ग़लत नालो बि पक सां ॿुधाए सघे थो। सेव करण खां अॻु नाला ॾिसो।';

  @override
  String sureWords(int share) {
    return 'AI खे $share सेकिड़ो ताईं पक हुजे, त ऐप तव्हां खां पुछे थी। उन खां मथे ऐप पाण चूंडे थी, ऐं तव्हां पोइ बि बदिलाए सघो था।';
  }

  @override
  String sureBelow(int share) {
    return '$share% खां घटि पक: तव्हां खां पुछियो वञे थो';
  }

  @override
  String sureAbove(int share) {
    return '$share% या वधीक: तव्हां लाइ चूंडियो वञे थो';
  }

  @override
  String get priceNoteTokens =>
      '“मोकिलणु” ऐं “जवाबु” जी क़ीमत ॾह लख टोकननि लाइ आहे। टोकन लफ़्ज़नि या फ़ोटो जा टुकर आहिनि।';

  @override
  String get appLanguage => 'ऐप जी ॿोली';

  @override
  String get languageAuto => 'फ़ोन वारी ॿोली';

  @override
  String get languageBeta => 'बीटा';

  @override
  String get languageChanges =>
      'तव्हां जी चूंड सां ऐप जी लिखत, असां जी भारती डिशुनि जा नाला ऐं भोजन जो सारु बदिलिजनि था। ॿियो खाधो अंग्रेज़ीअ में ई रहे थो।';

  @override
  String languageSummaryStays(String language) {
    return 'सार $language में ई रहनि था। हिन ॿोलीअ में उहे अञा मौजूद न आहिनि।';
  }

  @override
  String get languageByAi =>
      'इहे तरजुमा AI लिखिया आहिनि, ऐं अञा कंहिं बि अहिड़े माण्हूअ उन्हनि खे न जांचियो आहे, जंहिं जी उहा मादरी ॿोली हुजे। जिनि ते बीटा लिखियल आहे, उन्हनि में शायद वधीक ग़लतियूं आहिनि।';

  @override
  String get languageReport => 'ग़लती ॿुधायो';

  @override
  String dishName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'roti': 'रोटी (फुल्को)',
      'ghee_roti': 'गीह वारी रोटी',
      'paratha': 'सादो पराठो',
      'aloo_paratha': 'पटाटे जो पराठो',
      'naan': 'नान',
      'poori': 'पूरी',
      'jeera_rice': 'जीरा राइस',
      'veg_pulao': 'वेज पुलाउ',
      'chicken_biryani': 'चिकन बिरयानी',
      'veg_biryani': 'वेज बिरयानी',
      'khichdi': 'मुङ दालि खिचिड़ी',
      'dal_tadka': 'दालि तड़का',
      'dal_makhani': 'दालि मखनी',
      'rajma': 'राजमा मसालो',
      'chole': 'छोला (चणा मसालो)',
      'kadhi': 'ॾहीअ वारी कढ़ी',
      'palak_paneer': 'पालक पनीर',
      'paneer_butter_masala': 'पनीर बटर मसालो',
      'matar_paneer': 'मटर पनीर',
      'aloo_gobi': 'पटाटा गोभी',
      'aloo_sabzi': 'पटाटे जी भाॼी',
      'bhindi_masala': 'भींडी मसालो',
      'baingan_bharta': 'वाङण जो भर्तो',
      'chicken_curry': 'चिकन करी',
      'butter_chicken': 'बटर चिकन',
      'tandoori_chicken': 'तंदूरी चिकन',
      'mutton_curry': 'मटन करी',
      'raita': 'खीरे जो रायतो',
      'chicken_65': 'चिकन 65',
      'poha': 'पोहा',
      'samosa': 'समोसो',
      'pakora': 'बसर जा पकोड़ा',
      'parippu_vada': 'दालि जो वड़ो (परिप्पु वड़ो)',
      'dhokla': 'ढोकला',
      'besan_chilla': 'बेसण जो चीलो',
      'pav_bhaji': 'पाव भाजी (सिर्फ़ भाजी)',
      'masala_omelette': 'मसालो ऑमलेट',
      'gulab_jamun': 'गुलाब जामुन',
      'kheer': 'चांवरनि जी खीरणी',
      'gajar_halwa': 'गजर जो हलवो',
      'sooji_halwa': 'सूजीअ जो हलवो',
      'besan_ladoo': 'बेसण जो लॾूं',
      'masala_chai_sugar': 'खीर वारी चांहि, खंडु सां',
      'masala_chai_plain': 'खीर वारी चांहि, खंडु खां सवाइ',
      'sweet_lassi': 'मिठी लसी',
      'buttermilk': 'लूण वारी छाछ',
      'idli': 'इडली',
      'dosa': 'सादो डोसो',
      'masala_dosa': 'मसालो डोसो',
      'uttapam': 'बसर वारो उत्तपम',
      'medu_vada': 'मेदू वड़ो',
      'upma': 'रवा उपमा',
      'ven_pongal': 'वेन पोंगल',
      'sambar': 'सांभर',
      'rasam': 'रसम',
      'coconut_chutney': 'नारेल जी चटणी',
      'lemon_rice': 'लीमे वारा चांवर',
      'curd_rice': 'ॾहीअ वारा चांवर',
      'puttu': 'पुट्टु',
      'kadala_curry': 'कडला करी (कारा चणा)',
      'appam': 'अप्पम',
      'idiyappam': 'इडियप्पम',
      'vegetable_stew': 'केरल वेज स्टू',
      'avial': 'अवियल',
      'cabbage_thoran': 'पत्ता गोभी थोरन',
      'beans_thoran': 'बीन्स थोरन',
      'kerala_parotta': 'केरल परोटा',
      'kerala_fish_curry': 'केरल मछी करी',
      'fish_fry': 'तरियल मछी',
      'beef_ularthiyathu': 'केरल बीफ़ फ़्राई',
      'egg_curry': 'आने जी करी',
      'pazham_pori': 'पझम पोरी (केले जा पकोड़ा)',
      'banana_chips': 'केरल केला चिप्स',
      'semiya_payasam': 'सेमिया पायसम',
      'filter_coffee_sugar': 'फ़िल्टर कॉफ़ी, खंडु सां',
      'filter_coffee_plain': 'फ़िल्टर कॉफ़ी, खंडु खां सवाइ',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get changeAmount => 'मात्रा बदिलायो';

  @override
  String get activityWalks => 'थोरो पंधु या हल्की रांदि';

  @override
  String get activityFeet =>
      'घणो वक़्तु पेरनि ते, या हफ़्ते जे अक्सर ॾींहनि ते रांदि';

  @override
  String get activityJob => 'जिस्मानी मेहनत वारो कमु या सख़्त रांदि';

  @override
  String get activityHardest => 'जिस्मानी मेहनत वारो कमु ऐं सख़्त रांदि';

  @override
  String get activityNote =>
      'वेट ट्रेनिंग खां सवाइ। उन जो सुवालु इन खां पोइ आहे।';

  @override
  String get weightTraining => 'वेट ट्रेनिंग';

  @override
  String get trainingAge => 'मुंहिंजी ट्रेनिंग खे केतिरो वक़्तु थियो';

  @override
  String get trainingUnder2 => '2 सालनि खां घटि';

  @override
  String get training2to5 => '2 खां 5 साल';

  @override
  String get trainingOver5 => '5 सालनि खां वधीक';

  @override
  String get aimLoseFat => 'चरॿी घटाइणु';

  @override
  String get aimBoth => 'ॿई';

  @override
  String get aimMuscle => 'मसल्स ठाहिणु';

  @override
  String get aimBothNote =>
      'वज़नु साॻियो, चरॿी घटि ऐं मसल्स वधीक। इहो नवनि सिखंदड़नि लाइ ऐं उन्हनि लाइ सभ खां सुठो आहे, जिनि जे सरीर में चरॿी वधीक आहे।';

  @override
  String get paceGentle => 'हल्की';

  @override
  String get paceSteady => 'स्थिर';

  @override
  String get paceFast => 'तेज़ु';

  @override
  String loseAbout(String weight, String percent) {
    return 'हफ़्ते में अटिकल $weight घटि। तव्हां शायद जेतिरी ऊर्जा ख़र्च करियो था, उन खां $percent% घटि ऊर्जा सां।';
  }

  @override
  String gainAbout(String weight, String percent) {
    return 'हफ़्ते में अटिकल $weight वधीक। तव्हां शायद जेतिरी ऊर्जा ख़र्च करियो था, उन खां $percent% वधीक ऊर्जा सां।';
  }

  @override
  String get gainFastNote =>
      'हिक नंढी स्टडी इशारो करे थी त वधीक तेज़ीअ सां वज़नु वधाइण ते घणो करे चरॿी ई वधे थी। घणनि माण्हुनि लाइ हल्की रफ़्तार काफ़ी आहे।';

  @override
  String get bodyFat => 'सरीर जी चरॿी';

  @override
  String bodyFatEstimated(String percent) {
    return 'अटिकल $percent%, अंदाज़े सां';
  }

  @override
  String bodyFatTape(String percent) {
    return 'अटिकल $percent%, इंच टेप सां';
  }

  @override
  String bodyFatOwn(String percent) {
    return '$percent%, तव्हां जो अंगु';
  }

  @override
  String bodyFatDrawn(String percent) {
    return 'अटिकल $percent%, चित्र मां';
  }

  @override
  String get fromEstimate => 'अंदाज़ो';

  @override
  String get fromTape => 'इंच टेप';

  @override
  String get fromDrawing => 'चित्रु';

  @override
  String get bodyFatWhy =>
      'लक्ष्य में प्रोटीन जो हिसाबु तव्हां जे चरॿीअ खां सवाइ वारे वज़न मां थिए थो।';

  @override
  String get bodyFatEstimateNote =>
      'तव्हां जे क़द, वज़न, उमिरि ऐं लिंग मां हिसाबु कयल। हीउ फ़ॉर्मूलो यूरोपी माण्हुनि ते ठाहियो वियो हो, ऐं भारती माण्हुनि लाइ अक्सर असली अंग खां घटि ॾिए थो। इंच टेप वधीक सुठी आहे।';

  @override
  String get tapeHelp =>
      'ॻिची: स्वरयंत्र (गले जे उभिरियल हिसे) खां बिल्कुल हेठि। कमरि: मर्दनि लाइ नाभीअ ते, औरतनि लाइ सभ खां सन्हे हिसे ते। हिप्स: सभ खां वेकिरे हिसे ते। टेप सिधी रखो, पर कसे न।';

  @override
  String get tapeWrong =>
      'इहे माप हिक ॿिए सां नथा मिलनि। महरबानी करे हिकु भेरो वरी मापियो।';

  @override
  String get bodyFatOwnNote =>
      'स्कैन या वज़न जी मशीन मां। घर वारियूं मशीनूं कुझु सेकिड़ो घटि या वधीक ॾेखारे सघनि थियूं।';

  @override
  String get drawingNote =>
      'जेको चित्रु तव्हां सां सभ खां वधीक मिले थो, उहो चूंडियो। हीउ सिर्फ़ हिकु मोटो अंदाज़ो आहे।';

  @override
  String bodyDrawing(String percent) {
    return 'अटिकल $percent% चरॿीअ वारे सरीर जो चित्रु';
  }

  @override
  String useBodyFat(String percent) {
    return '$percent% इस्तेमाल करियो';
  }

  @override
  String get waist => 'कमरि';

  @override
  String get neck => 'ॻिची';

  @override
  String get hips => 'हिप्स';

  @override
  String get unitPercent => 'सेकिड़ो';

  @override
  String get editMacros => 'प्रोटीन, कार्ब, चरॿी';

  @override
  String macroPart(String percent, String grams, String unit) {
    return 'ऊर्जा जो $percent%\nहर $unit लाइ $grams g';
  }

  @override
  String macroPartShort(String percent) {
    return 'ऊर्जा जो $percent%';
  }

  @override
  String energyStays(String kcal) {
    return 'ॾींहं जो जोड़ु $kcal kcal ई रहे थो। हिक मात्रा बदिलिजे थी, त उन जे हिसाब सां ॿी बि बदिलिजे थी।';
  }

  @override
  String get backToSuggested => 'सुझाव ते वापसि';

  @override
  String get noteProteinLow =>
      'हीउ प्रोटीन उन खां घटि आहे, जेतिरो अक्सर बालिग़नि खे घुरिजे।';

  @override
  String get noteProteinHigh =>
      'अक्सर माण्हुनि खे इन खां वधीक प्रोटीन मां को वाधू फ़ाइदो नथो थिए।';

  @override
  String get noteFatLow =>
      'जेकॾहिं 20% खां घटि ऊर्जा चरॿीअ मां मिले, त सरीर में ज़रूरी चरॿीअ ऐं विटामिननि जी घटिताई थी सघे थी।';

  @override
  String get noteFatHigh =>
      'एतिरी चरॿीअ सां कार्ब लाइ जॻह घटि बचे थी। ट्रेनिंग ऐं रोज़ जी ज़िंदगी कार्ब ते हलनि थियूं।';

  @override
  String get goalTapMacro => 'मात्रा बदिलाइण लाइ उन ते टैप करियो।';

  @override
  String get goalLifterProtein =>
      'प्रोटीन वधीक, छाकाणि त तव्हां वेट ट्रेनिंग करियो था। मात्रा बदिलाइण लाइ उन ते टैप करियो।';

  @override
  String get goalOwnMacros =>
      'इहे मात्राऊं तव्हां बदिलायूं आहिनि। वरी बदिलाइण लाइ कंहिं हिक ते टैप करियो।';

  @override
  String get goalAskDoctor =>
      'किडनीअ जी बीमारी या डायबिटीज़ हुजे, त वधीक प्रोटीन खाइण या कार्ब बदिलाइण खां अॻु डॉक्टर खां पुछो।';

  @override
  String get warnLean =>
      'तव्हां जे सरीर में चरॿी अॻु ई घटि आहे। वधीक घटाइण सां मसल्स ऐं सिहत खे नुक़्सानु थी सघे थो।';

  @override
  String get moreCarbs => 'ट्रेनिंग वारनि ॾींहनि ते वधीक कार्ब';

  @override
  String moreCarbsNote(String training, String rest) {
    return 'ट्रेनिंग वारनि ॾींहनि ते $training kcal, ॿियनि ते $rest kcal';
  }

  @override
  String get trainingDaysName => 'ट्रेनिंग जा ॾींहं';

  @override
  String get unitAWeek => 'हफ़्ते में';

  @override
  String get workout => 'वर्कआउट';

  @override
  String workoutGoOn(String name) {
    return 'अॻिते हलायो: $name';
  }

  @override
  String workoutToday(String name) {
    return 'अॼु: $name';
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
    return '$n मिंट';
  }

  @override
  String get workoutRunning => 'हली रहियो आहे';

  @override
  String get startWorkout => 'शुरू करियो';

  @override
  String get continueWorkout => 'अॻिते हलायो';

  @override
  String get finishWorkout => 'वर्कआउट पूरो करियो';

  @override
  String get repeatLast => 'पोयों वर्कआउट वरी करियो';

  @override
  String get emptyWorkout => 'ख़ाली वर्कआउट';

  @override
  String get emptyWorkoutNote => 'वर्कआउट कंदे कंदे कसरतूं चूंडियो';

  @override
  String get nextWorkout => 'तव्हां जे प्लान में अॻियों';

  @override
  String get otherWorkouts => 'या को ॿियो';

  @override
  String get plans => 'प्लान';

  @override
  String get plansNote =>
      'जंहिं प्लान ते हलणु हुजे, उन ते टैप करियो। तव्हां हर प्लान बदिलाए सघो था।';

  @override
  String get planFullBody => 'सॼो सरीरु';

  @override
  String get planFullBodyNote =>
      'हफ़्ते में 3 ॾींहं, जिम में। नवनि सिखंदड़नि लाइ सुठी शुरुआत।';

  @override
  String get planUpperLower => 'मथियों ऐं हेठियों सरीरु';

  @override
  String get planUpperLowerNote =>
      'हफ़्ते में 4 ॾींहं, जिम में। उन्हनि लाइ, जिनि कुझु महीना ट्रेनिंग कई आहे।';

  @override
  String get planPushPull => 'पुश, पुल, टंगूं';

  @override
  String get planPushPullNote =>
      'हफ़्ते में 6 ॾींहं, जिम में। उन्हनि लाइ, जिनि वटि तजुर्बो ऐं वक़्तु आहे।';

  @override
  String get planHome => 'घर में';

  @override
  String get planHomeNote =>
      'हफ़्ते में 3 ॾींहं, पंहिंजे सरीर, हिक बैकपैक ऐं हिक कुर्सीअ सां।';

  @override
  String get ownPlan => 'मुंहिंजो पंहिंजो प्लान';

  @override
  String get ownPlanNote => 'हर कसरत पाण चूंडियो';

  @override
  String get sessionUpper => 'मथियों सरीरु';

  @override
  String get sessionLower => 'हेठियों सरीरु';

  @override
  String get sessionPush => 'पुश';

  @override
  String get sessionPull => 'पुल';

  @override
  String get sessionLegs => 'टंगूं';

  @override
  String planFollowed(String name) {
    return 'हाणे तव्हां जो प्लान: $name';
  }

  @override
  String get planStopped => 'हाणे तव्हां कंहिं बि प्लान ते नथा हलो';

  @override
  String get planDeleted => 'प्लान मिटायो वियो';

  @override
  String get deletePlan => 'प्लान मिटायो';

  @override
  String get copyPlan => 'प्लान कॉपी करियो';

  @override
  String copyName(String name) {
    return '$name (कॉपी)';
  }

  @override
  String editPlan(String name) {
    return '$name: बदिलायो';
  }

  @override
  String get planName => 'नालो';

  @override
  String get workoutName => 'नालो';

  @override
  String get addWorkout => 'वर्कआउट शामिल करियो';

  @override
  String get removeWorkout => 'हीउ वर्कआउट हटायो';

  @override
  String get workoutRemoved => 'वर्कआउट हटायो वियो';

  @override
  String get addExercise => 'कसरत शामिल करियो';

  @override
  String get exercises => 'कसरतूं';

  @override
  String get searchExercise => 'कसरत ॻोल्हियो';

  @override
  String get noEquipment => 'सामान खां सवाइ';

  @override
  String ownExercise(String name) {
    return '“$name” शामिल करियो';
  }

  @override
  String get ownExerciseNote => 'पंहिंजी कसरत तौर';

  @override
  String get ownExerciseMuscle => 'इहा कहिड़े मसल लाइ आहे?';

  @override
  String get ownExerciseKind => 'तव्हां छा लिखंदा?';

  @override
  String get kindLoad => 'वज़नु';

  @override
  String get kindBody => 'भेरा';

  @override
  String get kindHold => 'सेकंड';

  @override
  String get kindCardio => 'मिंट';

  @override
  String get muscleChest => 'छाती';

  @override
  String get muscleBack => 'पुठी';

  @override
  String get muscleShoulders => 'कुल्हा';

  @override
  String get muscleBiceps => 'बाइसेप्स';

  @override
  String get muscleTriceps => 'ट्राइसेप्स';

  @override
  String get muscleQuads => 'सथर, अॻियों पासो';

  @override
  String get muscleHamstrings => 'सथर, पोयों पासो';

  @override
  String get muscleGlutes => 'ग्लूट्स';

  @override
  String get muscleCalves => 'पिनियूं';

  @override
  String get muscleCore => 'कोर';

  @override
  String get muscleCardio => 'कार्डियो';

  @override
  String muscleAlso(String main, String others) {
    return '$main, मदद: $others';
  }

  @override
  String repsShort(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n भेरा',
      one: '$n भेरो',
    );
    return '$_temp0';
  }

  @override
  String secondsShort(String n) {
    return '$n सेकंड';
  }

  @override
  String extraWeightShort(String weight) {
    return '+$weight';
  }

  @override
  String get extraWeight => 'वाधू वज़नु';

  @override
  String setNumber(String n) {
    return 'सेट $n';
  }

  @override
  String rangeReps(String low, String high) {
    return '$low खां $high भेरा';
  }

  @override
  String rangeSeconds(String low, String high) {
    return '$low खां $high सेकंड';
  }

  @override
  String rangeMinutes(String low, String high) {
    return '$low खां $high मिंट';
  }

  @override
  String get heavierNote =>
      'पोएं वर्कआउट में तव्हां हर सेट में सभु भेरा पूरा कया। अॼु वज़नु थोरो वधीक आहे।';

  @override
  String get addSet => 'सेट शामिल करियो';

  @override
  String get deleteSet => 'हीउ सेट मिटायो';

  @override
  String get setDeleted => 'सेट मिटायो वियो';

  @override
  String exerciseRemoved(String name) {
    return '$name: हटायो वियो';
  }

  @override
  String removeExercise(String name) {
    return '$name: हटायो';
  }

  @override
  String setDone(String n, String name, String amount) {
    return '$name, सेट $n, $amount';
  }

  @override
  String changeSet(String n, String name) {
    return '$name, सेट $n: बदिलायो';
  }

  @override
  String workoutSaved(String sets) {
    return 'वर्कआउट सेव थी वियो: $sets';
  }

  @override
  String get workoutNothing => 'को बि सेट न थियो, इनकरे कुझु बि सेव न थियो';

  @override
  String get workoutDeleted => 'वर्कआउट मिटायो वियो';

  @override
  String get deleteWorkout => 'वर्कआउट मिटायो';

  @override
  String get workoutNotInGoal =>
      'ट्रेनिंग में ख़र्च थियल ऊर्जा उन खाधे में नथी जोड़ी वञे, जेको तव्हां खाई सघो था। तव्हां जे रोज़ जे लक्ष्य में ट्रेनिंग वारनि ॾींहनि लाइ जॻह आहे।';

  @override
  String get workoutCare =>
      'किथे बि सूरु थिए त रुकिजी वञो। जेकॾहिं तव्हां बीमार, ज़ख़्मी या गर्भवती आहियो, त शुरू करण खां अॻु डॉक्टर खां पुछो।';

  @override
  String get workoutNoExercises => 'पहिरीं कसरत शामिल करियो';

  @override
  String get sets => 'सेट';

  @override
  String get least => 'घटि में घटि';

  @override
  String get most => 'वधि में वधि';

  @override
  String get workoutFailed => 'तव्हां जा वर्कआउट लोड न थिया।';

  @override
  String get workoutGone => 'हीउ वर्कआउट हाणे मौजूद न आहे।';

  @override
  String get trainingTitle => 'ट्रेनिंग';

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
  String get setsPerWeek => 'हफ़्ते में हर मसल जा सेट';

  @override
  String setsRangeNote(String low, String high) {
    return 'ॿ लीकूं $low खां $high सेट ॾेखारीनि थियूं, जेका तव्हां लाइ सुठी मात्रा आहे। जेको मसल सिर्फ़ मदद करे थो, उहो अधु ॻणियो वञे थो।';
  }

  @override
  String muscleSets(String muscle, String sets) {
    return '$muscle: हफ़्ते में $sets सेट';
  }

  @override
  String get progress => 'तरक़ी';

  @override
  String progressLoad(String unit) {
    return 'हिक भेरे में वधि में वधि केतिरो वज़नु खॼी सघे थो, अंदाज़ो $unit में';
  }

  @override
  String get progressReps => 'हिक सेट में सभ खां वधीक भेरा';

  @override
  String get progressSeconds => 'सभ खां डिघो सेट, सेकंडनि में';

  @override
  String get progressMinutes => 'सभ खां डिघो सेशन, मिंटनि में';

  @override
  String get progressSoon =>
      'हिन कसरत सां ॿिए वर्कआउट खां पोइ लीक शुरू थिए थी।';

  @override
  String get chooseExercise => 'कसरत';

  @override
  String progressWords(String n, String low, String high) {
    return '$n वर्कआउट, $low खां $high ताईं';
  }

  @override
  String get weightMissing => 'वज़नु लिखो';

  @override
  String get checkIn => 'लक्ष्य जी जांच';

  @override
  String checkInFrom(String day) {
    return 'तव्हां जे लक्ष्य जी ईंदड़ जांच $day ते आहे।';
  }

  @override
  String checkInNeeds(String days, String first, String second) {
    return 'हर ॿिनि हफ़्तनि में CaloLens जांचे सघे थी त तव्हां जो लक्ष्य कमु करे थो या न। इन लाइ पोयनि 14 ॾींहनि में 10 ॾींहनि जा भोजन (हाणे $days) ऐं हर हफ़्ते 4 सुबुहनि जो वज़नु (हाणे $first ऐं $second) लिखियल हुअणु घुरिजे।';
  }

  @override
  String get checkInKeep => 'ईअं ई जारी रखो';

  @override
  String get checkInLess => 'थोरो घटि खाओ';

  @override
  String get checkInMore => 'थोरो वधीक खाओ';

  @override
  String get checkInMove => 'थोरो वधीक हलो';

  @override
  String get checkInMeet => 'पहिरीं लक्ष्य पूरो करियो';

  @override
  String get checkInNumbers => 'तव्हां जा पोयां ॿ हफ़्ता';

  @override
  String checkInDown(String weight) {
    return 'हिक हफ़्ते में तव्हां जो सरासरी वज़नु $weight घटियो।';
  }

  @override
  String checkInUp(String weight) {
    return 'हिक हफ़्ते में तव्हां जो सरासरी वज़नु $weight वधियो।';
  }

  @override
  String get checkInSame => 'तव्हां जो सरासरी वज़नु साॻियो रहियो।';

  @override
  String checkInWaist(String length) {
    return 'तव्हां जी कमरि $length घटी आहे।';
  }

  @override
  String get checkInWhyKeep =>
      'इहो तव्हां जे लक्ष्य सां ठहिके थो, इनकरे कुझु बि बदिलाइण जी ज़रूरत न आहे।';

  @override
  String get checkInWhyStuck =>
      'तव्हां लक्ष्य पूरो कयो, पर उन सां वज़नु तमामु थोरो ई घटिजे थो। प्रोटीन साॻियो रहे थो, कार्ब ऐं चरॿी थोरा घटिजनि था।';

  @override
  String get checkInWhyGain =>
      'मसल्स जेतिरो तेज़ु वधी सघनि था, हीउ उन खां वधीक तेज़ु आहे। प्रोटीन साॻियो रहे थो, कार्ब ऐं चरॿी थोरा घटिजनि था।';

  @override
  String get checkInWhyKeepLess =>
      'तव्हां वज़नु अटिकल साॻियो रखणु चाहियो था। प्रोटीन साॻियो रहे थो, कार्ब ऐं चरॿी थोरा घटिजनि था।';

  @override
  String get checkInWhyFast =>
      'हीउ एतिरो तेज़ु आहे जो मसल्स बि घटिजी सघनि था। थोरो वधीक खाधो उन्हनि खे बचाइण में मदद करे थो।';

  @override
  String get checkInWhySlow =>
      'घणा मसल्स ठाहिण लाइ हीउ तमामु धीमो आहे। थोरो वधीक खाधो मदद करे थो।';

  @override
  String get checkInWhyMove =>
      'तव्हां जो लक्ष्य अॻु ई सभ खां घटि सुरक्षित मात्रा ते आहे। रोज़ु अटिकल 2,000 क़दम वधीक हलण जी कोशिश करियो, या हफ़्ते में ॿ भेरा 30 मिंट आराम सां पंधु करियो।';

  @override
  String checkInWhyMeet(String eaten, String goal) {
    return 'तव्हां रोज़ु $eaten kcal खाधियूं, ऐं तव्हां जो लक्ष्य $goal आहे। लक्ष्य बदिलाइण खां अॻु ॿ हफ़्ता उन जे वधीक वेझो अचण जी कोशिश करियो।';
  }

  @override
  String get checkInAverage => 'सरासरी वज़नु';

  @override
  String checkInWeights(String before, String after) {
    return 'पहिरीं $before, पोइ $after';
  }

  @override
  String get checkInEaten => 'तव्हां रोज़ु खाधियूं';

  @override
  String get checkInUses => 'तव्हां जो सरीरु रोज़ु ख़र्च करे थो, अटिकल';

  @override
  String checkInSet(String kcal) {
    return 'लक्ष्य $kcal kcal रखो';
  }

  @override
  String get checkInStay => 'मुंहिंजो लक्ष्य साॻियो रखो';

  @override
  String get checkInNote =>
      'तव्हां जेको डायरीअ में लिखियो, उन मां हिन फ़ोन ते हिसाबु कयल। हीउ हिकु अंदाज़ो आहे, डॉक्टरी सलाह न।';

  @override
  String get waistAdd => 'पंहिंजी कमरि जो माप शामिल करियो';

  @override
  String get waistNote =>
      'मर्दनि लाइ नाभीअ ते, औरतनि लाइ सभ खां सन्हे हिसे ते। सुबुह जो, महीने में हिकु या ॿ भेरा।';

  @override
  String waistSaved(String length) {
    return 'कमरि जो माप सेव थी वियो: $length';
  }

  @override
  String waistOn(String length, String day) {
    return '$length, $day';
  }

  @override
  String learnedKcal(String kcal) {
    return 'इन में रोज़ु $kcal kcal शामिल आहिनि, जेके तव्हां जे लक्ष्य जी जांच मां मिलियूं।';
  }

  @override
  String get guides => 'गाइड';

  @override
  String get guide => 'गाइड';

  @override
  String get guidesIntro =>
      'खाइण ऐं ट्रेनिंग बाबत नंढा लेख, उन्हनि स्टडियुनि सां गॾु, जिनि ते इहे ठहियल आहिनि।';

  @override
  String guideMinutes(String n) {
    return 'पढ़ण जो वक़्तु: $n मिंट';
  }

  @override
  String get guideStudies => 'जिनि स्टडियुनि ते हीउ ठहियल आहे';

  @override
  String get guideNext => 'अॻियों लेखु';

  @override
  String get guideBoth => 'चरॿी घटायो ऐं मसल्स ठाहियो';

  @override
  String get guideCalories => 'कैलोरियूं कीअं कमु कनि थियूं';

  @override
  String get guideProtein => 'भारती खाधे मां प्रोटीन';

  @override
  String get guideCarbsFat => 'कार्ब ऐं चरॿी';

  @override
  String get guideAround => 'वर्कआउट खां अॻु ऐं पोइ खाइणु';

  @override
  String get guideTraining => 'ट्रेनिंग कीअं करिजे';

  @override
  String get guideCardio => 'कार्डियो ऐं क़दम';

  @override
  String get guideSleep => 'निंड ऐं ज़हनी दॿाउ';

  @override
  String get guideSupplements => 'सप्लीमेंट';

  @override
  String get guideProgress => 'तरक़ी मापणु';

  @override
  String get guidesNote => 'खाइणु, ट्रेनिंग, निंड ऐं ॿियो बि घणो कुझु';

  @override
  String get foodPictures => 'खाधे जा फ़ोटो डाउनलोड करियो';

  @override
  String get foodPicturesNote =>
      'नंढा फ़ोटो गॾु अचनि था, इनकरे कंहिं खे बि ख़बर नथी पवे त तव्हां छा खाओ था। वॾो फ़ोटो तॾहिं लोड थिए थो, जॾहिं तव्हां को खाधो खोलियो था।';

  @override
  String pictureBy(String author, String licence) {
    return 'फ़ोटो: $author, $licence';
  }

  @override
  String get pictureCredits => 'खाधे जा फ़ोटो कंहिं कढिया';

  @override
  String get pictureCreditsIntro =>
      'ही फ़ोटो Wikimedia Commons जे स्वयंसेवकनि खां अचनि था। इन्हनि खे नंढो कयो वियो आहे, ऐं कुझु जा किनारा कटिया विया आहिनि। लाइसेंस ॾिसण लाइ कंहिं फ़ोटो ते टैप करियो।';

  @override
  String get leavesFood => 'तव्हां कहिड़े खाधे जो फ़ोटो खोलियो था';

  @override
  String get foodDatabase => 'खाधे जो डेटाबेस';

  @override
  String get foodDatabaseNote => 'खाधे जी हर शइ, उन जा अंग ऐं उन जो फ़ोटो';

  @override
  String get allFoods => 'सभु खाधो';

  @override
  String foodCount(int count, String shown) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'खाधे जूं $shown शयूं',
      one: 'खाधे जी $count शइ',
    );
    return '$_temp0';
  }

  @override
  String get foodSources => 'स्रोत';

  @override
  String get foodSourcesNote =>
      'जॾहिं ॿिनि स्रोतनि में साॻियो खाधो हुजे, त ॻोल्हा में उहो ॾिसिजे थो जंहिं जो स्रोतु मथे आहे। तव्हां जा लिखियल भोजन जीअं जो तीअं रहनि था।';

  @override
  String get yourFoods => 'तव्हां जो खाधो';

  @override
  String get yourFoodsNote => 'हमेशा चालू, हमेशा पहिरीं';

  @override
  String get indianDishes => 'भारती डिशूं';

  @override
  String get packagedFoods => 'पैकेट वारो खाधो';

  @override
  String get sourceUsdaLong => 'USDA जो खाधे जो डेटा';

  @override
  String moveUp(String name) {
    return '$name खे मथे करियो';
  }

  @override
  String moveDown(String name) {
    return '$name खे हेठि करियो';
  }

  @override
  String get pictures => 'फ़ोटो';

  @override
  String get picturesAll => 'सभु फ़ोटो हिन फ़ोन ते रखो';

  @override
  String picturesAllNote(String mb) {
    return '$mb MB, Wi-Fi ते बहितर। नवां फ़ोटो पाणेही ईंदा रहंदा।';
  }

  @override
  String picturesComing(String here, String total) {
    return '$total मां $here अची विया';
  }

  @override
  String picturesHere(String total, String mb) {
    return 'सभु $total अची विया, $mb MB';
  }

  @override
  String get picturesStopped =>
      'डाउनलोड रुकिजी वियो। पंहिंजो कनेक्शन जांचियो, पोइ वरी कोशिश करियो।';

  @override
  String get picturesLook => 'नवां फ़ोटो ॻोल्हियो';

  @override
  String get picturesFresh => 'नवां फ़ोटो अची विया';

  @override
  String get picturesSame => 'तव्हां वटि सभ खां नवां फ़ोटो आहिनि';

  @override
  String get picturesFailed => 'फ़ोटो लोड न थिया। पंहिंजो कनेक्शन जांचियो।';

  @override
  String get picturesDelete => 'वॾा फ़ोटो मिटायो';

  @override
  String get picturesDeleted => 'वॾा फ़ोटो मिटाया विया';

  @override
  String get nutrientsShown => 'कहिड़ा पोषक तत्व ॾेखारिजनि';

  @override
  String get nutrientsShownNote =>
      'प्रोटीन, कार्ब ऐं चरॿीअ खां अलावा। इन्हनि मां कुझु लाइ घणे खाधे जो डेटा न आहे।';

  @override
  String get sugar => 'खंडु';

  @override
  String get satFat => 'सैचुरेटेड चरॿी';

  @override
  String get sodium => 'सोडियम';

  @override
  String get filter => 'फ़िल्टर';

  @override
  String get filterAll => 'सभु';

  @override
  String get filterEdited => 'बदिलायल';

  @override
  String get filterHidden => 'लिकायल';

  @override
  String filtersOn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count फ़िल्टर',
      one: '$count फ़िल्टर',
    );
    return '$_temp0';
  }

  @override
  String get filterClear => 'फ़िल्टर हटायो';

  @override
  String filterShow(int count, String shown) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$shown शयूं ॾेखारियो',
      one: '$count शइ ॾेखारियो',
      zero: 'को खाधो न आहे',
    );
    return '$_temp0';
  }

  @override
  String get foodKind => 'खाधे जो क़िस्मु';

  @override
  String get foodSource => 'स्रोतु';

  @override
  String get foodOrder => 'तरतीब';

  @override
  String get orderName => 'नालो';

  @override
  String get orderKcal => 'सभ खां वधीक कैलोरियूं';

  @override
  String get orderProtein => 'सभ खां वधीक प्रोटीन';

  @override
  String get kindFlatbread => 'रोटी ऐं डोसो';

  @override
  String get kindBread => 'ब्रेड';

  @override
  String get kindGrain => 'चांवर ऐं अनाजु';

  @override
  String get kindCurry => 'दालि ऐं करी';

  @override
  String get kindMeat => 'गोश्तु';

  @override
  String get kindFish => 'मछी';

  @override
  String get kindEgg => 'आनो';

  @override
  String get kindDairy => 'खीरु ऐं ॾही';

  @override
  String get kindVegetable => 'भाॼियूं';

  @override
  String get kindFruit => 'मेवो';

  @override
  String get kindNut => 'सुको मेवो ऐं ॿिज';

  @override
  String get kindSweet => 'मिठायूं';

  @override
  String get kindSnack => 'स्नैक्स';

  @override
  String get kindFastFood => 'फ़ास्ट फ़ूड';

  @override
  String get kindHotDrink => 'चांहि ऐं कॉफ़ी';

  @override
  String get kindDrink => 'थधा ड्रिंक';

  @override
  String get kindFat => 'तेलु ऐं गीहु';

  @override
  String get kindOther => 'ॿियो';

  @override
  String get noFoodsHere => 'हिते कुझु न आहे';

  @override
  String get noFoodsYours =>
      'जेको खाधो तव्हां पाण शामिल करियो था, उहो हिते ॾिसिजे थो।';

  @override
  String get noFoodsEdited =>
      'को बि खाधो खोलियो ऐं उन जा अंग, नालो या फ़ोटो बदिलाइण लाइ “खाधो बदिलायो” ते टैप करियो।';

  @override
  String get noFoodsFavourites =>
      'कंहिं खाधे जे तारे ते टैप करियो, पोइ उहो हिते मिलंदो।';

  @override
  String get noFoodsHidden =>
      'जेको खाधो तव्हां लिकायो था, उहो हर लिस्ट ऐं ॻोल्हा मां निकिरी वञे थो, ऐं हिते रहे थो।';

  @override
  String get noFoodsFilter =>
      'को खाधो न मिलियो। घटि फ़िल्टर या ॿियो लफ़्ज़ आज़मायो।';

  @override
  String get noData => 'डेटा न आहे';

  @override
  String get hideFood => 'लिकायो';

  @override
  String get unhideFood => 'वरी ॾेखारियो';

  @override
  String get foodHidden => 'खाधो लिकायो वियो। लिखियल भोजन रहनि था।';

  @override
  String get foodShown => 'खाधो वापसि अची वियो';

  @override
  String get addToMeal => 'भोजन में शामिल करियो';

  @override
  String get backToOriginal => 'असलु वापसि आणियो';

  @override
  String get originalBack => 'असलु वापसि अची वियो';

  @override
  String get similarFood => 'मिलंदड़ु खाधो';

  @override
  String updateOldMeals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count पुराणनि भोजननि में अलॻ अंग आहिनि।',
      one: '$count पुराणे भोजन में अलॻ अंग आहिनि।',
    );
    return '$_temp0';
  }

  @override
  String get updateOldMealsYes => 'अपडेट करियो';

  @override
  String oldMealsUpdated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count भोजन अपडेट थिया',
      one: '$count भोजन अपडेट थियो',
    );
    return '$_temp0';
  }

  @override
  String get picture => 'फ़ोटो';

  @override
  String get pictureTake => 'फ़ोटो कढो';

  @override
  String get pictureChoose => 'ऐप मां चूंडियो';

  @override
  String get pictureNone => 'को फ़ोटो न';

  @override
  String get pictureUsual => 'आम फ़ोटो';

  @override
  String get pictureYours => 'तव्हां जो फ़ोटो';

  @override
  String get searchPictures => 'फ़ोटो ॻोल्हियो';

  @override
  String get searchPackaged => 'पैकेट वारो खाधो ऑनलाइन ॻोल्हियो';

  @override
  String get searchPackagedNote =>
      'सिर्फ़ हीउ लफ़्ज़ Open Food Facts खे मोकिलियो वञे थो';

  @override
  String packagedNone(String query) {
    return 'Open Food Facts वटि “$query” लाइ पूरी ॼाण वारो को प्रोडक्ट न आहे।';
  }

  @override
  String get packagedBusy =>
      'Open Food Facts ते हिन वक़्त तमामु घणियूं ॻोल्हाऊं थी रहियूं आहिनि। हिक मिंट खां पोइ वरी कोशिश करियो।';

  @override
  String get ukBody =>
      'घणे खाधे जो डेटा McCance and Widdowson’s Composition of Foods मां अचे थो, जेको यूके जी सरकार शाया कयो आहे। उन में पब्लिक सेक्टर जी ॼाण शामिल आहे, जेका Open Government Licence v3.0 हेठि लाइसेंस थियल आहे। यूके हिन ऐप जी ताईद नथो करे। हिन डेटा जे कार्ब में फ़ाइबर शामिल न आहे, USDA जे कार्ब में शामिल आहे।';

  @override
  String howToDo(String name) {
    return '$name कीअं करिजे';
  }

  @override
  String figureOf(String name, String muscles) {
    return '$name जी तस्वीर। $muscles।';
  }

  @override
  String get worksMost => 'सभ खां वधीक कमु';

  @override
  String get helps => 'मदद';

  @override
  String get youNeed => 'छा घुरिजे';

  @override
  String get gearDumbbell => 'डंबल';

  @override
  String get gearBarbell => 'बारबेल';

  @override
  String get gearMachine => 'मशीन या केबल';

  @override
  String get stopFigure => 'हरकत रोकियो';

  @override
  String get playFigure => 'हरकत ॾेखारियो';

  @override
  String get figureStart => 'शुरूआत';

  @override
  String get figureEnd => 'अंतु';

  @override
  String get tipsUnchecked =>
      'तस्वीर ऐं सलाहूं CaloLens ठाहियूं आहिनि। अञा कंहिं बि ट्रेनर इन्हनि जी जाच न कई आहे।';

  @override
  String get tipsInEnglish =>
      'सलाहूं हाणे सिर्फ़ अंग्रेज़ीअ ऐं हिंदीअ में आहिनि।';

  @override
  String get logScan => 'स्कैन';

  @override
  String get scanTitle => 'पैकेट स्कैन करियो';

  @override
  String get scanPoint => 'बारकोड या पोषण टेबल';

  @override
  String get scanPointTable => 'कैमरा पोषण टेबल ॾांहुं करियो';

  @override
  String get scanReading => 'टेबल पढ़ी पेई वञे, फ़ोन न लोॾियो';

  @override
  String get scanReadingPhoto => 'फ़ोटो पढ़ियो पियो वञे';

  @override
  String get scanReadTable => 'इन जे बदिरां टेबल पढ़ो';

  @override
  String get scanNowTable => 'हाणे पोषण टेबल';

  @override
  String get scanNotFound =>
      'Open Food Facts में हीउ बारकोड अञा न आहे। कैमरा पोषण टेबल ॾांहुं करियो। पोइ हीउ खाधो तव्हां जी लिस्ट में रहंदो ऐं वरी कमु ईंदो।';

  @override
  String get scanNoValues =>
      'Open Food Facts में हीउ प्रोडक्ट आहे, पर उन जा पोषण जा अंग मौजूद न आहिनि या ग़लत आहिनि। कैमरा पैकेट जी पोषण टेबल ॾांहुं करियो।';

  @override
  String get scanTableOffline =>
      'या कैमरा पोषण टेबल ॾांहुं करियो। हीउ इंटरनेट खां सवाइ बि हले थो।';

  @override
  String get scanType => 'अंग टाइप करियो';

  @override
  String get scanUnclear => 'टेबल पढ़णु ॾुखियो आहे';

  @override
  String get scanUnclearTip => 'फ़ोन वेझो ऐं सिधो रखो, चमक खां बचाए।';

  @override
  String scanMissing(String names) {
    return 'न मिलियो: $names।';
  }

  @override
  String get scanNoTable => 'पोषण टेबल न मिली';

  @override
  String get scanNoTableTip =>
      'फ़ोटो में सॼी टेबल हुअणु घुरिजे, अंग्रेज़ीअ में ऐं साफ़।';

  @override
  String scanReadWith(String provider) {
    return '$provider खां पढ़ायो';
  }

  @override
  String scanAsking(String provider) {
    return '$provider टेबल पढ़ी रहियो आहे';
  }

  @override
  String get scanTableRead => 'टेबल पढ़ी वेई';

  @override
  String get scanNumber => 'या बारकोड टाइप करियो';

  @override
  String get scanAgain => 'वरी स्कैन करियो';

  @override
  String get scanTableOpen => 'अंग जांचण लाइ टैप करियो।';

  @override
  String get scanPrivacy =>
      'टेबलूं हिन फ़ोन ते ई पढ़ियूं वञनि थियूं। सिर्फ़ बारकोड नंबर Open Food Facts खे मोकिलियो वञे थो। उन जो डेटा स्वयंसेवकनि खां अचे थो, इनकरे लेबल सां मिलाए ॾिसो।';

  @override
  String get scanRowNote => 'पोषण टेबल मां हीउ फ़ॉर्म भरे थो';

  @override
  String get labelPhoto => 'पोषण टेबल';

  @override
  String get labelPhotoOpen => 'पोषण टेबल जो फ़ोटो, खोलियो';

  @override
  String get labelCompare => 'अंगनि खे फ़ोटो सां मिलाए ॾिसो।';

  @override
  String labelDoubts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'फ़ोटो सां मिलाए ॾिसो। $count अंग जांचिणा आहिनि।',
      one: 'फ़ोटो सां मिलाए ॾिसो। 1 अंगु जांचिणो आहे।',
    );
    return '$_temp0';
  }

  @override
  String get labelCheck => 'जांचियो';

  @override
  String get labelNotRead => 'पढ़िजी न सघियो। टाइप करियो।';

  @override
  String get hundredMl => '100 ml';

  @override
  String get frontPhoto => 'अॻिएं पासे जो फ़ोटो';

  @override
  String get frontNoName =>
      'नालो पढ़िजी न सघियो। हाणे हिन खाधे जो फ़ोटो इहो ई आहे।';

  @override
  String get units => 'माप जूं इकायूं';

  @override
  String get unitsMetric => 'मेट्रिक';

  @override
  String get unitsUs => 'अमेरिकी';

  @override
  String get lockBackup => 'पासवर्ड सां लॉक करियो';

  @override
  String get lockBackupOn =>
      'जंहिंखे पासवर्ड जी ख़बर आहे, सिर्फ़ उहो फ़ाइल खोले सघे थो।';

  @override
  String get lockBackupOff => 'जंहिं वटि फ़ाइल हुजे, उहो इन खे पढ़ी सघे थो।';

  @override
  String get backupPhotos => 'भोजन जा फ़ोटो जोड़ियो';

  @override
  String backupPhotosNote(int count, String size) {
    return '$count फ़ोटो, अटिकल $size';
  }

  @override
  String get backupNoPhotos => 'अञा भोजन जो को फ़ोटो न रखियो वियो आहे';

  @override
  String get backupSaving => 'सेव थी रहियो आहे';

  @override
  String backupSavedOpen(String file) {
    return '$file\nइन खे सुरक्षित जॻह ते रखो। जंहिं वटि इहा हुजे, उहो इन खे पढ़ी सघे थो।';
  }

  @override
  String photosRestored(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count फ़ोटो वरी पंहिंजे भोजन सां गॾु आहिनि।',
      one: '1 फ़ोटो वरी पंहिंजे भोजन सां गॾु आहे।',
    );
    return '$_temp0';
  }

  @override
  String get startSkip => 'छॾियो';

  @override
  String get startNext => 'अॻियां';

  @override
  String get startNotNow => 'हाणे न';

  @override
  String get startLater => 'पोइ';

  @override
  String startPageOf(int n, int all) {
    return '$all मां सुफ़हो $n';
  }

  @override
  String get startSkipped =>
      'तव्हां जा जवाब सांढिया विया आहिनि। सेटिंगुनि मां कॾहिं बि अॻिते वधी सघो था।';

  @override
  String get typeNumber => 'लिखण लाइ टैप करियो';

  @override
  String get startHello => 'नमस्ते।';

  @override
  String get startHelloNote =>
      'असीं टे टिॿिका आहियूं ऐं असां जा कुझु सुवाल आहिनि। हर जवाबु पोइ बदिलाए सघिजे थो।';

  @override
  String get startHaveBackup => 'मूं वटि बैकअप आहे';

  @override
  String get startPlate => 'तव्हां जी थाल्हीअ में छा आहे?';

  @override
  String get startPlateNote =>
      'कुझु शयुनि ते टैप करियो। चांहि बि ॻणी वेंदी आहे। माफ़ कजो।';

  @override
  String startPlateAdd(String food, String kcal) {
    return 'थाल्हीअ में रखो: $food, $kcal kcal';
  }

  @override
  String get startPlateOff => 'आख़िरी शइ हटायो';

  @override
  String get startAte => 'मूं सचु पचु हीउ खाधो';

  @override
  String get startPlaying => 'बसि रांदि हुई';

  @override
  String get startAteSaved => 'हीउ तव्हां जी डायरीअ में आहे।';

  @override
  String get startKitchen => 'कहिड़ो खाधो घर जहिड़ो लॻे थो?';

  @override
  String get startKitchenNote =>
      'इन सां तव्हां जो खाधो सुञाणण में मदद मिले थी। ॿियो सभु कुझु बि खाओ।';

  @override
  String get startBothKitchens => 'ॿई';

  @override
  String get startAge => 'तव्हां जी उमिरि केतिरी आहे?';

  @override
  String get startAgeNote => 'केकु रुॻो सींगार लाइ आहे।';

  @override
  String get startYoung =>
      'कैलोरी कैलकुलेटर रुॻो बालिग़नि लाइ आहे, इनकरे असीं उहे सुवाल छॾे ॾियूं था। ॿियो सभु तव्हां लाइ बि आहे।';

  @override
  String get startHeight => 'तव्हां जो क़दु केतिरो आहे?';

  @override
  String get startHeightNote => 'हर पल अञा ऊचा।';

  @override
  String get startWeight => 'तव्हां जो वज़नु केतिरो आहे?';

  @override
  String get startWeightNote => 'शुरुआत लाइ हिकु अंगु, बसि एतिरो ई।';

  @override
  String get startFat => 'ऐं सरीर जी चरॿी?';

  @override
  String get startFatNote =>
      'अंदाज़ी अंगु काफ़ी आहे। इन सां सही प्रोटीन तइ करण में मदद मिले थी।';

  @override
  String get startFatEstimate => 'अंदाज़ो लॻाए ॾियो';

  @override
  String get startFatChoose => 'चूंडियो या मापियो';

  @override
  String get startMove => 'तव्हां केतिरो हलो-फिरो था?';

  @override
  String get startTraining => 'छा तव्हां वेट ट्रेनिंग कंदा आहियो?';

  @override
  String get startTrainingNote =>
      'भाॼीअ जा थेल्हा न ॻणिया वेंदा आहिनि। अञा ताईं।';

  @override
  String startTrainingDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'हफ़्ते में $days ॾींहं',
      one: 'हफ़्ते में 1 ॾींहुं',
      zero: 'फ़िलहाल न',
    );
    return '$_temp0';
  }

  @override
  String get startPlan => 'वर्कआउट प्लान खपे?';

  @override
  String get startPlanNote => 'हीउ ॿुधाए थो त कहिड़े ॾींहुं छा करिणो आहे।';

  @override
  String get startPlanFits => 'तव्हां जे ॾींहंनि मूजिब';

  @override
  String get startPlanTake => 'हिन प्लान ते हलो';

  @override
  String get startNoPlan => 'प्लान न खपे';

  @override
  String get startAim => 'तव्हां छा था चाहियो?';

  @override
  String get startOwnNumber => 'मूं वटि पंहिंजो अंगु आहे';

  @override
  String get startCalculate => 'मूं लाइ हिसाबु करियो';

  @override
  String get startOwnNote =>
      'उहे कैलोरियूं, जेके तव्हां आम ॾींहुं खाइणु चाहियो था।';

  @override
  String get startGoal => 'तव्हां जो ॾींहुं हिक अंग में';

  @override
  String get startApp => 'इन खे पंहिंजो बणायो';

  @override
  String get startAppNote => 'टे स्विच, हर टिॿिके लाइ हिकु।';

  @override
  String get startLock => 'बैकअप फ़ाइलूं लॉक करियो';

  @override
  String get startAi => 'ॻाल्हायो या फ़ोटो कढो';

  @override
  String get startAiNote =>
      'हिक जुमिले या फ़ोटो मां खाधो दर्ज थी वेंदो आहे। इन लाइ कंहिं AI सेवा जी कुंजी खपे। उन खे रुॻो उहो ई मिले थो जेको तव्हां मोकिलियो था।';

  @override
  String get startAiConnect => 'ॻंढियो';

  @override
  String startAiConnected(String name) {
    return '$name ॻंढिजी वियो आहे।';
  }

  @override
  String get startReady => 'सभु तयार।';

  @override
  String get startReadyNote => 'टिॿिका हाणे थोरो सुम्हंदा। तव्हां शुरू करियो।';

  @override
  String get startNoGoal => 'अञा को लक्ष्य नाहे। इहो सेटिंगुनि में मिलंदो।';

  @override
  String get startAgain => 'शुरुआत वरी हलायो';

  @override
  String get startAgainNote =>
      'तव्हां जा जवाब भरियल हूंदा ऐं तव्हां जो खाधो जीअं जो तीअं रहंदो।';

  @override
  String get logHoldTip =>
      'सलाह: “लिखो” खे दॿाए रखो ऐं आङुरि मथे सरकायो, चूंड जल्दी थींदी।';

  @override
  String get notifications => 'नोटिफ़िकेशन';

  @override
  String get notificationsOff => 'सभु बंद';

  @override
  String get notificationsNote => 'भोजन, वर्कआउट, वज़नु ऐं बैकअप';

  @override
  String get notificationsIntro =>
      'रिमाइंडर हिन फ़ोन ते ई ठहनि था। उन्हनि में तव्हां जो खाधो या वज़नु कॾहिं बि नथो ॾेखारियो वञे।';

  @override
  String get remindMeals => 'भोजन, जेके अञा लिखियल न आहिनि';

  @override
  String get remindMealsNote => 'सिर्फ़ तॾहिं, जॾहिं भोजन अञा ख़ाली हुजे';

  @override
  String remindAt(String time) {
    return '$time ते';
  }

  @override
  String remindUsual(String time) {
    return '$time ते, तव्हां जे हमेशा वारे वक़्त खां पोइ';
  }

  @override
  String get remindNever => 'हीउ भोजन तव्हां नथा लिखो';

  @override
  String get remindFollow => 'मुंहिंजे हमेशा वारे वक़्त ते हलो';

  @override
  String get remindWorkout => 'वर्कआउट वारा ॾींहं';

  @override
  String get remindWorkoutNote => 'तव्हां जे प्लान वारनि ॾींहनि ते';

  @override
  String get remindNoPlan =>
      'जॾहिं तव्हां कंहिं प्लान ते हलंदा, तॾहिं शुरू थींदो';

  @override
  String get remindRest => 'आरामु पूरो थियण ते';

  @override
  String get remindRestNote =>
      'ॿिनि सेटनि जे विच में इशारो, स्क्रीन बंद हुजे तॾहिं बि';

  @override
  String get remindRestOpen =>
      'सिर्फ़ तॾहिं, जॾहिं ऐप खुलियल हुजे। स्क्रीन बंद हुजे तॾहिं बि इशारो मिले, इन लाइ फ़ोन में बिल्कुल सही वक़्त ते इशारो ॾियण जी इजाज़त घुरिजे।';

  @override
  String get remindAllow => 'इजाज़त ॾियो';

  @override
  String get remindWeight => 'हफ़्ते में हिकु भेरो वज़नु';

  @override
  String get remindWeightNote =>
      'सिर्फ़ तॾहिं, जॾहिं 7 ॾींहनि खां वज़नु न तोरियो हुजे';

  @override
  String get remindCheckIn => 'हर ॿिनि हफ़्तनि में लक्ष्य जी जांच';

  @override
  String get remindCheckInNote =>
      'सिर्फ़ तॾहिं, जॾहिं भोजन ऐं वज़नु काफ़ी भेरा लिखियल हुजनि';

  @override
  String get remindBackup => 'महीने में हिकु भेरो बैकअप';

  @override
  String get remindBackupNote =>
      'सिर्फ़ तॾहिं, जॾहिं पोएं बैकअप खां पोइ नवां भोजन लिखियल हुजनि';

  @override
  String get remindBlocked =>
      'तव्हां जो फ़ोन CaloLens जा नोटिफ़िकेशन नथो ॾेखारे। फ़ोन जी सेटिंगुनि में उन्हनि जी इजाज़त ॾियो।';

  @override
  String get remindTest => 'टेस्ट मोकिलियो';

  @override
  String get remindTestTitle => 'हीउ हिकु टेस्ट आहे';

  @override
  String get remindTestBody => 'तव्हां जा रिमाइंडर अहिड़ा नज़र ईंदा।';

  @override
  String get remindMissing => 'रिमाइंडर न आयो?';

  @override
  String get remindMissingBody =>
      'के फ़ोन बैटरी बचाइण लाइ रिमाइंडर रोके छॾींदा आहिनि। फ़ोन जूं सेटिंगूं खोलियो, CaloLens चूंडियो ऐं उन खे पाणेही शुरू थियण ऐं बैटरीअ जी हद खां सवाइ हलण जी इजाज़त ॾियो। रिमाइंडर हिक कलाक ताईं देर सां बि अची सघे थो।';

  @override
  String get noticeMealBody => 'तव्हां छा खाधो? ॿुधायो, या फ़ोटो कढो।';

  @override
  String get noticeWorkout => 'वर्कआउट जो ॾींहुं';

  @override
  String noticeWorkoutBody(String name) {
    return 'अॻियों: $name';
  }

  @override
  String get noticeRest => 'आरामु पूरो थियो';

  @override
  String get noticeRestBody => 'हाणे अॻिएं सेट जो वक़्तु आहे';

  @override
  String get noticeWeight => 'वज़नु तोरण जो वक़्तु';

  @override
  String get noticeWeightBody =>
      'हफ़्ते में हिकु भेरो काफ़ी आहे। असुल ॻाल्हि वज़न जो रुझान आहे।';

  @override
  String get noticeCheckIn => 'ॿ हफ़्ता पूरा थिया';

  @override
  String get noticeCheckInBody => 'ॾिसो त तव्हां जो लक्ष्य कीअं हली रहियो आहे।';

  @override
  String get noticeBackup => 'बैकअप सेव करियो';

  @override
  String get noticeBackupBody => 'तव्हां जी डायरी सिर्फ़ हिन फ़ोन ते आहे।';

  @override
  String get startRemind => 'मूंखे भोजन जी यादि ॾियारियो';

  @override
  String restLeft(String time) {
    return 'आरामु: $time';
  }

  @override
  String restOver(String time) {
    return 'आरामु $time अॻु पूरो थियो';
  }

  @override
  String restLength(String time) {
    return 'आरामु $time। बदिलाइण लाइ टैप करियो।';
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
  String get startNew => 'छा कैलोरियूं ॻणणु तव्हां लाइ नओं आहे?';

  @override
  String get startNewYes => 'हा, मूंखे समुझायो';

  @override
  String get startNewYesNote => '5 नंढा सुफ़हा';

  @override
  String get startNewNo => 'मूं अॻु बि ॻणियूं आहिनि';

  @override
  String get startNewNoNote => 'रुॻो भोजन लिखण जो तरीक़ो';

  @override
  String get startEnergy => 'कैलोरी छा आहे?';

  @override
  String get startEnergyNote =>
      'ऊर्जा जी हिक नंढी मात्रा। इहा खाधे मां मिले थी, ऐं तव्हां जो सरीरु उन खे ख़र्च करे थो, निंड में बि। ऐप उन खे kcal लिखे थी।';

  @override
  String get startEnergySame =>
      'हिक चमचे तेल में अटिकल ओतिरी ई ऊर्जा आहे, जेतिरी इन्हनि मां कंहिं हिक में:';

  @override
  String get startBalance => 'घटि खाओ, ओतिरो ई या वधीक?';

  @override
  String get startBalanceNote =>
      'तव्हां जो सरीरु जेतिरो ख़र्च करे थो, उन जी भेट में।';

  @override
  String get startLess => 'घटि';

  @override
  String get startSame => 'ओतिरो ई';

  @override
  String get startMore => 'वधीक';

  @override
  String get startLessNote =>
      'कुझु हफ़्तनि में तव्हां जो वज़नु आहिस्ते आहिस्ते घटिजे थो।';

  @override
  String get startSameNote => 'तव्हां जो वज़नु अटिकल साॻियो रहे थो।';

  @override
  String get startMoreNote =>
      'कुझु हफ़्तनि में तव्हां जो वज़नु आहिस्ते आहिस्ते वधे थो।';

  @override
  String get startOneDay =>
      'हिक ॾींहं सां तमामु थोरो फ़र्क़ु पवे थो। लूण ऐं पाणीअ सां बि मशीन ते वज़नु घटि वधि थिए थो।';

  @override
  String get startThree => 'असीं आहियूं प्रोटीन, कार्ब ऐं चरॿी।';

  @override
  String get startThreeNote =>
      'खाधो असां जे मेल सां ठहे थो। असां जा रंग तव्हां खे सॼी ऐप में नज़र ईंदा।';

  @override
  String get startProtein =>
      'सरीर खे ठाहे थो ऐं उन जी मरम्मत करे थो। दालि, ॾही, आना, पनीर, मछी।';

  @override
  String get startCarbs => 'जल्दी मिलण वारी ऊर्जा। चांवर, रोटी, मेवो, खंडु।';

  @override
  String get startFatIs =>
      'थोरी मात्रा में घणी ऊर्जा। तेलु, गीहु, बादाम, अखरोट।';

  @override
  String get startDay => 'हर ॾींहं जो हिकु अंगु';

  @override
  String get startDayNote =>
      'तव्हां जो लक्ष्य ॿुधाए थो त ॾींहं में अटिकल केतिरो खाइणो आहे। हीउ रुॻो हिकु मिसालु आहे।';

  @override
  String startDayOf(Object kcal) {
    return '$kcal मां';
  }

  @override
  String get startDayWeek =>
      'थोरो घटि या वधीक थिए त का ॻाल्हि नाहे। सॼो हफ़्तो अहम आहे, हिकु ॾींहुं न।';

  @override
  String startLog(Object log) {
    return 'खाइण खां पोइ “$log” दॿायो';
  }

  @override
  String get startLogNote =>
      'इहो ऐप में हेठि सावो बटणु आहे। हिते आज़मायो। कुझु बि सेव न थींदो।';

  @override
  String get startLogEmpty => 'अञा हिते कुझु नाहे';

  @override
  String get startWay => 'हिकु तरीक़ो चूंडियो';

  @override
  String get startWayNote =>
      'आवाज़ ऐं फ़ोटो लाइ कंहिं AI सेवा जी कुंजी खपे। उन जी ॻाल्हि पोइ कंदासीं।';

  @override
  String get startCheck => 'जांचियो';

  @override
  String get startCheckSaid => 'तव्हां चयो: “दालि ऐं ॿ रोटियूं।”';

  @override
  String get startCheckPhoto => 'तव्हां पंहिंजी थाल्हीअ जो फ़ोटो कढियो।';

  @override
  String get startCheckSearch => 'तव्हां “दालि” टाइप कयो।';

  @override
  String get startCheckScan => 'तव्हां कैमरा हिक पैकेट जे साम्हूं रखी।';

  @override
  String get startCheckNote =>
      'कैलोरियूं खाधे जी टेबल मां अचनि थियूं। ऐप में कंहिं खाधे ते टैप करे उहो या उन जी मात्रा बदिलाए सघो था।';

  @override
  String get startLogged => 'बसि एतिरो ई।';

  @override
  String get startLoggedNote =>
      'हर भोजन ऐं नाश्ते खां पोइ, ऐं कुझु पीअण खां पोइ बि, इएं ई करियो। अंदाज़ो लिखणु कुझु न लिखण खां बेहतर आहे।';

  @override
  String get startOtherWay => 'ॿियो तरीक़ो आज़मायो';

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
