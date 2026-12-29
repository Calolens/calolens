// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Marathi (`mr`).
class AppLocalizationsMr extends AppLocalizations {
  AppLocalizationsMr([String locale = 'mr']) : super(locale);

  @override
  String get today => 'आज';

  @override
  String get yesterday => 'काल';

  @override
  String get diary => 'डायरी';

  @override
  String get trends => 'ट्रेंड';

  @override
  String get settings => 'सेटिंग्ज';

  @override
  String get slotBreakfast => 'नाश्ता';

  @override
  String get slotLunch => 'दुपारचे जेवण';

  @override
  String get slotSnack => 'स्नॅक्स';

  @override
  String get slotDinner => 'रात्रीचे जेवण';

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
      other: 'वाट्या',
      one: 'वाटी',
    );
    return '$_temp0';
  }

  @override
  String unitBowl(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'बाऊल',
      one: 'बाऊल',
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
      other: 'पळ्या',
      one: 'पळी',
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
      other: 'सर्व्हिंग',
      one: 'सर्व्हिंग',
    );
    return '$_temp0';
  }

  @override
  String get fatNone => 'अजिबात नाही';

  @override
  String get fatLittle => 'थोडे';

  @override
  String get fatNormal => 'नेहमीइतके';

  @override
  String get fatLots => 'खूप';

  @override
  String get fatQuestion => 'तेल, तूप किंवा लोणी किती?';

  @override
  String get sourceUsda => 'USDA';

  @override
  String get sourceUk => 'यूकेचा खाद्य डेटा';

  @override
  String get sourceRecipe => 'आमची रेसिपी, एक अंदाज';

  @override
  String get sourceOff => 'Open Food Facts';

  @override
  String get sourceUser => 'तुमचा पदार्थ';

  @override
  String get sourceAi => 'AI चा अंदाज';

  @override
  String get cancel => 'रद्द करा';

  @override
  String get save => 'सेव्ह करा';

  @override
  String get done => 'झाले';

  @override
  String get undo => 'मागे घ्या';

  @override
  String get delete => 'हटवा';

  @override
  String get remove => 'काढून टाका';

  @override
  String get add => 'जोडा';

  @override
  String get search => 'शोधा';

  @override
  String get clear => 'साफ करा';

  @override
  String get tryAgain => 'पुन्हा प्रयत्न करा';

  @override
  String mealsLogged(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'जेवणे नोंदवली',
      one: 'जेवण नोंदवले',
    );
    return '$_temp0';
  }

  @override
  String get setGoal => 'रोजचे ध्येय ठरवा';

  @override
  String copyPreviousDay(int count, String day) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$day: $count जेवणे कॉपी करा',
      one: '$day: $count जेवण कॉपी करा',
    );
    return '$_temp0';
  }

  @override
  String copied(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count जेवणे कॉपी केली',
      one: '$count जेवण कॉपी केले',
    );
    return '$_temp0';
  }

  @override
  String get logSpeak => 'बोला किंवा टाइप करा';

  @override
  String get logPhoto => 'फोटो';

  @override
  String get logSearch => 'शोधा';

  @override
  String added(String food) {
    return 'पदार्थ जोडला: $food';
  }

  @override
  String get amount => 'प्रमाण';

  @override
  String amountInvalid(String least, String most) {
    return '$least ते $most दरम्यानचे प्रमाण टाका.';
  }

  @override
  String get addFavourite => 'आवडत्या पदार्थांत जोडा';

  @override
  String get removeFavourite => 'आवडत्या पदार्थांतून काढा';

  @override
  String get searchHint => 'पदार्थ शोधा';

  @override
  String get favourites => 'आवडते';

  @override
  String get recent => 'अलीकडचे';

  @override
  String get searchFailed => 'शोध घेता आला नाही.';

  @override
  String noResults(String query) {
    return '“$query” साठी काही सापडले नाही';
  }

  @override
  String get addOwnFood => 'तुमचा स्वतःचा पदार्थ जोडा';

  @override
  String get editFood => 'पदार्थात बदल करा';

  @override
  String get notANumber => 'आकडा टाका.';

  @override
  String get valuesImplausible =>
      'यांचे वजन पदार्थाच्या वजनापेक्षा जास्त भरते. आकडे तपासा.';

  @override
  String get aiEstimateNote =>
      'हे आकडे AI चा अंदाज आहेत, पदार्थांच्या डेटाबेसमधले नाहीत. सेव्ह करण्यापूर्वी ते तपासा.';

  @override
  String get foodName => 'पदार्थाचे नाव';

  @override
  String get usualMeasure => 'नेहमीचे माप';

  @override
  String get speakTitle => 'बोला किंवा टाइप करा';

  @override
  String get speakHint => '2 इडली, सांबार आणि साखर घातलेली फिल्टर कॉफी';

  @override
  String get listeningStops => 'Listening. It stops when you are quiet.';

  @override
  String transcribing(String provider) {
    return '$provider तुमचे बोलणे मजकुरात बदलत आहे';
  }

  @override
  String analysing(String provider) {
    return '$provider पदार्थ शोधत आहे';
  }

  @override
  String get matching => 'पदार्थ शोधत आहे';

  @override
  String get speakNeedsProvider =>
      'यासाठी AI सेवा लागते. निवडण्यासाठी टॅप करा.';

  @override
  String get micDenied =>
      'CaloLens ला मायक्रोफोन वापरण्याची परवानगी नाही. फोनच्या सेटिंग्जमध्ये परवानगी द्या, किंवा तुमचे जेवण टाइप करा.';

  @override
  String get micFailed => 'पुन्हा प्रयत्न करा, किंवा तुमचे जेवण टाइप करा.';

  @override
  String get noFoodInText =>
      'यात कोणताही पदार्थ सापडला नाही. डिशची नावे सांगून पहा, उदाहरणार्थ “2 इडली आणि सांबार”.';

  @override
  String get workOffline => 'याच फोनवर ओळखा';

  @override
  String get findFoods => 'पदार्थ शोधा';

  @override
  String get staysOnPhone => 'याच फोनवर ओळखले. काहीही पाठवले जात नाही.';

  @override
  String textGoesTo(String provider) {
    return 'तुमचे शब्द तुमची API की वापरून $provider कडे जातात.';
  }

  @override
  String get openAiSettings => 'AI सेटिंग्ज उघडा';

  @override
  String get photoTitle => 'जेवणाचा फोटो';

  @override
  String get photoTips => 'थोडे वरून, चांगल्या उजेडात.';

  @override
  String get camera => 'कॅमेरा';

  @override
  String get gallery => 'गॅलरी';

  @override
  String get noteOptional => 'टीप (ऐच्छिक)';

  @override
  String get noteHint => 'तुपात केलेले, अर्धेच खाल्ले';

  @override
  String get cameraFailed => 'पुन्हा प्रयत्न करा, किंवा गॅलरीतून फोटो निवडा.';

  @override
  String get photoUnreadable => 'ही फाइल ॲपला वाचता येईल असा फोटो नाही.';

  @override
  String get noFoodInPhoto => 'दुसरा फोटो वापरून पहा, किंवा पदार्थ शोधा.';

  @override
  String photoGoesTo(String provider) {
    return 'फोटो लोकेशनशिवाय, तुमची API की वापरून $provider कडे जातो.';
  }

  @override
  String get mealPhoto => 'तुमच्या जेवणाचा फोटो';

  @override
  String get reviewTitle => 'तुमचे जेवण तपासा';

  @override
  String get editMeal => 'जेवणात बदल करा';

  @override
  String pleaseCheck(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count तपासायचे',
      one: 'कृपया तपासा',
    );
    return '$_temp0';
  }

  @override
  String get decisionsFailed =>
      'AI मध्येच थांबले, त्यामुळे प्रत्येक पदार्थ तपासा.';

  @override
  String youSaid(String text) {
    return '“$text”';
  }

  @override
  String get workedOutHere => 'याच फोनवर हिशोब केला';

  @override
  String sentTo(String provider) {
    return 'तुमची API की वापरून $provider कडे पाठवले';
  }

  @override
  String get addFood => 'पदार्थ जोडा';

  @override
  String get photoLimits =>
      'लपलेले तेल किंवा खाली असलेले पदार्थ फोटोत दिसत नाहीत, त्यामुळे प्रमाण हा अंदाज असतो.';

  @override
  String removed(String food) {
    return 'पदार्थ काढला: $food';
  }

  @override
  String get mealDeleted => 'जेवण हटवले';

  @override
  String get mealNotDeleted => 'जेवण हटवले गेले नाही. पुन्हा प्रयत्न करा.';

  @override
  String get changeFood => 'पदार्थ बदला';

  @override
  String heardAs(String name) {
    return '“$name” वरून';
  }

  @override
  String askFood(String name) {
    return '“$name” म्हणजे यापैकी कोणता पदार्थ?';
  }

  @override
  String get somethingElse => 'दुसरे काहीतरी';

  @override
  String get askAmount => 'किती होते?';

  @override
  String get askHidden => 'काही भाग लपलेला असू शकतो. किती होते?';

  @override
  String noMatch(String name) {
    return '“$name” साठी काही सापडले नाही';
  }

  @override
  String chooseFirst(String name) {
    return '“$name” साठी पदार्थ निवडा किंवा ते काढून टाका.';
  }

  @override
  String askForEstimate(String provider) {
    return '$provider कडून अंदाज घ्या';
  }

  @override
  String rangeAndMacros(String low, String high, String protein) {
    return 'बहुधा $low ते $high, $protein g प्रोटीनसह';
  }

  @override
  String get saveMeal => 'जेवण सेव्ह करा';

  @override
  String get mealMissing => 'हे जेवण आता तुमच्या डायरीत नाही.';

  @override
  String get savedTitle => 'जेवण सेव्ह झाले';

  @override
  String get writingSummary => 'सारांश लिहीत आहे';

  @override
  String writtenBy(String provider) {
    return 'तुम्ही खात्री केलेल्या आकड्यांवरून $provider ने लिहिले';
  }

  @override
  String get readAloud => 'वाचून दाखवा';

  @override
  String get preparingVoice => 'ऑडिओ तयार होत आहे';

  @override
  String summaryPlain(String foods) {
    return 'तुम्ही नोंदवले: $foods.';
  }

  @override
  String summaryTemplate(
    String foods,
    String kcal,
    String protein,
    String carbs,
    String fat,
  ) {
    return '$foods: $kcal kcal, त्यात $protein g प्रोटीन, $carbs g कार्ब्स आणि $fat g फॅट.';
  }

  @override
  String get lookUp => 'शोधा';

  @override
  String get barcodeInvalid =>
      'खाद्यपदार्थांच्या बारकोडमध्ये 8 ते 14 अंक असतात.';

  @override
  String get barcodeOffline =>
      'तुमचे इंटरनेट कनेक्शन तपासा. आधी स्कॅन केलेली उत्पादने ऑफलाइनही चालतात.';

  @override
  String get barcodeUnavailable =>
      'Open Food Facts कडून उत्तर मिळत नाही. नंतर पुन्हा प्रयत्न करा.';

  @override
  String get barcodeOff =>
      'हे उत्पादन तुमच्या फोनवर सेव्ह केलेले नाही. ते शोधताना फक्त बारकोड नंबर Open Food Facts कडे पाठवला जातो.';

  @override
  String lastDays(int count) {
    return '$count दिवस';
  }

  @override
  String get trendsEmpty => 'हे पेज भरण्यासाठी काही जेवणे नोंदवा.';

  @override
  String get weight => 'वजन';

  @override
  String weightInvalid(String least, String most) {
    return '$least ते $most दरम्यानचे वजन टाका.';
  }

  @override
  String get goalTitle => 'रोजचे ध्येय';

  @override
  String get goalCalculate => 'मोजून काढा';

  @override
  String get goalOwn => 'माझा आकडा';

  @override
  String get dailyEnergy => 'माझे ध्येय';

  @override
  String get age => 'वय';

  @override
  String get height => 'उंची';

  @override
  String get sex => 'लिंग';

  @override
  String get sexHelp =>
      'फक्त सूत्रासाठी. उत्तर दिले नाही तर मधला आकडा वापरला जातो.';

  @override
  String get female => 'स्त्री';

  @override
  String get male => 'पुरुष';

  @override
  String get preferNotToSay => 'उत्तर नाही';

  @override
  String get activity => 'माझी हालचाल';

  @override
  String get activitySedentary => 'बहुतेक वेळ बसून';

  @override
  String get pace => 'मला काय हवे';

  @override
  String get goalAdultsOnly =>
      'हे कॅल्क्युलेटर प्रौढांसाठी आहे. तुमचे वय 18 पेक्षा कमी असेल, तर कृपया डॉक्टरांना किंवा आहारतज्ज्ञांना विचारा.';

  @override
  String perDay(String kcal) {
    return 'दिवसाला $kcal kcal';
  }

  @override
  String maintenance(String kcal) {
    return 'तुम्ही बहुधा दिवसाला सुमारे $kcal kcal वापरता.';
  }

  @override
  String warnFloor(String kcal) {
    return 'हे ॲप $kcal kcal पेक्षा कमी ध्येय ठरवत नाही. यापेक्षा कमी खायचे असेल, तर त्याचे नियोजन डॉक्टरांसोबत करा.';
  }

  @override
  String get warnDeficit =>
      'तुम्ही बहुधा जेवढे वापरता त्यापेक्षा हे खूपच कमी आहे. वेग कमी ठेवला तर सातत्य राखणे सोपे जाते.';

  @override
  String get warnUnderweight =>
      'तुमच्या उंचीच्या मानाने तुमचे वजन आधीच कमी आहे. आणखी कमी करण्यापूर्वी कृपया डॉक्टरांशी बोला.';

  @override
  String get notMedical =>
      'CaloLens अंदाज देते, वैद्यकीय सल्ला नाही. तुम्ही गरोदर किंवा आजारी असाल, किंवा तुम्हाला कधी खाण्यासंबंधीचा विकार (ईटिंग डिसऑर्डर) झाला असेल, तर कृपया आधी तज्ज्ञांना विचारा.';

  @override
  String get saveGoal => 'ध्येय सेव्ह करा';

  @override
  String get inUse => 'वापरात';

  @override
  String get offlineNow => 'फक्त हा फोन';

  @override
  String agreeAgain(String provider) {
    return 'तुम्ही पुन्हा संमती देण्याची $provider वाट पाहत आहे';
  }

  @override
  String get customServer => 'तुमचा स्वतःचा सर्व्हर';

  @override
  String get sarvamNote => 'सर्व काही, भारतीय भाषांसाठी बनवलेले';

  @override
  String get openaiNote => 'फोटो आणि बोलणे, वाचून दाखवण्याची सोय नाही';

  @override
  String get anthropicNote => 'फोटो आणि मजकूर, बोलण्याची सोय नाही';

  @override
  String get customNote => 'OpenAI शी सुसंगत कोणताही पत्ता';

  @override
  String get sarvamData =>
      'फोटोंसाठी Sarvam ने होस्ट केलेली ओपन मॉडेल वापरली जातात. मॉडेलच्या प्रशिक्षणाबाबत Sarvam चे दस्तऐवज एकमेकांशी जुळत नाहीत. त्यांचे गोपनीयता धोरण म्हणते की तुम्ही नकार कळवला नाही, तर तुमचा कंटेंट वापरला जातो. त्यांचा परवाना म्हणतो की तुम्ही होकार कळवला नाही, तर तो वापरला जात नाही. तुमच्या Sarvam खात्यातील सेटिंग तपासा.';

  @override
  String get openaiData =>
      'तुमचा डेटा किती काळ ठेवला जातो आणि कसा वापरला जातो, हे OpenAI चे स्वतःचे नियम ठरवतात. संमती देण्यापूर्वी त्यांचे गोपनीयता धोरण वाचा.';

  @override
  String get anthropicData =>
      'तुमचा डेटा किती काळ ठेवला जातो आणि कसा वापरला जातो, हे Anthropic चे स्वतःचे नियम ठरवतात. डीफॉल्ट मॉडेलसाठी डेटा 30 दिवस ठेवला जाणे आवश्यक आहे. संमती देण्यापूर्वी त्यांचे गोपनीयता धोरण वाचा.';

  @override
  String get customData =>
      'हा सर्व्हर जे चालवतात, ते तुम्ही पाठवलेले वाचू शकतात. फक्त तुमचा विश्वास असलेला सर्व्हर वापरा.';

  @override
  String get sendsPhoto =>
      'तुम्ही विश्लेषणासाठी निवडलेले जेवणाचे फोटो, आकार लहान करून आणि लोकेशनशिवाय';

  @override
  String get sendsVoice =>
      'व्हॉइस रेकॉर्डिंग, जे पाठवल्यानंतर हा फोन लगेच हटवतो';

  @override
  String get sendsNumbers =>
      'तुम्ही जे टाइप करता ते आणि तुम्ही सर्वात जास्त कोणत्या प्रकारचे जेवण खाता ते. सारांशासाठी: सेव्ह केलेले जेवण, दिवसाची एकूण बेरीज आणि तुमचे ध्येय';

  @override
  String get neverSends =>
      'तुमचे वजन किंवा इतर दिवसांची जेवणे कधीही पाठवली जात नाहीत';

  @override
  String get getKey => 'API की मिळवा';

  @override
  String get readPrivacyPolicy => 'गोपनीयता धोरण';

  @override
  String get serverAddress => 'सर्व्हरचा पत्ता';

  @override
  String get apiKey => 'API की';

  @override
  String get apiKeyOptional => 'API की, असल्यास';

  @override
  String get keySaved =>
      'API की सेव्ह केलेली आहे. तीच ठेवायची असल्यास हे रिकामे सोडा.';

  @override
  String get keyStored =>
      'फक्त या फोनच्या सुरक्षित स्टोरेजमध्ये ठेवली जाते. वापराचे पैसे तुमची AI सेवा तुमच्याकडून घेते.';

  @override
  String get jobPhoto => 'फोटो';

  @override
  String get jobText => 'मजकूर';

  @override
  String get jobPhotoDecision => 'फोटोवरून निवड';

  @override
  String get jobTextDecision => 'मजकुरावरून निवड';

  @override
  String get jobSummary => 'सारांश';

  @override
  String get jobSpeech => 'बोलण्याचे मजकुरात रूपांतर';

  @override
  String get jobVoice => 'वाचून दाखवणे';

  @override
  String get adultConfirm => 'माझे वय 18 किंवा त्याहून जास्त आहे';

  @override
  String consent(String provider) {
    return 'हा डेटा $provider कडे पाठवण्यास माझी संमती आहे';
  }

  @override
  String get httpsNeeded => 'https:// ने सुरू होणारा पत्ता टाका';

  @override
  String get modelNeeded => 'या सर्व्हरने यादी दिली नाही. मॉडेलचे नाव टाका.';

  @override
  String get keyNeeded => 'तुमची API की टाका.';

  @override
  String get checkingKey => 'API की तपासत आहे';

  @override
  String get checkAndUse => 'API की तपासा आणि वापरा';

  @override
  String providerReady(String provider) {
    return '$provider तयार आहे';
  }

  @override
  String get keyRemoved => 'API की या फोनवरून काढली';

  @override
  String get removeKey => 'API की आणि संमती काढून टाका';

  @override
  String errorAuth(String provider) {
    return '$provider ने API की स्वीकारली नाही. ती पूर्ण आहे आणि अजून चालू आहे याची खात्री करा.';
  }

  @override
  String errorPayment(String provider) {
    return 'तुमच्या $provider खात्यातील क्रेडिट संपले आहे.';
  }

  @override
  String errorRateLimited(String provider) {
    return 'तुमच्या खात्यातून $provider कडे खूप जास्त विनंत्या जात आहेत. एक मिनिट थांबा आणि पुन्हा प्रयत्न करा.';
  }

  @override
  String errorModel(String provider) {
    return 'ॲपमध्ये निवडलेले मॉडेल $provider ला माहीत नाही. दुसरे निवडा.';
  }

  @override
  String errorRefused(String provider) {
    return '$provider ने उत्तर देण्यास नकार दिला. वेगळ्या प्रकारे प्रयत्न करा.';
  }

  @override
  String get errorTooLarge =>
      'हे पाठवण्यासाठी खूप मोठे आहे. लहान फोटो वापरून पहा.';

  @override
  String errorNetwork(String provider) {
    return '$provider शी संपर्क झाला नाही. तुमचे इंटरनेट कनेक्शन तपासा.';
  }

  @override
  String errorTimeout(String provider) {
    return '$provider ने उत्तर द्यायला खूप वेळ लावला. पुन्हा प्रयत्न करा.';
  }

  @override
  String get errorNoSpeech =>
      'फोन थोडा जवळ धरून पुन्हा प्रयत्न करा, किंवा तुमचे जेवण टाइप करा.';

  @override
  String errorBadResponse(String provider) {
    return '$provider ने दिलेले उत्तर ॲपला वापरता आले नाही. पुन्हा प्रयत्न करा.';
  }

  @override
  String errorServer(String provider) {
    return '$provider मध्ये सध्या काही अडचण आहे. नंतर पुन्हा प्रयत्न करा.';
  }

  @override
  String get errorNotFood =>
      'AI ला हा पदार्थ माहीत नाही. तो तुम्ही स्वतः जोडा.';

  @override
  String get errorCancelled => 'थांबवले.';

  @override
  String get backupTitle => 'बॅकअप';

  @override
  String get backupIntro =>
      'एक फाइल, सुरक्षित ठेवण्यासाठी किंवा नवीन फोनवर नेण्यासाठी.';

  @override
  String get passphrase => 'पासफ्रेज';

  @override
  String get passphraseAgain => 'तोच पासफ्रेज पुन्हा';

  @override
  String passphraseShort(int count) {
    return 'किमान $count अक्षरे वापरा.';
  }

  @override
  String get passphraseMismatch => 'दोन्ही पासफ्रेज वेगवेगळे आहेत.';

  @override
  String get passphraseNeeded => 'बॅकअपचा पासफ्रेज टाका.';

  @override
  String get passphraseWarning =>
      'हरवलेला पासफ्रेज कोणीही परत मिळवून देऊ शकत नाही. तो सुरक्षित ठिकाणी लिहून ठेवा.';

  @override
  String get showPassphrase => 'पासफ्रेज दाखवा';

  @override
  String get hidePassphrase => 'पासफ्रेज लपवा';

  @override
  String get createBackup => 'फाइल सेव्ह करा';

  @override
  String get restoreBackup => 'रिस्टोअर करा';

  @override
  String get backupNotABackup => 'हा CaloLens चा बॅकअप नाही. दुसरी फाइल निवडा.';

  @override
  String get backupTooNew =>
      'हा बॅकअप नवीन आवृत्तीतला आहे. आधी CaloLens अपडेट करा.';

  @override
  String get backupWrongPassphrase =>
      'पासफ्रेज चुकीचा आहे, किंवा फाइलमध्ये बदल झाला आहे.';

  @override
  String get backupDamaged => 'बॅकअप खराब झाला आहे. काहीही बदलले नाही.';

  @override
  String get summaries => 'सारांश';

  @override
  String get aiSummaries => 'AI सारांश';

  @override
  String get aiSummariesNote =>
      'तुम्ही खात्री केलेल्या आकड्यांवरून तुमची AI सेवा लिहिते';

  @override
  String get summaryLanguage => 'सारांशाची भाषा';

  @override
  String get foodISeeMost => 'माझे नेहमीचे खाणे';

  @override
  String get southIndian => 'दक्षिण भारतीय';

  @override
  String get northIndian => 'उत्तर भारतीय';

  @override
  String get privacyAndNumbers => 'गोपनीयता आणि आकडे';

  @override
  String get hideNumbers => 'आकडे लपवा';

  @override
  String get hideNumbersNote => 'कॅलरी न पाहता तुमचे खाणे नोंदवा';

  @override
  String get keepPhotos => 'जेवणाचे फोटो ठेवा';

  @override
  String get keepPhotosNote => 'फक्त या फोनवर. तुम्ही प्रत्येक फोटो हटवू शकता.';

  @override
  String get barcodeLookup => 'पॅकेटबंद पदार्थ ऑनलाइन शोधा';

  @override
  String get barcodeLookupNote =>
      'बारकोड नंबर, किंवा तुम्ही शोधता तो शब्द, Open Food Facts कडे पाठवला जातो';

  @override
  String get dataTitle => 'डेटा';

  @override
  String get aiActivity => 'AI कडे काय पाठवले';

  @override
  String get privacyIntro =>
      'ही यादी तुमच्या फोनवरच राहते. तिच्यात फोटो आणि रेकॉर्डिंग ठेवले जात नाहीत.';

  @override
  String get nothingSent => 'यादी रिकामी आहे.';

  @override
  String requests(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count विनंत्या',
      one: '$count विनंती',
    );
    return '$_temp0';
  }

  @override
  String get latestRequests => 'अलीकडच्या विनंत्या';

  @override
  String get failed => 'अयशस्वी';

  @override
  String get kindPhoto => 'जेवणाचा फोटो';

  @override
  String get kindText => 'टाइप केलेला किंवा बोललेला मजकूर';

  @override
  String get kindDecide => 'जेवणाबद्दलचे प्रश्न';

  @override
  String get kindSummary => 'सारांशासाठी जेवणाचे आकडे';

  @override
  String get kindSpeech => 'व्हॉइस रेकॉर्डिंग';

  @override
  String get kindVoice => 'वाचून दाखवण्यासाठी सारांशाचा मजकूर';

  @override
  String get kindEstimate => 'पदार्थाचे नाव';

  @override
  String get deleteHistory => 'हा इतिहास हटवा';

  @override
  String get deleteHistoryBody =>
      'हा इतिहास हटवला, तरी AI सेवेने स्वतःकडे काही ठेवले असेल तर ते हटत नाही.';

  @override
  String get sourcesTitle => 'डेटा आणि परवाने';

  @override
  String get usdaBody =>
      'अनेक मूलभूत पदार्थांची माहिती अमेरिकेच्या कृषी विभागाकडून (USDA) येते. हा डेटा पब्लिक डोमेनमध्ये आहे (CC0). USDA या ॲपचे समर्थन करत नाही.';

  @override
  String get recipesTitle => 'CaloLens च्या रेसिपी';

  @override
  String get recipesBody =>
      'भारतीय डिशचे आकडे आमच्या स्वतःच्या रेसिपी आणि USDA व यूकेच्या डेटातील घटक पदार्थांवरून काढले आहेत. हे पहिले मसुदे आहेत आणि ते अजून कोणीही वजन करून तपासलेले नाहीत. तुमच्या स्वयंपाकात बराच फरक असू शकतो, विशेषतः तेलात.';

  @override
  String get offBody =>
      'पॅकेटबंद पदार्थ Open Food Facts आणि त्याच्या स्वयंसेवकांकडून, Open Database License (ODbL) अंतर्गत येतात. ते इतर पदार्थांपासून वेगळे साठवले जातात.';

  @override
  String get rangesTitle => 'कॅलरीच्या रेंजबद्दल';

  @override
  String get rangesBody =>
      'जेवण तपासताना दिसणारी रेंज आम्ही गृहीत धरलेली आहे, ती मोजलेली चूक नाही: वजन केलेल्या पदार्थांसाठी सुमारे 10%, घरगुती मापांसाठी 20%, टाइप केलेल्या किंवा बोललेल्या प्रमाणासाठी 25% आणि फोटोंसाठी 35%.';

  @override
  String databaseVersion(String version) {
    return 'पदार्थांचा डेटाबेस $version';
  }

  @override
  String get softwareLicences => 'सॉफ्टवेअरचे परवाने';

  @override
  String get legalese => 'AGPL-3.0 परवान्याअंतर्गत मुक्त सॉफ्टवेअर.';

  @override
  String get welcomeBody =>
      'भारतीय आणि इतर जेवणांच्या कॅलरी, या फोनवर एन्क्रिप्ट केलेल्या. खाते नाही, CaloLens चा सर्व्हर नाही.';

  @override
  String get quickMatch => 'झटपट ओळख';

  @override
  String get quickMatchBody =>
      'AI सेवेशिवाय आणि इंटरनेटशिवाय, या फोनवरच फोटोवरून डिश सुचवते. योग्य डिश आणि प्रमाण तुम्ही निवडता.';

  @override
  String get quickMatchAskBody =>
      'ही फाइल Hugging Face वरून येते आणि तुमच्या फोनवर तेवढीच जागा घेते. तुमचा डेटा मर्यादित असेल तर Wi-⁠Fi वापरा.';

  @override
  String get quickMatchFailed =>
      'डाउनलोड थांबले. तुमचे इंटरनेट कनेक्शन तपासा, मग जिथे थांबले तिथून पुढे सुरू करा.';

  @override
  String quickMatchRemove(int mb) {
    return 'काढून टाका ($mb MB)';
  }

  @override
  String get quickMatchUse => 'याच फोनवर सुचवा';

  @override
  String get quickMatchPick => 'यापैकी कोणती?';

  @override
  String get quickMatchBroken =>
      'झटपट ओळख या फोनवर चालली नाही. त्याऐवजी पदार्थ शोधा.';

  @override
  String get textSource =>
      'पोषण तक्ते PaddlePaddle च्या PP-OCRv6 ने वाचले जातात, Apache 2.0 परवान्याअंतर्गत. CaloLens ने ते फोनसाठी रूपांतरित केले आहे.';

  @override
  String get quickMatchSource =>
      'फोटोवरून सुचवण्यासाठी Google चे SigLIP 2 वापरले जाते. ते litert-community ने फोनसाठी रूपांतरित केले असून Apache 2.0 परवान्याअंतर्गत आहे.';

  @override
  String downloaded(int percent, int mb) {
    return '$mb MB पैकी $percent%';
  }

  @override
  String get startFailedTitle => 'तुमची डायरी उघडली नाही';

  @override
  String get startFailed =>
      'ॲपचा डेटा उघडताना काहीतरी चूक झाली. तुमच्या डायरीत काहीही बदललेले नाही.';

  @override
  String get startKeyLost =>
      'तुमची डायरी अनलॉक करणारी सुरक्षा की सापडत नाही किंवा जुळत नाही. फोन रीस्टार्ट केल्याने कधीकधी मदत होते. तुमच्या डायरीच्या फाइलमध्ये काहीही बदललेले नाही.';

  @override
  String get startOver => 'नवीन डायरी सुरू करा';

  @override
  String get startOverTitle => 'नवीन डायरी सुरू करायची?';

  @override
  String get startOverBody =>
      'जुनी डायरी बाजूला ठेवली जाते, हटवली जात नाही, पण ॲप ती यापुढे वाचू शकत नाही. तुमच्याकडे बॅकअप फाइल असेल, तर ती नवीन डायरीत रिस्टोअर करता येईल.';

  @override
  String get addAgain => 'पुन्हा जोडा';

  @override
  String addedMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count पदार्थ जोडले',
      one: '$count पदार्थ जोडला',
    );
    return '$_temp0';
  }

  @override
  String addTo(String slot) {
    return '$slot यात जोडा';
  }

  @override
  String chosen(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count पदार्थ',
      one: '$count पदार्थ',
    );
    return '$_temp0';
  }

  @override
  String lessOf(String food) {
    return '$food कमी करा';
  }

  @override
  String moreOf(String food) {
    return '$food वाढवा';
  }

  @override
  String quickAdd(String food) {
    return '$food जोडा';
  }

  @override
  String quickRemove(String food) {
    return '$food काढा';
  }

  @override
  String get chooseDay => 'दिवस निवडा';

  @override
  String dayLogged(String day) {
    return '$day, काहीतरी नोंदवले आहे';
  }

  @override
  String get setGoalNote => 'प्रत्येक दिवस ध्येयाच्या तुलनेत कसा आहे ते पहा';

  @override
  String get tryExample => 'यापैकी एक वापरून पहा';

  @override
  String get example1 => '2 इडली आणि सांबार';

  @override
  String get example2 => 'डाळ आणि 2 चपाती';

  @override
  String get example3 => '1 प्लेट चिकन बिर्याणी';

  @override
  String get log => 'नोंदवा';

  @override
  String ofGrams(String grams) {
    return '$grams g पैकी';
  }

  @override
  String get eatenToday => 'kcal आज खाल्ल्या';

  @override
  String get eatenThen => 'kcal खाल्ल्या';

  @override
  String kcalLeft(String kcal) {
    return '$kcal kcal शिल्लक';
  }

  @override
  String kcalOver(String kcal) {
    return '$kcal kcal जास्त';
  }

  @override
  String goalOf(String kcal) {
    return 'ध्येय $kcal';
  }

  @override
  String get offlineChoice => 'फक्त हा फोन';

  @override
  String get offlineChoiceNote =>
      'काहीही पाठवले जात नाही. टाइप करा, शोधा किंवा स्कॅन करा';

  @override
  String get aiOff => 'AI बंद आहे';

  @override
  String nowInUse(String provider) {
    return '$provider वापरात आहे';
  }

  @override
  String whatItGets(String provider) {
    return '$provider ला काय मिळते';
  }

  @override
  String get whatServerGets => 'तुमच्या सर्व्हरला काय मिळते';

  @override
  String get yourKey => 'तुमची API की';

  @override
  String get yourServer => 'तुमचा सर्व्हर';

  @override
  String get paste => 'पेस्ट करा';

  @override
  String get nothingToPaste =>
      'पेस्ट करण्यासाठी काहीही नाही. आधी तुमची API की कॉपी करा.';

  @override
  String get showKey => 'API की दाखवा';

  @override
  String get hideKey => 'API की लपवा';

  @override
  String get modelName => 'मॉडेलचे नाव';

  @override
  String get modelNameHelp =>
      'तुमच्या सर्व्हरच्या यादीतून निवडण्यासाठी हे रिकामे सोडा';

  @override
  String get checkAndSave => 'तपासा आणि सेव्ह करा';

  @override
  String get tickBoth => 'पुढे जाण्यासाठी दोन्ही चौकटींवर टिक करा';

  @override
  String get startDiary => 'माझी डायरी सुरू करा';

  @override
  String get quickMatchOffer => 'फोटोवरून डिश ओळखा, ऑफलाइन';

  @override
  String get quickMatchOn => 'तयार आहे, ऑफलाइन चालते';

  @override
  String get quickMatchStopped => 'पूर्ण झाले नाही';

  @override
  String downloadSize(int mb) {
    return '$mb MB डाउनलोड करा';
  }

  @override
  String get continueDownload => 'डाउनलोड पुढे सुरू ठेवा';

  @override
  String get quickMatchRemoveTitle => 'झटपट ओळख काढून टाकायची?';

  @override
  String quickMatchRemoveBody(int mb) {
    return 'पुन्हा वापरण्यासाठी $mb MB पुन्हा डाउनलोड करावे लागतील.';
  }

  @override
  String get whatDidYouEat => 'तुम्ही काय खाल्ले?';

  @override
  String get typeHint => 'किंवा टाइप करा, जसे 3 डोसे आणि चटणी';

  @override
  String get speakReady => 'टॅप करा आणि बोला';

  @override
  String get speakReadyNote => 'तुम्ही काय खाल्ले ते तुमच्या भाषेत सांगा';

  @override
  String secondsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count सेकंद शिल्लक',
      one: '$count सेकंद शिल्लक',
    );
    return '$_temp0';
  }

  @override
  String get writingDown => 'लिहून घेत आहे';

  @override
  String get speakInstead => 'त्याऐवजी बोला';

  @override
  String get speakSetUp => 'तुमचे जेवण बोलून सांगा';

  @override
  String get speakAgain => 'पुन्हा बोला';

  @override
  String get noMicrophone => 'मायक्रोफोन बंद आहे';

  @override
  String get photoTipTitle => 'पूर्ण ताट फोटोत येऊ द्या';

  @override
  String get photoLoading => 'तयार करत आहे';

  @override
  String get otherPhoto => 'दुसरा फोटो निवडा';

  @override
  String get newPhoto => 'नवीन फोटो काढा';

  @override
  String get photoReaders => 'तुमचा फोटो कोण वाचेल?';

  @override
  String get photoAi => 'AI सेवा';

  @override
  String get photoAiNote =>
      'प्रत्येक पदार्थ आणि त्याचे प्रमाण ओळखते. तुमची स्वतःची API की लागते.';

  @override
  String get searchTheFood => 'पदार्थ शोधा';

  @override
  String get noneOfThese => 'यापैकी काहीच नाही? शोधा';

  @override
  String get noFoodTitle => 'कोणताही पदार्थ सापडला नाही';

  @override
  String get cameraClosed => 'कॅमेरा उघडला नाही';

  @override
  String get lookingUp => 'शोधत आहे';

  @override
  String get chooseAmount => 'प्रमाण निवडा';

  @override
  String get cameraStarting => 'कॅमेरा सुरू होत आहे';

  @override
  String get scannerDenied =>
      'CaloLens ला कॅमेरा वापरण्याची परवानगी नाही. फोनच्या सेटिंग्जमध्ये परवानगी द्या, किंवा नंबर टाइप करा.';

  @override
  String get scannerFailed => 'पुन्हा प्रयत्न करा, किंवा नंबर टाइप करा.';

  @override
  String get lightOn => 'लाइट लावा';

  @override
  String get lightOff => 'लाइट बंद करा';

  @override
  String get barcodeDigits => '8 ते 14 अंक';

  @override
  String get barcodeOffTitle => 'ऑनलाइन शोध बंद आहे';

  @override
  String get barcodeTurnOn => 'चालू करा आणि शोधा';

  @override
  String get failedKey => 'API की चालत नाही';

  @override
  String get failedCredit => 'क्रेडिट संपले';

  @override
  String get failedBusy => 'खूप जास्त विनंत्या';

  @override
  String get failedModel => 'अनोळखी मॉडेल';

  @override
  String get failedNetwork => 'इंटरनेट कनेक्शन नाही';

  @override
  String get failedSlow => 'खूप वेळ लागला';

  @override
  String get failedSpeech => 'शब्द ऐकू आले नाहीत';

  @override
  String get failedOther => 'ते जमले नाही';

  @override
  String quickMatchNote(int mb) {
    return 'AI किंवा इंटरनेटशिवाय, या फोनवरच डिश सुचवते. $mb MB.';
  }

  @override
  String get quickMatchLooking => 'याच फोनवर शोधत आहे';

  @override
  String get kcalInMeal => 'kcal या जेवणात';

  @override
  String foodsInMeal(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'पदार्थ या जेवणात',
      one: 'पदार्थ या जेवणात',
    );
    return '$_temp0';
  }

  @override
  String get foods => 'पदार्थ';

  @override
  String get mealNotSaved => 'जेवण सेव्ह झाले नाही';

  @override
  String get changesNotSaved => 'बदल सेव्ह झाले नाहीत';

  @override
  String get saveFailed => 'जेवण सेव्ह झाले नाही. पुन्हा प्रयत्न करा.';

  @override
  String fatNote(String level) {
    return 'तेल किंवा तूप: $level';
  }

  @override
  String ourGuess(String amount) {
    return 'आमचा अंदाज: $amount';
  }

  @override
  String get otherAmount => 'इतर';

  @override
  String get noFoodsLeft =>
      'हे जेवण रिकामे आहे. सेव्ह करण्यासाठी एक पदार्थ जोडा.';

  @override
  String get searchFood => 'पदार्थ शोधा';

  @override
  String kcalFrom(String foods) {
    return 'kcal यातून: $foods';
  }

  @override
  String leftToday(String kcal) {
    return 'आज $kcal kcal शिल्लक';
  }

  @override
  String noSummary(String reason) {
    return 'यावेळी सारांश नाही. $reason';
  }

  @override
  String get stopReading => 'वाचणे थांबवा';

  @override
  String get kcalUnit => 'kcal';

  @override
  String get searchAnyLanguage => 'कोणताही पदार्थ, कोणतीही भाषा';

  @override
  String get searchAnyLanguageBody =>
      'शोध इंटरनेटशिवाय चालतो. यापैकी एक वापरून पहा:';

  @override
  String get tryEnglish => 'idli';

  @override
  String get tryMalayalam => 'ചോറ്';

  @override
  String get tryHindi => 'दाल';

  @override
  String get noResultsBody =>
      'कमी अक्षरे किंवा वेगळे स्पेलिंग वापरून पहा. किंवा एकदा जोडा, म्हणजे पुढच्या वेळी ते इथे सापडेल.';

  @override
  String get dishesNote =>
      'डिश आमच्या स्वतःच्या रेसिपींवरून घेतल्या आहेत, ज्या अजून मसुदे आहेत. मूलभूत पदार्थ USDA आणि यूकेच्या डेटातून येतात.';

  @override
  String get tagYours => 'तुमचा';

  @override
  String editNamed(String food) {
    return '$food: बदल करा';
  }

  @override
  String get chosenFoods => 'निवडलेले पदार्थ';

  @override
  String get showChosen => 'निवडलेले पदार्थ दाखवा';

  @override
  String takenOut(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count पदार्थ काढले',
      one: '$count पदार्थ काढला',
    );
    return '$_temp0';
  }

  @override
  String get newFood => 'नवीन पदार्थ';

  @override
  String get saveFood => 'पदार्थ सेव्ह करा';

  @override
  String get foodDeleted => 'पदार्थ हटवला. नोंदवलेली जेवणे तशीच राहतात.';

  @override
  String get nameNeeded => 'पदार्थाला नाव द्या.';

  @override
  String get kcalNeeded => 'kcal टाका.';

  @override
  String get energyIn => 'यातील ऊर्जा';

  @override
  String get hundredGrams => '100 g';

  @override
  String oneOf(String unit) {
    return '1 $unit';
  }

  @override
  String oneWeighs(String unit) {
    return '1 $unit म्हणजे किती वजन';
  }

  @override
  String get usualWeight => 'हे नेहमीचे वजन आहे. तुमचे वेगळे असेल तर बदला.';

  @override
  String get energyWorkedOut => 'प्रोटीन, कार्ब्स आणि फॅटवरून काढलेली';

  @override
  String kcalTooHigh(String grams, String max) {
    return '$grams g पदार्थात जास्तीत जास्त $max kcal असतात.';
  }

  @override
  String isForOne(String unit) {
    return 'हे 1 $unit प्रमाणासाठी आहे';
  }

  @override
  String get macros => 'प्रोटीन, कार्ब्स आणि फॅट';

  @override
  String get optional => 'ऐच्छिक';

  @override
  String macrosAddUp(String kcal, String typed) {
    return 'यांची बेरीज सुमारे $kcal kcal होते, $typed नाही.';
  }

  @override
  String useKcal(String kcal) {
    return '$kcal kcal वापरा';
  }

  @override
  String get brandAndMeasure => 'ब्रँड आणि माप';

  @override
  String get brand => 'ब्रँड';

  @override
  String get trendsAverage => 'kcal दिवसाला, सरासरी';

  @override
  String get trendsTodayOnly => 'kcal आज आतापर्यंत';

  @override
  String trendsOneDay(String day) {
    return 'kcal, $day';
  }

  @override
  String nearGoal(String goal) {
    return 'तुमचे ध्येय $goal आहे, तुम्ही त्याच्या जवळ आहात.';
  }

  @override
  String underGoal(String kcal, String goal) {
    return 'तुमचे ध्येय $goal आहे, त्यापेक्षा $kcal kcal कमी.';
  }

  @override
  String overGoal(String kcal, String goal) {
    return 'तुमचे ध्येय $goal आहे, त्यापेक्षा $kcal kcal जास्त.';
  }

  @override
  String betweenDays(String low, String high) {
    return 'दिवसानुसार $low ते $high kcal दरम्यान.';
  }

  @override
  String get averageSoon => 'पहिला पूर्ण दिवस झाल्यावर तुमची सरासरी दिसेल.';

  @override
  String fromFullDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count पूर्ण दिवसांवरून.',
      one: '$count पूर्ण दिवसावरून.',
    );
    return '$_temp0';
  }

  @override
  String get todayLater => 'आजचा दिवस संपल्यावर मोजला जाईल.';

  @override
  String factsSoon(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'काय विशेष आहे ते पाहण्यासाठी आणखी $count दिवस नोंद करा.',
      one: 'काय विशेष आहे ते पाहण्यासाठी आणखी $count दिवस नोंद करा.',
    );
    return '$_temp0';
  }

  @override
  String factTarget(int hit, int days) {
    return '$days पैकी $hit दिवस ध्येयानुसार';
  }

  @override
  String factTargetNote(String goal) {
    return '$goal पेक्षा 10% पर्यंत कमी-जास्त';
  }

  @override
  String factMore(String kcal) {
    return 'दिवसाला $kcal kcal जास्त';
  }

  @override
  String factLess(String kcal) {
    return 'दिवसाला $kcal kcal कमी';
  }

  @override
  String factThanBefore(int count) {
    return 'त्याआधीच्या $count दिवसांपेक्षा';
  }

  @override
  String get factSame => 'ऊर्जा जवळपास तेवढीच';

  @override
  String factAsBefore(int count) {
    return 'त्याआधीच्या $count दिवसांइतकी';
  }

  @override
  String factWeekendMore(String kcal) {
    return 'वीकेंडला $kcal kcal जास्त';
  }

  @override
  String factWeekendLess(String kcal) {
    return 'वीकेंडला $kcal kcal कमी';
  }

  @override
  String get factWeekendNote => 'आठवड्याच्या इतर दिवसांपेक्षा';

  @override
  String factHighest(String day) {
    return 'सर्वाधिक: $day';
  }

  @override
  String get factHighestToday => 'सर्वाधिक आज';

  @override
  String factProtein(String grams) {
    return 'दिवसाला $grams g प्रोटीन';
  }

  @override
  String factProteinShort(String grams) {
    return '$grams g कमी पडते';
  }

  @override
  String get factProteinNear => 'तुमच्या ध्येयाच्या जवळ';

  @override
  String get factProteinReached => 'ध्येय गाठले';

  @override
  String get touchBar => 'त्या दिवसाची माहिती पाहण्यासाठी बारला स्पर्श करा';

  @override
  String get notLogged => 'नोंद नाही';

  @override
  String get todaySoFar => 'आज आतापर्यंत';

  @override
  String get goalWord => 'ध्येय';

  @override
  String get averageWord => 'सरासरी';

  @override
  String openDay(String day) {
    return '$day उघडा';
  }

  @override
  String barsWords(int days, String said, int empty) {
    String _temp0 = intl.Intl.pluralLogic(
      empty,
      locale: localeName,
      other: '$empty दिवसांच्या नोंदी नाहीत.',
      one: '$empty दिवसाची नोंद नाही.',
      zero: 'प्रत्येक दिवसाच्या नोंदी आहेत.',
    );
    return '$days दिवसांचा बार चार्ट. $said. $_temp0';
  }

  @override
  String get averageDay => 'सरासरी दिवस';

  @override
  String get macroShare =>
      'तुमच्या ऊर्जेत ज्याचा जेवढा वाटा, तेवढे त्याचे कार्ड भरते.';

  @override
  String daysWithMeals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'दिवस जेवणाची नोंद',
      one: 'दिवस जेवणाची नोंद',
    );
    return '$_temp0';
  }

  @override
  String ofLastDays(int count) {
    return 'गेल्या $count दिवसांपैकी.';
  }

  @override
  String factInARow(int count) {
    return 'सलग $count दिवस नोंद';
  }

  @override
  String get upToToday => 'आजपर्यंत';

  @override
  String get upToYesterday => 'कालपर्यंत';

  @override
  String factMost(String meal) {
    return 'सर्वात जास्त नोंद: $meal';
  }

  @override
  String onDays(int count) {
    return '$count दिवस';
  }

  @override
  String mealCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count जेवणे',
      one: '$count जेवण',
    );
    return '$_temp0';
  }

  @override
  String get trendsEmptyTitle => 'तुमचा आठवडा जाणून घ्या';

  @override
  String get lookBack => 'आणखी मागचे दिवस पहा, किंवा जेवण नोंदवा.';

  @override
  String get highestWord => 'सर्वाधिक कॅलरीचा दिवस';

  @override
  String get logMeal => 'जेवण नोंदवा';

  @override
  String nothingInDays(int count) {
    return 'गेल्या $count दिवसांत काहीही नाही';
  }

  @override
  String showDays(int count) {
    return '$count दिवस दाखवा';
  }

  @override
  String get trendsFailed =>
      'तुमचे दिवस लोड झाले नाहीत. तुमच्या डायरीत काहीही बदललेले नाही.';

  @override
  String get weightFailed => 'तुमचे वजन लोड झाले नाही.';

  @override
  String get weightFirst => 'तुमचे वजन जोडा';

  @override
  String get weightFirstNote => 'काळानुसार ते कसे बदलते ते पहा';

  @override
  String weightLess(String weight, String day) {
    return '$day पेक्षा $weight कमी';
  }

  @override
  String weightMore(String weight, String day) {
    return '$day पेक्षा $weight जास्त';
  }

  @override
  String weightSame(String day) {
    return 'जवळपास $day इतकेच';
  }

  @override
  String get weightNow => 'आजचे वजन';

  @override
  String get weightChangeToday => 'आजचे वजन बदला';

  @override
  String get weightSaved => 'वजन सेव्ह झाले';

  @override
  String get weightDeleted => 'वजन हटवले';

  @override
  String weightDelete(String day) {
    return '$day या दिवशीचे वजन हटवा';
  }

  @override
  String weightWords(int count, String low, String high) {
    return 'तुमच्या वजनाचा लाइन चार्ट. $low ते $high दरम्यानच्या $count नोंदी.';
  }

  @override
  String get goalNotSet => 'अजून ठरवलेले नाही';

  @override
  String get goalIs => 'माझे रोजचे ध्येय, kcal मध्ये';

  @override
  String get goalExample => 'एक उदाहरण, kcal दिवसाला';

  @override
  String get goalExampleNote => 'खाली तुमचे वय, उंची आणि वजन भरा.';

  @override
  String get goalExampleOwn => 'तुम्हाला वापरायचा असलेला आकडा टाका.';

  @override
  String get goalOwnNote => 'हा आकडा तुम्ही स्वतः निवडला आहे.';

  @override
  String get goalSplit =>
      'संतुलित दिवस: 20% ऊर्जा प्रोटीनमधून, 50% कार्ब्समधून, 30% फॅटमधून.';

  @override
  String get forAdults => 'हे कॅल्क्युलेटर प्रौढांसाठी आहे';

  @override
  String get aboutMe => 'माझ्याबद्दल';

  @override
  String get unitYears => 'वर्षे';

  @override
  String get unitKcal => 'kcal दिवसाला';

  @override
  String unitHeight(String feet, String inches) {
    return 'cm ($feet ft $inches in)';
  }

  @override
  String get typeYours => 'तुमचा आकडा इथे टाका.';

  @override
  String typeBetween(String min, String max) {
    return '$min ते $max मधला आकडा वापरा.';
  }

  @override
  String get aimLose => 'कमी करा';

  @override
  String get aimKeep => 'तेवढेच ठेवा';

  @override
  String get aimGain => 'वाढवा';

  @override
  String goalSaved(String kcal) {
    return 'तुमचे ध्येय दिवसाला $kcal kcal आहे';
  }

  @override
  String get removeGoal => 'ध्येय काढून टाका';

  @override
  String get goalRemoved => 'ध्येय काढले';

  @override
  String get backupNote => 'तुमची डायरी फाइलमध्ये सेव्ह करा, किंवा ती परत आणा';

  @override
  String get backupSave => 'सेव्ह करा';

  @override
  String get backupRestore => 'रिस्टोअर करा';

  @override
  String get backupHolds => 'फाइलमध्ये आहे';

  @override
  String get backupHoldsList => 'डायरी आणि पदार्थ\nध्येय आणि वजन\nसेटिंग्ज';

  @override
  String get backupLeavesOut => 'फाइलमध्ये नाही';

  @override
  String get backupLeavesOutList => 'API की\nAI चा इतिहास';

  @override
  String get restoreIntro =>
      'बॅकअप तुमच्या डायरीत जोडला जातो. काहीही हटवले जात नाही.';

  @override
  String get restoreAdds => 'हे जोडले जाते';

  @override
  String get restoreAddsList => 'जेवणे आणि पदार्थ\nध्येये आणि वजन';

  @override
  String get restoreKeeps => 'हे तसेच राहते';

  @override
  String get restoreKeepsList => 'तुमची नवीन जेवणे\nतुमच्या API की\nतुमचे फोटो';

  @override
  String get chooseBackup => 'फाइल निवडा';

  @override
  String get chooseOtherBackup => 'दुसरी फाइल निवडण्यासाठी टॅप करा';

  @override
  String get passphraseRepeat =>
      'तो पुन्हा एकदा टाइप करा, किंवा तपासण्यासाठी डोळ्यावर टॅप करा.';

  @override
  String passphraseHint(int count) {
    return '$count किंवा त्याहून जास्त अक्षरे. एखादे छोटे वाक्य चांगले चालते.';
  }

  @override
  String passphraseLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'आणखी $count अक्षरे',
      one: 'आणखी $count अक्षर',
    );
    return '$_temp0';
  }

  @override
  String get passphraseGood => 'पुरेसा लांब आहे. जितका लांब तितका सुरक्षित.';

  @override
  String get backupLocking => 'लॉक करत आहे';

  @override
  String get backupOpening => 'उघडत आहे';

  @override
  String get backupIs => 'तुमचा बॅकअप';

  @override
  String get backupSavedWord => 'सेव्ह झाला';

  @override
  String backupSavedNote(String file) {
    return '$file\nफाइल आणि तिचा पासफ्रेज दोन सुरक्षित ठिकाणी ठेवा.';
  }

  @override
  String mealsRestored(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'जेवणे रिस्टोअर झाली',
      one: 'जेवण रिस्टोअर झाले',
    );
    return '$_temp0';
  }

  @override
  String get backupNothingNew =>
      'या बॅकअपमधील सर्व जेवणे आणि पदार्थ तुमच्या डायरीत आधीपासूनच होते.';

  @override
  String backupUpToDate(int foods) {
    String _temp0 = intl.Intl.pluralLogic(
      foods,
      locale: localeName,
      other: ', तुमच्या स्वतःच्या $foods पदार्थांसह',
      one: ', तुमच्या स्वतःच्या $foods पदार्थासह',
      zero: '',
    );
    return 'तुमची डायरी अद्ययावत आहे$_temp0.';
  }

  @override
  String get aiSummariesOffline => 'सारांश कोण लिहील ते निवडल्यावर सुरू होतात';

  @override
  String get foodISeeMostNote => 'शोधताना या डिश आधी दिसतात.';

  @override
  String get aiActivityNote =>
      'प्रत्येक विनंती, आणि Sarvam AI साठी अंदाजे खर्च';

  @override
  String get requestsSoFar => 'या यादीतील AI विनंत्या';

  @override
  String get costSoFar => 'या विनंत्यांचा अंदाजे खर्च';

  @override
  String rupees(String amount) {
    return '₹$amount';
  }

  @override
  String get costNote =>
      'फक्त Sarvam चा, कर सोडून, त्यांच्या डिसेंबर 2026 मधील दरांनुसार. खरा खर्च तुमच्या Sarvam खात्यात दिसतो.';

  @override
  String get showOlder => 'जुन्या विनंत्या दाखवा';

  @override
  String get historyDeleted => 'इतिहास हटवला';

  @override
  String get historyFailed => 'यादी वाचता आली नाही.';

  @override
  String get sourcesIntro => 'आकडे कुठून येतात आणि ते किती खात्रीशीर आहेत.';

  @override
  String get barcodeFoundNote => 'सापडले. प्रमाण निवडण्यासाठी टॅप करा.';

  @override
  String goalMacros(String protein, String carbs, String fat) {
    return '$protein g प्रोटीन, $carbs g कार्ब्स, $fat g फॅट';
  }

  @override
  String quickMatchAskTitle(int mb) {
    return '$mb MB डाउनलोड करायचे?';
  }

  @override
  String get download => 'डाउनलोड करा';

  @override
  String get openingDiary => 'तुमची डायरी उघडत आहे';

  @override
  String get startFailedAgain =>
      'फोन रीस्टार्ट करा, मग पुन्हा प्रयत्न करा. तुमच्या डायरीच्या फाइलमध्ये काहीही बदललेले नाही.';

  @override
  String get foodGone => 'हा पदार्थ आता तुमच्या फोनवर नाही.';

  @override
  String get goBack => 'मागे जा';

  @override
  String get checkServerAndUse => 'सर्व्हर तपासा आणि वापरा';

  @override
  String get checkingServer => 'सर्व्हर तपासत आहे';

  @override
  String get serverKeyStored =>
      'तुमचा सर्व्हर मागत असेल तरच. या फोनच्या सुरक्षित स्टोरेजमध्ये ठेवली जाते.';

  @override
  String get removeServer => 'हा सर्व्हर काढून टाका';

  @override
  String get serverRemoved => 'सर्व्हर या फोनवरून काढला';

  @override
  String get adultConfirmed => 'तुमचे वय 18 किंवा त्याहून जास्त आहे';

  @override
  String consented(String provider) {
    return 'हा डेटा $provider कडे पाठवण्यास तुम्ही संमती दिली आहे';
  }

  @override
  String get quickMatchDamaged =>
      'फाइल खराब अवस्थेत आली. ती पुन्हा डाउनलोड करा.';

  @override
  String quickMatchFull(int mb) {
    return 'या फोनवर पुरेशी जागा नाही. $mb MB जागा मोकळी करा, मग पुढे सुरू करा.';
  }

  @override
  String get cancelDownload => 'डाउनलोड रद्द करा';

  @override
  String get restoreKeepsSettings => 'तुमच्या सेटिंग्ज';

  @override
  String get goalNotSaved => 'ध्येय सेव्ह झाले नाही';

  @override
  String goalSavedWeight(String kcal, String weight) {
    return 'तुमचे ध्येय दिवसाला $kcal kcal आहे. वजन सेव्ह झाले: $weight.';
  }

  @override
  String get todayWord => 'आज';

  @override
  String barsOnly(String day) {
    return 'फक्त एकाच दिवसाची नोंद: $day';
  }

  @override
  String barsOneFull(String day) {
    return 'एकच पूर्ण दिवस: $day';
  }

  @override
  String barsEnds(String high, String low) {
    return 'सर्वाधिक $high, सर्वात कमी $low';
  }

  @override
  String get barsSame => 'प्रत्येक पूर्ण दिवशी सारखेच';

  @override
  String barsMeals(int low, int high) {
    return 'दिवसाला $low ते $high जेवणे';
  }

  @override
  String barsMealsSame(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count जेवणे',
      one: '$count जेवण',
    );
    return 'दिवसाला $_temp0';
  }

  @override
  String get weightAboveZero => '0 g पेक्षा जास्त वजन टाका.';

  @override
  String get foodNotSaved => 'पदार्थ सेव्ह झाला नाही';

  @override
  String get searching => 'शोधत आहे';

  @override
  String foodsFound(int count, String query) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count पदार्थ',
      one: '$count पदार्थ',
    );
    return '“$query” साठी $_temp0';
  }

  @override
  String saveMealOpen(int count) {
    return 'जेवण सेव्ह करा, $count तपासायचे';
  }

  @override
  String get deleteMeal => 'जेवण हटवा';

  @override
  String get savedMealEmpty =>
      'हे जेवण रिकामे आहे. एक पदार्थ जोडा किंवा ते हटवा.';

  @override
  String get whichMeal => 'हे कोणते जेवण आहे?';

  @override
  String get micFailedTitle => 'मायक्रोफोन सुरू झाला नाही';

  @override
  String get micStarting => 'एक क्षण';

  @override
  String get micStartingNote => 'मायक्रोफोन सुरू होत आहे';

  @override
  String get recordingLost =>
      'रेकॉर्डिंग वापरता आले नाही. पुन्हा प्रयत्न करा, किंवा तुमचे जेवण टाइप करा.';

  @override
  String get speakMore => 'बोलून जोडा';

  @override
  String get openPhoneSettings => 'फोनच्या सेटिंग्ज उघडा';

  @override
  String get noCamera => 'कॅमेरा बंद आहे';

  @override
  String get cameraDenied =>
      'CaloLens ला कॅमेरा वापरण्याची परवानगी नाही. फोनच्या सेटिंग्जमध्ये परवानगी द्या, किंवा गॅलरीतून फोटो निवडा.';

  @override
  String get galleryClosed => 'गॅलरी उघडली नाही';

  @override
  String get galleryFailed => 'पुन्हा प्रयत्न करा, किंवा फोटो काढा.';

  @override
  String get photoStays => 'याच फोनवर वाचला. काहीही पाठवले जात नाही.';

  @override
  String get appFailed => 'ॲपमध्ये काहीतरी चूक झाली. पुन्हा प्रयत्न करा.';

  @override
  String photoAsk(String provider) {
    return 'त्याऐवजी $provider ला विचारा';
  }

  @override
  String dayEmpty(String day) {
    return '$day, काहीही नोंदवलेले नाही';
  }

  @override
  String dayKcal(String day, String kcal) {
    return '$day, $kcal kcal';
  }

  @override
  String dayKcalOf(String day, String kcal, String goal) {
    return '$day, $goal पैकी $kcal kcal';
  }

  @override
  String get whatDidYouEatYesterday => 'काल तुम्ही काय खाल्ले?';

  @override
  String whatDidYouEatOn(String day) {
    return '$day या दिवशी तुम्ही काय खाल्ले?';
  }

  @override
  String foodChanged(String food) {
    return 'पदार्थात बदल केला: $food';
  }

  @override
  String triedTimes(int count) {
    return '$count वेळा प्रयत्न केला.';
  }

  @override
  String get serverNeedsKey => 'तुमचा सर्व्हर API की मागत आहे. ती इथे टाका.';

  @override
  String get noServerHere =>
      'या पत्त्यावर कोणतीही AI सेवा नाही. पत्त्याच्या शेवटी बऱ्याचदा /v1 असते.';

  @override
  String setupNotSaved(String provider) {
    return '$provider चालते, पण या फोनला तुमचा सेटअप सेव्ह करता आला नाही. पुन्हा प्रयत्न करा.';
  }

  @override
  String get aiNotOpened => 'तुमच्या AI सेटिंग्ज उघडल्या नाहीत.';

  @override
  String get keyNotRemoved => 'API की काढली गेली नाही.';

  @override
  String get serverNotRemoved => 'सर्व्हर काढला गेला नाही.';

  @override
  String get setupNotRestored => 'परत आणता आले नाही. पुन्हा सेटअप करा.';

  @override
  String get backupSaveFailed =>
      'बॅकअप सेव्ह झाला नाही. पुन्हा प्रयत्न करा, किंवा दुसरी जागा निवडा.';

  @override
  String get backupReadFailed => 'फाइल वाचता आली नाही. ती पुन्हा निवडा.';

  @override
  String get backupRestoreFailed =>
      'बॅकअप रिस्टोअर झाला नाही. काहीही बदलले नाही. पुन्हा प्रयत्न करा.';

  @override
  String get backupSaved => 'बॅकअप सेव्ह झाला';

  @override
  String get backupNotSaved => 'बॅकअप सेव्ह झाला नाही';

  @override
  String get backupRestored => 'बॅकअप रिस्टोअर झाला';

  @override
  String get backupNotRestored => 'बॅकअप रिस्टोअर झाला नाही';

  @override
  String get openAgain => 'उघडा';

  @override
  String get shortcutsFailed =>
      'तुमचे आवडते आणि अलीकडचे पदार्थ लोड झाले नाहीत.';

  @override
  String foodsNotAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count पदार्थ जोडले गेले नाहीत',
      one: '$count पदार्थ जोडला गेला नाही',
    );
    return '$_temp0';
  }

  @override
  String get checkEstimate => 'अंदाज तपासा';

  @override
  String withProtein(String protein) {
    return '$protein g प्रोटीनसह';
  }

  @override
  String get mealChanged => 'जेवणात बदल केला';

  @override
  String get micLeftTitle => 'रेकॉर्डिंग थांबले';

  @override
  String get micLeft =>
      'तुम्ही ॲप सोडल्यावर किंवा स्क्रीन बंद झाल्यावर ते संपते. काहीही पाठवले गेले नाही.';

  @override
  String get setupLeft => 'सेटअप सेव्ह झाला नाही';

  @override
  String get photosTitle => 'जेवणाचे फोटो';

  @override
  String get photosNote => 'तुम्ही फोटो काढलेली सर्व जेवणे';

  @override
  String get photosEmpty => 'अजून फोटो नाहीत';

  @override
  String get photosEmptyBody =>
      'फोटो काढून जेवण नोंदवा, म्हणजे ते नंतर इथे पाहता येईल.';

  @override
  String get photosOff => 'फोटो ठेवले जात नाहीत';

  @override
  String get photosOffBody =>
      'हे चालू करा, म्हणजे तुम्ही नोंदवलेल्या प्रत्येक जेवणाचा फोटो या फोनवर राहील.';

  @override
  String get photosFailed => 'तुमचे फोटो वाचता आले नाहीत.';

  @override
  String get photosWhere =>
      'तुमचे फोटो फक्त या फोनवर आहेत. हवे असल्यास बॅकअपमध्ये तेही घेता येतात.';

  @override
  String get photosDeleteAll => 'सर्व फोटो हटवा';

  @override
  String get photosDeleteAllTitle => 'जेवणाचे सर्व फोटो हटवायचे?';

  @override
  String get photosDeleteAllBody =>
      'तुमची जेवणे आणि त्यांच्या कॅलरी तशाच राहतात. फोटो परत आणता येणार नाहीत.';

  @override
  String get photosDeleted => 'सर्व फोटो हटवले';

  @override
  String get photosNotDeleted => 'फोटो हटवले गेले नाहीत. पुन्हा प्रयत्न करा.';

  @override
  String get photoDelete => 'फोटो हटवा';

  @override
  String get photoDeleted => 'फोटो हटवला';

  @override
  String get photoNotDeleted => 'फोटो हटवला गेला नाही. पुन्हा प्रयत्न करा.';

  @override
  String get photoKept => 'फोटो सेव्ह झाला';

  @override
  String get photoKeptNote => 'तुमच्या जेवणाचे सर्व फोटो पहा';

  @override
  String get photoOpen => 'तुमच्या जेवणाचा फोटो, उघडा';

  @override
  String photoOf(int n, int count) {
    return '$count पैकी फोटो $n';
  }

  @override
  String get engineTitle => 'इंजिन';

  @override
  String get engineQuestion => 'कोण काय करते?';

  @override
  String get engineIntro =>
      'CaloLens चा स्वतःचा सर्व्हर नाही आणि स्वतःचे AI नाही. ते तुम्ही निवडलेल्या AI सेवांसोबत तुमच्या खात्यावर चालते, आणि प्रत्येक काम वेगळ्या सेवेकडे देता येते.';

  @override
  String get readAgain => 'वाचा आणि संमती द्या';

  @override
  String get setupTitle => 'तुमच्या API की साठी सुचवलेले';

  @override
  String get setupBest => 'सर्वोत्तम निकाल';

  @override
  String get setupLow => 'सर्वात कमी किंमत';

  @override
  String get setupOne => 'फक्त एक कंपनी';

  @override
  String get setupOneNote => 'सर्व काही तुम्ही निवडलेल्या एकाच कंपनीकडे जाते';

  @override
  String setupOnly(String provider) {
    return 'फक्त $provider';
  }

  @override
  String get setupOwn => 'तुमची स्वतःची जुळणी';

  @override
  String setupAll(String provider) {
    return '$provider: सर्व काही.';
  }

  @override
  String setupAllBut(String provider, String jobs) {
    return '$provider: $jobs सोडून सर्व काही.';
  }

  @override
  String setupPart(String provider, String jobs) {
    return '$provider: $jobs.';
  }

  @override
  String setupRest(String provider) {
    return '$provider: बाकीचे सर्व.';
  }

  @override
  String andJoin(String first, String last) {
    return '$first आणि $last';
  }

  @override
  String get jobsTitle => 'प्रत्येक काम';

  @override
  String get jobsUnderstand => 'जेवण समजून घेणे';

  @override
  String get jobsDecide => 'योग्य पदार्थ आणि प्रमाण निवडणे';

  @override
  String get jobsTell => 'तुम्हाला त्याबद्दल सांगणे';

  @override
  String modelBy(String model, String provider) {
    return '$model, $provider';
  }

  @override
  String get keysTitle => 'तुमच्या API की';

  @override
  String get keyReady => 'API की सेव्ह झाली';

  @override
  String get googleNote => 'फोटो, बोलणे आणि वाचून दाखवणे';

  @override
  String get googleData =>
      'Google च्या अटींनुसार ही सेवा प्रोफेशनल किंवा बिझनेस वापरासाठी आहे, सामान्य ग्राहकांसाठी नाही, आणि फक्त प्रौढांसाठी आहे. मोफत API की वापरल्यास Google तुमचे फोटो आणि शब्द स्वतःची उत्पादने सुधारण्यासाठी वापरू शकते, आणि माणसे ते वाचू शकतात. बिलिंग चालू असल्यास Google असे करत नाही. युरोपियन आर्थिक क्षेत्र (EEA), स्वित्झर्लंड आणि यूकेमध्ये बिलिंग आवश्यक आहे. संमती देण्यापूर्वी अटी वाचा.';

  @override
  String get readTerms => 'अटी वाचा';

  @override
  String get whichKey => 'कोणती API की घ्यावी?';

  @override
  String get whichKeySarvam =>
      'एक API की: Sarvam AI सर्व कामे करते आणि ते भारतीय भाषांसाठी बनवलेले आहे. आम्ही खऱ्या जेवणांवर वापरून पाहिलेली ही एकमेव AI सेवा आहे.';

  @override
  String get whichKeyGoogle =>
      'एक API की: Google सुद्धा सर्व कामे करते आणि त्यांचा मोफत प्लॅन आहे. मोफत API की वापरल्यास Google तुम्ही पाठवलेली माहिती वापरू शकते आणि माणसे ती वाचू शकतात.';

  @override
  String get whichKeyTwo =>
      'दोन API की: Sarvam AI आणि Google. Google फोटो पाहते, बाकीचे सर्व Sarvam AI करते.';

  @override
  String get whichKeyOthers =>
      'इथे OpenAI वाचून दाखवत नाही, आणि Anthropic मध्ये बोलण्याशी संबंधित काहीच नाही. दोन्ही Sarvam AI किंवा Google सोबत सर्वात चांगले चालतात.';

  @override
  String get whichKeyHonest =>
      'हा सल्ला AI सेवा त्यांच्या मॉडेलबद्दल जे सांगतात त्यावर आणि Sarvam AI च्या आम्ही केलेल्या तपासणीवर आधारित आहे. वेगवेगळ्या AI सेवा फोटो किती चांगले ओळखतात याची तुलना आम्ही केलेली नाही.';

  @override
  String get howTitle => 'CaloLens कसे काम करते';

  @override
  String get howNote => 'फोटोपासून आकड्यापर्यंत, टप्प्याटप्प्याने';

  @override
  String get jobPhotoAbout =>
      'तुमचा फोटो पाहते आणि प्रत्येक पदार्थाचे नाव आणि प्रमाण सांगते.';

  @override
  String get jobTextAbout =>
      'तुम्ही टाइप केलेले किंवा बोललेले वाचते आणि पदार्थांची नावे सांगते. पदार्थांच्या तक्त्यात नसलेल्या पदार्थाचा अंदाजही देते.';

  @override
  String get jobPhotoDecisionAbout =>
      'फोटो पुन्हा पाहते आणि छोट्या प्रश्नांची उत्तरे देते. तक्त्यातील कोणता पदार्थ आहे? किती आहे? तेल किती आहे? त्याला खात्री नसेल, तर ॲप तुम्हाला विचारते.';

  @override
  String get jobTextDecisionAbout =>
      'तुमचे शब्द पुन्हा वाचते आणि छोट्या प्रश्नांची उत्तरे देते. तक्त्यातील कोणता पदार्थ आहे? तेल किती आहे? त्याला खात्री नसेल, तर ॲप तुम्हाला विचारते.';

  @override
  String get jobSummaryAbout =>
      'सेव्ह केलेल्या जेवणाबद्दल काही वाक्ये लिहिते, फक्त तुम्ही खात्री केलेल्या आकड्यांवरून.';

  @override
  String get jobSpeechAbout => 'तुम्ही जे बोलता ते लिहून घेते.';

  @override
  String get jobVoiceAbout => 'तुम्हाला सारांश वाचून दाखवते.';

  @override
  String get jobPhotoOff => 'पदार्थ तुम्ही निवडता, किंवा झटपट ओळख ते सुचवते';

  @override
  String get jobTextOff => 'या फोनवरील सोपे नियम पदार्थ शोधतात';

  @override
  String get jobDecisionOff =>
      'सोपे नियम निवड करतात, आणि ॲप तुम्हाला जास्त प्रश्न विचारते';

  @override
  String get jobSummaryOff => 'ॲप एक साधी ओळ लिहिते';

  @override
  String get jobSpeechOff => 'त्याऐवजी तुम्ही टाइप करता';

  @override
  String get jobVoiceOff => 'वाचून दाखवले जात नाही';

  @override
  String jobIsOff(String job) {
    return '$job: बंद';
  }

  @override
  String jobNowBy(String job, String model) {
    return '$job: $model';
  }

  @override
  String get withoutAi => 'AI शिवाय';

  @override
  String get moreProviders => 'आणखी AI सेवा';

  @override
  String get addKey => 'तुमची API की जोडा';

  @override
  String get addServer => 'त्याचा पत्ता जोडा';

  @override
  String get suggested => 'सुचवलेले';

  @override
  String get freeTier => 'मोफत प्लॅन';

  @override
  String get traitStrongest => 'सर्वात सक्षम, पण जास्त वेळ घेणारे आणि महाग';

  @override
  String get traitBalanced => 'चांगला समतोल';

  @override
  String get traitFast => 'वेगवान, कमी किमतीत';

  @override
  String get traitDecides => 'निवडीसाठी बनवलेले, किती खात्री आहे ते सांगते';

  @override
  String get traitIndian => 'भारतीय भाषांसाठी बनवलेले';

  @override
  String priceTokens(String input, String output) {
    return '$input इनपुट, $output आउटपुट';
  }

  @override
  String priceTokensIn(String input) {
    return '$input इनपुट, उत्तरे मोफत';
  }

  @override
  String priceMinute(String price) {
    return 'मिनिटाला $price';
  }

  @override
  String priceCharacters(String price) {
    return '1,000 अक्षरांसाठी $price';
  }

  @override
  String get priceNote =>
      'डिसेंबर 2026 मधील जाहीर दर, कर सोडून. आजचा दर तुमच्या AI सेवेच्या स्वतःच्या पेजवर दिसतो.';

  @override
  String get openaiNoVoice =>
      'OpenAI त्यांची वाचून दाखवणारी मॉडेल 6 जानेवारी 2027 रोजी बंद करत आहे, त्यामुळे CaloLens मध्ये ती दिलेली नाहीत.';

  @override
  String cannotDo(String provider) {
    return 'यासाठी $provider कडे मॉडेल नाही.';
  }

  @override
  String otherModelsOf(String provider) {
    return '$provider कडून आणखी';
  }

  @override
  String modelCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n मॉडेल',
      one: '$n मॉडेल',
    );
    return '$_temp0';
  }

  @override
  String get otherModelsNote =>
      'ही आज तुमच्या AI सेवेच्या यादीत आहेत. CaloLens सोबत ती कोणीही वापरून पाहिलेली नाहीत.';

  @override
  String get loadingModels => 'आजची मॉडेल शोधत आहे';

  @override
  String get listNotLoaded =>
      'आजची यादी लोड झाली नाही. ॲपच्या या आवृत्तीला माहीत असलेली मॉडेल इथे आहेत.';

  @override
  String get serverNoList => 'या सर्व्हरने त्याच्या मॉडेलची यादी दिली नाही.';

  @override
  String get modelGone => 'हे आता AI सेवेच्या यादीत नाही. दुसरे निवडा.';

  @override
  String get modelNameServer => 'तुमच्या सर्व्हरवर जसे आहे अगदी तसेच';

  @override
  String get useIt => 'वापरा';

  @override
  String get pickMainModel => 'कोणते मॉडेल?';

  @override
  String get speakNotSet =>
      'बोलण्याचे मजकुरात रूपांतर अजून कोणीही करत नाही. हे कोण करेल ते निवडा.';

  @override
  String get placePhone => 'या फोनवर';

  @override
  String get placeProvider => 'AI सेवेकडे पाठवले';

  @override
  String get placeYou => 'तुम्ही';

  @override
  String get mapTable => 'पदार्थ तक्ता';

  @override
  String get mapMaths => 'हिशोब';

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
    return 'एक चित्र. तुम्ही फोनला फोटो, तुमचा आवाज किंवा शब्द देता. पदार्थांचा तक्ता, हिशोब आणि डायरी फोनवरच आहेत. फोन $providers कडे मदत मागतो आणि त्याला शब्द परत मिळतात.';
  }

  @override
  String get mapWordsOffline =>
      'एक चित्र. तुम्ही फोनला फोटो, तुमचा आवाज किंवा शब्द देता. पदार्थांचा तक्ता, हिशोब आणि डायरी फोनवरच आहेत. फोनमधून काहीही बाहेर जात नाही.';

  @override
  String get mapNote =>
      'फोटो, तुमचा आवाज किंवा शब्द बाहेर जातात. नावे, निवडी आणि वाक्ये परत येतात. कॅलरीचा हिशोब फोन करतो.';

  @override
  String get mapNoteOffline =>
      'आता फोनमधून काहीही बाहेर जात नाही. API की असेल, तर फोनच्या खाली एक AI सेवा दिसेल.';

  @override
  String get howHeadline => 'AI पदार्थ ओळखते. फोन हिशोब करतो.';

  @override
  String get howIntro =>
      'ताटात काय आहे ते ओळखणे AI ला चांगले जमते, पण त्यातील कॅलरी सांगणे जमत नाही. म्हणून CaloLens त्याच्याकडून नावे आणि निवडी घेते, आणि आकडे पदार्थांच्या तक्त्यात शोधते.';

  @override
  String get howSteps => 'एक जेवण, टप्प्याटप्प्याने';

  @override
  String jobIs(String what, String who) {
    return '$what: $who';
  }

  @override
  String get how1 => 'तुम्ही जेवण दाखवता';

  @override
  String get how1Note => 'फोटो, तुमचा आवाज किंवा काही शब्द वापरून.';

  @override
  String get how1Photo =>
      'फोन फोटोचा आकार लहान करतो आणि तो कुठे काढला ती माहिती काढून टाकतो.';

  @override
  String get how1Voice =>
      'रेकॉर्डिंग जास्तीत जास्त 30 सेकंदांचे असते आणि पाठवल्यानंतर लगेच फोनवरून हटवले जाते.';

  @override
  String get how1Other =>
      'शोध, बारकोड आणि तुमचे अलीकडचे पदार्थ यांना AI ची अजिबात गरज नसते.';

  @override
  String get how1Scan =>
      'पॅकेटवरील पोषण तक्ता फोनवरच वाचला जातो. सेव्ह करण्यापूर्वी तुम्ही आकडे फोटोशी ताडून पाहता.';

  @override
  String get how2 => 'पदार्थांना नावे मिळतात';

  @override
  String get how2Note =>
      'AI जेवण पाहते आणि सांगते, उदाहरणार्थ, “डाळ तडका, 1 वाटी”.';

  @override
  String get how2More =>
      'त्याला फोटो किंवा शब्द, ते दिवसातील कोणते जेवण आहे ते, आणि तुम्ही निवडलेल्या खाद्यपद्धती मिळतात. ते नावे, प्रमाण आणि पदार्थ कसा शिजवला आहे ते सांगते.';

  @override
  String get how3 => 'फोन ते शोधतो';

  @override
  String get how3Note =>
      'ॲपमध्येच असलेल्या 13,000 पेक्षा जास्त पदार्थांच्या तक्त्यात.';

  @override
  String get how3More =>
      'बहुतेक पदार्थ अमेरिकेच्या कृषी विभागाच्या डेटामधून येतात. भारतीय डिश आमच्या स्वतःच्या रेसिपी आहेत. त्यांचे आकडे त्याच डेटावरून काढले आहेत आणि अजून वजन करून तपासलेले नाहीत.';

  @override
  String get how3Names =>
      'डिश अनेक भारतीय भाषांतील नावांनीही सापडतात, तेही इंटरनेट कनेक्शनशिवाय.';

  @override
  String get how3Missing =>
      'एखादा पदार्थ तक्त्यात नसेल, तर तुम्ही AI ला त्याचा अंदाज विचारू शकता. अशा आकड्यावर नेहमी “AI चा अंदाज” अशी खूण असते.';

  @override
  String get how4 => 'सर्वात जुळणारा पदार्थ निवडला जातो';

  @override
  String get how4Note => 'डाळ तडका की डाळ मखनी? एक वाटी की दोन? AI निवडते.';

  @override
  String get how4More =>
      'ते फक्त तक्त्यातील पदार्थ, प्रमाण आणि तेलाच्या चार पातळ्या यांतूनच निवडू शकते. प्रत्येक निवडीसोबत त्याला किती खात्री आहे तेही ते सांगते.';

  @override
  String get how4Judge =>
      'निवडीसाठी बनवलेली मॉडेल निवड बरोबर असण्याची खरी शक्यता सांगतात. इतर कोणतेही मॉडेल त्याला किती खात्री आहे याचा फक्त अंदाज लावते, त्यामुळे तेव्हा ॲप तुम्हाला जास्त वेळा विचारते.';

  @override
  String get how5 => 'बाकीचे तुम्ही सांगता';

  @override
  String get how5Note => 'ज्याची खात्री नसते, त्याचा एक छोटा प्रश्न होतो.';

  @override
  String get how5More =>
      'सेव्ह करण्यापूर्वी तुम्ही प्रत्येक पदार्थ आणि प्रत्येक प्रमाण बदलू शकता. तुम्ही सेव्ह करेपर्यंत काहीही सेव्ह होत नाही.';

  @override
  String get how6 => 'फोन हिशोब करतो';

  @override
  String get how6Note =>
      'पदार्थाचे वजन गुणिले त्याच्या 100 g मध्ये जे असते ते.';

  @override
  String get how6Hidden =>
      'तुम्ही आकडे लपवले आहेत, त्यामुळे इथे उदाहरण दाखवलेले नाही.';

  @override
  String how6Sum(String portion, String food, String per100, String kcal) {
    return '$food, $portion: 100 g मध्ये $per100 kcal, म्हणजे एकूण $kcal kcal.';
  }

  @override
  String get how6Oil =>
      'तेल आणि तुपामुळे सर्वात जास्त फरक पडतो, आणि तेच दिसणे सर्वात अवघड असते. तीच डाळ, पण तेल किंवा तूप:';

  @override
  String get how7 => 'डायरी ते जपून ठेवते';

  @override
  String get how7Note => 'एन्क्रिप्ट करून, आणि फक्त या फोनवर.';

  @override
  String get how7More =>
      'कोणतेही खाते नाही आणि इतर कुठेही प्रत नाही. बॅकअप ही तुम्ही तयार केलेली फाइल असते.';

  @override
  String get how8 => 'तुम्हाला सारांश मिळतो';

  @override
  String get how8Note =>
      'तुमच्या भाषेत काही वाक्ये, आणि ती वाचून दाखवणारा आवाज.';

  @override
  String get how8More =>
      'त्याला फक्त तुम्ही खात्री केलेले आकडे मिळतात. त्याच्या मजकुरात वेगळा आकडा किंवा वेगळी भाषा असेल, तर ॲप तो टाकून देते आणि स्वतः एक साधी ओळ लिहिते.';

  @override
  String get howLeaves => 'फोनमधून काय बाहेर जाते';

  @override
  String get leavesPhoto => 'जेवणाचा फोटो';

  @override
  String get leavesVoice => 'तुमचा आवाज';

  @override
  String get leavesWords => 'तुमचे शब्द';

  @override
  String get leavesNumbers => 'सारांशासाठी जेवणाचे आकडे आणि तुमचे ध्येय';

  @override
  String get leavesNobody => 'फक्त इथेच';

  @override
  String get howLimits => 'ते काय करू शकत नाही';

  @override
  String get howLimit1 =>
      'फोटोत तेल, साखर किंवा खाली काय आहे ते दिसत नाही. म्हणूनच ॲप विचारते.';

  @override
  String get howLimit2 =>
      'घरी केलेली डिश तक्त्यातल्या डिशसारखी कधीच हुबेहूब नसते. अधिक जवळच्या आकड्यासाठी पदार्थाचे एकदा वजन करा आणि तो तुमचा स्वतःचा पदार्थ म्हणून सेव्ह करा.';

  @override
  String get howLimit3 =>
      'AI पदार्थाचे चुकीचे नाव सांगू शकते, तेही खात्रीने सांगितल्यासारखे. सेव्ह करण्यापूर्वी नावे पहा.';

  @override
  String sureWords(int share) {
    return '$share टक्क्यांपर्यंत खात्री असेल, तर ॲप तुम्हाला विचारते. त्यापेक्षा जास्त असेल, तर ते स्वतः निवडते, आणि तरीही तुम्ही ते बदलू शकता.';
  }

  @override
  String sureBelow(int share) {
    return '$share% पेक्षा कमी खात्री: तुम्हाला विचारले जाते';
  }

  @override
  String sureAbove(int share) {
    return '$share% किंवा जास्त: तुमच्यासाठी निवडले जाते';
  }

  @override
  String get priceNoteTokens =>
      '“इनपुट” आणि “आउटपुट” चे दर दहा लाख टोकनसाठी आहेत. टोकन म्हणजे शब्दांचे किंवा फोटोचे तुकडे.';

  @override
  String get appLanguage => 'ॲपची भाषा';

  @override
  String get languageAuto => 'फोनची भाषा';

  @override
  String get languageBeta => 'बीटा';

  @override
  String get languageChanges =>
      'तुमच्या निवडीनुसार ॲपमधील मजकूर, आमच्या भारतीय डिशची नावे आणि जेवणाचा सारांश बदलतो. इतर पदार्थ इंग्रजीतच राहतात.';

  @override
  String languageSummaryStays(String language) {
    return 'सारांश $language भाषेतच राहतात. ते या भाषेत अजून उपलब्ध नाहीत.';
  }

  @override
  String get languageByAi =>
      'ही भाषांतरे AI ने लिहिली आहेत, आणि ज्यांची ती मातृभाषा आहे अशा कोणीही ती अजून तपासलेली नाहीत. “बीटा” अशी खूण असलेल्या भाषांतरांत बहुधा जास्त चुका असतील.';

  @override
  String get languageReport => 'चूक कळवा';

  @override
  String dishName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'roti': 'चपाती (पोळी)',
      'ghee_roti': 'तूप लावलेली चपाती',
      'paratha': 'साधा पराठा',
      'aloo_paratha': 'आलू पराठा',
      'naan': 'नान',
      'poori': 'पुरी',
      'jeera_rice': 'जीरा राईस',
      'veg_pulao': 'व्हेज पुलाव',
      'chicken_biryani': 'चिकन बिर्याणी',
      'veg_biryani': 'व्हेज बिर्याणी',
      'khichdi': 'मूग डाळ खिचडी',
      'dal_tadka': 'डाळ तडका',
      'dal_makhani': 'डाळ मखनी',
      'rajma': 'राजमा मसाला',
      'chole': 'छोले (चना मसाला)',
      'kadhi': 'कढी',
      'palak_paneer': 'पालक पनीर',
      'paneer_butter_masala': 'पनीर बटर मसाला',
      'matar_paneer': 'मटर पनीर',
      'aloo_gobi': 'आलू गोबी',
      'aloo_sabzi': 'बटाट्याची भाजी',
      'bhindi_masala': 'भेंडी मसाला',
      'baingan_bharta': 'वांग्याचे भरीत',
      'chicken_curry': 'चिकन करी',
      'butter_chicken': 'बटर चिकन',
      'tandoori_chicken': 'तंदुरी चिकन',
      'mutton_curry': 'मटण करी',
      'raita': 'काकडीचे रायते',
      'chicken_65': 'चिकन 65',
      'poha': 'पोहे',
      'samosa': 'समोसा',
      'pakora': 'कांदा भजी',
      'parippu_vada': 'परिप्पु वडा (डाळ वडा)',
      'dhokla': 'ढोकळा',
      'besan_chilla': 'बेसन चिल्ला',
      'pav_bhaji': 'पाव भाजी (फक्त भाजी)',
      'masala_omelette': 'मसाला ऑम्लेट',
      'gulab_jamun': 'गुलाबजाम',
      'kheer': 'तांदळाची खीर',
      'gajar_halwa': 'गाजराचा हलवा',
      'sooji_halwa': 'रव्याचा शिरा',
      'besan_ladoo': 'बेसन लाडू',
      'masala_chai_sugar': 'दुधाचा चहा, साखर घातलेला',
      'masala_chai_plain': 'दुधाचा चहा, बिनसाखरेचा',
      'sweet_lassi': 'गोड लस्सी',
      'buttermilk': 'ताक, मीठ घातलेले',
      'idli': 'इडली',
      'dosa': 'साधा डोसा',
      'masala_dosa': 'मसाला डोसा',
      'uttapam': 'कांदा उत्तप्पा',
      'medu_vada': 'मेदू वडा',
      'upma': 'रव्याचा उपमा',
      'ven_pongal': 'वेन पोंगल',
      'sambar': 'सांबार',
      'rasam': 'रसम',
      'coconut_chutney': 'नारळाची चटणी',
      'lemon_rice': 'लेमन राईस',
      'curd_rice': 'दही भात',
      'puttu': 'पुट्टू',
      'kadala_curry': 'कडला करी (काळे चणे)',
      'appam': 'अप्पम',
      'idiyappam': 'इडियप्पम',
      'vegetable_stew': 'केरळ व्हेज स्टू',
      'avial': 'अवियल',
      'cabbage_thoran': 'कोबी थोरन',
      'beans_thoran': 'बीन्स थोरन',
      'kerala_parotta': 'केरळ परोटा',
      'kerala_fish_curry': 'केरळ फिश करी',
      'fish_fry': 'फिश फ्राय',
      'beef_ularthiyathu': 'केरळ बीफ फ्राय',
      'egg_curry': 'अंडा करी',
      'pazham_pori': 'पळम पोरी (केळ्याची भजी)',
      'banana_chips': 'केरळ केळ्याचे वेफर्स',
      'semiya_payasam': 'शेवयांची खीर (पायसम)',
      'filter_coffee_sugar': 'फिल्टर कॉफी, साखर घातलेली',
      'filter_coffee_plain': 'फिल्टर कॉफी, बिनसाखरेची',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get changeAmount => 'प्रमाण बदला';

  @override
  String get activityWalks => 'थोडे चालणे किंवा हलका खेळ';

  @override
  String get activityFeet =>
      'बराच वेळ उभे राहणे व चालणे, किंवा बहुतेक दिवस खेळ';

  @override
  String get activityJob => 'कष्टाचे काम किंवा जोरदार खेळ';

  @override
  String get activityHardest => 'कष्टाचे काम आणि जोरदार खेळ';

  @override
  String get activityNote => 'वेट ट्रेनिंग सोडून. ते पुढे विचारले आहे.';

  @override
  String get weightTraining => 'वेट ट्रेनिंग';

  @override
  String get trainingAge => 'माझा ट्रेनिंगचा अनुभव';

  @override
  String get trainingUnder2 => '2 वर्षांपेक्षा कमी';

  @override
  String get training2to5 => '2 ते 5 वर्षे';

  @override
  String get trainingOver5 => '5 वर्षांपेक्षा जास्त';

  @override
  String get aimLoseFat => 'फॅट कमी करा';

  @override
  String get aimBoth => 'दोन्ही';

  @override
  String get aimMuscle => 'स्नायू वाढवा';

  @override
  String get aimBothNote =>
      'वजन तेवढेच, पण फॅट कमी आणि स्नायू जास्त. नव्याने सुरुवात करणाऱ्यांसाठी आणि शरीरात जास्त फॅट असलेल्यांसाठी हे सर्वात चांगले काम करते.';

  @override
  String get paceGentle => 'सावकाश';

  @override
  String get paceSteady => 'मध्यम';

  @override
  String get paceFast => 'जलद';

  @override
  String loseAbout(String weight, String percent) {
    return 'आठवड्याला सुमारे $weight कमी. त्यासाठी तुम्ही बहुधा जितकी ऊर्जा वापरता त्यापेक्षा $percent% कमी ऊर्जा.';
  }

  @override
  String gainAbout(String weight, String percent) {
    return 'आठवड्याला सुमारे $weight जास्त. त्यासाठी तुम्ही बहुधा जितकी ऊर्जा वापरता त्यापेक्षा $percent% जास्त ऊर्जा.';
  }

  @override
  String get gainFastNote =>
      'एका छोट्या अभ्यासानुसार, वजन जलद वाढवल्यास बहुतेक फॅटच वाढते असे दिसते. अनेकांसाठी सावकाश वाढवणे पुरेसे असते.';

  @override
  String get bodyFat => 'शरीरातील फॅट';

  @override
  String bodyFatEstimated(String percent) {
    return 'सुमारे $percent%, अंदाजे';
  }

  @override
  String bodyFatTape(String percent) {
    return 'सुमारे $percent%, टेपने मोजून';
  }

  @override
  String bodyFatOwn(String percent) {
    return '$percent%, तुमचा आकडा';
  }

  @override
  String bodyFatDrawn(String percent) {
    return 'सुमारे $percent%, चित्रावरून';
  }

  @override
  String get fromEstimate => 'अंदाज';

  @override
  String get fromTape => 'मापाची टेप';

  @override
  String get fromDrawing => 'चित्र';

  @override
  String get bodyFatWhy =>
      'प्रोटीन किती हवे ते काढण्यासाठी ध्येयात तुमचे फॅट सोडून उरलेले वजन वापरले जाते.';

  @override
  String get bodyFatEstimateNote =>
      'तुमची उंची, वजन, वय आणि लिंग यांवरून काढलेला आकडा. हे सूत्र युरोपीय लोकांवरून बनवले आहे आणि भारतीयांसाठी त्याचा आकडा अनेकदा खूप कमी येतो. मापाची टेप वापरणे जास्त चांगले.';

  @override
  String get tapeHelp =>
      'मान: स्वरयंत्राच्या (कंठमण्याच्या) अगदी खाली. कंबर: पुरुषांनी बेंबीवर, स्त्रियांनी सर्वात बारीक भागावर. हिप्स: सर्वात रुंद भागावर. टेप सपाट ठेवा, पण घट्ट आवळू नका.';

  @override
  String get tapeWrong =>
      'हे आकडे एकमेकांशी जुळत नाहीत. कृपया पुन्हा एकदा मोजा.';

  @override
  String get bodyFatOwnNote =>
      'स्कॅनवरून किंवा वजनकाट्यावरून. घरच्या वजनकाट्यांचा आकडा काही टक्क्यांनी चुकू शकतो.';

  @override
  String get drawingNote =>
      'तुमच्या शरीराशी सर्वात जास्त जुळणारे चित्र निवडा. हा फक्त ढोबळ अंदाज आहे.';

  @override
  String bodyDrawing(String percent) {
    return 'सुमारे $percent% फॅट असलेल्या शरीराची आकृती';
  }

  @override
  String useBodyFat(String percent) {
    return '$percent% वापरा';
  }

  @override
  String get waist => 'कंबर';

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
    return 'ऊर्जेच्या $percent%\nप्रति $unit $grams g';
  }

  @override
  String macroPartShort(String percent) {
    return 'ऊर्जेच्या $percent%';
  }

  @override
  String energyStays(String kcal) {
    return 'दिवसाची एकूण ऊर्जा $kcal kcal इतकीच राहते. एक प्रमाण बदलले की दुसरे त्यानुसार कमी-जास्त होते.';
  }

  @override
  String get backToSuggested => 'पुन्हा सुचवलेले वापरा';

  @override
  String get noteProteinLow =>
      'बहुतेक प्रौढांना लागते त्यापेक्षा हे प्रोटीन कमी आहे.';

  @override
  String get noteProteinHigh =>
      'बहुतेक लोकांना यापेक्षा जास्त प्रोटीनचा अधिक फायदा होत नाही.';

  @override
  String get noteFatLow =>
      'फॅटमधून 20% पेक्षा कमी ऊर्जा मिळाली, तर शरीराला आवश्यक फॅट आणि व्हिटॅमिन कमी पडू शकतात.';

  @override
  String get noteFatHigh =>
      'इतक्या फॅटमुळे कार्ब्ससाठी कमी जागा उरते, आणि ट्रेनिंग व रोजचे जीवन कार्ब्सवर चालते.';

  @override
  String get goalTapMacro => 'प्रमाण बदलण्यासाठी त्यावर टॅप करा.';

  @override
  String get goalLifterProtein =>
      'प्रोटीन जास्त आहे, कारण तुम्ही वेट ट्रेनिंग करता. प्रमाण बदलण्यासाठी त्यावर टॅप करा.';

  @override
  String get goalOwnMacros =>
      'ही प्रमाणे तुम्ही बदलली आहेत. पुन्हा बदलण्यासाठी त्यावर टॅप करा.';

  @override
  String get goalAskDoctor =>
      'तुम्हाला किडनीचा आजार किंवा मधुमेह असेल, तर जास्त प्रोटीन खाण्यापूर्वी किंवा कार्ब्समध्ये बदल करण्यापूर्वी डॉक्टरांना विचारा.';

  @override
  String get warnLean =>
      'तुमच्या शरीरात आधीच कमी फॅट आहे. आणखी कमी केल्यास स्नायू आणि आरोग्याचे नुकसान होऊ शकते.';

  @override
  String get moreCarbs => 'ट्रेनिंगच्या दिवशी जास्त कार्ब्स';

  @override
  String moreCarbsNote(String training, String rest) {
    return 'ट्रेनिंगच्या दिवशी $training kcal, इतर दिवशी $rest kcal';
  }

  @override
  String get trainingDaysName => 'ट्रेनिंगचे दिवस';

  @override
  String get unitAWeek => 'आठवड्याला';

  @override
  String get workout => 'वर्कआउट';

  @override
  String workoutGoOn(String name) {
    return 'पुढे सुरू ठेवा: $name';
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
    return '$n मिनिटे';
  }

  @override
  String get workoutRunning => 'सुरू आहे';

  @override
  String get startWorkout => 'सुरू करा';

  @override
  String get continueWorkout => 'पुढे सुरू ठेवा';

  @override
  String get finishWorkout => 'वर्कआउट पूर्ण करा';

  @override
  String get repeatLast => 'मागचाच पुन्हा करा';

  @override
  String get emptyWorkout => 'रिकामा वर्कआउट';

  @override
  String get emptyWorkoutNote => 'करता करता व्यायाम निवडा';

  @override
  String get nextWorkout => 'तुमच्या प्लॅनमध्ये पुढचा';

  @override
  String get otherWorkouts => 'किंवा दुसरा निवडा';

  @override
  String get plans => 'प्लॅन';

  @override
  String get plansNote =>
      'प्लॅन सुरू करण्यासाठी त्यावर टॅप करा. तुम्ही प्रत्येक प्लॅनमध्ये बदल करू शकता.';

  @override
  String get planFullBody => 'फुल बॉडी';

  @override
  String get planFullBodyNote =>
      'आठवड्यातून 3 दिवस, जिममध्ये. नव्याने सुरू करणाऱ्यांसाठी चांगली सुरुवात.';

  @override
  String get planUpperLower => 'अप्पर आणि लोअर बॉडी';

  @override
  String get planUpperLowerNote =>
      'आठवड्यातून 4 दिवस, जिममध्ये. काही महिने ट्रेनिंग केलेल्यांसाठी.';

  @override
  String get planPushPull => 'पुश, पुल, पाय';

  @override
  String get planPushPullNote =>
      'आठवड्यातून 6 दिवस, जिममध्ये. अनुभव आणि वेळ असलेल्यांसाठी.';

  @override
  String get planHome => 'घरी';

  @override
  String get planHomeNote =>
      'आठवड्यातून 3 दिवस, स्वतःचे शरीर, बॅकपॅक आणि खुर्ची वापरून.';

  @override
  String get ownPlan => 'माझा स्वतःचा प्लॅन';

  @override
  String get ownPlanNote => 'प्रत्येक व्यायाम स्वतः निवडा';

  @override
  String get sessionUpper => 'अप्पर बॉडी';

  @override
  String get sessionLower => 'लोअर बॉडी';

  @override
  String get sessionPush => 'पुश';

  @override
  String get sessionPull => 'पुल';

  @override
  String get sessionLegs => 'पाय';

  @override
  String planFollowed(String name) {
    return 'आता तुमचा प्लॅन: $name';
  }

  @override
  String get planStopped => 'आता तुमचा कोणताही प्लॅन सुरू नाही';

  @override
  String get planDeleted => 'प्लॅन हटवला';

  @override
  String get deletePlan => 'प्लॅन हटवा';

  @override
  String get copyPlan => 'प्लॅन कॉपी करा';

  @override
  String copyName(String name) {
    return '$name (कॉपी)';
  }

  @override
  String editPlan(String name) {
    return '$name: बदल करा';
  }

  @override
  String get planName => 'नाव';

  @override
  String get workoutName => 'नाव';

  @override
  String get addWorkout => 'वर्कआउट जोडा';

  @override
  String get removeWorkout => 'हा वर्कआउट काढून टाका';

  @override
  String get workoutRemoved => 'वर्कआउट काढला';

  @override
  String get addExercise => 'व्यायाम जोडा';

  @override
  String get exercises => 'व्यायाम';

  @override
  String get searchExercise => 'व्यायाम शोधा';

  @override
  String get noEquipment => 'साधनांशिवाय';

  @override
  String ownExercise(String name) {
    return '“$name” जोडा';
  }

  @override
  String get ownExerciseNote => 'तुमचा स्वतःचा व्यायाम म्हणून';

  @override
  String get ownExerciseMuscle => 'हा कोणत्या स्नायूसाठी आहे?';

  @override
  String get ownExerciseKind => 'तुम्ही काय नोंदवता?';

  @override
  String get kindLoad => 'वजन';

  @override
  String get kindBody => 'किती वेळा';

  @override
  String get kindHold => 'सेकंद';

  @override
  String get kindCardio => 'मिनिटे';

  @override
  String get muscleChest => 'छाती';

  @override
  String get muscleBack => 'पाठ';

  @override
  String get muscleShoulders => 'खांदे';

  @override
  String get muscleBiceps => 'बायसेप्स';

  @override
  String get muscleTriceps => 'ट्रायसेप्स';

  @override
  String get muscleQuads => 'मांडीची पुढची बाजू';

  @override
  String get muscleHamstrings => 'मांडीची मागची बाजू';

  @override
  String get muscleGlutes => 'नितंब';

  @override
  String get muscleCalves => 'पोटऱ्या';

  @override
  String get muscleCore => 'कोअर';

  @override
  String get muscleCardio => 'कार्डिओ';

  @override
  String muscleAlso(String main, String others) {
    return '$main, मदतीला $others';
  }

  @override
  String repsShort(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n वेळा',
      one: '$n वेळ',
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
  String get extraWeight => 'जास्तीचे वजन';

  @override
  String setNumber(String n) {
    return 'सेट $n';
  }

  @override
  String rangeReps(String low, String high) {
    return '$low ते $high वेळा';
  }

  @override
  String rangeSeconds(String low, String high) {
    return '$low ते $high सेकंद';
  }

  @override
  String rangeMinutes(String low, String high) {
    return '$low ते $high मिनिटे';
  }

  @override
  String get heavierNote =>
      'मागच्या वेळी तुम्ही प्रत्येक सेट ठरल्याप्रमाणे पूर्ण केला. आज वजन थोडे जास्त आहे.';

  @override
  String get addSet => 'सेट जोडा';

  @override
  String get deleteSet => 'हा सेट हटवा';

  @override
  String get setDeleted => 'सेट हटवला';

  @override
  String exerciseRemoved(String name) {
    return 'व्यायाम काढला: $name';
  }

  @override
  String removeExercise(String name) {
    return '$name काढून टाका';
  }

  @override
  String setDone(String n, String name, String amount) {
    return '$name, सेट $n, $amount';
  }

  @override
  String changeSet(String n, String name) {
    return '$name, सेट $n: बदल करा';
  }

  @override
  String workoutSaved(String sets) {
    return 'वर्कआउट सेव्ह झाला: $sets';
  }

  @override
  String get workoutNothing =>
      'एकही सेट केला नाही, त्यामुळे काहीही सेव्ह झाले नाही';

  @override
  String get workoutDeleted => 'वर्कआउट हटवला';

  @override
  String get deleteWorkout => 'वर्कआउट हटवा';

  @override
  String get workoutNotInGoal =>
      'ट्रेनिंगमध्ये वापरलेली ऊर्जा तुमच्या खाण्याच्या प्रमाणात जोडली जात नाही. तुमच्या रोजच्या ध्येयात ट्रेनिंगचे दिवस आधीच धरलेले आहेत.';

  @override
  String get workoutCare =>
      'काही दुखले तर थांबा. आजार किंवा दुखापत असल्यास किंवा गरोदरपणात, सुरू करण्यापूर्वी डॉक्टरांना विचारा.';

  @override
  String get workoutNoExercises => 'पहिला व्यायाम जोडा';

  @override
  String get sets => 'सेट';

  @override
  String get least => 'किमान';

  @override
  String get most => 'कमाल';

  @override
  String get workoutFailed => 'तुमचे वर्कआउट लोड झाले नाहीत.';

  @override
  String get workoutGone => 'हा वर्कआउट आता इथे नाही.';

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
  String get setsPerWeek => 'आठवड्यात प्रत्येक स्नायूसाठी सेट';

  @override
  String setsRangeNote(String low, String high) {
    return 'दोन रेषा $low ते $high सेट दाखवतात. हे प्रमाण तुमच्यासाठी चांगले आहे. जो स्नायू फक्त मदत करतो, त्याचा सेट अर्धा मोजला जातो.';
  }

  @override
  String muscleSets(String muscle, String sets) {
    return '$muscle: आठवड्याला $sets सेट';
  }

  @override
  String get progress => 'प्रगती';

  @override
  String progressLoad(String unit) {
    return 'एका वेळी उचलता येईल असे सर्वात जास्त वजन, अंदाजे, $unit मध्ये';
  }

  @override
  String get progressReps => 'एका सेटमध्ये जास्तीत जास्त किती वेळा';

  @override
  String get progressSeconds => 'सर्वात जास्त वेळ चाललेला सेट, सेकंदांत';

  @override
  String get progressMinutes => 'सर्वात जास्त वेळ केलेला व्यायाम, मिनिटांत';

  @override
  String get progressSoon =>
      'या व्यायामाचा दुसरा वर्कआउट झाल्यावर रेषा सुरू होते.';

  @override
  String get chooseExercise => 'व्यायाम';

  @override
  String progressWords(String n, String low, String high) {
    return '$n वर्कआउट, $low ते $high';
  }

  @override
  String get weightMissing => 'वजन जोडा';

  @override
  String get checkIn => 'प्रगती तपासणी';

  @override
  String checkInFrom(String day) {
    return 'तुमची पुढची प्रगती तपासणी: $day.';
  }

  @override
  String checkInNeeds(String days, String first, String second) {
    return 'दर दोन आठवड्यांनी CaloLens तुमचे ध्येय काम करत आहे का ते तपासू शकते. त्यासाठी मागच्या 14 दिवसांत 10 दिवसांची जेवणे (आत्ता $days) आणि प्रत्येक आठवड्यात 4 दिवस सकाळचे वजन (आत्ता $first आणि $second) नोंदवलेले हवे.';
  }

  @override
  String get checkInKeep => 'असेच सुरू ठेवा';

  @override
  String get checkInLess => 'थोडे कमी खा';

  @override
  String get checkInMore => 'थोडे जास्त खा';

  @override
  String get checkInMove => 'थोडी जास्त हालचाल करा';

  @override
  String get checkInMeet => 'आधी ध्येय गाठा';

  @override
  String get checkInNumbers => 'तुमचे मागचे दोन आठवडे';

  @override
  String checkInDown(String weight) {
    return 'एका आठवड्यात तुमचे सरासरी वजन $weight कमी झाले.';
  }

  @override
  String checkInUp(String weight) {
    return 'एका आठवड्यात तुमचे सरासरी वजन $weight वाढले.';
  }

  @override
  String get checkInSame => 'तुमचे सरासरी वजन तेवढेच राहिले.';

  @override
  String checkInWaist(String length) {
    return 'तुमची कंबर $length कमी झाली आहे.';
  }

  @override
  String get checkInWhyKeep =>
      'हे तुमच्या ध्येयाशी जुळते, त्यामुळे काहीही बदलण्याची गरज नाही.';

  @override
  String get checkInWhyStuck =>
      'तुम्ही तुमचे ध्येय गाठले, पण त्यामुळे वजन फारसे कमी होत नाही. प्रोटीन तेवढेच राहते, कार्ब्स आणि फॅट थोडे कमी होतात.';

  @override
  String get checkInWhyGain =>
      'स्नायू वाढू शकतात त्यापेक्षा हा वेग जास्त आहे. प्रोटीन तेवढेच राहते, कार्ब्स आणि फॅट थोडे कमी होतात.';

  @override
  String get checkInWhyKeepLess =>
      'तुम्हाला वजन साधारण तेवढेच ठेवायचे आहे. प्रोटीन तेवढेच राहते, कार्ब्स आणि फॅट थोडे कमी होतात.';

  @override
  String get checkInWhyFast =>
      'हा वेग इतका जास्त आहे की तुमचे स्नायूही कमी होऊ शकतात. थोडे जास्त खाल्ल्याने ते टिकायला मदत होते.';

  @override
  String get checkInWhySlow =>
      'स्नायू चांगले वाढण्यासाठी हा वेग खूप कमी आहे. थोडे जास्त खाल्ल्याने मदत होते.';

  @override
  String get checkInWhyMove =>
      'तुमचे ध्येय आधीच सर्वात कमी सुरक्षित प्रमाणावर आहे. दिवसाला सुमारे 2,000 पावले जास्त चाला, किंवा आठवड्यातून दोनदा 30 मिनिटे आरामात चालून पहा.';

  @override
  String checkInWhyMeet(String eaten, String goal) {
    return 'तुम्ही दिवसाला $eaten kcal खाल्ल्या आणि तुमचे ध्येय $goal आहे. ते बदलण्यापूर्वी दोन आठवडे त्याच्या जास्त जवळ जाण्याचा प्रयत्न करा.';
  }

  @override
  String get checkInAverage => 'सरासरी वजन';

  @override
  String checkInWeights(String before, String after) {
    return '$before, मग $after';
  }

  @override
  String get checkInEaten => 'तुम्ही दिवसाला खाल्ले';

  @override
  String get checkInUses => 'तुमचे शरीर दिवसाला वापरते, सुमारे';

  @override
  String checkInSet(String kcal) {
    return 'ध्येय $kcal kcal ठरवा';
  }

  @override
  String get checkInStay => 'माझे ध्येय तेच ठेवा';

  @override
  String get checkInNote =>
      'तुम्ही नोंदवलेल्या माहितीवरून याच फोनवर काढलेले. हा अंदाज आहे, वैद्यकीय सल्ला नाही.';

  @override
  String get waistAdd => 'तुमच्या कमरेचे माप जोडा';

  @override
  String get waistNote =>
      'पुरुषांनी बेंबीवर, स्त्रियांनी सर्वात बारीक भागावर. सकाळी, महिन्यातून एकदा किंवा दोनदा.';

  @override
  String waistSaved(String length) {
    return 'कमरेचे माप सेव्ह झाले: $length';
  }

  @override
  String waistOn(String length, String day) {
    return '$length, $day';
  }

  @override
  String learnedKcal(String kcal) {
    return 'तुमच्या प्रगती तपासणीतून समजलेल्या दिवसाच्या $kcal kcal यात धरल्या आहेत.';
  }

  @override
  String get guides => 'लेख';

  @override
  String get guide => 'लेख';

  @override
  String get guidesIntro =>
      'खाणे आणि ट्रेनिंगबद्दल छोटे लेख, त्यामागच्या अभ्यासांसह.';

  @override
  String guideMinutes(String n) {
    return 'वाचायला $n मिनिटे';
  }

  @override
  String get guideStudies => 'यामागचे अभ्यास';

  @override
  String get guideNext => 'पुढचा';

  @override
  String get guideBoth => 'फॅट कमी करा आणि स्नायू वाढवा';

  @override
  String get guideCalories => 'कॅलरी कसे काम करतात';

  @override
  String get guideProtein => 'भारतीय जेवणातून प्रोटीन';

  @override
  String get guideCarbsFat => 'कार्ब्स आणि फॅट';

  @override
  String get guideAround => 'वर्कआउटच्या आधी आणि नंतर खाणे';

  @override
  String get guideTraining => 'ट्रेनिंग कसे करावे';

  @override
  String get guideCardio => 'कार्डिओ आणि पावले';

  @override
  String get guideSleep => 'झोप आणि ताण';

  @override
  String get guideSupplements => 'सप्लिमेंट्स';

  @override
  String get guideProgress => 'प्रगती मोजणे';

  @override
  String get guidesNote => 'खाणे, ट्रेनिंग, झोप आणि आणखी बरेच काही';

  @override
  String get foodPictures => 'पदार्थांचे फोटो डाउनलोड करा';

  @override
  String get foodPicturesNote =>
      'सर्व लहान फोटो एकत्र येतात, त्यामुळे तुम्ही काय खाता ते कोणालाही कळत नाही. तुम्ही एखादा पदार्थ उघडल्यावर त्याचा मोठा फोटो लोड होतो.';

  @override
  String pictureBy(String author, String licence) {
    return 'फोटो: $author, $licence';
  }

  @override
  String get pictureCredits => 'पदार्थांचे फोटो कोणी काढले';

  @override
  String get pictureCreditsIntro =>
      'हे फोटो Wikimedia Commons वरील स्वयंसेवकांकडून येतात. त्यांचा आकार लहान केला आहे, आणि काही फोटो कडेने कापले आहेत. फोटोचा परवाना पाहण्यासाठी त्यावर टॅप करा.';

  @override
  String get leavesFood => 'तुम्ही कोणत्या पदार्थाचा फोटो उघडता ते';

  @override
  String get foodDatabase => 'पदार्थांचा डेटाबेस';

  @override
  String get foodDatabaseNote => 'प्रत्येक पदार्थ, त्याचे आकडे आणि त्याचा फोटो';

  @override
  String get allFoods => 'सर्व पदार्थ';

  @override
  String foodCount(int count, String shown) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$shown पदार्थ',
      one: '$count पदार्थ',
    );
    return '$_temp0';
  }

  @override
  String get foodSources => 'स्रोत';

  @override
  String get foodSourcesNote =>
      'एकच पदार्थ दोन स्रोतांमध्ये असेल, तर शोधात यादीत वर असलेल्या स्रोतातील पदार्थ दिसतो. तुम्ही नोंदवलेली जेवणे आहेत तशीच राहतात.';

  @override
  String get yourFoods => 'तुमचे पदार्थ';

  @override
  String get yourFoodsNote => 'नेहमी चालू, नेहमी सर्वात आधी';

  @override
  String get indianDishes => 'भारतीय डिश';

  @override
  String get packagedFoods => 'पॅकेटबंद पदार्थ';

  @override
  String get sourceUsdaLong => 'USDA चा खाद्य डेटा';

  @override
  String moveUp(String name) {
    return '$name वर हलवा';
  }

  @override
  String moveDown(String name) {
    return '$name खाली हलवा';
  }

  @override
  String get pictures => 'फोटो';

  @override
  String get picturesAll => 'सर्व फोटो या फोनवर ठेवा';

  @override
  String picturesAllNote(String mb) {
    return '$mb MB, Wi-Fi वर डाउनलोड करणे उत्तम. नवीन फोटो आपोआप येतात.';
  }

  @override
  String picturesComing(String here, String total) {
    return '$total पैकी $here आले आहेत';
  }

  @override
  String picturesHere(String total, String mb) {
    return 'सर्व $total आले आहेत, $mb MB';
  }

  @override
  String get picturesStopped =>
      'डाउनलोड थांबले. तुमचे इंटरनेट कनेक्शन तपासा, मग पुन्हा प्रयत्न करा.';

  @override
  String get picturesLook => 'नवीन फोटो आहेत का पहा';

  @override
  String get picturesFresh => 'नवीन फोटो आले आहेत';

  @override
  String get picturesSame => 'तुमच्याकडे सर्वात नवीन फोटो आहेत';

  @override
  String get picturesFailed =>
      'फोटो लोड झाले नाहीत. तुमचे इंटरनेट कनेक्शन तपासा.';

  @override
  String get picturesDelete => 'मोठे फोटो हटवा';

  @override
  String get picturesDeleted => 'मोठे फोटो हटवले';

  @override
  String get nutrientsShown => 'कोणती पोषकतत्त्वे दाखवायची';

  @override
  String get nutrientsShownNote =>
      'प्रोटीन, कार्ब्स आणि फॅट यांशिवाय. अनेक पदार्थांसाठी यांपैकी काहींचा डेटा नाही.';

  @override
  String get sugar => 'साखर';

  @override
  String get satFat => 'सॅच्युरेटेड फॅट';

  @override
  String get sodium => 'सोडियम';

  @override
  String get filter => 'फिल्टर';

  @override
  String get filterAll => 'सर्व';

  @override
  String get filterEdited => 'बदललेले';

  @override
  String get filterHidden => 'लपवलेले';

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
  String get filterClear => 'फिल्टर काढा';

  @override
  String filterShow(int count, String shown) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$shown पदार्थ दाखवा',
      one: '$count पदार्थ दाखवा',
      zero: 'पदार्थ नाहीत',
    );
    return '$_temp0';
  }

  @override
  String get foodKind => 'पदार्थाचा प्रकार';

  @override
  String get foodSource => 'स्रोत';

  @override
  String get foodOrder => 'क्रम';

  @override
  String get orderName => 'नाव';

  @override
  String get orderKcal => 'सर्वात जास्त कॅलरी';

  @override
  String get orderProtein => 'सर्वात जास्त प्रोटीन';

  @override
  String get kindFlatbread => 'चपाती आणि डोसा';

  @override
  String get kindBread => 'ब्रेड';

  @override
  String get kindGrain => 'भात आणि धान्ये';

  @override
  String get kindCurry => 'डाळ आणि करी';

  @override
  String get kindMeat => 'मांस';

  @override
  String get kindFish => 'मासे';

  @override
  String get kindEgg => 'अंडी';

  @override
  String get kindDairy => 'दूध आणि दही';

  @override
  String get kindVegetable => 'भाज्या';

  @override
  String get kindFruit => 'फळे';

  @override
  String get kindNut => 'सुकामेवा आणि बिया';

  @override
  String get kindSweet => 'मिठाई';

  @override
  String get kindSnack => 'स्नॅक्स';

  @override
  String get kindFastFood => 'फास्ट फूड';

  @override
  String get kindHotDrink => 'चहा आणि कॉफी';

  @override
  String get kindDrink => 'थंड पेये';

  @override
  String get kindFat => 'तेल आणि तूप';

  @override
  String get kindOther => 'इतर';

  @override
  String get noFoodsHere => 'इथे काही नाही';

  @override
  String get noFoodsYours => 'तुम्ही स्वतः जोडलेले पदार्थ इथे दिसतात.';

  @override
  String get noFoodsEdited =>
      'पदार्थाचे आकडे, नाव किंवा फोटो बदलण्यासाठी तो उघडा आणि “पदार्थात बदल करा” वर टॅप करा.';

  @override
  String get noFoodsFavourites =>
      'पदार्थाच्या ताऱ्यावर टॅप करा, म्हणजे तो इथे सापडेल.';

  @override
  String get noFoodsHidden =>
      'तुम्ही लपवलेले पदार्थ प्रत्येक यादीतून आणि शोधातून निघून जातात आणि इथे राहतात.';

  @override
  String get noFoodsFilter =>
      'एकही पदार्थ जुळत नाही. काही फिल्टर काढून किंवा दुसरा शब्द वापरून पहा.';

  @override
  String get noData => 'डेटा नाही';

  @override
  String get hideFood => 'लपवा';

  @override
  String get unhideFood => 'पुन्हा दाखवा';

  @override
  String get foodHidden => 'पदार्थ लपवला. नोंदवलेली जेवणे तशीच राहतात.';

  @override
  String get foodShown => 'पदार्थ पुन्हा दिसेल';

  @override
  String get addToMeal => 'जेवणात जोडा';

  @override
  String get backToOriginal => 'मूळ रूपात परत आणा';

  @override
  String get originalBack => 'मूळ रूप परत आले';

  @override
  String get similarFood => 'यासारखाच एक पदार्थ';

  @override
  String updateOldMeals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count जुन्या जेवणांचे आकडे वेगळे आहेत.',
      one: '$count जुन्या जेवणाचे आकडे वेगळे आहेत.',
    );
    return '$_temp0';
  }

  @override
  String get updateOldMealsYes => 'अपडेट करा';

  @override
  String oldMealsUpdated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count जेवणे अपडेट झाली',
      one: '$count जेवण अपडेट झाले',
    );
    return '$_temp0';
  }

  @override
  String get picture => 'फोटो';

  @override
  String get pictureTake => 'फोटो काढा';

  @override
  String get pictureChoose => 'ॲपमधून निवडा';

  @override
  String get pictureNone => 'फोटो नको';

  @override
  String get pictureUsual => 'नेहमीचा फोटो';

  @override
  String get pictureYours => 'तुमचा फोटो';

  @override
  String get searchPictures => 'फोटो शोधा';

  @override
  String get searchPackaged => 'पॅकेटबंद पदार्थ ऑनलाइन शोधा';

  @override
  String get searchPackagedNote =>
      'फक्त हा शब्द Open Food Facts कडे पाठवला जातो';

  @override
  String packagedNone(String query) {
    return '“$query” साठी Open Food Facts मध्ये पूर्ण माहिती असलेले कोणतेही उत्पादन नाही.';
  }

  @override
  String get packagedBusy =>
      'Open Food Facts वर सध्या खूप जास्त शोध घेतले जात आहेत. एका मिनिटाने पुन्हा प्रयत्न करा.';

  @override
  String get ukBody =>
      'अनेक पदार्थांची माहिती यूके सरकारने प्रकाशित केलेल्या McCance and Widdowson’s Composition of Foods मधून येते. त्यात Open Government Licence v3.0 अंतर्गत परवाना दिलेली सार्वजनिक क्षेत्रातील माहिती आहे. यूके या ॲपचे समर्थन करत नाही. त्यातील कार्ब्समध्ये फायबर धरलेले नाही, USDA च्या कार्ब्समध्ये ते धरलेले आहे.';

  @override
  String howToDo(String name) {
    return '$name कसे करावे';
  }

  @override
  String figureOf(String name, String muscles) {
    return '$name चे चित्र. $muscles.';
  }

  @override
  String get worksMost => 'सर्वाधिक काम';

  @override
  String get helps => 'मदत';

  @override
  String get youNeed => 'काय लागेल';

  @override
  String get gearDumbbell => 'डंबेल';

  @override
  String get gearBarbell => 'बारबेल';

  @override
  String get gearMachine => 'मशीन किंवा केबल';

  @override
  String get stopFigure => 'हालचाल थांबवा';

  @override
  String get playFigure => 'हालचाल दाखवा';

  @override
  String get figureStart => 'सुरुवात';

  @override
  String get figureEnd => 'शेवट';

  @override
  String get tipsUnchecked =>
      'चित्र आणि सूचना CaloLens ने बनवल्या आहेत. अजून कोणत्याही प्रशिक्षकाने त्या तपासलेल्या नाहीत.';

  @override
  String get tipsInEnglish => 'सूचना सध्या फक्त इंग्रजी आणि हिंदीत आहेत.';

  @override
  String get logScan => 'स्कॅन';

  @override
  String get scanTitle => 'पॅकेट स्कॅन करा';

  @override
  String get scanPoint => 'बारकोड किंवा पोषण तक्ता';

  @override
  String get scanPointTable => 'कॅमेरा पोषण तक्त्यावर धरा';

  @override
  String get scanReading => 'तक्ता वाचत आहे, फोन स्थिर धरा';

  @override
  String get scanReadingPhoto => 'फोटो वाचत आहे';

  @override
  String get scanReadTable => 'त्याऐवजी तक्ता वाचा';

  @override
  String get scanNowTable => 'आता पोषण तक्ता';

  @override
  String get scanNotFound =>
      'Open Food Facts मध्ये हा बारकोड अजून नाही. कॅमेरा पोषण तक्त्यावर धरा. मग हा पदार्थ तुमच्या यादीत राहील आणि पुन्हा वापरता येईल.';

  @override
  String get scanNoValues =>
      'Open Food Facts मध्ये हे उत्पादन आहे, पण त्याची पोषणमूल्ये नाहीत किंवा चुकीची आहेत. कॅमेरा पॅकेटवरील पोषण तक्त्यावर धरा.';

  @override
  String get scanTableOffline =>
      'किंवा कॅमेरा पोषण तक्त्यावर धरा. हे इंटरनेटशिवाय चालते.';

  @override
  String get scanType => 'आकडे टाइप करा';

  @override
  String get scanUnclear => 'तक्ता वाचणे कठीण जात आहे';

  @override
  String get scanUnclearTip => 'फोन जवळ आणि सरळ धरा, चकाकी टाळा.';

  @override
  String scanMissing(String names) {
    return 'सापडले नाही: $names.';
  }

  @override
  String get scanNoTable => 'पोषण तक्ता सापडला नाही';

  @override
  String get scanNoTableTip => 'फोटोत पूर्ण तक्ता हवा, इंग्रजीत आणि स्पष्ट.';

  @override
  String scanReadWith(String provider) {
    return '$provider कडून वाचून घ्या';
  }

  @override
  String scanAsking(String provider) {
    return '$provider तक्ता वाचत आहे';
  }

  @override
  String get scanTableRead => 'तक्ता वाचून झाला';

  @override
  String get scanNumber => 'किंवा बारकोड टाइप करा';

  @override
  String get scanAgain => 'पुन्हा स्कॅन करा';

  @override
  String get scanTableOpen => 'आकडे तपासण्यासाठी टॅप करा.';

  @override
  String get scanPrivacy =>
      'तक्ते याच फोनवर वाचले जातात. फक्त बारकोड नंबर पाठवला जातो, तोही Open Food Facts कडे. तिथला डेटा स्वयंसेवक देतात, त्यामुळे तो लेबलशी ताडून पहा.';

  @override
  String get scanRowNote => 'पोषण तक्त्यावरून हा फॉर्म भरतो';

  @override
  String get labelPhoto => 'पोषण तक्ता';

  @override
  String get labelPhotoOpen => 'पोषण तक्त्याचा फोटो, उघडा';

  @override
  String get labelCompare => 'आकडे फोटोशी ताडून पहा.';

  @override
  String labelDoubts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'फोटोशी ताडून पहा. $count आकडे तपासायला हवेत.',
      one: 'फोटोशी ताडून पहा. 1 आकडा तपासायला हवा.',
    );
    return '$_temp0';
  }

  @override
  String get labelCheck => 'तपासा';

  @override
  String get labelNotRead => 'वाचता आले नाही. टाइप करा.';

  @override
  String get hundredMl => '100 ml';

  @override
  String get frontPhoto => 'समोरच्या बाजूचा फोटो';

  @override
  String get frontNoName =>
      'नाव वाचता आले नाही. आता हाच या पदार्थाचा फोटो आहे.';

  @override
  String get units => 'मोजमापाची एकके';

  @override
  String get unitsMetric => 'मेट्रिक';

  @override
  String get unitsUs => 'अमेरिकन';

  @override
  String get lockBackup => 'पासफ्रेजने लॉक करा';

  @override
  String get lockBackupOn =>
      'ज्याला पासफ्रेज माहीत आहे, फक्त तोच फाइल उघडू शकतो.';

  @override
  String get lockBackupOff => 'ज्याच्याकडे फाइल असेल, तो ती वाचू शकतो.';

  @override
  String get backupPhotos => 'जेवणाचे फोटो जोडा';

  @override
  String backupPhotosNote(int count, String size) {
    return '$count फोटो, सुमारे $size';
  }

  @override
  String get backupNoPhotos => 'अजून जेवणाचे फोटो ठेवलेले नाहीत';

  @override
  String get backupSaving => 'सेव्ह करत आहे';

  @override
  String backupSavedOpen(String file) {
    return '$file\nती सुरक्षित ठिकाणी ठेवा. ज्याच्याकडे ती असेल, तो ती वाचू शकतो.';
  }

  @override
  String photosRestored(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count फोटो पुन्हा आपापल्या जेवणासोबत आले आहेत.',
      one: '1 फोटो पुन्हा आपल्या जेवणासोबत आला आहे.',
    );
    return '$_temp0';
  }

  @override
  String get startSkip => 'वगळा';

  @override
  String get startNext => 'पुढे';

  @override
  String get startNotNow => 'आत्ता नको';

  @override
  String get startLater => 'नंतर';

  @override
  String startPageOf(int n, int all) {
    return '$all पैकी पान $n';
  }

  @override
  String get startSkipped =>
      'तुमची उत्तरे जपून ठेवली आहेत. सेटिंग्जमधून कधीही पुढे जाता येईल.';

  @override
  String get typeNumber => 'लिहिण्यासाठी टॅप करा';

  @override
  String get startHello => 'नमस्कार.';

  @override
  String get startHelloNote =>
      'आम्ही तीन ठिपके आहोत आणि आमचे काही प्रश्न आहेत. प्रत्येक उत्तर नंतर बदलता येते.';

  @override
  String get startHaveBackup => 'माझ्याकडे बॅकअप आहे';

  @override
  String get startPlate => 'तुमच्या ताटात काय आहे?';

  @override
  String get startPlateNote =>
      'काही पदार्थांवर टॅप करा. चहाही मोजला जातो. माफ करा.';

  @override
  String startPlateAdd(String food, String kcal) {
    return 'ताटात वाढा: $food, $kcal kcal';
  }

  @override
  String get startPlateOff => 'शेवटचा पदार्थ काढा';

  @override
  String get startAte => 'मी हे खरंच खाल्ले';

  @override
  String get startPlaying => 'नुसता खेळ होता';

  @override
  String get startAteSaved => 'हे तुमच्या डायरीत आहे.';

  @override
  String get startKitchen => 'कोणते जेवण घरच्यासारखे वाटते?';

  @override
  String get startKitchenNote =>
      'तुमचे जेवण ओळखायला याची मदत होते. बाकी सगळेही खा.';

  @override
  String get startBothKitchens => 'दोन्ही';

  @override
  String get startAge => 'तुमचे वय काय?';

  @override
  String get startAgeNote => 'केक फक्त सजावटीसाठी आहे.';

  @override
  String get startYoung =>
      'कॅलरी कॅल्क्युलेटर फक्त प्रौढांसाठी आहे, म्हणून ते प्रश्न आम्ही वगळतो. बाकी सगळे तुमच्यासाठीही आहे.';

  @override
  String get startHeight => 'तुमची उंची किती?';

  @override
  String get startHeightNote => 'क्षणाक्षणाला आणखी उंच.';

  @override
  String get startWeight => 'तुमचे वजन किती?';

  @override
  String get startWeightNote => 'सुरुवातीसाठी एक आकडा, इतकेच.';

  @override
  String get startFat => 'आणि शरीरातील फॅट?';

  @override
  String get startFatNote =>
      'अंदाजे आकडा पुरेसा आहे. योग्य प्रोटीन ठरवायला याची मदत होते.';

  @override
  String get startFatEstimate => 'अंदाज काढून द्या';

  @override
  String get startFatChoose => 'निवडा किंवा मोजा';

  @override
  String get startMove => 'तुमची हालचाल किती असते?';

  @override
  String get startTraining => 'तुम्ही वेट ट्रेनिंग करता का?';

  @override
  String get startTrainingNote =>
      'भाजीच्या पिशव्या मोजल्या जात नाहीत. अजून तरी.';

  @override
  String startTrainingDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'आठवड्यातून $days दिवस',
      zero: 'सध्या नाही',
    );
    return '$_temp0';
  }

  @override
  String get startPlan => 'वर्कआउट प्लॅन हवा आहे?';

  @override
  String get startPlanNote => 'कोणत्या दिवशी काय करायचे ते हा सांगतो.';

  @override
  String get startPlanFits => 'तुमच्या दिवसांशी जुळतो';

  @override
  String get startPlanTake => 'हा प्लॅन सुरू करा';

  @override
  String get startNoPlan => 'प्लॅन नको';

  @override
  String get startAim => 'तुम्हाला काय हवे आहे?';

  @override
  String get startOwnNumber => 'माझा स्वतःचा आकडा आहे';

  @override
  String get startCalculate => 'माझ्यासाठी हिशोब करा';

  @override
  String get startOwnNote => 'नेहमीच्या दिवशी तुम्हाला खायच्या असलेल्या कॅलरी.';

  @override
  String get startGoal => 'तुमचा दिवस एका आकड्यात';

  @override
  String get startApp => 'तुमच्या आवडीप्रमाणे करा';

  @override
  String get startAppNote => 'तीन स्विच, प्रत्येक ठिपक्याचा एक.';

  @override
  String get startLock => 'बॅकअप फाइल लॉक करा';

  @override
  String get startAi => 'बोला किंवा फोटो काढा';

  @override
  String get startAiNote =>
      'एका वाक्यातून किंवा फोटोतून जेवण नोंदवले जाते. त्यासाठी AI सेवेची की लागते. तुम्ही पाठवता तेवढेच तिला मिळते.';

  @override
  String get startAiConnect => 'जोडा';

  @override
  String startAiConnected(String name) {
    return '$name जोडले आहे.';
  }

  @override
  String get startReady => 'सगळे तयार.';

  @override
  String get startReadyNote => 'ठिपके आता थोडी डुलकी काढतील. तुम्ही सुरू करा.';

  @override
  String get startNoGoal => 'अजून ध्येय नाही. ते सेटिंग्जमध्ये आहे.';

  @override
  String get startAgain => 'सुरुवात पुन्हा चालवा';

  @override
  String get startAgainNote =>
      'तुमची उत्तरे भरलेली असतील आणि तुमचे जेवण तसेच राहील.';

  @override
  String get logHoldTip =>
      'टीप: “नोंदवा” दाबून ठेवा आणि बोट वर सरकवा, म्हणजे लवकर निवडता येते.';

  @override
  String get notifications => 'सूचना';

  @override
  String get notificationsOff => 'सर्व बंद';

  @override
  String get notificationsNote => 'जेवण, वर्कआउट, वजन आणि बॅकअप';

  @override
  String get notificationsIntro =>
      'रिमाइंडर याच फोनवर तयार होतात. तुम्ही काय खाल्ले किंवा तुमचे वजन किती आहे ते त्यांत कधीच दिसत नाही.';

  @override
  String get remindMeals => 'जेवण अजून नोंदवले नसेल तर';

  @override
  String get remindMealsNote => 'फक्त ते जेवण अजून रिकामे असेल तर';

  @override
  String remindAt(String time) {
    return '$time वाजता';
  }

  @override
  String remindUsual(String time) {
    return '$time वाजता, तुमच्या नेहमीच्या वेळेनंतर';
  }

  @override
  String get remindNever => 'तुम्ही हे जेवण नोंदवत नाही';

  @override
  String get remindFollow => 'माझ्या नेहमीच्या वेळेनुसार ठेवा';

  @override
  String get remindWorkout => 'वर्कआउटचे दिवस';

  @override
  String get remindWorkoutNote => 'तुमच्या प्लॅनच्या दिवशी';

  @override
  String get remindNoPlan => 'प्लॅन सुरू केल्यावर सुरू होईल';

  @override
  String get remindRest => 'विश्रांतीची वेळ संपल्यावर';

  @override
  String get remindRestNote => 'दोन सेटच्या मध्ये संकेत, स्क्रीन बंद असतानाही';

  @override
  String get remindRestOpen =>
      'फक्त ॲप उघडे असताना. स्क्रीन बंद असतानाही संकेत मिळण्यासाठी फोनमध्ये अचूक वेळी सूचना देण्याची परवानगी हवी.';

  @override
  String get remindAllow => 'परवानगी द्या';

  @override
  String get remindWeight => 'आठवड्यातून एकदा वजन';

  @override
  String get remindWeightNote => 'फक्त तुम्ही 7 दिवस वजन केले नसेल तर';

  @override
  String get remindCheckIn => 'दर दोन आठवड्यांनी प्रगती तपासणी';

  @override
  String get remindCheckInNote =>
      'फक्त पुरेशी जेवणे आणि वजने नोंदवलेली असतील तर';

  @override
  String get remindBackup => 'महिन्यातून एकदा बॅकअप';

  @override
  String get remindBackupNote =>
      'फक्त मागच्या बॅकअपनंतर नवीन जेवणे नोंदवली असतील तर';

  @override
  String get remindBlocked =>
      'तुमचा फोन CaloLens च्या सूचना दाखवत नाही. फोनच्या सेटिंग्जमध्ये त्यांना परवानगी द्या.';

  @override
  String get remindTest => 'टेस्ट सूचना पाठवा';

  @override
  String get remindTestTitle => 'ही एक टेस्ट आहे';

  @override
  String get remindTestBody => 'तुमचे रिमाइंडर असे दिसतील.';

  @override
  String get remindMissing => 'रिमाइंडर आला नाही?';

  @override
  String get remindMissingBody =>
      'काही फोन बॅटरी वाचवण्यासाठी रिमाइंडर रोखून ठेवतात. फोनच्या सेटिंग्ज उघडा, CaloLens निवडा आणि त्याला आपोआप सुरू होण्याची आणि बॅटरीच्या मर्यादेशिवाय चालण्याची परवानगी द्या. रिमाइंडर एका तासापर्यंत उशिराही येऊ शकतो.';

  @override
  String get noticeMealBody =>
      'तुम्ही काय खाल्ले? बोलून सांगा, किंवा फोटो काढा.';

  @override
  String get noticeWorkout => 'वर्कआउटचा दिवस';

  @override
  String noticeWorkoutBody(String name) {
    return 'पुढचा: $name';
  }

  @override
  String get noticeRest => 'विश्रांतीची वेळ संपली';

  @override
  String get noticeRestBody => 'आता पुढच्या सेटची वेळ';

  @override
  String get noticeWeight => 'वजन करायची वेळ झाली';

  @override
  String get noticeWeightBody =>
      'आठवड्यातून एकदा पुरेसे आहे. ट्रेंड महत्त्वाचा आहे.';

  @override
  String get noticeCheckIn => 'दोन आठवडे पूर्ण झाले';

  @override
  String get noticeCheckInBody => 'तुमचे ध्येय कसे चालले आहे ते पहा.';

  @override
  String get noticeBackup => 'बॅकअप सेव्ह करा';

  @override
  String get noticeBackupBody => 'तुमची डायरी फक्त या फोनवर आहे.';

  @override
  String get startRemind => 'मला जेवण नोंदवण्याची आठवण करून द्या';

  @override
  String restLeft(String time) {
    return 'विश्रांती: $time';
  }

  @override
  String restOver(String time) {
    return 'विश्रांती $time पूर्वी संपली';
  }

  @override
  String restLength(String time) {
    return '$time विश्रांती. बदलण्यासाठी टॅप करा.';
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
  String get startNew => 'कॅलरी मोजणे तुमच्यासाठी नवीन आहे का?';

  @override
  String get startNewYes => 'हो, मला समजावून सांगा';

  @override
  String get startNewYesNote => '5 छोटी पेजेस';

  @override
  String get startNewNo => 'मी आधी कॅलरी मोजल्या आहेत';

  @override
  String get startNewNoNote => 'फक्त जेवण कसे नोंदवायचे ते';

  @override
  String get startEnergy => 'कॅलरी म्हणजे काय?';

  @override
  String get startEnergyNote =>
      'थोडीशी ऊर्जा. ती खाण्यातून मिळते आणि तुमचे शरीर ती वापरते, अगदी झोपेतही. ॲपमध्ये ती kcal अशी लिहिली जाते.';

  @override
  String get startEnergySame =>
      'एक चमचा तेलात साधारण तेवढीच ऊर्जा असते, जेवढी यापैकी एकात असते:';

  @override
  String get startBalance => 'कमी खाणे, तेवढेच की जास्त?';

  @override
  String get startBalanceNote =>
      'तुमचे शरीर जितकी ऊर्जा वापरते त्याच्या तुलनेत.';

  @override
  String get startLess => 'कमी';

  @override
  String get startSame => 'तेवढेच';

  @override
  String get startMore => 'जास्त';

  @override
  String get startLessNote => 'काही आठवड्यांमध्ये तुमचे वजन हळूहळू कमी होते.';

  @override
  String get startSameNote => 'तुमचे वजन साधारण तेवढेच राहते.';

  @override
  String get startMoreNote => 'काही आठवड्यांमध्ये तुमचे वजन हळूहळू वाढते.';

  @override
  String get startOneDay =>
      'एका दिवसाने फारच कमी फरक पडतो. मीठ आणि पाण्यामुळेही वजन कमी-जास्त होते.';

  @override
  String get startThree => 'आम्ही प्रोटीन, कार्ब्स आणि फॅट.';

  @override
  String get startThreeNote =>
      'खाण्यात आम्ही तिघे मिसळलेले असतो. आमचे रंग तुम्हाला सगळ्या ॲपमध्ये दिसतील.';

  @override
  String get startProtein =>
      'शरीर घडवते आणि त्याची झीज भरून काढते. डाळ, दही, अंडी, पनीर, मासे.';

  @override
  String get startCarbs => 'पटकन मिळणारी ऊर्जा. भात, चपाती, फळे, साखर.';

  @override
  String get startFatIs => 'थोड्याशा जागेत खूप ऊर्जा. तेल, तूप, सुकामेवा.';

  @override
  String get startDay => 'दिवसाला फक्त एक आकडा';

  @override
  String get startDayNote =>
      'दिवसभरात साधारण किती खायचे ते तुमचे ध्येय सांगते. हे फक्त एक उदाहरण आहे.';

  @override
  String startDayOf(Object kcal) {
    return '$kcal पैकी';
  }

  @override
  String get startDayWeek =>
      'थोडे कमी किंवा जास्त चालते. पूर्ण आठवडा महत्त्वाचा, एक दिवस नाही.';

  @override
  String startLog(Object log) {
    return 'खाल्ल्यानंतर “$log” दाबा';
  }

  @override
  String get startLogNote =>
      'हे ॲपमधले सर्वात खालचे हिरवे बटण आहे. इथे दाबून पहा. काहीही सेव्ह होणार नाही.';

  @override
  String get startLogEmpty => 'इथे अजून काही नाही';

  @override
  String get startWay => 'एक पद्धत निवडा';

  @override
  String get startWayNote =>
      'आवाज आणि फोटोसाठी AI सेवेची API की लागते. त्याबद्दल आपण पुढे पाहू.';

  @override
  String get startCheck => 'एकदा तपासा';

  @override
  String get startCheckSaid => 'तुम्ही म्हणालात: “डाळ आणि दोन चपात्या.”';

  @override
  String get startCheckPhoto => 'तुम्ही तुमच्या ताटाचा फोटो काढला.';

  @override
  String get startCheckSearch => 'तुम्ही “डाळ” टाइप केले.';

  @override
  String get startCheckScan => 'तुम्ही कॅमेरा पॅकेटवर धरला.';

  @override
  String get startCheckNote =>
      'कॅलरी पदार्थांच्या तक्त्यातून येतात. ॲपमध्ये पदार्थावर टॅप करून तो किंवा त्याचे प्रमाण बदलता येते.';

  @override
  String get startLogged => 'बस, इतकेच.';

  @override
  String get startLoggedNote =>
      'प्रत्येक जेवण, स्नॅक आणि पेयानंतर असेच करा. काहीच न नोंदवण्यापेक्षा अंदाज बरा.';

  @override
  String get startOtherWay => 'दुसरी पद्धत वापरून पहा';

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
