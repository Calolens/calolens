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
  String get logBarcode => 'बारकोड';

  @override
  String added(String food) {
    return '$food: शामिल कयो वियो';
  }

  @override
  String get amount => 'मात्रा';

  @override
  String get amountInvalid => '1 g ऐं 2 kg जे विच में मात्रा लिखो।';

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
  String get listening => 'ॿुधणु चालू आहे। रोकण लाइ टैप करियो।';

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
  String get barcodeTitle => 'बारकोड स्कैन करियो';

  @override
  String get barcodeNumber => 'या नंबर टाइप करियो';

  @override
  String get lookUp => 'ॻोल्हियो';

  @override
  String get barcodeInvalid => 'खाधे जे बारकोड में 8 खां 14 अंग हूंदा आहिनि।';

  @override
  String get barcodeNotFound =>
      'Open Food Facts वटि हीउ अञा न आहे। लेबल तां अंग लिखो, पोइ इहो वरी इस्तेमाल करण लाइ तव्हां वटि रहंदो।';

  @override
  String get barcodeIncomplete =>
      'Open Food Facts वटि हीउ प्रोडक्ट आहे, पर उन जा पोषण जा अंग मौजूद न आहिनि या ग़लत आहिनि।';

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
  String get barcodePrivacy =>
      'सिर्फ़ बारकोड नंबर मोकिलियो वञे थो, Open Food Facts खे। उन जो डेटा स्वयंसेवकनि खां अचे थो, इनकरे लेबल सां मिलाए ॾिसो।';

  @override
  String get addFromLabel => 'लेबल तां शामिल करियो';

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
    return '$least ऐं $most kg जे विच में वज़नु लिखो।';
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
      'हिक लॉक थियल फ़ाइल, जेका सुरक्षित रखो या नएं फ़ोन में खणी वञो।';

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
  String get barcodeLookup => 'बारकोड ऑनलाइन ॻोल्हियो';

  @override
  String get barcodeLookupNote => 'बारकोड नंबर Open Food Facts खे मोकिले थो';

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
      'बुनियादी खाधे जो डेटा अमेरिका जे कृषि विभाग (USDA) खां आहे। हीउ डेटा पब्लिक डोमेन (CC0) में आहे। USDA हिन ऐप जी ताईद नथो करे।';

  @override
  String get recipesTitle => 'CaloLens जूं रेसिपियूं';

  @override
  String get recipesBody =>
      'भारती डिशुनि जो हिसाबु असां जी पंहिंजियुनि रेसिपियुनि ऐं USDA जी सामग्रीअ मां कयल आहे। इहे पहिरियां ड्राफ़्ट आहिनि, जिनि खे अञा कंहिं बि तोरे न जांचियो आहे। तव्हां जो पचाइणु घणो अलॻ थी सघे थो, सभ खां वधीक तेल में।';

  @override
  String get offBody =>
      'स्कैन कयल प्रोडक्ट Open Food Facts ऐं उन जे स्वयंसेवकनि खां अचनि था, Open Database License (ODbL) हेठि। उहे ॿिए खाधे खां अलॻ रखिया वञनि था।';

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
  String get welcomeTitle => 'ॻाल्हायो।\nफ़ोटो कढो।';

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
  String get connectSarvam => 'फ़ोटो ऐं आवाज़ लाइ AI';

  @override
  String get connectSarvamNote => 'ज़रूरी न, Sarvam AI जी कुंजीअ सां';

  @override
  String get previewLabel =>
      'डायरीअ जी झलक: अॼु 615 kcal खाधल, नेरनि ऐं मंझंदि जी मानीअ सां। चौधारी लॻल स्टिकरनि ते लिखियल आहे: 2 इडलियूं, दालि ऐं चांवर, ऐं प्लस 118 kcal।';

  @override
  String get previewBreakfast => 'इडली, सांभर';

  @override
  String get previewLunch => 'दालि तड़का, चांवर';

  @override
  String get previewSay => '2 इडलियूं';

  @override
  String get previewSnap => 'दालि ऐं चांवर';

  @override
  String get previewAdd => '+118 kcal';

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
  String get pointAtBarcode => 'कैमरा बारकोड ॾांहुं करियो';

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
  String get barcodeNotFoundTitle => 'न मिलियो';

  @override
  String get barcodeNoValues => 'अंग मौजूद न आहिनि';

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
      'डिशूं असां जी पंहिंजियुनि रेसिपियुनि मां आहिनि, जेके अञा ड्राफ़्ट आहिनि। बुनियादी खाधो USDA मां आहे।';

  @override
  String get tagYours => 'तव्हां जो';

  @override
  String get tagScanned => 'स्कैन कयल';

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
  String kg(String value) {
    return '$value kg';
  }

  @override
  String get weightFailed => 'तव्हां जो वज़नु लोड न थियो।';

  @override
  String get weightFirst => 'पंहिंजो वज़नु शामिल करियो';

  @override
  String get weightFirstNote => 'ॾिसो त वक़्त सां कीअं बदिलिजे थो';

  @override
  String weightLess(String kg, String day) {
    return '$day खां $kg kg घटि';
  }

  @override
  String weightMore(String kg, String day) {
    return '$day खां $kg kg वधीक';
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
    return 'तव्हां जे वज़न जो लाइन चार्ट। $low ऐं $high kg जे विच में, लिखियल वज़न: $count।';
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
  String get unitKg => 'kg';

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
  String get backupLeavesOutList => 'फ़ोटो\nAPI कुंजियूं\nAI जी हिस्ट्री';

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
  String get unitCm => 'cm';

  @override
  String get goalNotSaved => 'लक्ष्य सेव न थियो';

  @override
  String goalSavedWeight(String kcal, String kg) {
    return 'तव्हां जो लक्ष्य रोज़ु $kcal kcal आहे। वज़नु सेव थी वियो: $kg kg।';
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
  String get barcodeStays =>
      'हिन फ़ोन ते ॻोल्हियो वियो। कुझु बि नथो मोकिलियो वञे।';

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
      'तव्हां जा फ़ोटो सिर्फ़ हिन फ़ोन ते आहिनि। बैकअप फ़ाइल में उहे न आहिनि।';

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
      'को खातो न आहे ऐं ॿिए किथे बि का कॉपी न आहे। बैकअप उहा फ़ाइल आहे, जेका तव्हां ठाहियो था, अहिड़े पासवर्ड सां जंहिं जी ख़बर सिर्फ़ तव्हां खे आहे।';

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
