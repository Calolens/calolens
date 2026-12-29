// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Telugu (`te`).
class AppLocalizationsTe extends AppLocalizations {
  AppLocalizationsTe([String locale = 'te']) : super(locale);

  @override
  String get today => 'ఈరోజు';

  @override
  String get yesterday => 'నిన్న';

  @override
  String get diary => 'డైరీ';

  @override
  String get trends => 'ట్రెండ్స్';

  @override
  String get settings => 'సెట్టింగ్‌లు';

  @override
  String get slotBreakfast => 'అల్పాహారం';

  @override
  String get slotLunch => 'మధ్యాహ్న భోజనం';

  @override
  String get slotSnack => 'స్నాక్';

  @override
  String get slotDinner => 'రాత్రి భోజనం';

  @override
  String kcal(String value) {
    return '$value kcal';
  }

  @override
  String get protein => 'ప్రోటీన్';

  @override
  String get carbs => 'కార్బ్స్';

  @override
  String get fatName => 'కొవ్వు';

  @override
  String get fiber => 'ఫైబర్';

  @override
  String get energy => 'శక్తి';

  @override
  String unitPiece(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'పీసులు',
      one: 'పీస్',
    );
    return '$_temp0';
  }

  @override
  String unitKatori(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'గిన్నెలు',
      one: 'గిన్నె',
    );
    return '$_temp0';
  }

  @override
  String unitBowl(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'బౌల్స్',
      one: 'బౌల్',
    );
    return '$_temp0';
  }

  @override
  String unitCup(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'కప్పులు',
      one: 'కప్పు',
    );
    return '$_temp0';
  }

  @override
  String unitGlass(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'గ్లాసులు',
      one: 'గ్లాసు',
    );
    return '$_temp0';
  }

  @override
  String unitPlate(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'ప్లేట్లు',
      one: 'ప్లేటు',
    );
    return '$_temp0';
  }

  @override
  String unitLadle(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'గరిటెలు',
      one: 'గరిటె',
    );
    return '$_temp0';
  }

  @override
  String get unitTablespoon => 'టేబుల్ స్పూన్';

  @override
  String get unitTeaspoon => 'టీస్పూన్';

  @override
  String unitSlice(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'స్లైసులు',
      one: 'స్లైస్',
    );
    return '$_temp0';
  }

  @override
  String unitServing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'సర్వింగ్‌లు',
      one: 'సర్వింగ్',
    );
    return '$_temp0';
  }

  @override
  String get fatNone => 'అస్సలు లేదు';

  @override
  String get fatLittle => 'కొంచెం';

  @override
  String get fatNormal => 'మామూలుగా';

  @override
  String get fatLots => 'ఎక్కువ';

  @override
  String get fatQuestion => 'నూనె, నెయ్యి లేదా వెన్న ఎంత వేశారు?';

  @override
  String get sourceUsda => 'USDA';

  @override
  String get sourceUk => 'యూకే ఆహార డేటా';

  @override
  String get sourceRecipe => 'మా రెసిపీ, ఒక అంచనా';

  @override
  String get sourceOff => 'Open Food Facts';

  @override
  String get sourceUser => 'మీ ఆహారం';

  @override
  String get sourceAi => 'AI అంచనా';

  @override
  String get cancel => 'రద్దు చేయండి';

  @override
  String get save => 'సేవ్ చేయండి';

  @override
  String get done => 'పూర్తయింది';

  @override
  String get undo => 'అన్‌డూ చేయండి';

  @override
  String get delete => 'తొలగించండి';

  @override
  String get remove => 'తీసివేయండి';

  @override
  String get add => 'జోడించండి';

  @override
  String get search => 'వెతకండి';

  @override
  String get clear => 'క్లియర్ చేయండి';

  @override
  String get tryAgain => 'మళ్లీ ప్రయత్నించండి';

  @override
  String mealsLogged(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'భోజనాలు నమోదయ్యాయి',
      one: 'భోజనం నమోదైంది',
    );
    return '$_temp0';
  }

  @override
  String get setGoal => 'రోజువారీ లక్ష్యం పెట్టుకోండి';

  @override
  String copyPreviousDay(int count, String day) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$day తిన్న $count భోజనాలను కాపీ చేయండి',
      one: '$day తిన్న $count భోజనాన్ని కాపీ చేయండి',
    );
    return '$_temp0';
  }

  @override
  String copied(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count భోజనాలు కాపీ అయ్యాయి',
      one: '$count భోజనం కాపీ అయింది',
    );
    return '$_temp0';
  }

  @override
  String get logSpeak => 'చెప్పండి లేదా టైప్ చేయండి';

  @override
  String get logPhoto => 'ఫోటో';

  @override
  String get logSearch => 'వెతకండి';

  @override
  String added(String food) {
    return '$food జోడించాం';
  }

  @override
  String get amount => 'పరిమాణం';

  @override
  String amountInvalid(String least, String most) {
    return '$least నుండి $most మధ్య పరిమాణాన్ని ఇవ్వండి.';
  }

  @override
  String get addFavourite => 'ఇష్టమైనవాటికి జోడించండి';

  @override
  String get removeFavourite => 'ఇష్టమైనవాటి నుండి తీసివేయండి';

  @override
  String get searchHint => 'ఆహారాలను వెతకండి';

  @override
  String get favourites => 'ఇష్టమైనవి';

  @override
  String get recent => 'ఇటీవలివి';

  @override
  String get searchFailed => 'వెతకడం కుదరలేదు.';

  @override
  String noResults(String query) {
    return '“$query” కోసం ఏదీ దొరకలేదు';
  }

  @override
  String get addOwnFood => 'మీ సొంత ఆహారాన్ని జోడించండి';

  @override
  String get editFood => 'ఆహారాన్ని మార్చండి';

  @override
  String get notANumber => 'ఒక సంఖ్యను ఇవ్వండి.';

  @override
  String get valuesImplausible =>
      'వీటి బరువు ఆహారం బరువు కన్నా ఎక్కువగా ఉంది. సంఖ్యలను సరిచూడండి.';

  @override
  String get aiEstimateNote =>
      'ఈ సంఖ్యలు AI అంచనా, ఆహార డేటాబేస్ నుండి వచ్చినవి కావు. సేవ్ చేసే ముందు వాటిని సరిచూడండి.';

  @override
  String get foodName => 'ఆహారం పేరు';

  @override
  String get usualMeasure => 'మామూలు కొలత';

  @override
  String get speakTitle => 'చెప్పండి లేదా టైప్ చేయండి';

  @override
  String get speakHint => '2 ఇడ్లీలు, సాంబార్, చక్కెర వేసిన ఫిల్టర్ కాఫీ';

  @override
  String get listeningStops =>
      'వింటున్నాం. మీరు మాట్లాడటం ఆపితే దానంతట అదే ఆగుతుంది.';

  @override
  String transcribing(String provider) {
    return '$provider మీ మాటలను టెక్స్ట్‌గా మారుస్తోంది';
  }

  @override
  String analysing(String provider) {
    return '$provider ఆహారాలను గుర్తిస్తోంది';
  }

  @override
  String get matching => 'ఆహారాలను గుర్తిస్తున్నాం';

  @override
  String get speakNeedsProvider =>
      'దీనికి AI ప్రొవైడర్ కావాలి. ఎంచుకోవడానికి నొక్కండి.';

  @override
  String get micDenied =>
      'మైక్రోఫోన్ వాడటానికి CaloLens కి అనుమతి లేదు. మీ ఫోన్ సెట్టింగ్‌లలో అనుమతించండి, లేదా మీ భోజనాన్ని టైప్ చేయండి.';

  @override
  String get micFailed => 'మళ్లీ ప్రయత్నించండి, లేదా మీ భోజనాన్ని టైప్ చేయండి.';

  @override
  String get noFoodInText =>
      'ఇందులో ఆహారం ఏదీ దొరకలేదు. వంటకాల పేర్లు చెప్పి చూడండి, ఉదాహరణకు “2 ఇడ్లీలు, సాంబార్”.';

  @override
  String get workOffline => 'ఈ ఫోన్‌లోనే గుర్తించండి';

  @override
  String get findFoods => 'ఆహారాలను గుర్తించండి';

  @override
  String get staysOnPhone => 'ఈ ఫోన్‌లోనే గుర్తిస్తాం. ఏదీ పంపబడదు.';

  @override
  String textGoesTo(String provider) {
    return 'మీ మాటలు మీ కీతో $provider కి వెళ్తాయి.';
  }

  @override
  String get openAiSettings => 'AI సెట్టింగ్‌లను తెరవండి';

  @override
  String get photoTitle => 'భోజనం ఫోటో';

  @override
  String get camera => 'కెమెరా';

  @override
  String get gallery => 'గ్యాలరీ';

  @override
  String get noteOptional => 'గమనిక (ఐచ్ఛికం)';

  @override
  String get noteHint => 'నెయ్యితో వండింది, సగం తిన్నాను';

  @override
  String get cameraFailed =>
      'మళ్లీ ప్రయత్నించండి, లేదా గ్యాలరీ నుండి ఫోటోను ఎంచుకోండి.';

  @override
  String get photoUnreadable => 'ఈ ఫైల్ యాప్ చదవగలిగే ఫోటో కాదు.';

  @override
  String get noFoodInPhoto =>
      'మరో ఫోటోతో ప్రయత్నించండి, లేదా ఆహారాన్ని వెతకండి.';

  @override
  String photoGoesTo(String provider) {
    return 'ఫోటో మీ కీతో $provider కి వెళ్తుంది, తీసిన ప్రదేశం వివరాలు లేకుండా.';
  }

  @override
  String get mealPhoto => 'మీ భోజనం ఫోటో';

  @override
  String get reviewTitle => 'మీ భోజనాన్ని సరిచూడండి';

  @override
  String get editMeal => 'భోజనాన్ని మార్చండి';

  @override
  String pleaseCheck(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count సరిచూడాలి',
      one: 'దయచేసి సరిచూడండి',
    );
    return '$_temp0';
  }

  @override
  String get decisionsFailed =>
      'AI మధ్యలో ఆగిపోయింది, కాబట్టి ప్రతి ఆహారాన్ని సరిచూడండి.';

  @override
  String youSaid(String text) {
    return '“$text”';
  }

  @override
  String get workedOutHere => 'ఈ ఫోన్‌లోనే లెక్కించాం';

  @override
  String sentTo(String provider) {
    return 'మీ కీతో $provider కి పంపాం';
  }

  @override
  String get addFood => 'ఆహారాన్ని జోడించండి';

  @override
  String get photoLimits =>
      'దాగి ఉన్న నూనె, అడుగున ఉన్న ఆహారం ఫోటోలో కనిపించవు, కాబట్టి పరిమాణాలు అంచనాలే.';

  @override
  String removed(String food) {
    return '$food తీసివేశాం';
  }

  @override
  String get mealDeleted => 'భోజనాన్ని తొలగించాం';

  @override
  String get mealNotDeleted => 'భోజనం తొలగించబడలేదు. మళ్లీ ప్రయత్నించండి.';

  @override
  String get changeFood => 'ఆహారాన్ని మార్చండి';

  @override
  String heardAs(String name) {
    return '“$name” నుండి';
  }

  @override
  String askFood(String name) {
    return '“$name” అంటే వీటిలో ఏది?';
  }

  @override
  String get somethingElse => 'వేరే ఏదైనా';

  @override
  String get askAmount => 'ఎంత తిన్నారు?';

  @override
  String get askHidden => 'కొంత కనిపించకపోవచ్చు. ఎంత తిన్నారు?';

  @override
  String noMatch(String name) {
    return '“$name” కోసం ఏదీ దొరకలేదు';
  }

  @override
  String chooseFirst(String name) {
    return '“$name” కోసం ఒక ఆహారాన్ని ఎంచుకోండి లేదా దాన్ని తీసివేయండి.';
  }

  @override
  String askForEstimate(String provider) {
    return '$provider ని అంచనా అడగండి';
  }

  @override
  String rangeAndMacros(String low, String high, String protein) {
    return 'బహుశా $low నుండి $high, ప్రోటీన్ $protein g';
  }

  @override
  String get saveMeal => 'భోజనాన్ని సేవ్ చేయండి';

  @override
  String get mealMissing => 'ఈ భోజనం ఇప్పుడు మీ డైరీలో లేదు.';

  @override
  String get savedTitle => 'భోజనం సేవ్ అయింది';

  @override
  String get writingSummary => 'సారాంశం రాస్తున్నాం';

  @override
  String writtenBy(String provider) {
    return 'మీరు నిర్ధారించిన సంఖ్యల నుండి $provider రాసింది';
  }

  @override
  String get readAloud => 'చదివి వినిపించండి';

  @override
  String get preparingVoice => 'ఆడియో సిద్ధమవుతోంది';

  @override
  String summaryPlain(String foods) {
    return 'మీరు నమోదు చేసినవి: $foods.';
  }

  @override
  String summaryTemplate(
    String foods,
    String kcal,
    String protein,
    String carbs,
    String fat,
  ) {
    return '$foods: $kcal kcal, ఇందులో $protein g ప్రోటీన్, $carbs g కార్బ్స్, $fat g కొవ్వు.';
  }

  @override
  String get lookUp => 'వెతకండి';

  @override
  String get barcodeInvalid => 'ఆహార బార్‌కోడ్‌లో 8 నుండి 14 అంకెలు ఉంటాయి.';

  @override
  String get barcodeOffline =>
      'మీ కనెక్షన్‌ను సరిచూడండి. మీరు ముందు స్కాన్ చేసిన ప్రొడక్ట్‌లు ఆఫ్‌లైన్‌లో కూడా పని చేస్తాయి.';

  @override
  String get barcodeUnavailable =>
      'Open Food Facts నుండి జవాబు రావడం లేదు. తర్వాత మళ్లీ ప్రయత్నించండి.';

  @override
  String get barcodeOff =>
      'ఈ ప్రొడక్ట్ మీ ఫోన్‌లో సేవ్ అయి లేదు. దీన్ని వెతికితే బార్‌కోడ్ నంబర్ మాత్రమే Open Food Facts కి వెళ్తుంది.';

  @override
  String lastDays(int count) {
    return '$count రోజులు';
  }

  @override
  String get trendsEmpty => 'ఈ పేజీ నిండాలంటే కొన్ని భోజనాలను నమోదు చేయండి.';

  @override
  String get weight => 'బరువు';

  @override
  String weightInvalid(String least, String most) {
    return '$least నుండి $most మధ్య బరువును ఇవ్వండి.';
  }

  @override
  String get goalTitle => 'రోజువారీ లక్ష్యం';

  @override
  String get goalCalculate => 'లెక్కించండి';

  @override
  String get goalOwn => 'నా సంఖ్య';

  @override
  String get dailyEnergy => 'నా లక్ష్యం';

  @override
  String get age => 'వయసు';

  @override
  String get height => 'ఎత్తు';

  @override
  String get sex => 'లింగం';

  @override
  String get sexHelp =>
      'లెక్క సూత్రం కోసం మాత్రమే. జవాబు ఇవ్వకపోతే మధ్య విలువను వాడతాం.';

  @override
  String get female => 'స్త్రీ';

  @override
  String get male => 'పురుషుడు';

  @override
  String get preferNotToSay => 'జవాబు ఇవ్వను';

  @override
  String get activity => 'నేను ఎంత కదులుతాను';

  @override
  String get activitySedentary => 'ఎక్కువగా కూర్చునే ఉంటాను';

  @override
  String get pace => 'నాకు కావాల్సింది';

  @override
  String get goalAdultsOnly =>
      'ఈ కాలిక్యులేటర్ పెద్దల కోసం తయారైంది. మీ వయసు 18 ఏళ్ల కన్నా తక్కువైతే, దయచేసి డాక్టర్‌ను లేదా డైటీషియన్‌ను అడగండి.';

  @override
  String perDay(String kcal) {
    return 'రోజుకు $kcal kcal';
  }

  @override
  String maintenance(String kcal) {
    return 'మీ శరీరం బహుశా రోజుకు సుమారు $kcal kcal ఖర్చు చేస్తుంది.';
  }

  @override
  String warnFloor(String kcal) {
    return 'ఈ యాప్ $kcal kcal కన్నా తక్కువ లక్ష్యాలను పెట్టదు. ఇంతకన్నా తక్కువ తినాలనుకుంటే డాక్టర్‌తో కలిసి ప్లాన్ చేసుకోవాలి.';
  }

  @override
  String get warnDeficit =>
      'మీ శరీరం బహుశా ఖర్చు చేసే దానికన్నా ఇది చాలా తక్కువ. కొంచెం నెమ్మదిగా వెళ్తే కొనసాగించడం సులభం.';

  @override
  String get warnUnderweight =>
      'మీ ఎత్తుకు మీ బరువు ఇప్పటికే తక్కువగా ఉంది. ఇంకా తగ్గే ముందు దయచేసి డాక్టర్‌తో మాట్లాడండి.';

  @override
  String get notMedical =>
      'CaloLens ఇచ్చేవి అంచనాలు, వైద్య సలహా కాదు. మీరు గర్భవతి అయితే, అనారోగ్యంతో ఉంటే లేదా మీకు ఎప్పుడైనా ఈటింగ్ డిజార్డర్ ఉండి ఉంటే, దయచేసి ముందుగా నిపుణులను అడగండి.';

  @override
  String get saveGoal => 'లక్ష్యాన్ని సేవ్ చేయండి';

  @override
  String get inUse => 'వాడుకలో ఉంది';

  @override
  String get offlineNow => 'ఈ ఫోన్ మాత్రమే';

  @override
  String agreeAgain(String provider) {
    return 'మీరు మరోసారి అంగీకరించే వరకు $provider ఆగి ఉంటుంది';
  }

  @override
  String get customServer => 'మీ సొంత సర్వర్';

  @override
  String get sarvamNote => 'అన్ని పనులూ, భారతీయ భాషల కోసం తయారైంది';

  @override
  String get openaiNote => 'ఫోటోలు, వాయిస్; చదివి వినిపించడం లేదు';

  @override
  String get anthropicNote => 'ఫోటోలు, టెక్స్ట్; వాయిస్ లేదు';

  @override
  String get customNote => 'OpenAI కి అనుకూలమైన ఏ అడ్రస్ అయినా';

  @override
  String get sarvamData =>
      'ఫోటోల కోసం Sarvam హోస్ట్ చేసే ఓపెన్ మోడల్స్‌ను వాడతారు. AI శిక్షణ విషయంలో Sarvam పత్రాలు ఒకదానితో ఒకటి సరిపోలడం లేదు. మీరు వద్దని ఎంచుకోకపోతే మీ కంటెంట్‌ను వాడతారని దాని ప్రైవసీ పాలసీ చెబుతోంది. మీరు సమ్మతి ఇస్తే తప్ప వాడరని దాని లైసెన్స్ చెబుతోంది. మీ Sarvam ఖాతాలోని సెట్టింగ్‌ను సరిచూడండి.';

  @override
  String get openaiData =>
      'మీ డేటాను ఎంతకాలం ఉంచుకోవాలో, ఎలా వాడాలో OpenAI సొంత నియమాలే నిర్ణయిస్తాయి. అంగీకరించే ముందు దాని ప్రైవసీ పాలసీని చదవండి.';

  @override
  String get anthropicData =>
      'మీ డేటాను ఎంతకాలం ఉంచుకోవాలో, ఎలా వాడాలో Anthropic సొంత నియమాలే నిర్ణయిస్తాయి. డిఫాల్ట్ మోడల్‌కు డేటాను 30 రోజులు ఉంచుకోవడం అవసరం. అంగీకరించే ముందు దాని ప్రైవసీ పాలసీని చదవండి.';

  @override
  String get customData =>
      'మీరు పంపేవాటిని ఈ సర్వర్‌ను నడిపేవారు చదవగలరు. మీకు నమ్మకం ఉన్న సర్వర్‌ను మాత్రమే వాడండి.';

  @override
  String get sendsPhoto =>
      'విశ్లేషించడానికి మీరు ఎంచుకున్న భోజనం ఫోటోలు, సైజు తగ్గించి, ప్రదేశం వివరాలు లేకుండా';

  @override
  String get sendsVoice =>
      'వాయిస్ రికార్డింగ్‌లు, పంపిన వెంటనే ఈ ఫోన్ వాటిని తొలగిస్తుంది';

  @override
  String get sendsNumbers =>
      'మీరు టైప్ చేసేది, మీరు ఎక్కువగా తినే ఆహారం. సారాంశం కోసం: సేవ్ చేసిన భోజనం, ఆ రోజు మొత్తం, మీ లక్ష్యం';

  @override
  String get neverSends => 'మీ బరువు లేదా ఇతర రోజుల భోజనాలు ఎప్పుడూ పంపబడవు';

  @override
  String get getKey => 'కీ పొందండి';

  @override
  String get readPrivacyPolicy => 'ప్రైవసీ పాలసీ';

  @override
  String get serverAddress => 'సర్వర్ అడ్రస్';

  @override
  String get apiKey => 'API కీ';

  @override
  String get apiKeyOptional => 'API కీ, ఉంటే';

  @override
  String get keySaved =>
      'ఒక కీ సేవ్ అయి ఉంది. దాన్నే ఉంచాలంటే ఖాళీగా వదిలేయండి.';

  @override
  String get keyStored =>
      'ఈ ఫోన్‌లోని సురక్షిత స్టోరేజ్‌లో మాత్రమే ఉంటుంది. వాడకానికి మీ ప్రొవైడర్ మీకు బిల్లు వేస్తుంది.';

  @override
  String get jobPhoto => 'ఫోటోలు';

  @override
  String get jobText => 'మాటలు';

  @override
  String get jobPhotoDecision => 'ఫోటో నుండి ఎంపికలు';

  @override
  String get jobTextDecision => 'మాటల నుండి ఎంపికలు';

  @override
  String get jobSummary => 'సారాంశాలు';

  @override
  String get jobSpeech => 'మాటలను టెక్స్ట్‌గా మార్చడం';

  @override
  String get jobVoice => 'చదివి వినిపించడం';

  @override
  String get adultConfirm => 'నా వయసు 18 ఏళ్లు లేదా అంతకంటే ఎక్కువ';

  @override
  String consent(String provider) {
    return 'ఈ డేటాను $provider కి పంపడానికి నేను అంగీకరిస్తున్నాను';
  }

  @override
  String get httpsNeeded => 'https:// తో మొదలయ్యే అడ్రస్‌ను ఇవ్వండి';

  @override
  String get modelNeeded => 'ఈ సర్వర్ జాబితా ఇవ్వలేదు. మోడల్ పేరును ఇవ్వండి.';

  @override
  String get keyNeeded => 'మీ API కీని ఇవ్వండి.';

  @override
  String get checkingKey => 'కీని సరిచూస్తున్నాం';

  @override
  String get checkAndUse => 'కీని సరిచూసి వాడండి';

  @override
  String providerReady(String provider) {
    return '$provider సిద్ధంగా ఉంది';
  }

  @override
  String get keyRemoved => 'ఈ ఫోన్ నుండి కీని తీసివేశాం';

  @override
  String get removeKey => 'కీని, సమ్మతిని తీసివేయండి';

  @override
  String errorAuth(String provider) {
    return '$provider ఈ కీని అంగీకరించలేదు. అది పూర్తిగా ఉందో లేదో, ఇంకా పని చేస్తోందో లేదో సరిచూడండి.';
  }

  @override
  String errorPayment(String provider) {
    return 'మీ $provider ఖాతాలో క్రెడిట్ అయిపోయింది.';
  }

  @override
  String errorRateLimited(String provider) {
    return 'మీ ఖాతా నుండి $provider కి చాలా ఎక్కువ రిక్వెస్ట్‌లు వెళ్తున్నాయి. ఒక నిమిషం ఆగి మళ్లీ ప్రయత్నించండి.';
  }

  @override
  String errorModel(String provider) {
    return 'యాప్‌లో సెట్ చేసిన మోడల్ $provider కి తెలియదు. వేరేదాన్ని ఎంచుకోండి.';
  }

  @override
  String errorRefused(String provider) {
    return '$provider జవాబు ఇవ్వడానికి నిరాకరించింది. మరోలా ప్రయత్నించండి.';
  }

  @override
  String get errorTooLarge =>
      'పంపడానికి ఇది చాలా పెద్దగా ఉంది. చిన్న ఫోటోతో ప్రయత్నించండి.';

  @override
  String errorNetwork(String provider) {
    return '$provider కి కనెక్ట్ కాలేకపోయాం. మీ కనెక్షన్‌ను సరిచూడండి.';
  }

  @override
  String errorTimeout(String provider) {
    return '$provider జవాబు ఇవ్వడానికి చాలా ఎక్కువ సమయం తీసుకుంది. మళ్లీ ప్రయత్నించండి.';
  }

  @override
  String get errorNoSpeech =>
      'ఫోన్‌ను ఇంకా దగ్గరగా పట్టుకుని మళ్లీ ప్రయత్నించండి, లేదా మీ భోజనాన్ని టైప్ చేయండి.';

  @override
  String errorBadResponse(String provider) {
    return '$provider ఇచ్చిన జవాబును యాప్ వాడలేకపోయింది. మళ్లీ ప్రయత్నించండి.';
  }

  @override
  String errorServer(String provider) {
    return '$provider లో ప్రస్తుతం సమస్య ఉంది. తర్వాత మళ్లీ ప్రయత్నించండి.';
  }

  @override
  String get errorNotFood => 'AI కి ఈ ఆహారం తెలియదు. దీన్ని మీరే జోడించండి.';

  @override
  String get errorCancelled => 'ఆపేశాం.';

  @override
  String get backupTitle => 'బ్యాకప్';

  @override
  String get backupIntro =>
      'భద్రంగా దాచుకోవడానికి లేదా కొత్త ఫోన్‌కు తీసుకెళ్లడానికి ఒకే ఫైల్.';

  @override
  String get passphrase => 'పాస్‌ఫ్రేజ్';

  @override
  String get passphraseAgain => 'అదే మళ్లీ';

  @override
  String passphraseShort(int count) {
    return 'కనీసం $count అక్షరాలు వాడండి.';
  }

  @override
  String get passphraseMismatch => 'రెండు పాస్‌ఫ్రేజ్‌లు వేరువేరుగా ఉన్నాయి.';

  @override
  String get passphraseNeeded => 'బ్యాకప్ పాస్‌ఫ్రేజ్‌ను ఇవ్వండి.';

  @override
  String get passphraseWarning =>
      'పోయిన పాస్‌ఫ్రేజ్‌ను ఎవరూ తిరిగి తీసుకురాలేరు. దాన్ని ఎక్కడైనా భద్రంగా రాసి పెట్టుకోండి.';

  @override
  String get showPassphrase => 'పాస్‌ఫ్రేజ్‌ను చూపించండి';

  @override
  String get hidePassphrase => 'పాస్‌ఫ్రేజ్‌ను దాచండి';

  @override
  String get createBackup => 'ఫైల్‌ను సేవ్ చేయండి';

  @override
  String get restoreBackup => 'రీస్టోర్ చేయండి';

  @override
  String get backupNotABackup =>
      'ఇది CaloLens బ్యాకప్ కాదు. వేరే ఫైల్‌ను ఎంచుకోండి.';

  @override
  String get backupTooNew =>
      'ఈ బ్యాకప్ కొత్త వెర్షన్ నుండి వచ్చింది. ముందుగా CaloLens ను అప్‌డేట్ చేయండి.';

  @override
  String get backupWrongPassphrase =>
      'పాస్‌ఫ్రేజ్ తప్పు, లేదా ఫైల్ మార్చబడింది.';

  @override
  String get backupDamaged => 'బ్యాకప్ పాడైంది. ఏదీ మారలేదు.';

  @override
  String get summaries => 'సారాంశాలు';

  @override
  String get aiSummaries => 'AI సారాంశాలు';

  @override
  String get aiSummariesNote =>
      'మీరు నిర్ధారించిన సంఖ్యల నుండి మీ AI ప్రొవైడర్ రాస్తుంది';

  @override
  String get summaryLanguage => 'సారాంశం భాష';

  @override
  String get foodISeeMost => 'నేను ఎక్కువగా తినే ఆహారం';

  @override
  String get southIndian => 'దక్షిణ భారతీయ';

  @override
  String get northIndian => 'ఉత్తర భారతీయ';

  @override
  String get privacyAndNumbers => 'ప్రైవసీ, సంఖ్యలు';

  @override
  String get hideNumbers => 'సంఖ్యలను దాచండి';

  @override
  String get hideNumbersNote => 'కేలరీలు చూడకుండా మీరు తిన్నది నమోదు చేయండి';

  @override
  String get keepPhotos => 'భోజనం ఫోటోలను ఉంచండి';

  @override
  String get keepPhotosNote =>
      'ఈ ఫోన్‌లో మాత్రమే. ప్రతి ఫోటోను మీరు తొలగించవచ్చు.';

  @override
  String get barcodeLookup => 'ప్యాకెట్ ఆహారాలను ఆన్‌లైన్‌లో వెతకండి';

  @override
  String get barcodeLookupNote =>
      'బార్‌కోడ్ నంబర్‌ను లేదా మీరు వెతికే పదాన్ని Open Food Facts కి పంపుతుంది';

  @override
  String get dataTitle => 'డేటా';

  @override
  String get aiActivity => 'AI కి పంపినవి';

  @override
  String get privacyIntro =>
      'ఈ జాబితా మీ ఫోన్‌లోనే ఉంటుంది. ఫోటోలు, రికార్డింగ్‌లు ఇందులో ఉంచబడవు.';

  @override
  String get nothingSent => 'జాబితా ఖాళీగా ఉంది.';

  @override
  String requests(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count రిక్వెస్ట్‌లు',
      one: '$count రిక్వెస్ట్',
    );
    return '$_temp0';
  }

  @override
  String get latestRequests => 'తాజా రిక్వెస్ట్‌లు';

  @override
  String get failed => 'విఫలమైంది';

  @override
  String get kindPhoto => 'భోజనం ఫోటో';

  @override
  String get kindText => 'టైప్ చేసిన లేదా చెప్పిన టెక్స్ట్';

  @override
  String get kindDecide => 'భోజనం గురించి ప్రశ్నలు';

  @override
  String get kindSummary => 'సారాంశం కోసం భోజనం సంఖ్యలు';

  @override
  String get kindSpeech => 'వాయిస్ రికార్డింగ్';

  @override
  String get kindVoice => 'చదివి వినిపించడానికి సారాంశం టెక్స్ట్';

  @override
  String get kindEstimate => 'ఆహారం పేరు';

  @override
  String get deleteHistory => 'ఈ హిస్టరీని తొలగించండి';

  @override
  String get deleteHistoryBody =>
      'దీన్ని తొలగించినా, ప్రొవైడర్ తన దగ్గర ఉంచుకున్నవి ఏవైనా ఉంటే అవి తొలగిపోవు.';

  @override
  String get sourcesTitle => 'డేటా, లైసెన్స్‌లు';

  @override
  String get usdaBody =>
      'చాలా ప్రాథమిక ఆహారాల డేటా అమెరికా వ్యవసాయ శాఖ (USDA) నుండి వస్తుంది. ఈ డేటా పబ్లిక్ డొమైన్‌లో (CC0) ఉంది. ఈ యాప్‌ను USDA సిఫార్సు చేయడం లేదు.';

  @override
  String get recipesTitle => 'CaloLens రెసిపీలు';

  @override
  String get recipesBody =>
      'భారతీయ వంటకాల సంఖ్యలను మా సొంత రెసిపీలు, USDA మరియు యూకే డేటాలోని పదార్థాల ఆధారంగా లెక్కించాం. ఇవి మొదటి డ్రాఫ్ట్‌లు, వీటిని ఇంకా ఎవరూ తూకం వేసి సరిచూడలేదు. మీ వంట చాలా తేడాగా ఉండవచ్చు, ముఖ్యంగా నూనె విషయంలో.';

  @override
  String get offBody =>
      'ప్యాకెట్ ఆహారాల డేటా Open Food Facts, దాని వాలంటీర్ల నుండి, Open Database License (ODbL) కింద వస్తుంది. వాటిని ఇతర ఆహారాల నుండి వేరుగా ఉంచుతాం.';

  @override
  String get rangesTitle => 'కేలరీల పరిధి గురించి';

  @override
  String get rangesBody =>
      'భోజనాన్ని సరిచూసేటప్పుడు మీకు కనిపించే పరిధి ఒక ఊహ మాత్రమే, కొలిచిన తేడా కాదు: తూకం వేసిన ఆహారానికి సుమారు 10%, ఇంటి కొలతలకు 20%, టైప్ చేసిన లేదా చెప్పిన పరిమాణాలకు 25%, ఫోటోలకు 35%.';

  @override
  String databaseVersion(String version) {
    return 'ఆహార డేటాబేస్ $version';
  }

  @override
  String get softwareLicences => 'సాఫ్ట్‌వేర్ లైసెన్స్‌లు';

  @override
  String get legalese => 'AGPL-3.0 లైసెన్స్ కింద ఫ్రీ సాఫ్ట్‌వేర్.';

  @override
  String get welcomeBody =>
      'భారతీయ, ఇతర భోజనాల కేలరీలు, ఈ ఫోన్‌లో ఎన్‌క్రిప్ట్ అయి ఉంటాయి. ఖాతా లేదు, CaloLens సర్వర్ లేదు.';

  @override
  String get quickMatch => 'త్వరిత గుర్తింపు';

  @override
  String get quickMatchBody =>
      'AI ప్రొవైడర్ లేకుండా, ఇంటర్నెట్ లేకుండా, ఈ ఫోన్‌లోనే ఫోటో నుండి వంటకాలను సూచిస్తుంది. సరైనదాన్ని, పరిమాణాన్ని మీరు ఎంచుకుంటారు.';

  @override
  String get quickMatchAskBody =>
      'ఈ ఫైల్ Hugging Face నుండి వస్తుంది, మీ ఫోన్‌లో అంతే స్థలం తీసుకుంటుంది. మీ డేటా పరిమితంగా ఉంటే Wi-⁠Fi వాడండి.';

  @override
  String get quickMatchFailed =>
      'డౌన్‌లోడ్ ఆగిపోయింది. మీ కనెక్షన్‌ను సరిచూసి, ఆగిన చోటి నుండి కొనసాగించండి.';

  @override
  String quickMatchRemove(int mb) {
    return 'తీసివేయండి ($mb MB)';
  }

  @override
  String get quickMatchUse => 'ఈ ఫోన్‌లోనే సూచించండి';

  @override
  String get quickMatchPick => 'వీటిలో ఏది?';

  @override
  String get quickMatchBroken =>
      'ఈ ఫోన్‌లో త్వరిత గుర్తింపు పని చేయలేదు. బదులుగా ఆహారాన్ని వెతకండి.';

  @override
  String get textSource =>
      'పోషకాల పట్టికలను PaddlePaddle తయారు చేసిన PP-OCRv6 తో చదువుతాం, Apache 2.0 లైసెన్స్ కింద. దీన్ని ఫోన్‌ల కోసం CaloLens మార్చింది.';

  @override
  String get quickMatchSource =>
      'ఫోటో సూచనలు Google తయారు చేసిన SigLIP 2 ను వాడతాయి. దీన్ని ఫోన్‌ల కోసం litert-community మార్చింది, Apache 2.0 లైసెన్స్ కింద.';

  @override
  String downloaded(int percent, int mb) {
    return '$mb MB లో $percent%';
  }

  @override
  String get startFailedTitle => 'మీ డైరీ తెరుచుకోలేదు';

  @override
  String get startFailed =>
      'యాప్ డేటాను తెరిచేటప్పుడు ఏదో పొరపాటు జరిగింది. మీ డైరీ మారలేదు.';

  @override
  String get startKeyLost =>
      'మీ డైరీని తెరిచే కీ లేదు లేదా సరిపోలడం లేదు. ఫోన్‌ను రీస్టార్ట్ చేస్తే కొన్నిసార్లు పని చేస్తుంది. మీ డైరీ ఫైల్ మారలేదు.';

  @override
  String get startOver => 'కొత్త డైరీ మొదలుపెట్టండి';

  @override
  String get startOverTitle => 'కొత్త డైరీ మొదలుపెట్టాలా?';

  @override
  String get startOverBody =>
      'పాత డైరీని పక్కన పెడతాం, తొలగించం, కానీ ఇకపై యాప్‌కు దాన్ని చదవడం కుదరదు. మీ దగ్గర బ్యాకప్ ఫైల్ ఉంటే, దాన్ని కొత్త డైరీలోకి రీస్టోర్ చేయవచ్చు.';

  @override
  String get addAgain => 'మళ్లీ జోడించండి';

  @override
  String addedMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ఆహారాలను జోడించాం',
      one: '$count ఆహారాన్ని జోడించాం',
    );
    return '$_temp0';
  }

  @override
  String addTo(String slot) {
    return '$slot కోసం జోడించండి';
  }

  @override
  String chosen(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ఆహారాలు',
      one: '$count ఆహారం',
    );
    return '$_temp0';
  }

  @override
  String lessOf(String food) {
    return '$food తగ్గించండి';
  }

  @override
  String moreOf(String food) {
    return '$food పెంచండి';
  }

  @override
  String quickAdd(String food) {
    return '$food జోడించండి';
  }

  @override
  String quickRemove(String food) {
    return '$food తీసివేయండి';
  }

  @override
  String get chooseDay => 'ఒక రోజును ఎంచుకోండి';

  @override
  String dayLogged(String day) {
    return '$day, నమోదు చేసినవి ఉన్నాయి';
  }

  @override
  String get setGoalNote => 'ప్రతి రోజు లక్ష్యంతో పోల్చి చూడండి';

  @override
  String get tryExample => 'వీటిలో ఒకటి ప్రయత్నించండి';

  @override
  String get example1 => '2 ఇడ్లీలు, సాంబార్';

  @override
  String get example2 => 'పప్పు, 2 రోటీలు';

  @override
  String get example3 => '1 ప్లేట్ చికెన్ బిర్యానీ';

  @override
  String get log => 'నమోదు';

  @override
  String ofGrams(String grams) {
    return '$grams g లో';
  }

  @override
  String get eatenToday => 'kcal ఈరోజు తిన్నారు';

  @override
  String get eatenThen => 'kcal తిన్నారు';

  @override
  String kcalLeft(String kcal) {
    return 'ఇంకా $kcal kcal మిగిలాయి';
  }

  @override
  String kcalOver(String kcal) {
    return '$kcal kcal ఎక్కువ';
  }

  @override
  String goalOf(String kcal) {
    return 'లక్ష్యం $kcal';
  }

  @override
  String get offlineChoice => 'ఈ ఫోన్ మాత్రమే';

  @override
  String get offlineChoiceNote =>
      'ఏదీ పంపబడదు. టైప్ చేయండి, వెతకండి లేదా స్కాన్ చేయండి';

  @override
  String get aiOff => 'AI ఆఫ్‌లో ఉంది';

  @override
  String nowInUse(String provider) {
    return '$provider వాడుకలో ఉంది';
  }

  @override
  String whatItGets(String provider) {
    return '$provider కి వెళ్లేవి';
  }

  @override
  String get whatServerGets => 'మీ సర్వర్‌కు వెళ్లేవి';

  @override
  String get yourKey => 'మీ కీ';

  @override
  String get yourServer => 'మీ సర్వర్';

  @override
  String get paste => 'పేస్ట్ చేయండి';

  @override
  String get nothingToPaste =>
      'పేస్ట్ చేయడానికి ఏమీ లేదు. ముందుగా మీ కీని కాపీ చేయండి.';

  @override
  String get showKey => 'కీని చూపించండి';

  @override
  String get hideKey => 'కీని దాచండి';

  @override
  String get modelName => 'మోడల్ పేరు';

  @override
  String get modelNameHelp =>
      'మీ సర్వర్ జాబితా నుండి ఎంచుకోవాలంటే ఖాళీగా వదిలేయండి';

  @override
  String get checkAndSave => 'సరిచూసి సేవ్ చేయండి';

  @override
  String get tickBoth => 'కొనసాగడానికి రెండు బాక్స్‌లలో టిక్ పెట్టండి';

  @override
  String get startDiary => 'నా డైరీని మొదలుపెట్టండి';

  @override
  String get quickMatchOffer => 'ఫోటో నుండి వంటకాలు, ఆఫ్‌లైన్‌లో';

  @override
  String get quickMatchOn => 'సిద్ధంగా ఉంది, ఆఫ్‌లైన్‌లో పని చేస్తుంది';

  @override
  String get quickMatchStopped => 'పూర్తి కాలేదు';

  @override
  String downloadSize(int mb) {
    return '$mb MB డౌన్‌లోడ్ చేయండి';
  }

  @override
  String get continueDownload => 'డౌన్‌లోడ్ కొనసాగించండి';

  @override
  String get quickMatchRemoveTitle => 'త్వరిత గుర్తింపును తీసివేయాలా?';

  @override
  String quickMatchRemoveBody(int mb) {
    return 'దీన్ని మళ్లీ వాడాలంటే, మీరు $mb MB మళ్లీ డౌన్‌లోడ్ చేయాలి.';
  }

  @override
  String get whatDidYouEat => 'మీరు ఏం తిన్నారు?';

  @override
  String get typeHint => 'లేదా టైప్ చేయండి, ఉదాహరణకు 3 దోసెలు, చట్నీ';

  @override
  String get speakReady => 'నొక్కి మాట్లాడండి';

  @override
  String get speakReadyNote => 'మీరు ఏం తిన్నారో మీ భాషలో చెప్పండి';

  @override
  String secondsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ఇంకా $count సెకన్లు ఉన్నాయి',
      one: 'ఇంకా $count సెకను ఉంది',
    );
    return '$_temp0';
  }

  @override
  String get writingDown => 'రాసుకుంటున్నాం';

  @override
  String get speakInstead => 'బదులుగా మాట్లాడండి';

  @override
  String get speakSetUp => 'మీ భోజనాన్ని చెప్పండి';

  @override
  String get speakAgain => 'మళ్లీ చెప్పండి';

  @override
  String get noMicrophone => 'మైక్రోఫోన్ ఆఫ్‌లో ఉంది';

  @override
  String get photoTipTitle => 'ప్లేటు మొత్తం కనిపించేలా తీయండి';

  @override
  String get photoLoading => 'సిద్ధం చేస్తున్నాం';

  @override
  String get otherPhoto => 'వేరే ఫోటోను ఎంచుకోండి';

  @override
  String get newPhoto => 'కొత్త ఫోటో తీయండి';

  @override
  String get photoReaders => 'మీ ఫోటోను ఎవరు చదవాలి?';

  @override
  String get photoAi => 'ఒక AI ప్రొవైడర్';

  @override
  String get photoAiNote =>
      'ప్రతి ఆహారాన్ని, దాని పరిమాణాన్ని గుర్తిస్తుంది. మీ సొంత కీ కావాలి.';

  @override
  String get searchTheFood => 'ఆహారాలను వెతకండి';

  @override
  String get noneOfThese => 'ఇవేవీ కావా? వెతకండి';

  @override
  String get noFoodTitle => 'ఆహారం ఏదీ దొరకలేదు';

  @override
  String get cameraClosed => 'కెమెరా తెరుచుకోలేదు';

  @override
  String get lookingUp => 'వెతుకుతున్నాం';

  @override
  String get chooseAmount => 'పరిమాణాన్ని ఎంచుకోండి';

  @override
  String get cameraStarting => 'కెమెరా ప్రారంభమవుతోంది';

  @override
  String get scannerDenied =>
      'కెమెరాను వాడటానికి CaloLens కి అనుమతి లేదు. మీ ఫోన్ సెట్టింగ్‌లలో అనుమతించండి, లేదా నంబర్‌ను టైప్ చేయండి.';

  @override
  String get scannerFailed => 'మళ్లీ ప్రయత్నించండి, లేదా నంబర్‌ను టైప్ చేయండి.';

  @override
  String get lightOn => 'లైట్ ఆన్ చేయండి';

  @override
  String get lightOff => 'లైట్ ఆఫ్ చేయండి';

  @override
  String get barcodeDigits => '8 నుండి 14 అంకెలు';

  @override
  String get barcodeOffTitle => 'ఆన్‌లైన్‌లో వెతకడం ఆఫ్‌లో ఉంది';

  @override
  String get barcodeTurnOn => 'ఆన్ చేసి వెతకండి';

  @override
  String get failedKey => 'కీ పని చేయడం లేదు';

  @override
  String get failedCredit => 'క్రెడిట్ అయిపోయింది';

  @override
  String get failedBusy => 'చాలా ఎక్కువ రిక్వెస్ట్‌లు';

  @override
  String get failedModel => 'తెలియని మోడల్';

  @override
  String get failedNetwork => 'కనెక్షన్ లేదు';

  @override
  String get failedSlow => 'చాలా ఎక్కువ సమయం పట్టింది';

  @override
  String get failedSpeech => 'మాటలు వినిపించలేదు';

  @override
  String get failedOther => 'అది పని చేయలేదు';

  @override
  String quickMatchNote(int mb) {
    return 'AI గానీ ఇంటర్నెట్ గానీ లేకుండా ఈ ఫోన్‌లోనే వంటకాలను సూచిస్తుంది. $mb MB.';
  }

  @override
  String get quickMatchLooking => 'ఈ ఫోన్‌లో వెతుకుతున్నాం';

  @override
  String get kcalInMeal => 'kcal ఈ భోజనంలో';

  @override
  String foodsInMeal(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ఆహారాలు ఈ భోజనంలో',
      one: 'ఆహారం ఈ భోజనంలో',
    );
    return '$_temp0';
  }

  @override
  String get foods => 'ఆహారాలు';

  @override
  String get mealNotSaved => 'భోజనం సేవ్ కాలేదు';

  @override
  String get changesNotSaved => 'మార్పులు సేవ్ కాలేదు';

  @override
  String get saveFailed => 'భోజనం సేవ్ కాలేదు. మళ్లీ ప్రయత్నించండి.';

  @override
  String fatNote(String level) {
    return 'నూనె లేదా నెయ్యి: $level';
  }

  @override
  String ourGuess(String amount) {
    return 'మా అంచనా: $amount';
  }

  @override
  String get otherAmount => 'వేరే';

  @override
  String get noFoodsLeft =>
      'ఈ భోజనం ఖాళీగా ఉంది. సేవ్ చేయడానికి ఒక ఆహారాన్ని జోడించండి.';

  @override
  String get searchFood => 'దాన్ని వెతకండి';

  @override
  String kcalFrom(String foods) {
    return 'kcal, $foods నుండి';
  }

  @override
  String leftToday(String kcal) {
    return 'ఈరోజు ఇంకా $kcal kcal మిగిలాయి';
  }

  @override
  String noSummary(String reason) {
    return 'ఈసారి సారాంశం లేదు. $reason';
  }

  @override
  String get stopReading => 'చదవడం ఆపండి';

  @override
  String get kcalUnit => 'kcal';

  @override
  String get searchAnyLanguage => 'ఏ ఆహారమైనా, ఏ భాషలోనైనా';

  @override
  String get searchAnyLanguageBody =>
      'ఇంటర్నెట్ లేకుండా కూడా వెతకవచ్చు. ఒకటి ప్రయత్నించండి:';

  @override
  String get tryEnglish => 'idli';

  @override
  String get tryMalayalam => 'ചോറ്';

  @override
  String get tryHindi => 'दाल';

  @override
  String get noResultsBody =>
      'తక్కువ అక్షరాలతో లేదా వేరే స్పెల్లింగ్‌తో ప్రయత్నించండి. లేదా ఒకసారి దాన్ని జోడిస్తే, తర్వాత ఇక్కడే దొరుకుతుంది.';

  @override
  String get dishesNote =>
      'వంటకాలు మా సొంత రెసిపీల నుండి వస్తాయి, అవి ఇంకా డ్రాఫ్ట్‌లే. ప్రాథమిక ఆహారాలు USDA, యూకే డేటా నుండి వస్తాయి.';

  @override
  String get tagYours => 'మీది';

  @override
  String editNamed(String food) {
    return '$food మార్చండి';
  }

  @override
  String get chosenFoods => 'ఎంచుకున్న ఆహారాలు';

  @override
  String get showChosen => 'ఎంచుకున్న ఆహారాలను చూపించండి';

  @override
  String takenOut(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ఆహారాలను తీసివేశాం',
      one: '$count ఆహారాన్ని తీసివేశాం',
    );
    return '$_temp0';
  }

  @override
  String get newFood => 'కొత్త ఆహారం';

  @override
  String get saveFood => 'ఆహారాన్ని సేవ్ చేయండి';

  @override
  String get foodDeleted =>
      'ఆహారాన్ని తొలగించాం. నమోదు చేసిన భోజనాలు అలాగే ఉంటాయి.';

  @override
  String get nameNeeded => 'ఆహారానికి ఒక పేరు ఇవ్వండి.';

  @override
  String get kcalNeeded => 'kcal సంఖ్యను ఇవ్వండి.';

  @override
  String get energyIn => 'ఆహారంలో శక్తి';

  @override
  String get hundredGrams => '100 g';

  @override
  String oneOf(String unit) {
    return '1 $unit';
  }

  @override
  String oneWeighs(String unit) {
    return '1 $unit బరువు';
  }

  @override
  String get usualWeight =>
      'ఇది మామూలుగా ఉండే బరువు. మీది వేరుగా ఉంటే మార్చండి.';

  @override
  String get energyWorkedOut => 'ప్రోటీన్, కార్బ్స్, కొవ్వు నుండి లెక్కించాం';

  @override
  String kcalTooHigh(String grams, String max) {
    return '$grams g ఆహారంలో గరిష్ఠంగా $max kcal ఉంటాయి.';
  }

  @override
  String isForOne(String unit) {
    return 'ఇది 1 $unit కోసం';
  }

  @override
  String get macros => 'ప్రోటీన్, కార్బ్స్, కొవ్వు';

  @override
  String get optional => 'ఐచ్ఛికం';

  @override
  String macrosAddUp(String kcal, String typed) {
    return 'వీటిని కలిపితే సుమారు $kcal kcal వస్తుంది, $typed కాదు.';
  }

  @override
  String useKcal(String kcal) {
    return '$kcal kcal వాడండి';
  }

  @override
  String get brandAndMeasure => 'బ్రాండ్, కొలత';

  @override
  String get brand => 'బ్రాండ్';

  @override
  String get trendsAverage => 'kcal రోజుకు, సగటున';

  @override
  String get trendsTodayOnly => 'kcal ఈరోజు ఇప్పటివరకు';

  @override
  String trendsOneDay(String day) {
    return 'kcal $day తిన్నారు';
  }

  @override
  String nearGoal(String goal) {
    return 'మీ లక్ష్యం $goal కి దగ్గరగా ఉంది.';
  }

  @override
  String underGoal(String kcal, String goal) {
    return 'మీ లక్ష్యం $goal కన్నా $kcal kcal తక్కువ.';
  }

  @override
  String overGoal(String kcal, String goal) {
    return 'మీ లక్ష్యం $goal కన్నా $kcal kcal ఎక్కువ.';
  }

  @override
  String betweenDays(String low, String high) {
    return 'రోజును బట్టి $low నుండి $high kcal మధ్య.';
  }

  @override
  String get averageSoon => 'మొదటి పూర్తి రోజు తర్వాత మీ సగటు కనిపిస్తుంది.';

  @override
  String fromFullDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count పూర్తి రోజుల ఆధారంగా.',
      one: '$count పూర్తి రోజు ఆధారంగా.',
    );
    return '$_temp0';
  }

  @override
  String get todayLater => 'ఈరోజు ముగిసిన తర్వాత లెక్కలోకి వస్తుంది.';

  @override
  String factsSoon(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ఆసక్తికరమైన విషయాలు చూడటానికి ఇంకా $count రోజులు నమోదు చేయండి.',
      one: 'ఆసక్తికరమైన విషయాలు చూడటానికి ఇంకా $count రోజు నమోదు చేయండి.',
    );
    return '$_temp0';
  }

  @override
  String factTarget(int hit, int days) {
    return 'లక్ష్యం మేరకు: $days రోజుల్లో $hit';
  }

  @override
  String factTargetNote(String goal) {
    return '$goal కి 10% లోపు తేడా';
  }

  @override
  String factMore(String kcal) {
    return 'రోజుకు $kcal kcal ఎక్కువ';
  }

  @override
  String factLess(String kcal) {
    return 'రోజుకు $kcal kcal తక్కువ';
  }

  @override
  String factThanBefore(int count) {
    return 'అంతకు ముందు $count రోజులతో పోలిస్తే';
  }

  @override
  String get factSame => 'శక్తి దాదాపు అంతే';

  @override
  String factAsBefore(int count) {
    return 'అంతకు ముందు $count రోజులతో పోలిస్తే';
  }

  @override
  String factWeekendMore(String kcal) {
    return 'వారాంతాల్లో $kcal kcal ఎక్కువ';
  }

  @override
  String factWeekendLess(String kcal) {
    return 'వారాంతాల్లో $kcal kcal తక్కువ';
  }

  @override
  String get factWeekendNote => 'వారంలోని మిగతా రోజులతో పోలిస్తే';

  @override
  String factHighest(String day) {
    return 'అత్యధికం: $day';
  }

  @override
  String get factHighestToday => 'ఈరోజే అత్యధికం';

  @override
  String factProtein(String grams) {
    return 'రోజుకు $grams g ప్రోటీన్';
  }

  @override
  String factProteinShort(String grams) {
    return '$grams g తక్కువైంది';
  }

  @override
  String get factProteinNear => 'మీ లక్ష్యానికి దగ్గరగా ఉంది';

  @override
  String get factProteinReached => 'లక్ష్యం చేరుకున్నారు';

  @override
  String get touchBar => 'ఆ రోజు వివరాల కోసం బార్‌ను తాకండి';

  @override
  String get notLogged => 'నమోదు చేయలేదు';

  @override
  String get todaySoFar => 'ఈరోజు ఇప్పటివరకు';

  @override
  String get goalWord => 'లక్ష్యం';

  @override
  String get averageWord => 'సగటు';

  @override
  String openDay(String day) {
    return '$day తెరవండి';
  }

  @override
  String barsWords(int days, String said, int empty) {
    String _temp0 = intl.Intl.pluralLogic(
      empty,
      locale: localeName,
      other: '$empty రోజులు నమోదులు లేవు.',
      one: '$empty రోజు నమోదులు లేవు.',
      zero: 'ప్రతి రోజూ నమోదులు ఉన్నాయి.',
    );
    return '$days రోజుల బార్ చార్ట్. $said. $_temp0';
  }

  @override
  String get averageDay => 'ఒక సగటు రోజు';

  @override
  String get macroShare =>
      'మీ శక్తిలో దాని వాటా ఎంతో, ప్రతి కార్డు అంత నిండుతుంది.';

  @override
  String daysWithMeals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'రోజులు భోజనం నమోదైంది',
      one: 'రోజు భోజనం నమోదైంది',
    );
    return '$_temp0';
  }

  @override
  String ofLastDays(int count) {
    return 'గత $count రోజుల్లో.';
  }

  @override
  String factInARow(int count) {
    return 'వరుసగా $count రోజులు నమోదు చేశారు';
  }

  @override
  String get upToToday => 'ఈరోజు వరకు';

  @override
  String get upToYesterday => 'నిన్నటి వరకు';

  @override
  String factMost(String meal) {
    return '$meal ఎక్కువసార్లు నమోదైంది';
  }

  @override
  String onDays(int count) {
    return '$count రోజుల్లో';
  }

  @override
  String mealCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count భోజనాలు',
      one: '$count భోజనం',
    );
    return '$_temp0';
  }

  @override
  String get trendsEmptyTitle => 'మీ వారం ఎలా ఉందో చూడండి';

  @override
  String get lookBack =>
      'ఇంకా వెనక్కి వెళ్లి చూడండి, లేదా భోజనాన్ని నమోదు చేయండి.';

  @override
  String get highestWord => 'అత్యధికం ఉన్న రోజు';

  @override
  String get logMeal => 'భోజనాన్ని నమోదు చేయండి';

  @override
  String nothingInDays(int count) {
    return 'గత $count రోజుల్లో ఏదీ నమోదు కాలేదు';
  }

  @override
  String showDays(int count) {
    return '$count రోజులు చూపించండి';
  }

  @override
  String get trendsFailed => 'మీ రోజుల వివరాలు లోడ్ కాలేదు. మీ డైరీ మారలేదు.';

  @override
  String get weightFailed => 'మీ బరువు లోడ్ కాలేదు.';

  @override
  String get weightFirst => 'మీ బరువును జోడించండి';

  @override
  String get weightFirstNote => 'కాలంతో పాటు అది ఎలా మారుతుందో చూడండి';

  @override
  String weightLess(String weight, String day) {
    return '$day నాటి కన్నా $weight తక్కువ';
  }

  @override
  String weightMore(String weight, String day) {
    return '$day నాటి కన్నా $weight ఎక్కువ';
  }

  @override
  String weightSame(String day) {
    return 'దాదాపు $day నాటి బరువే';
  }

  @override
  String get weightNow => 'ఈరోజు బరువు';

  @override
  String get weightChangeToday => 'ఈరోజు బరువును మార్చండి';

  @override
  String get weightSaved => 'బరువు సేవ్ అయింది';

  @override
  String get weightDeleted => 'బరువును తొలగించాం';

  @override
  String weightDelete(String day) {
    return '$day నాటి బరువును తొలగించండి';
  }

  @override
  String weightWords(int count, String low, String high) {
    return 'మీ బరువు లైన్ చార్ట్. $low నుండి $high మధ్య $count నమోదులు.';
  }

  @override
  String get goalNotSet => 'ఇంకా పెట్టలేదు';

  @override
  String get goalIs => 'నా రోజువారీ లక్ష్యం, kcal లో';

  @override
  String get goalExample => 'ఒక ఉదాహరణ, రోజుకు kcal లో';

  @override
  String get goalExampleNote => 'మీ వయసు, ఎత్తు, బరువును కింద ఇవ్వండి.';

  @override
  String get goalExampleOwn => 'మీరు వాడాలనుకునే సంఖ్యను ఇవ్వండి.';

  @override
  String get goalOwnNote => 'ఈ సంఖ్యను మీరే ఎంచుకున్నారు.';

  @override
  String get goalSplit =>
      'సమతుల్యమైన రోజు: శక్తిలో 20% ప్రోటీన్ నుండి, 50% కార్బ్స్ నుండి, 30% కొవ్వు నుండి.';

  @override
  String get forAdults => 'కాలిక్యులేటర్ పెద్దల కోసం';

  @override
  String get aboutMe => 'నా గురించి';

  @override
  String get unitYears => 'ఏళ్లు';

  @override
  String get unitKcal => 'kcal రోజుకు';

  @override
  String unitHeight(String feet, String inches) {
    return 'cm ($feet ft $inches in)';
  }

  @override
  String get typeYours => 'మీది ఇక్కడ ఇవ్వండి.';

  @override
  String typeBetween(String min, String max) {
    return '$min నుండి $max మధ్య సంఖ్యను వాడండి.';
  }

  @override
  String get aimLose => 'తగ్గాలి';

  @override
  String get aimKeep => 'ఇంతే ఉండాలి';

  @override
  String get aimGain => 'పెరగాలి';

  @override
  String goalSaved(String kcal) {
    return 'మీ లక్ష్యం రోజుకు $kcal kcal';
  }

  @override
  String get removeGoal => 'లక్ష్యాన్ని తీసివేయండి';

  @override
  String get goalRemoved => 'లక్ష్యాన్ని తీసివేశాం';

  @override
  String get backupNote =>
      'మీ డైరీని ఫైల్‌లో సేవ్ చేయండి, లేదా తిరిగి తెచ్చుకోండి';

  @override
  String get backupSave => 'సేవ్ చేయండి';

  @override
  String get backupRestore => 'రీస్టోర్ చేయండి';

  @override
  String get backupHolds => 'ఫైల్‌లో ఉండేవి';

  @override
  String get backupHoldsList => 'డైరీ, ఆహారాలు\nలక్ష్యం, బరువు\nసెట్టింగ్‌లు';

  @override
  String get backupLeavesOut => 'ఫైల్‌లో ఉండనివి';

  @override
  String get backupLeavesOutList => 'API కీలు\nAI హిస్టరీ';

  @override
  String get restoreIntro =>
      'బ్యాకప్‌ను మీ డైరీకి జోడిస్తుంది. ఏదీ తొలగించబడదు.';

  @override
  String get restoreAdds => 'జోడించేవి';

  @override
  String get restoreAddsList => 'భోజనాలు, ఆహారాలు\nలక్ష్యాలు, బరువు';

  @override
  String get restoreKeeps => 'అలాగే ఉండేవి';

  @override
  String get restoreKeepsList => 'మీ కొత్త భోజనాలు\nమీ API కీలు\nమీ ఫోటోలు';

  @override
  String get chooseBackup => 'ఫైల్‌ను ఎంచుకోండి';

  @override
  String get chooseOtherBackup => 'వేరే ఫైల్‌ను ఎంచుకోవడానికి నొక్కండి';

  @override
  String get passphraseRepeat =>
      'దాన్ని రెండోసారి టైప్ చేయండి, లేదా సరిచూడటానికి కంటి గుర్తును నొక్కండి.';

  @override
  String passphraseHint(int count) {
    return '$count లేదా అంతకంటే ఎక్కువ అక్షరాలు. ఒక చిన్న వాక్యం బాగా పని చేస్తుంది.';
  }

  @override
  String passphraseLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ఇంకా $count అక్షరాలు కావాలి',
      one: 'ఇంకా $count అక్షరం కావాలి',
    );
    return '$_temp0';
  }

  @override
  String get passphraseGood =>
      'ఈ పొడవు సరిపోతుంది. ఇంకా పొడవుగా ఉంటే మరింత సురక్షితం.';

  @override
  String get backupLocking => 'లాక్ చేస్తున్నాం';

  @override
  String get backupOpening => 'తెరుస్తున్నాం';

  @override
  String get backupIs => 'మీ బ్యాకప్';

  @override
  String get backupSavedWord => 'సేవ్ అయింది';

  @override
  String backupSavedNote(String file) {
    return '$file\nఫైల్‌ను, దాని పాస్‌ఫ్రేజ్‌ను రెండు సురక్షితమైన చోట్ల ఉంచండి.';
  }

  @override
  String mealsRestored(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'భోజనాలు రీస్టోర్ అయ్యాయి',
      one: 'భోజనం రీస్టోర్ అయింది',
    );
    return '$_temp0';
  }

  @override
  String get backupNothingNew =>
      'ఈ బ్యాకప్‌లోని ప్రతి భోజనం, ప్రతి ఆహారం మీ డైరీలో ముందే ఉన్నాయి.';

  @override
  String backupUpToDate(int foods) {
    String _temp0 = intl.Intl.pluralLogic(
      foods,
      locale: localeName,
      other: ', మీ సొంత ఆహారాలు $foods ఉన్నాయి',
      one: ', మీ సొంత ఆహారం $foods ఉంది',
      zero: '',
    );
    return 'మీ డైరీ అప్‌డేట్‌గా ఉంది$_temp0.';
  }

  @override
  String get aiSummariesOffline => 'ఎవరు రాయాలో మీరు ఎంచుకున్నాక మొదలవుతుంది';

  @override
  String get foodISeeMostNote =>
      'మీరు వెతికినప్పుడు ఈ వంటకాలు ముందుగా వస్తాయి.';

  @override
  String get aiActivityNote =>
      'ప్రతి రిక్వెస్ట్, Sarvam AI కి అయితే అంచనా ఖర్చు కూడా';

  @override
  String get requestsSoFar => 'AI రిక్వెస్ట్‌లు ఈ జాబితాలో';

  @override
  String get costSoFar => 'ఈ రిక్వెస్ట్‌ల అంచనా ఖర్చు';

  @override
  String rupees(String amount) {
    return '₹$amount';
  }

  @override
  String get costNote =>
      'Sarvam కి మాత్రమే, పన్ను కలపకుండా, దాని డిసెంబర్ 2026 ధరల ప్రకారం. అసలు ఖర్చు మీ Sarvam ఖాతాలో కనిపిస్తుంది.';

  @override
  String get showOlder => 'పాత రిక్వెస్ట్‌లను చూపించండి';

  @override
  String get historyDeleted => 'హిస్టరీని తొలగించాం';

  @override
  String get historyFailed => 'జాబితాను చదవలేకపోయాం.';

  @override
  String get sourcesIntro =>
      'సంఖ్యలు ఎక్కడి నుండి వస్తాయి, అవి ఎంతవరకు కచ్చితం.';

  @override
  String get barcodeFoundNote =>
      'దొరికింది. పరిమాణాన్ని ఎంచుకోవడానికి నొక్కండి.';

  @override
  String goalMacros(String protein, String carbs, String fat) {
    return '$protein g ప్రోటీన్, $carbs g కార్బ్స్, $fat g కొవ్వు';
  }

  @override
  String quickMatchAskTitle(int mb) {
    return '$mb MB డౌన్‌లోడ్ చేయాలా?';
  }

  @override
  String get download => 'డౌన్‌లోడ్ చేయండి';

  @override
  String get openingDiary => 'మీ డైరీని తెరుస్తున్నాం';

  @override
  String get startFailedAgain =>
      'ఫోన్‌ను రీస్టార్ట్ చేసి, మళ్లీ ప్రయత్నించండి. మీ డైరీ ఫైల్ మారలేదు.';

  @override
  String get foodGone => 'ఈ ఆహారం ఇప్పుడు మీ ఫోన్‌లో లేదు.';

  @override
  String get goBack => 'వెనక్కి వెళ్లండి';

  @override
  String get checkServerAndUse => 'సర్వర్‌ను సరిచూసి వాడండి';

  @override
  String get checkingServer => 'సర్వర్‌ను సరిచూస్తున్నాం';

  @override
  String get serverKeyStored =>
      'మీ సర్వర్ అడిగితేనే. ఈ ఫోన్‌లోని సురక్షిత స్టోరేజ్‌లో ఉంటుంది.';

  @override
  String get removeServer => 'ఈ సర్వర్‌ను తీసివేయండి';

  @override
  String get serverRemoved => 'ఈ ఫోన్ నుండి సర్వర్‌ను తీసివేశాం';

  @override
  String get adultConfirmed => 'మీ వయసు 18 ఏళ్లు లేదా అంతకంటే ఎక్కువ';

  @override
  String consented(String provider) {
    return 'ఈ డేటాను $provider కి పంపడానికి మీరు అంగీకరించారు';
  }

  @override
  String get quickMatchDamaged =>
      'వచ్చిన ఫైల్ పాడై ఉంది. దాన్ని మళ్లీ డౌన్‌లోడ్ చేయండి.';

  @override
  String quickMatchFull(int mb) {
    return 'ఈ ఫోన్‌లో స్థలం చాలా తక్కువగా ఉంది. $mb MB ఖాళీ చేసి, తర్వాత కొనసాగించండి.';
  }

  @override
  String get cancelDownload => 'డౌన్‌లోడ్ రద్దు చేయండి';

  @override
  String get restoreKeepsSettings => 'మీ సెట్టింగ్‌లు';

  @override
  String get goalNotSaved => 'లక్ష్యం సేవ్ కాలేదు';

  @override
  String goalSavedWeight(String kcal, String weight) {
    return 'మీ లక్ష్యం రోజుకు $kcal kcal. బరువు సేవ్ అయింది: $weight.';
  }

  @override
  String get todayWord => 'ఈరోజు';

  @override
  String barsOnly(String day) {
    return '$day మాత్రమే నమోదైంది';
  }

  @override
  String barsOneFull(String day) {
    return '$day ఒక్కటే పూర్తి రోజు';
  }

  @override
  String barsEnds(String high, String low) {
    return 'అత్యధికం $high, అత్యల్పం $low';
  }

  @override
  String get barsSame => 'ప్రతి పూర్తి రోజూ ఒకేలా ఉంది';

  @override
  String barsMeals(int low, int high) {
    return 'రోజుకు $low నుండి $high భోజనాలు';
  }

  @override
  String barsMealsSame(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count భోజనాలు',
      one: '$count భోజనం',
    );
    return 'రోజుకు $_temp0';
  }

  @override
  String get weightAboveZero => '0 g కన్నా ఎక్కువ బరువును ఇవ్వండి.';

  @override
  String get foodNotSaved => 'ఆహారం సేవ్ కాలేదు';

  @override
  String get searching => 'వెతుకుతున్నాం';

  @override
  String foodsFound(int count, String query) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ఆహారాలు',
      one: '$count ఆహారం',
    );
    return '“$query” కోసం $_temp0';
  }

  @override
  String saveMealOpen(int count) {
    return 'భోజనాన్ని సేవ్ చేయండి, $count సరిచూడాలి';
  }

  @override
  String get deleteMeal => 'భోజనాన్ని తొలగించండి';

  @override
  String get savedMealEmpty =>
      'ఈ భోజనం ఖాళీగా ఉంది. ఒక ఆహారాన్ని జోడించండి లేదా దీన్ని తొలగించండి.';

  @override
  String get whichMeal => 'ఇది ఏ పూట భోజనం?';

  @override
  String get micFailedTitle => 'మైక్రోఫోన్ ప్రారంభం కాలేదు';

  @override
  String get micStarting => 'ఒక్క క్షణం';

  @override
  String get micStartingNote => 'మైక్రోఫోన్ ప్రారంభమవుతోంది';

  @override
  String get recordingLost =>
      'రికార్డింగ్‌ను వాడలేకపోయాం. మళ్లీ ప్రయత్నించండి, లేదా మీ భోజనాన్ని టైప్ చేయండి.';

  @override
  String get speakMore => 'మాట్లాడి జోడించండి';

  @override
  String get openPhoneSettings => 'ఫోన్ సెట్టింగ్‌లను తెరవండి';

  @override
  String get noCamera => 'కెమెరా ఆఫ్‌లో ఉంది';

  @override
  String get cameraDenied =>
      'కెమెరాను వాడటానికి CaloLens కి అనుమతి లేదు. మీ ఫోన్ సెట్టింగ్‌లలో అనుమతించండి, లేదా గ్యాలరీ నుండి ఫోటోను ఎంచుకోండి.';

  @override
  String get galleryClosed => 'గ్యాలరీ తెరుచుకోలేదు';

  @override
  String get galleryFailed => 'మళ్లీ ప్రయత్నించండి, లేదా ఫోటో తీయండి.';

  @override
  String get photoStays => 'ఈ ఫోన్‌లోనే చదువుతాం. ఏదీ పంపబడదు.';

  @override
  String get appFailed => 'యాప్‌లో ఏదో పొరపాటు జరిగింది. మళ్లీ ప్రయత్నించండి.';

  @override
  String photoAsk(String provider) {
    return 'బదులుగా $provider ని అడగండి';
  }

  @override
  String dayEmpty(String day) {
    return '$day, ఏదీ నమోదు చేయలేదు';
  }

  @override
  String dayKcal(String day, String kcal) {
    return '$day, $kcal kcal';
  }

  @override
  String dayKcalOf(String day, String kcal, String goal) {
    return '$day, $goal kcal లో $kcal';
  }

  @override
  String get whatDidYouEatYesterday => 'నిన్న మీరు ఏం తిన్నారు?';

  @override
  String whatDidYouEatOn(String day) {
    return '$day నాడు మీరు ఏం తిన్నారు?';
  }

  @override
  String foodChanged(String food) {
    return '$food మార్చాం';
  }

  @override
  String triedTimes(int count) {
    return 'ప్రయత్నాలు: $count.';
  }

  @override
  String get serverNeedsKey =>
      'మీ సర్వర్ కీని అడుగుతోంది. దాన్ని ఇక్కడ ఇవ్వండి.';

  @override
  String get noServerHere =>
      'ఈ అడ్రస్‌లో AI సర్వీస్ ఏదీ లేదు. ఇది తరచుగా /v1 తో ముగుస్తుంది.';

  @override
  String setupNotSaved(String provider) {
    return '$provider పని చేస్తోంది, కానీ ఈ ఫోన్ మీ సెటప్‌ను సేవ్ చేయలేకపోయింది. మళ్లీ ప్రయత్నించండి.';
  }

  @override
  String get aiNotOpened => 'మీ AI సెట్టింగ్‌లు తెరుచుకోలేదు.';

  @override
  String get keyNotRemoved => 'కీ తీసివేయబడలేదు.';

  @override
  String get serverNotRemoved => 'సర్వర్ తీసివేయబడలేదు.';

  @override
  String get setupNotRestored => 'రీస్టోర్ కాలేదు. మళ్లీ సెటప్ చేయండి.';

  @override
  String get backupSaveFailed =>
      'బ్యాకప్ సేవ్ కాలేదు. మళ్లీ ప్రయత్నించండి, లేదా వేరే చోటును ఎంచుకోండి.';

  @override
  String get backupReadFailed => 'ఫైల్‌ను చదవలేకపోయాం. దాన్ని మళ్లీ ఎంచుకోండి.';

  @override
  String get backupRestoreFailed =>
      'బ్యాకప్ రీస్టోర్ కాలేదు. ఏదీ మారలేదు. మళ్లీ ప్రయత్నించండి.';

  @override
  String get backupSaved => 'బ్యాకప్ సేవ్ అయింది';

  @override
  String get backupNotSaved => 'బ్యాకప్ సేవ్ కాలేదు';

  @override
  String get backupRestored => 'బ్యాకప్ రీస్టోర్ అయింది';

  @override
  String get backupNotRestored => 'బ్యాకప్ రీస్టోర్ కాలేదు';

  @override
  String get openAgain => 'తెరవండి';

  @override
  String get shortcutsFailed => 'మీకు ఇష్టమైన, ఇటీవలి ఆహారాలు లోడ్ కాలేదు.';

  @override
  String foodsNotAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ఆహారాలు జోడించబడలేదు',
      one: '$count ఆహారం జోడించబడలేదు',
    );
    return '$_temp0';
  }

  @override
  String get checkEstimate => 'అంచనాను సరిచూడండి';

  @override
  String withProtein(String protein) {
    return '$protein g ప్రోటీన్‌తో';
  }

  @override
  String get mealChanged => 'భోజనాన్ని మార్చాం';

  @override
  String get micLeftTitle => 'రికార్డింగ్ ఆగిపోయింది';

  @override
  String get micLeft =>
      'మీరు యాప్ నుండి బయటకు వెళ్లినా, స్క్రీన్ ఆఫ్ అయినా రికార్డింగ్ ముగుస్తుంది. ఏదీ పంపబడలేదు.';

  @override
  String get setupLeft => 'సెటప్ సేవ్ కాలేదు';

  @override
  String get photosTitle => 'భోజనం ఫోటోలు';

  @override
  String get photosNote => 'మీరు ఫోటో తీసిన భోజనాలన్నీ';

  @override
  String get photosEmpty => 'ఇంకా ఫోటోలు లేవు';

  @override
  String get photosEmptyBody =>
      'ఫోటోతో భోజనాన్ని నమోదు చేస్తే, తర్వాత దాన్ని ఇక్కడ మళ్లీ చూసుకోవచ్చు.';

  @override
  String get photosOff => 'ఫోటోలు ఉంచబడవు';

  @override
  String get photosOffBody =>
      'దీన్ని ఆన్ చేస్తే, మీరు నమోదు చేసే ప్రతి భోజనం ఫోటో ఈ ఫోన్‌లోనే ఉంటుంది.';

  @override
  String get photosFailed => 'మీ ఫోటోలను చదవలేకపోయాం.';

  @override
  String get photosWhere =>
      'మీ ఫోటోలు ఈ ఫోన్‌లో మాత్రమే ఉన్నాయి. కావాలంటే బ్యాకప్‌లో వాటిని కూడా చేర్చవచ్చు.';

  @override
  String get photosDeleteAll => 'అన్ని ఫోటోలను తొలగించండి';

  @override
  String get photosDeleteAllTitle => 'భోజనం ఫోటోలన్నీ తొలగించాలా?';

  @override
  String get photosDeleteAllBody =>
      'మీ భోజనాలు, వాటి కేలరీలు అలాగే ఉంటాయి. ఫోటోలను తిరిగి తీసుకురాలేరు.';

  @override
  String get photosDeleted => 'అన్ని ఫోటోలను తొలగించాం';

  @override
  String get photosNotDeleted => 'ఫోటోలు తొలగించబడలేదు. మళ్లీ ప్రయత్నించండి.';

  @override
  String get photoDelete => 'ఫోటోను తొలగించండి';

  @override
  String get photoDeleted => 'ఫోటోను తొలగించాం';

  @override
  String get photoNotDeleted => 'ఫోటో తొలగించబడలేదు. మళ్లీ ప్రయత్నించండి.';

  @override
  String get photoKept => 'ఫోటో సేవ్ అయింది';

  @override
  String get photoKeptNote => 'మీ భోజనం ఫోటోలన్నీ చూడండి';

  @override
  String get photoOpen => 'మీ భోజనం ఫోటో, తెరవండి';

  @override
  String photoOf(int n, int count) {
    return '$count ఫోటోల్లో $nవది';
  }

  @override
  String get engineTitle => 'ఇంజిన్';

  @override
  String get engineQuestion => 'ఎవరు ఏం చేస్తారు?';

  @override
  String get engineIntro =>
      'CaloLens కి సొంత సర్వర్ గానీ, సొంత AI గానీ లేదు. మీ సొంత ఖాతాతో, మీరు ఎంచుకున్న ప్రొవైడర్లతో ఇది పని చేస్తుంది. ప్రతి పనిని వేరే ప్రొవైడర్‌కు అప్పగించవచ్చు.';

  @override
  String get readAgain => 'చదివి అంగీకరించండి';

  @override
  String get setupTitle => 'మీ కీలకు తగిన సూచనలు';

  @override
  String get setupBest => 'ఉత్తమ ఫలితాలు';

  @override
  String get setupLow => 'అతి తక్కువ ధర';

  @override
  String get setupOne => 'ఒకే కంపెనీ';

  @override
  String get setupOneNote => 'అన్నీ మీరు ఎంచుకున్న ఒక్క కంపెనీకే వెళ్తాయి';

  @override
  String setupOnly(String provider) {
    return '$provider మాత్రమే';
  }

  @override
  String get setupOwn => 'మీ సొంత కలయిక';

  @override
  String setupAll(String provider) {
    return '$provider: అన్నీ.';
  }

  @override
  String setupAllBut(String provider, String jobs) {
    return '$provider: $jobs తప్ప అన్నీ.';
  }

  @override
  String setupPart(String provider, String jobs) {
    return '$provider: $jobs.';
  }

  @override
  String setupRest(String provider) {
    return '$provider: మిగతావన్నీ.';
  }

  @override
  String andJoin(String first, String last) {
    return '$first మరియు $last';
  }

  @override
  String get jobsTitle => 'ప్రతి పని';

  @override
  String get jobsUnderstand => 'భోజనాన్ని అర్థం చేసుకోవడం';

  @override
  String get jobsDecide => 'సరైన ఆహారాన్ని, పరిమాణాన్ని ఎంచుకోవడం';

  @override
  String get jobsTell => 'దాని గురించి మీకు చెప్పడం';

  @override
  String modelBy(String model, String provider) {
    return '$model, $provider';
  }

  @override
  String get keysTitle => 'మీ కీలు';

  @override
  String get keyReady => 'కీ సేవ్ అయింది';

  @override
  String get googleNote => 'ఫోటోలు, వాయిస్, చదివి వినిపించడం';

  @override
  String get googleData =>
      'ఈ సర్వీస్ వృత్తిపరమైన లేదా వ్యాపార వాడకం కోసం, సాధారణ వినియోగదారుల కోసం కాదు, పెద్దలకు మాత్రమే అని Google నిబంధనలు చెబుతున్నాయి. ఉచిత కీతో అయితే, Google తన ప్రొడక్ట్‌లను మెరుగుపరచడానికి మీ ఫోటోలను, మాటలను వాడవచ్చు, మనుషులు వాటిని చదవవచ్చు. బిల్లింగ్ ఆన్‌లో ఉంటే అలా వాడదు. యూరోపియన్ ఎకనామిక్ ఏరియా (EEA), స్విట్జర్లాండ్, యూకేలలో మీకు బిల్లింగ్ అవసరం. అంగీకరించే ముందు నిబంధనలను చదవండి.';

  @override
  String get readTerms => 'నిబంధనలను చదవండి';

  @override
  String get whichKey => 'నేను ఏ కీ తీసుకోవాలి?';

  @override
  String get whichKeySarvam =>
      'ఒకే కీ: Sarvam AI అన్ని పనులూ చేస్తుంది, భారతీయ భాషల కోసం తయారైంది. మేము నిజమైన భోజనాలతో ప్రయత్నించిన ప్రొవైడర్ ఇదొక్కటే.';

  @override
  String get whichKeyGoogle =>
      'ఒకే కీ: Google కూడా అన్ని పనులూ చేస్తుంది, దానికి ఉచిత ప్లాన్ ఉంది. ఉచిత కీతో అయితే, మీరు పంపేవాటిని Google వాడవచ్చు, మనుషులు వాటిని చదవవచ్చు.';

  @override
  String get whichKeyTwo =>
      'రెండు కీలు: Sarvam AI, Google. ఫోటోలను Google చూస్తుంది, మిగతావన్నీ Sarvam AI చేస్తుంది.';

  @override
  String get whichKeyOthers =>
      'ఇక్కడ OpenAI తో చదివి వినిపించడం లేదు, Anthropic లో వాయిస్ సదుపాయమే లేదు. ఈ రెండూ Sarvam AI లేదా Google తో కలిపి వాడితే బాగా పని చేస్తాయి.';

  @override
  String get whichKeyHonest =>
      'ఈ సలహా ప్రొవైడర్లు తమ మోడల్స్ గురించి చెప్పేవాటి నుండి, Sarvam AI పై మేము చేసిన పరీక్షల నుండి వచ్చింది. ఫోటోల విషయంలో ప్రొవైడర్లను మేము పోల్చి చూడలేదు.';

  @override
  String get howTitle => 'CaloLens ఎలా పని చేస్తుంది';

  @override
  String get howNote => 'ఫోటో నుండి సంఖ్య వరకు, ఒక్కో అడుగు';

  @override
  String get jobPhotoAbout =>
      'మీ ఫోటోను చూసి ప్రతి ఆహారం పేరు, దాని పరిమాణం చెబుతుంది.';

  @override
  String get jobTextAbout =>
      'మీరు టైప్ చేసినది లేదా చెప్పినది చదివి ఆహారాల పేర్లు చెబుతుంది. ఆహార పట్టికలో లేని ఆహారానికి అంచనా కూడా వేస్తుంది.';

  @override
  String get jobPhotoDecisionAbout =>
      'ఫోటోను మళ్లీ చూసి చిన్న ప్రశ్నలకు జవాబు ఇస్తుంది. పట్టికలోని ఏ ఆహారం ఇది? ఎంత? నూనె ఎంత? దానికి కచ్చితంగా తెలియనప్పుడు, యాప్ మిమ్మల్ని అడుగుతుంది.';

  @override
  String get jobTextDecisionAbout =>
      'మీ మాటలను మళ్లీ చదివి చిన్న ప్రశ్నలకు జవాబు ఇస్తుంది. పట్టికలోని ఏ ఆహారం ఇది? నూనె ఎంత? దానికి కచ్చితంగా తెలియనప్పుడు, యాప్ మిమ్మల్ని అడుగుతుంది.';

  @override
  String get jobSummaryAbout =>
      'సేవ్ చేసిన భోజనం గురించి కొన్ని వాక్యాలు రాస్తుంది, మీరు నిర్ధారించిన సంఖ్యల నుండి మాత్రమే.';

  @override
  String get jobSpeechAbout => 'మీరు చెప్పేది రాస్తుంది.';

  @override
  String get jobVoiceAbout => 'సారాంశాన్ని మీకు చదివి వినిపిస్తుంది.';

  @override
  String get jobPhotoOff =>
      'ఆహారాలను మీరు ఎంచుకుంటారు, లేదా త్వరిత గుర్తింపు సూచిస్తుంది';

  @override
  String get jobTextOff => 'ఈ ఫోన్‌లోని సాధారణ నియమాలు ఆహారాలను గుర్తిస్తాయి';

  @override
  String get jobDecisionOff =>
      'సాధారణ నియమాలు ఎంచుకుంటాయి, యాప్ మిమ్మల్ని ఎక్కువగా అడుగుతుంది';

  @override
  String get jobSummaryOff => 'యాప్ ఒక మామూలు వాక్యం రాస్తుంది';

  @override
  String get jobSpeechOff => 'బదులుగా మీరు టైప్ చేస్తారు';

  @override
  String get jobVoiceOff => 'చదివి వినిపించడం ఉండదు';

  @override
  String jobIsOff(String job) {
    return '$job: ఆఫ్';
  }

  @override
  String jobNowBy(String job, String model) {
    return '$job: $model';
  }

  @override
  String get withoutAi => 'AI లేకుండా';

  @override
  String get moreProviders => 'మరిన్ని ప్రొవైడర్లు';

  @override
  String get addKey => 'మీ కీని జోడించండి';

  @override
  String get addServer => 'దాని అడ్రస్‌ను జోడించండి';

  @override
  String get suggested => 'సూచించినది';

  @override
  String get freeTier => 'ఉచిత ప్లాన్';

  @override
  String get traitStrongest => 'అత్యంత సమర్థమైనది, కానీ నెమ్మది, ధర ఎక్కువ';

  @override
  String get traitBalanced => 'మంచి సమతూకం';

  @override
  String get traitFast => 'వేగంగా, తక్కువ ధరకు';

  @override
  String get traitDecides => 'ఎంపికల కోసం తయారైంది, ఎంత నమ్మకం ఉందో చెబుతుంది';

  @override
  String get traitIndian => 'భారతీయ భాషల కోసం తయారైంది';

  @override
  String priceTokens(String input, String output) {
    return 'పంపడానికి $input, జవాబుకు $output';
  }

  @override
  String priceTokensIn(String input) {
    return 'పంపడానికి $input, జవాబులు ఉచితం';
  }

  @override
  String priceMinute(String price) {
    return 'నిమిషానికి $price';
  }

  @override
  String priceCharacters(String price) {
    return '1,000 అక్షరాలకు $price';
  }

  @override
  String get priceNote =>
      'ఇవి డిసెంబర్ 2026 నాటి అధికారిక ధరలు, పన్ను కలపలేదు. ఈరోజు ధర మీ ప్రొవైడర్ సొంత పేజీలో ఉంటుంది.';

  @override
  String get openaiNoVoice =>
      'OpenAI తన చదివి వినిపించే మోడల్స్‌ను 6 జనవరి 2027 న మూసివేస్తోంది, కాబట్టి CaloLens వాటిని అందించదు.';

  @override
  String cannotDo(String provider) {
    return '$provider దగ్గర దీనికి మోడల్ లేదు.';
  }

  @override
  String otherModelsOf(String provider) {
    return '$provider నుండి మరిన్ని';
  }

  @override
  String modelCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n మోడల్స్',
      one: '$n మోడల్',
    );
    return '$_temp0';
  }

  @override
  String get otherModelsNote =>
      'ఈరోజు మీ ప్రొవైడర్ జాబితాలో ఉన్నవి. CaloLens తో వీటిని ఎవరూ ప్రయత్నించలేదు.';

  @override
  String get loadingModels => 'ఈరోజు ఉన్న మోడల్స్‌ను వెతుకుతున్నాం';

  @override
  String get listNotLoaded =>
      'ఈరోజు జాబితా లోడ్ కాలేదు. ఇవి ఈ వెర్షన్‌కు తెలిసిన మోడల్స్.';

  @override
  String get serverNoList => 'ఈ సర్వర్ తన మోడల్స్ జాబితాను ఇవ్వలేదు.';

  @override
  String get modelGone =>
      'ఇది ఇప్పుడు ప్రొవైడర్ జాబితాలో లేదు. వేరేదాన్ని ఎంచుకోండి.';

  @override
  String get modelNameServer => 'మీ సర్వర్‌లో ఉన్న పేరు ఉన్నట్టుగానే';

  @override
  String get useIt => 'వాడండి';

  @override
  String get pickMainModel => 'ఏ మోడల్?';

  @override
  String get speakNotSet =>
      'మాటలను టెక్స్ట్‌గా మార్చడానికి ఇంకా ఎవరూ లేరు. ఆ పని ఎవరు చేయాలో ఎంచుకోండి.';

  @override
  String get placePhone => 'ఈ ఫోన్‌లో';

  @override
  String get placeProvider => 'ప్రొవైడర్‌కు వెళ్లేవి';

  @override
  String get placeYou => 'మీరు';

  @override
  String get mapTable => 'ఆహార పట్టిక';

  @override
  String get mapMaths => 'లెక్కలు';

  @override
  String get mapDiary => 'డైరీ';

  @override
  String get mapPhoto => 'ఫోటో';

  @override
  String get mapVoice => 'వాయిస్';

  @override
  String get mapWordsIn => 'మాటలు';

  @override
  String mapWords(String providers) {
    return 'ఒక బొమ్మ. మీరు ఫోన్‌కు ఫోటో, మీ వాయిస్ లేదా మాటలు ఇస్తారు. ఆహార పట్టిక, లెక్కలు, డైరీ ఫోన్‌లోనే ఉంటాయి. ఫోన్ $providers ని సహాయం అడిగి, మాటలను తిరిగి పొందుతుంది.';
  }

  @override
  String get mapWordsOffline =>
      'ఒక బొమ్మ. మీరు ఫోన్‌కు ఫోటో, మీ వాయిస్ లేదా మాటలు ఇస్తారు. ఆహార పట్టిక, లెక్కలు, డైరీ ఫోన్‌లోనే ఉంటాయి. ఫోన్ నుండి ఏదీ బయటకు వెళ్లదు.';

  @override
  String get mapNote =>
      'బయటకు వెళ్లేవి: ఫోటో, మీ వాయిస్ లేదా మాటలు. తిరిగి వచ్చేవి: పేర్లు, ఎంపికలు, వాక్యాలు. కేలరీలను ఫోన్ లెక్కిస్తుంది.';

  @override
  String get mapNoteOffline =>
      'ఇప్పుడు ఫోన్ నుండి ఏదీ బయటకు వెళ్లదు. కీ ఉంటే, ఫోన్ కింద ఒక ప్రొవైడర్ కనిపిస్తుంది.';

  @override
  String get howHeadline => 'ఆహారం పేరు AI చెబుతుంది. ఫోన్ లెక్క వేస్తుంది.';

  @override
  String get howIntro =>
      'ప్లేటులో ఏముందో గుర్తించడం AI కి బాగా వచ్చు, కానీ దాని కేలరీలు సరిగ్గా తెలియవు. అందుకే CaloLens పేర్లను, ఎంపికలను AI ని అడుగుతుంది, సంఖ్యలను ఆహార పట్టికలో వెతుకుతుంది.';

  @override
  String get howSteps => 'ఒక భోజనం, ఒక్కో అడుగు';

  @override
  String jobIs(String what, String who) {
    return '$what: $who';
  }

  @override
  String get how1 => 'మీరు భోజనాన్ని చూపిస్తారు';

  @override
  String get how1Note => 'ఫోటోతో, మీ వాయిస్‌తో లేదా కొన్ని మాటలతో.';

  @override
  String get how1Photo =>
      'ఫోన్ ఫోటో సైజును తగ్గించి, అది తీసిన ప్రదేశం వివరాలను తీసివేస్తుంది.';

  @override
  String get how1Voice =>
      'రికార్డింగ్ గరిష్ఠంగా 30 సెకన్లు ఉంటుంది, పంపిన వెంటనే ఫోన్ నుండి తొలగించబడుతుంది.';

  @override
  String get how1Other =>
      'వెతకడానికి, బార్‌కోడ్‌కు, మీ ఇటీవలి ఆహారాలకు AI అసలు అవసరం లేదు.';

  @override
  String get how1Scan =>
      'ప్యాకెట్ మీద ఉన్న పోషకాల పట్టికను ఫోన్‌లోనే చదువుతాం. సేవ్ చేసే ముందు మీరు సంఖ్యలను ఫోటోతో పోల్చి చూస్తారు.';

  @override
  String get how2 => 'ఆహారాలకు పేర్లు వస్తాయి';

  @override
  String get how2Note =>
      'AI భోజనాన్ని చూసి, ఉదాహరణకు “దాల్ తడ్కా, 1 గిన్నె” అని చెబుతుంది.';

  @override
  String get how2More =>
      'దానికి ఫోటో లేదా మాటలు, అది ఏ పూట భోజనం, మీరు ఎంచుకున్న వంటల రకాలు వెళ్తాయి. అది పేర్లు, పరిమాణాలు, ఆహారాన్ని ఎలా వండారో జవాబుగా ఇస్తుంది.';

  @override
  String get how3 => 'ఫోన్ వాటిని వెతుకుతుంది';

  @override
  String get how3Note => 'యాప్‌లోనే ఉన్న 13,000 కన్నా ఎక్కువ ఆహారాల పట్టికలో.';

  @override
  String get how3More =>
      'ఎక్కువ భాగం అమెరికా వ్యవసాయ శాఖ ఆహార డేటా నుండి వచ్చాయి. భారతీయ వంటకాలు మా సొంత రెసిపీలు, వాటిని అదే డేటా నుండి లెక్కించాం, ఇంకా తూకం వేసి సరిచూడలేదు.';

  @override
  String get how3Names =>
      'అనేక భారతీయ భాషల్లోని పేర్లతో కూడా వంటకాలు దొరుకుతాయి, ఇంటర్నెట్ కనెక్షన్ లేకపోయినా.';

  @override
  String get how3Missing =>
      'ఒక ఆహారం పట్టికలో లేకపోతే, దాన్ని అంచనా వేయమని మీరు AI ని అడగవచ్చు. అలాంటి సంఖ్యపై ఎప్పుడూ AI అంచనా అనే గుర్తు ఉంటుంది.';

  @override
  String get how4 => 'బాగా సరిపోయేదాన్ని ఎంచుకుంటుంది';

  @override
  String get how4Note =>
      'ఇది దాల్ తడ్కానా లేక దాల్ మఖనీనా? ఒక గిన్నెనా, రెండా? AI ఎంచుకుంటుంది.';

  @override
  String get how4More =>
      'పట్టికలోని ఆహారాలు, పరిమాణాలు, నాలుగు నూనె స్థాయిల నుండి మాత్రమే అది ఎంచుకోగలదు. ప్రతి ఎంపికతో పాటు ఎంత నమ్మకం ఉందో కూడా చెబుతుంది.';

  @override
  String get how4Judge =>
      'ఎంపికల కోసం తయారైన మోడల్స్ నిజమైన సంభావ్యతను ఇస్తాయి. మిగతా మోడల్స్ తమకు ఎంత నమ్మకం ఉందో ఊహిస్తాయి అంతే, కాబట్టి అప్పుడు యాప్ మిమ్మల్ని ఎక్కువసార్లు అడుగుతుంది.';

  @override
  String get how5 => 'మిగతావాటికి మీరు జవాబు ఇస్తారు';

  @override
  String get how5Note => 'కచ్చితంగా తెలియని ప్రతిదీ ఒక చిన్న ప్రశ్న అవుతుంది.';

  @override
  String get how5More =>
      'సేవ్ చేసే ముందు ప్రతి ఆహారాన్ని, ప్రతి పరిమాణాన్ని మీరు మార్చవచ్చు. మీరు సేవ్ చేసే వరకు ఏదీ సేవ్ కాదు.';

  @override
  String get how6 => 'ఫోన్ లెక్కలు చేస్తుంది';

  @override
  String get how6Note =>
      'ఆహారం బరువును, దాని 100 g లో ఉన్న విలువలతో గుణిస్తుంది.';

  @override
  String get how6Hidden =>
      'మీరు సంఖ్యలను దాచారు, కాబట్టి ఇక్కడ ఉదాహరణ చూపించడం లేదు.';

  @override
  String how6Sum(String portion, String food, String per100, String kcal) {
    return '$food, $portion: 100 g లో $per100 kcal చొప్పున, మొత్తం $kcal kcal.';
  }

  @override
  String get how6Oil =>
      'నూనె, నెయ్యి వల్లే సంఖ్య అన్నిటికన్నా ఎక్కువగా మారుతుంది, కానీ వాటిని చూసి చెప్పడం అన్నిటికన్నా కష్టం. ఇదే పప్పులో నూనె లేదా నెయ్యి:';

  @override
  String get how7 => 'డైరీలో అది నిలిచి ఉంటుంది';

  @override
  String get how7Note => 'ఎన్‌క్రిప్ట్ అయి, ఈ ఫోన్‌లో మాత్రమే.';

  @override
  String get how7More =>
      'ఖాతా ఏదీ లేదు, వేరే ఎక్కడా కాపీ లేదు. బ్యాకప్ అంటే మీరు తయారు చేసే ఫైల్.';

  @override
  String get how8 => 'మీకు సారాంశం వస్తుంది';

  @override
  String get how8Note =>
      'మీ భాషలో కొన్ని వాక్యాలు, వాటిని చదివి వినిపించే వాయిస్.';

  @override
  String get how8More =>
      'దానికి మీరు నిర్ధారించిన సంఖ్యలు మాత్రమే వెళ్తాయి. అది రాసిన దానిలో వేరే సంఖ్య లేదా వేరే భాష ఉంటే, యాప్ దాన్ని పడేసి తానే ఒక మామూలు వాక్యం రాస్తుంది.';

  @override
  String get howLeaves => 'ఫోన్ నుండి బయటకు వెళ్లేవి';

  @override
  String get leavesPhoto => 'భోజనం ఫోటో';

  @override
  String get leavesVoice => 'మీ వాయిస్';

  @override
  String get leavesWords => 'మీ మాటలు';

  @override
  String get leavesNumbers => 'సారాంశం కోసం భోజనం సంఖ్యలు, మీ లక్ష్యం';

  @override
  String get leavesNobody => 'ఇక్కడే ఉంటుంది';

  @override
  String get howLimits => 'ఇది చేయలేనివి';

  @override
  String get howLimit1 =>
      'నూనెను, చక్కెరను, అడుగున ఉన్నవాటిని ఫోటో చూపించదు. అందుకే యాప్ అడుగుతుంది.';

  @override
  String get howLimit2 =>
      'ఇంటి వంటకం ఎప్పుడూ అచ్చంగా పట్టికలో ఉన్నదానిలా ఉండదు. ఇంకా దగ్గరి సంఖ్య కావాలంటే, ఆహారాన్ని ఒకసారి తూకం వేసి మీ సొంత ఆహారంగా సేవ్ చేయండి.';

  @override
  String get howLimit3 =>
      'AI ఆహారం పేరును తప్పుగా చెప్పి, కచ్చితంగా తెలిసినట్టు మాట్లాడవచ్చు. సేవ్ చేసే ముందు పేర్లను చూడండి.';

  @override
  String sureWords(int share) {
    return 'నమ్మకం $share శాతం వరకు ఉంటే, యాప్ మిమ్మల్ని అడుగుతుంది. అంతకన్నా ఎక్కువైతే అదే ఎంచుకుంటుంది, అప్పుడు కూడా మీరు దాన్ని మార్చవచ్చు.';
  }

  @override
  String sureBelow(int share) {
    return 'నమ్మకం $share% కన్నా తక్కువ: మిమ్మల్ని అడుగుతుంది';
  }

  @override
  String sureAbove(int share) {
    return '$share% లేదా ఎక్కువ: మీ కోసం అదే ఎంచుకుంటుంది';
  }

  @override
  String get priceNoteTokens =>
      '“పంపడానికి”, “జవాబుకు” అనే ధరలు పది లక్షల టోకెన్లకు. టోకెన్లు అంటే పదాల లేదా ఫోటో ముక్కలు.';

  @override
  String get appLanguage => 'యాప్ భాష';

  @override
  String get languageAuto => 'ఫోన్‌లో ఉన్న భాషే';

  @override
  String get languageBeta => 'బీటా';

  @override
  String get languageChanges =>
      'మీ ఎంపిక యాప్‌లోని టెక్స్ట్‌ను, మా భారతీయ వంటకాల పేర్లను, భోజనం సారాంశాన్ని మారుస్తుంది. ఇతర ఆహారాలు ఇంగ్లీష్‌లోనే ఉంటాయి.';

  @override
  String languageSummaryStays(String language) {
    return 'సారాంశాలు $language భాషలోనే ఉంటాయి. అవి ఈ భాషలో ఇంకా అందుబాటులో లేవు.';
  }

  @override
  String get languageByAi =>
      'ఈ అనువాదాలను AI రాసింది, మాతృభాషగా మాట్లాడేవారు ఎవరూ వాటిని ఇంకా సరిచూడలేదు. బీటా అని గుర్తు ఉన్నవాటిలో బహుశా ఎక్కువ తప్పులు ఉంటాయి.';

  @override
  String get languageReport => 'తప్పును తెలియజేయండి';

  @override
  String dishName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'roti': 'రోటీ (చపాతీ)',
      'ghee_roti': 'నెయ్యి రోటీ',
      'paratha': 'సాదా పరాఠా',
      'aloo_paratha': 'ఆలూ పరాఠా',
      'naan': 'నాన్',
      'poori': 'పూరీ',
      'jeera_rice': 'జీరా రైస్',
      'veg_pulao': 'వెజిటబుల్ పులావ్',
      'chicken_biryani': 'చికెన్ బిర్యానీ',
      'veg_biryani': 'వెజిటబుల్ బిర్యానీ',
      'khichdi': 'పెసరపప్పు కిచిడీ',
      'dal_tadka': 'దాల్ తడ్కా',
      'dal_makhani': 'దాల్ మఖనీ',
      'rajma': 'రాజ్మా మసాలా',
      'chole': 'చోలే (చనా మసాలా)',
      'kadhi': 'కఢీ',
      'palak_paneer': 'పాలక్ పనీర్',
      'paneer_butter_masala': 'పనీర్ బటర్ మసాలా',
      'matar_paneer': 'మటర్ పనీర్',
      'aloo_gobi': 'ఆలూ గోబీ',
      'aloo_sabzi': 'ఆలూ కూర',
      'bhindi_masala': 'బెండకాయ మసాలా',
      'baingan_bharta': 'బైంగన్ భర్తా',
      'chicken_curry': 'చికెన్ కర్రీ',
      'butter_chicken': 'బటర్ చికెన్',
      'tandoori_chicken': 'తందూరీ చికెన్',
      'mutton_curry': 'మటన్ కర్రీ',
      'raita': 'కీరా రైతా',
      'chicken_65': 'చికెన్ 65',
      'poha': 'అటుకుల ఉప్మా',
      'samosa': 'సమోసా',
      'pakora': 'ఉల్లిపాయ పకోడీ',
      'parippu_vada': 'మసాలా వడ',
      'dhokla': 'ధోక్లా',
      'besan_chilla': 'బేసన్ చిల్లా',
      'pav_bhaji': 'పావ్ భాజీ (భాజీ మాత్రమే)',
      'masala_omelette': 'మసాలా ఆమ్లెట్',
      'gulab_jamun': 'గులాబ్ జామూన్',
      'kheer': 'రైస్ ఖీర్',
      'gajar_halwa': 'క్యారెట్ హల్వా',
      'sooji_halwa': 'రవ్వ కేసరి',
      'besan_ladoo': 'శనగపిండి లడ్డూ',
      'masala_chai_sugar': 'పాల టీ, చక్కెరతో',
      'masala_chai_plain': 'పాల టీ, చక్కెర లేకుండా',
      'sweet_lassi': 'స్వీట్ లస్సీ',
      'buttermilk': 'ఉప్పు మజ్జిగ',
      'idli': 'ఇడ్లీ',
      'dosa': 'సాదా దోసె',
      'masala_dosa': 'మసాలా దోసె',
      'uttapam': 'ఉల్లిపాయ ఊతప్పం',
      'medu_vada': 'గారె (మెదు వడ)',
      'upma': 'రవ్వ ఉప్మా',
      'ven_pongal': 'కట్టె పొంగలి',
      'sambar': 'సాంబార్',
      'rasam': 'రసం',
      'coconut_chutney': 'కొబ్బరి చట్నీ',
      'lemon_rice': 'నిమ్మకాయ పులిహోర',
      'curd_rice': 'పెరుగన్నం',
      'puttu': 'పుట్టు',
      'kadala_curry': 'కడలా కర్రీ (నల్ల శనగల కూర)',
      'appam': 'అప్పం',
      'idiyappam': 'ఇడియాప్పం',
      'vegetable_stew': 'కేరళ వెజిటబుల్ స్టూ',
      'avial': 'అవియల్',
      'cabbage_thoran': 'క్యాబేజీ తోరన్',
      'beans_thoran': 'బీన్స్ తోరన్',
      'kerala_parotta': 'కేరళ పరోటా',
      'kerala_fish_curry': 'కేరళ చేపల కూర',
      'fish_fry': 'చేపల వేపుడు',
      'beef_ularthiyathu': 'కేరళ బీఫ్ ఫ్రై',
      'egg_curry': 'కోడిగుడ్డు కూర',
      'pazham_pori': 'పళంపొరి (అరటిపండు బజ్జీ)',
      'banana_chips': 'కేరళ అరటికాయ చిప్స్',
      'semiya_payasam': 'సేమియా పాయసం',
      'filter_coffee_sugar': 'ఫిల్టర్ కాఫీ, చక్కెరతో',
      'filter_coffee_plain': 'ఫిల్టర్ కాఫీ, చక్కెర లేకుండా',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get changeAmount => 'పరిమాణాన్ని మార్చండి';

  @override
  String get activityWalks => 'కొంత నడక లేదా తేలికపాటి ఆటలు';

  @override
  String get activityFeet =>
      'ఎక్కువసేపు నిలబడటం, నడవడం, లేదా వారంలో ఎక్కువ రోజులు ఆటలు';

  @override
  String get activityJob => 'శారీరక శ్రమ ఉన్న పని లేదా కఠినమైన ఆటలు';

  @override
  String get activityHardest => 'శారీరక శ్రమ ఉన్న పని, కఠినమైన ఆటలు రెండూ';

  @override
  String get activityNote =>
      'వెయిట్ ట్రైనింగ్ కలపకుండా. దాని గురించి తర్వాత అడుగుతాం.';

  @override
  String get weightTraining => 'వెయిట్ ట్రైనింగ్';

  @override
  String get trainingAge => 'ఎంతకాలంగా ట్రైనింగ్ చేస్తున్నాను';

  @override
  String get trainingUnder2 => '2 ఏళ్ల లోపు';

  @override
  String get training2to5 => '2 నుండి 5 ఏళ్లు';

  @override
  String get trainingOver5 => '5 ఏళ్లకు పైగా';

  @override
  String get aimLoseFat => 'కొవ్వు తగ్గడం';

  @override
  String get aimBoth => 'రెండూ';

  @override
  String get aimMuscle => 'కండ పెరగడం';

  @override
  String get aimBothNote =>
      'బరువు అంతే ఉంటుంది, కానీ కొవ్వు తక్కువగా, కండ ఎక్కువగా ఉంటుంది. కొత్తగా మొదలుపెట్టేవారికి, శరీరంలో కొవ్వు ఎక్కువగా ఉన్నవారికి ఇది అందరికన్నా బాగా పని చేస్తుంది.';

  @override
  String get paceGentle => 'నెమ్మదిగా';

  @override
  String get paceSteady => 'నిలకడగా';

  @override
  String get paceFast => 'వేగంగా';

  @override
  String loseAbout(String weight, String percent) {
    return 'వారానికి సుమారు $weight తగ్గుతారు. మీ శరీరం బహుశా ఖర్చు చేసేదాని కన్నా $percent% తక్కువ శక్తితో.';
  }

  @override
  String gainAbout(String weight, String percent) {
    return 'వారానికి సుమారు $weight పెరుగుతారు. మీ శరీరం బహుశా ఖర్చు చేసేదాని కన్నా $percent% ఎక్కువ శక్తితో.';
  }

  @override
  String get gainFastNote =>
      'వేగంగా బరువు పెరిగితే ఎక్కువగా కొవ్వే చేరుతుందని ఒక చిన్న అధ్యయనం సూచిస్తోంది. చాలా మందికి “నెమ్మదిగా” సరిపోతుంది.';

  @override
  String get bodyFat => 'శరీరంలో కొవ్వు';

  @override
  String bodyFatEstimated(String percent) {
    return 'సుమారు $percent%, అంచనా';
  }

  @override
  String bodyFatTape(String percent) {
    return 'సుమారు $percent%, టేప్‌తో కొలిచింది';
  }

  @override
  String bodyFatOwn(String percent) {
    return '$percent%, మీరు ఇచ్చిన సంఖ్య';
  }

  @override
  String bodyFatDrawn(String percent) {
    return 'సుమారు $percent%, బొమ్మను బట్టి';
  }

  @override
  String get fromEstimate => 'అంచనా';

  @override
  String get fromTape => 'కొలత టేప్';

  @override
  String get fromDrawing => 'బొమ్మ';

  @override
  String get bodyFatWhy =>
      'కొవ్వును తీసేసిన మీ బరువు ఆధారంగా లక్ష్యంలోని ప్రోటీన్‌ను లెక్కిస్తాం.';

  @override
  String get bodyFatEstimateNote =>
      'మీ ఎత్తు, బరువు, వయసు, లింగం నుండి లెక్కించాం. ఈ ఫార్ములాను యూరోపియన్లతో తయారు చేశారు, భారతీయులకు ఇది తరచుగా అసలు కన్నా తక్కువ చూపిస్తుంది. కొలత టేప్ ఇంకా మంచిది.';

  @override
  String get tapeHelp =>
      'మెడ: గొంతులోని స్వరపేటికకు సరిగ్గా కింద. నడుము: పురుషులకు బొడ్డు దగ్గర, స్త్రీలకు అన్నిటికన్నా సన్నగా ఉన్న చోట. తుంటి: పిరుదుల దగ్గర అన్నిటికన్నా వెడల్పుగా ఉన్న చోట. టేప్‌ను సమంగా పట్టుకోండి, కానీ బిగించవద్దు.';

  @override
  String get tapeWrong =>
      'ఈ సంఖ్యలు ఒకదానితో ఒకటి సరిపోవడం లేదు. దయచేసి మరోసారి కొలవండి.';

  @override
  String get bodyFatOwnNote =>
      'స్కాన్ లేదా బరువు చూసే మెషిన్ నుండి వచ్చినది. ఇంట్లో ఉండే మెషిన్లలో కొన్ని శాతాల వరకు తేడా ఉండవచ్చు.';

  @override
  String get drawingNote =>
      'మీలా ఎక్కువగా కనిపించే బొమ్మను ఎంచుకోండి. ఇది ఉజ్జాయింపు అంచనా మాత్రమే.';

  @override
  String bodyDrawing(String percent) {
    return 'సుమారు $percent% కొవ్వు ఉన్న శరీరం బొమ్మ';
  }

  @override
  String useBodyFat(String percent) {
    return '$percent% వాడండి';
  }

  @override
  String get waist => 'నడుము';

  @override
  String get neck => 'మెడ';

  @override
  String get hips => 'తుంటి';

  @override
  String get unitPercent => 'శాతం';

  @override
  String get editMacros => 'ప్రోటీన్, కార్బ్స్, కొవ్వు';

  @override
  String macroPart(String percent, String grams, String unit) {
    return 'శక్తిలో $percent%\nఒక్కో $unit బరువుకు $grams g';
  }

  @override
  String macroPartShort(String percent) {
    return 'శక్తిలో $percent%';
  }

  @override
  String energyStays(String kcal) {
    return 'రోజు మొత్తం $kcal kcal గానే ఉంటుంది. ఒక పరిమాణం మారితే, దానికి తగ్గట్టు మరొకటి మారుతుంది.';
  }

  @override
  String get backToSuggested => 'సూచించినదానికి తిరిగి వెళ్లండి';

  @override
  String get noteProteinLow =>
      'చాలా మంది పెద్దలకు కావాల్సిన దాని కన్నా ఈ ప్రోటీన్ తక్కువ.';

  @override
  String get noteProteinHigh =>
      'చాలా మందికి, ఇంతకన్నా ఎక్కువ ప్రోటీన్ వల్ల అదనపు ప్రయోజనం ఏమీ ఉండదు.';

  @override
  String get noteFatLow =>
      'శక్తిలో 20% కన్నా తక్కువ కొవ్వు నుండి వస్తే, శరీరానికి తప్పనిసరిగా కావాల్సిన కొవ్వులు, విటమిన్లు అందకపోవచ్చు.';

  @override
  String get noteFatHigh =>
      'ఇంత కొవ్వు ఉంటే కార్బ్స్‌కు చోటు తగ్గుతుంది. ట్రైనింగ్‌కు, రోజువారీ పనులకు శక్తినిచ్చేవి కార్బ్సే.';

  @override
  String get goalTapMacro => 'పరిమాణాన్ని మార్చడానికి దాన్ని నొక్కండి.';

  @override
  String get goalLifterProtein =>
      'మీరు వెయిట్ ట్రైనింగ్ చేస్తారు కాబట్టి ప్రోటీన్ ఎక్కువ. పరిమాణాన్ని మార్చడానికి దాన్ని నొక్కండి.';

  @override
  String get goalOwnMacros =>
      'ఈ పరిమాణాలను మీరు మార్చారు. మళ్లీ మార్చడానికి ఒకదాన్ని నొక్కండి.';

  @override
  String get goalAskDoctor =>
      'కిడ్నీ వ్యాధి లేదా డయాబెటిస్ ఉంటే, ఎక్కువ ప్రోటీన్ తినే ముందు లేదా కార్బ్స్ మార్చే ముందు డాక్టర్‌ను అడగండి.';

  @override
  String get warnLean =>
      'మీ శరీరంలో కొవ్వు ఇప్పటికే తక్కువగా ఉంది. ఇంకా తగ్గితే కండను, ఆరోగ్యాన్ని కోల్పోవచ్చు.';

  @override
  String get moreCarbs => 'ట్రైనింగ్ రోజుల్లో ఎక్కువ కార్బ్స్';

  @override
  String moreCarbsNote(String training, String rest) {
    return 'ట్రైనింగ్ రోజుల్లో $training kcal, మిగతా రోజుల్లో $rest kcal';
  }

  @override
  String get trainingDaysName => 'ట్రైనింగ్ రోజులు';

  @override
  String get unitAWeek => 'వారానికి';

  @override
  String get workout => 'వర్కౌట్';

  @override
  String workoutGoOn(String name) {
    return 'కొనసాగించండి: $name';
  }

  @override
  String workoutToday(String name) {
    return 'ఈరోజు: $name';
  }

  @override
  String setsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n సెట్లు',
      one: '$n సెట్',
    );
    return '$_temp0';
  }

  @override
  String minutesShort(String n) {
    return '$n నిమి';
  }

  @override
  String get workoutRunning => 'జరుగుతోంది';

  @override
  String get startWorkout => 'మొదలుపెట్టండి';

  @override
  String get continueWorkout => 'కొనసాగించండి';

  @override
  String get finishWorkout => 'వర్కౌట్ ముగించండి';

  @override
  String get repeatLast => 'గతసారి చేసిందే మళ్లీ చేయండి';

  @override
  String get emptyWorkout => 'ప్లాన్ లేని వర్కౌట్';

  @override
  String get emptyWorkoutNote => 'చేస్తూ వ్యాయామాలను ఎంచుకోండి';

  @override
  String get nextWorkout => 'మీ ప్లాన్‌లో తర్వాతది';

  @override
  String get otherWorkouts => 'లేదా వేరొకటి';

  @override
  String get plans => 'ప్లాన్‌లు';

  @override
  String get plansNote =>
      'ప్లాన్‌ను పాటించడానికి దాన్ని నొక్కండి. ప్రతి ప్లాన్‌ను మీరు మార్చవచ్చు.';

  @override
  String get planFullBody => 'ఫుల్ బాడీ';

  @override
  String get planFullBodyNote =>
      'వారానికి 3 రోజులు, జిమ్‌లో. కొత్తవారికి మంచి ప్రారంభం.';

  @override
  String get planUpperLower => 'అప్పర్ బాడీ, లోయర్ బాడీ';

  @override
  String get planUpperLowerNote =>
      'వారానికి 4 రోజులు, జిమ్‌లో. కొన్ని నెలలుగా ట్రైనింగ్ చేస్తున్నవారికి.';

  @override
  String get planPushPull => 'పుష్, పుల్, కాళ్లు';

  @override
  String get planPushPullNote =>
      'వారానికి 6 రోజులు, జిమ్‌లో. అనుభవం, సమయం ఉన్నవారికి.';

  @override
  String get planHome => 'ఇంట్లో';

  @override
  String get planHomeNote =>
      'వారానికి 3 రోజులు, మీ సొంత శరీర బరువు, ఒక బ్యాగ్, ఒక కుర్చీతో.';

  @override
  String get ownPlan => 'నా సొంత ప్లాన్';

  @override
  String get ownPlanNote => 'ప్రతి వ్యాయామాన్ని మీరే ఎంచుకోండి';

  @override
  String get sessionUpper => 'అప్పర్ బాడీ';

  @override
  String get sessionLower => 'లోయర్ బాడీ';

  @override
  String get sessionPush => 'పుష్';

  @override
  String get sessionPull => 'పుల్';

  @override
  String get sessionLegs => 'కాళ్లు';

  @override
  String planFollowed(String name) {
    return 'ఇప్పుడు మీరు పాటిస్తున్న ప్లాన్: $name';
  }

  @override
  String get planStopped => 'ఇప్పుడు మీరు ఏ ప్లాన్‌నూ పాటించడం లేదు';

  @override
  String get planDeleted => 'ప్లాన్‌ను తొలగించాం';

  @override
  String get deletePlan => 'ప్లాన్‌ను తొలగించండి';

  @override
  String get copyPlan => 'ప్లాన్‌ను కాపీ చేయండి';

  @override
  String copyName(String name) {
    return '$name (కాపీ)';
  }

  @override
  String editPlan(String name) {
    return '$name మార్చండి';
  }

  @override
  String get planName => 'పేరు';

  @override
  String get workoutName => 'పేరు';

  @override
  String get addWorkout => 'వర్కౌట్ జోడించండి';

  @override
  String get removeWorkout => 'ఈ వర్కౌట్‌ను తీసివేయండి';

  @override
  String get workoutRemoved => 'వర్కౌట్‌ను తీసివేశాం';

  @override
  String get addExercise => 'వ్యాయామం జోడించండి';

  @override
  String get exercises => 'వ్యాయామాలు';

  @override
  String get searchExercise => 'వ్యాయామాలను వెతకండి';

  @override
  String get noEquipment => 'పరికరాలు అక్కర్లేదు';

  @override
  String ownExercise(String name) {
    return '“$name” జోడించండి';
  }

  @override
  String get ownExerciseNote => 'మీ సొంత వ్యాయామంగా';

  @override
  String get ownExerciseMuscle => 'ఇది ఏ కండరానికి?';

  @override
  String get ownExerciseKind => 'మీరు ఏం రాసుకుంటారు?';

  @override
  String get kindLoad => 'బరువు';

  @override
  String get kindBody => 'ఎన్నిసార్లు';

  @override
  String get kindHold => 'సెకన్లు';

  @override
  String get kindCardio => 'నిమిషాలు';

  @override
  String get muscleChest => 'ఛాతీ';

  @override
  String get muscleBack => 'వీపు';

  @override
  String get muscleShoulders => 'భుజాలు';

  @override
  String get muscleBiceps => 'బైసెప్స్';

  @override
  String get muscleTriceps => 'ట్రైసెప్స్';

  @override
  String get muscleQuads => 'తొడల ముందు భాగం';

  @override
  String get muscleHamstrings => 'తొడల వెనుక భాగం';

  @override
  String get muscleGlutes => 'పిరుదులు';

  @override
  String get muscleCalves => 'పిక్కలు';

  @override
  String get muscleCore => 'కోర్';

  @override
  String get muscleCardio => 'కార్డియో';

  @override
  String muscleAlso(String main, String others) {
    return '$main, సహాయంగా $others';
  }

  @override
  String repsShort(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n సార్లు',
      one: '$n సారి',
    );
    return '$_temp0';
  }

  @override
  String secondsShort(String n) {
    return '$n సెక';
  }

  @override
  String extraWeightShort(String weight) {
    return '+$weight';
  }

  @override
  String get extraWeight => 'అదనపు బరువు';

  @override
  String setNumber(String n) {
    return 'సెట్ $n';
  }

  @override
  String rangeReps(String low, String high) {
    return '$low నుండి $high సార్లు';
  }

  @override
  String rangeSeconds(String low, String high) {
    return '$low నుండి $high సెకన్లు';
  }

  @override
  String rangeMinutes(String low, String high) {
    return '$low నుండి $high నిమిషాలు';
  }

  @override
  String get heavierNote =>
      'గత వర్కౌట్‌లో ప్రతి సెట్‌లో అన్ని సార్లూ పూర్తిగా చేశారు. ఈరోజు బరువు కొంచెం ఎక్కువ.';

  @override
  String get addSet => 'సెట్ జోడించండి';

  @override
  String get deleteSet => 'ఈ సెట్‌ను తొలగించండి';

  @override
  String get setDeleted => 'సెట్‌ను తొలగించాం';

  @override
  String exerciseRemoved(String name) {
    return '$name తీసివేశాం';
  }

  @override
  String removeExercise(String name) {
    return '$name తీసివేయండి';
  }

  @override
  String setDone(String n, String name, String amount) {
    return '$name, సెట్ $n, $amount';
  }

  @override
  String changeSet(String n, String name) {
    return '$name, సెట్ $n మార్చండి';
  }

  @override
  String workoutSaved(String sets) {
    return 'వర్కౌట్ సేవ్ అయింది: $sets';
  }

  @override
  String get workoutNothing => 'ఏ సెట్ చేయలేదు, కాబట్టి ఏదీ సేవ్ కాలేదు';

  @override
  String get workoutDeleted => 'వర్కౌట్‌ను తొలగించాం';

  @override
  String get deleteWorkout => 'వర్కౌట్‌ను తొలగించండి';

  @override
  String get workoutNotInGoal =>
      'ట్రైనింగ్‌లో ఖర్చయ్యే శక్తిని మీరు తినగలిగే ఆహారానికి కలపం. మీ ట్రైనింగ్ రోజులకు మీ రోజువారీ లక్ష్యంలోనే చోటు ఉంది.';

  @override
  String get workoutCare =>
      'నొప్పి అనిపిస్తే ఆపండి. అనారోగ్యం లేదా గాయం ఉంటే, లేదా గర్భంతో ఉన్నప్పుడు, మొదలుపెట్టే ముందు డాక్టర్‌ను అడగండి.';

  @override
  String get workoutNoExercises => 'మొదటి వ్యాయామాన్ని జోడించండి';

  @override
  String get sets => 'సెట్లు';

  @override
  String get least => 'నుండి';

  @override
  String get most => 'వరకు';

  @override
  String get workoutFailed => 'మీ వర్కౌట్‌లు లోడ్ కాలేదు.';

  @override
  String get workoutGone => 'ఈ వర్కౌట్ ఇప్పుడు లేదు.';

  @override
  String get trainingTitle => 'ట్రైనింగ్';

  @override
  String trainingCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n వర్కౌట్‌లు',
      one: '$n వర్కౌట్',
    );
    return '$_temp0';
  }

  @override
  String get setsPerWeek => 'వారంలో ఒక్కో కండరానికి సెట్లు';

  @override
  String setsRangeNote(String low, String high) {
    return 'రెండు గీతలు $low నుండి $high సెట్లను సూచిస్తాయి, ఇది మీకు మంచి మోతాదు. సహాయం మాత్రమే చేసే కండరానికి సగంగా లెక్కిస్తాం.';
  }

  @override
  String muscleSets(String muscle, String sets) {
    return '$muscle: వారానికి $sets సెట్లు';
  }

  @override
  String get progress => 'ప్రోగ్రెస్';

  @override
  String progressLoad(String unit) {
    return 'ఒక్కసారి ఎత్తగలిగే గరిష్ఠ బరువు, అంచనా, $unit లో';
  }

  @override
  String get progressReps => 'ఒక సెట్‌లో అత్యధికంగా ఎన్నిసార్లు';

  @override
  String get progressSeconds => 'అతి ఎక్కువసేపు చేసిన సెట్, సెకన్లలో';

  @override
  String get progressMinutes => 'అతి ఎక్కువసేపు చేసినది, నిమిషాల్లో';

  @override
  String get progressSoon =>
      'ఈ వ్యాయామంతో రెండో వర్కౌట్ చేసిన తర్వాత గీత మొదలవుతుంది.';

  @override
  String get chooseExercise => 'వ్యాయామం';

  @override
  String progressWords(String n, String low, String high) {
    return '$n వర్కౌట్‌లు, $low నుండి $high వరకు';
  }

  @override
  String get weightMissing => 'బరువు జోడించండి';

  @override
  String get checkIn => 'ప్రోగ్రెస్ చెక్';

  @override
  String checkInFrom(String day) {
    return 'మీ తర్వాతి ప్రోగ్రెస్ చెక్: $day.';
  }

  @override
  String checkInNeeds(String days, String first, String second) {
    return 'రెండు వారాలకు ఒకసారి, మీ లక్ష్యం పని చేస్తోందో లేదో CaloLens చూడగలదు. దానికి గత 14 రోజుల్లో 10 రోజుల భోజనాలు (ఇప్పుడు $days), ప్రతి వారం 4 రోజులు ఉదయం చూసిన మీ బరువు (ఇప్పుడు $first, $second) కావాలి.';
  }

  @override
  String get checkInKeep => 'ఇలాగే కొనసాగించండి';

  @override
  String get checkInLess => 'కొంచెం తక్కువ తినండి';

  @override
  String get checkInMore => 'కొంచెం ఎక్కువ తినండి';

  @override
  String get checkInMove => 'కొంచెం ఎక్కువ చురుగ్గా ఉండండి';

  @override
  String get checkInMeet => 'ముందు మీ లక్ష్యం ప్రకారం తినండి';

  @override
  String get checkInNumbers => 'మీ గత రెండు వారాలు';

  @override
  String checkInDown(String weight) {
    return 'ఒక వారంలో మీ సగటు బరువు $weight తగ్గింది.';
  }

  @override
  String checkInUp(String weight) {
    return 'ఒక వారంలో మీ సగటు బరువు $weight పెరిగింది.';
  }

  @override
  String get checkInSame => 'మీ సగటు బరువు అలాగే ఉంది.';

  @override
  String checkInWaist(String length) {
    return 'మీ నడుము చుట్టుకొలత $length తగ్గింది.';
  }

  @override
  String get checkInWhyKeep =>
      'అది మీ లక్ష్యానికి తగినట్టే ఉంది, కాబట్టి ఏమీ మార్చనక్కర్లేదు.';

  @override
  String get checkInWhyStuck =>
      'మీరు మీ లక్ష్యం ప్రకారమే తిన్నారు, కానీ దాని వల్ల బరువు పెద్దగా తగ్గడం లేదు. ప్రోటీన్ అలాగే ఉంటుంది, కార్బ్స్, కొవ్వు కొంచెం తగ్గుతాయి.';

  @override
  String get checkInWhyGain =>
      'అది కండ పెరగగలిగే దాని కన్నా వేగంగా ఉంది. ప్రోటీన్ అలాగే ఉంటుంది, కార్బ్స్, కొవ్వు కొంచెం తగ్గుతాయి.';

  @override
  String get checkInWhyKeepLess =>
      'మీరు దాదాపు ఇదే బరువు ఉంచుకోవాలనుకుంటున్నారు. ప్రోటీన్ అలాగే ఉంటుంది, కార్బ్స్, కొవ్వు కొంచెం తగ్గుతాయి.';

  @override
  String get checkInWhyFast =>
      'అది ఎంత వేగంగా ఉందంటే, మీరు కండను కూడా కోల్పోవచ్చు. కొంచెం ఎక్కువ ఆహారం కండను నిలుపుకోవడానికి సహాయపడుతుంది.';

  @override
  String get checkInWhySlow =>
      'కండ బాగా పెరగడానికి ఈ వేగం సరిపోదు. కొంచెం ఎక్కువ ఆహారం సహాయపడుతుంది.';

  @override
  String get checkInWhyMove =>
      'మీ లక్ష్యం ఇప్పటికే సురక్షితమైన అతి తక్కువ స్థాయిలో ఉంది. రోజుకు సుమారు 2,000 అడుగులు (స్టెప్స్) ఎక్కువ నడవడానికి, లేదా వారానికి రెండుసార్లు 30 నిమిషాలు తేలికగా నడవడానికి ప్రయత్నించండి.';

  @override
  String checkInWhyMeet(String eaten, String goal) {
    return 'మీరు రోజుకు $eaten kcal తిన్నారు, మీ లక్ష్యం $goal kcal. లక్ష్యాన్ని మార్చే ముందు, రెండు వారాల పాటు దానికి ఇంకా దగ్గరగా రావడానికి ప్రయత్నించండి.';
  }

  @override
  String get checkInAverage => 'సగటు బరువు';

  @override
  String checkInWeights(String before, String after) {
    return '$before, తర్వాత $after';
  }

  @override
  String get checkInEaten => 'మీరు రోజుకు తిన్నది';

  @override
  String get checkInUses => 'మీ శరీరం రోజుకు ఖర్చు చేసేది, సుమారు';

  @override
  String checkInSet(String kcal) {
    return 'లక్ష్యాన్ని $kcal kcal చేయండి';
  }

  @override
  String get checkInStay => 'నా లక్ష్యాన్ని అలాగే ఉంచండి';

  @override
  String get checkInNote =>
      'మీరు నమోదు చేసిన వాటి నుండి ఈ ఫోన్‌లోనే లెక్కించాం. ఇది అంచనా, వైద్య సలహా కాదు.';

  @override
  String get waistAdd => 'మీ నడుము కొలత జోడించండి';

  @override
  String get waistNote =>
      'పురుషులకు బొడ్డు దగ్గర, స్త్రీలకు అన్నిటికన్నా సన్నగా ఉన్న చోట. ఉదయం, నెలకు ఒకసారి లేదా రెండుసార్లు.';

  @override
  String waistSaved(String length) {
    return 'నడుము కొలత సేవ్ అయింది: $length';
  }

  @override
  String waistOn(String length, String day) {
    return '$length, $day';
  }

  @override
  String learnedKcal(String kcal) {
    return 'మీ ప్రోగ్రెస్ చెక్‌లలో తేలిన రోజుకు $kcal kcal ఇందులో కలిసి ఉన్నాయి.';
  }

  @override
  String get guides => 'గైడ్‌లు';

  @override
  String get guide => 'గైడ్';

  @override
  String get guidesIntro =>
      'ఆహారం, ట్రైనింగ్ గురించి చిన్న వ్యాసాలు, వాటికి ఆధారమైన అధ్యయనాలతో.';

  @override
  String guideMinutes(String n) {
    return 'చదవడానికి $n నిమి';
  }

  @override
  String get guideStudies => 'దీనికి ఆధారమైన అధ్యయనాలు';

  @override
  String get guideNext => 'తర్వాతది';

  @override
  String get guideBoth => 'కొవ్వు తగ్గి, కండ పెరగడం';

  @override
  String get guideCalories => 'కేలరీలు ఎలా పని చేస్తాయి';

  @override
  String get guideProtein => 'భారతీయ ఆహారం నుండి ప్రోటీన్';

  @override
  String get guideCarbsFat => 'కార్బ్స్, కొవ్వు';

  @override
  String get guideAround => 'వర్కౌట్‌కు ముందు, తర్వాత ఆహారం';

  @override
  String get guideTraining => 'ట్రైనింగ్ ఎలా చేయాలి';

  @override
  String get guideCardio => 'కార్డియో, అడుగులు';

  @override
  String get guideSleep => 'నిద్ర, ఒత్తిడి';

  @override
  String get guideSupplements => 'సప్లిమెంట్‌లు';

  @override
  String get guideProgress => 'ప్రోగ్రెస్‌ను కొలవడం';

  @override
  String get guidesNote => 'ఆహారం, ట్రైనింగ్, నిద్ర, ఇంకా ఎన్నో';

  @override
  String get foodPictures => 'ఆహారాల చిత్రాలను డౌన్‌లోడ్ చేయండి';

  @override
  String get foodPicturesNote =>
      'చిన్న చిత్రాలన్నీ కలిపి వస్తాయి, కాబట్టి మీరు ఏం తింటారో ఎవరికీ తెలియదు. మీరు ఒక ఆహారాన్ని తెరిచినప్పుడు దాని పెద్ద చిత్రం లోడ్ అవుతుంది.';

  @override
  String pictureBy(String author, String licence) {
    return 'ఫోటో: $author, $licence';
  }

  @override
  String get pictureCredits => 'ఆహారం ఫోటోలు తీసినవారు';

  @override
  String get pictureCreditsIntro =>
      'ఈ చిత్రాలు Wikimedia Commons లోని వాలంటీర్ల నుండి వస్తాయి. వాటిని చిన్నవిగా చేశాం, కొన్నింటి అంచులను కత్తిరించాం. లైసెన్స్ చూడటానికి ఒకదాన్ని నొక్కండి.';

  @override
  String get leavesFood => 'మీరు ఏ ఆహారం చిత్రాన్ని తెరుస్తారనేది';

  @override
  String get foodDatabase => 'ఆహార డేటాబేస్';

  @override
  String get foodDatabaseNote => 'అన్ని ఆహారాలు, వాటి సంఖ్యలు, చిత్రాలు';

  @override
  String get allFoods => 'అన్ని ఆహారాలు';

  @override
  String foodCount(int count, String shown) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$shown ఆహారాలు',
      one: '$count ఆహారం',
    );
    return '$_temp0';
  }

  @override
  String get foodSources => 'డేటా మూలాలు';

  @override
  String get foodSourcesNote =>
      'ఒకే ఆహారం రెండు మూలాల్లో ఉంటే, మీరు వెతికినప్పుడు ఈ జాబితాలో పైన ఉన్న మూలంలోనిదే కనిపిస్తుంది. మీరు నమోదు చేసిన భోజనాలు అలాగే ఉంటాయి.';

  @override
  String get yourFoods => 'మీ ఆహారాలు';

  @override
  String get yourFoodsNote => 'ఎప్పుడూ ఆన్‌లో ఉంటాయి, ఎప్పుడూ ముందు వస్తాయి';

  @override
  String get indianDishes => 'భారతీయ వంటకాలు';

  @override
  String get packagedFoods => 'ప్యాకెట్ ఆహారాలు';

  @override
  String get sourceUsdaLong => 'USDA ఆహార డేటా';

  @override
  String moveUp(String name) {
    return '$name పైకి జరపండి';
  }

  @override
  String moveDown(String name) {
    return '$name కిందికి జరపండి';
  }

  @override
  String get pictures => 'చిత్రాలు';

  @override
  String get picturesAll => 'అన్ని చిత్రాలను ఈ ఫోన్‌లో ఉంచండి';

  @override
  String picturesAllNote(String mb) {
    return '$mb MB, Wi-Fi వాడటం మంచిది. కొత్తవి వాటంతట అవే వస్తాయి.';
  }

  @override
  String picturesComing(String here, String total) {
    return '$total చిత్రాల్లో $here వచ్చాయి';
  }

  @override
  String picturesHere(String total, String mb) {
    return 'మొత్తం $total చిత్రాలు వచ్చాయి, $mb MB';
  }

  @override
  String get picturesStopped =>
      'డౌన్‌లోడ్ ఆగిపోయింది. మీ కనెక్షన్‌ను సరిచూసి, మళ్లీ ప్రయత్నించండి.';

  @override
  String get picturesLook => 'కొత్త చిత్రాలు ఉన్నాయేమో చూడండి';

  @override
  String get picturesFresh => 'కొత్త చిత్రాలు వచ్చాయి';

  @override
  String get picturesSame => 'మీ దగ్గర ఉన్నవి సరికొత్త చిత్రాలే';

  @override
  String get picturesFailed =>
      'చిత్రాలు లోడ్ కాలేదు. మీ కనెక్షన్‌ను సరిచూడండి.';

  @override
  String get picturesDelete => 'పెద్ద చిత్రాలను తొలగించండి';

  @override
  String get picturesDeleted => 'పెద్ద చిత్రాలను తొలగించాం';

  @override
  String get nutrientsShown => 'చూపించాల్సిన పోషకాలు';

  @override
  String get nutrientsShownNote =>
      'ప్రోటీన్, కార్బ్స్, కొవ్వుతో పాటు. చాలా ఆహారాలకు వీటిలో కొన్నింటి డేటా లేదు.';

  @override
  String get sugar => 'చక్కెర';

  @override
  String get satFat => 'సంతృప్త కొవ్వు';

  @override
  String get sodium => 'సోడియం';

  @override
  String get filter => 'ఫిల్టర్';

  @override
  String get filterAll => 'అన్నీ';

  @override
  String get filterEdited => 'మార్చినది';

  @override
  String get filterHidden => 'దాచినది';

  @override
  String filtersOn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ఫిల్టర్‌లు',
      one: '$count ఫిల్టర్',
    );
    return '$_temp0';
  }

  @override
  String get filterClear => 'ఫిల్టర్‌లు తీసివేయండి';

  @override
  String filterShow(int count, String shown) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$shown ఆహారాలను చూపించండి',
      one: '$count ఆహారాన్ని చూపించండి',
      zero: 'ఆహారాలు లేవు',
    );
    return '$_temp0';
  }

  @override
  String get foodKind => 'ఆహారం రకం';

  @override
  String get foodSource => 'డేటా మూలం';

  @override
  String get foodOrder => 'క్రమం';

  @override
  String get orderName => 'పేరు';

  @override
  String get orderKcal => 'ఎక్కువ కేలరీలు';

  @override
  String get orderProtein => 'ఎక్కువ ప్రోటీన్';

  @override
  String get kindFlatbread => 'రోటీ, దోసె';

  @override
  String get kindBread => 'బ్రెడ్';

  @override
  String get kindGrain => 'అన్నం, ధాన్యాలు';

  @override
  String get kindCurry => 'పప్పు, కూరలు';

  @override
  String get kindMeat => 'మాంసం';

  @override
  String get kindFish => 'చేపలు';

  @override
  String get kindEgg => 'గుడ్డు';

  @override
  String get kindDairy => 'పాలు, పెరుగు';

  @override
  String get kindVegetable => 'కూరగాయలు';

  @override
  String get kindFruit => 'పండ్లు';

  @override
  String get kindNut => 'నట్స్, గింజలు';

  @override
  String get kindSweet => 'స్వీట్లు';

  @override
  String get kindSnack => 'స్నాక్స్';

  @override
  String get kindFastFood => 'ఫాస్ట్ ఫుడ్';

  @override
  String get kindHotDrink => 'టీ, కాఫీ';

  @override
  String get kindDrink => 'కూల్ డ్రింక్స్';

  @override
  String get kindFat => 'నూనె, నెయ్యి';

  @override
  String get kindOther => 'ఇతర';

  @override
  String get noFoodsHere => 'ఇక్కడ ఏమీ లేదు';

  @override
  String get noFoodsYours => 'మీరు స్వయంగా జోడించే ఆహారాలు ఇక్కడ ఉంటాయి.';

  @override
  String get noFoodsEdited =>
      'సంఖ్యలు, పేరు లేదా చిత్రం మార్చడానికి, ఏదైనా ఆహారాన్ని తెరిచి “ఆహారాన్ని మార్చండి” నొక్కండి.';

  @override
  String get noFoodsFavourites =>
      'ఒక ఆహారం నక్షత్రాన్ని నొక్కితే, అది ఇక్కడ కనిపిస్తుంది.';

  @override
  String get noFoodsHidden =>
      'మీరు దాచే ఆహారాలు ఏ జాబితాలోనూ, వెతికినప్పుడూ కనిపించవు, ఇక్కడ ఉంటాయి.';

  @override
  String get noFoodsFilter =>
      'సరిపోయే ఆహారం ఏదీ లేదు. ఫిల్టర్‌లు తగ్గించండి లేదా వేరే పదంతో వెతకండి.';

  @override
  String get noData => 'డేటా లేదు';

  @override
  String get hideFood => 'దాచండి';

  @override
  String get unhideFood => 'మళ్లీ చూపించండి';

  @override
  String get foodHidden => 'దాచాం. నమోదు చేసిన భోజనాలు అలాగే ఉంటాయి.';

  @override
  String get foodShown => 'ఆహారం మళ్లీ కనిపిస్తుంది';

  @override
  String get addToMeal => 'భోజనానికి జోడించండి';

  @override
  String get backToOriginal => 'అసలు రూపానికి మార్చండి';

  @override
  String get originalBack => 'అసలు రూపం తిరిగి వచ్చింది';

  @override
  String get similarFood => 'ఇలాంటి మరో ఆహారం';

  @override
  String updateOldMeals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count పాత భోజనాల్లో వేరే సంఖ్యలు ఉన్నాయి.',
      one: '$count పాత భోజనంలో వేరే సంఖ్యలు ఉన్నాయి.',
    );
    return '$_temp0';
  }

  @override
  String get updateOldMealsYes => 'అప్‌డేట్ చేయండి';

  @override
  String oldMealsUpdated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count భోజనాలు అప్‌డేట్ అయ్యాయి',
      one: '$count భోజనం అప్‌డేట్ అయింది',
    );
    return '$_temp0';
  }

  @override
  String get picture => 'చిత్రం';

  @override
  String get pictureTake => 'ఫోటో తీయండి';

  @override
  String get pictureChoose => 'యాప్ నుండి ఎంచుకోండి';

  @override
  String get pictureNone => 'చిత్రం వద్దు';

  @override
  String get pictureUsual => 'మామూలు చిత్రం';

  @override
  String get pictureYours => 'మీ ఫోటో';

  @override
  String get searchPictures => 'చిత్రాలను వెతకండి';

  @override
  String get searchPackaged => 'ప్యాకెట్ ఆహారాలను ఆన్‌లైన్‌లో వెతకండి';

  @override
  String get searchPackagedNote =>
      'ఈ పదాన్ని మాత్రమే Open Food Facts కి పంపుతుంది';

  @override
  String packagedNone(String query) {
    return '“$query” కోసం పూర్తి వివరాలు ఉన్న ప్రొడక్ట్ ఏదీ Open Food Facts లో లేదు.';
  }

  @override
  String get packagedBusy =>
      'Open Food Facts కి ఇప్పుడు చాలా ఎక్కువ సెర్చ్‌లు వస్తున్నాయి. ఒక నిమిషం ఆగి మళ్లీ ప్రయత్నించండి.';

  @override
  String get ukBody =>
      'చాలా ఆహారాల డేటా యూకే ప్రభుత్వం ప్రచురించిన McCance and Widdowson’s Composition of Foods నుండి వస్తుంది. Open Government Licence v3.0 కింద లైసెన్స్ ఇచ్చిన ప్రభుత్వ రంగ సమాచారం ఇందులో ఉంది. ఈ యాప్‌ను యూకే సిఫార్సు చేయడం లేదు. దీని కార్బ్స్‌లో ఫైబర్ చేరి ఉండదు, USDA కార్బ్స్‌లో ఫైబర్ చేరి ఉంటుంది.';

  @override
  String howToDo(String name) {
    return '$name ఎలా చేయాలి';
  }

  @override
  String figureOf(String name, String muscles) {
    return '$name బొమ్మ. $muscles.';
  }

  @override
  String get worksMost => 'ఎక్కువ పని చేసేది';

  @override
  String get helps => 'సహాయం';

  @override
  String get youNeed => 'కావాల్సినవి';

  @override
  String get gearDumbbell => 'డంబెల్స్';

  @override
  String get gearBarbell => 'బార్‌బెల్';

  @override
  String get gearMachine => 'మెషీన్ లేదా కేబుల్';

  @override
  String get stopFigure => 'కదలికను ఆపండి';

  @override
  String get playFigure => 'కదలికను చూపించండి';

  @override
  String get figureStart => 'మొదలు';

  @override
  String get figureEnd => 'చివర';

  @override
  String get tipsUnchecked =>
      'బొమ్మ, సూచనలు CaloLens తయారు చేసినవి. ఏ ట్రైనర్ కూడా వీటిని ఇంకా సరిచూడలేదు.';

  @override
  String get tipsInEnglish =>
      'సూచనలు ప్రస్తుతానికి ఇంగ్లీష్, హిందీలో మాత్రమే ఉన్నాయి.';

  @override
  String get logScan => 'స్కాన్';

  @override
  String get scanTitle => 'ప్యాకెట్‌ను స్కాన్ చేయండి';

  @override
  String get scanPoint => 'బార్‌కోడ్ లేదా పోషకాల పట్టిక';

  @override
  String get scanPointTable => 'కెమెరాను పోషకాల పట్టిక వైపు చూపండి';

  @override
  String get scanReading => 'పట్టికను చదువుతున్నాం, ఫోన్‌ను కదపకండి';

  @override
  String get scanReadingPhoto => 'ఫోటోను చదువుతున్నాం';

  @override
  String get scanReadTable => 'బదులుగా పట్టికను స్కాన్ చేయండి';

  @override
  String get scanNowTable => 'ఇప్పుడు పోషకాల పట్టిక';

  @override
  String get scanNotFound =>
      'Open Food Facts లో ఈ బార్‌కోడ్ ఇంకా లేదు. కెమెరాను పోషకాల పట్టిక వైపు చూపండి. తర్వాత ఈ ఆహారం మీ జాబితాలో ఉంటుంది, మళ్లీ వాడుకోవచ్చు.';

  @override
  String get scanNoValues =>
      'Open Food Facts లో ఈ ప్రొడక్ట్ ఉంది, కానీ దాని పోషక విలువలు లేవు లేదా తప్పుగా ఉన్నాయి. కెమెరాను ప్యాకెట్ మీద ఉన్న పోషకాల పట్టిక వైపు చూపండి.';

  @override
  String get scanTableOffline =>
      'లేదా కెమెరాను పోషకాల పట్టిక వైపు చూపండి. ఇది ఇంటర్నెట్ లేకపోయినా పని చేస్తుంది.';

  @override
  String get scanType => 'విలువలు టైప్ చేయండి';

  @override
  String get scanUnclear => 'పట్టికను చదవడం కష్టంగా ఉంది';

  @override
  String get scanUnclearTip =>
      'ఫోన్‌ను దగ్గరగా, తిన్నగా పట్టుకోండి. ప్యాకెట్ మీద వెలుగు మెరవకుండా చూడండి.';

  @override
  String scanMissing(String names) {
    return 'దొరకలేదు: $names.';
  }

  @override
  String get scanNoTable => 'పోషకాల పట్టిక దొరకలేదు';

  @override
  String get scanNoTableTip =>
      'పట్టిక మొత్తం ఫోటోలో స్పష్టంగా కనిపించాలి, ఇంగ్లీష్‌లో ఉండాలి.';

  @override
  String scanReadWith(String provider) {
    return '$provider తో చదివించండి';
  }

  @override
  String scanAsking(String provider) {
    return '$provider పట్టిక చదువుతోంది';
  }

  @override
  String get scanTableRead => 'పట్టిక చదవడం పూర్తయింది';

  @override
  String get scanNumber => 'లేదా బార్‌కోడ్ టైప్ చేయండి';

  @override
  String get scanAgain => 'మళ్లీ స్కాన్ చేయండి';

  @override
  String get scanTableOpen => 'సంఖ్యలను సరిచూడటానికి నొక్కండి.';

  @override
  String get scanPrivacy =>
      'పట్టికలను ఈ ఫోన్‌లోనే చదువుతాం. Open Food Facts కి బార్‌కోడ్ నంబర్ మాత్రమే పంపబడుతుంది. దాని డేటా వాలంటీర్ల నుండి వస్తుంది, కాబట్టి లేబుల్‌తో సరిచూడండి.';

  @override
  String get scanRowNote => 'పోషకాల పట్టిక నుండి ఈ ఫారమ్‌ను నింపుతుంది';

  @override
  String get labelPhoto => 'పోషకాల పట్టిక';

  @override
  String get labelPhotoOpen => 'పోషకాల పట్టిక ఫోటో, తెరవండి';

  @override
  String get labelCompare => 'సంఖ్యలను ఫోటోతో సరిపోల్చండి.';

  @override
  String labelDoubts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ఫోటోతో సరిపోల్చండి. $count సంఖ్యలను సరిచూడాలి.',
      one: 'ఫోటోతో సరిపోల్చండి. 1 సంఖ్యను సరిచూడాలి.',
    );
    return '$_temp0';
  }

  @override
  String get labelCheck => 'సరిచూడండి';

  @override
  String get labelNotRead => 'చదవలేకపోయాం. టైప్ చేయండి.';

  @override
  String get hundredMl => '100 ml';

  @override
  String get frontPhoto => 'ముందు వైపు ఫోటో';

  @override
  String get frontNoName =>
      'పేరు చదవలేకపోయాం. ఇప్పుడు ఈ ఆహారానికి ఈ ఫోటోనే చిత్రం.';

  @override
  String get units => 'కొలతల పద్ధతి';

  @override
  String get unitsMetric => 'మెట్రిక్';

  @override
  String get unitsUs => 'అమెరికన్';

  @override
  String get lockBackup => 'పాస్‌ఫ్రేజ్‌తో లాక్ చేయండి';

  @override
  String get lockBackupOn =>
      'పాస్‌ఫ్రేజ్ తెలిసిన వారు మాత్రమే ఫైల్‌ను తెరవగలరు.';

  @override
  String get lockBackupOff => 'ఫైల్ ఎవరి దగ్గర ఉంటే వారు దాన్ని చదవగలరు.';

  @override
  String get backupPhotos => 'భోజనం ఫోటోలను చేర్చండి';

  @override
  String backupPhotosNote(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ఫోటోలు, సుమారు $size',
      one: '1 ఫోటో, సుమారు $size',
    );
    return '$_temp0';
  }

  @override
  String get backupNoPhotos => 'భోజనం ఫోటోలు ఇంకా ఏవీ సేవ్ చేయలేదు';

  @override
  String get backupSaving => 'సేవ్ చేస్తున్నాం';

  @override
  String backupSavedOpen(String file) {
    return '$file\nదీన్ని సురక్షితమైన చోట ఉంచండి. ఇది ఎవరి దగ్గర ఉంటే వారు చదవగలరు.';
  }

  @override
  String photosRestored(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ఫోటోలు మళ్లీ వాటి భోజనాల పక్కన ఉన్నాయి.',
      one: '1 ఫోటో మళ్లీ దాని భోజనం పక్కన ఉంది.',
    );
    return '$_temp0';
  }

  @override
  String get startSkip => 'దాటవేయండి';

  @override
  String get startNext => 'తర్వాత';

  @override
  String get startNotNow => 'ఇప్పుడు వద్దు';

  @override
  String get startLater => 'తర్వాత చూద్దాం';

  @override
  String startPageOf(int n, int all) {
    return '$all పేజీలలో $n';
  }

  @override
  String get startSkipped =>
      'మీ జవాబులు భద్రంగా ఉన్నాయి. సెట్టింగ్‌లలో ఎప్పుడైనా కొనసాగించవచ్చు.';

  @override
  String get typeNumber => 'టైప్ చేయడానికి నొక్కండి';

  @override
  String get startHello => 'నమస్కారం.';

  @override
  String get startHelloNote =>
      'మేము మూడు చుక్కలం, మా దగ్గర కొన్ని ప్రశ్నలు ఉన్నాయి. ప్రతి జవాబునూ తర్వాత మార్చవచ్చు.';

  @override
  String get startHaveBackup => 'నా దగ్గర బ్యాకప్ ఉంది';

  @override
  String get startPlate => 'మీ ప్లేటులో ఏముంది?';

  @override
  String get startPlateNote =>
      'కొన్ని పదార్థాలను నొక్కండి. టీ కూడా లెక్కలోకి వస్తుంది. క్షమించండి.';

  @override
  String startPlateAdd(String food, String kcal) {
    return 'ప్లేటులో పెట్టండి: $food, $kcal kcal';
  }

  @override
  String get startPlateOff => 'చివరిది తీసేయండి';

  @override
  String get startAte => 'నేను నిజంగా ఇది తిన్నాను';

  @override
  String get startPlaying => 'ఊరికే ఆడుకున్నాను';

  @override
  String get startAteSaved => 'ఇది మీ డైరీలో ఉంది.';

  @override
  String get startKitchen => 'ఏ వంటలు ఇంటి వంటలా అనిపిస్తాయి?';

  @override
  String get startKitchenNote =>
      'మీ భోజనాన్ని గుర్తించడానికి ఇది సహాయపడుతుంది. వేరే వంటలు కూడా తినవచ్చు.';

  @override
  String get startBothKitchens => 'రెండూ';

  @override
  String get startAge => 'మీ వయసు ఎంత?';

  @override
  String get startAgeNote => 'కేక్ కేవలం అలంకరణే.';

  @override
  String get startYoung =>
      'క్యాలరీ కాలిక్యులేటర్ పెద్దల కోసం మాత్రమే, అందుకే ఆ ప్రశ్నలను వదిలేస్తున్నాం. మిగతావన్నీ మీకూ పనిచేస్తాయి.';

  @override
  String get startHeight => 'మీ ఎత్తు ఎంత?';

  @override
  String get startHeightNote => 'క్షణక్షణానికీ ఎత్తు పెరుగుతోంది.';

  @override
  String get startWeight => 'మీ బరువు ఎంత?';

  @override
  String get startWeightNote => 'మొదలుపెట్టడానికి ఒక సంఖ్య, అంతే.';

  @override
  String get startFat => 'మరి శరీరంలో కొవ్వు?';

  @override
  String get startFatNote =>
      'సుమారు సంఖ్య చాలు. సరైన ప్రోటీన్ పరిమాణం తెలుసుకోవడానికి ఇది సహాయపడుతుంది.';

  @override
  String get startFatEstimate => 'నా కోసం అంచనా వేయండి';

  @override
  String get startFatChoose => 'ఎంచుకోండి / కొలవండి';

  @override
  String get startMove => 'మీరు ఎంత చురుకుగా ఉంటారు?';

  @override
  String get startTraining => 'మీరు వెయిట్ ట్రైనింగ్ చేస్తారా?';

  @override
  String get startTrainingNote => 'కూరగాయల సంచులు లెక్కలోకి రావు. ఇప్పటికైతే.';

  @override
  String startTrainingDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'వారానికి $days రోజులు',
      one: 'వారానికి 1 రోజు',
      zero: 'ప్రస్తుతం లేదు',
    );
    return '$_temp0';
  }

  @override
  String get startPlan => 'వర్కౌట్ ప్లాన్ కావాలా?';

  @override
  String get startPlanNote => 'ఏ రోజు ఏమి చేయాలో ఇది చెబుతుంది.';

  @override
  String get startPlanFits => 'మీ రోజులకు సరిపోతుంది';

  @override
  String get startPlanTake => 'ఈ ప్లాన్ పాటించండి';

  @override
  String get startNoPlan => 'ప్లాన్ వద్దు';

  @override
  String get startAim => 'మీకు ఏమి కావాలి?';

  @override
  String get startOwnNumber => 'నా సంఖ్య నాకు తెలుసు';

  @override
  String get startCalculate => 'నా కోసం లెక్కించండి';

  @override
  String get startOwnNote => 'మామూలు రోజున మీరు తినాలనుకునే క్యాలరీలు.';

  @override
  String get startGoal => 'మీ రోజు ఒక్క సంఖ్యలో';

  @override
  String get startApp => 'మీకు నచ్చినట్టు మార్చండి';

  @override
  String get startAppNote => 'మూడు స్విచ్‌లు, ఒక్కో చుక్కకు ఒకటి.';

  @override
  String get startLock => 'బ్యాకప్ ఫైళ్లను లాక్ చేయండి';

  @override
  String get startAi => 'చెప్పండి లేదా ఫోటో తీయండి';

  @override
  String get startAiNote =>
      'ఒక వాక్యం లేదా ఫోటో భోజనంగా నమోదవుతుంది. దానికి ఒక AI సేవ కీ కావాలి. మీరు పంపేది మాత్రమే దానికి అందుతుంది.';

  @override
  String get startAiConnect => 'కనెక్ట్ చేయండి';

  @override
  String startAiConnected(String name) {
    return '$name కనెక్ట్ అయింది.';
  }

  @override
  String get startReady => 'అంతా సిద్ధం.';

  @override
  String get startReadyNote =>
      'చుక్కలు ఇక కాస్త నిద్రపోవాలి. మీరు మొదలుపెట్టవచ్చు.';

  @override
  String get startNoGoal => 'ఇంకా లక్ష్యం లేదు. అది సెట్టింగ్‌లలో ఉంటుంది.';

  @override
  String get startAgain => 'పరిచయాన్ని మళ్లీ చూడండి';

  @override
  String get startAgainNote =>
      'మీ జవాబులు నింపి ఉంటాయి, మీ భోజనాలు అలాగే ఉంటాయి.';

  @override
  String get logHoldTip =>
      'చిట్కా: “నమోదు” బటన్‌ను నొక్కి పట్టుకుని పైకి జరిపితే త్వరగా ఎంచుకోవచ్చు.';

  @override
  String get notifications => 'నోటిఫికేషన్‌లు';

  @override
  String get notificationsOff => 'అన్నీ ఆఫ్‌లో ఉన్నాయి';

  @override
  String get notificationsNote => 'భోజనాలు, వర్కౌట్‌లు, బరువు, బ్యాకప్';

  @override
  String get notificationsIntro =>
      'రిమైండర్‌లు ఈ ఫోన్‌లోనే తయారవుతాయి. మీరు తిన్నది గానీ మీ బరువు గానీ అవి ఎప్పుడూ చూపించవు.';

  @override
  String get remindMeals => 'ఇంకా నమోదు కాని భోజనాలు';

  @override
  String get remindMealsNote => 'ఆ భోజనం ఇంకా ఖాళీగా ఉంటేనే';

  @override
  String remindAt(String time) {
    return '$time కి';
  }

  @override
  String remindUsual(String time) {
    return '$time కి, మీ మామూలు సమయం తర్వాత';
  }

  @override
  String get remindNever => 'ఈ భోజనాన్ని మీరు మామూలుగా నమోదు చేయరు';

  @override
  String get remindFollow => 'నా మామూలు సమయాన్ని పాటించండి';

  @override
  String get remindWorkout => 'వర్కౌట్ రోజులు';

  @override
  String get remindWorkoutNote => 'మీ ప్లాన్‌లోని రోజుల్లో';

  @override
  String get remindNoPlan => 'మీరు ఒక ప్లాన్‌ను పాటించినప్పుడు మొదలవుతుంది';

  @override
  String get remindRest => 'విశ్రాంతి ముగిసినప్పుడు';

  @override
  String get remindRestNote =>
      'రెండు సెట్ల మధ్య గుర్తు చేస్తుంది, స్క్రీన్ ఆఫ్‌లో ఉన్నా';

  @override
  String get remindRestOpen =>
      'యాప్ తెరిచి ఉన్నప్పుడు మాత్రమే. స్క్రీన్ ఆఫ్‌లో ఉన్నా గుర్తు చేయాలంటే, సరిగ్గా సమయానికి తెలియజేయడానికి ఫోన్ అనుమతించాలి.';

  @override
  String get remindAllow => 'అనుమతించండి';

  @override
  String get remindWeight => 'వారానికి ఒకసారి బరువు';

  @override
  String get remindWeightNote => 'మీరు 7 రోజులుగా బరువు చూసుకోకపోతేనే';

  @override
  String get remindCheckIn => 'రెండు వారాలకు ఒకసారి ప్రోగ్రెస్ చెక్';

  @override
  String get remindCheckInNote => 'తగినన్ని భోజనాలు, బరువులు నమోదై ఉంటేనే';

  @override
  String get remindBackup => 'నెలకు ఒకసారి బ్యాకప్';

  @override
  String get remindBackupNote => 'గత బ్యాకప్ తర్వాత కొత్త భోజనాలు ఉంటేనే';

  @override
  String get remindBlocked =>
      'CaloLens నోటిఫికేషన్‌లను మీ ఫోన్ చూపించడం లేదు. ఫోన్ సెట్టింగ్‌లలో వాటిని అనుమతించండి.';

  @override
  String get remindTest => 'ఒకటి పంపి చూడండి';

  @override
  String get remindTestTitle => 'ఇది టెస్ట్ మాత్రమే';

  @override
  String get remindTestBody => 'మీ రిమైండర్‌లు ఇలా కనిపిస్తాయి.';

  @override
  String get remindMissing => 'రిమైండర్ రాలేదా?';

  @override
  String get remindMissingBody =>
      'కొన్ని ఫోన్‌లు బ్యాటరీ ఆదా చేయడానికి రిమైండర్‌లను ఆపేస్తాయి. ఫోన్ సెట్టింగ్‌లను తెరిచి, CaloLens ను ఎంచుకోండి. అది దానంతట అదే మొదలవడానికి, బ్యాటరీ పరిమితి లేకుండా పని చేయడానికి అనుమతించండి. రిమైండర్ ఒక గంట వరకు ఆలస్యంగా కూడా రావచ్చు.';

  @override
  String get noticeMealBody => 'మీరు ఏం తిన్నారు? చెప్పండి, లేదా ఫోటో తీయండి.';

  @override
  String get noticeWorkout => 'ఈరోజు వర్కౌట్ రోజు';

  @override
  String noticeWorkoutBody(String name) {
    return 'తర్వాతది: $name';
  }

  @override
  String get noticeRest => 'విశ్రాంతి ముగిసింది';

  @override
  String get noticeRestBody => 'తర్వాతి సెట్‌కు సమయమైంది';

  @override
  String get noticeWeight => 'బరువు చూసుకునే సమయం';

  @override
  String get noticeWeightBody =>
      'వారానికి ఒకసారి చాలు. కొన్ని వారాల్లో వచ్చే మార్పే ముఖ్యం.';

  @override
  String get noticeCheckIn => 'రెండు వారాలు పూర్తయ్యాయి';

  @override
  String get noticeCheckInBody => 'మీ లక్ష్యం ఎలా సాగుతోందో చూడండి.';

  @override
  String get noticeBackup => 'బ్యాకప్ సేవ్ చేయండి';

  @override
  String get noticeBackupBody => 'మీ డైరీ ఈ ఫోన్‌లో మాత్రమే ఉంది.';

  @override
  String get startRemind => 'భోజనాల గురించి నాకు గుర్తు చేయండి';

  @override
  String restLeft(String time) {
    return 'విశ్రాంతి: $time';
  }

  @override
  String restOver(String time) {
    return 'విశ్రాంతి ముగిసి $time';
  }

  @override
  String restLength(String time) {
    return 'విశ్రాంతి $time. మార్చడానికి నొక్కండి.';
  }

  @override
  String get timeHour => 'గంట';

  @override
  String get timeMinutes => 'నిమిషాలు';

  @override
  String get timeHalf => 'మధ్యాహ్నానికి ముందు లేదా తర్వాత';

  @override
  String remindFollows(String name) {
    return '$name: ఇకపై మీ మామూలు సమయాన్ని బట్టి గుర్తు చేస్తుంది';
  }

  @override
  String get startNew => 'కేలరీలు లెక్కించడం మీకు కొత్తా?';

  @override
  String get startNewYes => 'అవును, నాకు వివరించండి';

  @override
  String get startNewYesNote => '5 చిన్న పేజీలు';

  @override
  String get startNewNo => 'నేను ఇంతకు ముందు లెక్కించాను';

  @override
  String get startNewNoNote => 'భోజనాన్ని ఎలా నమోదు చేయాలో మాత్రమే';

  @override
  String get startEnergy => 'కేలరీ అంటే ఏమిటి?';

  @override
  String get startEnergyNote =>
      'కొద్ది మొత్తంలో శక్తి. దాన్ని ఆహారం ఇస్తుంది, మీ శరీరం ఖర్చు చేస్తుంది, మీరు నిద్రపోతున్నప్పుడు కూడా. యాప్ దీన్ని kcal అని రాస్తుంది.';

  @override
  String get startEnergySame =>
      'ఒక స్పూన్ నూనెలోని శక్తి, వీటిలో ఏదైనా ఒకదానిలోని శక్తికి దాదాపు సమానం:';

  @override
  String get startBalance => 'తక్కువ, సమానంగా లేదా ఎక్కువ తింటే?';

  @override
  String get startBalanceNote => 'మీ శరీరం ఖర్చు చేసేదానితో పోలిస్తే.';

  @override
  String get startLess => 'తక్కువ';

  @override
  String get startSame => 'సమానంగా';

  @override
  String get startMore => 'ఎక్కువ';

  @override
  String get startLessNote =>
      'వారాలు గడిచేకొద్దీ, మీ బరువు నెమ్మదిగా తగ్గుతుంది.';

  @override
  String get startSameNote => 'మీ బరువు దాదాపు అలాగే ఉంటుంది.';

  @override
  String get startMoreNote =>
      'వారాలు గడిచేకొద్దీ, మీ బరువు నెమ్మదిగా పెరుగుతుంది.';

  @override
  String get startOneDay =>
      'ఒక్క రోజుతో పెద్దగా ఏమీ మారదు. ఉప్పు, నీళ్ల వల్ల కూడా బరువు పెరుగుతూ తగ్గుతూ ఉంటుంది.';

  @override
  String get startThree => 'మేమే ప్రోటీన్, కార్బ్స్, కొవ్వు.';

  @override
  String get startThreeNote =>
      'ఆహారం అంటే మా కలయిక. యాప్ అంతటా మా రంగులు కనిపిస్తాయి.';

  @override
  String get startProtein =>
      'మీ శరీరాన్ని నిర్మిస్తుంది, బాగు చేస్తుంది. పప్పు, పెరుగు, గుడ్లు, పనీర్, చేపలు.';

  @override
  String get startCarbs => 'త్వరగా అందే శక్తి. అన్నం, రోటీ, పండ్లు, చక్కెర.';

  @override
  String get startFatIs => 'కొంచెంలోనే చాలా శక్తి. నూనె, నెయ్యి, నట్స్.';

  @override
  String get startDay => 'రోజుకు ఒకే సంఖ్య';

  @override
  String get startDayNote =>
      'రోజుకు సుమారు ఎంత తినాలో అదే మీ లక్ష్యం. ఇది ఒక ఉదాహరణ మాత్రమే.';

  @override
  String startDayOf(Object kcal) {
    return 'లక్ష్యం $kcal';
  }

  @override
  String get startDayWeek =>
      'కొంచెం ఎక్కువైనా తక్కువైనా పర్వాలేదు. ఒక్క రోజు కాదు, వారం మొత్తం ముఖ్యం.';

  @override
  String startLog(Object log) {
    return 'తిన్న తర్వాత “$log” నొక్కండి';
  }

  @override
  String get startLogNote =>
      'యాప్‌లో కింద ఉండే ఆకుపచ్చ బటన్ అది. ఇక్కడ ప్రయత్నించి చూడండి. ఏదీ సేవ్ అవ్వదు.';

  @override
  String get startLogEmpty => 'ఇంకా ఏమీ లేదు';

  @override
  String get startWay => 'ఒక పద్ధతిని ఎంచుకోండి';

  @override
  String get startWayNote =>
      'వాయిస్‌కు, ఫోటోలకు ఒక AI సేవ కీ కావాలి. దాని గురించి తర్వాత చూద్దాం.';

  @override
  String get startCheck => 'సరిచూడండి';

  @override
  String get startCheckSaid => 'మీరు చెప్పింది: “పప్పు, రెండు రోటీలు.”';

  @override
  String get startCheckPhoto => 'మీరు మీ ప్లేటును ఫోటో తీశారు.';

  @override
  String get startCheckSearch => 'మీరు “పప్పు” అని టైప్ చేశారు.';

  @override
  String get startCheckScan => 'మీరు కెమెరాను ఒక ప్యాకెట్ వైపు పట్టుకున్నారు.';

  @override
  String get startCheckNote =>
      'కేలరీలు ఒక ఆహార పట్టిక నుండి వస్తాయి. యాప్‌లో ఒక ఆహారాన్ని నొక్కి, దాన్ని గానీ దాని పరిమాణాన్ని గానీ మార్చవచ్చు.';

  @override
  String get startLogged => 'అంతే.';

  @override
  String get startLoggedNote =>
      'భోజనం చేసినా, స్నాక్ తిన్నా, ఏదైనా తాగినా, ప్రతిసారీ ఇలాగే చేయండి. ఏమీ నమోదు చేయకపోవడం కన్నా, అంచనాగా నమోదు చేయడం మేలు.';

  @override
  String get startOtherWay => 'మరో పద్ధతి ప్రయత్నించండి';

  @override
  String get takePhoto => 'ఫోటో తీయండి';

  @override
  String get liveCamera => 'కెమెరాలో ఇప్పుడు కనిపిస్తున్న దృశ్యం';

  @override
  String get lamp => 'లైట్';

  @override
  String get hintLight => 'ఇంకా వెలుతురు కావాలి';

  @override
  String get hintTilt =>
      'ఫోన్‌ను కొంచెం ఏటవాలుగా పట్టుకోండి, ఆహారం ఎత్తు కనిపిస్తుంది';

  @override
  String get hintAbove => 'ఇంకొంచెం పైనుండి తీయండి';

  @override
  String get noteAsk => 'ఇంకేమైనా చెప్పాలా?';

  @override
  String get noteHomeMade => 'ఇంట్లో చేసింది';

  @override
  String get noteRestaurant => 'హోటల్ ఆహారం';

  @override
  String get noteLittleOil => 'తక్కువ నూనె';

  @override
  String get noteNoSugar => 'చక్కెర లేదు';

  @override
  String get noteWrite => 'రాయండి';

  @override
  String get phoneCamera => 'ఫోన్ కెమెరా యాప్ వాడండి';

  @override
  String get typeInstead => 'టైప్ చేయండి';

  @override
  String get sameAsYesterday => 'నిన్న తిన్నదే';
}
