// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Malayalam (`ml`).
class AppLocalizationsMl extends AppLocalizations {
  AppLocalizationsMl([String locale = 'ml']) : super(locale);

  @override
  String get today => 'ഇന്ന്';

  @override
  String get yesterday => 'ഇന്നലെ';

  @override
  String get diary => 'ഡയറി';

  @override
  String get trends => 'ട്രെൻഡ്സ്';

  @override
  String get settings => 'സെറ്റിങ്സ്';

  @override
  String get slotBreakfast => 'പ്രാതൽ';

  @override
  String get slotLunch => 'ഉച്ചഭക്ഷണം';

  @override
  String get slotSnack => 'ലഘുഭക്ഷണം';

  @override
  String get slotDinner => 'അത്താഴം';

  @override
  String kcal(String value) {
    return '$value kcal';
  }

  @override
  String get protein => 'പ്രോട്ടീൻ';

  @override
  String get carbs => 'അന്നജം';

  @override
  String get fatName => 'കൊഴുപ്പ്';

  @override
  String get fiber => 'നാരുകൾ';

  @override
  String get energy => 'ഊർജം';

  @override
  String unitPiece(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'എണ്ണം',
      one: 'എണ്ണം',
    );
    return '$_temp0';
  }

  @override
  String unitKatori(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'കിണ്ണം',
      one: 'കിണ്ണം',
    );
    return '$_temp0';
  }

  @override
  String unitBowl(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'ബൗൾ',
      one: 'ബൗൾ',
    );
    return '$_temp0';
  }

  @override
  String unitCup(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'കപ്പ്',
      one: 'കപ്പ്',
    );
    return '$_temp0';
  }

  @override
  String unitGlass(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'ഗ്ലാസ്',
      one: 'ഗ്ലാസ്',
    );
    return '$_temp0';
  }

  @override
  String unitPlate(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'പ്ലേറ്റ്',
      one: 'പ്ലേറ്റ്',
    );
    return '$_temp0';
  }

  @override
  String unitLadle(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'തവി',
      one: 'തവി',
    );
    return '$_temp0';
  }

  @override
  String get unitTablespoon => 'ടേബിൾസ്പൂൺ';

  @override
  String get unitTeaspoon => 'ടീസ്പൂൺ';

  @override
  String unitSlice(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'സ്ലൈസ്',
      one: 'സ്ലൈസ്',
    );
    return '$_temp0';
  }

  @override
  String unitServing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'സെർവിങ്',
      one: 'സെർവിങ്',
    );
    return '$_temp0';
  }

  @override
  String get fatNone => 'ഒട്ടുമില്ല';

  @override
  String get fatLittle => 'കുറച്ച്';

  @override
  String get fatNormal => 'സാധാരണ പോലെ';

  @override
  String get fatLots => 'ധാരാളം';

  @override
  String get fatQuestion => 'എണ്ണയോ നെയ്യോ ബട്ടറോ എത്രയുണ്ട്?';

  @override
  String get sourceUsda => 'USDA';

  @override
  String get sourceUk => 'യു.കെ. ഭക്ഷണ ഡാറ്റ';

  @override
  String get sourceRecipe => 'ഞങ്ങളുടെ റെസിപ്പി, ഏകദേശ കണക്ക്';

  @override
  String get sourceOff => 'Open Food Facts';

  @override
  String get sourceUser => 'നിങ്ങളുടെ വിഭവം';

  @override
  String get sourceAi => 'AI-യുടെ ഏകദേശ കണക്ക്';

  @override
  String get cancel => 'റദ്ദാക്കുക';

  @override
  String get save => 'സേവ് ചെയ്യുക';

  @override
  String get done => 'കഴിഞ്ഞു';

  @override
  String get undo => 'പഴയപടിയാക്കുക';

  @override
  String get delete => 'ഡിലീറ്റ് ചെയ്യുക';

  @override
  String get remove => 'നീക്കം ചെയ്യുക';

  @override
  String get add => 'ചേർക്കുക';

  @override
  String get search => 'തിരയുക';

  @override
  String get clear => 'മായ്ക്കുക';

  @override
  String get tryAgain => 'വീണ്ടും ശ്രമിക്കുക';

  @override
  String mealsLogged(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'നേരം ഭക്ഷണം ചേർത്തു',
      one: 'നേരം ഭക്ഷണം ചേർത്തു',
    );
    return '$_temp0';
  }

  @override
  String get setGoal => 'പ്രതിദിന ലക്ഷ്യം വയ്ക്കുക';

  @override
  String copyPreviousDay(int count, String day) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$day ചേർത്ത $count നേരത്തെ ഭക്ഷണം പകർത്തുക',
      one: '$day ചേർത്ത $count നേരത്തെ ഭക്ഷണം പകർത്തുക',
    );
    return '$_temp0';
  }

  @override
  String copied(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count നേരത്തെ ഭക്ഷണം പകർത്തി',
      one: '$count നേരത്തെ ഭക്ഷണം പകർത്തി',
    );
    return '$_temp0';
  }

  @override
  String get logSpeak => 'പറയുക, ടൈപ്പ് ചെയ്യുക';

  @override
  String get logPhoto => 'ഫോട്ടോ';

  @override
  String get logSearch => 'തിരയുക';

  @override
  String added(String food) {
    return '$food ചേർത്തു';
  }

  @override
  String get amount => 'അളവ്';

  @override
  String amountInvalid(String least, String most) {
    return '$least മുതൽ $most വരെയുള്ള ഒരു അളവ് നൽകൂ.';
  }

  @override
  String get addFavourite => 'പ്രിയപ്പെട്ടവയിൽ ചേർക്കുക';

  @override
  String get removeFavourite => 'പ്രിയപ്പെട്ടവയിൽ നിന്ന് നീക്കം ചെയ്യുക';

  @override
  String get searchHint => 'വിഭവങ്ങൾ തിരയുക';

  @override
  String get favourites => 'പ്രിയപ്പെട്ടവ';

  @override
  String get recent => 'ഈയിടെ ചേർത്തവ';

  @override
  String get searchFailed => 'തിരയാൻ കഴിഞ്ഞില്ല.';

  @override
  String noResults(String query) {
    return '“$query” കണ്ടെത്തിയില്ല';
  }

  @override
  String get addOwnFood => 'സ്വന്തം വിഭവം ചേർക്കുക';

  @override
  String get editFood => 'വിഭവം തിരുത്തുക';

  @override
  String get notANumber => 'ഒരു സംഖ്യ നൽകൂ.';

  @override
  String get valuesImplausible =>
      'ഇവയുടെ ആകെ ഭാരം വിഭവത്തിന്റെ ഭാരത്തേക്കാൾ കൂടുതലാണ്. സംഖ്യകൾ പരിശോധിക്കൂ.';

  @override
  String get aiEstimateNote =>
      'ഈ സംഖ്യകൾ AI-യുടെ ഏകദേശ കണക്കാണ്, ഭക്ഷണ ഡാറ്റാബേസിൽ നിന്നുള്ളതല്ല. സേവ് ചെയ്യുന്നതിന് മുൻപ് പരിശോധിക്കൂ.';

  @override
  String get foodName => 'വിഭവത്തിന്റെ പേര്';

  @override
  String get usualMeasure => 'സാധാരണ അളവ്';

  @override
  String get speakTitle => 'പറയുക, അല്ലെങ്കിൽ ടൈപ്പ് ചെയ്യുക';

  @override
  String get speakHint => '2 ഇഡ്ഡലി, സാമ്പാർ, പഞ്ചസാരയിട്ട ഫിൽറ്റർ കോഫി';

  @override
  String get listeningStops =>
      'കേൾക്കുന്നുണ്ട്. നിങ്ങൾ സംസാരം നിർത്തിയാൽ ഇത് തനിയെ നിൽക്കും.';

  @override
  String transcribing(String provider) {
    return '$provider നിങ്ങൾ പറഞ്ഞത് എഴുത്താക്കുന്നു';
  }

  @override
  String analysing(String provider) {
    return '$provider വിഭവങ്ങൾ കണ്ടെത്തുന്നു';
  }

  @override
  String get matching => 'വിഭവങ്ങൾ കണ്ടെത്തുന്നു';

  @override
  String get speakNeedsProvider =>
      'ഇതിന് ഒരു AI സേവനം വേണം. തിരഞ്ഞെടുക്കാൻ ടാപ്പ് ചെയ്യൂ.';

  @override
  String get micDenied =>
      'CaloLens ആപ്പിന് മൈക്രോഫോൺ ഉപയോഗിക്കാൻ അനുവാദമില്ല. ഫോണിന്റെ സെറ്റിങ്സിൽ അനുവദിക്കൂ, അല്ലെങ്കിൽ കഴിച്ചത് ടൈപ്പ് ചെയ്യൂ.';

  @override
  String get micFailed =>
      'വീണ്ടും ശ്രമിക്കൂ, അല്ലെങ്കിൽ കഴിച്ചത് ടൈപ്പ് ചെയ്യൂ.';

  @override
  String get noFoodInText =>
      'അതിൽ വിഭവമൊന്നും കണ്ടെത്തിയില്ല. വിഭവങ്ങളുടെ പേര് പറഞ്ഞുനോക്കൂ, ഉദാഹരണത്തിന് “2 ഇഡ്ഡലിയും സാമ്പാറും”.';

  @override
  String get workOffline => 'ഈ ഫോണിൽ കണ്ടെത്തുക';

  @override
  String get findFoods => 'വിഭവങ്ങൾ കണ്ടെത്തുക';

  @override
  String get staysOnPhone => 'ഈ ഫോണിൽ തന്നെ കണ്ടെത്തി. ഒന്നും അയയ്ക്കുന്നില്ല.';

  @override
  String textGoesTo(String provider) {
    return 'നിങ്ങളുടെ വാക്കുകൾ നിങ്ങളുടെ കീ ഉപയോഗിച്ച് $provider എന്നതിലേക്ക് പോകും.';
  }

  @override
  String get openAiSettings => 'AI സെറ്റിങ്സ് തുറക്കുക';

  @override
  String get photoTitle => 'ഭക്ഷണത്തിന്റെ ഫോട്ടോ';

  @override
  String get camera => 'ക്യാമറ';

  @override
  String get gallery => 'ഗാലറി';

  @override
  String get noteOptional => 'കുറിപ്പ് (വേണമെങ്കിൽ)';

  @override
  String get noteHint => 'നെയ്യിൽ ഉണ്ടാക്കിയത്, പകുതി കഴിച്ചു';

  @override
  String get cameraFailed =>
      'വീണ്ടും ശ്രമിക്കൂ, അല്ലെങ്കിൽ ഗാലറിയിൽ നിന്ന് ഒരു ഫോട്ടോ തിരഞ്ഞെടുക്കൂ.';

  @override
  String get photoUnreadable => 'ഈ ഫയൽ ആപ്പിന് വായിക്കാൻ കഴിയുന്ന ഫോട്ടോ അല്ല.';

  @override
  String get noFoodInPhoto => 'മറ്റൊരു ഫോട്ടോ നോക്കൂ, അല്ലെങ്കിൽ വിഭവം തിരയൂ.';

  @override
  String photoGoesTo(String provider) {
    return 'ഫോട്ടോ നിങ്ങളുടെ കീ ഉപയോഗിച്ച് $provider എന്നതിലേക്ക് പോകും. എടുത്ത സ്ഥലത്തിന്റെ വിവരം അതിൽ ഉണ്ടാകില്ല.';
  }

  @override
  String get mealPhoto => 'നിങ്ങളുടെ ഭക്ഷണത്തിന്റെ ഫോട്ടോ';

  @override
  String get reviewTitle => 'ഭക്ഷണം പരിശോധിക്കുക';

  @override
  String get editMeal => 'ഭക്ഷണം തിരുത്തുക';

  @override
  String pleaseCheck(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count എണ്ണം പരിശോധിക്കണം',
      one: 'പരിശോധിക്കൂ',
    );
    return '$_temp0';
  }

  @override
  String get decisionsFailed =>
      'AI പകുതിയിൽ നിന്നുപോയി, അതിനാൽ എല്ലാ വിഭവങ്ങളും പരിശോധിക്കൂ.';

  @override
  String youSaid(String text) {
    return '“$text”';
  }

  @override
  String get workedOutHere => 'ഈ ഫോണിൽ തന്നെ കണക്കാക്കിയത്';

  @override
  String sentTo(String provider) {
    return 'നിങ്ങളുടെ കീ ഉപയോഗിച്ച് $provider എന്നതിലേക്ക് അയച്ചു';
  }

  @override
  String get addFood => 'വിഭവം ചേർക്കുക';

  @override
  String get photoLimits =>
      'മറഞ്ഞിരിക്കുന്ന എണ്ണയോ അടിയിലുള്ള ഭക്ഷണമോ ഫോട്ടോയിൽ കാണില്ല, അതിനാൽ അളവുകൾ ഏകദേശമാണ്.';

  @override
  String removed(String food) {
    return '$food നീക്കം ചെയ്തു';
  }

  @override
  String get mealDeleted => 'ഭക്ഷണം ഡിലീറ്റ് ചെയ്തു';

  @override
  String get mealNotDeleted => 'ഭക്ഷണം ഡിലീറ്റ് ചെയ്തില്ല. വീണ്ടും ശ്രമിക്കൂ.';

  @override
  String get changeFood => 'വിഭവം മാറ്റുക';

  @override
  String heardAs(String name) {
    return '“$name” എന്നതിൽ നിന്ന്';
  }

  @override
  String askFood(String name) {
    return '“$name” ഇതിൽ ഏതാണ്?';
  }

  @override
  String get somethingElse => 'മറ്റൊന്ന്';

  @override
  String get askAmount => 'എത്ര ഉണ്ടായിരുന്നു?';

  @override
  String get askHidden =>
      'കുറച്ച് മറഞ്ഞിരിക്കുന്നുണ്ടാകാം. എത്ര ഉണ്ടായിരുന്നു?';

  @override
  String noMatch(String name) {
    return '“$name” കണ്ടെത്തിയില്ല';
  }

  @override
  String chooseFirst(String name) {
    return '“$name” ഏത് വിഭവമാണെന്ന് തിരഞ്ഞെടുക്കൂ, അല്ലെങ്കിൽ അത് നീക്കം ചെയ്യൂ.';
  }

  @override
  String askForEstimate(String provider) {
    return '$provider വഴി ഏകദേശ കണക്ക് ചോദിക്കുക';
  }

  @override
  String rangeAndMacros(String low, String high, String protein) {
    return 'മിക്കവാറും $low മുതൽ $high വരെ, $protein g പ്രോട്ടീൻ';
  }

  @override
  String get saveMeal => 'ഭക്ഷണം സേവ് ചെയ്യുക';

  @override
  String get mealMissing => 'ഈ ഭക്ഷണം ഇപ്പോൾ നിങ്ങളുടെ ഡയറിയിൽ ഇല്ല.';

  @override
  String get savedTitle => 'ഭക്ഷണം സേവ് ചെയ്തു';

  @override
  String get writingSummary => 'സംഗ്രഹം എഴുതുന്നു';

  @override
  String writtenBy(String provider) {
    return 'നിങ്ങൾ ശരിവച്ച സംഖ്യകളിൽ നിന്ന് $provider എഴുതിയത്';
  }

  @override
  String get readAloud => 'വായിച്ചുകേൾപ്പിക്കുക';

  @override
  String get preparingVoice => 'ഓഡിയോ തയ്യാറാക്കുന്നു';

  @override
  String summaryPlain(String foods) {
    return 'നിങ്ങൾ ഡയറിയിൽ ചേർത്തത്: $foods.';
  }

  @override
  String summaryTemplate(
    String foods,
    String kcal,
    String protein,
    String carbs,
    String fat,
  ) {
    return '$foods: $kcal kcal, $protein g പ്രോട്ടീൻ, $carbs g അന്നജം, $fat g കൊഴുപ്പ്.';
  }

  @override
  String get lookUp => 'കണ്ടെത്തുക';

  @override
  String get barcodeInvalid => 'ഭക്ഷണ ബാർകോഡിൽ 8 മുതൽ 14 വരെ അക്കങ്ങളുണ്ടാകും.';

  @override
  String get barcodeOffline =>
      'ഇന്റർനെറ്റ് കണക്ഷൻ പരിശോധിക്കൂ. നിങ്ങൾ മുൻപ് സ്കാൻ ചെയ്ത ഉൽപന്നങ്ങൾ ഇന്റർനെറ്റ് ഇല്ലാതെയും കിട്ടും.';

  @override
  String get barcodeUnavailable =>
      'Open Food Facts പ്രതികരിക്കുന്നില്ല. പിന്നീട് വീണ്ടും ശ്രമിക്കൂ.';

  @override
  String get barcodeOff =>
      'ഈ ഉൽപന്നം നിങ്ങളുടെ ഫോണിൽ സേവ് ചെയ്തിട്ടില്ല. ഇത് കണ്ടെത്താൻ ബാർകോഡ് നമ്പർ മാത്രമാണ് Open Food Facts എന്നതിലേക്ക് അയയ്ക്കുന്നത്.';

  @override
  String lastDays(int count) {
    return '$count ദിവസം';
  }

  @override
  String get trendsEmpty =>
      'ഈ പേജ് നിറയാൻ രണ്ടോ മൂന്നോ നേരത്തെ ഭക്ഷണം ഡയറിയിൽ ചേർക്കൂ.';

  @override
  String get weight => 'ഭാരം';

  @override
  String weightInvalid(String least, String most) {
    return '$least മുതൽ $most വരെയുള്ള ഒരു ഭാരം നൽകൂ.';
  }

  @override
  String get goalTitle => 'പ്രതിദിന ലക്ഷ്യം';

  @override
  String get goalCalculate => 'കണക്കാക്കുക';

  @override
  String get goalOwn => 'എന്റെ സംഖ്യ';

  @override
  String get dailyEnergy => 'എന്റെ ലക്ഷ്യം';

  @override
  String get age => 'പ്രായം';

  @override
  String get height => 'ഉയരം';

  @override
  String get sex => 'ലിംഗം';

  @override
  String get sexHelp =>
      'കണക്കുകൂട്ടാൻ മാത്രം. ഉത്തരം നൽകിയില്ലെങ്കിൽ രണ്ടിനും നടുവിലുള്ള സംഖ്യ ഉപയോഗിക്കും.';

  @override
  String get female => 'സ്ത്രീ';

  @override
  String get male => 'പുരുഷൻ';

  @override
  String get preferNotToSay => 'പറയുന്നില്ല';

  @override
  String get activity => 'എന്റെ അധ്വാനവും വ്യായാമവും';

  @override
  String get activitySedentary => 'കൂടുതലും ഇരിപ്പ്';

  @override
  String get pace => 'എനിക്ക് വേണ്ടത്';

  @override
  String get goalAdultsOnly =>
      'ഈ കണക്കുകൂട്ടൽ മുതിർന്നവർക്കുള്ളതാണ്. നിങ്ങൾക്ക് 18 വയസ്സ് തികഞ്ഞിട്ടില്ലെങ്കിൽ, ദയവായി ഒരു ഡോക്ടറോടോ ഡയറ്റീഷ്യനോടോ ചോദിക്കൂ.';

  @override
  String perDay(String kcal) {
    return 'ദിവസം $kcal kcal';
  }

  @override
  String maintenance(String kcal) {
    return 'നിങ്ങളുടെ ശരീരം ദിവസം ഏകദേശം $kcal kcal ഉപയോഗിക്കുന്നുണ്ടാകാം.';
  }

  @override
  String warnFloor(String kcal) {
    return '$kcal kcal എന്നതിലും താഴെയുള്ള ലക്ഷ്യങ്ങൾ ആപ്പ് നിശ്ചയിക്കില്ല. ഇതിലും കുറച്ച് കഴിക്കുന്നത് ഒരു ഡോക്ടറുമായി ചേർന്ന് തീരുമാനിക്കേണ്ട കാര്യമാണ്.';
  }

  @override
  String get warnDeficit =>
      'നിങ്ങളുടെ ശരീരം ഉപയോഗിക്കാൻ സാധ്യതയുള്ളതിലും വളരെ കുറവാണിത്. കുറച്ചുകൂടി പതുക്കെ പോയാൽ തുടർന്നുകൊണ്ടുപോകാൻ എളുപ്പമാണ്.';

  @override
  String get warnUnderweight =>
      'നിങ്ങളുടെ ഉയരത്തിന് നിങ്ങളുടെ ഭാരം ഇപ്പോൾത്തന്നെ കുറവാണ്. ഇനിയും കുറയ്ക്കുന്നതിന് മുൻപ് ദയവായി ഒരു ഡോക്ടറോട് സംസാരിക്കൂ.';

  @override
  String get notMedical =>
      'CaloLens നൽകുന്നത് ഏകദേശ കണക്കുകളാണ്, വൈദ്യോപദേശമല്ല. നിങ്ങൾ ഗർഭിണിയോ രോഗിയോ ആണെങ്കിൽ, അല്ലെങ്കിൽ ഈറ്റിങ് ഡിസോർഡർ (ഭക്ഷണശീല രോഗം) ഉണ്ടായിട്ടുണ്ടെങ്കിൽ, ദയവായി ആദ്യം ഒരു വിദഗ്ധനോട് ചോദിക്കൂ.';

  @override
  String get saveGoal => 'ലക്ഷ്യം സേവ് ചെയ്യുക';

  @override
  String get inUse => 'ഉപയോഗത്തിൽ';

  @override
  String get offlineNow => 'ഈ ഫോൺ മാത്രം';

  @override
  String agreeAgain(String provider) {
    return 'നിങ്ങൾ ഒരിക്കൽക്കൂടി സമ്മതിക്കുന്നതുവരെ $provider കാത്തിരിക്കും';
  }

  @override
  String get customServer => 'നിങ്ങളുടെ സ്വന്തം സെർവർ';

  @override
  String get sarvamNote => 'എല്ലാം ചെയ്യും, ഇന്ത്യൻ ഭാഷകൾക്കായി നിർമിച്ചത്';

  @override
  String get openaiNote => 'ഫോട്ടോയും സംസാരവും, വായിച്ചുകേൾപ്പിക്കില്ല';

  @override
  String get anthropicNote => 'ഫോട്ടോയും എഴുത്തും, സംസാരം ഇല്ല';

  @override
  String get customNote => 'OpenAI രീതിയിൽ പ്രവർത്തിക്കുന്ന ഏത് വിലാസവും';

  @override
  String get sarvamData =>
      'ഫോട്ടോകൾക്ക് Sarvam ഹോസ്റ്റ് ചെയ്യുന്ന ഓപ്പൺ മോഡലുകളാണ് ഉപയോഗിക്കുന്നത്. AI പരിശീലനത്തിന്റെ കാര്യത്തിൽ Sarvam രേഖകൾ തമ്മിൽ യോജിക്കുന്നില്ല. നിങ്ങൾ വേണ്ടെന്ന് അറിയിച്ചില്ലെങ്കിൽ ഉള്ളടക്കം ഉപയോഗിക്കുമെന്ന് സ്വകാര്യതാ നയം പറയുന്നു. നിങ്ങൾ വേണമെന്ന് അറിയിച്ചില്ലെങ്കിൽ ഉപയോഗിക്കില്ലെന്ന് ലൈസൻസ് പറയുന്നു. നിങ്ങളുടെ Sarvam അക്കൗണ്ടിലെ സെറ്റിങ് പരിശോധിക്കൂ.';

  @override
  String get openaiData =>
      'നിങ്ങളുടെ ഡാറ്റ എത്രകാലം സൂക്ഷിക്കണം, എങ്ങനെ ഉപയോഗിക്കണം എന്ന് തീരുമാനിക്കുന്നത് OpenAI കമ്പനിയുടെ സ്വന്തം നിയമങ്ങളാണ്. സമ്മതിക്കുന്നതിന് മുൻപ് അവരുടെ സ്വകാര്യതാ നയം വായിക്കൂ.';

  @override
  String get anthropicData =>
      'നിങ്ങളുടെ ഡാറ്റ എത്രകാലം സൂക്ഷിക്കണം, എങ്ങനെ ഉപയോഗിക്കണം എന്ന് തീരുമാനിക്കുന്നത് Anthropic കമ്പനിയുടെ സ്വന്തം നിയമങ്ങളാണ്. ഡിഫോൾട്ട് മോഡലിന് ഡാറ്റ 30 ദിവസം സൂക്ഷിക്കേണ്ടതുണ്ട്. സമ്മതിക്കുന്നതിന് മുൻപ് അവരുടെ സ്വകാര്യതാ നയം വായിക്കൂ.';

  @override
  String get customData =>
      'ഈ സെർവർ നടത്തുന്നവർക്ക് നിങ്ങൾ അയയ്ക്കുന്നത് വായിക്കാൻ കഴിയും. നിങ്ങൾക്ക് വിശ്വാസമുള്ള സെർവർ മാത്രം ഉപയോഗിക്കൂ.';

  @override
  String get sendsPhoto =>
      'വിശകലനം ചെയ്യാൻ നിങ്ങൾ തിരഞ്ഞെടുക്കുന്ന ഭക്ഷണ ഫോട്ടോകൾ, വലുപ്പം കുറച്ചും സ്ഥലവിവരം ഇല്ലാതെയും';

  @override
  String get sendsVoice =>
      'ശബ്ദ റെക്കോർഡിങ്ങുകൾ, അയച്ച ഉടൻ ഈ ഫോൺ അവ ഡിലീറ്റ് ചെയ്യും';

  @override
  String get sendsNumbers =>
      'നിങ്ങൾ ടൈപ്പ് ചെയ്യുന്നതും നിങ്ങൾ കൂടുതൽ കഴിക്കുന്ന ഭക്ഷണവും. സംഗ്രഹത്തിന്: സേവ് ചെയ്ത ഭക്ഷണം, ആ ദിവസത്തെ ആകെത്തുക, നിങ്ങളുടെ ലക്ഷ്യം';

  @override
  String get neverSends =>
      'നിങ്ങളുടെ ഭാരമോ മറ്റു ദിവസങ്ങളിലെ ഭക്ഷണമോ ഒരിക്കലും അയയ്ക്കില്ല';

  @override
  String get getKey => 'ഒരു കീ എടുക്കുക';

  @override
  String get readPrivacyPolicy => 'സ്വകാര്യതാ നയം';

  @override
  String get serverAddress => 'സെർവർ വിലാസം';

  @override
  String get apiKey => 'API കീ';

  @override
  String get apiKeyOptional => 'API കീ, ഉണ്ടെങ്കിൽ';

  @override
  String get keySaved =>
      'ഒരു കീ സേവ് ചെയ്തിട്ടുണ്ട്. അത് തുടരാൻ ഇവിടം ഒഴിച്ചിടൂ.';

  @override
  String get keyStored =>
      'ഈ ഫോണിന്റെ സുരക്ഷിത സ്റ്റോറേജിൽ മാത്രം സൂക്ഷിക്കുന്നു. ഉപയോഗത്തിനുള്ള പണം നിങ്ങളുടെ AI സേവനം ഈടാക്കും.';

  @override
  String get jobPhoto => 'ഫോട്ടോകൾ';

  @override
  String get jobText => 'വാക്കുകൾ';

  @override
  String get jobPhotoDecision => 'ഫോട്ടോ നോക്കി തിരഞ്ഞെടുക്കൽ';

  @override
  String get jobTextDecision => 'വാക്കുകൾ നോക്കി തിരഞ്ഞെടുക്കൽ';

  @override
  String get jobSummary => 'സംഗ്രഹങ്ങൾ';

  @override
  String get jobSpeech => 'സംസാരം എഴുത്താക്കൽ';

  @override
  String get jobVoice => 'വായിച്ചുകേൾപ്പിക്കൽ';

  @override
  String get adultConfirm => 'എനിക്ക് 18 വയസ്സോ അതിൽ കൂടുതലോ ഉണ്ട്';

  @override
  String consent(String provider) {
    return 'ഈ ഡാറ്റ $provider എന്നതിലേക്ക് അയയ്ക്കാൻ ഞാൻ സമ്മതിക്കുന്നു';
  }

  @override
  String get httpsNeeded => 'https:// എന്ന് തുടങ്ങുന്ന ഒരു വിലാസം നൽകൂ';

  @override
  String get modelNeeded =>
      'ഈ സെർവർ ലിസ്റ്റ് നൽകിയില്ല. ഒരു മോഡലിന്റെ പേര് നൽകൂ.';

  @override
  String get keyNeeded => 'നിങ്ങളുടെ API കീ നൽകൂ.';

  @override
  String get checkingKey => 'കീ പരിശോധിക്കുന്നു';

  @override
  String get checkAndUse => 'കീ പരിശോധിച്ച് ഉപയോഗിക്കുക';

  @override
  String providerReady(String provider) {
    return '$provider തയ്യാറാണ്';
  }

  @override
  String get keyRemoved => 'ഈ ഫോണിൽ നിന്ന് കീ നീക്കം ചെയ്തു';

  @override
  String get removeKey => 'കീയും സമ്മതവും നീക്കം ചെയ്യുക';

  @override
  String errorAuth(String provider) {
    return '$provider ഈ കീ സ്വീകരിച്ചില്ല. കീ പൂർണമാണോ, ഇപ്പോഴും സജീവമാണോ എന്ന് പരിശോധിക്കൂ.';
  }

  @override
  String errorPayment(String provider) {
    return 'നിങ്ങളുടെ $provider അക്കൗണ്ടിൽ ക്രെഡിറ്റ് തീർന്നു.';
  }

  @override
  String errorRateLimited(String provider) {
    return 'നിങ്ങളുടെ അക്കൗണ്ടിൽ നിന്ന് $provider സേവനത്തിന് വളരെയധികം അഭ്യർഥനകൾ കിട്ടുന്നു. ഒരു മിനിറ്റ് കഴിഞ്ഞ് വീണ്ടും ശ്രമിക്കൂ.';
  }

  @override
  String errorModel(String provider) {
    return 'ആപ്പിൽ തിരഞ്ഞെടുത്തിരിക്കുന്ന മോഡൽ $provider തിരിച്ചറിയുന്നില്ല. മറ്റൊന്ന് തിരഞ്ഞെടുക്കൂ.';
  }

  @override
  String errorRefused(String provider) {
    return '$provider ഉത്തരം നൽകാൻ വിസമ്മതിച്ചു. മറ്റൊരു രീതിയിൽ ശ്രമിക്കൂ.';
  }

  @override
  String get errorTooLarge =>
      'ഇത് അയയ്ക്കാൻ പറ്റാത്തത്ര വലുതാണ്. ചെറിയൊരു ഫോട്ടോ നോക്കൂ.';

  @override
  String errorNetwork(String provider) {
    return '$provider എന്നതിലേക്ക് കണക്റ്റ് ചെയ്യാനായില്ല. ഇന്റർനെറ്റ് കണക്ഷൻ പരിശോധിക്കൂ.';
  }

  @override
  String errorTimeout(String provider) {
    return '$provider ഉത്തരം നൽകാൻ വളരെയധികം സമയമെടുത്തു. വീണ്ടും ശ്രമിക്കൂ.';
  }

  @override
  String get errorNoSpeech =>
      'ഫോൺ കുറച്ചുകൂടി അടുത്തുപിടിച്ച് വീണ്ടും ശ്രമിക്കൂ, അല്ലെങ്കിൽ കഴിച്ചത് ടൈപ്പ് ചെയ്യൂ.';

  @override
  String errorBadResponse(String provider) {
    return '$provider നൽകിയ ഉത്തരം ആപ്പിന് ഉപയോഗിക്കാൻ കഴിഞ്ഞില്ല. വീണ്ടും ശ്രമിക്കൂ.';
  }

  @override
  String errorServer(String provider) {
    return '$provider ഇപ്പോൾ ഒരു പ്രശ്നം നേരിടുന്നു. പിന്നീട് വീണ്ടും ശ്രമിക്കൂ.';
  }

  @override
  String get errorNotFood => 'ഈ വിഭവം AI-ക്ക് അറിയില്ല. നിങ്ങൾ തന്നെ ചേർക്കൂ.';

  @override
  String get errorCancelled => 'നിർത്തി.';

  @override
  String get backupTitle => 'ബാക്കപ്പ്';

  @override
  String get backupIntro =>
      'സുരക്ഷിതമായി സൂക്ഷിക്കാനോ പുതിയ ഫോണിലേക്ക് കൊണ്ടുപോകാനോ ഒരൊറ്റ ഫയൽ.';

  @override
  String get passphrase => 'രഹസ്യവാചകം';

  @override
  String get passphraseAgain => 'അതുതന്നെ വീണ്ടും';

  @override
  String passphraseShort(int count) {
    return 'കുറഞ്ഞത് $count അക്ഷരങ്ങൾ ഉപയോഗിക്കൂ.';
  }

  @override
  String get passphraseMismatch => 'രണ്ട് രഹസ്യവാചകങ്ങളും ഒരുപോലെയല്ല.';

  @override
  String get passphraseNeeded => 'ബാക്കപ്പിന്റെ രഹസ്യവാചകം നൽകൂ.';

  @override
  String get passphraseWarning =>
      'രഹസ്യവാചകം നഷ്ടപ്പെട്ടാൽ ആർക്കും അത് വീണ്ടെടുക്കാനാവില്ല. സുരക്ഷിതമായ ഒരിടത്ത് എഴുതിവയ്ക്കൂ.';

  @override
  String get showPassphrase => 'രഹസ്യവാചകം കാണിക്കുക';

  @override
  String get hidePassphrase => 'രഹസ്യവാചകം മറയ്ക്കുക';

  @override
  String get createBackup => 'ഫയൽ സേവ് ചെയ്യുക';

  @override
  String get restoreBackup => 'വീണ്ടെടുക്കുക';

  @override
  String get backupNotABackup =>
      'ഇത് CaloLens ബാക്കപ്പ് അല്ല. മറ്റൊരു ഫയൽ തിരഞ്ഞെടുക്കൂ.';

  @override
  String get backupTooNew =>
      'ഈ ബാക്കപ്പ് ആപ്പിന്റെ പുതിയൊരു പതിപ്പിൽ നിന്നുള്ളതാണ്. ആദ്യം CaloLens അപ്ഡേറ്റ് ചെയ്യൂ.';

  @override
  String get backupWrongPassphrase =>
      'രഹസ്യവാചകം തെറ്റാണ്, അല്ലെങ്കിൽ ഫയലിൽ മാറ്റം വന്നിട്ടുണ്ട്.';

  @override
  String get backupDamaged =>
      'ബാക്കപ്പ് കേടായിരിക്കുന്നു. ഒന്നും മാറ്റിയിട്ടില്ല.';

  @override
  String get summaries => 'സംഗ്രഹങ്ങൾ';

  @override
  String get aiSummaries => 'AI സംഗ്രഹങ്ങൾ';

  @override
  String get aiSummariesNote =>
      'നിങ്ങൾ ശരിവച്ച സംഖ്യകളിൽ നിന്ന് നിങ്ങളുടെ AI സേവനം എഴുതുന്നത്';

  @override
  String get summaryLanguage => 'സംഗ്രഹത്തിന്റെ ഭാഷ';

  @override
  String get foodISeeMost => 'ഞാൻ കൂടുതൽ കഴിക്കുന്ന ഭക്ഷണം';

  @override
  String get southIndian => 'ദക്ഷിണേന്ത്യൻ';

  @override
  String get northIndian => 'ഉത്തരേന്ത്യൻ';

  @override
  String get privacyAndNumbers => 'സ്വകാര്യതയും സംഖ്യകളും';

  @override
  String get hideNumbers => 'സംഖ്യകൾ മറയ്ക്കുക';

  @override
  String get hideNumbersNote => 'കലോറി കാണാതെ കഴിച്ചത് ഡയറിയിൽ ചേർക്കാം';

  @override
  String get keepPhotos => 'ഭക്ഷണ ഫോട്ടോകൾ സൂക്ഷിക്കുക';

  @override
  String get keepPhotosNote =>
      'ഈ ഫോണിൽ മാത്രം. ഓരോന്നും നിങ്ങൾക്ക് ഡിലീറ്റ് ചെയ്യാം.';

  @override
  String get barcodeLookup => 'പാക്കറ്റ് ഭക്ഷണങ്ങൾ ഓൺലൈനിൽ തിരയുക';

  @override
  String get barcodeLookupNote =>
      'ബാർകോഡ് നമ്പറോ നിങ്ങൾ തിരയുന്ന വാക്കോ Open Food Facts എന്നതിലേക്ക് അയയ്ക്കും';

  @override
  String get dataTitle => 'ഡാറ്റ';

  @override
  String get aiActivity => 'AI-ക്ക് അയച്ചത്';

  @override
  String get privacyIntro =>
      'ഈ ലിസ്റ്റ് നിങ്ങളുടെ ഫോണിൽ തന്നെയിരിക്കും. ഫോട്ടോകളും റെക്കോർഡിങ്ങുകളും ഇതിൽ സൂക്ഷിക്കുന്നില്ല.';

  @override
  String get nothingSent => 'ലിസ്റ്റ് ശൂന്യമാണ്.';

  @override
  String requests(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count അഭ്യർഥനകൾ',
      one: '$count അഭ്യർഥന',
    );
    return '$_temp0';
  }

  @override
  String get latestRequests => 'ഏറ്റവും പുതിയ അഭ്യർഥനകൾ';

  @override
  String get failed => 'പരാജയപ്പെട്ടു';

  @override
  String get kindPhoto => 'ഭക്ഷണത്തിന്റെ ഫോട്ടോ';

  @override
  String get kindText => 'ടൈപ്പ് ചെയ്തതോ പറഞ്ഞതോ ആയ വാക്കുകൾ';

  @override
  String get kindDecide => 'ഭക്ഷണത്തെക്കുറിച്ചുള്ള ചോദ്യങ്ങൾ';

  @override
  String get kindSummary => 'സംഗ്രഹത്തിനായി ഭക്ഷണത്തിന്റെ സംഖ്യകൾ';

  @override
  String get kindSpeech => 'ശബ്ദ റെക്കോർഡിങ്';

  @override
  String get kindVoice => 'വായിച്ചുകേൾപ്പിക്കാനുള്ള സംഗ്രഹം';

  @override
  String get kindEstimate => 'ഒരു വിഭവത്തിന്റെ പേര്';

  @override
  String get deleteHistory => 'ഈ ചരിത്രം ഡിലീറ്റ് ചെയ്യുക';

  @override
  String get deleteHistoryBody =>
      'ഇത് ഡിലീറ്റ് ചെയ്താലും, AI സേവനം സൂക്ഷിച്ചിട്ടുണ്ടാകാവുന്നത് ഡിലീറ്റ് ആകില്ല.';

  @override
  String get sourcesTitle => 'ഡാറ്റയും ലൈസൻസുകളും';

  @override
  String get usdaBody =>
      'പല അടിസ്ഥാന ഭക്ഷണസാധനങ്ങളുടെയും വിവരങ്ങൾ യു.എസ്. കൃഷി വകുപ്പിൽ (USDA) നിന്നുള്ളതാണ്. ഈ ഡാറ്റ പൊതുസഞ്ചയത്തിലാണ് (CC0). USDA ഈ ആപ്പിനെ ഔദ്യോഗികമായി പിന്തുണയ്ക്കുന്നില്ല.';

  @override
  String get recipesTitle => 'CaloLens റെസിപ്പികൾ';

  @override
  String get recipesBody =>
      'ഇന്ത്യൻ വിഭവങ്ങൾ ഞങ്ങളുടെ സ്വന്തം റെസിപ്പികളും USDA, യു.കെ. ഡാറ്റയിലെ ചേരുവകളും ഉപയോഗിച്ച് കണക്കാക്കിയതാണ്. ഇവ ആദ്യ കരടുകളാണ്, ആരും ഇതുവരെ തൂക്കിനോക്കി പരിശോധിച്ചിട്ടില്ല. നിങ്ങളുടെ പാചകം വളരെ വ്യത്യസ്തമാകാം, പ്രത്യേകിച്ച് എണ്ണയുടെ കാര്യത്തിൽ.';

  @override
  String get offBody =>
      'പാക്കറ്റ് ഭക്ഷണങ്ങളുടെ വിവരങ്ങൾ Open Food Facts എന്നതിൽ നിന്നും അതിന്റെ സന്നദ്ധപ്രവർത്തകരിൽ നിന്നുമാണ്, Open Database License (ODbL) പ്രകാരം. അവ മറ്റു വിഭവങ്ങളിൽ നിന്ന് വേറിട്ടാണ് സൂക്ഷിക്കുന്നത്.';

  @override
  String get rangesTitle => 'കലോറി റേഞ്ചിനെക്കുറിച്ച്';

  @override
  String get rangesBody =>
      'ഭക്ഷണം പരിശോധിക്കുമ്പോൾ കാണുന്ന റേഞ്ച് ഒരു അനുമാനമാണ്, അളന്നു കണ്ടെത്തിയ പിശകല്ല: തൂക്കിയ ഭക്ഷണത്തിന് ഏകദേശം 10%, വീട്ടിലെ അളവുകൾക്ക് 20%, ടൈപ്പ് ചെയ്തതോ പറഞ്ഞതോ ആയ അളവുകൾക്ക് 25%, ഫോട്ടോകൾക്ക് 35%.';

  @override
  String databaseVersion(String version) {
    return 'ഭക്ഷണ ഡാറ്റാബേസ് $version';
  }

  @override
  String get softwareLicences => 'സോഫ്റ്റ്‌വെയർ ലൈസൻസുകൾ';

  @override
  String get legalese => 'AGPL-3.0 ലൈസൻസിലുള്ള സ്വതന്ത്ര സോഫ്റ്റ്‌വെയർ.';

  @override
  String get welcomeBody =>
      'ഇന്ത്യൻ ഭക്ഷണത്തിന്റെയും മറ്റു ഭക്ഷണങ്ങളുടെയും കലോറി, ഈ ഫോണിൽ എൻക്രിപ്റ്റ് ചെയ്ത്. അക്കൗണ്ട് വേണ്ട, CaloLens സെർവറുമില്ല.';

  @override
  String get quickMatch => 'പെട്ടെന്ന് കണ്ടെത്തൽ';

  @override
  String get quickMatchBody =>
      'ഒരു ഫോട്ടോ നോക്കി ഈ ഫോണിൽ തന്നെ വിഭവങ്ങൾ നിർദേശിക്കും, AI സേവനവും ഇന്റർനെറ്റും ഇല്ലാതെ. ശരിയായ വിഭവവും അളവും നിങ്ങൾ തിരഞ്ഞെടുക്കും.';

  @override
  String get quickMatchAskBody =>
      'ഫയൽ Hugging Face എന്നതിൽ നിന്നാണ് വരുന്നത്, നിങ്ങളുടെ ഫോണിലും അത്രയും സ്ഥലമെടുക്കും. നിങ്ങളുടെ ഡാറ്റ പരിമിതമാണെങ്കിൽ Wi-Fi ഉപയോഗിക്കൂ.';

  @override
  String get quickMatchFailed =>
      'ഡൗൺലോഡ് നിന്നുപോയി. കണക്ഷൻ പരിശോധിക്കൂ, എന്നിട്ട് നിർത്തിയിടത്തുനിന്ന് തുടരൂ.';

  @override
  String quickMatchRemove(int mb) {
    return 'നീക്കം ചെയ്യുക ($mb MB)';
  }

  @override
  String get quickMatchUse => 'ഈ ഫോണിൽ തന്നെ നിർദേശിക്കുക';

  @override
  String get quickMatchPick => 'ഇതിൽ ഏതാണ്?';

  @override
  String get quickMatchBroken =>
      '“പെട്ടെന്ന് കണ്ടെത്തൽ” ഈ ഫോണിൽ പ്രവർത്തിച്ചില്ല. പകരം വിഭവം തിരയൂ.';

  @override
  String get textSource =>
      'പോഷക പട്ടികകൾ വായിക്കുന്നത് PaddlePaddle നിർമിച്ച PP-OCRv6 ഉപയോഗിച്ചാണ്, Apache 2.0 ലൈസൻസിൽ. CaloLens ഇത് ഫോണുകൾക്കായി മാറ്റിയെടുത്തതാണ്.';

  @override
  String get quickMatchSource =>
      'ഫോട്ടോയിൽ നിന്നുള്ള നിർദേശങ്ങൾക്ക് Google നിർമിച്ച SigLIP 2 ആണ് ഉപയോഗിക്കുന്നത്. litert-community ഇത് ഫോണുകൾക്കായി മാറ്റിയെടുത്തതാണ്, Apache 2.0 ലൈസൻസിൽ.';

  @override
  String downloaded(int percent, int mb) {
    return '$mb MB-യിൽ $percent%';
  }

  @override
  String get startFailedTitle => 'നിങ്ങളുടെ ഡയറി തുറന്നില്ല';

  @override
  String get startFailed =>
      'ആപ്പിന്റെ ഡാറ്റ തുറക്കുന്നതിനിടെ എന്തോ പിശകുണ്ടായി. നിങ്ങളുടെ ഡയറിയിൽ മാറ്റമൊന്നും വന്നിട്ടില്ല.';

  @override
  String get startKeyLost =>
      'നിങ്ങളുടെ ഡയറി തുറക്കുന്ന കീ കാണാനില്ല, അല്ലെങ്കിൽ ചേരുന്നില്ല. ഫോൺ റീസ്റ്റാർട്ട് ചെയ്താൽ ചിലപ്പോൾ ശരിയാകും. നിങ്ങളുടെ ഡയറി ഫയലിൽ മാറ്റമൊന്നും വന്നിട്ടില്ല.';

  @override
  String get startOver => 'പുതിയ ഡയറി തുടങ്ങുക';

  @override
  String get startOverTitle => 'പുതിയ ഡയറി തുടങ്ങണോ?';

  @override
  String get startOverBody =>
      'പഴയ ഡയറി ഡിലീറ്റ് ചെയ്യില്ല, മാറ്റിവയ്ക്കുകയേ ഉള്ളൂ. പക്ഷേ ആപ്പിന് ഇനി അത് വായിക്കാൻ കഴിയില്ല. നിങ്ങളുടെ കൈയിൽ ബാക്കപ്പ് ഫയൽ ഉണ്ടെങ്കിൽ, അത് പുതിയ ഡയറിയിലേക്ക് വീണ്ടെടുക്കാം.';

  @override
  String get addAgain => 'വീണ്ടും ചേർക്കുക';

  @override
  String addedMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count വിഭവങ്ങൾ ചേർത്തു',
      one: '$count വിഭവം ചേർത്തു',
    );
    return '$_temp0';
  }

  @override
  String addTo(String slot) {
    return '$slot ആയി ചേർക്കുക';
  }

  @override
  String chosen(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count വിഭവങ്ങൾ',
      one: '$count വിഭവം',
    );
    return '$_temp0';
  }

  @override
  String lessOf(String food) {
    return '$food കുറയ്ക്കുക';
  }

  @override
  String moreOf(String food) {
    return '$food കൂട്ടുക';
  }

  @override
  String quickAdd(String food) {
    return '$food ചേർക്കുക';
  }

  @override
  String quickRemove(String food) {
    return '$food ഒഴിവാക്കുക';
  }

  @override
  String get chooseDay => 'ഒരു ദിവസം തിരഞ്ഞെടുക്കുക';

  @override
  String dayLogged(String day) {
    return '$day, ഭക്ഷണം ചേർത്തിട്ടുണ്ട്';
  }

  @override
  String get setGoalNote => 'ഓരോ ദിവസവും ലക്ഷ്യവുമായി താരതമ്യം ചെയ്യാം';

  @override
  String get tryExample => 'ഇതിലൊന്ന് പരീക്ഷിക്കൂ';

  @override
  String get example1 => '2 ഇഡ്ഡലിയും സാമ്പാറും';

  @override
  String get example2 => 'പരിപ്പുകറിയും 2 ചപ്പാത്തിയും';

  @override
  String get example3 => '1 പ്ലേറ്റ് ചിക്കൻ ബിരിയാണി';

  @override
  String get log => 'ചേർക്കൂ';

  @override
  String ofGrams(String grams) {
    return '/ $grams g';
  }

  @override
  String get eatenToday => 'ഇന്ന് കഴിച്ച kcal';

  @override
  String get eatenThen => 'കഴിച്ച kcal';

  @override
  String kcalLeft(String kcal) {
    return '$kcal kcal ബാക്കി';
  }

  @override
  String kcalOver(String kcal) {
    return '$kcal kcal കൂടുതൽ';
  }

  @override
  String goalOf(String kcal) {
    return 'ലക്ഷ്യം $kcal';
  }

  @override
  String get offlineChoice => 'ഈ ഫോൺ മാത്രം';

  @override
  String get offlineChoiceNote =>
      'ഒന്നും അയയ്ക്കില്ല. ടൈപ്പ് ചെയ്യാം, തിരയാം, സ്കാൻ ചെയ്യാം';

  @override
  String get aiOff => 'AI ഓഫാണ്';

  @override
  String nowInUse(String provider) {
    return '$provider ആണ് ഉപയോഗത്തിൽ';
  }

  @override
  String whatItGets(String provider) {
    return '$provider സ്വീകരിക്കുന്നത്';
  }

  @override
  String get whatServerGets => 'നിങ്ങളുടെ സെർവർ സ്വീകരിക്കുന്നത്';

  @override
  String get yourKey => 'നിങ്ങളുടെ കീ';

  @override
  String get yourServer => 'നിങ്ങളുടെ സെർവർ';

  @override
  String get paste => 'പേസ്റ്റ് ചെയ്യുക';

  @override
  String get nothingToPaste =>
      'പേസ്റ്റ് ചെയ്യാൻ ഒന്നുമില്ല. ആദ്യം നിങ്ങളുടെ കീ കോപ്പി ചെയ്യൂ.';

  @override
  String get showKey => 'കീ കാണിക്കുക';

  @override
  String get hideKey => 'കീ മറയ്ക്കുക';

  @override
  String get modelName => 'മോഡലിന്റെ പേര്';

  @override
  String get modelNameHelp =>
      'നിങ്ങളുടെ സെർവറിന്റെ ലിസ്റ്റിൽ നിന്ന് തിരഞ്ഞെടുക്കാൻ ഇവിടം ഒഴിച്ചിടൂ';

  @override
  String get checkAndSave => 'പരിശോധിച്ച് സേവ് ചെയ്യുക';

  @override
  String get tickBoth => 'തുടരാൻ രണ്ട് ബോക്സിലും ടിക്ക് ചെയ്യൂ';

  @override
  String get startDiary => 'എന്റെ ഡയറി തുടങ്ങുക';

  @override
  String get quickMatchOffer =>
      'ഫോട്ടോയിൽ നിന്ന് വിഭവങ്ങൾ, ഇന്റർനെറ്റ് ഇല്ലാതെ';

  @override
  String get quickMatchOn => 'തയ്യാർ, ഇന്റർനെറ്റ് ഇല്ലാതെ പ്രവർത്തിക്കും';

  @override
  String get quickMatchStopped => 'പൂർത്തിയായിട്ടില്ല';

  @override
  String downloadSize(int mb) {
    return '$mb MB ഡൗൺലോഡ് ചെയ്യുക';
  }

  @override
  String get continueDownload => 'ഡൗൺലോഡ് തുടരുക';

  @override
  String get quickMatchRemoveTitle => '“പെട്ടെന്ന് കണ്ടെത്തൽ” നീക്കം ചെയ്യണോ?';

  @override
  String quickMatchRemoveBody(int mb) {
    return 'വീണ്ടും ഉപയോഗിക്കാൻ $mb MB പിന്നെയും ഡൗൺലോഡ് ചെയ്യേണ്ടിവരും.';
  }

  @override
  String get whatDidYouEat => 'നിങ്ങൾ എന്താണ് കഴിച്ചത്?';

  @override
  String get typeHint =>
      'അല്ലെങ്കിൽ ടൈപ്പ് ചെയ്യൂ, 3 ദോശയും ചട്ണിയും എന്നതുപോലെ';

  @override
  String get speakReady => 'ടാപ്പ് ചെയ്ത് പറയൂ';

  @override
  String get speakReadyNote => 'കഴിച്ചത് എന്താണെന്ന് നിങ്ങളുടെ ഭാഷയിൽ പറയൂ';

  @override
  String secondsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count സെക്കൻഡ് ബാക്കി',
      one: '$count സെക്കൻഡ് ബാക്കി',
    );
    return '$_temp0';
  }

  @override
  String get writingDown => 'എഴുതിയെടുക്കുന്നു';

  @override
  String get speakInstead => 'പകരം സംസാരിക്കുക';

  @override
  String get speakSetUp => 'കഴിച്ചത് പറയുക';

  @override
  String get speakAgain => 'വീണ്ടും പറയുക';

  @override
  String get noMicrophone => 'മൈക്രോഫോൺ ഓഫാണ്';

  @override
  String get photoTipTitle => 'പ്ലേറ്റ് മുഴുവൻ ഫോട്ടോയിൽ വരട്ടെ';

  @override
  String get photoLoading => 'തയ്യാറാക്കുന്നു';

  @override
  String get otherPhoto => 'മറ്റൊരു ഫോട്ടോ തിരഞ്ഞെടുക്കുക';

  @override
  String get newPhoto => 'പുതിയ ഫോട്ടോ എടുക്കുക';

  @override
  String get photoReaders => 'നിങ്ങളുടെ ഫോട്ടോ ആര് നോക്കണം?';

  @override
  String get photoAi => 'ഒരു AI സേവനം';

  @override
  String get photoAiNote =>
      'എല്ലാ വിഭവങ്ങളും അവയുടെ അളവും കണ്ടെത്തും. നിങ്ങളുടെ സ്വന്തം കീ വേണം.';

  @override
  String get searchTheFood => 'വിഭവങ്ങൾ തിരയുക';

  @override
  String get noneOfThese => 'ഇതൊന്നുമല്ലേ? തിരയുക';

  @override
  String get noFoodTitle => 'വിഭവമൊന്നും കണ്ടെത്തിയില്ല';

  @override
  String get cameraClosed => 'ക്യാമറ തുറന്നില്ല';

  @override
  String get lookingUp => 'തിരയുന്നു';

  @override
  String get chooseAmount => 'അളവ് തിരഞ്ഞെടുക്കുക';

  @override
  String get cameraStarting => 'ക്യാമറ തുടങ്ങുന്നു';

  @override
  String get scannerDenied =>
      'CaloLens ആപ്പിന് ക്യാമറ ഉപയോഗിക്കാൻ അനുവാദമില്ല. ഫോണിന്റെ സെറ്റിങ്സിൽ അനുവദിക്കൂ, അല്ലെങ്കിൽ നമ്പർ ടൈപ്പ് ചെയ്യൂ.';

  @override
  String get scannerFailed =>
      'വീണ്ടും ശ്രമിക്കൂ, അല്ലെങ്കിൽ നമ്പർ ടൈപ്പ് ചെയ്യൂ.';

  @override
  String get lightOn => 'ലൈറ്റ് ഓണാക്കുക';

  @override
  String get lightOff => 'ലൈറ്റ് ഓഫാക്കുക';

  @override
  String get barcodeDigits => '8 മുതൽ 14 വരെ അക്കങ്ങൾ';

  @override
  String get barcodeOffTitle => 'ഓൺലൈൻ തിരയൽ ഓഫാണ്';

  @override
  String get barcodeTurnOn => 'ഓണാക്കി തിരയുക';

  @override
  String get failedKey => 'കീ പ്രവർത്തിക്കുന്നില്ല';

  @override
  String get failedCredit => 'ക്രെഡിറ്റ് തീർന്നു';

  @override
  String get failedBusy => 'വളരെയധികം അഭ്യർഥനകൾ';

  @override
  String get failedModel => 'അറിയാത്ത മോഡൽ';

  @override
  String get failedNetwork => 'കണക്ഷൻ ഇല്ല';

  @override
  String get failedSlow => 'വളരെയധികം സമയമെടുത്തു';

  @override
  String get failedSpeech => 'ഒന്നും കേട്ടില്ല';

  @override
  String get failedOther => 'അത് നടന്നില്ല';

  @override
  String quickMatchNote(int mb) {
    return 'AI-യും ഇന്റർനെറ്റും ഇല്ലാതെ ഈ ഫോണിൽ തന്നെ വിഭവങ്ങൾ നിർദേശിക്കും. $mb MB.';
  }

  @override
  String get quickMatchLooking => 'ഈ ഫോണിൽ തിരയുന്നു';

  @override
  String get kcalInMeal => 'ഈ ഭക്ഷണത്തിലെ kcal';

  @override
  String foodsInMeal(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'വിഭവങ്ങൾ ഈ ഭക്ഷണത്തിൽ',
      one: 'വിഭവം ഈ ഭക്ഷണത്തിൽ',
    );
    return '$_temp0';
  }

  @override
  String get foods => 'വിഭവങ്ങൾ';

  @override
  String get mealNotSaved => 'ഭക്ഷണം സേവ് ചെയ്തില്ല';

  @override
  String get changesNotSaved => 'മാറ്റങ്ങൾ സേവ് ചെയ്തില്ല';

  @override
  String get saveFailed => 'ഭക്ഷണം സേവ് ചെയ്തില്ല. വീണ്ടും ശ്രമിക്കൂ.';

  @override
  String fatNote(String level) {
    return 'എണ്ണ അല്ലെങ്കിൽ നെയ്യ്: $level';
  }

  @override
  String ourGuess(String amount) {
    return 'ഞങ്ങളുടെ ഊഹം: $amount';
  }

  @override
  String get otherAmount => 'മറ്റൊരു അളവ്';

  @override
  String get noFoodsLeft =>
      'ഈ ഭക്ഷണത്തിൽ വിഭവങ്ങളൊന്നുമില്ല. സേവ് ചെയ്യാൻ ഒരു വിഭവം ചേർക്കൂ.';

  @override
  String get searchFood => 'ഇത് തിരയുക';

  @override
  String kcalFrom(String foods) {
    return '$foods കഴിച്ചതിലെ kcal';
  }

  @override
  String leftToday(String kcal) {
    return 'ഇന്ന് $kcal kcal ബാക്കി';
  }

  @override
  String noSummary(String reason) {
    return 'ഇത്തവണ സംഗ്രഹമില്ല. $reason';
  }

  @override
  String get stopReading => 'വായന നിർത്തുക';

  @override
  String get kcalUnit => 'kcal';

  @override
  String get searchAnyLanguage => 'ഏത് വിഭവവും, ഏത് ഭാഷയിലും';

  @override
  String get searchAnyLanguageBody =>
      'ഇന്റർനെറ്റ് ഇല്ലാതെയും തിരയാം. ഒന്ന് പരീക്ഷിക്കൂ:';

  @override
  String get tryEnglish => 'idli';

  @override
  String get tryMalayalam => 'ചോറ്';

  @override
  String get tryHindi => 'दाल';

  @override
  String get noResultsBody =>
      'കുറച്ച് അക്ഷരങ്ങൾ മാത്രം നൽകിയോ മറ്റൊരു രീതിയിൽ എഴുതിയോ നോക്കൂ. അല്ലെങ്കിൽ ഒരിക്കൽ ചേർത്താൽ മതി, അടുത്ത തവണ ഇവിടെ കിട്ടും.';

  @override
  String get dishesNote =>
      'പാകം ചെയ്ത വിഭവങ്ങളുടെ വിവരങ്ങൾ ഞങ്ങളുടെ സ്വന്തം റെസിപ്പികളിൽ നിന്നാണ്, അവ ഇപ്പോഴും കരടുകളാണ്. അടിസ്ഥാന ഭക്ഷണസാധനങ്ങളുടേത് USDA, യു.കെ. ഡാറ്റയിൽ നിന്നാണ്.';

  @override
  String get tagYours => 'നിങ്ങളുടേത്';

  @override
  String editNamed(String food) {
    return '$food തിരുത്തുക';
  }

  @override
  String get chosenFoods => 'തിരഞ്ഞെടുത്ത വിഭവങ്ങൾ';

  @override
  String get showChosen => 'തിരഞ്ഞെടുത്ത വിഭവങ്ങൾ കാണിക്കുക';

  @override
  String takenOut(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count വിഭവങ്ങൾ ഒഴിവാക്കി',
      one: '$count വിഭവം ഒഴിവാക്കി',
    );
    return '$_temp0';
  }

  @override
  String get newFood => 'പുതിയ വിഭവം';

  @override
  String get saveFood => 'വിഭവം സേവ് ചെയ്യുക';

  @override
  String get foodDeleted =>
      'വിഭവം ഡിലീറ്റ് ചെയ്തു. ഡയറിയിൽ ചേർത്ത ഭക്ഷണം അതുപോലെയുണ്ടാകും.';

  @override
  String get nameNeeded => 'വിഭവത്തിന് ഒരു പേര് നൽകൂ.';

  @override
  String get kcalNeeded => 'kcal എത്രയെന്ന് നൽകൂ.';

  @override
  String get energyIn => 'ഈ അളവിലെ ഊർജം';

  @override
  String get hundredGrams => '100 g';

  @override
  String oneOf(String unit) {
    return '1 $unit';
  }

  @override
  String oneWeighs(String unit) {
    return 'ഭാരം (1 $unit)';
  }

  @override
  String get usualWeight =>
      'ഇതാണ് സാധാരണ ഭാരം. നിങ്ങളുടേത് വ്യത്യസ്തമാണെങ്കിൽ മാറ്റൂ.';

  @override
  String get energyWorkedOut =>
      'പ്രോട്ടീൻ, അന്നജം, കൊഴുപ്പ് എന്നിവയിൽ നിന്ന് കണക്കാക്കിയത്';

  @override
  String kcalTooHigh(String grams, String max) {
    return '$grams g ഭക്ഷണത്തിൽ പരമാവധി $max kcal മാത്രമേ ഉണ്ടാകൂ.';
  }

  @override
  String isForOne(String unit) {
    return 'ഇത് 1 $unit കണക്കിലാണ്';
  }

  @override
  String get macros => 'പ്രോട്ടീൻ, അന്നജം, കൊഴുപ്പ്';

  @override
  String get optional => 'വേണമെങ്കിൽ മാത്രം';

  @override
  String macrosAddUp(String kcal, String typed) {
    return 'ഇവയെല്ലാം കൂട്ടിയാൽ ഏകദേശം $kcal kcal ആണ്, $typed അല്ല.';
  }

  @override
  String useKcal(String kcal) {
    return '$kcal kcal ഉപയോഗിക്കുക';
  }

  @override
  String get brandAndMeasure => 'ബ്രാൻഡും അളവും';

  @override
  String get brand => 'ബ്രാൻഡ്';

  @override
  String get trendsAverage => 'kcal, ദിവസ ശരാശരി';

  @override
  String get trendsTodayOnly => 'kcal, ഇന്ന് ഇതുവരെ';

  @override
  String trendsOneDay(String day) {
    return 'kcal, $day';
  }

  @override
  String nearGoal(String goal) {
    return '$goal എന്ന നിങ്ങളുടെ ലക്ഷ്യത്തിന് അടുത്താണ്.';
  }

  @override
  String underGoal(String kcal, String goal) {
    return '$goal എന്ന നിങ്ങളുടെ ലക്ഷ്യത്തേക്കാൾ $kcal kcal കുറവാണ്.';
  }

  @override
  String overGoal(String kcal, String goal) {
    return '$goal എന്ന നിങ്ങളുടെ ലക്ഷ്യത്തേക്കാൾ $kcal kcal കൂടുതലാണ്.';
  }

  @override
  String betweenDays(String low, String high) {
    return 'ദിവസമനുസരിച്ച് $low മുതൽ $high kcal വരെ.';
  }

  @override
  String get averageSoon =>
      'ആദ്യത്തെ പൂർണ ദിവസം കഴിഞ്ഞാൽ നിങ്ങളുടെ ശരാശരി കാണാം.';

  @override
  String fromFullDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count പൂർണ ദിവസങ്ങളിലെ കണക്ക്.',
      one: '$count പൂർണ ദിവസത്തെ കണക്ക്.',
    );
    return '$_temp0';
  }

  @override
  String get todayLater => 'ഇന്നത്തെ ദിവസം കഴിഞ്ഞാലേ ഇന്നത്തേത് കണക്കിൽ വരൂ.';

  @override
  String factsSoon(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'ശ്രദ്ധിക്കേണ്ട കാര്യങ്ങൾ കാണാൻ $count ദിവസം കൂടി ഭക്ഷണം ഡയറിയിൽ ചേർക്കൂ.',
      one:
          'ശ്രദ്ധിക്കേണ്ട കാര്യങ്ങൾ കാണാൻ $count ദിവസം കൂടി ഭക്ഷണം ഡയറിയിൽ ചേർക്കൂ.',
    );
    return '$_temp0';
  }

  @override
  String factTarget(int hit, int days) {
    return '$days ദിവസത്തിൽ $hit ദിവസം ലക്ഷ്യത്തിൽ';
  }

  @override
  String factTargetNote(String goal) {
    return '$goal എന്നതിൽ നിന്ന് 10% വരെ വ്യത്യാസം';
  }

  @override
  String factMore(String kcal) {
    return 'ദിവസം $kcal kcal കൂടുതൽ';
  }

  @override
  String factLess(String kcal) {
    return 'ദിവസം $kcal kcal കുറവ്';
  }

  @override
  String factThanBefore(int count) {
    return 'അതിനു മുൻപുള്ള $count ദിവസത്തെ അപേക്ഷിച്ച്';
  }

  @override
  String get factSame => 'ഊർജം ഏകദേശം ഒരുപോലെ';

  @override
  String factAsBefore(int count) {
    return 'അതിനു മുൻപുള്ള $count ദിവസത്തെ അപേക്ഷിച്ച്';
  }

  @override
  String factWeekendMore(String kcal) {
    return 'വാരാന്ത്യത്തിൽ $kcal kcal കൂടുതൽ';
  }

  @override
  String factWeekendLess(String kcal) {
    return 'വാരാന്ത്യത്തിൽ $kcal kcal കുറവ്';
  }

  @override
  String get factWeekendNote => 'മറ്റു ദിവസങ്ങളെ അപേക്ഷിച്ച്';

  @override
  String factHighest(String day) {
    return 'ഏറ്റവും കൂടുതൽ $day';
  }

  @override
  String get factHighestToday => 'ഏറ്റവും കൂടുതൽ ഇന്ന്';

  @override
  String factProtein(String grams) {
    return 'ദിവസം $grams g പ്രോട്ടീൻ';
  }

  @override
  String factProteinShort(String grams) {
    return '$grams g കുറവ്';
  }

  @override
  String get factProteinNear => 'ലക്ഷ്യത്തിന് അടുത്ത്';

  @override
  String get factProteinReached => 'ലക്ഷ്യത്തിലെത്തി';

  @override
  String get touchBar => 'ഒരു ദിവസത്തെ വിവരം കാണാൻ അതിന്റെ ബാറിൽ തൊടൂ';

  @override
  String get notLogged => 'ചേർത്തിട്ടില്ല';

  @override
  String get todaySoFar => 'ഇന്ന് ഇതുവരെ';

  @override
  String get goalWord => 'ലക്ഷ്യം';

  @override
  String get averageWord => 'ശരാശരി';

  @override
  String openDay(String day) {
    return '$day തുറക്കുക';
  }

  @override
  String barsWords(int days, String said, int empty) {
    String _temp0 = intl.Intl.pluralLogic(
      empty,
      locale: localeName,
      other: '$empty ദിവസം ഒന്നും ചേർത്തിട്ടില്ല.',
      one: '$empty ദിവസം ഒന്നും ചേർത്തിട്ടില്ല.',
      zero: 'എല്ലാ ദിവസവും ഭക്ഷണം ചേർത്തിട്ടുണ്ട്.',
    );
    return '$days ദിവസത്തെ ബാർ ചാർട്ട്. $said. $_temp0';
  }

  @override
  String get averageDay => 'ഒരു ശരാശരി ദിവസം';

  @override
  String get macroShare =>
      'നിങ്ങളുടെ ഊർജത്തിൽ ഓരോന്നിന്റെയും പങ്ക് എത്രയോ, അത്രയും അതിന്റെ കാർഡ് നിറയും.';

  @override
  String daysWithMeals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ദിവസം ഭക്ഷണം ചേർത്തു',
      one: 'ദിവസം ഭക്ഷണം ചേർത്തു',
    );
    return '$_temp0';
  }

  @override
  String ofLastDays(int count) {
    return 'കഴിഞ്ഞ $count ദിവസങ്ങളിൽ.';
  }

  @override
  String factInARow(int count) {
    return 'തുടർച്ചയായി $count ദിവസം ചേർത്തു';
  }

  @override
  String get upToToday => 'ഇന്നുവരെ';

  @override
  String get upToYesterday => 'ഇന്നലെ വരെ';

  @override
  String factMost(String meal) {
    return 'കൂടുതൽ തവണ ചേർത്തത് $meal';
  }

  @override
  String onDays(int count) {
    return '$count ദിവസങ്ങളിൽ';
  }

  @override
  String mealCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count നേരത്തെ ഭക്ഷണം',
      one: '$count നേരത്തെ ഭക്ഷണം',
    );
    return '$_temp0';
  }

  @override
  String get trendsEmptyTitle => 'നിങ്ങളുടെ ആഴ്ചയെ അടുത്തറിയൂ';

  @override
  String get lookBack =>
      'കൂടുതൽ പഴയ ദിവസങ്ങൾ നോക്കൂ, അല്ലെങ്കിൽ ഭക്ഷണം ചേർക്കൂ.';

  @override
  String get highestWord => 'ഏറ്റവും കൂടിയ ദിവസം';

  @override
  String get logMeal => 'ഭക്ഷണം ചേർക്കുക';

  @override
  String nothingInDays(int count) {
    return 'കഴിഞ്ഞ $count ദിവസങ്ങളിൽ ഒന്നുമില്ല';
  }

  @override
  String showDays(int count) {
    return '$count ദിവസം കാണിക്കുക';
  }

  @override
  String get trendsFailed =>
      'നിങ്ങളുടെ ദിവസങ്ങൾ ലോഡ് ആയില്ല. നിങ്ങളുടെ ഡയറിയിൽ മാറ്റമൊന്നും വന്നിട്ടില്ല.';

  @override
  String get weightFailed => 'നിങ്ങളുടെ ഭാരം ലോഡ് ആയില്ല.';

  @override
  String get weightFirst => 'നിങ്ങളുടെ ഭാരം ചേർക്കുക';

  @override
  String get weightFirstNote => 'കാലക്രമേണ അത് എങ്ങനെ മാറുന്നുവെന്ന് കാണാം';

  @override
  String weightLess(String weight, String day) {
    return '$day ഉണ്ടായിരുന്നതിനേക്കാൾ $weight കുറവ്';
  }

  @override
  String weightMore(String weight, String day) {
    return '$day ഉണ്ടായിരുന്നതിനേക്കാൾ $weight കൂടുതൽ';
  }

  @override
  String weightSame(String day) {
    return '$day ഉണ്ടായിരുന്നതിന് ഏകദേശം തുല്യം';
  }

  @override
  String get weightNow => 'ഇന്നത്തെ ഭാരം';

  @override
  String get weightChangeToday => 'ഇന്നത്തെ ഭാരം മാറ്റുക';

  @override
  String get weightSaved => 'ഭാരം സേവ് ചെയ്തു';

  @override
  String get weightDeleted => 'ഭാരം ഡിലീറ്റ് ചെയ്തു';

  @override
  String weightDelete(String day) {
    return '$day ചേർത്ത ഭാരം ഡിലീറ്റ് ചെയ്യുക';
  }

  @override
  String weightWords(int count, String low, String high) {
    return 'നിങ്ങളുടെ ഭാരത്തിന്റെ ലൈൻ ചാർട്ട്. $low മുതൽ $high വരെയുള്ള $count രേഖപ്പെടുത്തലുകൾ.';
  }

  @override
  String get goalNotSet => 'ഇതുവരെ വച്ചിട്ടില്ല';

  @override
  String get goalIs => 'എന്റെ പ്രതിദിന ലക്ഷ്യം, kcal കണക്കിൽ';

  @override
  String get goalExample => 'ഒരു ഉദാഹരണം, kcal / ദിവസം';

  @override
  String get goalExampleNote => 'നിങ്ങളുടെ പ്രായവും ഉയരവും ഭാരവും താഴെ നൽകൂ.';

  @override
  String get goalExampleOwn => 'നിങ്ങൾക്ക് വേണ്ട സംഖ്യ നൽകൂ.';

  @override
  String get goalOwnNote => 'ഈ സംഖ്യ നിങ്ങൾ തന്നെ തിരഞ്ഞെടുത്തതാണ്.';

  @override
  String get goalSplit =>
      'സന്തുലിതമായ ഒരു ദിവസം: ഊർജത്തിന്റെ 20% പ്രോട്ടീനിൽ നിന്ന്, 50% അന്നജത്തിൽ നിന്ന്, 30% കൊഴുപ്പിൽ നിന്ന്.';

  @override
  String get forAdults => 'ഈ കണക്കുകൂട്ടൽ മുതിർന്നവർക്കുള്ളതാണ്';

  @override
  String get aboutMe => 'എന്നെക്കുറിച്ച്';

  @override
  String get unitYears => 'വയസ്സ്';

  @override
  String get unitKcal => 'kcal / ദിവസം';

  @override
  String unitHeight(String feet, String inches) {
    return 'cm ($feet ft $inches in)';
  }

  @override
  String get typeYours => 'നിങ്ങളുടേത് ഇവിടെ നൽകൂ.';

  @override
  String typeBetween(String min, String max) {
    return '$min മുതൽ $max വരെയുള്ള ഒരു സംഖ്യ നൽകൂ.';
  }

  @override
  String get aimLose => 'കുറയ്ക്കുക';

  @override
  String get aimKeep => 'നിലനിർത്തുക';

  @override
  String get aimGain => 'കൂട്ടുക';

  @override
  String goalSaved(String kcal) {
    return 'നിങ്ങളുടെ ലക്ഷ്യം ദിവസം $kcal kcal ആണ്';
  }

  @override
  String get removeGoal => 'ലക്ഷ്യം നീക്കം ചെയ്യുക';

  @override
  String get goalRemoved => 'ലക്ഷ്യം നീക്കം ചെയ്തു';

  @override
  String get backupNote =>
      'ഡയറി ഒരു ഫയലായി സേവ് ചെയ്യാം, അല്ലെങ്കിൽ വീണ്ടെടുക്കാം';

  @override
  String get backupSave => 'സേവ് ചെയ്യുക';

  @override
  String get backupRestore => 'വീണ്ടെടുക്കുക';

  @override
  String get backupHolds => 'ഫയലിൽ ഉള്ളത്';

  @override
  String get backupHoldsList =>
      'ഡയറിയും വിഭവങ്ങളും\nലക്ഷ്യവും ഭാരവും\nസെറ്റിങ്സ്';

  @override
  String get backupLeavesOut => 'ഫയലിൽ ഇല്ലാത്തത്';

  @override
  String get backupLeavesOutList => 'API കീകൾ\nAI ചരിത്രം';

  @override
  String get restoreIntro =>
      'ഒരു ബാക്കപ്പ് നിങ്ങളുടെ ഡയറിയിലേക്ക് ചേർക്കും. ഒന്നും ഡിലീറ്റ് ആകില്ല.';

  @override
  String get restoreAdds => 'ചേർക്കുന്നത്';

  @override
  String get restoreAddsList => 'ഭക്ഷണവും വിഭവങ്ങളും\nലക്ഷ്യങ്ങളും ഭാരവും';

  @override
  String get restoreKeeps => 'മാറാതെ നിൽക്കുന്നത്';

  @override
  String get restoreKeepsList =>
      'നിങ്ങൾ പുതുതായി ചേർത്ത ഭക്ഷണം\nനിങ്ങളുടെ API കീകൾ\nനിങ്ങളുടെ ഫോട്ടോകൾ';

  @override
  String get chooseBackup => 'ഫയൽ തിരഞ്ഞെടുക്കുക';

  @override
  String get chooseOtherBackup => 'മറ്റൊരു ഫയൽ തിരഞ്ഞെടുക്കാൻ ടാപ്പ് ചെയ്യൂ';

  @override
  String get passphraseRepeat =>
      'ഒരിക്കൽക്കൂടി ടൈപ്പ് ചെയ്യൂ, അല്ലെങ്കിൽ പരിശോധിക്കാൻ കണ്ണിന്റെ ചിഹ്നത്തിൽ ടാപ്പ് ചെയ്യൂ.';

  @override
  String passphraseHint(int count) {
    return '$count അക്ഷരമോ അതിൽ കൂടുതലോ. ചെറിയൊരു വാചകം നന്നായിരിക്കും.';
  }

  @override
  String passphraseLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count അക്ഷരങ്ങൾ കൂടി വേണം',
      one: '$count അക്ഷരം കൂടി വേണം',
    );
    return '$_temp0';
  }

  @override
  String get passphraseGood =>
      'ഇത്രയും നീളം മതി. നീളം കൂടുന്തോറും സുരക്ഷ കൂടും.';

  @override
  String get backupLocking => 'ലോക്ക് ചെയ്യുന്നു';

  @override
  String get backupOpening => 'തുറക്കുന്നു';

  @override
  String get backupIs => 'നിങ്ങളുടെ ബാക്കപ്പ്';

  @override
  String get backupSavedWord => 'സേവ് ചെയ്തു';

  @override
  String backupSavedNote(String file) {
    return '$file\nഫയലും അതിന്റെ രഹസ്യവാചകവും സുരക്ഷിതമായ രണ്ട് ഇടങ്ങളിൽ സൂക്ഷിക്കൂ.';
  }

  @override
  String mealsRestored(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'നേരത്തെ ഭക്ഷണം വീണ്ടെടുത്തു',
      one: 'നേരത്തെ ഭക്ഷണം വീണ്ടെടുത്തു',
    );
    return '$_temp0';
  }

  @override
  String get backupNothingNew =>
      'ഈ ബാക്കപ്പിലെ എല്ലാ ഭക്ഷണവും വിഭവങ്ങളും നിങ്ങളുടെ ഡയറിയിൽ നേരത്തേതന്നെ ഉണ്ടായിരുന്നു.';

  @override
  String backupUpToDate(int foods) {
    String _temp0 = intl.Intl.pluralLogic(
      foods,
      locale: localeName,
      other: ', നിങ്ങളുടെ സ്വന്തം $foods വിഭവങ്ങൾ ഉൾപ്പെടെ',
      one: ', നിങ്ങളുടെ സ്വന്തം $foods വിഭവം ഉൾപ്പെടെ',
      zero: '',
    );
    return 'നിങ്ങളുടെ ഡയറിയിൽ എല്ലാം ഉണ്ട്$_temp0.';
  }

  @override
  String get aiSummariesOffline =>
      'ആര് എഴുതണമെന്ന് നിങ്ങൾ തിരഞ്ഞെടുത്താൽ തുടങ്ങും';

  @override
  String get foodISeeMostNote => 'തിരയുമ്പോൾ ഈ വിഭവങ്ങൾ ആദ്യം വരും.';

  @override
  String get aiActivityNote =>
      'ഓരോ അഭ്യർഥനയും, Sarvam AI ആണെങ്കിൽ ഏകദേശ ചെലവും';

  @override
  String get requestsSoFar => 'AI അഭ്യർഥനകൾ ഈ ലിസ്റ്റിൽ';

  @override
  String get costSoFar => 'ഈ അഭ്യർഥനകളുടെ ഏകദേശ ചെലവ്';

  @override
  String rupees(String amount) {
    return '₹$amount';
  }

  @override
  String get costNote =>
      'Sarvam മാത്രം, നികുതി കൂട്ടാതെ, 2026 ഡിസംബറിലെ വിലകൾ പ്രകാരം. യഥാർഥ ചെലവ് നിങ്ങളുടെ Sarvam അക്കൗണ്ടിൽ കാണാം.';

  @override
  String get showOlder => 'പഴയ അഭ്യർഥനകൾ കാണിക്കുക';

  @override
  String get historyDeleted => 'ചരിത്രം ഡിലീറ്റ് ചെയ്തു';

  @override
  String get historyFailed => 'ലിസ്റ്റ് വായിക്കാൻ കഴിഞ്ഞില്ല.';

  @override
  String get sourcesIntro =>
      'സംഖ്യകൾ എവിടെ നിന്ന് വരുന്നു, അവ എത്രത്തോളം ഉറപ്പുള്ളതാണ്.';

  @override
  String get barcodeFoundNote =>
      'കണ്ടെത്തി. അളവ് തിരഞ്ഞെടുക്കാൻ ടാപ്പ് ചെയ്യൂ.';

  @override
  String goalMacros(String protein, String carbs, String fat) {
    return '$protein g പ്രോട്ടീൻ, $carbs g അന്നജം, $fat g കൊഴുപ്പ്';
  }

  @override
  String quickMatchAskTitle(int mb) {
    return '$mb MB ഡൗൺലോഡ് ചെയ്യണോ?';
  }

  @override
  String get download => 'ഡൗൺലോഡ്';

  @override
  String get openingDiary => 'നിങ്ങളുടെ ഡയറി തുറക്കുന്നു';

  @override
  String get startFailedAgain =>
      'ഫോൺ റീസ്റ്റാർട്ട് ചെയ്ത് വീണ്ടും ശ്രമിക്കൂ. നിങ്ങളുടെ ഡയറി ഫയലിൽ മാറ്റമൊന്നും വന്നിട്ടില്ല.';

  @override
  String get foodGone => 'ഈ വിഭവം ഇപ്പോൾ നിങ്ങളുടെ ഫോണിൽ ഇല്ല.';

  @override
  String get goBack => 'മടങ്ങുക';

  @override
  String get checkServerAndUse => 'സെർവർ പരിശോധിച്ച് ഉപയോഗിക്കുക';

  @override
  String get checkingServer => 'സെർവർ പരിശോധിക്കുന്നു';

  @override
  String get serverKeyStored =>
      'നിങ്ങളുടെ സെർവർ കീ ചോദിക്കുന്നുണ്ടെങ്കിൽ മാത്രം. ഈ ഫോണിന്റെ സുരക്ഷിത സ്റ്റോറേജിൽ സൂക്ഷിക്കും.';

  @override
  String get removeServer => 'ഈ സെർവർ നീക്കം ചെയ്യുക';

  @override
  String get serverRemoved => 'ഈ ഫോണിൽ നിന്ന് സെർവർ നീക്കം ചെയ്തു';

  @override
  String get adultConfirmed => 'നിങ്ങൾക്ക് 18 വയസ്സോ അതിൽ കൂടുതലോ ഉണ്ട്';

  @override
  String consented(String provider) {
    return 'ഈ ഡാറ്റ $provider എന്നതിലേക്ക് അയയ്ക്കാൻ നിങ്ങൾ സമ്മതിച്ചു';
  }

  @override
  String get quickMatchDamaged =>
      'ഫയൽ കേടായ നിലയിലാണ് എത്തിയത്. വീണ്ടും ഡൗൺലോഡ് ചെയ്യൂ.';

  @override
  String quickMatchFull(int mb) {
    return 'ഈ ഫോണിൽ മതിയായ സ്ഥലമില്ല. $mb MB സ്ഥലം ഉണ്ടാക്കിയ ശേഷം തുടരൂ.';
  }

  @override
  String get cancelDownload => 'ഡൗൺലോഡ് റദ്ദാക്കുക';

  @override
  String get restoreKeepsSettings => 'നിങ്ങളുടെ സെറ്റിങ്സ്';

  @override
  String get goalNotSaved => 'ലക്ഷ്യം സേവ് ചെയ്തില്ല';

  @override
  String goalSavedWeight(String kcal, String weight) {
    return 'നിങ്ങളുടെ ലക്ഷ്യം ദിവസം $kcal kcal ആണ്. ഭാരം സേവ് ചെയ്തു: $weight.';
  }

  @override
  String get todayWord => 'ഇന്ന്';

  @override
  String barsOnly(String day) {
    return '$day മാത്രമേ ഭക്ഷണം ചേർത്തിട്ടുള്ളൂ';
  }

  @override
  String barsOneFull(String day) {
    return 'പൂർണമായ ഒരേയൊരു ദിവസം: $day';
  }

  @override
  String barsEnds(String high, String low) {
    return 'ഏറ്റവും കൂടുതൽ $high, ഏറ്റവും കുറവ് $low';
  }

  @override
  String get barsSame => 'എല്ലാ പൂർണ ദിവസങ്ങളിലും ഒരുപോലെ';

  @override
  String barsMeals(int low, int high) {
    return 'ദിവസം $low മുതൽ $high നേരം വരെ ഭക്ഷണം';
  }

  @override
  String barsMealsSame(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count നേരം ഭക്ഷണം',
      one: '$count നേരം ഭക്ഷണം',
    );
    return 'ദിവസം $_temp0';
  }

  @override
  String get weightAboveZero => '0 g എന്നതിൽ കൂടുതലുള്ള ഒരു ഭാരം നൽകൂ.';

  @override
  String get foodNotSaved => 'വിഭവം സേവ് ചെയ്തില്ല';

  @override
  String get searching => 'തിരയുന്നു';

  @override
  String foodsFound(int count, String query) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count വിഭവങ്ങൾ',
      one: '$count വിഭവം',
    );
    return '“$query” തിരഞ്ഞപ്പോൾ $_temp0 കിട്ടി';
  }

  @override
  String saveMealOpen(int count) {
    return 'ഭക്ഷണം സേവ് ചെയ്യുക, $count എണ്ണം പരിശോധിക്കാനുണ്ട്';
  }

  @override
  String get deleteMeal => 'ഭക്ഷണം ഡിലീറ്റ് ചെയ്യുക';

  @override
  String get savedMealEmpty =>
      'ഈ ഭക്ഷണത്തിൽ വിഭവങ്ങളൊന്നുമില്ല. ഒരു വിഭവം ചേർക്കൂ, അല്ലെങ്കിൽ ഇത് ഡിലീറ്റ് ചെയ്യൂ.';

  @override
  String get whichMeal => 'ഇത് ഏത് നേരത്തെ ഭക്ഷണമാണ്?';

  @override
  String get micFailedTitle => 'മൈക്രോഫോൺ പ്രവർത്തിച്ചില്ല';

  @override
  String get micStarting => 'ഒരു നിമിഷം';

  @override
  String get micStartingNote => 'മൈക്രോഫോൺ തുടങ്ങുന്നു';

  @override
  String get recordingLost =>
      'റെക്കോർഡിങ് ഉപയോഗിക്കാൻ കഴിഞ്ഞില്ല. വീണ്ടും ശ്രമിക്കൂ, അല്ലെങ്കിൽ കഴിച്ചത് ടൈപ്പ് ചെയ്യൂ.';

  @override
  String get speakMore => 'പറഞ്ഞ് ചേർക്കുക';

  @override
  String get openPhoneSettings => 'ഫോൺ സെറ്റിങ്സ് തുറക്കുക';

  @override
  String get noCamera => 'ക്യാമറ ഓഫാണ്';

  @override
  String get cameraDenied =>
      'CaloLens ആപ്പിന് ക്യാമറ ഉപയോഗിക്കാൻ അനുവാദമില്ല. ഫോണിന്റെ സെറ്റിങ്സിൽ അനുവദിക്കൂ, അല്ലെങ്കിൽ ഗാലറിയിൽ നിന്ന് ഒരു ഫോട്ടോ തിരഞ്ഞെടുക്കൂ.';

  @override
  String get galleryClosed => 'ഗാലറി തുറന്നില്ല';

  @override
  String get galleryFailed =>
      'വീണ്ടും ശ്രമിക്കൂ, അല്ലെങ്കിൽ ഒരു ഫോട്ടോ എടുക്കൂ.';

  @override
  String get photoStays =>
      'ഫോട്ടോ നോക്കുന്നത് ഈ ഫോണിൽ തന്നെയാണ്. ഒന്നും അയയ്ക്കുന്നില്ല.';

  @override
  String get appFailed => 'ആപ്പിൽ എന്തോ പിശകുണ്ടായി. വീണ്ടും ശ്രമിക്കൂ.';

  @override
  String photoAsk(String provider) {
    return 'പകരം $provider വഴി ചോദിക്കുക';
  }

  @override
  String dayEmpty(String day) {
    return '$day, ഒന്നും ചേർത്തിട്ടില്ല';
  }

  @override
  String dayKcal(String day, String kcal) {
    return '$day, $kcal kcal';
  }

  @override
  String dayKcalOf(String day, String kcal, String goal) {
    return '$day, $goal kcal ലക്ഷ്യത്തിൽ $kcal kcal';
  }

  @override
  String get whatDidYouEatYesterday => 'ഇന്നലെ നിങ്ങൾ എന്താണ് കഴിച്ചത്?';

  @override
  String whatDidYouEatOn(String day) {
    return '$day നിങ്ങൾ എന്താണ് കഴിച്ചത്?';
  }

  @override
  String foodChanged(String food) {
    return '$food മാറ്റി';
  }

  @override
  String triedTimes(int count) {
    return '$count തവണ ശ്രമിച്ചു.';
  }

  @override
  String get serverNeedsKey =>
      'നിങ്ങളുടെ സെർവർ ഒരു കീ ചോദിക്കുന്നു. അത് ഇവിടെ നൽകൂ.';

  @override
  String get noServerHere =>
      'ഈ വിലാസത്തിൽ AI സേവനം ഇല്ല. വിലാസം മിക്കപ്പോഴും /v1 എന്നാണ് അവസാനിക്കുക.';

  @override
  String setupNotSaved(String provider) {
    return '$provider പ്രവർത്തിക്കുന്നുണ്ട്, പക്ഷേ ഈ ഫോണിന് നിങ്ങളുടെ സജ്ജീകരണം സേവ് ചെയ്യാൻ കഴിഞ്ഞില്ല. വീണ്ടും ശ്രമിക്കൂ.';
  }

  @override
  String get aiNotOpened => 'നിങ്ങളുടെ AI സെറ്റിങ്സ് തുറന്നില്ല.';

  @override
  String get keyNotRemoved => 'കീ നീക്കം ചെയ്തില്ല.';

  @override
  String get serverNotRemoved => 'സെർവർ നീക്കം ചെയ്തില്ല.';

  @override
  String get setupNotRestored => 'പഴയപടിയാക്കാനായില്ല. വീണ്ടും സജ്ജീകരിക്കൂ.';

  @override
  String get backupSaveFailed =>
      'ബാക്കപ്പ് സേവ് ചെയ്തില്ല. വീണ്ടും ശ്രമിക്കൂ, അല്ലെങ്കിൽ മറ്റൊരു സ്ഥലം തിരഞ്ഞെടുക്കൂ.';

  @override
  String get backupReadFailed =>
      'ഫയൽ വായിക്കാൻ കഴിഞ്ഞില്ല. അത് വീണ്ടും തിരഞ്ഞെടുക്കൂ.';

  @override
  String get backupRestoreFailed =>
      'ബാക്കപ്പ് വീണ്ടെടുത്തില്ല. ഒന്നും മാറ്റിയിട്ടില്ല. വീണ്ടും ശ്രമിക്കൂ.';

  @override
  String get backupSaved => 'ബാക്കപ്പ് സേവ് ചെയ്തു';

  @override
  String get backupNotSaved => 'ബാക്കപ്പ് സേവ് ചെയ്തില്ല';

  @override
  String get backupRestored => 'ബാക്കപ്പ് വീണ്ടെടുത്തു';

  @override
  String get backupNotRestored => 'ബാക്കപ്പ് വീണ്ടെടുത്തില്ല';

  @override
  String get openAgain => 'തുറക്കുക';

  @override
  String get shortcutsFailed =>
      'നിങ്ങളുടെ പ്രിയപ്പെട്ടവയും ഈയിടെ ചേർത്ത വിഭവങ്ങളും ലോഡ് ആയില്ല.';

  @override
  String foodsNotAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count വിഭവങ്ങൾ ചേർത്തില്ല',
      one: '$count വിഭവം ചേർത്തില്ല',
    );
    return '$_temp0';
  }

  @override
  String get checkEstimate => 'ഏകദേശ കണക്ക് പരിശോധിക്കുക';

  @override
  String withProtein(String protein) {
    return '$protein g പ്രോട്ടീൻ സഹിതം';
  }

  @override
  String get mealChanged => 'ഭക്ഷണം മാറ്റി';

  @override
  String get micLeftTitle => 'റെക്കോർഡിങ് നിന്നു';

  @override
  String get micLeft =>
      'നിങ്ങൾ ആപ്പിൽ നിന്ന് പുറത്തുപോകുമ്പോഴോ സ്ക്രീൻ ഓഫാകുമ്പോഴോ റെക്കോർഡിങ് അവസാനിക്കും. ഒന്നും അയച്ചിട്ടില്ല.';

  @override
  String get setupLeft => 'സജ്ജീകരണം സേവ് ചെയ്തില്ല';

  @override
  String get photosTitle => 'ഭക്ഷണ ഫോട്ടോകൾ';

  @override
  String get photosNote => 'നിങ്ങൾ ഫോട്ടോ എടുത്ത എല്ലാ ഭക്ഷണവും';

  @override
  String get photosEmpty => 'ഇതുവരെ ഫോട്ടോകളില്ല';

  @override
  String get photosEmptyBody =>
      'ഫോട്ടോ എടുത്ത് ഭക്ഷണം ഡയറിയിൽ ചേർത്താൽ, പിന്നീട് ഇവിടെ കാണാം.';

  @override
  String get photosOff => 'ഫോട്ടോകൾ സൂക്ഷിക്കുന്നില്ല';

  @override
  String get photosOffBody =>
      'ഇത് ഓണാക്കിയാൽ, ഡയറിയിൽ ചേർക്കുന്ന ഓരോ ഭക്ഷണത്തിന്റെയും ഫോട്ടോ ഈ ഫോണിൽ സൂക്ഷിക്കും.';

  @override
  String get photosFailed => 'നിങ്ങളുടെ ഫോട്ടോകൾ വായിക്കാൻ കഴിഞ്ഞില്ല.';

  @override
  String get photosWhere =>
      'നിങ്ങളുടെ ഫോട്ടോകൾ ഈ ഫോണിൽ മാത്രമേയുള്ളൂ. വേണമെങ്കിൽ ബാക്കപ്പിൽ അവയും ചേർക്കാം.';

  @override
  String get photosDeleteAll => 'എല്ലാ ഫോട്ടോകളും ഡിലീറ്റ് ചെയ്യുക';

  @override
  String get photosDeleteAllTitle => 'എല്ലാ ഭക്ഷണ ഫോട്ടോകളും ഡിലീറ്റ് ചെയ്യണോ?';

  @override
  String get photosDeleteAllBody =>
      'ഡയറിയിലെ ഭക്ഷണവും കലോറിയും അതുപോലെയുണ്ടാകും. ഫോട്ടോകൾ തിരികെ കൊണ്ടുവരാൻ കഴിയില്ല.';

  @override
  String get photosDeleted => 'എല്ലാ ഫോട്ടോകളും ഡിലീറ്റ് ചെയ്തു';

  @override
  String get photosNotDeleted =>
      'ഫോട്ടോകൾ ഡിലീറ്റ് ചെയ്തില്ല. വീണ്ടും ശ്രമിക്കൂ.';

  @override
  String get photoDelete => 'ഫോട്ടോ ഡിലീറ്റ് ചെയ്യുക';

  @override
  String get photoDeleted => 'ഫോട്ടോ ഡിലീറ്റ് ചെയ്തു';

  @override
  String get photoNotDeleted => 'ഫോട്ടോ ഡിലീറ്റ് ചെയ്തില്ല. വീണ്ടും ശ്രമിക്കൂ.';

  @override
  String get photoKept => 'ഫോട്ടോ സേവ് ചെയ്തു';

  @override
  String get photoKeptNote => 'നിങ്ങളുടെ എല്ലാ ഭക്ഷണ ഫോട്ടോകളും കാണാം';

  @override
  String get photoOpen => 'നിങ്ങളുടെ ഭക്ഷണത്തിന്റെ ഫോട്ടോ, തുറക്കുക';

  @override
  String photoOf(int n, int count) {
    return 'ഫോട്ടോ $n / $count';
  }

  @override
  String get engineTitle => 'എൻജിൻ';

  @override
  String get engineQuestion => 'ആര് എന്തു ചെയ്യും?';

  @override
  String get engineIntro =>
      'CaloLens ആപ്പിന് സ്വന്തമായി സെർവറോ AI-യോ ഇല്ല. നിങ്ങൾ തിരഞ്ഞെടുക്കുന്ന AI സേവനങ്ങളിലെ നിങ്ങളുടെ അക്കൗണ്ട് വഴിയാണ് ഇത് പ്രവർത്തിക്കുന്നത്. ഓരോ ജോലിയും വെവ്വേറെ സേവനങ്ങൾക്ക് നൽകാം.';

  @override
  String get readAgain => 'വായിച്ച് സമ്മതിക്കുക';

  @override
  String get setupTitle => 'നിങ്ങളുടെ കീകൾക്ക് ചേരുന്നത്';

  @override
  String get setupBest => 'മികച്ച ഫലം';

  @override
  String get setupLow => 'ഏറ്റവും കുറഞ്ഞ വില';

  @override
  String get setupOne => 'ഒരു കമ്പനി മാത്രം';

  @override
  String get setupOneNote => 'എല്ലാം നിങ്ങൾ തിരഞ്ഞെടുക്കുന്ന ഒന്നിലേക്ക് പോകും';

  @override
  String setupOnly(String provider) {
    return '$provider മാത്രം';
  }

  @override
  String get setupOwn => 'നിങ്ങൾ തന്നെ തിരഞ്ഞെടുത്തവ';

  @override
  String setupAll(String provider) {
    return '$provider: എല്ലാം.';
  }

  @override
  String setupAllBut(String provider, String jobs) {
    return '$provider: $jobs ഒഴികെ എല്ലാം.';
  }

  @override
  String setupPart(String provider, String jobs) {
    return '$provider: $jobs.';
  }

  @override
  String setupRest(String provider) {
    return '$provider: ബാക്കിയെല്ലാം.';
  }

  @override
  String andJoin(String first, String last) {
    return '$first, $last';
  }

  @override
  String get jobsTitle => 'എല്ലാ ജോലികളും';

  @override
  String get jobsUnderstand => 'ഭക്ഷണം മനസ്സിലാക്കുക';

  @override
  String get jobsDecide => 'ശരിയായ വിഭവവും അളവും തിരഞ്ഞെടുക്കുക';

  @override
  String get jobsTell => 'അതേക്കുറിച്ച് നിങ്ങളോട് പറയുക';

  @override
  String modelBy(String model, String provider) {
    return '$model, $provider';
  }

  @override
  String get keysTitle => 'നിങ്ങളുടെ കീകൾ';

  @override
  String get keyReady => 'കീ സേവ് ചെയ്തു';

  @override
  String get googleNote => 'ഫോട്ടോ, സംസാരം, വായിച്ചുകേൾപ്പിക്കൽ';

  @override
  String get googleData =>
      'ഈ സേവനം തൊഴിൽപരമോ ബിസിനസ് സംബന്ധമോ ആയ ഉപയോഗത്തിനുള്ളതാണ്, സാധാരണ ഉപഭോക്താക്കൾക്കുള്ളതല്ല, മുതിർന്നവർക്ക് മാത്രമുള്ളതാണ് എന്ന് Google നിബന്ധനകൾ പറയുന്നു. സൗജന്യ കീ ആണെങ്കിൽ, Google അവരുടെ ഉൽപന്നങ്ങൾ മെച്ചപ്പെടുത്താൻ നിങ്ങളുടെ ഫോട്ടോകളും വാക്കുകളും ഉപയോഗിച്ചേക്കാം, ആളുകൾ അവ വായിക്കുകയും ചെയ്തേക്കാം. ബില്ലിങ് ഓണാക്കിയാൽ അങ്ങനെ ചെയ്യില്ല. യൂറോപ്യൻ സാമ്പത്തിക മേഖല (EEA), സ്വിറ്റ്സർലൻഡ്, യു.കെ. എന്നിവിടങ്ങളിൽ ബില്ലിങ് നിർബന്ധമാണ്. സമ്മതിക്കുന്നതിന് മുൻപ് നിബന്ധനകൾ വായിക്കൂ.';

  @override
  String get readTerms => 'നിബന്ധനകൾ വായിക്കുക';

  @override
  String get whichKey => 'ഏത് കീയാണ് എടുക്കേണ്ടത്?';

  @override
  String get whichKeySarvam =>
      'ഒരു കീ: Sarvam AI എല്ലാ ജോലിയും ചെയ്യും, ഇന്ത്യൻ ഭാഷകൾക്കായി നിർമിച്ചതുമാണ്. യഥാർഥ ഭക്ഷണം ഉപയോഗിച്ച് ഞങ്ങൾ പരീക്ഷിച്ചിട്ടുള്ള ഒരേയൊരു AI സേവനം ഇതാണ്.';

  @override
  String get whichKeyGoogle =>
      'ഒരു കീ: Google കമ്പനിയും എല്ലാ ജോലിയും ചെയ്യും, സൗജന്യ പ്ലാനും ഉണ്ട്. സൗജന്യ കീ ആണെങ്കിൽ, നിങ്ങൾ അയയ്ക്കുന്നത് Google ഉപയോഗിച്ചേക്കാം, ആളുകൾ അത് വായിക്കുകയും ചെയ്തേക്കാം.';

  @override
  String get whichKeyTwo =>
      'രണ്ട് കീകൾ: Sarvam AI, Google. ഫോട്ടോകൾ Google നോക്കും, ബാക്കിയെല്ലാം Sarvam AI ചെയ്യും.';

  @override
  String get whichKeyOthers =>
      'OpenAI ഇവിടെ വായിച്ചുകേൾപ്പിക്കില്ല. Anthropic സംസാരവുമായി ബന്ധപ്പെട്ട ഒന്നും ചെയ്യില്ല. രണ്ടും Sarvam AI അല്ലെങ്കിൽ Google കൂടെയുള്ളപ്പോഴാണ് ഏറ്റവും നന്നായി പ്രവർത്തിക്കുക.';

  @override
  String get whichKeyHonest =>
      'AI സേവനങ്ങൾ അവരുടെ മോഡലുകളെക്കുറിച്ച് പറയുന്നതും Sarvam AI ഞങ്ങൾ തന്നെ പരിശോധിച്ചതും അടിസ്ഥാനമാക്കിയാണ് ഈ നിർദേശം. ഫോട്ടോകളുടെ കാര്യത്തിൽ ഞങ്ങൾ AI സേവനങ്ങളെ തമ്മിൽ താരതമ്യം ചെയ്തിട്ടില്ല.';

  @override
  String get howTitle => 'CaloLens പ്രവർത്തിക്കുന്ന വിധം';

  @override
  String get howNote => 'ഫോട്ടോയിൽ നിന്ന് സംഖ്യയിലേക്ക്, പടിപടിയായി';

  @override
  String get jobPhotoAbout =>
      'നിങ്ങളുടെ ഫോട്ടോ നോക്കി ഓരോ വിഭവത്തിന്റെയും പേരും അളവും പറയും.';

  @override
  String get jobTextAbout =>
      'നിങ്ങൾ ടൈപ്പ് ചെയ്തതോ പറഞ്ഞതോ വായിച്ച് വിഭവങ്ങളുടെ പേര് പറയും. ഭക്ഷണ പട്ടികയിൽ ഇല്ലാത്ത വിഭവത്തിന്റെ ഏകദേശ കണക്കും നൽകും.';

  @override
  String get jobPhotoDecisionAbout =>
      'ഫോട്ടോ വീണ്ടും നോക്കി ചെറിയ ചോദ്യങ്ങൾക്ക് ഉത്തരം നൽകും. പട്ടികയിലെ ഏത് വിഭവമാണിത്? എത്രയുണ്ട്? എണ്ണ എത്രയുണ്ട്? AI-ക്ക് ഉറപ്പില്ലാത്തപ്പോൾ ആപ്പ് നിങ്ങളോട് ചോദിക്കും.';

  @override
  String get jobTextDecisionAbout =>
      'നിങ്ങളുടെ വാക്കുകൾ വീണ്ടും വായിച്ച് ചെറിയ ചോദ്യങ്ങൾക്ക് ഉത്തരം നൽകും. പട്ടികയിലെ ഏത് വിഭവമാണിത്? എണ്ണ എത്രയുണ്ട്? AI-ക്ക് ഉറപ്പില്ലാത്തപ്പോൾ ആപ്പ് നിങ്ങളോട് ചോദിക്കും.';

  @override
  String get jobSummaryAbout =>
      'സേവ് ചെയ്ത ഭക്ഷണത്തെക്കുറിച്ച് കുറച്ചു വാചകങ്ങൾ എഴുതും, നിങ്ങൾ ശരിവച്ച സംഖ്യകളിൽ നിന്ന് മാത്രം.';

  @override
  String get jobSpeechAbout => 'നിങ്ങൾ പറയുന്നത് എഴുതിയെടുക്കും.';

  @override
  String get jobVoiceAbout => 'സംഗ്രഹം നിങ്ങളെ വായിച്ചുകേൾപ്പിക്കും.';

  @override
  String get jobPhotoOff =>
      'വിഭവങ്ങൾ നിങ്ങൾ തിരഞ്ഞെടുക്കും, അല്ലെങ്കിൽ “പെട്ടെന്ന് കണ്ടെത്തൽ” നിർദേശിക്കും';

  @override
  String get jobTextOff => 'ഈ ഫോണിലെ ലളിതമായ നിയമങ്ങൾ വിഭവങ്ങൾ കണ്ടെത്തും';

  @override
  String get jobDecisionOff =>
      'ലളിതമായ നിയമങ്ങൾ തിരഞ്ഞെടുക്കും, ആപ്പ് നിങ്ങളോട് കൂടുതൽ ചോദിക്കും';

  @override
  String get jobSummaryOff => 'ആപ്പ് ലളിതമായ ഒരു വരി എഴുതും';

  @override
  String get jobSpeechOff => 'പകരം നിങ്ങൾ ടൈപ്പ് ചെയ്യും';

  @override
  String get jobVoiceOff => 'വായിച്ചുകേൾപ്പിക്കില്ല';

  @override
  String jobIsOff(String job) {
    return '$job: ഓഫ്';
  }

  @override
  String jobNowBy(String job, String model) {
    return '$job: $model';
  }

  @override
  String get withoutAi => 'AI ഇല്ലാതെ';

  @override
  String get moreProviders => 'കൂടുതൽ AI സേവനങ്ങൾ';

  @override
  String get addKey => 'നിങ്ങളുടെ കീ ചേർക്കുക';

  @override
  String get addServer => 'അതിന്റെ വിലാസം ചേർക്കുക';

  @override
  String get suggested => 'നിർദേശിക്കുന്നത്';

  @override
  String get freeTier => 'സൗജന്യ പ്ലാൻ';

  @override
  String get traitStrongest => 'ഏറ്റവും കഴിവുള്ളത്, വേഗം കുറവ്, വില കൂടുതൽ';

  @override
  String get traitBalanced => 'കഴിവും വേഗവും വിലയും ഒത്തത്';

  @override
  String get traitFast => 'വേഗമുള്ളത്, കുറഞ്ഞ വിലയിൽ';

  @override
  String get traitDecides =>
      'തിരഞ്ഞെടുക്കാനായി നിർമിച്ചത്, എത്ര ഉറപ്പുണ്ടെന്ന് പറയും';

  @override
  String get traitIndian => 'ഇന്ത്യൻ ഭാഷകൾക്കായി നിർമിച്ചത്';

  @override
  String priceTokens(String input, String output) {
    return 'അയയ്ക്കുന്നതിന് $input, മറുപടിക്ക് $output';
  }

  @override
  String priceTokensIn(String input) {
    return 'അയയ്ക്കുന്നതിന് $input, മറുപടി സൗജന്യം';
  }

  @override
  String priceMinute(String price) {
    return 'മിനിറ്റിന് $price';
  }

  @override
  String priceCharacters(String price) {
    return '1,000 അക്ഷരങ്ങൾക്ക് $price';
  }

  @override
  String get priceNote =>
      '2026 ഡിസംബറിലെ വിലവിവരപ്പട്ടിക പ്രകാരം, നികുതി കൂട്ടാതെ. ഇന്നത്തെ വില നിങ്ങളുടെ AI സേവനത്തിന്റെ സ്വന്തം പേജിൽ കാണാം.';

  @override
  String get openaiNoVoice =>
      'വായിച്ചുകേൾപ്പിക്കാനുള്ള മോഡലുകൾ OpenAI 2027 ജനുവരി 6-ന് നിർത്തലാക്കും, അതിനാൽ CaloLens അവ നൽകുന്നില്ല.';

  @override
  String cannotDo(String provider) {
    return '$provider സേവനത്തിൽ ഇതിനുള്ള മോഡൽ ഇല്ല.';
  }

  @override
  String otherModelsOf(String provider) {
    return '$provider: കൂടുതൽ മോഡലുകൾ';
  }

  @override
  String modelCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n മോഡലുകൾ',
      one: '$n മോഡൽ',
    );
    return '$_temp0';
  }

  @override
  String get otherModelsNote =>
      'നിങ്ങളുടെ AI സേവനത്തിന്റെ ഇന്നത്തെ ലിസ്റ്റിലുള്ളവ. CaloLens ആപ്പിൽ ഇവ ആരും പരീക്ഷിച്ചിട്ടില്ല.';

  @override
  String get loadingModels => 'ഇന്നത്തെ മോഡലുകൾ നോക്കുന്നു';

  @override
  String get listNotLoaded =>
      'ഇന്നത്തെ ലിസ്റ്റ് ലോഡ് ആയില്ല. ആപ്പിന്റെ ഈ പതിപ്പിന് അറിയാവുന്ന മോഡലുകളാണ് ഇവ.';

  @override
  String get serverNoList => 'ഈ സെർവർ അതിലെ മോഡലുകളുടെ ലിസ്റ്റ് നൽകിയില്ല.';

  @override
  String get modelGone =>
      'ഇത് ഇപ്പോൾ AI സേവനത്തിന്റെ ലിസ്റ്റിൽ ഇല്ല. മറ്റൊന്ന് തിരഞ്ഞെടുക്കൂ.';

  @override
  String get modelNameServer => 'നിങ്ങളുടെ സെർവറിലുള്ള അതേ പേര്';

  @override
  String get useIt => 'ഉപയോഗിക്കുക';

  @override
  String get pickMainModel => 'ഏത് മോഡൽ?';

  @override
  String get speakNotSet =>
      'സംസാരം എഴുത്താക്കാൻ ഇതുവരെ ആരെയും ഏൽപിച്ചിട്ടില്ല. ആര് ചെയ്യണമെന്ന് തിരഞ്ഞെടുക്കൂ.';

  @override
  String get placePhone => 'ഈ ഫോണിൽ';

  @override
  String get placeProvider => 'AI സേവനത്തിലേക്ക്';

  @override
  String get placeYou => 'നിങ്ങൾ';

  @override
  String get mapTable => 'ഭക്ഷണ പട്ടിക';

  @override
  String get mapMaths => 'കണക്ക്';

  @override
  String get mapDiary => 'ഡയറി';

  @override
  String get mapPhoto => 'ഫോട്ടോ';

  @override
  String get mapVoice => 'ശബ്ദം';

  @override
  String get mapWordsIn => 'വാക്കുകൾ';

  @override
  String mapWords(String providers) {
    return 'ഒരു ചിത്രം. നിങ്ങൾ ഫോണിന് ഒരു ഫോട്ടോയോ നിങ്ങളുടെ ശബ്ദമോ വാക്കുകളോ നൽകുന്നു. ഭക്ഷണ പട്ടികയും കണക്കും ഡയറിയും ഫോണിലാണ്. ഫോൺ $providers വഴി സഹായം ചോദിക്കുന്നു, മറുപടിയായി വാക്കുകൾ കിട്ടുന്നു.';
  }

  @override
  String get mapWordsOffline =>
      'ഒരു ചിത്രം. നിങ്ങൾ ഫോണിന് ഒരു ഫോട്ടോയോ നിങ്ങളുടെ ശബ്ദമോ വാക്കുകളോ നൽകുന്നു. ഭക്ഷണ പട്ടികയും കണക്കും ഡയറിയും ഫോണിലാണ്. ഫോണിൽ നിന്ന് ഒന്നും പുറത്തുപോകുന്നില്ല.';

  @override
  String get mapNote =>
      'പുറത്തേക്ക് പോകുന്നത് ഒരു ഫോട്ടോയോ നിങ്ങളുടെ ശബ്ദമോ വാക്കുകളോ ആണ്. തിരികെ വരുന്നത് പേരുകളും തിരഞ്ഞെടുപ്പുകളും വാചകങ്ങളും. കലോറി കണക്കാക്കുന്നത് ഫോണാണ്.';

  @override
  String get mapNoteOffline =>
      'ഇപ്പോൾ ഫോണിൽ നിന്ന് ഒന്നും പുറത്തുപോകുന്നില്ല. ഒരു കീ ഉണ്ടെങ്കിൽ, ഫോണിന് താഴെ ഒരു AI സേവനം കാണുമായിരുന്നു.';

  @override
  String get howHeadline => 'AI വിഭവം തിരിച്ചറിയും. ഫോൺ കണക്കുകൂട്ടും.';

  @override
  String get howIntro =>
      'പ്ലേറ്റിൽ എന്താണെന്ന് തിരിച്ചറിയാൻ AI-ക്ക് നല്ല കഴിവുണ്ട്, പക്ഷേ അതിന്റെ കലോറി അറിയുന്നതിൽ AI മോശമാണ്. അതുകൊണ്ട് CaloLens പേരുകളും തിരഞ്ഞെടുപ്പുകളും AI-യോട് ചോദിക്കും, സംഖ്യകൾ ഒരു ഭക്ഷണ പട്ടികയിൽ നിന്ന് എടുക്കും.';

  @override
  String get howSteps => 'ഒരു നേരത്തെ ഭക്ഷണം, പടിപടിയായി';

  @override
  String jobIs(String what, String who) {
    return '$what: $who';
  }

  @override
  String get how1 => 'നിങ്ങൾ ഭക്ഷണം കാണിക്കുന്നു';

  @override
  String get how1Note =>
      'ഒരു ഫോട്ടോയിലൂടെയോ നിങ്ങളുടെ ശബ്ദത്തിലൂടെയോ കുറച്ച് വാക്കുകളിലൂടെയോ.';

  @override
  String get how1Photo =>
      'ഫോൺ ഫോട്ടോയുടെ വലുപ്പം കുറയ്ക്കും, അത് എടുത്ത സ്ഥലത്തിന്റെ വിവരവും നീക്കം ചെയ്യും.';

  @override
  String get how1Voice =>
      'റെക്കോർഡിങ് പരമാവധി 30 സെക്കൻഡ് മാത്രമാണ്, അയച്ച ഉടൻ അത് ഫോണിൽ നിന്ന് ഡിലീറ്റ് ചെയ്യും.';

  @override
  String get how1Other =>
      'തിരയാനും ബാർകോഡിനും ഈയിടെ ചേർത്ത വിഭവങ്ങൾക്കും AI ഒട്ടും വേണ്ട.';

  @override
  String get how1Scan =>
      'പാക്കറ്റിലെ പോഷക പട്ടിക വായിക്കുന്നത് ഫോണിൽ തന്നെയാണ്. സേവ് ചെയ്യുന്നതിന് മുൻപ് നിങ്ങൾ സംഖ്യകൾ ഫോട്ടോയുമായി ഒത്തുനോക്കും.';

  @override
  String get how2 => 'വിഭവങ്ങൾക്ക് പേര് കിട്ടുന്നു';

  @override
  String get how2Note =>
      'AI ഭക്ഷണം നോക്കി പറയും, ഉദാഹരണത്തിന്, “ദാൽ തഡ്ക, 1 കിണ്ണം”.';

  @override
  String get how2More =>
      'ഫോട്ടോയോ വാക്കുകളോ, ഏത് നേരത്തെ ഭക്ഷണമാണെന്നതും, നിങ്ങൾ തിരഞ്ഞെടുത്ത പാചകരീതികളും AI-ക്ക് കിട്ടും. വിഭവങ്ങളുടെ പേരും അളവും പാകം ചെയ്ത വിധവും AI മറുപടിയായി നൽകും.';

  @override
  String get how3 => 'ഫോൺ അവ പട്ടികയിൽ നോക്കുന്നു';

  @override
  String get how3Note =>
      'ആപ്പിന്റെ ഭാഗമായ, 13,000-ത്തിലധികം ഭക്ഷണങ്ങളുള്ള ഒരു പട്ടികയിൽ.';

  @override
  String get how3More =>
      'ഭൂരിഭാഗവും യു.എസ്. കൃഷി വകുപ്പിന്റെ ഭക്ഷണ ഡാറ്റയിൽ നിന്നാണ്. ഇന്ത്യൻ വിഭവങ്ങൾ ഞങ്ങളുടെ സ്വന്തം റെസിപ്പികളാണ്. അതേ ഡാറ്റയിൽ നിന്ന് കണക്കാക്കിയതാണ് അവ, ഇതുവരെ തൂക്കിനോക്കി പരിശോധിച്ചിട്ടില്ല.';

  @override
  String get how3Names =>
      'പല ഇന്ത്യൻ ഭാഷകളിലെ പേരുകൾ ഉപയോഗിച്ചും വിഭവങ്ങൾ കണ്ടെത്താം, ഇന്റർനെറ്റ് കണക്ഷൻ ഇല്ലാതെതന്നെ.';

  @override
  String get how3Missing =>
      'ഒരു വിഭവം പട്ടികയിൽ ഇല്ലെങ്കിൽ, അതിന്റെ ഏകദേശ കണക്ക് AI-യോട് ചോദിക്കാം. അങ്ങനെ കിട്ടുന്ന സംഖ്യയിൽ അത് AI-യുടെ ഏകദേശ കണക്കാണെന്ന് എപ്പോഴും രേഖപ്പെടുത്തിയിരിക്കും.';

  @override
  String get how4 => 'ഏറ്റവും ചേരുന്നത് തിരഞ്ഞെടുക്കുന്നു';

  @override
  String get how4Note =>
      'ഇത് ദാൽ തഡ്കയാണോ ദാൽ മഖനിയാണോ? ഒരു കിണ്ണമോ രണ്ടോ? AI തിരഞ്ഞെടുക്കും.';

  @override
  String get how4More =>
      'പട്ടികയിലെ വിഭവങ്ങൾ, അളവുകൾ, എണ്ണയുടെ നാല് അളവുകൾ എന്നിവയിൽ നിന്ന് മാത്രമേ AI-ക്ക് തിരഞ്ഞെടുക്കാനാകൂ. ഓരോ തിരഞ്ഞെടുപ്പിനൊപ്പവും എത്ര ഉറപ്പുണ്ടെന്നും പറയും.';

  @override
  String get how4Judge =>
      'തിരഞ്ഞെടുക്കാനായി നിർമിച്ച മോഡലുകൾ യഥാർഥ സാധ്യത പറയും. മറ്റു മോഡലുകൾ എത്ര ഉറപ്പുണ്ടെന്ന് ഊഹിക്കുക മാത്രമാണ് ചെയ്യുന്നത്, അതിനാൽ അപ്പോൾ ആപ്പ് നിങ്ങളോട് കൂടുതൽ തവണ ചോദിക്കും.';

  @override
  String get how5 => 'ബാക്കിയുള്ളതിന് നിങ്ങൾ ഉത്തരം നൽകുന്നു';

  @override
  String get how5Note => 'ഉറപ്പില്ലാത്തതെല്ലാം ചെറിയൊരു ചോദ്യമായി വരും.';

  @override
  String get how5More =>
      'സേവ് ചെയ്യുന്നതിന് മുൻപ് ഏത് വിഭവവും ഏത് അളവും നിങ്ങൾക്ക് മാറ്റാം. നിങ്ങൾ സേവ് ചെയ്യുന്നതുവരെ ഒന്നും സേവ് ആകില്ല.';

  @override
  String get how6 => 'ഫോൺ കണക്കുകൂട്ടുന്നു';

  @override
  String get how6Note =>
      'വിഭവത്തിന്റെ 100 g-ൽ ഉള്ളത് എത്രയോ, അതിനെ ഭാരം കൊണ്ട് ഗുണിക്കും.';

  @override
  String get how6Hidden =>
      'നിങ്ങൾ സംഖ്യകൾ മറച്ചിരിക്കുന്നതിനാൽ ഇവിടെ ഉദാഹരണം കാണിക്കുന്നില്ല.';

  @override
  String how6Sum(String portion, String food, String per100, String kcal) {
    return '$food, $portion: 100 g-ൽ $per100 kcal, അങ്ങനെ ആകെ $kcal kcal.';
  }

  @override
  String get how6Oil =>
      'ഏറ്റവും വ്യത്യാസം വരുത്തുന്നത് എണ്ണയും നെയ്യുമാണ്, കണ്ടറിയാൻ ഏറ്റവും പ്രയാസവും അവയാണ്. ഒരേ പരിപ്പുകറി, എണ്ണയുടെ അളവ് മാറുമ്പോൾ:';

  @override
  String get how7 => 'ഡയറി അത് സൂക്ഷിക്കുന്നു';

  @override
  String get how7Note => 'എൻക്രിപ്റ്റ് ചെയ്ത്, ഈ ഫോണിൽ മാത്രം.';

  @override
  String get how7More =>
      'അക്കൗണ്ട് ഇല്ല, മറ്റെവിടെയും പകർപ്പുമില്ല. ബാക്കപ്പ് എന്നത് നിങ്ങൾ ഉണ്ടാക്കുന്ന ഒരു ഫയലാണ്.';

  @override
  String get how8 => 'നിങ്ങൾക്ക് ഒരു സംഗ്രഹം കിട്ടുന്നു';

  @override
  String get how8Note =>
      'നിങ്ങളുടെ ഭാഷയിൽ കുറച്ച് വാചകങ്ങൾ, അവ വായിച്ചുകേൾപ്പിക്കാൻ ഒരു ശബ്ദവും.';

  @override
  String get how8More =>
      'നിങ്ങൾ ശരിവച്ച സംഖ്യകൾ മാത്രമേ AI-ക്ക് കിട്ടൂ. AI എഴുതിയതിൽ മറ്റൊരു സംഖ്യയോ മറ്റൊരു ഭാഷയോ ഉണ്ടെങ്കിൽ, ആപ്പ് അത് കളഞ്ഞ് സ്വയം ലളിതമായ ഒരു വരി എഴുതും.';

  @override
  String get howLeaves => 'ഫോണിൽ നിന്ന് പുറത്തുപോകുന്നത്';

  @override
  String get leavesPhoto => 'ഭക്ഷണത്തിന്റെ ഒരു ഫോട്ടോ';

  @override
  String get leavesVoice => 'നിങ്ങളുടെ ശബ്ദം';

  @override
  String get leavesWords => 'നിങ്ങളുടെ വാക്കുകൾ';

  @override
  String get leavesNumbers =>
      'ഒരു ഭക്ഷണത്തിന്റെ സംഖ്യകളും നിങ്ങളുടെ ലക്ഷ്യവും, സംഗ്രഹത്തിനായി';

  @override
  String get leavesNobody => 'ഇവിടെത്തന്നെ ഇരിക്കും';

  @override
  String get howLimits => 'ഇതിന് ചെയ്യാൻ കഴിയാത്തത്';

  @override
  String get howLimit1 =>
      'എണ്ണയോ പഞ്ചസാരയോ അടിയിലുള്ളതോ ഫോട്ടോയിൽ കാണില്ല. അതുകൊണ്ടാണ് ആപ്പ് ചോദിക്കുന്നത്.';

  @override
  String get howLimit2 =>
      'വീട്ടിലുണ്ടാക്കുന്ന വിഭവം ഒരിക്കലും പട്ടികയിലുള്ളത് അതേപടി ആയിരിക്കില്ല. കൂടുതൽ കൃത്യത കിട്ടാൻ, ഒരു വിഭവം ഒരിക്കൽ തൂക്കിനോക്കി സ്വന്തം വിഭവമായി സേവ് ചെയ്യൂ.';

  @override
  String get howLimit3 =>
      'AI ഒരു വിഭവത്തിന്റെ പേര് തെറ്റിച്ചിട്ടും ഉറപ്പോടെ പറഞ്ഞേക്കാം. സേവ് ചെയ്യുന്നതിന് മുൻപ് പേരുകൾ നോക്കൂ.';

  @override
  String sureWords(int share) {
    return '$share ശതമാനം വരെ മാത്രം ഉറപ്പുള്ളപ്പോൾ ആപ്പ് നിങ്ങളോട് ചോദിക്കും. അതിനു മുകളിലാണെങ്കിൽ സ്വയം തിരഞ്ഞെടുക്കും, എന്നാലും നിങ്ങൾക്ക് അത് മാറ്റാം.';
  }

  @override
  String sureBelow(int share) {
    return 'ഉറപ്പ് $share% എന്നതിൽ താഴെ: നിങ്ങളോട് ചോദിക്കും';
  }

  @override
  String sureAbove(int share) {
    return '$share% അല്ലെങ്കിൽ കൂടുതൽ: നിങ്ങൾക്കായി തിരഞ്ഞെടുക്കും';
  }

  @override
  String get priceNoteTokens =>
      '“അയയ്ക്കുന്നതിന്”, “മറുപടിക്ക്” എന്നീ വിലകൾ പത്ത് ലക്ഷം ടോക്കണുകൾക്കുള്ളതാണ്. വാക്കുകളുടെയോ ഫോട്ടോയുടെയോ ചെറിയ കഷണങ്ങളാണ് ടോക്കണുകൾ.';

  @override
  String get appLanguage => 'ആപ്പിന്റെ ഭാഷ';

  @override
  String get languageAuto => 'ഫോണിലെ അതേ ഭാഷ';

  @override
  String get languageBeta => 'ബീറ്റ';

  @override
  String get languageChanges =>
      'നിങ്ങൾ തിരഞ്ഞെടുക്കുന്ന ഭാഷയിലേക്ക് ആപ്പിലെ എഴുത്തും ഞങ്ങളുടെ ഇന്ത്യൻ വിഭവങ്ങളുടെ പേരുകളും ഭക്ഷണ സംഗ്രഹവും മാറും. മറ്റു ഭക്ഷണങ്ങളുടെ പേരുകൾ ഇംഗ്ലീഷിൽ തന്നെ തുടരും.';

  @override
  String languageSummaryStays(String language) {
    return 'സംഗ്രഹങ്ങളുടെ ഭാഷ $language തന്നെയായിരിക്കും. ഈ ഭാഷയിൽ അവ ഇതുവരെ ലഭ്യമല്ല.';
  }

  @override
  String get languageByAi =>
      'ഈ പരിഭാഷകൾ AI എഴുതിയതാണ്, ഈ ഭാഷകൾ മാതൃഭാഷയായ ആരും ഇതുവരെ പരിശോധിച്ചിട്ടില്ല. ബീറ്റ എന്ന് അടയാളപ്പെടുത്തിയവയിൽ കൂടുതൽ തെറ്റുകൾ ഉണ്ടാകാൻ സാധ്യതയുണ്ട്.';

  @override
  String get languageReport => 'ഒരു തെറ്റ് അറിയിക്കുക';

  @override
  String dishName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'roti': 'ചപ്പാത്തി (റൊട്ടി)',
      'ghee_roti': 'നെയ്യ് പുരട്ടിയ ചപ്പാത്തി',
      'paratha': 'പ്ലെയിൻ പറാത്ത',
      'aloo_paratha': 'ആലൂ പറാത്ത',
      'naan': 'നാൻ',
      'poori': 'പൂരി',
      'jeera_rice': 'ജീര റൈസ്',
      'veg_pulao': 'വെജിറ്റബിൾ പുലാവ്',
      'chicken_biryani': 'ചിക്കൻ ബിരിയാണി',
      'veg_biryani': 'വെജിറ്റബിൾ ബിരിയാണി',
      'khichdi': 'ചെറുപയർ പരിപ്പ് കിച്ചടി',
      'dal_tadka': 'ദാൽ തഡ്ക',
      'dal_makhani': 'ദാൽ മഖനി',
      'rajma': 'രാജ്മ മസാല',
      'chole': 'ഛോലെ (ചന മസാല)',
      'kadhi': 'കഢി',
      'palak_paneer': 'പാലക് പനീർ',
      'paneer_butter_masala': 'പനീർ ബട്ടർ മസാല',
      'matar_paneer': 'മട്ടർ പനീർ',
      'aloo_gobi': 'ആലൂ ഗോബി',
      'aloo_sabzi': 'ഉരുളക്കിഴങ്ങ് കറി',
      'bhindi_masala': 'വെണ്ടയ്ക്ക മസാല',
      'baingan_bharta': 'വഴുതനങ്ങ ഭർത്ത',
      'chicken_curry': 'ചിക്കൻ കറി',
      'butter_chicken': 'ബട്ടർ ചിക്കൻ',
      'tandoori_chicken': 'തന്തൂരി ചിക്കൻ',
      'mutton_curry': 'മട്ടൺ കറി',
      'raita': 'വെള്ളരിക്ക റൈത്ത',
      'chicken_65': 'ചിക്കൻ 65',
      'poha': 'അവൽ ഉപ്പുമാവ്',
      'samosa': 'സമോസ',
      'pakora': 'ഉള്ളിവട',
      'parippu_vada': 'പരിപ്പുവട',
      'dhokla': 'ധോക്ല',
      'besan_chilla': 'ബേസൻ ചില്ല',
      'pav_bhaji': 'പാവ് ഭാജി (ഭാജി മാത്രം)',
      'masala_omelette': 'മസാല ഓംലെറ്റ്',
      'gulab_jamun': 'ഗുലാബ് ജാമുൻ',
      'kheer': 'പാൽപ്പായസം',
      'gajar_halwa': 'കാരറ്റ് ഹൽവ',
      'sooji_halwa': 'റവ കേസരി',
      'besan_ladoo': 'ബേസൻ ലഡു',
      'masala_chai_sugar': 'പഞ്ചസാരയിട്ട പാൽച്ചായ',
      'masala_chai_plain': 'പഞ്ചസാരയിടാത്ത പാൽച്ചായ',
      'sweet_lassi': 'മധുരമുള്ള ലസ്സി',
      'buttermilk': 'ഉപ്പിട്ട മോര്',
      'idli': 'ഇഡ്ഡലി',
      'dosa': 'ദോശ',
      'masala_dosa': 'മസാല ദോശ',
      'uttapam': 'ഉള്ളി ഊത്തപ്പം',
      'medu_vada': 'ഉഴുന്നുവട',
      'upma': 'റവ ഉപ്പുമാവ്',
      'ven_pongal': 'വെൺപൊങ്കൽ',
      'sambar': 'സാമ്പാർ',
      'rasam': 'രസം',
      'coconut_chutney': 'തേങ്ങാ ചട്ണി',
      'lemon_rice': 'നാരങ്ങാ ചോറ്',
      'curd_rice': 'തൈര് സാദം',
      'puttu': 'പുട്ട്',
      'kadala_curry': 'കടലക്കറി',
      'appam': 'അപ്പം',
      'idiyappam': 'ഇടിയപ്പം',
      'vegetable_stew': 'വെജിറ്റബിൾ സ്റ്റ്യൂ',
      'avial': 'അവിയൽ',
      'cabbage_thoran': 'കാബേജ് തോരൻ',
      'beans_thoran': 'ബീൻസ് തോരൻ',
      'kerala_parotta': 'പൊറോട്ട',
      'kerala_fish_curry': 'മീൻ കറി',
      'fish_fry': 'മീൻ വറുത്തത്',
      'beef_ularthiyathu': 'ബീഫ് ഉലർത്തിയത്',
      'egg_curry': 'മുട്ടക്കറി',
      'pazham_pori': 'പഴംപൊരി',
      'banana_chips': 'കായ വറുത്തത്',
      'semiya_payasam': 'സേമിയ പായസം',
      'filter_coffee_sugar': 'പഞ്ചസാരയിട്ട ഫിൽറ്റർ കോഫി',
      'filter_coffee_plain': 'പഞ്ചസാരയിടാത്ത ഫിൽറ്റർ കോഫി',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get changeAmount => 'അളവ് മാറ്റുക';

  @override
  String get activityWalks => 'കുറച്ച് നടത്തം അല്ലെങ്കിൽ ലഘുവായ സ്പോർട്സ്';

  @override
  String get activityFeet =>
      'ഏറെ നേരം നിൽപ്പും നടപ്പും, അല്ലെങ്കിൽ മിക്ക ദിവസവും സ്പോർട്സ്';

  @override
  String get activityJob =>
      'ശാരീരിക അധ്വാനമുള്ള ജോലി അല്ലെങ്കിൽ കഠിനമായ സ്പോർട്സ്';

  @override
  String get activityHardest =>
      'ശാരീരിക അധ്വാനമുള്ള ജോലിയും കഠിനമായ സ്പോർട്സും';

  @override
  String get activityNote =>
      'വെയ്റ്റ് ട്രെയിനിങ് കൂട്ടാതെ. അത് അടുത്തതായി ചോദിക്കും.';

  @override
  String get weightTraining => 'വെയ്റ്റ് ട്രെയിനിങ്';

  @override
  String get trainingAge => 'എത്ര കാലമായി ട്രെയിനിങ് ചെയ്യുന്നു';

  @override
  String get trainingUnder2 => '2 വർഷത്തിൽ താഴെ';

  @override
  String get training2to5 => '2 മുതൽ 5 വർഷം വരെ';

  @override
  String get trainingOver5 => '5 വർഷത്തിൽ കൂടുതൽ';

  @override
  String get aimLoseFat => 'കൊഴുപ്പ് കുറയ്ക്കണം';

  @override
  String get aimBoth => 'രണ്ടും വേണം';

  @override
  String get aimMuscle => 'മസിൽ കൂട്ടണം';

  @override
  String get aimBothNote =>
      'ഭാരം അതുതന്നെ, പക്ഷേ കൊഴുപ്പ് കുറവും മസിൽ കൂടുതലും. തുടക്കക്കാർക്കും ശരീരത്തിൽ കൊഴുപ്പ് കൂടുതലുള്ളവർക്കുമാണ് ഇത് ഏറ്റവും ഫലപ്രദം.';

  @override
  String get paceGentle => 'പതുക്കെ';

  @override
  String get paceSteady => 'മിതമായി';

  @override
  String get paceFast => 'വേഗത്തിൽ';

  @override
  String loseAbout(String weight, String percent) {
    return 'ആഴ്ചയിൽ ഏകദേശം $weight കുറയും. നിങ്ങളുടെ ശരീരം ഉപയോഗിക്കാൻ സാധ്യതയുള്ളതിനേക്കാൾ $percent% കുറവ് ഊർജം ഭക്ഷണത്തിൽ നിന്ന് എടുക്കുമ്പോഴാണിത്.';
  }

  @override
  String gainAbout(String weight, String percent) {
    return 'ആഴ്ചയിൽ ഏകദേശം $weight കൂടും. നിങ്ങളുടെ ശരീരം ഉപയോഗിക്കാൻ സാധ്യതയുള്ളതിനേക്കാൾ $percent% കൂടുതൽ ഊർജം ഭക്ഷണത്തിൽ നിന്ന് എടുക്കുമ്പോഴാണിത്.';
  }

  @override
  String get gainFastNote =>
      'വേഗത്തിൽ ഭാരം കൂട്ടിയാൽ കൂടുന്നത് പ്രധാനമായും കൊഴുപ്പാണെന്ന് ഒരു ചെറിയ പഠനം സൂചിപ്പിക്കുന്നു. പലർക്കും “പതുക്കെ” മതിയാകും.';

  @override
  String get bodyFat => 'ശരീരത്തിലെ കൊഴുപ്പ്';

  @override
  String bodyFatEstimated(String percent) {
    return 'ഏകദേശം $percent%, കണക്കാക്കിയത്';
  }

  @override
  String bodyFatTape(String percent) {
    return 'ഏകദേശം $percent%, ടേപ്പ് കൊണ്ട് അളന്നത്';
  }

  @override
  String bodyFatOwn(String percent) {
    return '$percent%, നിങ്ങൾ നൽകിയ സംഖ്യ';
  }

  @override
  String bodyFatDrawn(String percent) {
    return 'ഏകദേശം $percent%, ചിത്രം നോക്കി';
  }

  @override
  String get fromEstimate => 'ഏകദേശ കണക്ക്';

  @override
  String get fromTape => 'അളവ് ടേപ്പ്';

  @override
  String get fromDrawing => 'ചിത്രം';

  @override
  String get bodyFatWhy =>
      'കൊഴുപ്പ് ഒഴിവാക്കിയുള്ള നിങ്ങളുടെ ഭാരം നോക്കിയാണ് ലക്ഷ്യത്തിലെ പ്രോട്ടീൻ കണക്കാക്കുന്നത്.';

  @override
  String get bodyFatEstimateNote =>
      'നിങ്ങളുടെ ഉയരം, ഭാരം, പ്രായം, ലിംഗം എന്നിവയിൽ നിന്ന് കണക്കാക്കിയത്. യൂറോപ്യന്മാരെ വച്ചാണ് ഈ സൂത്രവാക്യം ഉണ്ടാക്കിയത്, ഇന്ത്യക്കാർക്ക് ഇത് പലപ്പോഴും യഥാർഥത്തേക്കാൾ കുറഞ്ഞ സംഖ്യയാണ് തരുന്നത്. അളവ് ടേപ്പാണ് കൂടുതൽ നല്ലത്.';

  @override
  String get tapeHelp =>
      'കഴുത്ത്: തൊണ്ടമുഴയ്ക്ക് തൊട്ടുതാഴെ. അരവണ്ണം: പുരുഷന്മാർക്ക് പൊക്കിളിന്റെ ഭാഗത്ത്, സ്ത്രീകൾക്ക് ഏറ്റവും ഇടുങ്ങിയ ഭാഗത്ത്. ഇടുപ്പ്: നിതംബത്തിന്റെ ഏറ്റവും വീതിയുള്ള ഭാഗത്ത്. ടേപ്പ് നിരപ്പായി പിടിക്കൂ, പക്ഷേ മുറുക്കരുത്.';

  @override
  String get tapeWrong =>
      'ഈ സംഖ്യകൾ തമ്മിൽ ചേരുന്നില്ല. ദയവായി ഒരിക്കൽക്കൂടി അളക്കൂ.';

  @override
  String get bodyFatOwnNote =>
      'ഒരു സ്കാനിൽ നിന്നോ ഭാരം നോക്കുന്ന മെഷീനിൽ നിന്നോ കിട്ടിയത്. വീട്ടിലെ മെഷീനുകളിൽ കുറേ ശതമാനത്തിന്റെ വ്യത്യാസം വരാം.';

  @override
  String get drawingNote =>
      'നിങ്ങളോട് ഏറ്റവും സാമ്യമുള്ളത് തിരഞ്ഞെടുക്കൂ. ഇത് ഒരു ഏകദേശ ഊഹം മാത്രമാണ്.';

  @override
  String bodyDrawing(String percent) {
    return 'ഏകദേശം $percent% കൊഴുപ്പുള്ള ശരീരത്തിന്റെ രൂപരേഖ';
  }

  @override
  String useBodyFat(String percent) {
    return '$percent% ഉപയോഗിക്കുക';
  }

  @override
  String get waist => 'അരവണ്ണം';

  @override
  String get neck => 'കഴുത്ത്';

  @override
  String get hips => 'ഇടുപ്പ്';

  @override
  String get unitPercent => 'ശതമാനം';

  @override
  String get editMacros => 'പ്രോട്ടീൻ, അന്നജം, കൊഴുപ്പ്';

  @override
  String macroPart(String percent, String grams, String unit) {
    return 'ഊർജത്തിന്റെ $percent%\nഓരോ $unit ഭാരത്തിനും $grams g';
  }

  @override
  String macroPartShort(String percent) {
    return 'ഊർജത്തിന്റെ $percent%';
  }

  @override
  String energyStays(String kcal) {
    return 'ദിവസത്തെ ആകെ ഊർജം $kcal kcal തന്നെയായിരിക്കും. ഒരു അളവ് മാറ്റുമ്പോൾ മറ്റൊന്ന് അതിനനുസരിച്ച് മാറും.';
  }

  @override
  String get backToSuggested => 'നിർദേശിച്ചതിലേക്ക് മടങ്ങുക';

  @override
  String get noteProteinLow =>
      'മിക്ക മുതിർന്നവർക്കും വേണ്ടതിനേക്കാൾ കുറവാണ് ഈ പ്രോട്ടീൻ.';

  @override
  String get noteProteinHigh =>
      'ഇതിൽ കൂടുതൽ പ്രോട്ടീൻ കഴിച്ചതുകൊണ്ട് മിക്കവർക്കും അധിക ഗുണമൊന്നുമില്ല.';

  @override
  String get noteFatLow =>
      'ഊർജത്തിന്റെ 20% എങ്കിലും കൊഴുപ്പിൽ നിന്നല്ലെങ്കിൽ, ശരീരത്തിന് അവശ്യ കൊഴുപ്പുകളും വിറ്റാമിനുകളും കിട്ടാതെ വരാം.';

  @override
  String get noteFatHigh =>
      'ഇത്രയും കൊഴുപ്പ് ആകുമ്പോൾ അന്നജത്തിനുള്ള ഇടം കുറയും. ട്രെയിനിങ്ങിനും നിത്യജീവിതത്തിനും ഊർജം തരുന്നത് അന്നജമാണ്.';

  @override
  String get goalTapMacro => 'ഒരു അളവ് മാറ്റാൻ അതിൽ ടാപ്പ് ചെയ്യൂ.';

  @override
  String get goalLifterProtein =>
      'നിങ്ങൾ വെയ്റ്റ് ട്രെയിനിങ് ചെയ്യുന്നതിനാൽ പ്രോട്ടീൻ കൂടുതലാണ്. ഒരു അളവ് മാറ്റാൻ അതിൽ ടാപ്പ് ചെയ്യൂ.';

  @override
  String get goalOwnMacros =>
      'ഈ അളവുകൾ നിങ്ങൾ മാറ്റിയതാണ്. വീണ്ടും മാറ്റാൻ ഒന്നിൽ ടാപ്പ് ചെയ്യൂ.';

  @override
  String get goalAskDoctor =>
      'വൃക്കരോഗമോ പ്രമേഹമോ ഉണ്ടെങ്കിൽ, കൂടുതൽ പ്രോട്ടീൻ കഴിക്കുന്നതിനോ അന്നജത്തിന്റെ അളവ് മാറ്റുന്നതിനോ മുൻപ് ഒരു ഡോക്ടറോട് ചോദിക്കൂ.';

  @override
  String get warnLean =>
      'നിങ്ങളുടെ ശരീരത്തിൽ ഇപ്പോൾത്തന്നെ കൊഴുപ്പ് കുറവാണ്. ഇനിയും ഭാരം കുറച്ചാൽ മസിൽ നഷ്ടപ്പെടാം, ആരോഗ്യത്തിന് ദോഷവും വരാം.';

  @override
  String get moreCarbs => 'ട്രെയിനിങ് ദിവസങ്ങളിൽ കൂടുതൽ അന്നജം';

  @override
  String moreCarbsNote(String training, String rest) {
    return 'ട്രെയിനിങ് ദിവസങ്ങളിൽ $training kcal, മറ്റു ദിവസങ്ങളിൽ $rest kcal';
  }

  @override
  String get trainingDaysName => 'ട്രെയിനിങ് ദിവസങ്ങൾ';

  @override
  String get unitAWeek => 'ആഴ്ചയിൽ';

  @override
  String get workout => 'വർക്കൗട്ട്';

  @override
  String workoutGoOn(String name) {
    return 'തുടരുക: $name';
  }

  @override
  String workoutToday(String name) {
    return 'ഇന്ന്: $name';
  }

  @override
  String setsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n സെറ്റ്',
      one: '$n സെറ്റ്',
    );
    return '$_temp0';
  }

  @override
  String minutesShort(String n) {
    return '$n മിനിറ്റ്';
  }

  @override
  String get workoutRunning => 'നടക്കുന്നു';

  @override
  String get startWorkout => 'തുടങ്ങുക';

  @override
  String get continueWorkout => 'തുടരുക';

  @override
  String get finishWorkout => 'വർക്കൗട്ട് പൂർത്തിയാക്കുക';

  @override
  String get repeatLast => 'കഴിഞ്ഞത് ആവർത്തിക്കുക';

  @override
  String get emptyWorkout => 'പ്ലാൻ ഇല്ലാത്ത വർക്കൗട്ട്';

  @override
  String get emptyWorkoutNote => 'ചെയ്യുന്നതിനിടെ വ്യായാമങ്ങൾ തിരഞ്ഞെടുക്കാം';

  @override
  String get nextWorkout => 'നിങ്ങളുടെ പ്ലാനിൽ അടുത്തത്';

  @override
  String get otherWorkouts => 'അല്ലെങ്കിൽ മറ്റൊന്ന്';

  @override
  String get plans => 'പ്ലാനുകൾ';

  @override
  String get plansNote =>
      'ഒരു പ്ലാൻ പിന്തുടരാൻ അതിൽ ടാപ്പ് ചെയ്യൂ. ഓരോന്നും നിങ്ങൾക്ക് മാറ്റാം.';

  @override
  String get planFullBody => 'ഫുൾ ബോഡി';

  @override
  String get planFullBodyNote =>
      'ആഴ്ചയിൽ 3 ദിവസം, ജിമ്മിൽ. തുടക്കക്കാർക്ക് നല്ലൊരു തുടക്കം.';

  @override
  String get planUpperLower => 'അപ്പർ ബോഡി, ലോവർ ബോഡി';

  @override
  String get planUpperLowerNote =>
      'ആഴ്ചയിൽ 4 ദിവസം, ജിമ്മിൽ. കുറച്ചു മാസങ്ങളായി ട്രെയിനിങ് ചെയ്യുന്നവർക്ക്.';

  @override
  String get planPushPull => 'പുഷ്, പുൾ, കാലുകൾ';

  @override
  String get planPushPullNote =>
      'ആഴ്ചയിൽ 6 ദിവസം, ജിമ്മിൽ. പരിചയവും സമയവും ഉള്ളവർക്ക്.';

  @override
  String get planHome => 'വീട്ടിൽ';

  @override
  String get planHomeNote =>
      'ആഴ്ചയിൽ 3 ദിവസം, സ്വന്തം ശരീരഭാരവും ഒരു ബാഗും ഒരു കസേരയും ഉപയോഗിച്ച്.';

  @override
  String get ownPlan => 'എന്റെ സ്വന്തം പ്ലാൻ';

  @override
  String get ownPlanNote => 'ഓരോ വ്യായാമവും സ്വയം തിരഞ്ഞെടുക്കൂ';

  @override
  String get sessionUpper => 'അപ്പർ ബോഡി';

  @override
  String get sessionLower => 'ലോവർ ബോഡി';

  @override
  String get sessionPush => 'പുഷ്';

  @override
  String get sessionPull => 'പുൾ';

  @override
  String get sessionLegs => 'കാലുകൾ';

  @override
  String planFollowed(String name) {
    return 'ഇനി നിങ്ങൾ പിന്തുടരുന്നത്: $name';
  }

  @override
  String get planStopped => 'ഇപ്പോൾ നിങ്ങൾ ഒരു പ്ലാനും പിന്തുടരുന്നില്ല';

  @override
  String get planDeleted => 'പ്ലാൻ ഡിലീറ്റ് ചെയ്തു';

  @override
  String get deletePlan => 'പ്ലാൻ ഡിലീറ്റ് ചെയ്യുക';

  @override
  String get copyPlan => 'പ്ലാൻ പകർത്തുക';

  @override
  String copyName(String name) {
    return '$name (പകർപ്പ്)';
  }

  @override
  String editPlan(String name) {
    return '$name മാറ്റുക';
  }

  @override
  String get planName => 'പേര്';

  @override
  String get workoutName => 'പേര്';

  @override
  String get addWorkout => 'വർക്കൗട്ട് ചേർക്കുക';

  @override
  String get removeWorkout => 'ഈ വർക്കൗട്ട് നീക്കം ചെയ്യുക';

  @override
  String get workoutRemoved => 'വർക്കൗട്ട് നീക്കം ചെയ്തു';

  @override
  String get addExercise => 'വ്യായാമം ചേർക്കുക';

  @override
  String get exercises => 'വ്യായാമങ്ങൾ';

  @override
  String get searchExercise => 'വ്യായാമങ്ങൾ തിരയുക';

  @override
  String get noEquipment => 'ഉപകരണം വേണ്ട';

  @override
  String ownExercise(String name) {
    return '“$name” ചേർക്കുക';
  }

  @override
  String get ownExerciseNote => 'നിങ്ങളുടെ സ്വന്തം വ്യായാമമായി';

  @override
  String get ownExerciseMuscle => 'ഏത് മസിലിനുള്ളതാണ്?';

  @override
  String get ownExerciseKind => 'എന്താണ് എഴുതിവയ്ക്കുന്നത്?';

  @override
  String get kindLoad => 'ഭാരം';

  @override
  String get kindBody => 'എത്ര തവണ';

  @override
  String get kindHold => 'സെക്കൻഡ്';

  @override
  String get kindCardio => 'മിനിറ്റ്';

  @override
  String get muscleChest => 'നെഞ്ച്';

  @override
  String get muscleBack => 'പുറം';

  @override
  String get muscleShoulders => 'തോളുകൾ';

  @override
  String get muscleBiceps => 'ബൈസെപ്സ്';

  @override
  String get muscleTriceps => 'ട്രൈസെപ്സ്';

  @override
  String get muscleQuads => 'തുടയുടെ മുൻഭാഗം';

  @override
  String get muscleHamstrings => 'തുടയുടെ പിൻഭാഗം';

  @override
  String get muscleGlutes => 'നിതംബം';

  @override
  String get muscleCalves => 'കാൽവണ്ണ';

  @override
  String get muscleCore => 'കോർ';

  @override
  String get muscleCardio => 'കാർഡിയോ';

  @override
  String muscleAlso(String main, String others) {
    return '$main, സഹായത്തിന് $others';
  }

  @override
  String repsShort(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n തവണ',
      one: '$n തവണ',
    );
    return '$_temp0';
  }

  @override
  String secondsShort(String n) {
    return '$n സെക്കൻഡ്';
  }

  @override
  String extraWeightShort(String weight) {
    return '+$weight';
  }

  @override
  String get extraWeight => 'അധിക ഭാരം';

  @override
  String setNumber(String n) {
    return 'സെറ്റ് $n';
  }

  @override
  String rangeReps(String low, String high) {
    return '$low മുതൽ $high വരെ തവണ';
  }

  @override
  String rangeSeconds(String low, String high) {
    return '$low മുതൽ $high വരെ സെക്കൻഡ്';
  }

  @override
  String rangeMinutes(String low, String high) {
    return '$low മുതൽ $high വരെ മിനിറ്റ്';
  }

  @override
  String get heavierNote =>
      'കഴിഞ്ഞ പ്രാവശ്യം എല്ലാ സെറ്റിലും മുഴുവൻ തവണയും നിങ്ങൾ ചെയ്തു. ഇന്ന് ഭാരം അൽപം കൂടുതലാണ്.';

  @override
  String get addSet => 'സെറ്റ് ചേർക്കുക';

  @override
  String get deleteSet => 'ഈ സെറ്റ് ഡിലീറ്റ് ചെയ്യുക';

  @override
  String get setDeleted => 'സെറ്റ് ഡിലീറ്റ് ചെയ്തു';

  @override
  String exerciseRemoved(String name) {
    return '$name നീക്കം ചെയ്തു';
  }

  @override
  String removeExercise(String name) {
    return '$name നീക്കം ചെയ്യുക';
  }

  @override
  String setDone(String n, String name, String amount) {
    return '$name, സെറ്റ് $n, $amount';
  }

  @override
  String changeSet(String n, String name) {
    return '$name, സെറ്റ് $n മാറ്റുക';
  }

  @override
  String workoutSaved(String sets) {
    return 'വർക്കൗട്ട് സേവ് ചെയ്തു: $sets';
  }

  @override
  String get workoutNothing =>
      'ഒരു സെറ്റും ചെയ്തില്ല, അതിനാൽ ഒന്നും സേവ് ചെയ്തില്ല';

  @override
  String get workoutDeleted => 'വർക്കൗട്ട് ഡിലീറ്റ് ചെയ്തു';

  @override
  String get deleteWorkout => 'വർക്കൗട്ട് ഡിലീറ്റ് ചെയ്യുക';

  @override
  String get workoutNotInGoal =>
      'ട്രെയിനിങ്ങിൽ ചെലവാകുന്ന ഊർജം, നിങ്ങൾക്ക് കഴിക്കാവുന്ന ഭക്ഷണത്തോട് കൂട്ടില്ല. ട്രെയിനിങ് ദിവസങ്ങൾക്കുള്ള ഇടം നിങ്ങളുടെ പ്രതിദിന ലക്ഷ്യത്തിലുണ്ട്.';

  @override
  String get workoutCare =>
      'വേദന തോന്നിയാൽ നിർത്തൂ. രോഗമോ പരിക്കോ ഉണ്ടെങ്കിൽ, അല്ലെങ്കിൽ ഗർഭകാലത്ത്, തുടങ്ങുന്നതിന് മുൻപ് ഒരു ഡോക്ടറോട് ചോദിക്കൂ.';

  @override
  String get workoutNoExercises => 'ആദ്യത്തെ വ്യായാമം ചേർക്കുക';

  @override
  String get sets => 'സെറ്റ്';

  @override
  String get least => 'മുതൽ';

  @override
  String get most => 'വരെ';

  @override
  String get workoutFailed => 'നിങ്ങളുടെ വർക്കൗട്ടുകൾ ലോഡ് ആയില്ല.';

  @override
  String get workoutGone => 'ഈ വർക്കൗട്ട് ഇപ്പോൾ ഇല്ല.';

  @override
  String get trainingTitle => 'ട്രെയിനിങ്';

  @override
  String trainingCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n വർക്കൗട്ടുകൾ',
      one: '$n വർക്കൗട്ട്',
    );
    return '$_temp0';
  }

  @override
  String get setsPerWeek => 'ആഴ്ചയിൽ ഓരോ മസിലിനും ചെയ്ത സെറ്റ്';

  @override
  String setsRangeNote(String low, String high) {
    return 'രണ്ട് വരകൾ $low മുതൽ $high വരെ സെറ്റ് കാണിക്കുന്നു, നിങ്ങൾക്ക് നല്ല അളവാണിത്. സഹായിക്കുക മാത്രം ചെയ്യുന്ന മസിലിന് പകുതിയായി കണക്കാക്കും.';
  }

  @override
  String muscleSets(String muscle, String sets) {
    return '$muscle: ആഴ്ചയിൽ $sets സെറ്റ്';
  }

  @override
  String get progress => 'പുരോഗതി';

  @override
  String progressLoad(String unit) {
    return 'ഒറ്റത്തവണ ഉയർത്താവുന്ന പരമാവധി ഭാരം, ഏകദേശ കണക്ക്, $unit-ൽ';
  }

  @override
  String get progressReps => 'ഒരു സെറ്റിൽ ഏറ്റവും കൂടുതൽ തവണ ചെയ്തത്';

  @override
  String get progressSeconds => 'ഏറ്റവും നീണ്ട സെറ്റ്, സെക്കൻഡിൽ';

  @override
  String get progressMinutes => 'ഏറ്റവും കൂടുതൽ സമയം ചെയ്തത്, മിനിറ്റിൽ';

  @override
  String get progressSoon =>
      'ഈ വ്യായാമമുള്ള രണ്ടാമത്തെ വർക്കൗട്ടിന് ശേഷം വര തുടങ്ങും.';

  @override
  String get chooseExercise => 'വ്യായാമം';

  @override
  String progressWords(String n, String low, String high) {
    return '$n വർക്കൗട്ടുകൾ, $low മുതൽ $high വരെ';
  }

  @override
  String get weightMissing => 'ഭാരം ചേർക്കുക';

  @override
  String get checkIn => 'പുരോഗതി പരിശോധന';

  @override
  String checkInFrom(String day) {
    return 'നിങ്ങളുടെ അടുത്ത പുരോഗതി പരിശോധന: $day.';
  }

  @override
  String checkInNeeds(String days, String first, String second) {
    return 'രണ്ടാഴ്ച കൂടുമ്പോൾ നിങ്ങളുടെ ലക്ഷ്യം ഫലം തരുന്നുണ്ടോ എന്ന് CaloLens ആപ്പിന് പരിശോധിക്കാം. അതിന് കഴിഞ്ഞ 14 ദിവസത്തിൽ 10 ദിവസത്തെ ഭക്ഷണവും (ഇപ്പോൾ $days), ഓരോ ആഴ്ചയിലും 4 ദിവസം രാവിലത്തെ ഭാരവും (ഇപ്പോൾ $first, $second) വേണം.';
  }

  @override
  String get checkInKeep => 'ഇങ്ങനെ തന്നെ തുടരൂ';

  @override
  String get checkInLess => 'അൽപം കുറച്ച് കഴിക്കൂ';

  @override
  String get checkInMore => 'അൽപം കൂടുതൽ കഴിക്കൂ';

  @override
  String get checkInMove => 'അൽപം കൂടി സജീവമാകൂ';

  @override
  String get checkInMeet => 'ആദ്യം ലക്ഷ്യം പാലിക്കൂ';

  @override
  String get checkInNumbers => 'നിങ്ങളുടെ കഴിഞ്ഞ രണ്ടാഴ്ച';

  @override
  String checkInDown(String weight) {
    return 'ഒരാഴ്ച കൊണ്ട് നിങ്ങളുടെ ശരാശരി ഭാരം $weight കുറഞ്ഞു.';
  }

  @override
  String checkInUp(String weight) {
    return 'ഒരാഴ്ച കൊണ്ട് നിങ്ങളുടെ ശരാശരി ഭാരം $weight കൂടി.';
  }

  @override
  String get checkInSame => 'നിങ്ങളുടെ ശരാശരി ഭാരം മാറിയില്ല.';

  @override
  String checkInWaist(String length) {
    return 'നിങ്ങളുടെ അരവണ്ണം $length കുറഞ്ഞു.';
  }

  @override
  String get checkInWhyKeep =>
      'ഇത് നിങ്ങളുടെ ലക്ഷ്യത്തിന് ചേരുന്നതാണ്, അതിനാൽ ഒന്നും മാറ്റേണ്ടതില്ല.';

  @override
  String get checkInWhyStuck =>
      'നിങ്ങൾ ലക്ഷ്യം പാലിച്ചു, പക്ഷേ അതുകൊണ്ട് ഭാരം കാര്യമായി കുറയുന്നില്ല. പ്രോട്ടീൻ അതേപടി തുടരും, അന്നജവും കൊഴുപ്പും അൽപം കുറയും.';

  @override
  String get checkInWhyGain =>
      'മസിലിന് വളരാൻ കഴിയുന്നതിനേക്കാൾ വേഗത്തിലാണിത്. പ്രോട്ടീൻ അതേപടി തുടരും, അന്നജവും കൊഴുപ്പും അൽപം കുറയും.';

  @override
  String get checkInWhyKeepLess =>
      'ഭാരം ഏകദേശം ഇതേപോലെ നിലനിർത്താനാണ് നിങ്ങൾ ആഗ്രഹിക്കുന്നത്. പ്രോട്ടീൻ അതേപടി തുടരും, അന്നജവും കൊഴുപ്പും അൽപം കുറയും.';

  @override
  String get checkInWhyFast =>
      'ഇത്ര വേഗത്തിലായാൽ മസിലും നഷ്ടപ്പെടാം. അൽപം കൂടുതൽ ഭക്ഷണം മസിൽ നിലനിർത്താൻ സഹായിക്കും.';

  @override
  String get checkInWhySlow =>
      'മസിൽ കാര്യമായി വളരാൻ ഈ വേഗം പോരാ. അൽപം കൂടുതൽ ഭക്ഷണം സഹായിക്കും.';

  @override
  String get checkInWhyMove =>
      'നിങ്ങളുടെ ലക്ഷ്യം ഇപ്പോൾത്തന്നെ സുരക്ഷിതമായ ഏറ്റവും കുറഞ്ഞ അളവിലാണ്. ദിവസം ഏകദേശം 2,000 ചുവടുകൾ കൂടി നടക്കാനോ, ആഴ്ചയിൽ രണ്ടു തവണ 30 മിനിറ്റ് ആയാസമില്ലാതെ നടക്കാനോ ശ്രമിക്കൂ.';

  @override
  String checkInWhyMeet(String eaten, String goal) {
    return 'നിങ്ങൾ ദിവസം $eaten kcal കഴിച്ചു, നിങ്ങളുടെ ലക്ഷ്യം $goal kcal ആണ്. ലക്ഷ്യം മാറ്റുന്നതിന് മുൻപ്, രണ്ടാഴ്ച അതിനോട് കൂടുതൽ അടുത്തെത്താൻ ശ്രമിക്കൂ.';
  }

  @override
  String get checkInAverage => 'ശരാശരി ഭാരം';

  @override
  String checkInWeights(String before, String after) {
    return '$before, പിന്നെ $after';
  }

  @override
  String get checkInEaten => 'ദിവസം നിങ്ങൾ കഴിച്ചത്';

  @override
  String get checkInUses => 'ദിവസം ശരീരം ഉപയോഗിക്കുന്നത്, ഏകദേശം';

  @override
  String checkInSet(String kcal) {
    return 'ലക്ഷ്യം $kcal kcal ആക്കുക';
  }

  @override
  String get checkInStay => 'എന്റെ ലക്ഷ്യം മാറ്റേണ്ട';

  @override
  String get checkInNote =>
      'നിങ്ങൾ ഡയറിയിൽ ചേർത്തതിൽ നിന്ന് ഈ ഫോണിൽ കണക്കാക്കിയത്. ഇത് ഏകദേശ കണക്കാണ്, വൈദ്യോപദേശമല്ല.';

  @override
  String get waistAdd => 'നിങ്ങളുടെ അരവണ്ണം ചേർക്കുക';

  @override
  String get waistNote =>
      'പുരുഷന്മാർക്ക് പൊക്കിളിന്റെ ഭാഗത്ത്, സ്ത്രീകൾക്ക് ഏറ്റവും ഇടുങ്ങിയ ഭാഗത്ത്. രാവിലെ, മാസത്തിൽ ഒന്നോ രണ്ടോ തവണ.';

  @override
  String waistSaved(String length) {
    return 'അരവണ്ണം സേവ് ചെയ്തു: $length';
  }

  @override
  String waistOn(String length, String day) {
    return '$length, $day';
  }

  @override
  String learnedKcal(String kcal) {
    return 'നിങ്ങളുടെ പുരോഗതി പരിശോധനകളിൽ കണ്ടെത്തിയ, ദിവസം $kcal kcal ഇതിൽ ഉൾപ്പെടുന്നു.';
  }

  @override
  String get guides => 'ഗൈഡുകൾ';

  @override
  String get guide => 'ഗൈഡ്';

  @override
  String get guidesIntro =>
      'ഭക്ഷണത്തെയും ട്രെയിനിങ്ങിനെയും കുറിച്ചുള്ള ചെറു ലേഖനങ്ങൾ, അവയ്ക്ക് ആധാരമായ പഠനങ്ങൾ സഹിതം.';

  @override
  String guideMinutes(String n) {
    return 'വായിക്കാൻ $n മിനിറ്റ്';
  }

  @override
  String get guideStudies => 'ഇതിന് ആധാരമായ പഠനങ്ങൾ';

  @override
  String get guideNext => 'അടുത്തത്';

  @override
  String get guideBoth => 'കൊഴുപ്പ് കുറയ്ക്കാം, മസിൽ കൂട്ടാം';

  @override
  String get guideCalories => 'കലോറി പ്രവർത്തിക്കുന്ന വിധം';

  @override
  String get guideProtein => 'ഇന്ത്യൻ ഭക്ഷണത്തിൽ നിന്ന് പ്രോട്ടീൻ';

  @override
  String get guideCarbsFat => 'അന്നജവും കൊഴുപ്പും';

  @override
  String get guideAround => 'വർക്കൗട്ടിന് മുൻപും ശേഷവും കഴിക്കേണ്ടത്';

  @override
  String get guideTraining => 'ട്രെയിനിങ് ചെയ്യേണ്ട വിധം';

  @override
  String get guideCardio => 'കാർഡിയോയും ചുവടുകളും';

  @override
  String get guideSleep => 'ഉറക്കവും സമ്മർദവും';

  @override
  String get guideSupplements => 'സപ്ലിമെന്റുകൾ';

  @override
  String get guideProgress => 'പുരോഗതി അളക്കൽ';

  @override
  String get guidesNote => 'ഭക്ഷണം, ട്രെയിനിങ്, ഉറക്കം എന്നിവയും മറ്റും';

  @override
  String get foodPictures => 'വിഭവങ്ങളുടെ ചിത്രങ്ങൾ ഡൗൺലോഡ് ചെയ്യുക';

  @override
  String get foodPicturesNote =>
      'ചെറിയ ചിത്രങ്ങൾ ഒരുമിച്ചാണ് വരുന്നത്, അതിനാൽ നിങ്ങൾ എന്ത് കഴിക്കുന്നുവെന്ന് ആരും അറിയില്ല. നിങ്ങൾ ഒരു വിഭവം തുറക്കുമ്പോൾ അതിന്റെ വലിയ ചിത്രം ലോഡ് ആകും.';

  @override
  String pictureBy(String author, String licence) {
    return 'ഫോട്ടോ: $author, $licence';
  }

  @override
  String get pictureCredits => 'ഫോട്ടോ എടുത്തവർ';

  @override
  String get pictureCreditsIntro =>
      'ചിത്രങ്ങൾ Wikimedia Commons എന്നതിലെ സന്നദ്ധപ്രവർത്തകരുടേതാണ്. അവ ചെറുതാക്കിയിട്ടുണ്ട്, ചിലതിന്റെ അരികുകൾ മുറിച്ചിട്ടുമുണ്ട്. ലൈസൻസ് കാണാൻ ഒന്നിൽ ടാപ്പ് ചെയ്യൂ.';

  @override
  String get leavesFood => 'ഏത് വിഭവത്തിന്റെ ചിത്രമാണ് നിങ്ങൾ തുറക്കുന്നതെന്ന്';

  @override
  String get foodDatabase => 'ഭക്ഷണ ഡാറ്റാബേസ്';

  @override
  String get foodDatabaseNote =>
      'എല്ലാ വിഭവങ്ങളും, അവയുടെ സംഖ്യകളും ചിത്രങ്ങളും';

  @override
  String get allFoods => 'എല്ലാ വിഭവങ്ങളും';

  @override
  String foodCount(int count, String shown) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$shown വിഭവങ്ങൾ',
      one: '$count വിഭവം',
    );
    return '$_temp0';
  }

  @override
  String get foodSources => 'ഉറവിടങ്ങൾ';

  @override
  String get foodSourcesNote =>
      'ഒരേ വിഭവം രണ്ട് ഉറവിടങ്ങളിൽ ഉണ്ടെങ്കിൽ, ഈ ലിസ്റ്റിൽ മുകളിലുള്ള ഉറവിടത്തിലേതാണ് തിരയുമ്പോൾ കാണിക്കുക. ഡയറിയിൽ ചേർത്ത ഭക്ഷണം അതുപോലെയുണ്ടാകും.';

  @override
  String get yourFoods => 'നിങ്ങളുടെ വിഭവങ്ങൾ';

  @override
  String get yourFoodsNote => 'എപ്പോഴും ഓൺ, എപ്പോഴും ആദ്യം';

  @override
  String get indianDishes => 'ഇന്ത്യൻ വിഭവങ്ങൾ';

  @override
  String get packagedFoods => 'പാക്കറ്റ് ഭക്ഷണങ്ങൾ';

  @override
  String get sourceUsdaLong => 'USDA ഭക്ഷണ ഡാറ്റ';

  @override
  String moveUp(String name) {
    return '$name മുകളിലേക്ക് നീക്കുക';
  }

  @override
  String moveDown(String name) {
    return '$name താഴേക്ക് നീക്കുക';
  }

  @override
  String get pictures => 'ചിത്രങ്ങൾ';

  @override
  String get picturesAll => 'എല്ലാ ചിത്രങ്ങളും ഈ ഫോണിൽ സൂക്ഷിക്കുക';

  @override
  String picturesAllNote(String mb) {
    return '$mb MB, Wi-Fi ഉപയോഗിക്കുന്നതാണ് നല്ലത്. പുതിയവ തനിയെ വന്നുകൊള്ളും.';
  }

  @override
  String picturesComing(String here, String total) {
    return '$total ചിത്രങ്ങളിൽ $here എണ്ണം എത്തി';
  }

  @override
  String picturesHere(String total, String mb) {
    return '$total ചിത്രങ്ങളും എത്തി, $mb MB';
  }

  @override
  String get picturesStopped =>
      'ഡൗൺലോഡ് നിന്നുപോയി. ഇന്റർനെറ്റ് കണക്ഷൻ പരിശോധിച്ച് വീണ്ടും ശ്രമിക്കൂ.';

  @override
  String get picturesLook => 'പുതിയ ചിത്രങ്ങൾ ഉണ്ടോയെന്ന് നോക്കുക';

  @override
  String get picturesFresh => 'പുതിയ ചിത്രങ്ങൾ എത്തി';

  @override
  String get picturesSame => 'ഏറ്റവും പുതിയ ചിത്രങ്ങൾ നിങ്ങൾക്കുണ്ട്';

  @override
  String get picturesFailed =>
      'ചിത്രങ്ങൾ ലോഡ് ആയില്ല. ഇന്റർനെറ്റ് കണക്ഷൻ പരിശോധിക്കൂ.';

  @override
  String get picturesDelete => 'വലിയ ചിത്രങ്ങൾ ഡിലീറ്റ് ചെയ്യുക';

  @override
  String get picturesDeleted => 'വലിയ ചിത്രങ്ങൾ ഡിലീറ്റ് ചെയ്തു';

  @override
  String get nutrientsShown => 'കാണിക്കേണ്ട പോഷകങ്ങൾ';

  @override
  String get nutrientsShownNote =>
      'പ്രോട്ടീൻ, അന്നജം, കൊഴുപ്പ് എന്നിവയ്ക്ക് പുറമെ. ഇവയിൽ ചിലതിന്റെ വിവരം പല വിഭവങ്ങൾക്കും ഇല്ല.';

  @override
  String get sugar => 'പഞ്ചസാര';

  @override
  String get satFat => 'പൂരിത കൊഴുപ്പ്';

  @override
  String get sodium => 'സോഡിയം';

  @override
  String get filter => 'ഫിൽറ്റർ';

  @override
  String get filterAll => 'എല്ലാം';

  @override
  String get filterEdited => 'തിരുത്തിയത്';

  @override
  String get filterHidden => 'മറച്ചത്';

  @override
  String filtersOn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ഫിൽറ്ററുകൾ',
      one: '$count ഫിൽറ്റർ',
    );
    return '$_temp0';
  }

  @override
  String get filterClear => 'ഫിൽറ്ററുകൾ ഒഴിവാക്കുക';

  @override
  String filterShow(int count, String shown) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$shown വിഭവങ്ങൾ കാണിക്കുക',
      one: '$count വിഭവം കാണിക്കുക',
      zero: 'വിഭവങ്ങളില്ല',
    );
    return '$_temp0';
  }

  @override
  String get foodKind => 'ഭക്ഷണത്തിന്റെ തരം';

  @override
  String get foodSource => 'ഉറവിടം';

  @override
  String get foodOrder => 'ക്രമം';

  @override
  String get orderName => 'പേര്';

  @override
  String get orderKcal => 'കൂടുതൽ കലോറി';

  @override
  String get orderProtein => 'കൂടുതൽ പ്രോട്ടീൻ';

  @override
  String get kindFlatbread => 'റൊട്ടി, ദോശ';

  @override
  String get kindBread => 'ബ്രെഡ്';

  @override
  String get kindGrain => 'ചോറ്, ധാന്യങ്ങൾ';

  @override
  String get kindCurry => 'പരിപ്പ്, കറികൾ';

  @override
  String get kindMeat => 'ഇറച്ചി';

  @override
  String get kindFish => 'മീൻ';

  @override
  String get kindEgg => 'മുട്ട';

  @override
  String get kindDairy => 'പാൽ, തൈര്';

  @override
  String get kindVegetable => 'പച്ചക്കറികൾ';

  @override
  String get kindFruit => 'പഴങ്ങൾ';

  @override
  String get kindNut => 'നട്സ്, വിത്തുകൾ';

  @override
  String get kindSweet => 'മധുരപലഹാരം';

  @override
  String get kindSnack => 'ലഘുഭക്ഷണം';

  @override
  String get kindFastFood => 'ഫാസ്റ്റ് ഫുഡ്';

  @override
  String get kindHotDrink => 'ചായ, കാപ്പി';

  @override
  String get kindDrink => 'തണുത്ത പാനീയം';

  @override
  String get kindFat => 'എണ്ണ, നെയ്യ്';

  @override
  String get kindOther => 'മറ്റുള്ളവ';

  @override
  String get noFoodsHere => 'ഇവിടെ ഒന്നുമില്ല';

  @override
  String get noFoodsYours => 'നിങ്ങൾ സ്വയം ചേർക്കുന്ന വിഭവങ്ങൾ ഇവിടെ കാണാം.';

  @override
  String get noFoodsEdited =>
      'സംഖ്യകളോ പേരോ ചിത്രമോ മാറ്റാൻ, ഏതെങ്കിലും വിഭവം തുറന്ന് “വിഭവം തിരുത്തുക” എന്നതിൽ ടാപ്പ് ചെയ്യൂ.';

  @override
  String get noFoodsFavourites =>
      'ഒരു വിഭവത്തിന്റെ നക്ഷത്രത്തിൽ ടാപ്പ് ചെയ്താൽ അത് ഇവിടെ കാണാം.';

  @override
  String get noFoodsHidden =>
      'നിങ്ങൾ മറയ്ക്കുന്ന വിഭവങ്ങൾ എല്ലാ ലിസ്റ്റുകളിൽ നിന്നും തിരച്ചിലിൽ നിന്നും മാറും, അവ ഇവിടെ ഉണ്ടാകും.';

  @override
  String get noFoodsFilter =>
      'ചേരുന്ന വിഭവമൊന്നുമില്ല. ഫിൽറ്ററുകൾ കുറയ്ക്കൂ, അല്ലെങ്കിൽ മറ്റൊരു വാക്ക് പരീക്ഷിക്കൂ.';

  @override
  String get noData => 'വിവരമില്ല';

  @override
  String get hideFood => 'മറയ്ക്കുക';

  @override
  String get unhideFood => 'വീണ്ടും കാണിക്കുക';

  @override
  String get foodHidden => 'മറച്ചു. ഡയറിയിൽ ചേർത്ത ഭക്ഷണം അതുപോലെയുണ്ടാകും.';

  @override
  String get foodShown => 'വിഭവം തിരികെ വന്നു';

  @override
  String get addToMeal => 'ഭക്ഷണത്തിൽ ചേർക്കുക';

  @override
  String get backToOriginal => 'ആദ്യത്തെ രൂപത്തിലാക്കുക';

  @override
  String get originalBack => 'ആദ്യത്തെ രൂപം തിരികെ വന്നു';

  @override
  String get similarFood => 'സമാനമായ ഒരു വിഭവം';

  @override
  String updateOldMeals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'മുൻപ് ചേർത്ത $count നേരത്തെ ഭക്ഷണത്തിൽ വേറെ സംഖ്യകളാണ്.',
      one: 'മുൻപ് ചേർത്ത $count നേരത്തെ ഭക്ഷണത്തിൽ വേറെ സംഖ്യകളാണ്.',
    );
    return '$_temp0';
  }

  @override
  String get updateOldMealsYes => 'അപ്ഡേറ്റ് ചെയ്യുക';

  @override
  String oldMealsUpdated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count നേരത്തെ ഭക്ഷണം അപ്ഡേറ്റ് ചെയ്തു',
      one: '$count നേരത്തെ ഭക്ഷണം അപ്ഡേറ്റ് ചെയ്തു',
    );
    return '$_temp0';
  }

  @override
  String get picture => 'ചിത്രം';

  @override
  String get pictureTake => 'ഫോട്ടോ എടുക്കുക';

  @override
  String get pictureChoose => 'ആപ്പിൽ നിന്ന് തിരഞ്ഞെടുക്കുക';

  @override
  String get pictureNone => 'ചിത്രം വേണ്ട';

  @override
  String get pictureUsual => 'സാധാരണ ചിത്രം';

  @override
  String get pictureYours => 'നിങ്ങളുടെ ഫോട്ടോ';

  @override
  String get searchPictures => 'ചിത്രങ്ങൾ തിരയുക';

  @override
  String get searchPackaged => 'പാക്കറ്റ് ഭക്ഷണങ്ങൾ ഓൺലൈനിൽ തിരയുക';

  @override
  String get searchPackagedNote =>
      'ഈ വാക്ക് മാത്രം Open Food Facts എന്നതിലേക്ക് അയയ്ക്കും';

  @override
  String packagedNone(String query) {
    return '“$query” എന്നതിന് പൂർണ വിവരങ്ങളുള്ള ഉൽപന്നമൊന്നും Open Food Facts ഡാറ്റാബേസിൽ ഇല്ല.';
  }

  @override
  String get packagedBusy =>
      'Open Food Facts എന്നതിൽ ഇപ്പോൾ വളരെയധികം തിരച്ചിലുകൾ നടക്കുന്നു. ഒരു മിനിറ്റ് കഴിഞ്ഞ് വീണ്ടും ശ്രമിക്കൂ.';

  @override
  String get ukBody =>
      'പല വിഭവങ്ങളുടെയും വിവരങ്ങൾ യു.കെ. സർക്കാർ പ്രസിദ്ധീകരിച്ച McCance and Widdowson’s Composition of Foods എന്നതിൽ നിന്നാണ്. Open Government Licence v3.0 പ്രകാരം ലൈസൻസ് നൽകിയ പൊതുമേഖലാ വിവരങ്ങൾ ഇതിൽ അടങ്ങിയിരിക്കുന്നു. യു.കെ. ഈ ആപ്പിനെ ഔദ്യോഗികമായി പിന്തുണയ്ക്കുന്നില്ല. ഇതിലെ അന്നജത്തിന്റെ കണക്കിൽ നാരുകൾ ഉൾപ്പെടുന്നില്ല, USDA കണക്കിൽ ഉൾപ്പെടുന്നു.';

  @override
  String howToDo(String name) {
    return '$name ചെയ്യുന്ന വിധം';
  }

  @override
  String figureOf(String name, String muscles) {
    return '$name വ്യായാമത്തിന്റെ ചിത്രം. $muscles.';
  }

  @override
  String get worksMost => 'കൂടുതൽ പ്രവർത്തിക്കുന്നത്';

  @override
  String get helps => 'സഹായം';

  @override
  String get youNeed => 'വേണ്ടത്';

  @override
  String get gearDumbbell => 'ഡംബെൽ';

  @override
  String get gearBarbell => 'ബാർബെൽ';

  @override
  String get gearMachine => 'മെഷീൻ അല്ലെങ്കിൽ കേബിൾ';

  @override
  String get stopFigure => 'ചലനം നിർത്തുക';

  @override
  String get playFigure => 'ചലനം കാണിക്കുക';

  @override
  String get figureStart => 'തുടക്കം';

  @override
  String get figureEnd => 'അവസാനം';

  @override
  String get tipsUnchecked =>
      'ചിത്രവും നിർദേശങ്ങളും CaloLens തയ്യാറാക്കിയതാണ്. ഒരു പരിശീലകനും ഇവ ഇതുവരെ പരിശോധിച്ചിട്ടില്ല.';

  @override
  String get tipsInEnglish =>
      'നിർദേശങ്ങൾ തൽക്കാലം ഇംഗ്ലീഷിലും ഹിന്ദിയിലും മാത്രമാണ്.';

  @override
  String get logScan => 'സ്കാൻ';

  @override
  String get scanTitle => 'പാക്കറ്റ് സ്കാൻ ചെയ്യുക';

  @override
  String get scanPoint => 'ബാർകോഡ് അല്ലെങ്കിൽ പോഷക പട്ടിക';

  @override
  String get scanPointTable => 'പോഷക പട്ടികയ്ക്ക് നേരെ പിടിക്കൂ';

  @override
  String get scanReading => 'പട്ടിക വായിക്കുന്നു, ഫോൺ അനക്കരുത്';

  @override
  String get scanReadingPhoto => 'ഫോട്ടോ വായിക്കുന്നു';

  @override
  String get scanReadTable => 'പകരം പട്ടിക വായിക്കുക';

  @override
  String get scanNowTable => 'ഇനി പോഷക പട്ടിക';

  @override
  String get scanNotFound =>
      'Open Food Facts ഡാറ്റാബേസിൽ ഈ ബാർകോഡ് ഇതുവരെ ചേർത്തിട്ടില്ല. ക്യാമറ പോഷക പട്ടികയ്ക്ക് നേരെ പിടിക്കൂ. പിന്നീട് ഈ വിഭവം നിങ്ങളുടെ ലിസ്റ്റിൽ ഉണ്ടാകും, വീണ്ടും ഉപയോഗിക്കാം.';

  @override
  String get scanNoValues =>
      'Open Food Facts ഡാറ്റാബേസിൽ ഈ ഉൽപന്നം ഉണ്ട്, പക്ഷേ അതിന്റെ പോഷക വിവരങ്ങൾ ഇല്ല, അല്ലെങ്കിൽ തെറ്റാണ്. ക്യാമറ പാക്കറ്റിലെ പോഷക പട്ടികയ്ക്ക് നേരെ പിടിക്കൂ.';

  @override
  String get scanTableOffline =>
      'അല്ലെങ്കിൽ ക്യാമറ പോഷക പട്ടികയ്ക്ക് നേരെ പിടിക്കൂ. ഇത് ഇന്റർനെറ്റ് ഇല്ലാതെയും പ്രവർത്തിക്കും.';

  @override
  String get scanType => 'സംഖ്യകൾ ടൈപ്പ് ചെയ്യുക';

  @override
  String get scanUnclear => 'പട്ടിക വായിക്കാൻ പ്രയാസമാണ്';

  @override
  String get scanUnclearTip =>
      'ഫോൺ അടുത്ത്, നേരെ പിടിക്കൂ. പാക്കറ്റിൽ വെളിച്ചം തട്ടി തിളങ്ങാതെ നോക്കൂ.';

  @override
  String scanMissing(String names) {
    return 'കണ്ടെത്തിയില്ല: $names.';
  }

  @override
  String get scanNoTable => 'പോഷക പട്ടിക കണ്ടെത്തിയില്ല';

  @override
  String get scanNoTableTip =>
      'പട്ടിക മുഴുവനും ഫോട്ടോയിൽ വ്യക്തമായി കാണണം, അത് ഇംഗ്ലീഷിൽ ആയിരിക്കുകയും വേണം.';

  @override
  String scanReadWith(String provider) {
    return '$provider ഉപയോഗിച്ച് വായിക്കുക';
  }

  @override
  String scanAsking(String provider) {
    return '$provider പട്ടിക വായിക്കുന്നു';
  }

  @override
  String get scanTableRead => 'പട്ടിക വായിച്ചു';

  @override
  String get scanNumber => 'അല്ലെങ്കിൽ ബാർകോഡ് ടൈപ്പ് ചെയ്യുക';

  @override
  String get scanAgain => 'വീണ്ടും സ്കാൻ ചെയ്യുക';

  @override
  String get scanTableOpen => 'സംഖ്യകൾ പരിശോധിക്കാൻ ടാപ്പ് ചെയ്യൂ.';

  @override
  String get scanPrivacy =>
      'പട്ടികകൾ വായിക്കുന്നത് ഈ ഫോണിൽ തന്നെയാണ്. ബാർകോഡ് നമ്പർ മാത്രമാണ് അയയ്ക്കുന്നത്, Open Food Facts എന്നതിലേക്ക്. അവിടത്തെ വിവരങ്ങൾ സന്നദ്ധപ്രവർത്തകർ നൽകുന്നതാണ്, അതിനാൽ ലേബലുമായി ഒത്തുനോക്കൂ.';

  @override
  String get scanRowNote => 'പോഷക പട്ടികയിൽ നിന്ന് ഈ ഫോം പൂരിപ്പിക്കും';

  @override
  String get labelPhoto => 'പോഷക പട്ടിക';

  @override
  String get labelPhotoOpen => 'പോഷക പട്ടികയുടെ ഫോട്ടോ, തുറക്കുക';

  @override
  String get labelCompare => 'സംഖ്യകൾ ഫോട്ടോയുമായി ഒത്തുനോക്കൂ.';

  @override
  String labelDoubts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ഫോട്ടോയുമായി ഒത്തുനോക്കൂ. $count സംഖ്യകൾ പരിശോധിക്കണം.',
      one: 'ഫോട്ടോയുമായി ഒത്തുനോക്കൂ. 1 സംഖ്യ പരിശോധിക്കണം.',
    );
    return '$_temp0';
  }

  @override
  String get labelCheck => 'പരിശോധിക്കൂ';

  @override
  String get labelNotRead => 'വായിക്കാനായില്ല. ടൈപ്പ് ചെയ്യൂ.';

  @override
  String get hundredMl => '100 ml';

  @override
  String get frontPhoto => 'മുൻവശത്തിന്റെ ഫോട്ടോ';

  @override
  String get frontNoName =>
      'പേര് വായിക്കാനായില്ല. ഈ ഫോട്ടോ ഇപ്പോൾ ഈ വിഭവത്തിന്റെ ചിത്രമാണ്.';

  @override
  String get units => 'അളവുകൾ';

  @override
  String get unitsMetric => 'മെട്രിക്';

  @override
  String get unitsUs => 'അമേരിക്കൻ';

  @override
  String get lockBackup => 'രഹസ്യവാചകം കൊണ്ട് ലോക്ക് ചെയ്യുക';

  @override
  String get lockBackupOn =>
      'രഹസ്യവാചകം അറിയാവുന്നവർക്ക് മാത്രമേ ഫയൽ തുറക്കാനാകൂ.';

  @override
  String get lockBackupOff => 'ഫയൽ കൈയിലുള്ള ആർക്കും അത് വായിക്കാം.';

  @override
  String get backupPhotos => 'ഭക്ഷണ ഫോട്ടോകൾ ചേർക്കുക';

  @override
  String backupPhotosNote(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ഫോട്ടോകൾ, ഏകദേശം $size',
      one: '1 ഫോട്ടോ, ഏകദേശം $size',
    );
    return '$_temp0';
  }

  @override
  String get backupNoPhotos => 'ഭക്ഷണ ഫോട്ടോകളൊന്നും ഇതുവരെ സൂക്ഷിച്ചിട്ടില്ല';

  @override
  String get backupSaving => 'സേവ് ചെയ്യുന്നു';

  @override
  String backupSavedOpen(String file) {
    return '$file\nഇത് സുരക്ഷിതമായ ഒരിടത്ത് സൂക്ഷിക്കൂ. ഇത് കൈയിലുള്ള ആർക്കും വായിക്കാം.';
  }

  @override
  String photosRestored(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ഫോട്ടോകൾ അവയുടെ ഭക്ഷണത്തിനൊപ്പം തിരിച്ചെത്തി.',
      one: '1 ഫോട്ടോ അതിന്റെ ഭക്ഷണത്തിനൊപ്പം തിരിച്ചെത്തി.',
    );
    return '$_temp0';
  }

  @override
  String get startSkip => 'ഒഴിവാക്കുക';

  @override
  String get startNext => 'അടുത്തത്';

  @override
  String get startNotNow => 'ഇപ്പോൾ വേണ്ട';

  @override
  String get startLater => 'പിന്നീട്';

  @override
  String startPageOf(int n, int all) {
    return '$all പേജിൽ $n';
  }

  @override
  String get startSkipped =>
      'നിങ്ങളുടെ ഉത്തരങ്ങൾ സൂക്ഷിച്ചിട്ടുണ്ട്. സെറ്റിങ്സിൽ നിന്ന് എപ്പോൾ വേണമെങ്കിലും തുടരാം.';

  @override
  String get typeNumber => 'ടൈപ്പ് ചെയ്യാൻ ടാപ്പ് ചെയ്യൂ';

  @override
  String get startHello => 'നമസ്കാരം.';

  @override
  String get startHelloNote =>
      'ഞങ്ങൾ മൂന്ന് പൊട്ടുകളാണ്, കുറച്ച് ചോദ്യങ്ങളുണ്ട്. എല്ലാ ഉത്തരവും പിന്നീട് മാറ്റാം.';

  @override
  String get startHaveBackup => 'എനിക്ക് ബാക്കപ്പ് ഉണ്ട്';

  @override
  String get startPlate => 'നിങ്ങളുടെ പ്ലേറ്റിൽ എന്താണ്?';

  @override
  String get startPlateNote =>
      'കുറച്ച് വിഭവങ്ങളിൽ ടാപ്പ് ചെയ്യൂ. ചായയും കണക്കിൽ വരും. ക്ഷമിക്കണം.';

  @override
  String startPlateAdd(String food, String kcal) {
    return 'പ്ലേറ്റിൽ വയ്ക്കുക: $food, $kcal kcal';
  }

  @override
  String get startPlateOff => 'അവസാനത്തേത് എടുത്തുമാറ്റുക';

  @override
  String get startAte => 'ഞാൻ ഇത് ശരിക്കും കഴിച്ചു';

  @override
  String get startPlaying => 'വെറുതെ കളിച്ചതാണ്';

  @override
  String get startAteSaved => 'ഇത് നിങ്ങളുടെ ഡയറിയിലുണ്ട്.';

  @override
  String get startKitchen => 'ഏത് രുചിയാണ് വീടിനെ ഓർമ്മിപ്പിക്കുന്നത്?';

  @override
  String get startKitchenNote =>
      'നിങ്ങളുടെ ഭക്ഷണം തിരിച്ചറിയാൻ ഇത് സഹായിക്കും. മറ്റു ഭക്ഷണങ്ങളും കഴിക്കാം.';

  @override
  String get startBothKitchens => 'രണ്ടും';

  @override
  String get startAge => 'നിങ്ങൾക്ക് എത്ര വയസ്സായി?';

  @override
  String get startAgeNote => 'കേക്ക് വെറും അലങ്കാരമാണ്.';

  @override
  String get startYoung =>
      'കലോറി കണക്കുകൂട്ടൽ മുതിർന്നവർക്ക് മാത്രമുള്ളതാണ്, അതിനാൽ ആ ചോദ്യങ്ങൾ ഒഴിവാക്കുന്നു. ബാക്കി എല്ലാം നിങ്ങൾക്കും ഉപയോഗിക്കാം.';

  @override
  String get startHeight => 'നിങ്ങളുടെ ഉയരം എത്രയാണ്?';

  @override
  String get startHeightNote => 'ഓരോ നിമിഷവും ഉയരം കൂടുന്നു.';

  @override
  String get startWeight => 'നിങ്ങളുടെ ഭാരം എത്രയാണ്?';

  @override
  String get startWeightNote => 'തുടങ്ങാൻ ഒരു സംഖ്യ, അത്രമാത്രം.';

  @override
  String get startFat => 'ശരീരത്തിലെ കൊഴുപ്പ് എത്രയാണ്?';

  @override
  String get startFatNote =>
      'ഏകദേശ സംഖ്യ മതി. ശരിയായ പ്രോട്ടീൻ അളവ് കണ്ടെത്താൻ ഇത് സഹായിക്കും.';

  @override
  String get startFatEstimate => 'ഏകദേശം കണക്കാക്കുക';

  @override
  String get startFatChoose => 'തിരഞ്ഞെടുക്കുക / അളക്കുക';

  @override
  String get startMove => 'നിങ്ങൾ എത്രത്തോളം ആക്റ്റീവാണ്?';

  @override
  String get startTraining => 'വെയ്റ്റ് ട്രെയിനിങ് ചെയ്യാറുണ്ടോ?';

  @override
  String get startTrainingNote => 'പച്ചക്കറി സഞ്ചി കണക്കിൽ വരില്ല. തൽക്കാലം.';

  @override
  String startTrainingDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'ആഴ്ചയിൽ $days ദിവസം',
      zero: 'ഇപ്പോൾ ഇല്ല',
    );
    return '$_temp0';
  }

  @override
  String get startPlan => 'വർക്കൗട്ട് പ്ലാൻ വേണോ?';

  @override
  String get startPlanNote => 'ഏത് ദിവസം എന്ത് ചെയ്യണമെന്ന് ഇത് പറഞ്ഞുതരും.';

  @override
  String get startPlanFits => 'നിങ്ങളുടെ ദിവസങ്ങൾക്ക് ചേരും';

  @override
  String get startPlanTake => 'ഈ പ്ലാൻ പിന്തുടരുക';

  @override
  String get startNoPlan => 'പ്ലാൻ വേണ്ട';

  @override
  String get startAim => 'നിങ്ങൾക്ക് എന്താണ് വേണ്ടത്?';

  @override
  String get startOwnNumber => 'എന്റെ സംഖ്യ എനിക്കറിയാം';

  @override
  String get startCalculate => 'എനിക്കായി കണക്കാക്കുക';

  @override
  String get startOwnNote => 'ഒരു സാധാരണ ദിവസം കഴിക്കാൻ ആഗ്രഹിക്കുന്ന കലോറി.';

  @override
  String get startGoal => 'നിങ്ങളുടെ ദിവസം ഒറ്റ സംഖ്യയിൽ';

  @override
  String get startApp => 'നിങ്ങളുടേതാക്കൂ';

  @override
  String get startAppNote => 'മൂന്ന് സ്വിച്ചുകൾ, ഓരോ പൊട്ടിനും ഒന്ന്.';

  @override
  String get startLock => 'ബാക്കപ്പ് ഫയലുകൾ ലോക്ക് ചെയ്യുക';

  @override
  String get startAi => 'പറയൂ, അല്ലെങ്കിൽ ഫോട്ടോ എടുക്കൂ';

  @override
  String get startAiNote =>
      'ഒരു വാക്യമോ ഫോട്ടോയോ ഭക്ഷണമായി രേഖപ്പെടുത്തും. ഇതിന് ഒരു AI സേവനത്തിന്റെ കീ വേണം. നിങ്ങൾ അയയ്ക്കുന്നത് മാത്രമേ അതിന് ലഭിക്കൂ.';

  @override
  String get startAiConnect => 'ബന്ധിപ്പിക്കുക';

  @override
  String startAiConnected(String name) {
    return '$name ബന്ധിപ്പിച്ചു.';
  }

  @override
  String get startReady => 'തയ്യാർ.';

  @override
  String get startReadyNote =>
      'പൊട്ടുകൾക്ക് ഇനി ഒന്ന് മയങ്ങണം. നിങ്ങൾക്ക് തുടങ്ങാം.';

  @override
  String get startNoGoal => 'ഇതുവരെ ലക്ഷ്യമില്ല. അത് സെറ്റിങ്സിൽ കാണാം.';

  @override
  String get startAgain => 'തുടക്കം വീണ്ടും കാണുക';

  @override
  String get startAgainNote =>
      'നിങ്ങളുടെ ഉത്തരങ്ങൾ പൂരിപ്പിച്ചിട്ടുണ്ടാകും, രേഖപ്പെടുത്തിയ ഭക്ഷണം അതേപടി ഉണ്ടാകും.';

  @override
  String get logHoldTip =>
      'സൂചന: “ചേർക്കൂ” അമർത്തിപ്പിടിച്ച് മുകളിലേക്ക് നീക്കിയാൽ വേഗം തിരഞ്ഞെടുക്കാം.';

  @override
  String get notifications => 'അറിയിപ്പുകൾ';

  @override
  String get notificationsOff => 'എല്ലാം ഓഫാണ്';

  @override
  String get notificationsNote => 'ഭക്ഷണം, വർക്കൗട്ട്, ഭാരം, ബാക്കപ്പ്';

  @override
  String get notificationsIntro =>
      'ഓർമപ്പെടുത്തലുകൾ ഈ ഫോണിൽത്തന്നെയാണ് ഉണ്ടാക്കുന്നത്. നിങ്ങൾ കഴിച്ചതോ നിങ്ങളുടെ ഭാരമോ അവ ഒരിക്കലും കാണിക്കില്ല.';

  @override
  String get remindMeals => 'ഇതുവരെ ചേർക്കാത്ത ഭക്ഷണം';

  @override
  String get remindMealsNote => 'ആ നേരത്ത് ഒന്നും ചേർത്തിട്ടില്ലെങ്കിൽ മാത്രം';

  @override
  String remindAt(String time) {
    return '$time-ന്';
  }

  @override
  String remindUsual(String time) {
    return '$time-ന്, നിങ്ങളുടെ പതിവ് സമയത്തിന് ശേഷം';
  }

  @override
  String get remindNever => 'ഈ നേരത്തെ ഭക്ഷണം നിങ്ങൾ ചേർക്കാറില്ല';

  @override
  String get remindFollow => 'എന്റെ പതിവ് സമയം മതി';

  @override
  String get remindWorkout => 'വർക്കൗട്ട് ദിവസങ്ങൾ';

  @override
  String get remindWorkoutNote => 'നിങ്ങളുടെ പ്ലാനിലെ ദിവസങ്ങളിൽ';

  @override
  String get remindNoPlan => 'ഒരു പ്ലാൻ പിന്തുടരുമ്പോൾ തുടങ്ങും';

  @override
  String get remindRest => 'വിശ്രമം കഴിയുമ്പോൾ';

  @override
  String get remindRestNote =>
      'രണ്ട് സെറ്റുകൾക്കിടയിൽ അറിയിക്കും, സ്ക്രീൻ ഓഫാണെങ്കിലും';

  @override
  String get remindRestOpen =>
      'ആപ്പ് തുറന്നിരിക്കുമ്പോൾ മാത്രം. സ്ക്രീൻ ഓഫായിരിക്കുമ്പോഴും അറിയണമെങ്കിൽ, കൃത്യസമയത്ത് അറിയിക്കാൻ ഫോൺ അനുവദിക്കണം.';

  @override
  String get remindAllow => 'അനുവദിക്കുക';

  @override
  String get remindWeight => 'ആഴ്ചയിൽ ഒരിക്കൽ ഭാരം';

  @override
  String get remindWeightNote => '7 ദിവസമായി ഭാരം നോക്കിയിട്ടില്ലെങ്കിൽ മാത്രം';

  @override
  String get remindCheckIn => 'രണ്ടാഴ്ച കൂടുമ്പോൾ പുരോഗതി പരിശോധന';

  @override
  String get remindCheckInNote =>
      'വേണ്ടത്ര ഭക്ഷണവും ഭാരവും ചേർത്തിട്ടുണ്ടെങ്കിൽ മാത്രം';

  @override
  String get remindBackup => 'മാസത്തിൽ ഒരിക്കൽ ബാക്കപ്പ്';

  @override
  String get remindBackupNote =>
      'കഴിഞ്ഞ ബാക്കപ്പിന് ശേഷം പുതിയ ഭക്ഷണം ചേർത്തിട്ടുണ്ടെങ്കിൽ മാത്രം';

  @override
  String get remindBlocked =>
      'നിങ്ങളുടെ ഫോൺ CaloLens അറിയിപ്പുകൾ കാണിക്കുന്നില്ല. ഫോണിന്റെ സെറ്റിങ്സിൽ അവ അനുവദിക്കൂ.';

  @override
  String get remindTest => 'ഒരെണ്ണം അയച്ചുനോക്കുക';

  @override
  String get remindTestTitle => 'ഇതൊരു പരീക്ഷണമാണ്';

  @override
  String get remindTestBody => 'നിങ്ങളുടെ ഓർമപ്പെടുത്തലുകൾ ഇങ്ങനെയായിരിക്കും.';

  @override
  String get remindMissing => 'ഓർമപ്പെടുത്തൽ വന്നില്ലേ?';

  @override
  String get remindMissingBody =>
      'ചില ഫോണുകൾ ബാറ്ററി ലാഭിക്കാൻ ഓർമപ്പെടുത്തലുകൾ തടഞ്ഞുവയ്ക്കും. ഫോൺ സെറ്റിങ്സ് തുറന്ന് CaloLens തിരഞ്ഞെടുക്കൂ. അത് തനിയെ തുടങ്ങാനും ബാറ്ററി നിയന്ത്രണമില്ലാതെ പ്രവർത്തിക്കാനും അനുവദിക്കൂ. ഓർമപ്പെടുത്തൽ ചിലപ്പോൾ ഒരു മണിക്കൂർ വരെ വൈകിയും വരാം.';

  @override
  String get noticeMealBody =>
      'എന്താണ് കഴിച്ചത്? പറയൂ, അല്ലെങ്കിൽ ഒരു ഫോട്ടോ എടുക്കൂ.';

  @override
  String get noticeWorkout => 'ഇന്ന് വർക്കൗട്ട് ദിവസം';

  @override
  String noticeWorkoutBody(String name) {
    return 'അടുത്തത്: $name';
  }

  @override
  String get noticeRest => 'വിശ്രമം കഴിഞ്ഞു';

  @override
  String get noticeRestBody => 'അടുത്ത സെറ്റിന് സമയമായി';

  @override
  String get noticeWeight => 'ഭാരം നോക്കാൻ സമയമായി';

  @override
  String get noticeWeightBody =>
      'ആഴ്ചയിൽ ഒരിക്കൽ മതി. പല ആഴ്ചകളിലെ മാറ്റമാണ് പ്രധാനം.';

  @override
  String get noticeCheckIn => 'രണ്ടാഴ്ച പൂർത്തിയായി';

  @override
  String get noticeCheckInBody =>
      'നിങ്ങളുടെ ലക്ഷ്യം എങ്ങനെ പോകുന്നു എന്ന് നോക്കൂ.';

  @override
  String get noticeBackup => 'ഒരു ബാക്കപ്പ് സേവ് ചെയ്യൂ';

  @override
  String get noticeBackupBody => 'നിങ്ങളുടെ ഡയറി ഈ ഫോണിൽ മാത്രമേയുള്ളൂ.';

  @override
  String get startRemind => 'ഭക്ഷണം ചേർക്കാൻ ഓർമിപ്പിക്കുക';

  @override
  String restLeft(String time) {
    return 'വിശ്രമം: $time';
  }

  @override
  String restOver(String time) {
    return 'വിശ്രമം കഴിഞ്ഞിട്ട് $time';
  }

  @override
  String restLength(String time) {
    return 'വിശ്രമം $time. മാറ്റാൻ ടാപ്പ് ചെയ്യൂ.';
  }

  @override
  String get timeHour => 'മണിക്കൂർ';

  @override
  String get timeMinutes => 'മിനിറ്റ്';

  @override
  String get timeHalf => 'ഉച്ചയ്ക്ക് മുമ്പോ ശേഷമോ';

  @override
  String remindFollows(String name) {
    return '$name: ഇനി നിങ്ങളുടെ പതിവ് സമയം നോക്കി ഓർമിപ്പിക്കും';
  }

  @override
  String get startNew => 'കലോറി കണക്കാക്കുന്നത് നിങ്ങൾക്ക് പുതിയതാണോ?';

  @override
  String get startNewYes => 'അതെ, എനിക്ക് പറഞ്ഞുതരൂ';

  @override
  String get startNewYesNote => '5 ചെറിയ പേജുകൾ';

  @override
  String get startNewNo => 'ഞാൻ മുൻപ് കണക്കാക്കിയിട്ടുണ്ട്';

  @override
  String get startNewNoNote => 'ഭക്ഷണം ചേർക്കുന്നത് എങ്ങനെ എന്ന് മാത്രം';

  @override
  String get startEnergy => 'കലോറി എന്നാൽ എന്താണ്?';

  @override
  String get startEnergyNote =>
      'ചെറിയൊരു അളവ് ഊർജം. അത് ഭക്ഷണത്തിൽ നിന്ന് കിട്ടുന്നു, നിങ്ങളുടെ ശരീരം അത് ഉപയോഗിക്കുന്നു, ഉറങ്ങുമ്പോൾ പോലും. ആപ്പിൽ ഇത് kcal എന്നാണ് എഴുതുന്നത്.';

  @override
  String get startEnergySame =>
      'ഒരു സ്പൂൺ എണ്ണയിലെ ഊർജം, ഇവയിൽ ഏതെങ്കിലും ഒന്നിലെ ഊർജത്തിന് ഏകദേശം തുല്യമാണ്:';

  @override
  String get startBalance => 'കുറച്ചോ അത്രതന്നെയോ കൂടുതലോ കഴിച്ചാൽ?';

  @override
  String get startBalanceNote =>
      'നിങ്ങളുടെ ശരീരം ഉപയോഗിക്കുന്നതുമായി താരതമ്യം ചെയ്യുമ്പോൾ.';

  @override
  String get startLess => 'കുറച്ച്';

  @override
  String get startSame => 'അത്രതന്നെ';

  @override
  String get startMore => 'കൂടുതൽ';

  @override
  String get startLessNote =>
      'ആഴ്ചകൾ കഴിയുമ്പോൾ നിങ്ങളുടെ ഭാരം പതുക്കെ കുറയും.';

  @override
  String get startSameNote => 'നിങ്ങളുടെ ഭാരം ഏകദേശം അതുപോലെ തുടരും.';

  @override
  String get startMoreNote => 'ആഴ്ചകൾ കഴിയുമ്പോൾ നിങ്ങളുടെ ഭാരം പതുക്കെ കൂടും.';

  @override
  String get startOneDay =>
      'ഒരു ദിവസം കൊണ്ട് കാര്യമായ മാറ്റം വരില്ല. ഉപ്പും വെള്ളവും കാരണം പോലും ഭാരം കൂടുകയും കുറയുകയും ചെയ്യും.';

  @override
  String get startThree => 'ഞങ്ങൾ പ്രോട്ടീൻ, അന്നജം, കൊഴുപ്പ്.';

  @override
  String get startThreeNote =>
      'ഞങ്ങൾ ചേർന്നതാണ് ഭക്ഷണം. ആപ്പിൽ എല്ലായിടത്തും ഞങ്ങളുടെ നിറങ്ങൾ കാണാം.';

  @override
  String get startProtein =>
      'നിങ്ങളുടെ ശരീരം വളർത്തും, കേടുപാടുകൾ തീർക്കും. പരിപ്പ്, തൈര്, മുട്ട, പനീർ, മീൻ.';

  @override
  String get startCarbs =>
      'പെട്ടെന്ന് കിട്ടുന്ന ഊർജം. ചോറ്, ചപ്പാത്തി, പഴങ്ങൾ, പഞ്ചസാര.';

  @override
  String get startFatIs => 'കുറച്ചിൽത്തന്നെ ധാരാളം ഊർജം. എണ്ണ, നെയ്യ്, നട്സ്.';

  @override
  String get startDay => 'ഒരു ദിവസത്തിന് ഒറ്റ സംഖ്യ';

  @override
  String get startDayNote =>
      'ഒരു ദിവസം ഏകദേശം എത്ര കഴിക്കണം എന്നതാണ് നിങ്ങളുടെ ലക്ഷ്യം. ഇത് ഒരു ഉദാഹരണം മാത്രമാണ്.';

  @override
  String startDayOf(Object kcal) {
    return 'ലക്ഷ്യം $kcal';
  }

  @override
  String get startDayWeek =>
      'അൽപം കൂടിയാലും കുറഞ്ഞാലും കുഴപ്പമില്ല. ഒരു ദിവസമല്ല, ആഴ്ച മുഴുവനാണ് പ്രധാനം.';

  @override
  String startLog(Object log) {
    return 'കഴിച്ച ശേഷം “$log” അമർത്തൂ';
  }

  @override
  String get startLogNote =>
      'ആപ്പിന്റെ താഴെയുള്ള പച്ച ബട്ടണാണത്. ഇവിടെ പരീക്ഷിച്ചു നോക്കൂ. ഒന്നും സേവ് ആകില്ല.';

  @override
  String get startLogEmpty => 'ഇതുവരെ ഒന്നുമില്ല';

  @override
  String get startWay => 'ഒരു വഴി തിരഞ്ഞെടുക്കൂ';

  @override
  String get startWayNote =>
      'ശബ്ദത്തിനും ഫോട്ടോയ്ക്കും ഒരു AI സേവനത്തിന്റെ കീ വേണം. അത് പിന്നീട് നോക്കാം.';

  @override
  String get startCheck => 'ശരിയാണോ എന്ന് നോക്കൂ';

  @override
  String get startCheckSaid =>
      'നിങ്ങൾ പറഞ്ഞത്: “പരിപ്പുകറിയും രണ്ട് ചപ്പാത്തിയും.”';

  @override
  String get startCheckPhoto => 'നിങ്ങൾ പ്ലേറ്റിന്റെ ഫോട്ടോ എടുത്തു.';

  @override
  String get startCheckSearch => 'നിങ്ങൾ “പരിപ്പ്” എന്ന് ടൈപ്പ് ചെയ്തു.';

  @override
  String get startCheckScan => 'നിങ്ങൾ ക്യാമറ ഒരു പാക്കറ്റിന് നേരെ പിടിച്ചു.';

  @override
  String get startCheckNote =>
      'കലോറി ഒരു ഭക്ഷണ പട്ടികയിൽ നിന്നാണ് വരുന്നത്. ആപ്പിൽ ഒരു വിഭവത്തിൽ ടാപ്പ് ചെയ്താൽ ആ വിഭവമോ അതിന്റെ അളവോ മാറ്റാം.';

  @override
  String get startLogged => 'ഇത്രയേ ഉള്ളൂ.';

  @override
  String get startLoggedNote =>
      'ഓരോ ഭക്ഷണത്തിനും ലഘുഭക്ഷണത്തിനും പാനീയത്തിനും ശേഷം ഇതുതന്നെ ചെയ്യൂ. ഒന്നും ചേർക്കാതിരിക്കുന്നതിനേക്കാൾ നല്ലത് ഒരു ഏകദേശ കണക്കാണ്.';

  @override
  String get startOtherWay => 'മറ്റൊരു വഴി നോക്കുക';

  @override
  String get takePhoto => 'ഫോട്ടോ എടുക്കുക';

  @override
  String get liveCamera => 'ക്യാമറയിൽ ഇപ്പോൾ കാണുന്ന ദൃശ്യം';

  @override
  String get lamp => 'ലൈറ്റ്';

  @override
  String get hintLight => 'കുറച്ചുകൂടി വെളിച്ചം വേണം';

  @override
  String get hintTilt => 'ഫോൺ അൽപം ചരിച്ചുപിടിക്കൂ, ഭക്ഷണത്തിന്റെ ഉയരം കാണട്ടെ';

  @override
  String get hintAbove => 'കുറച്ചുകൂടി മുകളിൽ നിന്ന് എടുക്കൂ';

  @override
  String get noteAsk => 'വേറെ എന്തെങ്കിലും പറയാനുണ്ടോ?';

  @override
  String get noteHomeMade => 'വീട്ടിലെ ഭക്ഷണം';

  @override
  String get noteRestaurant => 'ഹോട്ടൽ ഭക്ഷണം';

  @override
  String get noteLittleOil => 'എണ്ണ കുറവ്';

  @override
  String get noteNoSugar => 'പഞ്ചസാരയില്ല';

  @override
  String get noteWrite => 'എഴുതുക';

  @override
  String get phoneCamera => 'ഫോണിലെ ക്യാമറ ആപ്പ് ഉപയോഗിക്കുക';

  @override
  String get typeInstead => 'ടൈപ്പ് ചെയ്യുക';

  @override
  String get sameAsYesterday => 'ഇന്നലെ കഴിച്ചതുതന്നെ';
}
