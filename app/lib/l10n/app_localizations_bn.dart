// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Bengali Bangla (`bn`).
class AppLocalizationsBn extends AppLocalizations {
  AppLocalizationsBn([String locale = 'bn']) : super(locale);

  @override
  String get today => 'আজ';

  @override
  String get yesterday => 'গতকাল';

  @override
  String get diary => 'ডায়েরি';

  @override
  String get trends => 'ট্রেন্ড';

  @override
  String get settings => 'সেটিংস';

  @override
  String get slotBreakfast => 'সকালের খাবার';

  @override
  String get slotLunch => 'দুপুরের খাবার';

  @override
  String get slotSnack => 'বিকেলের জলখাবার';

  @override
  String get slotDinner => 'রাতের খাবার';

  @override
  String kcal(String value) {
    return '$value kcal';
  }

  @override
  String get protein => 'প্রোটিন';

  @override
  String get carbs => 'কার্ব';

  @override
  String get fatName => 'ফ্যাট';

  @override
  String get fiber => 'ফাইবার';

  @override
  String get energy => 'শক্তি';

  @override
  String unitPiece(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'পিস',
      one: 'পিস',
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
      other: 'বড় বাটি',
      one: 'বড় বাটি',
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
      other: 'গ্লাস',
      one: 'গ্লাস',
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
      other: 'হাতা',
      one: 'হাতা',
    );
    return '$_temp0';
  }

  @override
  String get unitTablespoon => 'টেবিল চামচ';

  @override
  String get unitTeaspoon => 'চা চামচ';

  @override
  String unitSlice(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'স্লাইস',
      one: 'স্লাইস',
    );
    return '$_temp0';
  }

  @override
  String unitServing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'সার্ভিং',
      one: 'সার্ভিং',
    );
    return '$_temp0';
  }

  @override
  String get fatNone => 'একদম না';

  @override
  String get fatLittle => 'অল্প';

  @override
  String get fatNormal => 'স্বাভাবিক';

  @override
  String get fatLots => 'অনেকটা';

  @override
  String get fatQuestion => 'কতটা তেল, ঘি বা মাখন?';

  @override
  String get sourceUsda => 'USDA';

  @override
  String get sourceUk => 'যুক্তরাজ্যের খাবারের তথ্য';

  @override
  String get sourceRecipe => 'আমাদের রেসিপি থেকে অনুমান';

  @override
  String get sourceOff => 'Open Food Facts';

  @override
  String get sourceUser => 'আপনার খাবার';

  @override
  String get sourceAi => 'AI-এর অনুমান';

  @override
  String get cancel => 'বাতিল করুন';

  @override
  String get save => 'সেভ করুন';

  @override
  String get done => 'হয়ে গেছে';

  @override
  String get undo => 'আগের মতো করুন';

  @override
  String get delete => 'মুছুন';

  @override
  String get remove => 'সরান';

  @override
  String get add => 'যোগ করুন';

  @override
  String get search => 'খুঁজুন';

  @override
  String get clear => 'খালি করুন';

  @override
  String get tryAgain => 'আবার চেষ্টা করুন';

  @override
  String mealsLogged(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'বেলার খাবার লেখা হয়েছে',
      one: 'বেলার খাবার লেখা হয়েছে',
    );
    return '$_temp0';
  }

  @override
  String get setGoal => 'দৈনিক লক্ষ্য ঠিক করুন';

  @override
  String copyPreviousDay(int count, String day) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$day খাওয়া $count বেলার খাবার কপি করুন',
      one: '$day খাওয়া $count বেলার খাবার কপি করুন',
    );
    return '$_temp0';
  }

  @override
  String copied(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count বেলার খাবার কপি হয়েছে',
      one: '$count বেলার খাবার কপি হয়েছে',
    );
    return '$_temp0';
  }

  @override
  String get logSpeak => 'বলুন বা টাইপ করুন';

  @override
  String get logPhoto => 'ছবি';

  @override
  String get logSearch => 'খুঁজুন';

  @override
  String added(String food) {
    return '$food যোগ হয়েছে';
  }

  @override
  String get amount => 'পরিমাণ';

  @override
  String amountInvalid(String least, String most) {
    return '$least থেকে $most-এর মধ্যে পরিমাণ লিখুন।';
  }

  @override
  String get addFavourite => 'পছন্দের তালিকায় রাখুন';

  @override
  String get removeFavourite => 'পছন্দের তালিকা থেকে সরান';

  @override
  String get searchHint => 'খাবার খুঁজুন';

  @override
  String get favourites => 'পছন্দের খাবার';

  @override
  String get recent => 'সাম্প্রতিক';

  @override
  String get searchFailed => 'খোঁজা গেল না।';

  @override
  String noResults(String query) {
    return '“$query” পাওয়া যায়নি';
  }

  @override
  String get addOwnFood => 'নিজের খাবার যোগ করুন';

  @override
  String get editFood => 'খাবারের তথ্য বদলান';

  @override
  String get notANumber => 'একটি সংখ্যা লিখুন।';

  @override
  String get valuesImplausible =>
      'এগুলোর মোট ওজন খাবারের ওজনের চেয়েও বেশি। সংখ্যাগুলো দেখে নিন।';

  @override
  String get aiEstimateNote =>
      'এই সংখ্যাগুলো AI-এর অনুমান, কোনো খাবারের ডেটাবেস থেকে নেওয়া নয়। সেভ করার আগে দেখে নিন।';

  @override
  String get foodName => 'খাবারের নাম';

  @override
  String get usualMeasure => 'সাধারণ মাপ';

  @override
  String get speakTitle => 'বলুন বা টাইপ করুন';

  @override
  String get speakHint => '2টো ইডলি, সাম্বার আর চিনি দেওয়া ফিল্টার কফি';

  @override
  String get listeningStops => 'Listening. It stops when you are quiet.';

  @override
  String transcribing(String provider) {
    return '$provider আপনার কথা লেখায় বদলাচ্ছে';
  }

  @override
  String analysing(String provider) {
    return '$provider খাবারগুলো চিনছে';
  }

  @override
  String get matching => 'খাবারগুলো খোঁজা হচ্ছে';

  @override
  String get speakNeedsProvider =>
      'একটি AI প্রোভাইডার লাগবে। বেছে নিতে ট্যাপ করুন।';

  @override
  String get micDenied =>
      'CaloLens-এর মাইক্রোফোন ব্যবহারের অনুমতি নেই। ফোনের সেটিংসে অনুমতি দিন, অথবা কী খেয়েছেন টাইপ করুন।';

  @override
  String get micFailed => 'আবার চেষ্টা করুন, অথবা কী খেয়েছেন টাইপ করুন।';

  @override
  String get noFoodInText =>
      'এতে কোনো খাবার পাওয়া যায়নি। পদের নাম বলে দেখুন, যেমন “2টো ইডলি আর সাম্বার”।';

  @override
  String get workOffline => 'এই ফোনেই মেলান';

  @override
  String get findFoods => 'খাবার খুঁজে বের করুন';

  @override
  String get staysOnPhone => 'এই ফোনেই মেলানো হয়। কিছুই পাঠানো হয় না।';

  @override
  String textGoesTo(String provider) {
    return 'আপনার কথা বা লেখা আপনার API কী দিয়ে $provider-কে পাঠানো হয়।';
  }

  @override
  String get openAiSettings => 'AI সেটিংস খুলুন';

  @override
  String get photoTitle => 'খাবারের ছবি';

  @override
  String get photoTips => 'একটু ওপর থেকে, ভালো আলোয়।';

  @override
  String get camera => 'ক্যামেরা';

  @override
  String get gallery => 'গ্যালারি';

  @override
  String get noteOptional => 'নোট (ঐচ্ছিক)';

  @override
  String get noteHint => 'ঘিয়ে রান্না, অর্ধেকটা খেয়েছি';

  @override
  String get cameraFailed =>
      'আবার চেষ্টা করুন, অথবা গ্যালারি থেকে একটি ছবি বেছে নিন।';

  @override
  String get photoUnreadable => 'এই ফাইলটি এমন ছবি নয় যা অ্যাপ পড়তে পারে।';

  @override
  String get noFoodInPhoto => 'অন্য একটি ছবি দিয়ে দেখুন, অথবা খাবারটি খুঁজুন।';

  @override
  String photoGoesTo(String provider) {
    return 'ছবিটি আপনার API কী দিয়ে $provider-কে পাঠানো হয়, ছবির লোকেশন ছাড়া।';
  }

  @override
  String get mealPhoto => 'আপনার খাবারের ছবি';

  @override
  String get reviewTitle => 'এই বেলার খাবার দেখে নিন';

  @override
  String get editMeal => 'এই বেলার খাবার বদলান';

  @override
  String pleaseCheck(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি দেখে নিন',
      one: 'দেখে নিন',
    );
    return '$_temp0';
  }

  @override
  String get decisionsFailed =>
      'AI মাঝপথে থেমে গেছে, তাই প্রতিটি খাবার দেখে নিন।';

  @override
  String youSaid(String text) {
    return '“$text”';
  }

  @override
  String get workedOutHere => 'এই ফোনেই হিসাব করা';

  @override
  String sentTo(String provider) {
    return 'আপনার API কী দিয়ে $provider-কে পাঠানো হয়েছে';
  }

  @override
  String get addFood => 'খাবার যোগ করুন';

  @override
  String get photoLimits =>
      'ছবিতে লুকোনো তেল বা নিচে থাকা খাবার দেখা যায় না, তাই পরিমাণগুলো অনুমান।';

  @override
  String removed(String food) {
    return '$food সরানো হয়েছে';
  }

  @override
  String get mealDeleted => 'এই বেলার খাবার মোছা হয়েছে';

  @override
  String get mealNotDeleted => 'এই বেলার খাবার মোছা যায়নি। আবার চেষ্টা করুন।';

  @override
  String get changeFood => 'অন্য খাবার বাছুন';

  @override
  String heardAs(String name) {
    return '“$name” থেকে';
  }

  @override
  String askFood(String name) {
    return '“$name” বলতে কোনটি?';
  }

  @override
  String get somethingElse => 'অন্য কিছু';

  @override
  String get askAmount => 'কতটা ছিল?';

  @override
  String get askHidden => 'কিছুটা হয়তো ঢাকা পড়ে আছে। কতটা ছিল?';

  @override
  String noMatch(String name) {
    return '“$name” পাওয়া যায়নি';
  }

  @override
  String chooseFirst(String name) {
    return '“$name” হিসেবে একটি খাবার বেছে নিন, অথবা এটি সরান।';
  }

  @override
  String askForEstimate(String provider) {
    return '$provider-কে অনুমান করতে বলুন';
  }

  @override
  String rangeAndMacros(String low, String high, String protein) {
    return 'সম্ভবত $low থেকে $high, সঙ্গে $protein g প্রোটিন';
  }

  @override
  String get saveMeal => 'এই বেলার খাবার সেভ করুন';

  @override
  String get mealMissing => 'এই বেলার খাবার আর আপনার ডায়েরিতে নেই।';

  @override
  String get savedTitle => 'এই বেলার খাবার সেভ হয়েছে';

  @override
  String get writingSummary => 'সারাংশ লেখা হচ্ছে';

  @override
  String writtenBy(String provider) {
    return 'আপনার নিশ্চিত করা সংখ্যা থেকে $provider লিখেছে';
  }

  @override
  String get readAloud => 'পড়ে শোনান';

  @override
  String get preparingVoice => 'অডিও তৈরি হচ্ছে';

  @override
  String summaryPlain(String foods) {
    return 'ডায়েরিতে লিখেছেন: $foods।';
  }

  @override
  String summaryTemplate(
    String foods,
    String kcal,
    String protein,
    String carbs,
    String fat,
  ) {
    return '$foods: $kcal kcal, সঙ্গে $protein g প্রোটিন, $carbs g কার্ব ও $fat g ফ্যাট।';
  }

  @override
  String get lookUp => 'খুঁজুন';

  @override
  String get barcodeInvalid => 'খাবারের বারকোডে 8 থেকে 14টি সংখ্যা থাকে।';

  @override
  String get barcodeOffline =>
      'ইন্টারনেট সংযোগ দেখে নিন। আগে স্ক্যান করা প্রোডাক্ট অফলাইনেও কাজ করে।';

  @override
  String get barcodeUnavailable =>
      'Open Food Facts সাড়া দিচ্ছে না। পরে আবার চেষ্টা করুন।';

  @override
  String get barcodeOff =>
      'এই প্রোডাক্ট আপনার ফোনে সেভ করা নেই। খুঁজলে শুধু বারকোড নম্বরটি Open Food Facts-এ পাঠানো হয়।';

  @override
  String lastDays(int count) {
    return '$count দিন';
  }

  @override
  String get trendsEmpty => 'কয়েক বেলার খাবার লিখলেই এই পাতা ভরে উঠবে।';

  @override
  String get weight => 'ওজন';

  @override
  String weightInvalid(String least, String most) {
    return '$least থেকে $most-এর মধ্যে ওজন লিখুন।';
  }

  @override
  String get goalTitle => 'দৈনিক লক্ষ্য';

  @override
  String get goalCalculate => 'হিসাব করে নিন';

  @override
  String get goalOwn => 'আমার সংখ্যা';

  @override
  String get dailyEnergy => 'আমার লক্ষ্য';

  @override
  String get age => 'বয়স';

  @override
  String get height => 'উচ্চতা';

  @override
  String get sex => 'লিঙ্গ';

  @override
  String get sexHelp =>
      'শুধু হিসাবের সূত্রের জন্য। উত্তর না দিলে মাঝামাঝি মান ধরা হয়।';

  @override
  String get female => 'মহিলা';

  @override
  String get male => 'পুরুষ';

  @override
  String get preferNotToSay => 'উত্তর নেই';

  @override
  String get activity => 'কতটা নড়াচড়া করি';

  @override
  String get activitySedentary => 'বেশির ভাগ সময় বসে থাকি';

  @override
  String get pace => 'আমি কী চাই';

  @override
  String get goalAdultsOnly =>
      'এই হিসাব প্রাপ্তবয়স্কদের জন্য তৈরি। আপনার বয়স 18 বছরের কম হলে ডাক্তার বা ডায়েটিশিয়ানের পরামর্শ নিন।';

  @override
  String perDay(String kcal) {
    return 'দিনে $kcal kcal';
  }

  @override
  String maintenance(String kcal) {
    return 'আপনার সম্ভবত দিনে প্রায় $kcal kcal খরচ হয়।';
  }

  @override
  String warnFloor(String kcal) {
    return 'এই অ্যাপ $kcal kcal-এর কম লক্ষ্য ঠিক করে না। এর চেয়ে কম খেতে চাইলে ডাক্তারের সঙ্গে কথা বলে পরিকল্পনা করুন।';
  }

  @override
  String get warnDeficit =>
      'আপনার সম্ভবত যতটা খরচ হয়, এটি তার চেয়ে অনেক কম। ধীরে এগোলে নিয়ম ধরে রাখা সহজ হয়।';

  @override
  String get warnUnderweight =>
      'উচ্চতার তুলনায় আপনার ওজন এমনিতেই কম। আরও ওজন কমানোর আগে ডাক্তারের সঙ্গে কথা বলুন।';

  @override
  String get notMedical =>
      'CaloLens অনুমান দেয়, চিকিৎসার পরামর্শ নয়। আপনি অন্তঃসত্ত্বা বা অসুস্থ হলে, অথবা কখনও খাওয়াদাওয়ার ব্যাধি (ইটিং ডিসঅর্ডার) হয়ে থাকলে, আগে বিশেষজ্ঞের পরামর্শ নিন।';

  @override
  String get saveGoal => 'লক্ষ্য সেভ করুন';

  @override
  String get inUse => 'চালু আছে';

  @override
  String get offlineNow => 'শুধু এই ফোনে';

  @override
  String agreeAgain(String provider) {
    return 'আপনি আরেকবার সম্মতি না দেওয়া পর্যন্ত $provider অপেক্ষা করবে';
  }

  @override
  String get customServer => 'আপনার নিজের সার্ভার';

  @override
  String get sarvamNote => 'সব কাজ, ভারতীয় ভাষার জন্য তৈরি';

  @override
  String get openaiNote => 'ছবি ও কথা, পড়ে শোনানো নেই';

  @override
  String get anthropicNote => 'ছবি ও লেখা, কথা নয়';

  @override
  String get customNote => 'OpenAI-এর সঙ্গে মানানসই যেকোনো ঠিকানা';

  @override
  String get sarvamData =>
      'ছবির জন্য Sarvam-এর হোস্ট করা ওপেন মডেল ব্যবহার হয়। মডেলকে শেখাতে ডেটা ব্যবহার হয় কি না, তা নিয়ে Sarvam-এর নথিগুলোয় দুই রকম কথা আছে। গোপনীয়তা নীতি বলছে, আপনি বারণ না করলে কনটেন্ট ব্যবহার করা হয়। লাইসেন্স বলছে, আপনি অনুমতি না দিলে তা ব্যবহার করা হয় না। আপনার Sarvam অ্যাকাউন্টে সেটিংটি দেখে নিন।';

  @override
  String get openaiData =>
      'আপনার ডেটা কতদিন রাখা হবে এবং কীভাবে ব্যবহার করা হবে, তা OpenAI-এর নিজস্ব নিয়মে ঠিক হয়। সম্মতি দেওয়ার আগে তাদের গোপনীয়তা নীতি পড়ে নিন।';

  @override
  String get anthropicData =>
      'আপনার ডেটা কতদিন রাখা হবে এবং কীভাবে ব্যবহার করা হবে, তা Anthropic-এর নিজস্ব নিয়মে ঠিক হয়। ডিফল্ট মডেলের জন্য 30 দিন ডেটা রেখে দেওয়া আবশ্যক। সম্মতি দেওয়ার আগে তাদের গোপনীয়তা নীতি পড়ে নিন।';

  @override
  String get customData =>
      'এই সার্ভার যিনি চালান, আপনি যা পাঠান তা তিনি পড়তে পারেন। যে সার্ভারকে আপনি ভরসা করেন, শুধু সেটিই ব্যবহার করুন।';

  @override
  String get sendsPhoto =>
      'খাবারের যেসব ছবি আপনি বিশ্লেষণ করতে দেন, ছোট করে এবং লোকেশন ছাড়া';

  @override
  String get sendsVoice =>
      'ভয়েস রেকর্ডিং, পাঠানোর ঠিক পরেই এই ফোন যা মুছে দেয়';

  @override
  String get sendsNumbers =>
      'আপনি যা টাইপ করেন এবং যে ধরনের খাবার সবচেয়ে বেশি খান। সারাংশের জন্য: সেভ করা বেলার খাবার, দিনের মোট হিসাব ও আপনার লক্ষ্য';

  @override
  String get neverSends => 'আপনার ওজন বা অন্য দিনের খাবার কখনওই নয়';

  @override
  String get getKey => 'API কী নিন';

  @override
  String get readPrivacyPolicy => 'গোপনীয়তা নীতি';

  @override
  String get serverAddress => 'সার্ভারের ঠিকানা';

  @override
  String get apiKey => 'API কী';

  @override
  String get apiKeyOptional => 'API কী, যদি থাকে';

  @override
  String get keySaved =>
      'একটি API কী সেভ করা আছে। সেটিই রাখতে চাইলে খালি রাখুন।';

  @override
  String get keyStored =>
      'শুধু এই ফোনের সুরক্ষিত স্টোরেজে রাখা হয়। ব্যবহারের খরচ আপনার প্রোভাইডার আপনার থেকে নেয়।';

  @override
  String get jobPhoto => 'ছবি';

  @override
  String get jobText => 'কথা বা লেখা';

  @override
  String get jobPhotoDecision => 'ছবি দেখে বাছাই';

  @override
  String get jobTextDecision => 'কথা বা লেখা থেকে বাছাই';

  @override
  String get jobSummary => 'সারাংশ';

  @override
  String get jobSpeech => 'কথা থেকে লেখা';

  @override
  String get jobVoice => 'পড়ে শোনানো';

  @override
  String get adultConfirm => 'আমার বয়স 18 বা তার বেশি';

  @override
  String consent(String provider) {
    return 'এই ডেটা $provider-কে পাঠাতে আমি সম্মত';
  }

  @override
  String get httpsNeeded => 'https:// দিয়ে শুরু হয় এমন একটি ঠিকানা লিখুন';

  @override
  String get modelNeeded =>
      'এই সার্ভার কোনো তালিকা দেয়নি। একটি মডেলের নাম লিখুন।';

  @override
  String get keyNeeded => 'আপনার API কী লিখুন।';

  @override
  String get checkingKey => 'API কী যাচাই করা হচ্ছে';

  @override
  String get checkAndUse => 'API কী যাচাই করে চালু করুন';

  @override
  String providerReady(String provider) {
    return '$provider তৈরি';
  }

  @override
  String get keyRemoved => 'এই ফোন থেকে API কী সরানো হয়েছে';

  @override
  String get removeKey => 'API কী ও সম্মতি সরান';

  @override
  String errorAuth(String provider) {
    return '$provider এই API কী মেনে নেয়নি। এটি পুরোটা আছে কি না এবং এখনও চালু কি না দেখে নিন।';
  }

  @override
  String errorPayment(String provider) {
    return 'আপনার $provider অ্যাকাউন্টে ক্রেডিট শেষ।';
  }

  @override
  String errorRateLimited(String provider) {
    return 'আপনার অ্যাকাউন্ট থেকে $provider খুব বেশি অনুরোধ পাচ্ছে। এক মিনিট অপেক্ষা করে আবার চেষ্টা করুন।';
  }

  @override
  String errorModel(String provider) {
    return 'অ্যাপে ঠিক করা মডেলটি $provider চেনে না। অন্য একটি বেছে নিন।';
  }

  @override
  String errorRefused(String provider) {
    return '$provider উত্তর দিতে রাজি হয়নি। অন্যভাবে চেষ্টা করুন।';
  }

  @override
  String get errorTooLarge =>
      'এটি পাঠানোর পক্ষে খুব বড়। আরও ছোট একটি ছবি দিয়ে দেখুন।';

  @override
  String errorNetwork(String provider) {
    return '$provider পর্যন্ত পৌঁছানো যায়নি। ইন্টারনেট সংযোগ দেখে নিন।';
  }

  @override
  String errorTimeout(String provider) {
    return '$provider উত্তর দিতে খুব বেশি সময় নিয়েছে। আবার চেষ্টা করুন।';
  }

  @override
  String get errorNoSpeech =>
      'ফোনটি আরও কাছে ধরে আবার চেষ্টা করুন, অথবা কী খেয়েছেন টাইপ করুন।';

  @override
  String errorBadResponse(String provider) {
    return '$provider এমন উত্তর দিয়েছে যা অ্যাপ ব্যবহার করতে পারেনি। আবার চেষ্টা করুন।';
  }

  @override
  String errorServer(String provider) {
    return 'এই মুহূর্তে $provider পরিষেবায় সমস্যা হচ্ছে। পরে আবার চেষ্টা করুন।';
  }

  @override
  String get errorNotFood => 'AI এই খাবারটি চেনে না। আপনি নিজে যোগ করুন।';

  @override
  String get errorCancelled => 'থামানো হয়েছে।';

  @override
  String get backupTitle => 'ব্যাকআপ';

  @override
  String get backupIntro =>
      'একটিই ফাইল। নিরাপদে রেখে দিন বা নতুন ফোনে নিয়ে যান।';

  @override
  String get passphrase => 'পাসফ্রেজ';

  @override
  String get passphraseAgain => 'একই পাসফ্রেজ আবার';

  @override
  String passphraseShort(int count) {
    return 'অন্তত $countটি অক্ষর ব্যবহার করুন।';
  }

  @override
  String get passphraseMismatch => 'দুটি পাসফ্রেজ আলাদা।';

  @override
  String get passphraseNeeded => 'ব্যাকআপের পাসফ্রেজ লিখুন।';

  @override
  String get passphraseWarning =>
      'পাসফ্রেজ হারিয়ে গেলে কেউ তা উদ্ধার করতে পারবে না। নিরাপদ কোথাও লিখে রাখুন।';

  @override
  String get showPassphrase => 'পাসফ্রেজ দেখান';

  @override
  String get hidePassphrase => 'পাসফ্রেজ লুকান';

  @override
  String get createBackup => 'ফাইলটি সেভ করুন';

  @override
  String get restoreBackup => 'ফিরিয়ে আনুন';

  @override
  String get backupNotABackup =>
      'এটি CaloLens-এর ব্যাকআপ নয়। অন্য একটি ফাইল বেছে নিন।';

  @override
  String get backupTooNew =>
      'এই ব্যাকআপ আরও নতুন ভার্সনে তৈরি। আগে CaloLens আপডেট করুন।';

  @override
  String get backupWrongPassphrase =>
      'পাসফ্রেজ ভুল, অথবা ফাইলটি বদলানো হয়েছে।';

  @override
  String get backupDamaged => 'ব্যাকআপটি নষ্ট হয়ে গেছে। কিছুই বদলানো হয়নি।';

  @override
  String get summaries => 'সারাংশ';

  @override
  String get aiSummaries => 'AI-এর লেখা সারাংশ';

  @override
  String get aiSummariesNote =>
      'আপনার নিশ্চিত করা সংখ্যা থেকে আপনার AI প্রোভাইডার লেখে';

  @override
  String get summaryLanguage => 'সারাংশের ভাষা';

  @override
  String get foodISeeMost => 'যে খাবার সবচেয়ে বেশি খাই';

  @override
  String get southIndian => 'দক্ষিণ ভারতীয়';

  @override
  String get northIndian => 'উত্তর ভারতীয়';

  @override
  String get privacyAndNumbers => 'গোপনীয়তা ও সংখ্যা';

  @override
  String get hideNumbers => 'সংখ্যা লুকান';

  @override
  String get hideNumbersNote => 'ক্যালোরি না দেখেই লিখুন কী খেয়েছেন';

  @override
  String get keepPhotos => 'খাবারের ছবি রেখে দিন';

  @override
  String get keepPhotosNote => 'শুধু এই ফোনে। প্রতিটি ছবি আপনি মুছতে পারেন।';

  @override
  String get barcodeLookup => 'অনলাইনে প্যাকেটের খাবার খুঁজুন';

  @override
  String get barcodeLookupNote =>
      'বারকোড নম্বর, অথবা আপনি যে শব্দ দিয়ে খোঁজেন, Open Food Facts-এ পাঠায়';

  @override
  String get dataTitle => 'ডেটা';

  @override
  String get aiActivity => 'AI-কে যা পাঠানো হয়েছে';

  @override
  String get privacyIntro =>
      'এই তালিকা আপনার ফোনেই থাকে। এতে ছবি ও রেকর্ডিং রাখা হয় না।';

  @override
  String get nothingSent => 'তালিকাটি খালি।';

  @override
  String requests(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি অনুরোধ',
      one: '$countটি অনুরোধ',
    );
    return '$_temp0';
  }

  @override
  String get latestRequests => 'সাম্প্রতিক অনুরোধ';

  @override
  String get failed => 'ব্যর্থ';

  @override
  String get kindPhoto => 'খাবারের ছবি';

  @override
  String get kindText => 'টাইপ করা লেখা বা বলা কথা';

  @override
  String get kindDecide => 'এক বেলার খাবার নিয়ে প্রশ্ন';

  @override
  String get kindSummary => 'সারাংশের জন্য খাবারের ক্যালোরি ও পুষ্টির হিসাব';

  @override
  String get kindSpeech => 'ভয়েস রেকর্ডিং';

  @override
  String get kindVoice => 'পড়ে শোনানোর জন্য সারাংশের লেখা';

  @override
  String get kindEstimate => 'একটি খাবারের নাম';

  @override
  String get deleteHistory => 'এই ইতিহাস মুছুন';

  @override
  String get deleteHistoryBody =>
      'প্রোভাইডার কিছু রেখে দিয়ে থাকলে, এটি মুছলে তা মোছা হয় না।';

  @override
  String get sourcesTitle => 'ডেটা ও লাইসেন্স';

  @override
  String get usdaBody =>
      'অনেক সাধারণ খাবারের তথ্য মার্কিন কৃষি বিভাগ (USDA) থেকে নেওয়া। এই ডেটা পাবলিক ডোমেনে আছে (CC0)। USDA এই অ্যাপকে অনুমোদন বা সুপারিশ করে না।';

  @override
  String get recipesTitle => 'CaloLens-এর রেসিপি';

  @override
  String get recipesBody =>
      'ভারতীয় পদগুলোর হিসাব আমাদের নিজেদের রেসিপি এবং USDA ও যুক্তরাজ্যের ডেটার উপকরণ থেকে করা। এগুলো প্রথম খসড়া, এখনও কেউ ওজন করে মিলিয়ে দেখেননি। আপনার রান্না অনেকটাই আলাদা হতে পারে, বিশেষ করে তেলের পরিমাণে।';

  @override
  String get offBody =>
      'প্যাকেটের খাবারের তথ্য Open Food Facts ও তাদের স্বেচ্ছাসেবকদের থেকে নেওয়া, Open Database License (ODbL)-এর অধীনে। এগুলো অন্য খাবার থেকে আলাদা করে রাখা হয়।';

  @override
  String get rangesTitle => 'ক্যালোরির রেঞ্জ সম্পর্কে';

  @override
  String get rangesBody =>
      'এক বেলার খাবার দেখে নেওয়ার সময় যে রেঞ্জ দেখেন, তা একটি ধরে নেওয়া হিসাব, মেপে বের করা ত্রুটি নয়: ওজন করা খাবারে প্রায় 10%, ঘরোয়া মাপে 20%, টাইপ করা বা মুখে বলা পরিমাণে 25% এবং ছবিতে 35%।';

  @override
  String databaseVersion(String version) {
    return 'খাবারের ডেটাবেস $version';
  }

  @override
  String get softwareLicences => 'সফ্টওয়্যার লাইসেন্স';

  @override
  String get legalese => 'AGPL-3.0 লাইসেন্সের অধীনে মুক্ত সফ্টওয়্যার।';

  @override
  String get welcomeBody =>
      'ভারতীয় ও অন্যান্য খাবারের ক্যালোরি, এই ফোনে এনক্রিপ্ট করা। কোনো অ্যাকাউন্ট নেই, CaloLens-এর কোনো সার্ভার নেই।';

  @override
  String get quickMatch => 'ঝটপট খোঁজ';

  @override
  String get quickMatchBody =>
      'AI প্রোভাইডার ও ইন্টারনেট ছাড়াই, এই ফোনে ছবি দেখে পদের নাম সাজেস্ট করে। কোনটি ঠিক এবং কতটা, তা আপনি বেছে নেন।';

  @override
  String get quickMatchAskBody =>
      'ফাইলটি Hugging Face থেকে আসে এবং আপনার ফোনে একই পরিমাণ জায়গা নেয়। আপনার ডেটা সীমিত হলে Wi-Fi ব্যবহার করুন।';

  @override
  String get quickMatchFailed =>
      'ডাউনলোড থেমে গেছে। ইন্টারনেট সংযোগ দেখে নিন, তারপর যেখানে থেমেছিল সেখান থেকে চালিয়ে যান।';

  @override
  String quickMatchRemove(int mb) {
    return 'সরান ($mb MB)';
  }

  @override
  String get quickMatchUse => 'এই ফোনেই সাজেস্ট করুন';

  @override
  String get quickMatchPick => 'এর মধ্যে কোনটি?';

  @override
  String get quickMatchBroken =>
      'এই ফোনে ঝটপট খোঁজ কাজ করেনি। তার বদলে খাবারটি নাম দিয়ে খুঁজুন।';

  @override
  String get textSource =>
      'পুষ্টির তালিকা পড়া হয় PaddlePaddle-এর PP-OCRv6 দিয়ে, Apache 2.0 লাইসেন্সের অধীনে। ফোনের জন্য এটি রূপান্তর করেছে CaloLens।';

  @override
  String get quickMatchSource =>
      'ছবি থেকে সাজেশনের জন্য Google-এর SigLIP 2 ব্যবহার হয়। ফোনের জন্য এটি রূপান্তর করেছে litert-community, Apache 2.0 লাইসেন্সের অধীনে।';

  @override
  String downloaded(int percent, int mb) {
    return '$mb MB-এর $percent%';
  }

  @override
  String get startFailedTitle => 'আপনার ডায়েরি খোলেনি';

  @override
  String get startFailed =>
      'অ্যাপের ডেটা খোলার সময় কিছু সমস্যা হয়েছে। আপনার ডায়েরিতে কোনো বদল হয়নি।';

  @override
  String get startKeyLost =>
      'যে চাবি দিয়ে আপনার ডায়েরির তালা খোলে, সেটি নেই বা মিলছে না। ফোন রিস্টার্ট করলে কখনও কখনও কাজ হয়। আপনার ডায়েরির ফাইলে কোনো বদল হয়নি।';

  @override
  String get startOver => 'নতুন ডায়েরি শুরু করুন';

  @override
  String get startOverTitle => 'নতুন ডায়েরি শুরু করবেন?';

  @override
  String get startOverBody =>
      'পুরোনো ডায়েরি সরিয়ে রাখা হয়, মোছা হয় না, তবে অ্যাপ সেটি আর পড়তে পারবে না। আপনার কাছে ব্যাকআপ ফাইল থাকলে তা নতুন ডায়েরিতে ফিরিয়ে আনতে পারবেন।';

  @override
  String get addAgain => 'আবার যোগ করুন';

  @override
  String addedMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি খাবার যোগ হয়েছে',
      one: '$countটি খাবার যোগ হয়েছে',
    );
    return '$_temp0';
  }

  @override
  String addTo(String slot) {
    return '$slot হিসেবে যোগ করুন';
  }

  @override
  String chosen(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি খাবার',
      one: '$countটি খাবার',
    );
    return '$_temp0';
  }

  @override
  String lessOf(String food) {
    return '$food কমান';
  }

  @override
  String moreOf(String food) {
    return '$food বাড়ান';
  }

  @override
  String quickAdd(String food) {
    return '$food যোগ করুন';
  }

  @override
  String quickRemove(String food) {
    return '$food বাদ দিন';
  }

  @override
  String get chooseDay => 'একটি দিন বাছুন';

  @override
  String dayLogged(String day) {
    return '$day, কিছু লেখা আছে';
  }

  @override
  String get setGoalNote => 'প্রতিটি দিন মিলিয়ে দেখুন';

  @override
  String get tryExample => 'এর একটি দিয়ে দেখুন';

  @override
  String get example1 => '2টো ইডলি আর সাম্বার';

  @override
  String get example2 => 'ডাল আর 2টো রুটি';

  @override
  String get example3 => '1 প্লেট চিকেন বিরিয়ানি';

  @override
  String get log => 'লিখুন';

  @override
  String ofGrams(String grams) {
    return 'লক্ষ্য $grams g';
  }

  @override
  String get eatenToday => 'kcal আজ খেয়েছেন';

  @override
  String get eatenThen => 'kcal খেয়েছেন';

  @override
  String kcalLeft(String kcal) {
    return '$kcal kcal বাকি';
  }

  @override
  String kcalOver(String kcal) {
    return '$kcal kcal বেশি';
  }

  @override
  String goalOf(String kcal) {
    return 'লক্ষ্য $kcal';
  }

  @override
  String get offlineChoice => 'শুধু এই ফোনে';

  @override
  String get offlineChoiceNote =>
      'কিছুই পাঠানো হয় না। টাইপ করুন, খুঁজুন বা স্ক্যান করুন';

  @override
  String get aiOff => 'AI বন্ধ আছে';

  @override
  String nowInUse(String provider) {
    return '$provider চালু আছে';
  }

  @override
  String whatItGets(String provider) {
    return '$provider যা পায়';
  }

  @override
  String get whatServerGets => 'আপনার সার্ভার যা পায়';

  @override
  String get yourKey => 'আপনার API কী';

  @override
  String get yourServer => 'আপনার সার্ভার';

  @override
  String get paste => 'পেস্ট করুন';

  @override
  String get nothingToPaste =>
      'পেস্ট করার মতো কিছু নেই। আগে আপনার API কী কপি করুন।';

  @override
  String get showKey => 'API কী দেখান';

  @override
  String get hideKey => 'API কী লুকান';

  @override
  String get modelName => 'মডেলের নাম';

  @override
  String get modelNameHelp =>
      'আপনার সার্ভারের তালিকা থেকে বাছতে চাইলে খালি রাখুন';

  @override
  String get checkAndSave => 'যাচাই করে সেভ করুন';

  @override
  String get tickBoth => 'এগোতে হলে দুটি বাক্সেই টিক দিন';

  @override
  String get startDiary => 'আমার ডায়েরি শুরু করুন';

  @override
  String get quickMatchOffer => 'অফলাইনে ছবি থেকে পদের নাম';

  @override
  String get quickMatchOn => 'তৈরি, অফলাইনে কাজ করে';

  @override
  String get quickMatchStopped => 'শেষ হয়নি';

  @override
  String downloadSize(int mb) {
    return '$mb MB ডাউনলোড করুন';
  }

  @override
  String get continueDownload => 'ডাউনলোড চালিয়ে যান';

  @override
  String get quickMatchRemoveTitle => 'ঝটপট খোঁজ সরাবেন?';

  @override
  String quickMatchRemoveBody(int mb) {
    return 'আবার ব্যবহার করতে হলে $mb MB আবার ডাউনলোড করতে হবে।';
  }

  @override
  String get whatDidYouEat => 'কী খেয়েছেন?';

  @override
  String get typeHint => 'অথবা টাইপ করুন, যেমন 3টে ধোসা আর চাটনি';

  @override
  String get speakReady => 'ট্যাপ করে বলুন';

  @override
  String get speakReadyNote => 'কী খেয়েছেন, নিজের ভাষায় বলুন';

  @override
  String secondsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'আর $count সেকেন্ড বাকি',
      one: 'আর $count সেকেন্ড বাকি',
    );
    return '$_temp0';
  }

  @override
  String get writingDown => 'লেখা হচ্ছে';

  @override
  String get speakInstead => 'তার বদলে মুখে বলুন';

  @override
  String get speakSetUp => 'কী খেয়েছেন মুখে বলুন';

  @override
  String get speakAgain => 'আবার বলুন';

  @override
  String get noMicrophone => 'মাইক্রোফোন বন্ধ আছে';

  @override
  String get photoTipTitle => 'পুরো প্লেট যেন ছবিতে আসে';

  @override
  String get photoLoading => 'তৈরি করা হচ্ছে';

  @override
  String get otherPhoto => 'অন্য ছবি বাছুন';

  @override
  String get newPhoto => 'নতুন ছবি তুলুন';

  @override
  String get photoReaders => 'আপনার ছবি কে দেখবে?';

  @override
  String get photoAi => 'একটি AI প্রোভাইডার';

  @override
  String get photoAiNote =>
      'প্রতিটি খাবার ও তার পরিমাণ খুঁজে বের করে। আপনার নিজের API কী লাগবে।';

  @override
  String get searchTheFood => 'খাবার খুঁজুন';

  @override
  String get noneOfThese => 'এর কোনোটিই নয়? খুঁজুন';

  @override
  String get noFoodTitle => 'কোনো খাবার পাওয়া যায়নি';

  @override
  String get cameraClosed => 'ক্যামেরা খোলেনি';

  @override
  String get lookingUp => 'খোঁজা হচ্ছে';

  @override
  String get chooseAmount => 'পরিমাণ বেছে নিন';

  @override
  String get cameraStarting => 'ক্যামেরা চালু হচ্ছে';

  @override
  String get scannerDenied =>
      'CaloLens-এর ক্যামেরা ব্যবহারের অনুমতি নেই। ফোনের সেটিংসে অনুমতি দিন, অথবা নম্বরটি টাইপ করুন।';

  @override
  String get scannerFailed => 'আবার চেষ্টা করুন, অথবা নম্বরটি টাইপ করুন।';

  @override
  String get lightOn => 'আলো জ্বালান';

  @override
  String get lightOff => 'আলো নেভান';

  @override
  String get barcodeDigits => '8 থেকে 14টি সংখ্যা';

  @override
  String get barcodeOffTitle => 'অনলাইনে খোঁজা বন্ধ আছে';

  @override
  String get barcodeTurnOn => 'চালু করে খুঁজুন';

  @override
  String get failedKey => 'API কী কাজ করছে না';

  @override
  String get failedCredit => 'ক্রেডিট শেষ';

  @override
  String get failedBusy => 'অনুরোধ খুব বেশি';

  @override
  String get failedModel => 'অচেনা মডেল';

  @override
  String get failedNetwork => 'সংযোগ নেই';

  @override
  String get failedSlow => 'খুব বেশি সময় লেগেছে';

  @override
  String get failedSpeech => 'কোনো কথা শোনা যায়নি';

  @override
  String get failedOther => 'কাজ হয়নি';

  @override
  String quickMatchNote(int mb) {
    return 'AI বা ইন্টারনেট ছাড়াই এই ফোনে পদের নাম সাজেস্ট করে। $mb MB।';
  }

  @override
  String get quickMatchLooking => 'এই ফোনে খোঁজা হচ্ছে';

  @override
  String get kcalInMeal => 'kcal এই বেলার খাবারে';

  @override
  String foodsInMeal(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'রকম খাবার এই বেলায়',
      one: 'রকম খাবার এই বেলায়',
    );
    return '$_temp0';
  }

  @override
  String get foods => 'খাবার';

  @override
  String get mealNotSaved => 'এই বেলার খাবার সেভ হয়নি';

  @override
  String get changesNotSaved => 'বদলগুলো সেভ হয়নি';

  @override
  String get saveFailed => 'এই বেলার খাবার সেভ হয়নি। আবার চেষ্টা করুন।';

  @override
  String fatNote(String level) {
    return 'তেল বা ঘি: $level';
  }

  @override
  String ourGuess(String amount) {
    return 'আমাদের আন্দাজ: $amount';
  }

  @override
  String get otherAmount => 'অন্য';

  @override
  String get noFoodsLeft =>
      'এই বেলায় কোনো খাবার নেই। সেভ করতে একটি খাবার যোগ করুন।';

  @override
  String get searchFood => 'এটি খুঁজুন';

  @override
  String kcalFrom(String foods) {
    return 'kcal, $foods থেকে';
  }

  @override
  String leftToday(String kcal) {
    return 'আজ $kcal kcal বাকি';
  }

  @override
  String noSummary(String reason) {
    return 'এবার সারাংশ নেই। $reason';
  }

  @override
  String get stopReading => 'পড়া থামান';

  @override
  String get kcalUnit => 'kcal';

  @override
  String get searchAnyLanguage => 'যেকোনো খাবার, যেকোনো ভাষায়';

  @override
  String get searchAnyLanguageBody =>
      'ইন্টারনেট ছাড়াই খোঁজা যায়। একটি দিয়ে দেখুন:';

  @override
  String get tryEnglish => 'idli';

  @override
  String get tryMalayalam => 'ചോറ്';

  @override
  String get tryHindi => 'दाल';

  @override
  String get noResultsBody =>
      'কম অক্ষর বা অন্য বানান দিয়ে দেখুন। অথবা একবার যোগ করুন, পরের বার এখানেই পাবেন।';

  @override
  String get dishesNote =>
      'পদগুলো আমাদের নিজেদের রেসিপি থেকে নেওয়া, যা এখনও খসড়া। সাধারণ খাবারের তথ্য USDA ও যুক্তরাজ্য থেকে নেওয়া।';

  @override
  String get tagYours => 'আপনার';

  @override
  String editNamed(String food) {
    return '$food বদলান';
  }

  @override
  String get chosenFoods => 'বাছাই করা খাবার';

  @override
  String get showChosen => 'বাছাই করা খাবার দেখান';

  @override
  String takenOut(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি খাবার বাদ দেওয়া হয়েছে',
      one: '$countটি খাবার বাদ দেওয়া হয়েছে',
    );
    return '$_temp0';
  }

  @override
  String get newFood => 'নতুন খাবার';

  @override
  String get saveFood => 'খাবার সেভ করুন';

  @override
  String get foodDeleted =>
      'খাবারটি মোছা হয়েছে। ডায়েরিতে লেখা বেলার খাবার থেকে যাবে।';

  @override
  String get nameNeeded => 'খাবারটির একটি নাম দিন।';

  @override
  String get kcalNeeded => 'kcal কত, তা লিখুন।';

  @override
  String get energyIn => 'শক্তির পরিমাণ';

  @override
  String get hundredGrams => '100 g';

  @override
  String oneOf(String unit) {
    return '1 $unit';
  }

  @override
  String oneWeighs(String unit) {
    return '1 $unit ওজনে';
  }

  @override
  String get usualWeight =>
      'সাধারণত ওজন এতটাই হয়। আপনারটা আলাদা হলে বদলে দিন।';

  @override
  String get energyWorkedOut => 'প্রোটিন, কার্ব ও ফ্যাট থেকে হিসাব করা';

  @override
  String kcalTooHigh(String grams, String max) {
    return '$grams g খাবারে সর্বোচ্চ $max kcal থাকতে পারে।';
  }

  @override
  String isForOne(String unit) {
    return 'এটি 1 $unit হিসেবে';
  }

  @override
  String get macros => 'প্রোটিন, কার্ব ও ফ্যাট';

  @override
  String get optional => 'ঐচ্ছিক';

  @override
  String macrosAddUp(String kcal, String typed) {
    return 'এগুলো যোগ করলে প্রায় $kcal kcal হয়, $typed নয়।';
  }

  @override
  String useKcal(String kcal) {
    return '$kcal kcal ব্যবহার করুন';
  }

  @override
  String get brandAndMeasure => 'ব্র্যান্ড ও মাপ';

  @override
  String get brand => 'ব্র্যান্ড';

  @override
  String get trendsAverage => 'kcal, দিনে গড়ে';

  @override
  String get trendsTodayOnly => 'kcal, আজ এখনও পর্যন্ত';

  @override
  String trendsOneDay(String day) {
    return 'kcal, $day';
  }

  @override
  String nearGoal(String goal) {
    return 'আপনার $goal লক্ষ্যের কাছাকাছি।';
  }

  @override
  String underGoal(String kcal, String goal) {
    return 'আপনার $goal লক্ষ্যের চেয়ে $kcal kcal কম।';
  }

  @override
  String overGoal(String kcal, String goal) {
    return 'আপনার $goal লক্ষ্যের চেয়ে $kcal kcal বেশি।';
  }

  @override
  String betweenDays(String low, String high) {
    return 'দিন অনুযায়ী $low থেকে $high kcal-এর মধ্যে।';
  }

  @override
  String get averageSoon => 'প্রথম পুরো দিনটি শেষ হলে আপনার গড় দেখা যাবে।';

  @override
  String fromFullDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি পুরো দিনের হিসাবে।',
      one: '$countটি পুরো দিনের হিসাবে।',
    );
    return '$_temp0';
  }

  @override
  String get todayLater => 'আজকের দিন শেষ হলে তবেই হিসাবে ধরা হবে।';

  @override
  String factsSoon(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'আর $count দিন লিখুন, তাহলে চোখে পড়ার মতো বিষয়গুলো দেখতে পাবেন।',
      one: 'আর $count দিন লিখুন, তাহলে চোখে পড়ার মতো বিষয়গুলো দেখতে পাবেন।',
    );
    return '$_temp0';
  }

  @override
  String factTarget(int hit, int days) {
    return '$days দিনের মধ্যে $hit দিন লক্ষ্যে';
  }

  @override
  String factTargetNote(String goal) {
    return '$goal থেকে বড়জোর 10% কম-বেশি';
  }

  @override
  String factMore(String kcal) {
    return 'দিনে $kcal kcal বেশি';
  }

  @override
  String factLess(String kcal) {
    return 'দিনে $kcal kcal কম';
  }

  @override
  String factThanBefore(int count) {
    return 'আগের $count দিনের তুলনায়';
  }

  @override
  String get factSame => 'শক্তি প্রায় একই';

  @override
  String factAsBefore(int count) {
    return 'আগের $count দিনের মতোই';
  }

  @override
  String factWeekendMore(String kcal) {
    return 'সপ্তাহান্তে $kcal kcal বেশি';
  }

  @override
  String factWeekendLess(String kcal) {
    return 'সপ্তাহান্তে $kcal kcal কম';
  }

  @override
  String get factWeekendNote => 'সপ্তাহের অন্য দিনের তুলনায়';

  @override
  String factHighest(String day) {
    return 'সবচেয়ে বেশি $day';
  }

  @override
  String get factHighestToday => 'সবচেয়ে বেশি আজ';

  @override
  String factProtein(String grams) {
    return 'দিনে $grams g প্রোটিন';
  }

  @override
  String factProteinShort(String grams) {
    return '$grams g কম পড়েছে';
  }

  @override
  String get factProteinNear => 'আপনার লক্ষ্যের কাছাকাছি';

  @override
  String get factProteinReached => 'লক্ষ্য পূরণ হয়েছে';

  @override
  String get touchBar => 'কোনো বার ছুঁয়ে সেই দিনটি দেখুন';

  @override
  String get notLogged => 'লেখা হয়নি';

  @override
  String get todaySoFar => 'আজ এখনও পর্যন্ত';

  @override
  String get goalWord => 'লক্ষ্য';

  @override
  String get averageWord => 'গড়';

  @override
  String openDay(String day) {
    return '$day খুলুন';
  }

  @override
  String barsWords(int days, String said, int empty) {
    String _temp0 = intl.Intl.pluralLogic(
      empty,
      locale: localeName,
      other: '$empty দিন কিছু লেখা নেই।',
      one: '$empty দিন কিছু লেখা নেই।',
      zero: 'প্রতিদিন কিছু না কিছু লেখা আছে।',
    );
    return '$days দিনের বার চার্ট। $said। $_temp0';
  }

  @override
  String get averageDay => 'গড়পড়তা একটি দিন';

  @override
  String get macroShare =>
      'প্রতিটি কার্ড ততটাই ভরে, আপনার মোট শক্তির যতটা তা থেকে আসে।';

  @override
  String daysWithMeals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'দিন খাবার লেখা হয়েছে',
      one: 'দিন খাবার লেখা হয়েছে',
    );
    return '$_temp0';
  }

  @override
  String ofLastDays(int count) {
    return 'গত $count দিনের মধ্যে।';
  }

  @override
  String factInARow(int count) {
    return 'টানা $count দিন লেখা হয়েছে';
  }

  @override
  String get upToToday => 'আজ পর্যন্ত';

  @override
  String get upToYesterday => 'গতকাল পর্যন্ত';

  @override
  String factMost(String meal) {
    return '$meal সবচেয়ে বেশি বার লেখা হয়';
  }

  @override
  String onDays(int count) {
    return '$count দিন';
  }

  @override
  String mealCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count বেলার খাবার',
      one: '$count বেলার খাবার',
    );
    return '$_temp0';
  }

  @override
  String get trendsEmptyTitle => 'আপনার সপ্তাহকে চিনুন';

  @override
  String get lookBack => 'আরও আগের দিন দেখুন, অথবা এক বেলার খাবার লিখুন।';

  @override
  String get highestWord => 'সবচেয়ে বেশি যেদিন';

  @override
  String get logMeal => 'এক বেলার খাবার লিখুন';

  @override
  String nothingInDays(int count) {
    return 'গত $count দিনে কিছু নেই';
  }

  @override
  String showDays(int count) {
    return '$count দিন দেখান';
  }

  @override
  String get trendsFailed =>
      'আপনার দিনগুলো লোড হয়নি। আপনার ডায়েরিতে কোনো বদল হয়নি।';

  @override
  String get weightFailed => 'আপনার ওজন লোড হয়নি।';

  @override
  String get weightFirst => 'আপনার ওজন যোগ করুন';

  @override
  String get weightFirstNote => 'সময়ের সঙ্গে কীভাবে বদলায় দেখুন';

  @override
  String weightLess(String weight, String day) {
    return '$day তারিখের চেয়ে $weight কম';
  }

  @override
  String weightMore(String weight, String day) {
    return '$day তারিখের চেয়ে $weight বেশি';
  }

  @override
  String weightSame(String day) {
    return '$day তারিখের প্রায় সমান';
  }

  @override
  String get weightNow => 'আজকের ওজন';

  @override
  String get weightChangeToday => 'আজকের ওজন বদলান';

  @override
  String get weightSaved => 'ওজন সেভ হয়েছে';

  @override
  String get weightDeleted => 'ওজন মোছা হয়েছে';

  @override
  String weightDelete(String day) {
    return '$day তারিখের ওজন মুছুন';
  }

  @override
  String weightWords(int count, String low, String high) {
    return 'আপনার ওজনের লাইন চার্ট। $low থেকে $high-এর মধ্যে $count বার লেখা হয়েছে।';
  }

  @override
  String get goalNotSet => 'এখনও ঠিক করা হয়নি';

  @override
  String get goalIs => 'আমার দৈনিক লক্ষ্য, kcal হিসেবে';

  @override
  String get goalExample => 'একটি উদাহরণ, দিনে কত kcal';

  @override
  String get goalExampleNote => 'নিচে আপনার বয়স, উচ্চতা ও ওজন দিন।';

  @override
  String get goalExampleOwn => 'যে সংখ্যা ব্যবহার করতে চান, তা দিন।';

  @override
  String get goalOwnNote => 'এই সংখ্যা আপনি নিজে বেছেছেন।';

  @override
  String get goalSplit =>
      'সুষম একটি দিন: 20% শক্তি প্রোটিন থেকে, 50% কার্ব থেকে, 30% ফ্যাট থেকে।';

  @override
  String get forAdults => 'এই হিসাব প্রাপ্তবয়স্কদের জন্য';

  @override
  String get aboutMe => 'আমার সম্পর্কে';

  @override
  String get unitYears => 'বছর';

  @override
  String get unitKcal => 'kcal, দিনে';

  @override
  String unitHeight(String feet, String inches) {
    return 'cm ($feet ft $inches in)';
  }

  @override
  String get typeYours => 'আপনারটা এখানে দিন।';

  @override
  String typeBetween(String min, String max) {
    return '$min থেকে $max-এর মধ্যে একটি সংখ্যা দিন।';
  }

  @override
  String get aimLose => 'কমানো';

  @override
  String get aimKeep => 'একই রাখা';

  @override
  String get aimGain => 'বাড়ানো';

  @override
  String goalSaved(String kcal) {
    return 'আপনার লক্ষ্য দিনে $kcal kcal';
  }

  @override
  String get removeGoal => 'লক্ষ্য সরান';

  @override
  String get goalRemoved => 'লক্ষ্য সরানো হয়েছে';

  @override
  String get backupNote => 'ডায়েরি ফাইলে সেভ করুন, বা ফিরিয়ে আনুন';

  @override
  String get backupSave => 'সেভ করুন';

  @override
  String get backupRestore => 'ফিরিয়ে আনুন';

  @override
  String get backupHolds => 'ফাইলে যা থাকে';

  @override
  String get backupHoldsList => 'ডায়েরি ও নিজের খাবার\nলক্ষ্য ও ওজন\nসেটিংস';

  @override
  String get backupLeavesOut => 'যা থাকে না';

  @override
  String get backupLeavesOutList => 'API কী\nAI-এর ইতিহাস';

  @override
  String get restoreIntro =>
      'ব্যাকআপটি আপনার ডায়েরিতে যোগ হয়। কিছুই মোছা হয় না।';

  @override
  String get restoreAdds => 'যোগ হয়';

  @override
  String get restoreAddsList => 'বেলার খাবার ও নিজের খাবার\nলক্ষ্য ও ওজন';

  @override
  String get restoreKeeps => 'একই থাকে';

  @override
  String get restoreKeepsList =>
      'আপনার নতুন লেখা বেলার খাবার\nআপনার API কী\nআপনার ছবি';

  @override
  String get chooseBackup => 'ফাইলটি বেছে নিন';

  @override
  String get chooseOtherBackup => 'অন্য ফাইল বাছতে ট্যাপ করুন';

  @override
  String get passphraseRepeat =>
      'আরেকবার টাইপ করুন, অথবা চোখের চিহ্নে ট্যাপ করে মিলিয়ে নিন।';

  @override
  String passphraseHint(int count) {
    return '$countটি বা তার বেশি অক্ষর। ছোট একটি বাক্য হলে ভালো।';
  }

  @override
  String passphraseLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'আরও $countটি অক্ষর',
      one: 'আরও $countটি অক্ষর',
    );
    return '$_temp0';
  }

  @override
  String get passphraseGood => 'যথেষ্ট লম্বা। আরও লম্বা হলে আরও নিরাপদ।';

  @override
  String get backupLocking => 'তালা দেওয়া হচ্ছে';

  @override
  String get backupOpening => 'খোলা হচ্ছে';

  @override
  String get backupIs => 'আপনার ব্যাকআপ';

  @override
  String get backupSavedWord => 'সেভ হয়েছে';

  @override
  String backupSavedNote(String file) {
    return '$file\nফাইল ও তার পাসফ্রেজ দুটি নিরাপদ জায়গায় রাখুন।';
  }

  @override
  String mealsRestored(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'বেলার খাবার ফিরে এসেছে',
      one: 'বেলার খাবার ফিরে এসেছে',
    );
    return '$_temp0';
  }

  @override
  String get backupNothingNew =>
      'এই ব্যাকআপের সব বেলার খাবার ও নিজের খাবার আপনার ডায়েরিতে আগে থেকেই ছিল।';

  @override
  String backupUpToDate(int foods) {
    String _temp0 = intl.Intl.pluralLogic(
      foods,
      locale: localeName,
      other: ', সঙ্গে আপনার নিজের $foodsটি খাবার',
      one: ', সঙ্গে আপনার নিজের $foodsটি খাবার',
      zero: '',
    );
    return 'আপনার ডায়েরিতে এখন সব আছে$_temp0।';
  }

  @override
  String get aiSummariesOffline => 'কে লিখবে তা বেছে নিলে শুরু হবে';

  @override
  String get foodISeeMostNote => 'খোঁজার সময় এই পদগুলো আগে আসে।';

  @override
  String get aiActivityNote => 'প্রতিটি অনুরোধ, আর Sarvam AI হলে আনুমানিক খরচ';

  @override
  String get requestsSoFar => 'এই তালিকায় AI অনুরোধ';

  @override
  String get costSoFar => 'এই অনুরোধগুলোর আনুমানিক খরচ';

  @override
  String rupees(String amount) {
    return '₹$amount';
  }

  @override
  String get costNote =>
      'শুধু Sarvam-এর, ট্যাক্স ছাড়া, 2026 সালের ডিসেম্বরের দাম অনুযায়ী। আসল খরচ আপনার Sarvam অ্যাকাউন্টে দেখা যায়।';

  @override
  String get showOlder => 'আরও পুরোনো অনুরোধ দেখান';

  @override
  String get historyDeleted => 'ইতিহাস মোছা হয়েছে';

  @override
  String get historyFailed => 'তালিকাটি পড়া যায়নি।';

  @override
  String get sourcesIntro => 'সংখ্যাগুলো কোথা থেকে আসে, আর কতটা নিশ্চিত।';

  @override
  String get barcodeFoundNote => 'পাওয়া গেছে। পরিমাণ বেছে নিতে ট্যাপ করুন।';

  @override
  String goalMacros(String protein, String carbs, String fat) {
    return '$protein g প্রোটিন, $carbs g কার্ব, $fat g ফ্যাট';
  }

  @override
  String quickMatchAskTitle(int mb) {
    return '$mb MB ডাউনলোড করবেন?';
  }

  @override
  String get download => 'ডাউনলোড করুন';

  @override
  String get openingDiary => 'আপনার ডায়েরি খোলা হচ্ছে';

  @override
  String get startFailedAgain =>
      'ফোন রিস্টার্ট করে আবার চেষ্টা করুন। আপনার ডায়েরির ফাইলে কোনো বদল হয়নি।';

  @override
  String get foodGone => 'এই খাবারটি আর আপনার ফোনে নেই।';

  @override
  String get goBack => 'ফিরে যান';

  @override
  String get checkServerAndUse => 'সার্ভার যাচাই করে চালু করুন';

  @override
  String get checkingServer => 'সার্ভার যাচাই করা হচ্ছে';

  @override
  String get serverKeyStored =>
      'আপনার সার্ভার চাইলে তবেই দিন। এই ফোনের সুরক্ষিত স্টোরেজে রাখা হয়।';

  @override
  String get removeServer => 'এই সার্ভার সরান';

  @override
  String get serverRemoved => 'এই ফোন থেকে সার্ভার সরানো হয়েছে';

  @override
  String get adultConfirmed => 'আপনার বয়স 18 বা তার বেশি';

  @override
  String consented(String provider) {
    return 'এই ডেটা $provider-কে পাঠাতে আপনি সম্মতি দিয়েছেন';
  }

  @override
  String get quickMatchDamaged =>
      'ফাইলটি নষ্ট অবস্থায় এসেছে। আবার ডাউনলোড করুন।';

  @override
  String quickMatchFull(int mb) {
    return 'এই ফোনে জায়গা খুব কম। $mb MB খালি করে চালিয়ে যান।';
  }

  @override
  String get cancelDownload => 'ডাউনলোড বাতিল করুন';

  @override
  String get restoreKeepsSettings => 'আপনার সেটিংস';

  @override
  String get goalNotSaved => 'লক্ষ্য সেভ হয়নি';

  @override
  String goalSavedWeight(String kcal, String weight) {
    return 'আপনার লক্ষ্য দিনে $kcal kcal। ওজন সেভ হয়েছে: $weight।';
  }

  @override
  String get todayWord => 'আজ';

  @override
  String barsOnly(String day) {
    return 'শুধু $day খাবার লেখা হয়েছে';
  }

  @override
  String barsOneFull(String day) {
    return 'পুরো দিন শুধু একটি, $day';
  }

  @override
  String barsEnds(String high, String low) {
    return 'সবচেয়ে বেশি $high, সবচেয়ে কম $low';
  }

  @override
  String get barsSame => 'প্রতিটি পুরো দিনে একই';

  @override
  String barsMeals(int low, int high) {
    return 'দিনে $low থেকে $high বেলার খাবার';
  }

  @override
  String barsMealsSame(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count বেলার খাবার',
      one: '$count বেলার খাবার',
    );
    return 'দিনে $_temp0';
  }

  @override
  String get weightAboveZero => '0 g-এর বেশি ওজন লিখুন।';

  @override
  String get foodNotSaved => 'খাবারটি সেভ হয়নি';

  @override
  String get searching => 'খোঁজা হচ্ছে';

  @override
  String foodsFound(int count, String query) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি খাবার',
      one: '$countটি খাবার',
    );
    return '“$query” খুঁজে $_temp0 পাওয়া গেছে';
  }

  @override
  String saveMealOpen(int count) {
    return 'এই বেলার খাবার সেভ করুন, $countটি দেখা বাকি';
  }

  @override
  String get deleteMeal => 'এই বেলার খাবার মুছুন';

  @override
  String get savedMealEmpty =>
      'এই বেলায় কোনো খাবার নেই। একটি খাবার যোগ করুন বা এটি মুছে দিন।';

  @override
  String get whichMeal => 'এটি কোন বেলার খাবার?';

  @override
  String get micFailedTitle => 'মাইক্রোফোন চালু হয়নি';

  @override
  String get micStarting => 'এক মুহূর্ত';

  @override
  String get micStartingNote => 'মাইক্রোফোন চালু হচ্ছে';

  @override
  String get recordingLost =>
      'রেকর্ডিংটি ব্যবহার করা যায়নি। আবার চেষ্টা করুন, অথবা কী খেয়েছেন টাইপ করুন।';

  @override
  String get speakMore => 'মুখে বলে যোগ করুন';

  @override
  String get openPhoneSettings => 'ফোনের সেটিংস খুলুন';

  @override
  String get noCamera => 'ক্যামেরা বন্ধ আছে';

  @override
  String get cameraDenied =>
      'CaloLens-এর ক্যামেরা ব্যবহারের অনুমতি নেই। ফোনের সেটিংসে অনুমতি দিন, অথবা গ্যালারি থেকে একটি ছবি বেছে নিন।';

  @override
  String get galleryClosed => 'গ্যালারি খোলেনি';

  @override
  String get galleryFailed => 'আবার চেষ্টা করুন, অথবা একটি ছবি তুলুন।';

  @override
  String get photoStays => 'এই ফোনেই দেখা হয়। কিছুই পাঠানো হয় না।';

  @override
  String get appFailed => 'অ্যাপে কিছু সমস্যা হয়েছে। আবার চেষ্টা করুন।';

  @override
  String photoAsk(String provider) {
    return 'তার বদলে $provider-কে জিজ্ঞাসা করুন';
  }

  @override
  String dayEmpty(String day) {
    return '$day, কিছু লেখা নেই';
  }

  @override
  String dayKcal(String day, String kcal) {
    return '$day, $kcal kcal';
  }

  @override
  String dayKcalOf(String day, String kcal, String goal) {
    return '$day, $goal kcal-এর মধ্যে $kcal';
  }

  @override
  String get whatDidYouEatYesterday => 'গতকাল কী খেয়েছেন?';

  @override
  String whatDidYouEatOn(String day) {
    return '$day কী খেয়েছেন?';
  }

  @override
  String foodChanged(String food) {
    return '$food বদলানো হয়েছে';
  }

  @override
  String triedTimes(int count) {
    return '$count বার চেষ্টা করা হয়েছে।';
  }

  @override
  String get serverNeedsKey => 'আপনার সার্ভার API কী চাইছে। এখানে লিখুন।';

  @override
  String get noServerHere =>
      'এই ঠিকানায় কোনো AI পরিষেবা নেই। ঠিকানার শেষে অনেক সময় /v1 থাকে।';

  @override
  String setupNotSaved(String provider) {
    return '$provider কাজ করছে, কিন্তু এই ফোন আপনার সেটআপ সেভ করতে পারেনি। আবার চেষ্টা করুন।';
  }

  @override
  String get aiNotOpened => 'আপনার AI সেটিংস খোলেনি।';

  @override
  String get keyNotRemoved => 'API কী সরানো যায়নি।';

  @override
  String get serverNotRemoved => 'সার্ভার সরানো যায়নি।';

  @override
  String get setupNotRestored => 'ফিরিয়ে আনা যায়নি। আবার সেট আপ করুন।';

  @override
  String get backupSaveFailed =>
      'ব্যাকআপ সেভ হয়নি। আবার চেষ্টা করুন, অথবা অন্য জায়গা বেছে নিন।';

  @override
  String get backupReadFailed => 'ফাইলটি পড়া যায়নি। আবার বেছে নিন।';

  @override
  String get backupRestoreFailed =>
      'ব্যাকআপ ফিরিয়ে আনা যায়নি। কিছুই বদলানো হয়নি। আবার চেষ্টা করুন।';

  @override
  String get backupSaved => 'ব্যাকআপ সেভ হয়েছে';

  @override
  String get backupNotSaved => 'ব্যাকআপ সেভ হয়নি';

  @override
  String get backupRestored => 'ব্যাকআপ ফিরিয়ে আনা হয়েছে';

  @override
  String get backupNotRestored => 'ব্যাকআপ ফিরিয়ে আনা যায়নি';

  @override
  String get openAgain => 'খুলুন';

  @override
  String get shortcutsFailed => 'আপনার পছন্দের ও সাম্প্রতিক খাবার লোড হয়নি।';

  @override
  String foodsNotAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি খাবার যোগ হয়নি',
      one: '$countটি খাবার যোগ হয়নি',
    );
    return '$_temp0';
  }

  @override
  String get checkEstimate => 'অনুমানটি দেখে নিন';

  @override
  String withProtein(String protein) {
    return 'সঙ্গে $protein g প্রোটিন';
  }

  @override
  String get mealChanged => 'এই বেলার খাবার বদলানো হয়েছে';

  @override
  String get micLeftTitle => 'রেকর্ডিং থেমে গেছে';

  @override
  String get micLeft =>
      'অ্যাপ থেকে বেরোলে বা স্ক্রিন বন্ধ হলে রেকর্ডিং শেষ হয়ে যায়। কিছুই পাঠানো হয়নি।';

  @override
  String get setupLeft => 'সেটআপ সেভ হয়নি';

  @override
  String get photosTitle => 'খাবারের ছবি';

  @override
  String get photosNote => 'যেসব খাবারের ছবি তুলেছেন, সব এখানে';

  @override
  String get photosEmpty => 'এখনও কোনো ছবি নেই';

  @override
  String get photosEmptyBody =>
      'ছবি দিয়ে এক বেলার খাবার লিখুন, পরে এখানে ফিরে দেখতে পাবেন।';

  @override
  String get photosOff => 'ছবি রেখে দেওয়া হচ্ছে না';

  @override
  String get photosOffBody =>
      'এটি চালু করলে, যেসব বেলার খাবার আপনি লেখেন তার ছবি এই ফোনেই থেকে যায়।';

  @override
  String get photosFailed => 'আপনার ছবিগুলো পড়া যায়নি।';

  @override
  String get photosWhere =>
      'আপনার ছবিগুলো শুধু এই ফোনেই আছে। চাইলে ব্যাকআপে এগুলোও নেওয়া যায়।';

  @override
  String get photosDeleteAll => 'সব ছবি মুছুন';

  @override
  String get photosDeleteAllTitle => 'খাবারের সব ছবি মুছবেন?';

  @override
  String get photosDeleteAllBody =>
      'আপনার বেলার খাবার ও তার ক্যালোরি থেকে যাবে। ছবিগুলো আর ফিরিয়ে আনা যাবে না।';

  @override
  String get photosDeleted => 'সব ছবি মোছা হয়েছে';

  @override
  String get photosNotDeleted => 'ছবিগুলো মোছা যায়নি। আবার চেষ্টা করুন।';

  @override
  String get photoDelete => 'ছবি মুছুন';

  @override
  String get photoDeleted => 'ছবি মোছা হয়েছে';

  @override
  String get photoNotDeleted => 'ছবিটি মোছা যায়নি। আবার চেষ্টা করুন।';

  @override
  String get photoKept => 'ছবি সেভ হয়েছে';

  @override
  String get photoKeptNote => 'আপনার খাবারের সব ছবি দেখুন';

  @override
  String get photoOpen => 'আপনার খাবারের ছবি, খুলুন';

  @override
  String photoOf(int n, int count) {
    return 'ছবি $n, মোট $count';
  }

  @override
  String get engineTitle => 'ইঞ্জিন';

  @override
  String get engineQuestion => 'কে কী করে?';

  @override
  String get engineIntro =>
      'CaloLens-এর নিজের কোনো সার্ভার বা AI নেই। আপনার বেছে নেওয়া প্রোভাইডারদের কাছে আপনার অ্যাকাউন্ট দিয়েই এটি কাজ করে, আর প্রতিটি কাজ আলাদা প্রোভাইডারকে দেওয়া যায়।';

  @override
  String get readAgain => 'পড়ে সম্মতি দিন';

  @override
  String get setupTitle => 'আপনার API কী অনুযায়ী সাজেশন';

  @override
  String get setupBest => 'সেরা ফল';

  @override
  String get setupLow => 'সবচেয়ে কম দাম';

  @override
  String get setupOne => 'একটিই কোম্পানি';

  @override
  String get setupOneNote => 'আপনি যাকে বাছবেন, সবকিছু তাকেই পাঠানো হয়';

  @override
  String setupOnly(String provider) {
    return 'শুধু $provider';
  }

  @override
  String get setupOwn => 'নিজের মতো সাজানো';

  @override
  String setupAll(String provider) {
    return '$provider: সব কাজ।';
  }

  @override
  String setupAllBut(String provider, String jobs) {
    return '$provider: $jobs বাদে সব কাজ।';
  }

  @override
  String setupPart(String provider, String jobs) {
    return '$provider: $jobs।';
  }

  @override
  String setupRest(String provider) {
    return '$provider: বাকি সব কাজ।';
  }

  @override
  String andJoin(String first, String last) {
    return '$first ও $last';
  }

  @override
  String get jobsTitle => 'প্রতিটি কাজ';

  @override
  String get jobsUnderstand => 'খাবার চেনা';

  @override
  String get jobsDecide => 'ঠিক খাবার ও পরিমাণ বাছা';

  @override
  String get jobsTell => 'আপনাকে জানানো';

  @override
  String modelBy(String model, String provider) {
    return '$model, $provider';
  }

  @override
  String get keysTitle => 'আপনার API কী';

  @override
  String get keyReady => 'API কী সেভ করা আছে';

  @override
  String get googleNote => 'ছবি, কথা ও পড়ে শোনানো';

  @override
  String get googleData =>
      'Google-এর শর্তে বলা আছে, এই পরিষেবা পেশাদার বা ব্যবসায়িক ব্যবহারের জন্য, সাধারণ ভোক্তাদের জন্য নয়, এবং শুধু প্রাপ্তবয়স্কদের জন্য। ফ্রি API কী ব্যবহার করলে Google আপনার ছবি এবং কথা বা লেখা তাদের প্রোডাক্ট উন্নত করতে কাজে লাগাতে পারে, এবং মানুষ সেগুলো পড়তে পারে। বিলিং চালু থাকলে তা করে না। ইউরোপীয় অর্থনৈতিক অঞ্চল (EEA), সুইজারল্যান্ড ও যুক্তরাজ্যে বিলিং চালু করা আবশ্যক। সম্মতি দেওয়ার আগে শর্তগুলো পড়ে নিন।';

  @override
  String get readTerms => 'শর্তগুলো পড়ুন';

  @override
  String get whichKey => 'কোন API কী নেব?';

  @override
  String get whichKeySarvam =>
      'একটি API কী: Sarvam AI সব কাজ করে এবং ভারতীয় ভাষার জন্য তৈরি। শুধু এই প্রোভাইডারকেই আমরা সত্যিকারের খাবার দিয়ে পরীক্ষা করেছি।';

  @override
  String get whichKeyGoogle =>
      'একটি API কী: Google-ও সব কাজ করে এবং তাদের ফ্রি প্ল্যান আছে। ফ্রি API কী ব্যবহার করলে, আপনি যা পাঠান তা Google কাজে লাগাতে পারে এবং মানুষ তা পড়তে পারে।';

  @override
  String get whichKeyTwo =>
      'দুটি API কী: Sarvam AI ও Google। Google ছবি দেখে, বাকি কাজ Sarvam AI করে।';

  @override
  String get whichKeyOthers =>
      'এখানে OpenAI দিয়ে পড়ে শোনানো যায় না, আর Anthropic দিয়ে কথা শোনা বা বলা কোনোটিই হয় না। দুটিই Sarvam AI বা Google-এর পাশাপাশি সবচেয়ে ভালো কাজ করে।';

  @override
  String get whichKeyHonest =>
      'এই পরামর্শের ভিত্তি দুটি: প্রোভাইডাররা নিজেদের মডেল সম্পর্কে যা বলে, আর Sarvam AI নিয়ে আমাদের নিজেদের পরীক্ষা। কোন প্রোভাইডার ছবি কেমন চেনে, তা আমরা তুলনা করে দেখিনি।';

  @override
  String get howTitle => 'CaloLens কীভাবে কাজ করে';

  @override
  String get howNote => 'ছবি থেকে সংখ্যা, ধাপে ধাপে';

  @override
  String get jobPhotoAbout =>
      'আপনার ছবি দেখে প্রতিটি খাবারের নাম ও পরিমাণ বলে।';

  @override
  String get jobTextAbout =>
      'আপনি যা টাইপ করেছেন বা বলেছেন তা পড়ে খাবারের নাম বলে। খাবারের তালিকায় নেই এমন খাবারের অনুমানও দেয়।';

  @override
  String get jobPhotoDecisionAbout =>
      'ছবিটি আবার দেখে ছোট ছোট প্রশ্নের উত্তর দেয়। তালিকার কোন খাবার এটি? কতটা? কতটা তেল? নিশ্চিত না হলে অ্যাপ আপনাকে জিজ্ঞাসা করে।';

  @override
  String get jobTextDecisionAbout =>
      'আপনার কথা বা লেখা আবার পড়ে ছোট ছোট প্রশ্নের উত্তর দেয়। তালিকার কোন খাবার এটি? কতটা তেল? নিশ্চিত না হলে অ্যাপ আপনাকে জিজ্ঞাসা করে।';

  @override
  String get jobSummaryAbout =>
      'সেভ করা বেলার খাবার নিয়ে কয়েকটি বাক্য লেখে, শুধু আপনার নিশ্চিত করা সংখ্যা থেকে।';

  @override
  String get jobSpeechAbout => 'আপনি যা বলেন তা লিখে নেয়।';

  @override
  String get jobVoiceAbout => 'আপনাকে সারাংশ পড়ে শোনায়।';

  @override
  String get jobPhotoOff => 'খাবার আপনি বেছে নেন, অথবা ঝটপট খোঁজ সাজেস্ট করে';

  @override
  String get jobTextOff => 'এই ফোনের সহজ কিছু নিয়ম দিয়ে খাবার খোঁজা হয়';

  @override
  String get jobDecisionOff =>
      'সহজ কিছু নিয়ম দিয়ে বাছা হয়, আর অ্যাপ আপনাকে বেশি প্রশ্ন করে';

  @override
  String get jobSummaryOff => 'অ্যাপ সাদামাটা একটি লাইন লেখে';

  @override
  String get jobSpeechOff => 'বলার বদলে আপনি টাইপ করেন';

  @override
  String get jobVoiceOff => 'পড়ে শোনানো হয় না';

  @override
  String jobIsOff(String job) {
    return '$job: বন্ধ';
  }

  @override
  String jobNowBy(String job, String model) {
    return '$job: $model';
  }

  @override
  String get withoutAi => 'AI ছাড়া';

  @override
  String get moreProviders => 'আরও প্রোভাইডার';

  @override
  String get addKey => 'আপনার API কী যোগ করুন';

  @override
  String get addServer => 'সার্ভারের ঠিকানা যোগ করুন';

  @override
  String get suggested => 'সাজেস্ট করা';

  @override
  String get freeTier => 'ফ্রি প্ল্যান';

  @override
  String get traitStrongest => 'সবচেয়ে দক্ষ, তবে ধীর ও বেশি দামি';

  @override
  String get traitBalanced => 'সব দিক মিলিয়ে ভালো';

  @override
  String get traitFast => 'দ্রুত, দামও কম';

  @override
  String get traitDecides => 'বাছাইয়ের জন্য তৈরি, কতটা নিশ্চিত তা-ও বলে';

  @override
  String get traitIndian => 'ভারতীয় ভাষার জন্য তৈরি';

  @override
  String priceTokens(String input, String output) {
    return 'পাঠাতে $input, উত্তরে $output';
  }

  @override
  String priceTokensIn(String input) {
    return 'পাঠাতে $input, উত্তর ফ্রি';
  }

  @override
  String priceMinute(String price) {
    return 'মিনিটে $price';
  }

  @override
  String priceCharacters(String price) {
    return '1,000 অক্ষরে $price';
  }

  @override
  String get priceNote =>
      '2026 সালের ডিসেম্বরের ঘোষিত দাম, ট্যাক্স ছাড়া। আজকের দাম আপনার প্রোভাইডারের নিজস্ব পাতায় পাবেন।';

  @override
  String get openaiNoVoice =>
      'OpenAI তাদের পড়ে শোনানোর মডেলগুলো 6 জানুয়ারি 2027 তারিখে বন্ধ করে দিচ্ছে, তাই CaloLens সেগুলো রাখেনি।';

  @override
  String cannotDo(String provider) {
    return 'এই কাজের জন্য $provider কোনো মডেল দেয় না।';
  }

  @override
  String otherModelsOf(String provider) {
    return '$provider: আরও মডেল';
  }

  @override
  String modelCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nটি মডেল',
      one: '$nটি মডেল',
    );
    return '$_temp0';
  }

  @override
  String get otherModelsNote =>
      'আজ আপনার প্রোভাইডারের তালিকায় আছে। CaloLens-এ এগুলো কেউ পরীক্ষা করেননি।';

  @override
  String get loadingModels => 'আজকের মডেলগুলো খোঁজা হচ্ছে';

  @override
  String get listNotLoaded =>
      'আজকের তালিকা লোড হয়নি। অ্যাপের এই ভার্সন যে মডেলগুলো চেনে, সেগুলো এখানে আছে।';

  @override
  String get serverNoList => 'এই সার্ভার তার মডেলের কোনো তালিকা দেয়নি।';

  @override
  String get modelGone => 'প্রোভাইডারের তালিকায় আর নেই। অন্য একটি বেছে নিন।';

  @override
  String get modelNameServer => 'আপনার সার্ভারে নামটি ঠিক যেমন আছে';

  @override
  String get useIt => 'ব্যবহার করুন';

  @override
  String get pickMainModel => 'কোন মডেল?';

  @override
  String get speakNotSet =>
      'কথাকে লেখায় বদলানোর জন্য এখনও কেউ নেই। কে করবে বেছে নিন।';

  @override
  String get placePhone => 'এই ফোনে';

  @override
  String get placeProvider => 'প্রোভাইডারকে পাঠানো';

  @override
  String get placeYou => 'আপনি';

  @override
  String get mapTable => 'খাবারের তালিকা';

  @override
  String get mapMaths => 'হিসাব';

  @override
  String get mapDiary => 'ডায়েরি';

  @override
  String get mapPhoto => 'ছবি';

  @override
  String get mapVoice => 'ভয়েস';

  @override
  String get mapWordsIn => 'লেখা';

  @override
  String mapWords(String providers) {
    return 'একটি আঁকা ছবি। আপনি ফোনকে একটি ছবি, আপনার ভয়েস বা লেখা দেন। খাবারের তালিকা, হিসাব ও ডায়েরি ফোনেই থাকে। ফোন $providers-কে সাহায্য করতে বলে আর উত্তরে লেখা পায়।';
  }

  @override
  String get mapWordsOffline =>
      'একটি আঁকা ছবি। আপনি ফোনকে একটি ছবি, আপনার ভয়েস বা লেখা দেন। খাবারের তালিকা, হিসাব ও ডায়েরি ফোনেই থাকে। ফোন থেকে কিছুই বাইরে যায় না।';

  @override
  String get mapNote =>
      'বাইরে যায় একটি ছবি, আপনার ভয়েস বা লেখা। ফিরে আসে নাম, বাছাই ও বাক্য। ক্যালোরির হিসাব ফোন নিজেই করে।';

  @override
  String get mapNoteOffline =>
      'এখন ফোন থেকে কিছুই বাইরে যায় না। API কী থাকলে নিচে একটি প্রোভাইডার দেখা যেত।';

  @override
  String get howHeadline => 'AI খাবার চেনে। হিসাব করে ফোন।';

  @override
  String get howIntro =>
      'প্লেটে কী আছে তা AI ভালো চিনতে পারে, কিন্তু তাতে কত ক্যালোরি তা ভালো জানে না। তাই CaloLens তার কাছে নাম ও বাছাই চায়, আর সংখ্যাগুলো খুঁজে নেয় খাবারের তালিকা থেকে।';

  @override
  String get howSteps => 'এক বেলার খাবার, ধাপে ধাপে';

  @override
  String jobIs(String what, String who) {
    return '$what: $who';
  }

  @override
  String get how1 => 'আপনি খাবার দেখান';

  @override
  String get how1Note => 'ছবি, ভয়েস বা দু-একটি কথা দিয়ে।';

  @override
  String get how1Photo =>
      'ফোন ছবিটি ছোট করে এবং কোথায় তোলা হয়েছে সেই তথ্য বাদ দেয়।';

  @override
  String get how1Voice =>
      'একটি রেকর্ডিং সর্বোচ্চ 30 সেকেন্ডের হয় এবং পাঠানোর ঠিক পরেই ফোন থেকে মুছে যায়।';

  @override
  String get how1Other =>
      'নাম দিয়ে খোঁজা, বারকোড ও সাম্প্রতিক খাবারের জন্য AI একেবারেই লাগে না।';

  @override
  String get how1Scan =>
      'প্যাকেটের পুষ্টির তালিকা ফোনেই পড়া হয়। সেভ করার আগে আপনি সংখ্যাগুলো ছবির সঙ্গে মিলিয়ে নেন।';

  @override
  String get how2 => 'খাবারগুলোর নাম জানা যায়';

  @override
  String get how2Note => 'AI খাবার দেখে বলে, যেমন, “ডাল তড়কা, 1 বাটি”।';

  @override
  String get how2More =>
      'AI পায় ছবি বা কথা, সেটি দিনের কোন বেলার খাবার, আর আপনার বেছে নেওয়া রান্নার ধরন। উত্তরে জানায় নাম, পরিমাণ এবং খাবারটি কীভাবে রান্না হয়েছে।';

  @override
  String get how3 => 'ফোন সেগুলো খুঁজে নেয়';

  @override
  String get how3Note =>
      '13,000-এর বেশি খাবারের একটি তালিকায়, যা অ্যাপের মধ্যেই আছে।';

  @override
  String get how3More =>
      'বেশির ভাগই মার্কিন কৃষি বিভাগের খাবারের ডেটা থেকে নেওয়া। ভারতীয় পদগুলো আমাদের নিজেদের রেসিপি, একই ডেটা থেকে হিসাব করা এবং এখনও ওজন করে মিলিয়ে দেখা হয়নি।';

  @override
  String get how3Names =>
      'বেশ কয়েকটি ভারতীয় ভাষার নাম দিয়েও পদ খুঁজে পাওয়া যায়, ইন্টারনেট সংযোগ ছাড়াই।';

  @override
  String get how3Missing =>
      'কোনো খাবার তালিকায় না থাকলে আপনি AI-কে অনুমান করতে বলতে পারেন। এমন সংখ্যার পাশে সবসময় লেখা থাকে যে এটি AI-এর অনুমান।';

  @override
  String get how4 => 'সবচেয়ে মানানসইটি বাছা হয়';

  @override
  String get how4Note =>
      'ডাল তড়কা, নাকি ডাল মাখানি? এক বাটি, নাকি দুই? AI বেছে নেয়।';

  @override
  String get how4More =>
      'AI শুধু তালিকার খাবার, পরিমাণ ও তেলের চারটি মাত্রার মধ্যে থেকেই বাছতে পারে। প্রতিটি বাছাইয়ের সঙ্গে সে কতটা নিশ্চিত, তা-ও জানায়।';

  @override
  String get how4Judge =>
      'বাছাইয়ের জন্য তৈরি মডেল সম্ভাবনার সত্যিকারের হিসাব দেয়। অন্য যেকোনো মডেল কতটা নিশ্চিত তা শুধু আন্দাজ করে, তাই তখন অ্যাপ আপনাকে বেশি বার জিজ্ঞাসা করে।';

  @override
  String get how5 => 'বাকিটা আপনি বলেন';

  @override
  String get how5Note => 'যা নিশ্চিত নয়, তা একটি ছোট প্রশ্ন হয়ে আসে।';

  @override
  String get how5More =>
      'সেভ করার আগে আপনি প্রতিটি খাবার ও প্রতিটি পরিমাণ বদলাতে পারেন। আপনি সেভ না করা পর্যন্ত কিছুই সেভ হয় না।';

  @override
  String get how6 => 'ফোন হিসাব করে';

  @override
  String get how6Note => 'খাবারের 100 g-তে যা আছে, তাকে ওজন দিয়ে গুণ করে।';

  @override
  String get how6Hidden =>
      'আপনি সংখ্যা লুকিয়ে রেখেছেন, তাই এখানে কোনো উদাহরণ দেখানো হচ্ছে না।';

  @override
  String how6Sum(String portion, String food, String per100, String kcal) {
    return '$food, $portion: 100 g-তে $per100 kcal হলে মোট $kcal kcal।';
  }

  @override
  String get how6Oil =>
      'তেল ও ঘিয়ে সবচেয়ে বেশি তফাত হয়, আর এগুলোই চোখে দেখে বোঝা সবচেয়ে কঠিন। একই ডালে তেল বা ঘি:';

  @override
  String get how7 => 'ডায়েরিতে থেকে যায়';

  @override
  String get how7Note => 'এনক্রিপ্ট করা, আর শুধু এই ফোনেই।';

  @override
  String get how7More =>
      'কোনো অ্যাকাউন্ট নেই, অন্য কোথাও কোনো কপিও নেই। ব্যাকআপ হলো একটি ফাইল যা আপনি নিজে তৈরি করেন।';

  @override
  String get how8 => 'আপনি সারাংশ পান';

  @override
  String get how8Note =>
      'আপনার ভাষায় কয়েকটি বাক্য, আর তা পড়ে শোনানোর একটি কণ্ঠ।';

  @override
  String get how8More =>
      'AI শুধু আপনার নিশ্চিত করা সংখ্যাগুলো পায়। তার লেখায় অন্য কোনো সংখ্যা বা অন্য ভাষা থাকলে অ্যাপ সেটি ফেলে দেয় এবং নিজেই সাদামাটা একটি লাইন লেখে।';

  @override
  String get howLeaves => 'ফোন থেকে যা বাইরে যায়';

  @override
  String get leavesPhoto => 'খাবারের একটি ছবি';

  @override
  String get leavesVoice => 'আপনার ভয়েস';

  @override
  String get leavesWords => 'আপনার কথা বা লেখা';

  @override
  String get leavesNumbers =>
      'সারাংশের জন্য এক বেলার খাবারের ক্যালোরি ও পুষ্টির হিসাব, আর আপনার লক্ষ্য';

  @override
  String get leavesNobody => 'এখানেই থাকে';

  @override
  String get howLimits => 'এটি যা পারে না';

  @override
  String get howLimit1 =>
      'ছবিতে তেল, চিনি বা নিচে কী আছে তা দেখা যায় না। তাই অ্যাপ জিজ্ঞাসা করে।';

  @override
  String get howLimit2 =>
      'বাড়ির রান্না কখনওই হুবহু তালিকার পদের মতো হয় না। আরও কাছাকাছি হিসাব পেতে খাবারটি একবার ওজন করে নিজের খাবার হিসেবে সেভ করুন।';

  @override
  String get howLimit3 =>
      'AI খাবারের ভুল নাম বলতে পারে, আর তা-ও নিশ্চিত সুরে। সেভ করার আগে নামগুলো দেখে নিন।';

  @override
  String sureWords(int share) {
    return 'AI $share শতাংশ পর্যন্ত নিশ্চিত হলে অ্যাপ আপনাকে জিজ্ঞাসা করে। তার বেশি হলে নিজেই বেছে নেয়, আর তখনও আপনি তা বদলাতে পারেন।';
  }

  @override
  String sureBelow(int share) {
    return '$share%-এর কম নিশ্চিত: আপনাকে জিজ্ঞাসা করা হয়';
  }

  @override
  String sureAbove(int share) {
    return '$share% বা বেশি: আপনার হয়ে বেছে নেওয়া হয়';
  }

  @override
  String get priceNoteTokens =>
      '“পাঠাতে” ও “উত্তরে” লেখা দাম দশ লক্ষ টোকেনের জন্য। টোকেন হলো শব্দ বা ছবির ছোট ছোট টুকরো।';

  @override
  String get appLanguage => 'অ্যাপের ভাষা';

  @override
  String get languageAuto => 'ফোনের ভাষা অনুযায়ী';

  @override
  String get languageBeta => 'বিটা';

  @override
  String get languageChanges =>
      'আপনি যে ভাষা বাছেন, তাতে অ্যাপের লেখা, আমাদের ভারতীয় পদের নাম ও খাবারের সারাংশ বদলে যায়। অন্য খাবারের নাম ইংরেজিতেই থাকে।';

  @override
  String languageSummaryStays(String language) {
    return 'সারাংশ $language ভাষাতেই থাকবে। অ্যাপের এই ভাষায় এখনও সারাংশ পাওয়া যায় না।';
  }

  @override
  String get languageByAi =>
      'এই অনুবাদগুলো AI-এর লেখা, এই ভাষাগুলো যাঁদের মাতৃভাষা তাঁদের কেউ এখনও এগুলো দেখে দেননি। বিটা লেখা ভাষাগুলোয় সম্ভবত ভুল বেশি আছে।';

  @override
  String get languageReport => 'ভুল জানান';

  @override
  String dishName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'roti': 'রুটি (চাপাটি)',
      'ghee_roti': 'ঘি মাখানো রুটি',
      'paratha': 'সাদা পরোটা',
      'aloo_paratha': 'আলু পরোটা',
      'naan': 'নান',
      'poori': 'পুরি',
      'jeera_rice': 'জিরা রাইস',
      'veg_pulao': 'ভেজ পোলাও',
      'chicken_biryani': 'চিকেন বিরিয়ানি',
      'veg_biryani': 'ভেজ বিরিয়ানি',
      'khichdi': 'মুগ ডালের খিচুড়ি',
      'dal_tadka': 'ডাল তড়কা',
      'dal_makhani': 'ডাল মাখানি',
      'rajma': 'রাজমা মশলা',
      'chole': 'ছোলে (চানা মশলা)',
      'kadhi': 'কঢ়ি',
      'palak_paneer': 'পালক পনির',
      'paneer_butter_masala': 'পনির বাটার মশলা',
      'matar_paneer': 'মটর পনির',
      'aloo_gobi': 'আলু ফুলকপির তরকারি',
      'aloo_sabzi': 'আলুর তরকারি',
      'bhindi_masala': 'ভিন্ডি মশলা',
      'baingan_bharta': 'বেগুন ভর্তা',
      'chicken_curry': 'চিকেন কারি',
      'butter_chicken': 'বাটার চিকেন',
      'tandoori_chicken': 'তন্দুরি চিকেন',
      'mutton_curry': 'মাটন কারি',
      'raita': 'শসার রায়তা',
      'chicken_65': 'চিকেন 65',
      'poha': 'চিঁড়ের পোহা',
      'samosa': 'শিঙাড়া (সামোসা)',
      'pakora': 'পেঁয়াজি',
      'parippu_vada': 'ডালের বড়া (পরিপ্পু বড়া)',
      'dhokla': 'ধোকলা',
      'besan_chilla': 'বেসনের চিল্লা',
      'pav_bhaji': 'পাও ভাজি (শুধু ভাজি)',
      'masala_omelette': 'মশলা অমলেট',
      'gulab_jamun': 'গুলাব জামুন',
      'kheer': 'চালের পায়েস',
      'gajar_halwa': 'গাজরের হালুয়া',
      'sooji_halwa': 'সুজির হালুয়া',
      'besan_ladoo': 'বেসনের লাড্ডু',
      'masala_chai_sugar': 'দুধ চা, চিনি দেওয়া',
      'masala_chai_plain': 'দুধ চা, চিনি ছাড়া',
      'sweet_lassi': 'মিষ্টি লস্যি',
      'buttermilk': 'নোনতা ঘোল (ছাস)',
      'idli': 'ইডলি',
      'dosa': 'সাদা ধোসা',
      'masala_dosa': 'মশলা ধোসা',
      'uttapam': 'পেঁয়াজ উত্তাপম',
      'medu_vada': 'মেদু বড়া',
      'upma': 'সুজির উপমা',
      'ven_pongal': 'ভেন পোঙ্গল',
      'sambar': 'সাম্বার',
      'rasam': 'রসম',
      'coconut_chutney': 'নারকেলের চাটনি',
      'lemon_rice': 'লেমন রাইস',
      'curd_rice': 'দই ভাত',
      'puttu': 'পুট্টু',
      'kadala_curry': 'কাডালা কারি (কালো ছোলা)',
      'appam': 'আপ্পাম',
      'idiyappam': 'ইডিয়াপ্পাম',
      'vegetable_stew': 'কেরালার ভেজ স্টু',
      'avial': 'আভিয়াল',
      'cabbage_thoran': 'বাঁধাকপির থোরান',
      'beans_thoran': 'বিনসের থোরান',
      'kerala_parotta': 'কেরালা পরোটা',
      'kerala_fish_curry': 'কেরালার ফিশ কারি',
      'fish_fry': 'মাছ ভাজা',
      'beef_ularthiyathu': 'কেরালার বিফ ফ্রাই',
      'egg_curry': 'ডিমের কারি',
      'pazham_pori': 'পাকা কলার ভাজা (পাজম পোরি)',
      'banana_chips': 'কেরালার কলার চিপস',
      'semiya_payasam': 'সিমাইয়ের পায়েস',
      'filter_coffee_sugar': 'ফিল্টার কফি, চিনি দেওয়া',
      'filter_coffee_plain': 'ফিল্টার কফি, চিনি ছাড়া',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get changeAmount => 'পরিমাণ বদলান';

  @override
  String get activityWalks => 'কিছুটা হাঁটাহাঁটি বা হালকা খেলাধুলা';

  @override
  String get activityFeet =>
      'অনেকটা সময় দাঁড়িয়ে বা হেঁটে কাটে, অথবা বেশির ভাগ দিন খেলাধুলা';

  @override
  String get activityJob => 'শারীরিক পরিশ্রমের কাজ বা কঠিন খেলাধুলা';

  @override
  String get activityHardest => 'শারীরিক পরিশ্রমের কাজ আর কঠিন খেলাধুলা, দুটোই';

  @override
  String get activityNote => 'ওয়েট ট্রেনিং বাদ দিয়ে। সেটি এর পরের প্রশ্ন।';

  @override
  String get weightTraining => 'ওয়েট ট্রেনিং';

  @override
  String get trainingAge => 'কত দিন ধরে ট্রেনিং করছি';

  @override
  String get trainingUnder2 => '2 বছরের কম';

  @override
  String get training2to5 => '2 থেকে 5 বছর';

  @override
  String get trainingOver5 => '5 বছরের বেশি';

  @override
  String get aimLoseFat => 'ফ্যাট কমানো';

  @override
  String get aimBoth => 'দুটোই';

  @override
  String get aimMuscle => 'পেশি বাড়ানো';

  @override
  String get aimBothNote =>
      'ওজন একই, তবে ফ্যাট কম আর পেশি বেশি। যাঁরা সবে শুরু করছেন এবং যাঁদের শরীরে ফ্যাট বেশি, তাঁদের ক্ষেত্রে এটি সবচেয়ে ভালো কাজ করে।';

  @override
  String get paceGentle => 'ধীরে';

  @override
  String get paceSteady => 'মাঝারি';

  @override
  String get paceFast => 'দ্রুত';

  @override
  String loseAbout(String weight, String percent) {
    return 'সপ্তাহে প্রায় $weight কমানো, আপনার সম্ভবত যতটা শক্তি খরচ হয় তার চেয়ে $percent% কম খেয়ে।';
  }

  @override
  String gainAbout(String weight, String percent) {
    return 'সপ্তাহে প্রায় $weight বাড়ানো, আপনার সম্ভবত যতটা শক্তি খরচ হয় তার চেয়ে $percent% বেশি খেয়ে।';
  }

  @override
  String get gainFastNote =>
      'একটি ছোট গবেষণা থেকে মনে হয়, দ্রুত ওজন বাড়ালে মূলত ফ্যাটই বাড়ে। অনেকের জন্য ধীরে বাড়ানোই যথেষ্ট।';

  @override
  String get bodyFat => 'শরীরের ফ্যাট';

  @override
  String bodyFatEstimated(String percent) {
    return 'প্রায় $percent%, অনুমান';
  }

  @override
  String bodyFatTape(String percent) {
    return 'প্রায় $percent%, ফিতের মাপ থেকে';
  }

  @override
  String bodyFatOwn(String percent) {
    return '$percent%, আপনার দেওয়া সংখ্যা';
  }

  @override
  String bodyFatDrawn(String percent) {
    return 'প্রায় $percent%, আঁকা ছবি থেকে';
  }

  @override
  String get fromEstimate => 'অনুমান';

  @override
  String get fromTape => 'ফিতের মাপ';

  @override
  String get fromDrawing => 'আঁকা ছবি';

  @override
  String get bodyFatWhy =>
      'প্রোটিনের হিসাব করতে লক্ষ্যে আপনার ফ্যাট বাদ দেওয়া ওজন ধরা হয়।';

  @override
  String get bodyFatEstimateNote =>
      'আপনার উচ্চতা, ওজন, বয়স ও লিঙ্গ থেকে হিসাব করা। সূত্রটি ইউরোপের মানুষদের নিয়ে তৈরি, তাই ভারতীয়দের ক্ষেত্রে ফল প্রায়ই আসলের চেয়ে কম আসে। ফিতে দিয়ে মাপা আরও ভালো।';

  @override
  String get tapeHelp =>
      'গলা: কণ্ঠমণির (গলার সামনের উঁচু অংশ) ঠিক নিচে। কোমর: পুরুষদের নাভি বরাবর, মহিলাদের সবচেয়ে সরু জায়গায়। হিপ: সবচেয়ে চওড়া জায়গায়। ফিতে সমান করে গায়ে লাগিয়ে রাখুন, তবে আঁটসাঁট করবেন না।';

  @override
  String get tapeWrong =>
      'এই সংখ্যাগুলো একে অন্যের সঙ্গে মিলছে না। আরেকবার মেপে দেখুন।';

  @override
  String get bodyFatOwnNote =>
      'স্ক্যান বা ওজন মাপার মেশিন থেকে পাওয়া। বাড়ির মেশিনে ফল কয়েক শতাংশ পয়েন্ট কম-বেশি হতে পারে।';

  @override
  String get drawingNote =>
      'যেটি দেখতে সবচেয়ে বেশি আপনার মতো, সেটি বাছুন। এটি শুধুই মোটামুটি একটা আন্দাজ।';

  @override
  String bodyDrawing(String percent) {
    return 'প্রায় $percent% ফ্যাট আছে এমন শরীরের রেখাচিত্র';
  }

  @override
  String useBodyFat(String percent) {
    return '$percent% ব্যবহার করুন';
  }

  @override
  String get waist => 'কোমর';

  @override
  String get neck => 'গলা';

  @override
  String get hips => 'হিপ';

  @override
  String get unitPercent => 'শতাংশ';

  @override
  String get editMacros => 'প্রোটিন, কার্ব, ফ্যাট';

  @override
  String macroPart(String percent, String grams, String unit) {
    return 'শক্তির $percent%\nপ্রতি $unit ওজনে $grams g';
  }

  @override
  String macroPartShort(String percent) {
    return 'শক্তির $percent%';
  }

  @override
  String energyStays(String kcal) {
    return 'দিনের মোট $kcal kcal-ই থাকে। একটির পরিমাণ বদলালে অন্য একটি কমে বা বাড়ে।';
  }

  @override
  String get backToSuggested => 'সাজেস্ট করা পরিমাণে ফিরুন';

  @override
  String get noteProteinLow =>
      'বেশির ভাগ প্রাপ্তবয়স্কের যতটা প্রোটিন দরকার, এটি তার চেয়ে কম।';

  @override
  String get noteProteinHigh =>
      'বেশির ভাগ মানুষের ক্ষেত্রে এর চেয়ে বেশি প্রোটিনে বাড়তি কোনো লাভ হয় না।';

  @override
  String get noteFatLow =>
      'ফ্যাট থেকে 20%-এর কম শক্তি এলে শরীরে প্রয়োজনীয় ফ্যাট ও ভিটামিনের অভাব হতে পারে।';

  @override
  String get noteFatHigh =>
      'এতটা ফ্যাট খেলে কার্বের জন্য জায়গা কমে যায়, অথচ ট্রেনিং ও রোজকার কাজকর্ম কার্বের শক্তিতেই চলে।';

  @override
  String get goalTapMacro => 'কোনো পরিমাণ বদলাতে সেটিতে ট্যাপ করুন।';

  @override
  String get goalLifterProtein =>
      'প্রোটিন বেশি, কারণ আপনি ওয়েট ট্রেনিং করেন। কোনো পরিমাণ বদলাতে সেটিতে ট্যাপ করুন।';

  @override
  String get goalOwnMacros =>
      'এই পরিমাণগুলো আপনি বদলেছেন। আবার বদলাতে কোনো একটিতে ট্যাপ করুন।';

  @override
  String get goalAskDoctor =>
      'কিডনির রোগ বা ডায়াবেটিস থাকলে, প্রোটিন বেশি খাওয়ার বা কার্বের পরিমাণ বদলানোর আগে ডাক্তারের পরামর্শ নিন।';

  @override
  String get warnLean =>
      'আপনার শরীরে ফ্যাট এমনিতেই কম। আরও কমালে পেশি কমে যেতে পারে ও স্বাস্থ্যের ক্ষতি হতে পারে।';

  @override
  String get moreCarbs => 'ট্রেনিংয়ের দিনে বেশি কার্ব';

  @override
  String moreCarbsNote(String training, String rest) {
    return 'ট্রেনিংয়ের দিনে $training kcal, অন্য দিনে $rest kcal';
  }

  @override
  String get trainingDaysName => 'ট্রেনিংয়ের দিন';

  @override
  String get unitAWeek => 'সপ্তাহে';

  @override
  String get workout => 'ওয়ার্কআউট';

  @override
  String workoutGoOn(String name) {
    return 'চালিয়ে যান: $name';
  }

  @override
  String workoutToday(String name) {
    return 'আজ: $name';
  }

  @override
  String setsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nটি সেট',
      one: '$nটি সেট',
    );
    return '$_temp0';
  }

  @override
  String minutesShort(String n) {
    return '$n মিনিট';
  }

  @override
  String get workoutRunning => 'চলছে';

  @override
  String get startWorkout => 'শুরু করুন';

  @override
  String get continueWorkout => 'চালিয়ে যান';

  @override
  String get finishWorkout => 'ওয়ার্কআউট শেষ করুন';

  @override
  String get repeatLast => 'আগেরটাই আবার করুন';

  @override
  String get emptyWorkout => 'খালি ওয়ার্কআউট';

  @override
  String get emptyWorkoutNote => 'করতে করতে ব্যায়াম বেছে নিন';

  @override
  String get nextWorkout => 'আপনার প্ল্যানে এর পরে';

  @override
  String get otherWorkouts => 'অথবা অন্য একটি';

  @override
  String get plans => 'প্ল্যান';

  @override
  String get plansNote =>
      'কোনো প্ল্যান মেনে চলতে সেটিতে ট্যাপ করুন। প্রতিটিই আপনি বদলাতে পারেন।';

  @override
  String get planFullBody => 'পুরো শরীর';

  @override
  String get planFullBodyNote =>
      'সপ্তাহে 3 দিন, জিমে। যাঁরা সবে শুরু করছেন, তাঁদের জন্য ভালো।';

  @override
  String get planUpperLower => 'শরীরের ওপর ও নিচের অংশ';

  @override
  String get planUpperLowerNote =>
      'সপ্তাহে 4 দিন, জিমে। যাঁরা কয়েক মাস ট্রেনিং করেছেন, তাঁদের জন্য।';

  @override
  String get planPushPull => 'পুশ, পুল, পা';

  @override
  String get planPushPullNote =>
      'সপ্তাহে 6 দিন, জিমে। যাঁদের অভিজ্ঞতা ও সময় আছে, তাঁদের জন্য।';

  @override
  String get planHome => 'বাড়িতে';

  @override
  String get planHomeNote =>
      'সপ্তাহে 3 দিন, নিজের শরীরের ওজন, একটি ব্যাকপ্যাক ও একটি চেয়ার দিয়ে।';

  @override
  String get ownPlan => 'আমার নিজের প্ল্যান';

  @override
  String get ownPlanNote => 'প্রতিটি ব্যায়াম নিজে বেছে নিন';

  @override
  String get sessionUpper => 'শরীরের ওপরের অংশ';

  @override
  String get sessionLower => 'শরীরের নিচের অংশ';

  @override
  String get sessionPush => 'পুশ';

  @override
  String get sessionPull => 'পুল';

  @override
  String get sessionLegs => 'পা';

  @override
  String planFollowed(String name) {
    return 'এখন এই প্ল্যান মেনে চলছেন: $name';
  }

  @override
  String get planStopped => 'এখন কোনো প্ল্যান মেনে চলছেন না';

  @override
  String get planDeleted => 'প্ল্যান মোছা হয়েছে';

  @override
  String get deletePlan => 'প্ল্যান মুছুন';

  @override
  String get copyPlan => 'প্ল্যান কপি করুন';

  @override
  String copyName(String name) {
    return '$name (কপি)';
  }

  @override
  String editPlan(String name) {
    return '$name বদলান';
  }

  @override
  String get planName => 'নাম';

  @override
  String get workoutName => 'নাম';

  @override
  String get addWorkout => 'ওয়ার্কআউট যোগ করুন';

  @override
  String get removeWorkout => 'এই ওয়ার্কআউট সরান';

  @override
  String get workoutRemoved => 'ওয়ার্কআউট সরানো হয়েছে';

  @override
  String get addExercise => 'ব্যায়াম যোগ করুন';

  @override
  String get exercises => 'ব্যায়াম';

  @override
  String get searchExercise => 'ব্যায়াম খুঁজুন';

  @override
  String get noEquipment => 'সরঞ্জাম ছাড়া';

  @override
  String ownExercise(String name) {
    return '“$name” যোগ করুন';
  }

  @override
  String get ownExerciseNote => 'আপনার নিজের ব্যায়াম হিসেবে';

  @override
  String get ownExerciseMuscle => 'এটি কোন পেশির জন্য?';

  @override
  String get ownExerciseKind => 'কোনটি লিখে রাখবেন?';

  @override
  String get kindLoad => 'ওজন';

  @override
  String get kindBody => 'কতবার';

  @override
  String get kindHold => 'সেকেন্ড';

  @override
  String get kindCardio => 'মিনিট';

  @override
  String get muscleChest => 'বুক';

  @override
  String get muscleBack => 'পিঠ';

  @override
  String get muscleShoulders => 'কাঁধ';

  @override
  String get muscleBiceps => 'বাইসেপস';

  @override
  String get muscleTriceps => 'ট্রাইসেপস';

  @override
  String get muscleQuads => 'ঊরুর সামনের দিক';

  @override
  String get muscleHamstrings => 'ঊরুর পেছনের দিক';

  @override
  String get muscleGlutes => 'নিতম্ব';

  @override
  String get muscleCalves => 'কাফ মাসল';

  @override
  String get muscleCore => 'কোর';

  @override
  String get muscleCardio => 'কার্ডিও';

  @override
  String muscleAlso(String main, String others) {
    return '$main, সঙ্গে সাহায্য করে $others';
  }

  @override
  String repsShort(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n বার',
      one: '$n বার',
    );
    return '$_temp0';
  }

  @override
  String secondsShort(String n) {
    return '$n সেকেন্ড';
  }

  @override
  String extraWeightShort(String weight) {
    return '+$weight';
  }

  @override
  String get extraWeight => 'বাড়তি ওজন';

  @override
  String setNumber(String n) {
    return 'সেট $n';
  }

  @override
  String rangeReps(String low, String high) {
    return '$low থেকে $high বার';
  }

  @override
  String rangeSeconds(String low, String high) {
    return '$low থেকে $high সেকেন্ড';
  }

  @override
  String rangeMinutes(String low, String high) {
    return '$low থেকে $high মিনিট';
  }

  @override
  String get heavierNote =>
      'গতবার আপনি প্রতিটি সেটে যতবার করার কথা, ততবারই করেছেন। আজ ওজন একটু বেশি।';

  @override
  String get addSet => 'সেট যোগ করুন';

  @override
  String get deleteSet => 'এই সেট মুছুন';

  @override
  String get setDeleted => 'সেট মোছা হয়েছে';

  @override
  String exerciseRemoved(String name) {
    return '$name সরানো হয়েছে';
  }

  @override
  String removeExercise(String name) {
    return '$name সরান';
  }

  @override
  String setDone(String n, String name, String amount) {
    return '$name, সেট $n, $amount';
  }

  @override
  String changeSet(String n, String name) {
    return '$name, সেট $n বদলান';
  }

  @override
  String workoutSaved(String sets) {
    return 'ওয়ার্কআউট সেভ হয়েছে: $sets';
  }

  @override
  String get workoutNothing => 'কোনো সেট করা হয়নি, তাই কিছু সেভ হয়নি';

  @override
  String get workoutDeleted => 'ওয়ার্কআউট মোছা হয়েছে';

  @override
  String get deleteWorkout => 'ওয়ার্কআউট মুছুন';

  @override
  String get workoutNotInGoal =>
      'ট্রেনিংয়ে খরচ হওয়া শক্তি আপনার খাওয়ার পরিমাণে যোগ করা হয় না। আপনার দৈনিক লক্ষ্যে ট্রেনিংয়ের দিনের জন্য আলাদা ঘর আছে।';

  @override
  String get workoutCare =>
      'কোথাও ব্যথা লাগলে থামুন। কোনো অসুখ বা চোট থাকলে, অথবা অন্তঃসত্ত্বা অবস্থায়, শুরু করার আগে ডাক্তারের পরামর্শ নিন।';

  @override
  String get workoutNoExercises => 'প্রথম ব্যায়ামটি যোগ করুন';

  @override
  String get sets => 'সেট';

  @override
  String get least => 'সর্বনিম্ন';

  @override
  String get most => 'সর্বোচ্চ';

  @override
  String get workoutFailed => 'আপনার ওয়ার্কআউটগুলো লোড হয়নি।';

  @override
  String get workoutGone => 'এই ওয়ার্কআউটটি আর নেই।';

  @override
  String get trainingTitle => 'ট্রেনিং';

  @override
  String trainingCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nটি ওয়ার্কআউট',
      one: '$nটি ওয়ার্কআউট',
    );
    return '$_temp0';
  }

  @override
  String get setsPerWeek => 'সপ্তাহে প্রতি পেশির সেট';

  @override
  String setsRangeNote(String low, String high) {
    return 'দুটি রেখা $low থেকে $high সেট বোঝায়, যা আপনার জন্য ভালো পরিমাণ। যে পেশি শুধু সাহায্য করে, তার সেট অর্ধেক ধরা হয়।';
  }

  @override
  String muscleSets(String muscle, String sets) {
    return '$muscle: সপ্তাহে $sets সেট';
  }

  @override
  String get progress => 'অগ্রগতি';

  @override
  String progressLoad(String unit) {
    return 'একবারে সবচেয়ে বেশি যত ওজন তুলতে পারবেন তার অনুমান, $unit হিসেবে';
  }

  @override
  String get progressReps => 'এক সেটে সবচেয়ে বেশি কতবার';

  @override
  String get progressSeconds => 'সবচেয়ে লম্বা সেট, সেকেন্ডে';

  @override
  String get progressMinutes => 'সবচেয়ে লম্বা সেশন, মিনিটে';

  @override
  String get progressSoon =>
      'এই ব্যায়াম নিয়ে দ্বিতীয় ওয়ার্কআউটের পর রেখাটি শুরু হবে।';

  @override
  String get chooseExercise => 'ব্যায়াম';

  @override
  String progressWords(String n, String low, String high) {
    return '$nটি ওয়ার্কআউট, $low থেকে $high';
  }

  @override
  String get weightMissing => 'ওজন লিখুন';

  @override
  String get checkIn => 'অগ্রগতি যাচাই';

  @override
  String checkInFrom(String day) {
    return 'আপনার পরের অগ্রগতি যাচাইয়ের দিন: $day।';
  }

  @override
  String checkInNeeds(String days, String first, String second) {
    return 'আপনার লক্ষ্য কাজ করছে কি না, CaloLens প্রতি দুই সপ্তাহে তা দেখে দিতে পারে। এর জন্য গত 14 দিনের মধ্যে 10 দিনের খাবার (এখন $days) এবং প্রতি সপ্তাহে 4 দিন সকালের ওজন (এখন $first ও $second) লেখা থাকা দরকার।';
  }

  @override
  String get checkInKeep => 'এভাবেই চালিয়ে যান';

  @override
  String get checkInLess => 'একটু কম খান';

  @override
  String get checkInMore => 'একটু বেশি খান';

  @override
  String get checkInMove => 'একটু বেশি নড়াচড়া করুন';

  @override
  String get checkInMeet => 'আগে লক্ষ্য পূরণ করুন';

  @override
  String get checkInNumbers => 'আপনার গত দুই সপ্তাহ';

  @override
  String checkInDown(String weight) {
    return 'এক সপ্তাহে আপনার গড় ওজন $weight কমেছে।';
  }

  @override
  String checkInUp(String weight) {
    return 'এক সপ্তাহে আপনার গড় ওজন $weight বেড়েছে।';
  }

  @override
  String get checkInSame => 'আপনার গড় ওজন একই আছে।';

  @override
  String checkInWaist(String length) {
    return 'আপনার কোমরের মাপ $length কমেছে।';
  }

  @override
  String get checkInWhyKeep =>
      'এটি আপনার লক্ষ্যের সঙ্গে মেলে, তাই কিছু বদলানোর দরকার নেই।';

  @override
  String get checkInWhyStuck =>
      'আপনি লক্ষ্য পূরণ করেছেন, কিন্তু তাতে ওজন প্রায় কমছে না। প্রোটিন একই থাকবে, কার্ব ও ফ্যাট একটু কমবে।';

  @override
  String get checkInWhyGain =>
      'পেশি যত দ্রুত বাড়তে পারে, এটি তার চেয়ে দ্রুত। প্রোটিন একই থাকবে, কার্ব ও ফ্যাট একটু কমবে।';

  @override
  String get checkInWhyKeepLess =>
      'আপনি ওজন প্রায় একই রাখতে চান। প্রোটিন একই থাকবে, কার্ব ও ফ্যাট একটু কমবে।';

  @override
  String get checkInWhyFast =>
      'এটি এত দ্রুত যে পেশিও কমে যেতে পারে। একটু বেশি খেলে পেশি ধরে রাখতে সাহায্য হয়।';

  @override
  String get checkInWhySlow =>
      'পেশি তেমন বাড়ানোর পক্ষে এটি খুবই ধীর। একটু বেশি খেলে সাহায্য হয়।';

  @override
  String get checkInWhyMove =>
      'আপনার লক্ষ্য এমনিতেই সবচেয়ে কম নিরাপদ পরিমাণে আছে। দিনে প্রায় 2,000 পা বেশি হেঁটে দেখুন, অথবা সপ্তাহে দুবার 30 মিনিট করে আরামে হাঁটুন।';

  @override
  String checkInWhyMeet(String eaten, String goal) {
    return 'আপনি দিনে $eaten kcal খেয়েছেন, আর আপনার লক্ষ্য $goal। লক্ষ্য বদলানোর আগে দুই সপ্তাহ তার আরও কাছাকাছি থাকার চেষ্টা করুন।';
  }

  @override
  String get checkInAverage => 'গড় ওজন';

  @override
  String checkInWeights(String before, String after) {
    return 'আগে $before, পরে $after';
  }

  @override
  String get checkInEaten => 'দিনে খেয়েছেন';

  @override
  String get checkInUses => 'আপনার শরীর দিনে খরচ করে, প্রায়';

  @override
  String checkInSet(String kcal) {
    return 'লক্ষ্য $kcal kcal করুন';
  }

  @override
  String get checkInStay => 'আমার লক্ষ্য একই রাখুন';

  @override
  String get checkInNote =>
      'আপনি যা লিখেছেন, তা থেকে এই ফোনেই হিসাব করা। এটি অনুমান, চিকিৎসার পরামর্শ নয়।';

  @override
  String get waistAdd => 'আপনার কোমরের মাপ যোগ করুন';

  @override
  String get waistNote =>
      'পুরুষদের নাভি বরাবর, মহিলাদের সবচেয়ে সরু জায়গায়। সকালে, মাসে একবার বা দুবার।';

  @override
  String waistSaved(String length) {
    return 'কোমরের মাপ সেভ হয়েছে: $length';
  }

  @override
  String waistOn(String length, String day) {
    return '$length, $day';
  }

  @override
  String learnedKcal(String kcal) {
    return 'এর মধ্যে দিনে $kcal kcal ধরা আছে, যা আপনার অগ্রগতি যাচাই থেকে জানা গেছে।';
  }

  @override
  String get guides => 'গাইড';

  @override
  String get guide => 'গাইড';

  @override
  String get guidesIntro =>
      'খাওয়া ও ট্রেনিং নিয়ে ছোট ছোট লেখা, সঙ্গে সেগুলোর পেছনের গবেষণা।';

  @override
  String guideMinutes(String n) {
    return 'পড়তে $n মিনিট';
  }

  @override
  String get guideStudies => 'এই লেখার পেছনের গবেষণা';

  @override
  String get guideNext => 'এর পরে';

  @override
  String get guideBoth => 'ফ্যাট কমানো ও পেশি বাড়ানো';

  @override
  String get guideCalories => 'ক্যালোরি কীভাবে কাজ করে';

  @override
  String get guideProtein => 'ভারতীয় খাবার থেকে প্রোটিন';

  @override
  String get guideCarbsFat => 'কার্ব ও ফ্যাট';

  @override
  String get guideAround => 'ওয়ার্কআউটের আগে ও পরে খাওয়া';

  @override
  String get guideTraining => 'কীভাবে ট্রেনিং করবেন';

  @override
  String get guideCardio => 'কার্ডিও ও হাঁটা';

  @override
  String get guideSleep => 'ঘুম ও মানসিক চাপ';

  @override
  String get guideSupplements => 'সাপ্লিমেন্ট';

  @override
  String get guideProgress => 'অগ্রগতি মাপা';

  @override
  String get guidesNote => 'খাওয়া, ট্রেনিং, ঘুম ও আরও অনেক কিছু';

  @override
  String get foodPictures => 'খাবারের ছবি ডাউনলোড করুন';

  @override
  String get foodPicturesNote =>
      'ছোট ছবিগুলো একসঙ্গে আসে, তাই আপনি কী খান তা কেউ জানতে পারে না। আপনি কোনো খাবার খুললে তার বড় ছবিটি লোড হয়।';

  @override
  String pictureBy(String author, String licence) {
    return 'ছবি: $author, $licence';
  }

  @override
  String get pictureCredits => 'ছবিগুলো কারা তুলেছেন';

  @override
  String get pictureCreditsIntro =>
      'ছবিগুলো Wikimedia Commons-এর স্বেচ্ছাসেবকদের থেকে নেওয়া। এগুলো ছোট করা হয়েছে, আর কয়েকটির ধার কেটে বাদ দেওয়া হয়েছে। লাইসেন্স দেখতে কোনো ছবিতে ট্যাপ করুন।';

  @override
  String get leavesFood => 'আপনি কোন খাবারের ছবি খোলেন';

  @override
  String get foodDatabase => 'খাবারের ডেটাবেস';

  @override
  String get foodDatabaseNote => 'প্রতিটি খাবার, তার সংখ্যা ও ছবি';

  @override
  String get allFoods => 'সব খাবার';

  @override
  String foodCount(int count, String shown) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$shownটি খাবার',
      one: '$countটি খাবার',
    );
    return '$_temp0';
  }

  @override
  String get foodSources => 'উৎস';

  @override
  String get foodSourcesNote =>
      'দুটি উৎসে একই খাবার থাকলে, তালিকায় যেটি উপরে আছে খোঁজার সময় সেটিই দেখানো হয়। ডায়েরিতে লেখা বেলার খাবার যেমন আছে তেমনই থাকে।';

  @override
  String get yourFoods => 'আপনার খাবার';

  @override
  String get yourFoodsNote => 'সবসময় চালু, সবসময় প্রথমে';

  @override
  String get indianDishes => 'ভারতীয় পদ';

  @override
  String get packagedFoods => 'প্যাকেটের খাবার';

  @override
  String get sourceUsdaLong => 'USDA-র খাবারের তথ্য';

  @override
  String moveUp(String name) {
    return '$name উপরে সরান';
  }

  @override
  String moveDown(String name) {
    return '$name নিচে সরান';
  }

  @override
  String get pictures => 'ছবি';

  @override
  String get picturesAll => 'সব ছবি এই ফোনে রাখুন';

  @override
  String picturesAllNote(String mb) {
    return '$mb MB, Wi-Fi-তে করাই ভালো। নতুন ছবি নিজে থেকেই আসবে।';
  }

  @override
  String picturesComing(String here, String total) {
    return '$totalটির মধ্যে $hereটি এসে গেছে';
  }

  @override
  String picturesHere(String total, String mb) {
    return '$totalটি ছবির সব এসে গেছে, $mb MB';
  }

  @override
  String get picturesStopped =>
      'ডাউনলোড থেমে গেছে। ইন্টারনেট সংযোগ দেখে নিন, তারপর আবার চেষ্টা করুন।';

  @override
  String get picturesLook => 'নতুন ছবি আছে কি না দেখুন';

  @override
  String get picturesFresh => 'নতুন ছবি এসে গেছে';

  @override
  String get picturesSame => 'আপনার কাছে সবচেয়ে নতুন ছবিই আছে';

  @override
  String get picturesFailed => 'ছবি লোড হয়নি। ইন্টারনেট সংযোগ দেখে নিন।';

  @override
  String get picturesDelete => 'বড় ছবি মুছুন';

  @override
  String get picturesDeleted => 'বড় ছবি মোছা হয়েছে';

  @override
  String get nutrientsShown => 'যেসব পুষ্টি উপাদান দেখাবে';

  @override
  String get nutrientsShownNote =>
      'প্রোটিন, কার্ব ও ফ্যাট ছাড়াও। এগুলোর কয়েকটির তথ্য অনেক খাবারের ক্ষেত্রে নেই।';

  @override
  String get sugar => 'চিনি';

  @override
  String get satFat => 'স্যাচুরেটেড ফ্যাট';

  @override
  String get sodium => 'সোডিয়াম';

  @override
  String get filter => 'ফিল্টার';

  @override
  String get filterAll => 'সব';

  @override
  String get filterEdited => 'বদলানো';

  @override
  String get filterHidden => 'লুকানো';

  @override
  String filtersOn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি ফিল্টার',
      one: '$countটি ফিল্টার',
    );
    return '$_temp0';
  }

  @override
  String get filterClear => 'ফিল্টার সরান';

  @override
  String filterShow(int count, String shown) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$shownটি খাবার দেখান',
      one: '$countটি খাবার দেখান',
      zero: 'কোনো খাবার নেই',
    );
    return '$_temp0';
  }

  @override
  String get foodKind => 'খাবারের ধরন';

  @override
  String get foodSource => 'উৎস';

  @override
  String get foodOrder => 'সাজানোর ক্রম';

  @override
  String get orderName => 'নাম';

  @override
  String get orderKcal => 'বেশি ক্যালোরি আগে';

  @override
  String get orderProtein => 'বেশি প্রোটিন আগে';

  @override
  String get kindFlatbread => 'রুটি ও ধোসা';

  @override
  String get kindBread => 'পাউরুটি';

  @override
  String get kindGrain => 'ভাত ও শস্য';

  @override
  String get kindCurry => 'ডাল ও তরকারি';

  @override
  String get kindMeat => 'মাংস';

  @override
  String get kindFish => 'মাছ';

  @override
  String get kindEgg => 'ডিম';

  @override
  String get kindDairy => 'দুধ ও দই';

  @override
  String get kindVegetable => 'শাকসবজি';

  @override
  String get kindFruit => 'ফল';

  @override
  String get kindNut => 'বাদাম ও বীজ';

  @override
  String get kindSweet => 'মিষ্টি';

  @override
  String get kindSnack => 'স্ন্যাকস';

  @override
  String get kindFastFood => 'ফাস্ট ফুড';

  @override
  String get kindHotDrink => 'চা ও কফি';

  @override
  String get kindDrink => 'ঠান্ডা পানীয়';

  @override
  String get kindFat => 'তেল ও ঘি';

  @override
  String get kindOther => 'অন্যান্য';

  @override
  String get noFoodsHere => 'এখানে কিছু নেই';

  @override
  String get noFoodsYours =>
      'আপনি নিজে যেসব খাবার যোগ করেন, সেগুলো এখানে থাকে।';

  @override
  String get noFoodsEdited =>
      'কোনো খাবারের সংখ্যা, নাম বা ছবি বদলাতে সেটি খুলে “খাবারের তথ্য বদলান”-এ ট্যাপ করুন।';

  @override
  String get noFoodsFavourites =>
      'কোনো খাবারের তারায় ট্যাপ করলে সেটি এখানে পাবেন।';

  @override
  String get noFoodsHidden =>
      'আপনি যেসব খাবার লুকান, সেগুলো সব তালিকা ও খোঁজা থেকে সরে গিয়ে এখানে থাকে।';

  @override
  String get noFoodsFilter =>
      'কোনো খাবার মিলছে না। কম ফিল্টার বা অন্য শব্দ দিয়ে দেখুন।';

  @override
  String get noData => 'তথ্য নেই';

  @override
  String get hideFood => 'লুকান';

  @override
  String get unhideFood => 'আবার দেখান';

  @override
  String get foodHidden =>
      'লুকানো হয়েছে। ডায়েরিতে লেখা বেলার খাবার থেকে যাবে।';

  @override
  String get foodShown => 'খাবারটি আবার দেখা যাবে';

  @override
  String get addToMeal => 'কোনো বেলায় যোগ করুন';

  @override
  String get backToOriginal => 'আসলটিতে ফিরুন';

  @override
  String get originalBack => 'আসলটি ফিরে এসেছে';

  @override
  String get similarFood => 'একই রকম একটি খাবার';

  @override
  String updateOldMeals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'পুরোনো $count বেলার খাবারে অন্য সংখ্যা আছে।',
      one: 'পুরোনো $count বেলার খাবারে অন্য সংখ্যা আছে।',
    );
    return '$_temp0';
  }

  @override
  String get updateOldMealsYes => 'আপডেট করুন';

  @override
  String oldMealsUpdated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count বেলার খাবার আপডেট হয়েছে',
      one: '$count বেলার খাবার আপডেট হয়েছে',
    );
    return '$_temp0';
  }

  @override
  String get picture => 'ছবি';

  @override
  String get pictureTake => 'ছবি তুলুন';

  @override
  String get pictureChoose => 'অ্যাপ থেকে বাছুন';

  @override
  String get pictureNone => 'ছবি ছাড়া';

  @override
  String get pictureUsual => 'অ্যাপের নিজের ছবি';

  @override
  String get pictureYours => 'আপনার ছবি';

  @override
  String get searchPictures => 'ছবি খুঁজুন';

  @override
  String get searchPackaged => 'অনলাইনে প্যাকেটের খাবার খুঁজুন';

  @override
  String get searchPackagedNote => 'শুধু এই শব্দটি Open Food Facts-এ পাঠায়';

  @override
  String packagedNone(String query) {
    return 'Open Food Facts-এ “$query” নামে সম্পূর্ণ তথ্যসহ কোনো প্রোডাক্ট নেই।';
  }

  @override
  String get packagedBusy =>
      'Open Food Facts-এ এখন খুব বেশি খোঁজা হচ্ছে। এক মিনিট পরে আবার চেষ্টা করুন।';

  @override
  String get ukBody =>
      'অনেক খাবারের তথ্য যুক্তরাজ্য সরকারের প্রকাশিত McCance and Widdowson’s Composition of Foods থেকে নেওয়া। এতে Open Government Licence v3.0-এর অধীনে লাইসেন্স করা সরকারি ক্ষেত্রের তথ্য আছে। যুক্তরাজ্য এই অ্যাপকে অনুমোদন বা সুপারিশ করে না। এর কার্বের হিসাবে ফাইবার ধরা নেই, USDA-র হিসাবে ধরা আছে।';

  @override
  String howToDo(String name) {
    return '$name কীভাবে করবেন';
  }

  @override
  String figureOf(String name, String muscles) {
    return '$name-এর ছবি। $muscles।';
  }

  @override
  String get worksMost => 'সবচেয়ে বেশি কাজ';

  @override
  String get helps => 'সাহায্য';

  @override
  String get youNeed => 'যা লাগবে';

  @override
  String get gearDumbbell => 'ডাম্বেল';

  @override
  String get gearBarbell => 'বারবেল';

  @override
  String get gearMachine => 'মেশিন বা কেব্‌ল';

  @override
  String get stopFigure => 'ছবির নড়াচড়া থামান';

  @override
  String get playFigure => 'ছবির নড়াচড়া দেখান';

  @override
  String get figureStart => 'শুরু';

  @override
  String get figureEnd => 'শেষ';

  @override
  String get tipsUnchecked =>
      'ছবি ও পরামর্শগুলো CaloLens-এর তৈরি। এখনও কোনো প্রশিক্ষক এগুলো যাচাই করেননি।';

  @override
  String get tipsInEnglish => 'পরামর্শগুলো আপাতত শুধু ইংরেজি ও হিন্দিতে আছে।';

  @override
  String get logScan => 'স্ক্যান';

  @override
  String get scanTitle => 'প্যাকেট স্ক্যান করুন';

  @override
  String get scanPoint => 'বারকোড বা পুষ্টির তালিকা';

  @override
  String get scanPointTable => 'পুষ্টির তালিকার দিকে ধরুন';

  @override
  String get scanReading => 'তালিকা পড়া হচ্ছে, ফোন স্থির রাখুন';

  @override
  String get scanReadingPhoto => 'ছবি পড়া হচ্ছে';

  @override
  String get scanReadTable => 'তার বদলে তালিকা পড়ুন';

  @override
  String get scanNowTable => 'এবার পুষ্টির তালিকা';

  @override
  String get scanNotFound =>
      'Open Food Facts-এ এই বারকোড এখনও নেই। পুষ্টির তালিকার দিকে ধরুন। তাহলে খাবারটি আপনার নিজের খাবার হিসেবে থাকবে, পরে আবার ব্যবহার করতে পারবেন।';

  @override
  String get scanNoValues =>
      'Open Food Facts-এ এই প্রোডাক্ট আছে, কিন্তু এর পুষ্টির মান নেই বা ভুল। প্যাকেটের পুষ্টির তালিকার দিকে ধরুন।';

  @override
  String get scanTableOffline =>
      'অথবা পুষ্টির তালিকার দিকে ধরুন। এটি ইন্টারনেট ছাড়াই চলে।';

  @override
  String get scanType => 'মানগুলো টাইপ করুন';

  @override
  String get scanUnclear => 'তালিকাটি পড়া কঠিন';

  @override
  String get scanUnclearTip => 'ফোন কাছে ও সোজা ধরুন, আলোর ঝলক এড়িয়ে।';

  @override
  String scanMissing(String names) {
    return 'পাওয়া যায়নি: $names।';
  }

  @override
  String get scanNoTable => 'কোনো পুষ্টির তালিকা পাওয়া যায়নি';

  @override
  String get scanNoTableTip =>
      'ছবিতে পুরো তালিকাটি থাকতে হবে। লেখা ইংরেজিতে ও স্পষ্ট হতে হবে।';

  @override
  String scanReadWith(String provider) {
    return '$provider দিয়ে পড়ুন';
  }

  @override
  String scanAsking(String provider) {
    return '$provider তালিকাটি পড়ছে';
  }

  @override
  String get scanTableRead => 'তালিকা পড়া হয়ে গেছে';

  @override
  String get scanNumber => 'অথবা বারকোড টাইপ করুন';

  @override
  String get scanAgain => 'আবার স্ক্যান করুন';

  @override
  String get scanTableOpen => 'সংখ্যাগুলো যাচাই করতে ট্যাপ করুন।';

  @override
  String get scanPrivacy =>
      'তালিকা এই ফোনেই পড়া হয়। শুধু বারকোড নম্বরটি পাঠানো হয়, Open Food Facts-এ। সেখানকার তথ্য স্বেচ্ছাসেবকদের দেওয়া, তাই লেবেলের সঙ্গে মিলিয়ে নিন।';

  @override
  String get scanRowNote => 'পুষ্টির তালিকা থেকে এই ফর্ম ভরে দেয়';

  @override
  String get labelPhoto => 'পুষ্টির তালিকা';

  @override
  String get labelPhotoOpen => 'পুষ্টির তালিকার ছবি, খুলুন';

  @override
  String get labelCompare => 'সংখ্যাগুলো ছবির সঙ্গে মিলিয়ে নিন।';

  @override
  String labelDoubts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ছবির সঙ্গে মিলিয়ে নিন। $countটি সংখ্যা যাচাই করতে হবে।',
      one: 'ছবির সঙ্গে মিলিয়ে নিন। 1টি সংখ্যা যাচাই করতে হবে।',
    );
    return '$_temp0';
  }

  @override
  String get labelCheck => 'যাচাই করুন';

  @override
  String get labelNotRead => 'পড়া যায়নি। টাইপ করুন।';

  @override
  String get hundredMl => '100 ml';

  @override
  String get frontPhoto => 'সামনের দিকের ছবি';

  @override
  String get frontNoName =>
      'নাম পড়া যায়নি। তবে ছবিটি এখন এই খাবারের ছবি হিসেবে থাকবে।';

  @override
  String get units => 'মাপের একক';

  @override
  String get unitsMetric => 'মেট্রিক';

  @override
  String get unitsUs => 'আমেরিকান';

  @override
  String get lockBackup => 'পাসফ্রেজ দিয়ে তালা দিন';

  @override
  String get lockBackupOn =>
      'যিনি পাসফ্রেজ জানেন, শুধু তিনিই ফাইলটি খুলতে পারবেন।';

  @override
  String get lockBackupOff => 'ফাইলটি যাঁর কাছে থাকবে, তিনিই পড়তে পারবেন।';

  @override
  String get backupPhotos => 'খাবারের ছবি যোগ করুন';

  @override
  String backupPhotosNote(int count, String size) {
    return '$countটি ছবি, প্রায় $size';
  }

  @override
  String get backupNoPhotos => 'খাবারের কোনো ছবি এখনও রাখা হয়নি';

  @override
  String get backupSaving => 'সেভ হচ্ছে';

  @override
  String backupSavedOpen(String file) {
    return '$file\nফাইলটি নিরাপদ জায়গায় রাখুন। যাঁর কাছে থাকবে, তিনিই এটি পড়তে পারবেন।';
  }

  @override
  String photosRestored(int count) {
    return '$countটি ছবি আবার নিজের খাবারের পাশে ফিরে এসেছে।';
  }

  @override
  String get startSkip => 'এড়িয়ে যান';

  @override
  String get startNext => 'পরের ধাপ';

  @override
  String get startNotNow => 'এখন নয়';

  @override
  String get startLater => 'পরে';

  @override
  String startPageOf(int n, int all) {
    return '$allটির মধ্যে $n নম্বর পাতা';
  }

  @override
  String get startSkipped =>
      'আপনার উত্তরগুলো রাখা আছে। সেটিংস থেকে যেকোনো সময় আবার এগোতে পারেন।';

  @override
  String get typeNumber => 'লিখতে ট্যাপ করুন';

  @override
  String get startHello => 'নমস্কার।';

  @override
  String get startHelloNote =>
      'আমরা তিনটি বিন্দু, আমাদের কয়েকটি প্রশ্ন আছে। প্রতিটি উত্তর পরে বদলানো যায়।';

  @override
  String get startHaveBackup => 'আমার ব্যাকআপ আছে';

  @override
  String get startPlate => 'আপনার থালায় কী আছে?';

  @override
  String get startPlateNote =>
      'কয়েকটি খাবারে ট্যাপ করুন। চা-ও হিসাবে ধরা হয়। দুঃখিত।';

  @override
  String startPlateAdd(String food, String kcal) {
    return 'থালায় দিন: $food, $kcal kcal';
  }

  @override
  String get startPlateOff => 'শেষেরটি তুলে নিন';

  @override
  String get startAte => 'আমি সত্যিই এটা খেয়েছি';

  @override
  String get startPlaying => 'শুধু খেলছিলাম';

  @override
  String get startAteSaved => 'এটি আপনার ডায়েরিতে আছে।';

  @override
  String get startKitchen => 'কোন রান্নায় বাড়ির স্বাদ পান?';

  @override
  String get startKitchenNote =>
      'এতে আপনার খাবার চিনতে সুবিধা হয়। অন্য খাবারও নিশ্চিন্তে খান।';

  @override
  String get startBothKitchens => 'দুটোই';

  @override
  String get startAge => 'আপনার বয়স কত?';

  @override
  String get startAgeNote => 'কেকটা শুধু সাজানোর জন্য।';

  @override
  String get startYoung =>
      'ক্যালোরির হিসাব শুধু প্রাপ্তবয়স্কদের জন্য, তাই ওই প্রশ্নগুলো আমরা বাদ দিচ্ছি। বাকি সব আপনার জন্যও।';

  @override
  String get startHeight => 'আপনার উচ্চতা কত?';

  @override
  String get startHeightNote => 'প্রতি মুহূর্তে আরও লম্বা।';

  @override
  String get startWeight => 'আপনার ওজন কত?';

  @override
  String get startWeightNote => 'শুরু করার জন্য একটি সংখ্যা, আর কিছু নয়।';

  @override
  String get startFat => 'আর শরীরের ফ্যাট?';

  @override
  String get startFatNote =>
      'মোটামুটি একটি সংখ্যাই যথেষ্ট। এতে কতটা প্রোটিন দরকার, তা বোঝা সহজ হয়।';

  @override
  String get startFatEstimate => 'আন্দাজ করে দিন';

  @override
  String get startFatChoose => 'বেছে নিন বা মাপুন';

  @override
  String get startMove => 'আপনি কতটা চলাফেরা করেন?';

  @override
  String get startTraining => 'আপনি কি ওয়েট ট্রেনিং করেন?';

  @override
  String get startTrainingNote => 'বাজারের থলে বওয়া এতে ধরা হয় না। আপাতত।';

  @override
  String startTrainingDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'সপ্তাহে $days দিন',
      zero: 'এখন করি না',
    );
    return '$_temp0';
  }

  @override
  String get startPlan => 'ওয়ার্কআউট প্ল্যান চান?';

  @override
  String get startPlanNote => 'কোন দিন কী করতে হবে, এটি বলে দেয়।';

  @override
  String get startPlanFits => 'আপনার দিনের সঙ্গে মেলে';

  @override
  String get startPlanTake => 'এই প্ল্যান মেনে চলুন';

  @override
  String get startNoPlan => 'প্ল্যান লাগবে না';

  @override
  String get startAim => 'আপনি কী চান?';

  @override
  String get startOwnNumber => 'আমার নিজের সংখ্যা আছে';

  @override
  String get startCalculate => 'আমার জন্য হিসাব করুন';

  @override
  String get startOwnNote => 'সাধারণ দিনে যত ক্যালোরি খেতে চান।';

  @override
  String get startGoal => 'এক সংখ্যায় আপনার দিন';

  @override
  String get startApp => 'নিজের মতো করে নিন';

  @override
  String get startAppNote => 'তিনটি সুইচ, প্রতিটিতে একটি করে বিন্দু।';

  @override
  String get startLock => 'ব্যাকআপ ফাইলে তালা দিন';

  @override
  String get startAi => 'বলুন বা ছবি তুলুন';

  @override
  String get startAiNote =>
      'একটি বাক্য বা ছবি থেকে খাবার লেখা হয়ে যায়। এর জন্য কোনো AI পরিষেবার API কী লাগে। আপনি যা পাঠান, শুধু সেটুকুই সেখানে যায়।';

  @override
  String get startAiConnect => 'যুক্ত করুন';

  @override
  String startAiConnected(String name) {
    return '$name যুক্ত হয়েছে।';
  }

  @override
  String get startReady => 'সব তৈরি।';

  @override
  String get startReadyNote =>
      'বিন্দুরা এখন একটু ঘুমোবে। আপনি শুরু করতে পারেন।';

  @override
  String get startNoGoal => 'এখনও কোনো লক্ষ্য নেই। এটি সেটিংসে পাবেন।';

  @override
  String get startAgain => 'শুরুটা আবার চালান';

  @override
  String get startAgainNote =>
      'আপনার উত্তরগুলো ভরা থাকবে, ডায়েরির খাবারও থেকে যাবে।';

  @override
  String get logHoldTip =>
      'পরামর্শ: “লিখুন” চেপে ধরে আঙুল উপরে সরান, আরও তাড়াতাড়ি বাছা যাবে।';

  @override
  String get notifications => 'নোটিফিকেশন';

  @override
  String get notificationsOff => 'সব বন্ধ';

  @override
  String get notificationsNote => 'খাবার, ওয়ার্কআউট, ওজন ও ব্যাকআপ';

  @override
  String get notificationsIntro =>
      'রিমাইন্ডার এই ফোনেই তৈরি হয়। আপনি কী খেয়েছেন বা আপনার ওজন কত, তা কখনওই দেখায় না।';

  @override
  String get remindMeals => 'এখনও লেখা হয়নি এমন খাবার';

  @override
  String get remindMealsNote => 'শুধু সেই বেলা তখনও খালি থাকলে';

  @override
  String remindAt(String time) {
    return '$time-এ';
  }

  @override
  String remindUsual(String time) {
    return '$time-এ, আপনার সাধারণ সময়ের পরে';
  }

  @override
  String get remindNever => 'এই বেলার খাবার আপনি লেখেন না';

  @override
  String get remindFollow => 'আমার সাধারণ সময় মেনে চলুন';

  @override
  String get remindWorkout => 'ওয়ার্কআউটের দিন';

  @override
  String get remindWorkoutNote => 'আপনার প্ল্যানের দিনগুলোতে';

  @override
  String get remindNoPlan => 'কোনো প্ল্যান মেনে চললে শুরু হবে';

  @override
  String get remindRest => 'বিশ্রাম শেষ হলে';

  @override
  String get remindRestNote => 'দুই সেটের মাঝে সংকেত, স্ক্রিন বন্ধ থাকলেও';

  @override
  String get remindRestOpen =>
      'শুধু অ্যাপ খোলা থাকলে। স্ক্রিন বন্ধ থাকলেও সংকেত পেতে ফোনে একদম ঠিক সময়ে জানানোর অনুমতি লাগবে।';

  @override
  String get remindAllow => 'অনুমতি দিন';

  @override
  String get remindWeight => 'সপ্তাহে একবার ওজন';

  @override
  String get remindWeightNote => 'শুধু 7 দিন ওজন মাপা না হলে';

  @override
  String get remindCheckIn => 'প্রতি দুই সপ্তাহে অগ্রগতি যাচাই';

  @override
  String get remindCheckInNote => 'শুধু যথেষ্ট খাবার ও ওজন লেখা থাকলে';

  @override
  String get remindBackup => 'মাসে একবার ব্যাকআপ';

  @override
  String get remindBackupNote => 'শুধু শেষ ব্যাকআপের পর নতুন খাবার লেখা হলে';

  @override
  String get remindBlocked =>
      'আপনার ফোন CaloLens-এর নোটিফিকেশন দেখাচ্ছে না। ফোনের সেটিংসে অনুমতি দিন।';

  @override
  String get remindTest => 'টেস্ট পাঠান';

  @override
  String get remindTestTitle => 'এটি একটি টেস্ট';

  @override
  String get remindTestBody => 'আপনার রিমাইন্ডারগুলো এইরকম দেখাবে।';

  @override
  String get remindMissing => 'রিমাইন্ডার আসেনি?';

  @override
  String get remindMissingBody =>
      'কিছু ফোন ব্যাটারি বাঁচাতে রিমাইন্ডার আটকে রাখে। ফোনের সেটিংস খুলুন, CaloLens বেছে নিন, আর এটিকে নিজে থেকে চালু হওয়ার ও ব্যাটারির সীমা ছাড়া চলার অনুমতি দিন। রিমাইন্ডার এক ঘণ্টা পর্যন্ত দেরিতেও আসতে পারে।';

  @override
  String get noticeMealBody => 'কী খেয়েছেন? বলুন, অথবা একটি ছবি তুলুন।';

  @override
  String get noticeWorkout => 'ওয়ার্কআউটের দিন';

  @override
  String noticeWorkoutBody(String name) {
    return 'এর পরে: $name';
  }

  @override
  String get noticeRest => 'বিশ্রাম শেষ';

  @override
  String get noticeRestBody => 'এবার পরের সেটের পালা';

  @override
  String get noticeWeight => 'ওজন মাপার সময় হয়েছে';

  @override
  String get noticeWeightBody =>
      'সপ্তাহে একবারই যথেষ্ট। ওজন কোন দিকে যাচ্ছে, সেটাই আসল।';

  @override
  String get noticeCheckIn => 'দুই সপ্তাহ পূর্ণ হয়েছে';

  @override
  String get noticeCheckInBody => 'আপনার লক্ষ্য কেমন এগোচ্ছে, দেখে নিন।';

  @override
  String get noticeBackup => 'ব্যাকআপ সেভ করুন';

  @override
  String get noticeBackupBody => 'আপনার ডায়েরি শুধু এই ফোনেই আছে।';

  @override
  String get startRemind => 'আমাকে খাবারের কথা মনে করান';

  @override
  String restLeft(String time) {
    return 'বিশ্রাম: $time';
  }

  @override
  String restOver(String time) {
    return 'বিশ্রাম $time আগে শেষ';
  }

  @override
  String restLength(String time) {
    return 'বিশ্রাম $time। বদলাতে ট্যাপ করুন।';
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
  String get startNew => 'ক্যালোরির হিসাব কি আপনার কাছে নতুন?';

  @override
  String get startNewYes => 'হ্যাঁ, বুঝিয়ে বলুন';

  @override
  String get startNewYesNote => '5টি ছোট পাতা';

  @override
  String get startNewNo => 'আগে হিসাব করেছি';

  @override
  String get startNewNoNote => 'শুধু কীভাবে খাবার লিখতে হয়';

  @override
  String get startEnergy => 'ক্যালোরি কী?';

  @override
  String get startEnergyNote =>
      'অল্প একটু শক্তি। খাবার থেকে তা আসে, আর শরীর তা খরচ করে, এমনকি ঘুমের মধ্যেও। অ্যাপে এটি kcal লেখা হয়।';

  @override
  String get startEnergySame =>
      'এক চামচ তেলে যতটা শক্তি, এগুলোর যেকোনো একটিতেও প্রায় ততটাই:';

  @override
  String get startBalance => 'কম খাবেন, সমান, নাকি বেশি?';

  @override
  String get startBalanceNote => 'আপনার শরীর যতটা খরচ করে, তার তুলনায়।';

  @override
  String get startLess => 'কম';

  @override
  String get startSame => 'সমান';

  @override
  String get startMore => 'বেশি';

  @override
  String get startLessNote => 'কয়েক সপ্তাহ ধরে আপনার ওজন ধীরে ধীরে কমে।';

  @override
  String get startSameNote => 'আপনার ওজন প্রায় একই থাকে।';

  @override
  String get startMoreNote => 'কয়েক সপ্তাহ ধরে আপনার ওজন ধীরে ধীরে বাড়ে।';

  @override
  String get startOneDay =>
      'এক দিনে খুব সামান্যই বদলায়। নুন আর জলের জন্যও ওজন কম-বেশি হয়।';

  @override
  String get startThree => 'আমরা প্রোটিন, কার্ব আর ফ্যাট।';

  @override
  String get startThreeNote =>
      'খাবারে আমরা মিলেমিশে থাকি। অ্যাপের সব জায়গায় আমাদের রং দেখতে পাবেন।';

  @override
  String get startProtein =>
      'শরীর গড়ে আর সারিয়ে তোলে। ডাল, দই, ডিম, পনির, মাছ।';

  @override
  String get startCarbs => 'চটজলদি শক্তি। ভাত, রুটি, ফল, চিনি।';

  @override
  String get startFatIs => 'অল্প জায়গায় অনেক শক্তি। তেল, ঘি, বাদাম।';

  @override
  String get startDay => 'দিনে একটাই সংখ্যা';

  @override
  String get startDayNote =>
      'দিনে মোটামুটি কতটা খাবেন, সেটাই আপনার লক্ষ্য। এই সংখ্যাটি শুধু একটি উদাহরণ।';

  @override
  String startDayOf(Object kcal) {
    return '$kcal-এর মধ্যে';
  }

  @override
  String get startDayWeek =>
      'একটু কম-বেশি হলে অসুবিধা নেই। একটা দিন নয়, পুরো সপ্তাহটাই আসল।';

  @override
  String startLog(Object log) {
    return 'খাওয়ার পরে “$log”-এ ট্যাপ করুন';
  }

  @override
  String get startLogNote =>
      'এটি অ্যাপের নিচের সবুজ বোতাম। এখানে চেষ্টা করে দেখুন। কিছুই সেভ হবে না।';

  @override
  String get startLogEmpty => 'এখনও কিছু নেই';

  @override
  String get startWay => 'একটি উপায় বেছে নিন';

  @override
  String get startWayNote =>
      'ভয়েস ও ছবির জন্য কোনো AI পরিষেবার API কী লাগে। সে কথায় পরে আসছি।';

  @override
  String get startCheck => 'মিলিয়ে দেখুন';

  @override
  String get startCheckSaid => 'আপনি বলেছেন: “ডাল আর দুটো রুটি।”';

  @override
  String get startCheckPhoto => 'আপনি আপনার থালার ছবি তুলেছেন।';

  @override
  String get startCheckSearch => 'আপনি “ডাল” টাইপ করেছেন।';

  @override
  String get startCheckScan => 'আপনি একটি প্যাকেটের দিকে ক্যামেরা ধরেছেন।';

  @override
  String get startCheckNote =>
      'ক্যালোরি আসে খাবারের তালিকা থেকে। অ্যাপে কোনো খাবার বা তার পরিমাণ বদলাতে সেটিতে ট্যাপ করুন।';

  @override
  String get startLogged => 'ব্যস, এটুকুই।';

  @override
  String get startLoggedNote =>
      'প্রতিবার খাবার, জলখাবার বা পানীয়ের পরে এভাবেই লিখুন। কিছু না লেখার চেয়ে আন্দাজে লেখা ভালো।';

  @override
  String get startOtherWay => 'অন্য উপায় দেখুন';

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
