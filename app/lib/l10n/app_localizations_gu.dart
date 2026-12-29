// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Gujarati (`gu`).
class AppLocalizationsGu extends AppLocalizations {
  AppLocalizationsGu([String locale = 'gu']) : super(locale);

  @override
  String get today => 'આજે';

  @override
  String get yesterday => 'ગઈકાલે';

  @override
  String get diary => 'ડાયરી';

  @override
  String get trends => 'ટ્રેન્ડ';

  @override
  String get settings => 'સેટિંગ્સ';

  @override
  String get slotBreakfast => 'સવારનો નાસ્તો';

  @override
  String get slotLunch => 'બપોરનું ભોજન';

  @override
  String get slotSnack => 'સાંજનો નાસ્તો';

  @override
  String get slotDinner => 'રાતનું ભોજન';

  @override
  String kcal(String value) {
    return '$value kcal';
  }

  @override
  String get protein => 'પ્રોટીન';

  @override
  String get carbs => 'કાર્બ્સ';

  @override
  String get fatName => 'ચરબી';

  @override
  String get fiber => 'ફાઇબર';

  @override
  String get energy => 'ઊર્જા';

  @override
  String unitPiece(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'નંગ',
      one: 'નંગ',
    );
    return '$_temp0';
  }

  @override
  String unitKatori(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'વાટકી',
      one: 'વાટકી',
    );
    return '$_temp0';
  }

  @override
  String unitBowl(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'બાઉલ',
      one: 'બાઉલ',
    );
    return '$_temp0';
  }

  @override
  String unitCup(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'કપ',
      one: 'કપ',
    );
    return '$_temp0';
  }

  @override
  String unitGlass(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'ગ્લાસ',
      one: 'ગ્લાસ',
    );
    return '$_temp0';
  }

  @override
  String unitPlate(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'પ્લેટ',
      one: 'પ્લેટ',
    );
    return '$_temp0';
  }

  @override
  String unitLadle(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'કડછી',
      one: 'કડછી',
    );
    return '$_temp0';
  }

  @override
  String get unitTablespoon => 'મોટી ચમચી';

  @override
  String get unitTeaspoon => 'નાની ચમચી';

  @override
  String unitSlice(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'સ્લાઇસ',
      one: 'સ્લાઇસ',
    );
    return '$_temp0';
  }

  @override
  String unitServing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'સર્વિંગ',
      one: 'સર્વિંગ',
    );
    return '$_temp0';
  }

  @override
  String get fatNone => 'બિલકુલ નહીં';

  @override
  String get fatLittle => 'થોડું';

  @override
  String get fatNormal => 'રોજ જેટલું';

  @override
  String get fatLots => 'ઘણું';

  @override
  String get fatQuestion => 'તેલ, ઘી કે માખણ કેટલું હતું?';

  @override
  String get sourceUsda => 'USDA';

  @override
  String get sourceUk => 'યુકેનો ખોરાક ડેટા';

  @override
  String get sourceRecipe => 'અમારી રેસિપી, અંદાજ';

  @override
  String get sourceOff => 'Open Food Facts';

  @override
  String get sourceUser => 'તમારો ખોરાક';

  @override
  String get sourceAi => 'AI નો અંદાજ';

  @override
  String get cancel => 'રદ કરો';

  @override
  String get save => 'સાચવો';

  @override
  String get done => 'થઈ ગયું';

  @override
  String get undo => 'પાછું લો';

  @override
  String get delete => 'ડિલીટ કરો';

  @override
  String get remove => 'કાઢી નાખો';

  @override
  String get add => 'ઉમેરો';

  @override
  String get search => 'શોધો';

  @override
  String get clear => 'સાફ કરો';

  @override
  String get tryAgain => 'ફરી પ્રયાસ કરો';

  @override
  String mealsLogged(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ભોજન નોંધ્યાં',
      one: 'ભોજન નોંધ્યું',
    );
    return '$_temp0';
  }

  @override
  String get setGoal => 'રોજનું લક્ષ્ય સેટ કરો';

  @override
  String copyPreviousDay(int count, String day) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$day ખાધેલાં $count ભોજન કૉપી કરો',
      one: '$day ખાધેલું $count ભોજન કૉપી કરો',
    );
    return '$_temp0';
  }

  @override
  String copied(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ભોજન કૉપી થયાં',
      one: '$count ભોજન કૉપી થયું',
    );
    return '$_temp0';
  }

  @override
  String get logSpeak => 'બોલો કે લખો';

  @override
  String get logPhoto => 'ફોટો';

  @override
  String get logSearch => 'શોધો';

  @override
  String added(String food) {
    return 'ઉમેર્યું: $food';
  }

  @override
  String get amount => 'માત્રા';

  @override
  String amountInvalid(String least, String most) {
    return '$least થી $most વચ્ચેની માત્રા લખો.';
  }

  @override
  String get addFavourite => 'મનપસંદમાં ઉમેરો';

  @override
  String get removeFavourite => 'મનપસંદમાંથી કાઢી નાખો';

  @override
  String get searchHint => 'ખોરાક શોધો';

  @override
  String get favourites => 'મનપસંદ';

  @override
  String get recent => 'તાજેતરના';

  @override
  String get searchFailed => 'શોધ થઈ શકી નહીં.';

  @override
  String noResults(String query) {
    return '“$query” માટે કંઈ મળ્યું નહીં';
  }

  @override
  String get addOwnFood => 'તમારો પોતાનો ખોરાક ઉમેરો';

  @override
  String get editFood => 'ખોરાકમાં ફેરફાર કરો';

  @override
  String get notANumber => 'આંકડો લખો.';

  @override
  String get valuesImplausible =>
      'આનું કુલ વજન ખોરાકના પોતાના વજન કરતાં વધારે છે. આંકડા તપાસો.';

  @override
  String get aiEstimateNote =>
      'આ આંકડા AI નો અંદાજ છે, ખોરાકના ડેટાબેઝમાંથી નથી. સાચવતા પહેલાં તપાસી લો.';

  @override
  String get foodName => 'ખોરાકનું નામ';

  @override
  String get usualMeasure => 'સામાન્ય માપ';

  @override
  String get speakTitle => 'બોલો કે લખો';

  @override
  String get speakHint => '2 ઇડલી, સાંભાર અને ખાંડવાળી ફિલ્ટર કૉફી';

  @override
  String get listeningStops => 'Listening. It stops when you are quiet.';

  @override
  String transcribing(String provider) {
    return '$provider તમારી વાતને લખાણમાં ફેરવી રહ્યું છે';
  }

  @override
  String analysing(String provider) {
    return '$provider ખોરાક ઓળખી રહ્યું છે';
  }

  @override
  String get matching => 'ખોરાક શોધી રહ્યાં છીએ';

  @override
  String get speakNeedsProvider => 'AI પ્રોવાઇડર જરૂરી છે. પસંદ કરવા ટેપ કરો.';

  @override
  String get micDenied =>
      'CaloLens ને માઇક્રોફોન વાપરવાની પરવાનગી નથી. ફોનના સેટિંગ્સમાં પરવાનગી આપો, અથવા તમારું ભોજન લખો.';

  @override
  String get micFailed => 'ફરી પ્રયાસ કરો, અથવા તમારું ભોજન લખો.';

  @override
  String get noFoodInText =>
      'એમાં કોઈ ખોરાક મળ્યો નહીં. વાનગીઓનાં નામ લખી જુઓ, જેમ કે “2 ઇડલી અને સાંભાર”.';

  @override
  String get workOffline => 'આ ફોન પર જ ઓળખો';

  @override
  String get findFoods => 'ખોરાક શોધો';

  @override
  String get staysOnPhone => 'આ ફોન પર જ ઓળખાયું. કંઈ મોકલાતું નથી.';

  @override
  String textGoesTo(String provider) {
    return 'તમારા શબ્દો તમારી કી વડે $provider પાસે જાય છે.';
  }

  @override
  String get openAiSettings => 'AI સેટિંગ્સ ખોલો';

  @override
  String get photoTitle => 'ભોજનનો ફોટો';

  @override
  String get photoTips => 'સહેજ ઉપરથી, સારા અજવાળામાં.';

  @override
  String get camera => 'કેમેરા';

  @override
  String get gallery => 'ગેલેરી';

  @override
  String get noteOptional => 'નોંધ (મરજિયાત)';

  @override
  String get noteHint => 'ઘીમાં બનાવેલું, અડધું ખાધું';

  @override
  String get cameraFailed => 'ફરી પ્રયાસ કરો, અથવા ગેલેરીમાંથી ફોટો પસંદ કરો.';

  @override
  String get photoUnreadable => 'આ ફાઇલ એપ વાંચી શકે એવો ફોટો નથી.';

  @override
  String get noFoodInPhoto => 'બીજો ફોટો અજમાવો, અથવા ખોરાક શોધો.';

  @override
  String photoGoesTo(String provider) {
    return 'ફોટો તમારી કી વડે $provider પાસે જાય છે, એના લોકેશન વિના.';
  }

  @override
  String get mealPhoto => 'તમારા ભોજનનો ફોટો';

  @override
  String get reviewTitle => 'તમારું ભોજન તપાસો';

  @override
  String get editMeal => 'ભોજનમાં ફેરફાર કરો';

  @override
  String pleaseCheck(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count તપાસવાના',
      one: 'તપાસી લો',
    );
    return '$_temp0';
  }

  @override
  String get decisionsFailed =>
      'AI અધવચ્ચે અટકી ગયું, એટલે દરેક ખોરાક તપાસી લો.';

  @override
  String youSaid(String text) {
    return '“$text”';
  }

  @override
  String get workedOutHere => 'આ ફોન પર જ ગણ્યું';

  @override
  String sentTo(String provider) {
    return 'તમારી કી વડે $provider પાસે મોકલ્યું';
  }

  @override
  String get addFood => 'ખોરાક ઉમેરો';

  @override
  String get photoLimits =>
      'ફોટામાં છુપાયેલું તેલ કે નીચે રહેલો ખોરાક દેખાતો નથી, એટલે માત્રા અંદાજિત છે.';

  @override
  String removed(String food) {
    return 'કાઢી નાખ્યું: $food';
  }

  @override
  String get mealDeleted => 'ભોજન ડિલીટ થયું';

  @override
  String get mealNotDeleted => 'ભોજન ડિલીટ થયું નહીં. ફરી પ્રયાસ કરો.';

  @override
  String get changeFood => 'ખોરાક બદલો';

  @override
  String heardAs(String name) {
    return '“$name” પરથી';
  }

  @override
  String askFood(String name) {
    return 'આમાંથી “$name” કયું છે?';
  }

  @override
  String get somethingElse => 'બીજું કંઈક';

  @override
  String get askAmount => 'કેટલું હતું?';

  @override
  String get askHidden => 'થોડું છુપાયેલું હોઈ શકે. કેટલું હતું?';

  @override
  String noMatch(String name) {
    return '“$name” માટે કંઈ મળ્યું નહીં';
  }

  @override
  String chooseFirst(String name) {
    return '“$name” માટે ખોરાક પસંદ કરો અથવા એને કાઢી નાખો.';
  }

  @override
  String askForEstimate(String provider) {
    return '$provider પાસે અંદાજ માગો';
  }

  @override
  String rangeAndMacros(String low, String high, String protein) {
    return 'કદાચ $low થી $high, $protein g પ્રોટીન સાથે';
  }

  @override
  String get saveMeal => 'ભોજન સાચવો';

  @override
  String get mealMissing => 'આ ભોજન હવે તમારી ડાયરીમાં નથી.';

  @override
  String get savedTitle => 'ભોજન સાચવ્યું';

  @override
  String get writingSummary => 'સારાંશ લખાઈ રહ્યો છે';

  @override
  String writtenBy(String provider) {
    return 'તમે કન્ફર્મ કરેલા આંકડા પરથી $provider દ્વારા લખાયેલું';
  }

  @override
  String get readAloud => 'વાંચી સંભળાવો';

  @override
  String get preparingVoice => 'ઑડિયો તૈયાર થઈ રહ્યો છે';

  @override
  String summaryPlain(String foods) {
    return 'તમે નોંધ્યું: $foods.';
  }

  @override
  String summaryTemplate(
    String foods,
    String kcal,
    String protein,
    String carbs,
    String fat,
  ) {
    return '$foods: $kcal kcal, જેમાં $protein g પ્રોટીન, $carbs g કાર્બ્સ અને $fat g ચરબી.';
  }

  @override
  String get lookUp => 'શોધો';

  @override
  String get barcodeInvalid => 'ખોરાકના બારકોડમાં 8 થી 14 આંકડા હોય છે.';

  @override
  String get barcodeOffline =>
      'તમારું ઇન્ટરનેટ કનેક્શન તપાસો. પહેલાં સ્કેન કરેલી પ્રોડક્ટ ઇન્ટરનેટ વિના પણ ચાલે છે.';

  @override
  String get barcodeUnavailable =>
      'Open Food Facts તરફથી જવાબ મળતો નથી. થોડી વાર પછી ફરી પ્રયાસ કરો.';

  @override
  String get barcodeOff =>
      'આ પ્રોડક્ટ તમારા ફોનમાં સાચવેલી નથી. એને શોધવા માટે ફક્ત બારકોડ નંબર Open Food Facts ને મોકલાય છે.';

  @override
  String lastDays(int count) {
    return '$count દિવસ';
  }

  @override
  String get trendsEmpty => 'આ પેજ ભરવા માટે થોડાં ભોજન નોંધો.';

  @override
  String get weight => 'વજન';

  @override
  String weightInvalid(String least, String most) {
    return '$least થી $most વચ્ચેનું વજન લખો.';
  }

  @override
  String get goalTitle => 'રોજનું લક્ષ્ય';

  @override
  String get goalCalculate => 'ગણી આપો';

  @override
  String get goalOwn => 'મારો આંકડો';

  @override
  String get dailyEnergy => 'મારું લક્ષ્ય';

  @override
  String get age => 'ઉંમર';

  @override
  String get height => 'ઊંચાઈ';

  @override
  String get sex => 'લિંગ';

  @override
  String get sexHelp =>
      'ફક્ત ફોર્મ્યુલા માટે. જવાબ ન આપો તો એ વચ્ચેનો આંકડો વાપરે છે.';

  @override
  String get female => 'સ્ત્રી';

  @override
  String get male => 'પુરુષ';

  @override
  String get preferNotToSay => 'જવાબ નથી આપવો';

  @override
  String get activity => 'મારું હલનચલન';

  @override
  String get activitySedentary => 'મોટે ભાગે બેઠાડું';

  @override
  String get pace => 'મારે શું કરવું છે';

  @override
  String get goalAdultsOnly =>
      'આ ગણતરી પુખ્ત વયના લોકો માટે બનાવી છે. તમારી ઉંમર 18 વર્ષથી ઓછી હોય, તો કૃપા કરીને ડૉક્ટર કે ડાયેટિશિયનને પૂછો.';

  @override
  String perDay(String kcal) {
    return 'રોજ $kcal kcal';
  }

  @override
  String maintenance(String kcal) {
    return 'તમે કદાચ રોજ લગભગ $kcal kcal વાપરો છો.';
  }

  @override
  String warnFloor(String kcal) {
    return 'એપ $kcal kcal થી નીચેનું લક્ષ્ય સેટ કરતી નથી. આનાથી ઓછું ખાવાનું આયોજન ડૉક્ટર સાથે મળીને કરવું જોઈએ.';
  }

  @override
  String get warnDeficit =>
      'તમે કદાચ જેટલી કેલરી વાપરો છો એના કરતાં આ ઘણી ઓછી છે. ધીમી ગતિ જાળવી રાખવી વધુ સહેલી છે.';

  @override
  String get warnUnderweight =>
      'તમારી ઊંચાઈ પ્રમાણે તમારું વજન પહેલેથી જ ઓછું છે. વજન હજી વધુ ઘટાડતા પહેલાં કૃપા કરીને ડૉક્ટર સાથે વાત કરો.';

  @override
  String get notMedical =>
      'CaloLens અંદાજ આપે છે, તબીબી સલાહ નહીં. તમે ગર્ભવતી હો, બીમાર હો અથવા તમને ક્યારેય ખાવા સંબંધી બીમારી (ઈટિંગ ડિસઓર્ડર) થઈ હોય, તો કૃપા કરીને પહેલાં નિષ્ણાતને પૂછો.';

  @override
  String get saveGoal => 'લક્ષ્ય સાચવો';

  @override
  String get inUse => 'વપરાશમાં';

  @override
  String get offlineNow => 'ફક્ત આ ફોન';

  @override
  String agreeAgain(String provider) {
    return 'તમે ફરી એક વાર સંમત થાઓ ત્યાં સુધી $provider રાહ જુએ છે';
  }

  @override
  String get customServer => 'તમારું પોતાનું સર્વર';

  @override
  String get sarvamNote => 'બધું જ, ભારતીય ભાષાઓ માટે બનેલું';

  @override
  String get openaiNote => 'ફોટા અને બોલેલું, વાંચી સંભળાવવાનું નહીં';

  @override
  String get anthropicNote => 'ફોટા અને લખાણ, બોલેલું નહીં';

  @override
  String get customNote => 'OpenAI સાથે કમ્પેટિબલ કોઈપણ એડ્રેસ';

  @override
  String get sarvamData =>
      'ફોટા માટે Sarvam દ્વારા હોસ્ટ કરેલાં ઓપન મોડેલ વપરાય છે. ટ્રેનિંગ વિશે Sarvam ના દસ્તાવેજો એકબીજા સાથે મેળ ખાતા નથી. એની પ્રાઇવસી પૉલિસી કહે છે કે તમે ના ન પાડો ત્યાં સુધી કન્ટેન્ટ વપરાય છે. એનું લાઇસન્સ કહે છે કે તમે હા ન પાડો ત્યાં સુધી એ વપરાતું નથી. તમારા Sarvam એકાઉન્ટમાં આ સેટિંગ તપાસો.';

  @override
  String get openaiData =>
      'તમારો ડેટા કેટલો સમય રખાય અને કેવી રીતે વપરાય, એ OpenAI ના પોતાના નિયમો નક્કી કરે છે. સંમત થતા પહેલાં એની પ્રાઇવસી પૉલિસી વાંચો.';

  @override
  String get anthropicData =>
      'તમારો ડેટા કેટલો સમય રખાય અને કેવી રીતે વપરાય, એ Anthropic ના પોતાના નિયમો નક્કી કરે છે. ડિફોલ્ટ મોડેલ માટે ડેટા 30 દિવસ રાખવો જરૂરી છે. સંમત થતા પહેલાં એની પ્રાઇવસી પૉલિસી વાંચો.';

  @override
  String get customData =>
      'જે કોઈ આ સર્વર ચલાવે છે, એ તમે મોકલેલું વાંચી શકે છે. તમને ભરોસો હોય એવું જ સર્વર વાપરો.';

  @override
  String get sendsPhoto =>
      'તમે તપાસવા માટે પસંદ કરેલા ભોજનના ફોટા, નાના કરેલા અને લોકેશન વિના';

  @override
  String get sendsVoice =>
      'અવાજનાં રેકોર્ડિંગ, જે આ ફોન મોકલ્યા પછી તરત જ ડિલીટ કરે છે';

  @override
  String get sendsNumbers =>
      'તમે જે લખો એ અને તમે સૌથી વધુ ખાઓ છો એ ખોરાક. સારાંશ માટે: સાચવેલું ભોજન, દિવસનો સરવાળો અને તમારું લક્ષ્ય';

  @override
  String get neverSends => 'તમારું વજન કે બીજા દિવસોનાં ભોજન ક્યારેય નહીં';

  @override
  String get getKey => 'કી મેળવો';

  @override
  String get readPrivacyPolicy => 'પ્રાઇવસી પૉલિસી';

  @override
  String get serverAddress => 'સર્વરનું એડ્રેસ';

  @override
  String get apiKey => 'API કી';

  @override
  String get apiKeyOptional => 'API કી, જો હોય તો';

  @override
  String get keySaved => 'કી સાચવેલી છે. એ જ રાખવી હોય તો ખાલી છોડો.';

  @override
  String get keyStored =>
      'ફક્ત આ ફોનના સુરક્ષિત સ્ટોરેજમાં રહે છે. વપરાશના પૈસા તમારો પ્રોવાઇડર તમારી પાસેથી લે છે.';

  @override
  String get jobPhoto => 'ફોટા';

  @override
  String get jobText => 'શબ્દો';

  @override
  String get jobPhotoDecision => 'ફોટા પરથી પસંદગી';

  @override
  String get jobTextDecision => 'શબ્દો પરથી પસંદગી';

  @override
  String get jobSummary => 'સારાંશ';

  @override
  String get jobSpeech => 'અવાજથી લખાણ';

  @override
  String get jobVoice => 'મોટેથી વાંચન';

  @override
  String get adultConfirm => 'મારી ઉંમર 18 વર્ષ કે તેથી વધુ છે';

  @override
  String consent(String provider) {
    return 'આ ડેટા $provider પાસે મોકલવા માટે હું સંમત છું';
  }

  @override
  String get httpsNeeded => 'https:// થી શરૂ થતું એડ્રેસ લખો';

  @override
  String get modelNeeded => 'આ સર્વરે કોઈ યાદી આપી નથી. મોડેલનું નામ લખો.';

  @override
  String get keyNeeded => 'તમારી API કી લખો.';

  @override
  String get checkingKey => 'કી તપાસી રહ્યાં છીએ';

  @override
  String get checkAndUse => 'કી તપાસો અને વાપરો';

  @override
  String providerReady(String provider) {
    return '$provider તૈયાર છે';
  }

  @override
  String get keyRemoved => 'આ ફોનમાંથી કી કાઢી નાખી';

  @override
  String get removeKey => 'કી અને સંમતિ કાઢી નાખો';

  @override
  String errorAuth(String provider) {
    return '$provider તરફથી કી સ્વીકારાઈ નહીં. કી પૂરી છે અને હજી ચાલુ છે કે નહીં એ તપાસો.';
  }

  @override
  String errorPayment(String provider) {
    return 'તમારા $provider એકાઉન્ટમાં ક્રેડિટ પૂરી થઈ ગઈ છે.';
  }

  @override
  String errorRateLimited(String provider) {
    return 'તમારા એકાઉન્ટમાંથી $provider પાસે વધુ પડતી રિક્વેસ્ટ આવી રહી છે. એક મિનિટ રાહ જોઈને ફરી પ્રયાસ કરો.';
  }

  @override
  String errorModel(String provider) {
    return 'એપમાં સેટ કરેલું મોડેલ $provider ઓળખતું નથી. બીજું પસંદ કરો.';
  }

  @override
  String errorRefused(String provider) {
    return '$provider જવાબ આપવાની ના પાડે છે. બીજી રીતે પ્રયાસ કરો.';
  }

  @override
  String get errorTooLarge => 'આ મોકલવા માટે બહુ મોટું છે. નાનો ફોટો અજમાવો.';

  @override
  String errorNetwork(String provider) {
    return '$provider સુધી પહોંચી શકાયું નહીં. તમારું ઇન્ટરનેટ કનેક્શન તપાસો.';
  }

  @override
  String errorTimeout(String provider) {
    return '$provider તરફથી જવાબ આવવામાં બહુ વાર લાગી. ફરી પ્રયાસ કરો.';
  }

  @override
  String get errorNoSpeech =>
      'ફોન નજીક રાખીને ફરી પ્રયાસ કરો, અથવા તમારું ભોજન લખો.';

  @override
  String errorBadResponse(String provider) {
    return '$provider તરફથી મળેલો જવાબ એપ વાપરી શકી નહીં. ફરી પ્રયાસ કરો.';
  }

  @override
  String errorServer(String provider) {
    return '$provider માં અત્યારે કોઈ સમસ્યા છે. થોડી વાર પછી ફરી પ્રયાસ કરો.';
  }

  @override
  String get errorNotFood => 'AI આ ખોરાકને ઓળખતું નથી. એને જાતે ઉમેરો.';

  @override
  String get errorCancelled => 'અટકાવ્યું.';

  @override
  String get backupTitle => 'બેકઅપ';

  @override
  String get backupIntro => 'સાચવી રાખવા કે નવા ફોનમાં લઈ જવા માટે એક ફાઇલ.';

  @override
  String get passphrase => 'પાસવર્ડ';

  @override
  String get passphraseAgain => 'ફરી એ જ પાસવર્ડ';

  @override
  String passphraseShort(int count) {
    return 'ઓછામાં ઓછા $count અક્ષર વાપરો.';
  }

  @override
  String get passphraseMismatch => 'બંને પાસવર્ડ અલગ છે.';

  @override
  String get passphraseNeeded => 'બેકઅપનો પાસવર્ડ લખો.';

  @override
  String get passphraseWarning =>
      'ખોવાયેલો પાસવર્ડ કોઈ પાછો મેળવી શકતું નથી. એને કોઈ સુરક્ષિત જગ્યાએ લખી રાખો.';

  @override
  String get showPassphrase => 'પાસવર્ડ બતાવો';

  @override
  String get hidePassphrase => 'પાસવર્ડ છુપાવો';

  @override
  String get createBackup => 'ફાઇલ સાચવો';

  @override
  String get restoreBackup => 'રિસ્ટોર કરો';

  @override
  String get backupNotABackup =>
      'આ CaloLens નું બેકઅપ નથી. બીજી ફાઇલ પસંદ કરો.';

  @override
  String get backupTooNew =>
      'આ બેકઅપ વધુ નવા વર્ઝનનું છે. પહેલાં CaloLens અપડેટ કરો.';

  @override
  String get backupWrongPassphrase =>
      'પાસવર્ડ ખોટો છે, અથવા ફાઇલમાં ફેરફાર થયો છે.';

  @override
  String get backupDamaged => 'બેકઅપ બગડેલું છે. કંઈ બદલાયું નથી.';

  @override
  String get summaries => 'સારાંશ';

  @override
  String get aiSummaries => 'AI સારાંશ';

  @override
  String get aiSummariesNote =>
      'તમે કન્ફર્મ કરેલા આંકડા પરથી તમારા AI પ્રોવાઇડર દ્વારા લખાયેલા';

  @override
  String get summaryLanguage => 'સારાંશની ભાષા';

  @override
  String get foodISeeMost => 'હું સૌથી વધુ શું ખાઉં છું';

  @override
  String get southIndian => 'દક્ષિણ ભારતીય';

  @override
  String get northIndian => 'ઉત્તર ભારતીય';

  @override
  String get privacyAndNumbers => 'પ્રાઇવસી અને આંકડા';

  @override
  String get hideNumbers => 'આંકડા છુપાવો';

  @override
  String get hideNumbersNote => 'કેલરી જોયા વિના તમે જે ખાઓ એ નોંધો';

  @override
  String get keepPhotos => 'ભોજનના ફોટા રાખો';

  @override
  String get keepPhotosNote => 'ફક્ત આ ફોન પર. તમે દરેક ફોટો ડિલીટ કરી શકો છો.';

  @override
  String get barcodeLookup => 'પેકેટવાળા ખોરાક ઑનલાઇન શોધો';

  @override
  String get barcodeLookupNote =>
      'બારકોડ નંબર, અથવા તમે શોધો એ શબ્દ, Open Food Facts ને મોકલાય છે';

  @override
  String get dataTitle => 'ડેટા';

  @override
  String get aiActivity => 'AI ને શું મોકલ્યું';

  @override
  String get privacyIntro =>
      'આ યાદી તમારા ફોન પર જ રહે છે. ફોટા અને રેકોર્ડિંગ એમાં રખાતાં નથી.';

  @override
  String get nothingSent => 'યાદી ખાલી છે.';

  @override
  String requests(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count રિક્વેસ્ટ',
      one: '$count રિક્વેસ્ટ',
    );
    return '$_temp0';
  }

  @override
  String get latestRequests => 'છેલ્લી રિક્વેસ્ટ';

  @override
  String get failed => 'નિષ્ફળ';

  @override
  String get kindPhoto => 'ભોજનનો ફોટો';

  @override
  String get kindText => 'લખેલા કે બોલેલા શબ્દો';

  @override
  String get kindDecide => 'ભોજન વિશેના પ્રશ્નો';

  @override
  String get kindSummary => 'સારાંશ માટે ભોજનના આંકડા';

  @override
  String get kindSpeech => 'અવાજનું રેકોર્ડિંગ';

  @override
  String get kindVoice => 'વાંચી સંભળાવવા માટે સારાંશનું લખાણ';

  @override
  String get kindEstimate => 'ખોરાકનું નામ';

  @override
  String get deleteHistory => 'આ હિસ્ટ્રી ડિલીટ કરો';

  @override
  String get deleteHistoryBody =>
      'હિસ્ટ્રી ડિલીટ કરવાથી, પ્રોવાઇડરે પોતાની પાસે જે રાખ્યું હોય એ ડિલીટ થતું નથી.';

  @override
  String get sourcesTitle => 'ડેટા અને લાઇસન્સ';

  @override
  String get usdaBody =>
      'ઘણા સાદા ખોરાકનો ડેટા અમેરિકાના કૃષિ વિભાગ (USDA) પાસેથી આવે છે. આ ડેટા પબ્લિક ડોમેનમાં છે (CC0). USDA આ એપનું સમર્થન કરતું નથી.';

  @override
  String get recipesTitle => 'CaloLens ની રેસિપી';

  @override
  String get recipesBody =>
      'ભારતીય વાનગીઓની ગણતરી અમારી પોતાની રેસિપી અને USDA તથા યુકેના ડેટાની સામગ્રી પરથી થઈ છે. આ પહેલા ડ્રાફ્ટ છે, જેને હજી કોઈએ વજન કરીને તપાસ્યા નથી. તમારી રસોઈ ઘણી અલગ હોઈ શકે, સૌથી વધુ તેલમાં.';

  @override
  String get offBody =>
      'પેકેટવાળા ખોરાકનો ડેટા Open Food Facts અને એના સ્વયંસેવકો પાસેથી Open Database License (ODbL) હેઠળ આવે છે. એને બીજા ખોરાકથી અલગ રખાય છે.';

  @override
  String get rangesTitle => 'કેલરીની રેન્જ વિશે';

  @override
  String get rangesBody =>
      'ભોજન તપાસતી વખતે તમને દેખાતી રેન્જ એક ધારણા છે, માપેલી ભૂલ નથી: વજન કરેલા ખોરાક માટે લગભગ 10%, ઘરનાં માપ માટે 20%, લખેલી કે બોલેલી માત્રા માટે 25% અને ફોટા માટે 35%.';

  @override
  String databaseVersion(String version) {
    return 'ખોરાકનો ડેટાબેઝ $version';
  }

  @override
  String get softwareLicences => 'સોફ્ટવેર લાઇસન્સ';

  @override
  String get legalese => 'AGPL-3.0 લાઇસન્સ હેઠળ મુક્ત સોફ્ટવેર.';

  @override
  String get welcomeBody =>
      'ભારતીય અને બીજાં ભોજનની કેલરી, આ ફોન પર એન્ક્રિપ્ટ કરેલી. કોઈ એકાઉન્ટ નહીં, CaloLens નું કોઈ સર્વર નહીં.';

  @override
  String get quickMatch => 'ઝડપી ઓળખ';

  @override
  String get quickMatchBody =>
      'AI પ્રોવાઇડર વિના અને ઇન્ટરનેટ વિના, આ ફોન પર જ ફોટા પરથી વાનગીઓ સૂચવે છે. સાચી વાનગી અને માત્રા તમે પસંદ કરો છો.';

  @override
  String get quickMatchAskBody =>
      'આ ફાઇલ Hugging Face પરથી આવે છે અને તમારા ફોનમાં એટલી જ જગ્યા રોકે છે. તમારો ડેટા મર્યાદિત હોય તો Wi-Fi વાપરો.';

  @override
  String get quickMatchFailed =>
      'ડાઉનલોડ અટકી ગયું. તમારું ઇન્ટરનેટ કનેક્શન તપાસો, પછી જ્યાંથી અટક્યું ત્યાંથી આગળ વધારો.';

  @override
  String quickMatchRemove(int mb) {
    return 'કાઢી નાખો ($mb MB)';
  }

  @override
  String get quickMatchUse => 'આ ફોન પર સૂચવો';

  @override
  String get quickMatchPick => 'આમાંથી કઈ વાનગી છે?';

  @override
  String get quickMatchBroken =>
      'આ ફોન પર ઝડપી ઓળખ ચાલી નહીં. એને બદલે ખોરાક શોધો.';

  @override
  String get textSource =>
      'પોષણ કોષ્ટકો PaddlePaddle ના PP-OCRv6 વડે વંચાય છે, Apache 2.0 લાઇસન્સ હેઠળ. CaloLens દ્વારા એને ફોન માટે રૂપાંતરિત કરાયું છે.';

  @override
  String get quickMatchSource =>
      'ફોટા પરથી સૂચનો Google ના SigLIP 2 વડે મળે છે, જેને litert-community દ્વારા ફોન માટે રૂપાંતરિત કરાયું છે, Apache 2.0 લાઇસન્સ હેઠળ.';

  @override
  String downloaded(int percent, int mb) {
    return '$mb MB માંથી $percent%';
  }

  @override
  String get startFailedTitle => 'તમારી ડાયરી ખૂલી નહીં';

  @override
  String get startFailed =>
      'એપનો ડેટા ખોલતી વખતે કંઈક ખોટું થયું. તમારી ડાયરીમાં કોઈ ફેરફાર થયો નથી.';

  @override
  String get startKeyLost =>
      'તમારી ડાયરી ખોલતી ચાવી મળતી નથી અથવા બંધ બેસતી નથી. ક્યારેક ફોન રીસ્ટાર્ટ કરવાથી ફેર પડે છે. તમારી ડાયરીની ફાઇલમાં કોઈ ફેરફાર થયો નથી.';

  @override
  String get startOver => 'નવી ડાયરી શરૂ કરો';

  @override
  String get startOverTitle => 'નવી ડાયરી શરૂ કરવી છે?';

  @override
  String get startOverBody =>
      'જૂની ડાયરી બાજુ પર મુકાય છે, ડિલીટ થતી નથી, પણ એપ હવે એને વાંચી શકતી નથી. તમારી પાસે બેકઅપ ફાઇલ હોય, તો તમે એને નવી ડાયરીમાં રિસ્ટોર કરી શકો છો.';

  @override
  String get addAgain => 'ફરી ઉમેરો';

  @override
  String addedMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ખોરાક ઉમેર્યા',
      one: '$count ખોરાક ઉમેર્યો',
    );
    return '$_temp0';
  }

  @override
  String addTo(String slot) {
    return 'આમાં ઉમેરો: $slot';
  }

  @override
  String chosen(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ખોરાક',
      one: '$count ખોરાક',
    );
    return '$_temp0';
  }

  @override
  String lessOf(String food) {
    return '$food ઘટાડો';
  }

  @override
  String moreOf(String food) {
    return '$food વધારો';
  }

  @override
  String quickAdd(String food) {
    return '$food ઉમેરો';
  }

  @override
  String quickRemove(String food) {
    return '$food કાઢો';
  }

  @override
  String get chooseDay => 'દિવસ પસંદ કરો';

  @override
  String dayLogged(String day) {
    return '$day, કંઈક નોંધેલું છે';
  }

  @override
  String get setGoalNote => 'દરેક દિવસ લક્ષ્યની સામે કેવો રહ્યો એ જુઓ';

  @override
  String get tryExample => 'આમાંથી એક અજમાવો';

  @override
  String get example1 => '2 ઇડલી અને સાંભાર';

  @override
  String get example2 => 'દાળ અને 2 રોટલી';

  @override
  String get example3 => '1 પ્લેટ ચિકન બિરયાની';

  @override
  String get log => 'નોંધો';

  @override
  String ofGrams(String grams) {
    return 'લક્ષ્ય $grams g';
  }

  @override
  String get eatenToday => 'kcal આજે ખાધી';

  @override
  String get eatenThen => 'kcal ખાધી';

  @override
  String kcalLeft(String kcal) {
    return '$kcal kcal બાકી';
  }

  @override
  String kcalOver(String kcal) {
    return '$kcal kcal વધારે';
  }

  @override
  String goalOf(String kcal) {
    return 'લક્ષ્ય $kcal';
  }

  @override
  String get offlineChoice => 'ફક્ત આ ફોન';

  @override
  String get offlineChoiceNote => 'કંઈ મોકલાતું નથી. લખો, શોધો કે સ્કેન કરો';

  @override
  String get aiOff => 'AI બંધ છે';

  @override
  String nowInUse(String provider) {
    return '$provider વપરાશમાં છે';
  }

  @override
  String whatItGets(String provider) {
    return '$provider ને શું મળે છે';
  }

  @override
  String get whatServerGets => 'તમારા સર્વરને શું મળે છે';

  @override
  String get yourKey => 'તમારી કી';

  @override
  String get yourServer => 'તમારું સર્વર';

  @override
  String get paste => 'પેસ્ટ કરો';

  @override
  String get nothingToPaste =>
      'પેસ્ટ કરવા માટે કંઈ નથી. પહેલાં તમારી કી કૉપી કરો.';

  @override
  String get showKey => 'કી બતાવો';

  @override
  String get hideKey => 'કી છુપાવો';

  @override
  String get modelName => 'મોડેલનું નામ';

  @override
  String get modelNameHelp =>
      'તમારા સર્વરની યાદીમાંથી પસંદ કરવા માટે ખાલી છોડો';

  @override
  String get checkAndSave => 'તપાસો અને સાચવો';

  @override
  String get tickBoth => 'આગળ વધવા બંને ખાનાં ટિક કરો';

  @override
  String get startDiary => 'મારી ડાયરી શરૂ કરો';

  @override
  String get quickMatchOffer => 'ફોટા પરથી વાનગીઓ, ઇન્ટરનેટ વિના';

  @override
  String get quickMatchOn => 'તૈયાર, ઇન્ટરનેટ વિના ચાલે છે';

  @override
  String get quickMatchStopped => 'અધૂરું છે';

  @override
  String downloadSize(int mb) {
    return '$mb MB ડાઉનલોડ કરો';
  }

  @override
  String get continueDownload => 'ડાઉનલોડ આગળ વધારો';

  @override
  String get quickMatchRemoveTitle => 'ઝડપી ઓળખ કાઢી નાખવી છે?';

  @override
  String quickMatchRemoveBody(int mb) {
    return 'એને ફરી વાપરવા માટે તમારે $mb MB ફરી ડાઉનલોડ કરવા પડશે.';
  }

  @override
  String get whatDidYouEat => 'તમે શું ખાધું?';

  @override
  String get typeHint => 'અથવા લખો, જેમ કે 3 ઢોસા અને ચટણી';

  @override
  String get speakReady => 'ટેપ કરો અને બોલો';

  @override
  String get speakReadyNote => 'તમે શું ખાધું એ તમારી ભાષામાં કહો';

  @override
  String secondsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count સેકન્ડ બાકી',
      one: '$count સેકન્ડ બાકી',
    );
    return '$_temp0';
  }

  @override
  String get writingDown => 'લખી રહ્યાં છીએ';

  @override
  String get speakInstead => 'એને બદલે બોલો';

  @override
  String get speakSetUp => 'તમારું ભોજન બોલીને નોંધો';

  @override
  String get speakAgain => 'ફરી બોલો';

  @override
  String get noMicrophone => 'માઇક્રોફોન બંધ છે';

  @override
  String get photoTipTitle => 'આખી થાળી ફોટામાં આવવા દો';

  @override
  String get photoLoading => 'તૈયાર થઈ રહ્યું છે';

  @override
  String get otherPhoto => 'બીજો ફોટો પસંદ કરો';

  @override
  String get newPhoto => 'નવો ફોટો લો';

  @override
  String get photoReaders => 'તમારો ફોટો કોણ ઓળખશે?';

  @override
  String get photoAi => 'AI પ્રોવાઇડર';

  @override
  String get photoAiNote =>
      'દરેક ખોરાક અને એની માત્રા શોધે છે. તમારી પોતાની કી જરૂરી છે.';

  @override
  String get searchTheFood => 'ખોરાક શોધો';

  @override
  String get noneOfThese => 'આમાંથી એકેય નહીં? શોધો';

  @override
  String get noFoodTitle => 'કોઈ ખોરાક મળ્યો નહીં';

  @override
  String get cameraClosed => 'કેમેરા ખૂલ્યો નહીં';

  @override
  String get lookingUp => 'શોધી રહ્યાં છીએ';

  @override
  String get chooseAmount => 'માત્રા પસંદ કરો';

  @override
  String get cameraStarting => 'કેમેરા ચાલુ થઈ રહ્યો છે';

  @override
  String get scannerDenied =>
      'CaloLens ને કેમેરા વાપરવાની પરવાનગી નથી. ફોનના સેટિંગ્સમાં પરવાનગી આપો, અથવા નંબર લખો.';

  @override
  String get scannerFailed => 'ફરી પ્રયાસ કરો, અથવા નંબર લખો.';

  @override
  String get lightOn => 'લાઇટ ચાલુ કરો';

  @override
  String get lightOff => 'લાઇટ બંધ કરો';

  @override
  String get barcodeDigits => '8 થી 14 આંકડા';

  @override
  String get barcodeOffTitle => 'ઑનલાઇન શોધ બંધ છે';

  @override
  String get barcodeTurnOn => 'ચાલુ કરો અને શોધો';

  @override
  String get failedKey => 'કી કામ કરતી નથી';

  @override
  String get failedCredit => 'ક્રેડિટ પૂરી થઈ ગઈ છે';

  @override
  String get failedBusy => 'વધુ પડતી રિક્વેસ્ટ';

  @override
  String get failedModel => 'અજાણ્યું મોડેલ';

  @override
  String get failedNetwork => 'ઇન્ટરનેટ કનેક્શન નથી';

  @override
  String get failedSlow => 'બહુ વાર લાગી';

  @override
  String get failedSpeech => 'કોઈ શબ્દ સંભળાયો નહીં';

  @override
  String get failedOther => 'એ થઈ શક્યું નહીં';

  @override
  String quickMatchNote(int mb) {
    return 'AI કે ઇન્ટરનેટ વિના, આ ફોન પર જ વાનગીઓ સૂચવે છે. $mb MB.';
  }

  @override
  String get quickMatchLooking => 'આ ફોન પર શોધી રહ્યાં છીએ';

  @override
  String get kcalInMeal => 'kcal આ ભોજનમાં';

  @override
  String foodsInMeal(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ખોરાક આ ભોજનમાં',
      one: 'ખોરાક આ ભોજનમાં',
    );
    return '$_temp0';
  }

  @override
  String get foods => 'ખોરાક';

  @override
  String get mealNotSaved => 'ભોજન સાચવ્યું નથી';

  @override
  String get changesNotSaved => 'ફેરફાર સાચવ્યા નથી';

  @override
  String get saveFailed => 'ભોજન સાચવી શકાયું નહીં. ફરી પ્રયાસ કરો.';

  @override
  String fatNote(String level) {
    return 'તેલ કે ઘી: $level';
  }

  @override
  String ourGuess(String amount) {
    return 'અમારો અંદાજ: $amount';
  }

  @override
  String get otherAmount => 'બીજી માત્રા';

  @override
  String get noFoodsLeft => 'આ ભોજન ખાલી છે. સાચવવા માટે ખોરાક ઉમેરો.';

  @override
  String get searchFood => 'એને શોધો';

  @override
  String kcalFrom(String foods) {
    return 'kcal, $foods માંથી';
  }

  @override
  String leftToday(String kcal) {
    return 'આજે $kcal kcal બાકી';
  }

  @override
  String noSummary(String reason) {
    return 'આ વખતે સારાંશ નથી. $reason';
  }

  @override
  String get stopReading => 'વાંચવાનું બંધ કરો';

  @override
  String get kcalUnit => 'kcal';

  @override
  String get searchAnyLanguage => 'કોઈપણ ખોરાક, કોઈપણ ભાષા';

  @override
  String get searchAnyLanguageBody => 'શોધ ઇન્ટરનેટ વિના ચાલે છે. એક અજમાવો:';

  @override
  String get tryEnglish => 'idli';

  @override
  String get tryMalayalam => 'ചോറ്';

  @override
  String get tryHindi => 'दाल';

  @override
  String get noResultsBody =>
      'ઓછા અક્ષર કે બીજી જોડણી અજમાવો. અથવા એક વાર ઉમેરી દો, પછી એ આવતી વખતે અહીં મળશે.';

  @override
  String get dishesNote =>
      'વાનગીઓ અમારી પોતાની રેસિપી પરથી છે, જે હજી ડ્રાફ્ટ છે. સાદા ખોરાક USDA અને યુકે પાસેથી આવે છે.';

  @override
  String get tagYours => 'તમારો';

  @override
  String editNamed(String food) {
    return '$food માં ફેરફાર કરો';
  }

  @override
  String get chosenFoods => 'પસંદ કરેલા ખોરાક';

  @override
  String get showChosen => 'પસંદ કરેલા ખોરાક બતાવો';

  @override
  String takenOut(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ખોરાક કાઢ્યા',
      one: '$count ખોરાક કાઢ્યો',
    );
    return '$_temp0';
  }

  @override
  String get newFood => 'નવો ખોરાક';

  @override
  String get saveFood => 'ખોરાક સાચવો';

  @override
  String get foodDeleted => 'ખોરાક ડિલીટ થયો. નોંધેલાં ભોજન એમ જ રહેશે.';

  @override
  String get nameNeeded => 'ખોરાકને નામ આપો.';

  @override
  String get kcalNeeded => 'kcal લખો.';

  @override
  String get energyIn => 'આટલામાં ઊર્જા';

  @override
  String get hundredGrams => '100 g';

  @override
  String oneOf(String unit) {
    return '1 $unit';
  }

  @override
  String oneWeighs(String unit) {
    return '1 $unit દીઠ વજન';
  }

  @override
  String get usualWeight => 'આ સામાન્ય વજન છે. તમારું અલગ હોય તો બદલો.';

  @override
  String get energyWorkedOut => 'પ્રોટીન, કાર્બ્સ અને ચરબી પરથી ગણેલી';

  @override
  String kcalTooHigh(String grams, String max) {
    return '$grams g ખોરાકમાં વધુમાં વધુ $max kcal હોય છે.';
  }

  @override
  String isForOne(String unit) {
    return 'આ 1 $unit માટે છે';
  }

  @override
  String get macros => 'પ્રોટીન, કાર્બ્સ અને ચરબી';

  @override
  String get optional => 'મરજિયાત';

  @override
  String macrosAddUp(String kcal, String typed) {
    return 'આનો સરવાળો લગભગ $kcal kcal થાય છે, $typed નહીં.';
  }

  @override
  String useKcal(String kcal) {
    return '$kcal kcal વાપરો';
  }

  @override
  String get brandAndMeasure => 'બ્રાન્ડ અને માપ';

  @override
  String get brand => 'બ્રાન્ડ';

  @override
  String get trendsAverage => 'kcal રોજની સરેરાશ';

  @override
  String get trendsTodayOnly => 'kcal આજે અત્યાર સુધી';

  @override
  String trendsOneDay(String day) {
    return 'kcal ખાધી, $day';
  }

  @override
  String nearGoal(String goal) {
    return 'તમારા લક્ષ્ય $goal ની નજીક.';
  }

  @override
  String underGoal(String kcal, String goal) {
    return 'તમારા લક્ષ્ય $goal કરતાં $kcal kcal ઓછી.';
  }

  @override
  String overGoal(String kcal, String goal) {
    return 'તમારા લક્ષ્ય $goal કરતાં $kcal kcal વધારે.';
  }

  @override
  String betweenDays(String low, String high) {
    return 'દિવસ પ્રમાણે $low થી $high kcal વચ્ચે.';
  }

  @override
  String get averageSoon => 'પહેલો આખો દિવસ પૂરો થયા પછી તમારી સરેરાશ દેખાશે.';

  @override
  String fromFullDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count આખા દિવસ પરથી.',
      one: '$count આખા દિવસ પરથી.',
    );
    return '$_temp0';
  }

  @override
  String get todayLater => 'આજનો દિવસ પૂરો થયા પછી ગણાશે.';

  @override
  String factsSoon(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ખાસ શું છે એ જોવા માટે હજી $count દિવસ નોંધો.',
      one: 'ખાસ શું છે એ જોવા માટે હજી $count દિવસ નોંધો.',
    );
    return '$_temp0';
  }

  @override
  String factTarget(int hit, int days) {
    return '$days માંથી $hit દિવસ લક્ષ્ય પર';
  }

  @override
  String factTargetNote(String goal) {
    return '$goal થી 10% સુધીનો ફરક';
  }

  @override
  String factMore(String kcal) {
    return 'રોજ $kcal kcal વધારે';
  }

  @override
  String factLess(String kcal) {
    return 'રોજ $kcal kcal ઓછી';
  }

  @override
  String factThanBefore(int count) {
    return 'એના પહેલાંના $count દિવસ કરતાં';
  }

  @override
  String get factSame => 'લગભગ એટલી જ ઊર્જા';

  @override
  String factAsBefore(int count) {
    return 'એના પહેલાંના $count દિવસ જેટલી';
  }

  @override
  String factWeekendMore(String kcal) {
    return 'શનિ-રવિમાં $kcal kcal વધારે';
  }

  @override
  String factWeekendLess(String kcal) {
    return 'શનિ-રવિમાં $kcal kcal ઓછી';
  }

  @override
  String get factWeekendNote => 'બાકીના દિવસો કરતાં';

  @override
  String factHighest(String day) {
    return 'સૌથી વધારે: $day';
  }

  @override
  String get factHighestToday => 'આજે સૌથી વધારે';

  @override
  String factProtein(String grams) {
    return 'રોજ $grams g પ્રોટીન';
  }

  @override
  String factProteinShort(String grams) {
    return '$grams g ઓછું';
  }

  @override
  String get factProteinNear => 'તમારા લક્ષ્યની નજીક';

  @override
  String get factProteinReached => 'લક્ષ્ય પૂરું થયું';

  @override
  String get touchBar => 'દિવસ જોવા માટે એના બાર પર ટેપ કરો';

  @override
  String get notLogged => 'નોંધ્યું નથી';

  @override
  String get todaySoFar => 'આજે અત્યાર સુધી';

  @override
  String get goalWord => 'લક્ષ્ય';

  @override
  String get averageWord => 'સરેરાશ';

  @override
  String openDay(String day) {
    return 'ખોલો: $day';
  }

  @override
  String barsWords(int days, String said, int empty) {
    String _temp0 = intl.Intl.pluralLogic(
      empty,
      locale: localeName,
      other: '$empty દિવસે કોઈ નોંધ નથી.',
      one: '$empty દિવસે કોઈ નોંધ નથી.',
      zero: 'દરેક દિવસે નોંધ છે.',
    );
    return '$days દિવસનો બાર ચાર્ટ. $said. $_temp0';
  }

  @override
  String get averageDay => 'સરેરાશ દિવસ';

  @override
  String get macroShare =>
      'દરેક કાર્ડ તમારી ઊર્જામાં એના હિસ્સા જેટલું ભરાય છે.';

  @override
  String daysWithMeals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'દિવસ ભોજન નોંધ્યું',
      one: 'દિવસ ભોજન નોંધ્યું',
    );
    return '$_temp0';
  }

  @override
  String ofLastDays(int count) {
    return 'છેલ્લા $count દિવસમાંથી.';
  }

  @override
  String factInARow(int count) {
    return 'સળંગ $count દિવસ નોંધ્યું';
  }

  @override
  String get upToToday => 'આજ સુધી';

  @override
  String get upToYesterday => 'ગઈકાલ સુધી';

  @override
  String factMost(String meal) {
    return '$meal સૌથી વધુ વાર નોંધાય છે';
  }

  @override
  String onDays(int count) {
    return '$count દિવસે';
  }

  @override
  String mealCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ભોજન',
      one: '$count ભોજન',
    );
    return '$_temp0';
  }

  @override
  String get trendsEmptyTitle => 'તમારું અઠવાડિયું એક નજરમાં';

  @override
  String get lookBack => 'વધુ પાછળના દિવસો જુઓ, અથવા ભોજન નોંધો.';

  @override
  String get highestWord => 'સૌથી વધુ કેલરીનો દિવસ';

  @override
  String get logMeal => 'ભોજન નોંધો';

  @override
  String nothingInDays(int count) {
    return 'છેલ્લા $count દિવસમાં કંઈ નથી';
  }

  @override
  String showDays(int count) {
    return '$count દિવસ બતાવો';
  }

  @override
  String get trendsFailed =>
      'તમારા દિવસો લોડ થયા નહીં. તમારી ડાયરીમાં કોઈ ફેરફાર થયો નથી.';

  @override
  String get weightFailed => 'તમારું વજન લોડ થયું નહીં.';

  @override
  String get weightFirst => 'તમારું વજન ઉમેરો';

  @override
  String get weightFirstNote => 'સમય સાથે એ કેવી રીતે બદલાય છે એ જુઓ';

  @override
  String weightLess(String weight, String day) {
    return '$day કરતાં $weight ઓછું';
  }

  @override
  String weightMore(String weight, String day) {
    return '$day કરતાં $weight વધારે';
  }

  @override
  String weightSame(String day) {
    return 'લગભગ $day જેટલું જ';
  }

  @override
  String get weightNow => 'આજનું વજન';

  @override
  String get weightChangeToday => 'આજનું વજન બદલો';

  @override
  String get weightSaved => 'વજન સાચવ્યું';

  @override
  String get weightDeleted => 'વજન ડિલીટ થયું';

  @override
  String weightDelete(String day) {
    return '$day નોંધેલું વજન ડિલીટ કરો';
  }

  @override
  String weightWords(int count, String low, String high) {
    return 'તમારા વજનનો લાઇન ચાર્ટ. $low થી $high વચ્ચેની $count નોંધ.';
  }

  @override
  String get goalNotSet => 'હજી સેટ નથી';

  @override
  String get goalIs => 'મારું રોજનું લક્ષ્ય, kcal માં';

  @override
  String get goalExample => 'એક ઉદાહરણ, રોજની kcal માં';

  @override
  String get goalExampleNote => 'નીચે તમારી ઉંમર, ઊંચાઈ અને વજન સેટ કરો.';

  @override
  String get goalExampleOwn => 'તમારે જે આંકડો વાપરવો હોય એ સેટ કરો.';

  @override
  String get goalOwnNote => 'આ આંકડો તમે જાતે પસંદ કર્યો છે.';

  @override
  String get goalSplit =>
      'સંતુલિત દિવસ: 20% ઊર્જા પ્રોટીનમાંથી, 50% કાર્બ્સમાંથી, 30% ચરબીમાંથી.';

  @override
  String get forAdults => 'આ ગણતરી પુખ્ત વયના લોકો માટે છે';

  @override
  String get aboutMe => 'મારા વિશે';

  @override
  String get unitYears => 'વર્ષ';

  @override
  String get unitKcal => 'kcal રોજ';

  @override
  String unitHeight(String feet, String inches) {
    return 'cm ($feet ft $inches in)';
  }

  @override
  String get typeYours => 'તમારો આંકડો અહીં સેટ કરો.';

  @override
  String typeBetween(String min, String max) {
    return '$min થી $max સુધીનો આંકડો વાપરો.';
  }

  @override
  String get aimLose => 'ઘટાડવું';

  @override
  String get aimKeep => 'જાળવવું';

  @override
  String get aimGain => 'વધારવું';

  @override
  String goalSaved(String kcal) {
    return 'તમારું લક્ષ્ય રોજ $kcal kcal છે';
  }

  @override
  String get removeGoal => 'લક્ષ્ય કાઢી નાખો';

  @override
  String get goalRemoved => 'લક્ષ્ય કાઢી નાખ્યું';

  @override
  String get backupNote => 'તમારી ડાયરી ફાઇલમાં સાચવો, અથવા પાછી લાવો';

  @override
  String get backupSave => 'સાચવો';

  @override
  String get backupRestore => 'રિસ્ટોર';

  @override
  String get backupHolds => 'ફાઇલમાં છે';

  @override
  String get backupHoldsList => 'ડાયરી અને ખોરાક\nલક્ષ્ય અને વજન\nસેટિંગ્સ';

  @override
  String get backupLeavesOut => 'ફાઇલમાં નથી';

  @override
  String get backupLeavesOutList => 'API કી\nAI હિસ્ટ્રી';

  @override
  String get restoreIntro =>
      'તમારી ડાયરીમાં બેકઅપ ઉમેરે છે. કંઈ ડિલીટ થતું નથી.';

  @override
  String get restoreAdds => 'ઉમેરે છે';

  @override
  String get restoreAddsList => 'ભોજન અને ખોરાક\nલક્ષ્ય અને વજન';

  @override
  String get restoreKeeps => 'એમ જ રાખે છે';

  @override
  String get restoreKeepsList =>
      'તમારાં વધુ નવાં ભોજન\nતમારી API કી\nતમારા ફોટા';

  @override
  String get chooseBackup => 'ફાઇલ પસંદ કરો';

  @override
  String get chooseOtherBackup => 'બીજી ફાઇલ પસંદ કરવા ટેપ કરો';

  @override
  String get passphraseRepeat =>
      'એને બીજી વાર લખો, અથવા તપાસવા માટે આંખ પર ટેપ કરો.';

  @override
  String passphraseHint(int count) {
    return '$count કે વધુ અક્ષર. ટૂંકું વાક્ય સારું રહે છે.';
  }

  @override
  String passphraseLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'હજી $count અક્ષર',
      one: 'હજી $count અક્ષર',
    );
    return '$_temp0';
  }

  @override
  String get passphraseGood => 'પૂરતો લાંબો છે. વધુ લાંબો વધુ સુરક્ષિત છે.';

  @override
  String get backupLocking => 'લૉક થઈ રહ્યું છે';

  @override
  String get backupOpening => 'ખૂલી રહ્યું છે';

  @override
  String get backupIs => 'તમારું બેકઅપ';

  @override
  String get backupSavedWord => 'સચવાયું';

  @override
  String backupSavedNote(String file) {
    return '$file\nફાઇલ અને એનો પાસવર્ડ બે સુરક્ષિત જગ્યાએ રાખો.';
  }

  @override
  String mealsRestored(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ભોજન રિસ્ટોર થયાં',
      one: 'ભોજન રિસ્ટોર થયું',
    );
    return '$_temp0';
  }

  @override
  String get backupNothingNew =>
      'આ બેકઅપનાં બધાં ભોજન અને ખોરાક તમારી ડાયરીમાં પહેલેથી જ હતાં.';

  @override
  String backupUpToDate(int foods) {
    String _temp0 = intl.Intl.pluralLogic(
      foods,
      locale: localeName,
      other: ', તમારા પોતાના $foods ખોરાક સાથે',
      one: ', તમારા પોતાના $foods ખોરાક સાથે',
      zero: '',
    );
    return 'તમારી ડાયરી અપ ટુ ડેટ છે$_temp0.';
  }

  @override
  String get aiSummariesOffline =>
      'સારાંશ કોણ લખશે એ તમે પસંદ કરો ત્યારે શરૂ થાય છે';

  @override
  String get foodISeeMostNote => 'તમે શોધો ત્યારે આ વાનગીઓ પહેલાં આવે છે.';

  @override
  String get aiActivityNote =>
      'દરેક રિક્વેસ્ટ, અને Sarvam AI માટે અંદાજિત ખર્ચ';

  @override
  String get requestsSoFar => 'AI રિક્વેસ્ટ આ યાદીમાં';

  @override
  String get costSoFar => 'આ રિક્વેસ્ટનો અંદાજિત ખર્ચ';

  @override
  String rupees(String amount) {
    return '₹$amount';
  }

  @override
  String get costNote =>
      'ફક્ત Sarvam, ટેક્સ પહેલાં, એના ડિસેમ્બર 2026 ના ભાવ પરથી. સાચો ખર્ચ તમારા Sarvam એકાઉન્ટમાં દેખાય છે.';

  @override
  String get showOlder => 'જૂની રિક્વેસ્ટ બતાવો';

  @override
  String get historyDeleted => 'હિસ્ટ્રી ડિલીટ થઈ';

  @override
  String get historyFailed => 'યાદી વાંચી શકાઈ નહીં.';

  @override
  String get sourcesIntro => 'આંકડા ક્યાંથી આવે છે, અને એ કેટલા ભરોસાપાત્ર છે.';

  @override
  String get barcodeFoundNote => 'મળી ગયું. માત્રા પસંદ કરવા ટેપ કરો.';

  @override
  String goalMacros(String protein, String carbs, String fat) {
    return '$protein g પ્રોટીન, $carbs g કાર્બ્સ, $fat g ચરબી';
  }

  @override
  String quickMatchAskTitle(int mb) {
    return '$mb MB ડાઉનલોડ કરવા છે?';
  }

  @override
  String get download => 'ડાઉનલોડ કરો';

  @override
  String get openingDiary => 'તમારી ડાયરી ખૂલી રહી છે';

  @override
  String get startFailedAgain =>
      'ફોન રીસ્ટાર્ટ કરો, પછી ફરી પ્રયાસ કરો. તમારી ડાયરીની ફાઇલમાં કોઈ ફેરફાર થયો નથી.';

  @override
  String get foodGone => 'આ ખોરાક હવે તમારા ફોન પર નથી.';

  @override
  String get goBack => 'પાછા જાઓ';

  @override
  String get checkServerAndUse => 'સર્વર તપાસો અને વાપરો';

  @override
  String get checkingServer => 'સર્વર તપાસી રહ્યાં છીએ';

  @override
  String get serverKeyStored =>
      'તમારું સર્વર કી માગે તો જ. આ ફોનના સુરક્ષિત સ્ટોરેજમાં રહે છે.';

  @override
  String get removeServer => 'આ સર્વર કાઢી નાખો';

  @override
  String get serverRemoved => 'આ ફોનમાંથી સર્વર કાઢી નાખ્યું';

  @override
  String get adultConfirmed => 'તમારી ઉંમર 18 વર્ષ કે તેથી વધુ છે';

  @override
  String consented(String provider) {
    return 'આ ડેટા $provider પાસે મોકલવા માટે તમે સંમત થયા છો';
  }

  @override
  String get quickMatchDamaged => 'ફાઇલ બગડેલી આવી. એને ફરી ડાઉનલોડ કરો.';

  @override
  String quickMatchFull(int mb) {
    return 'આ ફોનમાં જગ્યા બહુ ઓછી છે. $mb MB ખાલી કરો, પછી આગળ વધારો.';
  }

  @override
  String get cancelDownload => 'ડાઉનલોડ રદ કરો';

  @override
  String get restoreKeepsSettings => 'તમારા સેટિંગ્સ';

  @override
  String get goalNotSaved => 'લક્ષ્ય સાચવ્યું નથી';

  @override
  String goalSavedWeight(String kcal, String weight) {
    return 'તમારું લક્ષ્ય રોજ $kcal kcal છે. વજન સાચવ્યું: $weight.';
  }

  @override
  String get todayWord => 'આજે';

  @override
  String barsOnly(String day) {
    return 'નોંધેલો એકમાત્ર દિવસ: $day';
  }

  @override
  String barsOneFull(String day) {
    return 'એકમાત્ર આખો દિવસ: $day';
  }

  @override
  String barsEnds(String high, String low) {
    return 'સૌથી વધારે: $high, સૌથી ઓછી: $low';
  }

  @override
  String get barsSame => 'દરેક આખા દિવસે એકસરખી';

  @override
  String barsMeals(int low, int high) {
    return 'રોજ $low થી $high ભોજન';
  }

  @override
  String barsMealsSame(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ભોજન',
      one: '$count ભોજન',
    );
    return 'રોજ $_temp0';
  }

  @override
  String get weightAboveZero => '0 g થી વધુ વજન લખો.';

  @override
  String get foodNotSaved => 'ખોરાક સાચવ્યો નથી';

  @override
  String get searching => 'શોધી રહ્યાં છીએ';

  @override
  String foodsFound(int count, String query) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ખોરાક',
      one: '$count ખોરાક',
    );
    return '“$query” માટે $_temp0';
  }

  @override
  String saveMealOpen(int count) {
    return 'ભોજન સાચવો, $count તપાસવાના બાકી';
  }

  @override
  String get deleteMeal => 'ભોજન ડિલીટ કરો';

  @override
  String get savedMealEmpty =>
      'આ ભોજન ખાલી છે. ખોરાક ઉમેરો અથવા એને ડિલીટ કરો.';

  @override
  String get whichMeal => 'આ ક્યારનું ભોજન છે?';

  @override
  String get micFailedTitle => 'માઇક્રોફોન ચાલુ થયો નહીં';

  @override
  String get micStarting => 'એક ક્ષણ';

  @override
  String get micStartingNote => 'માઇક્રોફોન ચાલુ થઈ રહ્યો છે';

  @override
  String get recordingLost =>
      'રેકોર્ડિંગ વાપરી શકાયું નહીં. ફરી પ્રયાસ કરો, અથવા તમારું ભોજન લખો.';

  @override
  String get speakMore => 'બોલીને ઉમેરો';

  @override
  String get openPhoneSettings => 'ફોનના સેટિંગ્સ ખોલો';

  @override
  String get noCamera => 'કેમેરા બંધ છે';

  @override
  String get cameraDenied =>
      'CaloLens ને કેમેરા વાપરવાની પરવાનગી નથી. ફોનના સેટિંગ્સમાં પરવાનગી આપો, અથવા ગેલેરીમાંથી ફોટો પસંદ કરો.';

  @override
  String get galleryClosed => 'ગેલેરી ખૂલી નહીં';

  @override
  String get galleryFailed => 'ફરી પ્રયાસ કરો, અથવા ફોટો લો.';

  @override
  String get photoStays => 'આ ફોન પર જ ઓળખાયો. કંઈ મોકલાતું નથી.';

  @override
  String get appFailed => 'એપમાં કંઈક ખોટું થયું. ફરી પ્રયાસ કરો.';

  @override
  String photoAsk(String provider) {
    return 'એને બદલે $provider ને પૂછો';
  }

  @override
  String dayEmpty(String day) {
    return '$day, કંઈ નોંધેલું નથી';
  }

  @override
  String dayKcal(String day, String kcal) {
    return '$day, $kcal kcal';
  }

  @override
  String dayKcalOf(String day, String kcal, String goal) {
    return '$day, $goal માંથી $kcal kcal';
  }

  @override
  String get whatDidYouEatYesterday => 'તમે ગઈકાલે શું ખાધું?';

  @override
  String whatDidYouEatOn(String day) {
    return 'તમે $day શું ખાધું?';
  }

  @override
  String foodChanged(String food) {
    return 'બદલ્યું: $food';
  }

  @override
  String triedTimes(int count) {
    return '$count વાર પ્રયાસ કર્યો.';
  }

  @override
  String get serverNeedsKey => 'તમારું સર્વર કી માગે છે. એ અહીં લખો.';

  @override
  String get noServerHere =>
      'આ એડ્રેસ પર કોઈ AI સેવા નથી. એડ્રેસના અંતે ઘણી વાર /v1 હોય છે.';

  @override
  String setupNotSaved(String provider) {
    return '$provider કામ કરે છે, પણ આ ફોન તમારું સેટઅપ સાચવી શક્યો નહીં. ફરી પ્રયાસ કરો.';
  }

  @override
  String get aiNotOpened => 'તમારા AI સેટિંગ્સ ખૂલ્યા નહીં.';

  @override
  String get keyNotRemoved => 'કી કાઢી નખાઈ નથી.';

  @override
  String get serverNotRemoved => 'સર્વર કાઢી નખાયું નથી.';

  @override
  String get setupNotRestored => 'પાછું લાવી શકાયું નહીં. ફરી સેટઅપ કરો.';

  @override
  String get backupSaveFailed =>
      'બેકઅપ સાચવી શકાયું નહીં. ફરી પ્રયાસ કરો, અથવા બીજી જગ્યા પસંદ કરો.';

  @override
  String get backupReadFailed => 'ફાઇલ વાંચી શકાઈ નહીં. એને ફરી પસંદ કરો.';

  @override
  String get backupRestoreFailed =>
      'બેકઅપ રિસ્ટોર થયું નહીં. કંઈ બદલાયું નથી. ફરી પ્રયાસ કરો.';

  @override
  String get backupSaved => 'બેકઅપ સાચવ્યું';

  @override
  String get backupNotSaved => 'બેકઅપ સાચવ્યું નથી';

  @override
  String get backupRestored => 'બેકઅપ રિસ્ટોર થયું';

  @override
  String get backupNotRestored => 'બેકઅપ રિસ્ટોર થયું નથી';

  @override
  String get openAgain => 'ખોલો';

  @override
  String get shortcutsFailed => 'તમારા મનપસંદ અને તાજેતરના ખોરાક લોડ થયા નહીં.';

  @override
  String foodsNotAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ખોરાક ઉમેરાયા નહીં',
      one: '$count ખોરાક ઉમેરાયો નહીં',
    );
    return '$_temp0';
  }

  @override
  String get checkEstimate => 'અંદાજ તપાસો';

  @override
  String withProtein(String protein) {
    return '$protein g પ્રોટીન સાથે';
  }

  @override
  String get mealChanged => 'ભોજન બદલાયું';

  @override
  String get micLeftTitle => 'રેકોર્ડિંગ અટકી ગયું';

  @override
  String get micLeft =>
      'તમે એપમાંથી બહાર જાઓ અથવા સ્ક્રીન બંધ થાય ત્યારે રેકોર્ડિંગ પૂરું થઈ જાય છે. કંઈ મોકલાયું નથી.';

  @override
  String get setupLeft => 'સેટઅપ સાચવ્યું નથી';

  @override
  String get photosTitle => 'ભોજનના ફોટા';

  @override
  String get photosNote => 'તમે ફોટો લીધો હોય એ બધાં ભોજન';

  @override
  String get photosEmpty => 'હજી કોઈ ફોટા નથી';

  @override
  String get photosEmptyBody =>
      'ફોટા સાથે ભોજન નોંધો, પછી તમે એને અહીં ફરી જોઈ શકશો.';

  @override
  String get photosOff => 'ફોટા રખાતા નથી';

  @override
  String get photosOffBody =>
      'એને ચાલુ કરો, પછી તમે નોંધો એ દરેક ભોજનનો ફોટો આ ફોન પર રહેશે.';

  @override
  String get photosFailed => 'તમારા ફોટા વાંચી શકાયા નહીં.';

  @override
  String get photosWhere =>
      'તમારા ફોટા ફક્ત આ ફોન પર છે. બેકઅપમાં એ પણ સાથે લઈ શકાય.';

  @override
  String get photosDeleteAll => 'બધા ફોટા ડિલીટ કરો';

  @override
  String get photosDeleteAllTitle => 'ભોજનના બધા ફોટા ડિલીટ કરવા છે?';

  @override
  String get photosDeleteAllBody =>
      'તમારાં ભોજન અને એની કેલરી એમ જ રહેશે. ફોટા પાછા લાવી શકાશે નહીં.';

  @override
  String get photosDeleted => 'બધા ફોટા ડિલીટ થયા';

  @override
  String get photosNotDeleted => 'ફોટા ડિલીટ થયા નહીં. ફરી પ્રયાસ કરો.';

  @override
  String get photoDelete => 'ફોટો ડિલીટ કરો';

  @override
  String get photoDeleted => 'ફોટો ડિલીટ થયો';

  @override
  String get photoNotDeleted => 'ફોટો ડિલીટ થયો નહીં. ફરી પ્રયાસ કરો.';

  @override
  String get photoKept => 'ફોટો સાચવ્યો';

  @override
  String get photoKeptNote => 'તમારા ભોજનના બધા ફોટા જુઓ';

  @override
  String get photoOpen => 'તમારા ભોજનનો ફોટો, એને ખોલો';

  @override
  String photoOf(int n, int count) {
    return '$count માંથી ફોટો $n';
  }

  @override
  String get engineTitle => 'એન્જિન';

  @override
  String get engineQuestion => 'કોણ શું કરે છે?';

  @override
  String get engineIntro =>
      'CaloLens પાસે પોતાનું સર્વર કે પોતાનું AI નથી. તમે પસંદ કરેલા પ્રોવાઇડર સાથે એ તમારા એકાઉન્ટ પર કામ કરે છે, અને દરેક કામ અલગ પ્રોવાઇડરને સોંપી શકાય છે.';

  @override
  String get readAgain => 'વાંચો અને સંમત થાઓ';

  @override
  String get setupTitle => 'તમારી કી માટે સૂચનો';

  @override
  String get setupBest => 'સૌથી સારાં પરિણામ';

  @override
  String get setupLow => 'સૌથી ઓછો ભાવ';

  @override
  String get setupOne => 'ફક્ત એક જ કંપની';

  @override
  String get setupOneNote => 'બધું તમે પસંદ કરેલી એક જ કંપનીને જાય છે';

  @override
  String setupOnly(String provider) {
    return 'ફક્ત $provider';
  }

  @override
  String get setupOwn => 'તમારી પોતાની ગોઠવણ';

  @override
  String setupAll(String provider) {
    return '$provider: બધું.';
  }

  @override
  String setupAllBut(String provider, String jobs) {
    return '$provider: $jobs સિવાય બધું.';
  }

  @override
  String setupPart(String provider, String jobs) {
    return '$provider: $jobs.';
  }

  @override
  String setupRest(String provider) {
    return '$provider: બાકીનું બધું.';
  }

  @override
  String andJoin(String first, String last) {
    return '$first અને $last';
  }

  @override
  String get jobsTitle => 'દરેક કામ';

  @override
  String get jobsUnderstand => 'ભોજનને સમજવું';

  @override
  String get jobsDecide => 'સાચો ખોરાક અને માત્રા પસંદ કરવાં';

  @override
  String get jobsTell => 'તમને એના વિશે કહેવું';

  @override
  String modelBy(String model, String provider) {
    return '$model, $provider';
  }

  @override
  String get keysTitle => 'તમારી કી';

  @override
  String get keyReady => 'કી સાચવી છે';

  @override
  String get googleNote => 'ફોટા, બોલેલું અને વાંચી સંભળાવવું';

  @override
  String get googleData =>
      'Google ની શરતો કહે છે કે આ સેવા પ્રોફેશનલ કે બિઝનેસ વપરાશ માટે છે, સામાન્ય ગ્રાહકો માટે નહીં, અને ફક્ત પુખ્ત વયના લોકો માટે છે. મફત કી હોય, તો Google પોતાની પ્રોડક્ટ સુધારવા તમારા ફોટા અને શબ્દો વાપરી શકે છે, અને લોકો એ વાંચી શકે છે. બિલિંગ ચાલુ હોય, તો એ એવું કરતું નથી. યુરોપિયન ઇકોનોમિક એરિયા (EEA), સ્વિટ્ઝર્લેન્ડ અને યુકેમાં તમારે બિલિંગ જરૂરી છે. સંમત થતા પહેલાં શરતો વાંચો.';

  @override
  String get readTerms => 'શરતો વાંચો';

  @override
  String get whichKey => 'મારે કઈ કી લેવી?';

  @override
  String get whichKeySarvam =>
      'એક કી: Sarvam AI દરેક કામ કરે છે અને ભારતીય ભાષાઓ માટે બનેલું છે. અમે સાચાં ભોજન સાથે અજમાવેલો આ એકમાત્ર પ્રોવાઇડર છે.';

  @override
  String get whichKeyGoogle =>
      'એક કી: Google પણ દરેક કામ કરે છે અને એમાં મફત પ્લાન છે. મફત કી હોય, તો તમે જે મોકલો એ Google વાપરી શકે છે અને લોકો એ વાંચી શકે છે.';

  @override
  String get whichKeyTwo =>
      'બે કી: Sarvam AI અને Google. Google ફોટા જુએ છે, બાકીનું Sarvam AI કરે છે.';

  @override
  String get whichKeyOthers =>
      'OpenAI માં અહીં વાંચી સંભળાવવાની સુવિધા નથી, અને Anthropic માં અવાજની કોઈ સુવિધા જ નથી. બંને Sarvam AI કે Google ની સાથે સૌથી સારું કામ કરે છે.';

  @override
  String get whichKeyHonest =>
      'આ સલાહ પ્રોવાઇડર પોતાનાં મોડેલ વિશે જે કહે છે એના પરથી અને Sarvam AI ની અમારી પોતાની તપાસ પરથી આપી છે. અમે અલગ અલગ પ્રોવાઇડર વચ્ચે ફોટાની સરખામણી કરી નથી.';

  @override
  String get howTitle => 'CaloLens કેવી રીતે કામ કરે છે';

  @override
  String get howNote => 'ફોટાથી આંકડા સુધી, પગલે પગલે';

  @override
  String get jobPhotoAbout =>
      'તમારો ફોટો જુએ છે અને દરેક ખોરાકનું નામ અને માત્રા કહે છે.';

  @override
  String get jobTextAbout =>
      'તમે જે લખ્યું કે બોલ્યા એ વાંચે છે અને ખોરાકનાં નામ કહે છે. ખોરાકના કોષ્ટકમાં ન હોય એવા ખોરાકનો અંદાજ પણ આપે છે.';

  @override
  String get jobPhotoDecisionAbout =>
      'ફોટો ફરી જુએ છે અને ટૂંકા પ્રશ્નોના જવાબ આપે છે. એ કોષ્ટકનો કયો ખોરાક છે? કેટલો? તેલ કેટલું? એને ખાતરી ન હોય ત્યારે એપ તમને પૂછે છે.';

  @override
  String get jobTextDecisionAbout =>
      'તમારા શબ્દો ફરી વાંચે છે અને ટૂંકા પ્રશ્નોના જવાબ આપે છે. એ કોષ્ટકનો કયો ખોરાક છે? તેલ કેટલું? એને ખાતરી ન હોય ત્યારે એપ તમને પૂછે છે.';

  @override
  String get jobSummaryAbout =>
      'સાચવેલા ભોજન વિશે થોડાં વાક્યો લખે છે, ફક્ત તમે કન્ફર્મ કરેલા આંકડા પરથી.';

  @override
  String get jobSpeechAbout => 'તમે જે બોલો એ લખે છે.';

  @override
  String get jobVoiceAbout => 'તમને સારાંશ વાંચી સંભળાવે છે.';

  @override
  String get jobPhotoOff => 'ખોરાક તમે પસંદ કરો છો, અથવા ઝડપી ઓળખ સૂચવે છે';

  @override
  String get jobTextOff => 'આ ફોન પરના સાદા નિયમો ખોરાક શોધે છે';

  @override
  String get jobDecisionOff =>
      'સાદા નિયમો પસંદ કરે છે, અને એપ તમને વધુ પૂછે છે';

  @override
  String get jobSummaryOff => 'એપ એક સાદી લાઇન લખે છે';

  @override
  String get jobSpeechOff => 'એને બદલે તમે લખો છો';

  @override
  String get jobVoiceOff => 'વાંચી સંભળાવાતું નથી';

  @override
  String jobIsOff(String job) {
    return '$job: બંધ';
  }

  @override
  String jobNowBy(String job, String model) {
    return '$job: $model';
  }

  @override
  String get withoutAi => 'AI વિના';

  @override
  String get moreProviders => 'વધુ પ્રોવાઇડર';

  @override
  String get addKey => 'તમારી કી ઉમેરો';

  @override
  String get addServer => 'એનું એડ્રેસ ઉમેરો';

  @override
  String get suggested => 'સૂચવેલું';

  @override
  String get freeTier => 'મફત પ્લાન';

  @override
  String get traitStrongest => 'સૌથી સક્ષમ, વધુ ધીમું અને મોંઘું';

  @override
  String get traitBalanced => 'સારું સંતુલન';

  @override
  String get traitFast => 'ઝડપી, ઓછા ભાવે';

  @override
  String get traitDecides => 'પસંદગી માટે બનેલું, કેટલી ખાતરી છે એ કહે છે';

  @override
  String get traitIndian => 'ભારતીય ભાષાઓ માટે બનેલું';

  @override
  String priceTokens(String input, String output) {
    return 'મોકલેલું $input, જવાબ $output';
  }

  @override
  String priceTokensIn(String input) {
    return 'મોકલેલું $input, જવાબ મફત';
  }

  @override
  String priceMinute(String price) {
    return 'એક મિનિટના $price';
  }

  @override
  String priceCharacters(String price) {
    return '1,000 અક્ષરના $price';
  }

  @override
  String get priceNote =>
      'ડિસેમ્બર 2026 ના જાહેર ભાવ, ટેક્સ પહેલાં. આજનો ભાવ તમારા પ્રોવાઇડરના પોતાના પેજ પર છે.';

  @override
  String get openaiNoVoice =>
      'OpenAI પોતાનાં વાંચી સંભળાવતાં મોડેલ 6 જાન્યુઆરી 2027 ના રોજ બંધ કરે છે, એટલે CaloLens એ આપતું નથી.';

  @override
  String cannotDo(String provider) {
    return '$provider પાસે આ માટે કોઈ મોડેલ નથી.';
  }

  @override
  String otherModelsOf(String provider) {
    return '$provider નાં વધુ મોડેલ';
  }

  @override
  String modelCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n મોડેલ',
      one: '$n મોડેલ',
    );
    return '$_temp0';
  }

  @override
  String get otherModelsNote =>
      'આજે તમારા પ્રોવાઇડરની યાદીમાં છે. CaloLens સાથે આ કોઈએ અજમાવ્યાં નથી.';

  @override
  String get loadingModels => 'આજનાં મોડેલ શોધી રહ્યાં છીએ';

  @override
  String get listNotLoaded =>
      'આજની યાદી લોડ થઈ નહીં. આ વર્ઝન જાણે છે એ મોડેલ આ રહ્યાં.';

  @override
  String get serverNoList => 'આ સર્વરે પોતાનાં મોડેલની કોઈ યાદી આપી નથી.';

  @override
  String get modelGone => 'હવે પ્રોવાઇડરની યાદીમાં નથી. બીજું પસંદ કરો.';

  @override
  String get modelNameServer => 'તમારું સર્વર એને જે નામ આપે છે બરાબર એ જ';

  @override
  String get useIt => 'વાપરો';

  @override
  String get pickMainModel => 'કયું મોડેલ?';

  @override
  String get speakNotSet =>
      'બોલેલાને લખાણમાં ફેરવવાનું કામ હજી કોઈ કરતું નથી. એ કોણ કરશે એ પસંદ કરો.';

  @override
  String get placePhone => 'આ ફોન પર';

  @override
  String get placeProvider => 'પ્રોવાઇડરને મોકલ્યું';

  @override
  String get placeYou => 'તમે';

  @override
  String get mapTable => 'ખોરાકનું કોષ્ટક';

  @override
  String get mapMaths => 'ગણતરી';

  @override
  String get mapDiary => 'ડાયરી';

  @override
  String get mapPhoto => 'ફોટો';

  @override
  String get mapVoice => 'અવાજ';

  @override
  String get mapWordsIn => 'શબ્દો';

  @override
  String mapWords(String providers) {
    return 'એક ચિત્ર. તમે ફોનને ફોટો, તમારો અવાજ કે શબ્દો આપો છો. ખોરાકનું કોષ્ટક, ગણતરી અને ડાયરી ફોન પર છે. એ $providers પાસે મદદ માગે છે અને જવાબમાં શબ્દો મેળવે છે.';
  }

  @override
  String get mapWordsOffline =>
      'એક ચિત્ર. તમે ફોનને ફોટો, તમારો અવાજ કે શબ્દો આપો છો. ખોરાકનું કોષ્ટક, ગણતરી અને ડાયરી ફોન પર છે. ફોનમાંથી કંઈ બહાર જતું નથી.';

  @override
  String get mapNote =>
      'બહાર જાય છે ફોટો, તમારો અવાજ કે શબ્દો. પાછાં આવે છે નામ, પસંદગી અને વાક્યો. કેલરીની ગણતરી ફોન કરે છે.';

  @override
  String get mapNoteOffline =>
      'અત્યારે ફોનમાંથી કંઈ બહાર જતું નથી. કી હોય, તો ફોનની નીચે પ્રોવાઇડર દેખાય.';

  @override
  String get howHeadline => 'AI ખોરાકનું નામ કહે છે. ફોન ગણતરી કરે છે.';

  @override
  String get howIntro =>
      'થાળીમાં શું છે એ જોવામાં AI સારું છે, પણ એની કેલરી જાણવામાં નબળું છે. એટલે CaloLens એની પાસે નામ અને પસંદગી માગે છે, અને આંકડા ખોરાકના કોષ્ટકમાંથી શોધે છે.';

  @override
  String get howSteps => 'એક ભોજન, પગલે પગલે';

  @override
  String jobIs(String what, String who) {
    return '$what: $who';
  }

  @override
  String get how1 => 'તમે ભોજન બતાવો છો';

  @override
  String get how1Note => 'ફોટાથી, તમારા અવાજથી કે થોડા શબ્દોથી.';

  @override
  String get how1Photo =>
      'ફોન ફોટાને નાનો કરે છે અને એ ક્યાં લેવાયો હતો એ જગ્યાની માહિતી કાઢી નાખે છે.';

  @override
  String get how1Voice =>
      'રેકોર્ડિંગ વધુમાં વધુ 30 સેકન્ડનું હોય છે અને મોકલ્યા પછી તરત જ ફોનમાંથી ડિલીટ થઈ જાય છે.';

  @override
  String get how1Other =>
      'શોધ, બારકોડ અને તમારા તાજેતરના ખોરાક માટે AI ની જરાય જરૂર નથી.';

  @override
  String get how1Scan =>
      'પેકેટ પરનું પોષણ કોષ્ટક ફોન પર જ વંચાય છે. સાચવતા પહેલાં તમે આંકડા ફોટા સાથે સરખાવો છો.';

  @override
  String get how2 => 'ખોરાકને નામ મળે છે';

  @override
  String get how2Note =>
      'AI ભોજન જુએ છે અને કહે છે, જેમ કે “દાળ તડકા, 1 વાટકી”.';

  @override
  String get how2More =>
      'એને ફોટો કે શબ્દો, દિવસનું કયું ભોજન છે એ અને તમે પસંદ કરેલી રસોઈના પ્રકાર મળે છે. એ જવાબમાં નામ, માત્રા અને ખોરાક કેવી રીતે રાંધ્યો હતો એ કહે છે.';

  @override
  String get how3 => 'ફોન એને શોધે છે';

  @override
  String get how3Note => '13,000 થી વધુ ખોરાકના કોષ્ટકમાં, જે એપનો જ ભાગ છે.';

  @override
  String get how3More =>
      'મોટા ભાગના અમેરિકાના કૃષિ વિભાગના ખોરાકના ડેટામાંથી આવે છે. ભારતીય વાનગીઓ અમારી પોતાની રેસિપી છે, જેની ગણતરી એ જ ડેટા પરથી થઈ છે અને જેને હજી વજન કરીને તપાસી નથી.';

  @override
  String get how3Names =>
      'અનેક ભારતીય ભાષાઓમાં લખેલાં નામથી પણ વાનગીઓ મળે છે, અને એ પણ ઇન્ટરનેટ કનેક્શન વિના.';

  @override
  String get how3Missing =>
      'કોઈ ખોરાક કોષ્ટકમાં ન હોય, તો તમે AI પાસે એનો અંદાજ માગી શકો છો. આવા આંકડા પર હંમેશાં “AI નો અંદાજ” લખેલું હોય છે.';

  @override
  String get how4 => 'સૌથી બંધબેસતો ખોરાક પસંદ થાય છે';

  @override
  String get how4Note =>
      'દાળ તડકા છે કે દાળ મખની? એક વાટકી કે બે? AI પસંદ કરે છે.';

  @override
  String get how4More =>
      'એ ફક્ત કોષ્ટકના ખોરાક, માત્રા અને તેલનાં ચાર પ્રમાણ વચ્ચે જ પસંદ કરી શકે છે. દરેક પસંદગી સાથે એ કહે છે કે એને કેટલી ખાતરી છે.';

  @override
  String get how4Judge =>
      'પસંદગી માટે બનેલાં મોડેલ સાચી સંભાવના જણાવે છે. બીજું કોઈપણ મોડેલ પોતાને કેટલી ખાતરી છે એનો ફક્ત અંદાજ લગાવે છે, એટલે ત્યારે એપ તમને વધુ વાર પૂછે છે.';

  @override
  String get how5 => 'બાકીના જવાબ તમે આપો છો';

  @override
  String get how5Note => 'જેની ખાતરી ન હોય એ ટૂંકો પ્રશ્ન બની જાય છે.';

  @override
  String get how5More =>
      'સાચવતા પહેલાં તમે દરેક ખોરાક અને દરેક માત્રા બદલી શકો છો. તમે સાચવો નહીં ત્યાં સુધી કંઈ સચવાતું નથી.';

  @override
  String get how6 => 'ફોન ગણતરી કરે છે';

  @override
  String get how6Note => 'ખોરાકનું વજન ગુણ્યા એના 100 g માં જે હોય એ.';

  @override
  String get how6Hidden =>
      'તમે આંકડા છુપાવ્યા છે, એટલે અહીં કોઈ ઉદાહરણ બતાવ્યું નથી.';

  @override
  String how6Sum(String portion, String food, String per100, String kcal) {
    return '$food, $portion: 100 g માં $per100 kcal પ્રમાણે કુલ $kcal kcal.';
  }

  @override
  String get how6Oil =>
      'તેલ અને ઘીથી સૌથી વધુ ફરક પડે છે, અને એ જોવાં સૌથી અઘરાં છે. એ જ દાળ, તેલ કે ઘી પ્રમાણે:';

  @override
  String get how7 => 'ડાયરી એને સાચવે છે';

  @override
  String get how7Note => 'એન્ક્રિપ્ટ કરીને, અને ફક્ત આ ફોન પર.';

  @override
  String get how7More =>
      'કોઈ એકાઉન્ટ નથી અને બીજે ક્યાંય કોઈ કૉપી નથી. બેકઅપ એ તમે બનાવેલી ફાઇલ છે.';

  @override
  String get how8 => 'તમને સારાંશ મળે છે';

  @override
  String get how8Note =>
      'તમારી ભાષામાં થોડાં વાક્યો, અને એ વાંચી સંભળાવતો અવાજ.';

  @override
  String get how8More =>
      'એને ફક્ત તમે કન્ફર્મ કરેલા આંકડા મળે છે. એના લખાણમાં બીજો આંકડો કે બીજી ભાષા હોય, તો એપ એને ફેંકી દે છે અને જાતે એક સાદી લાઇન લખે છે.';

  @override
  String get howLeaves => 'ફોનમાંથી શું બહાર જાય છે';

  @override
  String get leavesPhoto => 'ભોજનનો ફોટો';

  @override
  String get leavesVoice => 'તમારો અવાજ';

  @override
  String get leavesWords => 'તમારા શબ્દો';

  @override
  String get leavesNumbers => 'સારાંશ માટે, ભોજનના આંકડા અને તમારું લક્ષ્ય';

  @override
  String get leavesNobody => 'અહીં જ રહે છે';

  @override
  String get howLimits => 'એ શું કરી શકતું નથી';

  @override
  String get howLimit1 =>
      'ફોટામાં તેલ, ખાંડ કે નીચે શું છે એ દેખાતું નથી. એટલે જ એપ પૂછે છે.';

  @override
  String get howLimit2 =>
      'ઘરની વાનગી ક્યારેય બરાબર કોષ્ટક જેવી જ નથી હોતી. વધુ સાચા આંકડા માટે ખોરાકનું એક વાર વજન કરો અને એને તમારા પોતાના ખોરાક તરીકે સાચવો.';

  @override
  String get howLimit3 =>
      'AI ખોરાકનું ખોટું નામ પણ પૂરી ખાતરીથી કહી શકે છે. સાચવતા પહેલાં નામ જોઈ લો.';

  @override
  String sureWords(int share) {
    return '$share ટકા સુધી ખાતરી હોય, તો એપ તમને પૂછે છે. એનાથી વધુ હોય, તો એ જાતે પસંદ કરે છે, અને તમે ત્યાર પછી પણ બદલી શકો છો.';
  }

  @override
  String sureBelow(int share) {
    return '$share% થી ઓછી ખાતરી: તમને પૂછાય છે';
  }

  @override
  String sureAbove(int share) {
    return '$share% કે વધુ: તમારા માટે પસંદ થાય છે';
  }

  @override
  String get priceNoteTokens =>
      '“મોકલેલું” અને “જવાબ” ના ભાવ દસ લાખ ટોકન માટે છે. ટોકન એટલે શબ્દોના કે ફોટાના ટુકડા.';

  @override
  String get appLanguage => 'એપની ભાષા';

  @override
  String get languageAuto => 'ફોનની ભાષા પ્રમાણે';

  @override
  String get languageBeta => 'બીટા';

  @override
  String get languageChanges =>
      'તમારી પસંદગીથી એપનું લખાણ, અમારી ભારતીય વાનગીઓનાં નામ અને ભોજનનો સારાંશ બદલાય છે. બીજા ખોરાક અંગ્રેજીમાં જ રહે છે.';

  @override
  String languageSummaryStays(String language) {
    return 'સારાંશની ભાષા $language જ રહે છે. આ ભાષામાં સારાંશ હજી ઉપલબ્ધ નથી.';
  }

  @override
  String get languageByAi =>
      'આ અનુવાદ AI એ લખ્યા છે, અને જેની આ માતૃભાષા હોય એવી કોઈ વ્યક્તિએ હજી એ તપાસ્યા નથી. બીટા લખેલી ભાષાઓમાં કદાચ વધુ ભૂલો છે.';

  @override
  String get languageReport => 'ભૂલ જણાવો';

  @override
  String dishName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'roti': 'રોટલી',
      'ghee_roti': 'ઘીવાળી રોટલી',
      'paratha': 'સાદા પરોઠા',
      'aloo_paratha': 'આલુ પરોઠા',
      'naan': 'નાન',
      'poori': 'પૂરી',
      'jeera_rice': 'જીરા રાઇસ',
      'veg_pulao': 'વેજ પુલાવ',
      'chicken_biryani': 'ચિકન બિરયાની',
      'veg_biryani': 'વેજ બિરયાની',
      'khichdi': 'મગની દાળની ખીચડી',
      'dal_tadka': 'દાળ તડકા',
      'dal_makhani': 'દાળ મખની',
      'rajma': 'રાજમા મસાલા',
      'chole': 'છોલે (ચણા મસાલા)',
      'kadhi': 'કઢી',
      'palak_paneer': 'પાલક પનીર',
      'paneer_butter_masala': 'પનીર બટર મસાલા',
      'matar_paneer': 'મટર પનીર',
      'aloo_gobi': 'આલુ ગોબી',
      'aloo_sabzi': 'બટાકાનું શાક',
      'bhindi_masala': 'ભીંડા મસાલા',
      'baingan_bharta': 'રીંગણનો ઓળો',
      'chicken_curry': 'ચિકન કરી',
      'butter_chicken': 'બટર ચિકન',
      'tandoori_chicken': 'તંદૂરી ચિકન',
      'mutton_curry': 'મટન કરી',
      'raita': 'કાકડીનું રાયતું',
      'chicken_65': 'ચિકન 65',
      'poha': 'પૌંઆ',
      'samosa': 'સમોસા',
      'pakora': 'ડુંગળીનાં ભજિયાં',
      'parippu_vada': 'પરિપ્પુ વડા (ચણા દાળ વડા)',
      'dhokla': 'ઢોકળાં',
      'besan_chilla': 'બેસનના પૂડલા',
      'pav_bhaji': 'પાવભાજી (ફક્ત ભાજી)',
      'masala_omelette': 'મસાલા આમલેટ',
      'gulab_jamun': 'ગુલાબજાંબુ',
      'kheer': 'ચોખાની ખીર',
      'gajar_halwa': 'ગાજરનો હલવો',
      'sooji_halwa': 'સોજીનો શીરો',
      'besan_ladoo': 'બેસનના લાડુ',
      'masala_chai_sugar': 'ખાંડવાળી દૂધની ચા',
      'masala_chai_plain': 'ખાંડ વગરની દૂધની ચા',
      'sweet_lassi': 'મીઠી લસ્સી',
      'buttermilk': 'મીઠાવાળી છાશ',
      'idli': 'ઇડલી',
      'dosa': 'સાદા ઢોસા',
      'masala_dosa': 'મસાલા ઢોસા',
      'uttapam': 'ડુંગળી ઉત્તપમ',
      'medu_vada': 'મેદુવડા',
      'upma': 'રવા ઉપમા',
      'ven_pongal': 'વેન પોંગલ',
      'sambar': 'સાંભાર',
      'rasam': 'રસમ',
      'coconut_chutney': 'નાળિયેરની ચટણી',
      'lemon_rice': 'લેમન રાઇસ',
      'curd_rice': 'દહીં ભાત',
      'puttu': 'પુટ્ટુ',
      'kadala_curry': 'કડલા કરી (દેશી ચણા)',
      'appam': 'અપ્પમ',
      'idiyappam': 'ઇડિયપ્પમ',
      'vegetable_stew': 'કેરળ વેજ સ્ટ્યૂ',
      'avial': 'અવિયલ',
      'cabbage_thoran': 'કોબીજ થોરન',
      'beans_thoran': 'ફણસી થોરન',
      'kerala_parotta': 'કેરળ પરોટા',
      'kerala_fish_curry': 'કેરળ ફિશ કરી',
      'fish_fry': 'ફિશ ફ્રાય',
      'beef_ularthiyathu': 'કેરળ બીફ ફ્રાય',
      'egg_curry': 'ઈંડા કરી',
      'pazham_pori': 'પઝમ પોરી (કેળાનાં ભજિયાં)',
      'banana_chips': 'કેરળની કેળા વેફર',
      'semiya_payasam': 'સેવૈયાની ખીર (સેમિયા પાયસમ)',
      'filter_coffee_sugar': 'ખાંડવાળી ફિલ્ટર કૉફી',
      'filter_coffee_plain': 'ખાંડ વગરની ફિલ્ટર કૉફી',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get changeAmount => 'માત્રા બદલો';

  @override
  String get activityWalks => 'થોડું ચાલવું કે હળવી રમત';

  @override
  String get activityFeet =>
      'ઘણો સમય ઊભા રહેવું કે ચાલવું, અથવા મોટા ભાગના દિવસે રમત';

  @override
  String get activityJob => 'શારીરિક મહેનતનું કામ અથવા ભારે રમત';

  @override
  String get activityHardest => 'શારીરિક મહેનતનું કામ અને ભારે રમત';

  @override
  String get activityNote => 'વેઇટ ટ્રેનિંગ સિવાય. એ હવે પછી પૂછીશું.';

  @override
  String get weightTraining => 'વેઇટ ટ્રેનિંગ';

  @override
  String get trainingAge => 'ટ્રેનિંગનો મારો અનુભવ';

  @override
  String get trainingUnder2 => '2 વર્ષથી ઓછો';

  @override
  String get training2to5 => '2 થી 5 વર્ષ';

  @override
  String get trainingOver5 => '5 વર્ષથી વધુ';

  @override
  String get aimLoseFat => 'ચરબી ઘટાડવી';

  @override
  String get aimBoth => 'બંને';

  @override
  String get aimMuscle => 'સ્નાયુ વધારવા';

  @override
  String get aimBothNote =>
      'વજન એટલું જ, પણ ચરબી ઓછી અને સ્નાયુ વધારે. નવી શરૂઆત કરનારા અને શરીરમાં વધુ ચરબી ધરાવતા લોકો માટે આ સૌથી સારું કામ કરે છે.';

  @override
  String get paceGentle => 'ધીમે';

  @override
  String get paceSteady => 'મધ્યમ';

  @override
  String get paceFast => 'ઝડપથી';

  @override
  String loseAbout(String weight, String percent) {
    return 'અઠવાડિયે લગભગ $weight ઓછું. એ માટે તમે કદાચ જેટલી ઊર્જા વાપરો છો એના કરતાં $percent% ઓછી ઊર્જા.';
  }

  @override
  String gainAbout(String weight, String percent) {
    return 'અઠવાડિયે લગભગ $weight વધારે. એ માટે તમે કદાચ જેટલી ઊર્જા વાપરો છો એના કરતાં $percent% વધારે ઊર્જા.';
  }

  @override
  String get gainFastNote =>
      'એક નાના અભ્યાસ પરથી લાગે છે કે ઝડપથી વજન વધારવાથી મોટે ભાગે ચરબી જ વધે છે. ઘણા લોકો માટે ધીમે વધારવું પૂરતું છે.';

  @override
  String get bodyFat => 'શરીરની ચરબી';

  @override
  String bodyFatEstimated(String percent) {
    return 'લગભગ $percent%, અંદાજિત';
  }

  @override
  String bodyFatTape(String percent) {
    return 'લગભગ $percent%, માપપટ્ટીથી';
  }

  @override
  String bodyFatOwn(String percent) {
    return '$percent%, તમારો આંકડો';
  }

  @override
  String bodyFatDrawn(String percent) {
    return 'લગભગ $percent%, ચિત્ર પરથી';
  }

  @override
  String get fromEstimate => 'અંદાજ';

  @override
  String get fromTape => 'માપપટ્ટી';

  @override
  String get fromDrawing => 'ચિત્ર';

  @override
  String get bodyFatWhy =>
      'કેટલું પ્રોટીન જોઈએ એ ગણવા માટે લક્ષ્ય તમારું ચરબી વગરનું વજન વાપરે છે.';

  @override
  String get bodyFatEstimateNote =>
      'તમારી ઊંચાઈ, વજન, ઉંમર અને લિંગ પરથી ગણેલું. આ ફોર્મ્યુલા યુરોપના લોકો પરથી બની છે અને ભારતીયો માટે ઘણી વાર બહુ ઓછો આંકડો આપે છે. માપપટ્ટી વધુ સારી છે.';

  @override
  String get tapeHelp =>
      'ગરદન: સ્વરપેટીની (ગળાના હડિયાની) બરાબર નીચે. કમર: પુરુષો માટે નાભિ પર, સ્ત્રીઓ માટે સૌથી સાંકડા ભાગ પર. હિપ્સ: સૌથી પહોળા ભાગ પર. પટ્ટી સપાટ રાખો, પણ ચુસ્ત નહીં.';

  @override
  String get tapeWrong =>
      'આ આંકડા એકબીજા સાથે મેળ ખાતા નથી. કૃપા કરીને ફરી એક વાર માપો.';

  @override
  String get bodyFatOwnNote =>
      'સ્કેન કે વજનકાંટા પરથી. ઘરના વજનકાંટાનો આંકડો અમુક ટકા આઘોપાછો હોઈ શકે છે.';

  @override
  String get drawingNote =>
      'જે ચિત્ર તમારા શરીર સાથે સૌથી વધુ મળતું આવે એ પસંદ કરો. આ ફક્ત કાચો અંદાજ છે.';

  @override
  String bodyDrawing(String percent) {
    return 'લગભગ $percent% ચરબીવાળા શરીરની આકૃતિ';
  }

  @override
  String useBodyFat(String percent) {
    return '$percent% વાપરો';
  }

  @override
  String get waist => 'કમર';

  @override
  String get neck => 'ગરદન';

  @override
  String get hips => 'હિપ્સ';

  @override
  String get unitPercent => 'ટકા';

  @override
  String get editMacros => 'પ્રોટીન, કાર્બ્સ, ચરબી';

  @override
  String macroPart(String percent, String grams, String unit) {
    return 'ઊર્જાના $percent%\n$unit દીઠ $grams g';
  }

  @override
  String macroPartShort(String percent) {
    return 'ઊર્જાના $percent%';
  }

  @override
  String energyStays(String kcal) {
    return 'દિવસની કુલ ઊર્જા $kcal kcal જ રહે છે. એક માત્રા બદલાય ત્યારે બીજી એ પ્રમાણે વધે-ઘટે છે.';
  }

  @override
  String get backToSuggested => 'ફરી સૂચવેલું વાપરો';

  @override
  String get noteProteinLow =>
      'મોટા ભાગના પુખ્ત લોકોને જોઈએ એના કરતાં આ પ્રોટીન ઓછું છે.';

  @override
  String get noteProteinHigh =>
      'મોટા ભાગના લોકોને આનાથી વધુ પ્રોટીનથી કોઈ વધારાનો ફાયદો થતો નથી.';

  @override
  String get noteFatLow =>
      'ચરબીમાંથી 20% થી ઓછી ઊર્જા મળે, તો શરીરને જરૂરી ચરબી અને વિટામિન ખૂટી શકે છે.';

  @override
  String get noteFatHigh =>
      'આટલી ચરબીથી કાર્બ્સ માટે ઓછી જગ્યા રહે છે, અને ટ્રેનિંગ તથા રોજિંદું જીવન કાર્બ્સ પર ચાલે છે.';

  @override
  String get goalTapMacro => 'માત્રા બદલવા માટે એના પર ટેપ કરો.';

  @override
  String get goalLifterProtein =>
      'પ્રોટીન વધારે છે, કારણ કે તમે વેઇટ ટ્રેનિંગ કરો છો. માત્રા બદલવા માટે એના પર ટેપ કરો.';

  @override
  String get goalOwnMacros =>
      'આ માત્રા તમે બદલી છે. ફરી બદલવા માટે એના પર ટેપ કરો.';

  @override
  String get goalAskDoctor =>
      'તમને કિડનીની બીમારી કે ડાયાબિટીસ હોય, તો વધુ પ્રોટીન ખાતા પહેલાં કે કાર્બ્સમાં ફેરફાર કરતા પહેલાં ડૉક્ટરને પૂછો.';

  @override
  String get warnLean =>
      'તમારા શરીરમાં પહેલેથી જ ઓછી ચરબી છે. હજી વધુ ઘટાડવાથી સ્નાયુ અને સ્વાસ્થ્યને નુકસાન થઈ શકે છે.';

  @override
  String get moreCarbs => 'ટ્રેનિંગના દિવસે વધુ કાર્બ્સ';

  @override
  String moreCarbsNote(String training, String rest) {
    return 'ટ્રેનિંગના દિવસે $training kcal, બાકીના દિવસે $rest kcal';
  }

  @override
  String get trainingDaysName => 'ટ્રેનિંગના દિવસો';

  @override
  String get unitAWeek => 'અઠવાડિયે';

  @override
  String get workout => 'વર્કઆઉટ';

  @override
  String workoutGoOn(String name) {
    return 'ચાલુ રાખો: $name';
  }

  @override
  String workoutToday(String name) {
    return 'આજે: $name';
  }

  @override
  String setsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n સેટ',
      one: '$n સેટ',
    );
    return '$_temp0';
  }

  @override
  String minutesShort(String n) {
    return '$n મિનિટ';
  }

  @override
  String get workoutRunning => 'ચાલુ છે';

  @override
  String get startWorkout => 'શરૂ કરો';

  @override
  String get continueWorkout => 'ચાલુ રાખો';

  @override
  String get finishWorkout => 'વર્કઆઉટ પૂરું કરો';

  @override
  String get repeatLast => 'છેલ્લું ફરી કરો';

  @override
  String get emptyWorkout => 'ખાલી વર્કઆઉટ';

  @override
  String get emptyWorkoutNote => 'કરતાં કરતાં કસરત પસંદ કરો';

  @override
  String get nextWorkout => 'તમારા પ્લાનમાં હવે પછી';

  @override
  String get otherWorkouts => 'અથવા બીજું કોઈ';

  @override
  String get plans => 'પ્લાન';

  @override
  String get plansNote =>
      'પ્લાન શરૂ કરવા માટે એના પર ટેપ કરો. તમે દરેક પ્લાનમાં ફેરફાર કરી શકો છો.';

  @override
  String get planFullBody => 'ફુલ બૉડી';

  @override
  String get planFullBodyNote =>
      'અઠવાડિયામાં 3 દિવસ, જિમમાં. નવા લોકો માટે સારી શરૂઆત.';

  @override
  String get planUpperLower => 'અપર અને લોઅર બૉડી';

  @override
  String get planUpperLowerNote =>
      'અઠવાડિયામાં 4 દિવસ, જિમમાં. થોડા મહિના ટ્રેનિંગ કરી ચૂકેલા લોકો માટે.';

  @override
  String get planPushPull => 'પુશ, પુલ, પગ';

  @override
  String get planPushPullNote =>
      'અઠવાડિયામાં 6 દિવસ, જિમમાં. અનુભવ અને સમય ધરાવતા લોકો માટે.';

  @override
  String get planHome => 'ઘરે';

  @override
  String get planHomeNote =>
      'અઠવાડિયામાં 3 દિવસ, તમારા પોતાના શરીર, બેકપેક અને ખુરશી સાથે.';

  @override
  String get ownPlan => 'મારો પોતાનો પ્લાન';

  @override
  String get ownPlanNote => 'દરેક કસરત જાતે પસંદ કરો';

  @override
  String get sessionUpper => 'અપર બૉડી';

  @override
  String get sessionLower => 'લોઅર બૉડી';

  @override
  String get sessionPush => 'પુશ';

  @override
  String get sessionPull => 'પુલ';

  @override
  String get sessionLegs => 'પગ';

  @override
  String planFollowed(String name) {
    return 'હવે તમારો પ્લાન: $name';
  }

  @override
  String get planStopped => 'હવે તમારો કોઈ પ્લાન ચાલુ નથી';

  @override
  String get planDeleted => 'પ્લાન ડિલીટ થયો';

  @override
  String get deletePlan => 'પ્લાન ડિલીટ કરો';

  @override
  String get copyPlan => 'પ્લાન કૉપિ કરો';

  @override
  String copyName(String name) {
    return '$name (કૉપિ)';
  }

  @override
  String editPlan(String name) {
    return '$name માં ફેરફાર કરો';
  }

  @override
  String get planName => 'નામ';

  @override
  String get workoutName => 'નામ';

  @override
  String get addWorkout => 'વર્કઆઉટ ઉમેરો';

  @override
  String get removeWorkout => 'આ વર્કઆઉટ કાઢી નાખો';

  @override
  String get workoutRemoved => 'વર્કઆઉટ કાઢી નાખ્યું';

  @override
  String get addExercise => 'કસરત ઉમેરો';

  @override
  String get exercises => 'કસરતો';

  @override
  String get searchExercise => 'કસરત શોધો';

  @override
  String get noEquipment => 'સાધન વગર';

  @override
  String ownExercise(String name) {
    return '“$name” ઉમેરો';
  }

  @override
  String get ownExerciseNote => 'તમારી પોતાની કસરત તરીકે';

  @override
  String get ownExerciseMuscle => 'એ કયા સ્નાયુ માટે છે?';

  @override
  String get ownExerciseKind => 'તમે શું નોંધો છો?';

  @override
  String get kindLoad => 'વજન';

  @override
  String get kindBody => 'કેટલી વાર';

  @override
  String get kindHold => 'સેકન્ડ';

  @override
  String get kindCardio => 'મિનિટ';

  @override
  String get muscleChest => 'છાતી';

  @override
  String get muscleBack => 'પીઠ';

  @override
  String get muscleShoulders => 'ખભા';

  @override
  String get muscleBiceps => 'બાઇસેપ્સ';

  @override
  String get muscleTriceps => 'ટ્રાઇસેપ્સ';

  @override
  String get muscleQuads => 'સાથળનો આગળનો ભાગ';

  @override
  String get muscleHamstrings => 'સાથળનો પાછળનો ભાગ';

  @override
  String get muscleGlutes => 'નિતંબ';

  @override
  String get muscleCalves => 'પિંડી';

  @override
  String get muscleCore => 'કોર';

  @override
  String get muscleCardio => 'કાર્ડિયો';

  @override
  String muscleAlso(String main, String others) {
    return '$main, મદદમાં $others';
  }

  @override
  String repsShort(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n વાર',
      one: '$n વાર',
    );
    return '$_temp0';
  }

  @override
  String secondsShort(String n) {
    return '$n સેકન્ડ';
  }

  @override
  String extraWeightShort(String weight) {
    return '+$weight';
  }

  @override
  String get extraWeight => 'વધારાનું વજન';

  @override
  String setNumber(String n) {
    return 'સેટ $n';
  }

  @override
  String rangeReps(String low, String high) {
    return '$low થી $high વાર';
  }

  @override
  String rangeSeconds(String low, String high) {
    return '$low થી $high સેકન્ડ';
  }

  @override
  String rangeMinutes(String low, String high) {
    return '$low થી $high મિનિટ';
  }

  @override
  String get heavierNote =>
      'ગયા વખતે તમે દરેક સેટ નક્કી કર્યા પ્રમાણે પૂરો કર્યો. આજે વજન થોડું વધારે છે.';

  @override
  String get addSet => 'સેટ ઉમેરો';

  @override
  String get deleteSet => 'આ સેટ ડિલીટ કરો';

  @override
  String get setDeleted => 'સેટ ડિલીટ થયો';

  @override
  String exerciseRemoved(String name) {
    return 'કાઢી નાખ્યું: $name';
  }

  @override
  String removeExercise(String name) {
    return '$name કાઢી નાખો';
  }

  @override
  String setDone(String n, String name, String amount) {
    return '$name, સેટ $n, $amount';
  }

  @override
  String changeSet(String n, String name) {
    return '$name, સેટ $n બદલો';
  }

  @override
  String workoutSaved(String sets) {
    return 'વર્કઆઉટ સાચવ્યું: $sets';
  }

  @override
  String get workoutNothing => 'કોઈ સેટ કર્યો નથી, એટલે કંઈ સાચવ્યું નથી';

  @override
  String get workoutDeleted => 'વર્કઆઉટ ડિલીટ થયું';

  @override
  String get deleteWorkout => 'વર્કઆઉટ ડિલીટ કરો';

  @override
  String get workoutNotInGoal =>
      'ટ્રેનિંગમાં વપરાયેલી ઊર્જા તમારા ખાવાના પ્રમાણમાં ઉમેરાતી નથી. તમારા રોજના લક્ષ્યમાં ટ્રેનિંગના દિવસો પહેલેથી ગણેલા છે.';

  @override
  String get workoutCare =>
      'ક્યાંય દુખે તો અટકી જાઓ. બીમારી કે ઈજા હોય અથવા ગર્ભાવસ્થા દરમિયાન, શરૂ કરતા પહેલાં ડૉક્ટરને પૂછો.';

  @override
  String get workoutNoExercises => 'પહેલી કસરત ઉમેરો';

  @override
  String get sets => 'સેટ';

  @override
  String get least => 'ઓછામાં ઓછા';

  @override
  String get most => 'વધુમાં વધુ';

  @override
  String get workoutFailed => 'તમારાં વર્કઆઉટ લોડ થયાં નહીં.';

  @override
  String get workoutGone => 'આ વર્કઆઉટ હવે અહીં નથી.';

  @override
  String get trainingTitle => 'ટ્રેનિંગ';

  @override
  String trainingCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n વર્કઆઉટ',
      one: '$n વર્કઆઉટ',
    );
    return '$_temp0';
  }

  @override
  String get setsPerWeek => 'અઠવાડિયામાં દરેક સ્નાયુ માટે સેટ';

  @override
  String setsRangeNote(String low, String high) {
    return 'બે લીટી $low થી $high સેટ બતાવે છે, જે તમારા માટે સારી માત્રા છે. જે સ્નાયુ ફક્ત મદદ કરે છે એનો સેટ અડધો ગણાય છે.';
  }

  @override
  String muscleSets(String muscle, String sets) {
    return '$muscle: અઠવાડિયે $sets સેટ';
  }

  @override
  String get progress => 'પ્રગતિ';

  @override
  String progressLoad(String unit) {
    return 'એક વારમાં ઊંચકી શકાય એવું સૌથી વધુ વજન, અંદાજિત, $unit માં';
  }

  @override
  String get progressReps => 'એક સેટમાં સૌથી વધુ કેટલી વાર';

  @override
  String get progressSeconds => 'સૌથી લાંબો સેટ, સેકન્ડમાં';

  @override
  String get progressMinutes => 'સૌથી લાંબો સમય કરેલી કસરત, મિનિટમાં';

  @override
  String get progressSoon => 'આ કસરત સાથેના બીજા વર્કઆઉટ પછી લીટી શરૂ થાય છે.';

  @override
  String get chooseExercise => 'કસરત';

  @override
  String progressWords(String n, String low, String high) {
    return '$n વર્કઆઉટ, $low થી $high';
  }

  @override
  String get weightMissing => 'વજન ઉમેરો';

  @override
  String get checkIn => 'પ્રગતિની તપાસ';

  @override
  String checkInFrom(String day) {
    return 'તમારી પ્રગતિની આગલી તપાસ: $day.';
  }

  @override
  String checkInNeeds(String days, String first, String second) {
    return 'દર બે અઠવાડિયે CaloLens તપાસી શકે છે કે તમારું લક્ષ્ય કામ કરે છે કે નહીં. એ માટે છેલ્લા 14 દિવસમાં 10 દિવસનાં ભોજન (અત્યારે $days) અને દરેક અઠવાડિયામાં 4 સવારનું વજન (અત્યારે $first અને $second) નોંધેલું જોઈએ.';
  }

  @override
  String get checkInKeep => 'આમ જ ચાલુ રાખો';

  @override
  String get checkInLess => 'થોડું ઓછું ખાઓ';

  @override
  String get checkInMore => 'થોડું વધારે ખાઓ';

  @override
  String get checkInMove => 'થોડું વધારે હલનચલન કરો';

  @override
  String get checkInMeet => 'પહેલાં લક્ષ્ય પૂરું કરો';

  @override
  String get checkInNumbers => 'તમારાં છેલ્લાં બે અઠવાડિયાં';

  @override
  String checkInDown(String weight) {
    return 'એક અઠવાડિયામાં તમારું સરેરાશ વજન $weight ઘટ્યું.';
  }

  @override
  String checkInUp(String weight) {
    return 'એક અઠવાડિયામાં તમારું સરેરાશ વજન $weight વધ્યું.';
  }

  @override
  String get checkInSame => 'તમારું સરેરાશ વજન એટલું જ રહ્યું.';

  @override
  String checkInWaist(String length) {
    return 'તમારી કમર $length ઘટી છે.';
  }

  @override
  String get checkInWhyKeep =>
      'આ તમારા લક્ષ્ય પ્રમાણે છે, એટલે કંઈ બદલવાની જરૂર નથી.';

  @override
  String get checkInWhyStuck =>
      'તમે તમારું લક્ષ્ય પૂરું કર્યું, પણ એનાથી વજન ખાસ ઘટતું નથી. પ્રોટીન એટલું જ રહે છે, કાર્બ્સ અને ચરબી થોડાં ઘટે છે.';

  @override
  String get checkInWhyGain =>
      'સ્નાયુ વધી શકે એના કરતાં આ ઝડપ વધારે છે. પ્રોટીન એટલું જ રહે છે, કાર્બ્સ અને ચરબી થોડાં ઘટે છે.';

  @override
  String get checkInWhyKeepLess =>
      'તમારે વજન લગભગ એટલું જ રાખવું છે. પ્રોટીન એટલું જ રહે છે, કાર્બ્સ અને ચરબી થોડાં ઘટે છે.';

  @override
  String get checkInWhyFast =>
      'આ ઝડપ એટલી વધારે છે કે તમારા સ્નાયુ પણ ઘટી શકે છે. થોડો વધુ ખોરાક એને જાળવવામાં મદદ કરે છે.';

  @override
  String get checkInWhySlow =>
      'સ્નાયુ સારા એવા વધારવા માટે આ બહુ ધીમું છે. થોડો વધુ ખોરાક મદદ કરે છે.';

  @override
  String get checkInWhyMove =>
      'તમારું લક્ષ્ય પહેલેથી જ સૌથી ઓછી સલામત માત્રા પર છે. રોજ લગભગ 2,000 પગલાં વધુ ચાલો, અથવા અઠવાડિયામાં બે વાર 30 મિનિટ આરામથી ચાલી જુઓ.';

  @override
  String checkInWhyMeet(String eaten, String goal) {
    return 'તમે રોજ $eaten kcal ખાધી અને તમારું લક્ષ્ય $goal છે. એને બદલતા પહેલાં બે અઠવાડિયાં એની વધુ નજીક પહોંચવાનો પ્રયાસ કરો.';
  }

  @override
  String get checkInAverage => 'સરેરાશ વજન';

  @override
  String checkInWeights(String before, String after) {
    return '$before, પછી $after';
  }

  @override
  String get checkInEaten => 'તમે રોજ ખાધું';

  @override
  String get checkInUses => 'તમારું શરીર રોજ વાપરે છે, લગભગ';

  @override
  String checkInSet(String kcal) {
    return 'લક્ષ્ય $kcal kcal સેટ કરો';
  }

  @override
  String get checkInStay => 'મારું લક્ષ્ય એ જ રાખો';

  @override
  String get checkInNote =>
      'તમે જે નોંધ્યું એના પરથી આ ફોન પર જ ગણેલું. આ અંદાજ છે, તબીબી સલાહ નહીં.';

  @override
  String get waistAdd => 'તમારી કમરનું માપ ઉમેરો';

  @override
  String get waistNote =>
      'પુરુષો માટે નાભિ પર, સ્ત્રીઓ માટે સૌથી સાંકડા ભાગ પર. સવારે, મહિનામાં એક કે બે વાર.';

  @override
  String waistSaved(String length) {
    return 'કમરનું માપ સાચવ્યું: $length';
  }

  @override
  String waistOn(String length, String day) {
    return '$length, $day';
  }

  @override
  String learnedKcal(String kcal) {
    return 'તમારી પ્રગતિની તપાસમાંથી જાણવા મળેલી રોજની $kcal kcal આમાં ગણેલી છે.';
  }

  @override
  String get guides => 'લેખો';

  @override
  String get guide => 'લેખ';

  @override
  String get guidesIntro =>
      'ખાવા અને ટ્રેનિંગ વિશે ટૂંકા લેખો, એની પાછળના અભ્યાસો સાથે.';

  @override
  String guideMinutes(String n) {
    return 'વાંચવામાં $n મિનિટ';
  }

  @override
  String get guideStudies => 'આની પાછળના અભ્યાસો';

  @override
  String get guideNext => 'હવે પછી';

  @override
  String get guideBoth => 'ચરબી ઘટાડો અને સ્નાયુ વધારો';

  @override
  String get guideCalories => 'કેલરી કેવી રીતે કામ કરે છે';

  @override
  String get guideProtein => 'ભારતીય ખોરાકમાંથી પ્રોટીન';

  @override
  String get guideCarbsFat => 'કાર્બ્સ અને ચરબી';

  @override
  String get guideAround => 'વર્કઆઉટની પહેલાં અને પછી ખાવું';

  @override
  String get guideTraining => 'ટ્રેનિંગ કેવી રીતે કરવી';

  @override
  String get guideCardio => 'કાર્ડિયો અને પગલાં';

  @override
  String get guideSleep => 'ઊંઘ અને તણાવ';

  @override
  String get guideSupplements => 'સપ્લિમેન્ટ્સ';

  @override
  String get guideProgress => 'પ્રગતિ માપવી';

  @override
  String get guidesNote => 'ખાવું, ટ્રેનિંગ, ઊંઘ અને બીજું ઘણું';

  @override
  String get foodPictures => 'ખોરાકના ફોટા ડાઉનલોડ કરો';

  @override
  String get foodPicturesNote =>
      'નાના ફોટા એકસાથે આવે છે, એટલે તમે શું ખાઓ છો એની કોઈને ખબર પડતી નથી. તમે કોઈ ખોરાક ખોલો ત્યારે મોટો ફોટો લોડ થાય છે.';

  @override
  String pictureBy(String author, String licence) {
    return 'ફોટો: $author, $licence';
  }

  @override
  String get pictureCredits => 'ખોરાકના ફોટા કોણે પાડ્યા';

  @override
  String get pictureCreditsIntro =>
      'આ ફોટા Wikimedia Commons ના સ્વયંસેવકો પાસેથી આવે છે. એને નાના કરાયા છે, અને કેટલાકની કિનારીઓ કાપી છે. લાઇસન્સ જોવા માટે કોઈ ફોટા પર ટેપ કરો.';

  @override
  String get leavesFood => 'તમે કયા ખોરાકનો ફોટો ખોલો છો';

  @override
  String get foodDatabase => 'ખોરાકનો ડેટાબેઝ';

  @override
  String get foodDatabaseNote => 'દરેક ખોરાક, એના આંકડા અને એનો ફોટો';

  @override
  String get allFoods => 'બધા ખોરાક';

  @override
  String foodCount(int count, String shown) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$shown ખોરાક',
      one: '$count ખોરાક',
    );
    return '$_temp0';
  }

  @override
  String get foodSources => 'સ્રોત';

  @override
  String get foodSourcesNote =>
      'બે સ્રોતમાં એક જ ખોરાક હોય, ત્યારે શોધમાં ઉપરના સ્રોતવાળો દેખાય છે. તમે નોંધેલાં ભોજન જેમ છે એમ જ રહે છે.';

  @override
  String get yourFoods => 'તમારા ખોરાક';

  @override
  String get yourFoodsNote => 'હંમેશાં ચાલુ, હંમેશાં સૌથી પહેલાં';

  @override
  String get indianDishes => 'ભારતીય વાનગીઓ';

  @override
  String get packagedFoods => 'પેકેટવાળા ખોરાક';

  @override
  String get sourceUsdaLong => 'USDA નો ખોરાક ડેટા';

  @override
  String moveUp(String name) {
    return '$name ઉપર ખસેડો';
  }

  @override
  String moveDown(String name) {
    return '$name નીચે ખસેડો';
  }

  @override
  String get pictures => 'ફોટા';

  @override
  String get picturesAll => 'બધા ફોટા આ ફોન પર રાખો';

  @override
  String picturesAllNote(String mb) {
    return '$mb MB, Wi-Fi પર વધુ સારું. નવા ફોટા આપમેળે આવતા રહેશે.';
  }

  @override
  String picturesComing(String here, String total) {
    return '$total માંથી $here આવી ગયા';
  }

  @override
  String picturesHere(String total, String mb) {
    return 'બધા $total આવી ગયા, $mb MB';
  }

  @override
  String get picturesStopped =>
      'ડાઉનલોડ અટકી ગયું. તમારું ઇન્ટરનેટ કનેક્શન તપાસો, પછી ફરી પ્રયાસ કરો.';

  @override
  String get picturesLook => 'નવા ફોટા શોધો';

  @override
  String get picturesFresh => 'નવા ફોટા આવી ગયા';

  @override
  String get picturesSame => 'તમારી પાસે સૌથી નવા ફોટા છે';

  @override
  String get picturesFailed =>
      'ફોટા લોડ થયા નહીં. તમારું ઇન્ટરનેટ કનેક્શન તપાસો.';

  @override
  String get picturesDelete => 'મોટા ફોટા ડિલીટ કરો';

  @override
  String get picturesDeleted => 'મોટા ફોટા ડિલીટ થયા';

  @override
  String get nutrientsShown => 'કયાં પોષક તત્ત્વો બતાવવાં';

  @override
  String get nutrientsShownNote =>
      'પ્રોટીન, કાર્બ્સ અને ચરબી ઉપરાંત. આમાંથી કેટલાંક માટે ઘણા ખોરાકનો ડેટા નથી.';

  @override
  String get sugar => 'ખાંડ';

  @override
  String get satFat => 'સંતૃપ્ત ચરબી';

  @override
  String get sodium => 'સોડિયમ';

  @override
  String get filter => 'ફિલ્ટર';

  @override
  String get filterAll => 'બધા';

  @override
  String get filterEdited => 'બદલેલા';

  @override
  String get filterHidden => 'છુપાવેલા';

  @override
  String filtersOn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ફિલ્ટર',
      one: '$count ફિલ્ટર',
    );
    return '$_temp0';
  }

  @override
  String get filterClear => 'ફિલ્ટર કાઢી નાખો';

  @override
  String filterShow(int count, String shown) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$shown ખોરાક બતાવો',
      one: '$count ખોરાક બતાવો',
      zero: 'કોઈ ખોરાક નથી',
    );
    return '$_temp0';
  }

  @override
  String get foodKind => 'ખોરાકનો પ્રકાર';

  @override
  String get foodSource => 'સ્રોત';

  @override
  String get foodOrder => 'ક્રમ';

  @override
  String get orderName => 'નામ';

  @override
  String get orderKcal => 'સૌથી વધુ કેલરી';

  @override
  String get orderProtein => 'સૌથી વધુ પ્રોટીન';

  @override
  String get kindFlatbread => 'રોટલી અને ઢોસા';

  @override
  String get kindBread => 'બ્રેડ';

  @override
  String get kindGrain => 'ભાત અને અનાજ';

  @override
  String get kindCurry => 'દાળ અને કરી';

  @override
  String get kindMeat => 'માંસ';

  @override
  String get kindFish => 'માછલી';

  @override
  String get kindEgg => 'ઈંડાં';

  @override
  String get kindDairy => 'દૂધ અને દહીં';

  @override
  String get kindVegetable => 'શાકભાજી';

  @override
  String get kindFruit => 'ફળ';

  @override
  String get kindNut => 'સૂકો મેવો અને બીજ';

  @override
  String get kindSweet => 'મીઠાઈ';

  @override
  String get kindSnack => 'સ્નેક્સ';

  @override
  String get kindFastFood => 'ફાસ્ટ ફૂડ';

  @override
  String get kindHotDrink => 'ચા અને કૉફી';

  @override
  String get kindDrink => 'ઠંડાં પીણાં';

  @override
  String get kindFat => 'તેલ અને ઘી';

  @override
  String get kindOther => 'અન્ય';

  @override
  String get noFoodsHere => 'અહીં કંઈ નથી';

  @override
  String get noFoodsYours => 'તમે જાતે ઉમેરેલા ખોરાક અહીં દેખાય છે.';

  @override
  String get noFoodsEdited =>
      'કોઈ પણ ખોરાક ખોલો અને એના આંકડા, નામ કે ફોટો બદલવા માટે “ખોરાકમાં ફેરફાર કરો” પર ટેપ કરો.';

  @override
  String get noFoodsFavourites =>
      'કોઈ ખોરાકના સ્ટાર પર ટેપ કરો, પછી એ અહીં મળશે.';

  @override
  String get noFoodsHidden =>
      'તમે છુપાવેલા ખોરાક દરેક યાદી અને શોધમાંથી નીકળી જાય છે, અને અહીં રહે છે.';

  @override
  String get noFoodsFilter =>
      'કોઈ ખોરાક મળ્યો નહીં. ઓછાં ફિલ્ટર કે બીજો શબ્દ અજમાવો.';

  @override
  String get noData => 'ડેટા નથી';

  @override
  String get hideFood => 'છુપાવો';

  @override
  String get unhideFood => 'ફરી બતાવો';

  @override
  String get foodHidden => 'ખોરાક છુપાવ્યો. નોંધેલાં ભોજન એમ જ રહેશે.';

  @override
  String get foodShown => 'ખોરાક પાછો આવી ગયો';

  @override
  String get addToMeal => 'ભોજનમાં ઉમેરો';

  @override
  String get backToOriginal => 'મૂળ પાછું લાવો';

  @override
  String get originalBack => 'મૂળ ખોરાક પાછો આવી ગયો';

  @override
  String get similarFood => 'મળતો આવતો ખોરાક';

  @override
  String updateOldMeals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count જૂનાં ભોજનમાં જુદા આંકડા છે.',
      one: '$count જૂના ભોજનમાં જુદા આંકડા છે.',
    );
    return '$_temp0';
  }

  @override
  String get updateOldMealsYes => 'અપડેટ કરો';

  @override
  String oldMealsUpdated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ભોજન અપડેટ થયાં',
      one: '$count ભોજન અપડેટ થયું',
    );
    return '$_temp0';
  }

  @override
  String get picture => 'ફોટો';

  @override
  String get pictureTake => 'ફોટો લો';

  @override
  String get pictureChoose => 'એપમાંથી પસંદ કરો';

  @override
  String get pictureNone => 'કોઈ ફોટો નહીં';

  @override
  String get pictureUsual => 'સામાન્ય ફોટો';

  @override
  String get pictureYours => 'તમારો ફોટો';

  @override
  String get searchPictures => 'ફોટા શોધો';

  @override
  String get searchPackaged => 'પેકેટવાળા ખોરાક ઑનલાઇન શોધો';

  @override
  String get searchPackagedNote => 'ફક્ત આ શબ્દ Open Food Facts ને મોકલાય છે';

  @override
  String packagedNone(String query) {
    return 'Open Food Facts પાસે “$query” માટે પૂરી માહિતીવાળી કોઈ પ્રોડક્ટ નથી.';
  }

  @override
  String get packagedBusy =>
      'Open Food Facts પર અત્યારે વધુ પડતી શોધ થઈ રહી છે. એક મિનિટ પછી ફરી પ્રયાસ કરો.';

  @override
  String get ukBody =>
      'ઘણા ખોરાકનો ડેટા McCance and Widdowson’s Composition of Foods માંથી આવે છે, જે યુકેની સરકારે પ્રકાશિત કર્યું છે. એમાં જાહેર ક્ષેત્રની (પબ્લિક સેક્ટરની) માહિતી છે, જેનું લાઇસન્સ Open Government Licence v3.0 હેઠળ છે. યુકે આ એપનું સમર્થન કરતું નથી. આ ડેટાના કાર્બ્સમાં ફાઇબર ગણાતું નથી, USDA ના કાર્બ્સમાં ગણાય છે.';

  @override
  String howToDo(String name) {
    return '$name કેવી રીતે કરવું';
  }

  @override
  String figureOf(String name, String muscles) {
    return '$name નું ચિત્ર. $muscles.';
  }

  @override
  String get worksMost => 'સૌથી વધુ કામ';

  @override
  String get helps => 'મદદ';

  @override
  String get youNeed => 'શું જોઈએ';

  @override
  String get gearDumbbell => 'ડમ્બેલ';

  @override
  String get gearBarbell => 'બારબેલ';

  @override
  String get gearMachine => 'મશીન કે કેબલ';

  @override
  String get stopFigure => 'હલનચલન રોકો';

  @override
  String get playFigure => 'હલનચલન બતાવો';

  @override
  String get figureStart => 'શરૂઆત';

  @override
  String get figureEnd => 'અંત';

  @override
  String get tipsUnchecked =>
      'ચિત્ર અને સૂચનો CaloLens એ બનાવ્યાં છે. હજી કોઈ ટ્રેનરે તે તપાસ્યાં નથી.';

  @override
  String get tipsInEnglish => 'સૂચનો હમણાં ફક્ત અંગ્રેજી અને હિન્દીમાં છે.';

  @override
  String get logScan => 'સ્કેન';

  @override
  String get scanTitle => 'પેકેટ સ્કેન કરો';

  @override
  String get scanPoint => 'બારકોડ અથવા પોષણ કોષ્ટક';

  @override
  String get scanPointTable => 'કેમેરા પોષણ કોષ્ટક સામે રાખો';

  @override
  String get scanReading => 'કોષ્ટક વંચાય છે, ફોન સ્થિર રાખો';

  @override
  String get scanReadingPhoto => 'ફોટો વંચાય છે';

  @override
  String get scanReadTable => 'એના બદલે કોષ્ટક વાંચો';

  @override
  String get scanNowTable => 'હવે પોષણ કોષ્ટક';

  @override
  String get scanNotFound =>
      'Open Food Facts માં આ બારકોડ હજી નથી. કેમેરા પોષણ કોષ્ટક સામે રાખો. પછી આ ખોરાક તમારી યાદીમાં રહેશે અને ફરી વાપરી શકાશે.';

  @override
  String get scanNoValues =>
      'Open Food Facts માં આ પ્રોડક્ટ છે, પણ એના પોષણના આંકડા ખૂટે છે કે ખોટા છે. કેમેરા પેકેટ પરના પોષણ કોષ્ટક સામે રાખો.';

  @override
  String get scanTableOffline =>
      'અથવા કેમેરા પોષણ કોષ્ટક સામે રાખો. એ ઇન્ટરનેટ વગર ચાલે છે.';

  @override
  String get scanType => 'આંકડા લખો';

  @override
  String get scanUnclear => 'કોષ્ટક વાંચવું મુશ્કેલ છે';

  @override
  String get scanUnclearTip => 'ફોન નજીક અને સીધો રાખો, ચળકાટથી દૂર.';

  @override
  String scanMissing(String names) {
    return 'મળ્યું નહીં: $names.';
  }

  @override
  String get scanNoTable => 'પોષણ કોષ્ટક મળ્યું નહીં';

  @override
  String get scanNoTableTip =>
      'ફોટામાં આખું કોષ્ટક હોવું જોઈએ, અંગ્રેજીમાં અને સ્પષ્ટ.';

  @override
  String scanReadWith(String provider) {
    return '$provider પાસે વંચાવો';
  }

  @override
  String scanAsking(String provider) {
    return '$provider કોષ્ટક વાંચે છે';
  }

  @override
  String get scanTableRead => 'કોષ્ટક વંચાઈ ગયું';

  @override
  String get scanNumber => 'અથવા બારકોડ લખો';

  @override
  String get scanAgain => 'ફરી સ્કેન કરો';

  @override
  String get scanTableOpen => 'આંકડા તપાસવા ટેપ કરો.';

  @override
  String get scanPrivacy =>
      'કોષ્ટકો આ ફોન પર જ વંચાય છે. ફક્ત બારકોડ નંબર મોકલાય છે, Open Food Facts ને. એનો ડેટા સ્વયંસેવકો પાસેથી આવે છે, એટલે લેબલ સાથે સરખાવી લો.';

  @override
  String get scanRowNote => 'પોષણ કોષ્ટક પરથી આ ફોર્મ ભરે છે';

  @override
  String get labelPhoto => 'પોષણ કોષ્ટક';

  @override
  String get labelPhotoOpen => 'પોષણ કોષ્ટકનો ફોટો, ખોલો';

  @override
  String get labelCompare => 'આંકડા ફોટા સાથે સરખાવી લો.';

  @override
  String labelDoubts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ફોટા સાથે સરખાવો. $count આંકડા તપાસવાના છે.',
      one: 'ફોટા સાથે સરખાવો. 1 આંકડો તપાસવાનો છે.',
    );
    return '$_temp0';
  }

  @override
  String get labelCheck => 'તપાસો';

  @override
  String get labelNotRead => 'વંચાયું નહીં. લખો.';

  @override
  String get hundredMl => '100 ml';

  @override
  String get frontPhoto => 'આગળની બાજુનો ફોટો';

  @override
  String get frontNoName => 'નામ વાંચી શકાયું નહીં. હવે એ જ આ ખોરાકનો ફોટો છે.';

  @override
  String get units => 'માપના એકમ';

  @override
  String get unitsMetric => 'મેટ્રિક';

  @override
  String get unitsUs => 'અમેરિકન';

  @override
  String get lockBackup => 'પાસવર્ડથી લૉક કરો';

  @override
  String get lockBackupOn => 'જેને પાસવર્ડ ખબર હોય તે જ ફાઇલ ખોલી શકે.';

  @override
  String get lockBackupOff => 'જેની પાસે ફાઇલ હોય તે એને વાંચી શકે.';

  @override
  String get backupPhotos => 'ભોજનના ફોટા ઉમેરો';

  @override
  String backupPhotosNote(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ફોટા, આશરે $size',
      one: '1 ફોટો, આશરે $size',
    );
    return '$_temp0';
  }

  @override
  String get backupNoPhotos => 'હજી ભોજનના કોઈ ફોટા સાચવ્યા નથી';

  @override
  String get backupSaving => 'સેવ થઈ રહ્યું છે';

  @override
  String backupSavedOpen(String file) {
    return '$file\nએને સુરક્ષિત જગ્યાએ રાખો. જેની પાસે એ હોય તે એને વાંચી શકે.';
  }

  @override
  String photosRestored(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ફોટા ફરી એમના ભોજન સાથે આવી ગયા.',
      one: '1 ફોટો ફરી એના ભોજન સાથે આવી ગયો.',
    );
    return '$_temp0';
  }

  @override
  String get startSkip => 'છોડી દો';

  @override
  String get startNext => 'આગળ';

  @override
  String get startNotNow => 'હમણાં નહીં';

  @override
  String get startLater => 'પછીથી';

  @override
  String startPageOf(int n, int all) {
    return '$all માંથી પાનું $n';
  }

  @override
  String get startSkipped =>
      'તમારા જવાબો સાચવી લીધા છે. સેટિંગ્સમાંથી ગમે ત્યારે આગળ વધી શકો છો.';

  @override
  String get typeNumber => 'લખવા માટે ટેપ કરો';

  @override
  String get startHello => 'નમસ્તે.';

  @override
  String get startHelloNote =>
      'અમે ત્રણ ટપકાં છીએ અને અમારા થોડા સવાલ છે. દરેક જવાબ પછીથી બદલી શકાય છે.';

  @override
  String get startHaveBackup => 'મારી પાસે બેકઅપ છે';

  @override
  String get startPlate => 'તમારી થાળીમાં શું છે?';

  @override
  String get startPlateNote =>
      'થોડી વાનગીઓ પર ટેપ કરો. ચા પણ ગણાય છે. માફ કરજો.';

  @override
  String startPlateAdd(String food, String kcal) {
    return 'થાળીમાં મૂકો: $food, $kcal kcal';
  }

  @override
  String get startPlateOff => 'છેલ્લી વાનગી હટાવો';

  @override
  String get startAte => 'મેં ખરેખર આ ખાધું';

  @override
  String get startPlaying => 'બસ રમત હતી';

  @override
  String get startAteSaved => 'આ તમારી ડાયરીમાં છે.';

  @override
  String get startKitchen => 'કયું ભોજન ઘર જેવું લાગે છે?';

  @override
  String get startKitchenNote =>
      'આનાથી તમારું ભોજન ઓળખવામાં મદદ મળે છે. બીજું બધું પણ ખાજો.';

  @override
  String get startBothKitchens => 'બંને';

  @override
  String get startAge => 'તમારી ઉંમર કેટલી છે?';

  @override
  String get startAgeNote => 'કેક ફક્ત સજાવટ માટે છે.';

  @override
  String get startYoung =>
      'કૅલરીની ગણતરી ફક્ત પુખ્ત વયના લોકો માટે છે, એટલે એ સવાલો અમે છોડી દઈએ છીએ. બાકીનું બધું તમારા માટે પણ છે.';

  @override
  String get startHeight => 'તમારી ઊંચાઈ કેટલી છે?';

  @override
  String get startHeightNote => 'દરેક પળે વધુ ઊંચા.';

  @override
  String get startWeight => 'તમારું વજન કેટલું છે?';

  @override
  String get startWeightNote => 'શરૂઆત માટે એક આંકડો, બસ એટલું જ.';

  @override
  String get startFat => 'અને શરીરની ચરબી?';

  @override
  String get startFatNote =>
      'અંદાજિત આંકડો પૂરતો છે. તેનાથી યોગ્ય પ્રોટીન નક્કી કરવામાં મદદ મળે છે.';

  @override
  String get startFatEstimate => 'અંદાજ લગાવી આપો';

  @override
  String get startFatChoose => 'પસંદ કરો કે માપો';

  @override
  String get startMove => 'તમે કેટલું હલનચલન કરો છો?';

  @override
  String get startTraining => 'શું તમે વેઇટ ટ્રેનિંગ કરો છો?';

  @override
  String get startTrainingNote => 'શાકની થેલીઓ ગણાતી નથી. હજી સુધી.';

  @override
  String startTrainingDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'અઠવાડિયામાં $days દિવસ',
      zero: 'હાલમાં નહીં',
    );
    return '$_temp0';
  }

  @override
  String get startPlan => 'વર્કઆઉટ પ્લાન જોઈએ છે?';

  @override
  String get startPlanNote => 'કયા દિવસે શું કરવું તે આ જણાવે છે.';

  @override
  String get startPlanFits => 'તમારા દિવસોને બંધબેસતો';

  @override
  String get startPlanTake => 'આ પ્લાન શરૂ કરો';

  @override
  String get startNoPlan => 'પ્લાન નથી જોઈતો';

  @override
  String get startAim => 'તમને શું જોઈએ છે?';

  @override
  String get startOwnNumber => 'મારો પોતાનો આંકડો છે';

  @override
  String get startCalculate => 'મારા માટે ગણતરી કરો';

  @override
  String get startOwnNote => 'સામાન્ય દિવસે તમે જેટલી કૅલરી ખાવા માગો છો તે.';

  @override
  String get startGoal => 'તમારો દિવસ એક આંકડામાં';

  @override
  String get startApp => 'તમારી રીતે ગોઠવો';

  @override
  String get startAppNote => 'ત્રણ સ્વિચ, દરેક ટપકાની એક.';

  @override
  String get startLock => 'બેકઅપ ફાઇલો લૉક કરો';

  @override
  String get startAi => 'બોલો અથવા ફોટો લો';

  @override
  String get startAiNote =>
      'એક વાક્ય કે ફોટામાંથી ભોજન નોંધાઈ જાય છે. તે માટે કોઈ AI સેવાની કી જોઈએ. તમે જે મોકલો એટલું જ તેને મળે છે.';

  @override
  String get startAiConnect => 'જોડો';

  @override
  String startAiConnected(String name) {
    return '$name જોડાઈ ગયું છે.';
  }

  @override
  String get startReady => 'બધું તૈયાર.';

  @override
  String get startReadyNote => 'ટપકાં હવે થોડું ઊંઘશે. તમે શરૂ કરી શકો છો.';

  @override
  String get startNoGoal => 'હજી કોઈ લક્ષ્ય નથી. તે સેટિંગ્સમાં મળશે.';

  @override
  String get startAgain => 'શરૂઆત ફરી ચલાવો';

  @override
  String get startAgainNote =>
      'તમારા જવાબો ભરેલા હશે અને તમારું ભોજન જેમનું તેમ રહેશે.';

  @override
  String get logHoldTip =>
      'ટિપ: ઝડપથી પસંદ કરવા “નોંધો” દબાવી રાખો અને આંગળી ઉપર સરકાવો.';

  @override
  String get notifications => 'નોટિફિકેશન';

  @override
  String get notificationsOff => 'બધું બંધ';

  @override
  String get notificationsNote => 'ભોજન, વર્કઆઉટ, વજન અને બેકઅપ';

  @override
  String get notificationsIntro =>
      'રિમાઇન્ડર આ ફોન પર જ બને છે. તમે શું ખાધું કે તમારું વજન કેટલું છે એ એમાં ક્યારેય દેખાતું નથી.';

  @override
  String get remindMeals => 'હજી ન નોંધાયેલાં ભોજન';

  @override
  String get remindMealsNote => 'ભોજન હજી ખાલી હોય તો જ';

  @override
  String remindAt(String time) {
    return '$time વાગ્યે';
  }

  @override
  String remindUsual(String time) {
    return '$time વાગ્યે, તમારા રોજના સમય પછી';
  }

  @override
  String get remindNever => 'આ ભોજન તમે નોંધતા નથી';

  @override
  String get remindFollow => 'મારા રોજના સમય પ્રમાણે રાખો';

  @override
  String get remindWorkout => 'વર્કઆઉટના દિવસો';

  @override
  String get remindWorkoutNote => 'તમારા પ્લાનના દિવસોમાં';

  @override
  String get remindNoPlan => 'તમે પ્લાન શરૂ કરો ત્યારે ચાલુ થશે';

  @override
  String get remindRest => 'આરામ પૂરો થાય ત્યારે';

  @override
  String get remindRestNote => 'બે સેટ વચ્ચે સંકેત, સ્ક્રીન બંધ હોય ત્યારે પણ';

  @override
  String get remindRestOpen =>
      'એપ ખુલ્લી હોય ત્યારે જ. સ્ક્રીન બંધ હોય ત્યારે પણ સંકેત મળે એ માટે, ફોનમાં ચોક્કસ સમયે સંકેત આપવાની પરવાનગી જોઈએ.';

  @override
  String get remindAllow => 'પરવાનગી આપો';

  @override
  String get remindWeight => 'અઠવાડિયે એક વાર વજન';

  @override
  String get remindWeightNote => '7 દિવસથી વજન ન કર્યું હોય તો જ';

  @override
  String get remindCheckIn => 'દર બે અઠવાડિયે પ્રગતિની તપાસ';

  @override
  String get remindCheckInNote => 'પૂરતાં ભોજન અને વજન નોંધેલાં હોય તો જ';

  @override
  String get remindBackup => 'મહિને એક વાર બેકઅપ';

  @override
  String get remindBackupNote => 'છેલ્લા બેકઅપ પછી નવાં ભોજન હોય તો જ';

  @override
  String get remindBlocked =>
      'તમારો ફોન CaloLens નાં નોટિફિકેશન બતાવતો નથી. ફોનના સેટિંગ્સમાં એની પરવાનગી આપો.';

  @override
  String get remindTest => 'ટેસ્ટ મોકલો';

  @override
  String get remindTestTitle => 'આ એક ટેસ્ટ છે';

  @override
  String get remindTestBody => 'તમારાં રિમાઇન્ડર આવાં દેખાશે.';

  @override
  String get remindMissing => 'રિમાઇન્ડર આવ્યું નહીં?';

  @override
  String get remindMissingBody =>
      'કેટલાક ફોન બેટરી બચાવવા રિમાઇન્ડર રોકી રાખે છે. ફોનના સેટિંગ્સ ખોલો, CaloLens પસંદ કરો અને એને જાતે શરૂ થવાની અને બેટરીની મર્યાદા વિના ચાલવાની પરવાનગી આપો. રિમાઇન્ડર એક કલાક સુધી મોડું પણ આવી શકે છે.';

  @override
  String get noticeMealBody => 'તમે શું ખાધું? બોલો, અથવા ફોટો લો.';

  @override
  String get noticeWorkout => 'વર્કઆઉટનો દિવસ';

  @override
  String noticeWorkoutBody(String name) {
    return 'હવે પછી: $name';
  }

  @override
  String get noticeRest => 'આરામ પૂરો થયો';

  @override
  String get noticeRestBody => 'હવે પછીના સેટનો સમય';

  @override
  String get noticeWeight => 'વજન કરવાનો સમય';

  @override
  String get noticeWeightBody =>
      'અઠવાડિયે એક વાર પૂરતું છે. વજન કઈ તરફ જાય છે એ મહત્ત્વનું છે.';

  @override
  String get noticeCheckIn => 'બે અઠવાડિયાં પૂરાં થયાં';

  @override
  String get noticeCheckInBody => 'તમારું લક્ષ્ય કેવું ચાલે છે એ જુઓ.';

  @override
  String get noticeBackup => 'બેકઅપ સાચવો';

  @override
  String get noticeBackupBody => 'તમારી ડાયરી ફક્ત આ ફોન પર છે.';

  @override
  String get startRemind => 'મને ભોજન નોંધવાનું યાદ કરાવો';

  @override
  String restLeft(String time) {
    return 'આરામ: $time';
  }

  @override
  String restOver(String time) {
    return 'આરામ પૂરો થયાને $time';
  }

  @override
  String restLength(String time) {
    return '$time નો આરામ. બદલવા ટેપ કરો.';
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
  String get startNew => 'કેલરી ગણવાનું તમારા માટે નવું છે?';

  @override
  String get startNewYes => 'હા, મને સમજાવો';

  @override
  String get startNewYesNote => '5 નાનાં પેજ';

  @override
  String get startNewNo => 'મેં પહેલાં કેલરી ગણી છે';

  @override
  String get startNewNoNote => 'ફક્ત ભોજન કેવી રીતે નોંધવું એ';

  @override
  String get startEnergy => 'કેલરી એટલે શું?';

  @override
  String get startEnergyNote =>
      'ઊર્જાની એક નાની માત્રા. એ ખોરાકમાંથી મળે છે અને તમારું શરીર એને વાપરે છે, ઊંઘમાં પણ. એપ એને kcal લખે છે.';

  @override
  String get startEnergySame =>
      'એક ચમચી તેલમાં લગભગ એટલી જ ઊર્જા હોય છે જેટલી આમાંથી કોઈ એકમાં:';

  @override
  String get startBalance => 'ઓછું, એટલું જ કે વધારે ખાઓ તો?';

  @override
  String get startBalanceNote =>
      'તમારું શરીર જેટલી ઊર્જા વાપરે છે એની સરખામણીમાં.';

  @override
  String get startLess => 'ઓછું';

  @override
  String get startSame => 'એટલું જ';

  @override
  String get startMore => 'વધારે';

  @override
  String get startLessNote => 'અઠવાડિયાં વીતે એમ તમારું વજન ધીમે ધીમે ઘટે છે.';

  @override
  String get startSameNote => 'તમારું વજન લગભગ એટલું જ રહે છે.';

  @override
  String get startMoreNote => 'અઠવાડિયાં વીતે એમ તમારું વજન ધીમે ધીમે વધે છે.';

  @override
  String get startOneDay =>
      'એક દિવસથી બહુ ઓછો ફરક પડે છે. મીઠા અને પાણીથી પણ વજન વધે-ઘટે છે.';

  @override
  String get startThree => 'અમે પ્રોટીન, કાર્બ્સ અને ચરબી છીએ.';

  @override
  String get startThreeNote =>
      'ખોરાક અમારા મિશ્રણથી બને છે. અમારા રંગ તમને આખી એપમાં દેખાશે.';

  @override
  String get startProtein =>
      'તમારા શરીરને ઘડે છે અને એનું સમારકામ કરે છે. દાળ, દહીં, ઈંડાં, પનીર, માછલી.';

  @override
  String get startCarbs => 'ઝડપથી મળતી ઊર્જા. ભાત, રોટલી, ફળ, ખાંડ.';

  @override
  String get startFatIs => 'થોડી જગ્યામાં ઘણી ઊર્જા. તેલ, ઘી, શિંગ, બદામ.';

  @override
  String get startDay => 'રોજનો એક આંકડો';

  @override
  String get startDayNote =>
      'તમારું લક્ષ્ય કહે છે કે દિવસમાં લગભગ કેટલું ખાવું. આ આંકડો ફક્ત એક ઉદાહરણ છે.';

  @override
  String startDayOf(Object kcal) {
    return '$kcal માંથી';
  }

  @override
  String get startDayWeek =>
      'થોડું વધારે કે ઓછું ચાલે. મહત્ત્વ આખા અઠવાડિયાનું છે, એક દિવસનું નહીં.';

  @override
  String startLog(Object log) {
    return 'ખાધા પછી “$log” પર ટેપ કરો';
  }

  @override
  String get startLogNote =>
      'એ એપમાં સૌથી નીચે આવેલું લીલું બટન છે. અહીં અજમાવી જુઓ. કંઈ સાચવવામાં આવતું નથી.';

  @override
  String get startLogEmpty => 'અહીં હજી કંઈ નથી';

  @override
  String get startWay => 'એક રીત પસંદ કરો';

  @override
  String get startWayNote =>
      'અવાજ અને ફોટા માટે કોઈ AI સેવાની કી જોઈએ. એની વાત પછીથી કરીશું.';

  @override
  String get startCheck => 'તપાસી લો';

  @override
  String get startCheckSaid => 'તમે બોલ્યા: “દાળ અને બે રોટલી.”';

  @override
  String get startCheckPhoto => 'તમે તમારી થાળીનો ફોટો પાડ્યો.';

  @override
  String get startCheckSearch => 'તમે “દાળ” લખ્યું.';

  @override
  String get startCheckScan => 'તમે કેમેરા પેકેટ સામે રાખ્યો.';

  @override
  String get startCheckNote =>
      'કેલરી ખોરાકના કોષ્ટકમાંથી આવે છે. એપમાં કોઈ ખોરાક કે એની માત્રા બદલવા માટે એના પર ટેપ કરો.';

  @override
  String get startLogged => 'બસ, આટલું જ.';

  @override
  String get startLoggedNote =>
      'દરેક ભોજન, નાસ્તા અને પીણા પછી આમ જ કરો. કંઈ ન લખવા કરતાં અંદાજ સારો.';

  @override
  String get startOtherWay => 'બીજી રીત અજમાવો';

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
