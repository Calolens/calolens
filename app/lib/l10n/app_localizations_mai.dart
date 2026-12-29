// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Maithili (`mai`).
class AppLocalizationsMai extends AppLocalizations {
  AppLocalizationsMai([String locale = 'mai']) : super(locale);

  @override
  String get today => 'आइ';

  @override
  String get yesterday => 'काल्हि';

  @override
  String get diary => 'डायरी';

  @override
  String get trends => 'ट्रेंड';

  @override
  String get settings => 'सेटिंग';

  @override
  String get slotBreakfast => 'जलखै';

  @override
  String get slotLunch => 'दुपहरक भोजन';

  @override
  String get slotSnack => 'साँझक नाश्ता';

  @override
  String get slotDinner => 'रातिक भोजन';

  @override
  String kcal(String value) {
    return '$value kcal';
  }

  @override
  String get protein => 'प्रोटीन';

  @override
  String get carbs => 'कार्ब';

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
      other: 'बाटी',
      one: 'बाटी',
    );
    return '$_temp0';
  }

  @override
  String unitBowl(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'कटोरा',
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
      other: 'करछुल',
      one: 'करछुल',
    );
    return '$_temp0';
  }

  @override
  String get unitTablespoon => 'बड़का चम्मच';

  @override
  String get unitTeaspoon => 'छोटका चम्मच';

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
  String get fatNone => 'एकदम नहि';

  @override
  String get fatLittle => 'कनेक';

  @override
  String get fatNormal => 'सामान्य';

  @override
  String get fatLots => 'बहुत';

  @override
  String get fatQuestion => 'कतेक तेल, घी वा मक्खन?';

  @override
  String get sourceUsda => 'USDA';

  @override
  String get sourceUk => 'यूके केर खेनाइ डेटा';

  @override
  String get sourceRecipe => 'हमरा सभक रेसिपी, अनुमान';

  @override
  String get sourceOff => 'Open Food Facts';

  @override
  String get sourceUser => 'अहाँक खेनाइ';

  @override
  String get sourceAi => 'AI केर अनुमान';

  @override
  String get cancel => 'रद्द करू';

  @override
  String get save => 'सेव करू';

  @override
  String get done => 'भऽ गेल';

  @override
  String get undo => 'पहिने जकाँ करू';

  @override
  String get delete => 'मेटाउ';

  @override
  String get remove => 'हटाउ';

  @override
  String get add => 'जोड़ू';

  @override
  String get search => 'खोजू';

  @override
  String get clear => 'साफ करू';

  @override
  String get tryAgain => 'फेर कोशिश करू';

  @override
  String mealsLogged(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'भोजन लिखल गेल',
      one: 'भोजन लिखल गेल',
    );
    return '$_temp0';
  }

  @override
  String get setGoal => 'दिनक लक्ष्य राखू';

  @override
  String copyPreviousDay(int count, String day) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$day केर $count भोजन कॉपी करू',
      one: '$day केर $count भोजन कॉपी करू',
    );
    return '$_temp0';
  }

  @override
  String copied(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count भोजन कॉपी भेल',
      one: '$count भोजन कॉपी भेल',
    );
    return '$_temp0';
  }

  @override
  String get logSpeak => 'बाजू वा टाइप करू';

  @override
  String get logPhoto => 'फोटो';

  @override
  String get logSearch => 'खोजू';

  @override
  String added(String food) {
    return '$food जोड़ल गेल';
  }

  @override
  String get amount => 'मात्रा';

  @override
  String amountInvalid(String least, String most) {
    return '$least आ $most केर बीचक मात्रा भरू।';
  }

  @override
  String get addFavourite => 'पसंदीदा मे जोड़ू';

  @override
  String get removeFavourite => 'पसंदीदा सँ हटाउ';

  @override
  String get searchHint => 'खेनाइ खोजू';

  @override
  String get favourites => 'पसंदीदा';

  @override
  String get recent => 'हालक';

  @override
  String get searchFailed => 'खोज नहि भऽ सकल।';

  @override
  String noResults(String query) {
    return '“$query” सँ मिलैत किछु नहि भेटल';
  }

  @override
  String get addOwnFood => 'अपन खेनाइ जोड़ू';

  @override
  String get editFood => 'खेनाइ एडिट करू';

  @override
  String get notANumber => 'संख्या भरू।';

  @override
  String get valuesImplausible =>
      'एहि सभक वजन खेनाइक अपन वजन सँ बेसी अछि। संख्या जाँचू।';

  @override
  String get aiEstimateNote =>
      'ई संख्या AI केर अनुमान अछि, खेनाइक डेटाबेस सँ नहि अछि। सेव करबा सँ पहिने एकरा जाँचू।';

  @override
  String get foodName => 'खेनाइक नाम';

  @override
  String get usualMeasure => 'सामान्य माप';

  @override
  String get speakTitle => 'बाजू वा टाइप करू';

  @override
  String get speakHint => '2 इडली, सांभर आ चीनी वला फिल्टर कॉफी';

  @override
  String get listeningStops => 'Listening. It stops when you are quiet.';

  @override
  String transcribing(String provider) {
    return '$provider अहाँक आवाज केँ टेक्स्ट मे बदलि रहल अछि';
  }

  @override
  String analysing(String provider) {
    return '$provider खेनाइ चिन्हि रहल अछि';
  }

  @override
  String get matching => 'खेनाइ खोजल जा रहल अछि';

  @override
  String get speakNeedsProvider => 'एहि लेल AI कम्पनी चाही। चुनबा लेल टैप करू।';

  @override
  String get micDenied =>
      'CaloLens केँ माइकक अनुमति नहि अछि। फोनक सेटिंग मे अनुमति दिअ, वा अपन भोजन टाइप करू।';

  @override
  String get micFailed => 'फेर कोशिश करू, वा अपन भोजन टाइप करू।';

  @override
  String get noFoodInText =>
      'एहि मे कोनो खेनाइ नहि भेटल। व्यंजनक नाम दऽ कऽ देखू, जेना “2 इडली आ सांभर”।';

  @override
  String get workOffline => 'एही फोन पर मिलाउ';

  @override
  String get findFoods => 'खेनाइ खोजू';

  @override
  String get staysOnPhone =>
      'एही फोन पर मिलाओल जाइत अछि। किछु नहि पठाओल जाइत अछि।';

  @override
  String textGoesTo(String provider) {
    return 'अहाँक शब्द अहाँक कुंजी सँ $provider लग जाइत अछि।';
  }

  @override
  String get openAiSettings => 'AI सेटिंग खोलू';

  @override
  String get photoTitle => 'भोजनक फोटो';

  @override
  String get photoTips => 'कनेक ऊपर सँ, नीक इजोत मे।';

  @override
  String get camera => 'कैमरा';

  @override
  String get gallery => 'गैलरी';

  @override
  String get noteOptional => 'नोट (जरूरी नहि)';

  @override
  String get noteHint => 'घी मे बनल, आधा खेलहुँ';

  @override
  String get cameraFailed => 'फेर कोशिश करू, वा गैलरी सँ फोटो चुनू।';

  @override
  String get photoUnreadable => 'ई फाइल एहन फोटो नहि अछि जकरा ऐप पढ़ि सकय।';

  @override
  String get noFoodInPhoto => 'दोसर फोटो सँ कोशिश करू, वा खेनाइ खोजू।';

  @override
  String photoGoesTo(String provider) {
    return 'फोटो अहाँक कुंजी सँ $provider लग जाइत अछि, लोकेशन केर बिना।';
  }

  @override
  String get mealPhoto => 'अहाँक भोजनक फोटो';

  @override
  String get reviewTitle => 'अपन भोजन जाँचू';

  @override
  String get editMeal => 'भोजन एडिट करू';

  @override
  String pleaseCheck(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count टा जाँचू',
      one: 'कृपया जाँचू',
    );
    return '$_temp0';
  }

  @override
  String get decisionsFailed => 'AI बीचे मे रुकि गेल, तेँ सभ खेनाइ जाँचू।';

  @override
  String youSaid(String text) {
    return '“$text”';
  }

  @override
  String get workedOutHere => 'एही फोन पर हिसाब भेल';

  @override
  String sentTo(String provider) {
    return 'अहाँक कुंजी सँ $provider लग पठाओल गेल';
  }

  @override
  String get addFood => 'खेनाइ जोड़ू';

  @override
  String get photoLimits =>
      'फोटो मे नुकाएल तेल वा नीचाँक खेनाइ नहि देखाइत अछि, तेँ मात्रा अनुमान अछि।';

  @override
  String removed(String food) {
    return '$food हटाओल गेल';
  }

  @override
  String get mealDeleted => 'भोजन मेटाओल गेल';

  @override
  String get mealNotDeleted => 'भोजन नहि मेटाओल गेल। फेर कोशिश करू।';

  @override
  String get changeFood => 'दोसर खेनाइ चुनू';

  @override
  String heardAs(String name) {
    return '“$name” सँ';
  }

  @override
  String askFood(String name) {
    return 'एहि मे सँ “$name” कोन अछि?';
  }

  @override
  String get somethingElse => 'किछु आओर';

  @override
  String get askAmount => 'कतेक छल?';

  @override
  String get askHidden => 'किछु नुकाएल भऽ सकैत अछि। कतेक छल?';

  @override
  String noMatch(String name) {
    return '“$name” सँ मिलैत किछु नहि भेटल';
  }

  @override
  String chooseFirst(String name) {
    return '“$name” लेल खेनाइ चुनू वा एकरा हटाउ।';
  }

  @override
  String askForEstimate(String provider) {
    return '$provider सँ अनुमान पूछू';
  }

  @override
  String rangeAndMacros(String low, String high, String protein) {
    return 'संभवतः $low सँ $high, $protein g प्रोटीनक संग';
  }

  @override
  String get saveMeal => 'भोजन सेव करू';

  @override
  String get mealMissing => 'ई भोजन आब अहाँक डायरी मे नहि अछि।';

  @override
  String get savedTitle => 'भोजन सेव भेल';

  @override
  String get writingSummary => 'सारांश लिखल जा रहल अछि';

  @override
  String writtenBy(String provider) {
    return 'अहाँक पक्का कएल संख्या सँ $provider लिखलक';
  }

  @override
  String get readAloud => 'पढ़ि कऽ सुनाउ';

  @override
  String get preparingVoice => 'ऑडियो तैयार भऽ रहल अछि';

  @override
  String summaryPlain(String foods) {
    return 'अहाँ डायरी मे लिखलहुँ: $foods।';
  }

  @override
  String summaryTemplate(
    String foods,
    String kcal,
    String protein,
    String carbs,
    String fat,
  ) {
    return '$foods: $kcal kcal, जाहि मे $protein g प्रोटीन, $carbs g कार्ब आ $fat g वसा अछि।';
  }

  @override
  String get lookUp => 'खोजू';

  @override
  String get barcodeInvalid => 'खेनाइक बारकोड मे 8 सँ 14 अंक होइत अछि।';

  @override
  String get barcodeOffline =>
      'अपन इंटरनेट कनेक्शन जाँचू। जे सामान अहाँ पहिने स्कैन कएने छी, से बिना इंटरनेट सेहो भेटत।';

  @override
  String get barcodeUnavailable =>
      'Open Food Facts जवाब नहि दऽ रहल अछि। बाद मे फेर कोशिश करू।';

  @override
  String get barcodeOff =>
      'ई सामान अहाँक फोन मे सेव नहि अछि। एकरा खोजला पर केवल बारकोड नंबर Open Food Facts लग पठाओल जाइत अछि।';

  @override
  String lastDays(int count) {
    return '$count दिन';
  }

  @override
  String get trendsEmpty => 'ई पन्ना भरबा लेल किछु भोजन लिखू।';

  @override
  String get weight => 'वजन';

  @override
  String weightInvalid(String least, String most) {
    return '$least आ $most केर बीचक वजन भरू।';
  }

  @override
  String get goalTitle => 'दिनक लक्ष्य';

  @override
  String get goalCalculate => 'हिसाब लगाउ';

  @override
  String get goalOwn => 'हमर संख्या';

  @override
  String get dailyEnergy => 'हमर लक्ष्य';

  @override
  String get age => 'उमेर';

  @override
  String get height => 'लम्बाइ';

  @override
  String get sex => 'लिंग';

  @override
  String get sexHelp =>
      'केवल फॉर्मूला लेल। जवाब नहि देला पर बीचक मान लेल जाइत अछि।';

  @override
  String get female => 'महिला';

  @override
  String get male => 'पुरुष';

  @override
  String get preferNotToSay => 'जवाब नहि';

  @override
  String get activity => 'हम कतेक चलैत-फिरैत छी';

  @override
  String get activitySedentary => 'बेसी काल बैसल';

  @override
  String get pace => 'हम की चाहैत छी';

  @override
  String get goalAdultsOnly =>
      'ई कैलकुलेटर वयस्क लोक लेल बनल अछि। जँ अहाँ 18 वर्ष सँ कम छी, तँ कृपया डॉक्टर वा आहार विशेषज्ञ सँ पूछू।';

  @override
  String perDay(String kcal) {
    return 'दिन मे $kcal kcal';
  }

  @override
  String maintenance(String kcal) {
    return 'अहाँ संभवतः दिन मे लगभग $kcal kcal खर्च करैत छी।';
  }

  @override
  String warnFloor(String kcal) {
    return 'ऐप $kcal kcal सँ कम लक्ष्य नहि रखैत अछि। एहि सँ कम खएबाक योजना डॉक्टरक संग बनेबाक चाही।';
  }

  @override
  String get warnDeficit =>
      'अहाँ संभवतः जतेक खर्च करैत छी, ई ताहि सँ बहुत कम अछि। धीमा गति केँ निभाएब बेसी आसान अछि।';

  @override
  String get warnUnderweight =>
      'अहाँक लम्बाइक हिसाब सँ अहाँक वजन पहिनहि सँ कम अछि। आओर घटेबा सँ पहिने कृपया डॉक्टर सँ बात करू।';

  @override
  String get notMedical =>
      'CaloLens अनुमान दैत अछि, डॉक्टरी सलाह नहि। जँ अहाँ गर्भवती छी, बीमार छी वा अहाँ केँ खान-पानक विकार रहल अछि, तँ कृपया पहिने कोनो विशेषज्ञ सँ पूछू।';

  @override
  String get saveGoal => 'लक्ष्य सेव करू';

  @override
  String get inUse => 'चालू अछि';

  @override
  String get offlineNow => 'केवल ई फोन';

  @override
  String agreeAgain(String provider) {
    return 'जाबत अहाँ एक बेर फेर सहमति नहि देब, $provider रुकल रहत';
  }

  @override
  String get customServer => 'अहाँक अपन सर्वर';

  @override
  String get sarvamNote => 'सभ काज, भारतीय भाषा लेल बनल';

  @override
  String get openaiNote => 'फोटो आ आवाज, पढ़ि कऽ सुनाएब नहि';

  @override
  String get anthropicNote => 'फोटो आ टेक्स्ट, आवाज नहि';

  @override
  String get customNote => 'OpenAI सँ मेल खाइत कोनो पता';

  @override
  String get sarvamData =>
      'फोटो लेल Sarvam केर सर्वर पर चलैत ओपन मॉडल काज करैत अछि। ट्रेनिंगक बारे मे Sarvam केर दस्तावेज आपस मे मेल नहि खाइत अछि। ओकर गोपनीयता नीति कहैत अछि जे जाबत अहाँ मना नहि करब, सामग्रीक उपयोग होइत अछि। ओकर लाइसेंस कहैत अछि जे जाबत अहाँ अनुमति नहि देब, उपयोग नहि होइत अछि। अपन Sarvam अकाउंट मे सेटिंग जाँचू।';

  @override
  String get openaiData =>
      'अहाँक डेटा कतेक दिन राखल जाएत आ ओकर उपयोग केना होएत, से OpenAI केर अपन नियम तय करैत अछि। सहमति देबा सँ पहिने ओकर गोपनीयता नीति पढ़ू।';

  @override
  String get anthropicData =>
      'अहाँक डेटा कतेक दिन राखल जाएत आ ओकर उपयोग केना होएत, से Anthropic केर अपन नियम तय करैत अछि। डिफॉल्ट मॉडल लेल डेटा 30 दिन धरि राखब जरूरी अछि। सहमति देबा सँ पहिने ओकर गोपनीयता नीति पढ़ू।';

  @override
  String get customData =>
      'जे ई सर्वर चलबैत अछि, से अहाँक पठाओल सभ किछु पढ़ि सकैत अछि। केवल ओही सर्वरक उपयोग करू जाहि पर अहाँ केँ भरोसा अछि।';

  @override
  String get sendsPhoto =>
      'भोजनक जे फोटो अहाँ जाँचबा लेल चुनैत छी, छोट कएल आ लोकेशन केर बिना';

  @override
  String get sendsVoice =>
      'आवाजक रिकॉर्डिंग, जकरा ई फोन पठेलाक तुरंत बाद मेटा दैत अछि';

  @override
  String get sendsNumbers =>
      'अहाँ जे टाइप करैत छी आ जे खेनाइ सभसँ बेसी खाइत छी। सारांश लेल: सेव कएल भोजन, दिनक कुल जोड़ आ अहाँक लक्ष्य';

  @override
  String get neverSends => 'अहाँक वजन वा दोसर दिनक भोजन कहियो नहि';

  @override
  String get getKey => 'कुंजी लिअ';

  @override
  String get readPrivacyPolicy => 'गोपनीयता नीति';

  @override
  String get serverAddress => 'सर्वरक पता';

  @override
  String get apiKey => 'API कुंजी';

  @override
  String get apiKeyOptional => 'API कुंजी, जँ हो';

  @override
  String get keySaved => 'एकटा कुंजी सेव अछि। ओकरे राखबा लेल खाली छोड़ि दिअ।';

  @override
  String get keyStored =>
      'केवल एहि फोनक सुरक्षित स्टोरेज मे राखल जाइत अछि। उपयोगक पाइ अहाँक AI कम्पनी लैत अछि।';

  @override
  String get jobPhoto => 'फोटो';

  @override
  String get jobText => 'शब्द';

  @override
  String get jobPhotoDecision => 'फोटो सँ चुनब';

  @override
  String get jobTextDecision => 'शब्द सँ चुनब';

  @override
  String get jobSummary => 'सारांश';

  @override
  String get jobSpeech => 'आवाज सँ टेक्स्ट';

  @override
  String get jobVoice => 'पढ़ि कऽ सुनाएब';

  @override
  String get adultConfirm => 'हमर उमेर 18 वर्ष वा बेसी अछि';

  @override
  String consent(String provider) {
    return 'हम ई डेटा $provider केँ पठेबा लेल सहमत छी';
  }

  @override
  String get httpsNeeded => 'एहन पता भरू जे https:// सँ शुरू होइत अछि';

  @override
  String get modelNeeded => 'ई सर्वर कोनो सूची नहि देलक। मॉडलक नाम भरू।';

  @override
  String get keyNeeded => 'अपन API कुंजी भरू।';

  @override
  String get checkingKey => 'कुंजी जाँचल जा रहल अछि';

  @override
  String get checkAndUse => 'कुंजी जाँचू आ चलाउ';

  @override
  String providerReady(String provider) {
    return '$provider तैयार अछि';
  }

  @override
  String get keyRemoved => 'कुंजी एहि फोन सँ हटाओल गेल';

  @override
  String get removeKey => 'कुंजी आ सहमति हटाउ';

  @override
  String errorAuth(String provider) {
    return '$provider कुंजी स्वीकार नहि कएलक। देखू जे कुंजी पूरा अछि आ एखनो चालू अछि।';
  }

  @override
  String errorPayment(String provider) {
    return 'अहाँक $provider अकाउंट मे क्रेडिट खतम भऽ गेल अछि।';
  }

  @override
  String errorRateLimited(String provider) {
    return '$provider केँ अहाँक अकाउंट सँ बहुत बेसी अनुरोध भेटि रहल अछि। एक मिनट रुकू आ फेर कोशिश करू।';
  }

  @override
  String errorModel(String provider) {
    return 'ऐप मे राखल मॉडल केँ $provider नहि चिन्हैत अछि। दोसर चुनू।';
  }

  @override
  String errorRefused(String provider) {
    return '$provider जवाब देबा सँ मना कएलक। दोसर तरीका सँ कोशिश करू।';
  }

  @override
  String get errorTooLarge =>
      'ई बहुत पैघ अछि, पठाओल नहि जा सकैत अछि। छोट फोटो सँ कोशिश करू।';

  @override
  String errorNetwork(String provider) {
    return '$provider सँ संपर्क नहि भऽ सकल। अपन इंटरनेट कनेक्शन जाँचू।';
  }

  @override
  String errorTimeout(String provider) {
    return '$provider जवाब देबा मे बहुत देर कएलक। फेर कोशिश करू।';
  }

  @override
  String get errorNoSpeech =>
      'फोन केँ मुँहक लग राखि फेर कोशिश करू, वा अपन भोजन टाइप करू।';

  @override
  String errorBadResponse(String provider) {
    return '$provider एहन जवाब देलक जे ऐपक काज मे नहि आबि सकल। फेर कोशिश करू।';
  }

  @override
  String errorServer(String provider) {
    return '$provider मे एखन किछु गड़बड़ी अछि। बाद मे फेर कोशिश करू।';
  }

  @override
  String get errorNotFood =>
      'AI एहि खेनाइ केँ नहि चिन्हैत अछि। एकरा अपने जोड़ू।';

  @override
  String get errorCancelled => 'रोकल गेल।';

  @override
  String get backupTitle => 'बैकअप';

  @override
  String get backupIntro =>
      'एकटा फाइल, जकरा सम्हारि कऽ राखू वा नव फोन मे लऽ जाउ।';

  @override
  String get passphrase => 'गुप्त वाक्य';

  @override
  String get passphraseAgain => 'वैह फेर सँ';

  @override
  String passphraseShort(int count) {
    return 'कम सँ कम $count अक्षर राखू।';
  }

  @override
  String get passphraseMismatch => 'दुनू गुप्त वाक्य अलग-अलग अछि।';

  @override
  String get passphraseNeeded => 'बैकअपक गुप्त वाक्य भरू।';

  @override
  String get passphraseWarning =>
      'हेराएल गुप्त वाक्य केओ वापस नहि आनि सकैत अछि। एकरा कोनो सुरक्षित ठाम लिखि कऽ राखू।';

  @override
  String get showPassphrase => 'गुप्त वाक्य देखाउ';

  @override
  String get hidePassphrase => 'गुप्त वाक्य नुकाउ';

  @override
  String get createBackup => 'फाइल सेव करू';

  @override
  String get restoreBackup => 'वापस आनू';

  @override
  String get backupNotABackup =>
      'ई CaloLens केर बैकअप नहि अछि। दोसर फाइल चुनू।';

  @override
  String get backupTooNew =>
      'ई बैकअप नव वर्जन सँ बनल अछि। पहिने CaloLens अपडेट करू।';

  @override
  String get backupWrongPassphrase =>
      'गुप्त वाक्य गलत अछि, वा फाइल बदलि देल गेल अछि।';

  @override
  String get backupDamaged => 'बैकअप खराब अछि। किछु नहि बदलल गेल।';

  @override
  String get summaries => 'सारांश';

  @override
  String get aiSummaries => 'AI केर सारांश';

  @override
  String get aiSummariesNote =>
      'अहाँक पक्का कएल संख्या सँ अहाँक AI कम्पनी लिखैत अछि';

  @override
  String get summaryLanguage => 'सारांशक भाषा';

  @override
  String get foodISeeMost => 'हम बेसी की खाइत छी';

  @override
  String get southIndian => 'दक्षिण भारतीय';

  @override
  String get northIndian => 'उत्तर भारतीय';

  @override
  String get privacyAndNumbers => 'गोपनीयता आ संख्या';

  @override
  String get hideNumbers => 'संख्या नुकाउ';

  @override
  String get hideNumbersNote => 'कैलोरी देखने बिना अपन भोजन लिखू';

  @override
  String get keepPhotos => 'भोजनक फोटो राखू';

  @override
  String get keepPhotosNote => 'केवल एहि फोन मे। अहाँ हरेक फोटो मेटा सकैत छी।';

  @override
  String get barcodeLookup => 'पैकेट वला खेनाइ ऑनलाइन खोजू';

  @override
  String get barcodeLookupNote =>
      'बारकोड नंबर, वा जे शब्द अहाँ खोजैत छी, Open Food Facts लग पठबैत अछि';

  @override
  String get dataTitle => 'डेटा';

  @override
  String get aiActivity => 'AI केँ की पठाओल गेल';

  @override
  String get privacyIntro =>
      'ई सूची अहाँक फोन मे रहैत अछि। एहि मे फोटो आ रिकॉर्डिंग नहि राखल जाइत अछि।';

  @override
  String get nothingSent => 'सूची खाली अछि।';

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
  String get latestRequests => 'हालक अनुरोध';

  @override
  String get failed => 'नहि भेल';

  @override
  String get kindPhoto => 'भोजनक फोटो';

  @override
  String get kindText => 'टाइप कएल वा बाजल शब्द';

  @override
  String get kindDecide => 'भोजनक बारे मे प्रश्न';

  @override
  String get kindSummary => 'सारांश लेल भोजनक संख्या';

  @override
  String get kindSpeech => 'आवाजक रिकॉर्डिंग';

  @override
  String get kindVoice => 'पढ़ि कऽ सुनेबा लेल सारांश';

  @override
  String get kindEstimate => 'खेनाइक नाम';

  @override
  String get deleteHistory => 'ई इतिहास मेटाउ';

  @override
  String get deleteHistoryBody =>
      'एकरा मेटेला सँ ओ चीज नहि मेटाइत अछि जे AI कम्पनी अपना लग राखने भऽ सकैत अछि।';

  @override
  String get sourcesTitle => 'डेटा आ लाइसेंस';

  @override
  String get usdaBody =>
      'बहुत रास साधारण खेनाइक डेटा अमेरिकाक कृषि विभाग (USDA) सँ अछि। ई डेटा सार्वजनिक डोमेन (CC0) मे अछि। USDA एहि ऐपक समर्थन नहि करैत अछि।';

  @override
  String get recipesTitle => 'CaloLens केर रेसिपी';

  @override
  String get recipesBody =>
      'भारतीय व्यंजनक हिसाब हमरा सभक अपन रेसिपी, आ USDA आ यूके केर डेटाक सामग्री सँ लगाओल गेल अछि। ई पहिल मसौदा अछि, जकरा एखन धरि केओ तौलि कऽ नहि जाँचलक अछि। अहाँक बनाओल व्यंजन बहुत अलग भऽ सकैत अछि, खास कऽ तेल मे।';

  @override
  String get offBody =>
      'पैकेट वला खेनाइ Open Food Facts आ ओकर स्वयंसेवक सभ सँ अबैत अछि, ओपन डेटाबेस लाइसेंस (ODbL) केर अधीन। ई दोसर खेनाइ सँ अलग राखल जाइत अछि।';

  @override
  String get rangesTitle => 'कैलोरीक दायराक बारे मे';

  @override
  String get rangesBody =>
      'भोजन जाँचबाक समय अहाँ जे दायरा देखैत छी, से अनुमान पर आधारित अछि, नापल गलती नहि अछि: तौलल खेनाइ लेल लगभग 10%, घरक माप लेल 20%, टाइप कएल वा बाजल मात्रा लेल 25% आ फोटो लेल 35%।';

  @override
  String databaseVersion(String version) {
    return 'खेनाइक डेटाबेस $version';
  }

  @override
  String get softwareLicences => 'सॉफ्टवेयर लाइसेंस';

  @override
  String get legalese => 'AGPL-3.0 लाइसेंस केर अधीन मुक्त सॉफ्टवेयर।';

  @override
  String get welcomeBody =>
      'भारतीय आ आन भोजनक कैलोरी, एहि फोन मे एन्क्रिप्ट कएल। कोनो अकाउंट नहि, कोनो CaloLens सर्वर नहि।';

  @override
  String get quickMatch => 'झटपट पहचान';

  @override
  String get quickMatchBody =>
      'एहि फोन पर फोटो सँ व्यंजनक सुझाव दैत अछि, AI कम्पनी आ इंटरनेट केर बिना। सही व्यंजन आ मात्रा अहाँ चुनैत छी।';

  @override
  String get quickMatchAskBody =>
      'फाइल Hugging Face सँ अबैत अछि आ अहाँक फोन मे ओतबे जगह लैत अछि। जँ अहाँक डेटा सीमित अछि, तँ Wi-Fi केर उपयोग करू।';

  @override
  String get quickMatchFailed =>
      'डाउनलोड रुकि गेल। अपन कनेक्शन जाँचू, फेर जतय रुकल छल ओतहि सँ आगू बढ़ाउ।';

  @override
  String quickMatchRemove(int mb) {
    return 'हटाउ ($mb MB)';
  }

  @override
  String get quickMatchUse => 'एही फोन सँ सुझाव लिअ';

  @override
  String get quickMatchPick => 'एहि मे सँ कोन अछि?';

  @override
  String get quickMatchBroken =>
      'एहि फोन पर झटपट पहचान नहि चलल। एकर बदला खेनाइ खोजू।';

  @override
  String get textSource =>
      'पोषण तालिका PaddlePaddle केर PP-OCRv6 सँ पढ़ल जाइत अछि, Apache 2.0 लाइसेंस केर अधीन। CaloLens एकरा फोन लेल बदललक अछि।';

  @override
  String get quickMatchSource =>
      'फोटोक सुझाव लेल Google केर SigLIP 2 काज करैत अछि, जकरा litert-community फोन लेल बदललक अछि, Apache 2.0 लाइसेंस केर अधीन।';

  @override
  String downloaded(int percent, int mb) {
    return '$mb MB केर $percent%';
  }

  @override
  String get startFailedTitle => 'अहाँक डायरी नहि खुजल';

  @override
  String get startFailed =>
      'ऐपक डेटा खोलबा मे किछु गड़बड़ी भेल। अहाँक डायरी मे कोनो बदलाव नहि भेल अछि।';

  @override
  String get startKeyLost =>
      'अहाँक डायरी खोलय वला कुंजी नहि अछि वा मेल नहि खाइत अछि। फोन केँ बन्न कऽ फेर चालू कएला सँ कखनो-कखनो काज भऽ जाइत अछि। अहाँक डायरीक फाइल मे कोनो बदलाव नहि भेल अछि।';

  @override
  String get startOver => 'नव डायरी शुरू करू';

  @override
  String get startOverTitle => 'नव डायरी शुरू करी?';

  @override
  String get startOverBody =>
      'पुरान डायरी अलग राखि देल जाइत अछि, मेटाओल नहि जाइत अछि, मुदा ऐप आब ओकरा नहि पढ़ि सकैत अछि। जँ अहाँ लग बैकअप फाइल अछि, तँ ओकरा नव डायरी मे वापस आनि सकैत छी।';

  @override
  String get addAgain => 'फेर जोड़ू';

  @override
  String addedMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count खेनाइ जोड़ल गेल',
      one: '$count खेनाइ जोड़ल गेल',
    );
    return '$_temp0';
  }

  @override
  String addTo(String slot) {
    return '$slot मे जोड़ू';
  }

  @override
  String chosen(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count खेनाइ',
      one: '$count खेनाइ',
    );
    return '$_temp0';
  }

  @override
  String lessOf(String food) {
    return '$food घटाउ';
  }

  @override
  String moreOf(String food) {
    return '$food बढ़ाउ';
  }

  @override
  String quickAdd(String food) {
    return '$food जोड़ू';
  }

  @override
  String quickRemove(String food) {
    return '$food निकालू';
  }

  @override
  String get chooseDay => 'दिन चुनू';

  @override
  String dayLogged(String day) {
    return '$day, किछु लिखल अछि';
  }

  @override
  String get setGoalNote => 'हरेक दिन केँ लक्ष्य सँ मिला कऽ देखू';

  @override
  String get tryExample => 'एहि मे सँ एकटा आजमाउ';

  @override
  String get example1 => '2 इडली आ सांभर';

  @override
  String get example2 => 'दालि आ 2 रोटी';

  @override
  String get example3 => '1 प्लेट चिकन बिरयानी';

  @override
  String get log => 'लिखू';

  @override
  String ofGrams(String grams) {
    return '$grams g मे सँ';
  }

  @override
  String get eatenToday => 'kcal आइ खेलहुँ';

  @override
  String get eatenThen => 'kcal खेलहुँ';

  @override
  String kcalLeft(String kcal) {
    return '$kcal kcal बाँकी';
  }

  @override
  String kcalOver(String kcal) {
    return '$kcal kcal बेसी';
  }

  @override
  String goalOf(String kcal) {
    return 'लक्ष्य $kcal';
  }

  @override
  String get offlineChoice => 'केवल ई फोन';

  @override
  String get offlineChoiceNote =>
      'किछु नहि पठाओल जाइत अछि। टाइप करू, खोजू वा स्कैन करू';

  @override
  String get aiOff => 'AI बन्न अछि';

  @override
  String nowInUse(String provider) {
    return '$provider चालू अछि';
  }

  @override
  String whatItGets(String provider) {
    return '$provider केँ की भेटैत अछि';
  }

  @override
  String get whatServerGets => 'अहाँक सर्वर केँ की भेटैत अछि';

  @override
  String get yourKey => 'अहाँक कुंजी';

  @override
  String get yourServer => 'अहाँक सर्वर';

  @override
  String get paste => 'पेस्ट करू';

  @override
  String get nothingToPaste =>
      'पेस्ट करबा लेल किछु नहि अछि। पहिने अपन कुंजी कॉपी करू।';

  @override
  String get showKey => 'कुंजी देखाउ';

  @override
  String get hideKey => 'कुंजी नुकाउ';

  @override
  String get modelName => 'मॉडलक नाम';

  @override
  String get modelNameHelp => 'अपन सर्वरक सूची सँ चुनबा लेल एकरा खाली छोड़ू';

  @override
  String get checkAndSave => 'जाँचू आ सेव करू';

  @override
  String get tickBoth => 'आगू बढ़बा लेल दुनू बॉक्स पर निशान लगाउ';

  @override
  String get startDiary => 'हमर डायरी शुरू करू';

  @override
  String get quickMatchOffer => 'फोटो सँ व्यंजन, बिना इंटरनेट';

  @override
  String get quickMatchOn => 'तैयार, बिना इंटरनेट चलैत अछि';

  @override
  String get quickMatchStopped => 'पूरा नहि भेल';

  @override
  String downloadSize(int mb) {
    return '$mb MB डाउनलोड करू';
  }

  @override
  String get continueDownload => 'डाउनलोड आगू बढ़ाउ';

  @override
  String get quickMatchRemoveTitle => 'झटपट पहचान हटाबी?';

  @override
  String quickMatchRemoveBody(int mb) {
    return 'एकर फेर उपयोग करबा लेल अहाँ केँ फेर सँ $mb MB डाउनलोड करय पड़त।';
  }

  @override
  String get whatDidYouEat => 'अहाँ की खेलहुँ?';

  @override
  String get typeHint => 'वा टाइप करू, जेना 3 डोसा आ चटनी';

  @override
  String get speakReady => 'टैप करू आ बाजू';

  @override
  String get speakReadyNote => 'अपन भाषा मे कहू जे अहाँ की खेलहुँ';

  @override
  String secondsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count सेकंड बाँकी',
      one: '$count सेकंड बाँकी',
    );
    return '$_temp0';
  }

  @override
  String get writingDown => 'लिखल जा रहल अछि';

  @override
  String get speakInstead => 'एकर बदला बाजू';

  @override
  String get speakSetUp => 'अपन भोजन बाजि कऽ कहू';

  @override
  String get speakAgain => 'फेर बाजू';

  @override
  String get noMicrophone => 'माइक बन्न अछि';

  @override
  String get photoTipTitle => 'पूरा थारी फोटो मे आनू';

  @override
  String get photoLoading => 'तैयार भऽ रहल अछि';

  @override
  String get otherPhoto => 'दोसर फोटो चुनू';

  @override
  String get newPhoto => 'नव फोटो लिअ';

  @override
  String get photoReaders => 'अहाँक फोटो के पढ़त?';

  @override
  String get photoAi => 'AI कम्पनी';

  @override
  String get photoAiNote =>
      'सभ खेनाइ आ ओकर मात्रा चिन्हैत अछि। अहाँक अपन कुंजी चाही।';

  @override
  String get searchTheFood => 'खेनाइ खोजू';

  @override
  String get noneOfThese => 'एहि मे सँ कोनो नहि? खोजू';

  @override
  String get noFoodTitle => 'कोनो खेनाइ नहि भेटल';

  @override
  String get cameraClosed => 'कैमरा नहि खुजल';

  @override
  String get lookingUp => 'खोजल जा रहल अछि';

  @override
  String get chooseAmount => 'मात्रा चुनू';

  @override
  String get cameraStarting => 'कैमरा शुरू भऽ रहल अछि';

  @override
  String get scannerDenied =>
      'CaloLens केँ कैमराक अनुमति नहि अछि। फोनक सेटिंग मे अनुमति दिअ, वा नंबर टाइप करू।';

  @override
  String get scannerFailed => 'फेर कोशिश करू, वा नंबर टाइप करू।';

  @override
  String get lightOn => 'लाइट जराउ';

  @override
  String get lightOff => 'लाइट बन्न करू';

  @override
  String get barcodeDigits => '8 सँ 14 अंक';

  @override
  String get barcodeOffTitle => 'ऑनलाइन खोज बन्न अछि';

  @override
  String get barcodeTurnOn => 'चालू करू आ खोजू';

  @override
  String get failedKey => 'कुंजी काज नहि करैत अछि';

  @override
  String get failedCredit => 'क्रेडिट खतम भऽ गेल';

  @override
  String get failedBusy => 'बहुत बेसी अनुरोध';

  @override
  String get failedModel => 'अनचिन्हार मॉडल';

  @override
  String get failedNetwork => 'कनेक्शन नहि अछि';

  @override
  String get failedSlow => 'बहुत देर लागि गेल';

  @override
  String get failedSpeech => 'कोनो शब्द नहि सुनाएल';

  @override
  String get failedOther => 'ई नहि भऽ सकल';

  @override
  String quickMatchNote(int mb) {
    return 'एहि फोन पर व्यंजनक सुझाव दैत अछि, AI वा इंटरनेट केर बिना। $mb MB।';
  }

  @override
  String get quickMatchLooking => 'एही फोन पर देखल जा रहल अछि';

  @override
  String get kcalInMeal => 'kcal एहि भोजन मे';

  @override
  String foodsInMeal(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'खेनाइ एहि भोजन मे',
      one: 'खेनाइ एहि भोजन मे',
    );
    return '$_temp0';
  }

  @override
  String get foods => 'खेनाइ';

  @override
  String get mealNotSaved => 'भोजन सेव नहि भेल';

  @override
  String get changesNotSaved => 'बदलाव सेव नहि भेल';

  @override
  String get saveFailed => 'भोजन सेव नहि भेल। फेर कोशिश करू।';

  @override
  String fatNote(String level) {
    return 'तेल वा घी: $level';
  }

  @override
  String ourGuess(String amount) {
    return 'हमरा सभक अंदाज: $amount';
  }

  @override
  String get otherAmount => 'दोसर';

  @override
  String get noFoodsLeft => 'ई भोजन खाली अछि। सेव करबा लेल खेनाइ जोड़ू।';

  @override
  String get searchFood => 'एकरा खोजू';

  @override
  String kcalFrom(String foods) {
    return 'kcal $foods सँ';
  }

  @override
  String leftToday(String kcal) {
    return 'आइ $kcal kcal बाँकी';
  }

  @override
  String noSummary(String reason) {
    return 'एहि बेर सारांश नहि अछि। $reason';
  }

  @override
  String get stopReading => 'पढ़ब रोकू';

  @override
  String get kcalUnit => 'kcal';

  @override
  String get searchAnyLanguage => 'कोनो खेनाइ, कोनो भाषा';

  @override
  String get searchAnyLanguageBody => 'खोज बिना इंटरनेट चलैत अछि। एकटा आजमाउ:';

  @override
  String get tryEnglish => 'idli';

  @override
  String get tryMalayalam => 'ചോറ്';

  @override
  String get tryHindi => 'दाल';

  @override
  String get noResultsBody =>
      'कम अक्षर लिखू वा दोसर तरहेँ लिखि कऽ देखू। वा एक बेर जोड़ि दिअ, अगिला बेर एतहि भेटत।';

  @override
  String get dishesNote =>
      'व्यंजन हमरा सभक अपन रेसिपी सँ अबैत अछि, जे एखनो मसौदा अछि। साधारण खेनाइ USDA आ यूके सँ अबैत अछि।';

  @override
  String get tagYours => 'अहाँक';

  @override
  String editNamed(String food) {
    return '$food एडिट करू';
  }

  @override
  String get chosenFoods => 'चुनल खेनाइ';

  @override
  String get showChosen => 'चुनल खेनाइ देखाउ';

  @override
  String takenOut(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count खेनाइ निकालल गेल',
      one: '$count खेनाइ निकालल गेल',
    );
    return '$_temp0';
  }

  @override
  String get newFood => 'नव खेनाइ';

  @override
  String get saveFood => 'खेनाइ सेव करू';

  @override
  String get foodDeleted => 'खेनाइ मेटाओल गेल। डायरी मे लिखल भोजन ओहिना रहत।';

  @override
  String get nameNeeded => 'खेनाइक नाम दिअ।';

  @override
  String get kcalNeeded => 'kcal भरू।';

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
    return '1 $unit केर वजन';
  }

  @override
  String get usualWeight => 'ई सामान्य वजन अछि। जँ अहाँक अलग अछि, तँ बदलि दिअ।';

  @override
  String get energyWorkedOut => 'प्रोटीन, कार्ब आ वसा सँ हिसाब लगाओल';

  @override
  String kcalTooHigh(String grams, String max) {
    return '$grams g खेनाइ मे बेसी सँ बेसी $max kcal होइत अछि।';
  }

  @override
  String isForOne(String unit) {
    return 'ई 1 $unit लेल अछि';
  }

  @override
  String get macros => 'प्रोटीन, कार्ब आ वसा';

  @override
  String get optional => 'जरूरी नहि';

  @override
  String macrosAddUp(String kcal, String typed) {
    return 'एहि सभक जोड़ लगभग $kcal kcal अछि, $typed नहि।';
  }

  @override
  String useKcal(String kcal) {
    return '$kcal kcal राखू';
  }

  @override
  String get brandAndMeasure => 'ब्रांड आ माप';

  @override
  String get brand => 'ब्रांड';

  @override
  String get trendsAverage => 'kcal दिन मे, औसतन';

  @override
  String get trendsTodayOnly => 'kcal आइ एखन धरि';

  @override
  String trendsOneDay(String day) {
    return 'kcal, $day';
  }

  @override
  String nearGoal(String goal) {
    return 'अहाँक लक्ष्य $goal केर लगीच।';
  }

  @override
  String underGoal(String kcal, String goal) {
    return 'अहाँक लक्ष्य $goal सँ $kcal kcal कम।';
  }

  @override
  String overGoal(String kcal, String goal) {
    return 'अहाँक लक्ष्य $goal सँ $kcal kcal बेसी।';
  }

  @override
  String betweenDays(String low, String high) {
    return '$low आ $high kcal केर बीच, दिनक हिसाब सँ।';
  }

  @override
  String get averageSoon => 'पहिल पूरा दिनक बाद अहाँक औसत देखाएत।';

  @override
  String fromFullDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count पूरा दिन सँ।',
      one: '$count पूरा दिन सँ।',
    );
    return '$_temp0';
  }

  @override
  String get todayLater => 'आइ केर गिनती दिन बितलाक बाद होएत।';

  @override
  String factsSoon(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count दिन आओर लिखू, तखन देखब जे की खास अछि।',
      one: '$count दिन आओर लिखू, तखन देखब जे की खास अछि।',
    );
    return '$_temp0';
  }

  @override
  String factTarget(int hit, int days) {
    return '$days मे सँ $hit दिन लक्ष्य पर';
  }

  @override
  String factTargetNote(String goal) {
    return '$goal सँ 10% धरि कम वा बेसी';
  }

  @override
  String factMore(String kcal) {
    return 'दिन मे $kcal kcal बेसी';
  }

  @override
  String factLess(String kcal) {
    return 'दिन मे $kcal kcal कम';
  }

  @override
  String factThanBefore(int count) {
    return 'ओहि सँ पहिलुका $count दिनक तुलना मे';
  }

  @override
  String get factSame => 'लगभग ओतबे ऊर्जा';

  @override
  String factAsBefore(int count) {
    return 'जतेक ओहि सँ पहिलुका $count दिन मे छल';
  }

  @override
  String factWeekendMore(String kcal) {
    return 'शनि-रवि केँ $kcal kcal बेसी';
  }

  @override
  String factWeekendLess(String kcal) {
    return 'शनि-रवि केँ $kcal kcal कम';
  }

  @override
  String get factWeekendNote => 'सप्ताहक आन दिनक तुलना मे';

  @override
  String factHighest(String day) {
    return 'सभसँ बेसी: $day';
  }

  @override
  String get factHighestToday => 'सभसँ बेसी आइ';

  @override
  String factProtein(String grams) {
    return 'दिन मे $grams g प्रोटीन';
  }

  @override
  String factProteinShort(String grams) {
    return '$grams g कम';
  }

  @override
  String get factProteinNear => 'अहाँक लक्ष्यक लगीच';

  @override
  String get factProteinReached => 'लक्ष्य पूरा भेल';

  @override
  String get touchBar => 'कोनो बार केँ छुबू आ ओकर दिन देखू';

  @override
  String get notLogged => 'किछु नहि लिखल';

  @override
  String get todaySoFar => 'आइ एखन धरि';

  @override
  String get goalWord => 'लक्ष्य';

  @override
  String get averageWord => 'औसत';

  @override
  String openDay(String day) {
    return '$day खोलू';
  }

  @override
  String barsWords(int days, String said, int empty) {
    String _temp0 = intl.Intl.pluralLogic(
      empty,
      locale: localeName,
      other: '$empty दिन किछु नहि लिखल अछि।',
      one: '$empty दिन किछु नहि लिखल अछि।',
      zero: 'हरेक दिन किछु लिखल अछि।',
    );
    return '$days दिनक बार चार्ट। $said। $_temp0';
  }

  @override
  String get averageDay => 'एकटा औसत दिन';

  @override
  String get macroShare =>
      'हरेक कार्ड ओतबे भरैत अछि जतेक अहाँक ऊर्जा मे ओकर हिस्सा अछि।';

  @override
  String daysWithMeals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'दिन भोजन लिखल गेल',
      one: 'दिन भोजन लिखल गेल',
    );
    return '$_temp0';
  }

  @override
  String ofLastDays(int count) {
    return 'पछिला $count दिन मे सँ।';
  }

  @override
  String factInARow(int count) {
    return 'लगातार $count दिन लिखल गेल';
  }

  @override
  String get upToToday => 'आइ धरि';

  @override
  String get upToYesterday => 'काल्हि धरि';

  @override
  String factMost(String meal) {
    return '$meal सभसँ बेसी बेर लिखल गेल';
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
      other: '$count भोजन',
      one: '$count भोजन',
    );
    return '$_temp0';
  }

  @override
  String get trendsEmptyTitle => 'अपन सप्ताह सँ भेंट करू';

  @override
  String get lookBack => 'आओर पहिलुका दिन देखू, वा भोजन लिखू।';

  @override
  String get highestWord => 'सभसँ बेसी वला दिन';

  @override
  String get logMeal => 'भोजन लिखू';

  @override
  String nothingInDays(int count) {
    return 'पछिला $count दिन मे किछु नहि';
  }

  @override
  String showDays(int count) {
    return '$count दिन देखाउ';
  }

  @override
  String get trendsFailed =>
      'अहाँक दिन सभ लोड नहि भेल। अहाँक डायरी मे कोनो बदलाव नहि भेल अछि।';

  @override
  String get weightFailed => 'अहाँक वजन लोड नहि भेल।';

  @override
  String get weightFirst => 'अपन वजन जोड़ू';

  @override
  String get weightFirstNote => 'देखू जे समयक संग ई केना बदलैत अछि';

  @override
  String weightLess(String weight, String day) {
    return '$day केर वजन सँ $weight कम';
  }

  @override
  String weightMore(String weight, String day) {
    return '$day केर वजन सँ $weight बेसी';
  }

  @override
  String weightSame(String day) {
    return 'लगभग $day केर वजनक बराबर';
  }

  @override
  String get weightNow => 'आइ केर वजन';

  @override
  String get weightChangeToday => 'आइ केर वजन बदलू';

  @override
  String get weightSaved => 'वजन सेव भेल';

  @override
  String get weightDeleted => 'वजन मेटाओल गेल';

  @override
  String weightDelete(String day) {
    return '$day केर वजन मेटाउ';
  }

  @override
  String weightWords(int count, String low, String high) {
    return 'अहाँक वजनक लाइन चार्ट। $count बेर लिखल वजन, $low आ $high केर बीच।';
  }

  @override
  String get goalNotSet => 'एखन नहि राखल';

  @override
  String get goalIs => 'हमर दिनक लक्ष्य, kcal मे';

  @override
  String get goalExample => 'एकटा उदाहरण, दिन मे एतेक kcal';

  @override
  String get goalExampleNote => 'नीचाँ अपन उमेर, लम्बाइ आ वजन भरू।';

  @override
  String get goalExampleOwn => 'जे संख्या अहाँ चाहैत छी, से राखू।';

  @override
  String get goalOwnNote => 'ई संख्या अहाँ अपने चुनलहुँ।';

  @override
  String get goalSplit =>
      'संतुलित दिन: ऊर्जाक 20% प्रोटीन सँ, 50% कार्ब सँ, 30% वसा सँ।';

  @override
  String get forAdults => 'ई कैलकुलेटर वयस्क लोक लेल अछि';

  @override
  String get aboutMe => 'हमरा बारे मे';

  @override
  String get unitYears => 'वर्ष';

  @override
  String get unitKcal => 'kcal दिन मे';

  @override
  String unitHeight(String feet, String inches) {
    return 'cm ($feet ft $inches in)';
  }

  @override
  String get typeYours => 'अपन एतय भरू।';

  @override
  String typeBetween(String min, String max) {
    return '$min सँ $max धरिक संख्या भरू।';
  }

  @override
  String get aimLose => 'घटाएब';

  @override
  String get aimKeep => 'एतबे राखब';

  @override
  String get aimGain => 'बढ़ाएब';

  @override
  String goalSaved(String kcal) {
    return 'अहाँक लक्ष्य दिन मे $kcal kcal अछि';
  }

  @override
  String get removeGoal => 'लक्ष्य हटाउ';

  @override
  String get goalRemoved => 'लक्ष्य हटाओल गेल';

  @override
  String get backupNote => 'अपन डायरी फाइल मे सेव करू, वा वापस आनू';

  @override
  String get backupSave => 'सेव करू';

  @override
  String get backupRestore => 'वापस आनू';

  @override
  String get backupHolds => 'फाइल मे अछि';

  @override
  String get backupHoldsList => 'डायरी आ खेनाइ\nलक्ष्य आ वजन\nसेटिंग';

  @override
  String get backupLeavesOut => 'फाइल मे नहि अछि';

  @override
  String get backupLeavesOutList => 'API कुंजी\nAI केर इतिहास';

  @override
  String get restoreIntro =>
      'बैकअप केँ अहाँक डायरी मे जोड़ैत अछि। किछु नहि मेटाओल जाइत अछि।';

  @override
  String get restoreAdds => 'जोड़ैत अछि';

  @override
  String get restoreAddsList => 'भोजन आ खेनाइ\nलक्ष्य आ वजन';

  @override
  String get restoreKeeps => 'ओहिना रखैत अछि';

  @override
  String get restoreKeepsList => 'अहाँक नव भोजन\nअहाँक API कुंजी\nअहाँक फोटो';

  @override
  String get chooseBackup => 'फाइल चुनू';

  @override
  String get chooseOtherBackup => 'दोसर फाइल चुनबा लेल टैप करू';

  @override
  String get passphraseRepeat =>
      'दोसर बेर टाइप करू, वा जाँचबा लेल आँखि पर टैप करू।';

  @override
  String passphraseHint(int count) {
    return '$count अक्षर वा बेसी। छोट सन वाक्य नीक रहैत अछि।';
  }

  @override
  String passphraseLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count अक्षर आओर',
      one: '$count अक्षर आओर',
    );
    return '$_temp0';
  }

  @override
  String get passphraseGood => 'एतबा काफी अछि। जतेक पैघ, ततेक सुरक्षित।';

  @override
  String get backupLocking => 'ताला लागि रहल अछि';

  @override
  String get backupOpening => 'खुजि रहल अछि';

  @override
  String get backupIs => 'अहाँक बैकअप';

  @override
  String get backupSavedWord => 'सेव भेल';

  @override
  String backupSavedNote(String file) {
    return '$file\nफाइल आ ओकर गुप्त वाक्य केँ दू टा सुरक्षित ठाम राखू।';
  }

  @override
  String mealsRestored(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'भोजन वापस आएल',
      one: 'भोजन वापस आएल',
    );
    return '$_temp0';
  }

  @override
  String get backupNothingNew =>
      'एहि बैकअपक सभ भोजन आ खेनाइ अहाँक डायरी मे पहिनहि सँ छल।';

  @override
  String backupUpToDate(int foods) {
    String _temp0 = intl.Intl.pluralLogic(
      foods,
      locale: localeName,
      other: ', अहाँक अपन $foods खेनाइक संग',
      one: ', अहाँक अपन $foods खेनाइक संग',
      zero: '',
    );
    return 'अहाँक डायरी अपडेट अछि$_temp0।';
  }

  @override
  String get aiSummariesOffline => 'जखन अहाँ चुनब जे के लिखत, तखन शुरू होएत';

  @override
  String get foodISeeMostNote => 'खोजलाक समय ई व्यंजन सभ पहिने अबैत अछि।';

  @override
  String get aiActivityNote => 'सभ अनुरोध, आ Sarvam AI लेल अनुमानित खर्च';

  @override
  String get requestsSoFar => 'एहि सूची मे AI केर अनुरोध';

  @override
  String get costSoFar => 'एहि अनुरोध सभक अनुमानित खर्च';

  @override
  String rupees(String amount) {
    return '₹$amount';
  }

  @override
  String get costNote =>
      'केवल Sarvam, टैक्स सँ पहिने, ओकर दिसम्बर 2026 केर दाम सँ। असली खर्च अहाँक Sarvam अकाउंट मे देखाइत अछि।';

  @override
  String get showOlder => 'पुरान अनुरोध देखाउ';

  @override
  String get historyDeleted => 'इतिहास मेटाओल गेल';

  @override
  String get historyFailed => 'सूची पढ़ल नहि जा सकल।';

  @override
  String get sourcesIntro => 'संख्या कतय सँ अबैत अछि, आ कतेक पक्का अछि।';

  @override
  String get barcodeFoundNote => 'भेटि गेल। मात्रा चुनबा लेल टैप करू।';

  @override
  String goalMacros(String protein, String carbs, String fat) {
    return '$protein g प्रोटीन, $carbs g कार्ब, $fat g वसा';
  }

  @override
  String quickMatchAskTitle(int mb) {
    return '$mb MB डाउनलोड करी?';
  }

  @override
  String get download => 'डाउनलोड करू';

  @override
  String get openingDiary => 'अहाँक डायरी खुजि रहल अछि';

  @override
  String get startFailedAgain =>
      'फोन केँ बन्न कऽ फेर चालू करू, तखन फेर कोशिश करू। अहाँक डायरीक फाइल मे कोनो बदलाव नहि भेल अछि।';

  @override
  String get foodGone => 'ई खेनाइ आब अहाँक फोन मे नहि अछि।';

  @override
  String get goBack => 'वापस जाउ';

  @override
  String get checkServerAndUse => 'सर्वर जाँचू आ चलाउ';

  @override
  String get checkingServer => 'सर्वर जाँचल जा रहल अछि';

  @override
  String get serverKeyStored =>
      'केवल तखन जखन अहाँक सर्वर माँगय। एहि फोनक सुरक्षित स्टोरेज मे राखल जाइत अछि।';

  @override
  String get removeServer => 'ई सर्वर हटाउ';

  @override
  String get serverRemoved => 'सर्वर एहि फोन सँ हटाओल गेल';

  @override
  String get adultConfirmed => 'अहाँक उमेर 18 वर्ष वा बेसी अछि';

  @override
  String consented(String provider) {
    return 'अहाँ ई डेटा $provider केँ पठेबा लेल सहमति देलहुँ';
  }

  @override
  String get quickMatchDamaged => 'फाइल खराब भऽ कऽ आएल। फेर सँ डाउनलोड करू।';

  @override
  String quickMatchFull(int mb) {
    return 'एहि फोन मे जगह बहुत कम अछि। $mb MB खाली करू, फेर आगू बढ़ाउ।';
  }

  @override
  String get cancelDownload => 'डाउनलोड रद्द करू';

  @override
  String get restoreKeepsSettings => 'अहाँक सेटिंग';

  @override
  String get goalNotSaved => 'लक्ष्य सेव नहि भेल';

  @override
  String goalSavedWeight(String kcal, String weight) {
    return 'अहाँक लक्ष्य दिन मे $kcal kcal अछि। वजन सेव भेल: $weight।';
  }

  @override
  String get todayWord => 'आइ';

  @override
  String barsOnly(String day) {
    return 'केवल एक दिन लिखल अछि: $day';
  }

  @override
  String barsOneFull(String day) {
    return 'केवल एकटा पूरा दिन अछि: $day';
  }

  @override
  String barsEnds(String high, String low) {
    return 'सभसँ बेसी $high, सभसँ कम $low';
  }

  @override
  String get barsSame => 'हरेक पूरा दिन एक समान';

  @override
  String barsMeals(int low, int high) {
    return 'दिन मे $low सँ $high भोजन';
  }

  @override
  String barsMealsSame(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count भोजन',
      one: '$count भोजन',
    );
    return 'दिन मे $_temp0';
  }

  @override
  String get weightAboveZero => '0 g सँ बेसी वजन भरू।';

  @override
  String get foodNotSaved => 'खेनाइ सेव नहि भेल';

  @override
  String get searching => 'खोजल जा रहल अछि';

  @override
  String foodsFound(int count, String query) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count खेनाइ',
      one: '$count खेनाइ',
    );
    return '“$query” लेल $_temp0';
  }

  @override
  String saveMealOpen(int count) {
    return 'भोजन सेव करू, $count टा जाँचबाक अछि';
  }

  @override
  String get deleteMeal => 'भोजन मेटाउ';

  @override
  String get savedMealEmpty => 'ई भोजन खाली अछि। खेनाइ जोड़ू वा एकरा मेटाउ।';

  @override
  String get whichMeal => 'ई कोन समयक भोजन अछि?';

  @override
  String get micFailedTitle => 'माइक शुरू नहि भेल';

  @override
  String get micStarting => 'कनेक रुकू';

  @override
  String get micStartingNote => 'माइक शुरू भऽ रहल अछि';

  @override
  String get recordingLost =>
      'रिकॉर्डिंग काज मे नहि आबि सकल। फेर कोशिश करू, वा अपन भोजन टाइप करू।';

  @override
  String get speakMore => 'बाजि कऽ जोड़ू';

  @override
  String get openPhoneSettings => 'फोनक सेटिंग खोलू';

  @override
  String get noCamera => 'कैमरा बन्न अछि';

  @override
  String get cameraDenied =>
      'CaloLens केँ कैमराक अनुमति नहि अछि। फोनक सेटिंग मे अनुमति दिअ, वा गैलरी सँ फोटो चुनू।';

  @override
  String get galleryClosed => 'गैलरी नहि खुजल';

  @override
  String get galleryFailed => 'फेर कोशिश करू, वा फोटो लिअ।';

  @override
  String get photoStays => 'एही फोन पर पढ़ल जाइत अछि। किछु नहि पठाओल जाइत अछि।';

  @override
  String get appFailed => 'ऐप मे किछु गड़बड़ी भेल। फेर कोशिश करू।';

  @override
  String photoAsk(String provider) {
    return 'एकर बदला $provider सँ पूछू';
  }

  @override
  String dayEmpty(String day) {
    return '$day, किछु नहि लिखल अछि';
  }

  @override
  String dayKcal(String day, String kcal) {
    return '$day, $kcal kcal';
  }

  @override
  String dayKcalOf(String day, String kcal, String goal) {
    return '$day, $goal मे सँ $kcal kcal';
  }

  @override
  String get whatDidYouEatYesterday => 'काल्हि अहाँ की खेलहुँ?';

  @override
  String whatDidYouEatOn(String day) {
    return '$day केँ अहाँ की खेलहुँ?';
  }

  @override
  String foodChanged(String food) {
    return '$food बदलल गेल';
  }

  @override
  String triedTimes(int count) {
    return '$count बेर कोशिश भेल।';
  }

  @override
  String get serverNeedsKey => 'अहाँक सर्वर कुंजी माँगैत अछि। एतय भरू।';

  @override
  String get noServerHere =>
      'एहि पता पर कोनो AI सेवा नहि अछि। पता प्रायः /v1 पर खतम होइत अछि।';

  @override
  String setupNotSaved(String provider) {
    return '$provider चलैत अछि, मुदा ई फोन अहाँक सेटअप सेव नहि कऽ सकल। फेर कोशिश करू।';
  }

  @override
  String get aiNotOpened => 'अहाँक AI सेटिंग नहि खुजल।';

  @override
  String get keyNotRemoved => 'कुंजी नहि हटाओल गेल।';

  @override
  String get serverNotRemoved => 'सर्वर नहि हटाओल गेल।';

  @override
  String get setupNotRestored => 'वापस नहि आएल। फेर सँ सेट करू।';

  @override
  String get backupSaveFailed =>
      'बैकअप सेव नहि भेल। फेर कोशिश करू, वा दोसर जगह चुनू।';

  @override
  String get backupReadFailed => 'फाइल पढ़ल नहि जा सकल। एकरा फेर चुनू।';

  @override
  String get backupRestoreFailed =>
      'बैकअप वापस नहि आएल। किछु नहि बदलल गेल। फेर कोशिश करू।';

  @override
  String get backupSaved => 'बैकअप सेव भेल';

  @override
  String get backupNotSaved => 'बैकअप सेव नहि भेल';

  @override
  String get backupRestored => 'बैकअप वापस आएल';

  @override
  String get backupNotRestored => 'बैकअप वापस नहि आएल';

  @override
  String get openAgain => 'खोलू';

  @override
  String get shortcutsFailed => 'अहाँक पसंदीदा आ हालक खेनाइ लोड नहि भेल।';

  @override
  String foodsNotAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count खेनाइ नहि जोड़ल गेल',
      one: '$count खेनाइ नहि जोड़ल गेल',
    );
    return '$_temp0';
  }

  @override
  String get checkEstimate => 'अनुमान जाँचू';

  @override
  String withProtein(String protein) {
    return '$protein g प्रोटीनक संग';
  }

  @override
  String get mealChanged => 'भोजन बदलल गेल';

  @override
  String get micLeftTitle => 'रिकॉर्डिंग रुकि गेल';

  @override
  String get micLeft =>
      'जखन अहाँ ऐप सँ बाहर जाइत छी वा स्क्रीन बन्न भऽ जाइत अछि, तखन ई रुकि जाइत अछि। किछु नहि पठाओल गेल।';

  @override
  String get setupLeft => 'सेटअप सेव नहि भेल';

  @override
  String get photosTitle => 'भोजनक फोटो';

  @override
  String get photosNote => 'ओ सभ भोजन जकर अहाँ फोटो लेलहुँ';

  @override
  String get photosEmpty => 'एखन कोनो फोटो नहि';

  @override
  String get photosEmptyBody =>
      'फोटोक संग भोजन लिखू, तखन ओकरा एतय फेर देखि सकब।';

  @override
  String get photosOff => 'फोटो नहि राखल जाइत अछि';

  @override
  String get photosOffBody =>
      'एकरा चालू करू, तखन अहाँक लिखल हरेक भोजनक फोटो एहि फोन मे रहत।';

  @override
  String get photosFailed => 'अहाँक फोटो पढ़ल नहि जा सकल।';

  @override
  String get photosWhere =>
      'अहाँक फोटो केवल एहि फोन मे अछि। बैकअप मे ओकरो लऽ सकैत छी।';

  @override
  String get photosDeleteAll => 'सभ फोटो मेटाउ';

  @override
  String get photosDeleteAllTitle => 'भोजनक सभ फोटो मेटाबी?';

  @override
  String get photosDeleteAllBody =>
      'अहाँक भोजन आ ओकर कैलोरी ओहिना रहत। फोटो वापस नहि आनल जा सकैत अछि।';

  @override
  String get photosDeleted => 'सभ फोटो मेटाओल गेल';

  @override
  String get photosNotDeleted => 'फोटो सभ नहि मेटाओल गेल। फेर कोशिश करू।';

  @override
  String get photoDelete => 'फोटो मेटाउ';

  @override
  String get photoDeleted => 'फोटो मेटाओल गेल';

  @override
  String get photoNotDeleted => 'फोटो नहि मेटाओल गेल। फेर कोशिश करू।';

  @override
  String get photoKept => 'फोटो सेव भेल';

  @override
  String get photoKeptNote => 'अपन भोजनक सभ फोटो देखू';

  @override
  String get photoOpen => 'अहाँक भोजनक फोटो, एकरा खोलू';

  @override
  String photoOf(int n, int count) {
    return '$count मे सँ फोटो $n';
  }

  @override
  String get engineTitle => 'इंजन';

  @override
  String get engineQuestion => 'के की करैत अछि?';

  @override
  String get engineIntro =>
      'CaloLens केर अपन कोनो सर्वर नहि अछि आ अपन कोनो AI नहि अछि। ई अहाँक अकाउंट पर अहाँक चुनल AI कम्पनी सभक संग काज करैत अछि, आ हरेक काज अलग कम्पनी केँ देल जा सकैत अछि।';

  @override
  String get readAgain => 'पढ़ू आ सहमति दिअ';

  @override
  String get setupTitle => 'अहाँक कुंजी लेल सुझाव';

  @override
  String get setupBest => 'सभसँ नीक परिणाम';

  @override
  String get setupLow => 'सभसँ कम दाम';

  @override
  String get setupOne => 'केवल एक कम्पनी';

  @override
  String get setupOneNote => 'सभ किछु अहाँक चुनल कम्पनी लग जाइत अछि';

  @override
  String setupOnly(String provider) {
    return 'केवल $provider';
  }

  @override
  String get setupOwn => 'अहाँक अपन मेल';

  @override
  String setupAll(String provider) {
    return '$provider: सभ किछु।';
  }

  @override
  String setupAllBut(String provider, String jobs) {
    return '$provider: सभ किछु, एकरा छोड़ि कऽ: $jobs।';
  }

  @override
  String setupPart(String provider, String jobs) {
    return '$provider: $jobs।';
  }

  @override
  String setupRest(String provider) {
    return '$provider: बाँकी सभ।';
  }

  @override
  String andJoin(String first, String last) {
    return '$first आ $last';
  }

  @override
  String get jobsTitle => 'सभ काज';

  @override
  String get jobsUnderstand => 'भोजन केँ चिन्हब';

  @override
  String get jobsDecide => 'सही खेनाइ आ मात्रा चुनब';

  @override
  String get jobsTell => 'अहाँ केँ ओकर बारे मे बताएब';

  @override
  String modelBy(String model, String provider) {
    return '$model, $provider';
  }

  @override
  String get keysTitle => 'अहाँक कुंजी सभ';

  @override
  String get keyReady => 'कुंजी सेव अछि';

  @override
  String get googleNote => 'फोटो, आवाज आ पढ़ि कऽ सुनाएब';

  @override
  String get googleData =>
      'Google केर शर्त कहैत अछि जे ई सेवा पेशेवर वा व्यावसायिक उपयोग लेल अछि, आम उपभोक्ता लेल नहि, आ केवल वयस्क लोक लेल अछि। मुफ्त कुंजी भेला पर Google अपन प्रोडक्ट सुधारबा लेल अहाँक फोटो आ शब्दक उपयोग कऽ सकैत अछि, आ लोक ओकरा पढ़ि सकैत अछि। बिलिंग चालू भेला पर एना नहि होइत अछि। यूरोपीय आर्थिक क्षेत्र (EEA), स्विट्जरलैंड आ यूके मे बिलिंग जरूरी अछि। सहमति देबा सँ पहिने शर्त पढ़ू।';

  @override
  String get readTerms => 'शर्त पढ़ू';

  @override
  String get whichKey => 'हम कोन कुंजी ली?';

  @override
  String get whichKeySarvam =>
      'एक कुंजी: Sarvam AI सभ काज करैत अछि आ भारतीय भाषा लेल बनल अछि। केवल एही AI कम्पनी केँ हम सभ असली भोजनक संग आजमेने छी।';

  @override
  String get whichKeyGoogle =>
      'एक कुंजी: Google सेहो सभ काज करैत अछि आ ओकर मुफ्त प्लान अछि। मुफ्त कुंजी भेला पर Google अहाँक पठाओल चीजक उपयोग कऽ सकैत अछि आ लोक ओकरा पढ़ि सकैत अछि।';

  @override
  String get whichKeyTwo =>
      'दू कुंजी: Sarvam AI आ Google। फोटो Google देखैत अछि, बाँकी सभ काज Sarvam AI करैत अछि।';

  @override
  String get whichKeyOthers =>
      'एतय OpenAI पढ़ि कऽ नहि सुनबैत अछि, आ Anthropic मे आवाजक कोनो काज नहि होइत अछि। ई दुनू Sarvam AI वा Google केर संग सभसँ नीक चलैत अछि।';

  @override
  String get whichKeyHonest =>
      'ई सलाह ओहि बात पर आधारित अछि जे AI कम्पनी सभ अपन मॉडलक बारे मे कहैत अछि, आ Sarvam AI केर हमरा सभक अपन जाँच पर। अलग-अलग AI कम्पनीक बीच फोटोक तुलना हम सभ नहि कएने छी।';

  @override
  String get howTitle => 'CaloLens केना काज करैत अछि';

  @override
  String get howNote => 'फोटो सँ संख्या धरि, एक-एक डेग';

  @override
  String get jobPhotoAbout =>
      'अहाँक फोटो देखैत अछि आ सभ खेनाइक नाम आ मात्रा बतबैत अछि।';

  @override
  String get jobTextAbout =>
      'अहाँक टाइप कएल वा बाजल शब्द पढ़ैत अछि आ खेनाइक नाम बतबैत अछि। जे खेनाइ तालिका मे नहि अछि, ओकर अनुमान सेहो लगबैत अछि।';

  @override
  String get jobPhotoDecisionAbout =>
      'फोटो केँ फेर देखैत अछि आ छोट प्रश्नक जवाब दैत अछि। ई तालिकाक कोन खेनाइ अछि? कतेक अछि? कतेक तेल अछि? जखन ओकरा पक्का नहि बुझाइत अछि, तखन ऐप अहाँ सँ पूछैत अछि।';

  @override
  String get jobTextDecisionAbout =>
      'अहाँक शब्द केँ फेर पढ़ैत अछि आ छोट प्रश्नक जवाब दैत अछि। ई तालिकाक कोन खेनाइ अछि? कतेक तेल अछि? जखन ओकरा पक्का नहि बुझाइत अछि, तखन ऐप अहाँ सँ पूछैत अछि।';

  @override
  String get jobSummaryAbout =>
      'सेव कएल भोजनक बारे मे किछु वाक्य लिखैत अछि, केवल ओहि संख्या सँ जे अहाँ पक्का कएलहुँ।';

  @override
  String get jobSpeechAbout => 'अहाँ जे बजैत छी, से लिखैत अछि।';

  @override
  String get jobVoiceAbout => 'अहाँ केँ सारांश पढ़ि कऽ सुनबैत अछि।';

  @override
  String get jobPhotoOff => 'खेनाइ अहाँ चुनैत छी, वा झटपट पहचान सुझाव दैत अछि';

  @override
  String get jobTextOff => 'एहि फोनक साधारण नियम सँ खेनाइ खोजल जाइत अछि';

  @override
  String get jobDecisionOff =>
      'साधारण नियम सँ चुनल जाइत अछि, आ ऐप अहाँ सँ बेसी पूछैत अछि';

  @override
  String get jobSummaryOff => 'ऐप एकटा साधारण पाँती लिखैत अछि';

  @override
  String get jobSpeechOff => 'एकर बदला अहाँ टाइप करैत छी';

  @override
  String get jobVoiceOff => 'पढ़ि कऽ नहि सुनाओल जाइत अछि';

  @override
  String jobIsOff(String job) {
    return '$job: बन्न';
  }

  @override
  String jobNowBy(String job, String model) {
    return '$job: $model';
  }

  @override
  String get withoutAi => 'AI केर बिना';

  @override
  String get moreProviders => 'आओर AI कम्पनी';

  @override
  String get addKey => 'अपन कुंजी जोड़ू';

  @override
  String get addServer => 'एकर पता जोड़ू';

  @override
  String get suggested => 'सुझाव';

  @override
  String get freeTier => 'मुफ्त प्लान';

  @override
  String get traitStrongest => 'सभसँ सक्षम, मुदा बेसी धीमा आ महग';

  @override
  String get traitBalanced => 'नीक संतुलन';

  @override
  String get traitFast => 'तेज, कम दाम मे';

  @override
  String get traitDecides => 'चुनबा लेल बनल, कतेक भरोसा अछि से बतबैत अछि';

  @override
  String get traitIndian => 'भारतीय भाषा लेल बनल';

  @override
  String priceTokens(String input, String output) {
    return 'पठेबाक $input, जवाबक $output';
  }

  @override
  String priceTokensIn(String input) {
    return 'पठेबाक $input, जवाब मुफ्त';
  }

  @override
  String priceMinute(String price) {
    return 'एक मिनटक $price';
  }

  @override
  String priceCharacters(String price) {
    return '1,000 अक्षरक $price';
  }

  @override
  String get priceNote =>
      'दिसम्बर 2026 केर सूची वला दाम, टैक्स सँ पहिने। आइ केर दाम अहाँक AI कम्पनीक अपन पन्ना पर अछि।';

  @override
  String get openaiNoVoice =>
      'OpenAI पढ़ि कऽ सुनाबय वला अपन मॉडल 6 जनवरी 2027 केँ बन्न कऽ रहल अछि, तेँ CaloLens ओकरा नहि देखबैत अछि।';

  @override
  String cannotDo(String provider) {
    return '$provider लग एहि काज लेल कोनो मॉडल नहि अछि।';
  }

  @override
  String otherModelsOf(String provider) {
    return '$provider केर आओर मॉडल';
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
      'आइ अहाँक AI कम्पनीक सूची मे अछि। CaloLens केर संग एकरा केओ नहि आजमेने अछि।';

  @override
  String get loadingModels => 'आइ केर मॉडल सभ खोजल जा रहल अछि';

  @override
  String get listNotLoaded =>
      'आइ केर सूची लोड नहि भेल। ई ओ मॉडल अछि जकरा ई वर्जन चिन्हैत अछि।';

  @override
  String get serverNoList => 'ई सर्वर अपन मॉडलक कोनो सूची नहि देलक।';

  @override
  String get modelGone => 'ई आब AI कम्पनीक सूची मे नहि अछि। दोसर चुनू।';

  @override
  String get modelNameServer => 'ठीक वैह नाम जे अहाँक सर्वर मे अछि';

  @override
  String get useIt => 'चलाउ';

  @override
  String get pickMainModel => 'कोन मॉडल?';

  @override
  String get speakNotSet =>
      'एखन आवाज केँ टेक्स्ट मे बदलय वला केओ नहि अछि। चुनू जे ई के करत।';

  @override
  String get placePhone => 'एहि फोन पर';

  @override
  String get placeProvider => 'AI कम्पनी लग';

  @override
  String get placeYou => 'अहाँ';

  @override
  String get mapTable => 'खेनाइ तालिका';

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
    return 'एकटा चित्र। अहाँ फोन केँ फोटो, अपन आवाज वा शब्द दैत छी। खेनाइ तालिका, हिसाब आ डायरी फोन मे अछि। फोन $providers सँ मदति माँगैत अछि आ ओकरा वापस शब्द भेटैत अछि।';
  }

  @override
  String get mapWordsOffline =>
      'एकटा चित्र। अहाँ फोन केँ फोटो, अपन आवाज वा शब्द दैत छी। खेनाइ तालिका, हिसाब आ डायरी फोन मे अछि। फोन सँ किछु बाहर नहि जाइत अछि।';

  @override
  String get mapNote =>
      'बाहर जाइत अछि: फोटो, अहाँक आवाज वा शब्द। वापस अबैत अछि: नाम, चुनल जवाब आ वाक्य। कैलोरीक हिसाब फोन लगबैत अछि।';

  @override
  String get mapNoteOffline =>
      'एखन फोन सँ किछु बाहर नहि जाइत अछि। कुंजी रहैत तँ एकर नीचाँ AI कम्पनी देखाइत।';

  @override
  String get howHeadline => 'AI खेनाइक नाम बतबैत अछि। हिसाब फोन लगबैत अछि।';

  @override
  String get howIntro =>
      'थारी मे की अछि, से चिन्हबा मे AI नीक अछि, मुदा ओकर कैलोरी जनबा मे कमजोर अछि। तेँ CaloLens ओकरा सँ नाम आ सही विकल्प पूछैत अछि, आ संख्या खेनाइ तालिका मे देखैत अछि।';

  @override
  String get howSteps => 'एकटा भोजन, एक-एक डेग';

  @override
  String jobIs(String what, String who) {
    return '$what: $who';
  }

  @override
  String get how1 => 'अहाँ भोजन देखबैत छी';

  @override
  String get how1Note => 'फोटो, अपन आवाज वा किछु शब्द सँ।';

  @override
  String get how1Photo =>
      'फोन फोटो केँ छोट करैत अछि आ जतय फोटो लेल गेल छल ओहि जगहक जानकारी हटा दैत अछि।';

  @override
  String get how1Voice =>
      'रिकॉर्डिंग बेसी सँ बेसी 30 सेकंडक होइत अछि आ पठेलाक तुरंत बाद फोन सँ मेटा देल जाइत अछि।';

  @override
  String get how1Other =>
      'खोज, बारकोड आ अहाँक हालक खेनाइ लेल AI केर कोनो जरूरत नहि अछि।';

  @override
  String get how1Scan =>
      'पैकेटक पोषण तालिका फोने पर पढ़ल जाइत अछि। सेव करबा सँ पहिने अहाँ संख्या सभ केँ फोटो सँ मिलबैत छी।';

  @override
  String get how2 => 'खेनाइ सभ केँ नाम भेटैत अछि';

  @override
  String get how2Note =>
      'AI भोजन केँ देखैत अछि आ कहैत अछि, जेना “दालि तड़का, 1 बाटी”।';

  @override
  String get how2More =>
      'ओकरा फोटो वा शब्द, कोन समयक भोजन अछि से, आ अहाँक चुनल इलाकाक खान-पान बताओल जाइत अछि। ओ नाम, मात्रा आ खेनाइ केना बनल अछि से बतबैत अछि।';

  @override
  String get how3 => 'फोन ओकरा खोजैत अछि';

  @override
  String get how3Note => '13,000 सँ बेसी खेनाइक तालिका मे, जे ऐपक भीतर अछि।';

  @override
  String get how3More =>
      'बेसी खेनाइ अमेरिकाक कृषि विभागक डेटा सँ अबैत अछि। भारतीय व्यंजन हमरा सभक अपन रेसिपी अछि, जकर हिसाब ओही डेटा सँ लगाओल गेल अछि आ जकरा एखन धरि तौलि कऽ नहि जाँचल गेल अछि।';

  @override
  String get how3Names =>
      'व्यंजन कतेको भारतीय भाषाक नाम सँ सेहो भेटैत अछि, आ ताहि लेल इंटरनेट कनेक्शन नहि चाही।';

  @override
  String get how3Missing =>
      'जँ कोनो खेनाइ तालिका मे नहि अछि, तँ अहाँ AI सँ ओकर अनुमान पूछि सकैत छी। एहन संख्या पर हरदम AI केर अनुमान लिखल रहैत अछि।';

  @override
  String get how4 => 'सभसँ मिलैत खेनाइ चुनल जाइत अछि';

  @override
  String get how4Note =>
      'ई दालि तड़का अछि वा दालि मखनी? एक बाटी वा दू? AI चुनैत अछि।';

  @override
  String get how4More =>
      'ओ केवल तालिकाक खेनाइ, मात्रा आ तेलक चारि स्तर मे सँ चुनि सकैत अछि। हरेक बेर ओ इहो कहैत अछि जे ओकरा कतेक भरोसा अछि।';

  @override
  String get how4Judge =>
      'चुनबा लेल बनल मॉडल असली संभावना बतबैत अछि। आन कोनो मॉडल केवल अंदाज लगबैत अछि जे ओकरा कतेक भरोसा अछि, तेँ तखन ऐप अहाँ सँ बेसी बेर पूछैत अछि।';

  @override
  String get how5 => 'बाँकी जवाब अहाँ दैत छी';

  @override
  String get how5Note => 'जे पक्का नहि अछि, से छोट प्रश्न बनि जाइत अछि।';

  @override
  String get how5More =>
      'सेव करबा सँ पहिने अहाँ हरेक खेनाइ आ हरेक मात्रा बदलि सकैत छी। जाबत अहाँ सेव नहि करब, किछु सेव नहि होइत अछि।';

  @override
  String get how6 => 'हिसाब फोन लगबैत अछि';

  @override
  String get how6Note =>
      'ओहि खेनाइक 100 g मे जतेक अछि, तकरा वजन सँ गुणा कएल जाइत अछि।';

  @override
  String get how6Hidden =>
      'अहाँ संख्या नुकौने छी, तेँ एतय कोनो उदाहरण नहि देखाओल गेल अछि।';

  @override
  String how6Sum(String portion, String food, String per100, String kcal) {
    return '$food, $portion: 100 g मे $per100 kcal केर हिसाब सँ $kcal kcal होइत अछि।';
  }

  @override
  String get how6Oil =>
      'तेल आ घी सँ सभसँ बेसी अंतर पड़ैत अछि, आ ओकरा देखब सभसँ कठिन अछि। वैह दालि, एतेक तेल वा घीक संग:';

  @override
  String get how7 => 'डायरी ओकरा रखैत अछि';

  @override
  String get how7Note => 'एन्क्रिप्ट कएल, आ केवल एहि फोन मे।';

  @override
  String get how7More =>
      'कोनो अकाउंट नहि अछि आ आन कतहु कोनो कॉपी नहि अछि। बैकअप एकटा फाइल अछि जे अहाँ बनबैत छी।';

  @override
  String get how8 => 'अहाँ केँ सारांश भेटैत अछि';

  @override
  String get how8Note =>
      'अहाँक भाषा मे किछु वाक्य, आ ओकरा पढ़बा लेल एकटा आवाज।';

  @override
  String get how8More =>
      'ओकरा केवल ओ संख्या भेटैत अछि जे अहाँ पक्का कएलहुँ। जँ ओकर लिखल मे कोनो दोसर संख्या वा दोसर भाषा होइत अछि, तँ ऐप ओकरा फेकि दैत अछि आ अपने एकटा साधारण पाँती लिखैत अछि।';

  @override
  String get howLeaves => 'फोन सँ की बाहर जाइत अछि';

  @override
  String get leavesPhoto => 'भोजनक फोटो';

  @override
  String get leavesVoice => 'अहाँक आवाज';

  @override
  String get leavesWords => 'अहाँक शब्द';

  @override
  String get leavesNumbers => 'सारांश लेल भोजनक संख्या आ अहाँक लक्ष्य';

  @override
  String get leavesNobody => 'एतहि रहैत अछि';

  @override
  String get howLimits => 'ई की नहि कऽ सकैत अछि';

  @override
  String get howLimit1 =>
      'फोटो मे तेल, चीनी वा नीचाँ जे अछि से नहि देखाइत अछि। तेँ ऐप पूछैत अछि।';

  @override
  String get howLimit2 =>
      'घरक व्यंजन कहियो ठीक तालिका वला जकाँ नहि होइत अछि। बेसी सही संख्या लेल खेनाइ केँ एक बेर तौलू आ अपन खेनाइ बना कऽ सेव करू।';

  @override
  String get howLimit3 =>
      'AI खेनाइक गलत नाम बता सकैत अछि, आ तैयो पक्का जकाँ कहि सकैत अछि। सेव करबा सँ पहिने नाम सभ देखि लिअ।';

  @override
  String sureWords(int share) {
    return '$share प्रतिशत धरि भरोसा भेला पर ऐप अहाँ सँ पूछैत अछि। ओहि सँ बेसी भेला पर ओ अपने चुनैत अछि, आ अहाँ तखनो बदलि सकैत छी।';
  }

  @override
  String sureBelow(int share) {
    return '$share% सँ कम भरोसा: अहाँ सँ पूछल जाइत अछि';
  }

  @override
  String sureAbove(int share) {
    return '$share% वा बेसी: अहाँ लेल चुनल जाइत अछि';
  }

  @override
  String get priceNoteTokens =>
      '“पठेबाक” आ “जवाबक” दाम दस लाख टोकन लेल अछि। टोकन शब्द वा फोटोक टुकड़ी होइत अछि।';

  @override
  String get appLanguage => 'ऐपक भाषा';

  @override
  String get languageAuto => 'फोन वला भाषा';

  @override
  String get languageBeta => 'बीटा';

  @override
  String get languageChanges =>
      'अहाँक चुनल भाषा सँ ऐपक शब्द, हमरा सभक भारतीय व्यंजनक नाम आ भोजनक सारांश बदलैत अछि। दोसर खेनाइ अंग्रेजी मे रहैत अछि।';

  @override
  String languageSummaryStays(String language) {
    return 'सारांश $language मे रहत। एहि भाषा मे सारांश एखन नहि भेटैत अछि।';
  }

  @override
  String get languageByAi =>
      'ई अनुवाद AI लिखलक अछि, आ एखन धरि कोनो मातृभाषी एकरा नहि जाँचलनि अछि। जाहि पर बीटा लिखल अछि, ताहि मे संभवतः बेसी गलती अछि।';

  @override
  String get languageReport => 'गलती बताउ';

  @override
  String dishName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'roti': 'रोटी (चपाती)',
      'ghee_roti': 'घी वला रोटी',
      'paratha': 'सादा पराठा',
      'aloo_paratha': 'आलू पराठा',
      'naan': 'नान',
      'poori': 'पूरी',
      'jeera_rice': 'जीरा राइस',
      'veg_pulao': 'वेज पुलाव',
      'chicken_biryani': 'चिकन बिरयानी',
      'veg_biryani': 'वेज बिरयानी',
      'khichdi': 'मूँग दालिक खिचड़ी',
      'dal_tadka': 'दालि तड़का',
      'dal_makhani': 'दालि मखनी',
      'rajma': 'राजमा मसाला',
      'chole': 'छोले (चना मसाला)',
      'kadhi': 'कढ़ी',
      'palak_paneer': 'पालक पनीर',
      'paneer_butter_masala': 'पनीर बटर मसाला',
      'matar_paneer': 'मटर पनीर',
      'aloo_gobi': 'आलू गोभी',
      'aloo_sabzi': 'आलूक तरकारी',
      'bhindi_masala': 'भिंडी मसाला',
      'baingan_bharta': 'भाँटाक भरता',
      'chicken_curry': 'चिकन करी',
      'butter_chicken': 'बटर चिकन',
      'tandoori_chicken': 'तंदूरी चिकन',
      'mutton_curry': 'मटन करी',
      'raita': 'खीराक रायता',
      'chicken_65': 'चिकन 65',
      'poha': 'पोहा',
      'samosa': 'समोसा',
      'pakora': 'पियाजुक पकौड़ा',
      'parippu_vada': 'परिप्पु वड़ा (दालि वड़ा)',
      'dhokla': 'ढोकला',
      'besan_chilla': 'बेसन चीला',
      'pav_bhaji': 'पाव भाजी (केवल भाजी)',
      'masala_omelette': 'मसाला ऑमलेट',
      'gulab_jamun': 'गुलाब जामुन',
      'kheer': 'चाउरक खीर',
      'gajar_halwa': 'गाजरक हलुआ',
      'sooji_halwa': 'सूजीक हलुआ',
      'besan_ladoo': 'बेसनक लड्डू',
      'masala_chai_sugar': 'दूध वला चाह, चीनीक संग',
      'masala_chai_plain': 'दूध वला चाह, बिना चीनी',
      'sweet_lassi': 'मीठ लस्सी',
      'buttermilk': 'नोन वला मट्ठा (छाछ)',
      'idli': 'इडली',
      'dosa': 'सादा डोसा',
      'masala_dosa': 'मसाला डोसा',
      'uttapam': 'पियाजु वला उत्तपम',
      'medu_vada': 'मेदु वड़ा',
      'upma': 'सूजीक उपमा',
      'ven_pongal': 'वेन पोंगल',
      'sambar': 'सांभर',
      'rasam': 'रसम',
      'coconut_chutney': 'नारियरक चटनी',
      'lemon_rice': 'नेबो भात',
      'curd_rice': 'दही भात',
      'puttu': 'पुट्टु',
      'kadala_curry': 'कडला करी (कारी चना)',
      'appam': 'अप्पम',
      'idiyappam': 'इडियप्पम',
      'vegetable_stew': 'केरल वेज स्टू',
      'avial': 'अवियल',
      'cabbage_thoran': 'बंधागोभीक थोरन',
      'beans_thoran': 'हरियर बीन्सक थोरन',
      'kerala_parotta': 'केरल परोटा',
      'kerala_fish_curry': 'केरल माछक करी',
      'fish_fry': 'तरल माछ',
      'beef_ularthiyathu': 'केरल बीफ फ्राई',
      'egg_curry': 'अंडा करी',
      'pazham_pori': 'पझम पोरी (केराक पकौड़ा)',
      'banana_chips': 'केरलक केरा चिप्स',
      'semiya_payasam': 'सेवइक पायसम',
      'filter_coffee_sugar': 'फिल्टर कॉफी, चीनीक संग',
      'filter_coffee_plain': 'फिल्टर कॉफी, बिना चीनी',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get changeAmount => 'मात्रा बदलू';

  @override
  String get activityWalks => 'कनेक पैदल चलब वा हल्लुक खेल-कूद';

  @override
  String get activityFeet => 'बहुत काल ठाढ़ रहब वा चलब, वा अधिकांश दिन खेल-कूद';

  @override
  String get activityJob => 'मेहनति वला काज वा कठिन खेल-कूद';

  @override
  String get activityHardest => 'मेहनति वला काज आ कठिन खेल-कूद';

  @override
  String get activityNote =>
      'एहि मे वेट ट्रेनिंग नहि गनू। ओकर प्रश्न आगाँ अछि।';

  @override
  String get weightTraining => 'वेट ट्रेनिंग';

  @override
  String get trainingAge => 'हम कतेक दिन सँ ट्रेनिंग करैत छी';

  @override
  String get trainingUnder2 => '2 वर्ष सँ कम';

  @override
  String get training2to5 => '2 सँ 5 वर्ष';

  @override
  String get trainingOver5 => '5 वर्ष सँ बेसी';

  @override
  String get aimLoseFat => 'चर्बी घटाएब';

  @override
  String get aimBoth => 'दुनू';

  @override
  String get aimMuscle => 'मसल बनाएब';

  @override
  String get aimBothNote =>
      'वजन ओतबे, मुदा चर्बी कम आ मसल बेसी। ई ओहि लोक लेल सभसँ नीक काज करैत अछि जे एखन शुरू कऽ रहल छथि वा जिनकर शरीर मे चर्बी बेसी अछि।';

  @override
  String get paceGentle => 'धीमा';

  @override
  String get paceSteady => 'मध्यम';

  @override
  String get paceFast => 'तेज';

  @override
  String loseAbout(String weight, String percent) {
    return 'सप्ताह मे लगभग $weight कम, अहाँ संभवतः जतेक ऊर्जा खर्च करैत छी ताहि सँ $percent% कम ऊर्जाक संग।';
  }

  @override
  String gainAbout(String weight, String percent) {
    return 'सप्ताह मे लगभग $weight बेसी, अहाँ संभवतः जतेक ऊर्जा खर्च करैत छी ताहि सँ $percent% बेसी ऊर्जाक संग।';
  }

  @override
  String get gainFastNote =>
      'एकटा छोट अध्ययन सँ संकेत भेटैत अछि जे बेसी तेजी सँ वजन बढ़ेला पर मुख्य रूप सँ चर्बी बढ़ैत अछि। बहुतो लोक लेल धीमा गति काफी अछि।';

  @override
  String get bodyFat => 'शरीरक चर्बी';

  @override
  String bodyFatEstimated(String percent) {
    return 'लगभग $percent%, अनुमान सँ';
  }

  @override
  String bodyFatTape(String percent) {
    return 'लगभग $percent%, इंच टेप सँ';
  }

  @override
  String bodyFatOwn(String percent) {
    return '$percent%, अहाँक संख्या';
  }

  @override
  String bodyFatDrawn(String percent) {
    return 'लगभग $percent%, चित्र सँ';
  }

  @override
  String get fromEstimate => 'अनुमान';

  @override
  String get fromTape => 'इंच टेप';

  @override
  String get fromDrawing => 'चित्र';

  @override
  String get bodyFatWhy =>
      'लक्ष्य मे प्रोटीनक हिसाब अहाँक ओहि वजन सँ लगाओल जाइत अछि जाहि मे चर्बी नहि गनल जाइत अछि।';

  @override
  String get bodyFatEstimateNote =>
      'अहाँक लम्बाइ, वजन, उमेर आ लिंग सँ हिसाब लगाओल। ई फॉर्मूला यूरोपक लोकक आँकड़ा सँ बनल छल आ भारतीय लोक लेल प्रायः बहुत कम बतबैत अछि। इंच टेप बेसी नीक अछि।';

  @override
  String get tapeHelp =>
      'गरदनि: टेंटुआ (कंठक उभार) केर ठीक नीचाँ। डाँड़: पुरुष नाभि पर नापू, महिला सभसँ पातर ठाम पर। कूल्हा: सभसँ चाकर ठाम पर। टेप केँ सपाट राखू, मुदा कसू नहि।';

  @override
  String get tapeWrong =>
      'ई संख्या सभ आपस मे मेल नहि खाइत अछि। कृपया एक बेर आओर नापू।';

  @override
  String get bodyFatOwnNote =>
      'कोनो स्कैन वा वजन मशीन सँ। घरक मशीन मे कतेको प्रतिशत अंकक अंतर भऽ सकैत अछि।';

  @override
  String get drawingNote =>
      'ओ चित्र चुनू जे अहाँ सँ सभसँ बेसी मिलैत अछि। ई केवल मोटा-मोटी अंदाज अछि।';

  @override
  String bodyDrawing(String percent) {
    return 'लगभग $percent% चर्बी वला शरीरक रेखाचित्र';
  }

  @override
  String useBodyFat(String percent) {
    return '$percent% राखू';
  }

  @override
  String get waist => 'डाँड़';

  @override
  String get neck => 'गरदनि';

  @override
  String get hips => 'कूल्हा';

  @override
  String get unitPercent => 'प्रतिशत';

  @override
  String get editMacros => 'प्रोटीन, कार्ब, वसा';

  @override
  String macroPart(String percent, String grams, String unit) {
    return 'ऊर्जाक $percent%\nप्रति $unit $grams g';
  }

  @override
  String macroPartShort(String percent) {
    return 'ऊर्जाक $percent%';
  }

  @override
  String energyStays(String kcal) {
    return 'दिनक कुल जोड़ $kcal kcal पर रहैत अछि। एकटा मात्रा बदलला पर दोसर ओकर हिसाब सँ बदलि जाइत अछि।';
  }

  @override
  String get backToSuggested => 'सुझाव पर वापस जाउ';

  @override
  String get noteProteinLow =>
      'अधिकांश वयस्क लोक केँ जतेक प्रोटीन चाही, ई ताहि सँ कम अछि।';

  @override
  String get noteProteinHigh =>
      'अधिकांश लोक केँ एहि सँ बेसी प्रोटीन सँ कोनो अतिरिक्त लाभ नहि होइत अछि।';

  @override
  String get noteFatLow =>
      'जखन 20% सँ कम ऊर्जा वसा सँ भेटैत अछि, तखन शरीर मे जरूरी वसा आ विटामिनक कमी भऽ सकैत अछि।';

  @override
  String get noteFatHigh =>
      'एतेक वसा सँ कार्ब लेल कम जगह बचैत अछि, जखन कि ट्रेनिंग आ रोजक काज कार्ब सँ चलैत अछि।';

  @override
  String get goalTapMacro => 'कोनो मात्रा बदलबा लेल ओहि पर टैप करू।';

  @override
  String get goalLifterProtein =>
      'प्रोटीन बेसी अछि, किएक तँ अहाँ वेट ट्रेनिंग करैत छी। कोनो मात्रा बदलबा लेल ओहि पर टैप करू।';

  @override
  String get goalOwnMacros =>
      'ई मात्रा सभ अहाँ बदलने छी। फेर बदलबा लेल कोनो एकटा पर टैप करू।';

  @override
  String get goalAskDoctor =>
      'जँ अहाँ केँ किडनीक बीमारी वा डायबिटीज अछि, तँ बेसी प्रोटीन खएबा वा कार्ब बदलबा सँ पहिने डॉक्टर सँ पूछू।';

  @override
  String get warnLean =>
      'अहाँक शरीर मे चर्बी पहिनहि सँ कम अछि। आओर घटेला सँ मसल आ स्वास्थ्यक नुकसान भऽ सकैत अछि।';

  @override
  String get moreCarbs => 'ट्रेनिंगक दिन बेसी कार्ब';

  @override
  String moreCarbsNote(String training, String rest) {
    return 'ट्रेनिंगक दिन $training kcal, आन दिन $rest kcal';
  }

  @override
  String get trainingDaysName => 'ट्रेनिंगक दिन';

  @override
  String get unitAWeek => 'सप्ताह मे';

  @override
  String get workout => 'वर्कआउट';

  @override
  String workoutGoOn(String name) {
    return 'आगू बढ़ाउ: $name';
  }

  @override
  String workoutToday(String name) {
    return 'आइ: $name';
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
  String get workoutRunning => 'चलि रहल अछि';

  @override
  String get startWorkout => 'शुरू करू';

  @override
  String get continueWorkout => 'आगू बढ़ाउ';

  @override
  String get finishWorkout => 'वर्कआउट पूरा करू';

  @override
  String get repeatLast => 'पछिला वर्कआउट दोहराउ';

  @override
  String get emptyWorkout => 'खाली वर्कआउट';

  @override
  String get emptyWorkoutNote => 'करैत-करैत व्यायाम चुनैत जाउ';

  @override
  String get nextWorkout => 'अहाँक प्लान मे अगिला';

  @override
  String get otherWorkouts => 'वा कोनो दोसर';

  @override
  String get plans => 'प्लान';

  @override
  String get plansNote =>
      'कोनो प्लान पर चलबा लेल ओहि पर टैप करू। अहाँ हरेक प्लान बदलि सकैत छी।';

  @override
  String get planFullBody => 'फुल बॉडी';

  @override
  String get planFullBodyNote =>
      'सप्ताह मे 3 दिन, जिम मे। नव लोक लेल नीक शुरुआत।';

  @override
  String get planUpperLower => 'अपर आ लोअर बॉडी';

  @override
  String get planUpperLowerNote =>
      'सप्ताह मे 4 दिन, जिम मे। ओहि लोक लेल जे किछु मास ट्रेनिंग कऽ चुकल छथि।';

  @override
  String get planPushPull => 'पुश, पुल, लेग्स';

  @override
  String get planPushPullNote =>
      'सप्ताह मे 6 दिन, जिम मे। ओहि लोक लेल जिनका अनुभव आ समय अछि।';

  @override
  String get planHome => 'घर पर';

  @override
  String get planHomeNote =>
      'सप्ताह मे 3 दिन, बस अपन शरीर, एकटा पिट्ठू बैग आ एकटा कुर्सी सँ।';

  @override
  String get ownPlan => 'हमर अपन प्लान';

  @override
  String get ownPlanNote => 'सभ व्यायाम अपने चुनू';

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
    return 'आब अहाँक प्लान: $name';
  }

  @override
  String get planStopped => 'आब अहाँ कोनो प्लान पर नहि छी';

  @override
  String get planDeleted => 'प्लान मेटाओल गेल';

  @override
  String get deletePlan => 'प्लान मेटाउ';

  @override
  String get copyPlan => 'प्लान कॉपी करू';

  @override
  String copyName(String name) {
    return '$name (कॉपी)';
  }

  @override
  String editPlan(String name) {
    return '$name एडिट करू';
  }

  @override
  String get planName => 'नाम';

  @override
  String get workoutName => 'नाम';

  @override
  String get addWorkout => 'वर्कआउट जोड़ू';

  @override
  String get removeWorkout => 'ई वर्कआउट हटाउ';

  @override
  String get workoutRemoved => 'वर्कआउट हटाओल गेल';

  @override
  String get addExercise => 'व्यायाम जोड़ू';

  @override
  String get exercises => 'व्यायाम';

  @override
  String get searchExercise => 'व्यायाम खोजू';

  @override
  String get noEquipment => 'बिना सामान';

  @override
  String ownExercise(String name) {
    return '“$name” जोड़ू';
  }

  @override
  String get ownExerciseNote => 'अहाँक अपन व्यायामक रूप मे';

  @override
  String get ownExerciseMuscle => 'ई कोन मसल लेल अछि?';

  @override
  String get ownExerciseKind => 'एहि मे अहाँ की लिखब?';

  @override
  String get kindLoad => 'वजन';

  @override
  String get kindBody => 'कतेक बेर';

  @override
  String get kindHold => 'सेकंड';

  @override
  String get kindCardio => 'मिनट';

  @override
  String get muscleChest => 'छाती';

  @override
  String get muscleBack => 'पीठ';

  @override
  String get muscleShoulders => 'कान्ह';

  @override
  String get muscleBiceps => 'बाइसेप्स';

  @override
  String get muscleTriceps => 'ट्राइसेप्स';

  @override
  String get muscleQuads => 'जाँघक अगिला भाग';

  @override
  String get muscleHamstrings => 'जाँघक पछिला भाग';

  @override
  String get muscleGlutes => 'कूल्हा';

  @override
  String get muscleCalves => 'पिंडली';

  @override
  String get muscleCore => 'पेट-डाँड़';

  @override
  String get muscleCardio => 'कार्डियो';

  @override
  String muscleAlso(String main, String others) {
    return '$main, एकर मदति सँ: $others';
  }

  @override
  String repsShort(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n बेर',
      one: '$n बेर',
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
  String get extraWeight => 'अतिरिक्त वजन';

  @override
  String setNumber(String n) {
    return 'सेट $n';
  }

  @override
  String rangeReps(String low, String high) {
    return '$low सँ $high बेर';
  }

  @override
  String rangeSeconds(String low, String high) {
    return '$low सँ $high सेकंड';
  }

  @override
  String rangeMinutes(String low, String high) {
    return '$low सँ $high मिनट';
  }

  @override
  String get heavierNote =>
      'पछिला बेर अहाँ हरेक सेट पूरा कएलहुँ, जतेक बेर करबाक छल ओतेक बेर। आइ वजन कनेक बेसी अछि।';

  @override
  String get addSet => 'सेट जोड़ू';

  @override
  String get deleteSet => 'ई सेट मेटाउ';

  @override
  String get setDeleted => 'सेट मेटाओल गेल';

  @override
  String exerciseRemoved(String name) {
    return '$name हटाओल गेल';
  }

  @override
  String removeExercise(String name) {
    return '$name हटाउ';
  }

  @override
  String setDone(String n, String name, String amount) {
    return '$name केर सेट $n, $amount';
  }

  @override
  String changeSet(String n, String name) {
    return '$name केर सेट $n बदलू';
  }

  @override
  String workoutSaved(String sets) {
    return 'वर्कआउट सेव भेल: $sets';
  }

  @override
  String get workoutNothing => 'कोनो सेट नहि भेल, तेँ किछु सेव नहि भेल';

  @override
  String get workoutDeleted => 'वर्कआउट मेटाओल गेल';

  @override
  String get deleteWorkout => 'वर्कआउट मेटाउ';

  @override
  String get workoutNotInGoal =>
      'ट्रेनिंग मे खर्च भेल ऊर्जा अहाँक खेनाइक मात्रा मे नहि जोड़ल जाइत अछि। अहाँक ट्रेनिंगक दिन सभ दिनक लक्ष्यक हिसाब मे गनल जाइत अछि।';

  @override
  String get workoutCare =>
      'कतहु दर्द हो तँ रुकि जाउ। जँ अहाँ केँ कोनो बीमारी वा चोट अछि, वा अहाँ गर्भवती छी, तँ शुरू करबा सँ पहिने डॉक्टर सँ पूछू।';

  @override
  String get workoutNoExercises => 'पहिल व्यायाम जोड़ू';

  @override
  String get sets => 'सेट';

  @override
  String get least => 'कम सँ कम';

  @override
  String get most => 'बेसी सँ बेसी';

  @override
  String get workoutFailed => 'अहाँक वर्कआउट लोड नहि भेल।';

  @override
  String get workoutGone => 'ई वर्कआउट आब एतय नहि अछि।';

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
  String get setsPerWeek => 'सप्ताह मे हरेक मसलक सेट';

  @override
  String setsRangeNote(String low, String high) {
    return 'दुनू लाइन $low सँ $high सेटक दायरा देखबैत अछि, जे अहाँ लेल नीक मात्रा अछि। जे मसल केवल मदति करैत अछि, ओकर सेट आधा गनल जाइत अछि।';
  }

  @override
  String muscleSets(String muscle, String sets) {
    return '$muscle: सप्ताह मे $sets सेट';
  }

  @override
  String get progress => 'प्रगति';

  @override
  String progressLoad(String unit) {
    return 'एक बेर मे उठि सकय वला सभसँ बेसी वजन, अनुमान, $unit मे';
  }

  @override
  String get progressReps => 'एक सेट मे सभसँ बेसी कतेक बेर';

  @override
  String get progressSeconds => 'सभसँ नमहर सेट, सेकंड मे';

  @override
  String get progressMinutes => 'सभसँ नमहर सेशन, मिनट मे';

  @override
  String get progressSoon =>
      'एहि व्यायाम वला दोसर वर्कआउटक बाद लाइन शुरू होएत।';

  @override
  String get chooseExercise => 'व्यायाम';

  @override
  String progressWords(String n, String low, String high) {
    return '$n वर्कआउट, $low सँ $high धरि';
  }

  @override
  String get weightMissing => 'वजन भरू';

  @override
  String get checkIn => 'प्रगतिक जाँच';

  @override
  String checkInFrom(String day) {
    return 'अहाँक प्रगतिक अगिला जाँचक दिन: $day।';
  }

  @override
  String checkInNeeds(String days, String first, String second) {
    return 'हरेक दू सप्ताह पर CaloLens जाँचि सकैत अछि जे अहाँक लक्ष्य काज कऽ रहल अछि वा नहि। एहि लेल पछिला 14 दिन मे सँ 10 दिनक भोजन (एखन $days) आ हरेक सप्ताह 4 भोरक अहाँक वजन (एखन $first आ $second) लिखल रहबाक चाही।';
  }

  @override
  String get checkInKeep => 'एहिना करैत रहू';

  @override
  String get checkInLess => 'कनेक कम खाउ';

  @override
  String get checkInMore => 'कनेक बेसी खाउ';

  @override
  String get checkInMove => 'कनेक बेसी चलू-फिरू';

  @override
  String get checkInMeet => 'पहिने लक्ष्यक लगीच आउ';

  @override
  String get checkInNumbers => 'अहाँक पछिला दू सप्ताह';

  @override
  String checkInDown(String weight) {
    return 'एक सप्ताह मे अहाँक औसत वजन $weight घटल।';
  }

  @override
  String checkInUp(String weight) {
    return 'एक सप्ताह मे अहाँक औसत वजन $weight बढ़ल।';
  }

  @override
  String get checkInSame => 'अहाँक औसत वजन ओतबे रहल।';

  @override
  String checkInWaist(String length) {
    return 'अहाँक डाँड़ $length कम भेल अछि।';
  }

  @override
  String get checkInWhyKeep =>
      'ई अहाँक लक्ष्य सँ मेल खाइत अछि, तेँ किछु बदलबाक जरूरत नहि अछि।';

  @override
  String get checkInWhyStuck =>
      'अहाँ अपन लक्ष्य पूरा कएलहुँ, मुदा ओहि सँ वजन नहिए जकाँ घटि रहल अछि। प्रोटीन ओतबे रहत, कार्ब आ वसा कनेक कम होएत।';

  @override
  String get checkInWhyGain =>
      'मसल जतेक तेजी सँ बढ़ि सकैत अछि, ई ताहि सँ बेसी तेज अछि। प्रोटीन ओतबे रहत, कार्ब आ वसा कनेक कम होएत।';

  @override
  String get checkInWhyKeepLess =>
      'अहाँ अपन वजन लगभग एतबे राखय चाहैत छी। प्रोटीन ओतबे रहत, कार्ब आ वसा कनेक कम होएत।';

  @override
  String get checkInWhyFast =>
      'ई एतेक तेजी सँ भऽ रहल अछि जे मसल सेहो घटि सकैत अछि। कनेक बेसी खेनाइ ओकरा बचा कऽ रखबा मे मदति करैत अछि।';

  @override
  String get checkInWhySlow =>
      'बेसी मसल बनेबा लेल ई गति बहुत धीमा अछि। कनेक बेसी खेनाइ सँ मदति भेटैत अछि।';

  @override
  String get checkInWhyMove =>
      'अहाँक लक्ष्य पहिनहि सँ सभसँ कम सुरक्षित मात्रा पर अछि। दिन मे लगभग 2,000 डेग बेसी चलि कऽ देखू, वा सप्ताह मे दू बेर 30 मिनट आराम सँ टहलू।';

  @override
  String checkInWhyMeet(String eaten, String goal) {
    return 'अहाँ दिन मे $eaten kcal खेलहुँ, आ अहाँक लक्ष्य $goal अछि। लक्ष्य बदलबा सँ पहिने दू सप्ताह ओकर आओर लगीच अएबाक कोशिश करू।';
  }

  @override
  String get checkInAverage => 'औसत वजन';

  @override
  String checkInWeights(String before, String after) {
    return '$before, फेर $after';
  }

  @override
  String get checkInEaten => 'अहाँ दिन मे खेलहुँ';

  @override
  String get checkInUses => 'अहाँक शरीर दिन मे खर्च करैत अछि, लगभग';

  @override
  String checkInSet(String kcal) {
    return 'लक्ष्य $kcal kcal राखू';
  }

  @override
  String get checkInStay => 'हमर लक्ष्य यैह राखू';

  @override
  String get checkInNote =>
      'अहाँ जे लिखलहुँ, ताहि सँ एही फोन पर हिसाब लगाओल गेल। ई अनुमान अछि, डॉक्टरी सलाह नहि।';

  @override
  String get waistAdd => 'अपन डाँड़क माप जोड़ू';

  @override
  String get waistNote =>
      'पुरुष नाभि पर, महिला सभसँ पातर ठाम पर। भोर मे, मास मे एक वा दू बेर।';

  @override
  String waistSaved(String length) {
    return 'डाँड़क माप सेव भेल: $length';
  }

  @override
  String waistOn(String length, String day) {
    return '$length, $day';
  }

  @override
  String learnedKcal(String kcal) {
    return 'एहि मे दिनक ओ $kcal kcal शामिल अछि जे अहाँक प्रगतिक जाँच सँ पता चलल।';
  }

  @override
  String get guides => 'गाइड';

  @override
  String get guide => 'गाइड';

  @override
  String get guidesIntro =>
      'खान-पान आ ट्रेनिंगक बारे मे छोट लेख, ओहि अध्ययन सभक संग जाहि पर ई आधारित अछि।';

  @override
  String guideMinutes(String n) {
    return 'पढ़बा मे $n मिनट';
  }

  @override
  String get guideStudies => 'एकर पाछाँक अध्ययन';

  @override
  String get guideNext => 'अगिला';

  @override
  String get guideBoth => 'चर्बी घटाउ आ मसल बनाउ';

  @override
  String get guideCalories => 'कैलोरी केना काज करैत अछि';

  @override
  String get guideProtein => 'भारतीय खेनाइ सँ प्रोटीन';

  @override
  String get guideCarbsFat => 'कार्ब आ वसा';

  @override
  String get guideAround => 'वर्कआउटक आगू-पाछू खेनाइ';

  @override
  String get guideTraining => 'ट्रेनिंग केना करू';

  @override
  String get guideCardio => 'कार्डियो आ डेग';

  @override
  String get guideSleep => 'नीन आ तनाव';

  @override
  String get guideSupplements => 'सप्लीमेंट';

  @override
  String get guideProgress => 'प्रगति केँ नापब';

  @override
  String get guidesNote => 'खान-पान, ट्रेनिंग, नीन आ आओर बहुत किछु';

  @override
  String get foodPictures => 'खेनाइक फोटो डाउनलोड करू';

  @override
  String get foodPicturesNote =>
      'छोट फोटो सभ एक संग अबैत अछि, तेँ अहाँ की खाइत छी से ककरो पता नहि चलैत अछि। जखन अहाँ कोनो खेनाइ खोलैत छी, तखन पैघ फोटो लोड होइत अछि।';

  @override
  String pictureBy(String author, String licence) {
    return 'फोटो: $author, $licence';
  }

  @override
  String get pictureCredits => 'खेनाइक फोटो के लेलनि';

  @override
  String get pictureCreditsIntro =>
      'ई फोटो सभ Wikimedia Commons केर स्वयंसेवक सभ सँ अबैत अछि। एकरा छोट कएल गेल अछि, आ किछु फोटो काटल गेल अछि। लाइसेंस देखबा लेल कोनो फोटो पर टैप करू।';

  @override
  String get leavesFood => 'अहाँ कोन खेनाइक फोटो खोलैत छी';

  @override
  String get foodDatabase => 'खेनाइक डेटाबेस';

  @override
  String get foodDatabaseNote => 'सभ खेनाइ, ओकर संख्या आ ओकर फोटो';

  @override
  String get allFoods => 'सभ खेनाइ';

  @override
  String foodCount(int count, String shown) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$shown खेनाइ',
      one: '$count खेनाइ',
    );
    return '$_temp0';
  }

  @override
  String get foodSources => 'स्रोत';

  @override
  String get foodSourcesNote =>
      'जखन दू स्रोत मे एके खेनाइ होइत अछि, तखन खोज मे ओहि स्रोतक खेनाइ देखाइत अछि जे सूची मे ऊपर अछि। अहाँक लिखल भोजन जहिना अछि तहिना रहैत अछि।';

  @override
  String get yourFoods => 'अहाँक खेनाइ';

  @override
  String get yourFoodsNote => 'सदिखन चालू, सदिखन पहिने';

  @override
  String get indianDishes => 'भारतीय व्यंजन';

  @override
  String get packagedFoods => 'पैकेट वला खेनाइ';

  @override
  String get sourceUsdaLong => 'USDA केर खेनाइ डेटा';

  @override
  String moveUp(String name) {
    return '$name केँ ऊपर करू';
  }

  @override
  String moveDown(String name) {
    return '$name केँ नीचाँ करू';
  }

  @override
  String get pictures => 'फोटो';

  @override
  String get picturesAll => 'सभ फोटो एहि फोन मे राखू';

  @override
  String picturesAllNote(String mb) {
    return '$mb MB, Wi-Fi पर सभसँ नीक। नव फोटो अपने आप अबैत रहैत अछि।';
  }

  @override
  String picturesComing(String here, String total) {
    return '$total मे सँ $here आबि गेल';
  }

  @override
  String picturesHere(String total, String mb) {
    return 'सभ $total आबि गेल, $mb MB';
  }

  @override
  String get picturesStopped =>
      'डाउनलोड रुकि गेल। अपन इंटरनेट कनेक्शन जाँचू, तखन फेर कोशिश करू।';

  @override
  String get picturesLook => 'नव फोटो खोजू';

  @override
  String get picturesFresh => 'नव फोटो आबि गेल';

  @override
  String get picturesSame => 'अहाँ लग सभसँ नव फोटो अछि';

  @override
  String get picturesFailed => 'फोटो लोड नहि भेल। अपन इंटरनेट कनेक्शन जाँचू।';

  @override
  String get picturesDelete => 'पैघ फोटो मेटाउ';

  @override
  String get picturesDeleted => 'पैघ फोटो मेटाओल गेल';

  @override
  String get nutrientsShown => 'देखएबाक पोषक तत्व';

  @override
  String get nutrientsShownNote =>
      'प्रोटीन, कार्ब आ वसा केर अलावा। बहुत रास खेनाइ लेल एहि मे सँ किछु केर डेटा नहि अछि।';

  @override
  String get sugar => 'चीनी';

  @override
  String get satFat => 'संतृप्त वसा';

  @override
  String get sodium => 'सोडियम';

  @override
  String get filter => 'फिल्टर';

  @override
  String get filterAll => 'सभ';

  @override
  String get filterEdited => 'एडिट कएल';

  @override
  String get filterHidden => 'नुकाएल';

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
  String get filterClear => 'फिल्टर हटाउ';

  @override
  String filterShow(int count, String shown) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$shown खेनाइ देखाउ',
      one: '$count खेनाइ देखाउ',
      zero: 'कोनो खेनाइ नहि',
    );
    return '$_temp0';
  }

  @override
  String get foodKind => 'खेनाइक प्रकार';

  @override
  String get foodSource => 'स्रोत';

  @override
  String get foodOrder => 'क्रम';

  @override
  String get orderName => 'नाम';

  @override
  String get orderKcal => 'सभसँ बेसी कैलोरी';

  @override
  String get orderProtein => 'सभसँ बेसी प्रोटीन';

  @override
  String get kindFlatbread => 'रोटी आ डोसा';

  @override
  String get kindBread => 'पाउरोटी';

  @override
  String get kindGrain => 'चाउर आ अनाज';

  @override
  String get kindCurry => 'दालि आ करी';

  @override
  String get kindMeat => 'मांस';

  @override
  String get kindFish => 'माछ';

  @override
  String get kindEgg => 'अंडा';

  @override
  String get kindDairy => 'दूध आ दही';

  @override
  String get kindVegetable => 'तरकारी';

  @override
  String get kindFruit => 'फल';

  @override
  String get kindNut => 'मेवा आ बीया';

  @override
  String get kindSweet => 'मिठाइ';

  @override
  String get kindSnack => 'स्नैक्स';

  @override
  String get kindFastFood => 'फास्ट फूड';

  @override
  String get kindHotDrink => 'चाह आ कॉफी';

  @override
  String get kindDrink => 'ठंडा पेय';

  @override
  String get kindFat => 'तेल आ घी';

  @override
  String get kindOther => 'आन';

  @override
  String get noFoodsHere => 'एतय किछु नहि अछि';

  @override
  String get noFoodsYours => 'अहाँ अपने जे खेनाइ जोड़ैत छी, से एतय रहैत अछि।';

  @override
  String get noFoodsEdited =>
      'कोनो खेनाइ खोलू, आ ओकर संख्या, नाम वा फोटो बदलबा लेल “खेनाइ एडिट करू” पर टैप करू।';

  @override
  String get noFoodsFavourites =>
      'कोनो खेनाइक तारा पर टैप करू, तखन ओ एतय भेटत।';

  @override
  String get noFoodsHidden =>
      'जे खेनाइ अहाँ नुकबैत छी, से सभ सूची आ खोज सँ हटि जाइत अछि, आ एतय रहैत अछि।';

  @override
  String get noFoodsFilter =>
      'कोनो खेनाइ मेल नहि खाइत अछि। कम फिल्टर वा दोसर शब्द सँ कोशिश करू।';

  @override
  String get noData => 'डेटा नहि';

  @override
  String get hideFood => 'नुकाउ';

  @override
  String get unhideFood => 'फेर देखाउ';

  @override
  String get foodHidden => 'नुका देल गेल। डायरी मे लिखल भोजन ओहिना रहत।';

  @override
  String get foodShown => 'खेनाइ वापस आबि गेल';

  @override
  String get addToMeal => 'भोजन मे जोड़ू';

  @override
  String get backToOriginal => 'मूल रूप वापस आनू';

  @override
  String get originalBack => 'मूल रूप वापस आबि गेल';

  @override
  String get similarFood => 'एहने दोसर खेनाइ';

  @override
  String updateOldMeals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count पुरान भोजन मे दोसर संख्या अछि।',
      one: '$count पुरान भोजन मे दोसर संख्या अछि।',
    );
    return '$_temp0';
  }

  @override
  String get updateOldMealsYes => 'अपडेट करू';

  @override
  String oldMealsUpdated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count भोजन अपडेट भेल',
      one: '$count भोजन अपडेट भेल',
    );
    return '$_temp0';
  }

  @override
  String get picture => 'फोटो';

  @override
  String get pictureTake => 'फोटो लिअ';

  @override
  String get pictureChoose => 'ऐप सँ चुनू';

  @override
  String get pictureNone => 'कोनो फोटो नहि';

  @override
  String get pictureUsual => 'सामान्य फोटो';

  @override
  String get pictureYours => 'अहाँक फोटो';

  @override
  String get searchPictures => 'फोटो खोजू';

  @override
  String get searchPackaged => 'पैकेट वला खेनाइ ऑनलाइन खोजू';

  @override
  String get searchPackagedNote => 'केवल ई शब्द Open Food Facts लग पठबैत अछि';

  @override
  String packagedNone(String query) {
    return 'Open Food Facts मे “$query” लेल पूरा जानकारी वला कोनो सामान नहि अछि।';
  }

  @override
  String get packagedBusy =>
      'Open Food Facts पर एखन बहुत बेसी खोज भऽ रहल अछि। एक मिनट बाद फेर कोशिश करू।';

  @override
  String get ukBody =>
      'बहुत रास खेनाइक डेटा McCance and Widdowson’s Composition of Foods सँ अछि, जकरा यूके केर सरकार प्रकाशित कएलक अछि। एहि मे सार्वजनिक क्षेत्रक जानकारी अछि, जकर लाइसेंस Open Government Licence v3.0 केर अधीन देल गेल अछि। यूके एहि ऐपक समर्थन नहि करैत अछि। एकर कार्ब मे फाइबर शामिल नहि अछि, USDA केर कार्ब मे शामिल अछि।';

  @override
  String howToDo(String name) {
    return '$name कोना करी';
  }

  @override
  String figureOf(String name, String muscles) {
    return '$name केर चित्र। $muscles।';
  }

  @override
  String get worksMost => 'सभ सँ बेसी काज';

  @override
  String get helps => 'मदति';

  @override
  String get youNeed => 'की चाही';

  @override
  String get gearDumbbell => 'डंबल';

  @override
  String get gearBarbell => 'बारबेल';

  @override
  String get gearMachine => 'मशीन वा केबल';

  @override
  String get stopFigure => 'हरकत रोकू';

  @override
  String get playFigure => 'हरकत देखाऊ';

  @override
  String get figureStart => 'शुरुआत';

  @override
  String get figureEnd => 'अंत';

  @override
  String get tipsUnchecked =>
      'चित्र आ सुझाव CaloLens बनौने अछि। एखन धरि कोनो ट्रेनर एकरा नहि जाँचने छथि।';

  @override
  String get tipsInEnglish => 'सुझाव एखन केवल अंग्रेजी आ हिंदी मे अछि।';

  @override
  String get logScan => 'स्कैन';

  @override
  String get scanTitle => 'पैकेट स्कैन करू';

  @override
  String get scanPoint => 'बारकोड वा पोषण तालिका';

  @override
  String get scanPointTable => 'कैमरा पोषण तालिका दिस करू';

  @override
  String get scanReading => 'तालिका पढ़ल जा रहल अछि, फोन स्थिर राखू';

  @override
  String get scanReadingPhoto => 'फोटो पढ़ल जा रहल अछि';

  @override
  String get scanReadTable => 'एकर बदला तालिका पढ़ू';

  @override
  String get scanNowTable => 'आब पोषण तालिका';

  @override
  String get scanNotFound =>
      'Open Food Facts मे ई बारकोड एखन धरि नहि अछि। कैमरा पोषण तालिका दिस करू। तखन ई खेनाइ अहाँक सूची मे रहत आ फेर काज आओत।';

  @override
  String get scanNoValues =>
      'Open Food Facts मे ई सामान अछि, मुदा एकर पोषणक संख्या नहि अछि वा गलत अछि। कैमरा पैकेटक पोषण तालिका दिस करू।';

  @override
  String get scanTableOffline =>
      'वा कैमरा पोषण तालिका दिस करू। ई बिना इंटरनेट सेहो चलैत अछि।';

  @override
  String get scanType => 'पोषणक संख्या टाइप करू';

  @override
  String get scanUnclear => 'तालिका पढ़ब कठिन अछि';

  @override
  String get scanUnclearTip => 'फोन लग मे आ सोझ राखू, चमक सँ बचा कऽ।';

  @override
  String scanMissing(String names) {
    return 'नहि भेटल: $names।';
  }

  @override
  String get scanNoTable => 'पोषण तालिका नहि भेटल';

  @override
  String get scanNoTableTip =>
      'फोटो मे पूरा तालिका रहबाक चाही। लिखल बात अंग्रेजी मे आ साफ होएबाक चाही।';

  @override
  String scanReadWith(String provider) {
    return '$provider सँ पढ़बाउ';
  }

  @override
  String scanAsking(String provider) {
    return '$provider तालिका पढ़ि रहल अछि';
  }

  @override
  String get scanTableRead => 'तालिका पढ़ि लेल गेल';

  @override
  String get scanNumber => 'वा बारकोड टाइप करू';

  @override
  String get scanAgain => 'फेर स्कैन करू';

  @override
  String get scanTableOpen => 'संख्या जाँचबा लेल टैप करू।';

  @override
  String get scanPrivacy =>
      'तालिका सभ एही फोन पर पढ़ल जाइत अछि। केवल बारकोड नंबर पठाओल जाइत अछि, Open Food Facts लग। एकर डेटा स्वयंसेवक सभ सँ अबैत अछि, तेँ लेबल सँ मिला कऽ जाँचू।';

  @override
  String get scanRowNote => 'पोषण तालिका सँ ई फॉर्म भरैत अछि';

  @override
  String get labelPhoto => 'पोषण तालिका';

  @override
  String get labelPhotoOpen => 'पोषण तालिकाक फोटो, खोलू';

  @override
  String get labelCompare => 'संख्या सभ केँ फोटो सँ मिलाउ।';

  @override
  String labelDoubts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'फोटो सँ मिलाउ। $count संख्या जाँचबाक अछि।',
      one: 'फोटो सँ मिलाउ। 1 संख्या जाँचबाक अछि।',
    );
    return '$_temp0';
  }

  @override
  String get labelCheck => 'जाँचू';

  @override
  String get labelNotRead => 'पढ़ल नहि जा सकल। टाइप करू।';

  @override
  String get hundredMl => '100 ml';

  @override
  String get frontPhoto => 'आगूक भागक फोटो';

  @override
  String get frontNoName =>
      'नाम पढ़ल नहि जा सकल। मुदा ई फोटो आब एहि खेनाइक फोटोक रूप मे रहत।';

  @override
  String get units => 'नापक इकाई';

  @override
  String get unitsMetric => 'मीट्रिक';

  @override
  String get unitsUs => 'अमेरिकी';

  @override
  String get lockBackup => 'गुप्त वाक्य सँ ताला लगाउ';

  @override
  String get lockBackupOn =>
      'जकरा गुप्त वाक्य बुझल अछि, फाइल केवल ओएह खोलि सकैत अछि।';

  @override
  String get lockBackupOff => 'जकरा लग फाइल अछि, ओ एकरा पढ़ि सकैत अछि।';

  @override
  String get backupPhotos => 'भोजनक फोटो जोड़ू';

  @override
  String backupPhotosNote(int count, String size) {
    return '$count फोटो, लगभग $size';
  }

  @override
  String get backupNoPhotos => 'एखन भोजनक कोनो फोटो राखल नहि अछि';

  @override
  String get backupSaving => 'सेव भऽ रहल अछि';

  @override
  String backupSavedOpen(String file) {
    return '$file\nएकरा सुरक्षित ठाम राखू। जकरा लग ई अछि, ओ एकरा पढ़ि सकैत अछि।';
  }

  @override
  String photosRestored(int count) {
    return '$count फोटो फेर अपन भोजनक संग आबि गेल।';
  }

  @override
  String get startSkip => 'छोड़ू';

  @override
  String get startNext => 'आगाँ';

  @override
  String get startNotNow => 'एखन नहि';

  @override
  String get startLater => 'बाद मे';

  @override
  String startPageOf(int n, int all) {
    return '$all मे सँ पृष्ठ $n';
  }

  @override
  String get startSkipped =>
      'अहाँक उत्तर राखल गेल अछि। सेटिंग सँ कखनो आगाँ बढ़ि सकैत छी।';

  @override
  String get typeNumber => 'लिखबाक लेल टैप करू';

  @override
  String get startHello => 'प्रणाम।';

  @override
  String get startHelloNote =>
      'हम सभ तीन टा बिन्दु छी आ हमरा सभक किछु प्रश्न अछि। हर उत्तर बाद मे बदलल जा सकैत अछि।';

  @override
  String get startHaveBackup => 'हमरा लग बैकअप अछि';

  @override
  String get startPlate => 'अहाँक थारी मे की अछि?';

  @override
  String get startPlateNote =>
      'किछु चीज टैप करू। चाहो गनल जाइत अछि। क्षमा करू।';

  @override
  String startPlateAdd(String food, String kcal) {
    return 'थारी मे राखू: $food, $kcal kcal';
  }

  @override
  String get startPlateOff => 'अन्तिम चीज हटाउ';

  @override
  String get startAte => 'हम सत्ते ई खेलहुँ';

  @override
  String get startPlaying => 'बस खेल छल';

  @override
  String get startAteSaved => 'ई अहाँक डायरी मे अछि।';

  @override
  String get startKitchen => 'कोन भनसाघर अपन घर सन लगैत अछि?';

  @override
  String get startKitchenNote =>
      'एहि सँ अहाँक भोजन चिन्हबा मे मदति भेटैत अछि। बाकी सभ सेहो खाउ।';

  @override
  String get startBothKitchens => 'दुनू';

  @override
  String get startAge => 'अहाँक उमेर कतेक अछि?';

  @override
  String get startAgeNote => 'केक मात्र सजावट लेल अछि।';

  @override
  String get startYoung =>
      'कैलोरी कैलकुलेटर मात्र वयस्क लोक लेल अछि, तेँ हम सभ ओ प्रश्न छोड़ि दैत छी। बाकी सभ अहाँक लेल सेहो अछि।';

  @override
  String get startHeight => 'अहाँक लम्बाइ कतेक अछि?';

  @override
  String get startHeightNote => 'हर पल आर ऊँच।';

  @override
  String get startWeight => 'अहाँक वजन कतेक अछि?';

  @override
  String get startWeightNote => 'शुरुआत लेल एकटा संख्या, बस एतबे।';

  @override
  String get startFat => 'आ शरीरक चर्बी?';

  @override
  String get startFatNote =>
      'मोटा-मोटी अनुमान पर्याप्त अछि। एहि सँ सही प्रोटीन तय करबा मे मदति भेटैत अछि।';

  @override
  String get startFatEstimate => 'अनुमान लगा दिअ';

  @override
  String get startFatChoose => 'चुनू वा नापू';

  @override
  String get startMove => 'अहाँ कतेक चलैत-फिरैत छी?';

  @override
  String get startTraining => 'की अहाँ वेट ट्रेनिंग करैत छी?';

  @override
  String get startTrainingNote => 'तरकारीक झोरा नहि गनल जाइत अछि। एखन धरि।';

  @override
  String startTrainingDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'सप्ताह मे $days दिन',
      zero: 'एखन नहि करैत छी',
    );
    return '$_temp0';
  }

  @override
  String get startPlan => 'वर्कआउट प्लान चाही?';

  @override
  String get startPlanNote => 'ई कहैत अछि जे कोन दिन की करबाक अछि।';

  @override
  String get startPlanFits => 'अहाँक दिनक अनुसार';

  @override
  String get startPlanTake => 'ई प्लान अपनाउ';

  @override
  String get startNoPlan => 'कोनो प्लान नहि';

  @override
  String get startAim => 'अहाँ की चाहैत छी?';

  @override
  String get startOwnNumber => 'हमर अपन संख्या अछि';

  @override
  String get startCalculate => 'हमरा लेल हिसाब करू';

  @override
  String get startOwnNote => 'सामान्य दिन मे अहाँ जतेक कैलोरी खाय चाहैत छी।';

  @override
  String get startGoal => 'अहाँक दिन एक संख्या मे';

  @override
  String get startApp => 'एकरा अपन बनाउ';

  @override
  String get startAppNote => 'तीन टा स्विच, हर बिन्दु लेल एकटा।';

  @override
  String get startLock => 'बैकअप फाइल मे ताला लगाउ';

  @override
  String get startAi => 'बाजू वा फोटो लिअ';

  @override
  String get startAiNote =>
      'एकटा वाक्य वा फोटो सँ भोजन दर्ज होइत अछि। एहि लेल कोनो AI सेवाक कुंजी चाही। ओहि सेवा केँ मात्र ओएह भेटैत अछि जे अहाँ पठबैत छी।';

  @override
  String get startAiConnect => 'जोड़ू';

  @override
  String startAiConnected(String name) {
    return '$name जुड़ि गेल अछि।';
  }

  @override
  String get startReady => 'सभ तैयार।';

  @override
  String get startReadyNote => 'बिन्दु सभ आब कनेक सुतत। अहाँ शुरू करू।';

  @override
  String get startNoGoal => 'एखन कोनो लक्ष्य नहि अछि। ई सेटिंग मे भेटत।';

  @override
  String get startAgain => 'शुरुआत फेर सँ चलाउ';

  @override
  String get startAgainNote => 'अहाँक उत्तर भरल रहत आ अहाँक भोजन ओहिना रहत।';

  @override
  String get logHoldTip =>
      'सुझाव: “लिखू” केँ दबा कऽ राखू आ आँगुर ऊपर लऽ जाउ, जल्दी चुनि सकब।';

  @override
  String get notifications => 'सूचना';

  @override
  String get notificationsOff => 'सभ बन्न';

  @override
  String get notificationsNote => 'भोजन, वर्कआउट, वजन आ बैकअप';

  @override
  String get notificationsIntro =>
      'रिमाइंडर एही फोन मे बनैत अछि। एहि मे ई कहियो नहि देखाइत अछि जे अहाँ की खेलहुँ वा अहाँक वजन कतेक अछि।';

  @override
  String get remindMeals => 'भोजन नहि लिखल रहला पर';

  @override
  String get remindMealsNote => 'केवल तखन, जखन ओ भोजन एखनो खाली हो';

  @override
  String remindAt(String time) {
    return '$time पर';
  }

  @override
  String remindUsual(String time) {
    return '$time पर, अहाँक रोजक समयक बाद';
  }

  @override
  String get remindNever => 'अहाँ ई भोजन नहि लिखैत छी';

  @override
  String get remindFollow => 'हमर रोजक समय पर राखू';

  @override
  String get remindWorkout => 'वर्कआउटक दिन';

  @override
  String get remindWorkoutNote => 'अहाँक प्लानक दिन सभ मे';

  @override
  String get remindNoPlan => 'कोनो प्लान चुनला पर शुरू होएत';

  @override
  String get remindRest => 'आरामक समय पूरा भेला पर';

  @override
  String get remindRestNote => 'दू सेटक बीच संकेत, स्क्रीन बन्न रहला पर सेहो';

  @override
  String get remindRestOpen =>
      'केवल तखन, जखन ऐप खुजल हो। स्क्रीन बन्न रहला पर सेहो संकेत लेल फोन मे ठीक समय पर सूचना देबाक अनुमति चाही।';

  @override
  String get remindAllow => 'अनुमति दिअ';

  @override
  String get remindWeight => 'सप्ताह मे एक बेर वजन';

  @override
  String get remindWeightNote => 'केवल तखन, जखन अहाँ 7 दिन सँ वजन नहि लेने होइ';

  @override
  String get remindCheckIn => 'हरेक दू सप्ताह पर प्रगतिक जाँच';

  @override
  String get remindCheckInNote => 'केवल तखन, जखन भोजन आ वजन काफी लिखल हो';

  @override
  String get remindBackup => 'मास मे एक बेर बैकअप';

  @override
  String get remindBackupNote =>
      'केवल तखन, जखन पछिला बैकअपक बाद नव भोजन लिखल गेल हो';

  @override
  String get remindBlocked =>
      'अहाँक फोन CaloLens केर सूचना नहि देखबैत अछि। फोनक सेटिंग मे एकर अनुमति दिअ।';

  @override
  String get remindTest => 'टेस्ट सूचना पठाउ';

  @override
  String get remindTestTitle => 'ई एकटा टेस्ट अछि';

  @override
  String get remindTestBody => 'अहाँक रिमाइंडर एहने देखाएत।';

  @override
  String get remindMissing => 'कोनो रिमाइंडर नहि आएल?';

  @override
  String get remindMissingBody =>
      'किछु फोन बैटरी बचेबा लेल रिमाइंडर रोकि लैत अछि। फोनक सेटिंग खोलू, CaloLens चुनू, आ ओकरा अपने आप शुरू होएबाक आ बैटरीक रोक बिना चलबाक अनुमति दिअ। रिमाइंडर एक घंटा धरि देरी सँ सेहो आबि सकैत अछि।';

  @override
  String get noticeMealBody => 'अहाँ की खेलहुँ? बाजि कऽ कहू, वा फोटो लिअ।';

  @override
  String get noticeWorkout => 'वर्कआउटक दिन';

  @override
  String noticeWorkoutBody(String name) {
    return 'अगिला: $name';
  }

  @override
  String get noticeRest => 'आरामक समय पूरा भेल';

  @override
  String get noticeRestBody => 'आब अगिला सेटक समय अछि';

  @override
  String get noticeWeight => 'वजन लेबाक समय';

  @override
  String get noticeWeightBody =>
      'सप्ताह मे एक बेर काफी अछि। असल बात ट्रेंड अछि।';

  @override
  String get noticeCheckIn => 'दू सप्ताह पूरा भेल';

  @override
  String get noticeCheckInBody => 'देखू जे अहाँक लक्ष्य केहन चलि रहल अछि।';

  @override
  String get noticeBackup => 'बैकअप सेव करू';

  @override
  String get noticeBackupBody => 'अहाँक डायरी केवल एहि फोन मे अछि।';

  @override
  String get startRemind => 'हमरा भोजन लिखब मोन पाड़ि दिअ';

  @override
  String restLeft(String time) {
    return 'आराम: $time';
  }

  @override
  String restOver(String time) {
    return 'आराम $time पहिने पूरा भेल';
  }

  @override
  String restLength(String time) {
    return '$time केर आराम। बदलबा लेल टैप करू।';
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
  String get startNew => 'की कैलोरी गनब अहाँ लेल नव अछि?';

  @override
  String get startNewYes => 'हँ, हमरा बुझाउ';

  @override
  String get startNewYesNote => '5 टा छोट पन्ना';

  @override
  String get startNewNo => 'हम पहिनहुँ कैलोरी गनने छी';

  @override
  String get startNewNoNote => 'मात्र भोजन लिखबाक तरीका';

  @override
  String get startEnergy => 'कैलोरी की होइत अछि?';

  @override
  String get startEnergyNote =>
      'कनेक ऊर्जा। ई खेनाइ सँ भेटैत अछि आ अहाँक शरीर एकरा खर्च करैत अछि, सुतल मे सेहो। ऐप मे एकरा kcal लिखल जाइत अछि।';

  @override
  String get startEnergySame =>
      'एक चम्मच तेल मे लगभग ओतबे ऊर्जा अछि, जतेक एहि मे सँ कोनो एकटा मे:';

  @override
  String get startBalance => 'कम खाएब, ओतबे वा बेसी?';

  @override
  String get startBalanceNote =>
      'अहाँक शरीर जतेक ऊर्जा खर्च करैत अछि, तकर तुलना मे।';

  @override
  String get startLess => 'कम';

  @override
  String get startSame => 'ओतबे';

  @override
  String get startMore => 'बेसी';

  @override
  String get startLessNote => 'किछु सप्ताह मे अहाँक वजन धीरे-धीरे घटैत अछि।';

  @override
  String get startSameNote => 'अहाँक वजन लगभग ओतबे रहैत अछि।';

  @override
  String get startMoreNote => 'किछु सप्ताह मे अहाँक वजन धीरे-धीरे बढ़ैत अछि।';

  @override
  String get startOneDay =>
      'एक दिन सँ बहुत कम अंतर पड़ैत अछि। नून आ पानि सँ सेहो वजन ऊपर-नीचाँ होइत अछि।';

  @override
  String get startThree => 'हम सभ छी प्रोटीन, कार्ब आ वसा।';

  @override
  String get startThreeNote =>
      'खेनाइ मे हम तीनू मिलल रहैत छी। हमरा सभक रंग अहाँ केँ पूरा ऐप मे देखाएत।';

  @override
  String get startProtein =>
      'शरीर केँ बनबैत अछि आ ओकर मरम्मत करैत अछि। दालि, दही, अंडा, पनीर, माछ।';

  @override
  String get startCarbs => 'जल्दी भेटय वला ऊर्जा। भात, रोटी, फल, चीनी।';

  @override
  String get startFatIs => 'कनेक जगह मे बहुत ऊर्जा। तेल, घी, मेवा।';

  @override
  String get startDay => 'दिनक बस एकटा संख्या';

  @override
  String get startDayNote =>
      'अहाँक लक्ष्य बतबैत अछि जे दिन भरि मे लगभग कतेक खेबाक अछि। ई मात्र एकटा उदाहरण अछि।';

  @override
  String startDayOf(Object kcal) {
    return '$kcal मे सँ';
  }

  @override
  String get startDayWeek =>
      'कनेक कम वा बेसी चलैत अछि। पूरा सप्ताह देखल जाइत अछि, एक दिन नहि।';

  @override
  String startLog(Object log) {
    return 'खेलाक बाद “$log” दबाउ';
  }

  @override
  String get startLogNote =>
      'ई ऐप मे सभसँ नीचाँ वला हरियर बटन अछि। एतय आजमा कऽ देखू। किछु सेव नहि होएत।';

  @override
  String get startLogEmpty => 'एतय एखन किछु नहि अछि';

  @override
  String get startWay => 'कोनो तरीका चुनू';

  @override
  String get startWayNote =>
      'आवाज आ फोटो लेल कोनो AI सेवाक कुंजी चाही। ओकर बारे मे हम सभ आगाँ बताएब।';

  @override
  String get startCheck => 'एक बेर जाँचि लिअ';

  @override
  String get startCheckSaid => 'अहाँ कहलहुँ: “दालि आ दू टा रोटी।”';

  @override
  String get startCheckPhoto => 'अहाँ अपन थारीक फोटो लेलहुँ।';

  @override
  String get startCheckSearch => 'अहाँ “दालि” टाइप कएलहुँ।';

  @override
  String get startCheckScan => 'अहाँ कैमरा एकटा पैकेट दिस कएलहुँ।';

  @override
  String get startCheckNote =>
      'कैलोरी खेनाइ तालिका सँ अबैत अछि। ऐप मे कोनो खेनाइ पर टैप कऽ कऽ ओकरा वा ओकर मात्रा बदलि सकैत छी।';

  @override
  String get startLogged => 'बस, एतबे।';

  @override
  String get startLoggedNote =>
      'हर भोजन, नाश्ता आ पेयक बाद एहिना करू। किछु नहि लिखबा सँ अंदाज लिखब नीक अछि।';

  @override
  String get startOtherWay => 'दोसर तरीका आजमाउ';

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
