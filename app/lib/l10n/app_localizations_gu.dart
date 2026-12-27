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
  String get logBarcode => 'બારકોડ';

  @override
  String added(String food) {
    return 'ઉમેર્યું: $food';
  }

  @override
  String get amount => 'માત્રા';

  @override
  String get amountInvalid => '1 g થી 2 kg વચ્ચેની માત્રા લખો.';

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
  String get listening => 'સાંભળી રહ્યાં છીએ. અટકાવવા ટેપ કરો.';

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
  String get barcodeTitle => 'બારકોડ સ્કેન કરો';

  @override
  String get barcodeNumber => 'અથવા નંબર લખો';

  @override
  String get lookUp => 'શોધો';

  @override
  String get barcodeInvalid => 'ખોરાકના બારકોડમાં 8 થી 14 આંકડા હોય છે.';

  @override
  String get barcodeNotFound =>
      'Open Food Facts પાસે આ હજી નથી. એના લેબલ પરથી આંકડા લખી લો, પછી તમે એને ફરી ગમે ત્યારે વાપરી શકશો.';

  @override
  String get barcodeIncomplete =>
      'Open Food Facts પાસે આ પ્રોડક્ટ છે, પણ એના પોષણના આંકડા નથી અથવા ખોટા છે.';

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
  String get barcodePrivacy =>
      'ફક્ત બારકોડ નંબર મોકલાય છે, Open Food Facts ને. એનો ડેટા સ્વયંસેવકો પાસેથી આવે છે, એટલે લેબલ સાથે સરખાવી લો.';

  @override
  String get addFromLabel => 'લેબલ પરથી ઉમેરો';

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
    return '$least થી $most kg વચ્ચેનું વજન લખો.';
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
  String get backupIntro =>
      'સાચવી રાખવા કે નવા ફોનમાં લઈ જવા માટે એક લૉક કરેલી ફાઇલ.';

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
  String get barcodeLookup => 'બારકોડ ઑનલાઇન શોધો';

  @override
  String get barcodeLookupNote => 'બારકોડ નંબર Open Food Facts ને મોકલે છે';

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
      'સાદા ખોરાકનો ડેટા અમેરિકાના કૃષિ વિભાગ (USDA) પાસેથી આવે છે. આ ડેટા પબ્લિક ડોમેનમાં છે (CC0). USDA આ એપનું સમર્થન કરતું નથી.';

  @override
  String get recipesTitle => 'CaloLens ની રેસિપી';

  @override
  String get recipesBody =>
      'ભારતીય વાનગીઓની ગણતરી અમારી પોતાની રેસિપી અને USDA ની સામગ્રી પરથી થઈ છે. આ પહેલા ડ્રાફ્ટ છે, જેને હજી કોઈએ વજન કરીને તપાસ્યા નથી. તમારી રસોઈ ઘણી અલગ હોઈ શકે, સૌથી વધુ તેલમાં.';

  @override
  String get offBody =>
      'સ્કેન કરેલી પ્રોડક્ટનો ડેટા Open Food Facts અને એના સ્વયંસેવકો પાસેથી Open Database License (ODbL) હેઠળ આવે છે. એને બીજા ખોરાકથી અલગ રખાય છે.';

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
  String get welcomeTitle => 'બોલો.\nફોટો લો.';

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
  String get connectSarvam => 'ફોટા અને બોલવા માટે AI';

  @override
  String get connectSarvamNote => 'મરજિયાત, Sarvam AI ની કી સાથે';

  @override
  String get previewLabel =>
      'ડાયરીની એક ઝલક: આજે 615 kcal ખાધી, સવારના નાસ્તા અને બપોરના ભોજન સાથે. આસપાસનાં સ્ટિકર પર લખ્યું છે: 2 ઇડલી, દાળ અને ભાત, અને વત્તા 118 kcal.';

  @override
  String get previewBreakfast => 'ઇડલી, સાંભાર';

  @override
  String get previewLunch => 'દાળ તડકા, ભાત';

  @override
  String get previewSay => '2 ઇડલી';

  @override
  String get previewSnap => 'દાળ અને ભાત';

  @override
  String get previewAdd => '+118 kcal';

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
  String get pointAtBarcode => 'કેમેરા બારકોડ સામે રાખો';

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
  String get barcodeNotFoundTitle => 'મળ્યું નહીં';

  @override
  String get barcodeNoValues => 'આંકડા ખૂટે છે';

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
      'વાનગીઓ અમારી પોતાની રેસિપી પરથી છે, જે હજી ડ્રાફ્ટ છે. સાદા ખોરાક USDA પાસેથી આવે છે.';

  @override
  String get tagYours => 'તમારો';

  @override
  String get tagScanned => 'સ્કેન કરેલો';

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
  String kg(String value) {
    return '$value kg';
  }

  @override
  String get weightFailed => 'તમારું વજન લોડ થયું નહીં.';

  @override
  String get weightFirst => 'તમારું વજન ઉમેરો';

  @override
  String get weightFirstNote => 'સમય સાથે એ કેવી રીતે બદલાય છે એ જુઓ';

  @override
  String weightLess(String kg, String day) {
    return '$day કરતાં $kg kg ઓછું';
  }

  @override
  String weightMore(String kg, String day) {
    return '$day કરતાં $kg kg વધારે';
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
    return 'તમારા વજનનો લાઇન ચાર્ટ. $low થી $high kg વચ્ચેની $count નોંધ.';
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
  String get unitKg => 'kg';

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
  String get backupLeavesOutList => 'ફોટા\nAPI કી\nAI હિસ્ટ્રી';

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
  String get unitCm => 'cm';

  @override
  String get goalNotSaved => 'લક્ષ્ય સાચવ્યું નથી';

  @override
  String goalSavedWeight(String kcal, String kg) {
    return 'તમારું લક્ષ્ય રોજ $kcal kcal છે. વજન સાચવ્યું: $kg kg.';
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
  String get barcodeStays => 'આ ફોન પર જ શોધ્યું. કંઈ મોકલાતું નથી.';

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
  String get photosWhere => 'તમારા ફોટા ફક્ત આ ફોન પર છે. બેકઅપ ફાઇલમાં એ નથી.';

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
      'કોઈ એકાઉન્ટ નથી અને બીજે ક્યાંય કોઈ કૉપી નથી. બેકઅપ એ તમે બનાવેલી ફાઇલ છે, જેનો પાસવર્ડ ફક્ત તમે જાણો છો.';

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
