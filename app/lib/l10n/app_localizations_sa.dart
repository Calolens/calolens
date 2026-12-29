// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Sanskrit (`sa`).
class AppLocalizationsSa extends AppLocalizations {
  AppLocalizationsSa([String locale = 'sa']) : super(locale);

  @override
  String get today => 'अद्य';

  @override
  String get yesterday => 'ह्यः';

  @override
  String get diary => 'दैनन्दिनी';

  @override
  String get trends => 'प्रवृत्तयः';

  @override
  String get settings => 'विन्यासाः';

  @override
  String get slotBreakfast => 'प्रातराशः';

  @override
  String get slotLunch => 'मध्याह्नभोजनम्';

  @override
  String get slotSnack => 'अल्पाहारः';

  @override
  String get slotDinner => 'रात्रिभोजनम्';

  @override
  String kcal(String value) {
    return '$value kcal';
  }

  @override
  String get protein => 'प्रोटीनम्';

  @override
  String get carbs => 'कार्बोहाइड्रेटम्';

  @override
  String get fatName => 'वसा';

  @override
  String get fiber => 'खाद्यतन्तुः';

  @override
  String get energy => 'ऊर्जा';

  @override
  String unitPiece(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'खण्डमितम्',
      one: 'खण्डमितम्',
    );
    return '$_temp0';
  }

  @override
  String unitKatori(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'कटोरीमितम्',
      one: 'कटोरीमितम्',
    );
    return '$_temp0';
  }

  @override
  String unitBowl(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'पात्रमितम्',
      one: 'पात्रमितम्',
    );
    return '$_temp0';
  }

  @override
  String unitCup(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'चषकमितम्',
      one: 'चषकमितम्',
    );
    return '$_temp0';
  }

  @override
  String unitGlass(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'काचचषकमितम्',
      one: 'काचचषकमितम्',
    );
    return '$_temp0';
  }

  @override
  String unitPlate(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'स्थालिकामितम्',
      one: 'स्थालिकामितम्',
    );
    return '$_temp0';
  }

  @override
  String unitLadle(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'दर्वीमितम्',
      one: 'दर्वीमितम्',
    );
    return '$_temp0';
  }

  @override
  String get unitTablespoon => 'महाचमसमितम्';

  @override
  String get unitTeaspoon => 'लघुचमसमितम्';

  @override
  String unitSlice(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'शकलमितम्',
      one: 'शकलमितम्',
    );
    return '$_temp0';
  }

  @override
  String unitServing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'परिवेषणमितम्',
      one: 'परिवेषणमितम्',
    );
    return '$_temp0';
  }

  @override
  String get fatNone => 'नास्ति';

  @override
  String get fatLittle => 'अल्पम्';

  @override
  String get fatNormal => 'सामान्यम्';

  @override
  String get fatLots => 'अधिकम्';

  @override
  String get fatQuestion => 'कियत् तैलं, घृतं, नवनीतं वा?';

  @override
  String get sourceUsda => 'USDA';

  @override
  String get sourceUk => 'UK-खाद्यदत्तांशः';

  @override
  String get sourceRecipe => 'अस्माकं पाकविधिः, अनुमानम्';

  @override
  String get sourceOff => 'Open Food Facts';

  @override
  String get sourceUser => 'भवदीयं खाद्यम्';

  @override
  String get sourceAi => 'AI-अनुमानम्';

  @override
  String get cancel => 'निरस्यतु';

  @override
  String get save => 'रक्षतु';

  @override
  String get done => 'सम्पन्नम्';

  @override
  String get undo => 'पूर्ववत् करोतु';

  @override
  String get delete => 'विलोपयतु';

  @override
  String get remove => 'अपनयतु';

  @override
  String get add => 'योजयतु';

  @override
  String get search => 'अन्विष्यतु';

  @override
  String get clear => 'रिक्तं करोतु';

  @override
  String get tryAgain => 'पुनः प्रयतताम्';

  @override
  String mealsLogged(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'लिखितानि भोजनानि',
      one: 'लिखितं भोजनम्',
    );
    return '$_temp0';
  }

  @override
  String get setGoal => 'दैनिकलक्ष्यं निर्धारयतु';

  @override
  String copyPreviousDay(int count, String day) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$day: भोजनप्रतिलिपिं करोतु ($count)',
      one: '$day: $count भोजनस्य प्रतिलिपिं करोतु',
    );
    return '$_temp0';
  }

  @override
  String copied(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'भोजनप्रतिलिपिः कृता ($count)',
      one: '$count भोजनस्य प्रतिलिपिः कृता',
    );
    return '$_temp0';
  }

  @override
  String get logSpeak => 'वदतु टङ्कयतु वा';

  @override
  String get logPhoto => 'चित्रम्';

  @override
  String get logSearch => 'अन्वेषणम्';

  @override
  String added(String food) {
    return '$food इति योजितम्';
  }

  @override
  String get amount => 'परिमाणम्';

  @override
  String amountInvalid(String least, String most) {
    return '$least तः $most पर्यन्तं परिमाणं टङ्कयतु।';
  }

  @override
  String get addFavourite => 'प्रियेषु योजयतु';

  @override
  String get removeFavourite => 'प्रियेभ्यः अपनयतु';

  @override
  String get searchHint => 'खाद्यानि अन्विष्यतु';

  @override
  String get favourites => 'प्रियाणि';

  @override
  String get recent => 'सद्यस्कानि';

  @override
  String get searchFailed => 'अन्वेषणं सफलं न अभवत्।';

  @override
  String noResults(String query) {
    return '“$query” इति किमपि न लब्धम्';
  }

  @override
  String get addOwnFood => 'स्वीयं खाद्यं योजयतु';

  @override
  String get editFood => 'खाद्यं सम्पादयतु';

  @override
  String get notANumber => 'सङ्ख्यां टङ्कयतु।';

  @override
  String get valuesImplausible =>
      'एतेषां भारः खाद्यस्य भारात् अपि अधिकः। सङ्ख्याः परिशीलयतु।';

  @override
  String get aiEstimateNote =>
      'एताः सङ्ख्याः AI-अनुमानं सन्ति, न तु खाद्यदत्तांशकोशात् प्राप्ताः। रक्षणात् पूर्वं ताः परिशीलयतु।';

  @override
  String get foodName => 'खाद्यस्य नाम';

  @override
  String get usualMeasure => 'सामान्यमात्रा';

  @override
  String get speakTitle => 'वदतु टङ्कयतु वा';

  @override
  String get speakHint => '2 इडली, साम्बारः, शर्करासहिता फिल्टर-काफी च';

  @override
  String get listeningStops => 'Listening. It stops when you are quiet.';

  @override
  String transcribing(String provider) {
    return '$provider भवदीयं भाषणं लेखरूपेण परिवर्तयति';
  }

  @override
  String analysing(String provider) {
    return '$provider खाद्यानि अन्विष्यति';
  }

  @override
  String get matching => 'खाद्यानि अन्विष्यन्ते';

  @override
  String get speakNeedsProvider => 'AI-सेवादाता आवश्यकः। चेतुं स्पृशतु।';

  @override
  String get micDenied =>
      'ध्वनिग्राहकस्य (माइक) उपयोगाय CaloLens इत्यस्य अनुमतिः नास्ति। दूरवाण्याः विन्यासेषु अनुमतिं ददातु, अथवा भोजनं टङ्कयतु।';

  @override
  String get micFailed => 'पुनः प्रयतताम्, अथवा भोजनं टङ्कयतु।';

  @override
  String get noFoodInText =>
      'अत्र किमपि खाद्यं न लब्धम्। व्यञ्जनानां नामानि ददातु, यथा “2 इडली साम्बारः च”।';

  @override
  String get workOffline => 'अस्यां दूरवाण्याम् अन्विष्यतु';

  @override
  String get findFoods => 'खाद्यानि अन्विष्यतु';

  @override
  String get staysOnPhone =>
      'अस्यां दूरवाण्याम् अन्विष्टम्। किमपि न प्रेष्यते।';

  @override
  String textGoesTo(String provider) {
    return 'भवदीयाः शब्दाः भवदीयया कुञ्चिकया $provider इत्यत्र गच्छन्ति।';
  }

  @override
  String get openAiSettings => 'AI-विन्यासान् उद्घाटयतु';

  @override
  String get photoTitle => 'भोजनचित्रम्';

  @override
  String get photoTips => 'किञ्चित् उपरिष्टात्, उत्तमे प्रकाशे।';

  @override
  String get camera => 'कैमरा';

  @override
  String get gallery => 'चित्रसङ्ग्रहः';

  @override
  String get noteOptional => 'टिप्पणी (ऐच्छिकी)';

  @override
  String get noteHint => 'घृते पक्वम्, अर्धं खादितम्';

  @override
  String get cameraFailed =>
      'पुनः प्रयतताम्, अथवा चित्रसङ्ग्रहात् चित्रं चिनोतु।';

  @override
  String get photoUnreadable =>
      'एतां सञ्चिकां चित्ररूपेण पठितुम् अनुप्रयोगः न शक्नोति।';

  @override
  String get noFoodInPhoto =>
      'अन्येन चित्रेण प्रयतताम्, अथवा खाद्यम् अन्विष्यतु।';

  @override
  String photoGoesTo(String provider) {
    return 'चित्रं भवदीयया कुञ्चिकया $provider इत्यत्र गच्छति, स्थानसूचनां विना।';
  }

  @override
  String get mealPhoto => 'भवदीयं भोजनचित्रम्';

  @override
  String get reviewTitle => 'भोजनं परिशीलयतु';

  @override
  String get editMeal => 'भोजनं सम्पादयतु';

  @override
  String pleaseCheck(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'परिशीलनीयानि: $count',
      one: 'कृपया परिशीलयतु',
    );
    return '$_temp0';
  }

  @override
  String get decisionsFailed =>
      'AI मध्ये एव स्थगितम्, अतः प्रत्येकं खाद्यं परिशीलयतु।';

  @override
  String youSaid(String text) {
    return '“$text”';
  }

  @override
  String get workedOutHere => 'अस्यां दूरवाण्यां गणितम्';

  @override
  String sentTo(String provider) {
    return 'भवदीयया कुञ्चिकया $provider इत्यत्र प्रेषितम्';
  }

  @override
  String get addFood => 'खाद्यं योजयतु';

  @override
  String get photoLimits =>
      'चित्रे गुप्तं तैलम् अधः स्थितं खाद्यं वा न दृश्यते, अतः परिमाणानि अनुमानानि सन्ति।';

  @override
  String removed(String food) {
    return '$food इति अपनीतम्';
  }

  @override
  String get mealDeleted => 'भोजनं विलोपितम्';

  @override
  String get mealNotDeleted => 'भोजनं न विलोपितम्। पुनः प्रयतताम्।';

  @override
  String get changeFood => 'खाद्यं परिवर्तयतु';

  @override
  String heardAs(String name) {
    return '“$name” इत्यतः';
  }

  @override
  String askFood(String name) {
    return 'एतेषु “$name” कतमत्?';
  }

  @override
  String get somethingElse => 'अन्यत् किमपि';

  @override
  String get askAmount => 'तत् कियत् आसीत्?';

  @override
  String get askHidden => 'कश्चन भागः गुप्तः स्यात्। तत् कियत् आसीत्?';

  @override
  String noMatch(String name) {
    return '“$name” इति किमपि न लब्धम्';
  }

  @override
  String chooseFirst(String name) {
    return '“$name” इत्यस्य कृते खाद्यं चिनोतु, अथवा तत् अपनयतु।';
  }

  @override
  String askForEstimate(String provider) {
    return '$provider इत्यत्र अनुमानं पृच्छतु';
  }

  @override
  String rangeAndMacros(String low, String high, String protein) {
    return 'प्रायः $low तः $high पर्यन्तं, प्रोटीनम् $protein g';
  }

  @override
  String get saveMeal => 'भोजनं रक्षतु';

  @override
  String get mealMissing =>
      'एतत् भोजनम् इतः परं भवदीयायां दैनन्दिन्यां नास्ति।';

  @override
  String get savedTitle => 'भोजनं रक्षितम्';

  @override
  String get writingSummary => 'सारांशः लिख्यते';

  @override
  String writtenBy(String provider) {
    return 'भवदीयाः दृढीकृताः सङ्ख्याः आधृत्य $provider इत्यनेन लिखितः';
  }

  @override
  String get readAloud => 'उच्चैः पठतु';

  @override
  String get preparingVoice => 'ध्वनिः सज्जीक्रियते';

  @override
  String summaryPlain(String foods) {
    return 'भोजनं लिखितम्: $foods।';
  }

  @override
  String summaryTemplate(
    String foods,
    String kcal,
    String protein,
    String carbs,
    String fat,
  ) {
    return '$foods: $kcal kcal, प्रोटीनम् $protein g, कार्बोहाइड्रेटम् $carbs g, वसा $fat g।';
  }

  @override
  String get lookUp => 'अन्विष्यतु';

  @override
  String get barcodeInvalid =>
      'खाद्यस्य बारकोडे 8 तः 14 पर्यन्तम् अङ्काः भवन्ति।';

  @override
  String get barcodeOffline =>
      'अन्तर्जालसम्पर्कं परिशीलयतु। पूर्वं स्कैन् कृताः उत्पादाः अन्तर्जालं विना अपि लभ्यन्ते।';

  @override
  String get barcodeUnavailable =>
      'Open Food Facts उत्तरं न ददाति। पश्चात् पुनः प्रयतताम्।';

  @override
  String get barcodeOff =>
      'एषः उत्पादः भवदीयायां दूरवाण्यां रक्षितः नास्ति। अन्वेषणे केवलं बारकोडसङ्ख्या Open Food Facts इत्यत्र प्रेष्यते।';

  @override
  String lastDays(int count) {
    return '$count दिनानि';
  }

  @override
  String get trendsEmpty => 'एतत् पृष्ठं पूरयितुं कानिचन भोजनानि लिखतु।';

  @override
  String get weight => 'शरीरभारः';

  @override
  String weightInvalid(String least, String most) {
    return '$least तः $most पर्यन्तं शरीरभारं टङ्कयतु।';
  }

  @override
  String get goalTitle => 'दैनिकलक्ष्यम्';

  @override
  String get goalCalculate => 'गणयतु';

  @override
  String get goalOwn => 'मम सङ्ख्या';

  @override
  String get dailyEnergy => 'मम लक्ष्यम्';

  @override
  String get age => 'वयः';

  @override
  String get height => 'औन्नत्यम्';

  @override
  String get sex => 'लिङ्गम्';

  @override
  String get sexHelp =>
      'केवलं सूत्रस्य कृते। उत्तरं विना तत्र मध्यमं मानम् उपयुज्यते।';

  @override
  String get female => 'स्त्री';

  @override
  String get male => 'पुरुषः';

  @override
  String get preferNotToSay => 'उत्तरं नास्ति';

  @override
  String get activity => 'मम शारीरिकक्रिया';

  @override
  String get activitySedentary => 'प्रायः उपवेशनम्';

  @override
  String get pace => 'मम इच्छा';

  @override
  String get goalAdultsOnly =>
      'एतत् गणनासाधनं प्रौढानां कृते निर्मितम्। यदि भवदीयं वयः 18 वर्षेभ्यः न्यूनं तर्हि कृपया वैद्यम् आहारविशेषज्ञं वा पृच्छतु।';

  @override
  String perDay(String kcal) {
    return 'प्रतिदिनं $kcal kcal';
  }

  @override
  String maintenance(String kcal) {
    return 'भवदीयः ऊर्जाव्ययः सम्भवतः प्रतिदिनं प्रायः $kcal kcal अस्ति।';
  }

  @override
  String warnFloor(String kcal) {
    return 'अनुप्रयोगः $kcal kcal इत्यतः न्यूनं लक्ष्यं न निर्धारयति। इतः न्यूनं खादितुं वैद्येन सह योजना करणीया।';
  }

  @override
  String get warnDeficit =>
      'एतत् भवदीयात् सम्भावितात् ऊर्जाव्ययात् बहु न्यूनम्। मन्दतरा गतिः पालयितुं सुकरा।';

  @override
  String get warnUnderweight =>
      'औन्नत्यस्य अनुपातेन भवदीयः शरीरभारः पूर्वम् एव न्यूनः अस्ति। इतोऽपि न्यूनीकरणात् पूर्वं कृपया वैद्येन सह सम्भाषणं करोतु।';

  @override
  String get notMedical =>
      'CaloLens अनुमानानि ददाति, न तु वैद्यकीयम् उपदेशम्। गर्भावस्था, रोगः, आहारविकारस्य पूर्वानुभवः वा अस्ति चेत् कृपया प्रथमं विशेषज्ञं पृच्छतु।';

  @override
  String get saveGoal => 'लक्ष्यं रक्षतु';

  @override
  String get inUse => 'उपयोगे';

  @override
  String get offlineNow => 'केवलम् एषा दूरवाणी';

  @override
  String agreeAgain(String provider) {
    return 'पुनः सम्मतिदानपर्यन्तं $provider प्रतीक्षते';
  }

  @override
  String get customServer => 'भवदीयः सर्वरः';

  @override
  String get sarvamNote => 'सर्वाणि कार्याणि, भारतीयभाषाणां कृते निर्मितम्';

  @override
  String get openaiNote => 'चित्राणि भाषणं च, उच्चैः पठनं नास्ति';

  @override
  String get anthropicNote => 'चित्राणि लेखः च, भाषणं नास्ति';

  @override
  String get customNote => 'OpenAI-अनुरूपः कोऽपि सङ्केतः';

  @override
  String get sarvamData =>
      'चित्राणां कृते Sarvam इत्यत्र स्थापितानि मुक्तप्रतिमानानि उपयुज्यन्ते। प्रशिक्षणविषये Sarvam इत्यस्य लेख्यानि परस्परं विरुद्धानि। तस्य गोपनीयतानीतिः वदति यत् यावत् भवदीयः निषेधः नास्ति तावत् सामग्री उपयुज्यते। तस्य अनुज्ञापत्रं वदति यत् यावत् भवदीया अनुमतिः नास्ति तावत् सा न उपयुज्यते। भवदीयायां Sarvam-लेखायां तं विन्यासं परिशीलयतु।';

  @override
  String get openaiData =>
      'भवदीयः दत्तांशः कियत्कालं रक्ष्यते कथं च उपयुज्यते इति OpenAI इत्यस्य स्वीयाः नियमाः निर्णयन्ति। सम्मतिदानात् पूर्वं तस्य गोपनीयतानीतिं पठतु।';

  @override
  String get anthropicData =>
      'भवदीयः दत्तांशः कियत्कालं रक्ष्यते कथं च उपयुज्यते इति Anthropic इत्यस्य स्वीयाः नियमाः निर्णयन्ति। पूर्वनिर्धारितप्रतिमानस्य कृते 30 दिनानि यावत् दत्तांशरक्षणम् आवश्यकम्। सम्मतिदानात् पूर्वं तस्य गोपनीयतानीतिं पठतु।';

  @override
  String get customData =>
      'यः एतं सर्वरं चालयति सः भवदीयां प्रेषितां सामग्रीं पठितुं शक्नोति। केवलं विश्वसनीयस्य सर्वरस्य उपयोगं करोतु।';

  @override
  String get sendsPhoto =>
      'विश्लेषणाय चितानि भोजनचित्राणि, लघूकृतानि स्थानसूचनारहितानि च';

  @override
  String get sendsVoice =>
      'ध्वनिमुद्रणानि, यानि एषा दूरवाणी प्रेषणानन्तरं सद्यः विलोपयति';

  @override
  String get sendsNumbers =>
      'भवदीयः टङ्कितः लेखः मुख्याहारः च। सारांशाय: रक्षितं भोजनं, दिनस्य योगः, भवदीयं लक्ष्यं च';

  @override
  String get neverSends =>
      'कदापि न: भवदीयः शरीरभारः, अन्येषां दिनानां भोजनानि वा';

  @override
  String get getKey => 'कुञ्चिकां प्राप्नोतु';

  @override
  String get readPrivacyPolicy => 'गोपनीयतानीतिः';

  @override
  String get serverAddress => 'सर्वरस्य सङ्केतः';

  @override
  String get apiKey => 'API-कुञ्चिका';

  @override
  String get apiKeyOptional => 'API-कुञ्चिका, यदि अस्ति';

  @override
  String get keySaved =>
      'कुञ्चिका रक्षिता अस्ति। तां यथावत् स्थापयितुं रिक्तं त्यजतु।';

  @override
  String get keyStored =>
      'केवलम् अस्याः दूरवाण्याः सुरक्षितसङ्ग्रहे रक्ष्यते। उपयोगस्य मूल्यं भवदीयः सेवादाता गृह्णाति।';

  @override
  String get jobPhoto => 'चित्राणि';

  @override
  String get jobText => 'शब्दाः';

  @override
  String get jobPhotoDecision => 'चित्रात् चयनम्';

  @override
  String get jobTextDecision => 'शब्देभ्यः चयनम्';

  @override
  String get jobSummary => 'सारांशाः';

  @override
  String get jobSpeech => 'भाषणात् लेखः';

  @override
  String get jobVoice => 'उच्चैः पठनम्';

  @override
  String get adultConfirm => 'मम वयः 18 वर्षाणि ततोऽधिकं वा अस्ति';

  @override
  String consent(String provider) {
    return 'एतं दत्तांशं $provider इत्यत्र प्रेषयितुं सम्मतिं ददामि';
  }

  @override
  String get httpsNeeded => 'https:// इत्यनेन आरभमाणं सङ्केतं टङ्कयतु';

  @override
  String get modelNeeded =>
      'एषः सर्वरः सूचीं न दत्तवान्। प्रतिमानस्य नाम टङ्कयतु।';

  @override
  String get keyNeeded => 'API-कुञ्चिकां टङ्कयतु।';

  @override
  String get checkingKey => 'कुञ्चिका परिशील्यते';

  @override
  String get checkAndUse => 'कुञ्चिकां परिशील्य उपयोजयतु';

  @override
  String providerReady(String provider) {
    return '$provider इति सज्जम्';
  }

  @override
  String get keyRemoved => 'कुञ्चिका अस्याः दूरवाण्याः अपनीता';

  @override
  String get removeKey => 'कुञ्चिकां सम्मतिं च अपनयतु';

  @override
  String errorAuth(String provider) {
    return '$provider इत्यनेन कुञ्चिका न स्वीकृता। सा सम्पूर्णा अद्यापि सक्रिया च अस्ति वा इति परिशीलयतु।';
  }

  @override
  String errorPayment(String provider) {
    return '$provider इत्यत्र भवदीयायां लेखायां धनं समाप्तम्।';
  }

  @override
  String errorRateLimited(String provider) {
    return 'भवदीयायाः लेखायाः $provider इत्यत्र अत्यधिकाः अनुरोधाः गच्छन्ति। एकं निमेषं प्रतीक्ष्य पुनः प्रयतताम्।';
  }

  @override
  String errorModel(String provider) {
    return 'अनुप्रयोगे निर्धारितं प्रतिमानं $provider न जानाति। अन्यत् चिनोतु।';
  }

  @override
  String errorRefused(String provider) {
    return '$provider इत्यनेन उत्तरदानं निराकृतम्। अन्यथा प्रयतताम्।';
  }

  @override
  String get errorTooLarge =>
      'प्रेषणाय एतत् अतिविशालम्। लघुतरेण चित्रेण प्रयतताम्।';

  @override
  String errorNetwork(String provider) {
    return '$provider इत्यनेन सह सम्पर्कः न अभवत्। अन्तर्जालसम्पर्कं परिशीलयतु।';
  }

  @override
  String errorTimeout(String provider) {
    return '$provider इत्यस्य उत्तरे अतिविलम्बः अभवत्। पुनः प्रयतताम्।';
  }

  @override
  String get errorNoSpeech =>
      'दूरवाणीं समीपे धृत्वा पुनः प्रयतताम्, अथवा भोजनं टङ्कयतु।';

  @override
  String errorBadResponse(String provider) {
    return '$provider इत्यस्य उत्तरम् अनुप्रयोगः उपयोक्तुं न शक्तवान्। पुनः प्रयतताम्।';
  }

  @override
  String errorServer(String provider) {
    return '$provider इत्यत्र अधुना समस्या अस्ति। पश्चात् पुनः प्रयतताम्।';
  }

  @override
  String get errorNotFood => 'AI एतत् खाद्यं न जानाति। तत् स्वयं योजयतु।';

  @override
  String get errorCancelled => 'स्थगितम्।';

  @override
  String get backupTitle => 'सुरक्षाप्रतिः';

  @override
  String get backupIntro =>
      'सुरक्षितं स्थापयितुं नूतनां दूरवाणीं नेतुं वा एका सञ्चिका।';

  @override
  String get passphrase => 'कूटवाक्यम्';

  @override
  String get passphraseAgain => 'तदेव पुनः';

  @override
  String passphraseShort(int count) {
    return 'न्यूनातिन्यूनं $count अक्षराणि टङ्कयतु।';
  }

  @override
  String get passphraseMismatch => 'द्वे कूटवाक्ये परस्परं भिन्ने स्तः।';

  @override
  String get passphraseNeeded => 'सुरक्षाप्रतेः कूटवाक्यं टङ्कयतु।';

  @override
  String get passphraseWarning =>
      'नष्टं कूटवाक्यं कोऽपि पुनः प्राप्तुं न शक्नोति। तत् कुत्रचित् सुरक्षिते स्थाने लिखतु।';

  @override
  String get showPassphrase => 'कूटवाक्यं दर्शयतु';

  @override
  String get hidePassphrase => 'कूटवाक्यं गोपयतु';

  @override
  String get createBackup => 'सञ्चिकां रक्षतु';

  @override
  String get restoreBackup => 'पुनः स्थापयतु';

  @override
  String get backupNotABackup =>
      'एषा CaloLens-सुरक्षाप्रतिः नास्ति। अन्यां सञ्चिकां चिनोतु।';

  @override
  String get backupTooNew =>
      'एषा सुरक्षाप्रतिः नूतनतरात् संस्करणात् आगता। प्रथमं CaloLens अद्यतनं करोतु।';

  @override
  String get backupWrongPassphrase =>
      'कूटवाक्यम् अशुद्धम्, अथवा सञ्चिका परिवर्तिता।';

  @override
  String get backupDamaged =>
      'सुरक्षाप्रतिः दूषिता अस्ति। किमपि न परिवर्तितम्।';

  @override
  String get summaries => 'सारांशाः';

  @override
  String get aiSummaries => 'AI-सारांशाः';

  @override
  String get aiSummariesNote =>
      'भवदीयाः दृढीकृताः सङ्ख्याः आधृत्य AI-सेवादात्रा लिखिताः';

  @override
  String get summaryLanguage => 'सारांशस्य भाषा';

  @override
  String get foodISeeMost => 'मम मुख्याहारः';

  @override
  String get southIndian => 'दक्षिणभारतीयः';

  @override
  String get northIndian => 'उत्तरभारतीयः';

  @override
  String get privacyAndNumbers => 'गोपनीयता सङ्ख्याः च';

  @override
  String get hideNumbers => 'सङ्ख्याः गोपयतु';

  @override
  String get hideNumbersNote => 'कैलरीमानम् अदृष्ट्वा खादितं लिखतु';

  @override
  String get keepPhotos => 'भोजनचित्राणि रक्षतु';

  @override
  String get keepPhotosNote =>
      'केवलम् अस्यां दूरवाण्याम्। प्रत्येकं चित्रं विलोपयितुं शक्यते।';

  @override
  String get barcodeLookup => 'संवेष्टितानि खाद्यानि अन्तर्जाले अन्विष्यतु';

  @override
  String get barcodeLookupNote =>
      'बारकोडसङ्ख्याम्, अथवा यं शब्दम् अन्विष्यति तम्, Open Food Facts इत्यत्र प्रेषयति';

  @override
  String get dataTitle => 'दत्तांशः';

  @override
  String get aiActivity => 'AI प्रति किं प्रेषितम्';

  @override
  String get privacyIntro =>
      'एषा सूची भवदीयायां दूरवाण्यां तिष्ठति। चित्राणि ध्वनिमुद्रणानि च तस्यां न रक्ष्यन्ते।';

  @override
  String get nothingSent => 'सूची रिक्ता अस्ति।';

  @override
  String requests(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'अनुरोधाः: $count',
      one: '$count अनुरोधः',
    );
    return '$_temp0';
  }

  @override
  String get latestRequests => 'नूतनतमाः अनुरोधाः';

  @override
  String get failed => 'विफलः';

  @override
  String get kindPhoto => 'भोजनस्य चित्रम्';

  @override
  String get kindText => 'टङ्किताः उक्ताः वा शब्दाः';

  @override
  String get kindDecide => 'भोजनविषये प्रश्नाः';

  @override
  String get kindSummary => 'सारांशाय भोजनस्य सङ्ख्याः';

  @override
  String get kindSpeech => 'ध्वनिमुद्रणम्';

  @override
  String get kindVoice => 'उच्चैः पठनाय सारांशलेखः';

  @override
  String get kindEstimate => 'खाद्यस्य नाम';

  @override
  String get deleteHistory => 'एतम् इतिहासं विलोपयतु';

  @override
  String get deleteHistoryBody =>
      'सेवादात्रा यत् रक्षितं स्यात् तत् अस्य विलोपनेन न विलुप्यते।';

  @override
  String get sourcesTitle => 'दत्तांशः अनुज्ञापत्राणि च';

  @override
  String get usdaBody =>
      'बहूनि मूलभूतानि खाद्यानि अमेरिकादेशस्य कृषिविभागात् (USDA) आगच्छन्ति। एषः दत्तांशः सार्वजनिकक्षेत्रे (CC0) अस्ति। USDA एतम् अनुप्रयोगं न अनुमोदयति।';

  @override
  String get recipesTitle => 'CaloLens-पाकविधयः';

  @override
  String get recipesBody =>
      'भारतीयव्यञ्जनानां गणना अस्माकं पाकविधिभिः, USDA-दत्तांशस्य UK-दत्तांशस्य च घटकैः क्रियते। एते पाकविधयः प्रथमप्रारूपाणि सन्ति, ये अद्यापि केनापि तोलयित्वा न परिशीलिताः। भवदीयः पाकः बहु भिन्नः भवितुम् अर्हति, विशेषतः तैलस्य विषये।';

  @override
  String get offBody =>
      'संवेष्टितानि खाद्यानि Open Food Facts इत्यतः तस्य स्वयंसेवकेभ्यः च आगच्छन्ति, Open Database License (ODbL) इति अनुज्ञापत्रस्य अधीनानि। तानि अन्येभ्यः खाद्येभ्यः पृथक् रक्ष्यन्ते।';

  @override
  String get rangesTitle => 'कैलरीणां न्यूनाधिकसीमायाः विषये';

  @override
  String get rangesBody =>
      'भोजनस्य परिशीलने या न्यूनाधिकसीमा दृश्यते सा परिकल्पना अस्ति, न तु मापितः दोषः: तोलितस्य खाद्यस्य प्रायः 10%, गृहमात्राणां 20%, टङ्कितानाम् उक्तानां वा परिमाणानां 25%, चित्राणां च 35%।';

  @override
  String databaseVersion(String version) {
    return 'खाद्यदत्तांशकोशः $version';
  }

  @override
  String get softwareLicences => 'तन्त्रांशस्य अनुज्ञापत्राणि';

  @override
  String get legalese => 'AGPL-3.0 इति अनुज्ञापत्रस्य अधीनः मुक्ततन्त्रांशः।';

  @override
  String get welcomeBody =>
      'भारतीयानाम् अन्येषां च भोजनानां कैलरीमानम्, अस्यां दूरवाण्यां कूटलेखनेन सुरक्षितम्। लेखा नास्ति, CaloLens-सर्वरः अपि नास्ति।';

  @override
  String get quickMatch => 'शीघ्रान्वेषणम्';

  @override
  String get quickMatchBody =>
      'अस्यां दूरवाण्यां चित्रात् व्यञ्जनानि सूचयति, AI-सेवादातारं विना, अन्तर्जालं विना च। उचितं व्यञ्जनं परिमाणं च स्वयं चिनोतु।';

  @override
  String get quickMatchAskBody =>
      'सञ्चिका Hugging Face इत्यतः आगच्छति, दूरवाण्यां च तावत् एव स्थानं गृह्णाति। यदि अन्तर्जालदत्तांशः सीमितः तर्हि Wi-⁠Fi इत्यस्य उपयोगं करोतु।';

  @override
  String get quickMatchFailed =>
      'अवतारणं स्थगितम्। अन्तर्जालसम्पर्कं परिशीलयतु, ततः परं यत्र स्थगितं तस्मात् स्थानात् अनुवर्तयतु।';

  @override
  String quickMatchRemove(int mb) {
    return 'अपनयतु ($mb MB)';
  }

  @override
  String get quickMatchUse => 'अस्यां दूरवाण्यां सूचयतु';

  @override
  String get quickMatchPick => 'एतेषु कतमत्?';

  @override
  String get quickMatchBroken =>
      'अस्यां दूरवाण्यां शीघ्रान्वेषणं कार्यं न अकरोत्। तत्स्थाने खाद्यम् अन्विष्यतु।';

  @override
  String get textSource =>
      'पोषणसारण्यः PaddlePaddle इत्यस्य PP-OCRv6 इत्यनेन पठ्यन्ते, यत् Apache 2.0 इति अनुज्ञापत्रस्य अधीनम् अस्ति। CaloLens इत्यनेन तत् दूरवाणीनां कृते परिवर्तितम्।';

  @override
  String get quickMatchSource =>
      'चित्रसूचनाः Google इत्यस्य SigLIP 2 इत्यनेन क्रियन्ते, यत् litert-community इत्यनेन दूरवाणीनां कृते परिवर्तितम्, Apache 2.0 इति अनुज्ञापत्रस्य अधीनम्।';

  @override
  String downloaded(int percent, int mb) {
    return '$mb MB मध्ये $percent%';
  }

  @override
  String get startFailedTitle => 'भवदीया दैनन्दिनी न उद्घाटिता';

  @override
  String get startFailed =>
      'अनुप्रयोगस्य दत्तांशस्य उद्घाटने दोषः अभवत्। भवदीया दैनन्दिनी न परिवर्तिता।';

  @override
  String get startKeyLost =>
      'यया कुञ्चिकया भवदीया दैनन्दिनी उद्घाट्यते सा नास्ति, अथवा न युज्यते। दूरवाण्याः पुनरारम्भः कदाचित् साहाय्यं करोति। भवदीया दैनन्दिनीसञ्चिका न परिवर्तिता।';

  @override
  String get startOver => 'नूतनां दैनन्दिनीम् आरभताम्';

  @override
  String get startOverTitle => 'नूतनां दैनन्दिनीम् आरब्धुम् इच्छति वा?';

  @override
  String get startOverBody =>
      'पुरातनी दैनन्दिनी पृथक् स्थाप्यते, न विलोप्यते, किन्तु अनुप्रयोगः इतः परं तां पठितुं न शक्नोति। यदि सुरक्षाप्रतेः सञ्चिका अस्ति तर्हि सा नूतनायां दैनन्दिन्यां पुनः स्थापयितुं शक्यते।';

  @override
  String get addAgain => 'पुनः योजयतु';

  @override
  String addedMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'योजितानि खाद्यानि: $count',
      one: '$count खाद्यं योजितम्',
    );
    return '$_temp0';
  }

  @override
  String addTo(String slot) {
    return '$slot इत्यत्र योजयतु';
  }

  @override
  String chosen(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'खाद्यानि: $count',
      one: '$count खाद्यम्',
    );
    return '$_temp0';
  }

  @override
  String lessOf(String food) {
    return '$food: न्यूनं करोतु';
  }

  @override
  String moreOf(String food) {
    return '$food: अधिकं करोतु';
  }

  @override
  String quickAdd(String food) {
    return '$food इति योजयतु';
  }

  @override
  String quickRemove(String food) {
    return '$food इति निष्कासयतु';
  }

  @override
  String get chooseDay => 'दिनं चिनोतु';

  @override
  String dayLogged(String day) {
    return '$day, किञ्चित् लिखितम्';
  }

  @override
  String get setGoalNote => 'प्रत्येकस्य दिनस्य तुलनां पश्यतु';

  @override
  String get tryExample => 'एतेषु एकेन प्रयतताम्';

  @override
  String get example1 => '2 इडली साम्बारः च';

  @override
  String get example2 => 'दाल 2 रोटी च';

  @override
  String get example3 => '1 स्थालिका चिकन-बिरयानी';

  @override
  String get log => 'लिखतु';

  @override
  String ofGrams(String grams) {
    return '$grams g मध्ये';
  }

  @override
  String get eatenToday => 'kcal अद्य खादितम्';

  @override
  String get eatenThen => 'kcal खादितम्';

  @override
  String kcalLeft(String kcal) {
    return '$kcal kcal अवशिष्टम्';
  }

  @override
  String kcalOver(String kcal) {
    return '$kcal kcal अधिकम्';
  }

  @override
  String goalOf(String kcal) {
    return 'लक्ष्यम् $kcal';
  }

  @override
  String get offlineChoice => 'केवलम् एषा दूरवाणी';

  @override
  String get offlineChoiceNote =>
      'किमपि न प्रेष्यते। टङ्कयतु, अन्विष्यतु, स्कैन् करोतु वा';

  @override
  String get aiOff => 'AI निष्क्रियम् अस्ति';

  @override
  String nowInUse(String provider) {
    return '$provider उपयोगे अस्ति';
  }

  @override
  String whatItGets(String provider) {
    return '$provider किं प्राप्नोति';
  }

  @override
  String get whatServerGets => 'भवदीयः सर्वरः किं प्राप्नोति';

  @override
  String get yourKey => 'भवदीया कुञ्चिका';

  @override
  String get yourServer => 'भवदीयः सर्वरः';

  @override
  String get paste => 'प्रतिलिपिं निवेशयतु';

  @override
  String get nothingToPaste =>
      'निवेशयितुं किमपि नास्ति। प्रथमं कुञ्चिकायाः प्रतिलिपिं करोतु।';

  @override
  String get showKey => 'कुञ्चिकां दर्शयतु';

  @override
  String get hideKey => 'कुञ्चिकां गोपयतु';

  @override
  String get modelName => 'प्रतिमानस्य नाम';

  @override
  String get modelNameHelp => 'सर्वरस्य सूचीतः चेतुं रिक्तं त्यजतु';

  @override
  String get checkAndSave => 'परिशील्य रक्षतु';

  @override
  String get tickBoth => 'अग्रे गन्तुम् उभे कोष्ठके चिह्नयतु';

  @override
  String get startDiary => 'मम दैनन्दिनीम् आरभताम्';

  @override
  String get quickMatchOffer => 'चित्रात् व्यञ्जनानि, अन्तर्जालं विना';

  @override
  String get quickMatchOn => 'सज्जम्, अन्तर्जालं विना कार्यं करोति';

  @override
  String get quickMatchStopped => 'न समाप्तम्';

  @override
  String downloadSize(int mb) {
    return '$mb MB अवतारयतु';
  }

  @override
  String get continueDownload => 'अवतारणम् अनुवर्तयतु';

  @override
  String get quickMatchRemoveTitle => 'शीघ्रान्वेषणम् अपनेतुम् इच्छति वा?';

  @override
  String quickMatchRemoveBody(int mb) {
    return 'पुनः उपयोगाय $mb MB पुनः अवतारणीयम्।';
  }

  @override
  String get whatDidYouEat => 'किं खादितम्?';

  @override
  String get typeHint => 'अथवा टङ्कयतु, यथा 3 दोसा चटनी च';

  @override
  String get speakReady => 'स्पृष्ट्वा वदतु';

  @override
  String get speakReadyNote => 'किं खादितम् इति स्वभाषया वदतु';

  @override
  String secondsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'अवशिष्टः समयः: $count सेकण्ड्',
      one: 'अवशिष्टः समयः: $count सेकण्ड्',
    );
    return '$_temp0';
  }

  @override
  String get writingDown => 'लिख्यते';

  @override
  String get speakInstead => 'तत्स्थाने वदतु';

  @override
  String get speakSetUp => 'भोजनं वदतु';

  @override
  String get speakAgain => 'पुनः वदतु';

  @override
  String get noMicrophone => 'ध्वनिग्राहकं निष्क्रियम् अस्ति';

  @override
  String get photoTipTitle => 'सम्पूर्णा स्थालिका चित्रे दृश्येत';

  @override
  String get photoLoading => 'सज्जीक्रियते';

  @override
  String get otherPhoto => 'अन्यत् चित्रं चिनोतु';

  @override
  String get newPhoto => 'नूतनं चित्रं गृह्णातु';

  @override
  String get photoReaders => 'भवदीयं चित्रं कः पठति?';

  @override
  String get photoAi => 'AI-सेवादाता';

  @override
  String get photoAiNote =>
      'प्रत्येकं खाद्यं तस्य परिमाणं च अन्विष्यति। भवदीया कुञ्चिका आवश्यकी।';

  @override
  String get searchTheFood => 'खाद्यानि अन्विष्यतु';

  @override
  String get noneOfThese => 'एतेषु किमपि न? अन्विष्यतु';

  @override
  String get noFoodTitle => 'किमपि खाद्यं न लब्धम्';

  @override
  String get cameraClosed => 'कैमरा न उद्घाटिता';

  @override
  String get lookingUp => 'अन्विष्यते';

  @override
  String get chooseAmount => 'परिमाणं चिनोतु';

  @override
  String get cameraStarting => 'कैमरा आरभ्यते';

  @override
  String get scannerDenied =>
      'कैमरायाः उपयोगाय CaloLens इत्यस्य अनुमतिः नास्ति। दूरवाण्याः विन्यासेषु अनुमतिं ददातु, अथवा सङ्ख्यां टङ्कयतु।';

  @override
  String get scannerFailed => 'पुनः प्रयतताम्, अथवा सङ्ख्यां टङ्कयतु।';

  @override
  String get lightOn => 'दीपं ज्वालयतु';

  @override
  String get lightOff => 'दीपं निर्वापयतु';

  @override
  String get barcodeDigits => '8 तः 14 अङ्काः';

  @override
  String get barcodeOffTitle => 'अन्तर्जाले अन्वेषणं निष्क्रियम् अस्ति';

  @override
  String get barcodeTurnOn => 'सक्रियं कृत्वा अन्विष्यतु';

  @override
  String get failedKey => 'कुञ्चिका कार्यं न करोति';

  @override
  String get failedCredit => 'धनं समाप्तम्';

  @override
  String get failedBusy => 'अत्यधिकाः अनुरोधाः';

  @override
  String get failedModel => 'अज्ञातं प्रतिमानम्';

  @override
  String get failedNetwork => 'सम्पर्कः नास्ति';

  @override
  String get failedSlow => 'अतिविलम्बः अभवत्';

  @override
  String get failedSpeech => 'शब्दाः न श्रुताः';

  @override
  String get failedOther => 'तत् सफलं न अभवत्';

  @override
  String quickMatchNote(int mb) {
    return 'अस्यां दूरवाण्यां व्यञ्जनानि सूचयति, AI विना, अन्तर्जालं विना च। $mb MB।';
  }

  @override
  String get quickMatchLooking => 'अस्यां दूरवाण्याम् अन्विष्यते';

  @override
  String get kcalInMeal => 'kcal अस्मिन् भोजने';

  @override
  String foodsInMeal(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'खाद्यानि अस्मिन् भोजने',
      one: 'खाद्यम् अस्मिन् भोजने',
    );
    return '$_temp0';
  }

  @override
  String get foods => 'खाद्यानि';

  @override
  String get mealNotSaved => 'भोजनं न रक्षितम्';

  @override
  String get changesNotSaved => 'परिवर्तनानि न रक्षितानि';

  @override
  String get saveFailed => 'भोजनं न रक्षितम्। पुनः प्रयतताम्।';

  @override
  String fatNote(String level) {
    return 'तैलं घृतं वा: $level';
  }

  @override
  String ourGuess(String amount) {
    return 'अस्माकम् अनुमानम्: $amount';
  }

  @override
  String get otherAmount => 'अन्यत्';

  @override
  String get noFoodsLeft => 'एतत् भोजनं रिक्तम् अस्ति। रक्षितुं खाद्यं योजयतु।';

  @override
  String get searchFood => 'तत् अन्विष्यतु';

  @override
  String kcalFrom(String foods) {
    return 'kcal $foods इत्यतः';
  }

  @override
  String leftToday(String kcal) {
    return 'अद्य $kcal kcal अवशिष्टम्';
  }

  @override
  String noSummary(String reason) {
    return 'अस्मिन् वारे सारांशः नास्ति। $reason';
  }

  @override
  String get stopReading => 'पठनं स्थगयतु';

  @override
  String get kcalUnit => 'kcal';

  @override
  String get searchAnyLanguage => 'किमपि खाद्यं, कापि भाषा';

  @override
  String get searchAnyLanguageBody =>
      'अन्तर्जालं विना अन्वेषणं भवति। एतेषु एकेन प्रयतताम्:';

  @override
  String get tryEnglish => 'idli';

  @override
  String get tryMalayalam => 'ചോറ്';

  @override
  String get tryHindi => 'दाल';

  @override
  String get noResultsBody =>
      'न्यूनैः अक्षरैः अन्यया वर्तन्या वा प्रयतताम्। अथवा एकवारं योजयतु, अग्रिमवारं तत् अत्र लप्स्यते।';

  @override
  String get dishesNote =>
      'व्यञ्जनानि अस्माकं पाकविधिभ्यः आगच्छन्ति, ये अद्यापि प्रारूपाणि सन्ति। मूलभूतानि खाद्यानि USDA इत्यतः UK-देशात् च आगच्छन्ति।';

  @override
  String get tagYours => 'भवदीयम्';

  @override
  String editNamed(String food) {
    return '$food इति सम्पादयतु';
  }

  @override
  String get chosenFoods => 'चितानि खाद्यानि';

  @override
  String get showChosen => 'चितानि खाद्यानि दर्शयतु';

  @override
  String takenOut(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'निष्कासितानि खाद्यानि: $count',
      one: '$count खाद्यं निष्कासितम्',
    );
    return '$_temp0';
  }

  @override
  String get newFood => 'नूतनं खाद्यम्';

  @override
  String get saveFood => 'खाद्यं रक्षतु';

  @override
  String get foodDeleted => 'खाद्यं विलोपितम्। लिखितानि भोजनानि तिष्ठन्ति।';

  @override
  String get nameNeeded => 'खाद्यस्य नाम ददातु।';

  @override
  String get kcalNeeded => 'kcal-सङ्ख्यां टङ्कयतु।';

  @override
  String get energyIn => 'ऊर्जामानम्';

  @override
  String get hundredGrams => '100 g';

  @override
  String oneOf(String unit) {
    return '1 $unit';
  }

  @override
  String oneWeighs(String unit) {
    return '1 $unit इत्यस्य भारः';
  }

  @override
  String get usualWeight =>
      'एषः सामान्यः भारः। यदि भवदीयः भिन्नः तर्हि परिवर्तयतु।';

  @override
  String get energyWorkedOut => 'प्रोटीनात् कार्बोहाइड्रेटात् वसायाः च गणिता';

  @override
  String kcalTooHigh(String grams, String max) {
    return '$grams g खाद्ये अधिकतमं $max kcal भवति।';
  }

  @override
  String isForOne(String unit) {
    return 'एतत् 1 $unit इत्यस्य कृते';
  }

  @override
  String get macros => 'प्रोटीनं, कार्बोहाइड्रेटं, वसा च';

  @override
  String get optional => 'ऐच्छिकम्';

  @override
  String macrosAddUp(String kcal, String typed) {
    return 'एतेषां योगः प्रायः $kcal kcal भवति, न तु $typed।';
  }

  @override
  String useKcal(String kcal) {
    return '$kcal kcal उपयोजयतु';
  }

  @override
  String get brandAndMeasure => 'ब्राण्ड्-नाम मात्रा च';

  @override
  String get brand => 'ब्राण्ड्-नाम';

  @override
  String get trendsAverage => 'kcal प्रतिदिनं, मध्यमानेन';

  @override
  String get trendsTodayOnly => 'kcal अद्य एतावत्पर्यन्तम्';

  @override
  String trendsOneDay(String day) {
    return 'kcal, $day';
  }

  @override
  String nearGoal(String goal) {
    return '$goal इति भवदीयस्य लक्ष्यस्य समीपे।';
  }

  @override
  String underGoal(String kcal, String goal) {
    return '$goal इति भवदीयात् लक्ष्यात् $kcal kcal न्यूनम्।';
  }

  @override
  String overGoal(String kcal, String goal) {
    return '$goal इति भवदीयात् लक्ष्यात् $kcal kcal अधिकम्।';
  }

  @override
  String betweenDays(String low, String high) {
    return 'दिनानुसारं $low तः $high kcal पर्यन्तम्।';
  }

  @override
  String get averageSoon =>
      'प्रथमसम्पूर्णदिनस्य अनन्तरं भवदीयं मध्यमानं दृश्यते।';

  @override
  String fromFullDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'आधारभूतानि सम्पूर्णदिनानि: $count।',
      one: 'आधारभूतं सम्पूर्णदिनम्: $count।',
    );
    return '$_temp0';
  }

  @override
  String get todayLater => 'अद्यतनं दिनं समाप्तेः अनन्तरं गण्यते।';

  @override
  String factsSoon(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'विशेषं द्रष्टुम् इतोऽपि भोजनं लिखतु। आवश्यकानि दिनानि: $count।',
      one: 'विशेषं द्रष्टुम् इतोऽपि $count दिने भोजनं लिखतु।',
    );
    return '$_temp0';
  }

  @override
  String factTarget(int hit, int days) {
    return '$days दिनेषु $hit वारं लक्ष्यपूर्तिः';
  }

  @override
  String factTargetNote(String goal) {
    return '$goal इत्यतः अन्तरम् 10% पर्यन्तम्';
  }

  @override
  String factMore(String kcal) {
    return 'प्रतिदिनं $kcal kcal अधिकम्';
  }

  @override
  String factLess(String kcal) {
    return 'प्रतिदिनं $kcal kcal न्यूनम्';
  }

  @override
  String factThanBefore(int count) {
    return 'ततः पूर्वेभ्यः $count दिनेभ्यः';
  }

  @override
  String get factSame => 'प्रायः समाना ऊर्जा';

  @override
  String factAsBefore(int count) {
    return 'यथा ततः पूर्वेषु $count दिनेषु';
  }

  @override
  String factWeekendMore(String kcal) {
    return 'सप्ताहान्ते $kcal kcal अधिकम्';
  }

  @override
  String factWeekendLess(String kcal) {
    return 'सप्ताहान्ते $kcal kcal न्यूनम्';
  }

  @override
  String get factWeekendNote => 'सप्ताहस्य अन्यदिनेभ्यः';

  @override
  String factHighest(String day) {
    return 'अधिकतमम्: $day';
  }

  @override
  String get factHighestToday => 'अद्य अधिकतमम्';

  @override
  String factProtein(String grams) {
    return 'प्रतिदिनं $grams g प्रोटीनम्';
  }

  @override
  String factProteinShort(String grams) {
    return '$grams g न्यूनम्';
  }

  @override
  String get factProteinNear => 'लक्ष्यस्य समीपे';

  @override
  String get factProteinReached => 'लक्ष्यं प्राप्तम्';

  @override
  String get touchBar => 'दिनं द्रष्टुं स्तम्भं स्पृशतु';

  @override
  String get notLogged => 'न लिखितम्';

  @override
  String get todaySoFar => 'अद्य एतावत्पर्यन्तम्';

  @override
  String get goalWord => 'लक्ष्यम्';

  @override
  String get averageWord => 'मध्यमानम्';

  @override
  String openDay(String day) {
    return '$day इति उद्घाटयतु';
  }

  @override
  String barsWords(int days, String said, int empty) {
    String _temp0 = intl.Intl.pluralLogic(
      empty,
      locale: localeName,
      other: 'प्रविष्टिरहितानि दिनानि: $empty।',
      one: '$empty दिनं प्रविष्टिरहितम् अस्ति।',
      zero: 'प्रतिदिनं प्रविष्टयः सन्ति।',
    );
    return '$days दिनानां स्तम्भचित्रम्। $said। $_temp0';
  }

  @override
  String get averageDay => 'प्रतिदिनं मध्यमानम्';

  @override
  String get macroShare =>
      'प्रत्येकं पत्रकं भवदीयायाम् ऊर्जायां स्वभागानुसारं पूर्यते।';

  @override
  String daysWithMeals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'दिनानि येषु भोजनं लिखितम्',
      one: 'दिनं यत्र भोजनं लिखितम्',
    );
    return '$_temp0';
  }

  @override
  String ofLastDays(int count) {
    return 'गतेषु $count दिनेषु।';
  }

  @override
  String factInARow(int count) {
    return 'निरन्तरं लिखितानि दिनानि: $count';
  }

  @override
  String get upToToday => 'अद्य पर्यन्तम्';

  @override
  String get upToYesterday => 'ह्यः पर्यन्तम्';

  @override
  String factMost(String meal) {
    return 'सर्वाधिकवारं लिखितम्: $meal';
  }

  @override
  String onDays(int count) {
    return 'दिनसङ्ख्या: $count';
  }

  @override
  String mealCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'भोजनानि: $count',
      one: '$count भोजनम्',
    );
    return '$_temp0';
  }

  @override
  String get trendsEmptyTitle => 'स्वीयं सप्ताहं पश्यतु';

  @override
  String get lookBack => 'इतोऽपि पूर्वतनं कालं पश्यतु, अथवा भोजनं लिखतु।';

  @override
  String get highestWord => 'अधिकतममानस्य दिनम्';

  @override
  String get logMeal => 'भोजनं लिखतु';

  @override
  String nothingInDays(int count) {
    return 'गतेषु $count दिनेषु किमपि नास्ति';
  }

  @override
  String showDays(int count) {
    return '$count दिनानि दर्शयतु';
  }

  @override
  String get trendsFailed =>
      'भवदीयानि दिनानि दर्शयितुं न शक्यन्ते। भवदीया दैनन्दिनी न परिवर्तिता।';

  @override
  String get weightFailed => 'भवदीयः शरीरभारः दर्शयितुं न शक्यते।';

  @override
  String get weightFirst => 'स्वीयं शरीरभारं योजयतु';

  @override
  String get weightFirstNote => 'कालक्रमेण तस्य परिवर्तनं पश्यतु';

  @override
  String weightLess(String weight, String day) {
    return '$day इति दिनात् $weight न्यूनः';
  }

  @override
  String weightMore(String weight, String day) {
    return '$day इति दिनात् $weight अधिकः';
  }

  @override
  String weightSame(String day) {
    return 'प्रायः समानः, यथा $day इति दिने';
  }

  @override
  String get weightNow => 'अद्यतनः शरीरभारः';

  @override
  String get weightChangeToday => 'अद्यतनं शरीरभारं परिवर्तयतु';

  @override
  String get weightSaved => 'शरीरभारः रक्षितः';

  @override
  String get weightDeleted => 'शरीरभारः विलोपितः';

  @override
  String weightDelete(String day) {
    return '$day इति दिनस्य शरीरभारं विलोपयतु';
  }

  @override
  String weightWords(int count, String low, String high) {
    return 'भवदीयस्य शरीरभारस्य रेखाचित्रम्। $low तः $high पर्यन्तं प्रविष्टयः: $count।';
  }

  @override
  String get goalNotSet => 'अद्यापि न निर्धारितम्';

  @override
  String get goalIs => 'मम दैनिकलक्ष्यम् (kcal)';

  @override
  String get goalExample => 'उदाहरणं, प्रतिदिनं kcal';

  @override
  String get goalExampleNote => 'अधः वयः, औन्नत्यं, शरीरभारं च निर्धारयतु।';

  @override
  String get goalExampleOwn => 'इष्टां सङ्ख्यां निर्धारयतु।';

  @override
  String get goalOwnNote => 'एषा सङ्ख्या भवदीयं चयनम् अस्ति।';

  @override
  String get goalSplit =>
      'सन्तुलितं दिनम्: ऊर्जायाः 20% प्रोटीनात्, 50% कार्बोहाइड्रेटात्, 30% वसायाः।';

  @override
  String get forAdults => 'गणनासाधनं प्रौढानां कृते अस्ति';

  @override
  String get aboutMe => 'मम विषये';

  @override
  String get unitYears => 'वर्षाणि';

  @override
  String get unitKcal => 'kcal प्रतिदिनम्';

  @override
  String unitHeight(String feet, String inches) {
    return 'cm ($feet ft $inches in)';
  }

  @override
  String get typeYours => 'स्वीयां सङ्ख्याम् अत्र निर्धारयतु।';

  @override
  String typeBetween(String min, String max) {
    return '$min तः $max पर्यन्तं सङ्ख्यां टङ्कयतु।';
  }

  @override
  String get aimLose => 'न्यूनीकरणम्';

  @override
  String get aimKeep => 'यथावत्';

  @override
  String get aimGain => 'वर्धनम्';

  @override
  String goalSaved(String kcal) {
    return 'भवदीयं लक्ष्यं प्रतिदिनं $kcal kcal अस्ति';
  }

  @override
  String get removeGoal => 'लक्ष्यम् अपनयतु';

  @override
  String get goalRemoved => 'लक्ष्यम् अपनीतम्';

  @override
  String get backupNote => 'दैनन्दिनीं सञ्चिकायां रक्षतु, अथवा पुनः स्थापयतु';

  @override
  String get backupSave => 'रक्षतु';

  @override
  String get backupRestore => 'पुनः स्थापयतु';

  @override
  String get backupHolds => 'सञ्चिकायाम्';

  @override
  String get backupHoldsList =>
      'दैनन्दिनी खाद्यानि च\nलक्ष्यं शरीरभारः च\nविन्यासाः';

  @override
  String get backupLeavesOut => 'न समाविष्टम्';

  @override
  String get backupLeavesOutList => 'API-कुञ्चिकाः\nAI-इतिहासः';

  @override
  String get restoreIntro =>
      'सुरक्षाप्रतिं भवदीयायां दैनन्दिन्यां योजयति। किमपि न विलोप्यते।';

  @override
  String get restoreAdds => 'योजयति';

  @override
  String get restoreAddsList => 'भोजनानि खाद्यानि च\nलक्ष्याणि शरीरभारः च';

  @override
  String get restoreKeeps => 'यथावत् स्थापयति';

  @override
  String get restoreKeepsList =>
      'भवदीयानि नूतनतराणि भोजनानि\nभवदीयाः API-कुञ्चिकाः\nभवदीयानि चित्राणि';

  @override
  String get chooseBackup => 'सञ्चिकां चिनोतु';

  @override
  String get chooseOtherBackup => 'अन्यां सञ्चिकां चेतुं स्पृशतु';

  @override
  String get passphraseRepeat =>
      'द्वितीयवारं टङ्कयतु, अथवा परिशीलनाय नेत्रचिह्नं स्पृशतु।';

  @override
  String passphraseHint(int count) {
    return '$count अक्षराणि ततोऽधिकानि वा। लघु वाक्यम् उत्तमम्।';
  }

  @override
  String passphraseLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'इतोऽपि आवश्यकानि अक्षराणि: $count',
      one: 'इतोऽपि $count अक्षरम् आवश्यकम्',
    );
    return '$_temp0';
  }

  @override
  String get passphraseGood => 'पर्याप्तं दीर्घम्। दीर्घतरं सुरक्षिततरम्।';

  @override
  String get backupLocking => 'पिधीयते';

  @override
  String get backupOpening => 'उद्घाट्यते';

  @override
  String get backupIs => 'भवदीया सुरक्षाप्रतिः';

  @override
  String get backupSavedWord => 'रक्षिता';

  @override
  String backupSavedNote(String file) {
    return '$file\nसञ्चिकां तस्याः कूटवाक्यं च द्वयोः सुरक्षितस्थानयोः स्थापयतु।';
  }

  @override
  String mealsRestored(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'पुनः स्थापितानि भोजनानि',
      one: 'पुनः स्थापितं भोजनम्',
    );
    return '$_temp0';
  }

  @override
  String get backupNothingNew =>
      'अस्यां सुरक्षाप्रतौ विद्यमानं प्रत्येकं भोजनं खाद्यं च भवदीयायां दैनन्दिन्यां पूर्वम् एव आसीत्।';

  @override
  String backupUpToDate(int foods) {
    String _temp0 = intl.Intl.pluralLogic(
      foods,
      locale: localeName,
      other: ', भवदीयानि खाद्यानि: $foods',
      one: ', भवदीयेन $foods खाद्येन सह',
      zero: '',
    );
    return 'भवदीया दैनन्दिनी अद्यतनी अस्ति$_temp0।';
  }

  @override
  String get aiSummariesOffline =>
      'कः तान् लिखति इति चयनात् अनन्तरम् आरभ्यन्ते';

  @override
  String get foodISeeMostNote => 'अन्वेषणे एतानि व्यञ्जनानि प्रथमं दृश्यन्ते।';

  @override
  String get aiActivityNote =>
      'प्रत्येकम् अनुरोधः, Sarvam AI इत्यस्य अनुमितं मूल्यं च';

  @override
  String get requestsSoFar => 'अस्यां सूच्याम् AI-अनुरोधाः';

  @override
  String get costSoFar => 'एतेषाम् अनुरोधानाम् अनुमितं मूल्यम्';

  @override
  String rupees(String amount) {
    return '₹$amount';
  }

  @override
  String get costNote =>
      'केवलं Sarvam इत्यस्य, करात् पूर्वं, तस्य 2026 दिसम्बरमासस्य मूल्यानुसारम्। वास्तविकं मूल्यं भवदीयायां Sarvam-लेखायां दृश्यते।';

  @override
  String get showOlder => 'पुरातनान् अनुरोधान् दर्शयतु';

  @override
  String get historyDeleted => 'इतिहासः विलोपितः';

  @override
  String get historyFailed => 'सूची पठितुं न शक्यते।';

  @override
  String get sourcesIntro =>
      'सङ्ख्याः कुतः आगच्छन्ति, कियत् निश्चिताः च सन्ति।';

  @override
  String get barcodeFoundNote => 'लब्धम्। परिमाणं चेतुं स्पृशतु।';

  @override
  String goalMacros(String protein, String carbs, String fat) {
    return 'प्रोटीनम् $protein g, कार्बोहाइड्रेटम् $carbs g, वसा $fat g';
  }

  @override
  String quickMatchAskTitle(int mb) {
    return '$mb MB अवतारयितुम् इच्छति वा?';
  }

  @override
  String get download => 'अवतारयतु';

  @override
  String get openingDiary => 'भवदीया दैनन्दिनी उद्घाट्यते';

  @override
  String get startFailedAgain =>
      'दूरवाणीं पुनः आरभ्य पुनः प्रयतताम्। भवदीया दैनन्दिनीसञ्चिका न परिवर्तिता।';

  @override
  String get foodGone => 'एतत् खाद्यम् इतः परं भवदीयायां दूरवाण्यां नास्ति।';

  @override
  String get goBack => 'प्रतिगच्छतु';

  @override
  String get checkServerAndUse => 'सर्वरं परिशील्य उपयोजयतु';

  @override
  String get checkingServer => 'सर्वरः परिशील्यते';

  @override
  String get serverKeyStored =>
      'केवलं यदि भवदीयः सर्वरः कुञ्चिकां पृच्छति। अस्याः दूरवाण्याः सुरक्षितसङ्ग्रहे रक्ष्यते।';

  @override
  String get removeServer => 'एतं सर्वरम् अपनयतु';

  @override
  String get serverRemoved => 'सर्वरः अस्याः दूरवाण्याः अपनीतः';

  @override
  String get adultConfirmed => 'भवदीयं वयः 18 वर्षाणि ततोऽधिकं वा अस्ति';

  @override
  String consented(String provider) {
    return 'एतं दत्तांशं $provider इत्यत्र प्रेषयितुं भवदीया सम्मतिः दत्ता';
  }

  @override
  String get quickMatchDamaged =>
      'प्राप्ता सञ्चिका दूषिता अस्ति। तां पुनः अवतारयतु।';

  @override
  String quickMatchFull(int mb) {
    return 'अस्यां दूरवाण्यां पर्याप्तं स्थानं नास्ति। $mb MB रिक्तं कृत्वा अनुवर्तयतु।';
  }

  @override
  String get cancelDownload => 'अवतारणं निरस्यतु';

  @override
  String get restoreKeepsSettings => 'भवदीयाः विन्यासाः';

  @override
  String get goalNotSaved => 'लक्ष्यं न रक्षितम्';

  @override
  String goalSavedWeight(String kcal, String weight) {
    return 'भवदीयं लक्ष्यं प्रतिदिनं $kcal kcal अस्ति। शरीरभारः रक्षितः: $weight।';
  }

  @override
  String get todayWord => 'अद्य';

  @override
  String barsOnly(String day) {
    return 'केवलम् एकं दिनं लिखितम्: $day';
  }

  @override
  String barsOneFull(String day) {
    return 'एकम् एव सम्पूर्णदिनम्: $day';
  }

  @override
  String barsEnds(String high, String low) {
    return 'अधिकतमम् $high, न्यूनतमम् $low';
  }

  @override
  String get barsSame => 'प्रत्येकस्मिन् सम्पूर्णदिने समानम्';

  @override
  String barsMeals(int low, int high) {
    return 'प्रतिदिनं $low तः $high भोजनानि';
  }

  @override
  String barsMealsSame(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'भोजनानि: $count',
      one: '$count भोजनम्',
    );
    return 'प्रतिदिनं $_temp0';
  }

  @override
  String get weightAboveZero => '0 g इत्यतः अधिकं भारं टङ्कयतु।';

  @override
  String get foodNotSaved => 'खाद्यं न रक्षितम्';

  @override
  String get searching => 'अन्विष्यते';

  @override
  String foodsFound(int count, String query) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'खाद्यानि: $count',
      one: '$count खाद्यम्',
    );
    return '“$query” इत्यस्य कृते $_temp0';
  }

  @override
  String saveMealOpen(int count) {
    return 'भोजनं रक्षतु, परिशीलनीयानि: $count';
  }

  @override
  String get deleteMeal => 'भोजनं विलोपयतु';

  @override
  String get savedMealEmpty =>
      'एतत् भोजनं रिक्तम् अस्ति। खाद्यं योजयतु, अथवा भोजनं विलोपयतु।';

  @override
  String get whichMeal => 'एतत् कतमत् भोजनम्?';

  @override
  String get micFailedTitle => 'ध्वनिग्राहकं न आरब्धम्';

  @override
  String get micStarting => 'क्षणं प्रतीक्षताम्';

  @override
  String get micStartingNote => 'ध्वनिग्राहकम् आरभ्यते';

  @override
  String get recordingLost =>
      'ध्वनिमुद्रणम् उपयोक्तुं न शक्यते। पुनः प्रयतताम्, अथवा भोजनं टङ्कयतु।';

  @override
  String get speakMore => 'उक्त्वा योजयतु';

  @override
  String get openPhoneSettings => 'दूरवाण्याः विन्यासान् उद्घाटयतु';

  @override
  String get noCamera => 'कैमरा निष्क्रिया अस्ति';

  @override
  String get cameraDenied =>
      'कैमरायाः उपयोगाय CaloLens इत्यस्य अनुमतिः नास्ति। दूरवाण्याः विन्यासेषु अनुमतिं ददातु, अथवा चित्रसङ्ग्रहात् चित्रं चिनोतु।';

  @override
  String get galleryClosed => 'चित्रसङ्ग्रहः न उद्घाटितः';

  @override
  String get galleryFailed => 'पुनः प्रयतताम्, अथवा चित्रं गृह्णातु।';

  @override
  String get photoStays => 'अस्यां दूरवाण्यां पठितम्। किमपि न प्रेष्यते।';

  @override
  String get appFailed => 'अनुप्रयोगे दोषः अभवत्। पुनः प्रयतताम्।';

  @override
  String photoAsk(String provider) {
    return 'तत्स्थाने $provider इत्यत्र पृच्छतु';
  }

  @override
  String dayEmpty(String day) {
    return '$day, किमपि न लिखितम्';
  }

  @override
  String dayKcal(String day, String kcal) {
    return '$day, $kcal kcal';
  }

  @override
  String dayKcalOf(String day, String kcal, String goal) {
    return '$day, $goal kcal मध्ये $kcal';
  }

  @override
  String get whatDidYouEatYesterday => 'ह्यः किं खादितम्?';

  @override
  String whatDidYouEatOn(String day) {
    return '$day: किं खादितम्?';
  }

  @override
  String foodChanged(String food) {
    return '$food इति परिवर्तितम्';
  }

  @override
  String triedTimes(int count) {
    return '$count वारं प्रयत्नः कृतः।';
  }

  @override
  String get serverNeedsKey =>
      'भवदीयः सर्वरः कुञ्चिकां पृच्छति। ताम् अत्र टङ्कयतु।';

  @override
  String get noServerHere =>
      'अस्मिन् सङ्केते AI-सेवा नास्ति। सङ्केतस्य अन्ते प्रायः /v1 भवति।';

  @override
  String setupNotSaved(String provider) {
    return '$provider कार्यं करोति, किन्तु एषा दूरवाणी विन्यासं रक्षितुं न शक्तवती। पुनः प्रयतताम्।';
  }

  @override
  String get aiNotOpened => 'भवदीयाः AI-विन्यासाः न उद्घाटिताः।';

  @override
  String get keyNotRemoved => 'कुञ्चिका न अपनीता।';

  @override
  String get serverNotRemoved => 'सर्वरः न अपनीतः।';

  @override
  String get setupNotRestored => 'पुनः न स्थापितम्। पुनः विन्यासं करोतु।';

  @override
  String get backupSaveFailed =>
      'सुरक्षाप्रतिः न रक्षिता। पुनः प्रयतताम्, अथवा अन्यत् स्थानं चिनोतु।';

  @override
  String get backupReadFailed => 'सञ्चिका पठितुं न शक्यते। तां पुनः चिनोतु।';

  @override
  String get backupRestoreFailed =>
      'सुरक्षाप्रतिः पुनः न स्थापिता। किमपि न परिवर्तितम्। पुनः प्रयतताम्।';

  @override
  String get backupSaved => 'सुरक्षाप्रतिः रक्षिता';

  @override
  String get backupNotSaved => 'सुरक्षाप्रतिः न रक्षिता';

  @override
  String get backupRestored => 'सुरक्षाप्रतिः पुनः स्थापिता';

  @override
  String get backupNotRestored => 'सुरक्षाप्रतिः पुनः न स्थापिता';

  @override
  String get openAgain => 'उद्घाटयतु';

  @override
  String get shortcutsFailed =>
      'भवदीयानि प्रियाणि सद्यस्कानि च खाद्यानि दर्शयितुं न शक्यन्ते।';

  @override
  String foodsNotAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'न योजितानि खाद्यानि: $count',
      one: '$count खाद्यं न योजितम्',
    );
    return '$_temp0';
  }

  @override
  String get checkEstimate => 'अनुमानं परिशीलयतु';

  @override
  String withProtein(String protein) {
    return '$protein g प्रोटीनेन सह';
  }

  @override
  String get mealChanged => 'भोजनं परिवर्तितम्';

  @override
  String get micLeftTitle => 'ध्वनिमुद्रणं स्थगितम्';

  @override
  String get micLeft =>
      'अनुप्रयोगात् बहिः गमने, पटले निष्क्रिये वा जाते तत् समाप्यते। किमपि न प्रेषितम्।';

  @override
  String get setupLeft => 'विन्यासः न रक्षितः';

  @override
  String get photosTitle => 'भोजनचित्राणि';

  @override
  String get photosNote => 'येषां चित्रं गृहीतं तानि सर्वाणि भोजनानि';

  @override
  String get photosEmpty => 'अद्यापि चित्राणि न सन्ति';

  @override
  String get photosEmptyBody =>
      'चित्रेण सह भोजनं लिखतु, ततः तत् अत्र पुनः द्रष्टुं शक्यते।';

  @override
  String get photosOff => 'चित्राणि न रक्ष्यन्ते';

  @override
  String get photosOffBody =>
      'एतत् सक्रियं करोतु, ततः प्रत्येकस्य लिखितस्य भोजनस्य चित्रम् अस्यां दूरवाण्यां तिष्ठति।';

  @override
  String get photosFailed => 'भवदीयानि चित्राणि पठितुं न शक्यन्ते।';

  @override
  String get photosWhere =>
      'भवदीयानि चित्राणि केवलम् अस्यां दूरवाण्यां सन्ति। सुरक्षाप्रतौ तानि अपि योजयितुं शक्यन्ते।';

  @override
  String get photosDeleteAll => 'सर्वाणि चित्राणि विलोपयतु';

  @override
  String get photosDeleteAllTitle =>
      'सर्वाणि भोजनचित्राणि विलोपयितुम् इच्छति वा?';

  @override
  String get photosDeleteAllBody =>
      'भवदीयानि भोजनानि तेषां कैलरीमानानि च तिष्ठन्ति। चित्राणि पुनः प्राप्तुं न शक्यन्ते।';

  @override
  String get photosDeleted => 'सर्वाणि चित्राणि विलोपितानि';

  @override
  String get photosNotDeleted => 'चित्राणि न विलोपितानि। पुनः प्रयतताम्।';

  @override
  String get photoDelete => 'चित्रं विलोपयतु';

  @override
  String get photoDeleted => 'चित्रं विलोपितम्';

  @override
  String get photoNotDeleted => 'चित्रं न विलोपितम्। पुनः प्रयतताम्।';

  @override
  String get photoKept => 'चित्रं रक्षितम्';

  @override
  String get photoKeptNote => 'सर्वाणि भोजनचित्राणि पश्यतु';

  @override
  String get photoOpen => 'भवदीयं भोजनचित्रम्, उद्घाटयतु';

  @override
  String photoOf(int n, int count) {
    return 'चित्रम् $n, आहत्य $count';
  }

  @override
  String get engineTitle => 'AI-यन्त्रम्';

  @override
  String get engineQuestion => 'कः किं करोति?';

  @override
  String get engineIntro =>
      'CaloLens इत्यस्य स्वीयः सर्वरः नास्ति, स्वीयम् AI अपि नास्ति। चितैः सेवादातृभिः सह भवदीयया लेखया CaloLens कार्यं करोति। प्रत्येकं कार्यं भिन्नः सेवादाता कर्तुं शक्नोति।';

  @override
  String get readAgain => 'पठित्वा सम्मतिं ददातु';

  @override
  String get setupTitle => 'भवदीयानां कुञ्चिकानां कृते सूचितम्';

  @override
  String get setupBest => 'उत्तमाः परिणामाः';

  @override
  String get setupLow => 'न्यूनतमं मूल्यम्';

  @override
  String get setupOne => 'केवलम् एका संस्था';

  @override
  String get setupOneNote => 'सर्वं चितां संस्थां प्रति गच्छति';

  @override
  String setupOnly(String provider) {
    return 'केवलम् $provider';
  }

  @override
  String get setupOwn => 'भवदीयं मिश्रणम्';

  @override
  String setupAll(String provider) {
    return '$provider: सर्वम्।';
  }

  @override
  String setupAllBut(String provider, String jobs) {
    return '$provider: $jobs इत्येतत् विहाय सर्वम्।';
  }

  @override
  String setupPart(String provider, String jobs) {
    return '$provider: $jobs।';
  }

  @override
  String setupRest(String provider) {
    return '$provider: अवशिष्टम्।';
  }

  @override
  String andJoin(String first, String last) {
    return '$first तथा $last';
  }

  @override
  String get jobsTitle => 'प्रत्येकं कार्यम्';

  @override
  String get jobsUnderstand => 'भोजनस्य अवगमनम्';

  @override
  String get jobsDecide => 'उचितस्य खाद्यस्य परिमाणस्य च चयनम्';

  @override
  String get jobsTell => 'तस्य विषये कथनम्';

  @override
  String modelBy(String model, String provider) {
    return '$model, $provider';
  }

  @override
  String get keysTitle => 'भवदीयाः कुञ्चिकाः';

  @override
  String get keyReady => 'कुञ्चिका रक्षिता';

  @override
  String get googleNote => 'चित्राणि, भाषणम्, उच्चैः पठनं च';

  @override
  String get googleData =>
      'Google इत्यस्य सेवानियमाः वदन्ति यत् एषा सेवा वृत्तिसम्बद्धस्य वाणिज्यिकस्य वा उपयोगस्य कृते अस्ति, न तु सामान्योपभोक्तॄणां कृते, केवलं च प्रौढानां कृते। निःशुल्ककुञ्चिका उपयुज्यते चेत् Google स्वीयानाम् उत्पादानाम् उन्नत्यै भवदीयानां चित्राणां शब्दानां च उपयोगं कर्तुं शक्नोति, जनाः च तानि पठितुं शक्नुवन्ति। शुल्कव्यवस्था सक्रिया चेत् Google एवं न करोति। EEA-क्षेत्रे, स्विट्जर्लैण्ड्-देशे, UK-देशे च शुल्कव्यवस्था आवश्यकी। सम्मतिदानात् पूर्वं सेवानियमान् पठतु।';

  @override
  String get readTerms => 'सेवानियमान् पठतु';

  @override
  String get whichKey => 'का कुञ्चिका प्राप्तव्या?';

  @override
  String get whichKeySarvam =>
      'एका कुञ्चिका: Sarvam AI प्रत्येकं कार्यं करोति, भारतीयभाषाणां कृते च निर्मितम् अस्ति। अस्माभिः वास्तविकैः भोजनैः केवलम् एषः सेवादाता परीक्षितः।';

  @override
  String get whichKeyGoogle =>
      'एका कुञ्चिका: Google अपि प्रत्येकं कार्यं करोति, तत्र निःशुल्कस्तरः च अस्ति। निःशुल्ककुञ्चिका उपयुज्यते चेत् Google भवदीयस्य प्रेषितस्य उपयोगं कर्तुं शक्नोति, जनाः च तत् पठितुं शक्नुवन्ति।';

  @override
  String get whichKeyTwo =>
      'द्वे कुञ्चिके: Sarvam AI तथा Google। Google चित्राणि पश्यति, Sarvam AI अवशिष्टं करोति।';

  @override
  String get whichKeyOthers =>
      'अत्र OpenAI इत्यस्य उच्चैः पठनं नास्ति, Anthropic इत्यस्य च भाषणसेवा सर्वथा नास्ति। उभयम् अपि Sarvam AI अथवा Google इत्यनेन सह उत्तमं कार्यं करोति।';

  @override
  String get whichKeyHonest =>
      'सेवादातारः स्वप्रतिमानानां विषये यत् वदन्ति, Sarvam AI इत्यस्य अस्माकं स्वीयानि परीक्षणानि च, एतेषाम् आधारेण एषः परामर्शः अस्ति। चित्राणां विषये सेवादातॄणां तुलना अस्माभिः न कृता।';

  @override
  String get howTitle => 'CaloLens कथं कार्यं करोति';

  @override
  String get howNote => 'चित्रात् सङ्ख्यापर्यन्तं, क्रमशः';

  @override
  String get jobPhotoAbout =>
      'भवदीयं चित्रं पश्यति, प्रत्येकस्य खाद्यस्य नाम परिमाणं च वदति।';

  @override
  String get jobTextAbout =>
      'टङ्कितम् उक्तं वा पठित्वा खाद्यानां नामानि वदति। यत् खाद्यं खाद्यसारण्यां नास्ति तस्य अनुमानम् अपि करोति।';

  @override
  String get jobPhotoDecisionAbout =>
      'चित्रं पुनः पश्यति, लघुप्रश्नानाम् उत्तराणि च ददाति। सारण्यां तत् कतमत् खाद्यम्? कियत्? कियत् तैलम्? यदा तस्य निश्चयः नास्ति तदा अनुप्रयोगः भवन्तं/भवतीं पृच्छति।';

  @override
  String get jobTextDecisionAbout =>
      'भवदीयान् शब्दान् पुनः पठति, लघुप्रश्नानाम् उत्तराणि च ददाति। सारण्यां तत् कतमत् खाद्यम्? कियत् तैलम्? यदा तस्य निश्चयः नास्ति तदा अनुप्रयोगः भवन्तं/भवतीं पृच्छति।';

  @override
  String get jobSummaryAbout =>
      'रक्षितस्य भोजनस्य विषये कानिचन वाक्यानि लिखति, केवलं भवदीयाः दृढीकृताः सङ्ख्याः आधृत्य।';

  @override
  String get jobSpeechAbout => 'भवदीयं भाषणं लिखति।';

  @override
  String get jobVoiceAbout => 'सारांशम् उच्चैः पठति।';

  @override
  String get jobPhotoOff =>
      'खाद्यानि स्वयं चिनोतु, अथवा शीघ्रान्वेषणं तानि सूचयति';

  @override
  String get jobTextOff => 'अस्यां दूरवाण्यां सरलनियमाः खाद्यानि अन्विष्यन्ति';

  @override
  String get jobDecisionOff =>
      'सरलनियमाः चिन्वन्ति, अनुप्रयोगः च अधिकं पृच्छति';

  @override
  String get jobSummaryOff => 'अनुप्रयोगः एकं सरलं वाक्यं लिखति';

  @override
  String get jobSpeechOff => 'तत्स्थाने टङ्कयतु';

  @override
  String get jobVoiceOff => 'उच्चैः पठनं नास्ति';

  @override
  String jobIsOff(String job) {
    return '$job: निष्क्रियम्';
  }

  @override
  String jobNowBy(String job, String model) {
    return '$job: $model';
  }

  @override
  String get withoutAi => 'AI विना';

  @override
  String get moreProviders => 'अन्ये सेवादातारः';

  @override
  String get addKey => 'स्वीयां कुञ्चिकां योजयतु';

  @override
  String get addServer => 'तस्य सङ्केतं योजयतु';

  @override
  String get suggested => 'सूचितम्';

  @override
  String get freeTier => 'निःशुल्कस्तरः';

  @override
  String get traitStrongest => 'समर्थतमं, मन्दतरं, महार्घतरं च';

  @override
  String get traitBalanced => 'उत्तमं सन्तुलनम्';

  @override
  String get traitFast => 'शीघ्रं, न्यूनमूल्येन';

  @override
  String get traitDecides => 'चयनाय निर्मितं, कियान् निश्चयः इति वदति';

  @override
  String get traitIndian => 'भारतीयभाषाणां कृते निर्मितम्';

  @override
  String priceTokens(String input, String output) {
    return 'प्रेषणम् $input, उत्तरम् $output';
  }

  @override
  String priceTokensIn(String input) {
    return 'प्रेषणम् $input, उत्तराणि निःशुल्कानि';
  }

  @override
  String priceMinute(String price) {
    return 'प्रतिनिमेषं $price';
  }

  @override
  String priceCharacters(String price) {
    return '1,000 अक्षराणां कृते $price';
  }

  @override
  String get priceNote =>
      '2026 दिसम्बरमासस्य सूचीमूल्यानि, करात् पूर्वम्। अद्यतनं मूल्यं भवदीयस्य सेवादातुः पृष्ठे अस्ति।';

  @override
  String get openaiNoVoice =>
      'OpenAI उच्चैः पठनस्य स्वीयानि प्रतिमानानि 2027 जनवरीमासस्य 6 दिनाङ्के समापयति, अतः CaloLens तानि न ददाति।';

  @override
  String cannotDo(String provider) {
    return '$provider इत्यत्र एतदर्थं प्रतिमानं नास्ति।';
  }

  @override
  String otherModelsOf(String provider) {
    return '$provider इत्यस्य अन्यानि';
  }

  @override
  String modelCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'प्रतिमानानि: $n',
      one: '$n प्रतिमानम्',
    );
    return '$_temp0';
  }

  @override
  String get otherModelsNote =>
      'अद्य सेवादातुः सूच्यां सन्ति। CaloLens इत्यनेन सह एतानि केनापि न परीक्षितानि।';

  @override
  String get loadingModels => 'अद्यतनानि प्रतिमानानि अन्विष्यन्ते';

  @override
  String get listNotLoaded =>
      'अद्यतनी सूची न प्राप्ता। एतत् संस्करणम् एतानि प्रतिमानानि जानाति।';

  @override
  String get serverNoList => 'एषः सर्वरः स्वप्रतिमानानां सूचीं न दत्तवान्।';

  @override
  String get modelGone => 'इतः परं सेवादातुः सूच्यां नास्ति। अन्यत् चिनोतु।';

  @override
  String get modelNameServer => 'सर्वरे यत् नाम अस्ति तत् एव';

  @override
  String get useIt => 'उपयोजयतु';

  @override
  String get pickMainModel => 'कतमत् प्रतिमानम्?';

  @override
  String get speakNotSet =>
      'अद्यापि कोऽपि भाषणं लेखरूपेण न परिवर्तयति। कः तत् करोति इति चिनोतु।';

  @override
  String get placePhone => 'अस्यां दूरवाण्याम्';

  @override
  String get placeProvider => 'सेवादात्रे प्रेषितम्';

  @override
  String get placeYou => 'भवान्/भवती';

  @override
  String get mapTable => 'खाद्यसारणी';

  @override
  String get mapMaths => 'गणना';

  @override
  String get mapDiary => 'दैनन्दिनी';

  @override
  String get mapPhoto => 'चित्रम्';

  @override
  String get mapVoice => 'ध्वनिः';

  @override
  String get mapWordsIn => 'शब्दाः';

  @override
  String mapWords(String providers) {
    return 'एकं रेखाचित्रम्। चित्रं, भवदीयः ध्वनिः, शब्दाः वा दूरवाण्यै दीयन्ते। खाद्यसारणी, गणना, दैनन्दिनी च दूरवाण्यां सन्ति। दूरवाणी $providers इत्यतः साहाय्यं याचते, शब्दान् च प्रतिप्राप्नोति।';
  }

  @override
  String get mapWordsOffline =>
      'एकं रेखाचित्रम्। चित्रं, भवदीयः ध्वनिः, शब्दाः वा दूरवाण्यै दीयन्ते। खाद्यसारणी, गणना, दैनन्दिनी च दूरवाण्यां सन्ति। दूरवाण्याः किमपि बहिः न गच्छति।';

  @override
  String get mapNote =>
      'चित्रं, भवदीयः ध्वनिः, शब्दाः वा बहिः गच्छन्ति। नामानि, चयनानि, वाक्यानि च प्रत्यागच्छन्ति। कैलरीमानं दूरवाणी गणयति।';

  @override
  String get mapNoteOffline =>
      'अधुना दूरवाण्याः किमपि बहिः न गच्छति। कुञ्चिकया सह दूरवाण्याः अधः सेवादाता दृश्येत।';

  @override
  String get howHeadline => 'AI खाद्यस्य नाम वदति। दूरवाणी गणयति।';

  @override
  String get howIntro =>
      'स्थालिकायां किम् अस्ति इति द्रष्टुम् AI कुशलं, किन्तु तस्य कैलरीमानं ज्ञातुं न कुशलम्। अतः CaloLens नामानि चयनानि च AI इत्यत्र पृच्छति, सङ्ख्याः तु खाद्यसारण्यां पश्यति।';

  @override
  String get howSteps => 'एकं भोजनं, क्रमशः';

  @override
  String jobIs(String what, String who) {
    return '$what: $who';
  }

  @override
  String get how1 => 'भवान्/भवती भोजनं दर्शयति';

  @override
  String get how1Note => 'चित्रेण, ध्वनिना, कैश्चित् शब्दैः वा।';

  @override
  String get how1Photo =>
      'दूरवाणी चित्रं लघु करोति, यत्र तत् गृहीतं तस्य स्थानस्य सूचनाम् अपनयति च।';

  @override
  String get how1Voice =>
      'ध्वनिमुद्रणम् अधिकतमं 30 सेकण्ड् भवति, प्रेषणानन्तरं च सद्यः दूरवाण्याः विलोप्यते।';

  @override
  String get how1Other =>
      'अन्वेषणाय, बारकोडाय, सद्यस्कखाद्येभ्यः च AI सर्वथा न आवश्यकम्।';

  @override
  String get how1Scan =>
      'पुटकस्य पोषणसारणी दूरवाण्याम् एव पठ्यते। रक्षणात् पूर्वं भवान्/भवती सङ्ख्यानां चित्रेण सह तुलनां करोति।';

  @override
  String get how2 => 'खाद्यानि नामानि प्राप्नुवन्ति';

  @override
  String get how2Note => 'AI भोजनं दृष्ट्वा वदति, यथा “दाल-तडका, 1 कटोरी”।';

  @override
  String get how2More =>
      'तत् चित्रं शब्दान् वा, दिनस्य भोजनवेलां, चिताः पाकशैलीः च प्राप्नोति। तत् नामानि, परिमाणानि, खाद्यं कथं पक्वम् इति च वदति।';

  @override
  String get how3 => 'दूरवाणी तानि अन्विष्यति';

  @override
  String get how3Note =>
      '13,000 तः अधिकानां खाद्यानां सारण्यां, या अनुप्रयोगस्य भागः अस्ति।';

  @override
  String get how3More =>
      'अधिकांशानि खाद्यानि अमेरिकादेशस्य कृषिविभागस्य खाद्यदत्तांशात् आगच्छन्ति। भारतीयव्यञ्जनानि अस्माकं पाकविधयः सन्ति, ये तस्मात् एव दत्तांशात् गणिताः, अद्यापि तोलयित्वा न परिशीलिताः।';

  @override
  String get how3Names =>
      'व्यञ्जनानि अनेकासु भारतीयभाषासु अपि स्वनामभिः लभ्यन्ते, अन्तर्जालसम्पर्कं विना च।';

  @override
  String get how3Missing =>
      'यदि खाद्यं सारण्यां नास्ति तर्हि तस्य अनुमानम् AI इत्यत्र प्रष्टुं शक्यते। एतादृशी सङ्ख्या सर्वदा AI-अनुमानम् इति चिह्निता भवति।';

  @override
  String get how4 => 'समीचीनतमं खाद्यं चीयते';

  @override
  String get how4Note =>
      'तत् दाल-तडका उत दाल-मखनी? एका कटोरी उत द्वे? AI चिनोति।';

  @override
  String get how4More =>
      'तत् केवलं सारण्याः खाद्येषु, परिमाणेषु, तैलस्य चतुर्षु स्तरेषु च चेतुं शक्नोति। प्रत्येकेन चयनेन सह कियान् निश्चयः इति अपि वदति।';

  @override
  String get how4Judge =>
      'चयनाय निर्मितानि प्रतिमानानि वास्तविकीं सम्भावनां ददति। अन्यत् प्रतिमानं स्वनिश्चयस्य केवलम् अनुमानं करोति, अतः तदा अनुप्रयोगः अधिकवारं पृच्छति।';

  @override
  String get how5 => 'भवान्/भवती अवशिष्टस्य उत्तरं ददाति';

  @override
  String get how5Note => 'यत् किमपि निश्चितं नास्ति तत् लघुप्रश्नः भवति।';

  @override
  String get how5More =>
      'रक्षणात् पूर्वं प्रत्येकं खाद्यं प्रत्येकं परिमाणं च परिवर्तयितुं शक्यते। यावत् भवान्/भवती न रक्षति तावत् किमपि न रक्ष्यते।';

  @override
  String get how6 => 'दूरवाणी गणनां करोति';

  @override
  String get how6Note => '100 g खाद्ये यत् अस्ति तत् भारेण गुण्यते।';

  @override
  String get how6Hidden =>
      'भवदीयाः सङ्ख्याः गोपिताः सन्ति, अतः अत्र उदाहरणं न दर्श्यते।';

  @override
  String how6Sum(String portion, String food, String per100, String kcal) {
    return '$food, $portion: 100 g मध्ये $per100 kcal, अतः $kcal kcal भवति।';
  }

  @override
  String get how6Oil =>
      'तैलं घृतं च सर्वाधिकं परिवर्तनं कुरुतः, द्रष्टुं च कठिनतमे स्तः। तत् एव दाल-व्यञ्जनम् एवम्:';

  @override
  String get how7 => 'दैनन्दिनी तत् रक्षति';

  @override
  String get how7Note => 'कूटलेखनेन सुरक्षितं, केवलम् अस्यां दूरवाण्यां च।';

  @override
  String get how7More =>
      'लेखा नास्ति, अन्यत्र कुत्रापि प्रतिलिपिः अपि नास्ति। सुरक्षाप्रतिः भवता/भवत्या निर्मिता सञ्चिका भवति।';

  @override
  String get how8 => 'सारांशः प्राप्यते';

  @override
  String get how8Note =>
      'भवदीयायां भाषायां कानिचन वाक्यानि, तानि पठितुं ध्वनिः च।';

  @override
  String get how8More =>
      'AI केवलं भवदीयाः दृढीकृताः सङ्ख्याः प्राप्नोति। यदि तस्य लेखे अन्या सङ्ख्या अन्या भाषा वा अस्ति तर्हि अनुप्रयोगः तं त्यजति, स्वयं च सरलं वाक्यं लिखति।';

  @override
  String get howLeaves => 'दूरवाण्याः किं बहिः गच्छति';

  @override
  String get leavesPhoto => 'भोजनचित्रम्';

  @override
  String get leavesVoice => 'भवदीयः ध्वनिः';

  @override
  String get leavesWords => 'भवदीयाः शब्दाः';

  @override
  String get leavesNumbers => 'सारांशाय भोजनस्य सङ्ख्याः भवदीयं लक्ष्यं च';

  @override
  String get leavesNobody => 'अत्र एव तिष्ठति';

  @override
  String get howLimits => 'एतत् किं कर्तुं न शक्नोति';

  @override
  String get howLimit1 =>
      'चित्रे तैलं, शर्करा, अधः स्थितं वा न दृश्यते। अतः एव अनुप्रयोगः पृच्छति।';

  @override
  String get howLimit2 =>
      'गृहे पक्वं व्यञ्जनं सारण्यां विद्यमानेन कदापि पूर्णतः समानं न भवति। अधिकसामीप्याय खाद्यम् एकवारं तोलयित्वा स्वीयं खाद्यम् इति रक्षतु।';

  @override
  String get howLimit3 =>
      'AI खाद्यस्य अशुद्धं नाम अपि सनिश्चयम् इव वक्तुं शक्नोति। रक्षणात् पूर्वं नामानि पश्यतु।';

  @override
  String sureWords(int share) {
    return '$share प्रतिशतं यावत् निश्चये सति अनुप्रयोगः भवन्तं/भवतीं पृच्छति। ततः अधिके निश्चये स्वयं चिनोति, तथापि तत् परिवर्तयितुं शक्यते।';
  }

  @override
  String sureBelow(int share) {
    return '$share% इत्यतः न्यूनः निश्चयः: प्रश्नः पृच्छ्यते';
  }

  @override
  String sureAbove(int share) {
    return '$share% ततोऽधिकं वा: स्वयं चीयते';
  }

  @override
  String get priceNoteTokens =>
      '“प्रेषणम्” “उत्तरम्” च इत्येते मूल्ये दशलक्षटोकनानां कृते स्तः। टोकनानि शब्दानां चित्रस्य वा खण्डाः सन्ति।';

  @override
  String get appLanguage => 'अनुप्रयोगस्य भाषा';

  @override
  String get languageAuto => 'यथा दूरवाण्याम्';

  @override
  String get languageBeta => 'बीटा';

  @override
  String get languageChanges =>
      'भवदीयं चयनम् अनुप्रयोगस्य लेखम्, अस्माकं भारतीयव्यञ्जनानां नामानि, भोजनस्य सारांशं च परिवर्तयति। अन्यानि खाद्यानि आङ्ग्लभाषायां तिष्ठन्ति।';

  @override
  String languageSummaryStays(String language) {
    return 'सारांशाः $language इति भाषायां तिष्ठन्ति। ते अस्यां भाषायाम् अद्यापि न लभ्यन्ते।';
  }

  @override
  String get languageByAi =>
      'एतान् अनुवादान् AI लिखितवत्, अद्यापि ते केनापि मातृभाषिणा न परिशीलिताः। येषु “बीटा” इति चिह्नम् अस्ति तेषु सम्भवतः अधिकाः दोषाः सन्ति।';

  @override
  String get languageReport => 'दोषं सूचयतु';

  @override
  String dishName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'roti': 'रोटी (चपाती)',
      'ghee_roti': 'घृतयुक्ता रोटी',
      'paratha': 'साधारण-पराठा',
      'aloo_paratha': 'आलू-पराठा',
      'naan': 'नान-रोटी',
      'poori': 'पूरी',
      'jeera_rice': 'जीरकौदनम्',
      'veg_pulao': 'शाक-पुलावः',
      'chicken_biryani': 'चिकन-बिरयानी',
      'veg_biryani': 'शाक-बिरयानी',
      'khichdi': 'मुद्गदाल-खिचडी',
      'dal_tadka': 'दाल-तडका',
      'dal_makhani': 'दाल-मखनी',
      'rajma': 'राजमा-मसाला',
      'chole': 'छोले (चना-मसाला)',
      'kadhi': 'कढी',
      'palak_paneer': 'पालक-पनीरम्',
      'paneer_butter_masala': 'पनीर-बटर-मसाला',
      'matar_paneer': 'मटर-पनीरम्',
      'aloo_gobi': 'आलू-गोभी',
      'aloo_sabzi': 'आलू-शाकम्',
      'bhindi_masala': 'भिण्डी-मसाला',
      'baingan_bharta': 'बैङ्गन-भरता',
      'chicken_curry': 'चिकन-करी',
      'butter_chicken': 'बटर-चिकनम्',
      'tandoori_chicken': 'तन्दूरी-चिकनम्',
      'mutton_curry': 'मटन-करी',
      'raita': 'कर्कटी-रायता',
      'chicken_65': 'चिकन 65',
      'poha': 'पोहा',
      'samosa': 'समोसा',
      'pakora': 'पलाण्डु-पकोडा',
      'parippu_vada': 'परिप्पु-वडा (दाल-वडा)',
      'dhokla': 'ढोकला',
      'besan_chilla': 'बेसन-चीला',
      'pav_bhaji': 'पाव-भाजी (केवलं भाजी)',
      'masala_omelette': 'मसाला-आमलेटम्',
      'gulab_jamun': 'गुलाब-जामुनम्',
      'kheer': 'तण्डुल-पायसम्',
      'gajar_halwa': 'गाजर-हलवा',
      'sooji_halwa': 'सूजी-हलवा',
      'besan_ladoo': 'बेसन-लड्डुकम्',
      'masala_chai_sugar': 'दुग्धचायं शर्करासहितम्',
      'masala_chai_plain': 'दुग्धचायं शर्करारहितम्',
      'sweet_lassi': 'मधुरा लस्सी',
      'buttermilk': 'लवणयुक्तं तक्रम् (छास)',
      'idli': 'इडली',
      'dosa': 'साधारण-दोसा',
      'masala_dosa': 'मसाला-दोसा',
      'uttapam': 'पलाण्डु-उत्तपम्',
      'medu_vada': 'मेदु-वडा',
      'upma': 'रवा-उपमा',
      'ven_pongal': 'वेण-पोङ्गलम्',
      'sambar': 'साम्बारः',
      'rasam': 'रसम्',
      'coconut_chutney': 'नारिकेल-चटनी',
      'lemon_rice': 'निम्बूकौदनम्',
      'curd_rice': 'दध्योदनम्',
      'puttu': 'पुट्टु',
      'kadala_curry': 'कडला-करी',
      'appam': 'अप्पम्',
      'idiyappam': 'इडियप्पम्',
      'vegetable_stew': 'केरलीय-शाक-स्टू',
      'avial': 'अवियल्',
      'cabbage_thoran': 'पत्तागोभी-तोरन्',
      'beans_thoran': 'हरित-बीन्स-तोरन्',
      'kerala_parotta': 'केरलीय-परोट्टा',
      'kerala_fish_curry': 'केरलीय-मत्स्य-करी',
      'fish_fry': 'मत्स्य-फ्राई',
      'beef_ularthiyathu': 'केरलीय-बीफ-फ्राई',
      'egg_curry': 'अण्ड-करी',
      'pazham_pori': 'पषम्-पोरी (कदली-पकोडा)',
      'banana_chips': 'केरलीय-कदली-चिप्स',
      'semiya_payasam': 'सेमिया-पायसम्',
      'filter_coffee_sugar': 'फिल्टर-काफी शर्करासहिता',
      'filter_coffee_plain': 'फिल्टर-काफी शर्करारहिता',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get changeAmount => 'परिमाणं परिवर्तयतु';

  @override
  String get activityWalks => 'किञ्चित् चलनं लघुक्रीडा वा';

  @override
  String get activityFeet =>
      'बहुकालं स्थितिः चलनं च, अथवा अधिकांशेषु दिनेषु क्रीडा';

  @override
  String get activityJob => 'शारीरिकश्रमस्य कार्यं कठिनक्रीडा वा';

  @override
  String get activityHardest => 'शारीरिकश्रमस्य कार्यं कठिनक्रीडा च';

  @override
  String get activityNote =>
      'भारव्यायामं विना। तद्विषये अग्रिमः प्रश्नः अस्ति।';

  @override
  String get weightTraining => 'भारव्यायामः';

  @override
  String get trainingAge => 'कियत्कालात् व्यायामं करोमि';

  @override
  String get trainingUnder2 => '2 वर्षाभ्यां न्यूनम्';

  @override
  String get training2to5 => '2 तः 5 वर्षाणि';

  @override
  String get trainingOver5 => '5 वर्षेभ्यः अधिकम्';

  @override
  String get aimLoseFat => 'वसाह्रासः';

  @override
  String get aimBoth => 'उभयम्';

  @override
  String get aimMuscle => 'पेशीवर्धनम्';

  @override
  String get aimBothNote =>
      'शरीरभारः समानः, वसा न्यूना, पेश्यः अधिकाः। एतत् आरम्भकाणां कृते, येषां शरीरवसा अधिका तेषां कृते च उत्तमतया फलति।';

  @override
  String get paceGentle => 'सौम्या';

  @override
  String get paceSteady => 'स्थिरा';

  @override
  String get paceFast => 'शीघ्रा';

  @override
  String loseAbout(String weight, String percent) {
    return 'प्रतिसप्ताहं प्रायः $weight न्यूनं, भवदीयात् सम्भावितात् ऊर्जाव्ययात् $percent% न्यूनया ऊर्जया।';
  }

  @override
  String gainAbout(String weight, String percent) {
    return 'प्रतिसप्ताहं प्रायः $weight अधिकं, भवदीयात् सम्भावितात् ऊर्जाव्ययात् $percent% अधिकया ऊर्जया।';
  }

  @override
  String get gainFastNote =>
      'एकं लघु अध्ययनं सूचयति यत् शीघ्रतरे भारवर्धने प्रायः वसा एव वर्धते। बहूनां जनानां कृते सौम्या गतिः पर्याप्ता।';

  @override
  String get bodyFat => 'शरीरवसा';

  @override
  String bodyFatEstimated(String percent) {
    return 'प्रायः $percent%, अनुमानेन';
  }

  @override
  String bodyFatTape(String percent) {
    return 'प्रायः $percent%, मापनपट्टिकया';
  }

  @override
  String bodyFatOwn(String percent) {
    return '$percent%, भवदीया सङ्ख्या';
  }

  @override
  String bodyFatDrawn(String percent) {
    return 'प्रायः $percent%, आकृतिचित्रात्';
  }

  @override
  String get fromEstimate => 'अनुमानम्';

  @override
  String get fromTape => 'मापनपट्टिका';

  @override
  String get fromDrawing => 'आकृतिचित्रम्';

  @override
  String get bodyFatWhy => 'वसां विना यः शरीरभारः तेन लक्ष्ये प्रोटीनं गण्यते।';

  @override
  String get bodyFatEstimateNote =>
      'औन्नत्यात् शरीरभारात् वयसः लिङ्गात् च गणिता। एतत् सूत्रं यूरोपीयजनान् आधृत्य निर्मितम्, भारतीयानां कृते च बहुधा वास्तविकात् न्यूनं मानं ददाति। मापनपट्टिका उत्तमतरा।';

  @override
  String get tapeHelp =>
      'ग्रीवा: स्वरयन्त्रस्य (कण्ठमणेः) साक्षात् अधः। कटिः: पुरुषाणां नाभौ, स्त्रीणां कृशतमे स्थाने। नितम्बः: विशालतमे स्थाने। पट्टिकां समतलां स्थापयतु, किन्तु गाढं न।';

  @override
  String get tapeWrong =>
      'एताः सङ्ख्याः परस्परं न सङ्गच्छन्ते। कृपया पुनः एकवारं मापयतु।';

  @override
  String get bodyFatOwnNote =>
      'स्कैन्-परीक्षणात् तुलायन्त्रात् वा। गृहे स्थितेषु तुलायन्त्रेषु कतिपयप्रतिशताङ्कानां दोषः भवितुम् अर्हति।';

  @override
  String get drawingNote =>
      'यत् चित्रं भवदीयेन शरीरेण अधिकतमं सदृशं तत् चिनोतु। एतत् केवलं स्थूलम् अनुमानम्।';

  @override
  String bodyDrawing(String percent) {
    return 'प्रायः $percent% वसायुक्तस्य शरीरस्य आकृतिचित्रम्';
  }

  @override
  String useBodyFat(String percent) {
    return '$percent% उपयोजयतु';
  }

  @override
  String get waist => 'कटिः';

  @override
  String get neck => 'ग्रीवा';

  @override
  String get hips => 'नितम्बः';

  @override
  String get unitPercent => 'प्रतिशतम्';

  @override
  String get editMacros => 'प्रोटीनं, कार्बोहाइड्रेटं, वसा';

  @override
  String macroPart(String percent, String grams, String unit) {
    return 'ऊर्जायाः $percent%\nप्रति $unit $grams g';
  }

  @override
  String macroPartShort(String percent) {
    return 'ऊर्जायाः $percent%';
  }

  @override
  String energyStays(String kcal) {
    return 'दिनस्य योगः $kcal kcal एव तिष्ठति। एकस्मिन् परिमाणे परिवर्तिते तदनुसारम् अन्यत् परिवर्तते।';
  }

  @override
  String get backToSuggested => 'सूचितं पुनः स्थापयतु';

  @override
  String get noteProteinLow =>
      'एतत् प्रोटीनम् अधिकांशानां प्रौढानाम् आवश्यकतायाः न्यूनम् अस्ति।';

  @override
  String get noteProteinHigh =>
      'अधिकांशानां जनानाम् इतः अधिकेन प्रोटीनेन कोऽपि अतिरिक्तः लाभः न भवति।';

  @override
  String get noteFatLow =>
      'यदि ऊर्जायाः 20% इत्यतः न्यूनं वसायाः आगच्छति तर्हि शरीरे आवश्यकवसानां विटामिनानां च अभावः भवितुम् अर्हति।';

  @override
  String get noteFatHigh =>
      'एतावत्या वसया कार्बोहाइड्रेटस्य कृते न्यूनं स्थानम् अवशिष्यते। व्यायामः दैनिकजीवनं च कार्बोहाइड्रेटेन चलतः।';

  @override
  String get goalTapMacro => 'परिवर्तयितुं परिमाणं स्पृशतु।';

  @override
  String get goalLifterProtein =>
      'भारव्यायामस्य कारणात् प्रोटीनम् अधिकम्। परिवर्तयितुं परिमाणं स्पृशतु।';

  @override
  String get goalOwnMacros =>
      'एतानि परिमाणानि भवता/भवत्या परिवर्तितानि। पुनः परिवर्तयितुम् एकं स्पृशतु।';

  @override
  String get goalAskDoctor =>
      'वृक्करोगः मधुमेहः वा अस्ति चेत् अधिकप्रोटीनस्य खादनात् कार्बोहाइड्रेटस्य परिवर्तनात् वा पूर्वं वैद्यं पृच्छतु।';

  @override
  String get warnLean =>
      'भवदीया शरीरवसा पूर्वम् एव अल्पा अस्ति। इतोऽपि न्यूनीकरणेन पेशीनां स्वास्थ्यस्य च हानिः भवितुम् अर्हति।';

  @override
  String get moreCarbs => 'व्यायामदिनेषु अधिकं कार्बोहाइड्रेटम्';

  @override
  String moreCarbsNote(String training, String rest) {
    return 'व्यायामदिनेषु $training kcal, अन्येषु $rest kcal';
  }

  @override
  String get trainingDaysName => 'व्यायामदिनानि';

  @override
  String get unitAWeek => 'प्रतिसप्ताहम्';

  @override
  String get workout => 'व्यायामः';

  @override
  String workoutGoOn(String name) {
    return 'अनुवर्तयतु: $name';
  }

  @override
  String workoutToday(String name) {
    return 'अद्य: $name';
  }

  @override
  String setsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n सेट्',
      one: '$n सेट्',
    );
    return '$_temp0';
  }

  @override
  String minutesShort(String n) {
    return '$n निमेषाः';
  }

  @override
  String get workoutRunning => 'प्रचलति';

  @override
  String get startWorkout => 'आरभताम्';

  @override
  String get continueWorkout => 'अनुवर्तयतु';

  @override
  String get finishWorkout => 'व्यायामं समापयतु';

  @override
  String get repeatLast => 'पूर्वतनं पुनः करोतु';

  @override
  String get emptyWorkout => 'रिक्तः व्यायामः';

  @override
  String get emptyWorkoutNote => 'व्यायामं कुर्वन् एव अभ्यासान् चिनोतु';

  @override
  String get nextWorkout => 'भवदीयायां योजनायाम् अग्रिमः';

  @override
  String get otherWorkouts => 'अथवा अन्यः';

  @override
  String get plans => 'योजनाः';

  @override
  String get plansNote =>
      'अनुसर्तुं योजनां स्पृशतु। सर्वाः योजनाः परिवर्तयितुं शक्यन्ते।';

  @override
  String get planFullBody => 'सम्पूर्णशरीरम्';

  @override
  String get planFullBodyNote =>
      'सप्ताहे 3 दिनानि, व्यायामशालायाम्। आरम्भकाणां कृते उत्तमः आरम्भः।';

  @override
  String get planUpperLower => 'ऊर्ध्वकायः अधःकायः च';

  @override
  String get planUpperLowerNote =>
      'सप्ताहे 4 दिनानि, व्यायामशालायाम्। ये कतिपयमासान् यावत् व्यायामं कृतवन्तः तेषां कृते।';

  @override
  String get planPushPull => 'नोदनं, कर्षणं, पादौ';

  @override
  String get planPushPullNote =>
      'सप्ताहे 6 दिनानि, व्यायामशालायाम्। येषाम् अनुभवः समयः च अस्ति तेषां कृते।';

  @override
  String get planHome => 'गृहे';

  @override
  String get planHomeNote =>
      'सप्ताहे 3 दिनानि, स्वशरीरेण, पृष्ठस्यूतेन, आसन्देन च।';

  @override
  String get ownPlan => 'मम स्वीया योजना';

  @override
  String get ownPlanNote => 'प्रत्येकम् अभ्यासं स्वयं चिनोतु';

  @override
  String get sessionUpper => 'ऊर्ध्वकायः';

  @override
  String get sessionLower => 'अधःकायः';

  @override
  String get sessionPush => 'नोदनम्';

  @override
  String get sessionPull => 'कर्षणम्';

  @override
  String get sessionLegs => 'पादौ';

  @override
  String planFollowed(String name) {
    return 'अधुना $name इति योजना अनुस्रियते';
  }

  @override
  String get planStopped => 'अधुना कापि योजना न अनुस्रियते';

  @override
  String get planDeleted => 'योजना विलोपिता';

  @override
  String get deletePlan => 'योजनां विलोपयतु';

  @override
  String get copyPlan => 'योजनायाः प्रतिलिपिं करोतु';

  @override
  String copyName(String name) {
    return '$name (प्रतिलिपिः)';
  }

  @override
  String editPlan(String name) {
    return '$name इति परिवर्तयतु';
  }

  @override
  String get planName => 'नाम';

  @override
  String get workoutName => 'नाम';

  @override
  String get addWorkout => 'व्यायामं योजयतु';

  @override
  String get removeWorkout => 'एतं व्यायामम् अपनयतु';

  @override
  String get workoutRemoved => 'व्यायामः अपनीतः';

  @override
  String get addExercise => 'अभ्यासं योजयतु';

  @override
  String get exercises => 'अभ्यासाः';

  @override
  String get searchExercise => 'अभ्यासान् अन्विष्यतु';

  @override
  String get noEquipment => 'उपकरणं विना';

  @override
  String ownExercise(String name) {
    return '“$name” इति योजयतु';
  }

  @override
  String get ownExerciseNote => 'स्वीयाभ्यासरूपेण';

  @override
  String get ownExerciseMuscle => 'एषः अभ्यासः कस्याः पेश्याः कृते?';

  @override
  String get ownExerciseKind => 'किं लेखनीयम्?';

  @override
  String get kindLoad => 'भारः';

  @override
  String get kindBody => 'आवृत्तयः';

  @override
  String get kindHold => 'सेकण्ड्';

  @override
  String get kindCardio => 'निमेषाः';

  @override
  String get muscleChest => 'वक्षः';

  @override
  String get muscleBack => 'पृष्ठम्';

  @override
  String get muscleShoulders => 'स्कन्धौ';

  @override
  String get muscleBiceps => 'बाइसेप्स्';

  @override
  String get muscleTriceps => 'ट्राइसेप्स्';

  @override
  String get muscleQuads => 'ऊर्वोः अग्रभागः';

  @override
  String get muscleHamstrings => 'ऊर्वोः पृष्ठभागः';

  @override
  String get muscleGlutes => 'नितम्बपेश्यः';

  @override
  String get muscleCalves => 'पिण्डिके';

  @override
  String get muscleCore => 'मध्यकायः';

  @override
  String get muscleCardio => 'कार्डियो';

  @override
  String muscleAlso(String main, String others) {
    return '$main, साहाय्यम्: $others';
  }

  @override
  String repsShort(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n वारम्',
      one: '$n वारम्',
    );
    return '$_temp0';
  }

  @override
  String secondsShort(String n) {
    return '$n सेकण्ड्';
  }

  @override
  String extraWeightShort(String weight) {
    return '+$weight';
  }

  @override
  String get extraWeight => 'अतिरिक्तः भारः';

  @override
  String setNumber(String n) {
    return 'सेट् $n';
  }

  @override
  String rangeReps(String low, String high) {
    return '$low तः $high आवृत्तयः';
  }

  @override
  String rangeSeconds(String low, String high) {
    return '$low तः $high सेकण्ड्';
  }

  @override
  String rangeMinutes(String low, String high) {
    return '$low तः $high निमेषाः';
  }

  @override
  String get heavierNote =>
      'गतवारं प्रत्येकसेट्-मध्ये सर्वाः आवृत्तयः कृताः। अद्य भारः किञ्चित् अधिकः अस्ति।';

  @override
  String get addSet => 'सेट् योजयतु';

  @override
  String get deleteSet => 'एतत् सेट् विलोपयतु';

  @override
  String get setDeleted => 'सेट् विलोपितम्';

  @override
  String exerciseRemoved(String name) {
    return '$name इति अपनीतम्';
  }

  @override
  String removeExercise(String name) {
    return '$name इति अपनयतु';
  }

  @override
  String setDone(String n, String name, String amount) {
    return '$name, सेट् $n, $amount';
  }

  @override
  String changeSet(String n, String name) {
    return '$name, सेट् $n परिवर्तयतु';
  }

  @override
  String workoutSaved(String sets) {
    return 'व्यायामः रक्षितः: $sets';
  }

  @override
  String get workoutNothing => 'किमपि सेट् न कृतम्, अतः किमपि न रक्षितम्';

  @override
  String get workoutDeleted => 'व्यायामः विलोपितः';

  @override
  String get deleteWorkout => 'व्यायामं विलोपयतु';

  @override
  String get workoutNotInGoal =>
      'व्यायामे व्ययिता ऊर्जा खादितुं योग्ये परिमाणे न योज्यते। भवदीये दैनिकलक्ष्ये व्यायामदिनानां कृते स्थानम् अस्ति।';

  @override
  String get workoutCare =>
      'यदा कुत्रापि पीडा भवति तदा विरमतु। रोगः, आघातः, गर्भावस्था वा अस्ति चेत् आरम्भात् पूर्वं वैद्यं पृच्छतु।';

  @override
  String get workoutNoExercises => 'प्रथमम् अभ्यासं योजयतु';

  @override
  String get sets => 'सेट्';

  @override
  String get least => 'न्यूनतमम्';

  @override
  String get most => 'अधिकतमम्';

  @override
  String get workoutFailed => 'भवदीयाः व्यायामाः दर्शयितुं न शक्यन्ते।';

  @override
  String get workoutGone => 'एषः व्यायामः इतः परं नास्ति।';

  @override
  String get trainingTitle => 'व्यायामः';

  @override
  String trainingCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'व्यायामाः: $n',
      one: '$n व्यायामः',
    );
    return '$_temp0';
  }

  @override
  String get setsPerWeek => 'एकस्मिन् सप्ताहे प्रतिपेशि सेट्';

  @override
  String setsRangeNote(String low, String high) {
    return 'रेखाद्वयं $low तः $high पर्यन्तं सेट् दर्शयति, एतत् भवतः/भवत्याः कृते उत्तमं परिमाणम्। या पेशी केवलं साहाय्यं करोति सा अर्धं गण्यते।';
  }

  @override
  String muscleSets(String muscle, String sets) {
    return '$muscle: प्रतिसप्ताहं $sets सेट्';
  }

  @override
  String get progress => 'प्रगतिः';

  @override
  String progressLoad(String unit) {
    return 'एकवारम् उत्थापयितुं शक्यस्य अधिकतमभारस्य अनुमानं, $unit मध्ये';
  }

  @override
  String get progressReps => 'एकसेट्-मध्ये अधिकतमाः आवृत्तयः';

  @override
  String get progressSeconds => 'दीर्घतमं सेट्, सेकण्ड्-मध्ये';

  @override
  String get progressMinutes => 'दीर्घतमः व्यायामः, निमेषेषु';

  @override
  String get progressSoon =>
      'एतेन अभ्यासेन सह द्वितीयस्य व्यायामस्य अनन्तरं रेखा आरभ्यते।';

  @override
  String get chooseExercise => 'अभ्यासः';

  @override
  String progressWords(String n, String low, String high) {
    return 'व्यायामाः: $n, $low तः $high पर्यन्तम्';
  }

  @override
  String get weightMissing => 'भारं योजयतु';

  @override
  String get checkIn => 'समीक्षा';

  @override
  String checkInFrom(String day) {
    return 'भवदीया अग्रिमा समीक्षा $day इति दिने अस्ति।';
  }

  @override
  String checkInNeeds(String days, String first, String second) {
    return 'प्रति सप्ताहद्वयं CaloLens परिशीलयितुं शक्नोति यत् भवदीयं लक्ष्यं फलति वा इति। तदर्थं गतेषु 14 दिनेषु 10 दिनानां भोजनानि (अधुना $days), प्रत्येकस्मिन् सप्ताहे 4 प्रातःकालानां शरीरभारः च (अधुना $first, $second च) आवश्यकानि।';
  }

  @override
  String get checkInKeep => 'एवम् एव अनुवर्तताम्';

  @override
  String get checkInLess => 'किञ्चित् न्यूनं खादतु';

  @override
  String get checkInMore => 'किञ्चित् अधिकं खादतु';

  @override
  String get checkInMove => 'किञ्चित् अधिकं चलतु';

  @override
  String get checkInMeet => 'प्रथमं लक्ष्यं पूरयतु';

  @override
  String get checkInNumbers => 'भवदीयं गतं सप्ताहद्वयम्';

  @override
  String checkInDown(String weight) {
    return 'एकस्मिन् सप्ताहे भवदीयशरीरभारस्य मध्यमानं $weight न्यूनम् अभवत्।';
  }

  @override
  String checkInUp(String weight) {
    return 'एकस्मिन् सप्ताहे भवदीयशरीरभारस्य मध्यमानं $weight अधिकम् अभवत्।';
  }

  @override
  String get checkInSame => 'भवदीयशरीरभारस्य मध्यमानं समानम् एव स्थितम्।';

  @override
  String checkInWaist(String length) {
    return 'भवदीया कटिः $length न्यूना अभवत्।';
  }

  @override
  String get checkInWhyKeep =>
      'एतत् भवदीयेन लक्ष्येण सह सङ्गच्छते, अतः किमपि परिवर्तनं न आवश्यकम्।';

  @override
  String get checkInWhyStuck =>
      'भवता/भवत्या लक्ष्यं पूरितम्, किन्तु तेन शरीरभारः अत्यल्पम् एव न्यूनीभवति। प्रोटीनं समानं तिष्ठति, कार्बोहाइड्रेटं वसा च किञ्चित् न्यूनीभवतः।';

  @override
  String get checkInWhyGain =>
      'पेश्यः यावत् शीघ्रं वर्धितुं शक्नुवन्ति ततः एतत् शीघ्रतरम्। प्रोटीनं समानं तिष्ठति, कार्बोहाइड्रेटं वसा च किञ्चित् न्यूनीभवतः।';

  @override
  String get checkInWhyKeepLess =>
      'भवान्/भवती प्रायः समानं शरीरभारम् इच्छति। प्रोटीनं समानं तिष्ठति, कार्बोहाइड्रेटं वसा च किञ्चित् न्यूनीभवतः।';

  @override
  String get checkInWhyFast =>
      'एतत् एतावत् शीघ्रं यत् पेशीनाम् अपि हानिः भवितुम् अर्हति। किञ्चित् अधिकं खाद्यं पेशीः रक्षितुं साहाय्यं करोति।';

  @override
  String get checkInWhySlow =>
      'बहुपेशीवर्धनाय एतत् अतिमन्दम्। किञ्चित् अधिकं खाद्यं साहाय्यं करोति।';

  @override
  String get checkInWhyMove =>
      'भवदीयं लक्ष्यं पूर्वम् एव न्यूनतमे सुरक्षितपरिमाणे अस्ति। प्रतिदिनं प्रायः 2,000 पदानि अधिकं चलितुं प्रयतताम्, अथवा सप्ताहे द्विवारं 30 निमेषान् यावत् सुखेन चलतु।';

  @override
  String checkInWhyMeet(String eaten, String goal) {
    return 'भवता/भवत्या प्रतिदिनं $eaten kcal खादितम्, भवदीयं लक्ष्यं च $goal अस्ति। लक्ष्यस्य परिवर्तनात् पूर्वं सप्ताहद्वयं यावत् तस्य समीपतरं गन्तुं प्रयतताम्।';
  }

  @override
  String get checkInAverage => 'मध्यमानशरीरभारः';

  @override
  String checkInWeights(String before, String after) {
    return 'पूर्वं $before, ततः $after';
  }

  @override
  String get checkInEaten => 'प्रतिदिनं खादितम्';

  @override
  String get checkInUses => 'शरीरस्य दैनिकः ऊर्जाव्ययः, प्रायः';

  @override
  String checkInSet(String kcal) {
    return 'लक्ष्यं $kcal kcal इति निर्धारयतु';
  }

  @override
  String get checkInStay => 'मम लक्ष्यं यथावत्';

  @override
  String get checkInNote =>
      'भवदीयाः लिखिताः प्रविष्टीः आधृत्य अस्यां दूरवाण्यां गणितम्। एतत् अनुमानम्, न तु वैद्यकीयः उपदेशः।';

  @override
  String get waistAdd => 'स्वीयं कटिमानं योजयतु';

  @override
  String get waistNote =>
      'पुरुषाणां नाभौ, स्त्रीणां कृशतमे स्थाने। प्रातःकाले, मासे एकवारं द्विवारं वा।';

  @override
  String waistSaved(String length) {
    return 'कटिमानं रक्षितम्: $length';
  }

  @override
  String waistOn(String length, String day) {
    return '$length, $day';
  }

  @override
  String learnedKcal(String kcal) {
    return 'अत्र प्रतिदिनं $kcal kcal अन्तर्भवति, यत् भवदीयाभिः समीक्षाभिः ज्ञातम्।';
  }

  @override
  String get guides => 'मार्गदर्शिकाः';

  @override
  String get guide => 'मार्गदर्शिका';

  @override
  String get guidesIntro =>
      'भोजनस्य व्यायामस्य च विषये लघुलेखाः, तेषाम् आधारभूतैः अध्ययनैः सह।';

  @override
  String guideMinutes(String n) {
    return 'पठनकालः: $n निमेषाः';
  }

  @override
  String get guideStudies => 'अस्य आधारभूतानि अध्ययनानि';

  @override
  String get guideNext => 'अग्रिमः लेखः';

  @override
  String get guideBoth => 'वसां न्यूनीकरोतु, पेशीः वर्धयतु च';

  @override
  String get guideCalories => 'कैलर्यः कथं कार्यं कुर्वन्ति';

  @override
  String get guideProtein => 'भारतीयखाद्येभ्यः प्रोटीनम्';

  @override
  String get guideCarbsFat => 'कार्बोहाइड्रेटं वसा च';

  @override
  String get guideAround => 'व्यायामात् पूर्वं पश्चात् च भोजनम्';

  @override
  String get guideTraining => 'व्यायामः कथं करणीयः';

  @override
  String get guideCardio => 'कार्डियो पदानि च';

  @override
  String get guideSleep => 'निद्रा मानसिकक्लेशः च';

  @override
  String get guideSupplements => 'पूरकाहाराः';

  @override
  String get guideProgress => 'प्रगतेः मापनम्';

  @override
  String get guidesNote => 'भोजनं, व्यायामः, निद्रा, अन्यत् च';

  @override
  String get foodPictures => 'खाद्यचित्राणि अवतारयतु';

  @override
  String get foodPicturesNote =>
      'सर्वाणि लघुचित्राणि एकत्र आगच्छन्ति, अतः भवान्/भवती किं खादति इति कोऽपि न जानाति। यदा किमपि खाद्यम् उद्घाट्यते तदा तस्य बृहत् चित्रम् आगच्छति।';

  @override
  String pictureBy(String author, String licence) {
    return 'चित्रम्: $author, $licence';
  }

  @override
  String get pictureCredits => 'खाद्यचित्राणि कैः गृहीतानि';

  @override
  String get pictureCreditsIntro =>
      'चित्राणि Wikimedia Commons इत्यस्य स्वयंसेवकेभ्यः आगच्छन्ति। तानि लघूकृतानि, कानिचन च प्रान्तेषु कर्तितानि। अनुज्ञापत्रं द्रष्टुं चित्रं स्पृशतु।';

  @override
  String get leavesFood => 'कस्य खाद्यस्य चित्रम् उद्घाट्यते इति';

  @override
  String get foodDatabase => 'खाद्यदत्तांशकोशः';

  @override
  String get foodDatabaseNote => 'प्रत्येकं खाद्यं, तस्य सङ्ख्याः चित्रं च';

  @override
  String get allFoods => 'सर्वाणि खाद्यानि';

  @override
  String foodCount(int count, String shown) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'खाद्यानि: $shown',
      one: '$count खाद्यम्',
    );
    return '$_temp0';
  }

  @override
  String get foodSources => 'स्रोतांसि';

  @override
  String get foodSourcesNote =>
      'यदा द्वयोः स्रोतसोः समानं खाद्यम् अस्ति, तदा यत् स्रोतः सूच्याम् उपरि अस्ति तस्य खाद्यम् अन्वेषणे दृश्यते। लिखितानि भोजनानि यथावत् तिष्ठन्ति।';

  @override
  String get yourFoods => 'भवदीयानि खाद्यानि';

  @override
  String get yourFoodsNote => 'सर्वदा सक्रियाणि, सर्वदा प्रथमानि';

  @override
  String get indianDishes => 'भारतीयव्यञ्जनानि';

  @override
  String get packagedFoods => 'संवेष्टितानि खाद्यानि';

  @override
  String get sourceUsdaLong => 'USDA-खाद्यदत्तांशः';

  @override
  String moveUp(String name) {
    return '$name इति उपरि नयतु';
  }

  @override
  String moveDown(String name) {
    return '$name इति अधः नयतु';
  }

  @override
  String get pictures => 'चित्राणि';

  @override
  String get picturesAll => 'सर्वाणि चित्राणि अस्यां दूरवाण्यां रक्षतु';

  @override
  String picturesAllNote(String mb) {
    return '$mb MB, Wi-Fi द्वारा उत्तमम्। नूतनानि चित्राणि स्वयम् आगच्छन्ति।';
  }

  @override
  String picturesComing(String here, String total) {
    return '$total मध्ये $here प्राप्तानि';
  }

  @override
  String picturesHere(String total, String mb) {
    return 'सर्वाणि $total प्राप्तानि, $mb MB';
  }

  @override
  String get picturesStopped =>
      'अवतारणं स्थगितम्। अन्तर्जालसम्पर्कं परिशीलयतु, ततः पुनः प्रयतताम्।';

  @override
  String get picturesLook => 'नूतनानि चित्राणि अन्विष्यतु';

  @override
  String get picturesFresh => 'नूतनानि चित्राणि प्राप्तानि';

  @override
  String get picturesSame => 'नूतनतमानि चित्राणि सन्ति एव';

  @override
  String get picturesFailed =>
      'चित्राणि न प्राप्तानि। अन्तर्जालसम्पर्कं परिशीलयतु।';

  @override
  String get picturesDelete => 'बृहन्ति चित्राणि विलोपयतु';

  @override
  String get picturesDeleted => 'बृहन्ति चित्राणि विलोपितानि';

  @override
  String get nutrientsShown => 'दर्शनीयानि पोषकतत्त्वानि';

  @override
  String get nutrientsShownNote =>
      'प्रोटीनं, कार्बोहाइड्रेटं, वसां च अतिरिच्य। बहूनां खाद्यानां कृते एतेषु केषाञ्चित् दत्तांशः नास्ति।';

  @override
  String get sugar => 'शर्करा';

  @override
  String get satFat => 'सन्तृप्तवसा';

  @override
  String get sodium => 'सोडियम्';

  @override
  String get filter => 'फिल्टरः';

  @override
  String get filterAll => 'सर्वाणि';

  @override
  String get filterEdited => 'सम्पादितानि';

  @override
  String get filterHidden => 'गोपितानि';

  @override
  String filtersOn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'फिल्टराः: $count',
      one: '$count फिल्टरः',
    );
    return '$_temp0';
  }

  @override
  String get filterClear => 'फिल्टरान् अपनयतु';

  @override
  String filterShow(int count, String shown) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'खाद्यानि दर्शयतु: $shown',
      one: '$count खाद्यं दर्शयतु',
      zero: 'खाद्यानि न सन्ति',
    );
    return '$_temp0';
  }

  @override
  String get foodKind => 'खाद्यस्य प्रकारः';

  @override
  String get foodSource => 'स्रोतः';

  @override
  String get foodOrder => 'क्रमः';

  @override
  String get orderName => 'नाम';

  @override
  String get orderKcal => 'अधिकतमं कैलरीमानम्';

  @override
  String get orderProtein => 'अधिकतमं प्रोटीनम्';

  @override
  String get kindFlatbread => 'रोटी दोसा च';

  @override
  String get kindBread => 'पावरोटिका';

  @override
  String get kindGrain => 'ओदनं धान्यानि च';

  @override
  String get kindCurry => 'दाल करी च';

  @override
  String get kindMeat => 'मांसम्';

  @override
  String get kindFish => 'मत्स्याः';

  @override
  String get kindEgg => 'अण्डम्';

  @override
  String get kindDairy => 'दुग्धं दधि च';

  @override
  String get kindVegetable => 'शाकानि';

  @override
  String get kindFruit => 'फलानि';

  @override
  String get kindNut => 'शुष्कफलानि बीजानि च';

  @override
  String get kindSweet => 'मिष्टान्नानि';

  @override
  String get kindSnack => 'अल्पाहाराः';

  @override
  String get kindFastFood => 'शीघ्राहारः';

  @override
  String get kindHotDrink => 'चायं काफी च';

  @override
  String get kindDrink => 'शीतपेयानि';

  @override
  String get kindFat => 'तैलं घृतं च';

  @override
  String get kindOther => 'अन्यत्';

  @override
  String get noFoodsHere => 'अत्र किमपि नास्ति';

  @override
  String get noFoodsYours => 'स्वयं योजितानि खाद्यानि अत्र दृश्यन्ते।';

  @override
  String get noFoodsEdited =>
      'किमपि खाद्यम् उद्घाट्य तस्य सङ्ख्याः, नाम, चित्रं वा परिवर्तयितुं “खाद्यं सम्पादयतु” इति स्पृशतु।';

  @override
  String get noFoodsFavourites =>
      'खाद्यस्य तारकं स्पृशतु, ततः तत् अत्र लभ्यते।';

  @override
  String get noFoodsHidden =>
      'गोपितानि खाद्यानि सर्वाभ्यः सूचीभ्यः अन्वेषणात् च अपगच्छन्ति, अत्र च तिष्ठन्ति।';

  @override
  String get noFoodsFilter =>
      'किमपि खाद्यं न लब्धम्। न्यूनतरैः फिल्टरैः अन्येन शब्देन वा प्रयतताम्।';

  @override
  String get noData => 'दत्तांशः नास्ति';

  @override
  String get hideFood => 'गोपयतु';

  @override
  String get unhideFood => 'पुनः दर्शयतु';

  @override
  String get foodHidden => 'खाद्यं गोपितम्। लिखितानि भोजनानि तिष्ठन्ति।';

  @override
  String get foodShown => 'खाद्यं पुनः दृश्यते';

  @override
  String get addToMeal => 'भोजने योजयतु';

  @override
  String get backToOriginal => 'मूलरूपं पुनः आनयतु';

  @override
  String get originalBack => 'मूलरूपं पुनः आगतम्';

  @override
  String get similarFood => 'सदृशं खाद्यम्';

  @override
  String updateOldMeals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'येषां सङ्ख्याः भिन्नाः तानि पुरातनानि भोजनानि: $count।',
      one: '$count पुरातने भोजने भिन्नाः सङ्ख्याः सन्ति।',
    );
    return '$_temp0';
  }

  @override
  String get updateOldMealsYes => 'अद्यतनं करोतु';

  @override
  String oldMealsUpdated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'अद्यतनीकृतानि भोजनानि: $count',
      one: '$count भोजनम् अद्यतनीकृतम्',
    );
    return '$_temp0';
  }

  @override
  String get picture => 'चित्रम्';

  @override
  String get pictureTake => 'चित्रं गृह्णातु';

  @override
  String get pictureChoose => 'अनुप्रयोगात् चिनोतु';

  @override
  String get pictureNone => 'चित्रं विना';

  @override
  String get pictureUsual => 'सामान्यं चित्रम्';

  @override
  String get pictureYours => 'भवदीयं चित्रम्';

  @override
  String get searchPictures => 'चित्राणि अन्विष्यतु';

  @override
  String get searchPackaged => 'संवेष्टितानि खाद्यानि अन्तर्जाले अन्विष्यतु';

  @override
  String get searchPackagedNote =>
      'केवलम् एतं शब्दम् Open Food Facts इत्यत्र प्रेषयति';

  @override
  String packagedNone(String query) {
    return '“$query” इत्यस्य कृते Open Food Facts इत्यत्र सम्पूर्णसूचनायुक्तः कोऽपि उत्पादः नास्ति।';
  }

  @override
  String get packagedBusy =>
      'Open Food Facts इत्यत्र अधुना अत्यधिकानि अन्वेषणानि भवन्ति। एकनिमेषात् परं पुनः प्रयतताम्।';

  @override
  String get ukBody =>
      'बहूनि खाद्यानि McCance and Widdowson’s Composition of Foods इत्यतः आगच्छन्ति, यत् UK-सर्वकारेण प्रकाशितम्। तस्मिन् Open Government Licence v3.0 इति अनुज्ञापत्रस्य अधीना सार्वजनिकक्षेत्रस्य सूचना अस्ति। UK-देशः एतम् अनुप्रयोगं न अनुमोदयति। तस्य कार्बोहाइड्रेटे खाद्यतन्तुः न गण्यते, USDA इत्यस्य कार्बोहाइड्रेटे तु गण्यते।';

  @override
  String howToDo(String name) {
    return '$name कथं कर्तव्यम्';
  }

  @override
  String figureOf(String name, String muscles) {
    return '$name इत्यस्य चित्रम्। $muscles।';
  }

  @override
  String get worksMost => 'अधिकतमं कार्यम्';

  @override
  String get helps => 'साहाय्यम्';

  @override
  String get youNeed => 'किम् आवश्यकम्';

  @override
  String get gearDumbbell => 'डम्बेल्';

  @override
  String get gearBarbell => 'बारबेल्';

  @override
  String get gearMachine => 'यन्त्रं केबलं वा';

  @override
  String get stopFigure => 'गतिं स्थगयतु';

  @override
  String get playFigure => 'गतिं दर्शयतु';

  @override
  String get figureStart => 'आरम्भः';

  @override
  String get figureEnd => 'अन्तः';

  @override
  String get tipsUnchecked =>
      'चित्रं सूचनाः च CaloLens इत्यनेन निर्मितानि। अद्यावधि कोऽपि प्रशिक्षकः एतानि न परीक्षितवान्।';

  @override
  String get tipsInEnglish =>
      'अधुना सूचनाः केवलम् आङ्ग्लभाषायां हिन्दीभाषायां च सन्ति।';

  @override
  String get logScan => 'स्कैन्';

  @override
  String get scanTitle => 'पुटकं स्कैन् करोतु';

  @override
  String get scanPoint => 'बारकोडः अथवा पोषणसारणी';

  @override
  String get scanPointTable => 'कैमरां पोषणसारण्याः सम्मुखे धरतु';

  @override
  String get scanReading => 'सारणी पठ्यते, दूरवाणीं स्थिरां धरतु';

  @override
  String get scanReadingPhoto => 'चित्रं पठ्यते';

  @override
  String get scanReadTable => 'तत्स्थाने सारणीं पठतु';

  @override
  String get scanNowTable => 'इदानीं पोषणसारणी';

  @override
  String get scanNotFound =>
      'Open Food Facts इत्यत्र एषः बारकोडः अद्यापि नास्ति। कैमरां पोषणसारण्याः सम्मुखे धरतु। ततः एतत् खाद्यं भवदीयायां सूच्यां स्थास्यति, पुनः उपयोक्तुं च शक्यते।';

  @override
  String get scanNoValues =>
      'Open Food Facts इत्यत्र एषः उत्पादः अस्ति, किन्तु तस्य पोषणमानानि न सन्ति अथवा अशुद्धानि सन्ति। कैमरां पुटकस्य पोषणसारण्याः सम्मुखे धरतु।';

  @override
  String get scanTableOffline =>
      'अथवा कैमरां पोषणसारण्याः सम्मुखे धरतु। एतत् अन्तर्जालं विना अपि कार्यं करोति।';

  @override
  String get scanType => 'मानानि टङ्कयतु';

  @override
  String get scanUnclear => 'सारण्याः पठनं कठिनम् अस्ति';

  @override
  String get scanUnclearTip => 'दूरवाणीं समीपे ऋजुतया च धरतु, प्रभां परिहरतु।';

  @override
  String scanMissing(String names) {
    return 'न लब्धम्: $names।';
  }

  @override
  String get scanNoTable => 'पोषणसारणी न लब्धा';

  @override
  String get scanNoTableTip =>
      'चित्रे सम्पूर्णा सारणी भवेत्, आङ्ग्लभाषया स्पष्टा च।';

  @override
  String scanReadWith(String provider) {
    return '$provider इत्यनेन पाठयतु';
  }

  @override
  String scanAsking(String provider) {
    return '$provider सारणीं पठति';
  }

  @override
  String get scanTableRead => 'सारणी पठिता';

  @override
  String get scanNumber => 'अथवा बारकोडं टङ्कयतु';

  @override
  String get scanAgain => 'पुनः स्कैन् करोतु';

  @override
  String get scanTableOpen => 'सङ्ख्याः परिशीलयितुं स्पृशतु।';

  @override
  String get scanPrivacy =>
      'सारण्यः अस्यां दूरवाण्याम् एव पठ्यन्ते। केवलं बारकोडसङ्ख्या Open Food Facts इत्यत्र प्रेष्यते। तत्रत्यः दत्तांशः स्वयंसेवकैः दत्तः, अतः पुटके मुद्रिताभिः सङ्ख्याभिः सह तस्य तुलनां करोतु।';

  @override
  String get scanRowNote => 'पोषणसारणीतः एतत् प्रपत्रं पूरयति';

  @override
  String get labelPhoto => 'पोषणसारणी';

  @override
  String get labelPhotoOpen => 'पोषणसारण्याः चित्रम्, उद्घाटयतु';

  @override
  String get labelCompare => 'सङ्ख्यानां चित्रेण सह तुलनां करोतु।';

  @override
  String labelDoubts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'चित्रेण सह तुलनां करोतु। $count सङ्ख्याः परिशीलनीयाः।',
      one: 'चित्रेण सह तुलनां करोतु। 1 सङ्ख्या परिशीलनीया।',
    );
    return '$_temp0';
  }

  @override
  String get labelCheck => 'परिशीलयतु';

  @override
  String get labelNotRead => 'न पठितम्। टङ्कयतु।';

  @override
  String get hundredMl => '100 ml';

  @override
  String get frontPhoto => 'पुरोभागस्य चित्रम्';

  @override
  String get frontNoName =>
      'नाम पठितुं न शक्तम्। एतत् चित्रम् इदानीम् अस्य खाद्यस्य चित्रम् अस्ति।';

  @override
  String get units => 'मापनैककानि';

  @override
  String get unitsMetric => 'मेट्रिक्';

  @override
  String get unitsUs => 'अमेरिकीयम्';

  @override
  String get lockBackup => 'कूटवाक्येन पिदधातु';

  @override
  String get lockBackupOn =>
      'यः कूटवाक्यं जानाति, केवलं सः सञ्चिकाम् उद्घाटयितुं शक्नोति।';

  @override
  String get lockBackupOff =>
      'यस्य समीपे सञ्चिका अस्ति, सः तां पठितुं शक्नोति।';

  @override
  String get backupPhotos => 'भोजनचित्राणि योजयतु';

  @override
  String backupPhotosNote(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count चित्राणि, प्रायः $size',
      one: '1 चित्रम्, प्रायः $size',
    );
    return '$_temp0';
  }

  @override
  String get backupNoPhotos => 'अद्यापि भोजनचित्राणि न रक्षितानि';

  @override
  String get backupSaving => 'रक्ष्यते';

  @override
  String backupSavedOpen(String file) {
    return '$file\nएतां सुरक्षितस्थाने स्थापयतु। यस्य समीपे एषा अस्ति, सः एतां पठितुं शक्नोति।';
  }

  @override
  String photosRestored(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count चित्राणि पुनः स्वभोजनैः सह सन्ति।',
      one: '1 चित्रं पुनः स्वभोजनेन सह अस्ति।',
    );
    return '$_temp0';
  }

  @override
  String get startSkip => 'त्यजतु';

  @override
  String get startNext => 'अग्रे';

  @override
  String get startNotNow => 'अधुना न';

  @override
  String get startLater => 'पश्चात्';

  @override
  String startPageOf(int n, int all) {
    return '$all पृष्ठेषु $n';
  }

  @override
  String get startSkipped =>
      'भवदीयानि उत्तराणि रक्षितानि। विन्यासेषु यदा कदापि अग्रे गन्तुं शक्यते।';

  @override
  String get typeNumber => 'लेखितुं स्पृशतु';

  @override
  String get startHello => 'नमस्ते।';

  @override
  String get startHelloNote =>
      'वयं त्रयः बिन्दवः, अस्माकं केचन प्रश्नाः सन्ति। प्रत्येकम् उत्तरं पश्चात् परिवर्तयितुं शक्यते।';

  @override
  String get startHaveBackup => 'मम समीपे सुरक्षाप्रतिः अस्ति';

  @override
  String get startPlate => 'भवदीयायां स्थालिकायां किम् अस्ति?';

  @override
  String get startPlateNote =>
      'कानिचन खाद्यानि स्पृशतु। चायम् अपि गण्यते। क्षम्यताम्।';

  @override
  String startPlateAdd(String food, String kcal) {
    return 'स्थालिकायां स्थापयतु: $food, $kcal kcal';
  }

  @override
  String get startPlateOff => 'अन्तिमम् अपनयतु';

  @override
  String get startAte => 'एतत् सत्यमेव मया खादितम्';

  @override
  String get startPlaying => 'केवलं क्रीडा आसीत्';

  @override
  String get startAteSaved => 'एतत् भवदीयायां दैनन्दिन्याम् अस्ति।';

  @override
  String get startKitchen => 'का पाकशाला गृहमिव प्रतिभाति?';

  @override
  String get startKitchenNote =>
      'एतेन भवदीयं भोजनं प्रत्यभिज्ञातुं साहाय्यं भवति। अन्यत् सर्वम् अपि खादतु।';

  @override
  String get startBothKitchens => 'उभे';

  @override
  String get startAge => 'भवदीयं वयः कियत्?';

  @override
  String get startAgeNote => 'पिष्टकं केवलम् अलङ्काराय अस्ति।';

  @override
  String get startYoung =>
      'ऊर्जागणनासाधनं केवलं प्रौढानां कृते अस्ति, अतः तान् प्रश्नान् त्यजामः। अन्यत् सर्वं भवत्कृते अपि अस्ति।';

  @override
  String get startHeight => 'भवदीयम् औन्नत्यं कियत्?';

  @override
  String get startHeightNote => 'प्रतिक्षणम् उन्नततरम्।';

  @override
  String get startWeight => 'भवदीयः शरीरभारः कियान्?';

  @override
  String get startWeightNote => 'आरम्भाय एका सङ्ख्या, एतावदेव।';

  @override
  String get startFat => 'शरीरवसा च कियती?';

  @override
  String get startFatNote =>
      'आनुमानिकी सङ्ख्या पर्याप्ता। एतेन योग्यां प्रोटीनमात्रां निर्णेतुं साहाय्यं भवति।';

  @override
  String get startFatEstimate => 'अनुमानं करोतु';

  @override
  String get startFatChoose => 'चिनोतु अथवा मापयतु';

  @override
  String get startMove => 'भवदीयं दैनिकं चलनं कियत्?';

  @override
  String get startTraining => 'किं भारव्यायामः क्रियते?';

  @override
  String get startTrainingNote => 'शाकस्यूताः न गण्यन्ते। अधुना यावत्।';

  @override
  String startTrainingDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'सप्ताहे $days दिनानि',
      two: 'सप्ताहे 2 दिने',
      one: 'सप्ताहे 1 दिनम्',
      zero: 'सम्प्रति न',
    );
    return '$_temp0';
  }

  @override
  String get startPlan => 'व्यायामयोजना आवश्यकी वा?';

  @override
  String get startPlanNote => 'कस्मिन् दिने किं करणीयम् इति एषा वदति।';

  @override
  String get startPlanFits => 'भवदीयदिनानुरूपा';

  @override
  String get startPlanTake => 'एतां योजनाम् अनुसरतु';

  @override
  String get startNoPlan => 'योजना मास्तु';

  @override
  String get startAim => 'भवदीया इच्छा का?';

  @override
  String get startOwnNumber => 'मम स्वकीया सङ्ख्या अस्ति';

  @override
  String get startCalculate => 'मम कृते गणयतु';

  @override
  String get startOwnNote => 'सामान्यदिने आहारात् यावती ऊर्जा अभीष्टा।';

  @override
  String get startGoal => 'एकस्यां सङ्ख्यायां भवदीयं दिनम्';

  @override
  String get startApp => 'स्वानुकूलं करोतु';

  @override
  String get startAppNote => 'त्रयः पिञ्जाः, प्रतिबिन्दु एकः।';

  @override
  String get startLock => 'सुरक्षाप्रतिसञ्चिकाः पिदधातु';

  @override
  String get startAi => 'वदतु अथवा चित्रं गृह्णातु';

  @override
  String get startAiNote =>
      'वाक्यात् चित्रात् वा भोजनं लिख्यते। तदर्थं कस्याश्चित् AI-सेवायाः कुञ्चिका आवश्यकी। यत् प्रेष्यते तदेव सा सेवा प्राप्नोति।';

  @override
  String get startAiConnect => 'योजयतु';

  @override
  String startAiConnected(String name) {
    return '$name योजितम्।';
  }

  @override
  String get startReady => 'सर्वं सिद्धम्।';

  @override
  String get startReadyNote => 'बिन्दवः अधुना किञ्चित् स्वपन्ति। आरभ्यताम्।';

  @override
  String get startNoGoal =>
      'अधुना यावत् लक्ष्यं नास्ति। तत् विन्यासेषु लभ्यते।';

  @override
  String get startAgain => 'आरम्भं पुनः चालयतु';

  @override
  String get startAgainNote =>
      'भवदीयानि उत्तराणि पूरितानि भविष्यन्ति, भोजनानि च तथैव स्थास्यन्ति।';

  @override
  String get logHoldTip =>
      'सूचना: “लिखतु” इति स्पृष्ट्वा धरतु, उपरि सारयतु च। एवं चयनं शीघ्रतरम्।';

  @override
  String get notifications => 'सूचनाः';

  @override
  String get notificationsOff => 'सर्वाः निष्क्रियाः';

  @override
  String get notificationsNote =>
      'भोजनानि, व्यायामः, शरीरभारः, सुरक्षाप्रतिः च';

  @override
  String get notificationsIntro =>
      'स्मारणानि अस्याम् एव दूरवाण्यां निर्मीयन्ते। तानि खादितं शरीरभारं वा कदापि न दर्शयन्ति।';

  @override
  String get remindMeals => 'अद्यापि अलिखितानि भोजनानि';

  @override
  String get remindMealsNote => 'केवलं यावत् तत् भोजनं रिक्तम् अस्ति';

  @override
  String remindAt(String time) {
    return '$time इति समये';
  }

  @override
  String remindUsual(String time) {
    return '$time इति समये, भवदीयात् सामान्यसमयात् परम्';
  }

  @override
  String get remindNever => 'एतत् भोजनं भवता/भवत्या न लिख्यते';

  @override
  String get remindFollow => 'मम सामान्यसमयम् अनुसरतु';

  @override
  String get remindWorkout => 'व्यायामदिनानि';

  @override
  String get remindWorkoutNote => 'भवदीयायाः योजनायाः दिनेषु';

  @override
  String get remindNoPlan => 'योजनायाः अनुसरणे आरब्धे सति आरभ्यते';

  @override
  String get remindRest => 'विरामस्य समाप्तिः';

  @override
  String get remindRestNote =>
      'सेट्-द्वयस्य मध्ये सङ्केतः, पटले निष्क्रिये अपि';

  @override
  String get remindRestOpen =>
      'केवलं यावत् अनुप्रयोगः उद्घाटितः अस्ति। पटले निष्क्रिये अपि सङ्केतं प्राप्तुं दूरवाण्यां यथासमयं सूचनायाः अनुमतिः आवश्यकी।';

  @override
  String get remindAllow => 'अनुमतिं ददातु';

  @override
  String get remindWeight => 'सप्ताहे एकवारं शरीरभारः';

  @override
  String get remindWeightNote => 'केवलं यदि 7 दिनानि यावत् शरीरभारः न तोलितः';

  @override
  String get remindCheckIn => 'प्रति सप्ताहद्वयं समीक्षा';

  @override
  String get remindCheckInNote =>
      'केवलं यदि पर्याप्तानि भोजनानि शरीरभाराः च लिखिताः';

  @override
  String get remindBackup => 'मासे एकवारं सुरक्षाप्रतिः';

  @override
  String get remindBackupNote =>
      'केवलं यदि गतसुरक्षाप्रतेः परं नूतनानि भोजनानि सन्ति';

  @override
  String get remindBlocked =>
      'भवदीया दूरवाणी CaloLens इत्यस्य सूचनाः न दर्शयति। दूरवाण्याः विन्यासेषु तासाम् अनुमतिं ददातु।';

  @override
  String get remindTest => 'परीक्षणसूचनां प्रेषयतु';

  @override
  String get remindTestTitle => 'एतत् परीक्षणम् अस्ति';

  @override
  String get remindTestBody => 'भवदीयानि स्मारणानि ईदृशानि भविष्यन्ति।';

  @override
  String get remindMissing => 'स्मारणं न आगतम्?';

  @override
  String get remindMissingBody =>
      'काश्चन दूरवाण्यः विद्युत्कोषस्य (बैटरी) रक्षणाय स्मारणानि अवरुन्धन्ति। दूरवाण्याः विन्यासान् उद्घाटयतु, CaloLens चिनोतु, तस्य स्वयम् आरम्भाय बैटरीसीमां विना चलनाय च अनुमतिं ददातु। स्मारणम् एकघण्टापर्यन्तं विलम्बेन अपि आगन्तुं शक्नोति।';

  @override
  String get noticeMealBody => 'किं खादितम्? वदतु, अथवा चित्रं गृह्णातु।';

  @override
  String get noticeWorkout => 'व्यायामदिनम्';

  @override
  String noticeWorkoutBody(String name) {
    return 'अग्रिमः: $name';
  }

  @override
  String get noticeRest => 'विरामः समाप्तः';

  @override
  String get noticeRestBody => 'अग्रिमं सेट् कर्तुं समयः';

  @override
  String get noticeWeight => 'शरीरभारं तोलयितुं समयः';

  @override
  String get noticeWeightBody =>
      'सप्ताहे एकवारं पर्याप्तम्। भारस्य प्रवृत्तिः एव महत्त्वपूर्णा।';

  @override
  String get noticeCheckIn => 'सप्ताहद्वयं पूर्णम्';

  @override
  String get noticeCheckInBody => 'भवदीये लक्ष्ये कियती प्रगतिः इति पश्यतु।';

  @override
  String get noticeBackup => 'सुरक्षाप्रतिं रक्षतु';

  @override
  String get noticeBackupBody =>
      'भवदीया दैनन्दिनी केवलम् अस्यां दूरवाण्याम् अस्ति।';

  @override
  String get startRemind => 'मां भोजनानि स्मारयतु';

  @override
  String restLeft(String time) {
    return 'विरामः: $time';
  }

  @override
  String restOver(String time) {
    return 'विरामः $time पूर्वं समाप्तः';
  }

  @override
  String restLength(String time) {
    return 'विरामः $time। परिवर्तयितुं स्पृशतु।';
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
  String get startNew => 'किं कैलरीगणना भवत्कृते नूतना?';

  @override
  String get startNewYes => 'आम्, मां बोधयतु';

  @override
  String get startNewYesNote => '5 लघूनि पृष्ठानि';

  @override
  String get startNewNo => 'मया पूर्वं गणना कृता';

  @override
  String get startNewNoNote => 'केवलं भोजनं कथं लेखनीयम् इति';

  @override
  String get startEnergy => 'कैलरी नाम किम्?';

  @override
  String get startEnergyNote =>
      'ऊर्जायाः अल्पं परिमाणम्। आहारः ऊर्जां ददाति, शरीरं च तस्याः उपयोगं करोति, निद्रायाम् अपि। अनुप्रयोगः कैलरीं kcal इति लिखति।';

  @override
  String get startEnergySame =>
      'एकचमसमिते तैले यावती ऊर्जा अस्ति, प्रायः तावती एव एतेषु एकैकस्मिन् अस्ति:';

  @override
  String get startBalance => 'न्यूनं, समानम् अधिकं वा खादनम्?';

  @override
  String get startBalanceNote =>
      'शरीरं यावतीम् ऊर्जाम् उपयुङ्क्ते, तया सह तुलना।';

  @override
  String get startLess => 'न्यूनम्';

  @override
  String get startSame => 'समानम्';

  @override
  String get startMore => 'अधिकम्';

  @override
  String get startLessNote =>
      'कतिपयेषु सप्ताहेषु शरीरभारः शनैः शनैः न्यूनीभवति।';

  @override
  String get startSameNote => 'शरीरभारः प्रायः समानः तिष्ठति।';

  @override
  String get startMoreNote => 'कतिपयेषु सप्ताहेषु शरीरभारः शनैः शनैः वर्धते।';

  @override
  String get startOneDay =>
      'एकेन दिनेन अत्यल्पं परिवर्तनं भवति। लवणेन जलेन च अपि तुलायां शरीरभारः न्यूनः अधिकः वा दृश्यते।';

  @override
  String get startThree => 'वयं प्रोटीनं, कार्बोहाइड्रेटं, वसा च।';

  @override
  String get startThreeNote =>
      'आहारः अस्माकं मिश्रणम् अस्ति। अनुप्रयोगे सर्वत्र अस्माकं वर्णाः दृश्यन्ते।';

  @override
  String get startProtein =>
      'शरीरस्य निर्माणं क्षतिपूरणं च करोति। दाल, दधि, अण्डानि, पनीरं, मत्स्याः।';

  @override
  String get startCarbs => 'शीघ्रं लभ्या ऊर्जा। ओदनं, रोटी, फलानि, शर्करा।';

  @override
  String get startFatIs => 'अल्पे स्थाने बह्वी ऊर्जा। तैलं, घृतं, शुष्कफलानि।';

  @override
  String get startDay => 'प्रतिदिनम् एका सङ्ख्या';

  @override
  String get startDayNote =>
      'एकस्मिन् दिने प्रायः कियत् खादनीयम् इति भवदीयं लक्ष्यं दर्शयति। एतत् केवलम् उदाहरणम्।';

  @override
  String startDayOf(Object kcal) {
    return '$kcal मध्ये';
  }

  @override
  String get startDayWeek =>
      'किञ्चित् न्यूनम् अधिकं वा भवति चेत् अपि समीचीनम्। एकं दिनं न, सम्पूर्णः सप्ताहः गण्यते।';

  @override
  String startLog(Object log) {
    return 'भोजनात् परं “$log” इति स्पृशतु';
  }

  @override
  String get startLogNote =>
      'एषः अनुप्रयोगस्य अधोभागे हरितः पिञ्जः अस्ति। अत्र प्रयतताम्। किमपि न रक्ष्यते।';

  @override
  String get startLogEmpty => 'अत्र अधुना यावत् किमपि नास्ति';

  @override
  String get startWay => 'एकं प्रकारं चिनोतु';

  @override
  String get startWayNote =>
      'ध्वनये चित्रेभ्यः च AI-सेवायाः कुञ्चिका आवश्यकी। तद्विषये पश्चात् वदामः।';

  @override
  String get startCheck => 'परिशीलयतु';

  @override
  String get startCheckSaid => 'भवदीयं वचनम्: “दाल द्वे रोट्यौ च।”';

  @override
  String get startCheckPhoto => 'भवदीयायाः स्थालिकायाः चित्रं गृहीतम्।';

  @override
  String get startCheckSearch => '“दाल” इति टङ्कितम्।';

  @override
  String get startCheckScan => 'कैमरा पुटकस्य सम्मुखे धृता।';

  @override
  String get startCheckNote =>
      'कैलरीमानं खाद्यसारण्याः आगच्छति। अनुप्रयोगे खाद्यं तस्य परिमाणं वा परिवर्तयितुं खाद्यं स्पृशतु।';

  @override
  String get startLogged => 'एतावदेव।';

  @override
  String get startLoggedNote =>
      'प्रत्येकस्मात् भोजनात्, अल्पाहारात्, पेयात् च परम् एवमेव। अलेखनात् अनुमानं वरम्।';

  @override
  String get startOtherWay => 'अन्येन प्रकारेण प्रयतताम्';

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
