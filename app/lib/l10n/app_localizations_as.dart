// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Assamese (`as`).
class AppLocalizationsAs extends AppLocalizations {
  AppLocalizationsAs([String locale = 'as']) : super(locale);

  @override
  String get today => 'আজি';

  @override
  String get yesterday => 'কালি';

  @override
  String get diary => 'ডায়েৰী';

  @override
  String get trends => 'গতিধাৰা';

  @override
  String get settings => 'ছেটিংছ';

  @override
  String get slotBreakfast => 'পুৱাৰ আহাৰ';

  @override
  String get slotLunch => 'দুপৰীয়াৰ আহাৰ';

  @override
  String get slotSnack => 'আবেলিৰ জলপান';

  @override
  String get slotDinner => 'ৰাতিৰ আহাৰ';

  @override
  String kcal(String value) {
    return '$value kcal';
  }

  @override
  String get protein => 'প্ৰ’টিন';

  @override
  String get carbs => 'শৰ্কৰা';

  @override
  String get fatName => 'চৰ্বি';

  @override
  String get fiber => 'আঁহ';

  @override
  String get energy => 'শক্তি';

  @override
  String unitPiece(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'টা',
      one: 'টা',
    );
    return '$_temp0';
  }

  @override
  String unitKatori(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'বাটি',
      one: 'বাটি',
    );
    return '$_temp0';
  }

  @override
  String unitBowl(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'ডাঙৰ বাটি',
      one: 'ডাঙৰ বাটি',
    );
    return '$_temp0';
  }

  @override
  String unitCup(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'কাপ',
      one: 'কাপ',
    );
    return '$_temp0';
  }

  @override
  String unitGlass(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'গিলাচ',
      one: 'গিলাচ',
    );
    return '$_temp0';
  }

  @override
  String unitPlate(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'প্লেট',
      one: 'প্লেট',
    );
    return '$_temp0';
  }

  @override
  String unitLadle(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'হেঁতা',
      one: 'হেঁতা',
    );
    return '$_temp0';
  }

  @override
  String get unitTablespoon => 'টেবুল চামুচ';

  @override
  String get unitTeaspoon => 'চাহ চামুচ';

  @override
  String unitSlice(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'টুকুৰা',
      one: 'টুকুৰা',
    );
    return '$_temp0';
  }

  @override
  String unitServing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'ভাগ',
      one: 'ভাগ',
    );
    return '$_temp0';
  }

  @override
  String get fatNone => 'নাই';

  @override
  String get fatLittle => 'অলপ';

  @override
  String get fatNormal => 'সাধাৰণ';

  @override
  String get fatLots => 'বহুত';

  @override
  String get fatQuestion => 'তেল, ঘিউ বা মাখন কিমান?';

  @override
  String get sourceUsda => 'USDA';

  @override
  String get sourceUk => 'যুক্তৰাজ্যৰ খাদ্যৰ তথ্য';

  @override
  String get sourceRecipe => 'আমাৰ ৰেচিপি, এটা অনুমান';

  @override
  String get sourceOff => 'Open Food Facts';

  @override
  String get sourceUser => 'আপোনাৰ খাদ্য';

  @override
  String get sourceAi => 'AI-ৰ অনুমান';

  @override
  String get cancel => 'বাতিল কৰক';

  @override
  String get save => 'ছেভ কৰক';

  @override
  String get done => 'হ’ল';

  @override
  String get undo => 'আনডু কৰক';

  @override
  String get delete => 'মচক';

  @override
  String get remove => 'আঁতৰাওক';

  @override
  String get add => 'যোগ কৰক';

  @override
  String get search => 'বিচাৰক';

  @override
  String get clear => 'খালী কৰক';

  @override
  String get tryAgain => 'আকৌ চেষ্টা কৰক';

  @override
  String mealsLogged(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'সাজ আহাৰ টুকি থোৱা হ’ল',
      one: 'সাজ আহাৰ টুকি থোৱা হ’ল',
    );
    return '$_temp0';
  }

  @override
  String get setGoal => 'দৈনিক লক্ষ্য ঠিক কৰক';

  @override
  String copyPreviousDay(int count, String day) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$day খোৱা $count সাজ আহাৰ কপি কৰক',
      one: '$day খোৱা $count সাজ আহাৰ কপি কৰক',
    );
    return '$_temp0';
  }

  @override
  String copied(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count সাজ আহাৰ কপি কৰা হ’ল',
      one: '$count সাজ আহাৰ কপি কৰা হ’ল',
    );
    return '$_temp0';
  }

  @override
  String get logSpeak => 'কওক বা লিখক';

  @override
  String get logPhoto => 'ফটো';

  @override
  String get logSearch => 'বিচাৰক';

  @override
  String added(String food) {
    return '$food যোগ কৰা হ’ল';
  }

  @override
  String get amount => 'পৰিমাণ';

  @override
  String amountInvalid(String least, String most) {
    return '$least-ৰ পৰা $most-ৰ ভিতৰত এটা পৰিমাণ দিয়ক।';
  }

  @override
  String get addFavourite => 'প্ৰিয় তালিকাত যোগ কৰক';

  @override
  String get removeFavourite => 'প্ৰিয় তালিকাৰ পৰা আঁতৰাওক';

  @override
  String get searchHint => 'খাদ্য বিচাৰক';

  @override
  String get favourites => 'প্ৰিয়';

  @override
  String get recent => 'শেহতীয়া';

  @override
  String get searchFailed => 'বিচাৰিব পৰা নগ’ল।';

  @override
  String noResults(String query) {
    return '“$query” নামৰ একো পোৱা নগ’ল';
  }

  @override
  String get addOwnFood => 'নিজৰ খাদ্য যোগ কৰক';

  @override
  String get editFood => 'খাদ্য সম্পাদনা কৰক';

  @override
  String get notANumber => 'এটা সংখ্যা দিয়ক।';

  @override
  String get valuesImplausible =>
      'এইবোৰৰ মুঠ ওজন খাদ্যটোৰ ওজনতকৈও বেছি হৈছে। সংখ্যাবোৰ আকৌ চাওক।';

  @override
  String get aiEstimateNote =>
      'এই সংখ্যাবোৰ AI-ৰ অনুমান, কোনো খাদ্য ডাটাবেছৰ পৰা লোৱা নহয়। ছেভ কৰাৰ আগতে পৰীক্ষা কৰি চাওক।';

  @override
  String get foodName => 'খাদ্যৰ নাম';

  @override
  String get usualMeasure => 'সচৰাচৰ জোখ';

  @override
  String get speakTitle => 'কওক বা লিখক';

  @override
  String get speakHint => '2 টা ইডলি, সাম্বাৰ আৰু চেনি দিয়া ফিল্টাৰ কফি';

  @override
  String get listeningStops => 'Listening. It stops when you are quiet.';

  @override
  String transcribing(String provider) {
    return '$provider সেৱাই আপোনাৰ কথাখিনি লিখি আছে';
  }

  @override
  String analysing(String provider) {
    return '$provider সেৱাই খাদ্যবোৰ চিনাক্ত কৰি আছে';
  }

  @override
  String get matching => 'খাদ্যবোৰ চিনাক্ত কৰি আছোঁ';

  @override
  String get speakNeedsProvider => 'এটা AI প্ৰদানকাৰী লাগিব। বাছিবলৈ টিপক।';

  @override
  String get micDenied =>
      'CaloLens-ৰ মাইক ব্যৱহাৰ কৰাৰ অনুমতি নাই। ফোনৰ ছেটিংছত অনুমতি দিয়ক, নাইবা কি খালে লিখি দিয়ক।';

  @override
  String get micFailed => 'আকৌ চেষ্টা কৰক, নাইবা কি খালে লিখি দিয়ক।';

  @override
  String get noFoodInText =>
      'এই কথাখিনিত কোনো খাদ্য পোৱা নগ’ল। ব্যঞ্জনৰ নাম দি চাওক, যেনে “2 টা ইডলি আৰু সাম্বাৰ”।';

  @override
  String get workOffline => 'এই ফোনতে মিলাওক';

  @override
  String get findFoods => 'খাদ্য চিনাক্ত কৰক';

  @override
  String get staysOnPhone => 'এই ফোনতে মিলোৱা হয়। একো পঠিওৱা নহয়।';

  @override
  String textGoesTo(String provider) {
    return 'আপোনাৰ কথাখিনি আপোনাৰ চাবিৰে $provider সেৱালৈ যায়।';
  }

  @override
  String get openAiSettings => 'AI ছেটিংছ খোলক';

  @override
  String get photoTitle => 'আহাৰৰ ফটো';

  @override
  String get photoTips => 'অলপ ওপৰৰ পৰা, ভাল পোহৰত।';

  @override
  String get camera => 'কেমেৰা';

  @override
  String get gallery => 'গেলাৰী';

  @override
  String get noteOptional => 'টোকা (ঐচ্ছিক)';

  @override
  String get noteHint => 'ঘিউত ৰন্ধা, আধা খোৱা';

  @override
  String get cameraFailed => 'আকৌ চেষ্টা কৰক, নাইবা গেলাৰীৰ পৰা এখন ফটো বাছক।';

  @override
  String get photoUnreadable => 'এই ফাইলটো এপে পঢ়িব পৰা ফটো নহয়।';

  @override
  String get noFoodInPhoto => 'আন এখন ফটো দি চাওক, নাইবা খাদ্যটো বিচাৰক।';

  @override
  String photoGoesTo(String provider) {
    return 'ফটোখন আপোনাৰ চাবিৰে $provider সেৱালৈ যায়, ঠাইৰ তথ্য বাদ দি।';
  }

  @override
  String get mealPhoto => 'আপোনাৰ আহাৰৰ ফটো';

  @override
  String get reviewTitle => 'আপোনাৰ আহাৰ পৰীক্ষা কৰক';

  @override
  String get editMeal => 'আহাৰ সম্পাদনা কৰক';

  @override
  String pleaseCheck(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count টা চাব লাগে',
      one: 'এবাৰ চাওক',
    );
    return '$_temp0';
  }

  @override
  String get decisionsFailed =>
      'AI আধাতে ৰৈ গ’ল, সেয়ে প্ৰতিটো খাদ্য পৰীক্ষা কৰক।';

  @override
  String youSaid(String text) {
    return '“$text”';
  }

  @override
  String get workedOutHere => 'এই ফোনতে উলিওৱা হৈছে';

  @override
  String sentTo(String provider) {
    return 'আপোনাৰ চাবিৰে $provider সেৱালৈ পঠিওৱা হ’ল';
  }

  @override
  String get addFood => 'খাদ্য যোগ কৰক';

  @override
  String get photoLimits =>
      'ফটোত লুকাই থকা তেল বা তলত থকা খাদ্য দেখা নাযায়, সেয়ে পৰিমাণবোৰ অনুমানহে।';

  @override
  String removed(String food) {
    return '$food আঁতৰোৱা হ’ল';
  }

  @override
  String get mealDeleted => 'আহাৰ মচা হ’ল';

  @override
  String get mealNotDeleted => 'আহাৰটো মচা নহ’ল। আকৌ চেষ্টা কৰক।';

  @override
  String get changeFood => 'খাদ্য সলনি কৰক';

  @override
  String heardAs(String name) {
    return 'মূল নাম: “$name”';
  }

  @override
  String askFood(String name) {
    return '“$name” কোনটো?';
  }

  @override
  String get somethingElse => 'বেলেগ কিবা';

  @override
  String get askAmount => 'কিমান আছিল?';

  @override
  String get askHidden => 'কিছু লুকাই থাকিব পাৰে। কিমান আছিল?';

  @override
  String noMatch(String name) {
    return '“$name” নামৰ একো পোৱা নগ’ল';
  }

  @override
  String chooseFirst(String name) {
    return '“$name” নামটোৰ বাবে এটা খাদ্য বাছক, নাইবা ইয়াক আঁতৰাওক।';
  }

  @override
  String askForEstimate(String provider) {
    return '$provider সেৱাক অনুমান কৰিবলৈ কওক';
  }

  @override
  String rangeAndMacros(String low, String high, String protein) {
    return 'সম্ভৱতঃ $low ৰ পৰা $high, প্ৰ’টিন $protein g';
  }

  @override
  String get saveMeal => 'আহাৰ ছেভ কৰক';

  @override
  String get mealMissing => 'এই আহাৰটো আপোনাৰ ডায়েৰীত এতিয়া আৰু নাই।';

  @override
  String get savedTitle => 'আহাৰ ছেভ হ’ল';

  @override
  String get writingSummary => 'সাৰাংশ লিখা হৈ আছে';

  @override
  String writtenBy(String provider) {
    return 'আপুনি নিশ্চিত কৰা সংখ্যাৰ পৰা $provider সেৱাই লিখা';
  }

  @override
  String get readAloud => 'পঢ়ি শুনাওক';

  @override
  String get preparingVoice => 'অডিঅ’ সাজু কৰি আছোঁ';

  @override
  String summaryPlain(String foods) {
    return 'আপুনি টুকি থ’লে: $foods।';
  }

  @override
  String summaryTemplate(
    String foods,
    String kcal,
    String protein,
    String carbs,
    String fat,
  ) {
    return '$foods: $kcal kcal, প্ৰ’টিন $protein g, শৰ্কৰা $carbs g আৰু চৰ্বি $fat g।';
  }

  @override
  String get lookUp => 'বিচাৰি চাওক';

  @override
  String get barcodeInvalid => 'খাদ্যৰ বাৰক’ডত 8 ৰ পৰা 14 টা অংক থাকে।';

  @override
  String get barcodeOffline =>
      'ইণ্টাৰনেট সংযোগ চাওক। আগতে স্কেন কৰা সামগ্ৰীবোৰ অফলাইনতো চলে।';

  @override
  String get barcodeUnavailable =>
      'Open Food Facts-এ উত্তৰ দিয়া নাই। পিছত আকৌ চেষ্টা কৰক।';

  @override
  String get barcodeOff =>
      'এই সামগ্ৰীটো আপোনাৰ ফোনত ছেভ কৰা নাই। ইয়াক বিচাৰিলে কেৱল বাৰক’ড নম্বৰটোহে Open Food Facts-লৈ পঠিওৱা হয়।';

  @override
  String lastDays(int count) {
    return '$count দিন';
  }

  @override
  String get trendsEmpty => 'এই পৃষ্ঠাটো ভৰাবলৈ কেইসাজমান আহাৰ টুকি থওক।';

  @override
  String get weight => 'ওজন';

  @override
  String weightInvalid(String least, String most) {
    return '$least ৰ পৰা $most-ৰ ভিতৰত ওজন দিয়ক।';
  }

  @override
  String get goalTitle => 'দৈনিক লক্ষ্য';

  @override
  String get goalCalculate => 'হিচাপ কৰক';

  @override
  String get goalOwn => 'মোৰ সংখ্যা';

  @override
  String get dailyEnergy => 'মোৰ লক্ষ্য';

  @override
  String get age => 'বয়স';

  @override
  String get height => 'উচ্চতা';

  @override
  String get sex => 'লিংগ';

  @override
  String get sexHelp =>
      'কেৱল সূত্ৰটোৰ বাবে। উত্তৰ নিদিলে ইয়াত মাজৰ মানটো লোৱা হয়।';

  @override
  String get female => 'মহিলা';

  @override
  String get male => 'পুৰুষ';

  @override
  String get preferNotToSay => 'উত্তৰ নিদিওঁ';

  @override
  String get activity => 'মই কিমান লৰচৰ কৰোঁ';

  @override
  String get activitySedentary => 'বেছিভাগ সময় বহি থাকোঁ';

  @override
  String get pace => 'মই কি বিচাৰোঁ';

  @override
  String get goalAdultsOnly =>
      'এই হিচাপ প্ৰাপ্তবয়স্কসকলৰ বাবে তৈয়াৰী। আপোনাৰ বয়স 18 বছৰৰ কম হ’লে অনুগ্ৰহ কৰি চিকিৎসক বা ডায়েটিচিয়ানক সোধক।';

  @override
  String perDay(String kcal) {
    return 'দিনে $kcal kcal';
  }

  @override
  String maintenance(String kcal) {
    return 'আপুনি সম্ভৱতঃ দিনে প্ৰায় $kcal kcal খৰচ কৰে।';
  }

  @override
  String warnFloor(String kcal) {
    return 'এপটোৱে $kcal kcal-তকৈ কম লক্ষ্য ঠিক নকৰে। ইয়াতকৈ কম খোৱাৰ পৰিকল্পনা চিকিৎসকৰ লগত মিলি কৰিব লাগে।';
  }

  @override
  String get warnDeficit =>
      'আপুনি সম্ভৱতঃ যিমান খৰচ কৰে, এয়া তাতকৈ বহুত কম। লাহে লাহে আগবাঢ়িলে ধৰি ৰখাটো সহজ হয়।';

  @override
  String get warnUnderweight =>
      'উচ্চতাৰ তুলনাত আপোনাৰ ওজন ইতিমধ্যে কম। আৰু কমোৱাৰ আগতে অনুগ্ৰহ কৰি চিকিৎসকৰ লগত কথা পাতক।';

  @override
  String get notMedical =>
      'CaloLens-এ অনুমান দিয়ে, চিকিৎসাৰ পৰামৰ্শ নহয়। আপুনি গৰ্ভৱতী বা অসুস্থ হ’লে, বা আগতে খোৱা-বোৱাৰ বিকাৰ (ইটিং ডিছঅৰ্ডাৰ) হৈ থাকিলে, অনুগ্ৰহ কৰি প্ৰথমে বিশেষজ্ঞক সোধক।';

  @override
  String get saveGoal => 'লক্ষ্য ছেভ কৰক';

  @override
  String get inUse => 'ব্যৱহাৰত আছে';

  @override
  String get offlineNow => 'কেৱল এই ফোনত';

  @override
  String agreeAgain(String provider) {
    return 'আপুনি আকৌ এবাৰ সন্মতি দিয়ালৈকে $provider সেৱা ৰৈ থাকিব';
  }

  @override
  String get customServer => 'আপোনাৰ নিজৰ ছাৰ্ভাৰ';

  @override
  String get sarvamNote => 'সকলো কাম, ভাৰতীয় ভাষাৰ বাবে তৈয়াৰী';

  @override
  String get openaiNote => 'ফটো আৰু মুখৰ কথা, পঢ়ি নুশুনায়';

  @override
  String get anthropicNote => 'ফটো আৰু লিখা, মুখৰ কথা নাই';

  @override
  String get customNote => 'OpenAI-ৰ সৈতে মিলা যিকোনো ঠিকনা';

  @override
  String get sarvamData =>
      'ফটোৰ বাবে Sarvam-এ নিজৰ ছাৰ্ভাৰত চলোৱা মুক্ত মডেল ব্যৱহাৰ হয়। AI-ৰ প্ৰশিক্ষণৰ বিষয়ে Sarvam-ৰ নথিপত্ৰৰ মাজত মিল নাই। ইয়াৰ গোপনীয়তা নীতিত কোৱা হৈছে যে আপুনি নিজে বাৰণ নকৰিলে সমল ব্যৱহাৰ কৰা হয়। ইয়াৰ লাইচেন্সত কোৱা হৈছে যে আপুনি নিজে অনুমতি নিদিলে ব্যৱহাৰ কৰা নহয়। আপোনাৰ Sarvam একাউণ্টত ছেটিংটো চাই লওক।';

  @override
  String get openaiData =>
      'আপোনাৰ তথ্য কিমান দিন ৰখা হয় আৰু কেনেকৈ ব্যৱহাৰ কৰা হয়, সেয়া OpenAI-ৰ নিজৰ নিয়মে ঠিক কৰে। সন্মতি দিয়াৰ আগতে ইয়াৰ গোপনীয়তা নীতি পঢ়ক।';

  @override
  String get anthropicData =>
      'আপোনাৰ তথ্য কিমান দিন ৰখা হয় আৰু কেনেকৈ ব্যৱহাৰ কৰা হয়, সেয়া Anthropic-ৰ নিজৰ নিয়মে ঠিক কৰে। ডিফল্ট মডেলটোৰ বাবে তথ্য 30 দিন ৰাখিব লাগে। সন্মতি দিয়াৰ আগতে ইয়াৰ গোপনীয়তা নীতি পঢ়ক।';

  @override
  String get customData =>
      'এই ছাৰ্ভাৰটো যিয়ে চলায়, তেওঁ আপুনি পঠিওৱা তথ্য পঢ়িব পাৰে। কেৱল আপোনাৰ বিশ্বাস থকা ছাৰ্ভাৰহে ব্যৱহাৰ কৰক।';

  @override
  String get sendsPhoto =>
      'আপুনি বিশ্লেষণৰ বাবে বাছি লোৱা আহাৰৰ ফটো, সৰু কৰি আৰু ঠাইৰ তথ্য বাদ দি';

  @override
  String get sendsVoice =>
      'মাতৰ ৰেকৰ্ডিং, যিবোৰ পঠিওৱাৰ লগে লগে এই ফোনে মচি পেলায়';

  @override
  String get sendsNumbers =>
      'আপুনি যি লিখে আৰু যিবোৰ খাদ্য আটাইতকৈ বেছি খায়। সাৰাংশৰ বাবে: ছেভ কৰা আহাৰটো, দিনটোৰ মুঠ আৰু আপোনাৰ লক্ষ্য';

  @override
  String get neverSends => 'আপোনাৰ ওজন বা আন দিনৰ আহাৰ কেতিয়াও পঠিওৱা নহয়';

  @override
  String get getKey => 'চাবি লওক';

  @override
  String get readPrivacyPolicy => 'গোপনীয়তা নীতি';

  @override
  String get serverAddress => 'ছাৰ্ভাৰৰ ঠিকনা';

  @override
  String get apiKey => 'API চাবি';

  @override
  String get apiKeyOptional => 'API চাবি, যদি আছে';

  @override
  String get keySaved =>
      'এটা চাবি ছেভ কৰা আছে। সেইটোকে ৰাখিবলৈ খালী এৰি দিয়ক।';

  @override
  String get keyStored =>
      'কেৱল এই ফোনৰ সুৰক্ষিত ষ্ট’ৰেজত ৰখা হয়। ব্যৱহাৰৰ খৰচ আপোনাৰ প্ৰদানকাৰীয়ে আপোনাৰ পৰা লয়।';

  @override
  String get jobPhoto => 'ফটো';

  @override
  String get jobText => 'লিখা';

  @override
  String get jobPhotoDecision => 'ফটোৰ পৰা বাছনি';

  @override
  String get jobTextDecision => 'লিখাৰ পৰা বাছনি';

  @override
  String get jobSummary => 'সাৰাংশ';

  @override
  String get jobSpeech => 'কথাৰ পৰা লিখালৈ';

  @override
  String get jobVoice => 'পঢ়ি শুনোৱা';

  @override
  String get adultConfirm => 'মোৰ বয়স 18 বছৰ বা তাতকৈ বেছি';

  @override
  String consent(String provider) {
    return 'এই তথ্য $provider সেৱালৈ পঠিয়াবলৈ মই সন্মতি দিছোঁ';
  }

  @override
  String get httpsNeeded => 'https:// ৰে আৰম্ভ হোৱা ঠিকনা দিয়ক';

  @override
  String get modelNeeded =>
      'এই ছাৰ্ভাৰে কোনো তালিকা নিদিলে। এটা মডেলৰ নাম দিয়ক।';

  @override
  String get keyNeeded => 'আপোনাৰ API চাবি দিয়ক।';

  @override
  String get checkingKey => 'চাবি পৰীক্ষা কৰি আছোঁ';

  @override
  String get checkAndUse => 'চাবি পৰীক্ষা কৰি ব্যৱহাৰ কৰক';

  @override
  String providerReady(String provider) {
    return '$provider সাজু';
  }

  @override
  String get keyRemoved => 'এই ফোনৰ পৰা চাবি আঁতৰোৱা হ’ল';

  @override
  String get removeKey => 'চাবি আৰু সন্মতি আঁতৰাওক';

  @override
  String errorAuth(String provider) {
    return '$provider সেৱাই চাবিটো গ্ৰহণ নকৰিলে। চাবিটো সম্পূৰ্ণ আৰু এতিয়াও সক্ৰিয় আছে নে চাওক।';
  }

  @override
  String errorPayment(String provider) {
    return 'আপোনাৰ $provider একাউণ্টৰ ক্ৰেডিট শেষ হৈছে।';
  }

  @override
  String errorRateLimited(String provider) {
    return 'আপোনাৰ একাউণ্টৰ পৰা $provider সেৱালৈ বহুত বেছি অনুৰোধ গৈছে। এক মিনিট ৰৈ আকৌ চেষ্টা কৰক।';
  }

  @override
  String errorModel(String provider) {
    return 'এপত ঠিক কৰা মডেলটো $provider সেৱাই চিনি নাপায়। আন এটা বাছক।';
  }

  @override
  String errorRefused(String provider) {
    return '$provider সেৱাই উত্তৰ দিবলৈ অমান্তি হ’ল। বেলেগ ধৰণে চেষ্টা কৰক।';
  }

  @override
  String get errorTooLarge => 'এইটো পঠিয়াবলৈ বেছি ডাঙৰ। সৰু ফটো এখন দি চাওক।';

  @override
  String errorNetwork(String provider) {
    return '$provider সেৱাৰ লগত সংযোগ নহ’ল। আপোনাৰ ইণ্টাৰনেট সংযোগ চাওক।';
  }

  @override
  String errorTimeout(String provider) {
    return '$provider সেৱাই উত্তৰ দিবলৈ বহুত সময় ল’লে। আকৌ চেষ্টা কৰক।';
  }

  @override
  String get errorNoSpeech =>
      'ফোনটো ওচৰলৈ আনি আকৌ চেষ্টা কৰক, নাইবা কি খালে লিখি দিয়ক।';

  @override
  String errorBadResponse(String provider) {
    return '$provider সেৱাই দিয়া উত্তৰটো এপে ব্যৱহাৰ কৰিব নোৱাৰিলে। আকৌ চেষ্টা কৰক।';
  }

  @override
  String errorServer(String provider) {
    return '$provider সেৱাত এতিয়া সমস্যা হৈছে। পিছত আকৌ চেষ্টা কৰক।';
  }

  @override
  String get errorNotFood => 'AI-এ এই খাদ্যটো চিনি নাপায়। আপুনি নিজে যোগ কৰক।';

  @override
  String get errorCancelled => 'বন্ধ কৰা হ’ল।';

  @override
  String get backupTitle => 'বেকআপ';

  @override
  String get backupIntro => 'এটা ফাইল, সুৰক্ষিতকৈ থ’বলৈ বা নতুন ফোনলৈ নিবলৈ।';

  @override
  String get passphrase => 'গোপন বাক্য';

  @override
  String get passphraseAgain => 'একেটাই আকৌ এবাৰ';

  @override
  String passphraseShort(int count) {
    return 'অতি কমেও $count টা আখৰ দিয়ক।';
  }

  @override
  String get passphraseMismatch => 'গোপন বাক্য দুটা একে নহয়।';

  @override
  String get passphraseNeeded => 'বেকআপৰ গোপন বাক্যটো দিয়ক।';

  @override
  String get passphraseWarning =>
      'হেৰোৱা গোপন বাক্য কোনেও ঘূৰাই আনিব নোৱাৰে। সুৰক্ষিত ঠাইত লিখি থওক।';

  @override
  String get showPassphrase => 'গোপন বাক্য দেখুৱাওক';

  @override
  String get hidePassphrase => 'গোপন বাক্য লুকুৱাওক';

  @override
  String get createBackup => 'ফাইলটো ছেভ কৰক';

  @override
  String get restoreBackup => 'ঘূৰাই আনক';

  @override
  String get backupNotABackup =>
      'এইটো CaloLens-ৰ বেকআপ নহয়। আন এটা ফাইল বাছক।';

  @override
  String get backupTooNew =>
      'এই বেকআপটো ইয়াতকৈ নতুন সংস্কৰণৰ। প্ৰথমে CaloLens আপডেট কৰক।';

  @override
  String get backupWrongPassphrase =>
      'গোপন বাক্যটো ভুল, নাইবা ফাইলটো সলনি কৰা হৈছে।';

  @override
  String get backupDamaged => 'বেকআপটো নষ্ট হৈছে। একো সলনি কৰা হোৱা নাই।';

  @override
  String get summaries => 'সাৰাংশ';

  @override
  String get aiSummaries => 'AI সাৰাংশ';

  @override
  String get aiSummariesNote =>
      'আপুনি নিশ্চিত কৰা সংখ্যাৰ পৰা আপোনাৰ AI প্ৰদানকাৰীয়ে লিখে';

  @override
  String get summaryLanguage => 'সাৰাংশৰ ভাষা';

  @override
  String get foodISeeMost => 'মই বেছিকৈ খোৱা খাদ্য';

  @override
  String get southIndian => 'দক্ষিণ ভাৰতীয়';

  @override
  String get northIndian => 'উত্তৰ ভাৰতীয়';

  @override
  String get privacyAndNumbers => 'গোপনীয়তা আৰু সংখ্যা';

  @override
  String get hideNumbers => 'সংখ্যা লুকুৱাওক';

  @override
  String get hideNumbersNote => 'কেলৰি নোচোৱাকৈ কি খাইছে টুকি থওক';

  @override
  String get keepPhotos => 'আহাৰৰ ফটো ৰাখক';

  @override
  String get keepPhotosNote => 'কেৱল এই ফোনত। আপুনি প্ৰতিখন মচিব পাৰে।';

  @override
  String get barcodeLookup => 'পেকেটৰ খাদ্য অনলাইনত বিচাৰক';

  @override
  String get barcodeLookupNote =>
      'বাৰক’ড নম্বৰটো, বা আপুনি বিচৰা শব্দটো, Open Food Facts-লৈ পঠিয়ায়';

  @override
  String get dataTitle => 'তথ্য';

  @override
  String get aiActivity => 'AI-লৈ কি পঠিওৱা হৈছে';

  @override
  String get privacyIntro =>
      'এই তালিকা আপোনাৰ ফোনতে থাকে। ইয়াত ফটো আৰু ৰেকৰ্ডিং ৰখা নহয়।';

  @override
  String get nothingSent => 'তালিকাখন খালী।';

  @override
  String requests(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count টা অনুৰোধ',
      one: '$count টা অনুৰোধ',
    );
    return '$_temp0';
  }

  @override
  String get latestRequests => 'শেহতীয়া অনুৰোধ';

  @override
  String get failed => 'বিফল';

  @override
  String get kindPhoto => 'আহাৰৰ ফটো';

  @override
  String get kindText => 'লিখা বা কোৱা কথা';

  @override
  String get kindDecide => 'আহাৰৰ বিষয়ে প্ৰশ্ন';

  @override
  String get kindSummary => 'সাৰাংশৰ বাবে আহাৰৰ সংখ্যা';

  @override
  String get kindSpeech => 'মাতৰ ৰেকৰ্ডিং';

  @override
  String get kindVoice => 'পঢ়ি শুনাবলৈ সাৰাংশৰ লিখা';

  @override
  String get kindEstimate => 'এবিধ খাদ্যৰ নাম';

  @override
  String get deleteHistory => 'এই ইতিহাস মচক';

  @override
  String get deleteHistoryBody =>
      'ইয়াক মচিলেও প্ৰদানকাৰীয়ে ৰাখি থোৱা তথ্য থাকিলে সেয়া মচ নাখায়।';

  @override
  String get sourcesTitle => 'তথ্য আৰু লাইচেন্স';

  @override
  String get usdaBody =>
      'বহুতো সাধাৰণ খাদ্যৰ তথ্য আমেৰিকাৰ কৃষি বিভাগৰ (USDA) পৰা অহা। এই তথ্য ৰাজহুৱা সম্পত্তি (CC0)। USDA-এ এই এপটোক অনুমোদন নজনায়।';

  @override
  String get recipesTitle => 'CaloLens-ৰ ৰেচিপি';

  @override
  String get recipesBody =>
      'ভাৰতীয় ব্যঞ্জনবোৰৰ হিচাপ আমাৰ নিজৰ ৰেচিপি আৰু USDA আৰু যুক্তৰাজ্যৰ তথ্যৰ উপকৰণৰ পৰা কৰা হৈছে। এইবোৰ প্ৰথম খচৰা, এতিয়ালৈকে কোনেও ওজন কৰি পৰীক্ষা কৰা নাই। আপোনাৰ ৰন্ধা বহুত বেলেগ হ’ব পাৰে, বিশেষকৈ তেলৰ ক্ষেত্ৰত।';

  @override
  String get offBody =>
      'পেকেটৰ খাদ্যবোৰৰ তথ্য Open Food Facts আৰু ইয়াৰ স্বেচ্ছাসেৱকসকলৰ পৰা অহা, Open Database License (ODbL) লাইচেন্সৰ অধীনত। এইবোৰ আন খাদ্যৰ পৰা বেলেগে ৰখা হয়।';

  @override
  String get rangesTitle => 'কেলৰিৰ পৰিসৰৰ বিষয়ে';

  @override
  String get rangesBody =>
      'আহাৰ পৰীক্ষা কৰোঁতে আপুনি দেখা পৰিসৰটো এটা ধাৰণাহে, জুখি পোৱা ভুলৰ হাৰ নহয়: ওজন কৰা খাদ্যৰ বাবে প্ৰায় 10%, ঘৰুৱা জোখৰ বাবে 20%, লিখি বা কৈ দিয়া পৰিমাণৰ বাবে 25% আৰু ফটোৰ বাবে 35%।';

  @override
  String databaseVersion(String version) {
    return 'খাদ্য ডাটাবেছ $version';
  }

  @override
  String get softwareLicences => 'ছফ্টৱেৰৰ লাইচেন্স';

  @override
  String get legalese => 'AGPL-3.0 লাইচেন্সৰ অধীনত মুক্ত ছফ্টৱেৰ।';

  @override
  String get welcomeBody =>
      'ভাৰতীয় আৰু আন আহাৰৰ কেলৰি, এই ফোনতে এনক্ৰিপ্ট কৰি ৰখা। কোনো একাউণ্ট নাই, CaloLens-ৰ কোনো ছাৰ্ভাৰ নাই।';

  @override
  String get quickMatch => 'দ্ৰুত চিনাক্ত';

  @override
  String get quickMatchBody =>
      'ফটোৰ পৰা এই ফোনতে ব্যঞ্জনৰ নাম আগবঢ়ায়, AI প্ৰদানকাৰী আৰু ইণ্টাৰনেট নোহোৱাকৈ। সঠিকটো আৰু পৰিমাণ আপুনি বাছে।';

  @override
  String get quickMatchAskBody =>
      'ফাইলটো Hugging Face-ৰ পৰা আহে আৰু আপোনাৰ ফোনতো সমানেই ঠাই লয়। আপোনাৰ ডাটা সীমিত হ’লে Wi-Fi ব্যৱহাৰ কৰক।';

  @override
  String get quickMatchFailed =>
      'ডাউনল’ড ৰৈ গ’ল। ইণ্টাৰনেট সংযোগ চাওক, তাৰ পিছত য’ত ৰৈছিল তাৰ পৰাই আগবাঢ়ক।';

  @override
  String quickMatchRemove(int mb) {
    return 'আঁতৰাওক ($mb MB)';
  }

  @override
  String get quickMatchUse => 'এই ফোনতে নাম আগবঢ়াওক';

  @override
  String get quickMatchPick => 'এইটো কোনটো?';

  @override
  String get quickMatchBroken =>
      'এই ফোনত দ্ৰুত চিনাক্তই কাম নকৰিলে। তাৰ সলনি খাদ্যটো বিচাৰক।';

  @override
  String get textSource =>
      'পুষ্টিৰ তালিকা PaddlePaddle-ৰ PP-OCRv6-ৰে পঢ়া হয়, Apache 2.0 লাইচেন্সৰ অধীনত। CaloLens-এ ইয়াক ফোনৰ বাবে ৰূপান্তৰ কৰিছে।';

  @override
  String get quickMatchSource =>
      'ফটোৰ পৰা নাম আগবঢ়াবলৈ Google-ৰ SigLIP 2 ব্যৱহাৰ হয়, যাক litert-community-এ ফোনৰ বাবে ৰূপান্তৰ কৰিছে, Apache 2.0 লাইচেন্সৰ অধীনত।';

  @override
  String downloaded(int percent, int mb) {
    return '$mb MB-ৰ $percent%';
  }

  @override
  String get startFailedTitle => 'আপোনাৰ ডায়েৰী খোল নাখালে';

  @override
  String get startFailed =>
      'এপৰ তথ্য খোলোঁতে কিবা এটা ভুল হ’ল। আপোনাৰ ডায়েৰী সলনি হোৱা নাই।';

  @override
  String get startKeyLost =>
      'আপোনাৰ ডায়েৰী খোলা চাবিটো নাই বা মিলা নাই। ফোনটো ৰিষ্টাৰ্ট কৰিলে কেতিয়াবা কাম হয়। আপোনাৰ ডায়েৰীৰ ফাইল সলনি হোৱা নাই।';

  @override
  String get startOver => 'নতুন ডায়েৰী আৰম্ভ কৰক';

  @override
  String get startOverTitle => 'নতুন ডায়েৰী আৰম্ভ কৰিবনে?';

  @override
  String get startOverBody =>
      'পুৰণি ডায়েৰীখন এফালে থোৱা হয়, মচা নহয়, কিন্তু এপে ইয়াক আৰু পঢ়িব নোৱাৰে। আপোনাৰ বেকআপ ফাইল থাকিলে তাক নতুন ডায়েৰীলৈ ঘূৰাই আনিব পাৰে।';

  @override
  String get addAgain => 'আকৌ যোগ কৰক';

  @override
  String addedMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count বিধ খাদ্য যোগ কৰা হ’ল',
      one: '$count বিধ খাদ্য যোগ কৰা হ’ল',
    );
    return '$_temp0';
  }

  @override
  String addTo(String slot) {
    return '$slot হিচাপে যোগ কৰক';
  }

  @override
  String chosen(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count বিধ খাদ্য',
      one: '$count বিধ খাদ্য',
    );
    return '$_temp0';
  }

  @override
  String lessOf(String food) {
    return '$food কমাওক';
  }

  @override
  String moreOf(String food) {
    return '$food বঢ়াওক';
  }

  @override
  String quickAdd(String food) {
    return '$food যোগ কৰক';
  }

  @override
  String quickRemove(String food) {
    return '$food আঁতৰাওক';
  }

  @override
  String get chooseDay => 'এটা দিন বাছক';

  @override
  String dayLogged(String day) {
    return '$day, কিবা টুকি থোৱা আছে';
  }

  @override
  String get setGoalNote => 'প্ৰতিটো দিন লক্ষ্যৰ লগত মিলাই চাওক';

  @override
  String get tryExample => 'ইয়াৰে এটা চেষ্টা কৰি চাওক';

  @override
  String get example1 => '2 টা ইডলি আৰু সাম্বাৰ';

  @override
  String get example2 => 'দাইল আৰু 2 খন ৰুটি';

  @override
  String get example3 => '1 প্লেট চিকেন বিৰিয়ানি';

  @override
  String get log => 'টুকি থওক';

  @override
  String ofGrams(String grams) {
    return '$grams g-ৰ ভিতৰত';
  }

  @override
  String get eatenToday => 'kcal আজি খোৱা হ’ল';

  @override
  String get eatenThen => 'kcal খোৱা হ’ল';

  @override
  String kcalLeft(String kcal) {
    return '$kcal kcal বাকী আছে';
  }

  @override
  String kcalOver(String kcal) {
    return '$kcal kcal বেছি হ’ল';
  }

  @override
  String goalOf(String kcal) {
    return 'লক্ষ্য $kcal';
  }

  @override
  String get offlineChoice => 'কেৱল এই ফোনত';

  @override
  String get offlineChoiceNote => 'একো পঠিওৱা নহয়। লিখক, বিচাৰক বা স্কেন কৰক';

  @override
  String get aiOff => 'AI বন্ধ আছে';

  @override
  String nowInUse(String provider) {
    return '$provider ব্যৱহাৰত আছে';
  }

  @override
  String whatItGets(String provider) {
    return '$provider সেৱাই কি পায়';
  }

  @override
  String get whatServerGets => 'আপোনাৰ ছাৰ্ভাৰে কি পায়';

  @override
  String get yourKey => 'আপোনাৰ চাবি';

  @override
  String get yourServer => 'আপোনাৰ ছাৰ্ভাৰ';

  @override
  String get paste => 'পেষ্ট কৰক';

  @override
  String get nothingToPaste =>
      'পেষ্ট কৰিবলৈ একো নাই। প্ৰথমে আপোনাৰ চাবিটো কপি কৰক।';

  @override
  String get showKey => 'চাবি দেখুৱাওক';

  @override
  String get hideKey => 'চাবি লুকুৱাওক';

  @override
  String get modelName => 'মডেলৰ নাম';

  @override
  String get modelNameHelp =>
      'আপোনাৰ ছাৰ্ভাৰৰ তালিকাৰ পৰা বাছিবলৈ খালী এৰি দিয়ক';

  @override
  String get checkAndSave => 'পৰীক্ষা কৰি ছেভ কৰক';

  @override
  String get tickBoth => 'আগবাঢ়িবলৈ দুয়োটা ঘৰত টিক দিয়ক';

  @override
  String get startDiary => 'মোৰ ডায়েৰী আৰম্ভ কৰক';

  @override
  String get quickMatchOffer => 'ফটো চাই ব্যঞ্জন চিনাক্ত, অফলাইনত';

  @override
  String get quickMatchOn => 'সাজু, অফলাইনত চলে';

  @override
  String get quickMatchStopped => 'শেষ হোৱা নাই';

  @override
  String downloadSize(int mb) {
    return '$mb MB ডাউনল’ড কৰক';
  }

  @override
  String get continueDownload => 'ডাউনল’ড আগবঢ়াওক';

  @override
  String get quickMatchRemoveTitle => 'দ্ৰুত চিনাক্ত আঁতৰাবনে?';

  @override
  String quickMatchRemoveBody(int mb) {
    return 'ইয়াক আকৌ ব্যৱহাৰ কৰিবলৈ আপুনি $mb MB আকৌ ডাউনল’ড কৰিব লাগিব।';
  }

  @override
  String get whatDidYouEat => 'আপুনি কি খালে?';

  @override
  String get typeHint => 'নাইবা লিখক, যেনে 3 খন দোছা আৰু চাটনি';

  @override
  String get speakReady => 'টিপক আৰু কওক';

  @override
  String get speakReadyNote => 'কি খালে, নিজৰ ভাষাত কওক';

  @override
  String secondsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ছেকেণ্ড বাকী',
      one: '$count ছেকেণ্ড বাকী',
    );
    return '$_temp0';
  }

  @override
  String get writingDown => 'লিখি আছোঁ';

  @override
  String get speakInstead => 'তাৰ সলনি কওক';

  @override
  String get speakSetUp => 'কি খালে মুখেৰে কওক';

  @override
  String get speakAgain => 'আকৌ কওক';

  @override
  String get noMicrophone => 'মাইক বন্ধ আছে';

  @override
  String get photoTipTitle => 'গোটেই প্লেটখন ফটোত ধৰাওক';

  @override
  String get photoLoading => 'সাজু কৰি আছোঁ';

  @override
  String get otherPhoto => 'আন এখন ফটো বাছক';

  @override
  String get newPhoto => 'নতুন ফটো তোলক';

  @override
  String get photoReaders => 'আপোনাৰ ফটো কোনে পঢ়িব?';

  @override
  String get photoAi => 'এটা AI প্ৰদানকাৰীয়ে';

  @override
  String get photoAiNote =>
      'প্ৰতিবিধ খাদ্য আৰু তাৰ পৰিমাণ উলিয়ায়। আপোনাৰ নিজৰ চাবি লাগিব।';

  @override
  String get searchTheFood => 'খাদ্য বিচাৰক';

  @override
  String get noneOfThese => 'এইবোৰৰ এটাও নহয়? বিচাৰক';

  @override
  String get noFoodTitle => 'কোনো খাদ্য পোৱা নগ’ল';

  @override
  String get cameraClosed => 'কেমেৰা খোল নাখালে';

  @override
  String get lookingUp => 'বিচাৰি আছোঁ';

  @override
  String get chooseAmount => 'পৰিমাণ বাছক';

  @override
  String get cameraStarting => 'কেমেৰা আৰম্ভ কৰি আছোঁ';

  @override
  String get scannerDenied =>
      'CaloLens-ৰ কেমেৰা ব্যৱহাৰ কৰাৰ অনুমতি নাই। ফোনৰ ছেটিংছত অনুমতি দিয়ক, নাইবা নম্বৰটো লিখি দিয়ক।';

  @override
  String get scannerFailed => 'আকৌ চেষ্টা কৰক, নাইবা নম্বৰটো লিখি দিয়ক।';

  @override
  String get lightOn => 'লাইট জ্বলাওক';

  @override
  String get lightOff => 'লাইট নুমুৱাওক';

  @override
  String get barcodeDigits => '8 ৰ পৰা 14 টা অংক';

  @override
  String get barcodeOffTitle => 'অনলাইন সন্ধান বন্ধ আছে';

  @override
  String get barcodeTurnOn => 'অন কৰি বিচাৰক';

  @override
  String get failedKey => 'চাবিটোৱে কাম নকৰে';

  @override
  String get failedCredit => 'ক্ৰেডিট শেষ';

  @override
  String get failedBusy => 'বহুত বেছি অনুৰোধ';

  @override
  String get failedModel => 'অচিনাকি মডেল';

  @override
  String get failedNetwork => 'সংযোগ নাই';

  @override
  String get failedSlow => 'বহুত সময় লাগিল';

  @override
  String get failedSpeech => 'কোনো কথা শুনা নগ’ল';

  @override
  String get failedOther => 'কাম নহ’ল';

  @override
  String quickMatchNote(int mb) {
    return 'এই ফোনতে ব্যঞ্জনৰ নাম আগবঢ়ায়, AI বা ইণ্টাৰনেট নোহোৱাকৈ। $mb MB।';
  }

  @override
  String get quickMatchLooking => 'এই ফোনতে চাই আছোঁ';

  @override
  String get kcalInMeal => 'kcal এই আহাৰত';

  @override
  String foodsInMeal(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'বিধ খাদ্য এই আহাৰত',
      one: 'বিধ খাদ্য এই আহাৰত',
    );
    return '$_temp0';
  }

  @override
  String get foods => 'খাদ্যবোৰ';

  @override
  String get mealNotSaved => 'আহাৰ ছেভ নহ’ল';

  @override
  String get changesNotSaved => 'সলনিবোৰ ছেভ নহ’ল';

  @override
  String get saveFailed => 'আহাৰটো ছেভ নহ’ল। আকৌ চেষ্টা কৰক।';

  @override
  String fatNote(String level) {
    return 'তেল বা ঘিউ: $level';
  }

  @override
  String ourGuess(String amount) {
    return 'আমাৰ অনুমান: $amount';
  }

  @override
  String get otherAmount => 'বেলেগ';

  @override
  String get noFoodsLeft => 'এই আহাৰটো খালী। ছেভ কৰিবলৈ এবিধ খাদ্য যোগ কৰক।';

  @override
  String get searchFood => 'ইয়াক বিচাৰক';

  @override
  String kcalFrom(String foods) {
    return 'kcal পোৱা গ’ল $foods খাই';
  }

  @override
  String leftToday(String kcal) {
    return 'আজি $kcal kcal বাকী আছে';
  }

  @override
  String noSummary(String reason) {
    return 'এইবাৰ সাৰাংশ নাই। $reason';
  }

  @override
  String get stopReading => 'পঢ়া বন্ধ কৰক';

  @override
  String get kcalUnit => 'kcal';

  @override
  String get searchAnyLanguage => 'যিকোনো খাদ্য, যিকোনো ভাষা';

  @override
  String get searchAnyLanguageBody =>
      'ইণ্টাৰনেট নোহোৱাকৈও বিচাৰিব পাৰি। এটা চেষ্টা কৰি চাওক:';

  @override
  String get tryEnglish => 'idli';

  @override
  String get tryMalayalam => 'ചോറ്';

  @override
  String get tryHindi => 'दाल';

  @override
  String get noResultsBody =>
      'কম আখৰ বা বেলেগ বানান দি চাওক। নাইবা এবাৰ যোগ কৰক, পিছৰবাৰ ইয়াতে পাব।';

  @override
  String get dishesNote =>
      'ব্যঞ্জনবোৰ আমাৰ নিজৰ ৰেচিপিৰ পৰা, যিবোৰ এতিয়াও খচৰা। সাধাৰণ খাদ্যবোৰ USDA আৰু যুক্তৰাজ্যৰ পৰা।';

  @override
  String get tagYours => 'আপোনাৰ';

  @override
  String editNamed(String food) {
    return '$food সম্পাদনা কৰক';
  }

  @override
  String get chosenFoods => 'বাছি লোৱা খাদ্য';

  @override
  String get showChosen => 'বাছি লোৱা খাদ্যবোৰ দেখুৱাওক';

  @override
  String takenOut(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count বিধ খাদ্য আঁতৰোৱা হ’ল',
      one: '$count বিধ খাদ্য আঁতৰোৱা হ’ল',
    );
    return '$_temp0';
  }

  @override
  String get newFood => 'নতুন খাদ্য';

  @override
  String get saveFood => 'খাদ্য ছেভ কৰক';

  @override
  String get foodDeleted => 'খাদ্যটো মচা হ’ল। টুকি থোৱা আহাৰবোৰ থাকিব।';

  @override
  String get nameNeeded => 'খাদ্যটোৰ এটা নাম দিয়ক।';

  @override
  String get kcalNeeded => 'kcal কিমান লিখি দিয়ক।';

  @override
  String get energyIn => 'ইমানখিনিত থকা শক্তি';

  @override
  String get hundredGrams => '100 g';

  @override
  String oneOf(String unit) {
    return '1 $unit';
  }

  @override
  String oneWeighs(String unit) {
    return '1 $unit খাদ্যৰ ওজন';
  }

  @override
  String get usualWeight => 'এইটো সচৰাচৰ ওজন। আপোনাৰটো বেলেগ হ’লে সলনি কৰক।';

  @override
  String get energyWorkedOut => 'প্ৰ’টিন, শৰ্কৰা আৰু চৰ্বিৰ পৰা হিচাপ কৰা';

  @override
  String kcalTooHigh(String grams, String max) {
    return '$grams g খাদ্যত বেছিতে $max kcal থাকে।';
  }

  @override
  String isForOne(String unit) {
    return 'এয়া 1 $unit খাদ্যৰ হিচাপ';
  }

  @override
  String get macros => 'প্ৰ’টিন, শৰ্কৰা আৰু চৰ্বি';

  @override
  String get optional => 'ঐচ্ছিক';

  @override
  String macrosAddUp(String kcal, String typed) {
    return 'এইবোৰৰ যোগফল প্ৰায় $kcal kcal হয়, $typed নহয়।';
  }

  @override
  String useKcal(String kcal) {
    return '$kcal kcal লওক';
  }

  @override
  String get brandAndMeasure => 'ব্ৰেণ্ড আৰু জোখ';

  @override
  String get brand => 'ব্ৰেণ্ড';

  @override
  String get trendsAverage => 'kcal দিনে, গড় হিচাপত';

  @override
  String get trendsTodayOnly => 'kcal আজি এতিয়ালৈকে';

  @override
  String trendsOneDay(String day) {
    return 'kcal $day খোৱা হ’ল';
  }

  @override
  String nearGoal(String goal) {
    return 'আপোনাৰ লক্ষ্যৰ ওচৰত, লক্ষ্য $goal।';
  }

  @override
  String underGoal(String kcal, String goal) {
    return 'আপোনাৰ লক্ষ্যতকৈ $kcal kcal কম, লক্ষ্য $goal।';
  }

  @override
  String overGoal(String kcal, String goal) {
    return 'আপোনাৰ লক্ষ্যতকৈ $kcal kcal বেছি, লক্ষ্য $goal।';
  }

  @override
  String betweenDays(String low, String high) {
    return 'দিন অনুসৰি $low ৰ পৰা $high kcal-ৰ ভিতৰত।';
  }

  @override
  String get averageSoon => 'প্ৰথম সম্পূৰ্ণ দিনটোৰ পিছত আপোনাৰ গড় দেখা যাব।';

  @override
  String fromFullDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count টা সম্পূৰ্ণ দিনৰ পৰা।',
      one: '$count টা সম্পূৰ্ণ দিনৰ পৰা।',
    );
    return '$_temp0';
  }

  @override
  String get todayLater => 'আজিৰ দিনটো শেষ হ’লেহে হিচাপত ধৰা হ’ব।';

  @override
  String factsSoon(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'কি চকুত পৰে চাবলৈ আৰু $count দিন টুকি থওক।',
      one: 'কি চকুত পৰে চাবলৈ আৰু $count দিন টুকি থওক।',
    );
    return '$_temp0';
  }

  @override
  String factTarget(int hit, int days) {
    return '$days দিনৰ $hit দিন লক্ষ্যত';
  }

  @override
  String factTargetNote(String goal) {
    return 'লক্ষ্য $goal, 10%-ৰ ভিতৰত';
  }

  @override
  String factMore(String kcal) {
    return 'দিনে $kcal kcal বেছি';
  }

  @override
  String factLess(String kcal) {
    return 'দিনে $kcal kcal কম';
  }

  @override
  String factThanBefore(int count) {
    return 'আগৰ $count দিনৰ তুলনাত';
  }

  @override
  String get factSame => 'শক্তি প্ৰায় একেই';

  @override
  String factAsBefore(int count) {
    return 'আগৰ $count দিনৰ দৰে';
  }

  @override
  String factWeekendMore(String kcal) {
    return 'সপ্তাহান্তত $kcal kcal বেছি';
  }

  @override
  String factWeekendLess(String kcal) {
    return 'সপ্তাহান্তত $kcal kcal কম';
  }

  @override
  String get factWeekendNote => 'সপ্তাহৰ আন দিনৰ তুলনাত';

  @override
  String factHighest(String day) {
    return 'আটাইতকৈ বেছি $day';
  }

  @override
  String get factHighestToday => 'আটাইতকৈ বেছি আজি';

  @override
  String factProtein(String grams) {
    return 'দিনে প্ৰ’টিন $grams g';
  }

  @override
  String factProteinShort(String grams) {
    return '$grams g কম আছে';
  }

  @override
  String get factProteinNear => 'আপোনাৰ লক্ষ্যৰ ওচৰত';

  @override
  String get factProteinReached => 'লক্ষ্য পূৰণ হ’ল';

  @override
  String get touchBar => 'দিনটো চাবলৈ তাৰ স্তম্ভটো টিপক';

  @override
  String get notLogged => 'টুকি থোৱা নাই';

  @override
  String get todaySoFar => 'আজি এতিয়ালৈকে';

  @override
  String get goalWord => 'লক্ষ্য';

  @override
  String get averageWord => 'গড়';

  @override
  String openDay(String day) {
    return '$day খোলক';
  }

  @override
  String barsWords(int days, String said, int empty) {
    String _temp0 = intl.Intl.pluralLogic(
      empty,
      locale: localeName,
      other: '$empty দিনত একো টুকি থোৱা নাই।',
      one: '$empty দিনত একো টুকি থোৱা নাই।',
      zero: 'প্ৰতিটো দিনতে কিবা টুকি থোৱা আছে।',
    );
    return '$days দিনৰ স্তম্ভচিত্ৰ। $said। $_temp0';
  }

  @override
  String get averageDay => 'এটা গড় দিন';

  @override
  String get macroShare =>
      'আপোনাৰ মুঠ শক্তিৰ যিমান ভাগ তাৰ পৰা আহে, প্ৰতিখন কাৰ্ড সিমান ভৰে।';

  @override
  String daysWithMeals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'দিন আহাৰ টুকি থোৱা হৈছে',
      one: 'দিন আহাৰ টুকি থোৱা হৈছে',
    );
    return '$_temp0';
  }

  @override
  String ofLastDays(int count) {
    return 'যোৱা $count দিনৰ ভিতৰত।';
  }

  @override
  String factInARow(int count) {
    return 'একেৰাহে $count দিন টুকি থোৱা হৈছে';
  }

  @override
  String get upToToday => 'আজিলৈকে';

  @override
  String get upToYesterday => 'কালিলৈকে';

  @override
  String factMost(String meal) {
    return '$meal আটাইতকৈ সঘনাই টুকি থোৱা হয়';
  }

  @override
  String onDays(int count) {
    return '$count দিনত';
  }

  @override
  String mealCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count সাজ আহাৰ',
      one: '$count সাজ আহাৰ',
    );
    return '$_temp0';
  }

  @override
  String get trendsEmptyTitle => 'আপোনাৰ সপ্তাহটোক চিনি লওক';

  @override
  String get lookBack => 'আৰু আগৰ দিনবোৰ চাওক, নাইবা আহাৰ টুকি থওক।';

  @override
  String get highestWord => 'আটাইতকৈ বেছি খোৱা দিন';

  @override
  String get logMeal => 'আহাৰ টুকি থওক';

  @override
  String nothingInDays(int count) {
    return 'যোৱা $count দিনত একো নাই';
  }

  @override
  String showDays(int count) {
    return '$count দিন দেখুৱাওক';
  }

  @override
  String get trendsFailed =>
      'আপোনাৰ দিনবোৰ ল’ড নহ’ল। আপোনাৰ ডায়েৰী সলনি হোৱা নাই।';

  @override
  String get weightFailed => 'আপোনাৰ ওজন ল’ড নহ’ল।';

  @override
  String get weightFirst => 'আপোনাৰ ওজন যোগ কৰক';

  @override
  String get weightFirstNote => 'সময়ৰ লগে লগে কেনেকৈ সলনি হয় চাওক';

  @override
  String weightLess(String weight, String day) {
    return '$day তাৰিখতকৈ $weight কম';
  }

  @override
  String weightMore(String weight, String day) {
    return '$day তাৰিখতকৈ $weight বেছি';
  }

  @override
  String weightSame(String day) {
    return '$day তাৰিখৰ প্ৰায় সমান';
  }

  @override
  String get weightNow => 'আজিৰ ওজন';

  @override
  String get weightChangeToday => 'আজিৰ ওজন সলনি কৰক';

  @override
  String get weightSaved => 'ওজন ছেভ হ’ল';

  @override
  String get weightDeleted => 'ওজন মচা হ’ল';

  @override
  String weightDelete(String day) {
    return '$day তাৰিখৰ ওজন মচক';
  }

  @override
  String weightWords(int count, String low, String high) {
    return 'আপোনাৰ ওজনৰ ৰেখাচিত্ৰ। $low ৰ পৰা $high-ৰ ভিতৰত $count বাৰৰ ওজন।';
  }

  @override
  String get goalNotSet => 'এতিয়াও ঠিক কৰা নাই';

  @override
  String get goalIs => 'মোৰ দৈনিক লক্ষ্য, kcal হিচাপত';

  @override
  String get goalExample => 'এটা উদাহৰণ, দিনে kcal হিচাপত';

  @override
  String get goalExampleNote => 'তলত আপোনাৰ বয়স, উচ্চতা আৰু ওজন দিয়ক।';

  @override
  String get goalExampleOwn => 'আপুনি ব্যৱহাৰ কৰিব খোজা সংখ্যাটো দিয়ক।';

  @override
  String get goalOwnNote => 'এই সংখ্যাটো আপুনি নিজে বাছিছে।';

  @override
  String get goalSplit =>
      'এটা সুষম দিন: শক্তিৰ 20% প্ৰ’টিনৰ পৰা, 50% শৰ্কৰাৰ পৰা, 30% চৰ্বিৰ পৰা।';

  @override
  String get forAdults => 'এই হিচাপ প্ৰাপ্তবয়স্কসকলৰ বাবে';

  @override
  String get aboutMe => 'মোৰ বিষয়ে';

  @override
  String get unitYears => 'বছৰ';

  @override
  String get unitKcal => 'kcal দিনে';

  @override
  String unitHeight(String feet, String inches) {
    return 'cm ($feet ft $inches in)';
  }

  @override
  String get typeYours => 'আপোনাৰটো ইয়াত দিয়ক।';

  @override
  String typeBetween(String min, String max) {
    return '$min ৰ পৰা $max ৰ ভিতৰৰ সংখ্যা দিয়ক।';
  }

  @override
  String get aimLose => 'কমাম';

  @override
  String get aimKeep => 'একে ৰাখিম';

  @override
  String get aimGain => 'বঢ়াম';

  @override
  String goalSaved(String kcal) {
    return 'আপোনাৰ লক্ষ্য দিনে $kcal kcal';
  }

  @override
  String get removeGoal => 'লক্ষ্য আঁতৰাওক';

  @override
  String get goalRemoved => 'লক্ষ্য আঁতৰোৱা হ’ল';

  @override
  String get backupNote => 'আপোনাৰ ডায়েৰী এটা ফাইলত ছেভ কৰক, নাইবা ঘূৰাই আনক';

  @override
  String get backupSave => 'ছেভ কৰক';

  @override
  String get backupRestore => 'ঘূৰাই আনক';

  @override
  String get backupHolds => 'ফাইলত থাকে';

  @override
  String get backupHoldsList => 'ডায়েৰী আৰু খাদ্য\nলক্ষ্য আৰু ওজন\nছেটিংছ';

  @override
  String get backupLeavesOut => 'ফাইলত নাথাকে';

  @override
  String get backupLeavesOutList => 'API চাবি\nAI-ৰ ইতিহাস';

  @override
  String get restoreIntro => 'আপোনাৰ ডায়েৰীত এটা বেকআপ যোগ কৰে। একো মচা নহয়।';

  @override
  String get restoreAdds => 'যোগ হয়';

  @override
  String get restoreAddsList => 'আহাৰ আৰু খাদ্য\nলক্ষ্য আৰু ওজন';

  @override
  String get restoreKeeps => 'একেই থাকে';

  @override
  String get restoreKeepsList =>
      'আপোনাৰ নতুন আহাৰবোৰ\nআপোনাৰ API চাবি\nআপোনাৰ ফটো';

  @override
  String get chooseBackup => 'ফাইলটো বাছক';

  @override
  String get chooseOtherBackup => 'আন এটা ফাইল বাছিবলৈ টিপক';

  @override
  String get passphraseRepeat =>
      'দ্বিতীয়বাৰ লিখক, নাইবা মিলাই চাবলৈ চকুৰ চিনটো টিপক।';

  @override
  String passphraseHint(int count) {
    return '$count টা বা তাতকৈ বেছি আখৰ। এটা চুটি বাক্য হ’লে ভাল।';
  }

  @override
  String passphraseLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'আৰু $count টা আখৰ',
      one: 'আৰু $count টা আখৰ',
    );
    return '$_temp0';
  }

  @override
  String get passphraseGood => 'যথেষ্ট দীঘল। আৰু দীঘল হ’লে আৰু সুৰক্ষিত।';

  @override
  String get backupLocking => 'তলা মাৰি আছোঁ';

  @override
  String get backupOpening => 'খুলি আছোঁ';

  @override
  String get backupIs => 'আপোনাৰ বেকআপ';

  @override
  String get backupSavedWord => 'ছেভ হ’ল';

  @override
  String backupSavedNote(String file) {
    return '$file\nফাইলটো আৰু ইয়াৰ গোপন বাক্য দুখন সুৰক্ষিত ঠাইত ৰাখক।';
  }

  @override
  String mealsRestored(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'সাজ আহাৰ ঘূৰাই অনা হ’ল',
      one: 'সাজ আহাৰ ঘূৰাই অনা হ’ল',
    );
    return '$_temp0';
  }

  @override
  String get backupNothingNew =>
      'এই বেকআপৰ আটাইবোৰ আহাৰ আৰু খাদ্য আপোনাৰ ডায়েৰীত আগৰে পৰাই আছিল।';

  @override
  String backupUpToDate(int foods) {
    String _temp0 = intl.Intl.pluralLogic(
      foods,
      locale: localeName,
      other: ', আপোনাৰ নিজৰ $foods বিধ খাদ্যৰ সৈতে',
      one: ', আপোনাৰ নিজৰ $foods বিধ খাদ্যৰ সৈতে',
      zero: '',
    );
    return 'আপোনাৰ ডায়েৰী এতিয়া সম্পূৰ্ণ$_temp0।';
  }

  @override
  String get aiSummariesOffline => 'কোনে লিখিব আপুনি বাছিলে আৰম্ভ হ’ব';

  @override
  String get foodISeeMostNote => 'বিচাৰিলে এই ব্যঞ্জনবোৰ প্ৰথমে আহে।';

  @override
  String get aiActivityNote =>
      'প্ৰতিটো অনুৰোধ, আৰু Sarvam AI-ৰ ক্ষেত্ৰত আনুমানিক খৰচ';

  @override
  String get requestsSoFar => 'এই তালিকাত থকা AI অনুৰোধ';

  @override
  String get costSoFar => 'এই অনুৰোধবোৰৰ আনুমানিক খৰচ';

  @override
  String rupees(String amount) {
    return '₹$amount';
  }

  @override
  String get costNote =>
      'কেৱল Sarvam-ৰ, কৰ নধৰাকৈ, ইয়াৰ ডিচেম্বৰ 2026 ৰ দাম অনুসৰি। প্ৰকৃত খৰচ আপোনাৰ Sarvam একাউণ্টত দেখা যায়।';

  @override
  String get showOlder => 'পুৰণি অনুৰোধ দেখুৱাওক';

  @override
  String get historyDeleted => 'ইতিহাস মচা হ’ল';

  @override
  String get historyFailed => 'তালিকাখন পঢ়িব পৰা নগ’ল।';

  @override
  String get sourcesIntro => 'সংখ্যাবোৰ ক’ৰ পৰা আহে, আৰু সেইবোৰ কিমান নিশ্চিত।';

  @override
  String get barcodeFoundNote => 'পোৱা গ’ল। পৰিমাণ বাছিবলৈ টিপক।';

  @override
  String goalMacros(String protein, String carbs, String fat) {
    return 'প্ৰ’টিন $protein g, শৰ্কৰা $carbs g, চৰ্বি $fat g';
  }

  @override
  String quickMatchAskTitle(int mb) {
    return '$mb MB ডাউনল’ড কৰিবনে?';
  }

  @override
  String get download => 'ডাউনল’ড কৰক';

  @override
  String get openingDiary => 'আপোনাৰ ডায়েৰী খুলি আছোঁ';

  @override
  String get startFailedAgain =>
      'ফোনটো ৰিষ্টাৰ্ট কৰি আকৌ চেষ্টা কৰক। আপোনাৰ ডায়েৰীৰ ফাইল সলনি হোৱা নাই।';

  @override
  String get foodGone => 'এই খাদ্যটো আপোনাৰ ফোনত এতিয়া আৰু নাই।';

  @override
  String get goBack => 'উভতি যাওক';

  @override
  String get checkServerAndUse => 'ছাৰ্ভাৰ পৰীক্ষা কৰি ব্যৱহাৰ কৰক';

  @override
  String get checkingServer => 'ছাৰ্ভাৰ পৰীক্ষা কৰি আছোঁ';

  @override
  String get serverKeyStored =>
      'কেৱল আপোনাৰ ছাৰ্ভাৰে বিচাৰিলেহে লাগে। এই ফোনৰ সুৰক্ষিত ষ্ট’ৰেজত ৰখা হয়।';

  @override
  String get removeServer => 'এই ছাৰ্ভাৰ আঁতৰাওক';

  @override
  String get serverRemoved => 'এই ফোনৰ পৰা ছাৰ্ভাৰ আঁতৰোৱা হ’ল';

  @override
  String get adultConfirmed => 'আপোনাৰ বয়স 18 বছৰ বা তাতকৈ বেছি';

  @override
  String consented(String provider) {
    return 'এই তথ্য $provider সেৱালৈ পঠিয়াবলৈ আপুনি সন্মতি দিছে';
  }

  @override
  String get quickMatchDamaged => 'ফাইলটো নষ্ট হৈ আহিল। আকৌ ডাউনল’ড কৰক।';

  @override
  String quickMatchFull(int mb) {
    return 'এই ফোনত ঠাই বৰ কম। $mb MB খালী কৰক, তাৰ পিছত আগবাঢ়ক।';
  }

  @override
  String get cancelDownload => 'ডাউনল’ড বাতিল কৰক';

  @override
  String get restoreKeepsSettings => 'আপোনাৰ ছেটিংছ';

  @override
  String get goalNotSaved => 'লক্ষ্য ছেভ নহ’ল';

  @override
  String goalSavedWeight(String kcal, String weight) {
    return 'আপোনাৰ লক্ষ্য দিনে $kcal kcal। ওজন ছেভ হ’ল: $weight।';
  }

  @override
  String get todayWord => 'আজি';

  @override
  String barsOnly(String day) {
    return 'কেৱল $day টুকি থোৱা হৈছে';
  }

  @override
  String barsOneFull(String day) {
    return '$day একমাত্ৰ সম্পূৰ্ণ দিন';
  }

  @override
  String barsEnds(String high, String low) {
    return 'আটাইতকৈ বেছি $high, আটাইতকৈ কম $low';
  }

  @override
  String get barsSame => 'প্ৰতিটো সম্পূৰ্ণ দিনতে একে';

  @override
  String barsMeals(int low, int high) {
    return 'দিনে $low ৰ পৰা $high সাজ আহাৰ';
  }

  @override
  String barsMealsSame(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count সাজ আহাৰ',
      one: '$count সাজ আহাৰ',
    );
    return 'দিনে $_temp0';
  }

  @override
  String get weightAboveZero => '0 g-তকৈ বেছি ওজন দিয়ক।';

  @override
  String get foodNotSaved => 'খাদ্য ছেভ নহ’ল';

  @override
  String get searching => 'বিচাৰি আছোঁ';

  @override
  String foodsFound(int count, String query) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count বিধ খাদ্য',
      one: '$count বিধ খাদ্য',
    );
    return '“$query” নামৰ $_temp0';
  }

  @override
  String saveMealOpen(int count) {
    return 'আহাৰ ছেভ কৰক, $count টা চাব লাগে';
  }

  @override
  String get deleteMeal => 'আহাৰ মচক';

  @override
  String get savedMealEmpty =>
      'এই আহাৰটো খালী। এবিধ খাদ্য যোগ কৰক বা আহাৰটো মচক।';

  @override
  String get whichMeal => 'এইটো কোন সাজৰ আহাৰ?';

  @override
  String get micFailedTitle => 'মাইক আৰম্ভ নহ’ল';

  @override
  String get micStarting => 'এক মুহূৰ্ত ৰওক';

  @override
  String get micStartingNote => 'মাইক আৰম্ভ কৰি আছোঁ';

  @override
  String get recordingLost =>
      'ৰেকৰ্ডিংটো ব্যৱহাৰ কৰিব পৰা নগ’ল। আকৌ চেষ্টা কৰক, নাইবা কি খালে লিখি দিয়ক।';

  @override
  String get speakMore => 'মুখেৰে কৈ যোগ কৰক';

  @override
  String get openPhoneSettings => 'ফোনৰ ছেটিংছ খোলক';

  @override
  String get noCamera => 'কেমেৰা বন্ধ আছে';

  @override
  String get cameraDenied =>
      'CaloLens-ৰ কেমেৰা ব্যৱহাৰ কৰাৰ অনুমতি নাই। ফোনৰ ছেটিংছত অনুমতি দিয়ক, নাইবা গেলাৰীৰ পৰা এখন ফটো বাছক।';

  @override
  String get galleryClosed => 'গেলাৰী খোল নাখালে';

  @override
  String get galleryFailed => 'আকৌ চেষ্টা কৰক, নাইবা ফটো তোলক।';

  @override
  String get photoStays => 'এই ফোনতে পঢ়া হয়। একো পঠিওৱা নহয়।';

  @override
  String get appFailed => 'এপত কিবা এটা ভুল হ’ল। আকৌ চেষ্টা কৰক।';

  @override
  String photoAsk(String provider) {
    return 'তাৰ সলনি $provider সেৱাক সোধক';
  }

  @override
  String dayEmpty(String day) {
    return '$day, একো টুকি থোৱা নাই';
  }

  @override
  String dayKcal(String day, String kcal) {
    return '$day, $kcal kcal';
  }

  @override
  String dayKcalOf(String day, String kcal, String goal) {
    return '$day, $goal kcal-ৰ ভিতৰত $kcal';
  }

  @override
  String get whatDidYouEatYesterday => 'আপুনি কালি কি খালে?';

  @override
  String whatDidYouEatOn(String day) {
    return '$day আপুনি কি খালে?';
  }

  @override
  String foodChanged(String food) {
    return '$food সলনি কৰা হ’ল';
  }

  @override
  String triedTimes(int count) {
    return '$count বাৰ চেষ্টা কৰা হ’ল।';
  }

  @override
  String get serverNeedsKey =>
      'আপোনাৰ ছাৰ্ভাৰে এটা চাবি বিচাৰিছে। ইয়াত দিয়ক।';

  @override
  String get noServerHere =>
      'এই ঠিকনাত কোনো AI সেৱা নাই। ঠিকনাৰ শেষত প্ৰায়ে /v1 থাকে।';

  @override
  String setupNotSaved(String provider) {
    return '$provider সেৱাই কাম কৰে, কিন্তু এই ফোনে আপোনাৰ ছেট আপ ছেভ কৰিব নোৱাৰিলে। আকৌ চেষ্টা কৰক।';
  }

  @override
  String get aiNotOpened => 'আপোনাৰ AI ছেটিংছ খোল নাখালে।';

  @override
  String get keyNotRemoved => 'চাবিটো আঁতৰোৱা নহ’ল।';

  @override
  String get serverNotRemoved => 'ছাৰ্ভাৰটো আঁতৰোৱা নহ’ল।';

  @override
  String get setupNotRestored => 'ঘূৰাই অনা নহ’ল। আকৌ ছেট আপ কৰক।';

  @override
  String get backupSaveFailed =>
      'বেকআপ ছেভ নহ’ল। আকৌ চেষ্টা কৰক, নাইবা আন ঠাই বাছক।';

  @override
  String get backupReadFailed => 'ফাইলটো পঢ়িব পৰা নগ’ল। আকৌ বাছক।';

  @override
  String get backupRestoreFailed =>
      'বেকআপ ঘূৰাই অনা নহ’ল। একো সলনি কৰা হোৱা নাই। আকৌ চেষ্টা কৰক।';

  @override
  String get backupSaved => 'বেকআপ ছেভ হ’ল';

  @override
  String get backupNotSaved => 'বেকআপ ছেভ নহ’ল';

  @override
  String get backupRestored => 'বেকআপ ঘূৰাই অনা হ’ল';

  @override
  String get backupNotRestored => 'বেকআপ ঘূৰাই অনা নহ’ল';

  @override
  String get openAgain => 'খোলক';

  @override
  String get shortcutsFailed => 'আপোনাৰ প্ৰিয় আৰু শেহতীয়া খাদ্যবোৰ ল’ড নহ’ল।';

  @override
  String foodsNotAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count বিধ খাদ্য যোগ নহ’ল',
      one: '$count বিধ খাদ্য যোগ নহ’ল',
    );
    return '$_temp0';
  }

  @override
  String get checkEstimate => 'অনুমানটো পৰীক্ষা কৰক';

  @override
  String withProtein(String protein) {
    return 'প্ৰ’টিন $protein g';
  }

  @override
  String get mealChanged => 'আহাৰ সলনি কৰা হ’ল';

  @override
  String get micLeftTitle => 'ৰেকৰ্ডিং বন্ধ হ’ল';

  @override
  String get micLeft =>
      'আপুনি এপৰ পৰা ওলাই গ’লে বা স্ক্ৰীন বন্ধ হ’লে ৰেকৰ্ডিং শেষ হয়। একো পঠিওৱা হোৱা নাই।';

  @override
  String get setupLeft => 'ছেট আপ ছেভ নহ’ল';

  @override
  String get photosTitle => 'আহাৰৰ ফটো';

  @override
  String get photosNote => 'আপুনি ফটো তোলা আটাইবোৰ আহাৰ';

  @override
  String get photosEmpty => 'এতিয়ালৈকে কোনো ফটো নাই';

  @override
  String get photosEmptyBody =>
      'ফটো তুলি আহাৰ টুকি থওক, পিছত ইয়াত আকৌ চাব পাৰিব।';

  @override
  String get photosOff => 'ফটো ৰখা নহয়';

  @override
  String get photosOffBody =>
      'এইটো অন কৰক, তেতিয়া আপুনি টুকি থোৱা প্ৰতিটো আহাৰৰ ফটো এই ফোনতে থাকিব।';

  @override
  String get photosFailed => 'আপোনাৰ ফটোবোৰ পঢ়িব পৰা নগ’ল।';

  @override
  String get photosWhere =>
      'আপোনাৰ ফটোবোৰ কেৱল এই ফোনত আছে। বেকআপত সেইবোৰো ল’ব পাৰি।';

  @override
  String get photosDeleteAll => 'আটাইবোৰ ফটো মচক';

  @override
  String get photosDeleteAllTitle => 'আহাৰৰ আটাইবোৰ ফটো মচিবনে?';

  @override
  String get photosDeleteAllBody =>
      'আপোনাৰ আহাৰ আৰু তাৰ কেলৰি থাকিব। ফটোবোৰ আৰু ঘূৰাই আনিব নোৱাৰি।';

  @override
  String get photosDeleted => 'আটাইবোৰ ফটো মচা হ’ল';

  @override
  String get photosNotDeleted => 'ফটোবোৰ মচা নহ’ল। আকৌ চেষ্টা কৰক।';

  @override
  String get photoDelete => 'ফটো মচক';

  @override
  String get photoDeleted => 'ফটো মচা হ’ল';

  @override
  String get photoNotDeleted => 'ফটোখন মচা নহ’ল। আকৌ চেষ্টা কৰক।';

  @override
  String get photoKept => 'ফটো ছেভ হ’ল';

  @override
  String get photoKeptNote => 'আপোনাৰ আহাৰৰ আটাইবোৰ ফটো চাওক';

  @override
  String get photoOpen => 'আপোনাৰ আহাৰৰ ফটো, খোলক';

  @override
  String photoOf(int n, int count) {
    return '$count খন ফটোৰ $n নম্বৰ';
  }

  @override
  String get engineTitle => 'ইঞ্জিন';

  @override
  String get engineQuestion => 'কোনে কি কৰে?';

  @override
  String get engineIntro =>
      'CaloLens-ৰ নিজৰ কোনো ছাৰ্ভাৰ বা AI নাই। ই আপুনি বাছি লোৱা প্ৰদানকাৰীৰ লগত আপোনাৰ একাউণ্টেৰে কাম কৰে, আৰু প্ৰতিটো কাম বেলেগ বেলেগ প্ৰদানকাৰীক দিব পাৰি।';

  @override
  String get readAgain => 'পঢ়ি সন্মতি দিয়ক';

  @override
  String get setupTitle => 'আপোনাৰ চাবি অনুসৰি পৰামৰ্শ';

  @override
  String get setupBest => 'আটাইতকৈ ভাল ফল';

  @override
  String get setupLow => 'আটাইতকৈ কম দাম';

  @override
  String get setupOne => 'কেৱল এটা কোম্পানী';

  @override
  String get setupOneNote => 'আপুনি বাছি লোৱা কোম্পানীটোলৈ সকলো যায়';

  @override
  String setupOnly(String provider) {
    return 'কেৱল $provider';
  }

  @override
  String get setupOwn => 'আপোনাৰ নিজৰ মিশ্ৰণ';

  @override
  String setupAll(String provider) {
    return '$provider: সকলো।';
  }

  @override
  String setupAllBut(String provider, String jobs) {
    return '$provider: $jobs বাদে সকলো।';
  }

  @override
  String setupPart(String provider, String jobs) {
    return '$provider: $jobs।';
  }

  @override
  String setupRest(String provider) {
    return '$provider: বাকীবোৰ।';
  }

  @override
  String andJoin(String first, String last) {
    return '$first আৰু $last';
  }

  @override
  String get jobsTitle => 'প্ৰতিটো কাম';

  @override
  String get jobsUnderstand => 'আহাৰটো বুজা';

  @override
  String get jobsDecide => 'সঠিক খাদ্য আৰু পৰিমাণ বছা';

  @override
  String get jobsTell => 'আপোনাক তাৰ কথা কোৱা';

  @override
  String modelBy(String model, String provider) {
    return '$model, $provider';
  }

  @override
  String get keysTitle => 'আপোনাৰ চাবিবোৰ';

  @override
  String get keyReady => 'চাবি ছেভ কৰা আছে';

  @override
  String get googleNote => 'ফটো, মুখৰ কথা আৰু পঢ়ি শুনোৱা';

  @override
  String get googleData =>
      'Google-ৰ চৰ্তত কোৱা হৈছে যে এই সেৱা পেছাদাৰী বা ব্যৱসায়িক ব্যৱহাৰৰ বাবে, সাধাৰণ গ্ৰাহকৰ বাবে নহয়, আৰু কেৱল প্ৰাপ্তবয়স্কসকলৰ বাবে। বিনামূলীয়া চাবি হ’লে Google-এ নিজৰ সামগ্ৰী উন্নত কৰিবলৈ আপোনাৰ ফটো আৰু কথা ব্যৱহাৰ কৰিব পাৰে, আৰু মানুহে সেইবোৰ পঢ়িব পাৰে। বিলিং অন থাকিলে এনে নকৰে। EEA, ছুইজাৰলেণ্ড আৰু যুক্তৰাজ্যত আপোনাক বিলিং লাগিব। সন্মতি দিয়াৰ আগতে চৰ্তবোৰ পঢ়ক।';

  @override
  String get readTerms => 'চৰ্তবোৰ পঢ়ক';

  @override
  String get whichKey => 'মই কোনটো চাবি ল’ম?';

  @override
  String get whichKeySarvam =>
      'এটা চাবি: Sarvam AI-এ সকলো কাম কৰে আৰু ইয়াক ভাৰতীয় ভাষাৰ বাবে তৈয়াৰ কৰা হৈছে। প্ৰকৃত আহাৰেৰে আমি পৰীক্ষা কৰা একমাত্ৰ প্ৰদানকাৰী এইটোৱেই।';

  @override
  String get whichKeyGoogle =>
      'এটা চাবি: Google-এও সকলো কাম কৰে আৰু ইয়াৰ বিনামূলীয়া স্তৰ আছে। বিনামূলীয়া চাবি হ’লে আপুনি পঠিওৱা তথ্য Google-এ ব্যৱহাৰ কৰিব পাৰে আৰু মানুহে পঢ়িব পাৰে।';

  @override
  String get whichKeyTwo =>
      'দুটা চাবি: Sarvam AI আৰু Google। Google-এ ফটোবোৰ চায়, বাকীবোৰ Sarvam AI-এ কৰে।';

  @override
  String get whichKeyOthers =>
      'ইয়াত OpenAI-ৰ পঢ়ি শুনোৱা সুবিধা নাই, আৰু Anthropic-ৰ মুখৰ কথাৰ কোনো সুবিধাই নাই। দুয়োটাই Sarvam AI বা Google-ৰ লগত থাকিলে আটাইতকৈ ভাল কাম কৰে।';

  @override
  String get whichKeyHonest =>
      'এই পৰামৰ্শ প্ৰদানকাৰীসকলে নিজৰ মডেলৰ বিষয়ে কোৱা কথা আৰু আমি নিজে কৰা Sarvam AI-ৰ পৰীক্ষাৰ পৰা অহা। আমি প্ৰদানকাৰীবোৰৰ মাজত ফটোৰ তুলনা কৰা নাই।';

  @override
  String get howTitle => 'CaloLens-এ কেনেকৈ কাম কৰে';

  @override
  String get howNote => 'ফটোৰ পৰা সংখ্যালৈ, খোজে খোজে';

  @override
  String get jobPhotoAbout =>
      'আপোনাৰ ফটো চাই প্ৰতিবিধ খাদ্য আৰু তাৰ পৰিমাণ কয়।';

  @override
  String get jobTextAbout =>
      'আপুনি লিখা বা কোৱা কথা পঢ়ি খাদ্যবোৰৰ নাম কয়। খাদ্য তালিকাত নথকা খাদ্যৰ অনুমানো কৰে।';

  @override
  String get jobPhotoDecisionAbout =>
      'ফটোখন আকৌ চাই চুটি চুটি প্ৰশ্নৰ উত্তৰ দিয়ে। এইটো তালিকাৰ কোনটো খাদ্য? কিমান? তেল কিমান? নিশ্চিত নহ’লে এপে আপোনাক সোধে।';

  @override
  String get jobTextDecisionAbout =>
      'আপোনাৰ কথাখিনি আকৌ পঢ়ি চুটি চুটি প্ৰশ্নৰ উত্তৰ দিয়ে। এইটো তালিকাৰ কোনটো খাদ্য? তেল কিমান? নিশ্চিত নহ’লে এপে আপোনাক সোধে।';

  @override
  String get jobSummaryAbout =>
      'ছেভ কৰা আহাৰৰ বিষয়ে কেইটামান বাক্য লিখে, কেৱল আপুনি নিশ্চিত কৰা সংখ্যাৰ পৰা।';

  @override
  String get jobSpeechAbout => 'আপুনি কোৱা কথা লিখি পেলায়।';

  @override
  String get jobVoiceAbout => 'আপোনাক সাৰাংশটো পঢ়ি শুনায়।';

  @override
  String get jobPhotoOff =>
      'খাদ্যবোৰ আপুনি বাছে, বা দ্ৰুত চিনাক্তই নাম আগবঢ়ায়';

  @override
  String get jobTextOff => 'এই ফোনত থকা সৰল নিয়মে খাদ্যবোৰ চিনাক্ত কৰে';

  @override
  String get jobDecisionOff => 'সৰল নিয়মে বাছে, আৰু এপে আপোনাক বেছিকৈ সোধে';

  @override
  String get jobSummaryOff => 'এপে এটা সাধাৰণ বাক্য লিখে';

  @override
  String get jobSpeechOff => 'তাৰ সলনি আপুনি লিখে';

  @override
  String get jobVoiceOff => 'পঢ়ি শুনোৱা নহয়';

  @override
  String jobIsOff(String job) {
    return '$job: বন্ধ';
  }

  @override
  String jobNowBy(String job, String model) {
    return '$job: $model';
  }

  @override
  String get withoutAi => 'AI নোহোৱাকৈ';

  @override
  String get moreProviders => 'আৰু প্ৰদানকাৰী';

  @override
  String get addKey => 'আপোনাৰ চাবি যোগ কৰক';

  @override
  String get addServer => 'ইয়াৰ ঠিকনা যোগ কৰক';

  @override
  String get suggested => 'পৰামৰ্শ দিয়া';

  @override
  String get freeTier => 'বিনামূলীয়া স্তৰ';

  @override
  String get traitStrongest => 'আটাইতকৈ সক্ষম, লেহেমীয়া আৰু বেছি দামী';

  @override
  String get traitBalanced => 'ভাল ভাৰসাম্য';

  @override
  String get traitFast => 'খৰতকীয়া, কম দামত';

  @override
  String get traitDecides => 'বাছনিৰ বাবে তৈয়াৰী, কিমান নিশ্চিত সেয়াও কয়';

  @override
  String get traitIndian => 'ভাৰতীয় ভাষাৰ বাবে তৈয়াৰী';

  @override
  String priceTokens(String input, String output) {
    return 'পঠিওৱা $input, উত্তৰ $output';
  }

  @override
  String priceTokensIn(String input) {
    return 'পঠিওৱা $input, উত্তৰ বিনামূলীয়া';
  }

  @override
  String priceMinute(String price) {
    return 'প্ৰতি মিনিটত $price';
  }

  @override
  String priceCharacters(String price) {
    return '1,000 আখৰত $price';
  }

  @override
  String get priceNote =>
      'ডিচেম্বৰ 2026 ৰ তালিকাভুক্ত দাম, কৰ নধৰাকৈ। আজিৰ দাম আপোনাৰ প্ৰদানকাৰীৰ নিজৰ পৃষ্ঠাত আছে।';

  @override
  String get openaiNoVoice =>
      'OpenAI-এ পঢ়ি শুনোৱা মডেলবোৰ 6 জানুৱাৰী 2027 তাৰিখে বন্ধ কৰিব, সেয়ে CaloLens-এ সেইবোৰ নিদিয়ে।';

  @override
  String cannotDo(String provider) {
    return '$provider সেৱাত এই কামৰ বাবে কোনো মডেল নাই।';
  }

  @override
  String otherModelsOf(String provider) {
    return '$provider সেৱাৰ আন মডেল';
  }

  @override
  String modelCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n টা মডেল',
      one: '$n টা মডেল',
    );
    return '$_temp0';
  }

  @override
  String get otherModelsNote =>
      'আজি আপোনাৰ প্ৰদানকাৰীৰ তালিকাত আছে। CaloLens-ৰ লগত এইবোৰ কোনেও পৰীক্ষা কৰা নাই।';

  @override
  String get loadingModels => 'আজিৰ মডেলবোৰ বিচাৰি আছোঁ';

  @override
  String get listNotLoaded =>
      'আজিৰ তালিকা ল’ড নহ’ল। এইবোৰ এই সংস্কৰণে জনা মডেল।';

  @override
  String get serverNoList => 'এই ছাৰ্ভাৰে নিজৰ মডেলৰ কোনো তালিকা নিদিলে।';

  @override
  String get modelGone => 'প্ৰদানকাৰীৰ তালিকাত এতিয়া আৰু নাই। আন এটা বাছক।';

  @override
  String get modelNameServer => 'আপোনাৰ ছাৰ্ভাৰত থকা নামটোৱেই হুবহু লিখক';

  @override
  String get useIt => 'ব্যৱহাৰ কৰক';

  @override
  String get pickMainModel => 'কোনটো মডেল?';

  @override
  String get speakNotSet =>
      'মুখৰ কথা লিখি দিবলৈ এতিয়াও কাকো বছা হোৱা নাই। কোনে কৰিব বাছক।';

  @override
  String get placePhone => 'এই ফোনত';

  @override
  String get placeProvider => 'প্ৰদানকাৰীলৈ যায়';

  @override
  String get placeYou => 'আপুনি';

  @override
  String get mapTable => 'খাদ্য তালিকা';

  @override
  String get mapMaths => 'হিচাপ';

  @override
  String get mapDiary => 'ডায়েৰী';

  @override
  String get mapPhoto => 'ফটো';

  @override
  String get mapVoice => 'মাত';

  @override
  String get mapWordsIn => 'লিখা';

  @override
  String mapWords(String providers) {
    return 'এখন ছবি। আপুনি ফোনক ফটো, আপোনাৰ মাত বা লিখা দিয়ে। খাদ্য তালিকা, হিচাপ আৰু ডায়েৰী ফোনতে থাকে। ই $providers সেৱাৰ সহায় বিচাৰে আৰু উত্তৰত লিখা পায়।';
  }

  @override
  String get mapWordsOffline =>
      'এখন ছবি। আপুনি ফোনক ফটো, আপোনাৰ মাত বা লিখা দিয়ে। খাদ্য তালিকা, হিচাপ আৰু ডায়েৰী ফোনতে থাকে। ফোনৰ পৰা একো বাহিৰলৈ নাযায়।';

  @override
  String get mapNote =>
      'বাহিৰলৈ যায় ফটো, আপোনাৰ মাত বা লিখা। উভতি আহে নাম, বাছনি আৰু বাক্য। কেলৰিৰ হিচাপ ফোনে কৰে।';

  @override
  String get mapNoteOffline =>
      'এতিয়া ফোনৰ পৰা একো বাহিৰলৈ নাযায়। চাবি থাকিলে তাৰ তলত এটা প্ৰদানকাৰী দেখা গ’লহেঁতেন।';

  @override
  String get howHeadline => 'AI-এ খাদ্য চিনে। ফোনে হিচাপ কৰে।';

  @override
  String get howIntro =>
      'প্লেটত কি আছে চিনাত AI পাকৈত, কিন্তু তাৰ কেলৰি কোৱাত দুৰ্বল। সেয়ে CaloLens-এ তাক নাম আৰু বাছনি সোধে, আৰু সংখ্যাবোৰ এখন খাদ্য তালিকাত চায়।';

  @override
  String get howSteps => 'এসাজ আহাৰ, খোজে খোজে';

  @override
  String jobIs(String what, String who) {
    return '$what: $who';
  }

  @override
  String get how1 => 'আপুনি আহাৰটো দেখুৱায়';

  @override
  String get how1Note => 'ফটো, আপোনাৰ মাত বা দুই-এটা শব্দৰে।';

  @override
  String get how1Photo =>
      'ফোনে ফটোখন সৰু কৰে আৰু ক’ত তোলা হৈছিল সেই তথ্য আঁতৰায়।';

  @override
  String get how1Voice =>
      'ৰেকৰ্ডিং বেছিতে 30 ছেকেণ্ড দীঘল হয় আৰু পঠিওৱাৰ লগে লগে ফোনৰ পৰা মচা হয়।';

  @override
  String get how1Other =>
      'সন্ধান, বাৰক’ড আৰু আপোনাৰ শেহতীয়া খাদ্যৰ বাবে AI একেবাৰে নালাগে।';

  @override
  String get how1Scan =>
      'পেকেটৰ পুষ্টিৰ তালিকা ফোনতে পঢ়া হয়। ছেভ কৰাৰ আগতে আপুনি সংখ্যাবোৰ ফটোৰ লগত মিলাই চায়।';

  @override
  String get how2 => 'খাদ্যবোৰে নাম পায়';

  @override
  String get how2Note => 'AI-এ আহাৰটো চাই কয়, যেনে “দাইল তড়কা, 1 বাটি”।';

  @override
  String get how2More =>
      'ই ফটোখন বা লিখাখিনি, দিনটোৰ কোন সাজ আৰু আপুনি বাছি লোৱা ৰান্ধনশৈলী পায়। উত্তৰত নাম, পৰিমাণ আৰু খাদ্যটো কেনেকৈ ৰন্ধা হৈছিল জনায়।';

  @override
  String get how3 => 'ফোনে সেইবোৰ বিচাৰি উলিয়ায়';

  @override
  String get how3Note => 'এপৰ ভিতৰতে থকা 13,000 তকৈও বেছি খাদ্যৰ তালিকাত।';

  @override
  String get how3More =>
      'বেছিভাগ আমেৰিকাৰ কৃষি বিভাগৰ খাদ্য তথ্যৰ পৰা অহা। ভাৰতীয় ব্যঞ্জনবোৰ আমাৰ নিজৰ ৰেচিপি, একে তথ্যৰ পৰা হিচাপ কৰা আৰু এতিয়াও ওজন কৰি পৰীক্ষা কৰা হোৱা নাই।';

  @override
  String get how3Names =>
      'কেইবাটাও ভাৰতীয় ভাষাৰ নামেৰেও ব্যঞ্জন বিচাৰি পোৱা যায়, ইণ্টাৰনেট সংযোগ নোহোৱাকৈও।';

  @override
  String get how3Missing =>
      'কোনো খাদ্য তালিকাত নাথাকিলে আপুনি AI-ক তাৰ অনুমান কৰিবলৈ ক’ব পাৰে। এনে সংখ্যা সদায় AI-ৰ অনুমান বুলি চিহ্নিত থাকে।';

  @override
  String get how4 => 'আটাইতকৈ মিলা খাদ্যটো বছা হয়';

  @override
  String get how4Note =>
      'এইটো দাইল তড়কা নে দাইল মাখনী? এবাটি নে দুবাটি? AI-এ বাছে।';

  @override
  String get how4More =>
      'ই কেৱল তালিকাৰ খাদ্য, পৰিমাণ আৰু তেলৰ চাৰিটা স্তৰৰ মাজৰ পৰাহে বাছিব পাৰে। প্ৰতিটো বাছনিৰ লগত ই কিমান নিশ্চিত সেয়াও কয়।';

  @override
  String get how4Judge =>
      'বাছনিৰ বাবে তৈয়াৰী মডেলে প্ৰকৃত সম্ভাৱনা জনায়। আন যিকোনো মডেলে নিজে কিমান নিশ্চিত সেয়া কেৱল অনুমান কৰে, সেয়ে তেতিয়া এপে আপোনাক বেছি সঘনাই সোধে।';

  @override
  String get how5 => 'বাকীখিনিৰ উত্তৰ আপুনি দিয়ে';

  @override
  String get how5Note => 'যি নিশ্চিত নহয়, সেয়া এটা চুটি প্ৰশ্ন হয়।';

  @override
  String get how5More =>
      'ছেভ কৰাৰ আগতে আপুনি প্ৰতিটো খাদ্য আৰু প্ৰতিটো পৰিমাণ সলনি কৰিব পাৰে। আপুনি ছেভ নকৰালৈকে একো ছেভ নহয়।';

  @override
  String get how6 => 'ফোনে হিচাপ কৰে';

  @override
  String get how6Note => '100 g খাদ্যত যিমান থাকে, তাক ওজনেৰে পূৰণ কৰা হয়।';

  @override
  String get how6Hidden =>
      'আপুনি সংখ্যা লুকুৱাই ৰাখিছে, সেয়ে ইয়াত কোনো উদাহৰণ দেখুওৱা হোৱা নাই।';

  @override
  String how6Sum(String portion, String food, String per100, String kcal) {
    return '$food, $portion: 100 g-ত $per100 kcal থাকিলে মুঠ $kcal kcal হয়।';
  }

  @override
  String get how6Oil =>
      'তেল আৰু ঘিউৱে আটাইতকৈ বেছি পাৰ্থক্য আনে, আৰু সেইবোৰ চকুৰে ধৰা আটাইতকৈ টান। একেখিনি দাইল, তেলৰ পৰিমাণ অনুসৰি:';

  @override
  String get how7 => 'ডায়েৰীয়ে ৰাখি থয়';

  @override
  String get how7Note => 'এনক্ৰিপ্ট কৰি, আৰু কেৱল এই ফোনত।';

  @override
  String get how7More =>
      'কোনো একাউণ্ট নাই আৰু আন ক’তো কোনো কপি নাই। বেকআপ হ’ল আপুনি বনোৱা এটা ফাইল।';

  @override
  String get how8 => 'আপুনি এটা সাৰাংশ পায়';

  @override
  String get how8Note =>
      'আপোনাৰ ভাষাত কেইটামান বাক্য, আৰু সেইবোৰ পঢ়ি শুনাবলৈ এটা মাত।';

  @override
  String get how8More =>
      'ই কেৱল আপুনি নিশ্চিত কৰা সংখ্যাবোৰহে পায়। ইয়াৰ লিখাত বেলেগ সংখ্যা বা বেলেগ ভাষা থাকিলে এপে তাক পেলাই দিয়ে আৰু নিজে এটা সাধাৰণ বাক্য লিখে।';

  @override
  String get howLeaves => 'ফোনৰ পৰা কি বাহিৰলৈ যায়';

  @override
  String get leavesPhoto => 'আহাৰৰ ফটো';

  @override
  String get leavesVoice => 'আপোনাৰ মাত';

  @override
  String get leavesWords => 'আপোনাৰ লিখা';

  @override
  String get leavesNumbers => 'সাৰাংশৰ বাবে আহাৰৰ সংখ্যা আৰু আপোনাৰ লক্ষ্য';

  @override
  String get leavesNobody => 'ইয়াতে থাকে';

  @override
  String get howLimits => 'ই কি নোৱাৰে';

  @override
  String get howLimit1 =>
      'ফটোত তেল, চেনি বা তলত কি আছে দেখা নাযায়। সেইবাবেই এপে সোধে।';

  @override
  String get howLimit2 =>
      'ঘৰত ৰন্ধা ব্যঞ্জন তালিকাৰ ব্যঞ্জনৰ লগত কেতিয়াও হুবহু একে নহয়। খাদ্যটো এবাৰ ওজন কৰি নিজৰ খাদ্য হিচাপে ছেভ কৰিলে হিচাপ বেছি ওচৰ চাপিব।';

  @override
  String get howLimit3 =>
      'AI-এ খাদ্যৰ ভুল নাম দিও নিশ্চিত যেন দেখুৱাব পাৰে। ছেভ কৰাৰ আগতে নামবোৰ চাওক।';

  @override
  String sureWords(int share) {
    return '$share শতাংশলৈকে নিশ্চিত হ’লে এপে আপোনাক সোধে। তাতকৈ বেছি হ’লে ই নিজেই বাছে, আৰু আপুনি তাৰ পিছতো সলনি কৰিব পাৰে।';
  }

  @override
  String sureBelow(int share) {
    return '$share%-তকৈ কম নিশ্চিত: আপোনাক সোধা হয়';
  }

  @override
  String sureAbove(int share) {
    return '$share% বা তাতকৈ বেছি: আপোনাৰ হৈ বছা হয়';
  }

  @override
  String get priceNoteTokens =>
      '“পঠিওৱা” আৰু “উত্তৰ” দামবোৰ দহ লাখ টোকেনৰ বাবে। টোকেন হ’ল শব্দ বা ফটোৰ সৰু সৰু টুকুৰা।';

  @override
  String get appLanguage => 'এপৰ ভাষা';

  @override
  String get languageAuto => 'ফোনৰ ভাষাটোৱেই';

  @override
  String get languageBeta => 'বিটা';

  @override
  String get languageChanges =>
      'আপোনাৰ বাছনিয়ে এপৰ লিখা, আমাৰ ভাৰতীয় ব্যঞ্জনৰ নাম আৰু আহাৰৰ সাৰাংশ সলনি কৰে। আন খাদ্যবোৰ ইংৰাজীতে থাকে।';

  @override
  String languageSummaryStays(String language) {
    return 'সাৰাংশ $language ভাষাতে থাকিব। এই ভাষাত সাৰাংশ এতিয়াও পোৱা নাযায়।';
  }

  @override
  String get languageByAi =>
      'এই অনুবাদবোৰ AI-এ লিখিছে, আৰু এতিয়ালৈকে কোনো মাতৃভাষীয়ে পৰীক্ষা কৰা নাই। বিটা বুলি চিহ্নিতবোৰত সম্ভৱতঃ বেছি ভুল আছে।';

  @override
  String get languageReport => 'ভুল জনাওক';

  @override
  String dishName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'roti': 'ৰুটি (চাপাতি)',
      'ghee_roti': 'ঘিউ দিয়া ৰুটি',
      'paratha': 'সাদা পৰঠা',
      'aloo_paratha': 'আলু পৰঠা',
      'naan': 'নান',
      'poori': 'পুৰি',
      'jeera_rice': 'জীৰা ভাত',
      'veg_pulao': 'ভেজ পোলাও',
      'chicken_biryani': 'চিকেন বিৰিয়ানি',
      'veg_biryani': 'ভেজ বিৰিয়ানি',
      'khichdi': 'মগু দাইলৰ খিচিৰি',
      'dal_tadka': 'দাইল তড়কা',
      'dal_makhani': 'দাইল মাখনী',
      'rajma': 'ৰাজমা মছলা',
      'chole': 'ছোলে (চানা মছলা)',
      'kadhi': 'কঢ়ী',
      'palak_paneer': 'পালক পনীৰ',
      'paneer_butter_masala': 'পনীৰ বাটাৰ মছলা',
      'matar_paneer': 'মটৰ পনীৰ',
      'aloo_gobi': 'আলু-ফুলকবিৰ ভাজি',
      'aloo_sabzi': 'আলুৰ তৰকাৰী',
      'bhindi_masala': 'ভেণ্ডি মছলা',
      'baingan_bharta': 'বেঙেনা পিটিকা',
      'chicken_curry': 'চিকেন কাৰী',
      'butter_chicken': 'বাটাৰ চিকেন',
      'tandoori_chicken': 'তন্দুৰী চিকেন',
      'mutton_curry': 'মাটন কাৰী',
      'raita': 'তিয়ঁহৰ ৰায়তা',
      'chicken_65': 'চিকেন 65',
      'poha': 'পোহা (চিৰাভজা)',
      'samosa': 'চিঙৰা',
      'pakora': 'পিয়াঁজৰ পকৰি',
      'parippu_vada': 'দাইলৰ বৰা (পৰিপ্পু বড়া)',
      'dhokla': 'ধোকলা',
      'besan_chilla': 'বেচনৰ চিলা',
      'pav_bhaji': 'পাও ভাজি (কেৱল ভাজি)',
      'masala_omelette': 'মছলা অমলেট',
      'gulab_jamun': 'গোলাপ জামুন',
      'kheer': 'চাউলৰ পায়স',
      'gajar_halwa': 'গাজৰৰ হালোৱা',
      'sooji_halwa': 'সুজিৰ হালোৱা',
      'besan_ladoo': 'বেচনৰ লাড়ু',
      'masala_chai_sugar': 'চেনি দিয়া গাখীৰ চাহ',
      'masala_chai_plain': 'চেনি নিদিয়া গাখীৰ চাহ',
      'sweet_lassi': 'মিঠা লাচ্ছি',
      'buttermilk': 'নিমখীয়া ঘোল (ছাছ)',
      'idli': 'ইডলি',
      'dosa': 'সাদা দোছা',
      'masala_dosa': 'মছলা দোছা',
      'uttapam': 'পিয়াঁজৰ উত্তপম',
      'medu_vada': 'মেদু বড়া',
      'upma': 'সুজিৰ উপমা',
      'ven_pongal': 'ভেন পোংগল',
      'sambar': 'সাম্বাৰ',
      'rasam': 'ৰসম',
      'coconut_chutney': 'নাৰিকলৰ চাটনি',
      'lemon_rice': 'নেমু ভাত',
      'curd_rice': 'দৈ ভাত',
      'puttu': 'পুট্টু',
      'kadala_curry': 'কডলা কাৰী (ক’লা বুট)',
      'appam': 'আপ্পম',
      'idiyappam': 'ইডিয়াপ্পম',
      'vegetable_stew': 'কেৰালাৰ ভেজ ষ্টু',
      'avial': 'আভিয়ল',
      'cabbage_thoran': 'বন্ধাকবিৰ থোৰন',
      'beans_thoran': 'বীনৰ থোৰন',
      'kerala_parotta': 'কেৰালা পৰোটা',
      'kerala_fish_curry': 'কেৰালাৰ মাছৰ কাৰী',
      'fish_fry': 'মাছ ভজা',
      'beef_ularthiyathu': 'কেৰালাৰ বীফ ফ্ৰাই',
      'egg_curry': 'কণীৰ কাৰী',
      'pazham_pori': 'পঝম পৰি (কলৰ পকৰি)',
      'banana_chips': 'কেৰালাৰ কল চিপচ',
      'semiya_payasam': 'ছেমাইৰ পায়স',
      'filter_coffee_sugar': 'চেনি দিয়া ফিল্টাৰ কফি',
      'filter_coffee_plain': 'চেনি নিদিয়া ফিল্টাৰ কফি',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get changeAmount => 'পৰিমাণ সলনি কৰক';

  @override
  String get activityWalks => 'অলপ খোজকঢ়া বা পাতল খেলা-ধূলা';

  @override
  String get activityFeet =>
      'বহুত সময় থিয় হৈ বা খোজ কাঢ়ি থাকোঁ, নাইবা বেছিভাগ দিনে খেলা-ধূলা কৰোঁ';

  @override
  String get activityJob => 'শাৰীৰিক পৰিশ্ৰমৰ কাম বা কঠোৰ খেলা-ধূলা';

  @override
  String get activityHardest =>
      'শাৰীৰিক পৰিশ্ৰমৰ কাম আৰু কঠোৰ খেলা-ধূলা, দুয়োটা';

  @override
  String get activityNote => 'ৱেট ট্ৰেইনিং বাদ দি। সেইটো ইয়াৰ পিছৰ প্ৰশ্ন।';

  @override
  String get weightTraining => 'ৱেট ট্ৰেইনিং';

  @override
  String get trainingAge => 'কিমান দিনৰ পৰা ট্ৰেইনিং কৰি আছোঁ';

  @override
  String get trainingUnder2 => '2 বছৰতকৈ কম';

  @override
  String get training2to5 => '2 ৰ পৰা 5 বছৰ';

  @override
  String get trainingOver5 => '5 বছৰতকৈ বেছি';

  @override
  String get aimLoseFat => 'চৰ্বি কমাম';

  @override
  String get aimBoth => 'দুয়োটা';

  @override
  String get aimMuscle => 'পেশী বঢ়াম';

  @override
  String get aimBothNote =>
      'ওজন একেই, কিন্তু চৰ্বি কম আৰু পেশী বেছি। নতুনকৈ আৰম্ভ কৰা আৰু শৰীৰত চৰ্বি বেছি থকা লোকৰ বাবে এইটোৱে আটাইতকৈ ভাল কাম দিয়ে।';

  @override
  String get paceGentle => 'লাহে লাহে';

  @override
  String get paceSteady => 'মধ্যম';

  @override
  String get paceFast => 'খৰকৈ';

  @override
  String loseAbout(String weight, String percent) {
    return 'সপ্তাহত প্ৰায় $weight কমিব, আপুনি সম্ভৱতঃ যিমান শক্তি খৰচ কৰে তাতকৈ $percent% কম খাই।';
  }

  @override
  String gainAbout(String weight, String percent) {
    return 'সপ্তাহত প্ৰায় $weight বাঢ়িব, আপুনি সম্ভৱতঃ যিমান শক্তি খৰচ কৰে তাতকৈ $percent% বেছি খাই।';
  }

  @override
  String get gainFastNote =>
      'এটা সৰু গৱেষণাই ইংগিত দিয়ে যে খৰকৈ ওজন বঢ়ালে ঘাইকৈ চৰ্বিহে বাঢ়ে। বহুতৰ বাবে লাহে লাহে বঢ়োৱাই যথেষ্ট।';

  @override
  String get bodyFat => 'শৰীৰৰ চৰ্বি';

  @override
  String bodyFatEstimated(String percent) {
    return 'প্ৰায় $percent%, অনুমান';
  }

  @override
  String bodyFatTape(String percent) {
    return 'প্ৰায় $percent%, ফিটাৰে জুখি';
  }

  @override
  String bodyFatOwn(String percent) {
    return '$percent%, আপুনি দিয়া সংখ্যা';
  }

  @override
  String bodyFatDrawn(String percent) {
    return 'প্ৰায় $percent%, অঁকা ছবিৰ পৰা';
  }

  @override
  String get fromEstimate => 'অনুমান';

  @override
  String get fromTape => 'ফিটাৰ জোখ';

  @override
  String get fromDrawing => 'অঁকা ছবি';

  @override
  String get bodyFatWhy =>
      'প্ৰ’টিনৰ হিচাপ কৰিবলৈ লক্ষ্যই আপোনাৰ চৰ্বি বাদ দিয়া ওজন লয়।';

  @override
  String get bodyFatEstimateNote =>
      'আপোনাৰ উচ্চতা, ওজন, বয়স আৰু লিংগৰ পৰা হিচাপ কৰা। সূত্ৰটো ইউৰোপৰ মানুহক লৈ তৈয়াৰ কৰা, সেয়ে ভাৰতীয়ৰ ক্ষেত্ৰত ফল প্ৰায়ে আচলতকৈ কম ওলায়। ফিটাৰে জোখাটো বেছি ভাল।';

  @override
  String get tapeHelp =>
      'ডিঙি: কণ্ঠমণিৰ (ডিঙিৰ সন্মুখৰ ওখ অংশ) ঠিক তলত। কঁকাল: পুৰুষৰ ঠিক নাভিৰ ঠাইত, মহিলাৰ আটাইতকৈ সৰু ঠাইত। হিপ: আটাইতকৈ বহল ঠাইত। ফিটাডাল সমানকৈ গাত লগাই ৰাখক, কিন্তু টানকৈ নাবান্ধিব।';

  @override
  String get tapeWrong =>
      'এই সংখ্যাবোৰ ইটোৱে সিটোৰ লগত মিলা নাই। অনুগ্ৰহ কৰি আকৌ এবাৰ জোখক।';

  @override
  String get bodyFatOwnNote =>
      'স্কেন বা ওজন জোখা মেচিনৰ পৰা পোৱা। ঘৰৰ মেচিনত ফল কেইবা শতাংশ পইণ্টো কম-বেছি হ’ব পাৰে।';

  @override
  String get drawingNote =>
      'যিখন আপোনাৰ লগত আটাইতকৈ বেছি মিলে, সেইখন বাছক। এয়া কেৱল মোটামুটি আন্দাজ।';

  @override
  String bodyDrawing(String percent) {
    return 'প্ৰায় $percent% চৰ্বি থকা শৰীৰৰ ৰেখাচিত্ৰ';
  }

  @override
  String useBodyFat(String percent) {
    return '$percent% ব্যৱহাৰ কৰক';
  }

  @override
  String get waist => 'কঁকাল';

  @override
  String get neck => 'ডিঙি';

  @override
  String get hips => 'হিপ';

  @override
  String get unitPercent => 'শতাংশ';

  @override
  String get editMacros => 'প্ৰ’টিন, শৰ্কৰা, চৰ্বি';

  @override
  String macroPart(String percent, String grams, String unit) {
    return 'শক্তিৰ $percent%\nপ্ৰতি $unit ওজনত $grams g';
  }

  @override
  String macroPartShort(String percent) {
    return 'শক্তিৰ $percent%';
  }

  @override
  String energyStays(String kcal) {
    return 'দিনটোৰ মুঠ $kcal kcal হৈয়েই থাকে। এটাৰ পৰিমাণ সলনি কৰিলে আন এটা কমে বা বাঢ়ে।';
  }

  @override
  String get backToSuggested => 'পৰামৰ্শ দিয়া মানলৈ উভতক';

  @override
  String get noteProteinLow =>
      'বেছিভাগ প্ৰাপ্তবয়স্কক যিমান প্ৰ’টিন লাগে, এয়া তাতকৈ কম।';

  @override
  String get noteProteinHigh =>
      'বেছিভাগ মানুহৰ বাবে ইয়াতকৈ বেছি প্ৰ’টিনে একো অতিৰিক্ত লাভ নিদিয়ে।';

  @override
  String get noteFatLow =>
      'শক্তিৰ 20%-তকৈ কম চৰ্বিৰ পৰা আহিলে শৰীৰত অত্যাৱশ্যকীয় চৰ্বি আৰু ভিটামিনৰ অভাৱ হ’ব পাৰে।';

  @override
  String get noteFatHigh =>
      'ইমান চৰ্বি খালে শৰ্কৰাৰ বাবে ঠাই কমি যায়, অথচ ট্ৰেইনিং আৰু দৈনন্দিন জীৱন শৰ্কৰাৰ শক্তিৰেই চলে।';

  @override
  String get goalTapMacro => 'কোনো পৰিমাণ সলনি কৰিবলৈ তাত টিপক।';

  @override
  String get goalLifterProtein =>
      'প্ৰ’টিন বেছি, কাৰণ আপুনি ৱেট ট্ৰেইনিং কৰে। কোনো পৰিমাণ সলনি কৰিবলৈ তাত টিপক।';

  @override
  String get goalOwnMacros =>
      'এই পৰিমাণবোৰ আপুনি সলনি কৰিছে। আকৌ সলনি কৰিবলৈ যিকোনো এটাত টিপক।';

  @override
  String get goalAskDoctor =>
      'কিডনীৰ ৰোগ বা ডায়েবেটিছ থাকিলে, বেছি প্ৰ’টিন খোৱাৰ বা শৰ্কৰাৰ পৰিমাণ সলনি কৰাৰ আগতে চিকিৎসকক সোধক।';

  @override
  String get warnLean =>
      'আপোনাৰ শৰীৰত চৰ্বি ইতিমধ্যে কম। আৰু কমালে পেশী কমি যাব পাৰে আৰু স্বাস্থ্যৰ ক্ষতি হ’ব পাৰে।';

  @override
  String get moreCarbs => 'ট্ৰেইনিঙৰ দিনত বেছি শৰ্কৰা';

  @override
  String moreCarbsNote(String training, String rest) {
    return 'ট্ৰেইনিঙৰ দিনত $training kcal, আন দিনত $rest kcal';
  }

  @override
  String get trainingDaysName => 'ট্ৰেইনিঙৰ দিন';

  @override
  String get unitAWeek => 'সপ্তাহত';

  @override
  String get workout => 'ৱৰ্কআউট';

  @override
  String workoutGoOn(String name) {
    return 'আগবাঢ়ক: $name';
  }

  @override
  String workoutToday(String name) {
    return 'আজি: $name';
  }

  @override
  String setsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n টা ছেট',
      one: '$n টা ছেট',
    );
    return '$_temp0';
  }

  @override
  String minutesShort(String n) {
    return '$n মিনিট';
  }

  @override
  String get workoutRunning => 'চলি আছে';

  @override
  String get startWorkout => 'আৰম্ভ কৰক';

  @override
  String get continueWorkout => 'আগবাঢ়ক';

  @override
  String get finishWorkout => 'ৱৰ্কআউট শেষ কৰক';

  @override
  String get repeatLast => 'যোৱাবাৰৰটোকে আকৌ কৰক';

  @override
  String get emptyWorkout => 'খালী ৱৰ্কআউট';

  @override
  String get emptyWorkoutNote => 'কৰি থাকোঁতেই ব্যায়াম বাছক';

  @override
  String get nextWorkout => 'আপোনাৰ পৰিকল্পনাত ইয়াৰ পিছত';

  @override
  String get otherWorkouts => 'নাইবা আন এটা';

  @override
  String get plans => 'পৰিকল্পনা';

  @override
  String get plansNote =>
      'এটা পৰিকল্পনা মানি চলিবলৈ তাত টিপক। প্ৰতিটোকে আপুনি সলনি কৰিব পাৰে।';

  @override
  String get planFullBody => 'গোটেই শৰীৰ';

  @override
  String get planFullBodyNote =>
      'সপ্তাহত 3 দিন, জিমত। নতুনকৈ আৰম্ভ কৰাসকলৰ বাবে ভাল।';

  @override
  String get planUpperLower => 'শৰীৰৰ ওপৰ আৰু তলৰ ভাগ';

  @override
  String get planUpperLowerNote =>
      'সপ্তাহত 4 দিন, জিমত। কেইমাহমান ট্ৰেইনিং কৰাসকলৰ বাবে।';

  @override
  String get planPushPull => 'পুশ্ব, পুল, ভৰি';

  @override
  String get planPushPullNote =>
      'সপ্তাহত 6 দিন, জিমত। অভিজ্ঞতা আৰু সময় থকাসকলৰ বাবে।';

  @override
  String get planHome => 'ঘৰত';

  @override
  String get planHomeNote =>
      'সপ্তাহত 3 দিন, নিজৰ শৰীৰৰ ওজন, এটা বেকপেক আৰু এখন চকীৰে।';

  @override
  String get ownPlan => 'মোৰ নিজৰ পৰিকল্পনা';

  @override
  String get ownPlanNote => 'প্ৰতিটো ব্যায়াম নিজে বাছক';

  @override
  String get sessionUpper => 'শৰীৰৰ ওপৰৰ ভাগ';

  @override
  String get sessionLower => 'শৰীৰৰ তলৰ ভাগ';

  @override
  String get sessionPush => 'পুশ্ব';

  @override
  String get sessionPull => 'পুল';

  @override
  String get sessionLegs => 'ভৰি';

  @override
  String planFollowed(String name) {
    return 'আপুনি এতিয়া মানি চলিছে: $name';
  }

  @override
  String get planStopped => 'আপুনি এতিয়া কোনো পৰিকল্পনা মানি চলা নাই';

  @override
  String get planDeleted => 'পৰিকল্পনা মচা হ’ল';

  @override
  String get deletePlan => 'পৰিকল্পনা মচক';

  @override
  String get copyPlan => 'পৰিকল্পনা কপি কৰক';

  @override
  String copyName(String name) {
    return '$name (কপি)';
  }

  @override
  String editPlan(String name) {
    return '$name সলনি কৰক';
  }

  @override
  String get planName => 'নাম';

  @override
  String get workoutName => 'নাম';

  @override
  String get addWorkout => 'ৱৰ্কআউট যোগ কৰক';

  @override
  String get removeWorkout => 'এই ৱৰ্কআউট আঁতৰাওক';

  @override
  String get workoutRemoved => 'ৱৰ্কআউট আঁতৰোৱা হ’ল';

  @override
  String get addExercise => 'ব্যায়াম যোগ কৰক';

  @override
  String get exercises => 'ব্যায়াম';

  @override
  String get searchExercise => 'ব্যায়াম বিচাৰক';

  @override
  String get noEquipment => 'সঁজুলি নালাগে';

  @override
  String ownExercise(String name) {
    return '“$name” যোগ কৰক';
  }

  @override
  String get ownExerciseNote => 'আপোনাৰ নিজৰ ব্যায়াম হিচাপে';

  @override
  String get ownExerciseMuscle => 'এইটো কোন পেশীৰ বাবে?';

  @override
  String get ownExerciseKind => 'আপুনি কি লিখি থ’ব?';

  @override
  String get kindLoad => 'ওজন';

  @override
  String get kindBody => 'কিমানবাৰ';

  @override
  String get kindHold => 'ছেকেণ্ড';

  @override
  String get kindCardio => 'মিনিট';

  @override
  String get muscleChest => 'বুকু';

  @override
  String get muscleBack => 'পিঠি';

  @override
  String get muscleShoulders => 'কান্ধ';

  @override
  String get muscleBiceps => 'বাইচেপছ';

  @override
  String get muscleTriceps => 'ট্ৰাইচেপছ';

  @override
  String get muscleQuads => 'উৰুৰ সন্মুখফাল';

  @override
  String get muscleHamstrings => 'উৰুৰ পিছফাল';

  @override
  String get muscleGlutes => 'নিতম্ব';

  @override
  String get muscleCalves => 'কলাফুল';

  @override
  String get muscleCore => 'পেট আৰু কঁকাল';

  @override
  String get muscleCardio => 'কাৰ্ডিঅ’';

  @override
  String muscleAlso(String main, String others) {
    return '$main, লগত সহায় কৰে $others';
  }

  @override
  String repsShort(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n বাৰ',
      one: '$n বাৰ',
    );
    return '$_temp0';
  }

  @override
  String secondsShort(String n) {
    return '$n ছেকেণ্ড';
  }

  @override
  String extraWeightShort(String weight) {
    return '+$weight';
  }

  @override
  String get extraWeight => 'অতিৰিক্ত ওজন';

  @override
  String setNumber(String n) {
    return 'ছেট $n';
  }

  @override
  String rangeReps(String low, String high) {
    return '$low ৰ পৰা $high বাৰ';
  }

  @override
  String rangeSeconds(String low, String high) {
    return '$low ৰ পৰা $high ছেকেণ্ড';
  }

  @override
  String rangeMinutes(String low, String high) {
    return '$low ৰ পৰা $high মিনিট';
  }

  @override
  String get heavierNote =>
      'যোৱাবাৰ আপুনি প্ৰতিটো ছেটত যিমানবাৰ কৰিব লাগিছিল, সিমানবাৰেই কৰিছিল। আজি ওজন অলপ বেছি।';

  @override
  String get addSet => 'ছেট যোগ কৰক';

  @override
  String get deleteSet => 'এই ছেট মচক';

  @override
  String get setDeleted => 'ছেট মচা হ’ল';

  @override
  String exerciseRemoved(String name) {
    return '$name আঁতৰোৱা হ’ল';
  }

  @override
  String removeExercise(String name) {
    return '$name আঁতৰাওক';
  }

  @override
  String setDone(String n, String name, String amount) {
    return '$name, ছেট $n, $amount';
  }

  @override
  String changeSet(String n, String name) {
    return '$name, ছেট $n সলনি কৰক';
  }

  @override
  String workoutSaved(String sets) {
    return 'ৱৰ্কআউট ছেভ হ’ল: $sets';
  }

  @override
  String get workoutNothing => 'কোনো ছেট কৰা নহ’ল, সেয়ে একো ছেভ হোৱা নাই';

  @override
  String get workoutDeleted => 'ৱৰ্কআউট মচা হ’ল';

  @override
  String get deleteWorkout => 'ৱৰ্কআউট মচক';

  @override
  String get workoutNotInGoal =>
      'ট্ৰেইনিঙত খৰচ হোৱা শক্তি আপুনি খাব পৰা খাদ্যৰ পৰিমাণত যোগ কৰা নহয়। আপোনাৰ দৈনিক লক্ষ্যত ট্ৰেইনিঙৰ দিনৰ বাবে এটা ঠাই আছে।';

  @override
  String get workoutCare =>
      'ক’ৰবাত বিষালে ব্যায়াম বন্ধ কৰক। কোনো ৰোগ বা আঘাত থাকিলে, বা গৰ্ভাৱস্থাত, আৰম্ভ কৰাৰ আগতে চিকিৎসকক সোধক।';

  @override
  String get workoutNoExercises => 'প্ৰথম ব্যায়ামটো যোগ কৰক';

  @override
  String get sets => 'ছেট';

  @override
  String get least => 'সৰ্বনিম্ন';

  @override
  String get most => 'সৰ্বোচ্চ';

  @override
  String get workoutFailed => 'আপোনাৰ ৱৰ্কআউটবোৰ ল’ড নহ’ল।';

  @override
  String get workoutGone => 'এই ৱৰ্কআউটটো এতিয়া আৰু নাই।';

  @override
  String get trainingTitle => 'ট্ৰেইনিং';

  @override
  String trainingCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n টা ৱৰ্কআউট',
      one: '$n টা ৱৰ্কআউট',
    );
    return '$_temp0';
  }

  @override
  String get setsPerWeek => 'সপ্তাহত প্ৰতিটো পেশীৰ ছেট';

  @override
  String setsRangeNote(String low, String high) {
    return 'ৰেখা দুডালে $low ৰ পৰা $high ছেট বুজায়, যিটো আপোনাৰ বাবে ভাল পৰিমাণ। যি পেশীয়ে কেৱল সহায় কৰে, তাৰ ছেট আধা বুলি ধৰা হয়।';
  }

  @override
  String muscleSets(String muscle, String sets) {
    return '$muscle: সপ্তাহত $sets ছেট';
  }

  @override
  String get progress => 'অগ্ৰগতি';

  @override
  String progressLoad(String unit) {
    return 'একেবাৰতে আটাইতকৈ বেছি যিমান ওজন দাঙিব পাৰিব তাৰ অনুমান, $unit হিচাপত';
  }

  @override
  String get progressReps => 'এটা ছেটত আটাইতকৈ বেছি কিমানবাৰ';

  @override
  String get progressSeconds => 'আটাইতকৈ দীঘল ছেট, ছেকেণ্ডত';

  @override
  String get progressMinutes => 'আটাইতকৈ দীঘল ছেচন, মিনিটত';

  @override
  String get progressSoon =>
      'এই ব্যায়াম থকা দ্বিতীয় ৱৰ্কআউটৰ পিছত ৰেখাডাল আৰম্ভ হয়।';

  @override
  String get chooseExercise => 'ব্যায়াম';

  @override
  String progressWords(String n, String low, String high) {
    return '$n টা ৱৰ্কআউট, $low ৰ পৰা $high';
  }

  @override
  String get weightMissing => 'ওজন দিয়ক';

  @override
  String get checkIn => 'অগ্ৰগতি পৰীক্ষা';

  @override
  String checkInFrom(String day) {
    return 'আপোনাৰ পিছৰ অগ্ৰগতি পৰীক্ষাৰ দিন: $day।';
  }

  @override
  String checkInNeeds(String days, String first, String second) {
    return 'আপোনাৰ লক্ষ্যই কাম দিছে নে নাই, CaloLens-এ প্ৰতি দুসপ্তাহত চাব পাৰে। তাৰ বাবে যোৱা 14 দিনৰ ভিতৰত 10 দিনৰ আহাৰ (এতিয়া $days) আৰু প্ৰতি সপ্তাহত 4 দিনৰ ৰাতিপুৱাৰ ওজন (এতিয়া $first আৰু $second) লাগে।';
  }

  @override
  String get checkInKeep => 'এনেদৰেই আগবাঢ়ক';

  @override
  String get checkInLess => 'অলপ কম খাওক';

  @override
  String get checkInMore => 'অলপ বেছি খাওক';

  @override
  String get checkInMove => 'অলপ বেছি লৰচৰ কৰক';

  @override
  String get checkInMeet => 'প্ৰথমে লক্ষ্য পূৰণ কৰক';

  @override
  String get checkInNumbers => 'আপোনাৰ যোৱা দুসপ্তাহ';

  @override
  String checkInDown(String weight) {
    return 'এসপ্তাহত আপোনাৰ গড় ওজন $weight কমিল।';
  }

  @override
  String checkInUp(String weight) {
    return 'এসপ্তাহত আপোনাৰ গড় ওজন $weight বাঢ়িল।';
  }

  @override
  String get checkInSame => 'আপোনাৰ গড় ওজন একেই আছে।';

  @override
  String checkInWaist(String length) {
    return 'আপোনাৰ কঁকালৰ জোখ $length কমিছে।';
  }

  @override
  String get checkInWhyKeep =>
      'এয়া আপোনাৰ লক্ষ্যৰ লগত মিলে, সেয়ে একো সলনি কৰাৰ প্ৰয়োজন নাই।';

  @override
  String get checkInWhyStuck =>
      'আপুনি লক্ষ্য পূৰণ কৰিছে, কিন্তু তাৰ পৰা ওজন প্ৰায় কমা নাই। প্ৰ’টিন একেই থাকিব, শৰ্কৰা আৰু চৰ্বি অলপ কমিব।';

  @override
  String get checkInWhyGain =>
      'পেশী যিমান খৰকৈ বাঢ়িব পাৰে, এয়া তাতকৈ খৰ। প্ৰ’টিন একেই থাকিব, শৰ্কৰা আৰু চৰ্বি অলপ কমিব।';

  @override
  String get checkInWhyKeepLess =>
      'আপুনি ওজন প্ৰায় একেই ৰাখিব বিচাৰে। প্ৰ’টিন একেই থাকিব, শৰ্কৰা আৰু চৰ্বি অলপ কমিব।';

  @override
  String get checkInWhyFast =>
      'এয়া ইমান খৰ যে পেশীও কমি যাব পাৰে। অলপ বেছি খালে পেশী ধৰি ৰখাত সহায় হয়।';

  @override
  String get checkInWhySlow =>
      'পেশী ভালকৈ বঢ়াবলৈ এয়া বৰ লেহেমীয়া। অলপ বেছি খালে সহায় হয়।';

  @override
  String get checkInWhyMove =>
      'আপোনাৰ লক্ষ্য ইতিমধ্যে আটাইতকৈ কম নিৰাপদ পৰিমাণত আছে। দিনে প্ৰায় 2,000 খোজ বেছি কাঢ়ি চাওক, নাইবা সপ্তাহত দুবাৰ 30 মিনিটকৈ আৰামত খোজ কাঢ়ক।';

  @override
  String checkInWhyMeet(String eaten, String goal) {
    return 'আপুনি দিনে $eaten kcal খাইছে, আৰু আপোনাৰ লক্ষ্য $goal। লক্ষ্য সলনি কৰাৰ আগতে দুসপ্তাহ তাৰ আৰু ওচৰ চাপিবলৈ চেষ্টা কৰক।';
  }

  @override
  String get checkInAverage => 'গড় ওজন';

  @override
  String checkInWeights(String before, String after) {
    return 'আগতে $before, পিছত $after';
  }

  @override
  String get checkInEaten => 'আপুনি দিনে খাইছে';

  @override
  String get checkInUses => 'আপোনাৰ শৰীৰে দিনে খৰচ কৰে, প্ৰায়';

  @override
  String checkInSet(String kcal) {
    return 'লক্ষ্য $kcal kcal কৰক';
  }

  @override
  String get checkInStay => 'মোৰ লক্ষ্য একেই ৰাখক';

  @override
  String get checkInNote =>
      'আপুনি টুকি থোৱা তথ্যৰ পৰা এই ফোনতে হিচাপ কৰা। এয়া অনুমান, চিকিৎসাৰ পৰামৰ্শ নহয়।';

  @override
  String get waistAdd => 'আপোনাৰ কঁকালৰ জোখ যোগ কৰক';

  @override
  String get waistNote =>
      'পুৰুষৰ ঠিক নাভিৰ ঠাইত, মহিলাৰ আটাইতকৈ সৰু ঠাইত। ৰাতিপুৱা, মাহত এবাৰ বা দুবাৰ।';

  @override
  String waistSaved(String length) {
    return 'কঁকালৰ জোখ ছেভ হ’ল: $length';
  }

  @override
  String waistOn(String length, String day) {
    return '$length, $day';
  }

  @override
  String learnedKcal(String kcal) {
    return 'ইয়াত দিনে $kcal kcal ধৰা আছে, যিটো আপোনাৰ অগ্ৰগতি পৰীক্ষাৰ পৰা জনা গৈছে।';
  }

  @override
  String get guides => 'গাইড';

  @override
  String get guide => 'গাইড';

  @override
  String get guidesIntro =>
      'খোৱা-বোৱা আৰু ট্ৰেইনিঙৰ বিষয়ে চুটি লেখা, লগত তাৰ আঁৰৰ গৱেষণা।';

  @override
  String guideMinutes(String n) {
    return 'পঢ়িবলৈ $n মিনিট';
  }

  @override
  String get guideStudies => 'এই লেখাৰ আঁৰৰ গৱেষণা';

  @override
  String get guideNext => 'ইয়াৰ পিছত';

  @override
  String get guideBoth => 'চৰ্বি কমোৱা আৰু পেশী বঢ়োৱা';

  @override
  String get guideCalories => 'কেলৰিয়ে কেনেকৈ কাম কৰে';

  @override
  String get guideProtein => 'ভাৰতীয় খাদ্যৰ পৰা প্ৰ’টিন';

  @override
  String get guideCarbsFat => 'শৰ্কৰা আৰু চৰ্বি';

  @override
  String get guideAround => 'ৱৰ্কআউটৰ আগতে আৰু পিছত খোৱা';

  @override
  String get guideTraining => 'কেনেকৈ ট্ৰেইনিং কৰিব';

  @override
  String get guideCardio => 'কাৰ্ডিঅ’ আৰু খোজ';

  @override
  String get guideSleep => 'টোপনি আৰু মানসিক চাপ';

  @override
  String get guideSupplements => 'ছাপ্লিমেণ্ট';

  @override
  String get guideProgress => 'অগ্ৰগতি জোখা';

  @override
  String get guidesNote => 'খোৱা-বোৱা, ট্ৰেইনিং, টোপনি আৰু বহুতো';

  @override
  String get foodPictures => 'খাদ্যৰ ফটো ডাউনল’ড কৰক';

  @override
  String get foodPicturesNote =>
      'সৰু ফটোবোৰ একেলগে আহে, সেয়ে আপুনি কি খায় কোনেও গম নাপায়। আপুনি কোনো খাদ্য খুলিলে তাৰ ডাঙৰ ফটোখন ল’ড হয়।';

  @override
  String pictureBy(String author, String licence) {
    return 'ফটো: $author, $licence';
  }

  @override
  String get pictureCredits => 'খাদ্যৰ ফটো কোনে তুলিছে';

  @override
  String get pictureCreditsIntro =>
      'ফটোবোৰ Wikimedia Commons-ৰ স্বেচ্ছাসেৱকসকলৰ পৰা অহা। সেইবোৰ সৰু কৰা হৈছে, আৰু কিছুমানৰ কাষ কটা হৈছে। লাইচেন্স চাবলৈ এখন ফটোত টিপক।';

  @override
  String get leavesFood => 'আপুনি কোনটো খাদ্যৰ ফটো খোলে';

  @override
  String get foodDatabase => 'খাদ্য ডাটাবেছ';

  @override
  String get foodDatabaseNote => 'প্ৰতিটো খাদ্য, ইয়াৰ সংখ্যা আৰু ফটো';

  @override
  String get allFoods => 'সকলো খাদ্য';

  @override
  String foodCount(int count, String shown) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$shown টা খাদ্য',
      one: '$count টা খাদ্য',
    );
    return '$_temp0';
  }

  @override
  String get foodSources => 'উৎস';

  @override
  String get foodSourcesNote =>
      'দুটা উৎসত একেটা খাদ্য থাকিলে, তালিকাত ওপৰত থকা উৎসৰটো বিচাৰোঁতে দেখুওৱা হয়। আপুনি টুকি থোৱা আহাৰবোৰ একেদৰেই থাকে।';

  @override
  String get yourFoods => 'আপোনাৰ খাদ্য';

  @override
  String get yourFoodsNote => 'সদায় অন, সদায় প্ৰথমে';

  @override
  String get indianDishes => 'ভাৰতীয় ব্যঞ্জন';

  @override
  String get packagedFoods => 'পেকেটৰ খাদ্য';

  @override
  String get sourceUsdaLong => 'USDA-ৰ খাদ্যৰ তথ্য';

  @override
  String moveUp(String name) {
    return '$name ওপৰলৈ নিয়ক';
  }

  @override
  String moveDown(String name) {
    return '$name তললৈ নিয়ক';
  }

  @override
  String get pictures => 'ফটো';

  @override
  String get picturesAll => 'আটাইবোৰ ফটো এই ফোনত ৰাখক';

  @override
  String picturesAllNote(String mb) {
    return '$mb MB, Wi-Fi-ত কৰাই ভাল। নতুন ফটোবোৰ নিজে নিজে আহিব।';
  }

  @override
  String picturesComing(String here, String total) {
    return '$total খনৰ $here খন আহিছে';
  }

  @override
  String picturesHere(String total, String mb) {
    return '$total খন ফটোৰ আটাইবোৰ আহিছে, $mb MB';
  }

  @override
  String get picturesStopped =>
      'ডাউনল’ড ৰৈ গ’ল। ইণ্টাৰনেট সংযোগ চাওক, তাৰ পিছত আকৌ চেষ্টা কৰক।';

  @override
  String get picturesLook => 'নতুন ফটো বিচাৰক';

  @override
  String get picturesFresh => 'নতুন ফটো আহিছে';

  @override
  String get picturesSame => 'আপোনাৰ ওচৰত আটাইতকৈ নতুন ফটোবোৰেই আছে';

  @override
  String get picturesFailed => 'ফটোবোৰ ল’ড নহ’ল। ইণ্টাৰনেট সংযোগ চাওক।';

  @override
  String get picturesDelete => 'ডাঙৰ ফটো মচক';

  @override
  String get picturesDeleted => 'ডাঙৰ ফটোবোৰ মচা হ’ল';

  @override
  String get nutrientsShown => 'দেখুৱাবলগীয়া পুষ্টি উপাদান';

  @override
  String get nutrientsShownNote =>
      'প্ৰ’টিন, শৰ্কৰা আৰু চৰ্বিৰ উপৰিও। ইয়াৰে কিছুমানৰ তথ্য বহুতো খাদ্যৰ বাবে নাই।';

  @override
  String get sugar => 'চেনি';

  @override
  String get satFat => 'সংপৃক্ত চৰ্বি';

  @override
  String get sodium => 'ছ’ডিয়াম';

  @override
  String get filter => 'ফিল্টাৰ';

  @override
  String get filterAll => 'সকলো';

  @override
  String get filterEdited => 'সলনি কৰা';

  @override
  String get filterHidden => 'লুকুৱাই থোৱা';

  @override
  String filtersOn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count টা ফিল্টাৰ',
      one: '$count টা ফিল্টাৰ',
    );
    return '$_temp0';
  }

  @override
  String get filterClear => 'ফিল্টাৰ আঁতৰাওক';

  @override
  String filterShow(int count, String shown) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$shown টা খাদ্য দেখুৱাওক',
      one: '$count টা খাদ্য দেখুৱাওক',
      zero: 'কোনো খাদ্য নাই',
    );
    return '$_temp0';
  }

  @override
  String get foodKind => 'খাদ্যৰ প্ৰকাৰ';

  @override
  String get foodSource => 'উৎস';

  @override
  String get foodOrder => 'সজোৱাৰ ক্ৰম';

  @override
  String get orderName => 'নাম';

  @override
  String get orderKcal => 'বেছি কেলৰি আগত';

  @override
  String get orderProtein => 'বেছি প্ৰ’টিন আগত';

  @override
  String get kindFlatbread => 'ৰুটি আৰু দোছা';

  @override
  String get kindBread => 'পাউৰুটি';

  @override
  String get kindGrain => 'ভাত আৰু শস্য';

  @override
  String get kindCurry => 'দাইল আৰু তৰকাৰী';

  @override
  String get kindMeat => 'মাংস';

  @override
  String get kindFish => 'মাছ';

  @override
  String get kindEgg => 'কণী';

  @override
  String get kindDairy => 'গাখীৰ আৰু দৈ';

  @override
  String get kindVegetable => 'শাক-পাচলি';

  @override
  String get kindFruit => 'ফল-মূল';

  @override
  String get kindNut => 'বাদাম আৰু বীজ';

  @override
  String get kindSweet => 'মিঠাই';

  @override
  String get kindSnack => 'স্নেকছ';

  @override
  String get kindFastFood => 'ফাষ্ট ফুড';

  @override
  String get kindHotDrink => 'চাহ আৰু কফি';

  @override
  String get kindDrink => 'ঠাণ্ডা পানীয়';

  @override
  String get kindFat => 'তেল আৰু ঘিউ';

  @override
  String get kindOther => 'অন্যান্য';

  @override
  String get noFoodsHere => 'ইয়াত একো নাই';

  @override
  String get noFoodsYours => 'আপুনি নিজে যোগ কৰা খাদ্যবোৰ ইয়াত থাকে।';

  @override
  String get noFoodsEdited =>
      'যিকোনো খাদ্যৰ সংখ্যা, নাম বা ফটো সলনি কৰিবলৈ সেইটো খুলি “খাদ্য সম্পাদনা কৰক” টিপক।';

  @override
  String get noFoodsFavourites => 'কোনো খাদ্যৰ তৰাটোত টিপিলে সেইটো ইয়াত পাব।';

  @override
  String get noFoodsHidden =>
      'আপুনি লুকুওৱা খাদ্যবোৰ সকলো তালিকা আৰু সন্ধানৰ পৰা আঁতৰি ইয়াত থাকে।';

  @override
  String get noFoodsFilter =>
      'কোনো খাদ্য মিলা নাই। কম ফিল্টাৰ বা আন এটা শব্দৰে চেষ্টা কৰক।';

  @override
  String get noData => 'তথ্য নাই';

  @override
  String get hideFood => 'লুকুৱাওক';

  @override
  String get unhideFood => 'আকৌ দেখুৱাওক';

  @override
  String get foodHidden => 'লুকুওৱা হ’ল। টুকি থোৱা আহাৰবোৰ থাকিব।';

  @override
  String get foodShown => 'খাদ্যটো আকৌ দেখা যাব';

  @override
  String get addToMeal => 'আহাৰত যোগ কৰক';

  @override
  String get backToOriginal => 'আচলটোলৈ উভতক';

  @override
  String get originalBack => 'আচলটো ঘূৰি আহিল';

  @override
  String get similarFood => 'একেধৰণৰ এবিধ খাদ্য';

  @override
  String updateOldMeals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count সাজ পুৰণি আহাৰত বেলেগ সংখ্যা আছে।',
      one: '$count সাজ পুৰণি আহাৰত বেলেগ সংখ্যা আছে।',
    );
    return '$_temp0';
  }

  @override
  String get updateOldMealsYes => 'আপডেট কৰক';

  @override
  String oldMealsUpdated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count সাজ আহাৰ আপডেট হ’ল',
      one: '$count সাজ আহাৰ আপডেট হ’ল',
    );
    return '$_temp0';
  }

  @override
  String get picture => 'ফটো';

  @override
  String get pictureTake => 'ফটো তোলক';

  @override
  String get pictureChoose => 'এপৰ পৰা বাছক';

  @override
  String get pictureNone => 'ফটো নালাগে';

  @override
  String get pictureUsual => 'সচৰাচৰ দেখুওৱা ফটো';

  @override
  String get pictureYours => 'আপোনাৰ ফটো';

  @override
  String get searchPictures => 'ফটো বিচাৰক';

  @override
  String get searchPackaged => 'পেকেটৰ খাদ্য অনলাইনত বিচাৰক';

  @override
  String get searchPackagedNote =>
      'কেৱল এই শব্দটোহে Open Food Facts-লৈ পঠিয়ায়';

  @override
  String packagedNone(String query) {
    return 'Open Food Facts-ত “$query” নামৰ সম্পূৰ্ণ তথ্য থকা কোনো সামগ্ৰী নাই।';
  }

  @override
  String get packagedBusy =>
      'Open Food Facts-ত এতিয়া বহুত বেছি সন্ধান হৈ আছে। এক মিনিট পিছত আকৌ চেষ্টা কৰক।';

  @override
  String get ukBody =>
      'বহুতো খাদ্যৰ তথ্য যুক্তৰাজ্য চৰকাৰে প্ৰকাশ কৰা McCance and Widdowson’s Composition of Foods-ৰ পৰা অহা। ইয়াত Open Government Licence v3.0 লাইচেন্সৰ অধীনত দিয়া চৰকাৰী খণ্ডৰ তথ্য আছে। যুক্তৰাজ্যই এই এপটোক অনুমোদন নজনায়। ইয়াৰ শৰ্কৰাৰ হিচাপত আঁহ ধৰা নাই, USDA-ৰ হিচাপত ধৰা আছে।';

  @override
  String howToDo(String name) {
    return '$name কেনেকৈ কৰিব';
  }

  @override
  String figureOf(String name, String muscles) {
    return '$nameৰ ছবি। $muscles।';
  }

  @override
  String get worksMost => 'আটাইতকৈ বেছি কাম';

  @override
  String get helps => 'সহায়';

  @override
  String get youNeed => 'কি লাগিব';

  @override
  String get gearDumbbell => 'ডাম্বেল';

  @override
  String get gearBarbell => 'বাৰবেল';

  @override
  String get gearMachine => 'মেচিন বা কেবল';

  @override
  String get stopFigure => 'ছবিৰ লৰচৰ বন্ধ কৰক';

  @override
  String get playFigure => 'ছবিৰ লৰচৰ দেখুৱাওক';

  @override
  String get figureStart => 'আৰম্ভণি';

  @override
  String get figureEnd => 'শেষ';

  @override
  String get tipsUnchecked =>
      'ছবি আৰু পৰামৰ্শবোৰ CaloLens-এ বনাইছে। এতিয়ালৈ কোনো প্ৰশিক্ষকে এইবোৰ পৰীক্ষা কৰা নাই।';

  @override
  String get tipsInEnglish =>
      'পৰামৰ্শবোৰ এতিয়ালৈ কেৱল ইংৰাজী আৰু হিন্দীত আছে।';

  @override
  String get logScan => 'স্কেন';

  @override
  String get scanTitle => 'পেকেট স্কেন কৰক';

  @override
  String get scanPoint => 'বাৰক’ড বা পুষ্টিৰ তালিকা';

  @override
  String get scanPointTable => 'পুষ্টিৰ তালিকাৰ ফালে ধৰক';

  @override
  String get scanReading => 'তালিকা পঢ়ি আছে, ফোন স্থিৰে ৰাখক';

  @override
  String get scanReadingPhoto => 'ফটো পঢ়ি আছে';

  @override
  String get scanReadTable => 'তাৰ সলনি তালিকা পঢ়ক';

  @override
  String get scanNowTable => 'এতিয়া পুষ্টিৰ তালিকা';

  @override
  String get scanNotFound =>
      'Open Food Facts-ত এই বাৰক’ড এতিয়াও নাই। পুষ্টিৰ তালিকাৰ ফালে ধৰক। তেতিয়া এই খাদ্যটো আপোনাৰ নিজৰ খাদ্য হিচাপে থাকিব আৰু আকৌ ব্যৱহাৰ কৰিব পাৰিব।';

  @override
  String get scanNoValues =>
      'Open Food Facts-ত এই সামগ্ৰীটো আছে, কিন্তু ইয়াৰ পুষ্টিৰ মানবোৰ নাই বা ভুল। পেকেটৰ পুষ্টিৰ তালিকাৰ ফালে ধৰক।';

  @override
  String get scanTableOffline =>
      'নাইবা পুষ্টিৰ তালিকাৰ ফালে ধৰক। এইটো ইণ্টাৰনেট নোহোৱাকৈও চলে।';

  @override
  String get scanType => 'মানবোৰ লিখি দিয়ক';

  @override
  String get scanUnclear => 'তালিকাখন পঢ়িবলৈ টান';

  @override
  String get scanUnclearTip =>
      'ফোনটো ওচৰত আৰু পোনকৈ ধৰক, যাতে পোহৰ জিলিকি নপৰে।';

  @override
  String scanMissing(String names) {
    return 'পোৱা নগ’ল: $names।';
  }

  @override
  String get scanNoTable => 'পুষ্টিৰ তালিকা পোৱা নগ’ল';

  @override
  String get scanNoTableTip =>
      'ফটোত গোটেই তালিকাখন থাকিব লাগিব। লিখাবোৰ ইংৰাজীত আৰু স্পষ্ট হ’ব লাগিব।';

  @override
  String scanReadWith(String provider) {
    return '$provider সেৱাৰ হতুৱাই পঢ়াওক';
  }

  @override
  String scanAsking(String provider) {
    return '$provider সেৱাই তালিকা পঢ়ি আছে';
  }

  @override
  String get scanTableRead => 'তালিকা পঢ়া হ’ল';

  @override
  String get scanNumber => 'নাইবা বাৰক’ড লিখি দিয়ক';

  @override
  String get scanAgain => 'আকৌ স্কেন কৰক';

  @override
  String get scanTableOpen => 'সংখ্যাবোৰ পৰীক্ষা কৰিবলৈ টিপক।';

  @override
  String get scanPrivacy =>
      'তালিকা এই ফোনতে পঢ়া হয়। কেৱল বাৰক’ড নম্বৰটোহে পঠিওৱা হয়, Open Food Facts-লৈ। ইয়াৰ তথ্য স্বেচ্ছাসেৱকসকলে দিয়ে, সেয়ে লেবেলৰ লগত মিলাই চাওক।';

  @override
  String get scanRowNote => 'পুষ্টিৰ তালিকাৰ পৰা এই ফৰ্ম পূৰণ কৰে';

  @override
  String get labelPhoto => 'পুষ্টিৰ তালিকা';

  @override
  String get labelPhotoOpen => 'পুষ্টিৰ তালিকাৰ ফটো, খোলক';

  @override
  String get labelCompare => 'সংখ্যাবোৰ ফটোৰ লগত মিলাই চাওক।';

  @override
  String labelDoubts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ফটোৰ লগত মিলাই চাওক। $countটা সংখ্যা পৰীক্ষা কৰিব লাগে।',
      one: 'ফটোৰ লগত মিলাই চাওক। 1টা সংখ্যা পৰীক্ষা কৰিব লাগে।',
    );
    return '$_temp0';
  }

  @override
  String get labelCheck => 'পৰীক্ষা কৰক';

  @override
  String get labelNotRead => 'পঢ়িব পৰা নগ’ল। লিখি দিয়ক।';

  @override
  String get hundredMl => '100 ml';

  @override
  String get frontPhoto => 'সন্মুখৰ ফটো';

  @override
  String get frontNoName =>
      'নাম পঢ়িব পৰা নগ’ল। কিন্তু ফটোখন এতিয়া এই খাদ্যটোৰ ফটো হিচাপে থাকিব।';

  @override
  String get units => 'জোখৰ একক';

  @override
  String get unitsMetric => 'মেট্ৰিক';

  @override
  String get unitsUs => 'আমেৰিকান';

  @override
  String get lockBackup => 'গোপন বাক্যৰে তলা মাৰক';

  @override
  String get lockBackupOn => 'গোপন বাক্য জনা মানুহেহে ফাইলটো খুলিব পাৰিব।';

  @override
  String get lockBackupOff => 'ফাইলটো যাৰ হাতত থাকে, তেওঁ ইয়াক পঢ়িব পাৰে।';

  @override
  String get backupPhotos => 'আহাৰৰ ফটো যোগ কৰক';

  @override
  String backupPhotosNote(int count, String size) {
    return '$count খন ফটো, প্ৰায় $size';
  }

  @override
  String get backupNoPhotos => 'এতিয়ালৈকে আহাৰৰ কোনো ফটো ৰখা হোৱা নাই';

  @override
  String get backupSaving => 'সাঁচি আছোঁ';

  @override
  String backupSavedOpen(String file) {
    return '$file\nফাইলটো সুৰক্ষিত ঠাইত ৰাখক। যাৰ হাতত থাকে, তেওঁ ইয়াক পঢ়িব পাৰে।';
  }

  @override
  String photosRestored(int count) {
    return '$count খন ফটো নিজৰ আহাৰৰ কাষলৈ ঘূৰি আহিল।';
  }

  @override
  String get startSkip => 'এৰি যাওক';

  @override
  String get startNext => 'আগলৈ';

  @override
  String get startNotNow => 'এতিয়া নহয়';

  @override
  String get startLater => 'পিছত';

  @override
  String startPageOf(int n, int all) {
    return '$allটাৰ ভিতৰত পৃষ্ঠা $n';
  }

  @override
  String get startSkipped =>
      'আপোনাৰ উত্তৰবোৰ ৰখা হৈছে। ছেটিংছৰ পৰা যিকোনো সময়তে আগবাঢ়িব পাৰে।';

  @override
  String get typeNumber => 'লিখিবলৈ টিপক';

  @override
  String get startHello => 'নমস্কাৰ।';

  @override
  String get startHelloNote =>
      'আমি তিনিটা বিন্দু, আমাৰ কেইটামান প্ৰশ্ন আছে। প্ৰতিটো উত্তৰ পিছত সলনি কৰিব পাৰি।';

  @override
  String get startHaveBackup => 'মোৰ বেকআপ আছে';

  @override
  String get startPlate => 'আপোনাৰ থালত কি আছে?';

  @override
  String get startPlateNote =>
      'কেইটামান খাদ্যত টিপক। চাহকো ধৰা হয়। ক্ষমা কৰিব।';

  @override
  String startPlateAdd(String food, String kcal) {
    return 'থালত দিয়ক: $food, $kcal kcal';
  }

  @override
  String get startPlateOff => 'শেষৰটো আঁতৰাওক';

  @override
  String get startAte => 'মই সঁচাকৈয়ে এইটো খালোঁ';

  @override
  String get startPlaying => 'এনেয়ে খেলি আছিলোঁ';

  @override
  String get startAteSaved => 'এইটো আপোনাৰ ডায়েৰীত আছে।';

  @override
  String get startKitchen => 'কোনটো ৰান্ধনত ঘৰৰ সোৱাদ পায়?';

  @override
  String get startKitchenNote =>
      'ইয়াৰ দ্বাৰা আপোনাৰ আহাৰ চিনাক্ত কৰাত সহায় হয়। আন খাদ্যও নিশ্চিন্তে খাওক।';

  @override
  String get startBothKitchens => 'দুয়োটা';

  @override
  String get startAge => 'আপোনাৰ বয়স কিমান?';

  @override
  String get startAgeNote => 'কেকটো কেৱল সজাবলৈ।';

  @override
  String get startYoung =>
      'কেলৰিৰ হিচাপ কেৱল প্ৰাপ্তবয়স্কসকলৰ বাবে, সেয়ে সেই প্ৰশ্নবোৰ আমি বাদ দিওঁ। বাকী সকলো আপোনাৰ বাবেও।';

  @override
  String get startHeight => 'আপোনাৰ উচ্চতা কিমান?';

  @override
  String get startHeightNote => 'প্ৰতি মুহূৰ্ততে আৰু ওখ।';

  @override
  String get startWeight => 'আপোনাৰ ওজন কিমান?';

  @override
  String get startWeightNote => 'আৰম্ভ কৰিবলৈ এটা সংখ্যা, সিমানেই।';

  @override
  String get startFat => 'আৰু শৰীৰৰ চৰ্বি?';

  @override
  String get startFatNote =>
      'মোটামুটি এটা সংখ্যাই যথেষ্ট। আপোনাক কিমান প্ৰ’টিন লাগে, সেয়া ঠিক কৰাত ই সহায় কৰে।';

  @override
  String get startFatEstimate => 'অনুমান কৰি দিয়ক';

  @override
  String get startFatChoose => 'বাছক বা জোখক';

  @override
  String get startMove => 'আপুনি কিমান চলাফুৰা কৰে?';

  @override
  String get startTraining => 'আপুনি ৱেট ট্ৰেইনিং কৰে নেকি?';

  @override
  String get startTrainingNote =>
      'বজাৰৰ মোনা কঢ়িওৱাটো ইয়াত ধৰা নহয়। এতিয়ালৈকে।';

  @override
  String startTrainingDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'সপ্তাহত $days দিন',
      zero: 'এতিয়া নকৰোঁ',
    );
    return '$_temp0';
  }

  @override
  String get startPlan => 'ৱৰ্কআউটৰ পৰিকল্পনা লাগিবনে?';

  @override
  String get startPlanNote => 'কোনদিনা কি কৰিব লাগে, ই কৈ দিয়ে।';

  @override
  String get startPlanFits => 'আপোনাৰ দিনৰ লগত মিলে';

  @override
  String get startPlanTake => 'এই পৰিকল্পনা মানি চলক';

  @override
  String get startNoPlan => 'পৰিকল্পনা নালাগে';

  @override
  String get startAim => 'আপুনি কি বিচাৰে?';

  @override
  String get startOwnNumber => 'মোৰ নিজৰ সংখ্যা আছে';

  @override
  String get startCalculate => 'মোৰ বাবে হিচাপ কৰক';

  @override
  String get startOwnNote => 'সাধাৰণ দিনত আপুনি যিমান কেলৰি খাব বিচাৰে।';

  @override
  String get startGoal => 'এটা সংখ্যাত আপোনাৰ দিনটো';

  @override
  String get startApp => 'নিজৰ মতে সজাওক';

  @override
  String get startAppNote => 'তিনিটা চুইচ, প্ৰতিটোতে এটাকৈ বিন্দু।';

  @override
  String get startLock => 'বেকআপ ফাইলত তলা মাৰক';

  @override
  String get startAi => 'কওক বা ফটো তোলক';

  @override
  String get startAiNote =>
      'এটা বাক্য বা ফটোৰ পৰা আহাৰ লিখা হৈ যায়। তাৰ বাবে কোনো AI সেৱাৰ API চাবি লাগে। আপুনি যি পঠিয়ায়, সেৱাটোৱে কেৱল সেইখিনি পায়।';

  @override
  String get startAiConnect => 'সংযোগ কৰক';

  @override
  String startAiConnected(String name) {
    return '$name সংযুক্ত হ’ল।';
  }

  @override
  String get startReady => 'সকলো সাজু।';

  @override
  String get startReadyNote =>
      'বিন্দুবোৰে এতিয়া অলপ শুব। আপুনি আৰম্ভ কৰিব পাৰে।';

  @override
  String get startNoGoal => 'এতিয়াও কোনো লক্ষ্য নাই। এইটো ছেটিংছত পাব।';

  @override
  String get startAgain => 'আৰম্ভণিটো আকৌ চলাওক';

  @override
  String get startAgainNote =>
      'আপোনাৰ উত্তৰবোৰ ভৰোৱা থাকিব আৰু ডায়েৰীৰ আহাৰ একেদৰেই থাকিব।';

  @override
  String get logHoldTip =>
      'পৰামৰ্শ: “টুকি থওক” টিপি ধৰি আঙুলি ওপৰলৈ নিয়ক, সোনকালে বাছিব পাৰিব।';

  @override
  String get notifications => 'জাননী';

  @override
  String get notificationsOff => 'আটাইবোৰ বন্ধ';

  @override
  String get notificationsNote => 'আহাৰ, ৱৰ্কআউট, ওজন আৰু বেকআপ';

  @override
  String get notificationsIntro =>
      'সোঁৱৰণীবোৰ এই ফোনতে তৈয়াৰ হয়। আপুনি কি খালে বা আপোনাৰ ওজন কিমান, সেয়া কেতিয়াও নেদেখুৱায়।';

  @override
  String get remindMeals => 'এতিয়াও টুকি নোথোৱা আহাৰ';

  @override
  String get remindMealsNote => 'আহাৰটো তেতিয়াও খালী থাকিলেহে';

  @override
  String remindAt(String time) {
    return '$time-ত';
  }

  @override
  String remindUsual(String time) {
    return '$time-ত, আপোনাৰ সচৰাচৰ সময়ৰ পিছত';
  }

  @override
  String get remindNever => 'এই আহাৰটো আপুনি টুকি নথয়';

  @override
  String get remindFollow => 'মোৰ সচৰাচৰ সময় মানি চলক';

  @override
  String get remindWorkout => 'ৱৰ্কআউটৰ দিন';

  @override
  String get remindWorkoutNote => 'আপোনাৰ পৰিকল্পনাৰ দিনবোৰত';

  @override
  String get remindNoPlan => 'পৰিকল্পনা এটা মানি চলিলে আৰম্ভ হ’ব';

  @override
  String get remindRest => 'জিৰণি শেষ হ’লে';

  @override
  String get remindRestNote => 'দুটা ছেটৰ মাজত সংকেত, স্ক্ৰীন বন্ধ থাকিলেও';

  @override
  String get remindRestOpen =>
      'কেৱল এপ খোলা থাকিলে। স্ক্ৰীন বন্ধ থাকিলেও সংকেত পাবলৈ ফোনত একেবাৰে সঠিক সময়ত জনোৱাৰ অনুমতি লাগিব।';

  @override
  String get remindAllow => 'অনুমতি দিয়ক';

  @override
  String get remindWeight => 'সপ্তাহত এবাৰ ওজন';

  @override
  String get remindWeightNote => '7 দিন ওজন জোখা নহ’লেহে';

  @override
  String get remindCheckIn => 'প্ৰতি দুসপ্তাহত অগ্ৰগতি পৰীক্ষা';

  @override
  String get remindCheckInNote => 'যথেষ্ট আহাৰ আৰু ওজন টুকি থোৱা থাকিলেহে';

  @override
  String get remindBackup => 'মাহত এবাৰ বেকআপ';

  @override
  String get remindBackupNote => 'শেষৰ বেকআপৰ পিছত নতুন আহাৰ থাকিলেহে';

  @override
  String get remindBlocked =>
      'আপোনাৰ ফোনে CaloLens-ৰ জাননী দেখুওৱা নাই। ফোনৰ ছেটিংছত অনুমতি দিয়ক।';

  @override
  String get remindTest => 'নমুনা পঠিয়াওক';

  @override
  String get remindTestTitle => 'এইটো এটা নমুনা';

  @override
  String get remindTestBody => 'আপোনাৰ সোঁৱৰণীবোৰ এনেকুৱা দেখা যাব।';

  @override
  String get remindMissing => 'সোঁৱৰণী অহা নাই?';

  @override
  String get remindMissingBody =>
      'কিছুমান ফোনে বেটাৰী ৰাহি কৰিবলৈ সোঁৱৰণী আটকাই ৰাখে। ফোনৰ ছেটিংছ খোলক, CaloLens বাছক, আৰু ইয়াক নিজে নিজে আৰম্ভ হ’বলৈ আৰু বেটাৰীৰ সীমা নোহোৱাকৈ চলিবলৈ অনুমতি দিয়ক। সোঁৱৰণী এঘণ্টালৈকে পলমকৈও আহিব পাৰে।';

  @override
  String get noticeMealBody => 'কি খালে? কওক, নাইবা ফটো তোলক।';

  @override
  String get noticeWorkout => 'ৱৰ্কআউটৰ দিন';

  @override
  String noticeWorkoutBody(String name) {
    return 'ইয়াৰ পিছত: $name';
  }

  @override
  String get noticeRest => 'জিৰণি শেষ হ’ল';

  @override
  String get noticeRestBody => 'এতিয়া পিছৰ ছেটৰ সময়';

  @override
  String get noticeWeight => 'ওজন জোখাৰ সময় হ’ল';

  @override
  String get noticeWeightBody =>
      'সপ্তাহত এবাৰেই যথেষ্ট। ওজন কোন ফালে গৈ আছে, সেইটোহে আচল কথা।';

  @override
  String get noticeCheckIn => 'দুসপ্তাহ পূৰ হ’ল';

  @override
  String get noticeCheckInBody => 'আপোনাৰ লক্ষ্য কেনেকৈ আগবাঢ়িছে চাওক।';

  @override
  String get noticeBackup => 'বেকআপ ছেভ কৰক';

  @override
  String get noticeBackupBody => 'আপোনাৰ ডায়েৰী কেৱল এই ফোনত আছে।';

  @override
  String get startRemind => 'মোক আহাৰৰ কথা সোঁৱৰাই দিয়ক';

  @override
  String restLeft(String time) {
    return 'জিৰণি: $time';
  }

  @override
  String restOver(String time) {
    return 'জিৰণি $time আগতে শেষ';
  }

  @override
  String restLength(String time) {
    return 'জিৰণি $time। সলনি কৰিবলৈ টিপক।';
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
  String get startNew => 'কেলৰিৰ হিচাপ আপোনাৰ বাবে নতুন নেকি?';

  @override
  String get startNewYes => 'হয়, মোক বুজাই দিয়ক';

  @override
  String get startNewYesNote => '5টা চুটি পৃষ্ঠা';

  @override
  String get startNewNo => 'মই আগতে হিচাপ কৰিছোঁ';

  @override
  String get startNewNoNote => 'কেৱল আহাৰ কেনেকৈ টুকি থয়';

  @override
  String get startEnergy => 'কেলৰি কি?';

  @override
  String get startEnergyNote =>
      'অলপমান শক্তি। খাদ্যৰ পৰা ই আহে, আৰু শৰীৰে ইয়াক খৰচ কৰে, শুই থাকোঁতেও। এপত ইয়াক kcal বুলি লিখা হয়।';

  @override
  String get startEnergySame =>
      'এচামুচ তেলত যিমান শক্তি থাকে, এইবোৰৰ যিকোনো এটাতো প্ৰায় সিমানেই থাকে:';

  @override
  String get startBalance => 'কম, সমান নে বেছি খাব?';

  @override
  String get startBalanceNote => 'আপোনাৰ শৰীৰে যিমান খৰচ কৰে, তাৰ তুলনাত।';

  @override
  String get startLess => 'কম';

  @override
  String get startSame => 'সমান';

  @override
  String get startMore => 'বেছি';

  @override
  String get startLessNote => 'কেইবাসপ্তাহ ধৰি আপোনাৰ ওজন লাহে লাহে কমে।';

  @override
  String get startSameNote => 'আপোনাৰ ওজন প্ৰায় একেই থাকে।';

  @override
  String get startMoreNote => 'কেইবাসপ্তাহ ধৰি আপোনাৰ ওজন লাহে লাহে বাঢ়ে।';

  @override
  String get startOneDay =>
      'এদিনত বৰ কমহে সলনি হয়। নিমখ আৰু পানীৰ বাবেও ওজন কম-বেছি হয়।';

  @override
  String get startThree => 'আমি প্ৰ’টিন, শৰ্কৰা আৰু চৰ্বি।';

  @override
  String get startThreeNote =>
      'খাদ্যত আমি মিলি-জুলি থাকোঁ। এপটোৰ সকলোতে আমাৰ ৰং দেখিব।';

  @override
  String get startProtein =>
      'শৰীৰ গঢ়ে আৰু মেৰামতি কৰে। দাইল, দৈ, কণী, পনীৰ, মাছ।';

  @override
  String get startCarbs => 'সোনকালে শক্তি দিয়ে। ভাত, ৰুটি, ফল, চেনি।';

  @override
  String get startFatIs => 'অলপ ঠাইতে বহুত শক্তি। তেল, ঘিউ, বাদাম।';

  @override
  String get startDay => 'দিনে এটাই সংখ্যা';

  @override
  String get startDayNote =>
      'দিনে মোটামুটি কিমান খাব, সেইটোৱেই আপোনাৰ লক্ষ্য। এই সংখ্যাটো কেৱল এটা উদাহৰণ।';

  @override
  String startDayOf(Object kcal) {
    return '$kcal-ৰ ভিতৰত';
  }

  @override
  String get startDayWeek =>
      'অলপ কম-বেছি হ’লে একো নহয়। এটা দিন নহয়, গোটেই সপ্তাহটোহে আচল।';

  @override
  String startLog(Object log) {
    return 'খোৱাৰ পিছত “$log” টিপক';
  }

  @override
  String get startLogNote =>
      'এইটো এপৰ তলত থকা সেউজীয়া বুটাম। ইয়াতে চেষ্টা কৰি চাওক। একো ছেভ নহয়।';

  @override
  String get startLogEmpty => 'এতিয়াও একো নাই';

  @override
  String get startWay => 'এটা উপায় বাছক';

  @override
  String get startWayNote =>
      'মাত আৰু ফটোৰ বাবে কোনো AI সেৱাৰ API চাবি লাগে। সেই কথালৈ পিছত আহিম।';

  @override
  String get startCheck => 'মিলাই চাওক';

  @override
  String get startCheckSaid => 'আপুনি ক’লে: “দাইল আৰু দুখন ৰুটি।”';

  @override
  String get startCheckPhoto => 'আপুনি আপোনাৰ থালৰ ফটো তুলিলে।';

  @override
  String get startCheckSearch => 'আপুনি “দাইল” লিখিলে।';

  @override
  String get startCheckScan => 'আপুনি এটা পেকেটৰ ফালে কেমেৰা ধৰিলে।';

  @override
  String get startCheckNote =>
      'কেলৰি খাদ্য তালিকাৰ পৰা আহে। এপত কোনো খাদ্য বা তাৰ পৰিমাণ সলনি কৰিবলৈ তাত টিপক।';

  @override
  String get startLogged => 'সিমানেই।';

  @override
  String get startLoggedNote =>
      'প্ৰতিটো আহাৰ, জলপান আৰু পানীয়ৰ পিছত একেদৰেই কৰক। একো নিলিখাতকৈ অনুমান কৰি লিখাটো ভাল।';

  @override
  String get startOtherWay => 'আন উপায় চাওক';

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
