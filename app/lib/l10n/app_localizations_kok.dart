// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Konkani (`kok`).
class AppLocalizationsKok extends AppLocalizations {
  AppLocalizationsKok([String locale = 'kok']) : super(locale);

  @override
  String get today => 'आयज';

  @override
  String get yesterday => 'काल';

  @override
  String get diary => 'डायरी';

  @override
  String get trends => 'ट्रेंड्स';

  @override
  String get settings => 'सेटिंग्स';

  @override
  String get slotBreakfast => 'नाश्तो';

  @override
  String get slotLunch => 'दनपारचें जेवण';

  @override
  String get slotSnack => 'सांजेचें खाण';

  @override
  String get slotDinner => 'रातचें जेवण';

  @override
  String kcal(String value) {
    return '$value kcal';
  }

  @override
  String get protein => 'प्रोटीन';

  @override
  String get carbs => 'कार्ब्स';

  @override
  String get fatName => 'फॅट';

  @override
  String get fiber => 'फायबर';

  @override
  String get energy => 'ऊर्जा';

  @override
  String unitPiece(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'नग',
      one: 'नग',
    );
    return '$_temp0';
  }

  @override
  String unitKatori(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'वाट्यो',
      one: 'वाटी',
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
      other: 'ग्लास',
      one: 'ग्लास',
    );
    return '$_temp0';
  }

  @override
  String unitPlate(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'प्लेटी',
      one: 'प्लेट',
    );
    return '$_temp0';
  }

  @override
  String unitLadle(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'दवले',
      one: 'दवलो',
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
      other: 'स्लायस',
      one: 'स्लायस',
    );
    return '$_temp0';
  }

  @override
  String unitServing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'वांटे',
      one: 'वांटो',
    );
    return '$_temp0';
  }

  @override
  String get fatNone => 'कांयच ना';

  @override
  String get fatLittle => 'मातशें';

  @override
  String get fatNormal => 'सदचें';

  @override
  String get fatLots => 'खूब';

  @override
  String get fatQuestion => 'तेल, तूप वा लोणी कितलें?';

  @override
  String get sourceUsda => 'USDA';

  @override
  String get sourceUk => 'यूके खाणांचो डेटा';

  @override
  String get sourceRecipe => 'आमची रेसिपी, एक अदमास';

  @override
  String get sourceOff => 'Open Food Facts';

  @override
  String get sourceUser => 'तुमचें खाण';

  @override
  String get sourceAi => 'AI चो अदमास';

  @override
  String get cancel => 'रद्द करात';

  @override
  String get save => 'सेव्ह करात';

  @override
  String get done => 'जालें';

  @override
  String get undo => 'फाटीं घेयात';

  @override
  String get delete => 'डिलीट करात';

  @override
  String get remove => 'काडात';

  @override
  String get add => 'घालात';

  @override
  String get search => 'सोदात';

  @override
  String get clear => 'पुसात';

  @override
  String get tryAgain => 'परत यत्न करात';

  @override
  String mealsLogged(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'जेवणां नोंद जालीं',
      one: 'जेवण नोंद जालें',
    );
    return '$_temp0';
  }

  @override
  String get setGoal => 'दिसाचें ध्येय थारायात';

  @override
  String copyPreviousDay(int count, String day) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$day: $count जेवणां कॉपी करात',
      one: '$day: $count जेवण कॉपी करात',
    );
    return '$_temp0';
  }

  @override
  String copied(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count जेवणां कॉपी जालीं',
      one: '$count जेवण कॉपी जालें',
    );
    return '$_temp0';
  }

  @override
  String get logSpeak => 'सांगात वा टायप करात';

  @override
  String get logPhoto => 'फोटो';

  @override
  String get logSearch => 'सोदात';

  @override
  String added(String food) {
    return '$food घाल्लें';
  }

  @override
  String get amount => 'प्रमाण';

  @override
  String amountInvalid(String least, String most) {
    return '$least ते $most मदलें प्रमाण घालात.';
  }

  @override
  String get addFavourite => 'आवडीच्यांत घालात';

  @override
  String get removeFavourite => 'आवडीच्यांतलें काडात';

  @override
  String get searchHint => 'खाण सोदात';

  @override
  String get favourites => 'आवडीचें';

  @override
  String get recent => 'हालींचें';

  @override
  String get searchFailed => 'सोदपाक जालें ना.';

  @override
  String noResults(String query) {
    return '“$query” मेळूंक ना';
  }

  @override
  String get addOwnFood => 'तुमचें स्वताचें खाण घालात';

  @override
  String get editFood => 'खाणाची म्हायती बदलात';

  @override
  String get notANumber => 'आंकडो घालात.';

  @override
  String get valuesImplausible =>
      'हांचें वजन खाणाच्या वजना परस चड जाता. आंकडे तपासात.';

  @override
  String get aiEstimateNote =>
      'हे आंकडे AI चो अदमास, खाणाच्या डेटाबेसांतले न्हय. सेव्ह करचे आदीं ते तपासात.';

  @override
  String get foodName => 'खाणाचें नांव';

  @override
  String get usualMeasure => 'सदचें माप';

  @override
  String get speakTitle => 'सांगात वा टायप करात';

  @override
  String get speakHint => '2 इडल्यो, सांबार आनी साकर घाल्ली फिल्टर कॉफी';

  @override
  String get listeningStops => 'Listening. It stops when you are quiet.';

  @override
  String transcribing(String provider) {
    return '$provider तुमचें उलोवप बरोवन घेता';
  }

  @override
  String analysing(String provider) {
    return '$provider खाण सोदता';
  }

  @override
  String get matching => 'खाण सोदता';

  @override
  String get speakNeedsProvider => 'AI सेवा जाय. वेंचपाक टॅप करात.';

  @override
  String get micDenied =>
      'CaloLens ॲपाक मायक्रोफोन वापरपाक परवानगी ना. फोनाच्या सेटिंग्सांत ती दियात, वा तुमचें जेवण टायप करात.';

  @override
  String get micFailed => 'परत यत्न करात, वा तुमचें जेवण टायप करात.';

  @override
  String get noFoodInText =>
      'हातूंत खाण मेळूंक ना. पदार्थांचीं नांवां सांगून पळयात, देखीक “2 इडल्यो आनी सांबार”.';

  @override
  String get workOffline => 'ह्या फोनाचेर सोदात';

  @override
  String get findFoods => 'खाण सोदात';

  @override
  String get staysOnPhone => 'ह्याच फोनाचेर सोदतात. कांयच भायर धाडिनात.';

  @override
  String textGoesTo(String provider) {
    return 'तुमचीं उतरां तुमची चावी वापरून $provider कडेन वतात.';
  }

  @override
  String get openAiSettings => 'AI सेटिंग्स उगडात';

  @override
  String get photoTitle => 'जेवणाचो फोटो';

  @override
  String get photoTips => 'मातशे वयल्यान, बऱ्या उजवाडांत.';

  @override
  String get camera => 'कॅमेरा';

  @override
  String get gallery => 'गॅलरी';

  @override
  String get noteOptional => 'टीप (जाय जाल्यार)';

  @override
  String get noteHint => 'तुपांत रांदलें, अर्दें खाल्लें';

  @override
  String get cameraFailed => 'परत यत्न करात, वा गॅलरींतलो फोटो वेंचात.';

  @override
  String get photoUnreadable => 'ही फायल ॲपाक फोटो म्हणून वाचपाक जायना.';

  @override
  String get noFoodInPhoto => 'दुसरो फोटो घेवन पळयात, वा खाण सोदात.';

  @override
  String photoGoesTo(String provider) {
    return 'फोटो तुमची चावी वापरून, लोकेशन काडून, $provider कडेन वता.';
  }

  @override
  String get mealPhoto => 'तुमच्या जेवणाचो फोटो';

  @override
  String get reviewTitle => 'तुमचें जेवण तपासात';

  @override
  String get editMeal => 'जेवण बदलात';

  @override
  String pleaseCheck(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count तपासपाचीं',
      one: 'तपासात',
    );
    return '$_temp0';
  }

  @override
  String get decisionsFailed => 'AI मदींच थांबलें, देखून दरेक खाण तपासात.';

  @override
  String youSaid(String text) {
    return '“$text”';
  }

  @override
  String get workedOutHere => 'ह्याच फोनाचेर हिशोब केलो';

  @override
  String sentTo(String provider) {
    return 'तुमची चावी वापरून $provider कडेन धाडलें';
  }

  @override
  String get addFood => 'खाण घालात';

  @override
  String get photoLimits =>
      'फोटोंत लिपिल्लें तेल वा सकयलें खाण दिसना, देखून प्रमाण हो एक अदमास.';

  @override
  String removed(String food) {
    return '$food काडलें';
  }

  @override
  String get mealDeleted => 'जेवण डिलीट जालें';

  @override
  String get mealNotDeleted => 'जेवण डिलीट जालें ना. परत यत्न करात.';

  @override
  String get changeFood => 'खाण बदलात';

  @override
  String heardAs(String name) {
    return '“$name” वयल्यान';
  }

  @override
  String askFood(String name) {
    return '“$name” म्हणल्यार हातूंतलें खंयचें?';
  }

  @override
  String get somethingElse => 'दुसरें कितेंय';

  @override
  String get askAmount => 'तें कितलें आशिल्लें?';

  @override
  String get askHidden => 'थोडें लिपिल्लें आसूं येता. तें कितलें आशिल्लें?';

  @override
  String noMatch(String name) {
    return '“$name” मेळूंक ना';
  }

  @override
  String chooseFirst(String name) {
    return '“$name” खातीर खाण वेंचात वा तें काडात.';
  }

  @override
  String askForEstimate(String provider) {
    return '$provider कडेन अदमास विचारात';
  }

  @override
  String rangeAndMacros(String low, String high, String protein) {
    return 'अदमासान $low ते $high, $protein g प्रोटीन';
  }

  @override
  String get saveMeal => 'जेवण सेव्ह करात';

  @override
  String get mealMissing => 'हें जेवण आतां तुमचे डायरींत ना.';

  @override
  String get savedTitle => 'जेवण सेव्ह जालें';

  @override
  String get writingSummary => 'सारांश बरयता';

  @override
  String writtenBy(String provider) {
    return 'तुमी खात्री केल्ल्या आंकड्यां वयल्यान $provider कडल्यान बरयल्लो';
  }

  @override
  String get readAloud => 'वाचून दाखयात';

  @override
  String get preparingVoice => 'आवाज तयार करता';

  @override
  String summaryPlain(String foods) {
    return 'तुमी नोंद केलें: $foods.';
  }

  @override
  String summaryTemplate(
    String foods,
    String kcal,
    String protein,
    String carbs,
    String fat,
  ) {
    return '$foods: $kcal kcal, $protein g प्रोटीन, $carbs g कार्ब्स आनी $fat g फॅट.';
  }

  @override
  String get lookUp => 'सोदात';

  @override
  String get barcodeInvalid => 'खाणाच्या बारकोडांत 8 ते 14 आंकडे आसतात.';

  @override
  String get barcodeOffline =>
      'तुमचें इंटरनॅट तपासात. तुमी आदीं स्कॅन केल्लीं उत्पादनां इंटरनॅट नासतनाय चलतात.';

  @override
  String get barcodeUnavailable =>
      'Open Food Facts जाप दिना. मागीर परत यत्न करात.';

  @override
  String get barcodeOff =>
      'हें उत्पादन तुमच्या फोनाचेर सेव्ह ना. तें सोदतना फकत बारकोडाचो नंबर Open Food Facts कडेन धाडटात.';

  @override
  String lastDays(int count) {
    return '$count दीस';
  }

  @override
  String get trendsEmpty => 'हें पान भरपाक कांय जेवणां नोंद करात.';

  @override
  String get weight => 'वजन';

  @override
  String weightInvalid(String least, String most) {
    return '$least ते $most मदलें वजन घालात.';
  }

  @override
  String get goalTitle => 'दिसाचें ध्येय';

  @override
  String get goalCalculate => 'हिशोब करात';

  @override
  String get goalOwn => 'म्हजो आंकडो';

  @override
  String get dailyEnergy => 'म्हजें ध्येय';

  @override
  String get age => 'पिराय';

  @override
  String get height => 'उंचाय';

  @override
  String get sex => 'लिंग';

  @override
  String get sexHelp =>
      'फकत फॉर्म्युल्या खातीर. जाप दिली ना जाल्यार मदलो आंकडो वापरता.';

  @override
  String get female => 'स्त्री';

  @override
  String get male => 'पुरूश';

  @override
  String get preferNotToSay => 'सांगपाचें ना';

  @override
  String get activity => 'म्हजी हालचाल';

  @override
  String get activitySedentary => 'चडसो वेळ बसून';

  @override
  String get pace => 'म्हाका कितें जाय';

  @override
  String get goalAdultsOnly =>
      'हो कॅल्क्युलेटर प्रौढ लोकां खातीर केला. तुमची पिराय 18 वर्सां परस उणी आसल्यार, उपकार करून दोतोराक वा आहारतज्ञाक विचारात.';

  @override
  String perDay(String kcal) {
    return 'दिसाक $kcal kcal';
  }

  @override
  String maintenance(String kcal) {
    return 'तुमी चड करून दिसाक सुमार $kcal kcal वापरतात.';
  }

  @override
  String warnFloor(String kcal) {
    return 'ॲप $kcal kcal परस उणें ध्येय थारायना. हाचे परस उणें खावप ही दोतोरा वांगडा थारावपाची गजाल.';
  }

  @override
  String get warnDeficit =>
      'तुमी चड करून वापरतात ताचे परस हें खूब उणें. सवकास गेल्यार तें चालू दवरप सोंपें जाता.';

  @override
  String get warnUnderweight =>
      'तुमचे उंचायेच्या मानान तुमचें वजन आदींच उणें आसा. आनीक उणें करचे आदीं उपकार करून दोतोरा कडेन उलयात.';

  @override
  String get notMedical =>
      'CaloLens अदमास दिता, वैजकी सल्लो न्हय. तुमी गुरवार वा दुयेंत आसल्यार, वा तुमकां केन्नाय खावपाचो विकार जाल्लो आसल्यार, उपकार करून आदीं तज्ञाक विचारात.';

  @override
  String get saveGoal => 'ध्येय सेव्ह करात';

  @override
  String get inUse => 'वापरांत';

  @override
  String get offlineNow => 'फकत हो फोन';

  @override
  String agreeAgain(String provider) {
    return 'तुमी परत एक फावट संमती दिता मेरेन $provider रावता';
  }

  @override
  String get customServer => 'तुमचो स्वताचो सर्व्हर';

  @override
  String get sarvamNote => 'सगळें, भारतीय भासां खातीर केल्लें';

  @override
  String get openaiNote => 'फोटो आनी उलोवप, वाचून दाखोवप ना';

  @override
  String get anthropicNote => 'फोटो आनी मजकूर, उलोवप ना';

  @override
  String get customNote => 'OpenAI कडेन जुळपी खंयचोय पत्तो';

  @override
  String get sarvamData =>
      'फोटो खातीर Sarvam च्या सर्व्हरांचेर आशिल्लीं उकतीं मॉडेलां वापरतात. AI ट्रेनिंगा विशीं Sarvam चे दस्तावेज एकामेकां कडेन जुळनात. ताचें गोपनीयता धोरण म्हणटा, तुमी न्हयकार दिनात जाल्यार तुमची म्हायती वापरतात. ताचो परवानो म्हणटा, तुमी होकार दिनात जाल्यार ती वापरिनात. तुमच्या Sarvam खात्यांतलें सेटिंग तपासात.';

  @override
  String get openaiData =>
      'तुमची म्हायती कितलो वेळ दवरतात आनी कशी वापरतात हें OpenAI चे स्वताचे नेम थारायतात. संमती दिवचे आदीं ताचें गोपनीयता धोरण वाचात.';

  @override
  String get anthropicData =>
      'तुमची म्हायती कितलो वेळ दवरतात आनी कशी वापरतात हें Anthropic चे स्वताचे नेम थारायतात. डिफॉल्ट मॉडेला खातीर म्हायती 30 दीस दवरची पडटा. संमती दिवचे आदीं ताचें गोपनीयता धोरण वाचात.';

  @override
  String get customData =>
      'जो कोण हो सर्व्हर चलयता, तो तुमी धाडटात तें वाचूं शकता. तुमचो विस्वास आशिल्लोच सर्व्हर वापरात.';

  @override
  String get sendsPhoto =>
      'तपासपाक तुमी वेंचिल्ले जेवणाचे फोटो, ल्हान करून आनी लोकेशन काडून';

  @override
  String get sendsVoice =>
      'आवाजाचीं रेकॉर्डिंगां, जीं हो फोन धाडले उपरांत रोखडींच डिलीट करता';

  @override
  String get sendsNumbers =>
      'तुमी टायप करतात तें आनी तुमी सगळ्यांत चड खातात तें खाण. सारांशा खातीर: सेव्ह केल्लें जेवण, दिसाची बेरीज आनी तुमचें ध्येय';

  @override
  String get neverSends => 'तुमचें वजन वा हेर दिसांचीं जेवणां केन्नाच धाडिनात';

  @override
  String get getKey => 'चावी मेळयात';

  @override
  String get readPrivacyPolicy => 'गोपनीयता धोरण';

  @override
  String get serverAddress => 'सर्व्हराचो पत्तो';

  @override
  String get apiKey => 'API चावी';

  @override
  String get apiKeyOptional => 'API चावी, आसल्यार';

  @override
  String get keySaved => 'चावी सेव्ह आसा. तीच दवरपाक हें रितें सोडात.';

  @override
  String get keyStored =>
      'फकत ह्या फोनाच्या सुरक्षीत स्टोरेजांत दवरतात. वापराचे पयशे तुमची AI सेवा तुमचे कडल्यान घेता.';

  @override
  String get jobPhoto => 'फोटो';

  @override
  String get jobText => 'उतरां';

  @override
  String get jobPhotoDecision => 'फोटो वयल्यान वेंचप';

  @override
  String get jobTextDecision => 'उतरां वयल्यान वेंचप';

  @override
  String get jobSummary => 'सारांश';

  @override
  String get jobSpeech => 'उलयल्लें बरोवप';

  @override
  String get jobVoice => 'वाचून दाखोवप';

  @override
  String get adultConfirm => 'म्हजी पिराय 18 वर्सां वा ताचे परस चड आसा';

  @override
  String consent(String provider) {
    return 'ही म्हायती $provider कडेन धाडपाक म्हजी संमती आसा';
  }

  @override
  String get httpsNeeded => 'https:// सावन सुरू जावपी पत्तो घालात';

  @override
  String get modelNeeded =>
      'ह्या सर्व्हरान वळेरी दिली ना. मॉडेलाचें नांव घालात.';

  @override
  String get keyNeeded => 'तुमची API चावी घालात.';

  @override
  String get checkingKey => 'चावी तपासता';

  @override
  String get checkAndUse => 'चावी तपासून वापरात';

  @override
  String providerReady(String provider) {
    return '$provider तयार आसा';
  }

  @override
  String get keyRemoved => 'चावी ह्या फोना वयल्यान काडली';

  @override
  String get removeKey => 'चावी आनी संमती काडात';

  @override
  String errorAuth(String provider) {
    return '$provider हांणीं चावी मान्य केली ना. ती पुराय आनी अजून चालू आसा काय ना तें तपासात.';
  }

  @override
  String errorPayment(String provider) {
    return 'तुमच्या $provider खात्यांत पयशे उरूंक नात.';
  }

  @override
  String errorRateLimited(String provider) {
    return 'तुमच्या खात्या वयल्यान $provider कडेन खूब चड विनंत्यो येतात. एक मिनीट रावून परत यत्न करात.';
  }

  @override
  String errorModel(String provider) {
    return 'ॲपांत थारायिल्लें मॉडेल $provider वळखना. दुसरें वेंचात.';
  }

  @override
  String errorRefused(String provider) {
    return '$provider हांणीं जाप दिवपाक न्हयकार दिलो. वेगळे तरेन यत्न करात.';
  }

  @override
  String get errorTooLarge => 'हें धाडपाक खूब व्हड आसा. ल्हान फोटो घेवन पळयात.';

  @override
  String errorNetwork(String provider) {
    return '$provider कडेन संपर्क जालो ना. तुमचें इंटरनॅट तपासात.';
  }

  @override
  String errorTimeout(String provider) {
    return '$provider हांणीं जाप दिवपाक खूब वेळ लायलो. परत यत्न करात.';
  }

  @override
  String get errorNoSpeech =>
      'फोन लागीं धरून परत यत्न करात, वा तुमचें जेवण टायप करात.';

  @override
  String errorBadResponse(String provider) {
    return '$provider हांणीं दिल्ली जाप ॲपाक वापरपाक जाली ना. परत यत्न करात.';
  }

  @override
  String errorServer(String provider) {
    return '$provider कडेन आतां कसली तरी अडचण आसा. मागीर परत यत्न करात.';
  }

  @override
  String get errorNotFood => 'AI हें खाण वळखना. तें तुमीच घालात.';

  @override
  String get errorCancelled => 'थांबयलें.';

  @override
  String get backupTitle => 'बॅकअप';

  @override
  String get backupIntro =>
      'एक फायल, सुरक्षीत दवरपाक वा नव्या फोनाचेर व्हरपाक.';

  @override
  String get passphrase => 'पासफ्रेज';

  @override
  String get passphraseAgain => 'तोच परत';

  @override
  String passphraseShort(int count) {
    return 'उण्यांत उणीं $count अक्षरां वापरात.';
  }

  @override
  String get passphraseMismatch => 'दोनूय पासफ्रेज वेगळे आसात.';

  @override
  String get passphraseNeeded => 'बॅकअपाचो पासफ्रेज घालात.';

  @override
  String get passphraseWarning =>
      'शेणिल्लो पासफ्रेज कोणूच परत मेळोवन दिवंक शकना. तो खंय तरी सुरक्षीत जाग्यार बरोवन दवरात.';

  @override
  String get showPassphrase => 'पासफ्रेज दाखयात';

  @override
  String get hidePassphrase => 'पासफ्रेज लिपयात';

  @override
  String get createBackup => 'फायल सेव्ह करात';

  @override
  String get restoreBackup => 'परत हाडात';

  @override
  String get backupNotABackup =>
      'हो CaloLens चो बॅकअप न्हय. दुसरी फायल वेंचात.';

  @override
  String get backupTooNew =>
      'हो बॅकअप चड नव्या आवृत्तीचो. पयलीं CaloLens अपडेट करात.';

  @override
  String get backupWrongPassphrase => 'पासफ्रेज चुकीचो, वा फायल बदलल्या.';

  @override
  String get backupDamaged => 'बॅकअप इबाडला. कांयच बदलूंक ना.';

  @override
  String get summaries => 'सारांश';

  @override
  String get aiSummaries => 'AI सारांश';

  @override
  String get aiSummariesNote =>
      'तुमी खात्री केल्ल्या आंकड्यां वयल्यान तुमची AI सेवा बरयता';

  @override
  String get summaryLanguage => 'सारांशाची भास';

  @override
  String get foodISeeMost => 'हांव चड खातां तें खाण';

  @override
  String get southIndian => 'दक्षिण भारतीय';

  @override
  String get northIndian => 'उत्तर भारतीय';

  @override
  String get privacyAndNumbers => 'गोपनीयता आनी आंकडे';

  @override
  String get hideNumbers => 'आंकडे लिपयात';

  @override
  String get hideNumbersNote => 'कॅलरी पळयनासतना खाल्लें तें नोंद करात';

  @override
  String get keepPhotos => 'जेवणाचे फोटो दवरात';

  @override
  String get keepPhotosNote =>
      'फकत ह्या फोनाचेर. दरेक फोटो तुमी डिलीट करूं शकतात.';

  @override
  String get barcodeLookup => 'पॅकेटांतलीं खाणां ऑनलायन सोदात';

  @override
  String get barcodeLookupNote =>
      'बारकोडाचो नंबर, वा तुमी सोदतात तें उतर, Open Food Facts कडेन धाडटा';

  @override
  String get dataTitle => 'डेटा';

  @override
  String get aiActivity => 'AI कडेन कितें धाडलें';

  @override
  String get privacyIntro =>
      'ही वळेरी तुमच्या फोनाचेरच उरता. फोटो आनी रेकॉर्डिंगां तातूंत दवरिनात.';

  @override
  String get nothingSent => 'वळेरी रिती आसा.';

  @override
  String requests(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count विनंत्यो',
      one: '$count विनंती',
    );
    return '$_temp0';
  }

  @override
  String get latestRequests => 'हालींच्यो विनंत्यो';

  @override
  String get failed => 'जालें ना';

  @override
  String get kindPhoto => 'जेवणाचो फोटो';

  @override
  String get kindText => 'टायप केल्लो वा सांगिल्लो मजकूर';

  @override
  String get kindDecide => 'जेवणा विशीं प्रस्न';

  @override
  String get kindSummary => 'सारांशा खातीर जेवणाचे आंकडे';

  @override
  String get kindSpeech => 'आवाजाचें रेकॉर्डिंग';

  @override
  String get kindVoice => 'वाचून दाखोवपाक सारांशाचो मजकूर';

  @override
  String get kindEstimate => 'खाणाचें नांव';

  @override
  String get deleteHistory => 'हो इतिहास डिलीट करात';

  @override
  String get deleteHistoryBody =>
      'हो डिलीट केल्यार, AI सेवेन कितें दवरिल्लें आसल्यार तें डिलीट जायना.';

  @override
  String get sourcesTitle => 'डेटा आनी परवाने';

  @override
  String get usdaBody =>
      'खूब मुळावीं खाणां अमेरिकेच्या शेतकी खात्या कडल्यान (USDA) येतात. हो डेटा पब्लिक डोमेनांत आसा (CC0). USDA ह्या ॲपाक पाठिंबो दिना.';

  @override
  String get recipesTitle => 'CaloLens च्यो रेसिपी';

  @override
  String get recipesBody =>
      'भारतीय पदार्थांचो हिशोब आमच्यो स्वताच्यो रेसिपी, आनी USDA आनी यूके हांच्या डेटांतले घटक वापरून केला. हे पयले मसुदे, ते अजून कोणेंच वजन करून तपासूंक नात. तुमचें रांदप खूब वेगळें आसूं येता, खास करून तेलाच्या बाबतींत.';

  @override
  String get offBody =>
      'पॅकेटांतलीं खाणां Open Food Facts आनी ताच्या स्वयंसेवकां कडल्यान येतात, ओपन डेटाबेस लायसन्स (ODbL) परवान्या सकयल. तीं हेर खाणां परस वेगळीं दवरतात.';

  @override
  String get rangesTitle => 'कॅलरीच्या पल्ल्या विशीं';

  @override
  String get rangesBody =>
      'जेवण तपासतना तुमकां दिसता तो पल्लो आमी मानून घेतला, ती मेजिल्ली चूक न्हय: वजन केल्ल्या खाणाक सुमार 10%, घरच्या मापांक 20%, टायप केल्ल्या वा सांगिल्ल्या प्रमाणाक 25% आनी फोटोंक 35%.';

  @override
  String databaseVersion(String version) {
    return 'खाणाचो डेटाबेस $version';
  }

  @override
  String get softwareLicences => 'सॉफ्टवेराचे परवाने';

  @override
  String get legalese => 'AGPL-3.0 परवान्या सकयल मुक्त सॉफ्टवेर.';

  @override
  String get welcomeBody =>
      'भारतीय आनी हेर जेवणांच्यो कॅलरी, ह्या फोनाचेर एन्क्रिप्ट केल्ल्यो. खातें ना, CaloLens चो सर्व्हर ना.';

  @override
  String get quickMatch => 'बेगीन सोद';

  @override
  String get quickMatchBody =>
      'ह्याच फोनाचेर फोटो वयल्यान पदार्थ सुचयता, AI सेवा आनी इंटरनॅट नासतना. बरोबर पदार्थ आनी प्रमाण तुमी वेंचतात.';

  @override
  String get quickMatchAskBody =>
      'फायल Hugging Face कडल्यान येता आनी तुमच्या फोनाचेर तितलोच जागो घेता. तुमचो डेटा मर्यादीत आसल्यार Wi-⁠Fi वापरात.';

  @override
  String get quickMatchFailed =>
      'डाउनलोड थांबलें. तुमचें इंटरनॅट तपासात, आनी थांबलें थंयच्यान परत चालू करात.';

  @override
  String quickMatchRemove(int mb) {
    return 'काडात ($mb MB)';
  }

  @override
  String get quickMatchUse => 'ह्या फोनाचेर सुचयात';

  @override
  String get quickMatchPick => 'हातूंतलें खंयचें?';

  @override
  String get quickMatchBroken =>
      'बेगीन सोद ह्या फोनाचेर चलूंक ना. ताचे बदला खाण सोदात.';

  @override
  String get textSource =>
      'पोशण तक्ते PaddlePaddle च्या PP-OCRv6 वरवीं वाचतात, Apache 2.0 परवान्या सकयल. CaloLens न तें फोनां खातीर बदललां.';

  @override
  String get quickMatchSource =>
      'फोटो वयल्यान पदार्थ सुचोवपाक Google चें SigLIP 2 वापरतात. litert-community हांणीं तें फोनां खातीर बदललां, Apache 2.0 परवान्या सकयल.';

  @override
  String downloaded(int percent, int mb) {
    return '$mb MB पयकीं $percent%';
  }

  @override
  String get startFailedTitle => 'तुमची डायरी उगडूंक ना';

  @override
  String get startFailed =>
      'ॲपाचो डेटा उगडटना कितें तरी चुकलें. तुमची डायरी बदलूंक ना.';

  @override
  String get startKeyLost =>
      'तुमची डायरी उगडपाची चावी मेळना वा जुळना. केन्ना केन्ना फोन परत सुरू केल्यार उपेग जाता. तुमचे डायरीची फायल बदलूंक ना.';

  @override
  String get startOver => 'नवी डायरी सुरू करात';

  @override
  String get startOverTitle => 'नवी डायरी सुरू करपाची?';

  @override
  String get startOverBody =>
      'पोरणी डायरी कुशीक दवरतात, डिलीट करिनात, पूण ॲप ती परत वाचूं शकना. तुमचे कडेन बॅकअप फायल आसल्यार, ती तुमी नवे डायरींत परत हाडूं शकतात.';

  @override
  String get addAgain => 'परत घालात';

  @override
  String addedMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count खाणां घाल्लीं',
      one: '$count खाण घाल्लें',
    );
    return '$_temp0';
  }

  @override
  String addTo(String slot) {
    return '$slot हातूंत घालात';
  }

  @override
  String chosen(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count खाणां',
      one: '$count खाण',
    );
    return '$_temp0';
  }

  @override
  String lessOf(String food) {
    return '$food उणें करात';
  }

  @override
  String moreOf(String food) {
    return '$food वाडयात';
  }

  @override
  String quickAdd(String food) {
    return '$food घालात';
  }

  @override
  String quickRemove(String food) {
    return '$food काडात';
  }

  @override
  String get chooseDay => 'दीस वेंचात';

  @override
  String dayLogged(String day) {
    return '$day, नोंद आसा';
  }

  @override
  String get setGoalNote => 'दरेक दीस ध्येया कडेन ताळून पळयात';

  @override
  String get tryExample => 'हातूंतलें एक करून पळयात';

  @override
  String get example1 => '2 इडल्यो आनी सांबार';

  @override
  String get example2 => 'दाळ आनी 2 रोट्यो';

  @override
  String get example3 => '1 प्लेट चिकन बिर्याणी';

  @override
  String get log => 'नोंद करात';

  @override
  String ofGrams(String grams) {
    return '$grams g पयकीं';
  }

  @override
  String get eatenToday => 'kcal आयज खाल्लें';

  @override
  String get eatenThen => 'kcal खाल्लें';

  @override
  String kcalLeft(String kcal) {
    return '$kcal kcal उरल्यात';
  }

  @override
  String kcalOver(String kcal) {
    return '$kcal kcal चड';
  }

  @override
  String goalOf(String kcal) {
    return 'ध्येय $kcal';
  }

  @override
  String get offlineChoice => 'फकत हो फोन';

  @override
  String get offlineChoiceNote =>
      'कांयच भायर धाडिनात. टायप करात, सोदात वा स्कॅन करात';

  @override
  String get aiOff => 'AI बंद आसा';

  @override
  String nowInUse(String provider) {
    return '$provider वापरांत आसा';
  }

  @override
  String whatItGets(String provider) {
    return '$provider कडेन कितें वता';
  }

  @override
  String get whatServerGets => 'तुमच्या सर्व्हरा कडेन कितें वता';

  @override
  String get yourKey => 'तुमची चावी';

  @override
  String get yourServer => 'तुमचो सर्व्हर';

  @override
  String get paste => 'पेस्ट करात';

  @override
  String get nothingToPaste =>
      'पेस्ट करपाक कांयच ना. पयलीं तुमची चावी कॉपी करात.';

  @override
  String get showKey => 'चावी दाखयात';

  @override
  String get hideKey => 'चावी लिपयात';

  @override
  String get modelName => 'मॉडेलाचें नांव';

  @override
  String get modelNameHelp =>
      'तुमच्या सर्व्हराचे वळेरींतल्यान वेंचपाक हें रितें सोडात';

  @override
  String get checkAndSave => 'तपासून सेव्ह करात';

  @override
  String get tickBoth => 'फुडें वचपाक दोनूय चौकटींचेर टिक करात';

  @override
  String get startDiary => 'म्हजी डायरी सुरू करात';

  @override
  String get quickMatchOffer => 'फोटो वयल्यान पदार्थ, इंटरनॅट नासतना';

  @override
  String get quickMatchOn => 'तयार, इंटरनॅट नासतना चलता';

  @override
  String get quickMatchStopped => 'पुराय जावंक ना';

  @override
  String downloadSize(int mb) {
    return '$mb MB डाउनलोड करात';
  }

  @override
  String get continueDownload => 'डाउनलोड परत चालू करात';

  @override
  String get quickMatchRemoveTitle => 'बेगीन सोद काडपाचो?';

  @override
  String quickMatchRemoveBody(int mb) {
    return 'तो परत वापरपाक तुमकां $mb MB परत डाउनलोड करचे पडटले.';
  }

  @override
  String get whatDidYouEat => 'तुमी कितें खाल्लें?';

  @override
  String get typeHint => 'वा टायप करात, देखीक 3 डोसे आनी चटणी';

  @override
  String get speakReady => 'टॅप करून उलयात';

  @override
  String get speakReadyNote => 'तुमी कितें खाल्लें तें तुमचे भाशेंत सांगात';

  @override
  String secondsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count सेकंद उरल्यात',
      one: '$count सेकंद उरला',
    );
    return '$_temp0';
  }

  @override
  String get writingDown => 'बरोवन घेता';

  @override
  String get speakInstead => 'उलोवन सांगात';

  @override
  String get speakSetUp => 'तुमचें जेवण उलोवन सांगात';

  @override
  String get speakAgain => 'परत उलयात';

  @override
  String get noMicrophone => 'मायक्रोफोन बंद आसा';

  @override
  String get photoTipTitle => 'पुराय प्लेट फोटोंत घेयात';

  @override
  String get photoLoading => 'तयार करता';

  @override
  String get otherPhoto => 'दुसरो फोटो वेंचात';

  @override
  String get newPhoto => 'नवो फोटो काडात';

  @override
  String get photoReaders => 'तुमचो फोटो कोण वाचतलो?';

  @override
  String get photoAi => 'AI सेवा';

  @override
  String get photoAiNote =>
      'दरेक खाण आनी ताचें प्रमाण सोदून काडटा. तुमची स्वताची चावी जाय.';

  @override
  String get searchTheFood => 'खाण सोदात';

  @override
  String get noneOfThese => 'हातूंतलें एकूय न्हय? सोदात';

  @override
  String get noFoodTitle => 'खाण मेळूंक ना';

  @override
  String get cameraClosed => 'कॅमेरा उगडूंक ना';

  @override
  String get lookingUp => 'सोदता';

  @override
  String get chooseAmount => 'प्रमाण वेंचात';

  @override
  String get cameraStarting => 'कॅमेरा सुरू जाता';

  @override
  String get scannerDenied =>
      'CaloLens ॲपाक कॅमेरा वापरपाक परवानगी ना. फोनाच्या सेटिंग्सांत ती दियात, वा नंबर टायप करात.';

  @override
  String get scannerFailed => 'परत यत्न करात, वा नंबर टायप करात.';

  @override
  String get lightOn => 'लायट चालू करात';

  @override
  String get lightOff => 'लायट बंद करात';

  @override
  String get barcodeDigits => '8 ते 14 आंकडे';

  @override
  String get barcodeOffTitle => 'ऑनलायन सोद बंद आसा';

  @override
  String get barcodeTurnOn => 'चालू करून सोदात';

  @override
  String get failedKey => 'चावी चलना';

  @override
  String get failedCredit => 'पयशे सोंपले';

  @override
  String get failedBusy => 'खूब चड विनंत्यो';

  @override
  String get failedModel => 'अनवळखी मॉडेल';

  @override
  String get failedNetwork => 'इंटरनॅट ना';

  @override
  String get failedSlow => 'खूब वेळ लागलो';

  @override
  String get failedSpeech => 'उतरां आयकूंक येवंक नात';

  @override
  String get failedOther => 'तें जालें ना';

  @override
  String quickMatchNote(int mb) {
    return 'ह्याच फोनाचेर पदार्थ सुचयता, AI वा इंटरनॅट नासतना. $mb MB.';
  }

  @override
  String get quickMatchLooking => 'ह्या फोनाचेर सोदता';

  @override
  String get kcalInMeal => 'kcal ह्या जेवणांत';

  @override
  String foodsInMeal(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'खाणां ह्या जेवणांत',
      one: 'खाण ह्या जेवणांत',
    );
    return '$_temp0';
  }

  @override
  String get foods => 'खाणां';

  @override
  String get mealNotSaved => 'जेवण सेव्ह जालें ना';

  @override
  String get changesNotSaved => 'बदल सेव्ह जाले नात';

  @override
  String get saveFailed => 'जेवण सेव्ह जालें ना. परत यत्न करात.';

  @override
  String fatNote(String level) {
    return 'तेल वा तूप: $level';
  }

  @override
  String ourGuess(String amount) {
    return 'आमचो अदमास: $amount';
  }

  @override
  String get otherAmount => 'दुसरें';

  @override
  String get noFoodsLeft => 'हें जेवण रितें आसा. सेव्ह करपाक खाण घालात.';

  @override
  String get searchFood => 'तें सोदात';

  @override
  String kcalFrom(String foods) {
    return 'kcal, $foods हातूंतल्यान';
  }

  @override
  String leftToday(String kcal) {
    return 'आयज $kcal kcal उरल्यात';
  }

  @override
  String noSummary(String reason) {
    return 'हे फावट सारांश ना. $reason';
  }

  @override
  String get stopReading => 'वाचप थांबयात';

  @override
  String get kcalUnit => 'kcal';

  @override
  String get searchAnyLanguage => 'खंयचेंय खाण, खंयचीय भास';

  @override
  String get searchAnyLanguageBody => 'सोद इंटरनॅट नासतना चलता. एक करून पळयात:';

  @override
  String get tryEnglish => 'idli';

  @override
  String get tryMalayalam => 'ചോറ്';

  @override
  String get tryHindi => 'दाल';

  @override
  String get noResultsBody =>
      'उणीं अक्षरां वा वेगळें स्पेलिंग घालून पळयात. वा एक फावट तें घालात, म्हणटकच फुडले फावट तें हांगा मेळटलें.';

  @override
  String get dishesNote =>
      'पदार्थ आमच्या स्वताच्या रेसिपींतल्यान येतात, ज्यो अजून मसुदे आसात. मुळावीं खाणां USDA आनी यूके हांचे कडल्यान येतात.';

  @override
  String get tagYours => 'तुमचें';

  @override
  String editNamed(String food) {
    return '$food बदलात';
  }

  @override
  String get chosenFoods => 'वेंचिल्लीं खाणां';

  @override
  String get showChosen => 'वेंचिल्लीं खाणां दाखयात';

  @override
  String takenOut(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count खाणां काडलीं',
      one: '$count खाण काडलें',
    );
    return '$_temp0';
  }

  @override
  String get newFood => 'नवें खाण';

  @override
  String get saveFood => 'खाण सेव्ह करात';

  @override
  String get foodDeleted => 'खाण डिलीट जालें. नोंद केल्लीं जेवणां तशींच उरतात.';

  @override
  String get nameNeeded => 'खाणाक नांव दियात.';

  @override
  String get kcalNeeded => 'kcal घालात.';

  @override
  String get energyIn => 'इतल्यांतली ऊर्जा';

  @override
  String get hundredGrams => '100 g';

  @override
  String oneOf(String unit) {
    return '1 $unit';
  }

  @override
  String oneWeighs(String unit) {
    return '1 $unit: वजन';
  }

  @override
  String get usualWeight => 'हें सदचें वजन. तुमचें वेगळें आसल्यार बदलात.';

  @override
  String get energyWorkedOut =>
      'प्रोटीन, कार्ब्स आनी फॅट हांचे वयल्यान हिशोब केलो';

  @override
  String kcalTooHigh(String grams, String max) {
    return '$grams g खाणांत चडांत चड $max kcal आसतात.';
  }

  @override
  String isForOne(String unit) {
    return 'हें 1 $unit खातीर';
  }

  @override
  String get macros => 'प्रोटीन, कार्ब्स आनी फॅट';

  @override
  String get optional => 'जाय जाल्यार';

  @override
  String macrosAddUp(String kcal, String typed) {
    return 'हांची बेरीज सुमार $kcal kcal जाता, $typed न्हय.';
  }

  @override
  String useKcal(String kcal) {
    return '$kcal kcal वापरात';
  }

  @override
  String get brandAndMeasure => 'ब्रँड आनी माप';

  @override
  String get brand => 'ब्रँड';

  @override
  String get trendsAverage => 'kcal दिसाक, सरासरी';

  @override
  String get trendsTodayOnly => 'kcal आयज आतां मेरेन';

  @override
  String trendsOneDay(String day) {
    return 'kcal, $day';
  }

  @override
  String nearGoal(String goal) {
    return 'तुमच्या $goal ध्येया लागीं.';
  }

  @override
  String underGoal(String kcal, String goal) {
    return 'तुमच्या $goal ध्येया परस $kcal kcal उणें.';
  }

  @override
  String overGoal(String kcal, String goal) {
    return 'तुमच्या $goal ध्येया परस $kcal kcal चड.';
  }

  @override
  String betweenDays(String low, String high) {
    return 'दिसा प्रमाण बदलता: $low ते $high kcal.';
  }

  @override
  String get averageSoon => 'पयल्या पुराय दिसा उपरांत तुमची सरासरी दिसतली.';

  @override
  String fromFullDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count पुराय दिसां वयल्यान.',
      one: '$count पुराय दिसा वयल्यान.',
    );
    return '$_temp0';
  }

  @override
  String get todayLater => 'आयचो दीस सोंपले उपरांत हिशोबांत धरतले.';

  @override
  String factsSoon(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'खाशेलें कितें तें पळोवपाक आनीक $count दीस नोंद करात.',
      one: 'खाशेलें कितें तें पळोवपाक आनीक $count दीस नोंद करात.',
    );
    return '$_temp0';
  }

  @override
  String factTarget(int hit, int days) {
    return '$days दिसां पयकीं $hit दीस ध्येयाचेर';
  }

  @override
  String factTargetNote(String goal) {
    return '$goal परस 10% मेरेन फरक';
  }

  @override
  String factMore(String kcal) {
    return 'दिसाक $kcal kcal चड';
  }

  @override
  String factLess(String kcal) {
    return 'दिसाक $kcal kcal उणें';
  }

  @override
  String factThanBefore(int count) {
    return 'आदल्या $count दिसां परस';
  }

  @override
  String get factSame => 'ऊर्जा सुमार तितलीच';

  @override
  String factAsBefore(int count) {
    return 'आदल्या $count दिसां इतलीच';
  }

  @override
  String factWeekendMore(String kcal) {
    return 'शेनवारा-आयतारा $kcal kcal चड';
  }

  @override
  String factWeekendLess(String kcal) {
    return 'शेनवारा-आयतारा $kcal kcal उणें';
  }

  @override
  String get factWeekendNote => 'सप्तकाच्या हेर दिसां परस';

  @override
  String factHighest(String day) {
    return 'सगळ्यांत चड: $day';
  }

  @override
  String get factHighestToday => 'आयज सगळ्यांत चड';

  @override
  String factProtein(String grams) {
    return 'दिसाक प्रोटीन $grams g';
  }

  @override
  String factProteinShort(String grams) {
    return '$grams g उणें';
  }

  @override
  String get factProteinNear => 'तुमच्या ध्येया लागीं';

  @override
  String get factProteinReached => 'ध्येय गांठलें';

  @override
  String get touchBar => 'दीस पळोवपाक पट्टीचेर टॅप करात';

  @override
  String get notLogged => 'नोंद ना';

  @override
  String get todaySoFar => 'आयज आतां मेरेन';

  @override
  String get goalWord => 'ध्येय';

  @override
  String get averageWord => 'सरासरी';

  @override
  String openDay(String day) {
    return '$day उगडात';
  }

  @override
  String barsWords(int days, String said, int empty) {
    String _temp0 = intl.Intl.pluralLogic(
      empty,
      locale: localeName,
      other: '$empty दीस नोंद ना.',
      one: '$empty दीस नोंद ना.',
      zero: 'दरेक दिसा नोंद आसा.',
    );
    return '$days दिसांचो पट्ट्यांचो आलेख. $said. $_temp0';
  }

  @override
  String get averageDay => 'सरासरी दीस';

  @override
  String get macroShare =>
      'दरेक कार्ड तुमचे ऊर्जेंतल्या ताच्या वांट्या इतलें भरता.';

  @override
  String daysWithMeals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'दीस जेवणाची नोंद आसा',
      one: 'दीस जेवणाची नोंद आसा',
    );
    return '$_temp0';
  }

  @override
  String ofLastDays(int count) {
    return 'निमाण्या $count दिसां पयकीं.';
  }

  @override
  String factInARow(int count) {
    return 'फाटोफाट $count दीस नोंद केली';
  }

  @override
  String get upToToday => 'आयज मेरेन';

  @override
  String get upToYesterday => 'काल मेरेन';

  @override
  String factMost(String meal) {
    return '$meal: सगळ्यांत चड फावटीं नोंद';
  }

  @override
  String onDays(int count) {
    return '$count दीस';
  }

  @override
  String mealCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count जेवणां',
      one: '$count जेवण',
    );
    return '$_temp0';
  }

  @override
  String get trendsEmptyTitle => 'तुमचें सप्तक पळयात';

  @override
  String get lookBack => 'आनीक फाटले दीस पळयात, वा जेवण नोंद करात.';

  @override
  String get highestWord => 'सगळ्यांत चड कॅलरीचो दीस';

  @override
  String get logMeal => 'जेवण नोंद करात';

  @override
  String nothingInDays(int count) {
    return 'निमाण्या $count दिसांनी कांयच ना';
  }

  @override
  String showDays(int count) {
    return '$count दीस दाखयात';
  }

  @override
  String get trendsFailed => 'तुमचे दीस लोड जाले नात. तुमची डायरी बदलूंक ना.';

  @override
  String get weightFailed => 'तुमचें वजन लोड जालें ना.';

  @override
  String get weightFirst => 'तुमचें वजन घालात';

  @override
  String get weightFirstNote => 'काळा प्रमाण तें कशें बदलता तें पळयात';

  @override
  String weightLess(String weight, String day) {
    return '$day दिसा परस $weight उणें';
  }

  @override
  String weightMore(String weight, String day) {
    return '$day दिसा परस $weight चड';
  }

  @override
  String weightSame(String day) {
    return 'सुमार $day दिसा इतलेंच';
  }

  @override
  String get weightNow => 'आयचें वजन';

  @override
  String get weightChangeToday => 'आयचें वजन बदलात';

  @override
  String get weightSaved => 'वजन सेव्ह जालें';

  @override
  String get weightDeleted => 'वजन डिलीट जालें';

  @override
  String weightDelete(String day) {
    return '$day दिसाचें वजन डिलीट करात';
  }

  @override
  String weightWords(int count, String low, String high) {
    return 'तुमच्या वजनाचो रेशेचो आलेख. $low ते $high मदीं $count नोंदी.';
  }

  @override
  String get goalNotSet => 'अजून थारावंक ना';

  @override
  String get goalIs => 'म्हजें दिसाचें ध्येय, kcal';

  @override
  String get goalExample => 'एक देख, दिसाक kcal';

  @override
  String get goalExampleNote => 'सकयल तुमची पिराय, उंचाय आनी वजन घालात.';

  @override
  String get goalExampleOwn => 'तुमकां वापरपाचो आंकडो घालात.';

  @override
  String get goalOwnNote => 'हो आंकडो तुमी स्वता वेंचला.';

  @override
  String get goalSplit =>
      'समतोल दीस: 20% ऊर्जा प्रोटीनांतल्यान, 50% कार्ब्सांतल्यान, 30% फॅटांतल्यान.';

  @override
  String get forAdults => 'कॅल्क्युलेटर प्रौढ लोकां खातीर';

  @override
  String get aboutMe => 'म्हजे विशीं';

  @override
  String get unitYears => 'वर्सां';

  @override
  String get unitKcal => 'kcal दिसाक';

  @override
  String unitHeight(String feet, String inches) {
    return 'cm ($feet ft $inches in)';
  }

  @override
  String get typeYours => 'तुमचो आंकडो हांगा घालात.';

  @override
  String typeBetween(String min, String max) {
    return '$min ते $max मदलो आंकडो वापरात.';
  }

  @override
  String get aimLose => 'उणें करप';

  @override
  String get aimKeep => 'तशेंच';

  @override
  String get aimGain => 'वाडोवप';

  @override
  String goalSaved(String kcal) {
    return 'तुमचें ध्येय दिसाक $kcal kcal आसा';
  }

  @override
  String get removeGoal => 'ध्येय काडात';

  @override
  String get goalRemoved => 'ध्येय काडलें';

  @override
  String get backupNote => 'तुमची डायरी फायलींत सेव्ह करात, वा परत हाडात';

  @override
  String get backupSave => 'सेव्ह करात';

  @override
  String get backupRestore => 'परत हाडात';

  @override
  String get backupHolds => 'फायलींत आसा';

  @override
  String get backupHoldsList => 'डायरी आनी खाणां\nध्येय आनी वजन\nसेटिंग्स';

  @override
  String get backupLeavesOut => 'फायलींत ना';

  @override
  String get backupLeavesOutList => 'API चाव्यो\nAI इतिहास';

  @override
  String get restoreIntro => 'तुमचे डायरींत बॅकअप घालता. कांयच डिलीट जायना.';

  @override
  String get restoreAdds => 'घालता';

  @override
  String get restoreAddsList => 'जेवणां आनी खाणां\nध्येयां आनी वजन';

  @override
  String get restoreKeeps => 'तशेंच दवरता';

  @override
  String get restoreKeepsList =>
      'तुमचीं नवीं जेवणां\nतुमच्यो API चाव्यो\nतुमचे फोटो';

  @override
  String get chooseBackup => 'फायल वेंचात';

  @override
  String get chooseOtherBackup => 'दुसरी फायल वेंचपाक टॅप करात';

  @override
  String get passphraseRepeat =>
      'तो दुसरे फावट टायप करात, वा तपासपाक दोळ्याचेर टॅप करात.';

  @override
  String passphraseHint(int count) {
    return '$count वा चड अक्षरां. एक ल्हान वाक्य बरें चलता.';
  }

  @override
  String passphraseLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'आनीक $count अक्षरां',
      one: 'आनीक $count अक्षर',
    );
    return '$_temp0';
  }

  @override
  String get passphraseGood => 'लांबाय पुरो. आनीक लांब केल्यार चड सुरक्षीत.';

  @override
  String get backupLocking => 'कुलूप घालता';

  @override
  String get backupOpening => 'उगडटा';

  @override
  String get backupIs => 'तुमचो बॅकअप';

  @override
  String get backupSavedWord => 'सेव्ह जाला';

  @override
  String backupSavedNote(String file) {
    return '$file\nफायल आनी तिचो पासफ्रेज दोन सुरक्षीत जाग्यांनी दवरात.';
  }

  @override
  String mealsRestored(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'जेवणां परत हाडलीं',
      one: 'जेवण परत हाडलें',
    );
    return '$_temp0';
  }

  @override
  String get backupNothingNew =>
      'ह्या बॅकअपांतलीं सगळीं जेवणां आनी खाणां तुमचे डायरींत आदींच आशिल्लीं.';

  @override
  String backupUpToDate(int foods) {
    String _temp0 = intl.Intl.pluralLogic(
      foods,
      locale: localeName,
      other: ', तातूंत तुमचीं स्वताचीं $foods खाणां आसात',
      one: ', तातूंत तुमचें स्वताचें $foods खाण आसा',
      zero: '',
    );
    return 'तुमची डायरी अपडेट आसा$_temp0.';
  }

  @override
  String get aiSummariesOffline =>
      'सारांश कोणें बरोवपाचो तें वेंचले उपरांत सुरू जाता';

  @override
  String get foodISeeMostNote => 'सोदतना हे पदार्थ पयलीं येतात.';

  @override
  String get aiActivityNote => 'दरेक विनंती, आनी Sarvam AI खातीर अदमासाचो खर्च';

  @override
  String get requestsSoFar => 'ह्या वळेरींतल्यो AI विनंत्यो';

  @override
  String get costSoFar => 'ह्या विनंत्यांचो अदमासाचो खर्च';

  @override
  String rupees(String amount) {
    return '₹$amount';
  }

  @override
  String get costNote =>
      'फकत Sarvam, कर धरिनासतना, ताच्या डिसेंबर 2026 च्या दरां प्रमाण. खरो खर्च तुमच्या Sarvam खात्यांत दिसता.';

  @override
  String get showOlder => 'पोरण्यो विनंत्यो दाखयात';

  @override
  String get historyDeleted => 'इतिहास डिलीट जालो';

  @override
  String get historyFailed => 'वळेरी वाचपाक जाली ना.';

  @override
  String get sourcesIntro => 'आंकडे खंयच्यान येतात, आनी ते कितले खात्रेचे.';

  @override
  String get barcodeFoundNote => 'मेळ्ळें. प्रमाण वेंचपाक टॅप करात.';

  @override
  String goalMacros(String protein, String carbs, String fat) {
    return '$protein g प्रोटीन, $carbs g कार्ब्स, $fat g फॅट';
  }

  @override
  String quickMatchAskTitle(int mb) {
    return '$mb MB डाउनलोड करपाचे?';
  }

  @override
  String get download => 'डाउनलोड करात';

  @override
  String get openingDiary => 'तुमची डायरी उगडटा';

  @override
  String get startFailedAgain =>
      'फोन परत सुरू करात, मागीर परत यत्न करात. तुमचे डायरीची फायल बदलूंक ना.';

  @override
  String get foodGone => 'हें खाण आतां तुमच्या फोनाचेर ना.';

  @override
  String get goBack => 'फाटीं वचात';

  @override
  String get checkServerAndUse => 'सर्व्हर तपासून वापरात';

  @override
  String get checkingServer => 'सर्व्हर तपासता';

  @override
  String get serverKeyStored =>
      'तुमच्या सर्व्हरान चावी मागल्यारच घालात. ती ह्या फोनाच्या सुरक्षीत स्टोरेजांत दवरतात.';

  @override
  String get removeServer => 'हो सर्व्हर काडात';

  @override
  String get serverRemoved => 'सर्व्हर ह्या फोना वयल्यान काडलो';

  @override
  String get adultConfirmed => 'तुमची पिराय 18 वर्सां वा ताचे परस चड आसा';

  @override
  String consented(String provider) {
    return 'ही म्हायती $provider कडेन धाडपाक तुमी संमती दिल्या';
  }

  @override
  String get quickMatchDamaged => 'फायल इबाडून पावली. ती परत डाउनलोड करात.';

  @override
  String quickMatchFull(int mb) {
    return 'ह्या फोनाचेर जागो खूब उणो आसा. $mb MB जागो रितो करात, मागीर परत चालू करात.';
  }

  @override
  String get cancelDownload => 'डाउनलोड रद्द करात';

  @override
  String get restoreKeepsSettings => 'तुमचीं सेटिंग्स';

  @override
  String get goalNotSaved => 'ध्येय सेव्ह जालें ना';

  @override
  String goalSavedWeight(String kcal, String weight) {
    return 'तुमचें ध्येय दिसाक $kcal kcal आसा. वजन सेव्ह जालें: $weight.';
  }

  @override
  String get todayWord => 'आयज';

  @override
  String barsOnly(String day) {
    return 'फकत $day नोंद आसा';
  }

  @override
  String barsOneFull(String day) {
    return '$day हो एकूच पुराय दीस';
  }

  @override
  String barsEnds(String high, String low) {
    return 'सगळ्यांत चड $high, सगळ्यांत उणें $low';
  }

  @override
  String get barsSame => 'दरेक पुराय दिसा सारकेंच';

  @override
  String barsMeals(int low, int high) {
    return 'दिसाक $low ते $high जेवणां';
  }

  @override
  String barsMealsSame(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count जेवणां',
      one: '$count जेवण',
    );
    return 'दिसाक $_temp0';
  }

  @override
  String get weightAboveZero => '0 g परस चड वजन घालात.';

  @override
  String get foodNotSaved => 'खाण सेव्ह जालें ना';

  @override
  String get searching => 'सोदता';

  @override
  String foodsFound(int count, String query) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count खाणां',
      one: '$count खाण',
    );
    return '“$query” खातीर $_temp0';
  }

  @override
  String saveMealOpen(int count) {
    return 'जेवण सेव्ह करात, $count तपासपाचीं';
  }

  @override
  String get deleteMeal => 'जेवण डिलीट करात';

  @override
  String get savedMealEmpty =>
      'हें जेवण रितें आसा. खाण घालात वा जेवण डिलीट करात.';

  @override
  String get whichMeal => 'हें खंयचें जेवण?';

  @override
  String get micFailedTitle => 'मायक्रोफोन सुरू जालो ना';

  @override
  String get micStarting => 'मातशें रावात';

  @override
  String get micStartingNote => 'मायक्रोफोन सुरू जाता';

  @override
  String get recordingLost =>
      'रेकॉर्डिंग वापरपाक जालें ना. परत यत्न करात, वा तुमचें जेवण टायप करात.';

  @override
  String get speakMore => 'उलोवन घालात';

  @override
  String get openPhoneSettings => 'फोनाचीं सेटिंग्स उगडात';

  @override
  String get noCamera => 'कॅमेरा बंद आसा';

  @override
  String get cameraDenied =>
      'CaloLens ॲपाक कॅमेरा वापरपाक परवानगी ना. फोनाच्या सेटिंग्सांत ती दियात, वा गॅलरींतलो फोटो वेंचात.';

  @override
  String get galleryClosed => 'गॅलरी उगडूंक ना';

  @override
  String get galleryFailed => 'परत यत्न करात, वा फोटो काडात.';

  @override
  String get photoStays => 'ह्याच फोनाचेर वाचतात. कांयच भायर धाडिनात.';

  @override
  String get appFailed => 'ॲपांत कितें तरी चुकलें. परत यत्न करात.';

  @override
  String photoAsk(String provider) {
    return 'ताचे बदला $provider कडेन विचारात';
  }

  @override
  String dayEmpty(String day) {
    return '$day, नोंद ना';
  }

  @override
  String dayKcal(String day, String kcal) {
    return '$day, $kcal kcal';
  }

  @override
  String dayKcalOf(String day, String kcal, String goal) {
    return '$day, $goal पयकीं $kcal kcal';
  }

  @override
  String get whatDidYouEatYesterday => 'काल तुमी कितें खाल्लें?';

  @override
  String whatDidYouEatOn(String day) {
    return '$day: तुमी कितें खाल्लें?';
  }

  @override
  String foodChanged(String food) {
    return '$food बदल्लें';
  }

  @override
  String triedTimes(int count) {
    return '$count फावटीं यत्न केलो.';
  }

  @override
  String get serverNeedsKey => 'तुमचो सर्व्हर चावी मागता. ती हांगा घालात.';

  @override
  String get noServerHere =>
      'ह्या पत्त्याचेर AI सेवा ना. पत्त्याचो शेवट चड करून /v1 आसता.';

  @override
  String setupNotSaved(String provider) {
    return '$provider चलता, पूण ह्या फोनाक तुमचें सेटअप सेव्ह करपाक जालें ना. परत यत्न करात.';
  }

  @override
  String get aiNotOpened => 'तुमचीं AI सेटिंग्स उगडूंक नात.';

  @override
  String get keyNotRemoved => 'चावी काडपाक जाली ना.';

  @override
  String get serverNotRemoved => 'सर्व्हर काडपाक जालो ना.';

  @override
  String get setupNotRestored => 'परत हाडपाक जालें ना. परत सेटअप करात.';

  @override
  String get backupSaveFailed =>
      'बॅकअप सेव्ह जालो ना. परत यत्न करात, वा दुसरो जागो वेंचात.';

  @override
  String get backupReadFailed => 'फायल वाचपाक जाली ना. ती परत वेंचात.';

  @override
  String get backupRestoreFailed =>
      'बॅकअप परत हाडपाक जालो ना. कांयच बदलूंक ना. परत यत्न करात.';

  @override
  String get backupSaved => 'बॅकअप सेव्ह जालो';

  @override
  String get backupNotSaved => 'बॅकअप सेव्ह जालो ना';

  @override
  String get backupRestored => 'बॅकअप परत हाडलो';

  @override
  String get backupNotRestored => 'बॅकअप परत हाडपाक जालो ना';

  @override
  String get openAgain => 'उगडात';

  @override
  String get shortcutsFailed =>
      'तुमचीं आवडीचीं आनी हालींचीं खाणां लोड जालीं नात.';

  @override
  String foodsNotAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count खाणां घालपाक जालीं नात',
      one: '$count खाण घालपाक जालें ना',
    );
    return '$_temp0';
  }

  @override
  String get checkEstimate => 'अदमास तपासात';

  @override
  String withProtein(String protein) {
    return '$protein g प्रोटीन सयत';
  }

  @override
  String get mealChanged => 'जेवण बदल्लें';

  @override
  String get micLeftTitle => 'रेकॉर्डिंग थांबलें';

  @override
  String get micLeft =>
      'तुमी ॲपा भायर गेल्यार वा स्क्रीन बंद जाल्यार रेकॉर्डिंग थांबता. कांयच धाडूंक ना.';

  @override
  String get setupLeft => 'सेटअप सेव्ह जालें ना';

  @override
  String get photosTitle => 'जेवणाचे फोटो';

  @override
  String get photosNote => 'तुमी फोटो काडिल्लीं सगळीं जेवणां';

  @override
  String get photosEmpty => 'अजून फोटो नात';

  @override
  String get photosEmptyBody =>
      'फोटो काडून जेवण नोंद करात, मागीर तें तुमकां हांगा परत पळोवंक मेळटलें.';

  @override
  String get photosOff => 'फोटो दवरिनात';

  @override
  String get photosOffBody =>
      'हें चालू करात, म्हणटकच तुमी नोंद करतात त्या दरेक जेवणाचो फोटो ह्या फोनाचेर उरतलो.';

  @override
  String get photosFailed => 'तुमचे फोटो वाचपाक जाले नात.';

  @override
  String get photosWhere =>
      'तुमचे फोटो फकत ह्या फोनाचेर आसात. बॅकअपांत तेय घेवंक मेळटात.';

  @override
  String get photosDeleteAll => 'सगळे फोटो डिलीट करात';

  @override
  String get photosDeleteAllTitle => 'जेवणाचे सगळे फोटो डिलीट करपाचे?';

  @override
  String get photosDeleteAllBody =>
      'तुमचीं जेवणां आनी तांच्यो कॅलरी उरतात. फोटो परत हाडपाक मेळचे नात.';

  @override
  String get photosDeleted => 'सगळे फोटो डिलीट जाले';

  @override
  String get photosNotDeleted => 'फोटो डिलीट जाले नात. परत यत्न करात.';

  @override
  String get photoDelete => 'फोटो डिलीट करात';

  @override
  String get photoDeleted => 'फोटो डिलीट जालो';

  @override
  String get photoNotDeleted => 'फोटो डिलीट जालो ना. परत यत्न करात.';

  @override
  String get photoKept => 'फोटो सेव्ह जालो';

  @override
  String get photoKeptNote => 'तुमच्या जेवणाचे सगळे फोटो पळयात';

  @override
  String get photoOpen => 'तुमच्या जेवणाचो फोटो, तो उगडात';

  @override
  String photoOf(int n, int count) {
    return 'फोटो $n, $count पयकीं';
  }

  @override
  String get engineTitle => 'इंजीन';

  @override
  String get engineQuestion => 'कोण कितें करता?';

  @override
  String get engineIntro =>
      'CaloLens कडेन स्वताचो सर्व्हर ना आनी स्वताचें AI ना. तुमी वेंचिल्ल्या AI सेवां वांगडा तें तुमच्या खात्याचेर चलता, आनी दरेक काम वेगळे सेवे कडेन वचूं शकता.';

  @override
  String get readAgain => 'वाचून संमती दियात';

  @override
  String get setupTitle => 'तुमच्या चाव्यां खातीर सुचयिल्लें';

  @override
  String get setupBest => 'सगळ्यांत बरो निकाल';

  @override
  String get setupLow => 'सगळ्यांत उणें मोल';

  @override
  String get setupOne => 'एकूच कंपनी';

  @override
  String get setupOneNote => 'तुमी वेंचतात तिचे कडेन सगळें वता';

  @override
  String setupOnly(String provider) {
    return 'फकत $provider';
  }

  @override
  String get setupOwn => 'तुमची स्वताची मांडावळ';

  @override
  String setupAll(String provider) {
    return '$provider: सगळें.';
  }

  @override
  String setupAllBut(String provider, String jobs) {
    return '$provider: $jobs सोडून सगळें.';
  }

  @override
  String setupPart(String provider, String jobs) {
    return '$provider: $jobs.';
  }

  @override
  String setupRest(String provider) {
    return '$provider: उरिल्लें सगळें.';
  }

  @override
  String andJoin(String first, String last) {
    return '$first आनी $last';
  }

  @override
  String get jobsTitle => 'दरेक काम';

  @override
  String get jobsUnderstand => 'जेवण समजून घेवप';

  @override
  String get jobsDecide => 'बरोबर खाण आनी प्रमाण वेंचप';

  @override
  String get jobsTell => 'ताचे विशीं तुमकां सांगप';

  @override
  String modelBy(String model, String provider) {
    return '$model, $provider';
  }

  @override
  String get keysTitle => 'तुमच्यो चाव्यो';

  @override
  String get keyReady => 'चावी सेव्ह आसा';

  @override
  String get googleNote => 'फोटो, उलोवप आनी वाचून दाखोवप';

  @override
  String get googleData =>
      'Google च्यो अटी म्हणटात, ही सेवा व्यावसायीक वा धंद्याच्या वापरा खातीर, सादारण गिरायकां खातीर न्हय, आनी फकत प्रौढ लोकां खातीर. फुकट चावी आसल्यार, Google तुमचे फोटो आनी उतरां आपलीं उत्पादनां सुदारपाक वापरूं शकता, आनी मनीस तीं वाचूं शकतात. बिलिंग चालू केल्यार तें अशें करिना. युरोपी आर्थीक वाठार (EEA), स्वित्झर्लंड आनी यूके हांगा बिलिंग जायच. संमती दिवचे आदीं अटी वाचात.';

  @override
  String get readTerms => 'अटी वाचात';

  @override
  String get whichKey => 'खंयची चावी घेवंची?';

  @override
  String get whichKeySarvam =>
      'एक चावी: Sarvam AI दरेक काम करता आनी भारतीय भासां खातीर केलां. खऱ्या जेवणां वांगडा आमी वापरून पळयल्ली ती एकूच AI सेवा.';

  @override
  String get whichKeyGoogle =>
      'एक चावी: Google लेगीत दरेक काम करता आनी ताचे कडेन फुकट वापर आसा. फुकट चावी आसल्यार, तुमी धाडटात तें Google वापरूं शकता आनी मनीस तें वाचूं शकतात.';

  @override
  String get whichKeyTwo =>
      'दोन चाव्यो: Sarvam AI आनी Google. Google फोटो पळयता, Sarvam AI उरिल्लें सगळें करता.';

  @override
  String get whichKeyOthers =>
      'हांगा OpenAI कडेन वाचून दाखोवप ना, आनी Anthropic कडेन उलोवपाचें कांयच ना. Sarvam AI वा Google वांगडा वापरल्यार तीं दोनूय सगळ्यांत बरीं चलतात.';

  @override
  String get whichKeyHonest =>
      'AI सेवा आपल्या मॉडेलां विशीं सांगतात ताचे वयल्यान, आनी आमी स्वता Sarvam AI तपासलां ताचे वयल्यान हो सल्लो दिला. वेगवेगळ्या AI सेवां मदीं फोटोंची तुळा आमी करूंक ना.';

  @override
  String get howTitle => 'CaloLens कशें चलता';

  @override
  String get howNote => 'फोटो सावन आंकड्या मेरेन, एक एक पांवडो';

  @override
  String get jobPhotoAbout =>
      'तुमचो फोटो पळयता आनी दरेक खाणाचें नांव आनी प्रमाण सांगता.';

  @override
  String get jobTextAbout =>
      'तुमी टायप केल्लें वा सांगिल्लें वाचता आनी खाणांचीं नांवां सांगता. खाणाच्या तक्त्यांत नाशिल्ल्या खाणाचो अदमासूय दिता.';

  @override
  String get jobPhotoDecisionAbout =>
      'फोटो परत पळयता आनी ल्हान प्रस्नांक जापो दिता. तक्त्यांतलें खंयचें खाण? कितलें? तेल कितलें? खात्री ना जाल्यार ॲप तुमकां विचारता.';

  @override
  String get jobTextDecisionAbout =>
      'तुमचीं उतरां परत वाचता आनी ल्हान प्रस्नांक जापो दिता. तक्त्यांतलें खंयचें खाण? तेल कितलें? खात्री ना जाल्यार ॲप तुमकां विचारता.';

  @override
  String get jobSummaryAbout =>
      'सेव्ह केल्ल्या जेवणा विशीं कांय वाक्यां बरयता, फकत तुमी खात्री केल्ल्या आंकड्यां वयल्यान.';

  @override
  String get jobSpeechAbout => 'तुमी सांगतात तें बरोवन घेता.';

  @override
  String get jobVoiceAbout => 'सारांश तुमकां वाचून दाखयता.';

  @override
  String get jobPhotoOff => 'खाणां तुमी वेंचतात, वा बेगीन सोद तीं सुचयता';

  @override
  String get jobTextOff => 'ह्या फोनाचेर सादे नेम खाण सोदतात';

  @override
  String get jobDecisionOff => 'सादे नेम वेंचतात, आनी ॲप तुमकां चड विचारता';

  @override
  String get jobSummaryOff => 'ॲप एक सादी वळ बरयता';

  @override
  String get jobSpeechOff => 'ताचे बदला तुमी टायप करतात';

  @override
  String get jobVoiceOff => 'वाचून दाखोवप ना';

  @override
  String jobIsOff(String job) {
    return '$job: बंद';
  }

  @override
  String jobNowBy(String job, String model) {
    return '$job: $model';
  }

  @override
  String get withoutAi => 'AI नासतना';

  @override
  String get moreProviders => 'आनीक AI सेवा';

  @override
  String get addKey => 'तुमची चावी घालात';

  @override
  String get addServer => 'ताचो पत्तो घालात';

  @override
  String get suggested => 'सुचयिल्लें';

  @override
  String get freeTier => 'फुकट वापर';

  @override
  String get traitStrongest => 'सगळ्यांत तांकीचें, चड सवकास आनी चड म्हारग';

  @override
  String get traitBalanced => 'बरो समतोल';

  @override
  String get traitFast => 'बेगीन, उण्या मोलाक';

  @override
  String get traitDecides =>
      'वेंचपा खातीर केल्लें, कितली खात्री आसा तें सांगता';

  @override
  String get traitIndian => 'भारतीय भासां खातीर केल्लें';

  @override
  String priceTokens(String input, String output) {
    return 'धाडप $input, जाप $output';
  }

  @override
  String priceTokensIn(String input) {
    return 'धाडप $input, जाप फुकट';
  }

  @override
  String priceMinute(String price) {
    return 'मिनटाक $price';
  }

  @override
  String priceCharacters(String price) {
    return '1,000 अक्षरांक $price';
  }

  @override
  String get priceNote =>
      'डिसेंबर 2026 च्या वळेरींतलीं मोलां, कर धरिनासतना. आयचें मोल तुमचे AI सेवेच्या स्वताच्या पानाचेर आसा.';

  @override
  String get openaiNoVoice =>
      'OpenAI आपलीं वाचून दाखोवपाचीं मॉडेलां 6 जानेवारी 2027 दिसा बंद करता, देखून CaloLens तीं दिना.';

  @override
  String cannotDo(String provider) {
    return '$provider कडेन ह्या कामा खातीर मॉडेल ना.';
  }

  @override
  String otherModelsOf(String provider) {
    return '$provider कडलीं आनीक मॉडेलां';
  }

  @override
  String modelCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n मॉडेलां',
      one: '$n मॉडेल',
    );
    return '$_temp0';
  }

  @override
  String get otherModelsNote =>
      'आयज तुमचे AI सेवेचे वळेरींत आसात. CaloLens वांगडा तीं कोणेंच वापरून पळोवंक नात.';

  @override
  String get loadingModels => 'आयचीं मॉडेलां सोदता';

  @override
  String get listNotLoaded =>
      'आयची वळेरी लोड जाली ना. ह्या आवृत्तीक खबर आशिल्लीं मॉडेलां हीं.';

  @override
  String get serverNoList => 'ह्या सर्व्हरान मॉडेलांची वळेरी दिली ना.';

  @override
  String get modelGone => 'AI सेवेचे वळेरींत आतां ना. दुसरें वेंचात.';

  @override
  String get modelNameServer => 'तुमचो सर्व्हर म्हणटा तशेंच थेट';

  @override
  String get useIt => 'वापरात';

  @override
  String get pickMainModel => 'खंयचें मॉडेल?';

  @override
  String get speakNotSet =>
      'उलयल्लें बरोवपाक अजून कोणूच ना. तें कोणें करपाचें तें वेंचात.';

  @override
  String get placePhone => 'ह्या फोनाचेर';

  @override
  String get placeProvider => 'AI सेवेक धाडलें';

  @override
  String get placeYou => 'तुमी';

  @override
  String get mapTable => 'खाणाचो तक्तो';

  @override
  String get mapMaths => 'हिशोब';

  @override
  String get mapDiary => 'डायरी';

  @override
  String get mapPhoto => 'फोटो';

  @override
  String get mapVoice => 'आवाज';

  @override
  String get mapWordsIn => 'उतरां';

  @override
  String mapWords(String providers) {
    return 'एक चित्र. तुमी फोनाक फोटो, तुमचो आवाज वा उतरां दितात. खाणाचो तक्तो, हिशोब आनी डायरी फोनाचेर आसात. तो $providers कडेन मजत मागता आनी ताका उतरां परत मेळटात.';
  }

  @override
  String get mapWordsOffline =>
      'एक चित्र. तुमी फोनाक फोटो, तुमचो आवाज वा उतरां दितात. खाणाचो तक्तो, हिशोब आनी डायरी फोनाचेर आसात. फोना भायर कांयच वचना.';

  @override
  String get mapNote =>
      'भायर वतात: फोटो, तुमचो आवाज वा उतरां. परत येतात: नांवां, वेंचप आनी वाक्यां. कॅलरींचो हिशोब फोन करता.';

  @override
  String get mapNoteOffline =>
      'आतां फोना भायर कांयच वचना. चावी आसल्यार, फोना सकयल AI सेवा दिसतली.';

  @override
  String get howHeadline => 'AI खाणाचें नांव सांगता. फोन हिशोब करता.';

  @override
  String get howIntro =>
      'प्लेटींत कितें आसा तें वळखपाक AI बरें, पूण ताची कॅलरी सांगपाक बरें न्हय. देखून CaloLens ताचे कडेन नांवां आनी वेंचप मागता, आनी आंकडे खाणाच्या तक्त्यांत सोदता.';

  @override
  String get howSteps => 'एक जेवण, एक एक पांवडो';

  @override
  String jobIs(String what, String who) {
    return '$what: $who';
  }

  @override
  String get how1 => 'तुमी जेवण दाखयतात';

  @override
  String get how1Note => 'फोटो, तुमचो आवाज वा कांय उतरां वापरून.';

  @override
  String get how1Photo =>
      'फोन फोटो ल्हान करता आनी तो खंय काडला ती म्हायती काडून उडयता.';

  @override
  String get how1Voice =>
      'रेकॉर्डिंग चडांत चड 30 सेकंदांचें आसता आनी धाडले उपरांत रोखडेंच फोना वयल्यान डिलीट जाता.';

  @override
  String get how1Other =>
      'सोद, बारकोड आनी हालींचीं खाणां हांकां AI मुळींच नाका.';

  @override
  String get how1Scan =>
      'पॅकेटा वयलो पोशण तक्तो फोनाचेरच वाचतात. सेव्ह करचे आदीं तुमी आंकडे फोटो कडेन ताळून पळयतात.';

  @override
  String get how2 => 'खाणांक नांवां मेळटात';

  @override
  String get how2Note => 'AI जेवण पळयता आनी सांगता, देखीक, “दाळ तडका, 1 वाटी”.';

  @override
  String get how2More =>
      'ताका फोटो वा उतरां, दिसाचें खंयचें जेवण तें, आनी तुमी वेंचिल्ले रांदपाचे प्रकार मेळटात. तें नांवां, प्रमाण आनी खाण कशें रांदलां तें सांगता.';

  @override
  String get how3 => 'फोन तीं सोदता';

  @override
  String get how3Note => '13,000 परस चड खाणांच्या तक्त्यांत, जो ॲपाचो भाग आसा.';

  @override
  String get how3More =>
      'चडशीं खाणां अमेरिकेच्या शेतकी खात्याच्या डेटांतल्यान येतात. भारतीय पदार्थ आमच्या स्वताच्या रेसिपींतले, तांचो हिशोब त्याच डेटा वयल्यान केला आनी ते अजून वजन करून तपासूंक नात.';

  @override
  String get how3Names =>
      'पदार्थ कांय भारतीय भासांतल्या नांवांनीय मेळटात, आनी इंटरनॅट नासतनाय.';

  @override
  String get how3Missing =>
      'खाण तक्त्यांत ना जाल्यार, तुमी AI कडेन अदमास विचारूं शकतात. असल्या आंकड्याचेर सदांच “AI चो अदमास” अशी खूण आसता.';

  @override
  String get how4 => 'सगळ्यांत बरें जुळटा तें वेंचतात';

  @override
  String get how4Note =>
      'ती दाळ तडका काय दाळ मखनी? एक वाटी काय दोन? AI वेंचता.';

  @override
  String get how4More =>
      'तें फकत तक्त्यांतलीं खाणां, प्रमाणां आनी तेलाच्यो चार पातळ्यो हांचे मदल्यानच वेंचूं शकता. दरेक वेंचपा वांगडा कितली खात्री आसा तेंय सांगता.';

  @override
  String get how4Judge =>
      'वेंचपा खातीर केल्लीं मॉडेलां खरी शक्यताय सांगतात. हेर खंयचेंय मॉडेल आपली खात्री फकत अदमासान सांगता, देखून तेन्ना ॲप तुमकां चड फावटीं विचारता.';

  @override
  String get how5 => 'उरिल्ल्याक तुमी जाप दितात';

  @override
  String get how5Note => 'जाची खात्री ना, ताचो एक ल्हान प्रस्न जाता.';

  @override
  String get how5More =>
      'सेव्ह करचे आदीं तुमी दरेक खाण आनी दरेक प्रमाण बदलूं शकतात. तुमी सेव्ह करसर कांयच सेव्ह जायना.';

  @override
  String get how6 => 'फोन हिशोब करता';

  @override
  String get how6Note =>
      'खाणाचें वजन आनी 100 g खाणांत आसता तें, हांचो गुणाकार.';

  @override
  String get how6Hidden => 'तुमी आंकडे लिपयल्यात, देखून हांगा देख दाखोवंक ना.';

  @override
  String how6Sum(String portion, String food, String per100, String kcal) {
    return '$food, $portion: 100 g खाणांत $per100 kcal, देखून $kcal kcal जातात.';
  }

  @override
  String get how6Oil =>
      'तेल आनी तूप हांचे वयल्यान सगळ्यांत चड फरक पडटा, आनी तीं दिसप सगळ्यांत कठीण. तीच दाळ, हें घालून:';

  @override
  String get how7 => 'डायरी तें सांबाळटा';

  @override
  String get how7Note => 'एन्क्रिप्ट करून, आनी फकत ह्या फोनाचेर.';

  @override
  String get how7More =>
      'खातें ना आनी हेर खंयच कॉपी ना. बॅकअप म्हणल्यार तुमी तयार केल्ली फायल.';

  @override
  String get how8 => 'तुमकां सारांश मेळटा';

  @override
  String get how8Note => 'तुमचे भाशेंत कांय वाक्यां, आनी तीं वाचपाक आवाज.';

  @override
  String get how8More =>
      'AI क फकत तुमी खात्री केल्ले आंकडे मेळटात. ताच्या मजकुरांत दुसरो आंकडो वा दुसरी भास आसल्यार, ॲप तो उडयता आनी स्वता एक सादी वळ बरयता.';

  @override
  String get howLeaves => 'फोना भायर कितें वता';

  @override
  String get leavesPhoto => 'जेवणाचो फोटो';

  @override
  String get leavesVoice => 'तुमचो आवाज';

  @override
  String get leavesWords => 'तुमचीं उतरां';

  @override
  String get leavesNumbers => 'सारांशा खातीर, जेवणाचे आंकडे आनी तुमचें ध्येय';

  @override
  String get leavesNobody => 'हांगाच उरता';

  @override
  String get howLimits => 'तें कितें करूं शकना';

  @override
  String get howLimit1 =>
      'फोटोंत तेल, साकर वा सकयल आशिल्लें दिसना. देखूनच ॲप विचारता.';

  @override
  String get howLimit2 =>
      'घरचो पदार्थ केन्नाच थेट तक्त्यांतल्या सारको नासता. चड लागीं पावपाक, खाणाचें एक फावट वजन करात आनी तें स्वताचें म्हणून सेव्ह करात.';

  @override
  String get howLimit3 =>
      'AI खाणाचें नांव चुकीचें सांगूं शकता आनी तरीय ताका खात्री आसा अशें दिसूं येता. सेव्ह करचे आदीं नांवां पळयात.';

  @override
  String sureWords(int share) {
    return '$share टक्के मेरेन खात्री आसल्यार, ॲप तुमकां विचारता. ताचे वयर तें स्वता वेंचता, आनी तरीय तुमी तें बदलूं शकतात.';
  }

  @override
  String sureBelow(int share) {
    return '$share% परस उणी खात्री: तुमकां विचारता';
  }

  @override
  String sureAbove(int share) {
    return '$share% वा चड: तुमचे खातीर वेंचता';
  }

  @override
  String get priceNoteTokens =>
      '“धाडप” आनी “जाप” हीं मोलां धा लाख टोकनां खातीर. टोकन म्हणल्यार उतराचो वा फोटोचो कुडको.';

  @override
  String get appLanguage => 'ॲपाची भास';

  @override
  String get languageAuto => 'फोनाचीच भास';

  @override
  String get languageBeta => 'बीटा';

  @override
  String get languageChanges =>
      'तुमी वेंचिल्ले भाशे प्रमाण ॲपाचो मजकूर, आमच्या भारतीय पदार्थांचीं नांवां आनी जेवणाचो सारांश बदलता. हेर खाणां इंग्लीश भाशेंत उरतात.';

  @override
  String languageSummaryStays(String language) {
    return 'सारांश $language भाशेंत उरतात. ते ह्या भाशेंत अजून मेळनात.';
  }

  @override
  String get languageByAi =>
      'हे अणकार AI न केल्यात, आनी ही आवयभास आशिल्ल्या कोणेंच ते अजून तपासूंक नात. “बीटा” खूण आशिल्ल्या भासांनी चड करून चड चुकी आसतल्यो.';

  @override
  String get languageReport => 'चूक कळयात';

  @override
  String dishName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'roti': 'रोटी (चपाती)',
      'ghee_roti': 'तूप लायिल्ली रोटी',
      'paratha': 'सादो पराठो',
      'aloo_paratha': 'आलू पराठो',
      'naan': 'नान',
      'poori': 'पुरी',
      'jeera_rice': 'जिरा रायस',
      'veg_pulao': 'व्हेज पुलाव',
      'chicken_biryani': 'चिकन बिर्याणी',
      'veg_biryani': 'व्हेज बिर्याणी',
      'khichdi': 'मूग दाळीची खिचडी',
      'dal_tadka': 'दाळ तडका',
      'dal_makhani': 'दाळ मखनी',
      'rajma': 'राजमा मसाला',
      'chole': 'छोले (चणा मसाला)',
      'kadhi': 'कढी',
      'palak_paneer': 'पालक पनीर',
      'paneer_butter_masala': 'पनीर बटर मसाला',
      'matar_paneer': 'मटार पनीर',
      'aloo_gobi': 'आलू गोबी',
      'aloo_sabzi': 'बटाटाची भाजी',
      'bhindi_masala': 'भेंडी मसाला',
      'baingan_bharta': 'वांयग्याचें भरीत',
      'chicken_curry': 'चिकन करी',
      'butter_chicken': 'बटर चिकन',
      'tandoori_chicken': 'तंदुरी चिकन',
      'mutton_curry': 'मटण करी',
      'raita': 'तवश्याचें रायतें',
      'chicken_65': 'चिकन 65',
      'poha': 'फोव',
      'samosa': 'सामोसो',
      'pakora': 'कांद्याचीं भजीं',
      'parippu_vada': 'परिप्पू वडो',
      'dhokla': 'ढोकळो',
      'besan_chilla': 'बेसन चिल्ला',
      'pav_bhaji': 'पाव भाजी (फकत भाजी)',
      'masala_omelette': 'मसाला ऑमलेट',
      'gulab_jamun': 'गुलाब जामून',
      'kheer': 'तांदळाची खीर',
      'gajar_halwa': 'गाजराचो हलवो',
      'sooji_halwa': 'रव्याचो शिरो',
      'besan_ladoo': 'बेसनाचो लाडू',
      'masala_chai_sugar': 'साकर घाल्ली दुदाची च्या',
      'masala_chai_plain': 'साकर नाशिल्ली दुदाची च्या',
      'sweet_lassi': 'गोड लस्सी',
      'buttermilk': 'मीठ घाल्लें ताक',
      'idli': 'इडली',
      'dosa': 'सादो डोसो',
      'masala_dosa': 'मसाला डोसो',
      'uttapam': 'कांद्याचो उत्तपम',
      'medu_vada': 'मेदू वडो',
      'upma': 'रव्याचो उपमा',
      'ven_pongal': 'वेण पोंगल',
      'sambar': 'सांबार',
      'rasam': 'रसम',
      'coconut_chutney': 'नाल्लाची चटणी',
      'lemon_rice': 'लेमन रायस',
      'curd_rice': 'धंय-शीत',
      'puttu': 'पुट्टू',
      'kadala_curry': 'कडला करी',
      'appam': 'अप्पम',
      'idiyappam': 'इडियप्पम',
      'vegetable_stew': 'केरळी व्हेज स्ट्यू',
      'avial': 'अवियल',
      'cabbage_thoran': 'कोबी थोरन',
      'beans_thoran': 'बीन्स थोरन',
      'kerala_parotta': 'केरळी परोटा',
      'kerala_fish_curry': 'केरळी नुस्त्याची करी',
      'fish_fry': 'तळिल्लें नुस्तें',
      'beef_ularthiyathu': 'केरळी बीफ फ्राय',
      'egg_curry': 'तांतयांची करी',
      'pazham_pori': 'पळम पोरी (केळ्याचीं भजीं)',
      'banana_chips': 'केरळी केळ्याचे चिप्स',
      'semiya_payasam': 'शेवयांचें पायसम',
      'filter_coffee_sugar': 'साकर घाल्ली फिल्टर कॉफी',
      'filter_coffee_plain': 'साकर नाशिल्ली फिल्टर कॉफी',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get changeAmount => 'प्रमाण बदलात';

  @override
  String get activityWalks => 'मातशें चलप वा हलको खेळ';

  @override
  String get activityFeet => 'खूब वेळ उबें रावप वा चलप, वा चडशा दिसांनी खेळ';

  @override
  String get activityJob => 'आंगमेहनतीचें काम वा कठीण खेळ';

  @override
  String get activityHardest => 'आंगमेहनतीचें काम आनी कठीण खेळ';

  @override
  String get activityNote => 'वेट ट्रेनिंग सोडून. तें फुडें विचारलां.';

  @override
  String get weightTraining => 'वेट ट्रेनिंग';

  @override
  String get trainingAge => 'म्हजो ट्रेनिंगाचो अणभव';

  @override
  String get trainingUnder2 => '2 वर्सां परस उणो';

  @override
  String get training2to5 => '2 ते 5 वर्सां';

  @override
  String get trainingOver5 => '5 वर्सां परस चड';

  @override
  String get aimLoseFat => 'फॅट उणें करप';

  @override
  String get aimBoth => 'दोनूय';

  @override
  String get aimMuscle => 'स्नायू वाडोवप';

  @override
  String get aimBothNote =>
      'वजन तितलेंच, पूण फॅट उणें आनी स्नायू चड. नव्यान सुरवात करप्यांक आनी आंगांत चड फॅट आशिल्ल्या लोकांक हें सगळ्यांत बरें काम करता.';

  @override
  String get paceGentle => 'सवकास';

  @override
  String get paceSteady => 'मध्यम';

  @override
  String get paceFast => 'बेगीन';

  @override
  String loseAbout(String weight, String percent) {
    return 'सप्तकाक सुमार $weight उणें. ताचे खातीर तुमी अदमासान वापरतात ते ऊर्जे परस $percent% उणी ऊर्जा.';
  }

  @override
  String gainAbout(String weight, String percent) {
    return 'सप्तकाक सुमार $weight चड. ताचे खातीर तुमी अदमासान वापरतात ते ऊर्जे परस $percent% चड ऊर्जा.';
  }

  @override
  String get gainFastNote =>
      'एका ल्हान अभ्यासा वयल्यान दिसता की वजन बेगीन वाडयल्यार चडशें फॅटूच वाडटा. जायत्या लोकांक सवकास वाडोवप पुरो.';

  @override
  String get bodyFat => 'आंगांतलें फॅट';

  @override
  String bodyFatEstimated(String percent) {
    return 'सुमार $percent%, अदमासान';
  }

  @override
  String bodyFatTape(String percent) {
    return 'सुमार $percent%, टेपीन माप घेवन';
  }

  @override
  String bodyFatOwn(String percent) {
    return '$percent%, तुमचो आंकडो';
  }

  @override
  String bodyFatDrawn(String percent) {
    return 'सुमार $percent%, चित्रा वयल्यान';
  }

  @override
  String get fromEstimate => 'अदमास';

  @override
  String get fromTape => 'मापाची टेप';

  @override
  String get fromDrawing => 'चित्र';

  @override
  String get bodyFatWhy =>
      'प्रोटीन कितलें जाय ताचो हिशोब करपाक ध्येय तुमचें फॅट सोडून उरिल्लें वजन वापरता.';

  @override
  String get bodyFatEstimateNote =>
      'तुमची उंचाय, वजन, पिराय आनी लिंग हांचे वयल्यान हिशोब केला. हो फॉर्म्युलो युरोपी लोकां वयल्यान केला आनी भारतीयां खातीर ताचो आंकडो जायते फावटीं खूब उणो येता. मापाची टेप वापरप चड बरें.';

  @override
  String get tapeHelp =>
      'मान: गळ्याचे घांटये सकयल लागींच. पेंकट: दादल्यांनी बोंबलेचेर, बायलांनी सगळ्यांत बारीक जाग्यार. हिप्स: सगळ्यांत रुंद जाग्यार. टेप सपाट दवरात, पूण घट्ट ओडूं नाकात.';

  @override
  String get tapeWrong =>
      'हे आंकडे एकामेकां कडेन जुळनात. उपकार करून परत एक फावट माप घेयात.';

  @override
  String get bodyFatOwnNote =>
      'स्कॅना वयल्यान वा वजनकांट्या वयल्यान. घरच्या वजनकांट्यांचो आंकडो कांय टक्क्यांनी चुकूं शकता.';

  @override
  String get drawingNote =>
      'तुमचे कुडी कडेन सगळ्यांत चड जुळटा तें चित्र वेंचात. हो फकत एक मोटो अदमास.';

  @override
  String bodyDrawing(String percent) {
    return 'सुमार $percent% फॅट आशिल्ले कुडीची आकृती';
  }

  @override
  String useBodyFat(String percent) {
    return '$percent% वापरात';
  }

  @override
  String get waist => 'पेंकट';

  @override
  String get neck => 'मान';

  @override
  String get hips => 'हिप्स';

  @override
  String get unitPercent => 'टक्के';

  @override
  String get editMacros => 'प्रोटीन, कार्ब्स, फॅट';

  @override
  String macroPart(String percent, String grams, String unit) {
    return 'ऊर्जेचे $percent%\nदर $unit $grams g';
  }

  @override
  String macroPartShort(String percent) {
    return 'ऊर्जेचे $percent%';
  }

  @override
  String energyStays(String kcal) {
    return 'दिसाची एकूण ऊर्जा $kcal kcal इतलीच उरता. एक प्रमाण बदल्लें की दुसरें ताचे प्रमाणें उणें-चड जाता.';
  }

  @override
  String get backToSuggested => 'परत सुचयिल्लें वापरात';

  @override
  String get noteProteinLow =>
      'चडशा प्रौढ लोकांक जाय ताचे परस हें प्रोटीन उणें.';

  @override
  String get noteProteinHigh =>
      'चडशा लोकांक हाचे परस चड प्रोटीनाचो आनीक फायदो जायना.';

  @override
  String get noteFatLow =>
      'फॅटांतल्यान 20% परस उणी ऊर्जा मेळ्ळ्यार, कुडीक गरजेचें फॅट आनी व्हिटॅमिनां उणीं पडूं शकतात.';

  @override
  String get noteFatHigh =>
      'इतल्या फॅटाक लागून कार्ब्सां खातीर उणी सुवात उरता, आनी ट्रेनिंग आनी दिसपट्टें जिवीत कार्ब्सांचेर चलता.';

  @override
  String get goalTapMacro => 'प्रमाण बदलपाक ताचेर टॅप करात.';

  @override
  String get goalLifterProtein =>
      'प्रोटीन चड आसा, कारण तुमी वेट ट्रेनिंग करतात. प्रमाण बदलपाक ताचेर टॅप करात.';

  @override
  String get goalOwnMacros =>
      'हीं प्रमाणां तुमी बदल्यांत. परत बदलपाक ताचेर टॅप करात.';

  @override
  String get goalAskDoctor =>
      'तुमकां किडनीचें दुयेंस वा डायाबिटीस आसल्यार, चड प्रोटीन खावचे आदीं वा कार्ब्स बदलचे आदीं दोतोराक विचारात.';

  @override
  String get warnLean =>
      'तुमच्या आंगांत आदींच उणें फॅट आसा. आनीक उणें केल्यार स्नायू आनी भलायकेचें लुकसाण जावं शकता.';

  @override
  String get moreCarbs => 'ट्रेनिंगाच्या दिसा चड कार्ब्स';

  @override
  String moreCarbsNote(String training, String rest) {
    return 'ट्रेनिंगाच्या दिसा $training kcal, हेर दिसा $rest kcal';
  }

  @override
  String get trainingDaysName => 'ट्रेनिंगाचे दीस';

  @override
  String get unitAWeek => 'सप्तकाक';

  @override
  String get workout => 'वर्कआउट';

  @override
  String workoutGoOn(String name) {
    return 'फुडें चालू दवरात: $name';
  }

  @override
  String workoutToday(String name) {
    return 'आयज: $name';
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
    return '$n मिनटां';
  }

  @override
  String get workoutRunning => 'चालू आसा';

  @override
  String get startWorkout => 'सुरू करात';

  @override
  String get continueWorkout => 'फुडें चालू दवरात';

  @override
  String get finishWorkout => 'वर्कआउट सोंपयात';

  @override
  String get repeatLast => 'फाटलोच परत करात';

  @override
  String get emptyWorkout => 'रितो वर्कआउट';

  @override
  String get emptyWorkoutNote => 'करतां करतां व्यायाम वेंचात';

  @override
  String get nextWorkout => 'तुमच्या प्लॅनांत फुडलो';

  @override
  String get otherWorkouts => 'वा दुसरो वेंचात';

  @override
  String get plans => 'प्लॅन';

  @override
  String get plansNote =>
      'प्लॅन सुरू करपाक ताचेर टॅप करात. तुमी दरेक प्लॅन बदलूं शकतात.';

  @override
  String get planFullBody => 'फुल बॉडी';

  @override
  String get planFullBodyNote =>
      'सप्तकांतले 3 दीस, जिमांत. नव्या लोकां खातीर बरी सुरवात.';

  @override
  String get planUpperLower => 'अप्पर आनी लोअर बॉडी';

  @override
  String get planUpperLowerNote =>
      'सप्तकांतले 4 दीस, जिमांत. कांय म्हयने ट्रेनिंग केल्ल्या लोकां खातीर.';

  @override
  String get planPushPull => 'पुश, पुल, पांय';

  @override
  String get planPushPullNote =>
      'सप्तकांतले 6 दीस, जिमांत. अणभव आनी वेळ आशिल्ल्या लोकां खातीर.';

  @override
  String get planHome => 'घरा';

  @override
  String get planHomeNote =>
      'सप्तकांतले 3 दीस, स्वताची कूड, बॅकपॅक आनी कदेल वापरून.';

  @override
  String get ownPlan => 'म्हजो स्वताचो प्लॅन';

  @override
  String get ownPlanNote => 'दरेक व्यायाम स्वता वेंचात';

  @override
  String get sessionUpper => 'अप्पर बॉडी';

  @override
  String get sessionLower => 'लोअर बॉडी';

  @override
  String get sessionPush => 'पुश';

  @override
  String get sessionPull => 'पुल';

  @override
  String get sessionLegs => 'पांय';

  @override
  String planFollowed(String name) {
    return 'आतां तुमचो प्लॅन: $name';
  }

  @override
  String get planStopped => 'आतां तुमचो खंयचोच प्लॅन चालू ना';

  @override
  String get planDeleted => 'प्लॅन डिलीट जालो';

  @override
  String get deletePlan => 'प्लॅन डिलीट करात';

  @override
  String get copyPlan => 'प्लॅन कॉपी करात';

  @override
  String copyName(String name) {
    return '$name (कॉपी)';
  }

  @override
  String editPlan(String name) {
    return '$name बदलात';
  }

  @override
  String get planName => 'नांव';

  @override
  String get workoutName => 'नांव';

  @override
  String get addWorkout => 'वर्कआउट घालात';

  @override
  String get removeWorkout => 'हो वर्कआउट काडात';

  @override
  String get workoutRemoved => 'वर्कआउट काडलो';

  @override
  String get addExercise => 'व्यायाम घालात';

  @override
  String get exercises => 'व्यायाम';

  @override
  String get searchExercise => 'व्यायाम सोदात';

  @override
  String get noEquipment => 'साधनां नासतना';

  @override
  String ownExercise(String name) {
    return '“$name” घालात';
  }

  @override
  String get ownExerciseNote => 'तुमचो स्वताचो व्यायाम म्हूण';

  @override
  String get ownExerciseMuscle => 'हो खंयच्या स्नायू खातीर?';

  @override
  String get ownExerciseKind => 'तुमी कितें नोंद करतात?';

  @override
  String get kindLoad => 'वजन';

  @override
  String get kindBody => 'कितले फावट';

  @override
  String get kindHold => 'सेकंद';

  @override
  String get kindCardio => 'मिनटां';

  @override
  String get muscleChest => 'हड्डें';

  @override
  String get muscleBack => 'फाट';

  @override
  String get muscleShoulders => 'खांदे';

  @override
  String get muscleBiceps => 'बायसेप्स';

  @override
  String get muscleTriceps => 'ट्रायसेप्स';

  @override
  String get muscleQuads => 'मांडयेची फुडली बाजू';

  @override
  String get muscleHamstrings => 'मांडयेची फाटली बाजू';

  @override
  String get muscleGlutes => 'नितंब';

  @override
  String get muscleCalves => 'पोटऱ्यो';

  @override
  String get muscleCore => 'कोर';

  @override
  String get muscleCardio => 'कार्डियो';

  @override
  String muscleAlso(String main, String others) {
    return '$main, मजतीक $others';
  }

  @override
  String repsShort(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n फावटीं',
      one: '$n फावट',
    );
    return '$_temp0';
  }

  @override
  String secondsShort(String n) {
    return '$n सेकंद';
  }

  @override
  String extraWeightShort(String weight) {
    return '+$weight';
  }

  @override
  String get extraWeight => 'वाडीव वजन';

  @override
  String setNumber(String n) {
    return 'सेट $n';
  }

  @override
  String rangeReps(String low, String high) {
    return '$low ते $high फावटीं';
  }

  @override
  String rangeSeconds(String low, String high) {
    return '$low ते $high सेकंद';
  }

  @override
  String rangeMinutes(String low, String high) {
    return '$low ते $high मिनटां';
  }

  @override
  String get heavierNote =>
      'फाटले फावट तुमी दरेक सेट थारायिल्ल्या प्रमाण पुराय केलो. आयज वजन मातशें चड आसा.';

  @override
  String get addSet => 'सेट घालात';

  @override
  String get deleteSet => 'हो सेट डिलीट करात';

  @override
  String get setDeleted => 'सेट डिलीट जालो';

  @override
  String exerciseRemoved(String name) {
    return '$name काडलो';
  }

  @override
  String removeExercise(String name) {
    return '$name काडात';
  }

  @override
  String setDone(String n, String name, String amount) {
    return '$name, सेट $n, $amount';
  }

  @override
  String changeSet(String n, String name) {
    return '$name, सेट $n बदलात';
  }

  @override
  String workoutSaved(String sets) {
    return 'वर्कआउट सेव्ह जालो: $sets';
  }

  @override
  String get workoutNothing => 'एकूय सेट केलो ना, देखून कांयच सेव्ह जालें ना';

  @override
  String get workoutDeleted => 'वर्कआउट डिलीट जालो';

  @override
  String get deleteWorkout => 'वर्कआउट डिलीट करात';

  @override
  String get workoutNotInGoal =>
      'ट्रेनिंगांत वापरिल्ली ऊर्जा तुमच्या खाणाच्या प्रमाणांत घालनात. तुमच्या दिसाच्या ध्येयांत ट्रेनिंगाचे दीस आदींच धरल्यात.';

  @override
  String get workoutCare =>
      'कितेंय दुखल्यार थांबात. दुयेंस वा दुखापत आसल्यार वा गुरवारपणांत, सुरू करचे आदीं दोतोराक विचारात.';

  @override
  String get workoutNoExercises => 'पयलो व्यायाम घालात';

  @override
  String get sets => 'सेट';

  @override
  String get least => 'उण्यांत उणें';

  @override
  String get most => 'चडांत चड';

  @override
  String get workoutFailed => 'तुमचे वर्कआउट लोड जाले नात.';

  @override
  String get workoutGone => 'हो वर्कआउट आतां हांगा ना.';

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
  String get setsPerWeek => 'सप्तकांत दरेक स्नायूचे सेट';

  @override
  String setsRangeNote(String low, String high) {
    return 'दोन रेशो $low ते $high सेट दाखयतात. हें प्रमाण तुमचे खातीर बरें. जो स्नायू फकत मजत करता, ताचो सेट अर्दो मेजतात.';
  }

  @override
  String muscleSets(String muscle, String sets) {
    return '$muscle: सप्तकाक $sets सेट';
  }

  @override
  String get progress => 'प्रगती';

  @override
  String progressLoad(String unit) {
    return 'एके फावटीं उखलूं येता तें सगळ्यांत चड वजन, अदमासान, $unit';
  }

  @override
  String get progressReps => 'एका सेटांत चडांत चड कितले फावट';

  @override
  String get progressSeconds => 'सगळ्यांत लांब सेट, सेकंदांनी';

  @override
  String get progressMinutes => 'सगळ्यांत चड वेळ केल्लो व्यायाम, मिनटांनी';

  @override
  String get progressSoon =>
      'ह्या व्यायामाचो दुसरो वर्कआउट जाले उपरांत रेश सुरू जाता.';

  @override
  String get chooseExercise => 'व्यायाम';

  @override
  String progressWords(String n, String low, String high) {
    return '$n वर्कआउट, $low ते $high';
  }

  @override
  String get weightMissing => 'वजन घालात';

  @override
  String get checkIn => 'प्रगतीची तपासणी';

  @override
  String checkInFrom(String day) {
    return 'तुमचे प्रगतीची फुडली तपासणी: $day.';
  }

  @override
  String checkInNeeds(String days, String first, String second) {
    return 'दर दोन सप्तकांनी CaloLens तुमचें ध्येय काम करता काय ना तें तपासूं शकता. ताका लागून फाटल्या 14 दिसांनी 10 दिसांचीं जेवणां (आतां $days) आनी दरेक सप्तकांत 4 दीस सकाळचें वजन (आतां $first आनी $second) नोंद केल्लें जाय.';
  }

  @override
  String get checkInKeep => 'अशेंच चालू दवरात';

  @override
  String get checkInLess => 'मातशें उणें खायात';

  @override
  String get checkInMore => 'मातशें चड खायात';

  @override
  String get checkInMove => 'मातशी चड हालचाल करात';

  @override
  String get checkInMeet => 'आदीं ध्येय गांठात';

  @override
  String get checkInNumbers => 'तुमचीं फाटलीं दोन सप्तकां';

  @override
  String checkInDown(String weight) {
    return 'एका सप्तकांत तुमचें सरासरी वजन $weight उणें जालें.';
  }

  @override
  String checkInUp(String weight) {
    return 'एका सप्तकांत तुमचें सरासरी वजन $weight वाडलें.';
  }

  @override
  String get checkInSame => 'तुमचें सरासरी वजन तितलेंच उरलें.';

  @override
  String checkInWaist(String length) {
    return 'तुमचें पेंकट $length उणें जालां.';
  }

  @override
  String get checkInWhyKeep =>
      'हें तुमच्या ध्येया कडेन जुळटा, देखून कांयच बदलपाची गरज ना.';

  @override
  String get checkInWhyStuck =>
      'तुमी तुमचें ध्येय गांठलें, पूण ताका लागून वजन चडशें उणें जायना. प्रोटीन तितलेंच उरता, कार्ब्स आनी फॅट मातशें उणें जाता.';

  @override
  String get checkInWhyGain =>
      'स्नायू वाडूं शकतात ताचे परस हो वेग चड. प्रोटीन तितलेंच उरता, कार्ब्स आनी फॅट मातशें उणें जाता.';

  @override
  String get checkInWhyKeepLess =>
      'तुमकां वजन सुमार तितलेंच दवरपाचें आसा. प्रोटीन तितलेंच उरता, कार्ब्स आनी फॅट मातशें उणें जाता.';

  @override
  String get checkInWhyFast =>
      'हो वेग इतलो चड की तुमचे स्नायूय उणे जावं शकतात. मातशें चड खाण ते सांबाळपाक मजत करता.';

  @override
  String get checkInWhySlow =>
      'स्नायू बरे वाडोवपाक हो वेग खूब उणो. मातशें चड खाण मजत करता.';

  @override
  String get checkInWhyMove =>
      'तुमचें ध्येय आदींच सगळ्यांत उण्या सुरक्षीत प्रमाणाचेर आसा. दिसाक सुमार 2,000 पावलां चड चलात, वा सप्तकांतल्यान दोन फावटीं 30 मिनटां सवकास चलून पळयात.';

  @override
  String checkInWhyMeet(String eaten, String goal) {
    return 'तुमी दिसाक $eaten kcal खाल्लें, आनी तुमचें ध्येय $goal आसा. तें बदलचे आदीं दोन सप्तकां ताचे चड लागीं पावपाचो यत्न करात.';
  }

  @override
  String get checkInAverage => 'सरासरी वजन';

  @override
  String checkInWeights(String before, String after) {
    return '$before, मागीर $after';
  }

  @override
  String get checkInEaten => 'तुमी दिसाक खाल्लें';

  @override
  String get checkInUses => 'तुमची कूड दिसाक वापरता, सुमार';

  @override
  String checkInSet(String kcal) {
    return 'ध्येय $kcal kcal थारायात';
  }

  @override
  String get checkInStay => 'म्हजें ध्येय तेंच दवरात';

  @override
  String get checkInNote =>
      'तुमी नोंद केल्ल्या वयल्यान ह्याच फोनाचेर हिशोब केला. हो अदमास, वैजकी सल्लो न्हय.';

  @override
  String get waistAdd => 'तुमच्या पेंकटाचें माप घालात';

  @override
  String get waistNote =>
      'दादल्यांनी बोंबलेचेर, बायलांनी सगळ्यांत बारीक जाग्यार. सकाळीं, म्हयन्यांतल्यान एक वा दोन फावटीं.';

  @override
  String waistSaved(String length) {
    return 'पेंकटाचें माप सेव्ह जालें: $length';
  }

  @override
  String waistOn(String length, String day) {
    return '$length, $day';
  }

  @override
  String learnedKcal(String kcal) {
    return 'तुमचे प्रगतीचे तपासणेंत मेळिल्लें दिसाचें $kcal kcal हातूंत धरलां.';
  }

  @override
  String get guides => 'लेख';

  @override
  String get guide => 'लेख';

  @override
  String get guidesIntro =>
      'खाण आनी ट्रेनिंगा विशीं ल्हान लेख, तांचे फाटल्या अभ्यासां सयत.';

  @override
  String guideMinutes(String n) {
    return 'वाचपाक $n मिनटां';
  }

  @override
  String get guideStudies => 'हाचे फाटले अभ्यास';

  @override
  String get guideNext => 'फुडलो';

  @override
  String get guideBoth => 'फॅट उणें करात आनी स्नायू वाडयात';

  @override
  String get guideCalories => 'कॅलरी कश्यो काम करतात';

  @override
  String get guideProtein => 'भारतीय खाणांतल्यान प्रोटीन';

  @override
  String get guideCarbsFat => 'कार्ब्स आनी फॅट';

  @override
  String get guideAround => 'वर्कआउटा आदीं आनी उपरांत खावप';

  @override
  String get guideTraining => 'ट्रेनिंग कशें करचें';

  @override
  String get guideCardio => 'कार्डियो आनी पावलां';

  @override
  String get guideSleep => 'न्हीद आनी ताण';

  @override
  String get guideSupplements => 'सप्लिमेंट्स';

  @override
  String get guideProgress => 'प्रगती मेजप';

  @override
  String get guidesNote => 'खाण, ट्रेनिंग, न्हीद आनी आनीक जायतें';

  @override
  String get foodPictures => 'खाणांचे फोटो डाउनलोड करात';

  @override
  String get foodPicturesNote =>
      'ल्हान फोटो एकठांय येतात, देखून तुमी कितें खातात तें कोणाकच कळना. तुमी खाण उगडटात तेन्ना व्हड फोटो लोड जाता.';

  @override
  String pictureBy(String author, String licence) {
    return 'फोटो: $author, $licence';
  }

  @override
  String get pictureCredits => 'खाणांचे फोटो कोणें काडल्यात';

  @override
  String get pictureCreditsIntro =>
      'हे फोटो Wikimedia Commons वयल्या स्वयंसेवकां कडल्यान येतात. ते ल्हान केल्यात, आनी कांय फोटो कातरल्यात. परवानो पळोवपाक फोटोचेर टॅप करात.';

  @override
  String get leavesFood => 'तुमी खंयच्या खाणाचो फोटो उगडटात';

  @override
  String get foodDatabase => 'खाणांचो डेटाबेस';

  @override
  String get foodDatabaseNote => 'दरेक खाण, ताचे आंकडे आनी ताचो फोटो';

  @override
  String get allFoods => 'सगळीं खाणां';

  @override
  String foodCount(int count, String shown) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$shown खाणां',
      one: '$count खाण',
    );
    return '$_temp0';
  }

  @override
  String get foodSources => 'स्रोत';

  @override
  String get foodSourcesNote =>
      'दोन स्रोतांत एकूच खाण आसल्यार, वळेरींत जो स्रोत वयर आसा ताचें खाण सोदांत दिसता. तुमी नोंद केल्लीं जेवणां आसात तशींच उरतात.';

  @override
  String get yourFoods => 'तुमचीं खाणां';

  @override
  String get yourFoodsNote => 'सदांच चालू, सदांच पयलीं';

  @override
  String get indianDishes => 'भारतीय पदार्थ';

  @override
  String get packagedFoods => 'पॅकेटांतलीं खाणां';

  @override
  String get sourceUsdaLong => 'USDA खाणांचो डेटा';

  @override
  String moveUp(String name) {
    return '$name वयर व्हरात';
  }

  @override
  String moveDown(String name) {
    return '$name सकयल व्हरात';
  }

  @override
  String get pictures => 'फोटो';

  @override
  String get picturesAll => 'सगळे फोटो ह्या फोनाचेर दवरात';

  @override
  String picturesAllNote(String mb) {
    return '$mb MB, Wi-Fi चेर सगळ्यांत बरें. नवे फोटो आपसूक येतात.';
  }

  @override
  String picturesComing(String here, String total) {
    return '$total मदले $here आयल्यात';
  }

  @override
  String picturesHere(String total, String mb) {
    return 'सगळे $total आयल्यात, $mb MB';
  }

  @override
  String get picturesStopped =>
      'डाउनलोड थांबलें. तुमचें इंटरनॅट तपासात, मागीर परत यत्न करात.';

  @override
  String get picturesLook => 'नवे फोटो सोदात';

  @override
  String get picturesFresh => 'नवे फोटो आयल्यात';

  @override
  String get picturesSame => 'तुमचे कडेन सगळ्यांत नवे फोटो आसात';

  @override
  String get picturesFailed => 'फोटो लोड जाले नात. तुमचें इंटरनॅट तपासात.';

  @override
  String get picturesDelete => 'व्हड फोटो डिलीट करात';

  @override
  String get picturesDeleted => 'व्हड फोटो डिलीट जाले';

  @override
  String get nutrientsShown => 'दाखोवपाचीं पोशक तत्वां';

  @override
  String get nutrientsShownNote =>
      'प्रोटीन, कार्ब्स आनी फॅट सोडून. खूब खाणां खातीर हातूंतल्या कांय तत्वांचो डेटा ना.';

  @override
  String get sugar => 'साकर';

  @override
  String get satFat => 'सॅच्युरेटेड फॅट';

  @override
  String get sodium => 'सोडियम';

  @override
  String get filter => 'फिल्टर';

  @override
  String get filterAll => 'सगळीं';

  @override
  String get filterEdited => 'बदलिल्लीं';

  @override
  String get filterHidden => 'लिपयल्लीं';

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
  String get filterClear => 'फिल्टर काडात';

  @override
  String filterShow(int count, String shown) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$shown खाणां दाखयात',
      one: '$count खाण दाखयात',
      zero: 'खाणां नात',
    );
    return '$_temp0';
  }

  @override
  String get foodKind => 'खाणाचो प्रकार';

  @override
  String get foodSource => 'स्रोत';

  @override
  String get foodOrder => 'क्रम';

  @override
  String get orderName => 'नांव';

  @override
  String get orderKcal => 'सगळ्यांत चड कॅलरी';

  @override
  String get orderProtein => 'सगळ्यांत चड प्रोटीन';

  @override
  String get kindFlatbread => 'रोटी आनी डोसो';

  @override
  String get kindBread => 'पाव';

  @override
  String get kindGrain => 'शीत आनी धान्यां';

  @override
  String get kindCurry => 'दाळ आनी करी';

  @override
  String get kindMeat => 'मांस';

  @override
  String get kindFish => 'नुस्तें';

  @override
  String get kindEgg => 'तांतयां';

  @override
  String get kindDairy => 'दूद आनी धंय';

  @override
  String get kindVegetable => 'भाजी';

  @override
  String get kindFruit => 'फळां';

  @override
  String get kindNut => 'सुको मेवो आनी बियो';

  @override
  String get kindSweet => 'गोड पदार्थ';

  @override
  String get kindSnack => 'स्नॅक्स';

  @override
  String get kindFastFood => 'फास्ट फूड';

  @override
  String get kindHotDrink => 'च्या आनी कॉफी';

  @override
  String get kindDrink => 'थंड पेयां';

  @override
  String get kindFat => 'तेल आनी तूप';

  @override
  String get kindOther => 'हेर';

  @override
  String get noFoodsHere => 'हांगा कांयच ना';

  @override
  String get noFoodsYours => 'तुमी स्वता घाल्लीं खाणां हांगा आसतात.';

  @override
  String get noFoodsEdited =>
      'खंयचेंय खाण उगडात, आनी ताचे आंकडे, नांव वा फोटो बदलपाक “खाणाची म्हायती बदलात” हाचेर टॅप करात.';

  @override
  String get noFoodsFavourites =>
      'खाण हांगा मेळोवपाक ताच्या नखेत्राचेर टॅप करात.';

  @override
  String get noFoodsHidden =>
      'तुमी लिपयतात तीं खाणां सगळ्या वळेरींतल्यान आनी सोदांतल्यान वतात, आनी हांगा उरतात.';

  @override
  String get noFoodsFilter =>
      'खंयचेंच खाण जुळना. उणे फिल्टर वा दुसरें उतर घालून पळयात.';

  @override
  String get noData => 'डेटा ना';

  @override
  String get hideFood => 'लिपयात';

  @override
  String get unhideFood => 'परत दाखयात';

  @override
  String get foodHidden => 'लिपयलें. नोंद केल्लीं जेवणां उरतात.';

  @override
  String get foodShown => 'खाण परत आयलें';

  @override
  String get addToMeal => 'जेवणांत घालात';

  @override
  String get backToOriginal => 'मूळ रूप परत हाडात';

  @override
  String get originalBack => 'मूळ रूप परत आयलें';

  @override
  String get similarFood => 'अशेंच दुसरें खाण';

  @override
  String updateOldMeals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count पोरण्या जेवणांनी वेगळे आंकडे आसात.',
      one: '$count पोरण्या जेवणांत वेगळे आंकडे आसात.',
    );
    return '$_temp0';
  }

  @override
  String get updateOldMealsYes => 'अपडेट करात';

  @override
  String oldMealsUpdated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count जेवणां अपडेट जालीं',
      one: '$count जेवण अपडेट जालें',
    );
    return '$_temp0';
  }

  @override
  String get picture => 'फोटो';

  @override
  String get pictureTake => 'फोटो काडात';

  @override
  String get pictureChoose => 'ॲपांतल्यान वेंचात';

  @override
  String get pictureNone => 'फोटो ना';

  @override
  String get pictureUsual => 'सदचो फोटो';

  @override
  String get pictureYours => 'तुमचो फोटो';

  @override
  String get searchPictures => 'फोटो सोदात';

  @override
  String get searchPackaged => 'पॅकेटांतलीं खाणां ऑनलायन सोदात';

  @override
  String get searchPackagedNote => 'फकत हें उतर Open Food Facts कडेन धाडटा';

  @override
  String packagedNone(String query) {
    return 'Open Food Facts कडेन “$query” खातीर पुराय म्हायती आशिल्लें उत्पादन ना.';
  }

  @override
  String get packagedBusy =>
      'Open Food Facts कडेन आतां खूब चड सोद येतात. एका मिनटान परत यत्न करात.';

  @override
  String get ukBody =>
      'खूब खाणां McCance and Widdowson’s Composition of Foods हातूंतल्यान येतात, जें यूके सरकारान उजवाडायलां. तातूंत Open Government Licence v3.0 परवान्या सकयल दिल्ली सार्वजनीक क्षेत्राची म्हायती आसा. यूके ह्या ॲपाक पाठिंबो दिना. ताच्या कार्ब्सांत फायबर धरिना, USDA च्या कार्ब्सांत तो धरतात.';

  @override
  String howToDo(String name) {
    return '$name कशें करचें';
  }

  @override
  String figureOf(String name, String muscles) {
    return '$name चें चित्र. $muscles.';
  }

  @override
  String get worksMost => 'सगळ्यांत चड काम';

  @override
  String get helps => 'मजत';

  @override
  String get youNeed => 'कितें जाय';

  @override
  String get gearDumbbell => 'डंबेल';

  @override
  String get gearBarbell => 'बारबेल';

  @override
  String get gearMachine => 'मशीन वा केबल';

  @override
  String get stopFigure => 'हालचाल थांबयात';

  @override
  String get playFigure => 'हालचाल दाखयात';

  @override
  String get figureStart => 'सुरवात';

  @override
  String get figureEnd => 'शेवट';

  @override
  String get tipsUnchecked =>
      'चित्र आनी सुचोवण्यो CaloLens न तयार केल्यात. अजून खंयच्याच प्रशिक्षकान तांची तपासणी करूंक ना.';

  @override
  String get tipsInEnglish => 'सुचोवण्यो सद्या फकत इंग्लीश आनी हिंदींत आसात.';

  @override
  String get logScan => 'स्कॅन';

  @override
  String get scanTitle => 'पॅकेट स्कॅन करात';

  @override
  String get scanPoint => 'बारकोड वा पोशण तक्तो';

  @override
  String get scanPointTable => 'कॅमेरा पोशण तक्त्याचेर धरात';

  @override
  String get scanReading => 'तक्तो वाचता, फोन हालोवं नाकात';

  @override
  String get scanReadingPhoto => 'फोटो वाचता';

  @override
  String get scanReadTable => 'ताचे बदला तक्तो वाचात';

  @override
  String get scanNowTable => 'आतां पोशण तक्तो';

  @override
  String get scanNotFound =>
      'Open Food Facts कडेन हो बारकोड अजून ना. कॅमेरा पोशण तक्त्याचेर धरात. मागीर हें खाण तुमच्या वळेरींत उरतलें आनी परत वापरूंक मेळटलें.';

  @override
  String get scanNoValues =>
      'Open Food Facts कडेन हें उत्पादन आसा, पूण ताचे पोशणाचे आंकडे नात वा चुकीचे आसात. कॅमेरा पॅकेटा वयल्या पोशण तक्त्याचेर धरात.';

  @override
  String get scanTableOffline =>
      'वा कॅमेरा पोशण तक्त्याचेर धरात. हें इंटरनॅट नासतना चलता.';

  @override
  String get scanType => 'आंकडे टायप करात';

  @override
  String get scanUnclear => 'तक्तो वाचप कठीण जाता';

  @override
  String get scanUnclearTip => 'फोन लागीं आनी सरळ धरात, चमक पडना अशें.';

  @override
  String scanMissing(String names) {
    return 'मेळूंक ना: $names.';
  }

  @override
  String get scanNoTable => 'पोशण तक्तो मेळूंक ना';

  @override
  String get scanNoTableTip =>
      'फोटोंत पुराय तक्तो आसूंक जाय, इंग्लीश भाशेंत आनी स्पश्ट.';

  @override
  String scanReadWith(String provider) {
    return '$provider कडल्यान वाचून घेयात';
  }

  @override
  String scanAsking(String provider) {
    return '$provider तक्तो वाचता';
  }

  @override
  String get scanTableRead => 'तक्तो वाचलो';

  @override
  String get scanNumber => 'वा बारकोड टायप करात';

  @override
  String get scanAgain => 'परत स्कॅन करात';

  @override
  String get scanTableOpen => 'आंकडे तपासपाक टॅप करात.';

  @override
  String get scanPrivacy =>
      'तक्ते ह्याच फोनाचेर वाचतात. फकत बारकोडाचो नंबर Open Food Facts कडेन धाडटात. ताची म्हायती स्वयंसेवक दितात, देखून ती लेबला कडेन ताळून पळयात.';

  @override
  String get scanRowNote => 'पोशण तक्त्या वयल्यान हो फॉर्म भरता';

  @override
  String get labelPhoto => 'पोशण तक्तो';

  @override
  String get labelPhotoOpen => 'पोशण तक्त्याचो फोटो, उगडात';

  @override
  String get labelCompare => 'आंकडे फोटो कडेन ताळून पळयात.';

  @override
  String labelDoubts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'फोटो कडेन ताळून पळयात. $count आंकडे तपासचे पडटात.',
      one: 'फोटो कडेन ताळून पळयात. 1 आंकडो तपासचो पडटा.',
    );
    return '$_temp0';
  }

  @override
  String get labelCheck => 'तपासात';

  @override
  String get labelNotRead => 'वाचूंक जालें ना. टायप करात.';

  @override
  String get hundredMl => '100 ml';

  @override
  String get frontPhoto => 'फुडल्या वटेनचो फोटो';

  @override
  String get frontNoName => 'नांव वाचूंक जालें ना. आतां हो ह्या खाणाचो फोटो.';

  @override
  String get units => 'मापाचीं एककां';

  @override
  String get unitsMetric => 'मेट्रिक';

  @override
  String get unitsUs => 'अमेरिकन';

  @override
  String get lockBackup => 'पासफ्रेजान कुलूप घालात';

  @override
  String get lockBackupOn => 'जाका पासफ्रेज खबर आसा, तोच फायल उगडूंक शकता.';

  @override
  String get lockBackupOff => 'जाचे कडेन फायल आसा, तो ती वाचूंक शकता.';

  @override
  String get backupPhotos => 'जेवणाचे फोटो जोडात';

  @override
  String backupPhotosNote(int count, String size) {
    return '$count फोटो, सुमार $size';
  }

  @override
  String get backupNoPhotos => 'अजून जेवणाचे फोटो सांबाळूंक नात';

  @override
  String get backupSaving => 'सांबाळटा';

  @override
  String backupSavedOpen(String file) {
    return '$file\nती सुरक्षीत जाग्यार दवरात. जाचे कडेन ती आसा, तो ती वाचूंक शकता.';
  }

  @override
  String photosRestored(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count फोटो परत आपल्या जेवणां कडेन आयले.',
      one: '1 फोटो परत आपल्या जेवणा कडेन आयला.',
    );
    return '$_temp0';
  }

  @override
  String get startSkip => 'सोडून दियात';

  @override
  String get startNext => 'फुडें';

  @override
  String get startNotNow => 'आतां नाका';

  @override
  String get startLater => 'मागीर';

  @override
  String startPageOf(int n, int all) {
    return '$all पानां मदलें $n';
  }

  @override
  String get startSkipped =>
      'तुमच्यो जापो सांबाळून दवरल्यात. सेटिंग्सांतल्यान केन्नाय फुडें वचूं येता.';

  @override
  String get typeNumber => 'बरोवंक टॅप करात';

  @override
  String get startHello => 'नमस्कार.';

  @override
  String get startHelloNote =>
      'आमी तीन थिपके आनी आमचे कांय प्रस्न आसात. दर एक जाप मागीर बदलूं येता.';

  @override
  String get startHaveBackup => 'म्हजे कडेन बॅकअप आसा';

  @override
  String get startPlate => 'तुमच्या ताटांत कितें आसा?';

  @override
  String get startPlateNote =>
      'कांय पदार्थांचेर टॅप करात. च्या लेगीत मेजतात. माफ करात.';

  @override
  String startPlateAdd(String food, String kcal) {
    return 'ताटांत घालात: $food, $kcal kcal';
  }

  @override
  String get startPlateOff => 'निमाणो पदार्थ काडात';

  @override
  String get startAte => 'हांवें हें खरेंच खालें';

  @override
  String get startPlaying => 'फकत खेळ आशिल्लो';

  @override
  String get startAteSaved => 'हें तुमचे डायरींत आसा.';

  @override
  String get startKitchen => 'खंयचें जेवण घरच्या भशेन दिसता?';

  @override
  String get startKitchenNote =>
      'हाका लागून तुमचें जेवण वळखुपाक आदार जाता. हेर सगळेंय खायात.';

  @override
  String get startBothKitchens => 'दोनूय';

  @override
  String get startAge => 'तुमची पिराय कितली?';

  @override
  String get startAgeNote => 'केक फकत सजावटी खातीर.';

  @override
  String get startYoung =>
      'कॅलरी कॅल्क्युलेटर फकत प्रौढ लोकां खातीर, म्हणून ते प्रस्न आमी सोडून दितात. हेर सगळें तुमचे खातीरूय आसा.';

  @override
  String get startHeight => 'तुमची उंचाय कितली?';

  @override
  String get startHeightNote => 'दर खिणाक चड उंच.';

  @override
  String get startWeight => 'तुमचें वजन कितलें?';

  @override
  String get startWeightNote => 'सुरवात करपाक एक आंकडो, इतलेंच.';

  @override
  String get startFat => 'आनी आंगांतलें फॅट?';

  @override
  String get startFatNote =>
      'अदमासाचो आंकडो पुरो. योग्य प्रोटीन थारावपाक ताचो आदार जाता.';

  @override
  String get startFatEstimate => 'अदमास काडून दियात';

  @override
  String get startFatChoose => 'निवडात वा मेजात';

  @override
  String get startMove => 'तुमची हालचाल कितली आसता?';

  @override
  String get startTraining => 'तुमी वेट ट्रेनिंग करतात?';

  @override
  String get startTrainingNote => 'भाजयेच्यो पोतयो मेजिनात. अजून तरी.';

  @override
  String startTrainingDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'सप्तकांत $days दीस',
      zero: 'सद्या ना',
    );
    return '$_temp0';
  }

  @override
  String get startPlan => 'वर्कआउट प्लॅन जाय?';

  @override
  String get startPlanNote => 'खंयच्या दिसा कितें करचें तें हो सांगता.';

  @override
  String get startPlanFits => 'तुमच्या दिसांक जुळटा';

  @override
  String get startPlanTake => 'हो प्लॅन सुरू करात';

  @override
  String get startNoPlan => 'प्लॅन नाका';

  @override
  String get startAim => 'तुमकां कितें जाय?';

  @override
  String get startOwnNumber => 'म्हजो स्वताचो आंकडो आसा';

  @override
  String get startCalculate => 'म्हजे खातीर हिशोब करात';

  @override
  String get startOwnNote => 'सादारण दिसा तुमकां खावंक जाय तितल्यो कॅलरी.';

  @override
  String get startGoal => 'तुमचो दीस एका आंकड्यांत';

  @override
  String get startApp => 'तुमचे आवडी प्रमाण करात';

  @override
  String get startAppNote => 'तीन स्विच, दर थिपक्याक एक.';

  @override
  String get startLock => 'बॅकअप फायलींक कुलूप घालात';

  @override
  String get startAi => 'उलयात वा फोटो काडात';

  @override
  String get startAiNote =>
      'एका वाक्या वयल्यान वा फोटो वयल्यान जेवणाची नोंद जाता. ते खातीर AI सेवेची चावी जाय. तुमी धाडटात तितलेंच तिका मेळटा.';

  @override
  String get startAiConnect => 'जोडात';

  @override
  String startAiConnected(String name) {
    return '$name जोडलां.';
  }

  @override
  String get startReady => 'सगळें तयार.';

  @override
  String get startReadyNote =>
      'थिपके आतां मातशे न्हिदतले. तुमी सुरू करूं शकतात.';

  @override
  String get startNoGoal => 'अजून ध्येय ना. तें सेटिंग्सांत मेळटलें.';

  @override
  String get startAgain => 'सुरवात परतून चलयात';

  @override
  String get startAgainNote =>
      'तुमच्यो जापो भरिल्ल्यो आसतल्यो आनी तुमचें जेवण तशेंच उरतलें.';

  @override
  String get logHoldTip =>
      'टीप: “नोंद करात” दामून धरात आनी बोट वयर सरकयात, बेगीन वेंचूंक मेळटा.';

  @override
  String get notifications => 'सुचोवण्यो';

  @override
  String get notificationsOff => 'सगळें बंद';

  @override
  String get notificationsNote => 'जेवण, वर्कआउट, वजन आनी बॅकअप';

  @override
  String get notificationsIntro =>
      'रिमायंडर ह्याच फोनाचेर तयार जातात. तुमी कितें खाल्लें वा तुमचें वजन कितलें तें तातूंत केन्नाच दिसना.';

  @override
  String get remindMeals => 'जेवण नोंद नासल्यार';

  @override
  String get remindMealsNote => 'फकत तें जेवण अजून रितें आसल्यार';

  @override
  String remindAt(String time) {
    return '$time वाजतां';
  }

  @override
  String remindUsual(String time) {
    return '$time वाजतां, तुमच्या सदच्या वेळा उपरांत';
  }

  @override
  String get remindNever => 'तुमी हें जेवण नोंद करिनात';

  @override
  String get remindFollow => 'म्हज्या सदच्या वेळार दवरात';

  @override
  String get remindWorkout => 'वर्कआउटाचे दीस';

  @override
  String get remindWorkoutNote => 'तुमच्या प्लॅनाच्या दिसांनी';

  @override
  String get remindNoPlan => 'प्लॅन सुरू केल्यार सुरू जातलें';

  @override
  String get remindRest => 'विसवाचो वेळ सोंपतकच';

  @override
  String get remindRestNote => 'दोन सेटां मदीं संकेत, स्क्रीन बंद आसल्यारूय';

  @override
  String get remindRestOpen =>
      'फकत ॲप उगडें आसतना. स्क्रीन बंद आसल्यारूय संकेत मेळपाक, फोनांत थारायिल्ल्या वेळारूच सुचोवणी दिवपाची परवानगी जाय.';

  @override
  String get remindAllow => 'परवानगी दियात';

  @override
  String get remindWeight => 'सप्तकांतल्यान एक फावट वजन';

  @override
  String get remindWeightNote => 'फकत तुमी 7 दीस वजन करूंक ना जाल्यार';

  @override
  String get remindCheckIn => 'दर दोन सप्तकांनी प्रगतीची तपासणी';

  @override
  String get remindCheckInNote => 'फकत पुरेशीं जेवणां आनी वजनां नोंद आसल्यार';

  @override
  String get remindBackup => 'म्हयन्यांतल्यान एक फावट बॅकअप';

  @override
  String get remindBackupNote =>
      'फकत फाटल्या बॅकअपा उपरांत नवीं जेवणां नोंद आसल्यार';

  @override
  String get remindBlocked =>
      'तुमचो फोन CaloLens च्यो सुचोवण्यो दाखयना. फोनाच्या सेटिंग्सांत तांकां परवानगी दियात.';

  @override
  String get remindTest => 'टेस्ट सुचोवणी धाडात';

  @override
  String get remindTestTitle => 'ही एक टेस्ट';

  @override
  String get remindTestBody => 'तुमचे रिमायंडर अशे दिसतले.';

  @override
  String get remindMissing => 'रिमायंडर येवंक ना?';

  @override
  String get remindMissingBody =>
      'कांय फोन बॅटरी वाटावपाक रिमायंडर आडावन दवरतात. फोनाचीं सेटिंग्स उगडात, CaloLens वेंचात, आनी ताका आपसूक सुरू जावपाक आनी बॅटरीची मर्यादा नासतना चलपाक परवानगी दियात. रिमायंडर एका वरा मेरेन उसरां लेगीत येवंक शकता.';

  @override
  String get noticeMealBody =>
      'तुमी कितें खाल्लें? उलोवन सांगात, वा फोटो काडात.';

  @override
  String get noticeWorkout => 'वर्कआउटाचो दीस';

  @override
  String noticeWorkoutBody(String name) {
    return 'फुडलो: $name';
  }

  @override
  String get noticeRest => 'विसवाचो वेळ सोंपलो';

  @override
  String get noticeRestBody => 'आतां फुडल्या सेटाचो वेळ';

  @override
  String get noticeWeight => 'वजन करपाचो वेळ जालो';

  @override
  String get noticeWeightBody =>
      'सप्तकांतल्यान एक फावट पुरो. ट्रेंड म्हत्वाचो.';

  @override
  String get noticeCheckIn => 'दोन सप्तकां पुराय जालीं';

  @override
  String get noticeCheckInBody => 'तुमचें ध्येय कशें चल्लां तें पळयात.';

  @override
  String get noticeBackup => 'बॅकअप सेव्ह करात';

  @override
  String get noticeBackupBody => 'तुमची डायरी फकत ह्या फोनाचेर आसा.';

  @override
  String get startRemind => 'म्हाका जेवण नोंद करपाची याद करून दियात';

  @override
  String restLeft(String time) {
    return 'विसव: $time';
  }

  @override
  String restOver(String time) {
    return 'विसव $time आदीं सोंपलो';
  }

  @override
  String restLength(String time) {
    return '$time विसव. बदलपाक टॅप करात.';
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
  String get startNew => 'कॅलरी मेजप तुमचे खातीर नवें?';

  @override
  String get startNewYes => 'हय, म्हाका समजायात';

  @override
  String get startNewYesNote => '5 ल्हान पानां';

  @override
  String get startNewNo => 'हांवें आदीं कॅलरी मेजल्यात';

  @override
  String get startNewNoNote => 'फकत जेवण कशें नोंद करप तें';

  @override
  String get startEnergy => 'कॅलरी म्हणल्यार कितें?';

  @override
  String get startEnergyNote =>
      'ऊर्जेचें एक ल्हान प्रमाण. ती खाणांतल्यान मेळटा आनी तुमची कूड ती वापरता, न्हिदेंत लेगीत. ॲप तिका kcal अशें बरयता.';

  @override
  String get startEnergySame =>
      'एका चमच्या तेलांत आनी हातूंतल्या खंयच्याय एकांत सुमार सारकीच ऊर्जा आसता:';

  @override
  String get startBalance => 'उणें, तितलेंच वा चड खाल्यार?';

  @override
  String get startBalanceNote => 'तुमची कूड जितली ऊर्जा वापरता, तिचे तुळेंत.';

  @override
  String get startLess => 'उणें';

  @override
  String get startSame => 'तितलेंच';

  @override
  String get startMore => 'चड';

  @override
  String get startLessNote => 'सप्तकां वतात तशें तुमचें वजन सवकास उणें जाता.';

  @override
  String get startSameNote => 'तुमचें वजन सुमार तितलेंच उरता.';

  @override
  String get startMoreNote => 'सप्तकां वतात तशें तुमचें वजन सवकास वाडटा.';

  @override
  String get startOneDay =>
      'एका दिसान खूब उणो फरक पडटा. मीठ आनी उदक हांकां लागूनय वजन उणें-चड जाता.';

  @override
  String get startThree => 'आमी प्रोटीन, कार्ब्स आनी फॅट.';

  @override
  String get startThreeNote =>
      'खाण आमच्या मिश्रणान तयार जाता. आमचे रंग तुमकां पुराय ॲपांत दिसतले.';

  @override
  String get startProtein =>
      'तुमची कूड घडयता आनी तिची दुरुस्ती करता. दाळ, धंय, तांतयां, पनीर, नुस्तें.';

  @override
  String get startCarbs => 'बेगीन मेळपी ऊर्जा. शीत, रोटी, फळां, साकर.';

  @override
  String get startFatIs => 'उण्या जाग्यांत खूब ऊर्जा. तेल, तूप, काजू, बदाम.';

  @override
  String get startDay => 'दिसाक एक आंकडो';

  @override
  String get startDayNote =>
      'दिसाक सुमार कितलें खावचें तें तुमचें ध्येय सांगता. हो आंकडो फकत एक देख.';

  @override
  String startDayOf(Object kcal) {
    return '$kcal पयकीं';
  }

  @override
  String get startDayWeek =>
      'मातशें चड वा उणें जाल्यार चलता. म्हत्व पुराय सप्तकाचें, एका दिसाचें न्हय.';

  @override
  String startLog(Object log) {
    return 'खाल्ले उपरांत “$log” हाचेर टॅप करात';
  }

  @override
  String get startLogNote =>
      'तें ॲपांत सगळ्यांत सकयल आशिल्लें पाचवें बटण. हांगा वापरून पळयात. कांयच सेव्ह जायना.';

  @override
  String get startLogEmpty => 'हांगा अजून कांयच ना';

  @override
  String get startWay => 'एक पद्दत वेंचात';

  @override
  String get startWayNote =>
      'आवाज आनी फोटो हांचे खातीर AI सेवेची चावी जाय. ते विशीं मागीर सांगतले.';

  @override
  String get startCheck => 'तपासून पळयात';

  @override
  String get startCheckSaid => 'तुमी सांगलें: “दाळ आनी दोन रोट्यो.”';

  @override
  String get startCheckPhoto => 'तुमी तुमच्या ताटाचो फोटो काडलो.';

  @override
  String get startCheckSearch => 'तुमी “दाळ” टायप केलें.';

  @override
  String get startCheckScan => 'तुमी कॅमेरा पॅकेटा मुखार धरलो.';

  @override
  String get startCheckNote =>
      'कॅलरी खाणाच्या तक्त्यांतल्यान येतात. ॲपांत एकादें खाण वा ताचें प्रमाण बदलपाक ताचेर टॅप करात.';

  @override
  String get startLogged => 'इतलेंच.';

  @override
  String get startLoggedNote =>
      'दरेक जेवण, खाण आनी पेय जाले उपरांत अशेंच करात. कांयच बरयनासतना रावचे परस अदमास बरो.';

  @override
  String get startOtherWay => 'दुसरी पद्दत वापरात';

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
