// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Bodo (`brx`).
class AppLocalizationsBrx extends AppLocalizations {
  AppLocalizationsBrx([String locale = 'brx']) : super(locale);

  @override
  String get today => 'दिनै';

  @override
  String get yesterday => 'मैया';

  @override
  String get diary => 'डायेरि';

  @override
  String get trends => 'हिसाब';

  @override
  String get settings => 'सेटिं';

  @override
  String get slotBreakfast => 'फुंनि जानाय';

  @override
  String get slotLunch => 'सानजौफुनि जानाय';

  @override
  String get slotSnack => 'नास्था';

  @override
  String get slotDinner => 'हरनि जानाय';

  @override
  String kcal(String value) {
    return '$value kcal';
  }

  @override
  String get protein => 'प्रोटिन';

  @override
  String get carbs => 'कार्ब';

  @override
  String get fatName => 'फेट';

  @override
  String get fiber => 'फाइबार';

  @override
  String get energy => 'केलरि';

  @override
  String unitPiece(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'पिस',
      one: 'पिस',
    );
    return '$_temp0';
  }

  @override
  String unitKatori(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'बाथि',
      one: 'बाथि',
    );
    return '$_temp0';
  }

  @override
  String unitBowl(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'खुरै',
      one: 'खुरै',
    );
    return '$_temp0';
  }

  @override
  String unitCup(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'काप',
      one: 'काप',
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
      other: 'थोरसि',
      one: 'थोरसि',
    );
    return '$_temp0';
  }

  @override
  String unitLadle(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'हाथा',
      one: 'हाथा',
    );
    return '$_temp0';
  }

  @override
  String get unitTablespoon => 'गेदेर सामोस';

  @override
  String get unitTeaspoon => 'उन्दै सामोस';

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
      other: 'बाहागो',
      one: 'बाहागो',
    );
    return '$_temp0';
  }

  @override
  String get fatNone => 'गैया';

  @override
  String get fatLittle => 'एसे';

  @override
  String get fatNormal => 'सरासनस्रा';

  @override
  String get fatLots => 'गोबां';

  @override
  String get fatQuestion => 'थाव, घिउ एबा माखन बेसेबां?';

  @override
  String get sourceUsda => 'USDA';

  @override
  String get sourceUk => 'इउ.के. नि आदारनि डाटा';

  @override
  String get sourceRecipe => 'जोंनि रेसिपि, आन्दाज';

  @override
  String get sourceOff => 'Open Food Facts';

  @override
  String get sourceUser => 'नोंथांनि आदार';

  @override
  String get sourceAi => 'AI आन्दाज';

  @override
  String get cancel => 'नागारदो';

  @override
  String get save => 'सेभ खालामदो';

  @override
  String get done => 'जाबाय';

  @override
  String get undo => 'लाफिनदो';

  @override
  String get delete => 'हुगारदो';

  @override
  String get remove => 'दिहुनदो';

  @override
  String get add => 'दाजाबदो';

  @override
  String get search => 'नागिरदो';

  @override
  String get clear => 'लांदां खालामदो';

  @override
  String get tryAgain => 'फिन नाजादो';

  @override
  String mealsLogged(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'जानाय लिरबाय',
      one: 'जानाय लिरबाय',
    );
    return '$_temp0';
  }

  @override
  String get setGoal => 'साननि थांखि थि खालामदो';

  @override
  String copyPreviousDay(int count, String day) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$day लिरनाय $count जानायखौ कपि खालामदो',
      one: '$day लिरनाय $count जानायखौ कपि खालामदो',
    );
    return '$_temp0';
  }

  @override
  String copied(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count जानाय कपि जाबाय',
      one: '$count जानाय कपि जाबाय',
    );
    return '$_temp0';
  }

  @override
  String get logSpeak => 'बुंदो एबा लिरदो';

  @override
  String get logPhoto => 'फटो';

  @override
  String get logSearch => 'नागिरदो';

  @override
  String added(String food) {
    return '$food दाजाबबाय';
  }

  @override
  String get amount => 'बिबां';

  @override
  String amountInvalid(String least, String most) {
    return '$least निफ्राय $most सिम बिबां लिरदो।';
  }

  @override
  String get addFavourite => 'मोजां मोननायाव दाजाबदो';

  @override
  String get removeFavourite => 'मोजां मोननायनिफ्राय दिहुनदो';

  @override
  String get searchHint => 'आदार नागिरदो';

  @override
  String get favourites => 'मोजां मोननाय';

  @override
  String get recent => 'दासान्दि जानाय';

  @override
  String get searchFailed => 'नागिरनाया जायाखै।';

  @override
  String noResults(String query) {
    return '“$query” थाखाय जेबो मोनाखै';
  }

  @override
  String get addOwnFood => 'गावनि आदार दाजाबदो';

  @override
  String get editFood => 'आदार सुजुदो';

  @override
  String get notANumber => 'अनजिमा लिरदो।';

  @override
  String get valuesImplausible =>
      'बेफोरनि गिलिरथिया आदारनिख्रुइबो बांसिन। अनजिमाफोरखौ नायबिजिरदो।';

  @override
  String get aiEstimateNote =>
      'बे अनजिमाफोरा AI आन्दाज, आदारनि डाटाबेसनिफ्राय नङा। सेभ खालामनायनि सिगां नायबिजिरदो।';

  @override
  String get foodName => 'आदारनि मुं';

  @override
  String get usualMeasure => 'सरासनस्रा जखा';

  @override
  String get speakTitle => 'बुंदो एबा लिरदो';

  @override
  String get speakHint => '2 इडलि, साम्बार आरो सिनि होनाय फिल्टार कफि';

  @override
  String get listeningStops => 'Listening. It stops when you are quiet.';

  @override
  String transcribing(String provider) {
    return '$provider सेवाया नोंथांनि बुंनायखौ लिरगासिनो दं';
  }

  @override
  String analysing(String provider) {
    return '$provider सेवाया आदारफोरखौ नागिरगासिनो दं';
  }

  @override
  String get matching => 'आदारफोरखौ नागिरगासिनो दं';

  @override
  String get speakNeedsProvider => 'AI सेवा नांगौ। सायख’नो नारसिनदो।';

  @override
  String get micDenied =>
      'CaloLens नो माइक बाहायनो गनायथि गैया। फोननि सेटिङाव गनायथि होदो, एबा नोंथांनि जानायखौ लिरदो।';

  @override
  String get micFailed => 'फिन नाजादो, एबा नोंथांनि जानायखौ लिरदो।';

  @override
  String get noFoodInText =>
      'बेयाव जेबो आदार मोनाखै। आदारनि मुं बुंनो नाजादो, बिदिन्थि “2 इडलि आरो साम्बार”।';

  @override
  String get workOffline => 'बे फोनावनो नागिरदो';

  @override
  String get findFoods => 'आदार नागिरदो';

  @override
  String get staysOnPhone => 'बे फोनावनो नागिरबाय। जेबो दैथायहरजाया।';

  @override
  String textGoesTo(String provider) {
    return 'नोंथांनि सोदोबफोरा नोंथांनि साबिजों $provider सेवानाव थाङो।';
  }

  @override
  String get openAiSettings => 'AI सेटिं खेवदो';

  @override
  String get photoTitle => 'जानायनि फटो';

  @override
  String get photoTips => 'एसे सायनिफ्राय, मोजां सोराङाव।';

  @override
  String get camera => 'केमेरा';

  @override
  String get gallery => 'गेलारि';

  @override
  String get noteOptional => 'नट (लुबैयोब्ला)';

  @override
  String get noteHint => 'घिउजों संनाय, खावसे जाबाय';

  @override
  String get cameraFailed => 'फिन नाजादो, एबा गेलारिनिफ्राय फटो सायख’दो।';

  @override
  String get photoUnreadable => 'बे फाइला एपा फरायनो हानाय फटो नङा।';

  @override
  String get noFoodInPhoto => 'गुबुन फटोजों नाजादो, एबा आदारखौ नागिरदो।';

  @override
  String photoGoesTo(String provider) {
    return 'फटोआ नोंथांनि साबिजों $provider सेवानाव थाङो, फटो लानाय जायगाखौ होआ।';
  }

  @override
  String get mealPhoto => 'नोंथांनि जानायनि फटो';

  @override
  String get reviewTitle => 'नोंथांनि जानायखौ नायबिजिरदो';

  @override
  String get editMeal => 'जानाय सुजुदो';

  @override
  String pleaseCheck(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count आदार नायबिजिरनो दं',
      one: 'अननानै नायबिजिरदो',
    );
    return '$_temp0';
  }

  @override
  String get decisionsFailed =>
      'AI आ खावसेयावनो बन्द जाबाय, बेनिखायनो गासै आदारखौ नायबिजिरदो।';

  @override
  String youSaid(String text) {
    return '“$text”';
  }

  @override
  String get workedOutHere => 'बे फोनावनो साननाय';

  @override
  String sentTo(String provider) {
    return 'नोंथांनि साबिजों $provider सेवानाव दैथायहरबाय';
  }

  @override
  String get addFood => 'आदार दाजाबदो';

  @override
  String get photoLimits =>
      'फटोआ एरखोमाजानाय थाव एबा सिङाव थानाय आदारखौ दिन्थिनो हाया, बेनिखायनो बिबाङा आन्दाजल’।';

  @override
  String removed(String food) {
    return '$food दिहुनबाय';
  }

  @override
  String get mealDeleted => 'जानायखौ हुगारबाय';

  @override
  String get mealNotDeleted => 'जानायखौ हुगाराखै। फिन नाजादो।';

  @override
  String get changeFood => 'आदार सोलायदो';

  @override
  String heardAs(String name) {
    return 'बेनिफ्राय: “$name”';
  }

  @override
  String askFood(String name) {
    return 'बबेया “$name”?';
  }

  @override
  String get somethingElse => 'गुबुन मोनसे';

  @override
  String get askAmount => 'नोंथाङा बेसेबां जाबाय?';

  @override
  String get askHidden => 'माखासेया एरखोमाजानो हागौ। नोंथाङा बेसेबां जाबाय?';

  @override
  String noMatch(String name) {
    return '“$name” थाखाय जेबो मोनाखै';
  }

  @override
  String chooseFirst(String name) {
    return '“$name” थाखाय आदार सायख’दो एबा बेखौ दिहुनदो।';
  }

  @override
  String askForEstimate(String provider) {
    return '$provider सेवानिफ्राय आन्दाज बिदो';
  }

  @override
  String rangeAndMacros(String low, String high, String protein) {
    return 'जानो हागौ $low निफ्राय $high सिम, प्रोटिन $protein g';
  }

  @override
  String get saveMeal => 'जानाय सेभ खालामदो';

  @override
  String get mealMissing => 'बे जानाया नोंथांनि डायेरियाव गैलिया।';

  @override
  String get savedTitle => 'जानाय सेभ जाबाय';

  @override
  String get writingSummary => 'सुंद’ बिबुं लिरगासिनो दं';

  @override
  String writtenBy(String provider) {
    return 'नोंथाङा थि खालामनाय अनजिमानिफ्राय $provider सेवाया लिरबाय';
  }

  @override
  String get readAloud => 'फरायनानै खोनाहोदो';

  @override
  String get preparingVoice => 'गारां बानायगासिनो दं';

  @override
  String summaryPlain(String foods) {
    return 'नोंथाङा $foods लिरबाय।';
  }

  @override
  String summaryTemplate(
    String foods,
    String kcal,
    String protein,
    String carbs,
    String fat,
  ) {
    return '$foods: $kcal kcal, प्रोटिन $protein g, कार्ब $carbs g आरो फेट $fat g।';
  }

  @override
  String get lookUp => 'नागिरदो';

  @override
  String get barcodeInvalid => 'आदारनि बारकडाव 8 निफ्राय 14 सिम अनजिमा थायो।';

  @override
  String get barcodeOffline =>
      'इन्टारनेट नायबिजिरदो। नोंथाङा सिगां स्केन खालामनाय बेसादफोरा इन्टारनेट गैयैबो मावो।';

  @override
  String get barcodeUnavailable =>
      'Open Food Facts आ फिननाय होगासिनो गैया। उनाव फिन नाजादो।';

  @override
  String get barcodeOff =>
      'बे बेसादा नोंथांनि फोनाव सेभ जायाखै। नागिरब्ला बारकड अनजिमाखौल’ Open Food Facts आव दैथायहरो।';

  @override
  String lastDays(int count) {
    return '$count सान';
  }

  @override
  String get trendsEmpty => 'बे बिलाइखौ बुंफबनो माखासे जानाय लिरदो।';

  @override
  String get weight => 'गिलिरथि';

  @override
  String weightInvalid(String least, String most) {
    return '$least निफ्राय $most सिम गिलिरथि लिरदो।';
  }

  @override
  String get goalTitle => 'साननि थांखि';

  @override
  String get goalCalculate => 'सानना दिहुनदो';

  @override
  String get goalOwn => 'आंनि अनजिमा';

  @override
  String get dailyEnergy => 'आंनि थांखि';

  @override
  String get age => 'बैसो';

  @override
  String get height => 'गोजौथि';

  @override
  String get sex => 'आथोन';

  @override
  String get sexHelp =>
      'फर्मुलानि थाखायल’। फिननाय होआब्ला गेजेरनि अनजिमाखौ बाहायो।';

  @override
  String get female => 'हिनजाव';

  @override
  String get male => 'हौवा';

  @override
  String get preferNotToSay => 'फिननाय गैया';

  @override
  String get activity => 'आं बेसेबां देहा सालायो';

  @override
  String get activitySedentary => 'बांसिन समाव जोनानै थायो';

  @override
  String get pace => 'आं मा लुबैयो';

  @override
  String get goalAdultsOnly =>
      'बे साननाया गेदेर मानसिनि थाखाय। नोंथांनि बैसोआ 18 निख्रुइ खम जायोब्ला, अननानै डाक्टर एबा डाइटिसियानखौ सोंदो।';

  @override
  String perDay(String kcal) {
    return 'सानसेयाव $kcal kcal';
  }

  @override
  String maintenance(String kcal) {
    return 'नोंथाङा सानसेयाव हागौ आन्दाजि $kcal kcal बाहायो।';
  }

  @override
  String warnFloor(String kcal) {
    return 'एपा $kcal kcal निख्रुइ खम थांखि थि खालामा। बेनिख्रुइ खम जानायखौ डाक्टरजों सावरायनानै थि खालामनो नांगौ।';
  }

  @override
  String get warnDeficit =>
      'बेयो नोंथाङा सानसेयाव हागौ बाहायनाय केलरिनिख्रुइ जोबोद खम। लासै लासै खमायनाया जारि दोननो गोरलैसिन।';

  @override
  String get warnUnderweight =>
      'नोंथांनि गोजौथिनि रुजुवै गिलिरथिया सिगाङावनो खम। आरोबाव खमायनायनि सिगां अननानै डाक्टरजों सावरायदो।';

  @override
  String get notMedical =>
      'CaloLens आ आन्दाज होयो, डाक्टरनि बोसोन नङा। नोंथां गर्भबती एबा बेमार जायोब्ला, एबा माब्लाबा जानाय-लोंनायनि बेमार जादोंमोनब्ला, अननानै सिगां डाक्टरखौ सोंदो।';

  @override
  String get saveGoal => 'थांखि सेभ खालामदो';

  @override
  String get inUse => 'बाहायगासिनो दं';

  @override
  String get offlineNow => 'बे फोनावल’';

  @override
  String agreeAgain(String provider) {
    return 'नोंथाङा फिन खेबसे गनायथि होनाय सिम $provider सेवाया नेयो';
  }

  @override
  String get customServer => 'नोंथांनि गावनि सार्भार';

  @override
  String get sarvamNote => 'गासै खामानि, भारतारि रावफोरनि थाखाय बानायनाय';

  @override
  String get openaiNote => 'फटो आरो बुंनाय, फरायनानै खोनाहोआ';

  @override
  String get anthropicNote => 'फटो आरो लिरनाय, बुंनाय गैया';

  @override
  String get customNote => 'OpenAI जों गोरोबनाय जायखिजाया थिखना';

  @override
  String get sarvamData =>
      'फटोफोरनि थाखाय Sarvam नि सार्भाराव थानाय ओपेन मडेलफोरखौ बाहायो। ट्रेनिंनि सोमोन्दै Sarvam नि डकुमेन्टफोरा एखे बुङा। बेनि प्राइभेसि पलिसिया बुङो, नोंथाङा बन्द खालामाब्ला डाटाखौ बाहायजायो। बेनि लाइसेन्सा बुङो, नोंथाङा सालु खालामाब्ला डाटाखौ बाहायजाया। नोंथांनि Sarvam एकाउन्टनि सेटिंखौ नायबिजिरदो।';

  @override
  String get openaiData =>
      'नोंथांनि डाटाखौ बेसेबां सम दोनो आरो माबोरै बाहायो, बेखौ OpenAI नि गावनि नेमफोरा थि खालामो। गनायथि होनायनि सिगां बेनि प्राइभेसि पलिसिखौ फरायदो।';

  @override
  String get anthropicData =>
      'नोंथांनि डाटाखौ बेसेबां सम दोनो आरो माबोरै बाहायो, बेखौ Anthropic नि गावनि नेमफोरा थि खालामो। सिगांनिफ्राय सायख’नाय मडेलनि थाखाय डाटाखौ 30 सान दोननांगौ। गनायथि होनायनि सिगां बेनि प्राइभेसि पलिसिखौ फरायदो।';

  @override
  String get customData =>
      'बे सार्भारखौ सालायग्राया नोंथाङा दैथायहरनायखौ फरायनो हायो। नोंथाङा फोथायनाय सार्भारखौल’ बाहायदो।';

  @override
  String get sendsPhoto =>
      'नोंथाङा नायबिजिरहोनो सायख’नाय जानायनि फटो, उन्दै खालामनाय आरो फटो लानाय जायगा गैयै';

  @override
  String get sendsVoice =>
      'गारां रेकर्डिं, दैथायहरनायनि उनावनो बे फोना बेखौ हुगारो';

  @override
  String get sendsNumbers =>
      'नोंथाङा लिरनाय सोदोब आरो नोंथाङा बांसिन जानाय आदार। सुंद’ बिबुंनि थाखाय: सेभ खालामनाय जानाय, साननि गासै केलरि आरो नोंथांनि थांखि';

  @override
  String get neverSends =>
      'नोंथांनि गिलिरथि एबा गुबुन साननि जानायखौ माब्लाबाबो दैथायहरा';

  @override
  String get getKey => 'साबि लादो';

  @override
  String get readPrivacyPolicy => 'प्राइभेसि पलिसि';

  @override
  String get serverAddress => 'सार्भारनि थिखना';

  @override
  String get apiKey => 'API साबि';

  @override
  String get apiKeyOptional => 'API साबि, थायोब्ला';

  @override
  String get keySaved => 'साबि सेभ जानानै दं। बेखौनो दोननो लांदां दोनदो।';

  @override
  String get keyStored =>
      'बे फोननि रैखाथि जायगायावल’ थायो। बाहायनायनि रांखौ नोंथांनि AI सेवाया नोंथांनिफ्राय लायो।';

  @override
  String get jobPhoto => 'फटो';

  @override
  String get jobText => 'सोदोब';

  @override
  String get jobPhotoDecision => 'फटोनिफ्राय सायख’नाय';

  @override
  String get jobTextDecision => 'सोदोबनिफ्राय सायख’नाय';

  @override
  String get jobSummary => 'सुंद’ बिबुं';

  @override
  String get jobSpeech => 'बुंनायखौ लिरनाय';

  @override
  String get jobVoice => 'फरायनानै खोनाहोनाय';

  @override
  String get adultConfirm => 'आंनि बैसोआ 18 एबा बांसिन';

  @override
  String consent(String provider) {
    return 'बे डाटाखौ $provider सेवानाव दैथायहरनो आं गनायथि होयो';
  }

  @override
  String get httpsNeeded => 'https:// जों जागायनाय थिखना लिरदो';

  @override
  String get modelNeeded => 'बे सार्भारा फारिलाइ होआखै। मडेलनि मुं लिरदो।';

  @override
  String get keyNeeded => 'नोंथांनि API साबि लिरदो।';

  @override
  String get checkingKey => 'साबि नायबिजिरगासिनो दं';

  @override
  String get checkAndUse => 'साबि नायबिजिरनानै बाहायदो';

  @override
  String providerReady(String provider) {
    return '$provider सेवाया थियारि';
  }

  @override
  String get keyRemoved => 'साबिखौ बे फोननिफ्राय दिहुनबाय';

  @override
  String get removeKey => 'साबि आरो गनायथिखौ दिहुनदो';

  @override
  String errorAuth(String provider) {
    return '$provider सेवाया साबिखौ नाजावआखै। साबिया आबुं ना आरो दाबो मावो ना नायबिजिरदो।';
  }

  @override
  String errorPayment(String provider) {
    return 'नोंथांनि $provider एकाउन्टाव क्रेडिट जोबबाय।';
  }

  @override
  String errorRateLimited(String provider) {
    return 'नोंथांनि एकाउन्टनिफ्राय $provider सेवानाव जोबोद गोबां आरज थांगासिनो दं। मिनिटसे नेनानै फिन नाजादो।';
  }

  @override
  String errorModel(String provider) {
    return 'एपाव सायख’नाय मडेलखौ $provider सेवाया मिथिया। गुबुन मोनसे सायख’दो।';
  }

  @override
  String errorRefused(String provider) {
    return '$provider सेवाया फिननाय होनो नेवसिबाय। गुबुन रोखोमै नाजादो।';
  }

  @override
  String get errorTooLarge =>
      'दैथायहरनो थाखाय बेयो जोबोद गेदेर। उन्दै फटोजों नाजादो।';

  @override
  String errorNetwork(String provider) {
    return '$provider सेवाजों जोगाजोग जायाखै। इन्टारनेट नायबिजिरदो।';
  }

  @override
  String errorTimeout(String provider) {
    return '$provider सेवाया फिननाय होनो जोबोद गोबां सम लाबाय। फिन नाजादो।';
  }

  @override
  String get errorNoSpeech =>
      'फोनखौ खाथियाव हमनानै फिन नाजादो, एबा नोंथांनि जानायखौ लिरदो।';

  @override
  String errorBadResponse(String provider) {
    return '$provider सेवानि फिननायखौ एपा बाहायनो हायाखै। फिन नाजादो।';
  }

  @override
  String errorServer(String provider) {
    return '$provider सेवायाव दा मोनसे जेंना दं। उनाव फिन नाजादो।';
  }

  @override
  String get errorNotFood => 'AI आ बे आदारखौ मिथिया। नोंथाङा गावनो दाजाबदो।';

  @override
  String get errorCancelled => 'बन्द जाबाय।';

  @override
  String get backupTitle => 'बेकआप';

  @override
  String get backupIntro => 'मोनसे फाइल, रैखाथि दोननो एबा गोदान फोनाव लांनो।';

  @override
  String get passphrase => 'पासवर्ड';

  @override
  String get passphraseAgain => 'बेखौनो फिन खेबसे';

  @override
  String passphraseShort(int count) {
    return 'खमैबो $count हांखो बाहायदो।';
  }

  @override
  String get passphraseMismatch => 'मोननै पासवर्डा एखे नङा।';

  @override
  String get passphraseNeeded => 'बेकआपनि पासवर्ड लिरदो।';

  @override
  String get passphraseWarning =>
      'गोमानाय पासवर्डखौ रावबो मोनफिननो हाया। रैखाथि जायगायाव लिरनानै दोनदो।';

  @override
  String get showPassphrase => 'पासवर्ड दिन्थिदो';

  @override
  String get hidePassphrase => 'पासवर्ड एरखोमादो';

  @override
  String get createBackup => 'फाइल सेभ खालामदो';

  @override
  String get restoreBackup => 'लाबोफिनदो';

  @override
  String get backupNotABackup =>
      'बेयो CaloLens नि बेकआप नङा। गुबुन फाइल सायख’दो।';

  @override
  String get backupTooNew =>
      'बे बेकआपा गोदानसिन भार्सननिफ्राय फैदों। सिगां CaloLens खौ आपडेट खालामदो।';

  @override
  String get backupWrongPassphrase =>
      'पासवर्डा गोरोन्थि, एबा फाइलखौ सोलायजाबाय।';

  @override
  String get backupDamaged => 'बेकआपा गाज्रि जाबाय। जेबो सोलायाखै।';

  @override
  String get summaries => 'सुंद’ बिबुं';

  @override
  String get aiSummaries => 'AI सुंद’ बिबुं';

  @override
  String get aiSummariesNote =>
      'नोंथाङा थि खालामनाय अनजिमानिफ्राय नोंथांनि AI सेवाया लिरो';

  @override
  String get summaryLanguage => 'सुंद’ बिबुंनि राव';

  @override
  String get foodISeeMost => 'आं बांसिन जानाय आदार';

  @override
  String get southIndian => 'खोला भारतारि';

  @override
  String get northIndian => 'साहा भारतारि';

  @override
  String get privacyAndNumbers => 'प्राइभेसि आरो अनजिमा';

  @override
  String get hideNumbers => 'अनजिमा एरखोमादो';

  @override
  String get hideNumbersNote => 'केलरि नुयै नोंथाङा जानायखौ लिरदो';

  @override
  String get keepPhotos => 'जानायनि फटो दोनदो';

  @override
  String get keepPhotosNote => 'बे फोनावल’। मोनफा फटोखौ नोंथाङा हुगारनो हायो।';

  @override
  String get barcodeLookup => 'पेकेट आदारखौ इन्टारनेटाव नागिरदो';

  @override
  String get barcodeLookupNote =>
      'बारकड अनजिमाखौ, एबा नोंथाङा नागिरनाय सोदोबखौ, Open Food Facts आव दैथायहरो';

  @override
  String get dataTitle => 'डाटा';

  @override
  String get aiActivity => 'AI नाव मा दैथायहरबाय';

  @override
  String get privacyIntro =>
      'बे फारिलाइया नोंथांनि फोनावनो थायो। फटो आरो रेकर्डिंखौ बेयाव दोना।';

  @override
  String get nothingSent => 'फारिलाइया लांदां।';

  @override
  String requests(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count आरज',
      one: '$count आरज',
    );
    return '$_temp0';
  }

  @override
  String get latestRequests => 'दासान्दि आरजफोर';

  @override
  String get failed => 'जायाखै';

  @override
  String get kindPhoto => 'जानायनि फटो';

  @override
  String get kindText => 'लिरनाय एबा बुंनाय सोदोब';

  @override
  String get kindDecide => 'जानायनि सोमोन्दै सोंथि';

  @override
  String get kindSummary => 'सुंद’ बिबुंनि थाखाय जानायनि अनजिमा';

  @override
  String get kindSpeech => 'गारां रेकर्डिं';

  @override
  String get kindVoice => 'फरायनानै खोनाहोनो सुंद’ बिबुं';

  @override
  String get kindEstimate => 'आदारनि मुं';

  @override
  String get deleteHistory => 'बे जारिमिनखौ हुगारदो';

  @override
  String get deleteHistoryBody =>
      'बेखौ हुगारब्लाबो AI सेवाया दोननो हानाय डाटाया हुगारजाया।';

  @override
  String get sourcesTitle => 'डाटा आरो लाइसेन्स';

  @override
  String get usdaBody =>
      'गोबां गुदि आदारफोरा आमेरिकानि आबाद बिफान (USDA) निफ्राय फैदों। बे डाटाया पाब्लिक डमेनाव दं (CC0)। USDA आ बे एपखौ बाहायनो बोसोन होआ।';

  @override
  String get recipesTitle => 'CaloLens नि रेसिपि';

  @override
  String get recipesBody =>
      'भारतारि आदारफोरखौ जोंनि गावनि रेसिपि, आरो USDA आरो इउ.के. नि डाटानि मुवाफोरनिफ्राय सानबाय। बेफोरा गिबि खसरा, दासिम रावबो गिलिरथि सुनानै नायबिजिराखै। नोंथांनि संनाया जोबोद गुबुन जानो हागौ, बांसिनै थावाव।';

  @override
  String get offBody =>
      'पेकेट आदारफोरा Open Food Facts आरो बेनि गावनि गोसोजों मावग्रा सुबुंफोरनिफ्राय फैयो, Open Database License (ODbL) नि सिङाव। बेफोरखौ गुबुन आदारनिफ्राय आलादा दोनो।';

  @override
  String get rangesTitle => 'केलरिनि सिमानि सोमोन्दै';

  @override
  String get rangesBody =>
      'जानाय नायबिजिरनाय समाव नोंथाङा नुनाय सिमाया आन्दाजल’, सुनानै मोननाय गोरोन्थि नङा: गिलिरथि सुनाय आदारनि थाखाय आन्दाजि 10%, न’नि जखानि थाखाय 20%, लिरनाय एबा बुंनाय बिबांनि थाखाय 25% आरो फटोनि थाखाय 35%।';

  @override
  String databaseVersion(String version) {
    return 'आदारनि डाटाबेस $version';
  }

  @override
  String get softwareLicences => 'सफ्टवेरनि लाइसेन्स';

  @override
  String get legalese => 'AGPL-3.0 लाइसेन्सनि सिङाव फ्री सफ्टवेर।';

  @override
  String get welcomeBody =>
      'भारतारि आरो गुबुन जानायनि केलरि, बे फोनाव एनक्रिप्ट खालामनाय। एकाउन्ट नाङा, CaloLens नि सार्भार गैया।';

  @override
  String get quickMatch => 'गोख्रै नागिरनाय';

  @override
  String get quickMatchBody =>
      'बे फोनावनो फटोनिफ्राय आदारनि मुं बुङो, AI सेवा गैयै आरो इन्टारनेट गैयै। गेबें आदार आरो बिबांखौ नोंथाङा सायख’यो।';

  @override
  String get quickMatchAskBody =>
      'फाइला Hugging Face निफ्राय फैयो आरो नोंथांनि फोनाव एसेबां जायगानो लायो। नोंथांनि डाटाया खम जायोब्ला Wi-Fi बाहायदो।';

  @override
  String get quickMatchFailed =>
      'डाउनलडा बन्द जाबाय। इन्टारनेट नायबिजिरदो, बेनि उनाव बन्द जानाय जायगानिफ्रायनो फिन जागायदो।';

  @override
  String quickMatchRemove(int mb) {
    return 'दिहुनदो ($mb MB)';
  }

  @override
  String get quickMatchUse => 'बे फोनावनो नागिरदो';

  @override
  String get quickMatchPick => 'बेयो बबे?';

  @override
  String get quickMatchBroken =>
      'बे फोनाव गोख्रै नागिरनाया मावाखै। बेनि सोलायै आदारखौ नागिरदो।';

  @override
  String get textSource =>
      'पुष्टि फारिलाइफोरखौ PaddlePaddle नि PP-OCRv6 जों फरायो, Apache 2.0 लाइसेन्सनि सिङाव। CaloLens आ बेखौ फोननि थाखाय सोलायबाय।';

  @override
  String get quickMatchSource =>
      'फटोनिफ्राय आदारनि मुं बुंनो Google नि SigLIP 2 खौ बाहायो। litert-community आ बेखौ फोननि थाखाय सोलायबाय, Apache 2.0 लाइसेन्सनि सिङाव।';

  @override
  String downloaded(int percent, int mb) {
    return '$mb MB नि $percent%';
  }

  @override
  String get startFailedTitle => 'नोंथांनि डायेरिया खेवजायाखै';

  @override
  String get startFailed =>
      'एपनि डाटा खेवनाय समाव मोनसे जेंना जाबाय। नोंथांनि डायेरिया सोलायाखै।';

  @override
  String get startKeyLost =>
      'नोंथांनि डायेरिखौ खेवग्रा साबिया गैया एबा गोरोबा। फोनखौ बन्द खालामनानै फिन सालु खालामोब्ला माब्लाबा मावो। नोंथांनि डायेरि फाइला सोलायाखै।';

  @override
  String get startOver => 'गोदान डायेरि जागायदो';

  @override
  String get startOverTitle => 'गोदान डायेरि जागायनो?';

  @override
  String get startOverBody =>
      'गोजाम डायेरिखौ हुगारा, आलादा दोनो, नाथाय एपा बेखौ फरायनो हालिया। नोंथांहा बेकआप फाइल थायोब्ला, बेखौ गोदान डायेरियाव लाबोफिननो हागोन।';

  @override
  String get addAgain => 'फिन दाजाबदो';

  @override
  String addedMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count आदार दाजाबबाय',
      one: '$count आदार दाजाबबाय',
    );
    return '$_temp0';
  }

  @override
  String addTo(String slot) {
    return '$slot सिङाव दाजाबदो';
  }

  @override
  String chosen(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count आदार',
      one: '$count आदार',
    );
    return '$_temp0';
  }

  @override
  String lessOf(String food) {
    return '$food खमायदो';
  }

  @override
  String moreOf(String food) {
    return '$food बांहोदो';
  }

  @override
  String quickAdd(String food) {
    return '$food दाजाबदो';
  }

  @override
  String quickRemove(String food) {
    return '$food दिहुनदो';
  }

  @override
  String get chooseDay => 'सान सायख’दो';

  @override
  String dayLogged(String day) {
    return '$day, लिरनाय दं';
  }

  @override
  String get setGoalNote => 'मोनफा सानखौ थांखिजों रुजुनानै नायदो';

  @override
  String get tryExample => 'बेफोरनि मोनसे नाजादो';

  @override
  String get example1 => '2 इडलि आरो साम्बार';

  @override
  String get example2 => 'दालि आरो 2 रुटि';

  @override
  String get example3 => '1 थोरसि चिकेन बिरियानि';

  @override
  String get log => 'लिरदो';

  @override
  String ofGrams(String grams) {
    return 'गासै $grams g';
  }

  @override
  String get eatenToday => 'kcal दिनै जाबाय';

  @override
  String get eatenThen => 'kcal जाबाय';

  @override
  String kcalLeft(String kcal) {
    return '$kcal kcal बाकि दं';
  }

  @override
  String kcalOver(String kcal) {
    return '$kcal kcal बांसिन जाबाय';
  }

  @override
  String goalOf(String kcal) {
    return 'थांखि $kcal';
  }

  @override
  String get offlineChoice => 'बे फोनावल’';

  @override
  String get offlineChoiceNote =>
      'जेबो दैथायहरजाया। लिरदो, नागिरदो एबा स्केन खालामदो';

  @override
  String get aiOff => 'AI बन्द दं';

  @override
  String nowInUse(String provider) {
    return '$provider सेवाखौ बाहायगासिनो दं';
  }

  @override
  String whatItGets(String provider) {
    return '$provider सेवाया मा मोनो';
  }

  @override
  String get whatServerGets => 'नोंथांनि सार्भारा मा मोनो';

  @override
  String get yourKey => 'नोंथांनि साबि';

  @override
  String get yourServer => 'नोंथांनि सार्भार';

  @override
  String get paste => 'पेस्ट खालामदो';

  @override
  String get nothingToPaste =>
      'पेस्ट खालामनो जेबो गैया। सिगां नोंथांनि साबिखौ कपि खालामदो।';

  @override
  String get showKey => 'साबि दिन्थिदो';

  @override
  String get hideKey => 'साबि एरखोमादो';

  @override
  String get modelName => 'मडेलनि मुं';

  @override
  String get modelNameHelp =>
      'नोंथांनि सार्भारनि फारिलाइनिफ्राय सायख’नो थाखाय लांदां दोनदो';

  @override
  String get checkAndSave => 'नायबिजिरनानै सेभ खालामदो';

  @override
  String get tickBoth => 'सिगाङाव थांनो मोननैबो बाकसाव टिक होदो';

  @override
  String get startDiary => 'आंनि डायेरि जागायदो';

  @override
  String get quickMatchOffer => 'फटोनिफ्राय आदार, इन्टारनेट गैयै';

  @override
  String get quickMatchOn => 'थियारि, इन्टारनेट गैयै मावो';

  @override
  String get quickMatchStopped => 'जोबाखै';

  @override
  String downloadSize(int mb) {
    return '$mb MB डाउनलड खालामदो';
  }

  @override
  String get continueDownload => 'डाउनलड फिन जागायदो';

  @override
  String get quickMatchRemoveTitle => 'गोख्रै नागिरनायखौ दिहुननो?';

  @override
  String quickMatchRemoveBody(int mb) {
    return 'बेखौ फिन बाहायनो थाखाय $mb MB फिन डाउनलड खालामनांगोन।';
  }

  @override
  String get whatDidYouEat => 'नोंथाङा मा जाबाय?';

  @override
  String get typeHint => 'एबा लिरदो, बिदिन्थि 3 द’सा आरो चाटनि';

  @override
  String get speakReady => 'नारसिननानै बुंदो';

  @override
  String get speakReadyNote => 'नोंथाङा मा जाबाय, नोंथांनि रावजों बुंदो';

  @override
  String secondsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count सेकेण्ड बाकि दं',
      one: '$count सेकेण्ड बाकि दं',
    );
    return '$_temp0';
  }

  @override
  String get writingDown => 'लिरगासिनो दं';

  @override
  String get speakInstead => 'बेनि सोलायै बुंदो';

  @override
  String get speakSetUp => 'नोंथांनि जानायखौ बुंदो';

  @override
  String get speakAgain => 'फिन बुंदो';

  @override
  String get noMicrophone => 'माइका बन्द दं';

  @override
  String get photoTipTitle => 'गासै थोरसिखौ फटोआव नुहोदो';

  @override
  String get photoLoading => 'थियारि खालामगासिनो दं';

  @override
  String get otherPhoto => 'गुबुन फटो सायख’दो';

  @override
  String get newPhoto => 'गोदान फटो लादो';

  @override
  String get photoReaders => 'नोंथांनि फटोखौ सोर फरायगोन?';

  @override
  String get photoAi => 'AI सेवा';

  @override
  String get photoAiNote =>
      'गासै आदार आरो बेनि बिबांखौ नागिरना दिहुनो। नोंथांनि गावनि साबि नांगौ।';

  @override
  String get searchTheFood => 'आदार नागिरदो';

  @override
  String get noneOfThese => 'बेफोर नङा? नागिरदो';

  @override
  String get noFoodTitle => 'आदार मोनाखै';

  @override
  String get cameraClosed => 'केमेराया खेवजायाखै';

  @override
  String get lookingUp => 'नागिरगासिनो दं';

  @override
  String get chooseAmount => 'बिबां सायख’दो';

  @override
  String get cameraStarting => 'केमेराखौ सालु खालामगासिनो दं';

  @override
  String get scannerDenied =>
      'CaloLens नो केमेरा बाहायनो गनायथि गैया। फोननि सेटिङाव गनायथि होदो, एबा अनजिमाखौ लिरदो।';

  @override
  String get scannerFailed => 'फिन नाजादो, एबा अनजिमाखौ लिरदो।';

  @override
  String get lightOn => 'लाइट सालु खालामदो';

  @override
  String get lightOff => 'लाइट बन्द खालामदो';

  @override
  String get barcodeDigits => '8 निफ्राय 14 सिम अनजिमा';

  @override
  String get barcodeOffTitle => 'इन्टारनेटाव नागिरनाया बन्द दं';

  @override
  String get barcodeTurnOn => 'सालु खालामनानै नागिरदो';

  @override
  String get failedKey => 'साबिया मावा';

  @override
  String get failedCredit => 'क्रेडिट जोबबाय';

  @override
  String get failedBusy => 'जोबोद गोबां आरज';

  @override
  String get failedModel => 'मिथियि मडेल';

  @override
  String get failedNetwork => 'इन्टारनेट गैया';

  @override
  String get failedSlow => 'जोबोद गोबां सम लाबाय';

  @override
  String get failedSpeech => 'जेबो सोदोब खोनायाखै';

  @override
  String get failedOther => 'बेयो जायाखै';

  @override
  String quickMatchNote(int mb) {
    return 'बे फोनावनो आदारनि मुं बुङो, AI एबा इन्टारनेट गैयै। $mb MB।';
  }

  @override
  String get quickMatchLooking => 'बे फोनाव नागिरगासिनो दं';

  @override
  String get kcalInMeal => 'kcal बे जानायाव';

  @override
  String foodsInMeal(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'आदार बे जानायाव',
      one: 'आदार बे जानायाव',
    );
    return '$_temp0';
  }

  @override
  String get foods => 'आदारफोर';

  @override
  String get mealNotSaved => 'जानाय सेभ जायाखै';

  @override
  String get changesNotSaved => 'सोलायनाया सेभ जायाखै';

  @override
  String get saveFailed => 'जानाया सेभ जायाखै। फिन नाजादो।';

  @override
  String fatNote(String level) {
    return 'थाव एबा घिउ: $level';
  }

  @override
  String ourGuess(String amount) {
    return 'जोंनि आन्दाज: $amount';
  }

  @override
  String get otherAmount => 'गुबुन';

  @override
  String get noFoodsLeft => 'बे जानाया लांदां। सेभ खालामनो थाखाय आदार दाजाबदो।';

  @override
  String get searchFood => 'बेखौ नागिरदो';

  @override
  String kcalFrom(String foods) {
    return 'kcal: $foods';
  }

  @override
  String leftToday(String kcal) {
    return 'दिनै $kcal kcal बाकि दं';
  }

  @override
  String noSummary(String reason) {
    return 'बेखेब सुंद’ बिबुं गैया। $reason';
  }

  @override
  String get stopReading => 'फरायनाय बन्द खालामदो';

  @override
  String get kcalUnit => 'kcal';

  @override
  String get searchAnyLanguage => 'जायखिजाया आदार, जायखिजाया राव';

  @override
  String get searchAnyLanguageBody =>
      'नागिरनाया इन्टारनेट गैयैबो मावो। मोनसे नाजादो:';

  @override
  String get tryEnglish => 'idli';

  @override
  String get tryMalayalam => 'ചോറ്';

  @override
  String get tryHindi => 'दाल';

  @override
  String get noResultsBody =>
      'खम हांखोजों एबा गुबुन बानानजों नाजादो। एबा खेबसे दाजाबदो, फैगौ खेबाव बेयावनो मोनगोन।';

  @override
  String get dishesNote =>
      'संनाय आदारफोरा जोंनि गावनि रेसिपिनिफ्राय, बेफोरा दासिम खसरा। गुदि आदारफोरा USDA आरो इउ.के. निफ्राय फैदों।';

  @override
  String get tagYours => 'नोंथांनि';

  @override
  String editNamed(String food) {
    return '$food सुजुदो';
  }

  @override
  String get chosenFoods => 'सायख’नाय आदार';

  @override
  String get showChosen => 'सायख’नाय आदारफोरखौ दिन्थिदो';

  @override
  String takenOut(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count आदार दिहुनबाय',
      one: '$count आदार दिहुनबाय',
    );
    return '$_temp0';
  }

  @override
  String get newFood => 'गोदान आदार';

  @override
  String get saveFood => 'आदार सेभ खालामदो';

  @override
  String get foodDeleted => 'आदारखौ हुगारबाय। लिरनाय जानायफोरा थायो।';

  @override
  String get nameNeeded => 'आदारनि मुं होदो।';

  @override
  String get kcalNeeded => 'kcal लिरदो।';

  @override
  String get energyIn => 'बेसेबां केलरि';

  @override
  String get hundredGrams => '100 g';

  @override
  String oneOf(String unit) {
    return '1 $unit';
  }

  @override
  String oneWeighs(String unit) {
    return '1 $unit आदारनि गिलिरथि';
  }

  @override
  String get usualWeight =>
      'बेयो सरासनस्रा गिलिरथि। नोंथांनिया गुबुन जायोब्ला सोलायदो।';

  @override
  String get energyWorkedOut => 'प्रोटिन, कार्ब आरो फेटनिफ्राय साननाय';

  @override
  String kcalTooHigh(String grams, String max) {
    return '$grams g आदाराव $max kcal निख्रुइ बांसिन थानो हाया।';
  }

  @override
  String isForOne(String unit) {
    return 'बेयो 1 $unit आदारनि थाखाय';
  }

  @override
  String get macros => 'प्रोटिन, कार्ब आरो फेट';

  @override
  String get optional => 'लुबैयोब्ला';

  @override
  String macrosAddUp(String kcal, String typed) {
    return 'बेफोरा गासै आन्दाजि $kcal kcal जायो, $typed नङा।';
  }

  @override
  String useKcal(String kcal) {
    return '$kcal kcal बाहायदो';
  }

  @override
  String get brandAndMeasure => 'ब्रेन्ड आरो जखा';

  @override
  String get brand => 'ब्रेन्ड';

  @override
  String get trendsAverage => 'kcal गड़ै सानसेयाव';

  @override
  String get trendsTodayOnly => 'kcal दिनै दासिम';

  @override
  String trendsOneDay(String day) {
    return 'kcal $day सानाव';
  }

  @override
  String nearGoal(String goal) {
    return 'नोंथांनि थांखिनि खाथियाव। थांखि $goal।';
  }

  @override
  String underGoal(String kcal, String goal) {
    return 'नोंथांनि थांखिनिख्रुइ $kcal kcal खम। थांखि $goal।';
  }

  @override
  String overGoal(String kcal, String goal) {
    return 'नोंथांनि थांखिनिख्रुइ $kcal kcal बांसिन। थांखि $goal।';
  }

  @override
  String betweenDays(String low, String high) {
    return '$low निफ्राय $high kcal सिम, सान बादियै गुबुन गुबुन।';
  }

  @override
  String get averageSoon => 'गिबि आबुं साननि उनाव नोंथांनि गड़खौ नुनो मोनगोन।';

  @override
  String fromFullDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count आबुं साननिफ्राय।',
      one: '$count आबुं साननिफ्राय।',
    );
    return '$_temp0';
  }

  @override
  String get todayLater => 'दिनैया जोबनायनि उनाव हिसाबाव हाबगोन।';

  @override
  String factsSoon(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'मा गुबुन जायो नायनो थाखाय आरो $count सान लिरदो।',
      one: 'मा गुबुन जायो नायनो थाखाय आरो $count सान लिरदो।',
    );
    return '$_temp0';
  }

  @override
  String factTarget(int hit, int days) {
    return '$days साननि $hit साना थांखियाव';
  }

  @override
  String factTargetNote(String goal) {
    return 'थांखि $goal, 10% सिम फाराग';
  }

  @override
  String factMore(String kcal) {
    return 'सानसेयाव $kcal kcal बांसिन';
  }

  @override
  String factLess(String kcal) {
    return 'सानसेयाव $kcal kcal खम';
  }

  @override
  String factThanBefore(int count) {
    return 'सिगांनि $count साननिख्रुइ';
  }

  @override
  String get factSame => 'आन्दाजि एखे केलरि';

  @override
  String factAsBefore(int count) {
    return 'सिगांनि $count सान बायदि';
  }

  @override
  String factWeekendMore(String kcal) {
    return 'सनिबार-रबिबाराव $kcal kcal बांसिन';
  }

  @override
  String factWeekendLess(String kcal) {
    return 'सनिबार-रबिबाराव $kcal kcal खम';
  }

  @override
  String get factWeekendNote => 'गुबुन साननिख्रुइ';

  @override
  String factHighest(String day) {
    return 'साबसिन बांसिन: $day';
  }

  @override
  String get factHighestToday => 'दिनै साबसिन बांसिन';

  @override
  String factProtein(String grams) {
    return 'सानसेयाव प्रोटिन $grams g';
  }

  @override
  String factProteinShort(String grams) {
    return '$grams g खम';
  }

  @override
  String get factProteinNear => 'नोंथांनि थांखिनि खाथियाव';

  @override
  String get factProteinReached => 'थांखि मोनबाय';

  @override
  String get touchBar => 'सानखौ नायनो थाखाय बारखौ दांदो';

  @override
  String get notLogged => 'लिराखै';

  @override
  String get todaySoFar => 'दिनै दासिम';

  @override
  String get goalWord => 'थांखि';

  @override
  String get averageWord => 'गड़';

  @override
  String openDay(String day) {
    return '$day खेवदो';
  }

  @override
  String barsWords(int days, String said, int empty) {
    String _temp0 = intl.Intl.pluralLogic(
      empty,
      locale: localeName,
      other: '$empty सानाव जेबो लिरनाय गैया।',
      one: '$empty सानाव जेबो लिरनाय गैया।',
      zero: 'गासै सानावनो लिरनाय दं।',
    );
    return '$days साननि बार सार्ट। $said। $_temp0';
  }

  @override
  String get averageDay => 'गड़ै सानसे';

  @override
  String get macroShare =>
      'मोनफा कार्डा नोंथांनि केलरिनि बेसेबां बाहागो होयो, एसेबांनो बुंफबो।';

  @override
  String daysWithMeals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'सान जानाय लिरनाय',
      one: 'सान जानाय लिरनाय',
    );
    return '$_temp0';
  }

  @override
  String ofLastDays(int count) {
    return 'थांनाय $count साननि गेजेराव।';
  }

  @override
  String factInARow(int count) {
    return 'फारियै $count सान लिरबाय';
  }

  @override
  String get upToToday => 'दिनै सिम';

  @override
  String get upToYesterday => 'मैया सिम';

  @override
  String factMost(String meal) {
    return 'साबसिन बांसिन लिरनाय: $meal';
  }

  @override
  String onDays(int count) {
    return '$count सानाव';
  }

  @override
  String mealCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count जानाय',
      one: '$count जानाय',
    );
    return '$_temp0';
  }

  @override
  String get trendsEmptyTitle => 'नोंथांनि हप्थाखौ नायदो';

  @override
  String get lookBack => 'आरोबाव सिगांनि सान नायदो, एबा जानाय लिरदो।';

  @override
  String get highestWord => 'साबसिन बांसिन सान';

  @override
  String get logMeal => 'जानाय लिरदो';

  @override
  String nothingInDays(int count) {
    return 'थांनाय $count सानाव जेबो गैया';
  }

  @override
  String showDays(int count) {
    return '$count सान दिन्थिदो';
  }

  @override
  String get trendsFailed =>
      'नोंथांनि सानफोरा लोड जायाखै। नोंथांनि डायेरिया सोलायाखै।';

  @override
  String get weightFailed => 'नोंथांनि गिलिरथिया लोड जायाखै।';

  @override
  String get weightFirst => 'नोंथांनि गिलिरथि दाजाबदो';

  @override
  String get weightFirstNote => 'समजों लोगोसे बेयो माबोरै सोलायो नायदो';

  @override
  String weightLess(String weight, String day) {
    return '$day साननिख्रुइ $weight खम';
  }

  @override
  String weightMore(String weight, String day) {
    return '$day साननिख्रुइ $weight बांसिन';
  }

  @override
  String weightSame(String day) {
    return 'आन्दाजि $day सान बायदि एखे';
  }

  @override
  String get weightNow => 'दिनैनि गिलिरथि';

  @override
  String get weightChangeToday => 'दिनैनि गिलिरथि सोलायदो';

  @override
  String get weightSaved => 'गिलिरथि सेभ जाबाय';

  @override
  String get weightDeleted => 'गिलिरथिखौ हुगारबाय';

  @override
  String weightDelete(String day) {
    return '$day साननि गिलिरथिखौ हुगारदो';
  }

  @override
  String weightWords(int count, String low, String high) {
    return 'नोंथांनि गिलिरथिनि लाइन सार्ट। $count लिरनाय दं, $low निफ्राय $high सिम।';
  }

  @override
  String get goalNotSet => 'दासिम थि खालामाखै';

  @override
  String get goalIs => 'आंनि साननि थांखि, kcal';

  @override
  String get goalExample => 'मोनसे बिदिन्थि, सानसेयाव kcal';

  @override
  String get goalExampleNote =>
      'गाहायाव नोंथांनि बैसो, गोजौथि आरो गिलिरथि लिरदो।';

  @override
  String get goalExampleOwn => 'नोंथाङा बाहायनो लुबैनाय अनजिमाखौ लिरदो।';

  @override
  String get goalOwnNote => 'बे अनजिमाखौ नोंथाङा गावनो सायख’बाय।';

  @override
  String get goalSplit =>
      'बेलेन्स थानाय सान: केलरिनि 20% प्रोटिननिफ्राय, 50% कार्बनिफ्राय, 30% फेटनिफ्राय।';

  @override
  String get forAdults => 'बे साननाया गेदेर मानसिनि थाखाय';

  @override
  String get aboutMe => 'आंनि सोमोन्दै';

  @override
  String get unitYears => 'बोसोर';

  @override
  String get unitKcal => 'सानसेयाव kcal';

  @override
  String unitHeight(String feet, String inches) {
    return 'cm ($feet ft $inches in)';
  }

  @override
  String get typeYours => 'नोंथांनिखौ बेयाव लिरदो।';

  @override
  String typeBetween(String min, String max) {
    return '$min निफ्राय $max सिम अनजिमा लिरदो।';
  }

  @override
  String get aimLose => 'खमायनो';

  @override
  String get aimKeep => 'एखे दोननो';

  @override
  String get aimGain => 'बांहोनो';

  @override
  String goalSaved(String kcal) {
    return 'नोंथांनि थांखिया सानसेयाव $kcal kcal';
  }

  @override
  String get removeGoal => 'थांखि दिहुनदो';

  @override
  String get goalRemoved => 'थांखिखौ दिहुनबाय';

  @override
  String get backupNote => 'डायेरिखौ फाइलाव सेभ खालामदो, एबा लाबोफिनदो';

  @override
  String get backupSave => 'सेभ खालामदो';

  @override
  String get backupRestore => 'लाबोफिनदो';

  @override
  String get backupHolds => 'फाइलाव दं';

  @override
  String get backupHoldsList => 'डायेरि आरो आदार\nथांखि आरो गिलिरथि\nसेटिं';

  @override
  String get backupLeavesOut => 'फाइलाव गैया';

  @override
  String get backupLeavesOutList => 'API साबि\nAI जारिमिन';

  @override
  String get restoreIntro =>
      'बेकआपखौ नोंथांनि डायेरियाव दाजाबो। जेबो हुगारजाया।';

  @override
  String get restoreAdds => 'दाजाबो';

  @override
  String get restoreAddsList => 'जानाय आरो आदार\nथांखि आरो गिलिरथि';

  @override
  String get restoreKeeps => 'एखे दोनो';

  @override
  String get restoreKeepsList =>
      'नोंथांनि गोदानसिन जानाय\nनोंथांनि API साबि\nनोंथांनि फटो';

  @override
  String get chooseBackup => 'फाइल सायख’दो';

  @override
  String get chooseOtherBackup => 'गुबुन फाइल सायख’नो नारसिनदो';

  @override
  String get passphraseRepeat =>
      'बेखौ फिन खेबसे लिरदो, एबा नायबिजिरनो थाखाय मेगनखौ नारसिनदो।';

  @override
  String passphraseHint(int count) {
    return '$count एबा बांसिन हांखो। मोनसे गुसुं बाथ्राया मोजां जायो।';
  }

  @override
  String passphraseLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'आरो $count हांखो',
      one: 'आरो $count हांखो',
    );
    return '$_temp0';
  }

  @override
  String get passphraseGood => 'थोजासे लाउ जाबाय। लाउसिन जायोब्ला रैखाथिसिन।';

  @override
  String get backupLocking => 'लक खालामगासिनो दं';

  @override
  String get backupOpening => 'खेवगासिनो दं';

  @override
  String get backupIs => 'नोंथांनि बेकआपा';

  @override
  String get backupSavedWord => 'सेभ जाबाय';

  @override
  String backupSavedNote(String file) {
    return '$file\nफाइल आरो बेनि पासवर्डखौ मोननै रैखाथि जायगायाव दोनदो।';
  }

  @override
  String mealsRestored(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'जानाय लाबोफिनबाय',
      one: 'जानाय लाबोफिनबाय',
    );
    return '$_temp0';
  }

  @override
  String get backupNothingNew =>
      'बे बेकआपनि गासै जानाय आरो आदारा नोंथांनि डायेरियाव सिगाङावनो दंमोन।';

  @override
  String backupUpToDate(int foods) {
    String _temp0 = intl.Intl.pluralLogic(
      foods,
      locale: localeName,
      other: ', नोंथांनि गावनि $foods आदारजों',
      one: ', नोंथांनि गावनि $foods आदारजों',
      zero: '',
    );
    return 'नोंथांनि डायेरिया आपडेट जानानै दं$_temp0।';
  }

  @override
  String get aiSummariesOffline => 'सोर लिरगोन बेखौ सायख’ब्ला जागायो';

  @override
  String get foodISeeMostNote => 'नागिरनाय समाव बे आदारफोरखौ सिगां दिन्थियो।';

  @override
  String get aiActivityNote => 'गासै आरज, आरो Sarvam AI नि थाखाय आन्दाजि खरसा';

  @override
  String get requestsSoFar => 'AI आरज बे फारिलाइयाव';

  @override
  String get costSoFar => 'बे आरजफोरनि आन्दाजि खरसा';

  @override
  String rupees(String amount) {
    return '₹$amount';
  }

  @override
  String get costNote =>
      'Sarvam निल’, खाजोना गैयै, डिसेम्बर 2026 नि बेसेनजों। थार खरसाखौ नोंथांनि Sarvam एकाउन्टा दिन्थियो।';

  @override
  String get showOlder => 'गोजाम आरजफोरखौ दिन्थिदो';

  @override
  String get historyDeleted => 'जारिमिनखौ हुगारबाय';

  @override
  String get historyFailed => 'फारिलाइखौ फरायनो हायाखै।';

  @override
  String get sourcesIntro =>
      'अनजिमाफोरा बबेनिफ्राय फैयो, आरो बेफोर बेसेबां थार।';

  @override
  String get barcodeFoundNote => 'मोनबाय। बिबां सायख’नो नारसिनदो।';

  @override
  String goalMacros(String protein, String carbs, String fat) {
    return 'प्रोटिन $protein g, कार्ब $carbs g, फेट $fat g';
  }

  @override
  String quickMatchAskTitle(int mb) {
    return '$mb MB डाउनलड खालामनो?';
  }

  @override
  String get download => 'डाउनलड खालामदो';

  @override
  String get openingDiary => 'नोंथांनि डायेरिखौ खेवगासिनो दं';

  @override
  String get startFailedAgain =>
      'फोनखौ बन्द खालामनानै फिन सालु खालामदो, बेनि उनाव फिन नाजादो। नोंथांनि डायेरि फाइला सोलायाखै।';

  @override
  String get foodGone => 'बे आदारा नोंथांनि फोनाव गैलिया।';

  @override
  String get goBack => 'थांफिनदो';

  @override
  String get checkServerAndUse => 'सार्भार नायबिजिरनानै बाहायदो';

  @override
  String get checkingServer => 'सार्भार नायबिजिरगासिनो दं';

  @override
  String get serverKeyStored =>
      'नोंथांनि सार्भारा साबि बियोब्लाल’। बे फोननि रैखाथि जायगायाव थायो।';

  @override
  String get removeServer => 'बे सार्भारखौ दिहुनदो';

  @override
  String get serverRemoved => 'सार्भारखौ बे फोननिफ्राय दिहुनबाय';

  @override
  String get adultConfirmed => 'नोंथांनि बैसोआ 18 एबा बांसिन';

  @override
  String consented(String provider) {
    return 'बे डाटाखौ $provider सेवानाव दैथायहरनो नोंथाङा गनायथि होबाय';
  }

  @override
  String get quickMatchDamaged =>
      'फाइला गाज्रि जानानै फैबाय। फिन डाउनलड खालामदो।';

  @override
  String quickMatchFull(int mb) {
    return 'बे फोनाव जायगाया जोबोद खम। $mb MB जायगा लांदां खालामदो, बेनि उनाव फिन जागायदो।';
  }

  @override
  String get cancelDownload => 'डाउनलड नागारदो';

  @override
  String get restoreKeepsSettings => 'नोंथांनि सेटिं';

  @override
  String get goalNotSaved => 'थांखिया सेभ जायाखै';

  @override
  String goalSavedWeight(String kcal, String weight) {
    return 'नोंथांनि थांखिया सानसेयाव $kcal kcal। गिलिरथि सेभ जाबाय: $weight।';
  }

  @override
  String get todayWord => 'दिनै';

  @override
  String barsOnly(String day) {
    return '$day सानखौल’ लिरनाय दं';
  }

  @override
  String barsOneFull(String day) {
    return 'मोनसेल’ आबुं सान: $day';
  }

  @override
  String barsEnds(String high, String low) {
    return 'साबसिन बांसिन $high, साबसिन खम $low';
  }

  @override
  String get barsSame => 'गासै आबुं सानाव एखे';

  @override
  String barsMeals(int low, int high) {
    return 'सानसेयाव $low निफ्राय $high जानाय';
  }

  @override
  String barsMealsSame(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count जानाय',
      one: '$count जानाय',
    );
    return 'सानसेयाव $_temp0';
  }

  @override
  String get weightAboveZero => '0 g निख्रुइ बांसिन गिलिरथि लिरदो।';

  @override
  String get foodNotSaved => 'आदारा सेभ जायाखै';

  @override
  String get searching => 'नागिरगासिनो दं';

  @override
  String foodsFound(int count, String query) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count आदार',
      one: '$count आदार',
    );
    return '“$query” थाखाय $_temp0';
  }

  @override
  String saveMealOpen(int count) {
    return 'जानाय सेभ खालामदो, $count आदार नायबिजिरनो दं';
  }

  @override
  String get deleteMeal => 'जानाय हुगारदो';

  @override
  String get savedMealEmpty =>
      'बे जानाया लांदां। आदार दाजाबदो एबा बेखौ हुगारदो।';

  @override
  String get whichMeal => 'बेयो बबे जानाय?';

  @override
  String get micFailedTitle => 'माइका सालु जायाखै';

  @override
  String get micStarting => 'एसे नेदो';

  @override
  String get micStartingNote => 'माइकखौ सालु खालामगासिनो दं';

  @override
  String get recordingLost =>
      'रेकर्डिंखौ बाहायनो हायाखै। फिन नाजादो, एबा नोंथांनि जानायखौ लिरदो।';

  @override
  String get speakMore => 'बुंनानै दाजाबदो';

  @override
  String get openPhoneSettings => 'फोननि सेटिं खेवदो';

  @override
  String get noCamera => 'केमेराया बन्द दं';

  @override
  String get cameraDenied =>
      'CaloLens नो केमेरा बाहायनो गनायथि गैया। फोननि सेटिङाव गनायथि होदो, एबा गेलारिनिफ्राय फटो सायख’दो।';

  @override
  String get galleryClosed => 'गेलारिया खेवजायाखै';

  @override
  String get galleryFailed => 'फिन नाजादो, एबा फटो लादो।';

  @override
  String get photoStays => 'बे फोनावनो फरायो। जेबो दैथायहरजाया।';

  @override
  String get appFailed => 'एपाव मोनसे जेंना जाबाय। फिन नाजादो।';

  @override
  String photoAsk(String provider) {
    return 'बेनि सोलायै $provider सेवाखौ सोंदो';
  }

  @override
  String dayEmpty(String day) {
    return '$day, जेबो लिरनाय गैया';
  }

  @override
  String dayKcal(String day, String kcal) {
    return '$day, $kcal kcal';
  }

  @override
  String dayKcalOf(String day, String kcal, String goal) {
    return '$day, $goal kcal नि $kcal kcal';
  }

  @override
  String get whatDidYouEatYesterday => 'नोंथाङा मैया मा जादोंमोन?';

  @override
  String whatDidYouEatOn(String day) {
    return 'नोंथाङा $day सानाव मा जादोंमोन?';
  }

  @override
  String foodChanged(String food) {
    return '$food सोलायबाय';
  }

  @override
  String triedTimes(int count) {
    return '$count खेब नाजाबाय।';
  }

  @override
  String get serverNeedsKey => 'नोंथांनि सार्भारा साबि बियो। बेयाव लिरदो।';

  @override
  String get noServerHere =>
      'बे थिखनायाव AI सेवा गैया। थिखनाया गोबां समाव /v1 जों जोबो।';

  @override
  String setupNotSaved(String provider) {
    return '$provider सेवाया मावो, नाथाय बे फोना नोंथांनि सेटिंखौ सेभ खालामनो हायाखै। फिन नाजादो।';
  }

  @override
  String get aiNotOpened => 'नोंथांनि AI सेटिङा खेवजायाखै।';

  @override
  String get keyNotRemoved => 'साबिखौ दिहुनाखै।';

  @override
  String get serverNotRemoved => 'सार्भारखौ दिहुनाखै।';

  @override
  String get setupNotRestored => 'लाबोफिनाखै। फिन सेटिं खालामदो।';

  @override
  String get backupSaveFailed =>
      'बेकआपा सेभ जायाखै। फिन नाजादो, एबा गुबुन जायगा सायख’दो।';

  @override
  String get backupReadFailed => 'फाइलखौ फरायनो हायाखै। बेखौ फिन सायख’दो।';

  @override
  String get backupRestoreFailed =>
      'बेकआपखौ लाबोफिनाखै। जेबो सोलायाखै। फिन नाजादो।';

  @override
  String get backupSaved => 'बेकआपा सेभ जाबाय';

  @override
  String get backupNotSaved => 'बेकआपा सेभ जायाखै';

  @override
  String get backupRestored => 'बेकआपखौ लाबोफिनबाय';

  @override
  String get backupNotRestored => 'बेकआपखौ लाबोफिनाखै';

  @override
  String get openAgain => 'खेवदो';

  @override
  String get shortcutsFailed =>
      'नोंथांनि मोजां मोननाय आरो दासान्दि जानाय आदारफोरा लोड जायाखै।';

  @override
  String foodsNotAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count आदार दाजाबाखै',
      one: '$count आदार दाजाबाखै',
    );
    return '$_temp0';
  }

  @override
  String get checkEstimate => 'आन्दाज नायबिजिरदो';

  @override
  String withProtein(String protein) {
    return 'प्रोटिन $protein g';
  }

  @override
  String get mealChanged => 'जानायखौ सोलायबाय';

  @override
  String get micLeftTitle => 'रेकर्डिङा बन्द जाबाय';

  @override
  String get micLeft =>
      'नोंथां एपनिफ्राय ओंखारोब्ला एबा स्क्रिना बन्द जायोब्ला रेकर्डिङा जोबो। जेबो दैथायहराखै।';

  @override
  String get setupLeft => 'सेटिङा सेभ जायाखै';

  @override
  String get photosTitle => 'जानायनि फटो';

  @override
  String get photosNote => 'नोंथाङा फटो लानाय गासै जानाय';

  @override
  String get photosEmpty => 'दासिम फटो गैया';

  @override
  String get photosEmptyBody =>
      'फटोजों जानाय लिरदो, बेनि उनाव बेयाव फिन नायनो हागोन।';

  @override
  String get photosOff => 'फटोखौ दोना';

  @override
  String get photosOffBody =>
      'बेखौ सालु खालामदो, अब्ला नोंथाङा लिरनाय मोनफा जानायनि फटोआ बे फोनावनो थागोन।';

  @override
  String get photosFailed => 'नोंथांनि फटोखौ फरायनो हायाखै।';

  @override
  String get photosWhere =>
      'नोंथांनि फटोफोरा बे फोनावल’ दं। बेकआपा बेफोरखौबो लानो हायो।';

  @override
  String get photosDeleteAll => 'गासै फटो हुगारदो';

  @override
  String get photosDeleteAllTitle => 'जानायनि गासै फटोखौ हुगारनो?';

  @override
  String get photosDeleteAllBody =>
      'नोंथांनि जानाय आरो बेनि केलरिया थागोन। फटोफोरखौ लाबोफिननो हाया।';

  @override
  String get photosDeleted => 'गासै फटोखौ हुगारबाय';

  @override
  String get photosNotDeleted => 'फटोफोरखौ हुगाराखै। फिन नाजादो।';

  @override
  String get photoDelete => 'फटो हुगारदो';

  @override
  String get photoDeleted => 'फटोखौ हुगारबाय';

  @override
  String get photoNotDeleted => 'फटोखौ हुगाराखै। फिन नाजादो।';

  @override
  String get photoKept => 'फटो सेभ जाबाय';

  @override
  String get photoKeptNote => 'जानायनि गासै फटोखौ नायदो';

  @override
  String get photoOpen => 'नोंथांनि जानायनि फटो, खेवदो';

  @override
  String photoOf(int n, int count) {
    return 'फटो $n, गासै $count';
  }

  @override
  String get engineTitle => 'इन्जिन';

  @override
  String get engineQuestion => 'सोर मा मावो?';

  @override
  String get engineIntro =>
      'CaloLens हा गावनि सार्भार एबा गावनि AI गैया। नोंथाङा सायख’नाय AI सेवाफोरजों नोंथांनि एकाउन्टाव बेयो मावो, आरो मोनफा खामानिखौ गुबुन गुबुन सेवानाव होनो हायो।';

  @override
  String get readAgain => 'फरायनानै गनायथि होदो';

  @override
  String get setupTitle => 'नोंथांनि साबिनि थाखाय बोसोन';

  @override
  String get setupBest => 'साबसिन मोजां';

  @override
  String get setupLow => 'साबसिन खम बेसेन';

  @override
  String get setupOne => 'मोनसेल’ कम्पानि';

  @override
  String get setupOneNote => 'गासैबो नोंथाङा सायख’नाय मोनसेनाव थाङो';

  @override
  String setupOnly(String provider) {
    return '$provider सेवाल’';
  }

  @override
  String get setupOwn => 'गावनि सायख’नाय';

  @override
  String setupAll(String provider) {
    return '$provider: गासै खामानि।';
  }

  @override
  String setupAllBut(String provider, String jobs) {
    return '$provider: बेफोर अनगायै गासै खामानि: $jobs।';
  }

  @override
  String setupPart(String provider, String jobs) {
    return '$provider: $jobs।';
  }

  @override
  String setupRest(String provider) {
    return '$provider: गुबुन गासै खामानि।';
  }

  @override
  String andJoin(String first, String last) {
    return '$first आरो $last';
  }

  @override
  String get jobsTitle => 'गासै खामानि';

  @override
  String get jobsUnderstand => 'जानायखौ बुजिनाय';

  @override
  String get jobsDecide => 'गेबें आदार आरो बिबां सायख’नाय';

  @override
  String get jobsTell => 'बेनि सोमोन्दै नोंथांनो बुंनाय';

  @override
  String modelBy(String model, String provider) {
    return '$model, $provider';
  }

  @override
  String get keysTitle => 'नोंथांनि साबिफोर';

  @override
  String get keyReady => 'साबि सेभ जाबाय';

  @override
  String get googleNote => 'फटो, बुंनाय आरो फरायनानै खोनाहोनाय';

  @override
  String get googleData =>
      'Google नि नेमफोरा बुङो, बे सेवाया खामानि एबा फालांगिनि थाखाय, सरासनस्रा बाहायग्रानि थाखाय नङा, आरो गेदेर मानसिनि थाखायल’। फ्री साबिजों Google आ गावनि बेसादखौ मोजांसिन खालामनो नोंथांनि फटो आरो सोदोबखौ बाहायनो हागौ, आरो मानसिफोरा बेफोरखौ फरायनो हागौ। बिलिंखौ सालु खालामोब्ला बेयो बाहाया। EEA, स्विट्जारलेन्ड आरो इउ.के. आव नोंथांनो बिलिं नांगौ। गनायथि होनायनि सिगां नेमफोरखौ फरायदो।';

  @override
  String get readTerms => 'नेमफोरखौ फरायदो';

  @override
  String get whichKey => 'आं बबे साबिखौ लागोन?';

  @override
  String get whichKeySarvam =>
      'मोनसे साबि: Sarvam AI आ गासै खामानिखौ मावो आरो भारतारि रावफोरनि थाखाय बानायनाय। जों थार जानायजों बे मोनसे AI सेवाखौल’ नाजाबाय।';

  @override
  String get whichKeyGoogle =>
      'मोनसे साबि: Google आबो गासै खामानिखौ मावो आरो बेनि फ्री बाहागो दं। फ्री साबिजों नोंथाङा दैथायहरनायखौ Google आ बाहायनो हागौ आरो मानसिफोरा बेखौ फरायनो हागौ।';

  @override
  String get whichKeyTwo =>
      'मोननै साबि: Sarvam AI आरो Google। Google आ फटोखौ नायो, Sarvam AI आ गुबुन गासै खामानिखौ मावो।';

  @override
  String get whichKeyOthers =>
      'बेयाव OpenAI हा फरायनानै खोनाहोनाय गैया, आरो Anthropic हा बुंनायबो फरायनानै खोनाहोनायबो गैया। बे मोननैबो Sarvam AI एबा Google जों लोगोसे साबसिन मोजां मावो।';

  @override
  String get whichKeyHonest =>
      'बे बोसोना AI सेवाफोरा गावनि मडेलनि सोमोन्दै बुंनाय बाथ्रा आरो जोंनि गावनि Sarvam AI नायबिजिरनायनिफ्राय फैदों। गुबुन गुबुन AI सेवानि गेजेराव फटोखौ जों रुजुनानै नायाखै।';

  @override
  String get howTitle => 'CaloLens आ माबोरै मावो';

  @override
  String get howNote => 'फटोनिफ्राय अनजिमा सिम, फारि फारि';

  @override
  String get jobPhotoAbout =>
      'नोंथांनि फटोखौ नायो आरो गासै आदारनि मुं आरो बिबांखौ बुङो।';

  @override
  String get jobTextAbout =>
      'नोंथाङा लिरनाय एबा बुंनायखौ फरायो आरो आदारनि मुं बुङो। आदारनि फारिलाइयाव गैयि आदारनि आन्दाजखौबो होयो।';

  @override
  String get jobPhotoDecisionAbout =>
      'फटोखौ फिन नायो आरो उन्दै सोंथिनि फिननाय होयो। बेयो फारिलाइनि बबे आदार? बेसेबां? थावा बेसेबां? थार मिथियाब्ला एपा नोंथांखौ सोङो।';

  @override
  String get jobTextDecisionAbout =>
      'नोंथांनि सोदोबखौ फिन फरायो आरो उन्दै सोंथिनि फिननाय होयो। बेयो फारिलाइनि बबे आदार? थावा बेसेबां? थार मिथियाब्ला एपा नोंथांखौ सोङो।';

  @override
  String get jobSummaryAbout =>
      'सेभ खालामनाय जानायनि सोमोन्दै माखासे बाथ्रा लिरो, नोंथाङा थि खालामनाय अनजिमानिफ्रायल’।';

  @override
  String get jobSpeechAbout => 'नोंथाङा बुंनायखौ लिरो।';

  @override
  String get jobVoiceAbout => 'सुंद’ बिबुंखौ नोंथांनो फरायनानै खोनाहोयो।';

  @override
  String get jobPhotoOff =>
      'नोंथाङा आदार सायख’यो, एबा गोख्रै नागिरनाया आदारनि मुं बुङो';

  @override
  String get jobTextOff => 'बे फोननि गोरलै नेमफोरा आदारखौ नागिरो';

  @override
  String get jobDecisionOff =>
      'गोरलै नेमफोरा सायख’यो, आरो एपा नोंथांखौ बांसिन सोङो';

  @override
  String get jobSummaryOff => 'एपा मोनसे गोरलै बाथ्रा लिरो';

  @override
  String get jobSpeechOff => 'बेनि सोलायै नोंथाङा लिरो';

  @override
  String get jobVoiceOff => 'फरायनानै खोनाहोआ';

  @override
  String jobIsOff(String job) {
    return '$job: बन्द';
  }

  @override
  String jobNowBy(String job, String model) {
    return '$job: $model';
  }

  @override
  String get withoutAi => 'AI गैयै';

  @override
  String get moreProviders => 'आरो AI सेवा';

  @override
  String get addKey => 'नोंथांनि साबि दाजाबदो';

  @override
  String get addServer => 'बेनि थिखना दाजाबदो';

  @override
  String get suggested => 'बोसोन होनाय';

  @override
  String get freeTier => 'फ्री बाहागो';

  @override
  String get traitStrongest => 'साबसिन हाग्रा, लासैसिन आरो बेसेना बांसिन';

  @override
  String get traitBalanced => 'मोजां बेलेन्स';

  @override
  String get traitFast => 'गोख्रै, खम बेसेनाव';

  @override
  String get traitDecides =>
      'सायख’नायनि थाखाय बानायनाय, बेसेबां थार बेखौबो बुङो';

  @override
  String get traitIndian => 'भारतारि रावफोरनि थाखाय बानायनाय';

  @override
  String priceTokens(String input, String output) {
    return 'दैथायहरनाय $input, फिननाय $output';
  }

  @override
  String priceTokensIn(String input) {
    return 'दैथायहरनाय $input, फिननाय फ्री';
  }

  @override
  String priceMinute(String price) {
    return 'मोनफा मिनिटाव $price';
  }

  @override
  String priceCharacters(String price) {
    return '1,000 हांखोनि थाखाय $price';
  }

  @override
  String get priceNote =>
      'डिसेम्बर 2026 नि फारिलाइनि बेसेन, खाजोना गैयै। दिनैनि बेसेना नोंथांनि AI सेवानि गावनि बिलाइयाव दं।';

  @override
  String get openaiNoVoice =>
      'OpenAI आ फरायनानै खोनाहोग्रा मडेलफोरखौ 6 जानुवारि 2027 आव बन्द खालामगोन, बेनिखायनो CaloLens आ बेफोरखौ बेयाव होआ।';

  @override
  String cannotDo(String provider) {
    return 'बे खामानिनि थाखाय $provider सेवायाव मडेल गैया।';
  }

  @override
  String otherModelsOf(String provider) {
    return '$provider सेवानि आरो मडेल';
  }

  @override
  String modelCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n मडेल',
      one: '$n मडेल',
    );
    return '$_temp0';
  }

  @override
  String get otherModelsNote =>
      'नोंथांनि AI सेवानि दिनैनि फारिलाइयाव दं। CaloLens जों बेफोरखौ रावबो नाजायाखै।';

  @override
  String get loadingModels => 'दिनैनि मडेलफोरखौ नागिरगासिनो दं';

  @override
  String get listNotLoaded =>
      'दिनैनि फारिलाइया लोड जायाखै। एपनि बे भार्सना मिथिनाय मडेलफोरा बेफोर।';

  @override
  String get serverNoList => 'बे सार्भारा गावनि मडेलफोरनि फारिलाइ होआखै।';

  @override
  String get modelGone => 'AI सेवानि फारिलाइयाव गैलिया। गुबुन मोनसे सायख’दो।';

  @override
  String get modelNameServer => 'नोंथांनि सार्भारा जेरै बुङो, थिक एरैनो';

  @override
  String get useIt => 'बाहायदो';

  @override
  String get pickMainModel => 'बबे मडेल?';

  @override
  String get speakNotSet =>
      'बुंनायखौ लिरनो दासिम रावबो गैया। सोर मावगोन सायख’दो।';

  @override
  String get placePhone => 'बे फोनाव';

  @override
  String get placeProvider => 'AI सेवानाव थाङो';

  @override
  String get placeYou => 'नोंथां';

  @override
  String get mapTable => 'आदारनि फारिलाइ';

  @override
  String get mapMaths => 'सानखान्थि';

  @override
  String get mapDiary => 'डायेरि';

  @override
  String get mapPhoto => 'फटो';

  @override
  String get mapVoice => 'गारां';

  @override
  String get mapWordsIn => 'सोदोब';

  @override
  String mapWords(String providers) {
    return 'मोनसे सावगारि। नोंथाङा फोननो फटो, गारां एबा सोदोब होयो। आदारनि फारिलाइ, सानखान्थि आरो डायेरिया फोनाव दं। बेयो $providers सेवानिफ्राय हेफाजाब बियो आरो सोदोबखौ मोनफिनो।';
  }

  @override
  String get mapWordsOffline =>
      'मोनसे सावगारि। नोंथाङा फोननो फटो, गारां एबा सोदोब होयो। आदारनि फारिलाइ, सानखान्थि आरो डायेरिया फोनाव दं। फोननिफ्राय जेबो बायजोआव थाङा।';

  @override
  String get mapNote =>
      'बायजोआव थाङो फटो, नोंथांनि गारां एबा सोदोब। फैफिनो मुं, सायख’नाय आरो बाथ्रा। केलरिखौ फोना सानो।';

  @override
  String get mapNoteOffline =>
      'दा फोननिफ्राय जेबो बायजोआव थाङा। साबि थाब्ला, AI सेवाया बेनि सिङाव थागोनमोन।';

  @override
  String get howHeadline => 'AI आ आदारनि मुं बुङो। फोना सानो।';

  @override
  String get howIntro =>
      'थोरसियाव मा दं बेखौ नुनो AI आ मोजाङै हायो, नाथाय बेनि केलरिखौ मोजाङै मिथिया। बेनिखायनो CaloLens आ बेनिफ्राय मुं आरो सायख’नायखौ लायो, आरो अनजिमाखौ आदारनि फारिलाइयाव नागिरो।';

  @override
  String get howSteps => 'मोनसे जानाय, फारि फारि';

  @override
  String jobIs(String what, String who) {
    return '$what: $who';
  }

  @override
  String get how1 => 'नोंथाङा जानायखौ दिन्थियो';

  @override
  String get how1Note => 'फटो, नोंथांनि गारां एबा माखासे सोदोबजों।';

  @override
  String get how1Photo =>
      'फोना फटोखौ उन्दै खालामो आरो फटो लानाय जायगाखौ दिहुनो।';

  @override
  String get how1Voice =>
      'रेकर्डिङा 30 सेकेण्डनिख्रुइ लाउ जाया, आरो दैथायहरनायनि उनावनो बेखौ फोननिफ्राय हुगारो।';

  @override
  String get how1Other =>
      'नागिरनाय, बारकड आरो दासान्दि जानाय आदारनि थाखाय AI नाङा।';

  @override
  String get how1Scan =>
      'पेकेटनि पुष्टि फारिलाइखौ फोनावनो फरायो। सेभ खालामनायनि सिगां नोंथाङा अनजिमाफोरखौ फटोजों रुजुनानै नायो।';

  @override
  String get how2 => 'आदारफोरा मुं मोनो';

  @override
  String get how2Note =>
      'AI आ जानायखौ नायो आरो बुङो, बिदिन्थि “दालि तड़का, 1 बाथि”।';

  @override
  String get how2More =>
      'बेयो फटो एबा सोदोब, साननि बबे जानाय आरो नोंथाङा सायख’नाय आदारनि रोखोमखौ मोनो। बेयो आदारनि मुं, बिबां आरो माबोरै संनाय बेखौ बुङो।';

  @override
  String get how3 => 'फोना बेफोरखौ नागिरो';

  @override
  String get how3Note =>
      '13,000 निख्रुइ बांसिन आदारनि मोनसे फारिलाइयाव, बेयो एपनि सिङावनो दं।';

  @override
  String get how3More =>
      'गोबांसिना आमेरिकानि आबाद बिफाननि आदार डाटानिफ्राय फैदों। भारतारि आदारफोरा जोंनि गावनि रेसिपि, एखे डाटानिफ्राय साननाय, आरो दासिम गिलिरथि सुनानै नायबिजिराखै।';

  @override
  String get how3Names =>
      'आदारखौ गुबुन गुबुन भारतारि रावनि मुङजोंबो मोनो, इन्टारनेट गैयैबो।';

  @override
  String get how3Missing =>
      'आदारा फारिलाइयाव गैयाब्ला, नोंथाङा AI निफ्राय आन्दाज बिनो हायो। बेबायदि अनजिमायाव जेब्लाबो AI आन्दाज होननानै लिरनाय थायो।';

  @override
  String get how4 => 'साबसिन गोरोबनायखौ सायख’यो';

  @override
  String get how4Note =>
      'बेयो दालि तड़का ना दालि माखनि? मोनसे बाथि ना मोननै? AI आ सायख’यो।';

  @override
  String get how4More =>
      'बेयो फारिलाइनि आदार, बिबां आरो थावनि मोनब्रै थाखोनिफ्रायल’ सायख’नो हायो। मोनफा सायख’नायजों लोगोसे बेयो बेसेबां थार बेखौबो बुङो।';

  @override
  String get how4Judge =>
      'सायख’नायनि थाखाय बानायनाय मडेलफोरा गावनि सायख’नाया बेसेबां थार बेखौ सानना बुङो। गुबुन मडेलफोरा बेखौ आन्दाजल’ खालामो, बेनिखायनो एपा नोंथांखौ बांसिन सोङो।';

  @override
  String get how5 => 'बाकिखौ नोंथाङा बुङो';

  @override
  String get how5Note => 'जायखौ थार मिथिया, बेयो मोनसे उन्दै सोंथि जायो।';

  @override
  String get how5More =>
      'सेभ खालामनायनि सिगां नोंथाङा मोनफा आदार आरो मोनफा बिबांखौ सोलायनो हायो। नोंथाङा सेभ खालामालासिनो जेबो सेभ जाया।';

  @override
  String get how6 => 'फोना सानखान्थि खालामो';

  @override
  String get how6Note => 'गिलिरथि गुन आदारनि 100 g आव थानाय केलरि।';

  @override
  String get how6Hidden =>
      'नोंथाङा अनजिमाखौ एरखोमाबाय, बेनिखायनो बेयाव बिदिन्थि दिन्थिया।';

  @override
  String how6Sum(String portion, String food, String per100, String kcal) {
    return '$food, $portion: 100 g आव $per100 kcal, गासै $kcal kcal जायो।';
  }

  @override
  String get how6Oil =>
      'थाव आरो घिउआ केलरिखौ साबसिन बांसिन सोलायो, आरो बेखौ नुनो साबसिन गोब्राब। एखे दालि, नाथाय:';

  @override
  String get how7 => 'डायेरिया बेखौ दोनो';

  @override
  String get how7Note => 'एनक्रिप्ट खालामनाय, आरो बे फोनावल’।';

  @override
  String get how7More =>
      'एकाउन्ट गैया आरो गुबुन जायगायाव कपि गैया। बेकआपा नोंथाङा बानायनाय फाइल।';

  @override
  String get how8 => 'नोंथाङा सुंद’ बिबुं मोनो';

  @override
  String get how8Note =>
      'नोंथांनि रावाव माखासे बाथ्रा, आरो बेखौ फरायनो मोनसे गारां।';

  @override
  String get how8More =>
      'बेयो नोंथाङा थि खालामनाय अनजिमाखौल’ मोनो। बेनि लिरनायाव गुबुन अनजिमा एबा गुबुन राव थायोब्ला, एपा बेखौ नागारो आरो गावनो मोनसे गोरलै बाथ्रा लिरो।';

  @override
  String get howLeaves => 'फोननिफ्राय मा बायजोआव थाङो';

  @override
  String get leavesPhoto => 'जानायनि फटो';

  @override
  String get leavesVoice => 'नोंथांनि गारां';

  @override
  String get leavesWords => 'नोंथांनि सोदोब';

  @override
  String get leavesNumbers =>
      'सुंद’ बिबुंनि थाखाय जानायनि अनजिमा आरो नोंथांनि थांखि';

  @override
  String get leavesNobody => 'बेयावनो थायो';

  @override
  String get howLimits => 'बेयो मा हाया';

  @override
  String get howLimit1 =>
      'फटोआ थाव, सिनि एबा सिङाव थानाय आदारखौ दिन्थिया। बेनिखायनो एपा सोङो।';

  @override
  String get howLimit2 =>
      'न’आव संनाय आदारा फारिलाइनि आदारजों माब्लाबाबो थिक एखे जाया। खाथिसिन जानो थाखाय खेबसे आदारनि गिलिरथि सुदो आरो गावनि आदार होननानै सेभ खालामदो।';

  @override
  String get howLimit3 =>
      'AI आ आदारनि मुं गोरोन्थि बुंनो हागौ, अब्लाबो थार बायदि बुङो। सेभ खालामनायनि सिगां मुंफोरखौ नायदो।';

  @override
  String sureWords(int share) {
    return 'जौखोन्दो $share सिम थार जायोब्ला, एपा नोंथांखौ सोङो। बेनिख्रुइ बांसिन जायोब्ला बेयो गावनो सायख’यो, अब्लाबो नोंथाङा बेखौ सोलायनो हायो।';
  }

  @override
  String sureBelow(int share) {
    return '$share% निख्रुइ खम थार: नोंथांखौ सोङो';
  }

  @override
  String sureAbove(int share) {
    return '$share% एबा बांसिन: नोंथांनि थाखाय सायख’यो';
  }

  @override
  String get priceNoteTokens =>
      '“दैथायहरनाय” आरो “फिननाय” बेसेना मोनसे मिलियन टकेननि थाखाय। टकेना सोदोबनि एबा फटोनि उन्दै खोन्दो।';

  @override
  String get appLanguage => 'एपनि राव';

  @override
  String get languageAuto => 'फोननि राव बायदि';

  @override
  String get languageBeta => 'बेटा';

  @override
  String get languageChanges =>
      'नोंथांनि सायख’नाया एपनि लिरनाय, जोंनि भारतारि आदारफोरनि मुं आरो जानायनि सुंद’ बिबुंखौ सोलायो। गुबुन आदारफोरा इंराजियावनो थायो।';

  @override
  String languageSummaryStays(String language) {
    return 'सुंद’ बिबुङा $language रावावनो थायो। बे रावाव बेयो दासिम गैया।';
  }

  @override
  String get languageByAi =>
      'बे राव दानस्लायनायखौ AI आ लिरबाय, आरो बिमा रावाव बुंग्रा रावबो दासिम नायबिजिराखै। बेटा होननानै लिरनायफोराव हागौ बांसिन गोरोन्थि दं।';

  @override
  String get languageReport => 'गोरोन्थिखौ मिथिहोदो';

  @override
  String dishName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'roti': 'रुटि (चापाति)',
      'ghee_roti': 'घिउ होनाय रुटि',
      'paratha': 'सादा पराठा',
      'aloo_paratha': 'आलु पराठा',
      'naan': 'नान',
      'poori': 'पुरि',
      'jeera_rice': 'जिरा राइस',
      'veg_pulao': 'मैगं पुलाव',
      'chicken_biryani': 'चिकेन बिरियानि',
      'veg_biryani': 'मैगं बिरियानि',
      'khichdi': 'मुग दालि खिसुरि',
      'dal_tadka': 'दालि तड़का',
      'dal_makhani': 'दालि माखनि',
      'rajma': 'राजमा मसला',
      'chole': 'छले (चना मसला)',
      'kadhi': 'कढ़ी',
      'palak_paneer': 'पालक पनीर',
      'paneer_butter_masala': 'पनीर बाटार मसला',
      'matar_paneer': 'मटर पनीर',
      'aloo_gobi': 'आलु गोबि',
      'aloo_sabzi': 'आलु सब्जि',
      'bhindi_masala': 'भेन्डि मसला',
      'baingan_bharta': 'फान्थाव भर्ता',
      'chicken_curry': 'चिकेन कारि',
      'butter_chicken': 'बाटार चिकेन',
      'tandoori_chicken': 'तन्दुरि चिकेन',
      'mutton_curry': 'माटन कारि',
      'raita': 'थायबें रायता',
      'chicken_65': 'चिकेन 65',
      'poha': 'पोहा',
      'samosa': 'सिङारा (समोसा)',
      'pakora': 'सामब्राम पकोरा',
      'parippu_vada': 'दालि बड़ा (परिप्पु वडा)',
      'dhokla': 'ढोकला',
      'besan_chilla': 'बेसन चिल्ला',
      'pav_bhaji': 'पाव भाजि (भाजिल’)',
      'masala_omelette': 'मसला अमलेट',
      'gulab_jamun': 'गुलाब जामुन',
      'kheer': 'मायरं पायस (खीर)',
      'gajar_halwa': 'गाजर हालुवा',
      'sooji_halwa': 'सुजि हालुवा',
      'besan_ladoo': 'बेसन लाडु',
      'masala_chai_sugar': 'सिनि होनाय गाइखेर साहा',
      'masala_chai_plain': 'सिनि गैयि गाइखेर साहा',
      'sweet_lassi': 'गोदै लस्सि',
      'buttermilk': 'संख्रि होनाय घोल (छाछ)',
      'idli': 'इडलि',
      'dosa': 'सादा द’सा',
      'masala_dosa': 'मसला द’सा',
      'uttapam': 'सामब्राम उत्तपम',
      'medu_vada': 'मेदु वडा',
      'upma': 'सुजि उपमा',
      'ven_pongal': 'वेन पोंगल',
      'sambar': 'साम्बार',
      'rasam': 'रसम',
      'coconut_chutney': 'नारेंखल चाटनि',
      'lemon_rice': 'लेमन राइस',
      'curd_rice': 'दही राइस',
      'puttu': 'पुट्टु',
      'kadala_curry': 'कडला कारि',
      'appam': 'अप्पम',
      'idiyappam': 'इडियप्पम',
      'vegetable_stew': 'केराला मैगं स्टु',
      'avial': 'अवियल',
      'cabbage_thoran': 'बान्धाकबि थोरन',
      'beans_thoran': 'बिन थोरन',
      'kerala_parotta': 'केराला परोटा',
      'kerala_fish_curry': 'केराला ना कारि',
      'fish_fry': 'ना फ्राइ',
      'beef_ularthiyathu': 'केराला बिफ फ्राइ',
      'egg_curry': 'दावदै कारि',
      'pazham_pori': 'पाझम पोरि (थालिर पकोरा)',
      'banana_chips': 'केराला थालिर चिप्स',
      'semiya_payasam': 'सेमिया पायसम',
      'filter_coffee_sugar': 'सिनि होनाय फिल्टार कफि',
      'filter_coffee_plain': 'सिनि गैयि फिल्टार कफि',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get changeAmount => 'बिबां सोलायदो';

  @override
  String get activityWalks => 'एसे थाबायनाय एबा गोरलै गेलेनाय';

  @override
  String get activityFeet =>
      'गोबां सम गोसोंनानै एबा थाबायनानै थायो, एबा बांसिन सानाव गेलेयो';

  @override
  String get activityJob => 'देहाजों मावनाय खामानि एबा गोब्राब गेलेनाय';

  @override
  String get activityHardest => 'देहाजों मावनाय खामानि आरो गोब्राब गेलेनाय';

  @override
  String get activityNote =>
      'बेयाव वेट ट्रेनिंखौ सानाय नङा। बेनि सोंथिया उनावनो दं।';

  @override
  String get weightTraining => 'वेट ट्रेनिं';

  @override
  String get trainingAge => 'आं बेसेबां सम ट्रेनिं खालामबाय';

  @override
  String get trainingUnder2 => '2 बोसोरनिख्रुइ खम';

  @override
  String get training2to5 => '2 निफ्राय 5 बोसोर';

  @override
  String get trainingOver5 => '5 बोसोरनिख्रुइ बांसिन';

  @override
  String get aimLoseFat => 'फेट खमायनो';

  @override
  String get aimBoth => 'मोननैबो';

  @override
  String get aimMuscle => 'मासल बांहोनो';

  @override
  String get aimBothNote =>
      'गिलिरथिया एखे थायो, नाथाय फेटआ खमायो आरो मासला बांयो। गोदानै जागायग्रा आरो देहायाव फेट बांसिन थानाय सुबुंफोरनि थाखाय बेयो साबसिन मोजां मावो।';

  @override
  String get paceGentle => 'लासै';

  @override
  String get paceSteady => 'गेजेर';

  @override
  String get paceFast => 'गोख्रै';

  @override
  String loseAbout(String weight, String percent) {
    return 'हप्थायाव आन्दाजि $weight खमायो। केलरिया नोंथाङा हागौ बाहायनाय केलरिनिख्रुइ $percent% खम।';
  }

  @override
  String gainAbout(String weight, String percent) {
    return 'हप्थायाव आन्दाजि $weight बांयो। केलरिया नोंथाङा हागौ बाहायनाय केलरिनिख्रुइ $percent% बांसिन।';
  }

  @override
  String get gainFastNote =>
      'मोनसे फिसा बिजिरसंनायनि बादिब्ला, गोख्रै गिलिरथि बांहोब्ला बांसिनै फेटनो बांनो हागौ। गोबां सुबुंनि थाखाय लासैयानो थोजासे।';

  @override
  String get bodyFat => 'देहानि फेट';

  @override
  String bodyFatEstimated(String percent) {
    return 'आन्दाजि $percent%, एपनि आन्दाज';
  }

  @override
  String bodyFatTape(String percent) {
    return 'आन्दाजि $percent%, सुग्रा फिताजों';
  }

  @override
  String bodyFatOwn(String percent) {
    return '$percent%, नोंथांनि अनजिमा';
  }

  @override
  String bodyFatDrawn(String percent) {
    return 'आन्दाजि $percent%, सावगारिनिफ्राय';
  }

  @override
  String get fromEstimate => 'आन्दाज';

  @override
  String get fromTape => 'सुग्रा फिता';

  @override
  String get fromDrawing => 'सावगारि';

  @override
  String get bodyFatWhy =>
      'प्रोटिन साननो थाखाय थांखिया फेट गैयै नोंथांनि गिलिरथिखौ बाहायो।';

  @override
  String get bodyFatEstimateNote =>
      'नोंथांनि गोजौथि, गिलिरथि, बैसो आरो आथोननिफ्राय साननाय। बे फर्मुलाखौ युरोपनि सुबुंफोरनि डाटाजों बानायदोंमोन, आरो भारतारिफोरनि थाखाय बेनि फिथाया गोबां खेबनो जोबोद खम जायो। सुग्रा फिताया मोजांसिन।';

  @override
  String get tapeHelp =>
      'गोदोना: गारामाव बाहेरथिं ओंखारनाय बाहागो (भइस बक्स) नि थार गाहायाव। जानजि: हौवाफोरनि थाखाय उथुमायाव, हिनजावफोरनि थाखाय साबसिन गेसेब जायगायाव। हिप: साबसिन गुवार जायगायाव। फिताखौ देहायाव सोमानै लाखिदो, नाथाय गोरायै बोनो नाङा।';

  @override
  String get tapeWrong =>
      'बे अनजिमाफोरा गावजों गाव गोरोबा। अननानै फिन खेबसे सुदो।';

  @override
  String get bodyFatOwnNote =>
      'स्केन एबा गिलिरथि जखाग्रा मेसिननिफ्राय। न’नि मेसिना माखासे जौखोन्दो पइन्ट गोरोन्थि दिन्थिनो हागौ।';

  @override
  String get drawingNote =>
      'नोंथांजों साबसिन गोरोबनायखौ सायख’दो। बेयो गोरलै आन्दाजल’।';

  @override
  String bodyDrawing(String percent) {
    return 'आन्दाजि $percent% फेट थानाय देहानि सावगारि';
  }

  @override
  String useBodyFat(String percent) {
    return '$percent% बाहायदो';
  }

  @override
  String get waist => 'जानजि';

  @override
  String get neck => 'गोदोना';

  @override
  String get hips => 'हिप';

  @override
  String get unitPercent => 'जौखोन्दो';

  @override
  String get editMacros => 'प्रोटिन, कार्ब, फेट';

  @override
  String macroPart(String percent, String grams, String unit) {
    return 'केलरिनि $percent%\nमोनफा $unit आव $grams g';
  }

  @override
  String macroPartShort(String percent) {
    return 'केलरिनि $percent%';
  }

  @override
  String energyStays(String kcal) {
    return 'साननि थांखिया $kcal kcal आवनो थायो। मोनसे बिबां सोलायब्ला, गुबुन मोनसेया बेनि थाखाय खमायो एबा बांयो।';
  }

  @override
  String get backToSuggested => 'बोसोन होनाय बिबां फिन लादो';

  @override
  String get noteProteinLow =>
      'गोबांसिन गेदेर मानसिनो नांगौ प्रोटिननिख्रुइ बेयो खम।';

  @override
  String get noteProteinHigh =>
      'गोबांसिन सुबुंनि थाखाय बेनिख्रुइ बांसिन प्रोटिना जेबो बांद्राय मुलाम्फा होआ।';

  @override
  String get noteFatLow =>
      'फेटनिफ्राय फैनाय केलरिया 20% निख्रुइ खम जायोब्ला, देहायाव गोनांथार फेट आरो भिटामिननि आंखाल जानो हागौ।';

  @override
  String get noteFatHigh =>
      'एसेबां फेटआ कार्बनि थाखाय खम जायगा दोनो। ट्रेनिं आरो साननि जिउआ कार्बजोंनो सोलियो।';

  @override
  String get goalTapMacro => 'सोलायनो थाखाय मोनसे बिबांखौ नारसिनदो।';

  @override
  String get goalLifterProtein =>
      'नोंथाङा वेट ट्रेनिं खालामो, बेनिखायनो प्रोटिना बांसिन। सोलायनो थाखाय मोनसे बिबांखौ नारसिनदो।';

  @override
  String get goalOwnMacros =>
      'बे बिबांफोरखौ नोंथाङा सोलायबाय। फिन सोलायनो थाखाय मोनसेखौ नारसिनदो।';

  @override
  String get goalAskDoctor =>
      'किडनिनि बेमार एबा डायाबेटिस थायोब्ला, बांसिन प्रोटिन जानायनि एबा कार्ब सोलायनायनि सिगां डाक्टरखौ सोंदो।';

  @override
  String get warnLean =>
      'नोंथांनि देहायाव फेटआ सिगाङावनो खम। आरोबाव खमायोब्ला नोंथांनि मासला खमायनो हागौ आरो देहाया गाज्रि जानो हागौ।';

  @override
  String get moreCarbs => 'ट्रेनिं सानाव बांसिन कार्ब';

  @override
  String moreCarbsNote(String training, String rest) {
    return 'ट्रेनिं सानाव $training kcal, गुबुन सानाव $rest kcal';
  }

  @override
  String get trainingDaysName => 'ट्रेनिं सान';

  @override
  String get unitAWeek => 'हप्थायाव';

  @override
  String get workout => 'वर्कआउट';

  @override
  String workoutGoOn(String name) {
    return 'सिगाङाव थांदो: $name';
  }

  @override
  String workoutToday(String name) {
    return 'दिनै: $name';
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
    return '$n मिनिट';
  }

  @override
  String get workoutRunning => 'सोलिगासिनो दं';

  @override
  String get startWorkout => 'जागायदो';

  @override
  String get continueWorkout => 'सिगाङाव थांदो';

  @override
  String get finishWorkout => 'वर्कआउट फोजोबदो';

  @override
  String get repeatLast => 'थांनाय वर्कआउटखौ फिन खालामदो';

  @override
  String get emptyWorkout => 'लांदां वर्कआउट';

  @override
  String get emptyWorkoutNote => 'मावबाय थानाय समाव ब्यायाम सायख’दो';

  @override
  String get nextWorkout => 'नोंथांनि प्लानाव उननि';

  @override
  String get otherWorkouts => 'एबा गुबुन मोनसे';

  @override
  String get plans => 'प्लानफोर';

  @override
  String get plansNote =>
      'प्लान बाहायनो थाखाय मोनसेखौ नारसिनदो। मोनफा प्लानखौ नोंथाङा सोलायनो हायो।';

  @override
  String get planFullBody => 'आबुं देहा';

  @override
  String get planFullBodyNote =>
      'हप्थायाव 3 सान, जिमाव। गोदानै जागायग्राफोरनि थाखाय मोजां जागायनाय।';

  @override
  String get planUpperLower => 'गोजौ आरो गाहाय देहा';

  @override
  String get planUpperLowerNote =>
      'हप्थायाव 4 सान, जिमाव। माखासे दान ट्रेनिं खालामनाय सुबुंफोरनि थाखाय।';

  @override
  String get planPushPull => 'पुश, पुल, आथिं';

  @override
  String get planPushPullNote =>
      'हप्थायाव 6 सान, जिमाव। मोनदांथाय आरो सम थानाय सुबुंफोरनि थाखाय।';

  @override
  String get planHome => 'न’आव';

  @override
  String get planHomeNote =>
      'हप्थायाव 3 सान। गावनि देहा, मोनसे बेकपेक आरो मोनसे चेयारजों।';

  @override
  String get ownPlan => 'आंनि गावनि प्लान';

  @override
  String get ownPlanNote => 'मोनफा ब्यायामखौ गावनो सायख’दो';

  @override
  String get sessionUpper => 'गोजौ देहा';

  @override
  String get sessionLower => 'गाहाय देहा';

  @override
  String get sessionPush => 'पुश';

  @override
  String get sessionPull => 'पुल';

  @override
  String get sessionLegs => 'आथिं';

  @override
  String planFollowed(String name) {
    return 'दा नोंथाङा बे प्लानखौ बाहायो: $name';
  }

  @override
  String get planStopped => 'दा नोंथाङा जेबो प्लान बाहाया';

  @override
  String get planDeleted => 'प्लान हुगारबाय';

  @override
  String get deletePlan => 'प्लान हुगारदो';

  @override
  String get copyPlan => 'प्लान कपि खालामदो';

  @override
  String copyName(String name) {
    return '$name (कपि)';
  }

  @override
  String editPlan(String name) {
    return '$name सोलायदो';
  }

  @override
  String get planName => 'मुं';

  @override
  String get workoutName => 'मुं';

  @override
  String get addWorkout => 'वर्कआउट दाजाबदो';

  @override
  String get removeWorkout => 'बे वर्कआउटखौ दिहुनदो';

  @override
  String get workoutRemoved => 'वर्कआउट दिहुनबाय';

  @override
  String get addExercise => 'ब्यायाम दाजाबदो';

  @override
  String get exercises => 'ब्यायामफोर';

  @override
  String get searchExercise => 'ब्यायाम नागिरदो';

  @override
  String get noEquipment => 'सामान नाङा';

  @override
  String ownExercise(String name) {
    return '“$name” दाजाबदो';
  }

  @override
  String get ownExerciseNote => 'नोंथांनि गावनि ब्यायाम महरै';

  @override
  String get ownExerciseMuscle => 'बेयो बबे मासलनि थाखाय?';

  @override
  String get ownExerciseKind => 'नोंथाङा मा लिरो?';

  @override
  String get kindLoad => 'गिलिरथि';

  @override
  String get kindBody => 'बेसेबां खेब';

  @override
  String get kindHold => 'सेकेण्ड';

  @override
  String get kindCardio => 'मिनिट';

  @override
  String get muscleChest => 'बिखा';

  @override
  String get muscleBack => 'बिखुं';

  @override
  String get muscleShoulders => 'फाफ्लि';

  @override
  String get muscleBiceps => 'बाइसेप्स';

  @override
  String get muscleTriceps => 'ट्राइसेप्स';

  @override
  String get muscleQuads => 'फेन्दानि सिगां';

  @override
  String get muscleHamstrings => 'फेन्दानि उन';

  @override
  String get muscleGlutes => 'हिप';

  @override
  String get muscleCalves => 'आथिंनि उन';

  @override
  String get muscleCore => 'उदै-जानजि';

  @override
  String get muscleCardio => 'कार्डिओ';

  @override
  String muscleAlso(String main, String others) {
    return '$main, हेफाजाब होग्रा: $others';
  }

  @override
  String repsShort(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n खेब',
      one: '$n खेब',
    );
    return '$_temp0';
  }

  @override
  String secondsShort(String n) {
    return '$n सेक';
  }

  @override
  String extraWeightShort(String weight) {
    return '+$weight';
  }

  @override
  String get extraWeight => 'बांद्राय गिलिरथि';

  @override
  String setNumber(String n) {
    return 'सेट $n';
  }

  @override
  String rangeReps(String low, String high) {
    return '$low निफ्राय $high खेब';
  }

  @override
  String rangeSeconds(String low, String high) {
    return '$low निफ्राय $high सेकेण्ड';
  }

  @override
  String rangeMinutes(String low, String high) {
    return '$low निफ्राय $high मिनिट';
  }

  @override
  String get heavierNote =>
      'थांनाय वर्कआउटाव नोंथाङा मोनफा सेटनि गासै खेबखौ आबुं खालामबाय। दिनै गिलिरथिया एसे बांसिन।';

  @override
  String get addSet => 'सेट दाजाबदो';

  @override
  String get deleteSet => 'बे सेटखौ हुगारदो';

  @override
  String get setDeleted => 'सेट हुगारबाय';

  @override
  String exerciseRemoved(String name) {
    return '$name दिहुनबाय';
  }

  @override
  String removeExercise(String name) {
    return '$name दिहुनदो';
  }

  @override
  String setDone(String n, String name, String amount) {
    return '$name, सेट $n, $amount';
  }

  @override
  String changeSet(String n, String name) {
    return '$name, सेट $n सोलायदो';
  }

  @override
  String workoutSaved(String sets) {
    return 'वर्कआउट सेभ जाबाय: $sets';
  }

  @override
  String get workoutNothing => 'जेबो सेट खालामाखै, बेनिखायनो जेबो सेभ जायाखै';

  @override
  String get workoutDeleted => 'वर्कआउट हुगारबाय';

  @override
  String get deleteWorkout => 'वर्कआउट हुगारदो';

  @override
  String get workoutNotInGoal =>
      'ट्रेनिंआव बाहायनाय केलरिखौ नोंथाङा जानो हानाय आदारनि केलरियाव दाजाबा। नोंथांनि साननि थांखियाव ट्रेनिं साननि थाखाय जायगा सिगाङावनो दं।';

  @override
  String get workoutCare =>
      'देहायाव माबा सायोब्ला बन्द खालामदो। बेमार, गाराय एबा गर्भबती जायोब्ला, जागायनायनि सिगां डाक्टरखौ सोंदो।';

  @override
  String get workoutNoExercises => 'गिबि ब्यायामखौ दाजाबदो';

  @override
  String get sets => 'सेट';

  @override
  String get least => 'निफ्राय';

  @override
  String get most => 'सिम';

  @override
  String get workoutFailed => 'नोंथांनि वर्कआउटफोरा लोड जायाखै।';

  @override
  String get workoutGone => 'बे वर्कआउटआ दा गैलिया।';

  @override
  String get trainingTitle => 'ट्रेनिं';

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
  String get setsPerWeek => 'हप्थायाव मोनफा मासलनि सेट';

  @override
  String setsRangeNote(String low, String high) {
    return 'मोननै लाइना $low निफ्राय $high सेट दिन्थियो। बेयो नोंथांनि थाखाय मोजां बिबां। हेफाजाबल’ होनाय मासलखौ खावसे सानो।';
  }

  @override
  String muscleSets(String muscle, String sets) {
    return '$muscle: हप्थायाव $sets सेट';
  }

  @override
  String get progress => 'जौगानाय';

  @override
  String progressLoad(String unit) {
    return 'खेबसेल’ बोखांनो हानाय साबसिन बांसिन गिलिरथि, आन्दाज, $unit आव';
  }

  @override
  String get progressReps => 'सेटसेयाव साबसिन बांसिन खेब';

  @override
  String get progressSeconds => 'साबसिन गोलाव सेट, सेकेण्डाव';

  @override
  String get progressMinutes => 'साबसिन गोलाव वर्कआउट, मिनिटाव';

  @override
  String get progressSoon =>
      'बे ब्यायामजों नैथि वर्कआउट खालामनायनि उनाव लाइना जागायगोन।';

  @override
  String get chooseExercise => 'ब्यायाम';

  @override
  String progressWords(String n, String low, String high) {
    return '$n वर्कआउट, $low निफ्राय $high सिम';
  }

  @override
  String get weightMissing => 'गिलिरथि दाजाबदो';

  @override
  String get checkIn => 'थांखि नायबिजिरनाय';

  @override
  String checkInFrom(String day) {
    return 'नोंथांनि उननि थांखि नायबिजिरनाय: $day।';
  }

  @override
  String checkInNeeds(String days, String first, String second) {
    return 'मोनफा नै हप्थायाव खेबसे CaloLens आ नोंथांनि थांखिया मावदों ना नायबिजिरनो हायो। बेनि थाखाय थांनाय 14 साननि गेजेराव 10 साननि जानाय (दा $days) आरो मोनफा हप्थायाव 4 फुंनि गिलिरथि (दा $first आरो $second) नांगौ।';
  }

  @override
  String get checkInKeep => 'बेबायदिनो थांदो';

  @override
  String get checkInLess => 'एसे खम आदार जादो';

  @override
  String get checkInMore => 'एसे बांसिन आदार जादो';

  @override
  String get checkInMove => 'एसे बांसिन देहा सालायदो';

  @override
  String get checkInMeet => 'सिगां थांखिखौ मोनदो';

  @override
  String get checkInNumbers => 'नोंथांनि थांनाय नै हप्था';

  @override
  String checkInDown(String weight) {
    return 'हप्थासेयाव नोंथांनि गड़ गिलिरथिया $weight खमायबाय।';
  }

  @override
  String checkInUp(String weight) {
    return 'हप्थासेयाव नोंथांनि गड़ गिलिरथिया $weight बांबाय।';
  }

  @override
  String get checkInSame => 'नोंथांनि गड़ गिलिरथिया एखे थाबाय।';

  @override
  String checkInWaist(String length) {
    return 'नोंथांनि जानजिया $length खमायबाय।';
  }

  @override
  String get checkInWhyKeep =>
      'बेयो नोंथांनि थांखिजों गोरोबो, बेनिखायनो जेबो सोलायनो नाङा।';

  @override
  String get checkInWhyStuck =>
      'नोंथाङा थांखिखौ मोनबाय, नाथाय बेजों गिलिरथिया जोबोद एसेल’ खमायो। प्रोटिना एखे थायो, कार्ब आरो फेटआ एसे खमायो।';

  @override
  String get checkInWhyGain =>
      'मासला बांनो हानायनिख्रुइ बेयो गोख्रैसिन। प्रोटिना एखे थायो, कार्ब आरो फेटआ एसे खमायो।';

  @override
  String get checkInWhyKeepLess =>
      'नोंथाङा गिलिरथिखौ आन्दाजि एखे दोननो लुबैयो। प्रोटिना एखे थायो, कार्ब आरो फेटआ एसे खमायो।';

  @override
  String get checkInWhyFast =>
      'बेयो एसेबां गोख्रै जादों दि नोंथांनि मासलाबो खमायनो हागौ। एसे बांसिन आदारा मासलखौ दोननो हेफाजाब होयो।';

  @override
  String get checkInWhySlow =>
      'गोबां मासल बांहोनो थाखाय बेयो जोबोद लासै। एसे बांसिन आदारा हेफाजाब होयो।';

  @override
  String get checkInWhyMove =>
      'नोंथांनि थांखिया सिगाङावनो साबसिन खम रैखाथि बिबाङाव दं। सानसेयाव आन्दाजि 2,000 आगान बांसिन थाबायनो नाजादो, एबा हप्थायाव खेबनै 30 मिनिट गोरलैयै थाबायदो।';

  @override
  String checkInWhyMeet(String eaten, String goal) {
    return 'नोंथाङा सानसेयाव $eaten kcal जाबाय, आरो नोंथांनि थांखिया $goal। थांखिखौ सोलायनायनि सिगां नै हप्था बेनि आरोबाव खाथियाव थांनो नाजादो।';
  }

  @override
  String get checkInAverage => 'गड़ गिलिरथि';

  @override
  String checkInWeights(String before, String after) {
    return '$before, बेनि उनाव $after';
  }

  @override
  String get checkInEaten => 'नोंथाङा सानसेयाव जाबाय';

  @override
  String get checkInUses => 'नोंथांनि देहाया सानसेयाव बाहायो, आन्दाजि';

  @override
  String checkInSet(String kcal) {
    return 'थांखि $kcal kcal थि खालामदो';
  }

  @override
  String get checkInStay => 'आंनि थांखि एखे दोनदो';

  @override
  String get checkInNote =>
      'नोंथांनि लिरनायफोरनिफ्राय बे फोनावनो साननाय। बेयो आन्दाज, डाक्टरनि बोसोन नङा।';

  @override
  String get waistAdd => 'नोंथांनि जानजि दाजाबदो';

  @override
  String get waistNote =>
      'हौवाफोरनि थाखाय उथुमायाव, हिनजावफोरनि थाखाय साबसिन गेसेब जायगायाव। फुंआव, दानसेयाव खेबसे एबा खेबनै।';

  @override
  String waistSaved(String length) {
    return 'जानजि सेभ जाबाय: $length';
  }

  @override
  String waistOn(String length, String day) {
    return '$length, $day';
  }

  @override
  String learnedKcal(String kcal) {
    return 'बेयाव सानसेयाव $kcal kcal दं, जायखौ नोंथांनि थांखि नायबिजिरनायाव मोनबाय।';
  }

  @override
  String get guides => 'गाइडफोर';

  @override
  String get guide => 'गाइड';

  @override
  String get guidesIntro =>
      'जानाय आरो ट्रेनिंनि सोमोन्दै गुसुं लिरनायफोर, बेफोरनि गुदियाव थानाय बिजिरसंनायजों लोगोसे।';

  @override
  String guideMinutes(String n) {
    return 'फरायनो $n मिनिट';
  }

  @override
  String get guideStudies => 'बेनि गुदियाव थानाय बिजिरसंनायफोर';

  @override
  String get guideNext => 'उननि';

  @override
  String get guideBoth => 'फेट खमायनाय आरो मासल बांहोनाय';

  @override
  String get guideCalories => 'केलरिया माबोरै मावो';

  @override
  String get guideProtein => 'भारतारि आदारनिफ्राय प्रोटिन';

  @override
  String get guideCarbsFat => 'कार्ब आरो फेट';

  @override
  String get guideAround => 'वर्कआउटनि सिगां आरो उनाव जानाय';

  @override
  String get guideTraining => 'माबोरै ट्रेनिं खालामनो';

  @override
  String get guideCardio => 'कार्डिओ आरो आगान';

  @override
  String get guideSleep => 'उन्दुनाय आरो स्ट्रेस';

  @override
  String get guideSupplements => 'साप्लिमेन्ट';

  @override
  String get guideProgress => 'जौगानाय सुनाय';

  @override
  String get guidesNote => 'जानाय, ट्रेनिं, उन्दुनाय आरो गुबुन';

  @override
  String get foodPictures => 'आदारनि फटो डाउनलड खालामदो';

  @override
  String get foodPicturesNote =>
      'उन्दै फटोफोरा लोगोसे फैयो, बेनिखायनो नोंथाङा मा जायो रावबो मिथिया। नोंथाङा मोनसे आदारखौ खेवोब्ला गेदेर फटोआ लोड जायो।';

  @override
  String pictureBy(String author, String licence) {
    return 'फटो: $author, $licence';
  }

  @override
  String get pictureCredits => 'आदारनि फटोखौ सोर लाखो';

  @override
  String get pictureCreditsIntro =>
      'फटोफोरा Wikimedia Commons नि गावनि गोसोजों मावग्रा सुबुंफोरनिफ्राय फैयो। बेफोरखौ उन्दै खालामनाय जादों, आरो माखासेनि रुगुंखौ दानखावनाय जादों। लाइसेन्सखौ नायनो मोनसे फटोखौ नारसिनदो।';

  @override
  String get leavesFood => 'नोंथाङा बबे आदारनि फटोखौ खेवो';

  @override
  String get foodDatabase => 'आदारनि डाटाबेस';

  @override
  String get foodDatabaseNote => 'गासै आदार, बेनि अनजिमा आरो फटो';

  @override
  String get allFoods => 'गासै आदार';

  @override
  String foodCount(int count, String shown) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$shown आदार',
      one: '$count आदार',
    );
    return '$_temp0';
  }

  @override
  String get foodSources => 'फुंखाफोर';

  @override
  String get foodSourcesNote =>
      'मोननै फुंखायाव एखे आदार थायोब्ला, फारिलाइयाव गोजौसिनाव थानाय फुंखानि आदारखौ नागिरनाया दिन्थियो। नोंथाङा लिरनाय जानायफोरा एखेनो थायो।';

  @override
  String get yourFoods => 'नोंथांनि आदार';

  @override
  String get yourFoodsNote => 'जेब्लाबो सालु, जेब्लाबो गिबियाव';

  @override
  String get indianDishes => 'भारतारि आदार';

  @override
  String get packagedFoods => 'पेकेट आदार';

  @override
  String get sourceUsdaLong => 'USDA नि आदारनि डाटा';

  @override
  String moveUp(String name) {
    return '$name गोजौथिं लांदो';
  }

  @override
  String moveDown(String name) {
    return '$name गाहायथिं लांदो';
  }

  @override
  String get pictures => 'फटो';

  @override
  String get picturesAll => 'गासै फटोखौ बे फोनाव दोनदो';

  @override
  String picturesAllNote(String mb) {
    return '$mb MB, Wi-Fi जों साबसिन मोजां। गोदान फटोफोरा गावनो गाव फैयो।';
  }

  @override
  String picturesComing(String here, String total) {
    return '$total नि गेजेराव $here फैबाय';
  }

  @override
  String picturesHere(String total, String mb) {
    return 'गासै $total फैबाय, $mb MB';
  }

  @override
  String get picturesStopped =>
      'डाउनलडा बन्द जाबाय। इन्टारनेट नायबिजिरदो, बेनि उनाव फिन नाजादो।';

  @override
  String get picturesLook => 'गोदान फटो नागिरदो';

  @override
  String get picturesFresh => 'गोदान फटो फैबाय';

  @override
  String get picturesSame => 'नोंथांहा साबसिन गोदान फटोफोर दं';

  @override
  String get picturesFailed => 'फटोफोरा लोड जायाखै। इन्टारनेट नायबिजिरदो।';

  @override
  String get picturesDelete => 'गेदेर फटो हुगारदो';

  @override
  String get picturesDeleted => 'गेदेर फटोखौ हुगारबाय';

  @override
  String get nutrientsShown => 'दिन्थिनो थाखाय पुष्टिमुवाफोर';

  @override
  String get nutrientsShownNote =>
      'प्रोटिन, कार्ब आरो फेट अनगायै। गोबां आदाराव बेफोरनि माखासेनि डाटा गैया।';

  @override
  String get sugar => 'सिनि';

  @override
  String get satFat => 'सेचुरेटेड फेट';

  @override
  String get sodium => 'सडियाम';

  @override
  String get filter => 'फिल्टार';

  @override
  String get filterAll => 'गासै';

  @override
  String get filterEdited => 'सुजुनाय';

  @override
  String get filterHidden => 'एरखोमानाय';

  @override
  String filtersOn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count फिल्टार',
      one: '$count फिल्टार',
    );
    return '$_temp0';
  }

  @override
  String get filterClear => 'फिल्टार दिहुनदो';

  @override
  String filterShow(int count, String shown) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$shown आदार दिन्थिदो',
      one: '$count आदार दिन्थिदो',
      zero: 'आदार गैया',
    );
    return '$_temp0';
  }

  @override
  String get foodKind => 'आदारनि रोखोम';

  @override
  String get foodSource => 'फुंखा';

  @override
  String get foodOrder => 'फारि';

  @override
  String get orderName => 'मुं';

  @override
  String get orderKcal => 'साबसिन बांसिन केलरि';

  @override
  String get orderProtein => 'साबसिन बांसिन प्रोटिन';

  @override
  String get kindFlatbread => 'रुटि आरो द’सा';

  @override
  String get kindBread => 'पाउरुटि';

  @override
  String get kindGrain => 'मायरं आरो दाना';

  @override
  String get kindCurry => 'दालि आरो कारि';

  @override
  String get kindMeat => 'बेदर';

  @override
  String get kindFish => 'ना';

  @override
  String get kindEgg => 'दावदै';

  @override
  String get kindDairy => 'गाइखेर आरो दही';

  @override
  String get kindVegetable => 'मैगं';

  @override
  String get kindFruit => 'फिथाइ';

  @override
  String get kindNut => 'बादाम आरो बेगर';

  @override
  String get kindSweet => 'मिठाइ';

  @override
  String get kindSnack => 'नास्था';

  @override
  String get kindFastFood => 'फास्ट फुड';

  @override
  String get kindHotDrink => 'साहा आरो कफि';

  @override
  String get kindDrink => 'गोजां लोंनाय मुवा';

  @override
  String get kindFat => 'थाव आरो घिउ';

  @override
  String get kindOther => 'गुबुन';

  @override
  String get noFoodsHere => 'बेयाव जेबो गैया';

  @override
  String get noFoodsYours => 'नोंथाङा गावनो दाजाबनाय आदारफोरा बेयाव थायो।';

  @override
  String get noFoodsEdited =>
      'जायखि जाया आदारखौ खेवदो, आरो बेनि अनजिमा, मुं एबा फटोखौ सोलायनो थाखाय “आदार सुजुदो” खौ नारसिनदो।';

  @override
  String get noFoodsFavourites =>
      'आदारनि हाथर्खिखौ नारसिनदो, अब्ला बेखौ बेयाव मोनगोन।';

  @override
  String get noFoodsHidden =>
      'नोंथाङा एरखोमानाय आदारफोरा गासै फारिलाइ आरो नागिरनायनिफ्राय ओंखारो, आरो बेयाव थायो।';

  @override
  String get noFoodsFilter =>
      'जेबो आदारा गोरोबा। खम फिल्टार एबा गुबुन सोदोबजों नाजादो।';

  @override
  String get noData => 'डाटा गैया';

  @override
  String get hideFood => 'एरखोमादो';

  @override
  String get unhideFood => 'फिन दिन्थिदो';

  @override
  String get foodHidden => 'एरखोमाबाय। लिरनाय जानायफोरा थायो।';

  @override
  String get foodShown => 'आदारा फैफिनबाय';

  @override
  String get addToMeal => 'जानायाव दाजाबदो';

  @override
  String get backToOriginal => 'गुबैखौ लाबोफिनदो';

  @override
  String get originalBack => 'गुबैया फैफिनबाय';

  @override
  String get similarFood => 'बेबायदि गुबुन आदार';

  @override
  String updateOldMeals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count गोजाम जानायाव गुबुन अनजिमा दं।',
      one: '$count गोजाम जानायाव गुबुन अनजिमा दं।',
    );
    return '$_temp0';
  }

  @override
  String get updateOldMealsYes => 'आपडेट खालामदो';

  @override
  String oldMealsUpdated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count जानाय आपडेट जाबाय',
      one: '$count जानाय आपडेट जाबाय',
    );
    return '$_temp0';
  }

  @override
  String get picture => 'फटो';

  @override
  String get pictureTake => 'फटो लादो';

  @override
  String get pictureChoose => 'एपनिफ्राय सायख’दो';

  @override
  String get pictureNone => 'फटो गैया';

  @override
  String get pictureUsual => 'सरासनस्रा फटो';

  @override
  String get pictureYours => 'नोंथांनि फटो';

  @override
  String get searchPictures => 'फटो नागिरदो';

  @override
  String get searchPackaged => 'पेकेट आदारखौ इन्टारनेटाव नागिरदो';

  @override
  String get searchPackagedNote => 'बे सोदोबखौल’ Open Food Facts आव दैथायहरो';

  @override
  String packagedNone(String query) {
    return '“$query” थाखाय Open Food Facts आव आबुं डाटा थानाय बेसाद गैया।';
  }

  @override
  String get packagedBusy =>
      'Open Food Facts आव दा जोबोद गोबां नागिरनाय फैगासिनो दं। मिनिटसेनि उनाव फिन नाजादो।';

  @override
  String get ukBody =>
      'गोबां आदारफोरा McCance and Widdowson’s Composition of Foods निफ्राय फैदों, बेखौ इउ.के. नि सरकारा दिहुनबाय। बेयाव Open Government Licence v3.0 नि सिङाव लाइसेन्स होजानाय सरकारि खौरां दं। इउ.के. आ बे एपखौ बाहायनो बोसोन होआ। बेनि कार्बाव फाइबारखौ सानाखै, USDA नि कार्बाव सानबाय।';

  @override
  String howToDo(String name) {
    return '$name माबोरै खालामनो';
  }

  @override
  String figureOf(String name, String muscles) {
    return '$name नि सावगारि। $muscles।';
  }

  @override
  String get worksMost => 'बयनिखुइ बांसिन खामानि';

  @override
  String get helps => 'हेफाजाब';

  @override
  String get youNeed => 'मा नांगौ';

  @override
  String get gearDumbbell => 'डम्बल';

  @override
  String get gearBarbell => 'बारबेल';

  @override
  String get gearMachine => 'मेसिन एबा केबल';

  @override
  String get stopFigure => 'सोमावनायखौ बन्द खालामदो';

  @override
  String get playFigure => 'सोमावनायखौ दिन्थिदो';

  @override
  String get figureStart => 'जागायनाय';

  @override
  String get figureEnd => 'जोबनाय';

  @override
  String get tipsUnchecked =>
      'सावगारि आरो बोसोनफोरखौ CaloLens बानायदों। दासिम सासेबो ट्रेनारा बेफोरखौ नायबिजिराखै।';

  @override
  String get tipsInEnglish => 'बोसोनफोरा दासिम इंराजि आरो हिन्दियावल’ दं।';

  @override
  String get logScan => 'स्केन';

  @override
  String get scanTitle => 'पेकेट स्केन खालामदो';

  @override
  String get scanPoint => 'बारकड एबा पुष्टि फारिलाइ';

  @override
  String get scanPointTable => 'केमेराखौ पुष्टि फारिलाइनि फारसे दोनदो';

  @override
  String get scanReading => 'फारिलाइ फरायगासिनो दं, फोनखौ थिरै हमदो';

  @override
  String get scanReadingPhoto => 'फटो फरायगासिनो दं';

  @override
  String get scanReadTable => 'बेनि सोलायै फारिलाइ फरायदो';

  @override
  String get scanNowTable => 'दा पुष्टि फारिलाइ';

  @override
  String get scanNotFound =>
      'Open Food Facts आव बे बारकडा दासिम गैया। केमेराखौ पुष्टि फारिलाइनि फारसे दोनदो। बेनि उनाव बे आदारा नोंथांनि जागोन आरो फिन बाहायनो हागोन।';

  @override
  String get scanNoValues =>
      'Open Food Facts आव बे बेसादा दं, नाथाय बेनि पुष्टिनि अनजिमाफोरा गैया एबा गोरोन्थि। केमेराखौ पेकेटनि पुष्टि फारिलाइनि फारसे दोनदो।';

  @override
  String get scanTableOffline =>
      'एबा केमेराखौ पुष्टि फारिलाइनि फारसे दोनदो। बेयो इन्टारनेट गैयैबो मावो।';

  @override
  String get scanType => 'अनजिमाफोरखौ लिरदो';

  @override
  String get scanUnclear => 'फारिलाइखौ फरायनो गोब्राब';

  @override
  String get scanUnclearTip =>
      'फोनखौ खाथियाव आरो थोंजोङै हमदो, जोंथिनिफ्राय गोजानाव।';

  @override
  String scanMissing(String names) {
    return 'मोनाखै: $names।';
  }

  @override
  String get scanNoTable => 'पुष्टि फारिलाइ मोनाखै';

  @override
  String get scanNoTableTip =>
      'फटोआव गासै फारिलाइया थानांगौ, इंराजियाव आरो रोखायै।';

  @override
  String scanReadWith(String provider) {
    return '$provider सेवाजों फरायहोदो';
  }

  @override
  String scanAsking(String provider) {
    return '$provider सेवाया फारिलाइ फरायगासिनो दं';
  }

  @override
  String get scanTableRead => 'फारिलाइ फरायजाबाय';

  @override
  String get scanNumber => 'एबा बारकड लिरदो';

  @override
  String get scanAgain => 'फिन स्केन खालामदो';

  @override
  String get scanTableOpen => 'अनजिमाफोरखौ नायबिजिरनो नारसिनदो।';

  @override
  String get scanPrivacy =>
      'फारिलाइफोरखौ बे फोनावनो फरायो। बारकड अनजिमाखौल’ Open Food Facts आव दैथायहरो। बेनि डाटाखौ गावनि गोसोजों मावग्रा सुबुंफोरा होयो, बेनिखायनो लेबेलजों रुजुनानै नायबिजिरदो।';

  @override
  String get scanRowNote => 'पुष्टि फारिलाइनिफ्राय बे फर्मखौ आबुं खालामो';

  @override
  String get labelPhoto => 'पुष्टि फारिलाइ';

  @override
  String get labelPhotoOpen => 'पुष्टि फारिलाइनि फटो, खेवदो';

  @override
  String get labelCompare => 'अनजिमाफोरखौ फटोजों रुजुनानै नायदो।';

  @override
  String labelDoubts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'फटोजों रुजुनानै नायदो। $count अनजिमाफोरखौ नायबिजिरनांगौ।',
      one: 'फटोजों रुजुनानै नायदो। 1 अनजिमाखौ नायबिजिरनांगौ।',
    );
    return '$_temp0';
  }

  @override
  String get labelCheck => 'नायबिजिरदो';

  @override
  String get labelNotRead => 'फरायनो हायाखै। लिरदो।';

  @override
  String get hundredMl => '100 ml';

  @override
  String get frontPhoto => 'पेकेटनि सिगां फारसेनि फटो';

  @override
  String get frontNoName =>
      'मुंखौ फरायनो हायाखै। बे फटोआ दा बे आदारनि सावगारि।';

  @override
  String get units => 'सुनायनि एकक';

  @override
  String get unitsMetric => 'मेट्रिक';

  @override
  String get unitsUs => 'आमेरिकायारि';

  @override
  String get lockBackup => 'पासवर्डजों लक खालाम';

  @override
  String get lockBackupOn => 'पासवर्ड मिथिनाय मानसियाल’ फाइलखौ खेवनो हागोन।';

  @override
  String get lockBackupOff =>
      'फाइलखौ मोननाय जायखि जाया मानसिआनो बेखौ फरायनो हागोन।';

  @override
  String get backupPhotos => 'जानायनि फटो दाजाब';

  @override
  String backupPhotosNote(int count, String size) {
    return 'फटो $count, आन्दाजि $size';
  }

  @override
  String get backupNoPhotos => 'दासिम जानायनि फटो दोननाय जायाखै';

  @override
  String get backupSaving => 'दोनगासिनो दं';

  @override
  String backupSavedOpen(String file) {
    return '$file\nबेखौ रैखाथि जायगायाव दोन। जायनि आखायाव थायो बियो बेखौ फरायनो हायो।';
  }

  @override
  String photosRestored(int count) {
    return 'फटो $count आ गावनि जानायनि सेराव फैफिनबाय।';
  }

  @override
  String get startSkip => 'नागारदो';

  @override
  String get startNext => 'सिगाङाव';

  @override
  String get startNotNow => 'दा नङा';

  @override
  String get startLater => 'उनाव';

  @override
  String startPageOf(int n, int all) {
    return '$all बिलाइनि $n';
  }

  @override
  String get startSkipped =>
      'नोंथांनि फिननायफोरखौ दोननाय जाबाय। सेटिंनिफ्राय जेब्लाबो सिगाङाव आवगायनो हायो।';

  @override
  String get typeNumber => 'लिरनो थाखाय नारसिनदो';

  @override
  String get startHello => 'खुलुमबाय।';

  @override
  String get startHelloNote =>
      'जों मोनथाम बिन्दो, जोंहा खायसे सोंथिफोर दं। गासै फिननायखौबो उनाव सोलायनो हायो।';

  @override
  String get startHaveBackup => 'आंहा बेकआप दं';

  @override
  String get startPlate => 'नोंथांनि थोरसियाव मा दं?';

  @override
  String get startPlateNote =>
      'खायसे आदारफोराव नारसिनदो। साहाखौबो सानो। निमाहा हो।';

  @override
  String startPlateAdd(String food, String kcal) {
    return 'थोरसियाव दोन: $food, $kcal kcal';
  }

  @override
  String get startPlateOff => 'जोबथा मोनखौ दिहुन';

  @override
  String get startAte => 'आं थारैनो बेखौ जाबाय';

  @override
  String get startPlaying => 'गेलेनायल’ मोन';

  @override
  String get startAteSaved => 'बेयो नोंथांनि डायेरियाव दं।';

  @override
  String get startKitchen => 'बबे जानाया न’नि बायदि मोनो?';

  @override
  String get startKitchenNote =>
      'बेयो नोंथांनि जानायखौ सिनायनो मदद खालामो। गुबुन गासैखौबो जादो।';

  @override
  String get startBothKitchens => 'मोननैबो';

  @override
  String get startAge => 'नोंथांनि बैसोआ बेसे?';

  @override
  String get startAgeNote => 'केकआ साजायनायनि थाखायल’।';

  @override
  String get startYoung =>
      'केलरि साननाया गेदेर मानसिनि थाखायल’, बेनिखायनो जों बै सोंथिफोरखौ नागारो। गुबुन गासैबो नोंथांनि थाखायबो।';

  @override
  String get startHeight => 'नोंथांनि गोजौथिया बेसेबां?';

  @override
  String get startHeightNote => 'मोनफा सेकेन्डाव गोजौसिन।';

  @override
  String get startWeight => 'नोंथांनि गिलिरथिया बेसेबां?';

  @override
  String get startWeightNote => 'जागायनो थाखाय मोनसे अनजिमाल’।';

  @override
  String get startFat => 'आरो देहानि फेट?';

  @override
  String get startFatNote =>
      'सोमोनि अनजिमायानो थोगोन। बेयो थार प्रटिन थि खालामनो मदद खालामो।';

  @override
  String get startFatEstimate => 'सोमोनि सानना हो';

  @override
  String get startFatChoose => 'सायख’ एबा सु';

  @override
  String get startMove => 'नोंथाङा बेसेबां थाबायो?';

  @override
  String get startTraining => 'नोंथाङा वेट ट्रेनिं खालामो नामा?';

  @override
  String get startTrainingNote => 'मैगंनि बेगफोरखौ सानाय नङा। दासिम।';

  @override
  String startTrainingDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'हप्थायाव $days सान',
      zero: 'दा खालामा',
    );
    return '$_temp0';
  }

  @override
  String get startPlan => 'वर्कआउट प्लान नांगौ नामा?';

  @override
  String get startPlanNote => 'बबे सानाव मा खालामनांगौ बेयो बुंथियो।';

  @override
  String get startPlanFits => 'नोंथांनि सानफोरजों गोरोबो';

  @override
  String get startPlanTake => 'बे प्लानखौ बाहाय';

  @override
  String get startNoPlan => 'प्लान नाङा';

  @override
  String get startAim => 'नोंथाङा मा लुबैयो?';

  @override
  String get startOwnNumber => 'आंहा गावनि अनजिमा दं';

  @override
  String get startCalculate => 'आंनि थाखाय सानना हो';

  @override
  String get startOwnNote => 'सरासनस्रा सानाव नोंथाङा जासे केलरि जानो लुबैयो।';

  @override
  String get startGoal => 'मोनसे अनजिमायाव नोंथांनि सान';

  @override
  String get startApp => 'गावनि बायदि खालाम';

  @override
  String get startAppNote => 'मोनथाम स्विच, मोनफा बिन्दोनि मोनसे।';

  @override
  String get startLock => 'बेकआप फाइलफोरखौ लक खालाम';

  @override
  String get startAi => 'बुं एबा फटो ला';

  @override
  String get startAiNote =>
      'मोनसे बाथ्रा एबा फटोनिफ्राय जानाया लिरजायो। बेनि थाखाय मोनसे AI सेबानि साबि नांगौ। नोंथाङा जेखौ दैथायहरो, बेयो बेखौल’ मोनो।';

  @override
  String get startAiConnect => 'फोनांजाब';

  @override
  String startAiConnected(String name) {
    return '$name फोनांजाबजाबाय।';
  }

  @override
  String get startReady => 'गासैबो थियारि।';

  @override
  String get startReadyNote =>
      'बिन्दोफोरा दा एसे उन्दुगोन। नोंथाङा जागायनो हायो।';

  @override
  String get startNoGoal => 'दासिम जेबो थांखि गैया। बेयो सेटिंआव मोनगोन।';

  @override
  String get startAgain => 'जागायनायखौ फिन सालाय';

  @override
  String get startAgainNote =>
      'नोंथांनि फिननायफोरा आबुं थागोन, नोंथांनि जानायाबो बैबायदिनो थागोन।';

  @override
  String get logHoldTip =>
      'बोसोन: “लिरदो” खौ नारसिननानै दोनदो आरो आसिखौ गोजौथिं लांदो, गोख्रैयै सायख’नो हागोन।';

  @override
  String get notifications => 'नटिफिकेसन';

  @override
  String get notificationsOff => 'गासैबो बन्द';

  @override
  String get notificationsNote => 'जानाय, वर्कआउट, गिलिरथि आरो बेकआप';

  @override
  String get notificationsIntro =>
      'गोसोखांहोनाया बे फोनावनो जायो। नोंथाङा मा जाबाय एबा नोंथांनि गिलिरथि बेसेबां, बेखौ माब्लाबाबो दिन्थिया।';

  @override
  String get remindMeals => 'दासिम लिराखै जानाय';

  @override
  String get remindMealsNote => 'जानाया दासिम लांदां थायोब्लाल’';

  @override
  String remindAt(String time) {
    return '$time आव';
  }

  @override
  String remindUsual(String time) {
    return '$time आव, नोंथांनि सरासनस्रा समनि उनाव';
  }

  @override
  String get remindNever => 'बे जानायखौ नोंथाङा लिरा';

  @override
  String get remindFollow => 'आंनि सरासनस्रा समखौ बाहायदो';

  @override
  String get remindWorkout => 'वर्कआउट सानफोर';

  @override
  String get remindWorkoutNote => 'नोंथांनि प्लाननि सानफोराव';

  @override
  String get remindNoPlan => 'नोंथाङा प्लान बाहायोब्ला जागायगोन';

  @override
  String get remindRest => 'जिरायनाय जोबनाय';

  @override
  String get remindRestNote =>
      'मोननै सेटनि गेजेराव सिगनेल, स्क्रिना बन्द थायोब्लाबो';

  @override
  String get remindRestOpen =>
      'एपा खेवजानानै थायोब्लाल’। स्क्रिना बन्द थायोब्लाबो सिगनेल मोननो थाखाय फोनाव थि समाव सिगनेल होनायनि गनायथि नांगौ।';

  @override
  String get remindAllow => 'गनायथि होदो';

  @override
  String get remindWeight => 'हप्थायाव खेबसे गिलिरथि';

  @override
  String get remindWeightNote => '7 सान गिलिरथि लिराखै जायोब्लाल’';

  @override
  String get remindCheckIn => 'मोनफा नै हप्थायाव थांखि नायबिजिरनाय';

  @override
  String get remindCheckInNote => 'थोजासे जानाय आरो गिलिरथि लिरनाय थायोब्लाल’';

  @override
  String get remindBackup => 'दानसेयाव खेबसे बेकआप';

  @override
  String get remindBackupNote => 'जोबथा बेकआपनि उनाव गोदान जानाय थायोब्लाल’';

  @override
  String get remindBlocked =>
      'नोंथांनि फोना CaloLens नि नटिफिकेसन दिन्थिया। फोननि सेटिङाव गनायथि होदो।';

  @override
  String get remindTest => 'टेस्ट दैथायहरदो';

  @override
  String get remindTestTitle => 'बेयो मोनसे टेस्ट';

  @override
  String get remindTestBody => 'नोंथांनि गोसोखांहोनाया बे बायदि नुजागोन।';

  @override
  String get remindMissing => 'गोसोखांहोनाया फैयाखै?';

  @override
  String get remindMissingBody =>
      'खायसे फोना बेटारि बांचायनो थाखाय गोसोखांहोनायखौ होबथायो। फोननि सेटिं खेवदो, CaloLens खौ सायख’दो, आरो बेखौ गावनो गाव जागायनो आरो बेटारिनि सिमा गैयै सोलिनो गनायथि होदो। गोसोखांहोनाया 1 घन्टा सिम उनावबो फैनो हागौ।';

  @override
  String get noticeMealBody => 'नोंथाङा मा जाबाय? बुंदो, एबा फटो लादो।';

  @override
  String get noticeWorkout => 'वर्कआउटनि सान';

  @override
  String noticeWorkoutBody(String name) {
    return 'उननि: $name';
  }

  @override
  String get noticeRest => 'जिरायनाया जोबबाय';

  @override
  String get noticeRestBody => 'दा उननि सेटनि सम';

  @override
  String get noticeWeight => 'गिलिरथि सुनायनि सम';

  @override
  String get noticeWeightBody =>
      'हप्थायाव खेबसेनो थोजासे। गिलिरथिया माबोरै सोलायगासिनो दं, बेनो गोनांथि।';

  @override
  String get noticeCheckIn => 'नै हप्था आबुं जाबाय';

  @override
  String get noticeCheckInBody =>
      'नोंथांनि थांखिया माबोरै थांगासिनो दं, नायदो।';

  @override
  String get noticeBackup => 'बेकआप सेभ खालामदो';

  @override
  String get noticeBackupBody => 'नोंथांनि डायेरिया बे फोनावल’ दं।';

  @override
  String get startRemind => 'आंनो जानायखौ गोसोखांहोदो';

  @override
  String restLeft(String time) {
    return 'जिरायनाय: $time';
  }

  @override
  String restOver(String time) {
    return 'जिरायनाया $time सिगां जोबबाय';
  }

  @override
  String restLength(String time) {
    return 'जिरायनाय $time। सोलायनो नारसिनदो।';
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
  String get startNew => 'केलरि साननाया नोंथांनि थाखाय गोदान नामा?';

  @override
  String get startNewYes => 'औ, आंनो बुंथिदो';

  @override
  String get startNewYesNote => '5 सुंद’ बिलाइ';

  @override
  String get startNewNo => 'आं सिगां केलरि सानबाय';

  @override
  String get startNewNoNote => 'जानायखौ माबोरै लिरो, बेखौल’';

  @override
  String get startEnergy => 'केलरिया मा?';

  @override
  String get startEnergyNote =>
      'एसे गोहो। आदारा बेखौ होयो आरो नोंथांनि देहाया बेखौ बाहायो, उन्दुनाय समावबो। एपाव बेखौ kcal लिरनाय दं।';

  @override
  String get startEnergySame =>
      'मोनसे सामोस थावाव जेसेबां गोहो दं, बेफोरनि मोनफायाव आन्दाजि एसेबांनो गोहो दं:';

  @override
  String get startBalance => 'खम, एखे एबा बांसिन जानाय?';

  @override
  String get startBalanceNote =>
      'नोंथांनि देहाया जेसेबां बाहायो, बेजों रुजुनानै।';

  @override
  String get startLess => 'खम';

  @override
  String get startSame => 'एखे';

  @override
  String get startMore => 'बांसिन';

  @override
  String get startLessNote =>
      'माखासे हप्थायाव नोंथांनि गिलिरथिया लासै लासै खमायो।';

  @override
  String get startSameNote => 'नोंथांनि गिलिरथिया आन्दाजि एखे थायो।';

  @override
  String get startMoreNote =>
      'माखासे हप्थायाव नोंथांनि गिलिरथिया लासै लासै बांयो।';

  @override
  String get startOneDay =>
      'सानसेयाव जोबोद एसेल’ सोलायो। संख्रि आरो दैजोंबो गिलिरथिया खमायो एबा बांयो।';

  @override
  String get startThree => 'जों प्रोटिन, कार्ब आरो फेट।';

  @override
  String get startThreeNote =>
      'आदाराव जों गलायनानै दं। एपनि गासै जायगायाव जोंनि गाबखौ नुगोन।';

  @override
  String get startProtein =>
      'देहाखौ बानायो आरो फाहामो। दालि, दही, दावदै, पनीर, ना।';

  @override
  String get startCarbs => 'गोख्रै मोननाय गोहो। ओंखाम, रुटि, फिथाइ, सिनि।';

  @override
  String get startFatIs => 'एसे जायगायाव गोबां गोहो। थाव, घिउ, बादाम।';

  @override
  String get startDay => 'सानसेयाव मोनसे अनजिमा';

  @override
  String get startDayNote =>
      'सानसेयाव आन्दाजि बेसेबां जानांगौ, बेखौ नोंथांनि थांखिया दिन्थियो। बेयो मोनसे बिदिन्थिल’।';

  @override
  String startDayOf(Object kcal) {
    return '$kcal नि गेजेराव';
  }

  @override
  String get startDayWeek =>
      'एसे खम एबा बांसिन जायोब्लाबो मोजां। सानसेखौ नङा, आबुं हप्थाखौ सानो।';

  @override
  String startLog(Object log) {
    return 'जानायनि उनाव “$log” खौ नारसिनदो';
  }

  @override
  String get startLogNote =>
      'बेयो एपनि गाहायाव थानाय गोथां गाबनि बाटन। बेयाव नाजादो। जेबो सेभ जाया।';

  @override
  String get startLogEmpty => 'बेयाव दासिम जेबो गैया';

  @override
  String get startWay => 'मोनसे राहा सायख’दो';

  @override
  String get startWayNote =>
      'गारां आरो फटोनि थाखाय मोनसे AI सेवानि साबि नांगौ। बेनि सोमोन्दै जों उनाव बुंगोन।';

  @override
  String get startCheck => 'नायबिजिरदो';

  @override
  String get startCheckSaid => 'नोंथाङा बुंबाय: “दालि आरो मोननै रुटि।”';

  @override
  String get startCheckPhoto => 'नोंथाङा गावनि थोरसिनि फटो लाबाय।';

  @override
  String get startCheckSearch => 'नोंथाङा “दालि” लिरबाय।';

  @override
  String get startCheckScan => 'नोंथाङा केमेराखौ पेकेटनि फारसे दोनबाय।';

  @override
  String get startCheckNote =>
      'केलरिया आदारनि फारिलाइनिफ्राय फैयो। एपाव आदार एबा बेनि बिबांखौ सोलायनो थाखाय आदारखौ नारसिनदो।';

  @override
  String get startLogged => 'एसेबांल’।';

  @override
  String get startLoggedNote =>
      'मोनफा जानाय, नास्था आरो लोंनायनि उनाव एखेबादिनो। जेबो लिरियै थानायनिख्रुइ आन्दाजै लिरनाया मोजांसिन।';

  @override
  String get startOtherWay => 'गुबुन राहाजों नाजादो';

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
