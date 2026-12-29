// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dogri (`doi`).
class AppLocalizationsDoi extends AppLocalizations {
  AppLocalizationsDoi([String locale = 'doi']) : super(locale);

  @override
  String get today => 'अज्ज';

  @override
  String get yesterday => 'कल्ल';

  @override
  String get diary => 'डायरी';

  @override
  String get trends => 'रुझान';

  @override
  String get settings => 'सैटिंग';

  @override
  String get slotBreakfast => 'नाश्ता';

  @override
  String get slotLunch => 'दपैह्‌रीं दा खाना';

  @override
  String get slotSnack => 'शामीं दा नाश्ता';

  @override
  String get slotDinner => 'रातीं दा खाना';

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
  String get fiber => 'फाइबर';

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
      other: 'कौलियां',
      one: 'कौली',
    );
    return '$_temp0';
  }

  @override
  String unitBowl(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'कटोरे',
      one: 'कटोरा',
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
      other: 'गलास',
      one: 'गलास',
    );
    return '$_temp0';
  }

  @override
  String unitPlate(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'प्लेटां',
      one: 'प्लेट',
    );
    return '$_temp0';
  }

  @override
  String unitLadle(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'कड़छियां',
      one: 'कड़छी',
    );
    return '$_temp0';
  }

  @override
  String get unitTablespoon => 'बड्डा चमचा';

  @override
  String get unitTeaspoon => 'निक्का चमचा';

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
  String get fatNone => 'बिल्कुल नेईं';

  @override
  String get fatLittle => 'थोह्‌ड़ा';

  @override
  String get fatNormal => 'रोज जिन्ना';

  @override
  String get fatLots => 'मता';

  @override
  String get fatQuestion => 'किन्ना तेल, घ्यो जां मक्खन?';

  @override
  String get sourceUsda => 'USDA';

  @override
  String get sourceUk => 'ब्रिटेन दा खाने दा डेटा';

  @override
  String get sourceRecipe => 'साढ़ी रेसिपी, इक अंदाजा';

  @override
  String get sourceOff => 'Open Food Facts';

  @override
  String get sourceUser => 'तुंदी चीज';

  @override
  String get sourceAi => 'AI दा अंदाजा';

  @override
  String get cancel => 'रद्द करो';

  @override
  String get save => 'सेव करो';

  @override
  String get done => 'होई गेआ';

  @override
  String get undo => 'वापस लैओ';

  @override
  String get delete => 'मटाओ';

  @override
  String get remove => 'हटाओ';

  @override
  String get add => 'जोड़ो';

  @override
  String get search => 'तुप्पो';

  @override
  String get clear => 'साफ करो';

  @override
  String get tryAgain => 'परतियै कोशश करो';

  @override
  String mealsLogged(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'खाने दर्ज',
      one: 'खाना दर्ज',
    );
    return '$_temp0';
  }

  @override
  String get setGoal => 'रोज दा टीचा रक्खो';

  @override
  String copyPreviousDay(int count, String day) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$day दे $count खाने कापी करो',
      one: '$day दा $count खाना कापी करो',
    );
    return '$_temp0';
  }

  @override
  String copied(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count खाने कापी होए',
      one: '$count खाना कापी होआ',
    );
    return '$_temp0';
  }

  @override
  String get logSpeak => 'बोलो जां टाइप करो';

  @override
  String get logPhoto => 'फोटो';

  @override
  String get logSearch => 'तुप्पो';

  @override
  String added(String food) {
    return '$food गी जोड़ी दित्ता';
  }

  @override
  String get amount => 'मात्रा';

  @override
  String amountInvalid(String least, String most) {
    return '$least थमां $most दे बश्कार मात्रा भरो।';
  }

  @override
  String get addFavourite => 'मनपसंद च जोड़ो';

  @override
  String get removeFavourite => 'मनपसंद थमां हटाओ';

  @override
  String get searchHint => 'खाने दी चीज तुप्पो';

  @override
  String get favourites => 'मनपसंद';

  @override
  String get recent => 'हाल दियां चीजां';

  @override
  String get searchFailed => 'तुप्पने च किश गड़बड़ होई गेई।';

  @override
  String noResults(String query) {
    return '“$query” आस्तै किश नेईं लब्भा';
  }

  @override
  String get addOwnFood => 'अपनी चीज जोड़ो';

  @override
  String get editFood => 'चीज सुधारो';

  @override
  String get notANumber => 'कोई नंबर भरो।';

  @override
  String get valuesImplausible =>
      'इनें सारें दा भार चीजा दे अपने भार कोला बी बद्ध ऐ। नंबर जांचो।';

  @override
  String get aiEstimateNote =>
      'एह नंबर AI दा अंदाजा न, खाने दे कुसै डेटाबेस थमां नेईं। सेव करने कोला पैह्‌लें इनेंगी जांचो।';

  @override
  String get foodName => 'चीजा दा नां';

  @override
  String get usualMeasure => 'आम नाप';

  @override
  String get speakTitle => 'बोलो जां टाइप करो';

  @override
  String get speakHint => '2 इडली, सांबर ते खंड आह्‌ली फिल्टर काफी';

  @override
  String get listeningStops => 'Listening. It stops when you are quiet.';

  @override
  String transcribing(String provider) {
    return '$provider तुंदी गल्ला गी लिखत च बदला दा ऐ';
  }

  @override
  String analysing(String provider) {
    return '$provider खाने दियां चीजां तुप्पा दा ऐ';
  }

  @override
  String get matching => 'खाने दियां चीजां तुप्पा दे आं';

  @override
  String get speakNeedsProvider => 'AI कंपनी दी लोड़ ऐ। चुनने आस्तै टैप करो।';

  @override
  String get micDenied =>
      'CaloLens गी माइक बरतने दी इजाजत नेईं ऐ। फोनै दी सैटिंग च इजाजत देओ, जां अपना खाना टाइप करो।';

  @override
  String get micFailed => 'परतियै कोशश करो, जां अपना खाना टाइप करो।';

  @override
  String get noFoodInText =>
      'इस च खाने दी कोई चीज नेईं लब्भी। पकवानें दे नां दस्सो, जियां “2 इडली ते सांबर”।';

  @override
  String get workOffline => 'इस्सै फोनै पर तुप्पो';

  @override
  String get findFoods => 'चीजां तुप्पो';

  @override
  String get staysOnPhone =>
      'चीजां इस्सै फोनै पर तुप्पियां जंदियां न। किश बी भेजेआ नेईं जंदा।';

  @override
  String textGoesTo(String provider) {
    return 'तुंदे शब्द तुंदी कुंजी कन्नै $provider कोल जंदे न।';
  }

  @override
  String get openAiSettings => 'AI सैटिंग खोह्‌लो';

  @override
  String get photoTitle => 'खाने दी फोटो';

  @override
  String get photoTips => 'थोह्‌ड़ा उप्परा दा, खरी रोशनी च।';

  @override
  String get camera => 'कैमरा';

  @override
  String get gallery => 'गैलरी';

  @override
  String get noteOptional => 'नोट (जरूरी नेईं)';

  @override
  String get noteHint => 'घ्यो च बने दा, अद्धा खाद्धा';

  @override
  String get cameraFailed => 'परतियै कोशश करो, जां गैलरी थमां फोटो चुनो।';

  @override
  String get photoUnreadable => 'एह फाइल ऐसी फोटो नेईं ऐ जेह्‌ड़ी ऐप पढ़ी सकै।';

  @override
  String get noFoodInPhoto => 'कोई होर फोटो अजमाओ, जां खाने दी चीज तुप्पो।';

  @override
  String photoGoesTo(String provider) {
    return 'फोटो तुंदी कुंजी कन्नै $provider कोल जंदी ऐ, बिना लोकेशन दे।';
  }

  @override
  String get mealPhoto => 'तुंदे खाने दी फोटो';

  @override
  String get reviewTitle => 'अपना खाना जांचो';

  @override
  String get editMeal => 'खाना सुधारो';

  @override
  String pleaseCheck(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count चीजां जांचो',
      one: 'जांची लैओ',
    );
    return '$_temp0';
  }

  @override
  String get decisionsFailed => 'AI अद्धे च गै रुकी गेआ, इस करी हर चीज जांचो।';

  @override
  String youSaid(String text) {
    return '“$text”';
  }

  @override
  String get workedOutHere => 'इस्सै फोनै पर कीता गेआ';

  @override
  String sentTo(String provider) {
    return 'तुंदी कुंजी कन्नै $provider गी भेजेआ';
  }

  @override
  String get addFood => 'चीज जोड़ो';

  @override
  String get photoLimits =>
      'फोटो लुके दा तेल जां थल्लै दी चीज नेईं दस्सी सकदी, इस करी मात्रा इक अंदाजा ऐ।';

  @override
  String removed(String food) {
    return '$food गी हटाई दित्ता';
  }

  @override
  String get mealDeleted => 'खाना मटाई दित्ता';

  @override
  String get mealNotDeleted => 'खाना नेईं मटेआ। परतियै कोशश करो।';

  @override
  String get changeFood => 'चीज बदलो';

  @override
  String heardAs(String name) {
    return '“$name” थमां';
  }

  @override
  String askFood(String name) {
    return '“$name” इंदे चा केह्‌ड़ी चीज ऐ?';
  }

  @override
  String get somethingElse => 'कोई होर चीज';

  @override
  String get askAmount => 'किन्ना हा?';

  @override
  String get askHidden => 'किश हिस्सा लुके दा होई सकदा ऐ। किन्ना हा?';

  @override
  String noMatch(String name) {
    return '“$name” आस्तै किश नेईं लब्भा';
  }

  @override
  String chooseFirst(String name) {
    return '“$name” आस्तै कोई चीज चुनो जां इसी हटाओ।';
  }

  @override
  String askForEstimate(String provider) {
    return '$provider कोला अंदाजा पुच्छो';
  }

  @override
  String rangeAndMacros(String low, String high, String protein) {
    return 'शायद $low थमां $high, $protein g प्रोटीन कन्नै';
  }

  @override
  String get saveMeal => 'खाना सेव करो';

  @override
  String get mealMissing => 'एह खाना हून तुंदी डायरी च नेईं ऐ।';

  @override
  String get savedTitle => 'खाना सेव होई गेआ';

  @override
  String get writingSummary => 'सार लिखा दे आं';

  @override
  String writtenBy(String provider) {
    return '$provider ने तुंदे पक्के कीते दे नंबरें थमां लिखेआ';
  }

  @override
  String get readAloud => 'पढ़ियै सुनाओ';

  @override
  String get preparingVoice => 'आडियो त्यार करा दे आं';

  @override
  String summaryPlain(String foods) {
    return 'तुसें एह दर्ज कीता: $foods।';
  }

  @override
  String summaryTemplate(
    String foods,
    String kcal,
    String protein,
    String carbs,
    String fat,
  ) {
    return '$foods: $kcal kcal, $protein g प्रोटीन, $carbs g कार्ब्स ते $fat g वसा कन्नै।';
  }

  @override
  String get lookUp => 'तुप्पो';

  @override
  String get barcodeInvalid =>
      'खाने दी चीजा दे बारकोड च 8 थमां 14 अंक होंदे न।';

  @override
  String get barcodeOffline =>
      'अपना इंटरनेट जांचो। पैह्‌लें स्कैन कीती दियां चीजां बिना इंटरनेट दे बी चलदियां न।';

  @override
  String get barcodeUnavailable =>
      'Open Food Facts जवाब नेईं देआ दा। थोह्‌ड़ी देर बाद परतियै कोशश करो।';

  @override
  String get barcodeOff =>
      'एह चीज तुंदे फोनै पर सेव नेईं ऐ। इसी तुप्पने पर सिर्फ बारकोड दा नंबर Open Food Facts गी भेजेआ जंदा ऐ।';

  @override
  String lastDays(int count) {
    return '$count दिन';
  }

  @override
  String get trendsEmpty => 'इस सफे गी भरने आस्तै किश खाने दर्ज करो।';

  @override
  String get weight => 'भार';

  @override
  String weightInvalid(String least, String most) {
    return '$least थमां $most दे बश्कार भार भरो।';
  }

  @override
  String get goalTitle => 'रोज दा टीचा';

  @override
  String get goalCalculate => 'स्हाब लाओ';

  @override
  String get goalOwn => 'मेरा नंबर';

  @override
  String get dailyEnergy => 'मेरा टीचा';

  @override
  String get age => 'उमर';

  @override
  String get height => 'कद';

  @override
  String get sex => 'लिंग';

  @override
  String get sexHelp =>
      'सिर्फ फार्मूले आस्तै। जवाब नेईं देने पर एह बश्कार दा नंबर बरतदा ऐ।';

  @override
  String get female => 'महिला';

  @override
  String get male => 'पुरुष';

  @override
  String get preferNotToSay => 'कोई जवाब नेईं';

  @override
  String get activity => 'मेरा चलना-फिरना';

  @override
  String get activitySedentary => 'मता समां बैठे-बैठे';

  @override
  String get pace => 'मिगी केह चाहिदा';

  @override
  String get goalAdultsOnly =>
      'एह कैलकुलेटर बालगें आस्तै बने दा ऐ। जेकर तुंदी उमर 18 साल कोला घट्ट ऐ, तां डाक्टर जां डायटीशियन कोला पुच्छो।';

  @override
  String perDay(String kcal) {
    return 'रोज $kcal kcal';
  }

  @override
  String maintenance(String kcal) {
    return 'तुस शायद रोज तकरीबन $kcal kcal खर्च करदे ओ।';
  }

  @override
  String warnFloor(String kcal) {
    return 'ऐप $kcal kcal कोला घट्ट दा टीचा नेईं रक्खदी। इस कोला घट्ट खाना होऐ, तां डाक्टरै कन्नै मिलियै योजना बनाओ।';
  }

  @override
  String get warnDeficit =>
      'जिन्नी तुस शायद खर्च करदे ओ, एह उस कोला मता घट्ट ऐ। मट्ठी रफ्तार गी जारी रक्खना सौखा होंदा ऐ।';

  @override
  String get warnUnderweight =>
      'तुंदा भार कद दे स्हाबें पैह्‌लें गै घट्ट ऐ। होर भार घटाने कोला पैह्‌लें डाक्टरै कन्नै गल्ल करो।';

  @override
  String get notMedical =>
      'CaloLens अंदाजे दिंदी ऐ, डाक्टरी सलाह नेईं। जेकर तुस गर्भवती ओ, बमार ओ जां तुसेंगी कदें खाने-पीने दी बमारी (ईटिंग डिसआर्डर) रेही ऐ, तां पैह्‌लें कुसै माहिर कोला पुच्छो।';

  @override
  String get saveGoal => 'टीचा सेव करो';

  @override
  String get inUse => 'चालू';

  @override
  String get offlineNow => 'सिर्फ एह फोन';

  @override
  String agreeAgain(String provider) {
    return '$provider गी तुंदी मंजूरी इक बारी फ्ही चाहिदी ऐ';
  }

  @override
  String get customServer => 'तुंदा अपना सर्वर';

  @override
  String get sarvamNote => 'सब किश, भारती भाशाएं आस्तै बने दा';

  @override
  String get openaiNote => 'फोटो ते अवाज, पढ़ियै सुनाना नेईं';

  @override
  String get anthropicNote => 'फोटो ते लिखत, अवाज नेईं';

  @override
  String get customNote => 'OpenAI आंगर चलने आह्‌ला कोई बी पता';

  @override
  String get sarvamData =>
      'फोटो आस्तै Sarvam दे सर्वरें पर चलने आह्‌ले ओपन माडल बरते जंदे न। ट्रेनिंग बारै Sarvam दे दस्तावेज आपस च मेल नेईं खंदे। इसदी प्राइवेसी पालिसी आखदी ऐ जे तुंदी सामग्री बरती जंदी ऐ, जिसलै तगर तुस मना नेईं करदे। इसदा लाइसेंस आखदा ऐ जे ओह नेईं बरती जंदी, जिसलै तगर तुस हां नेईं करदे। अपने Sarvam खाते च सैटिंग जांचो।';

  @override
  String get openaiData =>
      'तुंदा डेटा किन्ने चिरै तगर रक्खेआ जंदा ऐ ते कियां बरतेआ जंदा ऐ, एह OpenAI दे अपने नियम तय करदे न। मंजूरी देने कोला पैह्‌लें इसदी प्राइवेसी पालिसी पढ़ो।';

  @override
  String get anthropicData =>
      'तुंदा डेटा किन्ने चिरै तगर रक्खेआ जंदा ऐ ते कियां बरतेआ जंदा ऐ, एह Anthropic दे अपने नियम तय करदे न। डिफाल्ट माडल आस्तै डेटा 30 दिन रक्खना जरूरी ऐ। मंजूरी देने कोला पैह्‌लें इसदी प्राइवेसी पालिसी पढ़ो।';

  @override
  String get customData =>
      'जेह्‌ड़ा कोई एह सर्वर चलांदा ऐ, ओह तुंदी भेजी दी हर चीज पढ़ी सकदा ऐ। सिर्फ उस्सै सर्वरै गी बरतो जिस पर तुसेंगी भरोसा ऐ।';

  @override
  String get sendsPhoto =>
      'खाने दियां ओह फोटो जेह्‌ड़ियां तुस जांच आस्तै चुनदे ओ, निक्कियां करियै ते बिना लोकेशन दे';

  @override
  String get sendsVoice =>
      'अवाज दी रिकार्डिंग, जेह्‌ड़ी एह फोन भेजने दे फौरन बाद मटाई दिंदा ऐ';

  @override
  String get sendsNumbers =>
      'जे किश तुस टाइप करदे ओ ते ओह खाना जेह्‌ड़ा तुस सभनें कोला मता खंदे ओ। सार आस्तै: सेव कीता दा खाना, दिनै दा कुल जोड़ ते तुंदा टीचा';

  @override
  String get neverSends => 'तुंदा भार जां दूए दिनें दे खाने कदें बी नेईं';

  @override
  String get getKey => 'कुंजी लैओ';

  @override
  String get readPrivacyPolicy => 'प्राइवेसी पालिसी';

  @override
  String get serverAddress => 'सर्वर दा पता';

  @override
  String get apiKey => 'API कुंजी';

  @override
  String get apiKeyOptional => 'API कुंजी, जेकर होऐ';

  @override
  String get keySaved => 'इक कुंजी सेव ऐ। उसी रक्खने आस्तै खाली छोड़ी देओ।';

  @override
  String get keyStored =>
      'सिर्फ इस फोनै दी सुरक्षत स्टोरेज च रक्खी जंदी ऐ। बरतने दे पैसे तुंदी AI कंपनी तुंदे कोला लैंदी ऐ।';

  @override
  String get jobPhoto => 'फोटो';

  @override
  String get jobText => 'शब्द';

  @override
  String get jobPhotoDecision => 'फोटो थमां चोन';

  @override
  String get jobTextDecision => 'शब्दें थमां चोन';

  @override
  String get jobSummary => 'सार';

  @override
  String get jobSpeech => 'अवाज थमां लिखत';

  @override
  String get jobVoice => 'पढ़ियै सुनाना';

  @override
  String get adultConfirm => 'मेरी उमर 18 साल जां उस कोला मती ऐ';

  @override
  String consent(String provider) {
    return 'एह डेटा $provider गी भेजने आस्तै मेरी मंजूरी ऐ';
  }

  @override
  String get httpsNeeded => 'https:// कन्नै शुरू होने आह्‌ला पता भरो';

  @override
  String get modelNeeded =>
      'इस सर्वरै ने कोई लिस्ट नेईं दित्ती। माडल दा नां भरो।';

  @override
  String get keyNeeded => 'अपनी API कुंजी भरो।';

  @override
  String get checkingKey => 'कुंजी जांचा दे आं';

  @override
  String get checkAndUse => 'कुंजी जांचो ते बरतो';

  @override
  String providerReady(String provider) {
    return '$provider त्यार ऐ';
  }

  @override
  String get keyRemoved => 'कुंजी इस फोनै थमां हटाई दित्ती';

  @override
  String get removeKey => 'कुंजी ते मंजूरी हटाओ';

  @override
  String errorAuth(String provider) {
    return '$provider ने कुंजी नेईं मन्नी। जांचो जे कुंजी पूरी ऐ ते अजें बी चालू ऐ।';
  }

  @override
  String errorPayment(String provider) {
    return 'तुंदे $provider खाते च क्रेडिट मुक्की गेआ ऐ।';
  }

  @override
  String errorRateLimited(String provider) {
    return '$provider गी तुंदे खाते थमां मतियां रिक्वेस्टां मिला दियां न। इक मिंट रुको ते परतियै कोशश करो।';
  }

  @override
  String errorModel(String provider) {
    return 'ऐप च रक्खे दे माडल गी $provider नेईं पन्छानदा। कोई होर माडल चुनो।';
  }

  @override
  String errorRefused(String provider) {
    return '$provider ने जवाब देने थमां मना करी दित्ता। कुसै होर तरीके कन्नै कोशश करो।';
  }

  @override
  String get errorTooLarge =>
      'एह भेजने आस्तै मता बड्डा ऐ। कोई निक्की फोटो अजमाओ।';

  @override
  String errorNetwork(String provider) {
    return '$provider कन्नै कनेक्शन नेईं होआ। अपना इंटरनेट जांचो।';
  }

  @override
  String errorTimeout(String provider) {
    return '$provider ने जवाब देने च मता चिर लाया। परतियै कोशश करो।';
  }

  @override
  String get errorNoSpeech =>
      'फोन नेड़ै रक्खियै परतियै कोशश करो, जां अपना खाना टाइप करो।';

  @override
  String errorBadResponse(String provider) {
    return '$provider दा जवाब ऐप नेईं बरती सकी। परतियै कोशश करो।';
  }

  @override
  String errorServer(String provider) {
    return '$provider च इसलै कोई गड़बड़ ऐ। थोह्‌ड़ी देर बाद परतियै कोशश करो।';
  }

  @override
  String get errorNotFood => 'AI गी इस चीजा दा पता नेईं। इसी आपूं जोड़ो।';

  @override
  String get errorCancelled => 'रोकी दित्ता।';

  @override
  String get backupTitle => 'बैकअप';

  @override
  String get backupIntro =>
      'इक फाइल, सांभियै रक्खने जां नमें फोनै पर लेई जाने आस्तै।';

  @override
  String get passphrase => 'पासफ्रेज';

  @override
  String get passphraseAgain => 'उऐ परतियै लिखो';

  @override
  String passphraseShort(int count) {
    return 'घट्टोघट्ट $count अक्खर बरतो।';
  }

  @override
  String get passphraseMismatch => 'दोऐ पासफ्रेज आपस च मेल नेईं खंदे।';

  @override
  String get passphraseNeeded => 'बैकअप दा पासफ्रेज भरो।';

  @override
  String get passphraseWarning =>
      'गुआचे दा पासफ्रेज कोई बी वापस नेईं आह्‌नी सकदा। इसी कुसै सुरक्षत थाह्‌रै पर लिखी रक्खो।';

  @override
  String get showPassphrase => 'पासफ्रेज दस्सो';

  @override
  String get hidePassphrase => 'पासफ्रेज लुकाओ';

  @override
  String get createBackup => 'फाइल सेव करो';

  @override
  String get restoreBackup => 'रिस्टोर करो';

  @override
  String get backupNotABackup =>
      'एह CaloLens दा बैकअप नेईं ऐ। कोई होर फाइल चुनो।';

  @override
  String get backupTooNew =>
      'एह बैकअप नमें वर्जन दा ऐ। पैह्‌लें CaloLens अपडेट करो।';

  @override
  String get backupWrongPassphrase => 'पासफ्रेज गलत ऐ, जां फाइल बदली गेदी ऐ।';

  @override
  String get backupDamaged => 'बैकअप खराब ऐ। किश बी नेईं बदलेआ गेआ।';

  @override
  String get summaries => 'सार';

  @override
  String get aiSummaries => 'AI दे सार';

  @override
  String get aiSummariesNote =>
      'तुंदे पक्के कीते दे नंबरें थमां तुंदी AI कंपनी लिखदी ऐ';

  @override
  String get summaryLanguage => 'सार दी भाशा';

  @override
  String get foodISeeMost => 'मेरा रोज दा खाना';

  @override
  String get southIndian => 'दक्खन भारती';

  @override
  String get northIndian => 'उत्तर भारती';

  @override
  String get privacyAndNumbers => 'प्राइवेसी ते नंबर';

  @override
  String get hideNumbers => 'नंबर लुकाओ';

  @override
  String get hideNumbersNote => 'कैलोरी दिक्खे बगैर अपना खाना दर्ज करो';

  @override
  String get keepPhotos => 'खाने दियां फोटो रक्खो';

  @override
  String get keepPhotosNote => 'सिर्फ इस फोनै पर। तुस हर फोटो मटाई सकदे ओ।';

  @override
  String get barcodeLookup => 'पैकेट आह्‌ली चीजां आनलाइन तुप्पो';

  @override
  String get barcodeLookupNote =>
      'बारकोड दा नंबर, जां ओह शब्द जेह्‌ड़ा तुस तुप्पदे ओ, Open Food Facts गी भेजेआ जंदा ऐ';

  @override
  String get dataTitle => 'डेटा';

  @override
  String get aiActivity => 'AI गी केह भेजेआ गेआ';

  @override
  String get privacyIntro =>
      'एह लिस्ट तुंदे फोनै पर गै रौंह्‌दी ऐ। फोटो ते रिकार्डिंगां इस च नेईं रक्खियां जंदियां।';

  @override
  String get nothingSent => 'लिस्ट खाली ऐ।';

  @override
  String requests(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count रिक्वेस्टां',
      one: '$count रिक्वेस्ट',
    );
    return '$_temp0';
  }

  @override
  String get latestRequests => 'नमियां रिक्वेस्टां';

  @override
  String get failed => 'नाकाम';

  @override
  String get kindPhoto => 'खाने दी फोटो';

  @override
  String get kindText => 'टाइप कीती दी जां बोली दी लिखत';

  @override
  String get kindDecide => 'खाने बारै सुआल';

  @override
  String get kindSummary => 'सार आस्तै खाने दे नंबर';

  @override
  String get kindSpeech => 'अवाज दी रिकार्डिंग';

  @override
  String get kindVoice => 'पढ़ियै सुनाने आस्तै सार दी लिखत';

  @override
  String get kindEstimate => 'खाने दी चीजा दा नां';

  @override
  String get deleteHistory => 'एह हिस्ट्री मटाओ';

  @override
  String get deleteHistoryBody =>
      'इसी मटाने कन्नै ओह नेईं मटदा जेह्‌ड़ा शायद कुसै AI कंपनी ने रक्खे दा होऐ।';

  @override
  String get sourcesTitle => 'डेटा ते लाइसेंस';

  @override
  String get usdaBody =>
      'मतियां बुनियादी चीजां अमरीका दे खेतीबाड़ी विभाग (USDA) थमां औंदियां न। एह डेटा पब्लिक डोमेन (CC0) च ऐ। USDA इस ऐप दी सफारश नेईं करदा।';

  @override
  String get recipesTitle => 'CaloLens दियां रेसिपियां';

  @override
  String get recipesBody =>
      'भारती पकवानें दा स्हाब साढ़ियें अपनियें रेसिपियें, ते USDA ते ब्रिटेन दे डेटा दी सामग्री थमां लाया जंदा ऐ। एह पैह्‌ले मसौदे न, जिनेंगी अजें कुसै ने तोलियै नेईं जांचेआ। तुंदा बनाने दा तरीका मता बक्खरा होई सकदा ऐ, सभनें कोला मता तेलै च।';

  @override
  String get offBody =>
      'पैकेट आह्‌ली चीजां Open Food Facts ते उसदे वालंटियरें थमां औंदियां न, ओपन डेटाबेस लाइसेंस (ODbL) दे तैह्‌त। उनेंगी दूइयें चीजें थमां बक्खरा रक्खेआ जंदा ऐ।';

  @override
  String get rangesTitle => 'कैलोरी रेंज बारै';

  @override
  String get rangesBody =>
      'खाना जांचदे मौकै जेह्‌ड़ी रेंज तुस दिखदे ओ, ओह मन्नी लैती दी गल्ल ऐ, नापी दी गलती नेईं: तोली दी चीजा आस्तै तकरीबन 10%, घरेलू नाप आस्तै 20%, टाइप कीती दी जां बोली दी मात्रा आस्तै 25% ते फोटो आस्तै 35%।';

  @override
  String databaseVersion(String version) {
    return 'खाने दा डेटाबेस $version';
  }

  @override
  String get softwareLicences => 'साफ्टवेयर लाइसेंस';

  @override
  String get legalese => 'AGPL-3.0 लाइसेंस दे तैह्‌त फ्री साफ्टवेयर।';

  @override
  String get welcomeBody =>
      'भारती ते दूए खानें दी कैलोरी, इस फोनै पर इंक्रिप्ट कीती दी। कोई खाता नेईं, CaloLens दा कोई सर्वर नेईं।';

  @override
  String get quickMatch => 'फटाफट पन्छान';

  @override
  String get quickMatchBody =>
      'बिना AI कंपनी ते बिना इंटरनेट दे, इस्सै फोनै पर फोटो थमां पकवान सुझांदी ऐ। स्हेई पकवान ते मात्रा तुस चुनदे ओ।';

  @override
  String get quickMatchAskBody =>
      'फाइल Hugging Face थमां औंदी ऐ ते तुंदे फोनै पर बी इन्नी गै जगह लैंदी ऐ। जेकर तुंदा डेटा सीमत ऐ, तां Wi-⁠Fi बरतो।';

  @override
  String get quickMatchFailed =>
      'डाउनलोड रुकी गेआ। अपना इंटरनेट जांचो, फ्ही जित्थै रुकेआ हा उत्थुआं गै जारी रक्खो।';

  @override
  String quickMatchRemove(int mb) {
    return 'हटाओ ($mb MB)';
  }

  @override
  String get quickMatchUse => 'इस्सै फोनै पर सुझाओ';

  @override
  String get quickMatchPick => 'इंदे चा केह्‌ड़ा ऐ?';

  @override
  String get quickMatchBroken =>
      'फटाफट पन्छान इस फोनै पर नेईं चली। इसदी बजाए खाने दी चीज तुप्पो।';

  @override
  String get textSource =>
      'पोशण सूचियां PaddlePaddle दे PP-OCRv6 कन्नै पढ़ियां जंदियां न, Apache 2.0 लाइसेंस दे तैह्‌त। CaloLens ने इसी फोनें आस्तै बदलेआ ऐ।';

  @override
  String get quickMatchSource =>
      'फोटो दे सुझाव Google दे SigLIP 2 थमां औंदे न, जिसी litert-community ने फोनें आस्तै बदलेआ ऐ, Apache 2.0 लाइसेंस दे तैह्‌त।';

  @override
  String downloaded(int percent, int mb) {
    return '$mb MB दा $percent%';
  }

  @override
  String get startFailedTitle => 'तुंदी डायरी नेईं खुल्ली';

  @override
  String get startFailed =>
      'ऐप दा डेटा खोह्‌लदे मौकै किश गड़बड़ होई गेई। तुंदी डायरी च कोई बदलाव नेईं होआ।';

  @override
  String get startKeyLost =>
      'तुंदी डायरी खोह्‌लने आह्‌ली कुंजी जां ते है नेईं जां मेल नेईं खंदी। फोन बंद करियै परतियै चलाने कन्नै कदें-कदें कम्म बनी जंदा ऐ। तुंदी डायरी दी फाइल च कोई बदलाव नेईं होआ।';

  @override
  String get startOver => 'नमीं डायरी शुरू करो';

  @override
  String get startOverTitle => 'नमीं डायरी शुरू करनी ऐ?';

  @override
  String get startOverBody =>
      'पुरानी डायरी इक पासै रक्खी जंदी ऐ, मटाई नेईं जंदी, पर ऐप हून उसी नेईं पढ़ी सकदी। जेकर तुंदे कोल बैकअप फाइल ऐ, तां तुस उसी नमीं डायरी च रिस्टोर करी सकदे ओ।';

  @override
  String get addAgain => 'परतियै जोड़ो';

  @override
  String addedMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count चीजां जोड़ियां',
      one: '$count चीज जोड़ी',
    );
    return '$_temp0';
  }

  @override
  String addTo(String slot) {
    return 'जोड़ो: $slot';
  }

  @override
  String chosen(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count चीजां',
      one: '$count चीज',
    );
    return '$_temp0';
  }

  @override
  String lessOf(String food) {
    return 'घट्ट $food';
  }

  @override
  String moreOf(String food) {
    return 'होर $food';
  }

  @override
  String quickAdd(String food) {
    return '$food जोड़ो';
  }

  @override
  String quickRemove(String food) {
    return '$food कड्ढो';
  }

  @override
  String get chooseDay => 'दिन चुनो';

  @override
  String dayLogged(String day) {
    return '$day, किश दर्ज ऐ';
  }

  @override
  String get setGoalNote => 'हर दिनै दी तुलना दिक्खो';

  @override
  String get tryExample => 'इंदे चा इक अजमाओ';

  @override
  String get example1 => '2 इडली ते सांबर';

  @override
  String get example2 => 'दाल ते 2 रुट्टियां';

  @override
  String get example3 => '1 प्लेट चिकन बिरयानी';

  @override
  String get log => 'दर्ज करो';

  @override
  String ofGrams(String grams) {
    return '$grams g चा';
  }

  @override
  String get eatenToday => 'kcal अज्ज खाद्धी';

  @override
  String get eatenThen => 'kcal खाद्धी';

  @override
  String kcalLeft(String kcal) {
    return '$kcal kcal बाकी';
  }

  @override
  String kcalOver(String kcal) {
    return '$kcal kcal बद्ध';
  }

  @override
  String goalOf(String kcal) {
    return 'टीचा $kcal';
  }

  @override
  String get offlineChoice => 'सिर्फ एह फोन';

  @override
  String get offlineChoiceNote =>
      'किश बी भेजेआ नेईं जंदा। टाइप करो, तुप्पो जां स्कैन करो';

  @override
  String get aiOff => 'AI बंद ऐ';

  @override
  String nowInUse(String provider) {
    return '$provider चालू ऐ';
  }

  @override
  String whatItGets(String provider) {
    return '$provider गी केह मिलदा ऐ';
  }

  @override
  String get whatServerGets => 'तुंदे सर्वरै गी केह मिलदा ऐ';

  @override
  String get yourKey => 'तुंदी कुंजी';

  @override
  String get yourServer => 'तुंदा सर्वर';

  @override
  String get paste => 'पेस्ट करो';

  @override
  String get nothingToPaste =>
      'पेस्ट करने आस्तै किश नेईं ऐ। पैह्‌लें अपनी कुंजी कापी करो।';

  @override
  String get showKey => 'कुंजी दस्सो';

  @override
  String get hideKey => 'कुंजी लुकाओ';

  @override
  String get modelName => 'माडल दा नां';

  @override
  String get modelNameHelp =>
      'अपने सर्वरै दी लिस्ट थमां चुनने आस्तै इसी खाली छोड़ो';

  @override
  String get checkAndSave => 'जांचो ते सेव करो';

  @override
  String get tickBoth => 'अग्गें जाने आस्तै दौनें डब्बें पर टिक लाओ';

  @override
  String get startDiary => 'मेरी डायरी शुरू करो';

  @override
  String get quickMatchOffer => 'फोटो थमां पकवान, बिना इंटरनेट दे';

  @override
  String get quickMatchOn => 'त्यार, बिना इंटरनेट दे चलदी ऐ';

  @override
  String get quickMatchStopped => 'पूरा नेईं होआ';

  @override
  String downloadSize(int mb) {
    return '$mb MB डाउनलोड करो';
  }

  @override
  String get continueDownload => 'डाउनलोड जारी रक्खो';

  @override
  String get quickMatchRemoveTitle => 'फटाफट पन्छान हटानी ऐ?';

  @override
  String quickMatchRemoveBody(int mb) {
    return 'इसी परतियै बरतने आस्तै तुसेंगी $mb MB परतियै डाउनलोड करने पौङन।';
  }

  @override
  String get whatDidYouEat => 'तुसें केह खाद्धा?';

  @override
  String get typeHint => 'जां टाइप करो, जियां 3 डोसे ते चटनी';

  @override
  String get speakReady => 'टैप करो ते बोलो';

  @override
  String get speakReadyNote => 'अपनी भाशा च दस्सो जे तुसें केह खाद्धा';

  @override
  String secondsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count सकिंट बाकी',
      one: '$count सकिंट बाकी',
    );
    return '$_temp0';
  }

  @override
  String get writingDown => 'लिखा दे आं';

  @override
  String get speakInstead => 'बोलियै दस्सो';

  @override
  String get speakSetUp => 'अपना खाना बोलियै दस्सो';

  @override
  String get speakAgain => 'परतियै बोलो';

  @override
  String get noMicrophone => 'माइक बंद ऐ';

  @override
  String get photoTipTitle => 'पूरी प्लेट फोटो च औनी चाहिदी';

  @override
  String get photoLoading => 'त्यार करा दे आं';

  @override
  String get otherPhoto => 'कोई होर फोटो चुनो';

  @override
  String get newPhoto => 'नमीं फोटो लैओ';

  @override
  String get photoReaders => 'तुंदी फोटो कुन पढ़ग?';

  @override
  String get photoAi => 'कोई AI कंपनी';

  @override
  String get photoAiNote =>
      'हर चीज ते उसदी मात्रा तुप्पदी ऐ। तुंदी अपनी कुंजी दी लोड़ ऐ।';

  @override
  String get searchTheFood => 'खाने दी चीज तुप्पो';

  @override
  String get noneOfThese => 'इंदे चा कोई नेईं? तुप्पो';

  @override
  String get noFoodTitle => 'खाने दी कोई चीज नेईं लब्भी';

  @override
  String get cameraClosed => 'कैमरा नेईं खुल्लेआ';

  @override
  String get lookingUp => 'तुप्पा दे आं';

  @override
  String get chooseAmount => 'मात्रा चुनो';

  @override
  String get cameraStarting => 'कैमरा चालू होआ दा ऐ';

  @override
  String get scannerDenied =>
      'CaloLens गी कैमरा बरतने दी इजाजत नेईं ऐ। फोनै दी सैटिंग च इजाजत देओ, जां नंबर टाइप करो।';

  @override
  String get scannerFailed => 'परतियै कोशश करो, जां नंबर टाइप करो।';

  @override
  String get lightOn => 'लाइट चालू करो';

  @override
  String get lightOff => 'लाइट बंद करो';

  @override
  String get barcodeDigits => '8 थमां 14 अंक';

  @override
  String get barcodeOffTitle => 'आनलाइन तुप्पना बंद ऐ';

  @override
  String get barcodeTurnOn => 'चालू करियै तुप्पो';

  @override
  String get failedKey => 'कुंजी कम्म नेईं करा दी';

  @override
  String get failedCredit => 'क्रेडिट मुक्की गेआ';

  @override
  String get failedBusy => 'बड़ियां मतियां रिक्वेस्टां';

  @override
  String get failedModel => 'अनजान माडल';

  @override
  String get failedNetwork => 'इंटरनेट नेईं ऐ';

  @override
  String get failedSlow => 'मता चिर लग्गी गेआ';

  @override
  String get failedSpeech => 'कोई शब्द नेईं सुनेआ';

  @override
  String get failedOther => 'कम्म नेईं बनेआ';

  @override
  String quickMatchNote(int mb) {
    return 'बिना AI जां इंटरनेट दे, इस्सै फोनै पर पकवान सुझांदी ऐ। $mb MB।';
  }

  @override
  String get quickMatchLooking => 'इस्सै फोनै पर तुप्पा दे आं';

  @override
  String get kcalInMeal => 'kcal इस खाने च';

  @override
  String foodsInMeal(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'चीजां इस खाने च',
      one: 'चीज इस खाने च',
    );
    return '$_temp0';
  }

  @override
  String get foods => 'चीजां';

  @override
  String get mealNotSaved => 'खाना सेव नेईं होआ';

  @override
  String get changesNotSaved => 'बदलाव सेव नेईं होए';

  @override
  String get saveFailed => 'खाना सेव नेईं होआ। परतियै कोशश करो।';

  @override
  String fatNote(String level) {
    return 'तेल जां घ्यो: $level';
  }

  @override
  String ourGuess(String amount) {
    return 'साढ़ा अंदाजा: $amount';
  }

  @override
  String get otherAmount => 'कोई होर';

  @override
  String get noFoodsLeft => 'एह खाना खाली ऐ। सेव करने आस्तै कोई चीज जोड़ो।';

  @override
  String get searchFood => 'इसी तुप्पो';

  @override
  String kcalFrom(String foods) {
    return 'kcal, $foods थमां';
  }

  @override
  String leftToday(String kcal) {
    return 'अज्ज $kcal kcal बाकी';
  }

  @override
  String noSummary(String reason) {
    return 'इस बारी सार नेईं बनेआ। $reason';
  }

  @override
  String get stopReading => 'पढ़ना बंद करो';

  @override
  String get kcalUnit => 'kcal';

  @override
  String get searchAnyLanguage => 'कोई बी चीज, कुसै बी भाशा च';

  @override
  String get searchAnyLanguageBody =>
      'तुप्पना बिना इंटरनेट दे चलदा ऐ। इक अजमाओ:';

  @override
  String get tryEnglish => 'idli';

  @override
  String get tryMalayalam => 'ചോറ്';

  @override
  String get tryHindi => 'दाल';

  @override
  String get noResultsBody =>
      'घट्ट अक्खर जां कोई होर स्पैलिंग अजमाओ। जां इसी इक बारी जोड़ी लैओ, अगली बारी एह इत्थै गै लब्भी जाग।';

  @override
  String get dishesNote =>
      'पकवान साढ़ियें अपनियें रेसिपियें थमां औंदे न, जेह्‌ड़ियां अजें मसौदा न। बुनियादी चीजां USDA ते ब्रिटेन थमां औंदियां न।';

  @override
  String get tagYours => 'तुंदी';

  @override
  String editNamed(String food) {
    return '$food गी सुधारो';
  }

  @override
  String get chosenFoods => 'चुनी दियां चीजां';

  @override
  String get showChosen => 'चुनी दियां चीजां दस्सो';

  @override
  String takenOut(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count चीजां कड्ढियां',
      one: '$count चीज कड्ढी',
    );
    return '$_temp0';
  }

  @override
  String get newFood => 'नमीं चीज';

  @override
  String get saveFood => 'चीज सेव करो';

  @override
  String get foodDeleted =>
      'चीज मटाई दित्ती। दर्ज कीते दे खाने बने रौंह्‌दे न।';

  @override
  String get nameNeeded => 'चीजा दा कोई नां रक्खो।';

  @override
  String get kcalNeeded => 'kcal भरो।';

  @override
  String get energyIn => 'इन्ने च ऊर्जा';

  @override
  String get hundredGrams => '100 g';

  @override
  String oneOf(String unit) {
    return '1 $unit';
  }

  @override
  String oneWeighs(String unit) {
    return '1 $unit दा भार';
  }

  @override
  String get usualWeight => 'एह आम भार ऐ। जेकर तुंदा बक्खरा ऐ, तां इसी बदलो।';

  @override
  String get energyWorkedOut => 'प्रोटीन, कार्ब्स ते वसा थमां स्हाब लाया';

  @override
  String kcalTooHigh(String grams, String max) {
    return '$grams g खाने दी चीजा च मता कोला मता $max kcal होंदी ऐ।';
  }

  @override
  String isForOne(String unit) {
    return 'एह 1 $unit आस्तै ऐ';
  }

  @override
  String get macros => 'प्रोटीन, कार्ब्स ते वसा';

  @override
  String get optional => 'जरूरी नेईं';

  @override
  String macrosAddUp(String kcal, String typed) {
    return 'इंदा जोड़ तकरीबन $kcal kcal बनदा ऐ, $typed नेईं।';
  }

  @override
  String useKcal(String kcal) {
    return '$kcal kcal बरतो';
  }

  @override
  String get brandAndMeasure => 'ब्रांड ते नाप';

  @override
  String get brand => 'ब्रांड';

  @override
  String get trendsAverage => 'kcal रोज, औसतन';

  @override
  String get trendsTodayOnly => 'kcal अज्ज हून तगर';

  @override
  String trendsOneDay(String day) {
    return 'kcal, $day';
  }

  @override
  String nearGoal(String goal) {
    return 'तुंदे $goal दे टीचे दे नेड़ै।';
  }

  @override
  String underGoal(String kcal, String goal) {
    return 'तुंदे $goal दे टीचे कोला $kcal kcal घट्ट।';
  }

  @override
  String overGoal(String kcal, String goal) {
    return 'तुंदे $goal दे टीचे कोला $kcal kcal बद्ध।';
  }

  @override
  String betweenDays(String low, String high) {
    return '$low थमां $high kcal दे बश्कार, दिनै दे स्हाबें।';
  }

  @override
  String get averageSoon => 'तुंदी औसत पैह्‌ले पूरे दिनै दे बाद दिखदी ऐ।';

  @override
  String fromFullDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count पूरे दिनें थमां।',
      one: '$count पूरे दिनै थमां।',
    );
    return '$_temp0';
  }

  @override
  String get todayLater => 'अज्जै दा दिन मुक्कने दे बाद गिनेआ जंदा ऐ।';

  @override
  String factsSoon(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'होर $count दिन दर्ज करो, फ्ही दिक्खो जे केह खास ऐ।',
      one: 'होर $count दिन दर्ज करो, फ्ही दिक्खो जे केह खास ऐ।',
    );
    return '$_temp0';
  }

  @override
  String factTarget(int hit, int days) {
    return '$days चा $hit दिन टीचे पर';
  }

  @override
  String factTargetNote(String goal) {
    return '$goal दे 10% दे अंदर';
  }

  @override
  String factMore(String kcal) {
    return 'रोज $kcal kcal मती';
  }

  @override
  String factLess(String kcal) {
    return 'रोज $kcal kcal घट्ट';
  }

  @override
  String factThanBefore(int count) {
    return 'उस थमां पैह्‌ले $count दिनें दे मकाबले';
  }

  @override
  String get factSame => 'तकरीबन इन्नी गै ऊर्जा';

  @override
  String factAsBefore(int count) {
    return 'जिन्नी उस थमां पैह्‌ले $count दिनें च ही';
  }

  @override
  String factWeekendMore(String kcal) {
    return 'शनि-ऐतवार गी $kcal kcal मती';
  }

  @override
  String factWeekendLess(String kcal) {
    return 'शनि-ऐतवार गी $kcal kcal घट्ट';
  }

  @override
  String get factWeekendNote => 'हफ्ते दे दूए दिनें दे मकाबले';

  @override
  String factHighest(String day) {
    return 'सभनें कोला मती: $day';
  }

  @override
  String get factHighestToday => 'सभनें कोला मती अज्ज';

  @override
  String factProtein(String grams) {
    return 'प्रोटीन रोज $grams g';
  }

  @override
  String factProteinShort(String grams) {
    return '$grams g घट्ट';
  }

  @override
  String get factProteinNear => 'तुंदे टीचे दे नेड़ै';

  @override
  String get factProteinReached => 'टीचा पूरा होआ';

  @override
  String get touchBar => 'दिन दिक्खने आस्तै बार गी छूहो';

  @override
  String get notLogged => 'दर्ज नेईं';

  @override
  String get todaySoFar => 'अज्ज हून तगर';

  @override
  String get goalWord => 'टीचा';

  @override
  String get averageWord => 'औसत';

  @override
  String openDay(String day) {
    return '$day खोह्‌लो';
  }

  @override
  String barsWords(int days, String said, int empty) {
    String _temp0 = intl.Intl.pluralLogic(
      empty,
      locale: localeName,
      other: '$empty दिन किश दर्ज नेईं ऐ।',
      one: '$empty दिन किश दर्ज नेईं ऐ।',
      zero: 'हर दिन किश दर्ज ऐ।',
    );
    return '$days दिनें दा बार चार्ट। $said। $_temp0';
  }

  @override
  String get averageDay => 'इक औसत दिन';

  @override
  String get macroShare =>
      'हर कार्ड उन्ना भरदा ऐ जिन्ना तुंदी ऊर्जा च उसदा हिस्सा ऐ।';

  @override
  String daysWithMeals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'दिन खाना दर्ज होआ',
      one: 'दिन खाना दर्ज होआ',
    );
    return '$_temp0';
  }

  @override
  String ofLastDays(int count) {
    return 'पिछले $count दिनें चा।';
  }

  @override
  String factInARow(int count) {
    return 'लगातार $count दिन दर्ज';
  }

  @override
  String get upToToday => 'अज्जै तगर';

  @override
  String get upToYesterday => 'कल्लै तगर';

  @override
  String factMost(String meal) {
    return 'सभनें कोला मती बारी दर्ज: $meal';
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
      other: '$count खाने',
      one: '$count खाना',
    );
    return '$_temp0';
  }

  @override
  String get trendsEmptyTitle => 'अपने हफ्ते गी जानो';

  @override
  String get lookBack => 'होर पिच्छें दिक्खो, जां कोई खाना दर्ज करो।';

  @override
  String get highestWord => 'सभनें कोला मती आह्‌ला दिन';

  @override
  String get logMeal => 'खाना दर्ज करो';

  @override
  String nothingInDays(int count) {
    return 'पिछले $count दिनें च किश नेईं';
  }

  @override
  String showDays(int count) {
    return '$count दिन दस्सो';
  }

  @override
  String get trendsFailed =>
      'तुंदे दिन लोड नेईं होए। तुंदी डायरी च कोई बदलाव नेईं होआ।';

  @override
  String get weightFailed => 'तुंदा भार लोड नेईं होआ।';

  @override
  String get weightFirst => 'अपना भार जोड़ो';

  @override
  String get weightFirstNote => 'दिक्खो जे समें कन्नै एह कियां बदलदा ऐ';

  @override
  String weightLess(String weight, String day) {
    return '$day कोला $weight घट्ट';
  }

  @override
  String weightMore(String weight, String day) {
    return '$day कोला $weight बद्ध';
  }

  @override
  String weightSame(String day) {
    return 'तकरीबन $day जिन्ना गै';
  }

  @override
  String get weightNow => 'अज्जै दा भार';

  @override
  String get weightChangeToday => 'अज्जै दा भार बदलो';

  @override
  String get weightSaved => 'भार सेव होई गेआ';

  @override
  String get weightDeleted => 'भार मटाई दित्ता';

  @override
  String weightDelete(String day) {
    return '$day दा भार मटाओ';
  }

  @override
  String weightWords(int count, String low, String high) {
    return 'तुंदे भारै दा लाइन चार्ट। $low थमां $high दे बश्कार $count एंट्रियां।';
  }

  @override
  String get goalNotSet => 'अजें रक्खेआ नेईं';

  @override
  String get goalIs => 'मेरा रोज दा टीचा, kcal च';

  @override
  String get goalExample => 'इक मसाल, रोज दी kcal च';

  @override
  String get goalExampleNote => 'थल्लै अपनी उमर, कद ते भार भरो।';

  @override
  String get goalExampleOwn => 'ओह नंबर भरो जेह्‌ड़ा तुस बरतना चांह्‌दे ओ।';

  @override
  String get goalOwnNote => 'एह नंबर तुसें आपूं चुनेआ ऐ।';

  @override
  String get goalSplit =>
      'इक संतुलत दिन: 20% ऊर्जा प्रोटीन थमां, 50% कार्ब्स थमां, 30% वसा थमां।';

  @override
  String get forAdults => 'कैलकुलेटर बालगें आस्तै ऐ';

  @override
  String get aboutMe => 'मेरे बारै';

  @override
  String get unitYears => 'साल';

  @override
  String get unitKcal => 'kcal रोज';

  @override
  String unitHeight(String feet, String inches) {
    return 'cm ($feet ft $inches in)';
  }

  @override
  String get typeYours => 'अपना नंबर इत्थै भरो।';

  @override
  String typeBetween(String min, String max) {
    return '$min थमां $max तगर दा नंबर बरतो।';
  }

  @override
  String get aimLose => 'घटाना';

  @override
  String get aimKeep => 'इन्ना गै';

  @override
  String get aimGain => 'बधाना';

  @override
  String goalSaved(String kcal) {
    return 'तुंदा टीचा रोज $kcal kcal ऐ';
  }

  @override
  String get removeGoal => 'टीचा हटाओ';

  @override
  String get goalRemoved => 'टीचा हटाई दित्ता';

  @override
  String get backupNote => 'अपनी डायरी फाइल च सेव करो, जां वापस आह्‌नो';

  @override
  String get backupSave => 'सेव करो';

  @override
  String get backupRestore => 'रिस्टोर करो';

  @override
  String get backupHolds => 'फाइल च ऐ';

  @override
  String get backupHoldsList => 'डायरी ते चीजां\nटीचा ते भार\nसैटिंग';

  @override
  String get backupLeavesOut => 'फाइल च नेईं';

  @override
  String get backupLeavesOutList => 'API कुंजियां\nAI हिस्ट्री';

  @override
  String get restoreIntro =>
      'बैकअप तुंदी डायरी च जुड़ी जंदा ऐ। किश बी मटाया नेईं जंदा।';

  @override
  String get restoreAdds => 'एह जुड़दा ऐ';

  @override
  String get restoreAddsList => 'खाने ते चीजां\nटीचे ते भार';

  @override
  String get restoreKeeps => 'एह बने रौंह्‌दे न';

  @override
  String get restoreKeepsList =>
      'तुंदे नमें खाने\nतुंदियां API कुंजियां\nतुंदियां फोटो';

  @override
  String get chooseBackup => 'फाइल चुनो';

  @override
  String get chooseOtherBackup => 'कोई होर फाइल चुनने आस्तै टैप करो';

  @override
  String get passphraseRepeat =>
      'इसी दूई बारी टाइप करो, जां जांचने आस्तै अक्खी पर टैप करो।';

  @override
  String passphraseHint(int count) {
    return '$count जां उस कोला मते अक्खर। इक निक्का वाक्य खरा रौंह्‌दा ऐ।';
  }

  @override
  String passphraseLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'होर $count अक्खर',
      one: 'होर $count अक्खर',
    );
    return '$_temp0';
  }

  @override
  String get passphraseGood => 'लम्माई ठीक ऐ। होर लम्मा मता सुरक्षत ऐ।';

  @override
  String get backupLocking => 'ताला ला दे आं';

  @override
  String get backupOpening => 'खोह्‌ला दे आं';

  @override
  String get backupIs => 'तुंदा बैकअप';

  @override
  String get backupSavedWord => 'सेव होई गेआ';

  @override
  String backupSavedNote(String file) {
    return '$file\nफाइल ते इसदा पासफ्रेज दो सुरक्षत थाह्‌रें पर रक्खो।';
  }

  @override
  String mealsRestored(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'खाने रिस्टोर होए',
      one: 'खाना रिस्टोर होआ',
    );
    return '$_temp0';
  }

  @override
  String get backupNothingNew =>
      'इस बैकअप दा हर खाना ते हर चीज तुंदी डायरी च पैह्‌लें गै ही।';

  @override
  String backupUpToDate(int foods) {
    String _temp0 = intl.Intl.pluralLogic(
      foods,
      locale: localeName,
      other: ', तुंदियें अपनियें $foods चीजें समेत',
      one: ', तुंदी अपनी $foods चीजा समेत',
      zero: '',
    );
    return 'तुंदी डायरी अपडेट ऐ$_temp0।';
  }

  @override
  String get aiSummariesOffline =>
      'जिसलै तुस लिखने आह्‌ला चुनदे ओ, उसलै शुरू होंदा ऐ';

  @override
  String get foodISeeMostNote => 'तुप्पने पर एह पकवान पैह्‌लें औंदे न।';

  @override
  String get aiActivityNote => 'हर रिक्वेस्ट, ते Sarvam AI आस्तै अंदाजन खर्चा';

  @override
  String get requestsSoFar => 'इस लिस्ट च AI रिक्वेस्टां';

  @override
  String get costSoFar => 'इनें रिक्वेस्टें दा अंदाजन खर्चा';

  @override
  String rupees(String amount) {
    return '₹$amount';
  }

  @override
  String get costNote =>
      'सिर्फ Sarvam, टैक्स थमां पैह्‌लें, इसदियें दिसंबर 2026 दियें कीमतें दे स्हाबें। असली खर्चा तुंदा Sarvam खाता दसदा ऐ।';

  @override
  String get showOlder => 'पुरानियां रिक्वेस्टां दस्सो';

  @override
  String get historyDeleted => 'हिस्ट्री मटाई दित्ती';

  @override
  String get historyFailed => 'लिस्ट पढ़ी नेईं जाई सकी।';

  @override
  String get sourcesIntro => 'नंबर कुत्थुआं औंदे न, ते किन्ने पक्के न।';

  @override
  String get barcodeFoundNote => 'लब्भी गेआ। मात्रा चुनने आस्तै टैप करो।';

  @override
  String goalMacros(String protein, String carbs, String fat) {
    return '$protein g प्रोटीन, $carbs g कार्ब्स, $fat g वसा';
  }

  @override
  String quickMatchAskTitle(int mb) {
    return '$mb MB डाउनलोड करने न?';
  }

  @override
  String get download => 'डाउनलोड करो';

  @override
  String get openingDiary => 'तुंदी डायरी खोह्‌ला दे आं';

  @override
  String get startFailedAgain =>
      'फोन बंद करियै चलाओ, फ्ही परतियै कोशश करो। तुंदी डायरी दी फाइल च कोई बदलाव नेईं होआ।';

  @override
  String get foodGone => 'एह चीज हून तुंदे फोनै पर नेईं ऐ।';

  @override
  String get goBack => 'पिच्छें जाओ';

  @override
  String get checkServerAndUse => 'सर्वर जांचो ते बरतो';

  @override
  String get checkingServer => 'सर्वर जांचा दे आं';

  @override
  String get serverKeyStored =>
      'सिर्फ जेकर तुंदा सर्वर मंगै। इस फोनै दी सुरक्षत स्टोरेज च रक्खी जंदी ऐ।';

  @override
  String get removeServer => 'एह सर्वर हटाओ';

  @override
  String get serverRemoved => 'सर्वर इस फोनै थमां हटाई दित्ता';

  @override
  String get adultConfirmed => 'तुंदी उमर 18 साल जां उस कोला मती ऐ';

  @override
  String consented(String provider) {
    return 'तुसें एह डेटा $provider गी भेजने दी मंजूरी दित्ती ऐ';
  }

  @override
  String get quickMatchDamaged => 'फाइल खराब आई। इसी परतियै डाउनलोड करो।';

  @override
  String quickMatchFull(int mb) {
    return 'इस फोनै पर जगह बड़ी घट्ट ऐ। $mb MB खाली करो, फ्ही जारी रक्खो।';
  }

  @override
  String get cancelDownload => 'डाउनलोड रद्द करो';

  @override
  String get restoreKeepsSettings => 'तुंदी सैटिंग';

  @override
  String get goalNotSaved => 'टीचा सेव नेईं होआ';

  @override
  String goalSavedWeight(String kcal, String weight) {
    return 'तुंदा टीचा रोज $kcal kcal ऐ। भार सेव होआ: $weight।';
  }

  @override
  String get todayWord => 'अज्ज';

  @override
  String barsOnly(String day) {
    return 'सिर्फ $day दर्ज ऐ';
  }

  @override
  String barsOneFull(String day) {
    return 'सिर्फ $day पूरा दिन ऐ';
  }

  @override
  String barsEnds(String high, String low) {
    return 'सभनें कोला मती $high, सभनें कोला घट्ट $low';
  }

  @override
  String get barsSame => 'हर पूरे दिन इक्कै जिन्नी';

  @override
  String barsMeals(int low, int high) {
    return 'रोज $low थमां $high खाने';
  }

  @override
  String barsMealsSame(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count खाने',
      one: '$count खाना',
    );
    return 'रोज $_temp0';
  }

  @override
  String get weightAboveZero => '0 g कोला मता भार भरो।';

  @override
  String get foodNotSaved => 'चीज सेव नेईं होई';

  @override
  String get searching => 'तुप्पा दे आं';

  @override
  String foodsFound(int count, String query) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count चीजां',
      one: '$count चीज',
    );
    return '“$query” आस्तै $_temp0';
  }

  @override
  String saveMealOpen(int count) {
    return 'खाना सेव करो, $count जांचने आस्तै बाकी';
  }

  @override
  String get deleteMeal => 'खाना मटाओ';

  @override
  String get savedMealEmpty => 'एह खाना खाली ऐ। कोई चीज जोड़ो जां इसी मटाओ।';

  @override
  String get whichMeal => 'एह केह्‌ड़े मौकै दा खाना ऐ?';

  @override
  String get micFailedTitle => 'माइक चालू नेईं होआ';

  @override
  String get micStarting => 'इक मिंट';

  @override
  String get micStartingNote => 'माइक चालू होआ दा ऐ';

  @override
  String get recordingLost =>
      'रिकार्डिंग बरती नेईं जाई सकी। परतियै कोशश करो, जां अपना खाना टाइप करो।';

  @override
  String get speakMore => 'बोलियै जोड़ो';

  @override
  String get openPhoneSettings => 'फोनै दी सैटिंग खोह्‌लो';

  @override
  String get noCamera => 'कैमरा बंद ऐ';

  @override
  String get cameraDenied =>
      'CaloLens गी कैमरा बरतने दी इजाजत नेईं ऐ। फोनै दी सैटिंग च इजाजत देओ, जां गैलरी थमां फोटो चुनो।';

  @override
  String get galleryClosed => 'गैलरी नेईं खुल्ली';

  @override
  String get galleryFailed => 'परतियै कोशश करो, जां फोटो लैओ।';

  @override
  String get photoStays =>
      'फोटो इस्सै फोनै पर पढ़ी जंदी ऐ। किश बी भेजेआ नेईं जंदा।';

  @override
  String get appFailed => 'ऐप च किश गड़बड़ होई गेई। परतियै कोशश करो।';

  @override
  String photoAsk(String provider) {
    return 'इसदी बजाए $provider कोला पुच्छो';
  }

  @override
  String dayEmpty(String day) {
    return '$day, किश दर्ज नेईं';
  }

  @override
  String dayKcal(String day, String kcal) {
    return '$day, $kcal kcal';
  }

  @override
  String dayKcalOf(String day, String kcal, String goal) {
    return '$day, $goal चा $kcal kcal';
  }

  @override
  String get whatDidYouEatYesterday => 'तुसें कल्ल केह खाद्धा?';

  @override
  String whatDidYouEatOn(String day) {
    return '$day गी तुसें केह खाद्धा?';
  }

  @override
  String foodChanged(String food) {
    return '$food गी बदली दित्ता';
  }

  @override
  String triedTimes(int count) {
    return '$count बारी कोशश कीती।';
  }

  @override
  String get serverNeedsKey => 'तुंदा सर्वर कुंजी मंगदा ऐ। उसी इत्थै भरो।';

  @override
  String get noServerHere =>
      'इस पते पर कोई AI सेवा नेईं ऐ। पता अक्सर /v1 पर मुक्कदा ऐ।';

  @override
  String setupNotSaved(String provider) {
    return '$provider चला दा ऐ, पर एह फोन तुंदा सैटअप सेव नेईं करी सकेआ। परतियै कोशश करो।';
  }

  @override
  String get aiNotOpened => 'तुंदी AI सैटिंग नेईं खुल्ली।';

  @override
  String get keyNotRemoved => 'कुंजी नेईं हटी।';

  @override
  String get serverNotRemoved => 'सर्वर नेईं हटेआ।';

  @override
  String get setupNotRestored => 'वापस नेईं आया। सैटअप परतियै करो।';

  @override
  String get backupSaveFailed =>
      'बैकअप सेव नेईं होआ। परतियै कोशश करो, जां कोई होर जगह चुनो।';

  @override
  String get backupReadFailed => 'फाइल पढ़ी नेईं जाई सकी। इसी परतियै चुनो।';

  @override
  String get backupRestoreFailed =>
      'बैकअप रिस्टोर नेईं होआ। किश बी नेईं बदलेआ गेआ। परतियै कोशश करो।';

  @override
  String get backupSaved => 'बैकअप सेव होई गेआ';

  @override
  String get backupNotSaved => 'बैकअप सेव नेईं होआ';

  @override
  String get backupRestored => 'बैकअप रिस्टोर होई गेआ';

  @override
  String get backupNotRestored => 'बैकअप रिस्टोर नेईं होआ';

  @override
  String get openAgain => 'खोह्‌लो';

  @override
  String get shortcutsFailed =>
      'तुंदियां मनपसंद ते हाल दियां चीजां लोड नेईं होइयां।';

  @override
  String foodsNotAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count चीजां नेईं जोड़ियां',
      one: '$count चीज नेईं जोड़ी',
    );
    return '$_temp0';
  }

  @override
  String get checkEstimate => 'अंदाजा जांचो';

  @override
  String withProtein(String protein) {
    return '$protein g प्रोटीन कन्नै';
  }

  @override
  String get mealChanged => 'खाना बदली दित्ता';

  @override
  String get micLeftTitle => 'रिकार्डिंग रुकी गेई';

  @override
  String get micLeft =>
      'जिसलै तुस ऐप छोड़दे ओ जां स्क्रीन बंद होंदी ऐ, तां रिकार्डिंग मुक्की जंदी ऐ। किश बी नेईं भेजेआ गेआ।';

  @override
  String get setupLeft => 'सैटअप सेव नेईं होआ';

  @override
  String get photosTitle => 'खाने दियां फोटो';

  @override
  String get photosNote => 'ओह सारे खाने जिंदी तुसें फोटो लैती';

  @override
  String get photosEmpty => 'अजें कोई फोटो नेईं';

  @override
  String get photosEmptyBody =>
      'फोटो कन्नै कोई खाना दर्ज करो, फ्ही तुस उसी इत्थै परतियै दिक्खी सकदे ओ।';

  @override
  String get photosOff => 'फोटो रक्खियां नेईं जंदियां';

  @override
  String get photosOffBody =>
      'इसी चालू करो, फ्ही तुंदे दर्ज कीते दे हर खाने दी फोटो इस्सै फोनै पर रौंह्‌दी ऐ।';

  @override
  String get photosFailed => 'तुंदियां फोटो पढ़ियां नेईं जाई सकियां।';

  @override
  String get photosWhere =>
      'तुंदियां फोटो सिर्फ इस फोनै पर न। बैकअप इ’नेंगी बी कन्नै लेई सकदा ऐ।';

  @override
  String get photosDeleteAll => 'सारियां फोटो मटाओ';

  @override
  String get photosDeleteAllTitle => 'खाने दियां सारियां फोटो मटानियां न?';

  @override
  String get photosDeleteAllBody =>
      'तुंदे खाने ते उंदी कैलोरी बनी रौंह्‌दी ऐ। फोटो वापस नेईं आह्‌नियां जाई सकदियां।';

  @override
  String get photosDeleted => 'सारियां फोटो मटाई दित्तियां';

  @override
  String get photosNotDeleted => 'फोटो नेईं मटियां। परतियै कोशश करो।';

  @override
  String get photoDelete => 'फोटो मटाओ';

  @override
  String get photoDeleted => 'फोटो मटाई दित्ती';

  @override
  String get photoNotDeleted => 'फोटो नेईं मटी। परतियै कोशश करो।';

  @override
  String get photoKept => 'फोटो सेव होई गेई';

  @override
  String get photoKeptNote => 'अपने खाने दियां सारियां फोटो दिक्खो';

  @override
  String get photoOpen => 'तुंदे खाने दी फोटो, इसी खोह्‌लो';

  @override
  String photoOf(int n, int count) {
    return 'फोटो $n, कुल $count';
  }

  @override
  String get engineTitle => 'इंजन';

  @override
  String get engineQuestion => 'कुन केह करदा ऐ?';

  @override
  String get engineIntro =>
      'CaloLens दा अपना कोई सर्वर नेईं ते अपना कोई AI नेईं। एह तुंदे खाते पर, तुंदियें चुनी दियें कंपनियें कन्नै चलदी ऐ, ते हर कम्म बक्खरी कंपनी गी जाई सकदा ऐ।';

  @override
  String get readAgain => 'पढ़ो ते मंजूरी देओ';

  @override
  String get setupTitle => 'तुंदियें कुंजियें आस्तै सुझाव';

  @override
  String get setupBest => 'सभनें कोला खरे नतीजे';

  @override
  String get setupLow => 'सभनें कोला घट्ट कीमत';

  @override
  String get setupOne => 'सिर्फ इक कंपनी';

  @override
  String get setupOneNote => 'सब किश उस्सै गी जंदा ऐ जिसी तुस चुनदे ओ';

  @override
  String setupOnly(String provider) {
    return 'सिर्फ $provider';
  }

  @override
  String get setupOwn => 'तुंदा अपना मेल';

  @override
  String setupAll(String provider) {
    return '$provider: सब किश।';
  }

  @override
  String setupAllBut(String provider, String jobs) {
    return '$provider: सब किश, सिर्फ एह नेईं: $jobs।';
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
    return '$first ते $last';
  }

  @override
  String get jobsTitle => 'हर कम्म';

  @override
  String get jobsUnderstand => 'खाने गी समझना';

  @override
  String get jobsDecide => 'स्हेई चीज ते मात्रा चुनना';

  @override
  String get jobsTell => 'तुसेंगी इसदे बारै दस्सना';

  @override
  String modelBy(String model, String provider) {
    return '$model, $provider';
  }

  @override
  String get keysTitle => 'तुंदियां कुंजियां';

  @override
  String get keyReady => 'कुंजी सेव ऐ';

  @override
  String get googleNote => 'फोटो, अवाज ते पढ़ियै सुनाना';

  @override
  String get googleData =>
      'Google दियां शर्तां आखदियां न जे एह सेवा पेशेवर जां कारोबारी बरतून आस्तै ऐ, आम ग्राहकें आस्तै नेईं, ते सिर्फ बालगें आस्तै ऐ। मुफ्त कुंजी कन्नै Google तुंदियां फोटो ते शब्द अपने प्रोडक्ट बेह्‌तर बनाने आस्तै बरती सकदा ऐ, ते लोक उनेंगी पढ़ी सकदे न। बिलिंग चालू होने पर ओह इयां नेईं करदा। यूरोपी आर्थिक क्षेत्र (EEA), स्विट्जरलैंड ते ब्रिटेन च बिलिंग जरूरी ऐ। मंजूरी देने कोला पैह्‌लें शर्तां पढ़ो।';

  @override
  String get readTerms => 'शर्तां पढ़ो';

  @override
  String get whichKey => 'मिगी केह्‌ड़ी कुंजी लैनी चाहिदी?';

  @override
  String get whichKeySarvam =>
      'इक कुंजी: Sarvam AI हर कम्म करदा ऐ ते भारती भाशाएं आस्तै बने दा ऐ। सिर्फ इस्सै कंपनी गी असें असली खानें कन्नै अजमाया ऐ।';

  @override
  String get whichKeyGoogle =>
      'इक कुंजी: Google बी हर कम्म करदा ऐ ते इसदा मुफ्त प्लान बी ऐ। मुफ्त कुंजी कन्नै Google तुंदी भेजी दी चीज बरती सकदा ऐ ते लोक उसी पढ़ी सकदे न।';

  @override
  String get whichKeyTwo =>
      'दो कुंजियां: Sarvam AI ते Google। Google फोटो दिखदा ऐ, Sarvam AI बाकी सब करदा ऐ।';

  @override
  String get whichKeyOthers =>
      'इत्थै OpenAI पढ़ियै नेईं सुनांदा, ते Anthropic च अवाज दा कोई बी कम्म नेईं होंदा। दोऐ Sarvam AI जां Google दे कन्नै सभनें कोला खरे चलदे न।';

  @override
  String get whichKeyHonest =>
      'एह सलाह उनें गल्लें थमां ऐ जेह्‌ड़ियां कंपनियां अपने माडलें बारै आखदियां न, ते Sarvam AI दी साढ़ी अपनी जांच थमां। असें एह तुलना नेईं कीती ऐ जे केह्‌ड़ी कंपनी फोटो बेह्‌तर पढ़दी ऐ।';

  @override
  String get howTitle => 'CaloLens कियां चलदी ऐ';

  @override
  String get howNote => 'फोटो थमां नंबर तगर, इक-इक कदम करियै';

  @override
  String get jobPhotoAbout =>
      'तुंदी फोटो दिखदा ऐ ते हर चीजा दा नां ते मात्रा दसदा ऐ।';

  @override
  String get jobTextAbout =>
      'तुंदी टाइप कीती दी जां बोली दी गल्ल पढ़दा ऐ ते चीजें दे नां दसदा ऐ। जेह्‌ड़ी चीज खाने दी सूची च नेईं ऐ, उसदा अंदाजा बी लांदा ऐ।';

  @override
  String get jobPhotoDecisionAbout =>
      'फोटो परतियै दिखदा ऐ ते निक्के सुआलें दे जवाब दिंदा ऐ। सूची दी केह्‌ड़ी चीज ऐ? किन्नी ऐ? किन्ना तेल ऐ? जिसलै एह पक्का नेईं होंदा, तां ऐप तुंदे कोला पुच्छदी ऐ।';

  @override
  String get jobTextDecisionAbout =>
      'तुंदे शब्द परतियै पढ़दा ऐ ते निक्के सुआलें दे जवाब दिंदा ऐ। सूची दी केह्‌ड़ी चीज ऐ? किन्ना तेल ऐ? जिसलै एह पक्का नेईं होंदा, तां ऐप तुंदे कोला पुच्छदी ऐ।';

  @override
  String get jobSummaryAbout =>
      'सेव कीते दे खाने बारै किश वाक्य लिखदा ऐ, सिर्फ तुंदे पक्के कीते दे नंबरें थमां।';

  @override
  String get jobSpeechAbout => 'तुंदी बोली दी गल्ल लिखदा ऐ।';

  @override
  String get jobVoiceAbout => 'तुसेंगी सार पढ़ियै सुनांदा ऐ।';

  @override
  String get jobPhotoOff => 'चीजां तुस चुनदे ओ, जां फटाफट पन्छान सुझांदी ऐ';

  @override
  String get jobTextOff => 'इस फोनै दे सादे नियम चीजां तुप्पदे न';

  @override
  String get jobDecisionOff =>
      'सादे नियम चुनदे न, ते ऐप तुंदे कोला मता पुच्छदी ऐ';

  @override
  String get jobSummaryOff => 'ऐप इक सादी लाइन लिखदी ऐ';

  @override
  String get jobSpeechOff => 'इसदी बजाए तुस टाइप करदे ओ';

  @override
  String get jobVoiceOff => 'पढ़ियै नेईं सुनाया जंदा';

  @override
  String jobIsOff(String job) {
    return '$job: बंद';
  }

  @override
  String jobNowBy(String job, String model) {
    return '$job: $model';
  }

  @override
  String get withoutAi => 'बिना AI दे';

  @override
  String get moreProviders => 'होर कंपनियां';

  @override
  String get addKey => 'अपनी कुंजी जोड़ो';

  @override
  String get addServer => 'इसदा पता जोड़ो';

  @override
  String get suggested => 'सुझाव';

  @override
  String get freeTier => 'मुफ्त प्लान';

  @override
  String get traitStrongest => 'सभनें कोला काबल, मट्ठा ते मैंह्‌गा';

  @override
  String get traitBalanced => 'खरा संतुलन';

  @override
  String get traitFast => 'तेज, घट्ट कीमत पर';

  @override
  String get traitDecides => 'चोन आस्तै बने दा, दसदा ऐ जे किन्ना पक्का ऐ';

  @override
  String get traitIndian => 'भारती भाशाएं आस्तै बने दा';

  @override
  String priceTokens(String input, String output) {
    return 'भेजना $input, जवाब $output';
  }

  @override
  String priceTokensIn(String input) {
    return 'भेजना $input, जवाब मुफ्त';
  }

  @override
  String priceMinute(String price) {
    return 'इक मिंट दे $price';
  }

  @override
  String priceCharacters(String price) {
    return '1,000 अक्खरें दे $price';
  }

  @override
  String get priceNote =>
      'दिसंबर 2026 दियां लिस्ट कीमतां, टैक्स थमां पैह्‌लें। अज्जै दी कीमत तुंदी AI कंपनी दे अपने सफे पर ऐ।';

  @override
  String get openaiNoVoice =>
      'OpenAI पढ़ियै सुनाने आह्‌ले अपने माडल 6 जनवरी 2027 गी बंद करा दा ऐ, इस करी CaloLens उनेंगी नेईं दिंदी।';

  @override
  String cannotDo(String provider) {
    return '$provider कोल इसदे आस्तै कोई माडल नेईं ऐ।';
  }

  @override
  String otherModelsOf(String provider) {
    return '$provider दे होर माडल';
  }

  @override
  String modelCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n माडल',
      one: '$n माडल',
    );
    return '$_temp0';
  }

  @override
  String get otherModelsNote =>
      'अज्ज तुंदी AI कंपनी दी लिस्ट च न। इनेंगी CaloLens कन्नै कुसै ने नेईं अजमाया।';

  @override
  String get loadingModels => 'अज्जै दे माडल तुप्पा दे आं';

  @override
  String get listNotLoaded =>
      'अज्जै दी लिस्ट लोड नेईं होई। एह ओह माडल न जिनेंगी एह वर्जन पन्छानदा ऐ।';

  @override
  String get serverNoList =>
      'इस सर्वरै ने अपने माडलें दी कोई लिस्ट नेईं दित्ती।';

  @override
  String get modelGone => 'हून AI कंपनी दी लिस्ट च नेईं ऐ। कोई होर चुनो।';

  @override
  String get modelNameServer => 'ठीक उऐ नां जेह्‌ड़ा तुंदा सर्वर बरतदा ऐ';

  @override
  String get useIt => 'बरतो';

  @override
  String get pickMainModel => 'केह्‌ड़ा माडल?';

  @override
  String get speakNotSet =>
      'अवाज गी लिखत च बदलने आह्‌ला अजें कोई नेईं ऐ। चुनो जे एह कुन करग।';

  @override
  String get placePhone => 'इस फोनै पर';

  @override
  String get placeProvider => 'AI कंपनी गी भेजेआ';

  @override
  String get placeYou => 'तुस';

  @override
  String get mapTable => 'खाने दी सूची';

  @override
  String get mapMaths => 'स्हाब';

  @override
  String get mapDiary => 'डायरी';

  @override
  String get mapPhoto => 'फोटो';

  @override
  String get mapVoice => 'अवाज';

  @override
  String get mapWordsIn => 'शब्द';

  @override
  String mapWords(String providers) {
    return 'इक तस्वीर। तुस फोनै गी फोटो, अपनी अवाज जां शब्द दिंदे ओ। खाने दी सूची, स्हाब ते डायरी फोनै पर न। फोन $providers कोला मदद मंगदा ऐ ते उसी शब्द वापस मिलदे न।';
  }

  @override
  String get mapWordsOffline =>
      'इक तस्वीर। तुस फोनै गी फोटो, अपनी अवाज जां शब्द दिंदे ओ। खाने दी सूची, स्हाब ते डायरी फोनै पर न। फोनै थमां किश बी बाह्‌र नेईं जंदा।';

  @override
  String get mapNote =>
      'फोटो, तुंदी अवाज जां शब्द बाह्‌र जंदे न। नां, चोन ते वाक्य वापस औंदे न। कैलोरी दा स्हाब फोन लांदा ऐ।';

  @override
  String get mapNoteOffline =>
      'इसलै फोनै थमां किश बी बाह्‌र नेईं जंदा। कुंजी होऐ तां इसदे थल्लै इक AI कंपनी होग।';

  @override
  String get howHeadline => 'AI चीज पन्छानदा ऐ। फोन गिनदा ऐ।';

  @override
  String get howIntro =>
      'प्लेट च केह ऐ, एह दिक्खने च AI खरा ऐ, पर उसदी कैलोरी दस्सने च माड़ा ऐ। इस करी CaloLens उस कोला नां ते चोन पुच्छदी ऐ, ते नंबर खाने दी सूची च दिखदी ऐ।';

  @override
  String get howSteps => 'इक खाना, इक-इक कदम करियै';

  @override
  String jobIs(String what, String who) {
    return '$what: $who';
  }

  @override
  String get how1 => 'तुस खाना दसदे ओ';

  @override
  String get how1Note => 'फोटो, अपनी अवाज जां किश शब्दें कन्नै।';

  @override
  String get how1Photo =>
      'फोन फोटो गी निक्का करदा ऐ ते उस थाह्‌रै दी जानकारी हटाई दिंदा ऐ जित्थै एह लैती गेई ही।';

  @override
  String get how1Voice =>
      'रिकार्डिंग मती कोला मती 30 सकिंट दी होंदी ऐ ते भेजने दे फौरन बाद फोनै थमां मटाई दित्ती जंदी ऐ।';

  @override
  String get how1Other =>
      'तुप्पने, बारकोड ते हाल दियें चीजें आस्तै AI दी कोई लोड़ नेईं।';

  @override
  String get how1Scan =>
      'पैकेट दी पोशण सूची फोनै पर गै पढ़ी जंदी ऐ। सेव करने कोला पैह्‌लें तुस नंबरें गी फोटो कन्नै मलाइयै दिखदे ओ।';

  @override
  String get how2 => 'चीजें गी नां मिलदे न';

  @override
  String get how2Note =>
      'AI खाने गी दिखदा ऐ ते आखदा ऐ, मसाल आस्तै, “दाल तड़का, 1 कौली”।';

  @override
  String get how2More =>
      'उसी फोटो जां शब्द मिलदे न, ते कन्नै एह बी जे दिनै दा केह्‌ड़ा खाना ऐ ते तुसें केह्‌ड़े इलाकें दा खाना चुनेआ ऐ। ओह नां, मात्रा ते बनाने दा तरीका दसदा ऐ।';

  @override
  String get how3 => 'फोन उनेंगी तुप्पदा ऐ';

  @override
  String get how3Note =>
      '13,000 कोला मतियें चीजें दी सूची च, जेह्‌ड़ी ऐप दा हिस्सा ऐ।';

  @override
  String get how3More =>
      'मतियां चीजां अमरीका दे खेतीबाड़ी विभाग दे खाने दे डेटा थमां औंदियां न। भारती पकवान साढ़ियां अपनियां रेसिपियां न, जिंदा स्हाब उस्सै डेटा थमां लाया गेआ ऐ ते जिनेंगी अजें तोलियै नेईं जांचेआ गेआ।';

  @override
  String get how3Names =>
      'पकवान केईं भारती भाशाएं च अपने नां कन्नै बी लब्भी जंदे न, ते बिना इंटरनेट दे।';

  @override
  String get how3Missing =>
      'जेकर कोई चीज सूची च नेईं ऐ, तां तुस AI कोला उसदा अंदाजा पुच्छी सकदे ओ। ऐसे नंबर पर हमेशा AI दा अंदाजा लिखे दा होंदा ऐ।';

  @override
  String get how4 => 'सभनें कोला स्हेई मेल चुनेआ जंदा ऐ';

  @override
  String get how4Note =>
      'एह दाल तड़का ऐ जां दाल मखनी? इक कौली जां दो? AI चुनदा ऐ।';

  @override
  String get how4More =>
      'ओह सिर्फ सूची दियें चीजें, मात्राएं ते तेलै दे चार स्तरें चा चुनी सकदा ऐ। हर चोन कन्नै ओह दसदा ऐ जे ओह किन्ना पक्का ऐ।';

  @override
  String get how4Judge =>
      'चोन आस्तै बने दे माडल असली संभावना दसदे न। कोई बी होर माडल सिर्फ अंदाजा लांदा ऐ जे ओह किन्ना पक्का ऐ, इस करी ऐप फ्ही तुंदे कोला मती बारी पुच्छदी ऐ।';

  @override
  String get how5 => 'बाकी जवाब तुस दिंदे ओ';

  @override
  String get how5Note =>
      'जे किश पक्का नेईं होंदा, ओह इक निक्का सुआल बनी जंदा ऐ।';

  @override
  String get how5More =>
      'सेव करने कोला पैह्‌लें तुस हर चीज ते हर मात्रा बदली सकदे ओ। जिसलै तगर तुस सेव नेईं करदे, किश बी सेव नेईं होंदा।';

  @override
  String get how6 => 'स्हाब फोन लांदा ऐ';

  @override
  String get how6Note =>
      'चीजा दे 100 g च जिन्नी कैलोरी होंदी ऐ, उसी भारै दे स्हाबें गिनेआ जंदा ऐ।';

  @override
  String get how6Hidden =>
      'तुसें नंबर लुकाए दे न, इस करी इत्थै कोई मसाल नेईं दस्सी जंदी।';

  @override
  String how6Sum(String portion, String food, String per100, String kcal) {
    return '$food, $portion: 100 g च $per100 kcal दे स्हाबें $kcal kcal बनदी ऐ।';
  }

  @override
  String get how6Oil =>
      'तेल ते घ्यो कन्नै सभनें कोला मता फर्क पौंदा ऐ, ते इनेंगी दिक्खना सभनें कोला औखा ऐ। उऐ दाल, इन्ने तेल कन्नै:';

  @override
  String get how7 => 'डायरी इसी सांभी रक्खदी ऐ';

  @override
  String get how7Note => 'इंक्रिप्ट कीता दा, ते सिर्फ इस फोनै पर।';

  @override
  String get how7More =>
      'कोई खाता नेईं ऐ ते कुतै होर कोई कापी नेईं ऐ। बैकअप इक फाइल ऐ जेह्‌ड़ी तुस बनांदे ओ।';

  @override
  String get how8 => 'तुसेंगी सार मिलदा ऐ';

  @override
  String get how8Note =>
      'तुंदी भाशा च किश वाक्य, ते उनेंगी पढ़ने आस्तै इक अवाज।';

  @override
  String get how8More =>
      'उसी सिर्फ ओह नंबर मिलदे न जेह्‌ड़े तुसें पक्के कीते। जिसलै उसदी लिखत च कोई होर नंबर जां होर भाशा होंदी ऐ, तां ऐप उसी सुट्टी दिंदी ऐ ते आपूं इक सादी लाइन लिखदी ऐ।';

  @override
  String get howLeaves => 'फोनै थमां केह बाह्‌र जंदा ऐ';

  @override
  String get leavesPhoto => 'खाने दी फोटो';

  @override
  String get leavesVoice => 'तुंदी अवाज';

  @override
  String get leavesWords => 'तुंदे शब्द';

  @override
  String get leavesNumbers => 'सार आस्तै, इक खाने दे नंबर ते तुंदा टीचा';

  @override
  String get leavesNobody => 'इत्थै गै रौंह्‌दा ऐ';

  @override
  String get howLimits => 'एह केह नेईं करी सकदी';

  @override
  String get howLimit1 =>
      'फोटो तेल, खंड जां थल्लै दी चीज नेईं दसदी। इस्सै करी ऐप पुच्छदी ऐ।';

  @override
  String get howLimit2 =>
      'घरै दा पकवान कदें बी ठीक सूची आह्‌ले जनेहा नेईं होंदा। चीजा गी इक बारी तोलो ते अपनी चीज बनाइयै सेव करो, तां नंबर मते नेड़ै होङन।';

  @override
  String get howLimit3 =>
      'AI चीजा दा गलत नां दस्सी सकदा ऐ ते फ्ही बी पक्का लग्गी सकदा ऐ। सेव करने कोला पैह्‌लें नां दिक्खी लैओ।';

  @override
  String sureWords(int share) {
    return '$share फीसदी तगर पक्का होने पर ऐप तुंदे कोला पुच्छदी ऐ। उस थमां उप्पर ऐप आपूं चुनदी ऐ, ते तुस फ्ही बी उसी बदली सकदे ओ।';
  }

  @override
  String sureBelow(int share) {
    return '$share% कोला घट्ट पक्का: तुंदे कोला पुच्छेआ जंदा ऐ';
  }

  @override
  String sureAbove(int share) {
    return '$share% जां मता: तुंदे आस्तै चुनेआ जंदा ऐ';
  }

  @override
  String get priceNoteTokens =>
      '“भेजना” ते “जवाब” दी कीमत दस लक्ख टोकनें आस्तै ऐ। टोकन शब्दें जां फोटो दे टुकड़े होंदे न।';

  @override
  String get appLanguage => 'ऐप दी भाशा';

  @override
  String get languageAuto => 'फोनै आह्‌ली भाशा';

  @override
  String get languageBeta => 'बीटा';

  @override
  String get languageChanges =>
      'तुंदी चोन कन्नै ऐप दी लिखत, साढ़े भारती पकवानें दे नां ते खाने दा सार बदलदे न। दूइयें चीजें दे नां अंगरेजी च गै रौंह्‌दे न।';

  @override
  String languageSummaryStays(String language) {
    return 'सार $language च गै रौंह्‌दे न। एह अजें इस भाशा च नेईं मिलदे।';
  }

  @override
  String get languageByAi =>
      'एह अनुवाद AI ने लिखे न, ते अजें कुसै ऐसे माह्‌नू ने इनेंगी नेईं जांचेआ जिसदी एह मां-बोली होऐ। जिंदे पर बीटा लिखे दा ऐ, उंदे च शायद मतियां गलतियां न।';

  @override
  String get languageReport => 'गलती दस्सो';

  @override
  String dishName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'roti': 'रुट्टी (चपाती)',
      'ghee_roti': 'घ्यो आह्‌ली रुट्टी',
      'paratha': 'सादा परौंठा',
      'aloo_paratha': 'आलू दा परौंठा',
      'naan': 'नान',
      'poori': 'पूरी',
      'jeera_rice': 'जीरा राइस',
      'veg_pulao': 'वेज पुलाव',
      'chicken_biryani': 'चिकन बिरयानी',
      'veg_biryani': 'वेज बिरयानी',
      'khichdi': 'मूंगी दी दाली दी खिचड़ी',
      'dal_tadka': 'दाल तड़का',
      'dal_makhani': 'दाल मखनी',
      'rajma': 'राजमा मसाला',
      'chole': 'छोले (चना मसाला)',
      'kadhi': 'कढ़ी',
      'palak_paneer': 'पालक पनीर',
      'paneer_butter_masala': 'पनीर बटर मसाला',
      'matar_paneer': 'मटर पनीर',
      'aloo_gobi': 'आलू गोभी',
      'aloo_sabzi': 'आलू दी सब्जी',
      'bhindi_masala': 'भिंडी मसाला',
      'baingan_bharta': 'बैंगन दा भर्ता',
      'chicken_curry': 'चिकन करी',
      'butter_chicken': 'बटर चिकन',
      'tandoori_chicken': 'तंदूरी चिकन',
      'mutton_curry': 'मटन करी',
      'raita': 'खीरे दा रायता',
      'chicken_65': 'चिकन 65',
      'poha': 'पोहा',
      'samosa': 'समोसा',
      'pakora': 'गंढे दे पकौड़े',
      'parippu_vada': 'परिप्पु वड़ा (दाल वड़ा)',
      'dhokla': 'ढोकला',
      'besan_chilla': 'बेसन दा चिल्ला',
      'pav_bhaji': 'पाव भाजी (सिर्फ भाजी)',
      'masala_omelette': 'मसाला आमलेट',
      'gulab_jamun': 'गुलाब जामुन',
      'kheer': 'चौलें दी खीर',
      'gajar_halwa': 'गाजरें दा हलवा',
      'sooji_halwa': 'सूजी दा हलवा',
      'besan_ladoo': 'बेसन दे लड्डू',
      'masala_chai_sugar': 'दुद्धै आह्‌ली चाह्, खंड कन्नै',
      'masala_chai_plain': 'दुद्धै आह्‌ली चाह्, बिना खंड',
      'sweet_lassi': 'मिट्ठी लस्सी',
      'buttermilk': 'नमकीन छाछ',
      'idli': 'इडली',
      'dosa': 'सादा डोसा',
      'masala_dosa': 'मसाला डोसा',
      'uttapam': 'गंढे आह्‌ला उत्तपम',
      'medu_vada': 'मेदु वड़ा',
      'upma': 'सूजी दा उपमा',
      'ven_pongal': 'वेन पोंगल',
      'sambar': 'सांबर',
      'rasam': 'रसम',
      'coconut_chutney': 'नारियल दी चटनी',
      'lemon_rice': 'लेमन राइस',
      'curd_rice': 'देहीं चौल',
      'puttu': 'पुट्टु',
      'kadala_curry': 'कडला करी (काले चने)',
      'appam': 'अप्पम',
      'idiyappam': 'इडियप्पम',
      'vegetable_stew': 'केरल वेज स्टू',
      'avial': 'अवियल',
      'cabbage_thoran': 'बंदगोभी दा थोरन',
      'beans_thoran': 'बीन्स दा थोरन',
      'kerala_parotta': 'केरल परोटा',
      'kerala_fish_curry': 'केरल मच्छी करी',
      'fish_fry': 'तली दी मच्छी',
      'beef_ularthiyathu': 'केरल बीफ फ्राई',
      'egg_curry': 'अंडा करी',
      'pazham_pori': 'पझम पोरी (केले दे पकौड़े)',
      'banana_chips': 'केरल केले दे चिप्स',
      'semiya_payasam': 'सेमिया पायसम',
      'filter_coffee_sugar': 'फिल्टर काफी, खंड कन्नै',
      'filter_coffee_plain': 'फिल्टर काफी, बिना खंड',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get changeAmount => 'मात्रा बदलो';

  @override
  String get activityWalks => 'थोह्‌ड़ा पैदल चलना जां हल्की खेढ';

  @override
  String get activityFeet =>
      'मता चिर खड़ोते जां चलदे रौह्‌ना, जां ज्यादातर दिन खेढना';

  @override
  String get activityJob => 'मेह्‌नत आह्‌ला कम्म जां सख्त खेढ';

  @override
  String get activityHardest => 'मेह्‌नत आह्‌ला कम्म ते सख्त खेढ';

  @override
  String get activityNote => 'इस च वेट ट्रेनिंग नेईं गिनो। उसदा सुआल अग्गें ऐ।';

  @override
  String get weightTraining => 'वेट ट्रेनिंग';

  @override
  String get trainingAge => 'मेरी ट्रेनिंग गी किन्ना चिर होआ';

  @override
  String get trainingUnder2 => '2 साल कोला घट्ट';

  @override
  String get training2to5 => '2 थमां 5 साल';

  @override
  String get trainingOver5 => '5 साल कोला मता';

  @override
  String get aimLoseFat => 'चर्बी घटाना';

  @override
  String get aimBoth => 'दोऐ';

  @override
  String get aimMuscle => 'मसल बनाना';

  @override
  String get aimBothNote =>
      'भार उन्ना गै, पर चर्बी घट्ट ते मसल मते। एह उनें लोकें आस्तै सभनें कोला खरा कम्म करदा ऐ जेह्‌ड़े अजें शुरू करा दे न जां जिंदे शरीरै च चर्बी मती ऐ।';

  @override
  String get paceGentle => 'मट्ठी';

  @override
  String get paceSteady => 'दरम्यानी';

  @override
  String get paceFast => 'तेज';

  @override
  String loseAbout(String weight, String percent) {
    return 'हफ्ते च तकरीबन $weight घट्ट, जिन्नी ऊर्जा तुस शायद खर्च करदे ओ उस कोला $percent% घट्ट ऊर्जा कन्नै।';
  }

  @override
  String gainAbout(String weight, String percent) {
    return 'हफ्ते च तकरीबन $weight बद्ध, जिन्नी ऊर्जा तुस शायद खर्च करदे ओ उस कोला $percent% मती ऊर्जा कन्नै।';
  }

  @override
  String get gainFastNote =>
      'इक निक्के अध्ययन थमां इशारा मिलदा ऐ जे मती तेजी कन्नै भार बधाने पर ज्यादातर चर्बी गै बधदी ऐ। मते लोकें आस्तै मट्ठी रफ्तार काफी ऐ।';

  @override
  String get bodyFat => 'शरीरै दी चर्बी';

  @override
  String bodyFatEstimated(String percent) {
    return 'तकरीबन $percent%, अंदाजे कन्नै';
  }

  @override
  String bodyFatTape(String percent) {
    return 'तकरीबन $percent%, इंची टेप कन्नै';
  }

  @override
  String bodyFatOwn(String percent) {
    return '$percent%, तुंदा नंबर';
  }

  @override
  String bodyFatDrawn(String percent) {
    return 'तकरीबन $percent%, खाके थमां';
  }

  @override
  String get fromEstimate => 'अंदाजा';

  @override
  String get fromTape => 'इंची टेप';

  @override
  String get fromDrawing => 'खाका';

  @override
  String get bodyFatWhy =>
      'टीचे च प्रोटीन दा स्हाब तुंदे उस भारै थमां लाया जंदा ऐ जिस च चर्बी शामल नेईं ऐ।';

  @override
  String get bodyFatEstimateNote =>
      'तुंदे कद, भार, उमर ते लिंग थमां स्हाब लाया। एह फार्मूला यूरोप दे लोकें दे आंकड़ें थमां बनेआ हा ते भारती लोकें आस्तै अक्सर मता घट्ट दसदा ऐ। इंची टेप बेह्‌तर ऐ।';

  @override
  String get tapeHelp =>
      'गर्दन: घंडी (गले दे उभार) दे ठीक थल्लै। लक्क: पुरुष नाभि पर, महिलां सभनें कोला पतले थाह्‌रै पर। कूल्हे: सभनें कोला चौड़े थाह्‌रै पर। टेप गी सपाट रक्खो, पर कस्सो नेईं।';

  @override
  String get tapeWrong =>
      'एह नंबर आपस च मेल नेईं खंदे। कृपा करियै इक बारी होर नापो।';

  @override
  String get bodyFatOwnNote =>
      'कुसै स्कैन जां भार तोलने आह्‌ली मशीन थमां। घरै दियें मशीनें च केईं फीसदी अंकें दा फर्क होई सकदा ऐ।';

  @override
  String get drawingNote =>
      'ओह खाका चुनो जेह्‌ड़ा तुंदे कन्नै सभनें कोला मता मिलदा ऐ। एह सिर्फ इक मुट्टा अंदाजा ऐ।';

  @override
  String bodyDrawing(String percent) {
    return 'तकरीबन $percent% चर्बी आह्‌ले शरीरै दा खाका';
  }

  @override
  String useBodyFat(String percent) {
    return '$percent% बरतो';
  }

  @override
  String get waist => 'लक्क';

  @override
  String get neck => 'गर्दन';

  @override
  String get hips => 'कूल्हे';

  @override
  String get unitPercent => 'फीसदी';

  @override
  String get editMacros => 'प्रोटीन, कार्ब्स, वसा';

  @override
  String macroPart(String percent, String grams, String unit) {
    return 'ऊर्जा दा $percent%\nहर $unit पर $grams g';
  }

  @override
  String macroPartShort(String percent) {
    return 'ऊर्जा दा $percent%';
  }

  @override
  String energyStays(String kcal) {
    return 'दिनै दा कुल जोड़ $kcal kcal गै रौंह्‌दा ऐ। इक मात्रा बदलने पर दूई उसदे स्हाबें बदली जंदी ऐ।';
  }

  @override
  String get backToSuggested => 'सुझाव पर वापस जाओ';

  @override
  String get noteProteinLow =>
      'ज्यादातर बालगें गी जिन्ने प्रोटीन दी लोड़ होंदी ऐ, एह उस कोला घट्ट ऐ।';

  @override
  String get noteProteinHigh =>
      'ज्यादातर लोकें गी इस कोला मते प्रोटीन दा कोई होर फायदा नेईं होंदा।';

  @override
  String get noteFatLow =>
      'जिसलै 20% कोला घट्ट ऊर्जा वसा थमां मिलदी ऐ, तां शरीरै च जरूरी वसा ते विटामिनें दी कमी होई सकदी ऐ।';

  @override
  String get noteFatHigh =>
      'इन्नी वसा कन्नै कार्ब्स आस्तै घट्ट जगह बचदी ऐ, जदके ट्रेनिंग ते रोज दे कम्म कार्ब्स कन्नै गै चलदे न।';

  @override
  String get goalTapMacro => 'कुसै मात्रा गी बदलने आस्तै उस पर टैप करो।';

  @override
  String get goalLifterProtein =>
      'प्रोटीन मता ऐ, कीजे तुस वेट ट्रेनिंग करदे ओ। कुसै मात्रा गी बदलने आस्तै उस पर टैप करो।';

  @override
  String get goalOwnMacros =>
      'एह मात्रां तुसें बदलियां न। कुसै गी परतियै बदलने आस्तै उस पर टैप करो।';

  @override
  String get goalAskDoctor =>
      'जेकर तुसेंगी गुर्दे दी बमारी जां शूगर (डायबिटीज) ऐ, तां मता प्रोटीन खाने जां कार्ब्स बदलने कोला पैह्‌लें डाक्टरै कोला पुच्छो।';

  @override
  String get warnLean =>
      'तुंदे शरीरै च चर्बी पैह्‌लें गै घट्ट ऐ। इसी होर घटाने कन्नै मसल ते सेहत दा नकसान होई सकदा ऐ।';

  @override
  String get moreCarbs => 'ट्रेनिंग आह्‌लै दिन मते कार्ब्स';

  @override
  String moreCarbsNote(String training, String rest) {
    return 'ट्रेनिंग आह्‌लै दिन $training kcal, बाकी दिन $rest kcal';
  }

  @override
  String get trainingDaysName => 'ट्रेनिंग दे दिन';

  @override
  String get unitAWeek => 'हफ्ते च';

  @override
  String get workout => 'वर्कआउट';

  @override
  String workoutGoOn(String name) {
    return 'जारी रक्खो: $name';
  }

  @override
  String workoutToday(String name) {
    return 'अज्ज: $name';
  }

  @override
  String setsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n सैट',
      one: '$n सैट',
    );
    return '$_temp0';
  }

  @override
  String minutesShort(String n) {
    return '$n मिंट';
  }

  @override
  String get workoutRunning => 'चला दा ऐ';

  @override
  String get startWorkout => 'शुरू करो';

  @override
  String get continueWorkout => 'जारी रक्खो';

  @override
  String get finishWorkout => 'वर्कआउट पूरा करो';

  @override
  String get repeatLast => 'पिछला वर्कआउट दुहराओ';

  @override
  String get emptyWorkout => 'खाली वर्कआउट';

  @override
  String get emptyWorkoutNote => 'कन्नै-कन्नै कसरतां चुनदे जाओ';

  @override
  String get nextWorkout => 'तुंदे प्लान च अगला';

  @override
  String get otherWorkouts => 'जां कोई होर';

  @override
  String get plans => 'प्लान';

  @override
  String get plansNote =>
      'कुसै प्लान पर चलने आस्तै उस पर टैप करो। तुस हर प्लान बदली सकदे ओ।';

  @override
  String get planFullBody => 'फुल बाडी';

  @override
  String get planFullBodyNote =>
      'हफ्ते च 3 दिन, जिम च। नमें लोकें आस्तै खरी शुरुआत।';

  @override
  String get planUpperLower => 'अपर ते लोअर बाडी';

  @override
  String get planUpperLowerNote =>
      'हफ्ते च 4 दिन, जिम च। उंदे आस्तै जेह्‌ड़े किश म्हीने ट्रेनिंग करी चुके दे न।';

  @override
  String get planPushPull => 'पुश, पुल, लेग्स';

  @override
  String get planPushPullNote =>
      'हफ्ते च 6 दिन, जिम च। उंदे आस्तै जिंदे कोल तजर्बा ते समां ऐ।';

  @override
  String get planHome => 'घरै च';

  @override
  String get planHomeNote =>
      'हफ्ते च 3 दिन, बस अपना शरीर, इक पिट्ठू बैग ते इक कुर्सी।';

  @override
  String get ownPlan => 'मेरा अपना प्लान';

  @override
  String get ownPlanNote => 'हर कसरत आपूं चुनो';

  @override
  String get sessionUpper => 'अपर बाडी';

  @override
  String get sessionLower => 'लोअर बाडी';

  @override
  String get sessionPush => 'पुश डे';

  @override
  String get sessionPull => 'पुल डे';

  @override
  String get sessionLegs => 'लेग डे';

  @override
  String planFollowed(String name) {
    return 'हून तुंदा प्लान: $name';
  }

  @override
  String get planStopped => 'हून तुस कुसै प्लान पर नेईं ओ';

  @override
  String get planDeleted => 'प्लान मटाई दित्ता';

  @override
  String get deletePlan => 'प्लान मटाओ';

  @override
  String get copyPlan => 'प्लान कापी करो';

  @override
  String copyName(String name) {
    return '$name (कापी)';
  }

  @override
  String editPlan(String name) {
    return '$name गी बदलो';
  }

  @override
  String get planName => 'नां';

  @override
  String get workoutName => 'नां';

  @override
  String get addWorkout => 'वर्कआउट जोड़ो';

  @override
  String get removeWorkout => 'एह वर्कआउट हटाओ';

  @override
  String get workoutRemoved => 'वर्कआउट हटाई दित्ता';

  @override
  String get addExercise => 'कसरत जोड़ो';

  @override
  String get exercises => 'कसरतां';

  @override
  String get searchExercise => 'कसरत तुप्पो';

  @override
  String get noEquipment => 'बिना समान दे';

  @override
  String ownExercise(String name) {
    return '“$name” जोड़ो';
  }

  @override
  String get ownExerciseNote => 'तुंदी अपनी कसरत दे तौरै पर';

  @override
  String get ownExerciseMuscle => 'एह कुस मसल आस्तै ऐ?';

  @override
  String get ownExerciseKind => 'इस च केह लिखना ऐ?';

  @override
  String get kindLoad => 'भार';

  @override
  String get kindBody => 'किन्नी बारी';

  @override
  String get kindHold => 'सकिंट';

  @override
  String get kindCardio => 'मिंट';

  @override
  String get muscleChest => 'छाती';

  @override
  String get muscleBack => 'पिट्ठ';

  @override
  String get muscleShoulders => 'मूंढे';

  @override
  String get muscleBiceps => 'बाइसेप्स';

  @override
  String get muscleTriceps => 'ट्राइसेप्स';

  @override
  String get muscleQuads => 'जंघै दा अगला हिस्सा';

  @override
  String get muscleHamstrings => 'जंघै दा पिछला हिस्सा';

  @override
  String get muscleGlutes => 'कूल्हे';

  @override
  String get muscleCalves => 'पिंडलियां';

  @override
  String get muscleCore => 'पेट-लक्क';

  @override
  String get muscleCardio => 'कार्डियो';

  @override
  String muscleAlso(String main, String others) {
    return '$main, इंदी मदद कन्नै: $others';
  }

  @override
  String repsShort(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n बारी',
      one: '$n बारी',
    );
    return '$_temp0';
  }

  @override
  String secondsShort(String n) {
    return '$n सकिंट';
  }

  @override
  String extraWeightShort(String weight) {
    return '+$weight';
  }

  @override
  String get extraWeight => 'एक्स्ट्रा भार';

  @override
  String setNumber(String n) {
    return 'सैट $n';
  }

  @override
  String rangeReps(String low, String high) {
    return '$low थमां $high बारी';
  }

  @override
  String rangeSeconds(String low, String high) {
    return '$low थमां $high सकिंट';
  }

  @override
  String rangeMinutes(String low, String high) {
    return '$low थमां $high मिंट';
  }

  @override
  String get heavierNote =>
      'पिछली बारी तुसें हर सैट पूरा कीता, जिन्नी बारी करना हा उन्नी बारी। अज्ज भार थोह्‌ड़ा मता ऐ।';

  @override
  String get addSet => 'सैट जोड़ो';

  @override
  String get deleteSet => 'एह सैट मटाओ';

  @override
  String get setDeleted => 'सैट मटाई दित्ता';

  @override
  String exerciseRemoved(String name) {
    return '$name गी हटाई दित्ता';
  }

  @override
  String removeExercise(String name) {
    return '$name हटाओ';
  }

  @override
  String setDone(String n, String name, String amount) {
    return '$name दा सैट $n, $amount';
  }

  @override
  String changeSet(String n, String name) {
    return '$name दा सैट $n बदलो';
  }

  @override
  String workoutSaved(String sets) {
    return 'वर्कआउट सेव होआ: $sets';
  }

  @override
  String get workoutNothing => 'कोई सैट नेईं होआ, इस करी किश सेव नेईं कीता';

  @override
  String get workoutDeleted => 'वर्कआउट मटाई दित्ता';

  @override
  String get deleteWorkout => 'वर्कआउट मटाओ';

  @override
  String get workoutNotInGoal =>
      'ट्रेनिंग च खर्च होई दी ऊर्जा तुंदे खाने दी मात्रा च नेईं जोड़ी जंदी। तुंदे ट्रेनिंग दे दिन रोज दे टीचे दे स्हाब च गिने जंदे न।';

  @override
  String get workoutCare =>
      'कुतै पीड़ होऐ तां रुकी जाओ। जेकर तुसेंगी कोई बमारी जां चोट ऐ, जां तुस गर्भवती ओ, तां शुरू करने कोला पैह्‌लें डाक्टरै कोला पुच्छो।';

  @override
  String get workoutNoExercises => 'पैह्‌ली कसरत जोड़ो';

  @override
  String get sets => 'सैट';

  @override
  String get least => 'घट्टोघट्ट';

  @override
  String get most => 'मता कोला मता';

  @override
  String get workoutFailed => 'तुंदे वर्कआउट लोड नेईं होए।';

  @override
  String get workoutGone => 'एह वर्कआउट हून इत्थै नेईं ऐ।';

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
  String get setsPerWeek => 'हफ्ते च हर मसल दे सैट';

  @override
  String setsRangeNote(String low, String high) {
    return 'दोऐ लाइनां $low थमां $high सैट दी रेंज दसदियां न, जेह्‌ड़ी तुंदे आस्तै खरी मात्रा ऐ। जेह्‌ड़ा मसल सिर्फ मदद करदा ऐ, उसदे सैट अद्धे गिने जंदे न।';
  }

  @override
  String muscleSets(String muscle, String sets) {
    return '$muscle: हफ्ते च $sets सैट';
  }

  @override
  String get progress => 'तरक्की';

  @override
  String progressLoad(String unit) {
    return 'इक बारी च चुकेआ जाई सकने आह्‌ला सभनें कोला मता भार, अंदाजा, $unit च';
  }

  @override
  String get progressReps => 'इक सैट च सभनें कोला मती बारी';

  @override
  String get progressSeconds => 'सभनें कोला लम्मा सैट, सकिंटें च';

  @override
  String get progressMinutes => 'सभनें कोला लम्मा सैशन, मिंटें च';

  @override
  String get progressSoon =>
      'इस कसरत आह्‌ले दूए वर्कआउट दे बाद लाइन शुरू होंदी ऐ।';

  @override
  String get chooseExercise => 'कसरत';

  @override
  String progressWords(String n, String low, String high) {
    return '$n वर्कआउट, $low थमां $high तगर';
  }

  @override
  String get weightMissing => 'भार भरो';

  @override
  String get checkIn => 'तरक्की दी जांच';

  @override
  String checkInFrom(String day) {
    return 'तुंदी तरक्की दी अगली जांच दा दिन: $day।';
  }

  @override
  String checkInNeeds(String days, String first, String second) {
    return 'हर दो हफ्तें बाद CaloLens जांची सकदी ऐ जे तुंदा टीचा कम्म करा दा ऐ जां नेईं। इसदे आस्तै पिछले 14 दिनें चा 10 दिनें दे खाने (इसलै $days) ते हर हफ्ते 4 दिन बडलै दा तुंदा भार (इसलै $first ते $second) दर्ज होना चाहिदा।';
  }

  @override
  String get checkInKeep => 'इयां गै जारी रक्खो';

  @override
  String get checkInLess => 'थोह्‌ड़ा घट्ट खाओ';

  @override
  String get checkInMore => 'थोह्‌ड़ा मता खाओ';

  @override
  String get checkInMove => 'थोह्‌ड़ा होर चलो-फिरो';

  @override
  String get checkInMeet => 'पैह्‌लें टीचे दे नेड़ै आओ';

  @override
  String get checkInNumbers => 'तुंदे पिछले दो हफ्ते';

  @override
  String checkInDown(String weight) {
    return 'इक हफ्ते च तुंदा औसत भार $weight घटेआ।';
  }

  @override
  String checkInUp(String weight) {
    return 'इक हफ्ते च तुंदा औसत भार $weight बधेआ।';
  }

  @override
  String get checkInSame => 'तुंदा औसत भार उन्ना गै रेहा।';

  @override
  String checkInWaist(String length) {
    return 'तुंदा लक्क $length घट्ट होआ ऐ।';
  }

  @override
  String get checkInWhyKeep =>
      'एह तुंदे टीचे कन्नै मेल खंदा ऐ, इस करी किश बी बदलने दी लोड़ नेईं।';

  @override
  String get checkInWhyStuck =>
      'तुसें अपना टीचा पूरा कीता, पर उस कन्नै भार नेईं दे बरोबर घटा दा ऐ। प्रोटीन उन्ना गै रौह्‌ग, कार्ब्स ते वसा थोह्‌ड़े घट्ट होङन।';

  @override
  String get checkInWhyGain =>
      'मसल जिन्नी तेजी कन्नै बधी सकदे न, एह उस कोला मता तेज ऐ। प्रोटीन उन्ना गै रौह्‌ग, कार्ब्स ते वसा थोह्‌ड़े घट्ट होङन।';

  @override
  String get checkInWhyKeepLess =>
      'तुस अपना भार तकरीबन इन्ना गै रक्खना चांह्‌दे ओ। प्रोटीन उन्ना गै रौह्‌ग, कार्ब्स ते वसा थोह्‌ड़े घट्ट होङन।';

  @override
  String get checkInWhyFast =>
      'एह इन्नी तेजी कन्नै होआ दा ऐ जे मसल बी घटी सकदे न। थोह्‌ड़ा मता खाना उनेंगी बचाई रक्खने च मदद करदा ऐ।';

  @override
  String get checkInWhySlow =>
      'मते मसल बनाने आस्तै एह रफ्तार बड़ी मट्ठी ऐ। थोह्‌ड़ा मता खाने कन्नै मदद मिलदी ऐ।';

  @override
  String get checkInWhyMove =>
      'तुंदा टीचा पैह्‌लें गै सभनें कोला घट्ट सुरक्षत मात्रा पर ऐ। रोज तकरीबन 2,000 कदम मते चलियै दिक्खो, जां हफ्ते च दो बारी 30 मिंट दी सौखी सैर करो।';

  @override
  String checkInWhyMeet(String eaten, String goal) {
    return 'तुसें रोज $eaten kcal खाद्धी, ते तुंदा टीचा $goal ऐ। टीचा बदलने कोला पैह्‌लें दो हफ्ते उसदे होर नेड़ै औने दी कोशश करो।';
  }

  @override
  String get checkInAverage => 'औसत भार';

  @override
  String checkInWeights(String before, String after) {
    return '$before, फ्ही $after';
  }

  @override
  String get checkInEaten => 'तुसें रोज खाद्धी';

  @override
  String get checkInUses => 'तुंदा शरीर रोज खर्च करदा ऐ, तकरीबन';

  @override
  String checkInSet(String kcal) {
    return 'टीचा $kcal kcal करो';
  }

  @override
  String get checkInStay => 'मेरा टीचा इऐ रक्खो';

  @override
  String get checkInNote =>
      'जे किश तुसें दर्ज कीता, उस थमां इस्सै फोनै पर स्हाब लाया। एह इक अंदाजा ऐ, डाक्टरी सलाह नेईं।';

  @override
  String get waistAdd => 'अपने लक्कै दा नाप जोड़ो';

  @override
  String get waistNote =>
      'पुरुष नाभि पर, महिलां सभनें कोला पतले थाह्‌रै पर। बडलै, म्हीने च इक जां दो बारी।';

  @override
  String waistSaved(String length) {
    return 'लक्कै दा नाप सेव होआ: $length';
  }

  @override
  String waistOn(String length, String day) {
    return '$length, $day';
  }

  @override
  String learnedKcal(String kcal) {
    return 'इस च रोज दी ओह $kcal kcal शामल ऐ जेह्‌ड़ी तुंदी तरक्की दी जांच थमां पता लग्गी।';
  }

  @override
  String get guides => 'गाइड';

  @override
  String get guide => 'गाइड';

  @override
  String get guidesIntro =>
      'खाने-पीने ते ट्रेनिंग बारै निक्के लेख, उनें अध्ययनें कन्नै जिंदे पर एह टिके दे न।';

  @override
  String guideMinutes(String n) {
    return 'पढ़ने च $n मिंट';
  }

  @override
  String get guideStudies => 'इसदे पिच्छें दे अध्ययन';

  @override
  String get guideNext => 'अगला';

  @override
  String get guideBoth => 'चर्बी घटाओ ते मसल बनाओ';

  @override
  String get guideCalories => 'कैलोरी कियां कम्म करदी ऐ';

  @override
  String get guideProtein => 'भारती खाने थमां प्रोटीन';

  @override
  String get guideCarbsFat => 'कार्ब्स ते वसा';

  @override
  String get guideAround => 'वर्कआउट दे आसै-पासै दा खाना';

  @override
  String get guideTraining => 'ट्रेनिंग कियां करो';

  @override
  String get guideCardio => 'कार्डियो ते कदम';

  @override
  String get guideSleep => 'नींदर ते तनाव';

  @override
  String get guideSupplements => 'सप्लीमेंट';

  @override
  String get guideProgress => 'तरक्की गी नापना';

  @override
  String get guidesNote => 'खाना-पीना, ट्रेनिंग, नींदर ते होर मता किश';

  @override
  String get foodPictures => 'चीजें दियां फोटो डाउनलोड करो';

  @override
  String get foodPicturesNote =>
      'निक्कियां फोटो किट्ठियां औंदियां न, इस करी कुसै गी पता नेईं लगदा जे तुस केह खंदे ओ। जिसलै तुस कोई चीज खोह्‌लदे ओ, उसलै बड्डी फोटो लोड होंदी ऐ।';

  @override
  String pictureBy(String author, String licence) {
    return 'फोटो: $author, $licence';
  }

  @override
  String get pictureCredits => 'फोटो कुन्न खिच्चियां';

  @override
  String get pictureCreditsIntro =>
      'एह फोटो Wikimedia Commons दे वालंटियरें थमां औंदियां न। इनेंगी निक्का कीता गेदा ऐ, ते किश फोटो कट्टी दियां न। लाइसेंस दिक्खने आस्तै कुसै फोटो पर टैप करो।';

  @override
  String get leavesFood => 'तुस कुस चीजा दी फोटो खोह्‌लदे ओ';

  @override
  String get foodDatabase => 'खाने दा डेटाबेस';

  @override
  String get foodDatabaseNote => 'हर चीज, उसदे नंबर ते उसदी फोटो';

  @override
  String get allFoods => 'सब चीजां';

  @override
  String foodCount(int count, String shown) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$shown चीजां',
      one: '$count चीज',
    );
    return '$_temp0';
  }

  @override
  String get foodSources => 'सरोत';

  @override
  String get foodSourcesNote =>
      'जेकर दो सरोतें च इक्कै चीज होऐ, तां तुप्पने पर उस सरोत दी चीज दस्सी जंदी ऐ जेह्‌ड़ा लिस्ट च उप्पर ऐ। तुंदे दर्ज कीते दे खाने जियां न तियां गै रौंह्‌दे न।';

  @override
  String get yourFoods => 'तुंदियां चीजां';

  @override
  String get yourFoodsNote => 'म्हेशा चालू, म्हेशा पैह्‌लें';

  @override
  String get indianDishes => 'भारती पकवान';

  @override
  String get packagedFoods => 'पैकेट आह्‌ली चीजां';

  @override
  String get sourceUsdaLong => 'USDA दा खाने दा डेटा';

  @override
  String moveUp(String name) {
    return '$name: उप्पर करो';
  }

  @override
  String moveDown(String name) {
    return '$name: थल्लै करो';
  }

  @override
  String get pictures => 'फोटो';

  @override
  String get picturesAll => 'सब फोटो इस फोनै पर रक्खो';

  @override
  String picturesAllNote(String mb) {
    return '$mb MB, Wi-Fi पर सभनें कोला खरा। नमियां फोटो अपने आप औंदियां रौंह्‌दियां न।';
  }

  @override
  String picturesComing(String here, String total) {
    return '$total चा $here आई गेइयां';
  }

  @override
  String picturesHere(String total, String mb) {
    return 'सब $total आई गेइयां, $mb MB';
  }

  @override
  String get picturesStopped =>
      'डाउनलोड रुकी गेआ। अपना इंटरनेट जांचो, फ्ही परतियै कोशश करो।';

  @override
  String get picturesLook => 'नमियां फोटो तुप्पो';

  @override
  String get picturesFresh => 'नमियां फोटो आई गेइयां';

  @override
  String get picturesSame => 'तुंदे कोल सभनें कोला नमियां फोटो न';

  @override
  String get picturesFailed => 'फोटो लोड नेईं होइयां। अपना इंटरनेट जांचो।';

  @override
  String get picturesDelete => 'बड्डियां फोटो मटाओ';

  @override
  String get picturesDeleted => 'बड्डियां फोटो मटाई दित्तियां';

  @override
  String get nutrientsShown => 'दस्सने आह्‌ले पोशक तत्व';

  @override
  String get nutrientsShownNote =>
      'प्रोटीन, कार्ब्स ते वसा दे अलावा। मतियें चीजें आस्तै इंदे चा किश दा डेटा नेईं ऐ।';

  @override
  String get sugar => 'खंड';

  @override
  String get satFat => 'संतृप्त वसा';

  @override
  String get sodium => 'सोडियम';

  @override
  String get filter => 'फिल्टर';

  @override
  String get filterAll => 'सब';

  @override
  String get filterEdited => 'सुधारी दियां';

  @override
  String get filterHidden => 'लुकाई दियां';

  @override
  String filtersOn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count फिल्टर',
      one: '$count फिल्टर',
    );
    return '$_temp0';
  }

  @override
  String get filterClear => 'फिल्टर हटाओ';

  @override
  String filterShow(int count, String shown) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$shown चीजां दस्सो',
      one: '$count चीज दस्सो',
      zero: 'कोई चीज नेईं',
    );
    return '$_temp0';
  }

  @override
  String get foodKind => 'चीजा दी किस्म';

  @override
  String get foodSource => 'सरोत';

  @override
  String get foodOrder => 'तरतीब';

  @override
  String get orderName => 'नां';

  @override
  String get orderKcal => 'सभनें कोला मती कैलोरी';

  @override
  String get orderProtein => 'सभनें कोला मता प्रोटीन';

  @override
  String get kindFlatbread => 'रुट्टी ते डोसा';

  @override
  String get kindBread => 'ब्रेड';

  @override
  String get kindGrain => 'चौल ते अनाज';

  @override
  String get kindCurry => 'दाल ते करी';

  @override
  String get kindMeat => 'मास';

  @override
  String get kindFish => 'मच्छी';

  @override
  String get kindEgg => 'अंडा';

  @override
  String get kindDairy => 'दुद्ध ते देहीं';

  @override
  String get kindVegetable => 'सब्जियां';

  @override
  String get kindFruit => 'फल';

  @override
  String get kindNut => 'मेवे ते बीज';

  @override
  String get kindSweet => 'मठेआई';

  @override
  String get kindSnack => 'स्नैक्स';

  @override
  String get kindFastFood => 'फास्ट फूड';

  @override
  String get kindHotDrink => 'चाह् ते काफी';

  @override
  String get kindDrink => 'ठंडे पेय';

  @override
  String get kindFat => 'तेल ते घ्यो';

  @override
  String get kindOther => 'होर';

  @override
  String get noFoodsHere => 'इत्थै किश नेईं ऐ';

  @override
  String get noFoodsYours =>
      'जेह्‌ड़ियां चीजां तुस आपूं जोड़दे ओ, ओह इत्थै रौंह्‌दियां न।';

  @override
  String get noFoodsEdited =>
      'कोई बी चीज खोह्‌लो, ते उसदे नंबर, नां जां फोटो बदलने आस्तै “चीज सुधारो” पर टैप करो।';

  @override
  String get noFoodsFavourites =>
      'कुसै चीजा दे तारे पर टैप करो, फ्ही ओह इत्थै लब्भग।';

  @override
  String get noFoodsHidden =>
      'जेह्‌ड़ियां चीजां तुस लुकांदे ओ, ओह हर लिस्ट ते तुप्पने थमां हटी जंदियां न, ते इत्थै रौंह्‌दियां न।';

  @override
  String get noFoodsFilter =>
      'कोई चीज मेल नेईं खंदी। घट्ट फिल्टर जां कोई होर शब्द अजमाओ।';

  @override
  String get noData => 'डेटा नेईं';

  @override
  String get hideFood => 'लुकाओ';

  @override
  String get unhideFood => 'परतियै दस्सो';

  @override
  String get foodHidden => 'लुकाई दित्ती। दर्ज कीते दे खाने रौंह्‌दे न।';

  @override
  String get foodShown => 'चीज वापस आई गेई';

  @override
  String get addToMeal => 'खाने च जोड़ो';

  @override
  String get backToOriginal => 'असली रूप वापस लैओ';

  @override
  String get originalBack => 'असली रूप वापस आई गेआ';

  @override
  String get similarFood => 'इस्सै जनेही होर चीज';

  @override
  String updateOldMeals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count पुराने खानें च बक्खरे नंबर न।',
      one: '$count पुराने खाने च बक्खरे नंबर न।',
    );
    return '$_temp0';
  }

  @override
  String get updateOldMealsYes => 'अपडेट करो';

  @override
  String oldMealsUpdated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count खाने अपडेट होए',
      one: '$count खाना अपडेट होआ',
    );
    return '$_temp0';
  }

  @override
  String get picture => 'फोटो';

  @override
  String get pictureTake => 'फोटो लैओ';

  @override
  String get pictureChoose => 'ऐप थमां चुनो';

  @override
  String get pictureNone => 'कोई फोटो नेईं';

  @override
  String get pictureUsual => 'आम फोटो';

  @override
  String get pictureYours => 'तुंदी फोटो';

  @override
  String get searchPictures => 'फोटो तुप्पो';

  @override
  String get searchPackaged => 'पैकेट आह्‌ली चीजां आनलाइन तुप्पो';

  @override
  String get searchPackagedNote =>
      'सिर्फ एह शब्द Open Food Facts गी भेजेआ जंदा ऐ';

  @override
  String packagedNone(String query) {
    return 'Open Food Facts च “$query” आस्तै पूरी जानकारी आह्‌ली कोई चीज नेईं ऐ।';
  }

  @override
  String get packagedBusy =>
      'Open Food Facts पर इसलै बड़े मते लोक तुप्पा दे न। इक मिंट बाद परतियै कोशश करो।';

  @override
  String get ukBody =>
      'मतियां चीजां McCance and Widdowson’s Composition of Foods थमां औंदियां न, जिसी ब्रिटेन दी सरकार ने छापेआ ऐ। इस च सार्वजनिक खेत्तर दी जानकारी ऐ, जिसदा लाइसेंस Open Government Licence v3.0 दे तैह्‌त दित्ता गेदा ऐ। ब्रिटेन इस ऐप दी सफारश नेईं करदा। इसदे कार्ब्स च फाइबर शामल नेईं ऐ, USDA दे कार्ब्स च शामल ऐ।';

  @override
  String howToDo(String name) {
    return '$name किʼयां करना';
  }

  @override
  String figureOf(String name, String muscles) {
    return '$name दी तस्वीर। $muscles।';
  }

  @override
  String get worksMost => 'सारें शा मता कम्म';

  @override
  String get helps => 'मदद';

  @override
  String get youNeed => 'केह् चाहिदा';

  @override
  String get gearDumbbell => 'डंबल';

  @override
  String get gearBarbell => 'बारबेल';

  @override
  String get gearMachine => 'मशीन जां केबल';

  @override
  String get stopFigure => 'हरकत रोको';

  @override
  String get playFigure => 'हरकत दस्सो';

  @override
  String get figureStart => 'शुरूआत';

  @override
  String get figureEnd => 'अंत';

  @override
  String get tipsUnchecked =>
      'तस्वीर ते सुझाऽ CaloLens ने बनाए न। अजें कुसै ट्रेनर ने इंदी जांच नेईं कीती ऐ।';

  @override
  String get tipsInEnglish => 'सुझाऽ अजें सिर्फ अंगरेजी ते हिंदी च न।';

  @override
  String get logScan => 'स्कैन';

  @override
  String get scanTitle => 'पैकेट स्कैन करो';

  @override
  String get scanPoint => 'बारकोड जां पोशण सूची';

  @override
  String get scanPointTable => 'कैमरा पोशण सूची पासै करो';

  @override
  String get scanReading => 'सूची पढ़ी जा करदी ऐ, फोन नेईं ल्हाओ';

  @override
  String get scanReadingPhoto => 'फोटो पढ़ी जा करदी ऐ';

  @override
  String get scanReadTable => 'इसदे बदलै सूची पढ़ो';

  @override
  String get scanNowTable => 'हून पोशण सूची';

  @override
  String get scanNotFound =>
      'Open Food Facts च एह बारकोड अजें नेईं ऐ। कैमरा पोशण सूची पासै करो। फ्ही एह चीज तुंदियें चीजें च रौह्‌ग ते परतियै कम्म औग।';

  @override
  String get scanNoValues =>
      'Open Food Facts च एह चीज ऐ, पर इसदे पोशण दे नंबर हैन नेईं जां गलत न। कैमरा पैकेट दी पोशण सूची पासै करो।';

  @override
  String get scanTableOffline =>
      'जां कैमरा पोशण सूची पासै करो। एह बिना इंटरनेट दे बी चलदा ऐ।';

  @override
  String get scanType => 'नंबर टाइप करो';

  @override
  String get scanUnclear => 'सूची पढ़नी औखी ऐ';

  @override
  String get scanUnclearTip => 'फोन नेड़ै ते सिद्धा रक्खो, चमक थमां बचाइयै।';

  @override
  String scanMissing(String names) {
    return 'नेईं लब्भा: $names।';
  }

  @override
  String get scanNoTable => 'पोशण सूची नेईं लब्भी';

  @override
  String get scanNoTableTip =>
      'फोटो च पूरी सूची होनी चाहिदी, अंगरेजी च ते साफ।';

  @override
  String scanReadWith(String provider) {
    return '$provider थमां पढ़ाओ';
  }

  @override
  String scanAsking(String provider) {
    return '$provider सूची पढ़ा करदा ऐ';
  }

  @override
  String get scanTableRead => 'सूची पढ़ी लैती गेई';

  @override
  String get scanNumber => 'जां बारकोड टाइप करो';

  @override
  String get scanAgain => 'परतियै स्कैन करो';

  @override
  String get scanTableOpen => 'नंबर जांचने आस्तै टैप करो।';

  @override
  String get scanPrivacy =>
      'सूचियां इस्सै फोनै पर पढ़ियां जंदियां न। सिर्फ बारकोड दा नंबर Open Food Facts गी भेजेआ जंदा ऐ। उसदी जानकारी वालंटियर दिंदे न, इस करी इसी लेबल कन्नै मलाइयै जांचो।';

  @override
  String get scanRowNote => 'पोशण सूची थमां एह फार्म भरदा ऐ';

  @override
  String get labelPhoto => 'पोशण सूची';

  @override
  String get labelPhotoOpen => 'पोशण सूची दी फोटो, खोह्‌लो';

  @override
  String get labelCompare => 'नंबरें गी फोटो कन्नै मलाइयै दिक्खो।';

  @override
  String labelDoubts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'फोटो कन्नै मलाइयै दिक्खो। $count नंबर जांचने न।',
      one: 'फोटो कन्नै मलाइयै दिक्खो। 1 नंबर जांचना ऐ।',
    );
    return '$_temp0';
  }

  @override
  String get labelCheck => 'जांचो';

  @override
  String get labelNotRead => 'पढ़ेआ नेईं गेआ। टाइप करो।';

  @override
  String get hundredMl => '100 ml';

  @override
  String get frontPhoto => 'पैकेट दे सामनै आह्‌ले पासे दी फोटो';

  @override
  String get frontNoName =>
      'नां पढ़ेआ नेईं जाई सकेआ। एह फोटो हून इस चीजा दी फोटो ऐ।';

  @override
  String get units => 'नाप दी इकाई';

  @override
  String get unitsMetric => 'मीट्रिक';

  @override
  String get unitsUs => 'अमरीकी';

  @override
  String get lockBackup => 'पासफ्रेज कन्नै ताला लाओ';

  @override
  String get lockBackupOn =>
      'जिसी पासफ्रेज पता होऐ, फाइल सिर्फ ओह् गै खोह्‌ल्ली सकदा ऐ।';

  @override
  String get lockBackupOff => 'जिसदे कोल फाइल होऐ, ओह् इसी पढ़ी सकदा ऐ।';

  @override
  String get backupPhotos => 'खाने दियां फोटो जोड़ो';

  @override
  String backupPhotosNote(int count, String size) {
    return '$count फोटो, लगभग $size';
  }

  @override
  String get backupNoPhotos => 'अजें खाने दी कोई फोटो नेईं रक्खी दी';

  @override
  String get backupSaving => 'सेव करा दे आं';

  @override
  String backupSavedOpen(String file) {
    return '$file\nइसी सुरक्षत थाह्‌रै पर रक्खो। जिसदे कोल एह् होऐ, ओह् इसी पढ़ी सकदा ऐ।';
  }

  @override
  String photosRestored(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count फोटो परतियै अपने खाने कन्नै आई गेइयां।',
      one: '1 फोटो परतियै अपने खाने कन्नै आई गेई।',
    );
    return '$_temp0';
  }

  @override
  String get startSkip => 'छोड़ो';

  @override
  String get startNext => 'अग्गें';

  @override
  String get startNotNow => 'अजें नेईं';

  @override
  String get startLater => 'बाद च';

  @override
  String startPageOf(int n, int all) {
    return '$all चा सफा $n';
  }

  @override
  String get startSkipped =>
      'तुंदे जवाब सांभी लैते गेदे न। सैटिंग थमां कदें बी अग्गें बधी सकदे ओ।';

  @override
  String get typeNumber => 'लिखने आस्तै टैप करो';

  @override
  String get startHello => 'नमस्ते।';

  @override
  String get startHelloNote =>
      'अस त्रै बिंदियां आं ते साढ़े किश सुआल न। हर जवाब बाद च बदलेआ जाई सकदा ऐ।';

  @override
  String get startHaveBackup => 'मेरे कोल बैकअप ऐ';

  @override
  String get startPlate => 'तुंदी थाली च केह् ऐ?';

  @override
  String get startPlateNote =>
      'किश चीजें पर टैप करो। चाह् बी गिनी जंदी ऐ। माफ करेओ।';

  @override
  String startPlateAdd(String food, String kcal) {
    return 'थाली च रक्खो: $food, $kcal kcal';
  }

  @override
  String get startPlateOff => 'आखरी चीज हटाओ';

  @override
  String get startAte => 'में सच्चें एह् खादा';

  @override
  String get startPlaying => 'बस खेढ ही';

  @override
  String get startAteSaved => 'एह् तुंदी डायरी च ऐ।';

  @override
  String get startKitchen => 'कुस रसोई च घर जनेहा बझोंदा ऐ?';

  @override
  String get startKitchenNote =>
      'एह्दे कन्नै तुंदा खाना पन्छानने च मदद मिलदी ऐ। बाकी सब बी खाओ।';

  @override
  String get startBothKitchens => 'दोऐ';

  @override
  String get startAge => 'तुंदी उमर किन्नी ऐ?';

  @override
  String get startAgeNote => 'केक सिर्फ सजावट आस्तै ऐ।';

  @override
  String get startYoung =>
      'कैलोरी कैलकुलेटर सिर्फ बालगें आस्तै ऐ, इस करियै अस ओह् सुआल छोड़ी दिन्ने आं। बाकी सब तुंदे आस्तै बी ऐ।';

  @override
  String get startHeight => 'तुंदा कद किन्ना ऐ?';

  @override
  String get startHeightNote => 'हर पल होर उच्चा।';

  @override
  String get startWeight => 'तुंदा भार किन्ना ऐ?';

  @override
  String get startWeightNote => 'शुरुआत आस्तै इक नंबर, बस इन्ना गै।';

  @override
  String get startFat => 'ते शरीरै दी चर्बी?';

  @override
  String get startFatNote =>
      'इक अंदाजा गै काफी ऐ। एह्दे कन्नै स्हेई प्रोटीन तै करने च मदद मिलदी ऐ।';

  @override
  String get startFatEstimate => 'अंदाजा लाई देओ';

  @override
  String get startFatChoose => 'चुनो जां नापो';

  @override
  String get startMove => 'तुस किन्ना चलदे-फिरदे ओ?';

  @override
  String get startTraining => 'क्या तुस वेट ट्रेनिंग करदे ओ?';

  @override
  String get startTrainingNote => 'सब्जी दे थैले नेईं गिने जंदे। फिलहाल।';

  @override
  String startTrainingDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'हफ्ते च $days दिन',
      zero: 'फिलहाल नेईं',
    );
    return '$_temp0';
  }

  @override
  String get startPlan => 'वर्कआउट प्लान चाहिदा ऐ?';

  @override
  String get startPlanNote => 'एह् दसदा ऐ जे कुस दिन केह् करना ऐ।';

  @override
  String get startPlanFits => 'तुंदे दिनें दे मताबक';

  @override
  String get startPlanTake => 'एह् प्लान अपनाओ';

  @override
  String get startNoPlan => 'कोई प्लान नेईं';

  @override
  String get startAim => 'तुस केह् चांह्दे ओ?';

  @override
  String get startOwnNumber => 'मिगी अपनी कैलोरी पता ऐ';

  @override
  String get startCalculate => 'मेरे आस्तै स्हाब करो';

  @override
  String get startOwnNote => 'तुस आम दिन च किन्नी कैलोरी खानी चांह्दे ओ?';

  @override
  String get startGoal => 'तुंदा दिन इक नंबर च';

  @override
  String get startApp => 'इसगी अपना बनाओ';

  @override
  String get startAppNote => 'त्रै स्विच, हर बिंदी आस्तै इक।';

  @override
  String get startLock => 'बैकअप फाइलें गी ताला लाओ';

  @override
  String get startAi => 'बोलो जां फोटो खिच्चो';

  @override
  String get startAiNote =>
      'इक वाक्य जां फोटो थमां खाना लिखेआ जंदा ऐ। एह्दे आस्तै कुसै AI सेवा दी कुंजी चाहिदी ऐ। उसगी सिर्फ ओह् गै मिलदा ऐ जेह्ड़ा तुस भेजदे ओ।';

  @override
  String get startAiConnect => 'जोड़ो';

  @override
  String startAiConnected(String name) {
    return '$name जुड़ी गेआ ऐ।';
  }

  @override
  String get startReady => 'सब त्यार।';

  @override
  String get startReadyNote => 'बिंदियां हून थोड़ा सौङन। तुस शुरू करो।';

  @override
  String get startNoGoal => 'अजें कोई टीचा नेईं ऐ। एह् सैटिंग च मिलग।';

  @override
  String get startAgain => 'शुरुआत परतियै चलाओ';

  @override
  String get startAgainNote =>
      'तुंदे जवाब भरोचे दे मिलङन ते लिखे दा खाना सांभेआ रौह्ग।';

  @override
  String get logHoldTip =>
      'सुझाऽ: “दर्ज करो” गी दबाई रक्खो ते औंगल उप्पर लेई जाओ, तौले चुनी सकदे ओ।';

  @override
  String get notifications => 'सूचनां';

  @override
  String get notificationsOff => 'सब बंद';

  @override
  String get notificationsNote => 'खाना, वर्कआउट, भार ते बैकअप';

  @override
  String get notificationsIntro =>
      'रिमाइंडर इस्सै फोनै पर बनदे न। इंदे च एह कदें नजर नेईं औंदा जे तुसें केह खाद्धा जां तुंदा भार किन्ना ऐ।';

  @override
  String get remindMeals => 'खाना दर्ज नेईं होने पर';

  @override
  String get remindMealsNote => 'सिर्फ तां, जेकर ओह खाना अजें खाली होऐ';

  @override
  String remindAt(String time) {
    return '$time पर';
  }

  @override
  String remindUsual(String time) {
    return '$time पर, तुंदे रोज दे समें दे बाद';
  }

  @override
  String get remindNever => 'तुस एह खाना दर्ज नेईं करदे';

  @override
  String get remindFollow => 'मेरे रोज दे समें पर रक्खो';

  @override
  String get remindWorkout => 'वर्कआउट दे दिन';

  @override
  String get remindWorkoutNote => 'तुंदे प्लान दे दिनें च';

  @override
  String get remindNoPlan => 'कोई प्लान चुनने पर शुरू होग';

  @override
  String get remindRest => 'अराम दा समां पूरा होने पर';

  @override
  String get remindRestNote =>
      'दो सैटें दे बश्कार संकेत, स्क्रीन बंद होने पर बी';

  @override
  String get remindRestOpen =>
      'सिर्फ तां, जिसलै ऐप खुल्ली दी होऐ। स्क्रीन बंद होने पर बी संकेत आस्तै फोनै च ठीक समें पर सूचना देने दी इजाजत चाहिदी ऐ।';

  @override
  String get remindAllow => 'इजाजत देओ';

  @override
  String get remindWeight => 'हफ्ते च इक बारी भार';

  @override
  String get remindWeightNote =>
      'सिर्फ तां, जेकर तुसें 7 दिनें थमां भार नेईं तोलेआ होऐ';

  @override
  String get remindCheckIn => 'हर दो हफ्तें बाद तरक्की दी जांच';

  @override
  String get remindCheckInNote => 'सिर्फ तां, जेकर खाने ते भार काफी दर्ज होन';

  @override
  String get remindBackup => 'म्हीने च इक बारी बैकअप';

  @override
  String get remindBackupNote =>
      'सिर्फ तां, जेकर पिछले बैकअप दे बाद नमें खाने दर्ज होए होन';

  @override
  String get remindBlocked =>
      'तुंदा फोन CaloLens दियां सूचनां नेईं दसदा। फोनै दी सैटिंग च इंदी इजाजत देओ।';

  @override
  String get remindTest => 'टैस्ट सूचना भेजो';

  @override
  String get remindTestTitle => 'एह इक टैस्ट ऐ';

  @override
  String get remindTestBody => 'तुंदे रिमाइंडर इयां गै नजर औङन।';

  @override
  String get remindMissing => 'कोई रिमाइंडर नेईं आया?';

  @override
  String get remindMissingBody =>
      'किश फोन बैटरी बचाने आस्तै रिमाइंडर रोकी लैंदे न। फोनै दी सैटिंग खोह्‌लो, CaloLens चुनो, ते उसी अपने आप शुरू होने ते बैटरी दी रोक बगैर चलने दी इजाजत देओ। रिमाइंडर इक घैंटे तगर चिरें बी आई सकदा ऐ।';

  @override
  String get noticeMealBody => 'तुसें केह खाद्धा? बोलियै दस्सो, जां फोटो लैओ।';

  @override
  String get noticeWorkout => 'वर्कआउट दा दिन';

  @override
  String noticeWorkoutBody(String name) {
    return 'अगला: $name';
  }

  @override
  String get noticeRest => 'अराम दा समां पूरा होआ';

  @override
  String get noticeRestBody => 'हून अगले सैट दा समां ऐ';

  @override
  String get noticeWeight => 'भार तोलने दा समां';

  @override
  String get noticeWeightBody =>
      'हफ्ते च इक बारी काफी ऐ। असली गल्ल रुझान दी ऐ।';

  @override
  String get noticeCheckIn => 'दो हफ्ते पूरे होए';

  @override
  String get noticeCheckInBody => 'दिक्खो जे तुंदा टीचा कनेहा चला दा ऐ।';

  @override
  String get noticeBackup => 'बैकअप सेव करो';

  @override
  String get noticeBackupBody => 'तुंदी डायरी सिर्फ इस फोनै पर ऐ।';

  @override
  String get startRemind => 'मिगी खाना दर्ज करने दा चेता कराओ';

  @override
  String restLeft(String time) {
    return 'अराम: $time';
  }

  @override
  String restOver(String time) {
    return 'अराम $time पैह्‌लें पूरा होआ';
  }

  @override
  String restLength(String time) {
    return '$time दा अराम। बदलने आस्तै टैप करो।';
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
  String get startNew => 'क्या कैलोरी गिनना तुंदे आस्तै नमां ऐ?';

  @override
  String get startNewYes => 'हां, मिगी समझाओ';

  @override
  String get startNewYesNote => '5 निक्के सफे';

  @override
  String get startNewNo => 'में पैह्‌लें कैलोरी गिनी ऐ';

  @override
  String get startNewNoNote => 'सिर्फ एह जे खाना कियां दर्ज करना ऐ';

  @override
  String get startEnergy => 'कैलोरी केह होंदी ऐ?';

  @override
  String get startEnergyNote =>
      'थोह्‌ड़ी जनेही ऊर्जा। एह खाने थमां मिलदी ऐ ते तुंदा शरीर इसी बरतदा ऐ, सौंदे मौकै बी। ऐप इसी kcal लिखदी ऐ।';

  @override
  String get startEnergySame =>
      'इक चमच तेल च तकरीबन उन्नी गै ऊर्जा होंदी ऐ जिन्नी इंदे चा कुसै इक च:';

  @override
  String get startBalance => 'घट्ट, उन्ना गै जां मता खाओ तां?';

  @override
  String get startBalanceNote =>
      'तुंदा शरीर जिन्नी ऊर्जा खर्च करदा ऐ, उसदे मकाबले।';

  @override
  String get startLess => 'घट्ट';

  @override
  String get startSame => 'उन्ना गै';

  @override
  String get startMore => 'मता';

  @override
  String get startLessNote =>
      'हफ्ते बीतने कन्नै तुंदा भार बल्लें बल्लें घटदा ऐ।';

  @override
  String get startSameNote => 'तुंदा भार तकरीबन उन्ना गै रौंह्‌दा ऐ।';

  @override
  String get startMoreNote =>
      'हफ्ते बीतने कन्नै तुंदा भार बल्लें बल्लें बधदा ऐ।';

  @override
  String get startOneDay =>
      'इक दिनै कन्नै बड़ा घट्ट फर्क पौंदा ऐ। लून ते पानी कन्नै बी भार बधदा-घटदा ऐ।';

  @override
  String get startThree => 'अस प्रोटीन, कार्ब्स ते वसा आं।';

  @override
  String get startThreeNote =>
      'खाना साढ़े मेल कन्नै बनदा ऐ। साढ़े रंग तुसेंगी सारी ऐप च नजर औङन।';

  @override
  String get startProtein =>
      'तुंदे शरीरै गी बनांदा ऐ ते उसदी मरम्मत करदा ऐ। दाल, देहीं, अंडे, पनीर, मच्छी।';

  @override
  String get startCarbs => 'तौले मिलने आह्‌ली ऊर्जा। चौल, रुट्टी, फल, खंड।';

  @override
  String get startFatIs =>
      'थोह्‌ड़ी जगह च मती ऊर्जा। तेल, घ्यो, मूंगफली, बदाम।';

  @override
  String get startDay => 'रोज दा इक नंबर';

  @override
  String get startDayNote =>
      'तुंदा टीचा दसदा ऐ जे दिनै च तकरीबन किन्ना खाना ऐ। एह नंबर सिर्फ इक मसाल ऐ।';

  @override
  String startDayOf(Object kcal) {
    return '$kcal चा';
  }

  @override
  String get startDayWeek =>
      'थोह्‌ड़ा बद्ध जां घट्ट होऐ तां ठीक ऐ। गल्ल पूरे हफ्ते दी ऐ, इक दिनै दी नेईं।';

  @override
  String startLog(Object log) {
    return 'खाने दे बाद “$log” पर टैप करो';
  }

  @override
  String get startLogNote =>
      'एह ऐप च सभनें कोला थल्लै सैल्ला बटन ऐ। इत्थै अजमाइयै दिक्खो। किश बी सेव नेईं होंदा।';

  @override
  String get startLogEmpty => 'इत्थै अजें किश नेईं';

  @override
  String get startWay => 'इक तरीका चुनो';

  @override
  String get startWayNote =>
      'अवाज ते फोटो आस्तै कुसै AI सेवा दी कुंजी चाहिदी ऐ। इसदी गल्ल बाद च करगे।';

  @override
  String get startCheck => 'जांची लैओ';

  @override
  String get startCheckSaid => 'तुसें आखेआ: “दाल ते दो रुट्टियां।”';

  @override
  String get startCheckPhoto => 'तुसें अपनी थाली दी फोटो खिच्ची।';

  @override
  String get startCheckSearch => 'तुसें “दाल” टाइप कीता।';

  @override
  String get startCheckScan => 'तुसें कैमरा पैकेट दे सामनै रक्खेआ।';

  @override
  String get startCheckNote =>
      'कैलोरी खाने दी सूची थमां औंदी ऐ। ऐप च कुसै चीजा जां उसदी मात्रा गी बदलने आस्तै उस पर टैप करो।';

  @override
  String get startLogged => 'बस, इन्ना गै।';

  @override
  String get startLoggedNote =>
      'हर खाने, नाश्ते ते पीने आह्‌ली चीजा दे बाद इयां गै करो। किश नेईं लिखने कोला अंदाजा खरा ऐ।';

  @override
  String get startOtherWay => 'होर तरीका अजमाओ';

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
