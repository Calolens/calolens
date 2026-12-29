// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get today => 'आज';

  @override
  String get yesterday => 'कल';

  @override
  String get diary => 'डायरी';

  @override
  String get trends => 'रुझान';

  @override
  String get settings => 'सेटिंग';

  @override
  String get slotBreakfast => 'नाश्ता';

  @override
  String get slotLunch => 'लंच';

  @override
  String get slotSnack => 'स्नैक';

  @override
  String get slotDinner => 'डिनर';

  @override
  String kcal(String value) {
    return '$value kcal';
  }

  @override
  String get protein => 'प्रोटीन';

  @override
  String get carbs => 'कार्ब्स';

  @override
  String get fatName => 'वसा';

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
      other: 'कटोरी',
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
      other: 'करछी',
      one: 'करछी',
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
  String get fatNone => 'बिल्कुल नहीं';

  @override
  String get fatLittle => 'थोड़ा';

  @override
  String get fatNormal => 'सामान्य';

  @override
  String get fatLots => 'ज़्यादा';

  @override
  String get fatQuestion => 'तेल, घी या मक्खन कितना था?';

  @override
  String get sourceUsda => 'USDA';

  @override
  String get sourceUk => 'ब्रिटेन का फ़ूड डेटा';

  @override
  String get sourceRecipe => 'हमारी रेसिपी, एक अनुमान';

  @override
  String get sourceOff => 'Open Food Facts';

  @override
  String get sourceUser => 'आपकी अपनी चीज़';

  @override
  String get sourceAi => 'AI का अनुमान';

  @override
  String get cancel => 'रद्द करें';

  @override
  String get save => 'सेव करें';

  @override
  String get done => 'हो गया';

  @override
  String get undo => 'वापस लें';

  @override
  String get delete => 'मिटाएँ';

  @override
  String get remove => 'हटाएँ';

  @override
  String get add => 'जोड़ें';

  @override
  String get search => 'खोजें';

  @override
  String get clear => 'साफ़ करें';

  @override
  String get tryAgain => 'फिर कोशिश करें';

  @override
  String mealsLogged(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'भोजन दर्ज',
      one: 'भोजन दर्ज',
    );
    return '$_temp0';
  }

  @override
  String get setGoal => 'रोज़ का लक्ष्य तय करें';

  @override
  String copyPreviousDay(int count, String day) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$day के $count भोजन कॉपी करें',
      one: '$day का $count भोजन कॉपी करें',
    );
    return '$_temp0';
  }

  @override
  String copied(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count भोजन कॉपी हुए',
      one: '$count भोजन कॉपी हुआ',
    );
    return '$_temp0';
  }

  @override
  String get logSpeak => 'बोलें या टाइप करें';

  @override
  String get logPhoto => 'फ़ोटो';

  @override
  String get logSearch => 'खोजें';

  @override
  String added(String food) {
    return '$food को जोड़ा गया';
  }

  @override
  String get amount => 'मात्रा';

  @override
  String amountInvalid(String least, String most) {
    return '$least से $most के बीच की मात्रा डालें।';
  }

  @override
  String get addFavourite => 'पसंदीदा में जोड़ें';

  @override
  String get removeFavourite => 'पसंदीदा से हटाएँ';

  @override
  String get searchHint => 'खाने की चीज़ें खोजें';

  @override
  String get favourites => 'पसंदीदा';

  @override
  String get recent => 'हाल की चीज़ें';

  @override
  String get searchFailed => 'खोज नहीं हो पाई।';

  @override
  String noResults(String query) {
    return '“$query” के लिए कुछ नहीं मिला';
  }

  @override
  String get addOwnFood => 'अपनी चीज़ जोड़ें';

  @override
  String get editFood => 'चीज़ में बदलाव करें';

  @override
  String get notANumber => 'कोई संख्या डालें।';

  @override
  String get valuesImplausible =>
      'इनका वज़न खाने की चीज़ के अपने वज़न से ज़्यादा है। आँकड़े जाँच लें।';

  @override
  String get aiEstimateNote =>
      'ये आँकड़े AI का अनुमान हैं, किसी फ़ूड डेटाबेस से नहीं हैं। सेव करने से पहले इन्हें जाँच लें।';

  @override
  String get foodName => 'चीज़ का नाम';

  @override
  String get usualMeasure => 'आम माप';

  @override
  String get speakTitle => 'बोलें या टाइप करें';

  @override
  String get speakHint => '2 इडली, सांभर और चीनी वाली फ़िल्टर कॉफ़ी';

  @override
  String get listeningStops => 'Listening. It stops when you are quiet.';

  @override
  String transcribing(String provider) {
    return '$provider आपकी बात को टेक्स्ट में बदल रहा है';
  }

  @override
  String analysing(String provider) {
    return '$provider खाने की चीज़ें पहचान रहा है';
  }

  @override
  String get matching => 'खाने की चीज़ें खोजी जा रही हैं';

  @override
  String get speakNeedsProvider =>
      'इसके लिए AI कंपनी ज़रूरी है। चुनने के लिए टैप करें।';

  @override
  String get micDenied =>
      'CaloLens को माइक्रोफ़ोन इस्तेमाल करने की अनुमति नहीं है। फ़ोन की सेटिंग में अनुमति दें, या अपना भोजन टाइप करें।';

  @override
  String get micFailed => 'फिर कोशिश करें, या अपना भोजन टाइप करें।';

  @override
  String get noFoodInText =>
      'इसमें खाने की कोई चीज़ नहीं मिली। डिश के नाम बताकर देखें, जैसे “2 इडली और सांभर”।';

  @override
  String get workOffline => 'इसी फ़ोन पर मिलान करें';

  @override
  String get findFoods => 'खाने की चीज़ें पहचानें';

  @override
  String get staysOnPhone =>
      'मिलान इसी फ़ोन पर होता है। कुछ भी भेजा नहीं जाता।';

  @override
  String textGoesTo(String provider) {
    return 'आपके शब्द आपकी कुंजी से $provider को जाते हैं।';
  }

  @override
  String get openAiSettings => 'AI सेटिंग खोलें';

  @override
  String get photoTitle => 'भोजन की फ़ोटो';

  @override
  String get photoTips => 'थोड़ा ऊपर से, अच्छी रोशनी में।';

  @override
  String get camera => 'कैमरा';

  @override
  String get gallery => 'गैलरी';

  @override
  String get noteOptional => 'नोट (वैकल्पिक)';

  @override
  String get noteHint => 'घी में बना है, आधा खाया';

  @override
  String get cameraFailed => 'फिर कोशिश करें, या गैलरी से फ़ोटो चुनें।';

  @override
  String get photoUnreadable => 'यह फ़ाइल ऐसी फ़ोटो नहीं है जिसे ऐप पढ़ सके।';

  @override
  String get noFoodInPhoto => 'दूसरी फ़ोटो आज़माएँ, या खाने की चीज़ खोजें।';

  @override
  String photoGoesTo(String provider) {
    return 'फ़ोटो आपकी कुंजी से $provider को जाती है, लोकेशन के बिना।';
  }

  @override
  String get mealPhoto => 'आपके भोजन की फ़ोटो';

  @override
  String get reviewTitle => 'अपना भोजन जाँचें';

  @override
  String get editMeal => 'भोजन में बदलाव करें';

  @override
  String pleaseCheck(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count की जाँच बाकी',
      one: 'कृपया जाँचें',
    );
    return '$_temp0';
  }

  @override
  String get decisionsFailed =>
      'AI बीच में ही रुक गया, इसलिए हर चीज़ जाँच लें।';

  @override
  String youSaid(String text) {
    return '“$text”';
  }

  @override
  String get workedOutHere => 'इसी फ़ोन पर हिसाब लगाया गया';

  @override
  String sentTo(String provider) {
    return 'आपकी कुंजी से $provider को भेजा गया';
  }

  @override
  String get addFood => 'चीज़ जोड़ें';

  @override
  String get photoLimits =>
      'फ़ोटो में छिपा हुआ तेल या नीचे दबा खाना नहीं दिखता, इसलिए मात्राएँ अनुमान हैं।';

  @override
  String removed(String food) {
    return '$food को हटाया गया';
  }

  @override
  String get mealDeleted => 'भोजन मिटाया गया';

  @override
  String get mealNotDeleted => 'भोजन मिटाया नहीं जा सका। फिर कोशिश करें।';

  @override
  String get changeFood => 'चीज़ बदलें';

  @override
  String heardAs(String name) {
    return '“$name” से';
  }

  @override
  String askFood(String name) {
    return '“$name” इनमें से कौन सी चीज़ है?';
  }

  @override
  String get somethingElse => 'कुछ और';

  @override
  String get askAmount => 'कितनी मात्रा थी?';

  @override
  String get askHidden => 'हो सकता है कुछ हिस्सा छिपा हो। कितनी मात्रा थी?';

  @override
  String noMatch(String name) {
    return '“$name” के लिए कुछ नहीं मिला';
  }

  @override
  String chooseFirst(String name) {
    return '“$name” के लिए कोई चीज़ चुनें या इसे हटाएँ।';
  }

  @override
  String askForEstimate(String provider) {
    return '$provider से अनुमान माँगें';
  }

  @override
  String rangeAndMacros(String low, String high, String protein) {
    return 'शायद $low से $high, साथ में $protein g प्रोटीन';
  }

  @override
  String get saveMeal => 'भोजन सेव करें';

  @override
  String get mealMissing => 'यह भोजन अब आपकी डायरी में नहीं है।';

  @override
  String get savedTitle => 'भोजन सेव हो गया';

  @override
  String get writingSummary => 'सारांश लिखा जा रहा है';

  @override
  String writtenBy(String provider) {
    return 'आपके पुष्टि किए हुए आँकड़ों से $provider ने लिखा';
  }

  @override
  String get readAloud => 'पढ़कर सुनाएँ';

  @override
  String get preparingVoice => 'ऑडियो तैयार हो रहा है';

  @override
  String summaryPlain(String foods) {
    return 'आपने यह दर्ज किया: $foods।';
  }

  @override
  String summaryTemplate(
    String foods,
    String kcal,
    String protein,
    String carbs,
    String fat,
  ) {
    return '$foods: $kcal kcal, साथ में $protein g प्रोटीन, $carbs g कार्ब्स और $fat g वसा।';
  }

  @override
  String get lookUp => 'खोजें';

  @override
  String get barcodeInvalid =>
      'खाने की चीज़ों के बारकोड में 8 से 14 अंक होते हैं।';

  @override
  String get barcodeOffline =>
      'अपना इंटरनेट कनेक्शन देखें। पहले स्कैन किए गए प्रोडक्ट ऑफ़लाइन भी मिल जाते हैं।';

  @override
  String get barcodeUnavailable =>
      'Open Food Facts से जवाब नहीं मिल रहा। थोड़ी देर बाद फिर कोशिश करें।';

  @override
  String get barcodeOff =>
      'यह प्रोडक्ट आपके फ़ोन में सेव नहीं है। इसे खोजने पर सिर्फ़ बारकोड नंबर Open Food Facts को भेजा जाता है।';

  @override
  String lastDays(int count) {
    return '$count दिन';
  }

  @override
  String get trendsEmpty => 'इस पेज को भरने के लिए कुछ भोजन दर्ज करें।';

  @override
  String get weight => 'वज़न';

  @override
  String weightInvalid(String least, String most) {
    return '$least से $most के बीच का वज़न डालें।';
  }

  @override
  String get goalTitle => 'रोज़ का लक्ष्य';

  @override
  String get goalCalculate => 'हिसाब लगाएँ';

  @override
  String get goalOwn => 'मेरी संख्या';

  @override
  String get dailyEnergy => 'मेरा लक्ष्य';

  @override
  String get age => 'उम्र';

  @override
  String get height => 'लंबाई';

  @override
  String get sex => 'लिंग';

  @override
  String get sexHelp =>
      'सिर्फ़ फ़ॉर्मूले के लिए। जवाब न देने पर बीच का मान लिया जाता है।';

  @override
  String get female => 'महिला';

  @override
  String get male => 'पुरुष';

  @override
  String get preferNotToSay => 'जवाब नहीं देना';

  @override
  String get activity => 'मेरी रोज़ की गतिविधि';

  @override
  String get activitySedentary => 'ज़्यादातर बैठे रहना';

  @override
  String get pace => 'मेरा मकसद';

  @override
  String get goalAdultsOnly =>
      'यह कैलकुलेटर वयस्कों के लिए बना है। अगर आपकी उम्र 18 साल से कम है, तो कृपया डॉक्टर या डाइटीशियन से पूछें।';

  @override
  String perDay(String kcal) {
    return 'रोज़ $kcal kcal';
  }

  @override
  String maintenance(String kcal) {
    return 'आपकी रोज़ की खपत शायद करीब $kcal kcal है।';
  }

  @override
  String warnFloor(String kcal) {
    return 'ऐप $kcal kcal से कम का लक्ष्य तय नहीं करता। इससे कम खाने की योजना डॉक्टर के साथ मिलकर बनानी चाहिए।';
  }

  @override
  String get warnDeficit =>
      'यह आपकी अनुमानित रोज़ की खपत से बहुत कम है। धीमी रफ़्तार को बनाए रखना ज़्यादा आसान होता है।';

  @override
  String get warnUnderweight =>
      'आपकी लंबाई के हिसाब से आपका वज़न पहले से ही कम है। वज़न और घटाने से पहले कृपया डॉक्टर से बात करें।';

  @override
  String get notMedical =>
      'CaloLens अनुमान देता है, डॉक्टरी सलाह नहीं। अगर आप गर्भवती हैं, बीमार हैं या आपको कभी खाने से जुड़ा विकार (ईटिंग डिसऑर्डर) रहा है, तो कृपया पहले किसी विशेषज्ञ से पूछें।';

  @override
  String get saveGoal => 'लक्ष्य सेव करें';

  @override
  String get inUse => 'इस्तेमाल में';

  @override
  String get offlineNow => 'सिर्फ़ यह फ़ोन';

  @override
  String agreeAgain(String provider) {
    return '$provider को आपकी दोबारा सहमति का इंतज़ार है';
  }

  @override
  String get customServer => 'आपका अपना सर्वर';

  @override
  String get sarvamNote => 'सारे काम, भारतीय भाषाओं के लिए बना';

  @override
  String get openaiNote => 'फ़ोटो और आवाज़, पढ़कर सुनाना नहीं';

  @override
  String get anthropicNote => 'फ़ोटो और टेक्स्ट, आवाज़ नहीं';

  @override
  String get customNote => 'OpenAI के साथ काम करने वाला कोई भी पता';

  @override
  String get sarvamData =>
      'फ़ोटो के लिए ऐसे ओपन मॉडल इस्तेमाल होते हैं जिन्हें Sarvam होस्ट करता है। ट्रेनिंग के बारे में Sarvam के दस्तावेज़ आपस में मेल नहीं खाते। उसकी प्राइवेसी पॉलिसी कहती है कि कॉन्टेंट इस्तेमाल होता है, जब तक आप इसके लिए मना न करें। उसका लाइसेंस कहता है कि कॉन्टेंट इस्तेमाल नहीं होता, जब तक आप इसकी मंज़ूरी न दें। अपने Sarvam खाते में यह सेटिंग देख लें।';

  @override
  String get openaiData =>
      'आपका डेटा कितने समय तक रखा जाएगा और कैसे इस्तेमाल होगा, यह OpenAI के अपने नियम तय करते हैं। सहमति देने से पहले उसकी प्राइवेसी पॉलिसी पढ़ें।';

  @override
  String get anthropicData =>
      'आपका डेटा कितने समय तक रखा जाएगा और कैसे इस्तेमाल होगा, यह Anthropic के अपने नियम तय करते हैं। डिफ़ॉल्ट मॉडल के लिए डेटा का 30 दिन तक रखा जाना ज़रूरी है। सहमति देने से पहले उसकी प्राइवेसी पॉलिसी पढ़ें।';

  @override
  String get customData =>
      'यह सर्वर जो भी चलाता है, वह आपका भेजा हुआ सब कुछ पढ़ सकता है। सिर्फ़ ऐसा सर्वर इस्तेमाल करें जिस पर आपको भरोसा हो।';

  @override
  String get sendsPhoto =>
      'भोजन की वे फ़ोटो जिन्हें आप विश्लेषण के लिए चुनें, छोटी करके और लोकेशन के बिना';

  @override
  String get sendsVoice =>
      'आवाज़ की रिकॉर्डिंग, जिन्हें यह फ़ोन भेजने के तुरंत बाद मिटा देता है';

  @override
  String get sendsNumbers =>
      'आप जो टाइप करें और जो खाना आप सबसे ज़्यादा खाते हैं। सारांश के लिए: सेव किया हुआ भोजन, उस दिन का कुल जोड़ और आपका लक्ष्य';

  @override
  String get neverSends => 'आपका वज़न या दूसरे दिनों का भोजन कभी नहीं';

  @override
  String get getKey => 'कुंजी पाएँ';

  @override
  String get readPrivacyPolicy => 'प्राइवेसी पॉलिसी';

  @override
  String get serverAddress => 'सर्वर का पता';

  @override
  String get apiKey => 'API कुंजी';

  @override
  String get apiKeyOptional => 'API कुंजी, अगर हो';

  @override
  String get keySaved =>
      'एक कुंजी सेव है। उसे बनाए रखने के लिए यह जगह खाली छोड़ दें।';

  @override
  String get keyStored =>
      'सिर्फ़ इस फ़ोन के सुरक्षित स्टोरेज में रखी जाती है। इस्तेमाल का बिल आपकी AI कंपनी आपको भेजती है।';

  @override
  String get jobPhoto => 'फ़ोटो';

  @override
  String get jobText => 'शब्द';

  @override
  String get jobPhotoDecision => 'फ़ोटो से चुनाव';

  @override
  String get jobTextDecision => 'शब्दों से चुनाव';

  @override
  String get jobSummary => 'सारांश';

  @override
  String get jobSpeech => 'आवाज़ से टेक्स्ट';

  @override
  String get jobVoice => 'पढ़कर सुनाना';

  @override
  String get adultConfirm => 'मेरी उम्र 18 साल या उससे ज़्यादा है';

  @override
  String consent(String provider) {
    return 'यह डेटा $provider को भेजने के लिए मेरी सहमति है';
  }

  @override
  String get httpsNeeded => 'ऐसा पता डालें जो https:// से शुरू होता हो';

  @override
  String get modelNeeded => 'इस सर्वर ने कोई सूची नहीं दी। मॉडल का नाम डालें।';

  @override
  String get keyNeeded => 'अपनी API कुंजी डालें।';

  @override
  String get checkingKey => 'कुंजी की जाँच हो रही है';

  @override
  String get checkAndUse => 'कुंजी जाँचें और इस्तेमाल करें';

  @override
  String providerReady(String provider) {
    return '$provider तैयार है';
  }

  @override
  String get keyRemoved => 'इस फ़ोन से कुंजी हटा दी गई';

  @override
  String get removeKey => 'कुंजी और सहमति हटाएँ';

  @override
  String errorAuth(String provider) {
    return '$provider ने कुंजी स्वीकार नहीं की। देख लें कि कुंजी पूरी है और अब भी चालू है।';
  }

  @override
  String errorPayment(String provider) {
    return 'आपके $provider खाते में क्रेडिट खत्म हो गया है।';
  }

  @override
  String errorRateLimited(String provider) {
    return '$provider को आपके खाते से बहुत ज़्यादा अनुरोध मिल रहे हैं। एक मिनट रुककर फिर कोशिश करें।';
  }

  @override
  String errorModel(String provider) {
    return 'ऐप में सेट किए गए मॉडल को $provider नहीं पहचानता। कोई दूसरा मॉडल चुनें।';
  }

  @override
  String errorRefused(String provider) {
    return '$provider ने जवाब देने से मना कर दिया। किसी और तरीके से कोशिश करें।';
  }

  @override
  String get errorTooLarge =>
      'यह भेजने के लिए बहुत बड़ी है। कोई छोटी फ़ोटो आज़माएँ।';

  @override
  String errorNetwork(String provider) {
    return '$provider से संपर्क नहीं हो पाया। अपना इंटरनेट कनेक्शन देखें।';
  }

  @override
  String errorTimeout(String provider) {
    return '$provider ने जवाब देने में बहुत देर लगा दी। फिर कोशिश करें।';
  }

  @override
  String get errorNoSpeech =>
      'फ़ोन को पास रखकर फिर कोशिश करें, या अपना भोजन टाइप करें।';

  @override
  String errorBadResponse(String provider) {
    return '$provider ने ऐसा जवाब दिया जो ऐप के काम नहीं आ सका। फिर कोशिश करें।';
  }

  @override
  String errorServer(String provider) {
    return '$provider में अभी कोई दिक्कत है। थोड़ी देर बाद फिर कोशिश करें।';
  }

  @override
  String get errorNotFood => 'AI इस चीज़ को नहीं जानता। इसे खुद जोड़ें।';

  @override
  String get errorCancelled => 'रोक दिया गया।';

  @override
  String get backupTitle => 'बैकअप';

  @override
  String get backupIntro =>
      'एक फ़ाइल, जिसे सँभालकर रखें या नए फ़ोन पर ले जाएँ।';

  @override
  String get passphrase => 'पासवर्ड';

  @override
  String get passphraseAgain => 'वही पासवर्ड दोबारा';

  @override
  String passphraseShort(int count) {
    return 'कम से कम $count अक्षर रखें।';
  }

  @override
  String get passphraseMismatch => 'दोनों पासवर्ड अलग-अलग हैं।';

  @override
  String get passphraseNeeded => 'बैकअप का पासवर्ड डालें।';

  @override
  String get passphraseWarning =>
      'खोया हुआ पासवर्ड कोई भी वापस नहीं ला सकता। उसे किसी सुरक्षित जगह लिख लें।';

  @override
  String get showPassphrase => 'पासवर्ड दिखाएँ';

  @override
  String get hidePassphrase => 'पासवर्ड छिपाएँ';

  @override
  String get createBackup => 'फ़ाइल सेव करें';

  @override
  String get restoreBackup => 'रीस्टोर करें';

  @override
  String get backupNotABackup =>
      'यह CaloLens का बैकअप नहीं है। कोई दूसरी फ़ाइल चुनें।';

  @override
  String get backupTooNew =>
      'यह बैकअप ऐप के नए वर्शन का है। पहले CaloLens को अपडेट करें।';

  @override
  String get backupWrongPassphrase =>
      'पासवर्ड गलत है, या फ़ाइल में बदलाव हुआ है।';

  @override
  String get backupDamaged => 'बैकअप खराब है। कुछ भी बदला नहीं गया।';

  @override
  String get summaries => 'सारांश';

  @override
  String get aiSummaries => 'AI सारांश';

  @override
  String get aiSummariesNote =>
      'आपके पुष्टि किए हुए आँकड़ों से आपकी AI कंपनी लिखती है';

  @override
  String get summaryLanguage => 'सारांश की भाषा';

  @override
  String get foodISeeMost => 'आप ज़्यादातर क्या खाते हैं';

  @override
  String get southIndian => 'दक्षिण भारतीय';

  @override
  String get northIndian => 'उत्तर भारतीय';

  @override
  String get privacyAndNumbers => 'प्राइवेसी और आँकड़े';

  @override
  String get hideNumbers => 'आँकड़े छिपाएँ';

  @override
  String get hideNumbersNote => 'कैलोरी देखे बिना अपना खाना दर्ज करें';

  @override
  String get keepPhotos => 'भोजन की फ़ोटो रखें';

  @override
  String get keepPhotosNote => 'सिर्फ़ इस फ़ोन पर। आप हर फ़ोटो मिटा सकते हैं।';

  @override
  String get barcodeLookup => 'पैकेट वाली चीज़ें ऑनलाइन खोजें';

  @override
  String get barcodeLookupNote =>
      'बारकोड नंबर, या आप जो शब्द खोजते हैं वह, Open Food Facts को भेजा जाता है';

  @override
  String get dataTitle => 'डेटा';

  @override
  String get aiActivity => 'AI को क्या भेजा गया';

  @override
  String get privacyIntro =>
      'यह सूची आपके फ़ोन पर ही रहती है। इसमें फ़ोटो और रिकॉर्डिंग नहीं रखी जातीं।';

  @override
  String get nothingSent => 'सूची खाली है।';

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
  String get latestRequests => 'हाल के अनुरोध';

  @override
  String get failed => 'नहीं हुआ';

  @override
  String get kindPhoto => 'भोजन की फ़ोटो';

  @override
  String get kindText => 'टाइप किया या बोला हुआ टेक्स्ट';

  @override
  String get kindDecide => 'भोजन के बारे में सवाल';

  @override
  String get kindSummary => 'सारांश के लिए भोजन के आँकड़े';

  @override
  String get kindSpeech => 'आवाज़ की रिकॉर्डिंग';

  @override
  String get kindVoice => 'पढ़कर सुनाने के लिए सारांश का टेक्स्ट';

  @override
  String get kindEstimate => 'खाने की चीज़ का नाम';

  @override
  String get deleteHistory => 'यह इतिहास मिटाएँ';

  @override
  String get deleteHistoryBody =>
      'इसे मिटाने से वह डेटा नहीं मिटता जो किसी AI कंपनी ने अपने पास रखा हो।';

  @override
  String get sourcesTitle => 'डेटा और लाइसेंस';

  @override
  String get usdaBody =>
      'खाने की कई बुनियादी चीज़ों का डेटा अमेरिका के कृषि विभाग (USDA) से आता है। यह डेटा पब्लिक डोमेन (CC0) में है। USDA इस ऐप का समर्थन नहीं करता।';

  @override
  String get recipesTitle => 'CaloLens की रेसिपी';

  @override
  String get recipesBody =>
      'भारतीय डिश का हिसाब हमारी अपनी रेसिपी और USDA व ब्रिटेन के डेटा में दी गई सामग्री से लगाया गया है। ये शुरुआती ड्राफ़्ट हैं, जिन्हें अभी तक किसी ने तौलकर नहीं जाँचा है। आपका खाना काफ़ी अलग हो सकता है, खासकर तेल के मामले में।';

  @override
  String get offBody =>
      'पैकेट वाली चीज़ें Open Food Facts और उसके वॉलंटियर से आती हैं, ओपन डेटाबेस लाइसेंस (ODbL) के तहत। इन्हें खाने की बाकी चीज़ों से अलग रखा जाता है।';

  @override
  String get rangesTitle => 'कैलोरी की रेंज के बारे में';

  @override
  String get rangesBody =>
      'भोजन जाँचते समय जो रेंज दिखती है, वह मानी हुई रेंज है, मापी हुई गलती नहीं: तौली हुई चीज़ों के लिए करीब 10%, घरेलू माप के लिए 20%, टाइप की या बोली हुई मात्रा के लिए 25% और फ़ोटो के लिए 35%।';

  @override
  String databaseVersion(String version) {
    return 'फ़ूड डेटाबेस $version';
  }

  @override
  String get softwareLicences => 'सॉफ़्टवेयर लाइसेंस';

  @override
  String get legalese => 'AGPL-3.0 लाइसेंस के तहत मुक्त सॉफ़्टवेयर।';

  @override
  String get welcomeBody =>
      'भारतीय और दूसरे खाने की कैलोरी, इसी फ़ोन पर एन्क्रिप्ट की हुई। न कोई खाता, न CaloLens का कोई सर्वर।';

  @override
  String get quickMatch => 'झटपट पहचान';

  @override
  String get quickMatchBody =>
      'इसी फ़ोन पर फ़ोटो देखकर डिश के सुझाव देती है, बिना AI कंपनी और बिना इंटरनेट के। सही डिश और मात्रा आप चुनते हैं।';

  @override
  String get quickMatchAskBody =>
      'फ़ाइल Hugging Face से आती है और आपके फ़ोन में भी इतनी ही जगह लेती है। अगर आपका डेटा सीमित है, तो Wi-⁠Fi इस्तेमाल करें।';

  @override
  String get quickMatchFailed =>
      'डाउनलोड रुक गया। अपना इंटरनेट कनेक्शन देखें, फिर जहाँ रुका था वहीं से जारी रखें।';

  @override
  String quickMatchRemove(int mb) {
    return 'हटाएँ ($mb MB)';
  }

  @override
  String get quickMatchUse => 'इसी फ़ोन पर सुझाव पाएँ';

  @override
  String get quickMatchPick => 'इनमें से कौन सी डिश है?';

  @override
  String get quickMatchBroken =>
      'झटपट पहचान इस फ़ोन पर काम नहीं कर पाई। इसके बजाय खाने की चीज़ खोजें।';

  @override
  String get textSource =>
      'पोषण तालिकाएँ PaddlePaddle के PP-OCRv6 से पढ़ी जाती हैं, Apache 2.0 लाइसेंस के तहत। CaloLens ने इसे फ़ोन के लिए बदला है।';

  @override
  String get quickMatchSource =>
      'फ़ोटो से मिलने वाले सुझाव Google के SigLIP 2 से आते हैं, जिसे litert-community ने फ़ोन के लिए बदला है, Apache 2.0 लाइसेंस के तहत।';

  @override
  String downloaded(int percent, int mb) {
    return '$mb MB में से $percent%';
  }

  @override
  String get startFailedTitle => 'आपकी डायरी नहीं खुली';

  @override
  String get startFailed =>
      'ऐप का डेटा खोलते समय कुछ गड़बड़ हुई। आपकी डायरी में कोई बदलाव नहीं हुआ है।';

  @override
  String get startKeyLost =>
      'आपकी डायरी का लॉक खोलने वाली कुंजी नहीं मिल रही या मेल नहीं खाती। कभी-कभी फ़ोन रीस्टार्ट करने से काम बन जाता है। आपकी डायरी की फ़ाइल में कोई बदलाव नहीं हुआ है।';

  @override
  String get startOver => 'नई डायरी शुरू करें';

  @override
  String get startOverTitle => 'नई डायरी शुरू करें?';

  @override
  String get startOverBody =>
      'पुरानी डायरी अलग रख दी जाती है, मिटाई नहीं जाती, लेकिन ऐप उसे अब पढ़ नहीं सकता। अगर आपके पास बैकअप फ़ाइल है, तो उसे नई डायरी में रीस्टोर किया जा सकता है।';

  @override
  String get addAgain => 'फिर से जोड़ें';

  @override
  String addedMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count चीज़ें जोड़ी गईं',
      one: '$count चीज़ जोड़ी गई',
    );
    return '$_temp0';
  }

  @override
  String addTo(String slot) {
    return 'यहाँ जोड़ें: $slot';
  }

  @override
  String chosen(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count चीज़ें',
      one: '$count चीज़',
    );
    return '$_temp0';
  }

  @override
  String lessOf(String food) {
    return '$food कम करें';
  }

  @override
  String moreOf(String food) {
    return '$food बढ़ाएँ';
  }

  @override
  String quickAdd(String food) {
    return '$food जोड़ें';
  }

  @override
  String quickRemove(String food) {
    return '$food हटाएँ';
  }

  @override
  String get chooseDay => 'दिन चुनें';

  @override
  String dayLogged(String day) {
    return '$day, कुछ दर्ज है';
  }

  @override
  String get setGoalNote => 'देखें कि हर दिन लक्ष्य के मुकाबले कैसा रहा';

  @override
  String get tryExample => 'इनमें से कोई आज़माएँ';

  @override
  String get example1 => '2 इडली और सांभर';

  @override
  String get example2 => 'दाल और 2 रोटी';

  @override
  String get example3 => '1 प्लेट चिकन बिरयानी';

  @override
  String get log => 'दर्ज करें';

  @override
  String ofGrams(String grams) {
    return '$grams g में से';
  }

  @override
  String get eatenToday => 'kcal आज खाई';

  @override
  String get eatenThen => 'kcal खाई';

  @override
  String kcalLeft(String kcal) {
    return '$kcal kcal बाकी';
  }

  @override
  String kcalOver(String kcal) {
    return '$kcal kcal ज़्यादा';
  }

  @override
  String goalOf(String kcal) {
    return 'लक्ष्य $kcal';
  }

  @override
  String get offlineChoice => 'सिर्फ़ यह फ़ोन';

  @override
  String get offlineChoiceNote =>
      'कुछ भी भेजा नहीं जाता। टाइप करें, खोजें या स्कैन करें';

  @override
  String get aiOff => 'AI बंद है';

  @override
  String nowInUse(String provider) {
    return '$provider इस्तेमाल में है';
  }

  @override
  String whatItGets(String provider) {
    return '$provider को क्या मिलता है';
  }

  @override
  String get whatServerGets => 'आपके सर्वर को क्या मिलता है';

  @override
  String get yourKey => 'आपकी कुंजी';

  @override
  String get yourServer => 'आपका सर्वर';

  @override
  String get paste => 'पेस्ट करें';

  @override
  String get nothingToPaste =>
      'पेस्ट करने के लिए कुछ नहीं है। पहले अपनी कुंजी कॉपी करें।';

  @override
  String get showKey => 'कुंजी दिखाएँ';

  @override
  String get hideKey => 'कुंजी छिपाएँ';

  @override
  String get modelName => 'मॉडल का नाम';

  @override
  String get modelNameHelp =>
      'अपने सर्वर की सूची से चुनने के लिए इसे खाली छोड़ दें';

  @override
  String get checkAndSave => 'जाँचें और सेव करें';

  @override
  String get tickBoth => 'आगे बढ़ने के लिए दोनों बॉक्स पर टिक करें';

  @override
  String get startDiary => 'मेरी डायरी शुरू करें';

  @override
  String get quickMatchOffer => 'फ़ोटो से डिश पहचानें, ऑफ़लाइन';

  @override
  String get quickMatchOn => 'तैयार, ऑफ़लाइन काम करती है';

  @override
  String get quickMatchStopped => 'अधूरा है';

  @override
  String downloadSize(int mb) {
    return '$mb MB डाउनलोड करें';
  }

  @override
  String get continueDownload => 'डाउनलोड जारी रखें';

  @override
  String get quickMatchRemoveTitle => 'झटपट पहचान हटाएँ?';

  @override
  String quickMatchRemoveBody(int mb) {
    return 'इसे फिर इस्तेमाल करने के लिए $mb MB दोबारा डाउनलोड करने होंगे।';
  }

  @override
  String get whatDidYouEat => 'आपने क्या खाया?';

  @override
  String get typeHint => 'या टाइप करें, जैसे 3 डोसा और चटनी';

  @override
  String get speakReady => 'टैप करें और बोलें';

  @override
  String get speakReadyNote => 'आपने क्या खाया, अपनी भाषा में बताएँ';

  @override
  String secondsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count सेकंड बाकी',
      one: '$count सेकंड बाकी',
    );
    return '$_temp0';
  }

  @override
  String get writingDown => 'आपकी बात लिखी जा रही है';

  @override
  String get speakInstead => 'इसके बजाय बोलें';

  @override
  String get speakSetUp => 'अपना भोजन बोलकर बताएँ';

  @override
  String get speakAgain => 'फिर से बोलें';

  @override
  String get noMicrophone => 'माइक्रोफ़ोन बंद है';

  @override
  String get photoTipTitle => 'पूरी प्लेट फ़ोटो में आने दें';

  @override
  String get photoLoading => 'फ़ोटो तैयार हो रही है';

  @override
  String get otherPhoto => 'दूसरी फ़ोटो चुनें';

  @override
  String get newPhoto => 'नई फ़ोटो लें';

  @override
  String get photoReaders => 'फ़ोटो में खाना कौन पहचाने?';

  @override
  String get photoAi => 'कोई AI कंपनी';

  @override
  String get photoAiNote =>
      'खाने की हर चीज़ और उसकी मात्रा पहचानती है। आपकी अपनी कुंजी ज़रूरी है।';

  @override
  String get searchTheFood => 'खाने की चीज़ें खोजें';

  @override
  String get noneOfThese => 'इनमें से कोई नहीं? खोजें';

  @override
  String get noFoodTitle => 'खाने की कोई चीज़ नहीं मिली';

  @override
  String get cameraClosed => 'कैमरा नहीं खुला';

  @override
  String get lookingUp => 'खोजा जा रहा है';

  @override
  String get chooseAmount => 'मात्रा चुनें';

  @override
  String get cameraStarting => 'कैमरा चालू हो रहा है';

  @override
  String get scannerDenied =>
      'CaloLens को कैमरा इस्तेमाल करने की अनुमति नहीं है। फ़ोन की सेटिंग में अनुमति दें, या नंबर टाइप करें।';

  @override
  String get scannerFailed => 'फिर कोशिश करें, या नंबर टाइप करें।';

  @override
  String get lightOn => 'लाइट चालू करें';

  @override
  String get lightOff => 'लाइट बंद करें';

  @override
  String get barcodeDigits => '8 से 14 अंक';

  @override
  String get barcodeOffTitle => 'ऑनलाइन खोज बंद है';

  @override
  String get barcodeTurnOn => 'चालू करें और खोजें';

  @override
  String get failedKey => 'कुंजी काम नहीं कर रही';

  @override
  String get failedCredit => 'क्रेडिट खत्म हो गया';

  @override
  String get failedBusy => 'बहुत ज़्यादा अनुरोध';

  @override
  String get failedModel => 'अनजान मॉडल';

  @override
  String get failedNetwork => 'इंटरनेट कनेक्शन नहीं है';

  @override
  String get failedSlow => 'बहुत ज़्यादा देर लग गई';

  @override
  String get failedSpeech => 'कोई शब्द सुनाई नहीं दिया';

  @override
  String get failedOther => 'यह नहीं हो पाया';

  @override
  String quickMatchNote(int mb) {
    return 'इसी फ़ोन पर डिश के सुझाव, बिना AI या इंटरनेट के। $mb MB।';
  }

  @override
  String get quickMatchLooking => 'इसी फ़ोन पर खोजा जा रहा है';

  @override
  String get kcalInMeal => 'kcal इस भोजन में';

  @override
  String foodsInMeal(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'चीज़ें इस भोजन में',
      one: 'चीज़ इस भोजन में',
    );
    return '$_temp0';
  }

  @override
  String get foods => 'खाने की चीज़ें';

  @override
  String get mealNotSaved => 'भोजन सेव नहीं हुआ';

  @override
  String get changesNotSaved => 'बदलाव सेव नहीं हुए';

  @override
  String get saveFailed => 'भोजन सेव नहीं हुआ। फिर कोशिश करें।';

  @override
  String fatNote(String level) {
    return 'तेल या घी: $level';
  }

  @override
  String ourGuess(String amount) {
    return 'हमारा अंदाज़ा: $amount';
  }

  @override
  String get otherAmount => 'कोई और';

  @override
  String get noFoodsLeft => 'यह भोजन खाली है। सेव करने के लिए कोई चीज़ जोड़ें।';

  @override
  String get searchFood => 'इसे खोजें';

  @override
  String kcalFrom(String foods) {
    return 'kcal, $foods से';
  }

  @override
  String leftToday(String kcal) {
    return 'आज $kcal kcal बाकी';
  }

  @override
  String noSummary(String reason) {
    return 'इस बार सारांश नहीं है। $reason';
  }

  @override
  String get stopReading => 'सुनाना बंद करें';

  @override
  String get kcalUnit => 'kcal';

  @override
  String get searchAnyLanguage => 'कोई भी खाना, कोई भी भाषा';

  @override
  String get searchAnyLanguageBody =>
      'खोज इंटरनेट के बिना चलती है। कोई एक आज़माएँ:';

  @override
  String get tryEnglish => 'idli';

  @override
  String get tryMalayalam => 'ചോറ്';

  @override
  String get tryHindi => 'दाल';

  @override
  String get noResultsBody =>
      'कम अक्षर या दूसरी स्पेलिंग आज़माएँ। या इसे एक बार जोड़ लें, अगली बार यह यहीं मिलेगी।';

  @override
  String get dishesNote =>
      'डिश हमारी अपनी रेसिपी से आती हैं, जो अभी ड्राफ़्ट हैं। खाने की बुनियादी चीज़ें USDA और ब्रिटेन के डेटा से आती हैं।';

  @override
  String get tagYours => 'आपकी';

  @override
  String editNamed(String food) {
    return '$food में बदलाव करें';
  }

  @override
  String get chosenFoods => 'चुनी हुई चीज़ें';

  @override
  String get showChosen => 'चुनी हुई चीज़ें दिखाएँ';

  @override
  String takenOut(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count चीज़ें हटाई गईं',
      one: '$count चीज़ हटाई गई',
    );
    return '$_temp0';
  }

  @override
  String get newFood => 'नई चीज़';

  @override
  String get saveFood => 'चीज़ सेव करें';

  @override
  String get foodDeleted => 'चीज़ मिटाई गई। दर्ज किए हुए भोजन बने रहेंगे।';

  @override
  String get nameNeeded => 'खाने की चीज़ को नाम दें।';

  @override
  String get kcalNeeded => 'kcal डालें।';

  @override
  String get energyIn => 'इतने में ऊर्जा';

  @override
  String get hundredGrams => '100 g';

  @override
  String oneOf(String unit) {
    return '1 $unit';
  }

  @override
  String oneWeighs(String unit) {
    return '1 $unit का वज़न';
  }

  @override
  String get usualWeight =>
      'आम तौर पर इसका वज़न इतना होता है। अगर आपकी चीज़ का वज़न अलग है, तो इसे बदल लें।';

  @override
  String get energyWorkedOut => 'प्रोटीन, कार्ब्स और वसा से हिसाब लगाया गया';

  @override
  String kcalTooHigh(String grams, String max) {
    return '$grams g खाने में ज़्यादा से ज़्यादा $max kcal होती हैं।';
  }

  @override
  String isForOne(String unit) {
    return 'यह 1 $unit के लिए है';
  }

  @override
  String get macros => 'प्रोटीन, कार्ब्स और वसा';

  @override
  String get optional => 'वैकल्पिक';

  @override
  String macrosAddUp(String kcal, String typed) {
    return 'इनका जोड़ करीब $kcal kcal होता है, $typed नहीं।';
  }

  @override
  String useKcal(String kcal) {
    return '$kcal kcal इस्तेमाल करें';
  }

  @override
  String get brandAndMeasure => 'ब्रांड और माप';

  @override
  String get brand => 'ब्रांड';

  @override
  String get trendsAverage => 'kcal रोज़, औसतन';

  @override
  String get trendsTodayOnly => 'kcal आज अब तक';

  @override
  String trendsOneDay(String day) {
    return 'kcal ($day)';
  }

  @override
  String nearGoal(String goal) {
    return 'आपके लक्ष्य $goal के करीब।';
  }

  @override
  String underGoal(String kcal, String goal) {
    return 'आपके लक्ष्य $goal से $kcal kcal कम।';
  }

  @override
  String overGoal(String kcal, String goal) {
    return 'आपके लक्ष्य $goal से $kcal kcal ज़्यादा।';
  }

  @override
  String betweenDays(String low, String high) {
    return 'दिन के हिसाब से $low से $high kcal के बीच।';
  }

  @override
  String get averageSoon => 'पहला पूरा दिन बीतने के बाद आपका औसत दिखेगा।';

  @override
  String fromFullDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count पूरे दिनों के आधार पर।',
      one: '$count पूरे दिन के आधार पर।',
    );
    return '$_temp0';
  }

  @override
  String get todayLater => 'आज का दिन पूरा होने के बाद गिना जाएगा।';

  @override
  String factsSoon(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'क्या खास रहा, यह देखने के लिए $count दिन और दर्ज करें।',
      one: 'क्या खास रहा, यह देखने के लिए $count दिन और दर्ज करें।',
    );
    return '$_temp0';
  }

  @override
  String factTarget(int hit, int days) {
    return '$days में से $hit दिन लक्ष्य पर';
  }

  @override
  String factTargetNote(String goal) {
    return '$goal के 10% के दायरे में';
  }

  @override
  String factMore(String kcal) {
    return 'रोज़ $kcal kcal ज़्यादा';
  }

  @override
  String factLess(String kcal) {
    return 'रोज़ $kcal kcal कम';
  }

  @override
  String factThanBefore(int count) {
    return 'उससे पहले के $count दिनों के मुकाबले';
  }

  @override
  String get factSame => 'ऊर्जा लगभग उतनी ही';

  @override
  String factAsBefore(int count) {
    return 'जितनी उससे पहले के $count दिनों में थी';
  }

  @override
  String factWeekendMore(String kcal) {
    return 'वीकेंड पर $kcal kcal ज़्यादा';
  }

  @override
  String factWeekendLess(String kcal) {
    return 'वीकेंड पर $kcal kcal कम';
  }

  @override
  String get factWeekendNote => 'हफ़्ते के बाकी दिनों के मुकाबले';

  @override
  String factHighest(String day) {
    return 'सबसे ज़्यादा: $day';
  }

  @override
  String get factHighestToday => 'सबसे ज़्यादा आज';

  @override
  String factProtein(String grams) {
    return 'रोज़ $grams g प्रोटीन';
  }

  @override
  String factProteinShort(String grams) {
    return '$grams g की कमी';
  }

  @override
  String get factProteinNear => 'आपके लक्ष्य के करीब';

  @override
  String get factProteinReached => 'लक्ष्य पूरा हुआ';

  @override
  String get touchBar => 'किसी दिन को देखने के लिए उसका बार छुएँ';

  @override
  String get notLogged => 'दर्ज नहीं';

  @override
  String get todaySoFar => 'आज अब तक';

  @override
  String get goalWord => 'लक्ष्य';

  @override
  String get averageWord => 'औसत';

  @override
  String openDay(String day) {
    return '$day का दिन खोलें';
  }

  @override
  String barsWords(int days, String said, int empty) {
    String _temp0 = intl.Intl.pluralLogic(
      empty,
      locale: localeName,
      other: '$empty दिन कुछ दर्ज नहीं है।',
      one: '$empty दिन कुछ दर्ज नहीं है।',
      zero: 'हर दिन कुछ दर्ज है।',
    );
    return '$days दिनों का बार चार्ट। $said। $_temp0';
  }

  @override
  String get averageDay => 'एक औसत दिन';

  @override
  String get macroShare =>
      'हर कार्ड उतना भरता है, जितना आपकी ऊर्जा में उसका हिस्सा है।';

  @override
  String daysWithMeals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'दिन भोजन दर्ज हुआ',
      one: 'दिन भोजन दर्ज हुआ',
    );
    return '$_temp0';
  }

  @override
  String ofLastDays(int count) {
    return 'पिछले $count दिनों में से।';
  }

  @override
  String factInARow(int count) {
    return 'लगातार $count दिन दर्ज';
  }

  @override
  String get upToToday => 'आज तक';

  @override
  String get upToYesterday => 'कल तक';

  @override
  String factMost(String meal) {
    return 'सबसे ज़्यादा बार दर्ज: $meal';
  }

  @override
  String onDays(int count) {
    return '$count दिनों में';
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
  String get trendsEmptyTitle => 'अपने हफ़्ते को जानिए';

  @override
  String get lookBack => 'और पीछे के दिन देखें, या कोई भोजन दर्ज करें।';

  @override
  String get highestWord => 'सबसे ज़्यादा वाला दिन';

  @override
  String get logMeal => 'भोजन दर्ज करें';

  @override
  String nothingInDays(int count) {
    return 'पिछले $count दिनों में कुछ नहीं';
  }

  @override
  String showDays(int count) {
    return '$count दिन दिखाएँ';
  }

  @override
  String get trendsFailed =>
      'आपके दिन लोड नहीं हुए। आपकी डायरी में कोई बदलाव नहीं हुआ है।';

  @override
  String get weightFailed => 'आपका वज़न लोड नहीं हुआ।';

  @override
  String get weightFirst => 'अपना वज़न जोड़ें';

  @override
  String get weightFirstNote => 'देखें कि यह समय के साथ कैसे बदलता है';

  @override
  String weightLess(String weight, String day) {
    return '$day के मुकाबले $weight कम';
  }

  @override
  String weightMore(String weight, String day) {
    return '$day के मुकाबले $weight ज़्यादा';
  }

  @override
  String weightSame(String day) {
    return 'लगभग उतना ही जितना $day को था';
  }

  @override
  String get weightNow => 'आज का वज़न';

  @override
  String get weightChangeToday => 'आज का वज़न बदलें';

  @override
  String get weightSaved => 'वज़न सेव हो गया';

  @override
  String get weightDeleted => 'वज़न मिटाया गया';

  @override
  String weightDelete(String day) {
    return '$day का वज़न मिटाएँ';
  }

  @override
  String weightWords(int count, String low, String high) {
    return 'आपके वज़न का लाइन चार्ट। $low से $high के बीच $count एंट्री।';
  }

  @override
  String get goalNotSet => 'अभी तय नहीं है';

  @override
  String get goalIs => 'मेरा रोज़ का लक्ष्य, kcal में';

  @override
  String get goalExample => 'एक उदाहरण, रोज़ की kcal में';

  @override
  String get goalExampleNote => 'नीचे अपनी उम्र, लंबाई और वज़न डालें।';

  @override
  String get goalExampleOwn => 'वह संख्या डालें जिसे आप इस्तेमाल करना चाहें।';

  @override
  String get goalOwnNote => 'यह संख्या आपने खुद चुनी है।';

  @override
  String get goalSplit =>
      'एक संतुलित दिन: ऊर्जा का 20% प्रोटीन से, 50% कार्ब्स से, 30% वसा से।';

  @override
  String get forAdults => 'यह कैलकुलेटर वयस्कों के लिए है';

  @override
  String get aboutMe => 'मेरे बारे में';

  @override
  String get unitYears => 'साल';

  @override
  String get unitKcal => 'kcal रोज़';

  @override
  String unitHeight(String feet, String inches) {
    return 'cm ($feet ft $inches in)';
  }

  @override
  String get typeYours => 'अपनी संख्या यहाँ डालें।';

  @override
  String typeBetween(String min, String max) {
    return '$min से $max तक की कोई संख्या डालें।';
  }

  @override
  String get aimLose => 'घटाना';

  @override
  String get aimKeep => 'बनाए रखना';

  @override
  String get aimGain => 'बढ़ाना';

  @override
  String goalSaved(String kcal) {
    return 'आपका लक्ष्य रोज़ $kcal kcal है';
  }

  @override
  String get removeGoal => 'लक्ष्य हटाएँ';

  @override
  String get goalRemoved => 'लक्ष्य हटाया गया';

  @override
  String get backupNote => 'अपनी डायरी को फ़ाइल में सेव करें, या उसे वापस लाएँ';

  @override
  String get backupSave => 'सेव करें';

  @override
  String get backupRestore => 'रीस्टोर करें';

  @override
  String get backupHolds => 'फ़ाइल में है';

  @override
  String get backupHoldsList =>
      'डायरी और खाने की चीज़ें\nलक्ष्य और वज़न\nसेटिंग';

  @override
  String get backupLeavesOut => 'फ़ाइल में नहीं';

  @override
  String get backupLeavesOutList => 'API कुंजियाँ\nAI का इतिहास';

  @override
  String get restoreIntro =>
      'बैकअप आपकी डायरी में जोड़ दिया जाता है। कुछ भी मिटाया नहीं जाता।';

  @override
  String get restoreAdds => 'जुड़ेगा';

  @override
  String get restoreAddsList => 'भोजन और खाने की चीज़ें\nलक्ष्य और वज़न';

  @override
  String get restoreKeeps => 'बना रहेगा';

  @override
  String get restoreKeepsList => 'आपके नए भोजन\nआपकी API कुंजियाँ\nआपकी फ़ोटो';

  @override
  String get chooseBackup => 'फ़ाइल चुनें';

  @override
  String get chooseOtherBackup => 'दूसरी फ़ाइल चुनने के लिए टैप करें';

  @override
  String get passphraseRepeat =>
      'इसे दोबारा टाइप करें, या जाँचने के लिए आँख के निशान पर टैप करें।';

  @override
  String passphraseHint(int count) {
    return '$count या उससे ज़्यादा अक्षर। कोई छोटा वाक्य अच्छा रहता है।';
  }

  @override
  String passphraseLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count अक्षर और',
      one: '$count अक्षर और',
    );
    return '$_temp0';
  }

  @override
  String get passphraseGood =>
      'लंबाई काफ़ी है। और लंबा हो तो ज़्यादा सुरक्षित रहेगा।';

  @override
  String get backupLocking => 'लॉक हो रहा है';

  @override
  String get backupOpening => 'खुल रहा है';

  @override
  String get backupIs => 'आपका बैकअप';

  @override
  String get backupSavedWord => 'सेव हो गया';

  @override
  String backupSavedNote(String file) {
    return '$file\nफ़ाइल और उसके पासवर्ड को दो अलग-अलग सुरक्षित जगहों पर रखें।';
  }

  @override
  String mealsRestored(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'भोजन रीस्टोर हुए',
      one: 'भोजन रीस्टोर हुआ',
    );
    return '$_temp0';
  }

  @override
  String get backupNothingNew =>
      'इस बैकअप के सभी भोजन और खाने की चीज़ें आपकी डायरी में पहले से थीं।';

  @override
  String backupUpToDate(int foods) {
    String _temp0 = intl.Intl.pluralLogic(
      foods,
      locale: localeName,
      other: ', और इसमें आपकी अपनी $foods चीज़ें हैं',
      one: ', और इसमें आपकी अपनी $foods चीज़ है',
      zero: '',
    );
    return 'आपकी डायरी पूरी तरह अपडेट है$_temp0।';
  }

  @override
  String get aiSummariesOffline => 'इन्हें कौन लिखेगा, यह चुनने पर शुरू होगा';

  @override
  String get foodISeeMostNote => 'खोजने पर ये डिश सबसे पहले आती हैं।';

  @override
  String get aiActivityNote => 'हर अनुरोध, और Sarvam AI के लिए अनुमानित खर्च';

  @override
  String get requestsSoFar => 'इस सूची में AI अनुरोध';

  @override
  String get costSoFar => 'इन अनुरोधों का अनुमानित खर्च';

  @override
  String rupees(String amount) {
    return '₹$amount';
  }

  @override
  String get costNote =>
      'सिर्फ़ Sarvam का, टैक्स से पहले, उसकी दिसंबर 2026 की कीमतों के हिसाब से। असली खर्च आपके Sarvam खाते में दिखता है।';

  @override
  String get showOlder => 'पुराने अनुरोध दिखाएँ';

  @override
  String get historyDeleted => 'इतिहास मिटाया गया';

  @override
  String get historyFailed => 'सूची पढ़ी नहीं जा सकी।';

  @override
  String get sourcesIntro => 'आँकड़े कहाँ से आते हैं और वे कितने पक्के हैं।';

  @override
  String get barcodeFoundNote => 'मिल गया। मात्रा चुनने के लिए टैप करें।';

  @override
  String goalMacros(String protein, String carbs, String fat) {
    return '$protein g प्रोटीन, $carbs g कार्ब्स, $fat g वसा';
  }

  @override
  String quickMatchAskTitle(int mb) {
    return '$mb MB डाउनलोड करें?';
  }

  @override
  String get download => 'डाउनलोड करें';

  @override
  String get openingDiary => 'आपकी डायरी खुल रही है';

  @override
  String get startFailedAgain =>
      'फ़ोन रीस्टार्ट करें, फिर दोबारा कोशिश करें। आपकी डायरी की फ़ाइल में कोई बदलाव नहीं हुआ है।';

  @override
  String get foodGone => 'खाने की यह चीज़ अब आपके फ़ोन में नहीं है।';

  @override
  String get goBack => 'वापस जाएँ';

  @override
  String get checkServerAndUse => 'सर्वर जाँचें और इस्तेमाल करें';

  @override
  String get checkingServer => 'सर्वर की जाँच हो रही है';

  @override
  String get serverKeyStored =>
      'सिर्फ़ तब, जब आपका सर्वर कुंजी माँगे। इस फ़ोन के सुरक्षित स्टोरेज में रखी जाती है।';

  @override
  String get removeServer => 'यह सर्वर हटाएँ';

  @override
  String get serverRemoved => 'इस फ़ोन से सर्वर हटा दिया गया';

  @override
  String get adultConfirmed => 'आपकी उम्र 18 साल या उससे ज़्यादा है';

  @override
  String consented(String provider) {
    return 'आपने यह डेटा $provider को भेजने की सहमति दी है';
  }

  @override
  String get quickMatchDamaged => 'फ़ाइल खराब मिली। इसे फिर से डाउनलोड करें।';

  @override
  String quickMatchFull(int mb) {
    return 'इस फ़ोन में जगह बहुत कम है। $mb MB खाली करें, फिर जारी रखें।';
  }

  @override
  String get cancelDownload => 'डाउनलोड रद्द करें';

  @override
  String get restoreKeepsSettings => 'आपकी सेटिंग';

  @override
  String get goalNotSaved => 'लक्ष्य सेव नहीं हुआ';

  @override
  String goalSavedWeight(String kcal, String weight) {
    return 'आपका लक्ष्य रोज़ $kcal kcal है। वज़न सेव हुआ: $weight।';
  }

  @override
  String get todayWord => 'आज';

  @override
  String barsOnly(String day) {
    return 'सिर्फ़ एक दिन दर्ज है: $day';
  }

  @override
  String barsOneFull(String day) {
    return 'सिर्फ़ एक दिन पूरा है: $day';
  }

  @override
  String barsEnds(String high, String low) {
    return 'सबसे ज़्यादा $high, सबसे कम $low';
  }

  @override
  String get barsSame => 'हर पूरे दिन बराबर';

  @override
  String barsMeals(int low, int high) {
    return 'रोज़ $low से $high भोजन';
  }

  @override
  String barsMealsSame(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count भोजन',
      one: '$count भोजन',
    );
    return 'रोज़ $_temp0';
  }

  @override
  String get weightAboveZero => '0 g से ज़्यादा वज़न डालें।';

  @override
  String get foodNotSaved => 'चीज़ सेव नहीं हुई';

  @override
  String get searching => 'खोजा जा रहा है';

  @override
  String foodsFound(int count, String query) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count चीज़ें',
      one: '$count चीज़',
    );
    return '“$query” के लिए $_temp0';
  }

  @override
  String saveMealOpen(int count) {
    return 'भोजन सेव करें, $count की जाँच बाकी';
  }

  @override
  String get deleteMeal => 'भोजन मिटाएँ';

  @override
  String get savedMealEmpty =>
      'यह भोजन खाली है। कोई चीज़ जोड़ें या इसे मिटाएँ।';

  @override
  String get whichMeal => 'यह किस समय का भोजन है?';

  @override
  String get micFailedTitle => 'माइक्रोफ़ोन चालू नहीं हुआ';

  @override
  String get micStarting => 'एक पल रुकें';

  @override
  String get micStartingNote => 'माइक्रोफ़ोन चालू हो रहा है';

  @override
  String get recordingLost =>
      'रिकॉर्डिंग काम नहीं आ सकी। फिर कोशिश करें, या अपना भोजन टाइप करें।';

  @override
  String get speakMore => 'बोलकर जोड़ें';

  @override
  String get openPhoneSettings => 'फ़ोन की सेटिंग खोलें';

  @override
  String get noCamera => 'कैमरा बंद है';

  @override
  String get cameraDenied =>
      'CaloLens को कैमरा इस्तेमाल करने की अनुमति नहीं है। फ़ोन की सेटिंग में अनुमति दें, या गैलरी से फ़ोटो चुनें।';

  @override
  String get galleryClosed => 'गैलरी नहीं खुली';

  @override
  String get galleryFailed => 'फिर कोशिश करें, या फ़ोटो लें।';

  @override
  String get photoStays =>
      'फ़ोटो इसी फ़ोन पर पढ़ी जाती है। कुछ भी भेजा नहीं जाता।';

  @override
  String get appFailed => 'ऐप में कुछ गड़बड़ हुई। फिर कोशिश करें।';

  @override
  String photoAsk(String provider) {
    return 'इसके बजाय $provider से पूछें';
  }

  @override
  String dayEmpty(String day) {
    return '$day, कुछ दर्ज नहीं है';
  }

  @override
  String dayKcal(String day, String kcal) {
    return '$day, $kcal kcal';
  }

  @override
  String dayKcalOf(String day, String kcal, String goal) {
    return '$day, $goal में से $kcal kcal';
  }

  @override
  String get whatDidYouEatYesterday => 'कल आपने क्या खाया था?';

  @override
  String whatDidYouEatOn(String day) {
    return '$day को आपने क्या खाया था?';
  }

  @override
  String foodChanged(String food) {
    return '$food को बदला गया';
  }

  @override
  String triedTimes(int count) {
    return '$count बार कोशिश की गई।';
  }

  @override
  String get serverNeedsKey => 'आपका सर्वर कुंजी माँगता है। उसे यहाँ डालें।';

  @override
  String get noServerHere =>
      'इस पते पर कोई AI सेवा नहीं है। पता अक्सर /v1 पर खत्म होता है।';

  @override
  String setupNotSaved(String provider) {
    return '$provider काम कर रहा है, लेकिन यह फ़ोन आपका सेटअप सेव नहीं कर पाया। फिर कोशिश करें।';
  }

  @override
  String get aiNotOpened => 'आपकी AI सेटिंग नहीं खुली।';

  @override
  String get keyNotRemoved => 'कुंजी नहीं हटी।';

  @override
  String get serverNotRemoved => 'सर्वर नहीं हटा।';

  @override
  String get setupNotRestored => 'वापस नहीं आया। इसे फिर से सेट अप करें।';

  @override
  String get backupSaveFailed =>
      'बैकअप सेव नहीं हुआ। फिर कोशिश करें, या कोई दूसरी जगह चुनें।';

  @override
  String get backupReadFailed => 'फ़ाइल पढ़ी नहीं जा सकी। उसे फिर से चुनें।';

  @override
  String get backupRestoreFailed =>
      'बैकअप रीस्टोर नहीं हुआ। कुछ भी बदला नहीं गया। फिर कोशिश करें।';

  @override
  String get backupSaved => 'बैकअप सेव हो गया';

  @override
  String get backupNotSaved => 'बैकअप सेव नहीं हुआ';

  @override
  String get backupRestored => 'बैकअप रीस्टोर हो गया';

  @override
  String get backupNotRestored => 'बैकअप रीस्टोर नहीं हुआ';

  @override
  String get openAgain => 'खोलें';

  @override
  String get shortcutsFailed => 'आपकी पसंदीदा और हाल की चीज़ें लोड नहीं हुईं।';

  @override
  String foodsNotAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count चीज़ें नहीं जोड़ी गईं',
      one: '$count चीज़ नहीं जोड़ी गई',
    );
    return '$_temp0';
  }

  @override
  String get checkEstimate => 'अनुमान जाँचें';

  @override
  String withProtein(String protein) {
    return 'साथ में $protein g प्रोटीन';
  }

  @override
  String get mealChanged => 'भोजन बदला गया';

  @override
  String get micLeftTitle => 'रिकॉर्डिंग रुक गई';

  @override
  String get micLeft =>
      'ऐप छोड़ने या स्क्रीन बंद होने पर रिकॉर्डिंग खत्म हो जाती है। कुछ भी भेजा नहीं गया।';

  @override
  String get setupLeft => 'सेटअप सेव नहीं हुआ';

  @override
  String get photosTitle => 'भोजन की फ़ोटो';

  @override
  String get photosNote => 'वे सभी भोजन जिनकी आपने फ़ोटो ली';

  @override
  String get photosEmpty => 'अभी कोई फ़ोटो नहीं है';

  @override
  String get photosEmptyBody =>
      'फ़ोटो के साथ कोई भोजन दर्ज करें, फिर आप उसे यहाँ दोबारा देख सकते हैं।';

  @override
  String get photosOff => 'फ़ोटो नहीं रखी जातीं';

  @override
  String get photosOffBody =>
      'इसे चालू करें, फिर आपके दर्ज किए हर भोजन की फ़ोटो इसी फ़ोन पर रहेगी।';

  @override
  String get photosFailed => 'आपकी फ़ोटो पढ़ी नहीं जा सकीं।';

  @override
  String get photosWhere =>
      'आपकी फ़ोटो सिर्फ़ इस फ़ोन पर हैं। चाहें तो बैकअप में इन्हें भी ले सकते हैं।';

  @override
  String get photosDeleteAll => 'सभी फ़ोटो मिटाएँ';

  @override
  String get photosDeleteAllTitle => 'भोजन की सभी फ़ोटो मिटाएँ?';

  @override
  String get photosDeleteAllBody =>
      'आपके भोजन और उनकी कैलोरी बनी रहेंगी। फ़ोटो वापस नहीं लाई जा सकतीं।';

  @override
  String get photosDeleted => 'सभी फ़ोटो मिटाई गईं';

  @override
  String get photosNotDeleted => 'फ़ोटो मिटाई नहीं जा सकीं। फिर कोशिश करें।';

  @override
  String get photoDelete => 'फ़ोटो मिटाएँ';

  @override
  String get photoDeleted => 'फ़ोटो मिटाई गई';

  @override
  String get photoNotDeleted => 'फ़ोटो मिटाई नहीं जा सकी। फिर कोशिश करें।';

  @override
  String get photoKept => 'फ़ोटो सेव हो गई';

  @override
  String get photoKeptNote => 'अपने भोजन की सभी फ़ोटो देखें';

  @override
  String get photoOpen => 'आपके भोजन की फ़ोटो, इसे खोलें';

  @override
  String photoOf(int n, int count) {
    return '$count में से फ़ोटो $n';
  }

  @override
  String get engineTitle => 'इंजन';

  @override
  String get engineQuestion => 'कौन क्या करता है?';

  @override
  String get engineIntro =>
      'CaloLens का न अपना कोई सर्वर है, न अपना कोई AI। यह आपकी चुनी हुई AI कंपनियों के साथ आपके खाते से काम करता है, और हर काम अलग कंपनी को दिया जा सकता है।';

  @override
  String get readAgain => 'पढ़ें और सहमति दें';

  @override
  String get setupTitle => 'आपकी कुंजियों के लिए सुझाव';

  @override
  String get setupBest => 'सबसे अच्छे नतीजे';

  @override
  String get setupLow => 'सबसे कम कीमत';

  @override
  String get setupOne => 'सिर्फ़ एक कंपनी';

  @override
  String get setupOneNote => 'सब कुछ आपकी चुनी हुई एक कंपनी को जाता है';

  @override
  String setupOnly(String provider) {
    return 'सिर्फ़ $provider';
  }

  @override
  String get setupOwn => 'आपकी अपनी पसंद';

  @override
  String setupAll(String provider) {
    return '$provider: सब कुछ।';
  }

  @override
  String setupAllBut(String provider, String jobs) {
    return '$provider: सब कुछ, बस ये नहीं: $jobs।';
  }

  @override
  String setupPart(String provider, String jobs) {
    return '$provider: $jobs।';
  }

  @override
  String setupRest(String provider) {
    return '$provider: बाकी सब।';
  }

  @override
  String andJoin(String first, String last) {
    return '$first और $last';
  }

  @override
  String get jobsTitle => 'हर काम';

  @override
  String get jobsUnderstand => 'भोजन को समझना';

  @override
  String get jobsDecide => 'सही चीज़ और मात्रा चुनना';

  @override
  String get jobsTell => 'आपको उसके बारे में बताना';

  @override
  String modelBy(String model, String provider) {
    return '$model, $provider';
  }

  @override
  String get keysTitle => 'आपकी कुंजियाँ';

  @override
  String get keyReady => 'कुंजी सेव है';

  @override
  String get googleNote => 'फ़ोटो, आवाज़ और पढ़कर सुनाना';

  @override
  String get googleData =>
      'Google की शर्तें कहती हैं कि यह सेवा पेशेवर या कारोबारी इस्तेमाल के लिए है, आम उपभोक्ताओं के लिए नहीं, और सिर्फ़ वयस्कों के लिए है। मुफ़्त कुंजी के साथ Google आपकी फ़ोटो और शब्दों का इस्तेमाल अपने प्रोडक्ट बेहतर बनाने के लिए कर सकता है, और लोग उन्हें पढ़ सकते हैं। बिलिंग चालू होने पर वह ऐसा नहीं करता। यूरोपीय आर्थिक क्षेत्र (EEA), स्विट्ज़रलैंड और ब्रिटेन में बिलिंग ज़रूरी है। सहमति देने से पहले शर्तें पढ़ें।';

  @override
  String get readTerms => 'शर्तें पढ़ें';

  @override
  String get whichKey => 'मुझे कौन सी कुंजी लेनी चाहिए?';

  @override
  String get whichKeySarvam =>
      'एक कुंजी: Sarvam AI हर काम करता है और भारतीय भाषाओं के लिए बना है। सिर्फ़ इसी कंपनी को हमने असली भोजन के साथ आज़माया है।';

  @override
  String get whichKeyGoogle =>
      'एक कुंजी: Google भी हर काम करता है और उसका मुफ़्त प्लान है। मुफ़्त कुंजी के साथ Google आपका भेजा हुआ डेटा इस्तेमाल कर सकता है और लोग उसे पढ़ सकते हैं।';

  @override
  String get whichKeyTwo =>
      'दो कुंजियाँ: Sarvam AI और Google। Google फ़ोटो देखता है, बाकी काम Sarvam AI करता है।';

  @override
  String get whichKeyOthers =>
      'OpenAI में यहाँ पढ़कर सुनाने की सुविधा नहीं है, और Anthropic में आवाज़ की कोई सुविधा है ही नहीं। दोनों Sarvam AI या Google के साथ मिलकर सबसे अच्छा काम करते हैं।';

  @override
  String get whichKeyHonest =>
      'यह सलाह इस पर आधारित है कि AI कंपनियाँ अपने मॉडल के बारे में क्या कहती हैं, और Sarvam AI की हमारी अपनी जाँच पर। हमने अलग-अलग कंपनियों के बीच फ़ोटो की तुलना नहीं की है।';

  @override
  String get howTitle => 'CaloLens कैसे काम करता है';

  @override
  String get howNote => 'फ़ोटो से आँकड़े तक, एक-एक कदम';

  @override
  String get jobPhotoAbout =>
      'आपकी फ़ोटो देखकर खाने की हर चीज़ का नाम और उसकी मात्रा बताता है।';

  @override
  String get jobTextAbout =>
      'आपका टाइप किया या बोला हुआ पढ़कर खाने की चीज़ों के नाम बताता है। जो चीज़ फ़ूड टेबल में नहीं है, उसका अनुमान भी लगाता है।';

  @override
  String get jobPhotoDecisionAbout =>
      'फ़ोटो को दोबारा देखकर छोटे सवालों के जवाब देता है। यह फ़ूड टेबल की कौन सी चीज़ है? कितनी है? तेल कितना है? जब इसे पक्का पता न हो, तो ऐप आपसे पूछता है।';

  @override
  String get jobTextDecisionAbout =>
      'आपके शब्दों को दोबारा पढ़कर छोटे सवालों के जवाब देता है। यह फ़ूड टेबल की कौन सी चीज़ है? तेल कितना है? जब इसे पक्का पता न हो, तो ऐप आपसे पूछता है।';

  @override
  String get jobSummaryAbout =>
      'सेव किए हुए भोजन के बारे में कुछ वाक्य लिखता है, सिर्फ़ उन आँकड़ों से जिनकी आपने पुष्टि की है।';

  @override
  String get jobSpeechAbout => 'आपकी बोली हुई बात लिखता है।';

  @override
  String get jobVoiceAbout => 'आपको सारांश पढ़कर सुनाता है।';

  @override
  String get jobPhotoOff =>
      'चीज़ें आप चुनते हैं, या झटपट पहचान उनके सुझाव देती है';

  @override
  String get jobTextOff => 'इस फ़ोन पर आसान नियम खाने की चीज़ें पहचानते हैं';

  @override
  String get jobDecisionOff =>
      'आसान नियम चुनते हैं, और ऐप आपसे ज़्यादा सवाल पूछता है';

  @override
  String get jobSummaryOff => 'ऐप एक सीधी-सादी लाइन लिखता है';

  @override
  String get jobSpeechOff => 'इसके बजाय आप टाइप करते हैं';

  @override
  String get jobVoiceOff => 'पढ़कर नहीं सुनाया जाता';

  @override
  String jobIsOff(String job) {
    return '$job: बंद';
  }

  @override
  String jobNowBy(String job, String model) {
    return '$job: $model';
  }

  @override
  String get withoutAi => 'AI के बिना';

  @override
  String get moreProviders => 'और AI कंपनियाँ';

  @override
  String get addKey => 'अपनी कुंजी जोड़ें';

  @override
  String get addServer => 'उसका पता जोड़ें';

  @override
  String get suggested => 'सुझाया गया';

  @override
  String get freeTier => 'मुफ़्त प्लान';

  @override
  String get traitStrongest => 'सबसे काबिल, पर धीमा और महँगा';

  @override
  String get traitBalanced => 'अच्छा संतुलन';

  @override
  String get traitFast => 'तेज़, कम कीमत में';

  @override
  String get traitDecides =>
      'विकल्प चुनने के लिए बना, बताता है कि कितना भरोसा है';

  @override
  String get traitIndian => 'भारतीय भाषाओं के लिए बना';

  @override
  String priceTokens(String input, String output) {
    return 'इनपुट $input, आउटपुट $output';
  }

  @override
  String priceTokensIn(String input) {
    return 'इनपुट $input, जवाब मुफ़्त';
  }

  @override
  String priceMinute(String price) {
    return 'हर मिनट $price';
  }

  @override
  String priceCharacters(String price) {
    return '1,000 अक्षरों के लिए $price';
  }

  @override
  String get priceNote =>
      'दिसंबर 2026 की सूची वाली कीमतें, टैक्स से पहले। आज की कीमत आपकी AI कंपनी के अपने पेज पर है।';

  @override
  String get openaiNoVoice =>
      'OpenAI पढ़कर सुनाने वाले अपने मॉडल 6 जनवरी 2027 को बंद कर रहा है, इसलिए CaloLens में उन्हें चुनने का विकल्प नहीं है।';

  @override
  String cannotDo(String provider) {
    return '$provider के पास इसके लिए कोई मॉडल नहीं है।';
  }

  @override
  String otherModelsOf(String provider) {
    return '$provider के और मॉडल';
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
      'आज आपकी AI कंपनी की सूची में हैं। इन्हें CaloLens के साथ किसी ने नहीं आज़माया है।';

  @override
  String get loadingModels => 'आज के मॉडल देखे जा रहे हैं';

  @override
  String get listNotLoaded =>
      'आज की सूची लोड नहीं हुई। ये वे मॉडल हैं जिन्हें ऐप का यह वर्शन जानता है।';

  @override
  String get serverNoList => 'इस सर्वर ने अपने मॉडल की सूची नहीं दी।';

  @override
  String get modelGone => 'अब AI कंपनी की सूची में नहीं है। कोई दूसरा चुनें।';

  @override
  String get modelNameServer => 'ठीक वही नाम जो आपके सर्वर पर है';

  @override
  String get useIt => 'इस्तेमाल करें';

  @override
  String get pickMainModel => 'कौन सा मॉडल?';

  @override
  String get speakNotSet =>
      'आवाज़ को टेक्स्ट में बदलने के लिए अभी कोई नहीं चुना गया है। चुनें कि यह कौन करे।';

  @override
  String get placePhone => 'इस फ़ोन पर';

  @override
  String get placeProvider => 'AI कंपनी को भेजा';

  @override
  String get placeYou => 'आप';

  @override
  String get mapTable => 'फ़ूड टेबल';

  @override
  String get mapMaths => 'हिसाब';

  @override
  String get mapDiary => 'डायरी';

  @override
  String get mapPhoto => 'फ़ोटो';

  @override
  String get mapVoice => 'आवाज़';

  @override
  String get mapWordsIn => 'शब्द';

  @override
  String mapWords(String providers) {
    return 'एक चित्र। आप फ़ोन को फ़ोटो, अपनी आवाज़ या शब्द देते हैं। फ़ूड टेबल, हिसाब और डायरी फ़ोन पर हैं। फ़ोन $providers से मदद माँगता है और बदले में शब्द पाता है।';
  }

  @override
  String get mapWordsOffline =>
      'एक चित्र। आप फ़ोन को फ़ोटो, अपनी आवाज़ या शब्द देते हैं। फ़ूड टेबल, हिसाब और डायरी फ़ोन पर हैं। फ़ोन से बाहर कुछ नहीं जाता।';

  @override
  String get mapNote =>
      'बाहर जाते हैं: फ़ोटो, आपकी आवाज़ या शब्द। वापस आते हैं: नाम, चुनाव और वाक्य। कैलोरी का हिसाब फ़ोन लगाता है।';

  @override
  String get mapNoteOffline =>
      'अभी फ़ोन से बाहर कुछ नहीं जाता। कुंजी होने पर यहाँ फ़ोन के नीचे एक AI कंपनी दिखेगी।';

  @override
  String get howHeadline => 'AI खाना पहचानता है। फ़ोन हिसाब लगाता है।';

  @override
  String get howIntro =>
      'प्लेट में क्या है, यह देखने में AI अच्छा है, लेकिन उसकी कैलोरी जानने में कच्चा है। इसलिए CaloLens उससे नाम पूछता है और विकल्प चुनवाता है, और आँकड़े फ़ूड टेबल में देखता है।';

  @override
  String get howSteps => 'एक भोजन, एक-एक कदम';

  @override
  String jobIs(String what, String who) {
    return '$what: $who';
  }

  @override
  String get how1 => 'आप भोजन दिखाते हैं';

  @override
  String get how1Note => 'फ़ोटो, अपनी आवाज़ या कुछ शब्दों से।';

  @override
  String get how1Photo =>
      'फ़ोन फ़ोटो को छोटा करता है और उसमें से यह जानकारी हटा देता है कि वह कहाँ ली गई थी।';

  @override
  String get how1Voice =>
      'रिकॉर्डिंग ज़्यादा से ज़्यादा 30 सेकंड की होती है और भेजे जाने के तुरंत बाद फ़ोन से मिटा दी जाती है।';

  @override
  String get how1Other =>
      'खोज, बारकोड और आपकी हाल की चीज़ों के लिए AI की ज़रूरत ही नहीं है।';

  @override
  String get how1Scan =>
      'पैकेट की पोषण तालिका फ़ोन पर ही पढ़ी जाती है। सेव करने से पहले आप आँकड़ों को फ़ोटो से मिलाते हैं।';

  @override
  String get how2 => 'चीज़ों को नाम मिलते हैं';

  @override
  String get how2Note =>
      'AI भोजन को देखकर बताता है, जैसे “दाल तड़का, 1 कटोरी”।';

  @override
  String get how2More =>
      'उसे फ़ोटो या शब्द मिलते हैं, साथ में यह जानकारी कि भोजन दिन के किस समय का है और आपने कौन से खान-पान चुने हैं। जवाब में वह नाम, मात्रा और पकाने का तरीका बताता है।';

  @override
  String get how3 => 'फ़ोन उन्हें खोजता है';

  @override
  String get how3Note =>
      '13,000 से ज़्यादा चीज़ों की टेबल में, जो ऐप का ही हिस्सा है।';

  @override
  String get how3More =>
      'ज़्यादातर चीज़ें अमेरिका के कृषि विभाग के फ़ूड डेटा से आती हैं। भारतीय डिश हमारी अपनी रेसिपी हैं, जिनका हिसाब उसी डेटा से लगाया गया है और जिन्हें अभी तौलकर नहीं जाँचा गया है।';

  @override
  String get how3Names =>
      'डिश कई भारतीय भाषाओं के नामों से भी मिल जाती हैं, और वह भी इंटरनेट कनेक्शन के बिना।';

  @override
  String get how3Missing =>
      'अगर कोई चीज़ टेबल में नहीं है, तो आप AI से उसका अनुमान लगाने को कह सकते हैं। ऐसे आँकड़े पर हमेशा “AI का अनुमान” लिखा होता है।';

  @override
  String get how4 => 'सबसे सही चीज़ चुनी जाती है';

  @override
  String get how4Note =>
      'दाल तड़का है या दाल मखनी? एक कटोरी या दो? AI चुनता है।';

  @override
  String get how4More =>
      'वह सिर्फ़ टेबल की चीज़ों, मात्राओं और तेल के चार स्तरों में से चुन सकता है। हर चुनाव के साथ वह बताता है कि उसे कितना भरोसा है।';

  @override
  String get how4Judge =>
      'विकल्प चुनने के लिए बने मॉडल असली संभावना बताते हैं। बाकी कोई भी मॉडल सिर्फ़ अंदाज़ा लगाता है कि उसे कितना भरोसा है, इसलिए तब ऐप आपसे ज़्यादा बार पूछता है।';

  @override
  String get how5 => 'बाकी जवाब आप देते हैं';

  @override
  String get how5Note => 'जो भी पक्का नहीं है, वह एक छोटा सवाल बन जाता है।';

  @override
  String get how5More =>
      'सेव करने से पहले आप हर चीज़ और हर मात्रा बदल सकते हैं। जब तक आप सेव न करें, कुछ भी सेव नहीं होता।';

  @override
  String get how6 => 'फ़ोन हिसाब लगाता है';

  @override
  String get how6Note => 'चीज़ के वज़न का गुणा उसके 100 g के आँकड़ों से।';

  @override
  String get how6Hidden =>
      'आपने आँकड़े छिपा रखे हैं, इसलिए यहाँ कोई उदाहरण नहीं दिखाया गया है।';

  @override
  String how6Sum(String portion, String food, String per100, String kcal) {
    return '$food, $portion: 100 g में $per100 kcal के हिसाब से $kcal kcal।';
  }

  @override
  String get how6Oil =>
      'तेल और घी से सबसे ज़्यादा फ़र्क पड़ता है और इन्हें देख पाना सबसे मुश्किल है। वही दाल, अलग-अलग तेल या घी के साथ:';

  @override
  String get how7 => 'डायरी उसे सँभालकर रखती है';

  @override
  String get how7Note => 'एन्क्रिप्ट करके, और सिर्फ़ इस फ़ोन पर।';

  @override
  String get how7More =>
      'न कोई खाता है, न कहीं और कोई कॉपी। बैकअप एक फ़ाइल है जिसे आप बनाते हैं।';

  @override
  String get how8 => 'आपको सारांश मिलता है';

  @override
  String get how8Note =>
      'आपकी भाषा में कुछ वाक्य, और उन्हें पढ़कर सुनाने वाली आवाज़।';

  @override
  String get how8More =>
      'उसे सिर्फ़ वे आँकड़े मिलते हैं जिनकी आपने पुष्टि की है। अगर उसके लिखे में कोई और आँकड़ा या कोई और भाषा हो, तो ऐप वह पूरा सारांश हटा देता है और खुद एक सीधी-सादी लाइन लिखता है।';

  @override
  String get howLeaves => 'फ़ोन से बाहर क्या जाता है';

  @override
  String get leavesPhoto => 'भोजन की फ़ोटो';

  @override
  String get leavesVoice => 'आपकी आवाज़';

  @override
  String get leavesWords => 'आपके शब्द';

  @override
  String get leavesNumbers => 'सारांश के लिए भोजन के आँकड़े और आपका लक्ष्य';

  @override
  String get leavesNobody => 'यहीं रहता है';

  @override
  String get howLimits => 'यह क्या नहीं कर सकता';

  @override
  String get howLimit1 =>
      'फ़ोटो में तेल, चीनी या नीचे दबी चीज़ें नहीं दिखतीं। इसीलिए ऐप पूछता है।';

  @override
  String get howLimit2 =>
      'घर की बनी डिश कभी भी हूबहू टेबल वाली डिश जैसी नहीं होती। आँकड़े और सही पाने के लिए चीज़ को एक बार तौलें और अपनी चीज़ के रूप में सेव कर लें।';

  @override
  String get howLimit3 =>
      'AI किसी चीज़ का गलत नाम बताकर भी पक्का लग सकता है। सेव करने से पहले नाम देख लें।';

  @override
  String sureWords(int share) {
    return '$share प्रतिशत तक भरोसा होने पर ऐप आपसे पूछता है। उससे ज़्यादा होने पर वह खुद चुनता है, और आप फिर भी उसे बदल सकते हैं।';
  }

  @override
  String sureBelow(int share) {
    return '$share% से कम भरोसा: आपसे पूछा जाता है';
  }

  @override
  String sureAbove(int share) {
    return '$share% या ज़्यादा: आपके लिए चुना जाता है';
  }

  @override
  String get priceNoteTokens =>
      '“इनपुट” और “आउटपुट” की कीमत दस लाख टोकन के लिए है। टोकन शब्दों या फ़ोटो के छोटे टुकड़े होते हैं।';

  @override
  String get appLanguage => 'ऐप की भाषा';

  @override
  String get languageAuto => 'फ़ोन वाली भाषा';

  @override
  String get languageBeta => 'बीटा';

  @override
  String get languageChanges =>
      'आपके चुनाव से ऐप का टेक्स्ट, हमारी भारतीय डिश के नाम और भोजन का सारांश बदलता है। खाने की बाकी चीज़ें अंग्रेज़ी में ही रहती हैं।';

  @override
  String languageSummaryStays(String language) {
    return 'सारांश $language में ही रहेंगे। वे इस भाषा में अभी उपलब्ध नहीं हैं।';
  }

  @override
  String get languageByAi =>
      'ये अनुवाद AI ने लिखे हैं, और अभी तक किसी ऐसे व्यक्ति ने इन्हें नहीं जाँचा है जिसकी यह मातृभाषा हो। जिन पर बीटा लिखा है, उनमें शायद ज़्यादा गलतियाँ हैं।';

  @override
  String get languageReport => 'गलती बताएँ';

  @override
  String dishName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'roti': 'रोटी (चपाती)',
      'ghee_roti': 'घी वाली रोटी',
      'paratha': 'सादा पराठा',
      'aloo_paratha': 'आलू पराठा',
      'naan': 'नान',
      'poori': 'पूरी',
      'jeera_rice': 'जीरा राइस',
      'veg_pulao': 'वेज पुलाव',
      'chicken_biryani': 'चिकन बिरयानी',
      'veg_biryani': 'वेज बिरयानी',
      'khichdi': 'मूंग दाल खिचड़ी',
      'dal_tadka': 'दाल तड़का',
      'dal_makhani': 'दाल मखनी',
      'rajma': 'राजमा मसाला',
      'chole': 'छोले (चना मसाला)',
      'kadhi': 'कढ़ी',
      'palak_paneer': 'पालक पनीर',
      'paneer_butter_masala': 'पनीर बटर मसाला',
      'matar_paneer': 'मटर पनीर',
      'aloo_gobi': 'आलू गोभी',
      'aloo_sabzi': 'आलू की सब्ज़ी',
      'bhindi_masala': 'भिंडी मसाला',
      'baingan_bharta': 'बैंगन का भरता',
      'chicken_curry': 'चिकन करी',
      'butter_chicken': 'बटर चिकन',
      'tandoori_chicken': 'तंदूरी चिकन',
      'mutton_curry': 'मटन करी',
      'raita': 'खीरे का रायता',
      'chicken_65': 'चिकन 65',
      'poha': 'पोहा',
      'samosa': 'समोसा',
      'pakora': 'प्याज़ के पकौड़े',
      'parippu_vada': 'परिप्पु वड़ा (दाल वड़ा)',
      'dhokla': 'ढोकला',
      'besan_chilla': 'बेसन का चीला',
      'pav_bhaji': 'पाव भाजी (सिर्फ़ भाजी)',
      'masala_omelette': 'मसाला ऑमलेट',
      'gulab_jamun': 'गुलाब जामुन',
      'kheer': 'चावल की खीर',
      'gajar_halwa': 'गाजर का हलवा',
      'sooji_halwa': 'सूजी का हलवा',
      'besan_ladoo': 'बेसन के लड्डू',
      'masala_chai_sugar': 'दूध वाली चाय, चीनी के साथ',
      'masala_chai_plain': 'दूध वाली चाय, बिना चीनी',
      'sweet_lassi': 'मीठी लस्सी',
      'buttermilk': 'नमकीन छाछ',
      'idli': 'इडली',
      'dosa': 'सादा डोसा',
      'masala_dosa': 'मसाला डोसा',
      'uttapam': 'प्याज़ उत्तपम',
      'medu_vada': 'मेदु वड़ा',
      'upma': 'रवा उपमा',
      'ven_pongal': 'वेन पोंगल',
      'sambar': 'सांभर',
      'rasam': 'रसम',
      'coconut_chutney': 'नारियल की चटनी',
      'lemon_rice': 'लेमन राइस',
      'curd_rice': 'दही चावल',
      'puttu': 'पुट्टु',
      'kadala_curry': 'कडला करी (काला चना)',
      'appam': 'अप्पम',
      'idiyappam': 'इडियप्पम',
      'vegetable_stew': 'केरल वेज स्टू',
      'avial': 'अवियल',
      'cabbage_thoran': 'पत्तागोभी थोरन',
      'beans_thoran': 'बीन्स थोरन',
      'kerala_parotta': 'केरल परोटा',
      'kerala_fish_curry': 'केरल फ़िश करी',
      'fish_fry': 'फ़िश फ़्राई',
      'beef_ularthiyathu': 'केरल बीफ़ फ़्राई',
      'egg_curry': 'अंडा करी',
      'pazham_pori': 'पज़म पोरी (केले के पकौड़े)',
      'banana_chips': 'केरल के केले के चिप्स',
      'semiya_payasam': 'सेमिया पायसम (सेवई की खीर)',
      'filter_coffee_sugar': 'फ़िल्टर कॉफ़ी, चीनी के साथ',
      'filter_coffee_plain': 'फ़िल्टर कॉफ़ी, बिना चीनी',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get changeAmount => 'मात्रा बदलें';

  @override
  String get activityWalks => 'थोड़ा पैदल चलना या हल्का खेलकूद';

  @override
  String get activityFeet =>
      'काफ़ी देर खड़े रहना या चलना, या ज़्यादातर दिन खेलकूद';

  @override
  String get activityJob => 'शारीरिक मेहनत का काम या कड़ा खेलकूद';

  @override
  String get activityHardest => 'शारीरिक मेहनत का काम और कड़ा खेलकूद';

  @override
  String get activityNote => 'इसमें वेट ट्रेनिंग न गिनें। उसका सवाल आगे है।';

  @override
  String get weightTraining => 'वेट ट्रेनिंग';

  @override
  String get trainingAge => 'मेरी ट्रेनिंग को कितना समय हुआ';

  @override
  String get trainingUnder2 => '2 साल से कम';

  @override
  String get training2to5 => '2 से 5 साल';

  @override
  String get trainingOver5 => '5 साल से ज़्यादा';

  @override
  String get aimLoseFat => 'चर्बी घटाना';

  @override
  String get aimBoth => 'दोनों';

  @override
  String get aimMuscle => 'मांसपेशी बनाना';

  @override
  String get aimBothNote =>
      'वज़न उतना ही, लेकिन चर्बी कम और मांसपेशी ज़्यादा। यह उन लोगों में सबसे अच्छा काम करता है जो अभी शुरुआत कर रहे हैं या जिनके शरीर में चर्बी ज़्यादा है।';

  @override
  String get paceGentle => 'धीमी';

  @override
  String get paceSteady => 'मध्यम';

  @override
  String get paceFast => 'तेज़';

  @override
  String loseAbout(String weight, String percent) {
    return 'हफ़्ते में करीब $weight कम, आपकी अनुमानित खपत से $percent% कम ऊर्जा के साथ।';
  }

  @override
  String gainAbout(String weight, String percent) {
    return 'हफ़्ते में करीब $weight ज़्यादा, आपकी अनुमानित खपत से $percent% ज़्यादा ऊर्जा के साथ।';
  }

  @override
  String get gainFastNote =>
      'एक छोटे अध्ययन से संकेत मिलता है कि ज़्यादा तेज़ी से वज़न बढ़ाने पर ज़्यादातर चर्बी ही बढ़ती है। कई लोगों के लिए धीमी रफ़्तार काफ़ी है।';

  @override
  String get bodyFat => 'शरीर की चर्बी';

  @override
  String bodyFatEstimated(String percent) {
    return 'करीब $percent%, अनुमान से';
  }

  @override
  String bodyFatTape(String percent) {
    return 'करीब $percent%, इंच टेप से';
  }

  @override
  String bodyFatOwn(String percent) {
    return '$percent%, आपकी संख्या';
  }

  @override
  String bodyFatDrawn(String percent) {
    return 'करीब $percent%, चित्र से';
  }

  @override
  String get fromEstimate => 'अनुमान';

  @override
  String get fromTape => 'इंच टेप';

  @override
  String get fromDrawing => 'चित्र';

  @override
  String get bodyFatWhy =>
      'लक्ष्य में प्रोटीन का हिसाब आपके उस वज़न से लगाया जाता है जिसमें चर्बी शामिल नहीं है।';

  @override
  String get bodyFatEstimateNote =>
      'आपकी लंबाई, वज़न, उम्र और लिंग से हिसाब लगाया गया। यह फ़ॉर्मूला यूरोपीय लोगों के आँकड़ों से बना था और भारतीयों के लिए अक्सर बहुत कम बताता है। इंच टेप बेहतर है।';

  @override
  String get tapeHelp =>
      'गर्दन: टेंटुए (गले के उभार) के ठीक नीचे। कमर: पुरुष नाभि पर नापें, महिलाएँ सबसे पतली जगह पर। कूल्हे: सबसे चौड़ी जगह पर। टेप को सपाट रखें, लेकिन कसें नहीं।';

  @override
  String get tapeWrong =>
      'ये संख्याएँ आपस में मेल नहीं खातीं। कृपया एक बार और नापें।';

  @override
  String get bodyFatOwnNote =>
      'किसी स्कैन या वज़न मशीन से। घर की मशीनों में कई प्रतिशत अंकों का फ़र्क हो सकता है।';

  @override
  String get drawingNote =>
      'वह चित्र चुनें जो आपसे सबसे ज़्यादा मिलता हो। यह सिर्फ़ एक मोटा अंदाज़ा है।';

  @override
  String bodyDrawing(String percent) {
    return 'करीब $percent% चर्बी वाले शरीर की रूपरेखा';
  }

  @override
  String useBodyFat(String percent) {
    return '$percent% इस्तेमाल करें';
  }

  @override
  String get waist => 'कमर';

  @override
  String get neck => 'गर्दन';

  @override
  String get hips => 'कूल्हे';

  @override
  String get unitPercent => 'प्रतिशत';

  @override
  String get editMacros => 'प्रोटीन, कार्ब्स, वसा';

  @override
  String macroPart(String percent, String grams, String unit) {
    return 'ऊर्जा का $percent%\nहर $unit पर $grams g';
  }

  @override
  String macroPartShort(String percent) {
    return 'ऊर्जा का $percent%';
  }

  @override
  String energyStays(String kcal) {
    return 'दिन का कुल जोड़ $kcal kcal ही रहता है। एक मात्रा बदलने पर दूसरी उसके हिसाब से बदल जाती है।';
  }

  @override
  String get backToSuggested => 'सुझाव पर वापस जाएँ';

  @override
  String get noteProteinLow =>
      'यह ज़्यादातर वयस्कों की ज़रूरत से कम प्रोटीन है।';

  @override
  String get noteProteinHigh =>
      'ज़्यादातर लोगों को इससे ज़्यादा प्रोटीन से कोई अतिरिक्त फ़ायदा नहीं होता।';

  @override
  String get noteFatLow =>
      'जब 20% से कम ऊर्जा वसा से मिलती है, तो शरीर में ज़रूरी वसा और विटामिन की कमी हो सकती है।';

  @override
  String get noteFatHigh =>
      'इतनी वसा से कार्ब्स के लिए कम जगह बचती है, जबकि ट्रेनिंग और रोज़ के काम कार्ब्स से ही चलते हैं।';

  @override
  String get goalTapMacro => 'किसी मात्रा को बदलने के लिए उस पर टैप करें।';

  @override
  String get goalLifterProtein =>
      'प्रोटीन ज़्यादा है, क्योंकि आप वेट ट्रेनिंग करते हैं। किसी मात्रा को बदलने के लिए उस पर टैप करें।';

  @override
  String get goalOwnMacros =>
      'ये मात्राएँ आपने बदली हैं। किसी को फिर से बदलने के लिए उस पर टैप करें।';

  @override
  String get goalAskDoctor =>
      'अगर आपको किडनी की बीमारी या डायबिटीज़ है, तो ज़्यादा प्रोटीन खाने या कार्ब्स बदलने से पहले डॉक्टर से पूछें।';

  @override
  String get warnLean =>
      'आपके शरीर में चर्बी पहले से ही कम है। इसे और घटाने से मांसपेशियों और सेहत को नुकसान हो सकता है।';

  @override
  String get moreCarbs => 'ट्रेनिंग वाले दिन ज़्यादा कार्ब्स';

  @override
  String moreCarbsNote(String training, String rest) {
    return 'ट्रेनिंग वाले दिन $training kcal, बाकी दिन $rest kcal';
  }

  @override
  String get trainingDaysName => 'ट्रेनिंग के दिन';

  @override
  String get unitAWeek => 'हफ़्ते में';

  @override
  String get workout => 'वर्कआउट';

  @override
  String workoutGoOn(String name) {
    return 'जारी रखें: $name';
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
    return '$n मिनट';
  }

  @override
  String get workoutRunning => 'चल रहा है';

  @override
  String get startWorkout => 'शुरू करें';

  @override
  String get continueWorkout => 'जारी रखें';

  @override
  String get finishWorkout => 'वर्कआउट पूरा करें';

  @override
  String get repeatLast => 'पिछला वर्कआउट दोहराएँ';

  @override
  String get emptyWorkout => 'खाली वर्कआउट';

  @override
  String get emptyWorkoutNote => 'एक्सरसाइज़ साथ-साथ चुनते जाएँ';

  @override
  String get nextWorkout => 'आपके प्लान में अगला';

  @override
  String get otherWorkouts => 'या कोई और';

  @override
  String get plans => 'प्लान';

  @override
  String get plansNote =>
      'किसी प्लान पर चलने के लिए उस पर टैप करें। आप हर प्लान को बदल सकते हैं।';

  @override
  String get planFullBody => 'फ़ुल बॉडी';

  @override
  String get planFullBodyNote =>
      'हफ़्ते में 3 दिन, जिम में। नए लोगों के लिए अच्छी शुरुआत।';

  @override
  String get planUpperLower => 'अपर और लोअर बॉडी';

  @override
  String get planUpperLowerNote =>
      'हफ़्ते में 4 दिन, जिम में। उनके लिए जो कुछ महीने ट्रेनिंग कर चुके हैं।';

  @override
  String get planPushPull => 'पुश, पुल, लेग्स';

  @override
  String get planPushPullNote =>
      'हफ़्ते में 6 दिन, जिम में। उनके लिए जिनके पास अनुभव और समय है।';

  @override
  String get planHome => 'घर पर';

  @override
  String get planHomeNote =>
      'हफ़्ते में 3 दिन, बस अपना शरीर, एक पिट्ठू बैग और एक कुर्सी।';

  @override
  String get ownPlan => 'मेरा अपना प्लान';

  @override
  String get ownPlanNote => 'हर एक्सरसाइज़ खुद चुनें';

  @override
  String get sessionUpper => 'अपर बॉडी';

  @override
  String get sessionLower => 'लोअर बॉडी';

  @override
  String get sessionPush => 'पुश डे';

  @override
  String get sessionPull => 'पुल डे';

  @override
  String get sessionLegs => 'लेग डे';

  @override
  String planFollowed(String name) {
    return 'अब आपका प्लान: $name';
  }

  @override
  String get planStopped => 'अब आप किसी प्लान पर नहीं हैं';

  @override
  String get planDeleted => 'प्लान मिटाया गया';

  @override
  String get deletePlan => 'प्लान मिटाएँ';

  @override
  String get copyPlan => 'प्लान कॉपी करें';

  @override
  String copyName(String name) {
    return '$name (कॉपी)';
  }

  @override
  String editPlan(String name) {
    return '$name में बदलाव करें';
  }

  @override
  String get planName => 'नाम';

  @override
  String get workoutName => 'नाम';

  @override
  String get addWorkout => 'वर्कआउट जोड़ें';

  @override
  String get removeWorkout => 'यह वर्कआउट हटाएँ';

  @override
  String get workoutRemoved => 'वर्कआउट हटाया गया';

  @override
  String get addExercise => 'एक्सरसाइज़ जोड़ें';

  @override
  String get exercises => 'एक्सरसाइज़';

  @override
  String get searchExercise => 'एक्सरसाइज़ खोजें';

  @override
  String get noEquipment => 'बिना सामान के';

  @override
  String ownExercise(String name) {
    return '“$name” जोड़ें';
  }

  @override
  String get ownExerciseNote => 'आपकी अपनी एक्सरसाइज़ के रूप में';

  @override
  String get ownExerciseMuscle => 'यह किस मांसपेशी के लिए है?';

  @override
  String get ownExerciseKind => 'आप इसमें क्या लिखेंगे?';

  @override
  String get kindLoad => 'वज़न';

  @override
  String get kindBody => 'कितनी बार';

  @override
  String get kindHold => 'सेकंड';

  @override
  String get kindCardio => 'मिनट';

  @override
  String get muscleChest => 'छाती';

  @override
  String get muscleBack => 'पीठ';

  @override
  String get muscleShoulders => 'कंधे';

  @override
  String get muscleBiceps => 'बाइसेप्स';

  @override
  String get muscleTriceps => 'ट्राइसेप्स';

  @override
  String get muscleQuads => 'जाँघ का अगला हिस्सा';

  @override
  String get muscleHamstrings => 'जाँघ का पिछला हिस्सा';

  @override
  String get muscleGlutes => 'कूल्हे';

  @override
  String get muscleCalves => 'पिंडलियाँ';

  @override
  String get muscleCore => 'पेट-कमर';

  @override
  String get muscleCardio => 'कार्डियो';

  @override
  String muscleAlso(String main, String others) {
    return '$main, इनकी मदद से: $others';
  }

  @override
  String repsShort(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n बार',
      one: '$n बार',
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
  String get extraWeight => 'अतिरिक्त वज़न';

  @override
  String setNumber(String n) {
    return 'सेट $n';
  }

  @override
  String rangeReps(String low, String high) {
    return '$low से $high बार';
  }

  @override
  String rangeSeconds(String low, String high) {
    return '$low से $high सेकंड';
  }

  @override
  String rangeMinutes(String low, String high) {
    return '$low से $high मिनट';
  }

  @override
  String get heavierNote =>
      'पिछली बार आपने हर सेट पूरा किया, जितनी बार करना था उतनी बार। आज वज़न थोड़ा ज़्यादा है।';

  @override
  String get addSet => 'सेट जोड़ें';

  @override
  String get deleteSet => 'यह सेट मिटाएँ';

  @override
  String get setDeleted => 'सेट मिटाया गया';

  @override
  String exerciseRemoved(String name) {
    return '$name को हटाया गया';
  }

  @override
  String removeExercise(String name) {
    return '$name हटाएँ';
  }

  @override
  String setDone(String n, String name, String amount) {
    return '$name का सेट $n, $amount';
  }

  @override
  String changeSet(String n, String name) {
    return '$name का सेट $n बदलें';
  }

  @override
  String workoutSaved(String sets) {
    return 'वर्कआउट सेव हुआ: $sets';
  }

  @override
  String get workoutNothing => 'कोई सेट नहीं हुआ, इसलिए कुछ सेव नहीं किया गया';

  @override
  String get workoutDeleted => 'वर्कआउट मिटाया गया';

  @override
  String get deleteWorkout => 'वर्कआउट मिटाएँ';

  @override
  String get workoutNotInGoal =>
      'ट्रेनिंग में खर्च हुई ऊर्जा आपके खाने की मात्रा में नहीं जोड़ी जाती। आपके ट्रेनिंग के दिन रोज़ के लक्ष्य के हिसाब में गिने जाते हैं।';

  @override
  String get workoutCare =>
      'कहीं दर्द हो, तो रुक जाएँ। अगर आपको कोई बीमारी या चोट है, या आप गर्भवती हैं, तो शुरू करने से पहले डॉक्टर से पूछें।';

  @override
  String get workoutNoExercises => 'पहली एक्सरसाइज़ जोड़ें';

  @override
  String get sets => 'सेट';

  @override
  String get least => 'कम से कम';

  @override
  String get most => 'ज़्यादा से ज़्यादा';

  @override
  String get workoutFailed => 'आपके वर्कआउट लोड नहीं हुए।';

  @override
  String get workoutGone => 'यह वर्कआउट अब यहाँ नहीं है।';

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
  String get setsPerWeek => 'हफ़्ते में हर मांसपेशी के सेट';

  @override
  String setsRangeNote(String low, String high) {
    return 'दोनों लाइनें $low से $high सेट का दायरा दिखाती हैं, जो आपके लिए अच्छी मात्रा है। जो मांसपेशी सिर्फ़ मदद करती है, उसके सेट आधे गिने जाते हैं।';
  }

  @override
  String muscleSets(String muscle, String sets) {
    return '$muscle: हफ़्ते में $sets सेट';
  }

  @override
  String get progress => 'प्रगति';

  @override
  String progressLoad(String unit) {
    return 'एक बार में उठ सकने वाला सबसे ज़्यादा वज़न, अनुमान, $unit में';
  }

  @override
  String get progressReps => 'एक सेट में सबसे ज़्यादा कितनी बार';

  @override
  String get progressSeconds => 'सबसे लंबा सेट, सेकंड में';

  @override
  String get progressMinutes => 'सबसे लंबा सेशन, मिनट में';

  @override
  String get progressSoon =>
      'इस एक्सरसाइज़ वाले दूसरे वर्कआउट के बाद लाइन शुरू होगी।';

  @override
  String get chooseExercise => 'एक्सरसाइज़';

  @override
  String progressWords(String n, String low, String high) {
    return '$n वर्कआउट, $low से $high तक';
  }

  @override
  String get weightMissing => 'वज़न डालें';

  @override
  String get checkIn => 'प्रगति की जाँच';

  @override
  String checkInFrom(String day) {
    return 'आपकी प्रगति की अगली जाँच का दिन: $day।';
  }

  @override
  String checkInNeeds(String days, String first, String second) {
    return 'हर दो हफ़्ते में CaloLens जाँच सकता है कि आपका लक्ष्य काम कर रहा है या नहीं। इसके लिए पिछले 14 दिनों में से 10 दिन के भोजन (अभी $days) और हर हफ़्ते 4 सुबह का आपका वज़न (अभी $first और $second) दर्ज होना चाहिए।';
  }

  @override
  String get checkInKeep => 'ऐसे ही जारी रखें';

  @override
  String get checkInLess => 'थोड़ा कम खाएँ';

  @override
  String get checkInMore => 'थोड़ा ज़्यादा खाएँ';

  @override
  String get checkInMove => 'थोड़ा और चलें-फिरें';

  @override
  String get checkInMeet => 'पहले लक्ष्य के करीब आएँ';

  @override
  String get checkInNumbers => 'आपके पिछले दो हफ़्ते';

  @override
  String checkInDown(String weight) {
    return 'एक हफ़्ते में आपका औसत वज़न $weight घटा।';
  }

  @override
  String checkInUp(String weight) {
    return 'एक हफ़्ते में आपका औसत वज़न $weight बढ़ा।';
  }

  @override
  String get checkInSame => 'आपका औसत वज़न उतना ही रहा।';

  @override
  String checkInWaist(String length) {
    return 'आपकी कमर $length कम हुई है।';
  }

  @override
  String get checkInWhyKeep =>
      'यह आपके लक्ष्य से मेल खाता है, इसलिए कुछ भी बदलने की ज़रूरत नहीं है।';

  @override
  String get checkInWhyStuck =>
      'आपने अपना लक्ष्य पूरा किया, लेकिन उससे वज़न न के बराबर घट रहा है। प्रोटीन उतना ही रहेगा, कार्ब्स और वसा थोड़े कम होंगे।';

  @override
  String get checkInWhyGain =>
      'मांसपेशी जितनी तेज़ी से बढ़ सकती है, यह उससे ज़्यादा तेज़ है। प्रोटीन उतना ही रहेगा, कार्ब्स और वसा थोड़े कम होंगे।';

  @override
  String get checkInWhyKeepLess =>
      'आप अपना वज़न लगभग इतना ही रखना चाहते हैं। प्रोटीन उतना ही रहेगा, कार्ब्स और वसा थोड़े कम होंगे।';

  @override
  String get checkInWhyFast =>
      'यह इतनी तेज़ी से हो रहा है कि मांसपेशी भी घट सकती है। थोड़ा ज़्यादा खाना उसे बचाए रखने में मदद करता है।';

  @override
  String get checkInWhySlow =>
      'ज़्यादा मांसपेशी बनाने के लिए यह रफ़्तार बहुत धीमी है। थोड़ा ज़्यादा खाने से मदद मिलती है।';

  @override
  String get checkInWhyMove =>
      'आपका लक्ष्य पहले से ही सबसे कम सुरक्षित मात्रा पर है। रोज़ करीब 2,000 कदम ज़्यादा चलकर देखें, या हफ़्ते में दो बार 30 मिनट की आसान सैर करें।';

  @override
  String checkInWhyMeet(String eaten, String goal) {
    return 'आपने रोज़ $eaten kcal खाई, और आपका लक्ष्य $goal है। लक्ष्य बदलने से पहले दो हफ़्ते उसके और करीब आने की कोशिश करें।';
  }

  @override
  String get checkInAverage => 'औसत वज़न';

  @override
  String checkInWeights(String before, String after) {
    return '$before, फिर $after';
  }

  @override
  String get checkInEaten => 'आपने रोज़ खाई';

  @override
  String get checkInUses => 'आपके शरीर की रोज़ की खपत, करीब';

  @override
  String checkInSet(String kcal) {
    return 'लक्ष्य $kcal kcal करें';
  }

  @override
  String get checkInStay => 'मेरा लक्ष्य यही रखें';

  @override
  String get checkInNote =>
      'आपने जो दर्ज किया, उससे इसी फ़ोन पर हिसाब लगाया गया। यह एक अनुमान है, डॉक्टरी सलाह नहीं।';

  @override
  String get waistAdd => 'अपनी कमर का माप जोड़ें';

  @override
  String get waistNote =>
      'पुरुष नाभि पर, महिलाएँ सबसे पतली जगह पर। सुबह के समय, महीने में एक या दो बार।';

  @override
  String waistSaved(String length) {
    return 'कमर का माप सेव हुआ: $length';
  }

  @override
  String waistOn(String length, String day) {
    return '$length, $day';
  }

  @override
  String learnedKcal(String kcal) {
    return 'इसमें रोज़ की वे $kcal kcal शामिल हैं जो आपकी प्रगति की जाँच से पता चलीं।';
  }

  @override
  String get guides => 'गाइड';

  @override
  String get guide => 'गाइड';

  @override
  String get guidesIntro =>
      'खाने और ट्रेनिंग के बारे में छोटे लेख, उन अध्ययनों के साथ जिन पर वे आधारित हैं।';

  @override
  String guideMinutes(String n) {
    return 'पढ़ने में $n मिनट';
  }

  @override
  String get guideStudies => 'इसके पीछे के अध्ययन';

  @override
  String get guideNext => 'अगला';

  @override
  String get guideBoth => 'चर्बी घटाएँ और मांसपेशी बनाएँ';

  @override
  String get guideCalories => 'कैलोरी कैसे काम करती हैं';

  @override
  String get guideProtein => 'भारतीय खाने से प्रोटीन';

  @override
  String get guideCarbsFat => 'कार्ब्स और वसा';

  @override
  String get guideAround => 'वर्कआउट के आस-पास का खाना';

  @override
  String get guideTraining => 'ट्रेनिंग कैसे करें';

  @override
  String get guideCardio => 'कार्डियो और कदम';

  @override
  String get guideSleep => 'नींद और तनाव';

  @override
  String get guideSupplements => 'सप्लीमेंट';

  @override
  String get guideProgress => 'प्रगति को मापना';

  @override
  String get guidesNote => 'खाना, ट्रेनिंग, नींद और बहुत कुछ';

  @override
  String get foodPictures => 'खाने की चीज़ों की फ़ोटो डाउनलोड करें';

  @override
  String get foodPicturesNote =>
      'सभी छोटी फ़ोटो एक साथ आती हैं, इसलिए किसी को पता नहीं चलता कि आप क्या खाते हैं। बड़ी फ़ोटो तब लोड होती है, जब आप खाने की कोई चीज़ खोलते हैं।';

  @override
  String pictureBy(String author, String licence) {
    return 'फ़ोटो: $author, $licence';
  }

  @override
  String get pictureCredits => 'खाने की फ़ोटो किसने लीं';

  @override
  String get pictureCreditsIntro =>
      'ये फ़ोटो Wikimedia Commons के वॉलंटियर से आती हैं। इन्हें छोटा किया गया है, और कुछ को किनारों से काटा गया है। किसी फ़ोटो का लाइसेंस देखने के लिए उस पर टैप करें।';

  @override
  String get leavesFood => 'आप किस चीज़ की फ़ोटो खोलते हैं';

  @override
  String get foodDatabase => 'फ़ूड डेटाबेस';

  @override
  String get foodDatabaseNote => 'खाने की हर चीज़, उसके आँकड़े और उसकी फ़ोटो';

  @override
  String get allFoods => 'खाने की सभी चीज़ें';

  @override
  String foodCount(int count, String shown) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$shown चीज़ें',
      one: '$count चीज़',
    );
    return '$_temp0';
  }

  @override
  String get foodSources => 'स्रोत';

  @override
  String get foodSourcesNote =>
      'अगर एक ही चीज़ दो स्रोतों में हो, तो खोज में उस स्रोत की चीज़ दिखती है जो सूची में ऊपर है। आपके दर्ज किए हुए भोजन वैसे ही रहते हैं।';

  @override
  String get yourFoods => 'आपकी अपनी चीज़ें';

  @override
  String get yourFoodsNote => 'हमेशा चालू, हमेशा सबसे पहले';

  @override
  String get indianDishes => 'भारतीय डिश';

  @override
  String get packagedFoods => 'पैकेट वाली चीज़ें';

  @override
  String get sourceUsdaLong => 'USDA का फ़ूड डेटा';

  @override
  String moveUp(String name) {
    return '$name को ऊपर ले जाएँ';
  }

  @override
  String moveDown(String name) {
    return '$name को नीचे ले जाएँ';
  }

  @override
  String get pictures => 'फ़ोटो';

  @override
  String get picturesAll => 'सभी फ़ोटो इस फ़ोन पर रखें';

  @override
  String picturesAllNote(String mb) {
    return '$mb MB, Wi-Fi पर डाउनलोड करना बेहतर है। नई फ़ोटो अपने आप आ जाती हैं।';
  }

  @override
  String picturesComing(String here, String total) {
    return '$total में से $here आ गई हैं';
  }

  @override
  String picturesHere(String total, String mb) {
    return 'सभी $total आ गई हैं, $mb MB';
  }

  @override
  String get picturesStopped =>
      'डाउनलोड रुक गया। अपना इंटरनेट कनेक्शन देखें, फिर दोबारा कोशिश करें।';

  @override
  String get picturesLook => 'नई फ़ोटो खोजें';

  @override
  String get picturesFresh => 'नई फ़ोटो आ गई हैं';

  @override
  String get picturesSame => 'आपके पास सबसे नई फ़ोटो हैं';

  @override
  String get picturesFailed =>
      'फ़ोटो लोड नहीं हुईं। अपना इंटरनेट कनेक्शन देखें।';

  @override
  String get picturesDelete => 'बड़ी फ़ोटो मिटाएँ';

  @override
  String get picturesDeleted => 'बड़ी फ़ोटो मिटाई गईं';

  @override
  String get nutrientsShown => 'कौन से पोषक तत्व दिखाएँ';

  @override
  String get nutrientsShownNote =>
      'प्रोटीन, कार्ब्स और वसा के अलावा। खाने की कई चीज़ों के लिए इनमें से कुछ का डेटा नहीं है।';

  @override
  String get sugar => 'शुगर';

  @override
  String get satFat => 'संतृप्त वसा';

  @override
  String get sodium => 'सोडियम';

  @override
  String get filter => 'फ़िल्टर';

  @override
  String get filterAll => 'सभी';

  @override
  String get filterEdited => 'बदली हुई';

  @override
  String get filterHidden => 'छिपी हुई';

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
  String get filterClear => 'फ़िल्टर हटाएँ';

  @override
  String filterShow(int count, String shown) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$shown चीज़ें दिखाएँ',
      one: '$count चीज़ दिखाएँ',
      zero: 'कोई चीज़ नहीं',
    );
    return '$_temp0';
  }

  @override
  String get foodKind => 'खाने का प्रकार';

  @override
  String get foodSource => 'स्रोत';

  @override
  String get foodOrder => 'क्रम';

  @override
  String get orderName => 'नाम';

  @override
  String get orderKcal => 'सबसे ज़्यादा कैलोरी';

  @override
  String get orderProtein => 'सबसे ज़्यादा प्रोटीन';

  @override
  String get kindFlatbread => 'रोटी और डोसा';

  @override
  String get kindBread => 'ब्रेड';

  @override
  String get kindGrain => 'चावल और अनाज';

  @override
  String get kindCurry => 'दाल और करी';

  @override
  String get kindMeat => 'मांस';

  @override
  String get kindFish => 'मछली';

  @override
  String get kindEgg => 'अंडा';

  @override
  String get kindDairy => 'दूध और दही';

  @override
  String get kindVegetable => 'सब्ज़ियाँ';

  @override
  String get kindFruit => 'फल';

  @override
  String get kindNut => 'मेवे और बीज';

  @override
  String get kindSweet => 'मिठाइयाँ';

  @override
  String get kindSnack => 'स्नैक';

  @override
  String get kindFastFood => 'फ़ास्ट फ़ूड';

  @override
  String get kindHotDrink => 'चाय और कॉफ़ी';

  @override
  String get kindDrink => 'ठंडे पेय';

  @override
  String get kindFat => 'तेल और घी';

  @override
  String get kindOther => 'अन्य';

  @override
  String get noFoodsHere => 'यहाँ कुछ नहीं है';

  @override
  String get noFoodsYours => 'जो चीज़ें आप खुद जोड़ते हैं, वे यहाँ दिखती हैं।';

  @override
  String get noFoodsEdited =>
      'किसी चीज़ के आँकड़े, नाम या फ़ोटो बदलने के लिए उसे खोलें और “चीज़ में बदलाव करें” पर टैप करें।';

  @override
  String get noFoodsFavourites =>
      'किसी चीज़ के तारे पर टैप करें, फिर वह यहाँ मिलेगी।';

  @override
  String get noFoodsHidden =>
      'जो चीज़ें आप छिपाते हैं, वे हर सूची और खोज से हट जाती हैं और यहाँ रहती हैं।';

  @override
  String get noFoodsFilter =>
      'कोई चीज़ मेल नहीं खाती। कुछ फ़िल्टर हटाकर या कोई दूसरा शब्द डालकर देखें।';

  @override
  String get noData => 'डेटा नहीं है';

  @override
  String get hideFood => 'छिपाएँ';

  @override
  String get unhideFood => 'फिर से दिखाएँ';

  @override
  String get foodHidden => 'चीज़ छिपाई गई। दर्ज किए हुए भोजन बने रहेंगे।';

  @override
  String get foodShown => 'चीज़ फिर से दिखेगी';

  @override
  String get addToMeal => 'भोजन में जोड़ें';

  @override
  String get backToOriginal => 'मूल रूप में वापस लाएँ';

  @override
  String get originalBack => 'मूल रूप वापस आ गया';

  @override
  String get similarFood => 'इससे मिलती-जुलती चीज़';

  @override
  String updateOldMeals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count पुराने भोजन के आँकड़े अलग हैं।',
      one: '$count पुराने भोजन के आँकड़े अलग हैं।',
    );
    return '$_temp0';
  }

  @override
  String get updateOldMealsYes => 'अपडेट करें';

  @override
  String oldMealsUpdated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count भोजन अपडेट हुए',
      one: '$count भोजन अपडेट हुआ',
    );
    return '$_temp0';
  }

  @override
  String get picture => 'फ़ोटो';

  @override
  String get pictureTake => 'फ़ोटो लें';

  @override
  String get pictureChoose => 'ऐप में से चुनें';

  @override
  String get pictureNone => 'कोई फ़ोटो नहीं';

  @override
  String get pictureUsual => 'ऐप की सामान्य फ़ोटो';

  @override
  String get pictureYours => 'आपकी फ़ोटो';

  @override
  String get searchPictures => 'फ़ोटो खोजें';

  @override
  String get searchPackaged => 'पैकेट वाली चीज़ें ऑनलाइन खोजें';

  @override
  String get searchPackagedNote =>
      'सिर्फ़ यही शब्द Open Food Facts को भेजा जाता है';

  @override
  String packagedNone(String query) {
    return '“$query” के लिए Open Food Facts में पूरी जानकारी वाला कोई प्रोडक्ट नहीं है।';
  }

  @override
  String get packagedBusy =>
      'Open Food Facts पर अभी बहुत ज़्यादा खोजें हो रही हैं। एक मिनट बाद फिर कोशिश करें।';

  @override
  String get ukBody =>
      'खाने की कई चीज़ों का डेटा McCance and Widdowson’s Composition of Foods से आता है, जिसे ब्रिटेन की सरकार ने प्रकाशित किया है। इसमें सार्वजनिक क्षेत्र की जानकारी है, जिसका लाइसेंस Open Government Licence v3.0 के तहत दिया गया है। ब्रिटेन इस ऐप का समर्थन नहीं करता। ब्रिटेन के डेटा के कार्ब्स में फ़ाइबर शामिल नहीं है, जबकि USDA के कार्ब्स में शामिल है।';

  @override
  String howToDo(String name) {
    return '$name कैसे करें';
  }

  @override
  String figureOf(String name, String muscles) {
    return '$name का चित्र। $muscles।';
  }

  @override
  String get worksMost => 'सबसे ज़्यादा काम';

  @override
  String get helps => 'मदद';

  @override
  String get youNeed => 'क्या चाहिए';

  @override
  String get gearDumbbell => 'डंबल';

  @override
  String get gearBarbell => 'बारबेल';

  @override
  String get gearMachine => 'मशीन या केबल';

  @override
  String get stopFigure => 'मूवमेंट रोकें';

  @override
  String get playFigure => 'मूवमेंट दिखाएँ';

  @override
  String get figureStart => 'शुरुआत';

  @override
  String get figureEnd => 'अंत';

  @override
  String get tipsUnchecked =>
      'चित्र और सुझाव CaloLens ने बनाए हैं। अभी किसी ट्रेनर ने इन्हें जाँचा नहीं है।';

  @override
  String get tipsInEnglish => 'सुझाव अभी सिर्फ़ अंग्रेज़ी और हिंदी में हैं।';

  @override
  String get logScan => 'स्कैन';

  @override
  String get scanTitle => 'पैकेट स्कैन करें';

  @override
  String get scanPoint => 'बारकोड या पोषण तालिका';

  @override
  String get scanPointTable => 'कैमरा पोषण तालिका की ओर करें';

  @override
  String get scanReading => 'तालिका पढ़ी जा रही है, फ़ोन स्थिर रखें';

  @override
  String get scanReadingPhoto => 'फ़ोटो पढ़ी जा रही है';

  @override
  String get scanReadTable => 'इसके बजाय तालिका पढ़ें';

  @override
  String get scanNowTable => 'अब पोषण तालिका';

  @override
  String get scanNotFound =>
      'Open Food Facts में यह बारकोड अभी नहीं है। कैमरा पोषण तालिका की ओर करें। फिर यह चीज़ आपकी सूची में रहेगी और दोबारा काम आएगी।';

  @override
  String get scanNoValues =>
      'Open Food Facts में यह प्रोडक्ट है, लेकिन इसके पोषण के आँकड़े अधूरे या गलत हैं। कैमरा पैकेट की पोषण तालिका की ओर करें।';

  @override
  String get scanTableOffline =>
      'या कैमरा पोषण तालिका की ओर करें। यह इंटरनेट के बिना भी काम करता है।';

  @override
  String get scanType => 'आँकड़े टाइप करें';

  @override
  String get scanUnclear => 'तालिका पढ़ने में मुश्किल हो रही है';

  @override
  String get scanUnclearTip => 'फ़ोन को पास और सीधा रखें, चमक से बचाकर।';

  @override
  String scanMissing(String names) {
    return 'नहीं मिला: $names।';
  }

  @override
  String get scanNoTable => 'पोषण तालिका नहीं मिली';

  @override
  String get scanNoTableTip =>
      'फ़ोटो में पूरी तालिका होनी चाहिए, अंग्रेज़ी में और साफ़।';

  @override
  String scanReadWith(String provider) {
    return '$provider से पढ़वाएँ';
  }

  @override
  String scanAsking(String provider) {
    return '$provider तालिका पढ़ रहा है';
  }

  @override
  String get scanTableRead => 'तालिका पढ़ ली गई';

  @override
  String get scanNumber => 'या बारकोड टाइप करें';

  @override
  String get scanAgain => 'फिर से स्कैन करें';

  @override
  String get scanTableOpen => 'आँकड़े जाँचने के लिए टैप करें।';

  @override
  String get scanPrivacy =>
      'तालिकाएँ इसी फ़ोन पर पढ़ी जाती हैं। सिर्फ़ बारकोड नंबर भेजा जाता है, और वह Open Food Facts को जाता है। उसका डेटा वॉलंटियर जुटाते हैं, इसलिए उसे लेबल से मिला लें।';

  @override
  String get scanRowNote => 'पोषण तालिका से यह फ़ॉर्म भरता है';

  @override
  String get labelPhoto => 'पोषण तालिका';

  @override
  String get labelPhotoOpen => 'पोषण तालिका की फ़ोटो, खोलें';

  @override
  String get labelCompare => 'आँकड़ों को फ़ोटो से मिला लें।';

  @override
  String labelDoubts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'फ़ोटो से मिला लें। $count आँकड़े जाँचने हैं।',
      one: 'फ़ोटो से मिला लें। 1 आँकड़ा जाँचना है।',
    );
    return '$_temp0';
  }

  @override
  String get labelCheck => 'जाँचें';

  @override
  String get labelNotRead => 'पढ़ा नहीं गया। टाइप करें।';

  @override
  String get hundredMl => '100 ml';

  @override
  String get frontPhoto => 'पैकेट के सामने वाले हिस्से की फ़ोटो';

  @override
  String get frontNoName => 'नाम पढ़ा नहीं जा सका। अब यही इस चीज़ की फ़ोटो है।';

  @override
  String get units => 'माप की इकाई';

  @override
  String get unitsMetric => 'मीट्रिक';

  @override
  String get unitsUs => 'अमेरिकी';

  @override
  String get lockBackup => 'पासवर्ड से लॉक करें';

  @override
  String get lockBackupOn =>
      'जिसे पासवर्ड पता हो, सिर्फ़ वही फ़ाइल खोल सकता है।';

  @override
  String get lockBackupOff => 'जिसके पास फ़ाइल हो, वह इसे पढ़ सकता है।';

  @override
  String get backupPhotos => 'भोजन की फ़ोटो जोड़ें';

  @override
  String backupPhotosNote(int count, String size) {
    return '$count फ़ोटो, लगभग $size';
  }

  @override
  String get backupNoPhotos => 'अभी भोजन की कोई फ़ोटो नहीं रखी गई है';

  @override
  String get backupSaving => 'सेव हो रहा है';

  @override
  String backupSavedOpen(String file) {
    return '$file\nइसे सुरक्षित जगह रखें। जिसके पास यह हो, वह इसे पढ़ सकता है।';
  }

  @override
  String photosRestored(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count फ़ोटो फिर अपने भोजन के साथ हैं।',
      one: '1 फ़ोटो फिर अपने भोजन के साथ है।',
    );
    return '$_temp0';
  }

  @override
  String get startSkip => 'छोड़ें';

  @override
  String get startNext => 'आगे';

  @override
  String get startNotNow => 'अभी नहीं';

  @override
  String get startLater => 'बाद में';

  @override
  String startPageOf(int n, int all) {
    return '$all में से पेज $n';
  }

  @override
  String get startSkipped =>
      'आपके जवाब सहेज लिए गए हैं। सेटिंग में जाकर कभी भी आगे बढ़ सकते हैं।';

  @override
  String get typeNumber => 'लिखने के लिए टैप करें';

  @override
  String get startHello => 'नमस्ते।';

  @override
  String get startHelloNote =>
      'हम तीन बिंदु हैं और हमारे कुछ सवाल हैं। हर जवाब बाद में बदला जा सकता है।';

  @override
  String get startHaveBackup => 'मेरे पास बैकअप है';

  @override
  String get startPlate => 'आपकी थाली में क्या है?';

  @override
  String get startPlateNote =>
      'कुछ चीज़ों पर टैप करें। चाय भी गिनी जाएगी। माफ़ कीजिए।';

  @override
  String startPlateAdd(String food, String kcal) {
    return 'थाली में रखें: $food, $kcal kcal';
  }

  @override
  String get startPlateOff => 'आख़िरी चीज़ हटाएँ';

  @override
  String get startAte => 'मैंने सच में यह खाया';

  @override
  String get startPlaying => 'बस खेल था';

  @override
  String get startAteSaved => 'यह आपकी डायरी में है।';

  @override
  String get startKitchen => 'किस रसोई में घर जैसा लगता है?';

  @override
  String get startKitchenNote =>
      'इससे आपका खाना पहचानने में मदद मिलती है। बाक़ी सब भी शौक़ से खाएँ।';

  @override
  String get startBothKitchens => 'दोनों';

  @override
  String get startAge => 'आपकी उम्र क्या है?';

  @override
  String get startAgeNote => 'केक सिर्फ़ सजावट के लिए है।';

  @override
  String get startYoung =>
      'कैलोरी कैलकुलेटर सिर्फ़ वयस्कों के लिए है, इसलिए हम वे सवाल छोड़ देते हैं। बाक़ी सब आपके लिए भी है।';

  @override
  String get startHeight => 'आपकी लंबाई कितनी है?';

  @override
  String get startHeightNote => 'हर पल और ऊँचे।';

  @override
  String get startWeight => 'आपका वज़न कितना है?';

  @override
  String get startWeightNote => 'शुरुआत के लिए एक संख्या, बस इतना ही।';

  @override
  String get startFat => 'और शरीर की चर्बी?';

  @override
  String get startFatNote =>
      'एक अंदाज़ा ही काफ़ी है। इससे सही प्रोटीन तय करने में मदद मिलती है।';

  @override
  String get startFatEstimate => 'अंदाज़ा लगा दें';

  @override
  String get startFatChoose => 'चुनें या नापें';

  @override
  String get startMove => 'आप कितना चलते-फिरते हैं?';

  @override
  String get startTraining => 'क्या आप वेट ट्रेनिंग करते हैं?';

  @override
  String get startTrainingNote => 'सब्ज़ी के थैले नहीं गिने जाते। फ़िलहाल।';

  @override
  String startTrainingDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'हफ़्ते में $days दिन',
      zero: 'फ़िलहाल नहीं',
    );
    return '$_temp0';
  }

  @override
  String get startPlan => 'वर्कआउट प्लान चाहिए?';

  @override
  String get startPlanNote => 'यह बताता है कि किस दिन क्या करना है।';

  @override
  String get startPlanFits => 'आपके दिनों के हिसाब से';

  @override
  String get startPlanTake => 'यह प्लान अपनाएँ';

  @override
  String get startNoPlan => 'कोई प्लान नहीं';

  @override
  String get startAim => 'आप क्या चाहते हैं?';

  @override
  String get startOwnNumber => 'मुझे अपनी कैलोरी पता है';

  @override
  String get startCalculate => 'मेरे लिए हिसाब करें';

  @override
  String get startOwnNote => 'आप आम दिन में कितनी कैलोरी खाना चाहते हैं?';

  @override
  String get startGoal => 'आपका दिन एक संख्या में';

  @override
  String get startApp => 'इसे अपना बनाएँ';

  @override
  String get startAppNote => 'तीन स्विच, हर बिंदु के लिए एक।';

  @override
  String get startLock => 'बैकअप फ़ाइलें लॉक करें';

  @override
  String get startAi => 'बोलें या फ़ोटो लें';

  @override
  String get startAiNote =>
      'एक वाक्य या फ़ोटो से खाना दर्ज हो जाता है। इसके लिए किसी AI सेवा की कुंजी चाहिए। उसे सिर्फ़ वही मिलता है जो आप भेजते हैं।';

  @override
  String get startAiConnect => 'जोड़ें';

  @override
  String startAiConnected(String name) {
    return '$name जुड़ गया है।';
  }

  @override
  String get startReady => 'सब तैयार।';

  @override
  String get startReadyNote => 'बिंदु अब थोड़ा सोएँगे। आप शुरू करें।';

  @override
  String get startNoGoal => 'अभी कोई लक्ष्य नहीं है। यह सेटिंग में मिलेगा।';

  @override
  String get startAgain => 'शुरुआत फिर से चलाएँ';

  @override
  String get startAgainNote =>
      'आपके जवाब भरे हुए मिलेंगे और दर्ज किया हुआ खाना सुरक्षित रहेगा।';

  @override
  String get logHoldTip =>
      'सुझाव: “दर्ज करें” को दबाकर रखें और उँगली ऊपर ले जाएँ, चुनना जल्दी होगा।';

  @override
  String get notifications => 'सूचनाएँ';

  @override
  String get notificationsOff => 'सभी बंद';

  @override
  String get notificationsNote => 'भोजन, वर्कआउट, वज़न और बैकअप';

  @override
  String get notificationsIntro =>
      'रिमाइंडर इसी फ़ोन पर बनते हैं। इनमें यह कभी नहीं दिखता कि आपने क्या खाया या आपका वज़न कितना है।';

  @override
  String get remindMeals => 'भोजन दर्ज न होने पर';

  @override
  String get remindMealsNote => 'सिर्फ़ तब, जब वह भोजन अभी खाली हो';

  @override
  String remindAt(String time) {
    return '$time पर';
  }

  @override
  String remindUsual(String time) {
    return '$time पर, आपके रोज़ के समय के बाद';
  }

  @override
  String get remindNever => 'आप यह भोजन दर्ज नहीं करते';

  @override
  String get remindFollow => 'मेरे रोज़ के समय पर रखें';

  @override
  String get remindWorkout => 'वर्कआउट के दिन';

  @override
  String get remindWorkoutNote => 'आपके प्लान के दिनों में';

  @override
  String get remindNoPlan => 'कोई प्लान चुनने पर शुरू होगा';

  @override
  String get remindRest => 'आराम का समय पूरा होने पर';

  @override
  String get remindRestNote => 'दो सेट के बीच संकेत, स्क्रीन बंद होने पर भी';

  @override
  String get remindRestOpen =>
      'सिर्फ़ तब, जब ऐप खुला हो। स्क्रीन बंद होने पर भी संकेत पाने के लिए फ़ोन में ठीक समय पर सूचना देने की अनुमति चाहिए।';

  @override
  String get remindAllow => 'अनुमति दें';

  @override
  String get remindWeight => 'हफ़्ते में एक बार वज़न';

  @override
  String get remindWeightNote => 'सिर्फ़ तब, जब आपने 7 दिन से वज़न न लिया हो';

  @override
  String get remindCheckIn => 'हर दो हफ़्ते में प्रगति की जाँच';

  @override
  String get remindCheckInNote => 'सिर्फ़ तब, जब काफ़ी भोजन और वज़न दर्ज हों';

  @override
  String get remindBackup => 'महीने में एक बार बैकअप';

  @override
  String get remindBackupNote =>
      'सिर्फ़ तब, जब पिछले बैकअप के बाद नए भोजन दर्ज हुए हों';

  @override
  String get remindBlocked =>
      'आपका फ़ोन CaloLens की सूचनाएँ नहीं दिखाता। फ़ोन की सेटिंग में इनकी अनुमति दें।';

  @override
  String get remindTest => 'टेस्ट सूचना भेजें';

  @override
  String get remindTestTitle => 'यह एक टेस्ट है';

  @override
  String get remindTestBody => 'आपके रिमाइंडर ऐसे दिखेंगे।';

  @override
  String get remindMissing => 'कोई रिमाइंडर नहीं आया?';

  @override
  String get remindMissingBody =>
      'कुछ फ़ोन बैटरी बचाने के लिए रिमाइंडर रोक लेते हैं। फ़ोन की सेटिंग खोलें, CaloLens चुनें, और उसे अपने आप शुरू होने और बैटरी की रोक के बिना चलने की अनुमति दें। रिमाइंडर एक घंटे तक देर से भी आ सकता है।';

  @override
  String get noticeMealBody => 'आपने क्या खाया? बोलकर बताएँ, या फ़ोटो लें।';

  @override
  String get noticeWorkout => 'वर्कआउट का दिन';

  @override
  String noticeWorkoutBody(String name) {
    return 'अगला: $name';
  }

  @override
  String get noticeRest => 'आराम का समय पूरा हुआ';

  @override
  String get noticeRestBody => 'अब अगले सेट का समय है';

  @override
  String get noticeWeight => 'वज़न लेने का समय';

  @override
  String get noticeWeightBody =>
      'हफ़्ते में एक बार काफ़ी है। असली बात रुझान की है।';

  @override
  String get noticeCheckIn => 'दो हफ़्ते पूरे हुए';

  @override
  String get noticeCheckInBody => 'देखें कि आपका लक्ष्य कैसा चल रहा है।';

  @override
  String get noticeBackup => 'बैकअप सेव करें';

  @override
  String get noticeBackupBody => 'आपकी डायरी सिर्फ़ इस फ़ोन पर है।';

  @override
  String get startRemind => 'मुझे भोजन दर्ज करना याद दिलाएँ';

  @override
  String restLeft(String time) {
    return 'आराम: $time';
  }

  @override
  String restOver(String time) {
    return 'आराम $time पहले पूरा हुआ';
  }

  @override
  String restLength(String time) {
    return '$time का आराम। बदलने के लिए टैप करें।';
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
  String get startNew => 'क्या कैलोरी गिनना आपके लिए नया है?';

  @override
  String get startNewYes => 'हाँ, मुझे समझाएँ';

  @override
  String get startNewYesNote => '5 छोटे पेज';

  @override
  String get startNewNo => 'मैंने पहले भी कैलोरी गिनी है';

  @override
  String get startNewNoNote => 'सिर्फ़ भोजन दर्ज करने का तरीका';

  @override
  String get startEnergy => 'कैलोरी क्या होती है?';

  @override
  String get startEnergyNote =>
      'थोड़ी सी ऊर्जा। यह खाने से मिलती है और आपका शरीर इसे खर्च करता है, सोते समय भी। ऐप में इसे kcal लिखा जाता है।';

  @override
  String get startEnergySame =>
      'एक चम्मच तेल में करीब उतनी ही ऊर्जा है, जितनी इनमें से किसी एक में:';

  @override
  String get startBalance => 'कम खाना, उतना ही या ज़्यादा?';

  @override
  String get startBalanceNote =>
      'आपका शरीर जितनी ऊर्जा खर्च करता है, उसके मुकाबले।';

  @override
  String get startLess => 'कम';

  @override
  String get startSame => 'उतना ही';

  @override
  String get startMore => 'ज़्यादा';

  @override
  String get startLessNote => 'कुछ हफ़्तों में आपका वज़न धीरे-धीरे घटता है।';

  @override
  String get startSameNote => 'आपका वज़न लगभग उतना ही रहता है।';

  @override
  String get startMoreNote => 'कुछ हफ़्तों में आपका वज़न धीरे-धीरे बढ़ता है।';

  @override
  String get startOneDay =>
      'एक दिन से बहुत कम फ़र्क पड़ता है। नमक और पानी से भी वज़न ऊपर-नीचे होता है।';

  @override
  String get startThree => 'हम हैं प्रोटीन, कार्ब्स और वसा।';

  @override
  String get startThreeNote =>
      'खाने में हम तीनों मिले होते हैं। हमारे रंग आपको पूरे ऐप में दिखेंगे।';

  @override
  String get startProtein =>
      'शरीर को बनाता है और उसकी मरम्मत करता है। दाल, दही, अंडे, पनीर, मछली।';

  @override
  String get startCarbs => 'जल्दी मिलने वाली ऊर्जा। चावल, रोटी, फल, चीनी।';

  @override
  String get startFatIs => 'थोड़ी सी जगह में बहुत सारी ऊर्जा। तेल, घी, मेवे।';

  @override
  String get startDay => 'दिन की बस एक संख्या';

  @override
  String get startDayNote =>
      'आपका लक्ष्य बताता है कि दिन भर में करीब कितना खाना है। यह सिर्फ़ एक उदाहरण है।';

  @override
  String startDayOf(Object kcal) {
    return '$kcal में से';
  }

  @override
  String get startDayWeek =>
      'थोड़ा कम या ज़्यादा चलता है। पूरा हफ़्ता मायने रखता है, एक दिन नहीं।';

  @override
  String startLog(Object log) {
    return 'खाने के बाद “$log” दबाएँ';
  }

  @override
  String get startLogNote =>
      'यह ऐप में सबसे नीचे वाला हरा बटन है। यहाँ आज़माकर देखें। कुछ भी सेव नहीं होगा।';

  @override
  String get startLogEmpty => 'यहाँ अभी कुछ नहीं है';

  @override
  String get startWay => 'कोई तरीका चुनें';

  @override
  String get startWayNote =>
      'आवाज़ और फ़ोटो के लिए किसी AI सेवा की कुंजी चाहिए। उसके बारे में हम आगे बताएँगे।';

  @override
  String get startCheck => 'एक बार जाँच लें';

  @override
  String get startCheckSaid => 'आपने कहा: “दाल और दो रोटी।”';

  @override
  String get startCheckPhoto => 'आपने अपनी थाली की फ़ोटो ली।';

  @override
  String get startCheckSearch => 'आपने “दाल” टाइप किया।';

  @override
  String get startCheckScan => 'आपने कैमरा एक पैकेट के सामने रखा।';

  @override
  String get startCheckNote =>
      'कैलोरी फ़ूड टेबल से ली जाती हैं। ऐप में किसी चीज़ पर टैप करके आप उसे या उसकी मात्रा बदल सकते हैं।';

  @override
  String get startLogged => 'बस, इतना ही।';

  @override
  String get startLoggedNote =>
      'हर भोजन, स्नैक और पेय के बाद ऐसा ही करें। कुछ न लिखने से अंदाज़ा लिखना बेहतर है।';

  @override
  String get startOtherWay => 'दूसरा तरीका आज़माएँ';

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
