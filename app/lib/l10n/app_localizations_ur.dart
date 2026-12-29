// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Urdu (`ur`).
class AppLocalizationsUr extends AppLocalizations {
  AppLocalizationsUr([String locale = 'ur']) : super(locale);

  @override
  String get today => 'آج';

  @override
  String get yesterday => 'کل';

  @override
  String get diary => 'ڈائری';

  @override
  String get trends => 'ٹرینڈز';

  @override
  String get settings => 'سیٹنگز';

  @override
  String get slotBreakfast => 'ناشتہ';

  @override
  String get slotLunch => 'لنچ';

  @override
  String get slotSnack => 'اسنیک';

  @override
  String get slotDinner => 'ڈنر';

  @override
  String kcal(String value) {
    return '⁦$value kcal⁩';
  }

  @override
  String get protein => 'پروٹین';

  @override
  String get carbs => 'کاربس';

  @override
  String get fatName => 'چکنائی';

  @override
  String get fiber => 'فائبر';

  @override
  String get energy => 'توانائی';

  @override
  String unitPiece(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'عدد',
      one: 'عدد',
    );
    return '$_temp0';
  }

  @override
  String unitKatori(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'کٹوری',
      one: 'کٹوری',
    );
    return '$_temp0';
  }

  @override
  String unitBowl(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'پیالے',
      one: 'پیالہ',
    );
    return '$_temp0';
  }

  @override
  String unitCup(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'کپ',
      one: 'کپ',
    );
    return '$_temp0';
  }

  @override
  String unitGlass(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'گلاس',
      one: 'گلاس',
    );
    return '$_temp0';
  }

  @override
  String unitPlate(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'پلیٹ',
      one: 'پلیٹ',
    );
    return '$_temp0';
  }

  @override
  String unitLadle(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'کرچھی',
      one: 'کرچھی',
    );
    return '$_temp0';
  }

  @override
  String get unitTablespoon => 'ٹیبل اسپون';

  @override
  String get unitTeaspoon => 'ٹی اسپون';

  @override
  String unitSlice(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'سلائس',
      one: 'سلائس',
    );
    return '$_temp0';
  }

  @override
  String unitServing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'سرونگ',
      one: 'سرونگ',
    );
    return '$_temp0';
  }

  @override
  String get fatNone => 'بالکل نہیں';

  @override
  String get fatLittle => 'تھوڑا سا';

  @override
  String get fatNormal => 'معمول جتنا';

  @override
  String get fatLots => 'زیادہ';

  @override
  String get fatQuestion => 'تیل، گھی یا مکھن کتنا تھا؟';

  @override
  String get sourceUsda => 'USDA';

  @override
  String get sourceUk => 'برطانیہ کا غذائی ڈیٹا';

  @override
  String get sourceRecipe => 'ہماری ترکیب، ایک اندازہ';

  @override
  String get sourceOff => 'Open Food Facts';

  @override
  String get sourceUser => 'آپ کی اپنی غذا';

  @override
  String get sourceAi => 'AI کا اندازہ';

  @override
  String get cancel => 'منسوخ کریں';

  @override
  String get save => 'محفوظ کریں';

  @override
  String get done => 'ہو گیا';

  @override
  String get undo => 'واپس لیں';

  @override
  String get delete => 'حذف کریں';

  @override
  String get remove => 'ہٹائیں';

  @override
  String get add => 'شامل کریں';

  @override
  String get search => 'تلاش کریں';

  @override
  String get clear => 'صاف کریں';

  @override
  String get tryAgain => 'دوبارہ کوشش کریں';

  @override
  String mealsLogged(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'کھانے درج ہوئے',
      one: 'کھانا درج ہوا',
    );
    return '$_temp0';
  }

  @override
  String get setGoal => 'روزانہ کا ہدف مقرر کریں';

  @override
  String copyPreviousDay(int count, String day) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$day کے $count کھانے کاپی کریں',
      one: '$day کا $count کھانا کاپی کریں',
    );
    return '$_temp0';
  }

  @override
  String copied(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count کھانے کاپی ہوئے',
      one: '$count کھانا کاپی ہوا',
    );
    return '$_temp0';
  }

  @override
  String get logSpeak => 'بولیں یا لکھیں';

  @override
  String get logPhoto => 'تصویر';

  @override
  String get logSearch => 'تلاش';

  @override
  String added(String food) {
    return '$food کو شامل کر لیا';
  }

  @override
  String get amount => 'مقدار';

  @override
  String amountInvalid(String least, String most) {
    return '$least سے $most کے درمیان مقدار لکھیں۔';
  }

  @override
  String get addFavourite => 'پسندیدہ میں شامل کریں';

  @override
  String get removeFavourite => 'پسندیدہ سے ہٹائیں';

  @override
  String get searchHint => 'غذائیں تلاش کریں';

  @override
  String get favourites => 'پسندیدہ';

  @override
  String get recent => 'حالیہ';

  @override
  String get searchFailed => 'تلاش نہیں ہو سکی۔';

  @override
  String noResults(String query) {
    return '“$query” کے لیے کچھ نہیں ملا';
  }

  @override
  String get addOwnFood => 'اپنی غذا شامل کریں';

  @override
  String get editFood => 'غذا میں ترمیم کریں';

  @override
  String get notANumber => 'کوئی نمبر لکھیں۔';

  @override
  String get valuesImplausible =>
      'ان کا وزن خود غذا کے وزن سے زیادہ ہے۔ نمبر چیک کریں۔';

  @override
  String get aiEstimateNote =>
      'یہ نمبر AI کا اندازہ ہیں، کسی غذائی ڈیٹابیس سے نہیں ہیں۔ محفوظ کرنے سے پہلے انہیں چیک کریں۔';

  @override
  String get foodName => 'غذا کا نام';

  @override
  String get usualMeasure => 'عام پیمانہ';

  @override
  String get speakTitle => 'بولیں یا لکھیں';

  @override
  String get speakHint => '2 اڈلی، سانبر اور چینی والی فلٹر کافی';

  @override
  String get listeningStops => 'Listening. It stops when you are quiet.';

  @override
  String transcribing(String provider) {
    return '$provider آپ کی آواز کو تحریر میں بدل رہا ہے';
  }

  @override
  String analysing(String provider) {
    return '$provider غذائیں پہچان رہا ہے';
  }

  @override
  String get matching => 'غذائیں پہچانی جا رہی ہیں';

  @override
  String get speakNeedsProvider =>
      'اس کے لیے AI کمپنی چاہیے۔ چننے کے لیے ٹیپ کریں۔';

  @override
  String get micDenied =>
      'CaloLens کو مائیکروفون استعمال کرنے کی اجازت نہیں ہے۔ فون کی سیٹنگز میں اجازت دیں، یا اپنا کھانا لکھ کر بتائیں۔';

  @override
  String get micFailed => 'دوبارہ کوشش کریں، یا اپنا کھانا لکھ کر بتائیں۔';

  @override
  String get noFoodInText =>
      'اس میں کوئی غذا نہیں ملی۔ ڈشوں کے نام بتائیں، مثلاً “2 اڈلی اور سانبر”۔';

  @override
  String get workOffline => 'اسی فون پر پہچانیں';

  @override
  String get findFoods => 'غذائیں پہچانیں';

  @override
  String get staysOnPhone =>
      'پہچان اسی فون پر ہوتی ہے۔ کچھ بھی بھیجا نہیں جاتا۔';

  @override
  String textGoesTo(String provider) {
    return 'آپ کے الفاظ آپ کی کلید کے ذریعے $provider کو بھیجے جاتے ہیں۔';
  }

  @override
  String get openAiSettings => 'AI کی سیٹنگز کھولیں';

  @override
  String get photoTitle => 'کھانے کی تصویر';

  @override
  String get photoTips => 'ذرا اوپر سے، اچھی روشنی میں۔';

  @override
  String get camera => 'کیمرا';

  @override
  String get gallery => 'گیلری';

  @override
  String get noteOptional => 'نوٹ (اختیاری)';

  @override
  String get noteHint => 'گھی میں پکا ہے، آدھا کھایا';

  @override
  String get cameraFailed => 'دوبارہ کوشش کریں، یا گیلری سے تصویر چنیں۔';

  @override
  String get photoUnreadable => 'یہ فائل ایسی تصویر نہیں ہے جسے ایپ پڑھ سکے۔';

  @override
  String get noFoodInPhoto => 'کوئی دوسری تصویر آزمائیں، یا غذا تلاش کریں۔';

  @override
  String photoGoesTo(String provider) {
    return 'تصویر آپ کی کلید کے ذریعے $provider کو بھیجی جاتی ہے، لوکیشن کے بغیر۔';
  }

  @override
  String get mealPhoto => 'آپ کے کھانے کی تصویر';

  @override
  String get reviewTitle => 'اپنا کھانا چیک کریں';

  @override
  String get editMeal => 'کھانے میں ترمیم کریں';

  @override
  String pleaseCheck(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count کو چیک کریں',
      one: 'چیک کریں',
    );
    return '$_temp0';
  }

  @override
  String get decisionsFailed => 'AI بیچ میں رک گیا، اس لیے ہر غذا چیک کریں۔';

  @override
  String youSaid(String text) {
    return '“$text”';
  }

  @override
  String get workedOutHere => 'حساب اسی فون پر لگایا گیا';

  @override
  String sentTo(String provider) {
    return 'آپ کی کلید کے ذریعے $provider کو بھیجا گیا';
  }

  @override
  String get addFood => 'غذا شامل کریں';

  @override
  String get photoLimits =>
      'تصویر میں چھپا ہوا تیل یا نیچے دبی ہوئی غذا نظر نہیں آتی، اس لیے مقداریں اندازہ ہیں۔';

  @override
  String removed(String food) {
    return '$food کو ہٹا دیا گیا';
  }

  @override
  String get mealDeleted => 'کھانا حذف ہو گیا';

  @override
  String get mealNotDeleted => 'کھانا حذف نہیں ہوا۔ دوبارہ کوشش کریں۔';

  @override
  String get changeFood => 'غذا بدلیں';

  @override
  String heardAs(String name) {
    return '“$name” سے';
  }

  @override
  String askFood(String name) {
    return 'ان میں سے “$name” کون سی غذا ہے؟';
  }

  @override
  String get somethingElse => 'کچھ اور';

  @override
  String get askAmount => 'مقدار کتنی تھی؟';

  @override
  String get askHidden => 'ہو سکتا ہے کچھ حصہ چھپا ہوا ہو۔ مقدار کتنی تھی؟';

  @override
  String noMatch(String name) {
    return '“$name” کے لیے کچھ نہیں ملا';
  }

  @override
  String chooseFirst(String name) {
    return '“$name” کے لیے کوئی غذا چنیں یا اسے ہٹا دیں۔';
  }

  @override
  String askForEstimate(String provider) {
    return '$provider سے اندازہ پوچھیں';
  }

  @override
  String rangeAndMacros(String low, String high, String protein) {
    return 'غالباً $low سے $high، ساتھ میں ⁦$protein g⁩ پروٹین';
  }

  @override
  String get saveMeal => 'کھانا محفوظ کریں';

  @override
  String get mealMissing => 'یہ کھانا اب آپ کی ڈائری میں نہیں ہے۔';

  @override
  String get savedTitle => 'کھانا محفوظ ہو گیا';

  @override
  String get writingSummary => 'خلاصہ لکھا جا رہا ہے';

  @override
  String writtenBy(String provider) {
    return '$provider نے آپ کے تصدیق کیے ہوئے نمبروں سے لکھا';
  }

  @override
  String get readAloud => 'پڑھ کر سنائیں';

  @override
  String get preparingVoice => 'آواز تیار ہو رہی ہے';

  @override
  String summaryPlain(String foods) {
    return 'آپ نے یہ درج کیا: $foods۔';
  }

  @override
  String summaryTemplate(
    String foods,
    String kcal,
    String protein,
    String carbs,
    String fat,
  ) {
    return '$foods: ⁦$kcal kcal⁩، ساتھ میں ⁦$protein g⁩ پروٹین، ⁦$carbs g⁩ کاربس اور ⁦$fat g⁩ چکنائی۔';
  }

  @override
  String get lookUp => 'تلاش کریں';

  @override
  String get barcodeInvalid => 'غذا کے بارکوڈ میں 8 سے 14 ہندسے ہوتے ہیں۔';

  @override
  String get barcodeOffline =>
      'اپنا کنکشن چیک کریں۔ جو پروڈکٹس آپ نے پہلے اسکین کی تھیں وہ انٹرنیٹ کے بغیر بھی کام کرتی ہیں۔';

  @override
  String get barcodeUnavailable =>
      'Open Food Facts سے جواب نہیں مل رہا۔ بعد میں دوبارہ کوشش کریں۔';

  @override
  String get barcodeOff =>
      'یہ پروڈکٹ آپ کے فون میں محفوظ نہیں ہے۔ اسے تلاش کرنے پر صرف بارکوڈ نمبر Open Food Facts کو بھیجا جاتا ہے۔';

  @override
  String lastDays(int count) {
    return '$count دن';
  }

  @override
  String get trendsEmpty => 'یہ صفحہ بھرنے کے لیے چند کھانے درج کریں۔';

  @override
  String get weight => 'وزن';

  @override
  String weightInvalid(String least, String most) {
    return '$least سے $most کے درمیان وزن لکھیں۔';
  }

  @override
  String get goalTitle => 'روزانہ کا ہدف';

  @override
  String get goalCalculate => 'حساب لگائیں';

  @override
  String get goalOwn => 'میرا نمبر';

  @override
  String get dailyEnergy => 'میرا ہدف';

  @override
  String get age => 'عمر';

  @override
  String get height => 'قد';

  @override
  String get sex => 'جنس';

  @override
  String get sexHelp =>
      'صرف فارمولے کے لیے۔ جواب نہ ہو تو درمیانی قدر استعمال ہوتی ہے۔';

  @override
  String get female => 'عورت';

  @override
  String get male => 'مرد';

  @override
  String get preferNotToSay => 'جواب نہیں دینا';

  @override
  String get activity => 'میری جسمانی سرگرمی';

  @override
  String get activitySedentary => 'زیادہ تر بیٹھے رہنا';

  @override
  String get pace => 'مجھے کیا چاہیے';

  @override
  String get goalAdultsOnly =>
      'یہ کیلکولیٹر بالغوں کے لیے بنایا گیا ہے۔ اگر آپ کی عمر 18 سال سے کم ہے تو براہِ کرم کسی ڈاکٹر یا ماہرِ غذائیت سے پوچھیں۔';

  @override
  String perDay(String kcal) {
    return 'روزانہ ⁦$kcal kcal⁩';
  }

  @override
  String maintenance(String kcal) {
    return 'آپ کا جسم غالباً روزانہ تقریباً ⁦$kcal kcal⁩ استعمال کرتا ہے۔';
  }

  @override
  String warnFloor(String kcal) {
    return 'ایپ ⁦$kcal kcal⁩ سے کم کا ہدف مقرر نہیں کرتی۔ اس سے کم کھانے کا منصوبہ ڈاکٹر کے ساتھ مل کر بنانا چاہیے۔';
  }

  @override
  String get warnDeficit =>
      'یہ اس سے بہت کم ہے جتنا آپ کا جسم غالباً استعمال کرتا ہے۔ دھیمی رفتار کو جاری رکھنا زیادہ آسان ہوتا ہے۔';

  @override
  String get warnUnderweight =>
      'آپ کا وزن آپ کے قد کے لحاظ سے پہلے ہی کم ہے۔ مزید وزن گھٹانے سے پہلے براہِ کرم ڈاکٹر سے بات کریں۔';

  @override
  String get notMedical =>
      'CaloLens اندازے دیتا ہے، طبی مشورہ نہیں۔ اگر آپ حاملہ یا بیمار ہیں، یا آپ کو کبھی کھانے سے متعلق عارضہ (ایٹنگ ڈس آرڈر) رہا ہے، تو براہِ کرم پہلے کسی ماہر سے پوچھیں۔';

  @override
  String get saveGoal => 'ہدف محفوظ کریں';

  @override
  String get inUse => 'استعمال میں';

  @override
  String get offlineNow => 'صرف یہ فون';

  @override
  String agreeAgain(String provider) {
    return '$provider کے لیے آپ کی رضامندی دوبارہ چاہیے';
  }

  @override
  String get customServer => 'آپ کا اپنا سرور';

  @override
  String get sarvamNote => 'سب کچھ، ہندوستانی زبانوں کے لیے بنا ہوا';

  @override
  String get openaiNote => 'تصویریں اور آواز، پڑھ کر سنانا نہیں';

  @override
  String get anthropicNote => 'تصویریں اور تحریر، آواز نہیں';

  @override
  String get customNote => 'کوئی بھی پتہ جو OpenAI کے طریقے پر چلتا ہو';

  @override
  String get sarvamData =>
      'تصویروں کے لیے اوپن ماڈل استعمال ہوتے ہیں جو Sarvam کے سرور پر چلتے ہیں۔ ماڈل کی ٹریننگ کے بارے میں Sarvam کی دستاویزات ایک دوسرے سے مختلف بات کہتی ہیں۔ اس کی پرائیویسی پالیسی کہتی ہے کہ مواد استعمال ہوتا ہے، جب تک آپ منع نہ کریں۔ اس کا لائسنس کہتا ہے کہ مواد استعمال نہیں ہوتا، جب تک آپ خود اجازت نہ دیں۔ اپنے Sarvam اکاؤنٹ میں یہ سیٹنگ چیک کریں۔';

  @override
  String get openaiData =>
      'آپ کا ڈیٹا کتنی مدت رکھا جائے گا اور کیسے استعمال ہوگا، یہ OpenAI کے اپنے اصول طے کرتے ہیں۔ رضامندی دینے سے پہلے اس کی پرائیویسی پالیسی پڑھیں۔';

  @override
  String get anthropicData =>
      'آپ کا ڈیٹا کتنی مدت رکھا جائے گا اور کیسے استعمال ہوگا، یہ Anthropic کے اپنے اصول طے کرتے ہیں۔ ڈیفالٹ ماڈل کے لیے ڈیٹا کا 30 دن تک رکھا جانا ضروری ہے۔ رضامندی دینے سے پہلے اس کی پرائیویسی پالیسی پڑھیں۔';

  @override
  String get customData =>
      'یہ سرور جو بھی چلاتا ہے، وہ آپ کا بھیجا ہوا ڈیٹا پڑھ سکتا ہے۔ صرف وہی سرور استعمال کریں جس پر آپ کو بھروسا ہو۔';

  @override
  String get sendsPhoto =>
      'کھانے کی وہ تصویریں جو آپ تجزیے کے لیے چنیں، چھوٹی کر کے اور لوکیشن کے بغیر';

  @override
  String get sendsVoice =>
      'آواز کی ریکارڈنگ، جسے یہ فون بھیجنے کے فوراً بعد حذف کر دیتا ہے';

  @override
  String get sendsNumbers =>
      'جو آپ لکھیں اور یہ کہ آپ کا زیادہ تر کھانا کس قسم کا ہے۔ خلاصے کے لیے: محفوظ کیا ہوا کھانا، اس دن کا کل حساب اور آپ کا ہدف';

  @override
  String get neverSends =>
      'آپ کا وزن یا دوسرے دنوں کے کھانے کبھی نہیں بھیجے جاتے';

  @override
  String get getKey => 'کلید حاصل کریں';

  @override
  String get readPrivacyPolicy => 'پرائیویسی پالیسی';

  @override
  String get serverAddress => 'سرور کا پتہ';

  @override
  String get apiKey => 'API کلید';

  @override
  String get apiKeyOptional => 'API کلید، اگر ہو';

  @override
  String get keySaved =>
      'ایک کلید محفوظ ہے۔ اسی کو رکھنے کے لیے خالی چھوڑ دیں۔';

  @override
  String get keyStored =>
      'صرف اس فون کے محفوظ اسٹوریج میں رکھی جاتی ہے۔ استعمال کا بل آپ کی AI کمپنی آپ سے لیتی ہے۔';

  @override
  String get jobPhoto => 'تصویریں';

  @override
  String get jobText => 'الفاظ';

  @override
  String get jobPhotoDecision => 'تصویر سے انتخاب';

  @override
  String get jobTextDecision => 'الفاظ سے انتخاب';

  @override
  String get jobSummary => 'خلاصے';

  @override
  String get jobSpeech => 'آواز سے تحریر';

  @override
  String get jobVoice => 'پڑھ کر سنانا';

  @override
  String get adultConfirm => 'میری عمر 18 سال یا اس سے زیادہ ہے';

  @override
  String consent(String provider) {
    return 'میں یہ ڈیٹا $provider کو بھیجنے پر رضامند ہوں';
  }

  @override
  String get httpsNeeded => 'ایسا پتہ لکھیں جو https:// سے شروع ہو';

  @override
  String get modelNeeded => 'اس سرور نے کوئی فہرست نہیں دی۔ ماڈل کا نام لکھیں۔';

  @override
  String get keyNeeded => 'اپنی API کلید لکھیں۔';

  @override
  String get checkingKey => 'کلید چیک ہو رہی ہے';

  @override
  String get checkAndUse => 'کلید چیک کر کے استعمال کریں';

  @override
  String providerReady(String provider) {
    return '$provider تیار ہے';
  }

  @override
  String get keyRemoved => 'کلید اس فون سے ہٹا دی گئی';

  @override
  String get removeKey => 'کلید اور رضامندی ہٹائیں';

  @override
  String errorAuth(String provider) {
    return '$provider نے کلید قبول نہیں کی۔ چیک کریں کہ وہ پوری ہے اور اب بھی چالو ہے۔';
  }

  @override
  String errorPayment(String provider) {
    return 'آپ کے $provider اکاؤنٹ کا کریڈٹ ختم ہو گیا ہے۔';
  }

  @override
  String errorRateLimited(String provider) {
    return 'آپ کے اکاؤنٹ سے $provider کو بہت زیادہ درخواستیں مل رہی ہیں۔ ایک منٹ رک کر دوبارہ کوشش کریں۔';
  }

  @override
  String errorModel(String provider) {
    return 'ایپ میں جو ماڈل سیٹ ہے، $provider اسے نہیں پہچانتا۔ کوئی دوسرا چنیں۔';
  }

  @override
  String errorRefused(String provider) {
    return '$provider نے جواب دینے سے انکار کر دیا۔ کسی اور طریقے سے کوشش کریں۔';
  }

  @override
  String get errorTooLarge =>
      'یہ بھیجنے کے لیے بہت بڑی ہے۔ کوئی چھوٹی تصویر آزمائیں۔';

  @override
  String errorNetwork(String provider) {
    return '$provider سے رابطہ نہیں ہو سکا۔ اپنا کنکشن چیک کریں۔';
  }

  @override
  String errorTimeout(String provider) {
    return '$provider نے جواب دینے میں بہت دیر لگا دی۔ دوبارہ کوشش کریں۔';
  }

  @override
  String get errorNoSpeech =>
      'فون کو قریب رکھ کر دوبارہ کوشش کریں، یا اپنا کھانا لکھ کر بتائیں۔';

  @override
  String errorBadResponse(String provider) {
    return '$provider نے ایسا جواب دیا جو ایپ استعمال نہیں کر سکی۔ دوبارہ کوشش کریں۔';
  }

  @override
  String errorServer(String provider) {
    return '$provider میں ابھی کوئی خرابی ہے۔ بعد میں دوبارہ کوشش کریں۔';
  }

  @override
  String get errorNotFood => 'AI اس غذا کو نہیں پہچانتا۔ اسے خود شامل کریں۔';

  @override
  String get errorCancelled => 'روک دیا گیا۔';

  @override
  String get backupTitle => 'بیک اپ';

  @override
  String get backupIntro =>
      'ایک فائل، سنبھال کر رکھنے یا نئے فون میں لے جانے کے لیے۔';

  @override
  String get passphrase => 'پاس ورڈ';

  @override
  String get passphraseAgain => 'وہی دوبارہ';

  @override
  String passphraseShort(int count) {
    return 'کم از کم $count حروف استعمال کریں۔';
  }

  @override
  String get passphraseMismatch => 'دونوں پاس ورڈ ایک جیسے نہیں ہیں۔';

  @override
  String get passphraseNeeded => 'بیک اپ کا پاس ورڈ لکھیں۔';

  @override
  String get passphraseWarning =>
      'کھویا ہوا پاس ورڈ کوئی بھی واپس نہیں لا سکتا۔ اسے کسی محفوظ جگہ لکھ کر رکھ لیں۔';

  @override
  String get showPassphrase => 'پاس ورڈ دکھائیں';

  @override
  String get hidePassphrase => 'پاس ورڈ چھپائیں';

  @override
  String get createBackup => 'فائل محفوظ کریں';

  @override
  String get restoreBackup => 'بحال کریں';

  @override
  String get backupNotABackup =>
      'یہ CaloLens کا بیک اپ نہیں ہے۔ کوئی دوسری فائل چنیں۔';

  @override
  String get backupTooNew =>
      'یہ بیک اپ کسی نئے ورژن کا ہے۔ پہلے CaloLens کو اپ ڈیٹ کریں۔';

  @override
  String get backupWrongPassphrase => 'پاس ورڈ غلط ہے، یا فائل بدل دی گئی ہے۔';

  @override
  String get backupDamaged => 'بیک اپ خراب ہے۔ کچھ بھی نہیں بدلا گیا۔';

  @override
  String get summaries => 'خلاصے';

  @override
  String get aiSummaries => 'AI کے خلاصے';

  @override
  String get aiSummariesNote =>
      'آپ کی AI کمپنی آپ کے تصدیق کیے ہوئے نمبروں سے لکھتی ہے';

  @override
  String get summaryLanguage => 'خلاصے کی زبان';

  @override
  String get foodISeeMost => 'میرا زیادہ تر کھانا';

  @override
  String get southIndian => 'جنوبی ہندوستانی';

  @override
  String get northIndian => 'شمالی ہندوستانی';

  @override
  String get privacyAndNumbers => 'پرائیویسی اور نمبر';

  @override
  String get hideNumbers => 'نمبر چھپائیں';

  @override
  String get hideNumbersNote => 'کیلوریز دیکھے بغیر اپنا کھانا درج کریں';

  @override
  String get keepPhotos => 'کھانے کی تصویریں رکھیں';

  @override
  String get keepPhotosNote => 'صرف اس فون پر۔ آپ ہر تصویر کو حذف کر سکتے ہیں۔';

  @override
  String get barcodeLookup => 'پیکٹ والی غذائیں آن لائن تلاش کریں';

  @override
  String get barcodeLookupNote =>
      'بارکوڈ نمبر، یا وہ لفظ جو آپ تلاش کرتے ہیں، Open Food Facts کو بھیجا جاتا ہے';

  @override
  String get dataTitle => 'ڈیٹا';

  @override
  String get aiActivity => 'AI کو کیا بھیجا گیا';

  @override
  String get privacyIntro =>
      'یہ فہرست آپ کے فون پر ہی رہتی ہے۔ تصویریں اور ریکارڈنگ اس میں نہیں رکھی جاتیں۔';

  @override
  String get nothingSent => 'فہرست خالی ہے۔';

  @override
  String requests(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count درخواستیں',
      one: '$count درخواست',
    );
    return '$_temp0';
  }

  @override
  String get latestRequests => 'تازہ ترین درخواستیں';

  @override
  String get failed => 'ناکام';

  @override
  String get kindPhoto => 'کھانے کی تصویر';

  @override
  String get kindText => 'لکھی یا بولی ہوئی بات';

  @override
  String get kindDecide => 'کھانے کے بارے میں سوال';

  @override
  String get kindSummary => 'خلاصے کے لیے کھانے کے نمبر';

  @override
  String get kindSpeech => 'آواز کی ریکارڈنگ';

  @override
  String get kindVoice => 'پڑھ کر سنانے کے لیے خلاصے کی تحریر';

  @override
  String get kindEstimate => 'ایک غذا کا نام';

  @override
  String get deleteHistory => 'یہ ہسٹری حذف کریں';

  @override
  String get deleteHistoryBody =>
      'اسے حذف کرنے سے وہ ڈیٹا حذف نہیں ہوتا جو کسی AI کمپنی نے شاید رکھ لیا ہو۔';

  @override
  String get sourcesTitle => 'ڈیٹا اور لائسنس';

  @override
  String get usdaBody =>
      'بہت سی بنیادی غذاؤں کا ڈیٹا امریکہ کے محکمہ زراعت (USDA) سے آتا ہے۔ یہ ڈیٹا پبلک ڈومین (CC0) میں ہے۔ USDA اس ایپ کی توثیق نہیں کرتا۔';

  @override
  String get recipesTitle => 'CaloLens کی ترکیبیں';

  @override
  String get recipesBody =>
      'ہندوستانی ڈشوں کا حساب ہماری اپنی ترکیبوں اور USDA اور برطانیہ کے ڈیٹا کے اجزا سے لگایا گیا ہے۔ یہ پہلے مسودے ہیں، جنہیں ابھی تک کسی نے تول کر چیک نہیں کیا۔ آپ کا پکانے کا طریقہ کافی مختلف ہو سکتا ہے، خاص طور پر تیل کی مقدار میں۔';

  @override
  String get offBody =>
      'پیکٹ والی غذائیں Open Food Facts اور اس کے رضاکاروں سے آتی ہیں، Open Database License (ODbL) کے تحت۔ انہیں دوسری غذاؤں سے الگ رکھا جاتا ہے۔';

  @override
  String get rangesTitle => 'کیلوریز کی رینج کے بارے میں';

  @override
  String get rangesBody =>
      'کھانا چیک کرتے وقت جو رینج نظر آتی ہے وہ ایک مفروضہ ہے، ناپی ہوئی غلطی نہیں: تولی ہوئی غذا کے لیے تقریباً 10%، گھریلو پیمانوں کے لیے 20%، لکھی یا بولی ہوئی مقداروں کے لیے 25% اور تصویروں کے لیے 35%۔';

  @override
  String databaseVersion(String version) {
    return 'غذائی ڈیٹابیس $version';
  }

  @override
  String get softwareLicences => 'سافٹ ویئر لائسنس';

  @override
  String get legalese => 'AGPL-3.0 لائسنس کے تحت آزاد سافٹ ویئر۔';

  @override
  String get welcomeBody =>
      'ہندوستانی اور دوسرے کھانوں کی کیلوریز، اس فون پر انکرپٹ کی ہوئی۔ نہ کوئی اکاؤنٹ، نہ CaloLens کا کوئی سرور۔';

  @override
  String get quickMatch => 'فوری پہچان';

  @override
  String get quickMatchBody =>
      'اسی فون پر تصویر سے ڈشیں تجویز کرتی ہے، AI کمپنی اور انٹرنیٹ کے بغیر۔ صحیح ڈش اور مقدار آپ چنتے ہیں۔';

  @override
  String get quickMatchAskBody =>
      'فائل Hugging Face سے آتی ہے اور آپ کے فون میں اتنی ہی جگہ لیتی ہے۔ اگر آپ کا ڈیٹا محدود ہے تو Wi-Fi استعمال کریں۔';

  @override
  String get quickMatchFailed =>
      'ڈاؤن لوڈ رک گیا۔ اپنا کنکشن چیک کریں، پھر جہاں رکا تھا وہیں سے جاری رکھیں۔';

  @override
  String quickMatchRemove(int mb) {
    return 'ہٹائیں (⁦$mb MB⁩)';
  }

  @override
  String get quickMatchUse => 'اسی فون پر تجویز لیں';

  @override
  String get quickMatchPick => 'ان میں سے کون سی ہے؟';

  @override
  String get quickMatchBroken =>
      'فوری پہچان اس فون پر کام نہیں کر سکی۔ اس کے بجائے غذا تلاش کریں۔';

  @override
  String get textSource =>
      'غذائی جدول PaddlePaddle کے PP-OCRv6 سے پڑھے جاتے ہیں، Apache 2.0 لائسنس کے تحت۔ CaloLens نے اسے فون کے لیے تبدیل کیا۔';

  @override
  String get quickMatchSource =>
      'تصویر سے تجاویز کے لیے Google کا SigLIP 2 استعمال ہوتا ہے، جسے litert-community نے فون کے لیے تبدیل کیا، Apache 2.0 لائسنس کے تحت۔';

  @override
  String downloaded(int percent, int mb) {
    return '⁦$mb MB⁩ کا $percent%';
  }

  @override
  String get startFailedTitle => 'آپ کی ڈائری نہیں کھلی';

  @override
  String get startFailed =>
      'ایپ کا ڈیٹا کھولتے وقت کچھ گڑبڑ ہو گئی۔ آپ کی ڈائری میں کچھ نہیں بدلا۔';

  @override
  String get startKeyLost =>
      'آپ کی ڈائری کھولنے والی کلید غائب ہے یا میل نہیں کھاتی۔ کبھی کبھی فون کو دوبارہ اسٹارٹ کرنے سے مدد ملتی ہے۔ آپ کی ڈائری کی فائل میں کچھ نہیں بدلا۔';

  @override
  String get startOver => 'نئی ڈائری شروع کریں';

  @override
  String get startOverTitle => 'نئی ڈائری شروع کریں؟';

  @override
  String get startOverBody =>
      'پرانی ڈائری الگ رکھ دی جاتی ہے، حذف نہیں ہوتی، لیکن ایپ اسے اب نہیں پڑھ سکتی۔ اگر آپ کے پاس بیک اپ فائل ہے تو آپ اسے نئی ڈائری میں بحال کر سکتے ہیں۔';

  @override
  String get addAgain => 'دوبارہ شامل کریں';

  @override
  String addedMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count غذائیں شامل ہوئیں',
      one: '$count غذا شامل ہوئی',
    );
    return '$_temp0';
  }

  @override
  String addTo(String slot) {
    return '$slot میں شامل کریں';
  }

  @override
  String chosen(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count غذائیں',
      one: '$count غذا',
    );
    return '$_temp0';
  }

  @override
  String lessOf(String food) {
    return '$food کم کریں';
  }

  @override
  String moreOf(String food) {
    return '$food زیادہ کریں';
  }

  @override
  String quickAdd(String food) {
    return '$food شامل کریں';
  }

  @override
  String quickRemove(String food) {
    return '$food نکالیں';
  }

  @override
  String get chooseDay => 'دن چنیں';

  @override
  String dayLogged(String day) {
    return '$day، کچھ درج ہے';
  }

  @override
  String get setGoalNote => 'دیکھیں کہ ہر دن ہدف کے مقابلے میں کیسا رہا';

  @override
  String get tryExample => 'ان میں سے کوئی آزمائیں';

  @override
  String get example1 => '2 اڈلی اور سانبر';

  @override
  String get example2 => 'دال اور 2 روٹی';

  @override
  String get example3 => '1 پلیٹ چکن بریانی';

  @override
  String get log => 'درج کریں';

  @override
  String ofGrams(String grams) {
    return '⁦$grams g⁩ میں سے';
  }

  @override
  String get eatenToday => 'kcal آج کھائی گئیں';

  @override
  String get eatenThen => 'kcal کھائی گئیں';

  @override
  String kcalLeft(String kcal) {
    return '⁦$kcal kcal⁩ باقی';
  }

  @override
  String kcalOver(String kcal) {
    return '⁦$kcal kcal⁩ زیادہ';
  }

  @override
  String goalOf(String kcal) {
    return 'ہدف $kcal';
  }

  @override
  String get offlineChoice => 'صرف یہ فون';

  @override
  String get offlineChoiceNote =>
      'کچھ نہیں بھیجا جاتا۔ لکھیں، تلاش کریں یا اسکین کریں';

  @override
  String get aiOff => 'AI بند ہے';

  @override
  String nowInUse(String provider) {
    return '$provider استعمال میں ہے';
  }

  @override
  String whatItGets(String provider) {
    return '$provider کو کیا ملتا ہے';
  }

  @override
  String get whatServerGets => 'آپ کے سرور کو کیا ملتا ہے';

  @override
  String get yourKey => 'آپ کی کلید';

  @override
  String get yourServer => 'آپ کا سرور';

  @override
  String get paste => 'پیسٹ کریں';

  @override
  String get nothingToPaste =>
      'پیسٹ کرنے کے لیے کچھ نہیں ہے۔ پہلے اپنی کلید کاپی کریں۔';

  @override
  String get showKey => 'کلید دکھائیں';

  @override
  String get hideKey => 'کلید چھپائیں';

  @override
  String get modelName => 'ماڈل کا نام';

  @override
  String get modelNameHelp =>
      'اپنے سرور کی فہرست سے چننے کے لیے اسے خالی چھوڑ دیں';

  @override
  String get checkAndSave => 'چیک کر کے محفوظ کریں';

  @override
  String get tickBoth => 'آگے بڑھنے کے لیے دونوں خانوں پر نشان لگائیں';

  @override
  String get startDiary => 'میری ڈائری شروع کریں';

  @override
  String get quickMatchOffer => 'تصویر سے ڈشیں، انٹرنیٹ کے بغیر';

  @override
  String get quickMatchOn => 'تیار، انٹرنیٹ کے بغیر چلتی ہے';

  @override
  String get quickMatchStopped => 'مکمل نہیں ہوا';

  @override
  String downloadSize(int mb) {
    return '⁦$mb MB⁩ ڈاؤن لوڈ کریں';
  }

  @override
  String get continueDownload => 'ڈاؤن لوڈ جاری رکھیں';

  @override
  String get quickMatchRemoveTitle => 'فوری پہچان ہٹائیں؟';

  @override
  String quickMatchRemoveBody(int mb) {
    return 'اسے پھر سے استعمال کرنے کے لیے آپ کو ⁦$mb MB⁩ دوبارہ ڈاؤن لوڈ کرنا ہوگا۔';
  }

  @override
  String get whatDidYouEat => 'آپ نے کیا کھایا؟';

  @override
  String get typeHint => 'یا لکھیں، جیسے 3 ڈوسا اور چٹنی';

  @override
  String get speakReady => 'ٹیپ کریں اور بولیں';

  @override
  String get speakReadyNote => 'اپنی زبان میں بتائیں کہ آپ نے کیا کھایا';

  @override
  String secondsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count سیکنڈ باقی',
      one: '$count سیکنڈ باقی',
    );
    return '$_temp0';
  }

  @override
  String get writingDown => 'لکھا جا رہا ہے';

  @override
  String get speakInstead => 'بول کر بتائیں';

  @override
  String get speakSetUp => 'اپنا کھانا بول کر بتائیں';

  @override
  String get speakAgain => 'دوبارہ بولیں';

  @override
  String get noMicrophone => 'مائیکروفون بند ہے';

  @override
  String get photoTipTitle => 'پوری پلیٹ تصویر میں آئے';

  @override
  String get photoLoading => 'تیاری ہو رہی ہے';

  @override
  String get otherPhoto => 'دوسری تصویر چنیں';

  @override
  String get newPhoto => 'نئی تصویر لیں';

  @override
  String get photoReaders => 'آپ کی تصویر کون پڑھے؟';

  @override
  String get photoAi => 'کوئی AI کمپنی';

  @override
  String get photoAiNote =>
      'ہر غذا اور اس کی مقدار پہچانتی ہے۔ آپ کی اپنی کلید ضروری ہے۔';

  @override
  String get searchTheFood => 'غذائیں تلاش کریں';

  @override
  String get noneOfThese => 'ان میں سے کوئی نہیں؟ تلاش کریں';

  @override
  String get noFoodTitle => 'کوئی غذا نہیں ملی';

  @override
  String get cameraClosed => 'کیمرا نہیں کھلا';

  @override
  String get lookingUp => 'تلاش ہو رہی ہے';

  @override
  String get chooseAmount => 'مقدار چنیں';

  @override
  String get cameraStarting => 'کیمرا شروع ہو رہا ہے';

  @override
  String get scannerDenied =>
      'CaloLens کو کیمرا استعمال کرنے کی اجازت نہیں ہے۔ فون کی سیٹنگز میں اجازت دیں، یا نمبر لکھیں۔';

  @override
  String get scannerFailed => 'دوبارہ کوشش کریں، یا نمبر لکھیں۔';

  @override
  String get lightOn => 'لائٹ آن کریں';

  @override
  String get lightOff => 'لائٹ بند کریں';

  @override
  String get barcodeDigits => '8 سے 14 ہندسے';

  @override
  String get barcodeOffTitle => 'آن لائن تلاش بند ہے';

  @override
  String get barcodeTurnOn => 'آن کر کے تلاش کریں';

  @override
  String get failedKey => 'کلید کام نہیں کر رہی';

  @override
  String get failedCredit => 'کریڈٹ ختم';

  @override
  String get failedBusy => 'بہت زیادہ درخواستیں';

  @override
  String get failedModel => 'نامعلوم ماڈل';

  @override
  String get failedNetwork => 'کنکشن نہیں ہے';

  @override
  String get failedSlow => 'بہت دیر لگ گئی';

  @override
  String get failedSpeech => 'کوئی لفظ سنائی نہیں دیا';

  @override
  String get failedOther => 'یہ نہیں ہو سکا';

  @override
  String quickMatchNote(int mb) {
    return 'اسی فون پر ڈشیں تجویز کرتی ہے، AI یا انٹرنیٹ کے بغیر۔ ⁦$mb MB⁩۔';
  }

  @override
  String get quickMatchLooking => 'اسی فون پر دیکھا جا رہا ہے';

  @override
  String get kcalInMeal => 'kcal اس کھانے میں';

  @override
  String foodsInMeal(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'غذائیں اس کھانے میں',
      one: 'غذا اس کھانے میں',
    );
    return '$_temp0';
  }

  @override
  String get foods => 'غذائیں';

  @override
  String get mealNotSaved => 'کھانا محفوظ نہیں ہوا';

  @override
  String get changesNotSaved => 'تبدیلیاں محفوظ نہیں ہوئیں';

  @override
  String get saveFailed => 'کھانا محفوظ نہیں ہوا۔ دوبارہ کوشش کریں۔';

  @override
  String fatNote(String level) {
    return 'تیل یا گھی: $level';
  }

  @override
  String ourGuess(String amount) {
    return 'ہمارا اندازہ: $amount';
  }

  @override
  String get otherAmount => 'کوئی اور';

  @override
  String get noFoodsLeft =>
      'یہ کھانا خالی ہے۔ اسے محفوظ کرنے کے لیے کوئی غذا شامل کریں۔';

  @override
  String get searchFood => 'اسے تلاش کریں';

  @override
  String kcalFrom(String foods) {
    return 'kcal ان سے: $foods';
  }

  @override
  String leftToday(String kcal) {
    return 'آج ⁦$kcal kcal⁩ باقی';
  }

  @override
  String noSummary(String reason) {
    return 'اس بار خلاصہ نہیں ہے۔ $reason';
  }

  @override
  String get stopReading => 'پڑھنا بند کریں';

  @override
  String get kcalUnit => 'kcal';

  @override
  String get searchAnyLanguage => 'کوئی بھی غذا، کوئی بھی زبان';

  @override
  String get searchAnyLanguageBody =>
      'تلاش انٹرنیٹ کے بغیر کام کرتی ہے۔ کوئی ایک آزمائیں:';

  @override
  String get tryEnglish => 'idli';

  @override
  String get tryMalayalam => 'ചോറ്';

  @override
  String get tryHindi => 'दाल';

  @override
  String get noResultsBody =>
      'کم حروف یا کوئی دوسری املا آزمائیں۔ یا اسے ایک بار شامل کر لیں، اگلی بار یہیں مل جائے گی۔';

  @override
  String get dishesNote =>
      'ڈشیں ہماری اپنی ترکیبوں سے ہیں، جو ابھی مسودے ہیں۔ بنیادی غذائیں USDA اور برطانیہ سے آتی ہیں۔';

  @override
  String get tagYours => 'آپ کی';

  @override
  String editNamed(String food) {
    return '$food میں ترمیم';
  }

  @override
  String get chosenFoods => 'چنی ہوئی غذائیں';

  @override
  String get showChosen => 'چنی ہوئی غذائیں دکھائیں';

  @override
  String takenOut(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count غذائیں نکالی گئیں',
      one: '$count غذا نکالی گئی',
    );
    return '$_temp0';
  }

  @override
  String get newFood => 'نئی غذا';

  @override
  String get saveFood => 'غذا محفوظ کریں';

  @override
  String get foodDeleted => 'غذا حذف ہو گئی۔ درج کیے ہوئے کھانے باقی رہیں گے۔';

  @override
  String get nameNeeded => 'غذا کا نام لکھیں۔';

  @override
  String get kcalNeeded => 'kcal لکھیں۔';

  @override
  String get energyIn => 'توانائی';

  @override
  String get hundredGrams => '⁦100 g⁩ میں';

  @override
  String oneOf(String unit) {
    return '1 $unit میں';
  }

  @override
  String oneWeighs(String unit) {
    return '1 $unit کا وزن';
  }

  @override
  String get usualWeight => 'یہ عام وزن ہے۔ اگر آپ کا مختلف ہے تو اسے بدل دیں۔';

  @override
  String get energyWorkedOut => 'حساب پروٹین، کاربس اور چکنائی سے لگایا گیا';

  @override
  String kcalTooHigh(String grams, String max) {
    return '⁦$grams g⁩ غذا میں زیادہ سے زیادہ ⁦$max kcal⁩ ہوتی ہیں۔';
  }

  @override
  String isForOne(String unit) {
    return 'یہ 1 $unit کے لیے ہے';
  }

  @override
  String get macros => 'پروٹین، کاربس اور چکنائی';

  @override
  String get optional => 'اختیاری';

  @override
  String macrosAddUp(String kcal, String typed) {
    return 'ان کا مجموعہ تقریباً ⁦$kcal kcal⁩ بنتا ہے، $typed نہیں۔';
  }

  @override
  String useKcal(String kcal) {
    return '⁦$kcal kcal⁩ استعمال کریں';
  }

  @override
  String get brandAndMeasure => 'برانڈ اور پیمانہ';

  @override
  String get brand => 'برانڈ';

  @override
  String get trendsAverage => 'kcal روزانہ، اوسطاً';

  @override
  String get trendsTodayOnly => 'kcal آج اب تک';

  @override
  String trendsOneDay(String day) {
    return 'kcal، $day کے دن';
  }

  @override
  String nearGoal(String goal) {
    return 'آپ کے ہدف $goal کے قریب۔';
  }

  @override
  String underGoal(String kcal, String goal) {
    return 'آپ کے ہدف $goal سے ⁦$kcal kcal⁩ کم۔';
  }

  @override
  String overGoal(String kcal, String goal) {
    return 'آپ کے ہدف $goal سے ⁦$kcal kcal⁩ زیادہ۔';
  }

  @override
  String betweenDays(String low, String high) {
    return '$low سے ⁦$high kcal⁩ کے درمیان، دن کے حساب سے۔';
  }

  @override
  String get averageSoon => 'آپ کا اوسط پہلے پورے دن کے بعد نظر آئے گا۔';

  @override
  String fromFullDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count پورے دنوں سے۔',
      one: '$count پورے دن سے۔',
    );
    return '$_temp0';
  }

  @override
  String get todayLater => 'آج کا دن ختم ہونے کے بعد گنا جائے گا۔';

  @override
  String factsSoon(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'مزید $count دن کھانا درج کریں، پھر خاص باتیں نظر آئیں گی۔',
      one: 'مزید $count دن کھانا درج کریں، پھر خاص باتیں نظر آئیں گی۔',
    );
    return '$_temp0';
  }

  @override
  String factTarget(int hit, int days) {
    return '$days میں سے $hit دن ہدف پر';
  }

  @override
  String factTargetNote(String goal) {
    return '$goal کے 10% کے اندر';
  }

  @override
  String factMore(String kcal) {
    return 'روزانہ ⁦$kcal kcal⁩ زیادہ';
  }

  @override
  String factLess(String kcal) {
    return 'روزانہ ⁦$kcal kcal⁩ کم';
  }

  @override
  String factThanBefore(int count) {
    return 'اس سے پہلے کے $count دنوں کے مقابلے میں';
  }

  @override
  String get factSame => 'توانائی تقریباً اتنی ہی';

  @override
  String factAsBefore(int count) {
    return 'جتنی اس سے پہلے کے $count دنوں میں تھی';
  }

  @override
  String factWeekendMore(String kcal) {
    return 'ویک اینڈ پر ⁦$kcal kcal⁩ زیادہ';
  }

  @override
  String factWeekendLess(String kcal) {
    return 'ویک اینڈ پر ⁦$kcal kcal⁩ کم';
  }

  @override
  String get factWeekendNote => 'ہفتے کے باقی دنوں کے مقابلے میں';

  @override
  String factHighest(String day) {
    return 'سب سے زیادہ: $day';
  }

  @override
  String get factHighestToday => 'آج سب سے زیادہ';

  @override
  String factProtein(String grams) {
    return 'پروٹین روزانہ ⁦$grams g⁩';
  }

  @override
  String factProteinShort(String grams) {
    return 'ہدف سے ⁦$grams g⁩ کم';
  }

  @override
  String get factProteinNear => 'آپ کے ہدف کے قریب';

  @override
  String get factProteinReached => 'ہدف پورا ہوا';

  @override
  String get touchBar => 'کسی بار کو چھو کر اس کا دن دیکھیں';

  @override
  String get notLogged => 'درج نہیں';

  @override
  String get todaySoFar => 'آج اب تک';

  @override
  String get goalWord => 'ہدف';

  @override
  String get averageWord => 'اوسط';

  @override
  String openDay(String day) {
    return '$day کھولیں';
  }

  @override
  String barsWords(int days, String said, int empty) {
    String _temp0 = intl.Intl.pluralLogic(
      empty,
      locale: localeName,
      other: '$empty دن کچھ درج نہیں ہے۔',
      one: '$empty دن کچھ درج نہیں ہے۔',
      zero: 'ہر دن کچھ نہ کچھ درج ہے۔',
    );
    return '$days دنوں کا بار چارٹ۔ $said۔ $_temp0';
  }

  @override
  String get averageDay => 'ایک اوسط دن';

  @override
  String get macroShare =>
      'ہر کارڈ اتنا بھرتا ہے جتنا آپ کی توانائی میں اس کا حصہ ہے۔';

  @override
  String daysWithMeals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'دن جن میں کھانا درج ہوا',
      one: 'دن جس میں کھانا درج ہوا',
    );
    return '$_temp0';
  }

  @override
  String ofLastDays(int count) {
    return 'پچھلے $count دنوں میں سے۔';
  }

  @override
  String factInARow(int count) {
    return 'لگاتار $count دن کھانا درج ہوا';
  }

  @override
  String get upToToday => 'آج تک';

  @override
  String get upToYesterday => 'گزشتہ کل تک';

  @override
  String factMost(String meal) {
    return 'سب سے زیادہ بار درج: $meal';
  }

  @override
  String onDays(int count) {
    return '$count دن';
  }

  @override
  String mealCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count کھانے',
      one: '$count کھانا',
    );
    return '$_temp0';
  }

  @override
  String get trendsEmptyTitle => 'اپنے ہفتے کو جانیں';

  @override
  String get lookBack => 'اور پیچھے کے دن دیکھیں، یا کھانا درج کریں۔';

  @override
  String get highestWord => 'سب سے زیادہ والا دن';

  @override
  String get logMeal => 'کھانا درج کریں';

  @override
  String nothingInDays(int count) {
    return 'پچھلے $count دنوں میں کچھ نہیں';
  }

  @override
  String showDays(int count) {
    return '$count دن دکھائیں';
  }

  @override
  String get trendsFailed =>
      'آپ کے دن لوڈ نہیں ہوئے۔ آپ کی ڈائری میں کچھ نہیں بدلا۔';

  @override
  String get weightFailed => 'آپ کا وزن لوڈ نہیں ہوا۔';

  @override
  String get weightFirst => 'اپنا وزن شامل کریں';

  @override
  String get weightFirstNote => 'دیکھیں کہ یہ وقت کے ساتھ کیسے بدلتا ہے';

  @override
  String weightLess(String weight, String day) {
    return '$day کے مقابلے میں $weight کم';
  }

  @override
  String weightMore(String weight, String day) {
    return '$day کے مقابلے میں $weight زیادہ';
  }

  @override
  String weightSame(String day) {
    return 'تقریباً اتنا ہی جتنا $day کو تھا';
  }

  @override
  String get weightNow => 'آج کا وزن';

  @override
  String get weightChangeToday => 'آج کا وزن بدلیں';

  @override
  String get weightSaved => 'وزن محفوظ ہو گیا';

  @override
  String get weightDeleted => 'وزن حذف ہو گیا';

  @override
  String weightDelete(String day) {
    return '$day کا وزن حذف کریں';
  }

  @override
  String weightWords(int count, String low, String high) {
    return 'آپ کے وزن کا لائن چارٹ۔ $low سے $high کے درمیان $count اندراجات۔';
  }

  @override
  String get goalNotSet => 'ابھی مقرر نہیں';

  @override
  String get goalIs => 'میرا روزانہ کا ہدف، kcal میں';

  @override
  String get goalExample => 'ایک مثال، kcal روزانہ';

  @override
  String get goalExampleNote => 'نیچے اپنی عمر، قد اور وزن سیٹ کریں۔';

  @override
  String get goalExampleOwn => 'وہ نمبر سیٹ کریں جو آپ رکھنا چاہیں۔';

  @override
  String get goalOwnNote => 'یہ نمبر آپ نے خود چنا ہے۔';

  @override
  String get goalSplit =>
      'ایک متوازن دن: 20% توانائی پروٹین سے، 50% کاربس سے، 30% چکنائی سے۔';

  @override
  String get forAdults => 'یہ کیلکولیٹر بالغوں کے لیے ہے';

  @override
  String get aboutMe => 'میرے بارے میں';

  @override
  String get unitYears => 'سال';

  @override
  String get unitKcal => 'kcal روزانہ';

  @override
  String unitHeight(String feet, String inches) {
    return 'cm (⁦$feet ft $inches in⁩)';
  }

  @override
  String get typeYours => 'اپنا نمبر یہاں سیٹ کریں۔';

  @override
  String typeBetween(String min, String max) {
    return '$min سے $max تک کا کوئی نمبر لکھیں۔';
  }

  @override
  String get aimLose => 'کم کرنا';

  @override
  String get aimKeep => 'برقرار';

  @override
  String get aimGain => 'بڑھانا';

  @override
  String goalSaved(String kcal) {
    return 'آپ کا ہدف روزانہ ⁦$kcal kcal⁩ ہے';
  }

  @override
  String get removeGoal => 'ہدف ہٹائیں';

  @override
  String get goalRemoved => 'ہدف ہٹا دیا گیا';

  @override
  String get backupNote =>
      'اپنی ڈائری کو فائل میں محفوظ کریں، یا اسے واپس لائیں';

  @override
  String get backupSave => 'محفوظ کریں';

  @override
  String get backupRestore => 'بحال کریں';

  @override
  String get backupHolds => 'فائل میں ہے';

  @override
  String get backupHoldsList => 'ڈائری اور غذائیں\nہدف اور وزن\nسیٹنگز';

  @override
  String get backupLeavesOut => 'شامل نہیں';

  @override
  String get backupLeavesOutList => 'API کلیدیں\nAI کی ہسٹری';

  @override
  String get restoreIntro =>
      'بیک اپ کو آپ کی ڈائری میں شامل کرتا ہے۔ کچھ بھی حذف نہیں ہوتا۔';

  @override
  String get restoreAdds => 'شامل ہوں گے';

  @override
  String get restoreAddsList => 'کھانے اور غذائیں\nہدف اور وزن';

  @override
  String get restoreKeeps => 'باقی رہیں گے';

  @override
  String get restoreKeepsList =>
      'آپ کے نئے کھانے\nآپ کی API کلیدیں\nآپ کی تصویریں';

  @override
  String get chooseBackup => 'فائل چنیں';

  @override
  String get chooseOtherBackup => 'دوسری فائل چننے کے لیے ٹیپ کریں';

  @override
  String get passphraseRepeat =>
      'اسے دوسری بار لکھیں، یا چیک کرنے کے لیے آنکھ پر ٹیپ کریں۔';

  @override
  String passphraseHint(int count) {
    return '$count یا اس سے زیادہ حروف۔ ایک چھوٹا سا جملہ اچھا رہتا ہے۔';
  }

  @override
  String passphraseLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'مزید $count حروف',
      one: 'مزید $count حرف',
    );
    return '$_temp0';
  }

  @override
  String get passphraseGood => 'لمبائی کافی ہے۔ جتنا لمبا، اتنا محفوظ۔';

  @override
  String get backupLocking => 'لاک ہو رہا ہے';

  @override
  String get backupOpening => 'کھل رہا ہے';

  @override
  String get backupIs => 'آپ کا بیک اپ';

  @override
  String get backupSavedWord => 'محفوظ ہے';

  @override
  String backupSavedNote(String file) {
    return '$file\nفائل اور اس کا پاس ورڈ دو محفوظ جگہوں پر رکھیں۔';
  }

  @override
  String mealsRestored(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'کھانے بحال ہوئے',
      one: 'کھانا بحال ہوا',
    );
    return '$_temp0';
  }

  @override
  String get backupNothingNew =>
      'اس بیک اپ کا ہر کھانا اور ہر غذا آپ کی ڈائری میں پہلے سے موجود تھی۔';

  @override
  String backupUpToDate(int foods) {
    String _temp0 = intl.Intl.pluralLogic(
      foods,
      locale: localeName,
      other: '، آپ کی اپنی $foods غذاؤں کے ساتھ',
      one: '، آپ کی اپنی $foods غذا کے ساتھ',
      zero: '',
    );
    return 'آپ کی ڈائری اپ ٹو ڈیٹ ہے$_temp0۔';
  }

  @override
  String get aiSummariesOffline =>
      'یہ تب شروع ہوگا جب آپ چنیں کہ خلاصے کون لکھے';

  @override
  String get foodISeeMostNote => 'تلاش کرنے پر یہ ڈشیں سب سے پہلے آتی ہیں۔';

  @override
  String get aiActivityNote => 'ہر درخواست، اور Sarvam AI کے لیے خرچ کا اندازہ';

  @override
  String get requestsSoFar => 'اس فہرست میں AI کی درخواستیں';

  @override
  String get costSoFar => 'ان درخواستوں کے خرچ کا اندازہ';

  @override
  String rupees(String amount) {
    return '₹$amount';
  }

  @override
  String get costNote =>
      'صرف Sarvam، ٹیکس سے پہلے، اس کی دسمبر 2026 کی قیمتوں کے حساب سے۔ اصل خرچ آپ کا Sarvam اکاؤنٹ دکھاتا ہے۔';

  @override
  String get showOlder => 'پرانی درخواستیں دکھائیں';

  @override
  String get historyDeleted => 'ہسٹری حذف ہو گئی';

  @override
  String get historyFailed => 'فہرست پڑھی نہیں جا سکی۔';

  @override
  String get sourcesIntro => 'نمبر کہاں سے آتے ہیں، اور کتنے یقینی ہیں۔';

  @override
  String get barcodeFoundNote => 'مل گیا۔ مقدار چننے کے لیے ٹیپ کریں۔';

  @override
  String goalMacros(String protein, String carbs, String fat) {
    return '⁦$protein g⁩ پروٹین، ⁦$carbs g⁩ کاربس، ⁦$fat g⁩ چکنائی';
  }

  @override
  String quickMatchAskTitle(int mb) {
    return '⁦$mb MB⁩ ڈاؤن لوڈ کریں؟';
  }

  @override
  String get download => 'ڈاؤن لوڈ کریں';

  @override
  String get openingDiary => 'آپ کی ڈائری کھل رہی ہے';

  @override
  String get startFailedAgain =>
      'فون دوبارہ اسٹارٹ کریں، پھر کوشش کریں۔ آپ کی ڈائری کی فائل میں کچھ نہیں بدلا۔';

  @override
  String get foodGone => 'یہ غذا اب آپ کے فون پر نہیں ہے۔';

  @override
  String get goBack => 'واپس جائیں';

  @override
  String get checkServerAndUse => 'سرور چیک کر کے استعمال کریں';

  @override
  String get checkingServer => 'سرور چیک ہو رہا ہے';

  @override
  String get serverKeyStored =>
      'صرف اگر آپ کا سرور کلید مانگے۔ یہ اس فون کے محفوظ اسٹوریج میں رکھی جاتی ہے۔';

  @override
  String get removeServer => 'یہ سرور ہٹائیں';

  @override
  String get serverRemoved => 'سرور اس فون سے ہٹا دیا گیا';

  @override
  String get adultConfirmed => 'آپ کی عمر 18 سال یا اس سے زیادہ ہے';

  @override
  String consented(String provider) {
    return 'آپ نے یہ ڈیٹا $provider کو بھیجنے پر رضامندی دی ہے';
  }

  @override
  String get quickMatchDamaged =>
      'فائل خراب حالت میں پہنچی۔ اسے دوبارہ ڈاؤن لوڈ کریں۔';

  @override
  String quickMatchFull(int mb) {
    return 'اس فون میں جگہ بہت کم ہے۔ ⁦$mb MB⁩ خالی کریں، پھر جاری رکھیں۔';
  }

  @override
  String get cancelDownload => 'ڈاؤن لوڈ منسوخ کریں';

  @override
  String get restoreKeepsSettings => 'آپ کی سیٹنگز';

  @override
  String get goalNotSaved => 'ہدف محفوظ نہیں ہوا';

  @override
  String goalSavedWeight(String kcal, String weight) {
    return 'آپ کا ہدف روزانہ ⁦$kcal kcal⁩ ہے۔ وزن محفوظ ہو گیا: $weight۔';
  }

  @override
  String get todayWord => 'آج';

  @override
  String barsOnly(String day) {
    return 'صرف $day کا کھانا درج ہے';
  }

  @override
  String barsOneFull(String day) {
    return '$day واحد پورا دن ہے';
  }

  @override
  String barsEnds(String high, String low) {
    return 'سب سے زیادہ $high، سب سے کم $low';
  }

  @override
  String get barsSame => 'ہر پورے دن ایک جتنا';

  @override
  String barsMeals(int low, int high) {
    return 'روزانہ $low سے $high کھانے';
  }

  @override
  String barsMealsSame(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count کھانے',
      one: '$count کھانا',
    );
    return 'روزانہ $_temp0';
  }

  @override
  String get weightAboveZero => '⁦0 g⁩ سے زیادہ وزن لکھیں۔';

  @override
  String get foodNotSaved => 'غذا محفوظ نہیں ہوئی';

  @override
  String get searching => 'تلاش ہو رہی ہے';

  @override
  String foodsFound(int count, String query) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count غذائیں',
      one: '$count غذا',
    );
    return '“$query” کے لیے $_temp0';
  }

  @override
  String saveMealOpen(int count) {
    return 'کھانا محفوظ کریں، $count کو چیک کرنا باقی ہے';
  }

  @override
  String get deleteMeal => 'کھانا حذف کریں';

  @override
  String get savedMealEmpty =>
      'یہ کھانا خالی ہے۔ کوئی غذا شامل کریں یا اسے حذف کر دیں۔';

  @override
  String get whichMeal => 'یہ کس وقت کا کھانا ہے؟';

  @override
  String get micFailedTitle => 'مائیکروفون شروع نہیں ہوا';

  @override
  String get micStarting => 'ایک لمحہ';

  @override
  String get micStartingNote => 'مائیکروفون شروع ہو رہا ہے';

  @override
  String get recordingLost =>
      'ریکارڈنگ استعمال نہیں ہو سکی۔ دوبارہ کوشش کریں، یا اپنا کھانا لکھ کر بتائیں۔';

  @override
  String get speakMore => 'بول کر شامل کریں';

  @override
  String get openPhoneSettings => 'فون کی سیٹنگز کھولیں';

  @override
  String get noCamera => 'کیمرا بند ہے';

  @override
  String get cameraDenied =>
      'CaloLens کو کیمرا استعمال کرنے کی اجازت نہیں ہے۔ فون کی سیٹنگز میں اجازت دیں، یا گیلری سے تصویر چنیں۔';

  @override
  String get galleryClosed => 'گیلری نہیں کھلی';

  @override
  String get galleryFailed => 'دوبارہ کوشش کریں، یا تصویر لیں۔';

  @override
  String get photoStays =>
      'تصویر اسی فون پر پڑھی جاتی ہے۔ کچھ بھی بھیجا نہیں جاتا۔';

  @override
  String get appFailed => 'ایپ میں کچھ گڑبڑ ہو گئی۔ دوبارہ کوشش کریں۔';

  @override
  String photoAsk(String provider) {
    return 'اس کے بجائے $provider سے پوچھیں';
  }

  @override
  String dayEmpty(String day) {
    return '$day، کچھ درج نہیں';
  }

  @override
  String dayKcal(String day, String kcal) {
    return '$day، ⁦$kcal kcal⁩';
  }

  @override
  String dayKcalOf(String day, String kcal, String goal) {
    return '$day، $goal میں سے ⁦$kcal kcal⁩';
  }

  @override
  String get whatDidYouEatYesterday => 'کل آپ نے کیا کھایا تھا؟';

  @override
  String whatDidYouEatOn(String day) {
    return '$day کو آپ نے کیا کھایا تھا؟';
  }

  @override
  String foodChanged(String food) {
    return '$food کو بدل دیا';
  }

  @override
  String triedTimes(int count) {
    return '$count بار کوشش کی گئی۔';
  }

  @override
  String get serverNeedsKey => 'آپ کا سرور کلید مانگ رہا ہے۔ اسے یہاں لکھیں۔';

  @override
  String get noServerHere =>
      'اس پتے پر کوئی AI سروس نہیں ہے۔ پتہ اکثر /v1 پر ختم ہوتا ہے۔';

  @override
  String setupNotSaved(String provider) {
    return '$provider سے رابطہ ٹھیک ہے، لیکن یہ فون آپ کا سیٹ اپ محفوظ نہیں کر سکا۔ دوبارہ کوشش کریں۔';
  }

  @override
  String get aiNotOpened => 'آپ کی AI کی سیٹنگز نہیں کھلیں۔';

  @override
  String get keyNotRemoved => 'کلید نہیں ہٹائی گئی۔';

  @override
  String get serverNotRemoved => 'سرور نہیں ہٹایا گیا۔';

  @override
  String get setupNotRestored => 'بحال نہیں ہوا۔ اسے دوبارہ سیٹ اپ کریں۔';

  @override
  String get backupSaveFailed =>
      'بیک اپ محفوظ نہیں ہوا۔ دوبارہ کوشش کریں، یا کوئی دوسری جگہ چنیں۔';

  @override
  String get backupReadFailed => 'فائل پڑھی نہیں جا سکی۔ اسے دوبارہ چنیں۔';

  @override
  String get backupRestoreFailed =>
      'بیک اپ بحال نہیں ہوا۔ کچھ بھی نہیں بدلا گیا۔ دوبارہ کوشش کریں۔';

  @override
  String get backupSaved => 'بیک اپ محفوظ ہو گیا';

  @override
  String get backupNotSaved => 'بیک اپ محفوظ نہیں ہوا';

  @override
  String get backupRestored => 'بیک اپ بحال ہو گیا';

  @override
  String get backupNotRestored => 'بیک اپ بحال نہیں ہوا';

  @override
  String get openAgain => 'کھولیں';

  @override
  String get shortcutsFailed =>
      'آپ کی پسندیدہ اور حالیہ غذائیں لوڈ نہیں ہوئیں۔';

  @override
  String foodsNotAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count غذائیں شامل نہیں ہوئیں',
      one: '$count غذا شامل نہیں ہوئی',
    );
    return '$_temp0';
  }

  @override
  String get checkEstimate => 'اندازہ چیک کریں';

  @override
  String withProtein(String protein) {
    return 'ساتھ میں ⁦$protein g⁩ پروٹین';
  }

  @override
  String get mealChanged => 'کھانا بدل دیا گیا';

  @override
  String get micLeftTitle => 'ریکارڈنگ رک گئی';

  @override
  String get micLeft =>
      'ایپ چھوڑنے یا اسکرین بند ہونے پر ریکارڈنگ ختم ہو جاتی ہے۔ کچھ بھی بھیجا نہیں گیا۔';

  @override
  String get setupLeft => 'سیٹ اپ محفوظ نہیں ہوا';

  @override
  String get photosTitle => 'کھانوں کی تصویریں';

  @override
  String get photosNote => 'وہ سب کھانے جن کی آپ نے تصویر لی';

  @override
  String get photosEmpty => 'ابھی کوئی تصویر نہیں';

  @override
  String get photosEmptyBody =>
      'تصویر کے ساتھ کوئی کھانا درج کریں، پھر آپ اسے یہاں دوبارہ دیکھ سکیں گے۔';

  @override
  String get photosOff => 'تصویریں نہیں رکھی جاتیں';

  @override
  String get photosOffBody =>
      'اسے آن کریں، پھر آپ کے درج کیے ہوئے ہر کھانے کی تصویر اس فون پر رہے گی۔';

  @override
  String get photosFailed => 'آپ کی تصویریں پڑھی نہیں جا سکیں۔';

  @override
  String get photosWhere =>
      'آپ کی تصویریں صرف اس فون پر ہیں۔ چاہیں تو بیک اپ میں انہیں بھی لے سکتے ہیں۔';

  @override
  String get photosDeleteAll => 'سب تصویریں حذف کریں';

  @override
  String get photosDeleteAllTitle => 'کھانوں کی سب تصویریں حذف کریں؟';

  @override
  String get photosDeleteAllBody =>
      'آپ کے کھانے اور ان کی کیلوریز باقی رہیں گی۔ تصویریں واپس نہیں لائی جا سکتیں۔';

  @override
  String get photosDeleted => 'سب تصویریں حذف ہو گئیں';

  @override
  String get photosNotDeleted => 'تصویریں حذف نہیں ہوئیں۔ دوبارہ کوشش کریں۔';

  @override
  String get photoDelete => 'تصویر حذف کریں';

  @override
  String get photoDeleted => 'تصویر حذف ہو گئی';

  @override
  String get photoNotDeleted => 'تصویر حذف نہیں ہوئی۔ دوبارہ کوشش کریں۔';

  @override
  String get photoKept => 'تصویر محفوظ ہو گئی';

  @override
  String get photoKeptNote => 'اپنے کھانوں کی سب تصویریں دیکھیں';

  @override
  String get photoOpen => 'آپ کے کھانے کی تصویر، اسے کھولیں';

  @override
  String photoOf(int n, int count) {
    return 'تصویر $n، کل $count';
  }

  @override
  String get engineTitle => 'انجن';

  @override
  String get engineQuestion => 'کون کیا کرتا ہے؟';

  @override
  String get engineIntro =>
      'CaloLens کا اپنا کوئی سرور یا AI نہیں ہے۔ یہ آپ کے اکاؤنٹ پر ان AI کمپنیوں کے ساتھ کام کرتا ہے جنہیں آپ چنیں، اور ہر کام کسی الگ کمپنی کو دیا جا سکتا ہے۔';

  @override
  String get readAgain => 'پڑھیں اور رضامندی دیں';

  @override
  String get setupTitle => 'آپ کی کلیدوں کے لیے تجویز';

  @override
  String get setupBest => 'بہترین نتائج';

  @override
  String get setupLow => 'سب سے کم قیمت';

  @override
  String get setupOne => 'صرف ایک کمپنی';

  @override
  String get setupOneNote => 'سب کچھ اسی کو جاتا ہے جسے آپ چنیں';

  @override
  String setupOnly(String provider) {
    return 'صرف $provider';
  }

  @override
  String get setupOwn => 'آپ کی اپنی ترتیب';

  @override
  String setupAll(String provider) {
    return '$provider: سب کچھ۔';
  }

  @override
  String setupAllBut(String provider, String jobs) {
    return '$provider: سب کچھ، سوائے $jobs۔';
  }

  @override
  String setupPart(String provider, String jobs) {
    return '$provider: $jobs۔';
  }

  @override
  String setupRest(String provider) {
    return '$provider: باقی سب۔';
  }

  @override
  String andJoin(String first, String last) {
    return '$first اور $last';
  }

  @override
  String get jobsTitle => 'ہر کام';

  @override
  String get jobsUnderstand => 'کھانے کو سمجھنا';

  @override
  String get jobsDecide => 'صحیح غذا اور مقدار چننا';

  @override
  String get jobsTell => 'آپ کو اس کے بارے میں بتانا';

  @override
  String modelBy(String model, String provider) {
    return '$model، $provider';
  }

  @override
  String get keysTitle => 'آپ کی کلیدیں';

  @override
  String get keyReady => 'کلید محفوظ ہے';

  @override
  String get googleNote => 'تصویریں، آواز اور پڑھ کر سنانا';

  @override
  String get googleData =>
      'Google کی شرائط کہتی ہیں کہ یہ سروس پیشہ ورانہ یا کاروباری استعمال کے لیے ہے، عام صارفین کے لیے نہیں، اور صرف بالغوں کے لیے ہے۔ مفت کلید کے ساتھ Google آپ کی تصویریں اور الفاظ اپنی پروڈکٹس کو بہتر بنانے کے لیے استعمال کر سکتا ہے، اور لوگ انہیں پڑھ سکتے ہیں۔ بلنگ آن ہو تو وہ ایسا نہیں کرتا۔ یورپی اقتصادی علاقے (EEA)، سوئٹزرلینڈ اور برطانیہ میں آپ کے لیے بلنگ ضروری ہے۔ رضامندی دینے سے پہلے شرائط پڑھیں۔';

  @override
  String get readTerms => 'شرائط پڑھیں';

  @override
  String get whichKey => 'مجھے کون سی کلید لینی چاہیے؟';

  @override
  String get whichKeySarvam =>
      'ایک کلید: Sarvam AI ہر کام کرتا ہے اور ہندوستانی زبانوں کے لیے بنا ہے۔ یہ واحد AI کمپنی ہے جسے ہم نے اصلی کھانوں کے ساتھ آزمایا ہے۔';

  @override
  String get whichKeyGoogle =>
      'ایک کلید: Google بھی ہر کام کرتا ہے اور اس کا ایک مفت پلان ہے۔ مفت کلید کے ساتھ Google آپ کا بھیجا ہوا ڈیٹا استعمال کر سکتا ہے اور لوگ اسے پڑھ سکتے ہیں۔';

  @override
  String get whichKeyTwo =>
      'دو کلیدیں: Sarvam AI اور Google۔ Google تصویریں دیکھتا ہے، باقی کام Sarvam AI کرتا ہے۔';

  @override
  String get whichKeyOthers =>
      'یہاں OpenAI میں پڑھ کر سنانے کی سہولت نہیں ہے، اور Anthropic میں آواز کی کوئی سہولت ہے ہی نہیں۔ دونوں Sarvam AI یا Google کے ساتھ مل کر سب سے اچھا کام کرتے ہیں۔';

  @override
  String get whichKeyHonest =>
      'یہ مشورہ اس پر مبنی ہے جو AI کمپنیاں اپنے ماڈلوں کے بارے میں کہتی ہیں، اور Sarvam AI کی ہماری اپنی جانچ پر۔ ہم نے مختلف کمپنیوں کے درمیان تصویروں کا موازنہ نہیں کیا ہے۔';

  @override
  String get howTitle => 'CaloLens کیسے کام کرتا ہے';

  @override
  String get howNote => 'تصویر سے نمبر تک، قدم بہ قدم';

  @override
  String get jobPhotoAbout =>
      'آپ کی تصویر دیکھ کر ہر غذا کا نام اور مقدار بتاتا ہے۔';

  @override
  String get jobTextAbout =>
      'آپ کی لکھی یا بولی ہوئی بات پڑھ کر غذاؤں کے نام بتاتا ہے۔ جو غذا غذائی ٹیبل میں نہ ہو، اس کا اندازہ بھی لگاتا ہے۔';

  @override
  String get jobPhotoDecisionAbout =>
      'تصویر کو دوبارہ دیکھ کر چھوٹے سوالوں کے جواب دیتا ہے۔ یہ ٹیبل کی کون سی غذا ہے؟ مقدار کتنی ہے؟ تیل کتنا ہے؟ جب اسے یقین نہ ہو تو ایپ آپ سے پوچھتی ہے۔';

  @override
  String get jobTextDecisionAbout =>
      'آپ کے الفاظ کو دوبارہ پڑھ کر چھوٹے سوالوں کے جواب دیتا ہے۔ یہ ٹیبل کی کون سی غذا ہے؟ تیل کتنا ہے؟ جب اسے یقین نہ ہو تو ایپ آپ سے پوچھتی ہے۔';

  @override
  String get jobSummaryAbout =>
      'محفوظ کیے ہوئے کھانے کے بارے میں چند جملے لکھتا ہے، صرف ان نمبروں سے جن کی آپ نے تصدیق کی۔';

  @override
  String get jobSpeechAbout => 'آپ کی بولی ہوئی بات لکھتا ہے۔';

  @override
  String get jobVoiceAbout => 'خلاصہ آپ کو پڑھ کر سناتا ہے۔';

  @override
  String get jobPhotoOff =>
      'غذائیں آپ چنتے ہیں، یا فوری پہچان انہیں تجویز کرتی ہے';

  @override
  String get jobTextOff => 'اس فون پر سادہ اصول غذائیں پہچانتے ہیں';

  @override
  String get jobDecisionOff =>
      'سادہ اصول چنتے ہیں، اور ایپ آپ سے زیادہ پوچھتی ہے';

  @override
  String get jobSummaryOff => 'ایپ ایک سادہ سی لائن لکھتی ہے';

  @override
  String get jobSpeechOff => 'بولنے کے بجائے آپ لکھتے ہیں';

  @override
  String get jobVoiceOff => 'پڑھ کر نہیں سنایا جاتا';

  @override
  String jobIsOff(String job) {
    return '$job: بند';
  }

  @override
  String jobNowBy(String job, String model) {
    return '$job: $model';
  }

  @override
  String get withoutAi => 'AI کے بغیر';

  @override
  String get moreProviders => 'مزید AI کمپنیاں';

  @override
  String get addKey => 'اپنی کلید شامل کریں';

  @override
  String get addServer => 'اس کا پتہ شامل کریں';

  @override
  String get suggested => 'تجویز کردہ';

  @override
  String get freeTier => 'مفت پلان';

  @override
  String get traitStrongest => 'سب سے قابل، مگر سست اور مہنگا';

  @override
  String get traitBalanced => 'اچھا توازن';

  @override
  String get traitFast => 'تیز، کم قیمت پر';

  @override
  String get traitDecides => 'انتخاب کے لیے بنا، بتاتا ہے کہ کتنا یقین ہے';

  @override
  String get traitIndian => 'ہندوستانی زبانوں کے لیے بنا';

  @override
  String priceTokens(String input, String output) {
    return 'بھیجنے پر $input، جواب پر $output';
  }

  @override
  String priceTokensIn(String input) {
    return 'بھیجنے پر $input، جواب مفت';
  }

  @override
  String priceMinute(String price) {
    return '$price فی منٹ';
  }

  @override
  String priceCharacters(String price) {
    return '1,000 حروف کے $price';
  }

  @override
  String get priceNote =>
      'دسمبر 2026 کی فہرست کی قیمتیں، ٹیکس سے پہلے۔ آج کی قیمت آپ کی AI کمپنی کے اپنے صفحے پر ہے۔';

  @override
  String get openaiNoVoice =>
      'OpenAI پڑھ کر سنانے والے اپنے ماڈل 6 جنوری 2027 کو بند کر رہا ہے، اس لیے CaloLens انہیں پیش نہیں کرتا۔';

  @override
  String cannotDo(String provider) {
    return '$provider کے پاس اس کام کے لیے کوئی ماڈل نہیں ہے۔';
  }

  @override
  String otherModelsOf(String provider) {
    return '$provider کے مزید ماڈل';
  }

  @override
  String modelCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ماڈل',
      one: '$n ماڈل',
    );
    return '$_temp0';
  }

  @override
  String get otherModelsNote =>
      'آج آپ کی AI کمپنی کی فہرست میں ہیں۔ انہیں CaloLens کے ساتھ کسی نے نہیں آزمایا۔';

  @override
  String get loadingModels => 'آج کے ماڈل دیکھے جا رہے ہیں';

  @override
  String get listNotLoaded =>
      'آج کی فہرست لوڈ نہیں ہوئی۔ یہ وہ ماڈل ہیں جنہیں ایپ کا یہ ورژن جانتا ہے۔';

  @override
  String get serverNoList => 'اس سرور نے اپنے ماڈلوں کی فہرست نہیں دی۔';

  @override
  String get modelGone => 'اب AI کمپنی کی فہرست میں نہیں ہے۔ کوئی دوسرا چنیں۔';

  @override
  String get modelNameServer => 'بالکل وہی نام جو آپ کا سرور استعمال کرتا ہے';

  @override
  String get useIt => 'استعمال کریں';

  @override
  String get pickMainModel => 'کون سا ماڈل؟';

  @override
  String get speakNotSet =>
      'ابھی آواز کو تحریر میں بدلنے والا کوئی نہیں ہے۔ چنیں کہ یہ کام کون کرے۔';

  @override
  String get placePhone => 'اس فون پر';

  @override
  String get placeProvider => 'AI کمپنی کو بھیجا گیا';

  @override
  String get placeYou => 'آپ';

  @override
  String get mapTable => 'غذائی ٹیبل';

  @override
  String get mapMaths => 'حساب';

  @override
  String get mapDiary => 'ڈائری';

  @override
  String get mapPhoto => 'تصویر';

  @override
  String get mapVoice => 'آواز';

  @override
  String get mapWordsIn => 'الفاظ';

  @override
  String mapWords(String providers) {
    return 'ایک خاکہ۔ آپ فون کو تصویر، اپنی آواز یا الفاظ دیتے ہیں۔ غذائی ٹیبل، حساب اور ڈائری فون پر ہیں۔ فون $providers سے مدد مانگتا ہے اور اسے جواب میں الفاظ ملتے ہیں۔';
  }

  @override
  String get mapWordsOffline =>
      'ایک خاکہ۔ آپ فون کو تصویر، اپنی آواز یا الفاظ دیتے ہیں۔ غذائی ٹیبل، حساب اور ڈائری فون پر ہیں۔ کچھ بھی فون سے باہر نہیں جاتا۔';

  @override
  String get mapNote =>
      'باہر جاتے ہیں: تصویر، آپ کی آواز یا الفاظ۔ واپس آتے ہیں: نام، انتخاب اور جملے۔ کیلوریز کا حساب فون لگاتا ہے۔';

  @override
  String get mapNoteOffline =>
      'ابھی کچھ بھی فون سے باہر نہیں جاتا۔ کلید ہو تو فون کے نیچے ایک AI کمپنی نظر آئے گی۔';

  @override
  String get howHeadline => 'AI غذا کا نام بتاتا ہے۔ فون حساب لگاتا ہے۔';

  @override
  String get howIntro =>
      'AI یہ دیکھنے میں اچھا ہے کہ پلیٹ میں کیا ہے، لیکن اس کی کیلوریز جاننے میں کمزور ہے۔ اس لیے CaloLens اس سے نام اور انتخاب پوچھتا ہے، اور نمبر غذائی ٹیبل میں دیکھتا ہے۔';

  @override
  String get howSteps => 'ایک کھانا، قدم بہ قدم';

  @override
  String jobIs(String what, String who) {
    return '$what: $who';
  }

  @override
  String get how1 => 'آپ کھانا دکھاتے ہیں';

  @override
  String get how1Note => 'تصویر سے، اپنی آواز سے یا چند الفاظ سے۔';

  @override
  String get how1Photo =>
      'فون تصویر کو چھوٹا کرتا ہے اور اس میں سے لوکیشن ہٹا دیتا ہے، یعنی یہ کہ تصویر کہاں لی گئی تھی۔';

  @override
  String get how1Voice =>
      'ریکارڈنگ زیادہ سے زیادہ 30 سیکنڈ کی ہوتی ہے اور بھیجے جانے کے فوراً بعد فون سے حذف ہو جاتی ہے۔';

  @override
  String get how1Other =>
      'تلاش، بارکوڈ اور آپ کی حالیہ غذاؤں کے لیے AI کی بالکل ضرورت نہیں۔';

  @override
  String get how1Scan =>
      'پیکٹ کا غذائی جدول فون پر ہی پڑھا جاتا ہے۔ محفوظ کرنے سے پہلے آپ نمبر تصویر سے ملاتے ہیں۔';

  @override
  String get how2 => 'غذاؤں کو نام ملتے ہیں';

  @override
  String get how2Note =>
      'AI کھانے کو دیکھ کر بتاتا ہے، مثلاً “دال تڑکا، 1 کٹوری”۔';

  @override
  String get how2More =>
      'اسے تصویر یا الفاظ ملتے ہیں، یہ کہ دن کا کون سا کھانا ہے، اور کھانوں کی وہ قسمیں جو آپ نے چنیں۔ جواب میں وہ نام، مقدار اور پکانے کا طریقہ بتاتا ہے۔';

  @override
  String get how3 => 'فون انہیں تلاش کرتا ہے';

  @override
  String get how3Note => '13,000 سے زیادہ غذاؤں کے ٹیبل میں، جو ایپ کا حصہ ہے۔';

  @override
  String get how3More =>
      'زیادہ تر امریکہ کے محکمہ زراعت کے غذائی ڈیٹا سے آتی ہیں۔ ہندوستانی ڈشیں ہماری اپنی ترکیبیں ہیں، جن کا حساب اسی ڈیٹا سے لگایا گیا ہے اور جنہیں ابھی تول کر چیک نہیں کیا گیا۔';

  @override
  String get how3Names =>
      'ڈشیں کئی ہندوستانی زبانوں کے ناموں سے بھی مل جاتی ہیں، اور وہ بھی انٹرنیٹ کنکشن کے بغیر۔';

  @override
  String get how3Missing =>
      'اگر کوئی غذا ٹیبل میں نہ ہو تو آپ AI سے اس کا اندازہ پوچھ سکتے ہیں۔ ایسے نمبر پر ہمیشہ AI کے اندازے کا نشان ہوتا ہے۔';

  @override
  String get how4 => 'سب سے قریبی غذا چنی جاتی ہے';

  @override
  String get how4Note =>
      'یہ دال تڑکا ہے یا دال مکھنی؟ ایک کٹوری یا دو؟ AI چنتا ہے۔';

  @override
  String get how4More =>
      'وہ صرف ٹیبل کی غذاؤں، مقداروں اور تیل کے چار درجوں میں سے چن سکتا ہے۔ ہر انتخاب کے ساتھ وہ بتاتا ہے کہ اسے کتنا یقین ہے۔';

  @override
  String get how4Judge =>
      'انتخاب کے لیے بنائے گئے ماڈل حقیقی امکان بتاتے ہیں۔ باقی ہر ماڈل صرف اندازہ لگاتا ہے کہ اسے کتنا یقین ہے، اس لیے تب ایپ آپ سے زیادہ بار پوچھتی ہے۔';

  @override
  String get how5 => 'باقی جواب آپ دیتے ہیں';

  @override
  String get how5Note =>
      'جس بات کا یقین نہ ہو وہ ایک چھوٹا سا سوال بن جاتی ہے۔';

  @override
  String get how5More =>
      'محفوظ کرنے سے پہلے آپ ہر غذا اور ہر مقدار بدل سکتے ہیں۔ جب تک آپ محفوظ نہ کریں، کچھ بھی محفوظ نہیں ہوتا۔';

  @override
  String get how6 => 'فون حساب لگاتا ہے';

  @override
  String get how6Note =>
      'وزن کو اس سے ضرب دیا جاتا ہے جو اس غذا کے ⁦100 g⁩ میں ہے۔';

  @override
  String get how6Hidden =>
      'آپ نے نمبر چھپا رکھے ہیں، اس لیے یہاں کوئی مثال نہیں دکھائی گئی۔';

  @override
  String how6Sum(String portion, String food, String per100, String kcal) {
    return '$food، $portion: ⁦100 g⁩ میں ⁦$per100 kcal⁩ کے حساب سے ⁦$kcal kcal⁩ بنتی ہیں۔';
  }

  @override
  String get how6Oil =>
      'تیل اور گھی سے سب سے زیادہ فرق پڑتا ہے اور انہیں دیکھنا سب سے مشکل ہے۔ وہی دال، ان کے ساتھ:';

  @override
  String get how7 => 'ڈائری اسے سنبھالتی ہے';

  @override
  String get how7Note => 'انکرپٹ کی ہوئی، اور صرف اس فون پر۔';

  @override
  String get how7More =>
      'نہ کوئی اکاؤنٹ ہے اور نہ کہیں اور کوئی کاپی۔ بیک اپ ایک فائل ہے جو آپ خود بناتے ہیں۔';

  @override
  String get how8 => 'آپ کو خلاصہ ملتا ہے';

  @override
  String get how8Note =>
      'آپ کی زبان میں چند جملے، اور انہیں پڑھ کر سنانے والی آواز۔';

  @override
  String get how8More =>
      'اسے صرف وہی نمبر ملتے ہیں جن کی آپ نے تصدیق کی۔ اگر اس کی تحریر میں کوئی دوسرا نمبر یا کوئی دوسری زبان ہو تو ایپ اسے رد کر کے خود ایک سادہ لائن لکھتی ہے۔';

  @override
  String get howLeaves => 'فون سے باہر کیا جاتا ہے';

  @override
  String get leavesPhoto => 'کھانے کی تصویر';

  @override
  String get leavesVoice => 'آپ کی آواز';

  @override
  String get leavesWords => 'آپ کے الفاظ';

  @override
  String get leavesNumbers => 'خلاصے کے لیے، کھانے کے نمبر اور آپ کا ہدف';

  @override
  String get leavesNobody => 'یہیں رہتا ہے';

  @override
  String get howLimits => 'یہ کیا نہیں کر سکتا';

  @override
  String get howLimit1 =>
      'تصویر میں تیل، چینی یا نیچے رکھی چیز نظر نہیں آتی۔ اسی لیے ایپ پوچھتی ہے۔';

  @override
  String get howLimit2 =>
      'گھر کی ڈش کبھی بالکل ویسی نہیں ہوتی جیسی ٹیبل میں ہے۔ بہتر اندازے کے لیے غذا کو ایک بار تول کر اپنی غذا کے طور پر محفوظ کر لیں۔';

  @override
  String get howLimit3 =>
      'AI کسی غذا کا غلط نام بھی پورے یقین سے بتا سکتا ہے۔ محفوظ کرنے سے پہلے نام دیکھ لیں۔';

  @override
  String sureWords(int share) {
    return '$share فیصد تک یقین ہو تو ایپ آپ سے پوچھتی ہے۔ اس سے زیادہ ہو تو وہ خود چن لیتی ہے، اور آپ پھر بھی اسے بدل سکتے ہیں۔';
  }

  @override
  String sureBelow(int share) {
    return '$share% سے کم یقین: آپ سے پوچھا جاتا ہے';
  }

  @override
  String sureAbove(int share) {
    return '$share% یا زیادہ: آپ کے لیے چن لیا جاتا ہے';
  }

  @override
  String get priceNoteTokens =>
      '“بھیجنے پر” اور “جواب پر” کی قیمتیں دس لاکھ ٹوکن کے لیے ہیں۔ ٹوکن الفاظ یا تصویر کے ٹکڑے ہوتے ہیں۔';

  @override
  String get appLanguage => 'ایپ کی زبان';

  @override
  String get languageAuto => 'فون کی زبان کے مطابق';

  @override
  String get languageBeta => 'آزمائشی';

  @override
  String get languageChanges =>
      'آپ کے انتخاب سے ایپ کی تحریر، ہماری ہندوستانی ڈشوں کے نام اور کھانے کا خلاصہ بدل جاتا ہے۔ دوسری غذائیں انگریزی میں ہی رہتی ہیں۔';

  @override
  String languageSummaryStays(String language) {
    return 'خلاصے $language میں ہی رہیں گے۔ وہ ابھی اس زبان میں دستیاب نہیں ہیں۔';
  }

  @override
  String get languageByAi =>
      'یہ ترجمے AI نے لکھے ہیں، اور ابھی تک کسی اہلِ زبان نے انہیں چیک نہیں کیا ہے۔ جن پر “آزمائشی” لکھا ہے، ان میں غالباً زیادہ غلطیاں ہیں۔';

  @override
  String get languageReport => 'غلطی کی اطلاع دیں';

  @override
  String dishName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'roti': 'روٹی (چپاتی)',
      'ghee_roti': 'گھی والی روٹی',
      'paratha': 'سادہ پراٹھا',
      'aloo_paratha': 'آلو پراٹھا',
      'naan': 'نان',
      'poori': 'پوری',
      'jeera_rice': 'زیرہ چاول',
      'veg_pulao': 'سبزی پلاؤ',
      'chicken_biryani': 'چکن بریانی',
      'veg_biryani': 'سبزی بریانی',
      'khichdi': 'مونگ دال کی کھچڑی',
      'dal_tadka': 'دال تڑکا',
      'dal_makhani': 'دال مکھنی',
      'rajma': 'راجما مسالہ',
      'chole': 'چھولے (چنا مسالہ)',
      'kadhi': 'کڑھی',
      'palak_paneer': 'پالک پنیر',
      'paneer_butter_masala': 'پنیر بٹر مسالہ',
      'matar_paneer': 'مٹر پنیر',
      'aloo_gobi': 'آلو گوبھی',
      'aloo_sabzi': 'آلو کی سبزی',
      'bhindi_masala': 'بھنڈی مسالہ',
      'baingan_bharta': 'بینگن کا بھرتا',
      'chicken_curry': 'چکن کری',
      'butter_chicken': 'بٹر چکن',
      'tandoori_chicken': 'تندوری چکن',
      'mutton_curry': 'مٹن کری',
      'raita': 'کھیرے کا رائتہ',
      'chicken_65': 'چکن 65',
      'poha': 'پوہا',
      'samosa': 'سموسہ',
      'pakora': 'پیاز کے پکوڑے',
      'parippu_vada': 'پریپو وڑا',
      'dhokla': 'ڈھوکلا',
      'besan_chilla': 'بیسن کا چیلا',
      'pav_bhaji': 'پاؤ بھاجی (صرف بھاجی)',
      'masala_omelette': 'مسالہ آملیٹ',
      'gulab_jamun': 'گلاب جامن',
      'kheer': 'چاول کی کھیر',
      'gajar_halwa': 'گاجر کا حلوہ',
      'sooji_halwa': 'سوجی کا حلوہ',
      'besan_ladoo': 'بیسن کے لڈو',
      'masala_chai_sugar': 'چینی والی دودھ کی چائے',
      'masala_chai_plain': 'بغیر چینی کی دودھ کی چائے',
      'sweet_lassi': 'میٹھی لسی',
      'buttermilk': 'نمکین چھاچھ',
      'idli': 'اڈلی',
      'dosa': 'سادہ ڈوسا',
      'masala_dosa': 'مسالہ ڈوسا',
      'uttapam': 'پیاز کا اتپم',
      'medu_vada': 'میدو وڑا',
      'upma': 'روا اپما',
      'ven_pongal': 'وین پونگل',
      'sambar': 'سانبر',
      'rasam': 'رسم',
      'coconut_chutney': 'ناریل کی چٹنی',
      'lemon_rice': 'لیمن رائس',
      'curd_rice': 'دہی چاول',
      'puttu': 'پٹو',
      'kadala_curry': 'کڈلا کری (کالے چنے)',
      'appam': 'اپم',
      'idiyappam': 'اڈیاپم',
      'vegetable_stew': 'کیرالا سبزی اسٹو',
      'avial': 'اویال',
      'cabbage_thoran': 'بند گوبھی تھورن',
      'beans_thoran': 'ہری پھلیوں کا تھورن',
      'kerala_parotta': 'کیرالا پروٹا',
      'kerala_fish_curry': 'کیرالا فش کری',
      'fish_fry': 'فش فرائی',
      'beef_ularthiyathu': 'کیرالا بیف فرائی',
      'egg_curry': 'انڈا کری',
      'pazham_pori': 'پژم پوری (کیلے کے پکوڑے)',
      'banana_chips': 'کیرالا کیلے کے چپس',
      'semiya_payasam': 'سیمیا پایسم',
      'filter_coffee_sugar': 'چینی والی فلٹر کافی',
      'filter_coffee_plain': 'بغیر چینی کی فلٹر کافی',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get changeAmount => 'مقدار بدلیں';

  @override
  String get activityWalks => 'تھوڑا پیدل چلنا یا ہلکا کھیل کود';

  @override
  String get activityFeet =>
      'کافی دیر کھڑے رہنا یا چلنا، یا زیادہ تر دن کھیل کود';

  @override
  String get activityJob => 'جسمانی محنت کا کام یا سخت کھیل کود';

  @override
  String get activityHardest => 'جسمانی محنت کا کام اور سخت کھیل کود';

  @override
  String get activityNote => 'اس میں ویٹ ٹریننگ نہ گنیں۔ اس کا سوال آگے ہے۔';

  @override
  String get weightTraining => 'ویٹ ٹریننگ';

  @override
  String get trainingAge => 'میری ٹریننگ کو کتنا عرصہ ہوا';

  @override
  String get trainingUnder2 => '2 سال سے کم';

  @override
  String get training2to5 => '2 سے 5 سال';

  @override
  String get trainingOver5 => '5 سال سے زیادہ';

  @override
  String get aimLoseFat => 'چربی کم کرنا';

  @override
  String get aimBoth => 'دونوں';

  @override
  String get aimMuscle => 'پٹھے بنانا';

  @override
  String get aimBothNote =>
      'وزن وہی، لیکن چربی کم اور پٹھے زیادہ۔ یہ ان لوگوں کے لیے سب سے اچھا کام کرتا ہے جو ابھی شروعات کر رہے ہیں یا جن کے جسم میں چربی زیادہ ہے۔';

  @override
  String get paceGentle => 'دھیمی';

  @override
  String get paceSteady => 'درمیانی';

  @override
  String get paceFast => 'تیز';

  @override
  String loseAbout(String weight, String percent) {
    return 'ہر ہفتے تقریباً $weight کم، اس سے $percent% کم توانائی کے ساتھ جتنی آپ کا جسم غالباً استعمال کرتا ہے۔';
  }

  @override
  String gainAbout(String weight, String percent) {
    return 'ہر ہفتے تقریباً $weight زیادہ، اس سے $percent% زیادہ توانائی کے ساتھ جتنی آپ کا جسم غالباً استعمال کرتا ہے۔';
  }

  @override
  String get gainFastNote =>
      'ایک چھوٹی تحقیق سے اشارہ ملتا ہے کہ زیادہ تیزی سے وزن بڑھانے پر زیادہ تر چربی ہی بڑھتی ہے۔ بہت سے لوگوں کے لیے دھیمی رفتار کافی ہے۔';

  @override
  String get bodyFat => 'جسم کی چربی';

  @override
  String bodyFatEstimated(String percent) {
    return 'تقریباً $percent%، اندازے سے';
  }

  @override
  String bodyFatTape(String percent) {
    return 'تقریباً $percent%، انچ ٹیپ سے';
  }

  @override
  String bodyFatOwn(String percent) {
    return '$percent%، آپ کا نمبر';
  }

  @override
  String bodyFatDrawn(String percent) {
    return 'تقریباً $percent%، خاکے سے';
  }

  @override
  String get fromEstimate => 'اندازہ';

  @override
  String get fromTape => 'انچ ٹیپ';

  @override
  String get fromDrawing => 'خاکہ';

  @override
  String get bodyFatWhy =>
      'ہدف میں پروٹین کا حساب آپ کے اس وزن سے لگایا جاتا ہے جس میں چربی شامل نہیں ہوتی۔';

  @override
  String get bodyFatEstimateNote =>
      'حساب آپ کے قد، وزن، عمر اور جنس سے لگایا گیا۔ یہ فارمولا یورپی لوگوں کے ڈیٹا سے بنا تھا اور ہندوستانیوں کے لیے اکثر بہت کم بتاتا ہے۔ انچ ٹیپ بہتر ہے۔';

  @override
  String get tapeHelp =>
      'گردن: نرخرے (گلے کے ابھار) کے ٹھیک نیچے۔ کمر: مرد ناف پر ناپیں، عورتیں سب سے پتلی جگہ پر۔ کولہے: سب سے چوڑی جگہ پر۔ ٹیپ کو سیدھا اور ہموار رکھیں، لیکن کسیں نہیں۔';

  @override
  String get tapeWrong =>
      'یہ نمبر آپس میں میل نہیں کھاتے۔ براہِ کرم ایک بار اور ناپیں۔';

  @override
  String get bodyFatOwnNote =>
      'کسی اسکین یا وزن کی مشین سے۔ گھر کی مشینوں میں کئی فیصد پوائنٹ کا فرق ہو سکتا ہے۔';

  @override
  String get drawingNote =>
      'وہ خاکہ چنیں جو آپ سے سب سے زیادہ ملتا ہو۔ یہ صرف ایک موٹا سا اندازہ ہے۔';

  @override
  String bodyDrawing(String percent) {
    return 'تقریباً $percent% چربی والے جسم کا خاکہ';
  }

  @override
  String useBodyFat(String percent) {
    return '$percent% استعمال کریں';
  }

  @override
  String get waist => 'کمر';

  @override
  String get neck => 'گردن';

  @override
  String get hips => 'کولہے';

  @override
  String get unitPercent => 'فیصد';

  @override
  String get editMacros => 'پروٹین، کاربس، چکنائی';

  @override
  String macroPart(String percent, String grams, String unit) {
    return 'توانائی کا $percent%\n⁦$grams g⁩ فی $unit';
  }

  @override
  String macroPartShort(String percent) {
    return 'توانائی کا $percent%';
  }

  @override
  String energyStays(String kcal) {
    return 'دن کا کل ⁦$kcal kcal⁩ ہی رہتا ہے۔ ایک مقدار بدلنے پر دوسری اس کے حساب سے بدل جاتی ہے۔';
  }

  @override
  String get backToSuggested => 'تجویز پر واپس جائیں';

  @override
  String get noteProteinLow => 'یہ پروٹین زیادہ تر بالغوں کی ضرورت سے کم ہے۔';

  @override
  String get noteProteinHigh =>
      'زیادہ تر لوگوں کو اس سے زیادہ پروٹین سے کوئی اضافی فائدہ نہیں ہوتا۔';

  @override
  String get noteFatLow =>
      'جب 20% سے کم توانائی چکنائی سے ملے تو جسم میں ضروری چکنائیوں اور وٹامنز کی کمی ہو سکتی ہے۔';

  @override
  String get noteFatHigh =>
      'اتنی چکنائی سے کاربس کے لیے کم گنجائش بچتی ہے، جبکہ ٹریننگ اور روزمرہ کے کام کاربس ہی سے چلتے ہیں۔';

  @override
  String get goalTapMacro => 'کسی مقدار کو بدلنے کے لیے اس پر ٹیپ کریں۔';

  @override
  String get goalLifterProtein =>
      'پروٹین زیادہ ہے، کیونکہ آپ ویٹ ٹریننگ کرتے ہیں۔ کسی مقدار کو بدلنے کے لیے اس پر ٹیپ کریں۔';

  @override
  String get goalOwnMacros =>
      'یہ مقداریں آپ نے بدلی ہیں۔ کسی کو دوبارہ بدلنے کے لیے اس پر ٹیپ کریں۔';

  @override
  String get goalAskDoctor =>
      'اگر آپ کو گردوں کی بیماری یا ذیابیطس (شوگر) ہے تو زیادہ پروٹین کھانے یا کاربس بدلنے سے پہلے ڈاکٹر سے پوچھیں۔';

  @override
  String get warnLean =>
      'آپ کے جسم میں چربی پہلے ہی کم ہے۔ اسے مزید گھٹانے سے پٹھوں اور صحت کا نقصان ہو سکتا ہے۔';

  @override
  String get moreCarbs => 'ٹریننگ کے دن زیادہ کاربس';

  @override
  String moreCarbsNote(String training, String rest) {
    return 'ٹریننگ کے دن ⁦$training kcal⁩، باقی دن ⁦$rest kcal⁩';
  }

  @override
  String get trainingDaysName => 'ٹریننگ کے دن';

  @override
  String get unitAWeek => 'ہفتے میں';

  @override
  String get workout => 'ورک آؤٹ';

  @override
  String workoutGoOn(String name) {
    return 'جاری رکھیں: $name';
  }

  @override
  String workoutToday(String name) {
    return 'آج: $name';
  }

  @override
  String setsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n سیٹ',
      one: '$n سیٹ',
    );
    return '$_temp0';
  }

  @override
  String minutesShort(String n) {
    return '$n منٹ';
  }

  @override
  String get workoutRunning => 'جاری ہے';

  @override
  String get startWorkout => 'شروع کریں';

  @override
  String get continueWorkout => 'جاری رکھیں';

  @override
  String get finishWorkout => 'ورک آؤٹ مکمل کریں';

  @override
  String get repeatLast => 'پچھلا ورک آؤٹ دہرائیں';

  @override
  String get emptyWorkout => 'خالی ورک آؤٹ';

  @override
  String get emptyWorkoutNote => 'ورزشیں ساتھ ساتھ چنتے جائیں';

  @override
  String get nextWorkout => 'آپ کے پلان میں اگلا';

  @override
  String get otherWorkouts => 'یا کوئی اور';

  @override
  String get plans => 'پلان';

  @override
  String get plansNote =>
      'کسی پلان پر چلنے کے لیے اس پر ٹیپ کریں۔ آپ ہر پلان کو بدل سکتے ہیں۔';

  @override
  String get planFullBody => 'فل باڈی';

  @override
  String get planFullBodyNote =>
      'ہفتے میں 3 دن، جم میں۔ نئے لوگوں کے لیے اچھی شروعات۔';

  @override
  String get planUpperLower => 'اپر اور لوئر باڈی';

  @override
  String get planUpperLowerNote =>
      'ہفتے میں 4 دن، جم میں۔ ان کے لیے جو چند مہینے ٹریننگ کر چکے ہیں۔';

  @override
  String get planPushPull => 'پش، پل، لیگز';

  @override
  String get planPushPullNote =>
      'ہفتے میں 6 دن، جم میں۔ ان کے لیے جن کے پاس تجربہ اور وقت ہے۔';

  @override
  String get planHome => 'گھر پر';

  @override
  String get planHomeNote =>
      'ہفتے میں 3 دن، بس اپنا جسم، ایک بیک پیک اور ایک کرسی۔';

  @override
  String get ownPlan => 'میرا اپنا پلان';

  @override
  String get ownPlanNote => 'ہر ورزش خود چنیں';

  @override
  String get sessionUpper => 'اپر باڈی';

  @override
  String get sessionLower => 'لوئر باڈی';

  @override
  String get sessionPush => 'پش ڈے';

  @override
  String get sessionPull => 'پل ڈے';

  @override
  String get sessionLegs => 'لیگ ڈے';

  @override
  String planFollowed(String name) {
    return 'اب آپ کا پلان: $name';
  }

  @override
  String get planStopped => 'اب آپ کسی پلان پر نہیں ہیں';

  @override
  String get planDeleted => 'پلان حذف ہو گیا';

  @override
  String get deletePlan => 'پلان حذف کریں';

  @override
  String get copyPlan => 'پلان کاپی کریں';

  @override
  String copyName(String name) {
    return '$name (کاپی)';
  }

  @override
  String editPlan(String name) {
    return '$name میں ترمیم کریں';
  }

  @override
  String get planName => 'نام';

  @override
  String get workoutName => 'نام';

  @override
  String get addWorkout => 'ورک آؤٹ شامل کریں';

  @override
  String get removeWorkout => 'یہ ورک آؤٹ ہٹائیں';

  @override
  String get workoutRemoved => 'ورک آؤٹ ہٹا دیا گیا';

  @override
  String get addExercise => 'ورزش شامل کریں';

  @override
  String get exercises => 'ورزشیں';

  @override
  String get searchExercise => 'ورزشیں تلاش کریں';

  @override
  String get noEquipment => 'بغیر سامان کے';

  @override
  String ownExercise(String name) {
    return '“$name” شامل کریں';
  }

  @override
  String get ownExerciseNote => 'آپ کی اپنی ورزش کے طور پر';

  @override
  String get ownExerciseMuscle => 'یہ کس پٹھے کے لیے ہے؟';

  @override
  String get ownExerciseKind => 'آپ اس میں کیا لکھیں گے؟';

  @override
  String get kindLoad => 'وزن';

  @override
  String get kindBody => 'کتنی بار';

  @override
  String get kindHold => 'سیکنڈ';

  @override
  String get kindCardio => 'منٹ';

  @override
  String get muscleChest => 'سینہ';

  @override
  String get muscleBack => 'پیٹھ';

  @override
  String get muscleShoulders => 'کندھے';

  @override
  String get muscleBiceps => 'بائی سیپس';

  @override
  String get muscleTriceps => 'ٹرائی سیپس';

  @override
  String get muscleQuads => 'ران کا اگلا حصہ';

  @override
  String get muscleHamstrings => 'ران کا پچھلا حصہ';

  @override
  String get muscleGlutes => 'کولہے';

  @override
  String get muscleCalves => 'پنڈلیاں';

  @override
  String get muscleCore => 'پیٹ اور کمر';

  @override
  String get muscleCardio => 'کارڈیو';

  @override
  String muscleAlso(String main, String others) {
    return '$main، ان کی مدد سے: $others';
  }

  @override
  String repsShort(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n بار',
      one: '$n بار',
    );
    return '$_temp0';
  }

  @override
  String secondsShort(String n) {
    return '$n سیکنڈ';
  }

  @override
  String extraWeightShort(String weight) {
    return '⁦+$weight⁩';
  }

  @override
  String get extraWeight => 'اضافی وزن';

  @override
  String setNumber(String n) {
    return 'سیٹ $n';
  }

  @override
  String rangeReps(String low, String high) {
    return '$low سے $high بار';
  }

  @override
  String rangeSeconds(String low, String high) {
    return '$low سے $high سیکنڈ';
  }

  @override
  String rangeMinutes(String low, String high) {
    return '$low سے $high منٹ';
  }

  @override
  String get heavierNote =>
      'پچھلی بار آپ نے ہر سیٹ پورا کیا، جتنی بار کرنا تھا اتنی بار۔ آج وزن تھوڑا زیادہ ہے۔';

  @override
  String get addSet => 'سیٹ شامل کریں';

  @override
  String get deleteSet => 'یہ سیٹ حذف کریں';

  @override
  String get setDeleted => 'سیٹ حذف ہو گیا';

  @override
  String exerciseRemoved(String name) {
    return '$name کو ہٹا دیا گیا';
  }

  @override
  String removeExercise(String name) {
    return '$name ہٹائیں';
  }

  @override
  String setDone(String n, String name, String amount) {
    return '$name کا سیٹ $n، $amount';
  }

  @override
  String changeSet(String n, String name) {
    return '$name کا سیٹ $n بدلیں';
  }

  @override
  String workoutSaved(String sets) {
    return 'ورک آؤٹ محفوظ ہو گیا: $sets';
  }

  @override
  String get workoutNothing =>
      'کوئی سیٹ نہیں ہوا، اس لیے کچھ محفوظ نہیں کیا گیا';

  @override
  String get workoutDeleted => 'ورک آؤٹ حذف ہو گیا';

  @override
  String get deleteWorkout => 'ورک آؤٹ حذف کریں';

  @override
  String get workoutNotInGoal =>
      'ٹریننگ میں خرچ ہوئی توانائی آپ کے کھانے کی مقدار میں نہیں جوڑی جاتی۔ آپ کے ٹریننگ کے دن روزانہ کے ہدف کے حساب میں گنے جاتے ہیں۔';

  @override
  String get workoutCare =>
      'کہیں درد ہو تو رک جائیں۔ اگر آپ کو کوئی بیماری یا چوٹ ہے، یا آپ حاملہ ہیں، تو شروع کرنے سے پہلے ڈاکٹر سے پوچھیں۔';

  @override
  String get workoutNoExercises => 'پہلی ورزش شامل کریں';

  @override
  String get sets => 'سیٹ';

  @override
  String get least => 'کم از کم';

  @override
  String get most => 'زیادہ سے زیادہ';

  @override
  String get workoutFailed => 'آپ کے ورک آؤٹ لوڈ نہیں ہوئے۔';

  @override
  String get workoutGone => 'یہ ورک آؤٹ اب یہاں نہیں ہے۔';

  @override
  String get trainingTitle => 'ٹریننگ';

  @override
  String trainingCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ورک آؤٹ',
      one: '$n ورک آؤٹ',
    );
    return '$_temp0';
  }

  @override
  String get setsPerWeek => 'ہفتے میں ہر پٹھے کے سیٹ';

  @override
  String setsRangeNote(String low, String high) {
    return 'دونوں لائنیں $low سے $high سیٹ کی حد دکھاتی ہیں، جو آپ کے لیے اچھی مقدار ہے۔ جو پٹھا صرف مدد کرتا ہے، اس کے سیٹ آدھے گنے جاتے ہیں۔';
  }

  @override
  String muscleSets(String muscle, String sets) {
    return '$muscle: ہفتے میں $sets سیٹ';
  }

  @override
  String get progress => 'پیش رفت';

  @override
  String progressLoad(String unit) {
    return 'ایک بار میں اٹھ سکنے والا سب سے زیادہ وزن، اندازہ، $unit میں';
  }

  @override
  String get progressReps => 'ایک سیٹ میں سب سے زیادہ کتنی بار';

  @override
  String get progressSeconds => 'سب سے لمبا سیٹ، سیکنڈ میں';

  @override
  String get progressMinutes => 'سب سے لمبا سیشن، منٹ میں';

  @override
  String get progressSoon =>
      'اس ورزش والے دوسرے ورک آؤٹ کے بعد لائن شروع ہوگی۔';

  @override
  String get chooseExercise => 'ورزش';

  @override
  String progressWords(String n, String low, String high) {
    return '$n ورک آؤٹ، $low سے $high تک';
  }

  @override
  String get weightMissing => 'وزن لکھیں';

  @override
  String get checkIn => 'پیش رفت کا جائزہ';

  @override
  String checkInFrom(String day) {
    return 'آپ کی پیش رفت کے اگلے جائزے کا دن: $day۔';
  }

  @override
  String checkInNeeds(String days, String first, String second) {
    return 'ہر دو ہفتے بعد CaloLens چیک کر سکتا ہے کہ آپ کا ہدف کام کر رہا ہے یا نہیں۔ اس کے لیے پچھلے 14 دنوں میں سے 10 دن کے کھانے (ابھی $days) اور ہر ہفتے 4 صبحوں کا آپ کا وزن (ابھی $first اور $second) درج ہونا چاہیے۔';
  }

  @override
  String get checkInKeep => 'ایسے ہی جاری رکھیں';

  @override
  String get checkInLess => 'تھوڑا کم کھائیں';

  @override
  String get checkInMore => 'تھوڑا زیادہ کھائیں';

  @override
  String get checkInMove => 'تھوڑا اور چلیں پھریں';

  @override
  String get checkInMeet => 'پہلے ہدف کے قریب آئیں';

  @override
  String get checkInNumbers => 'آپ کے پچھلے دو ہفتے';

  @override
  String checkInDown(String weight) {
    return 'ایک ہفتے میں آپ کا اوسط وزن $weight کم ہوا۔';
  }

  @override
  String checkInUp(String weight) {
    return 'ایک ہفتے میں آپ کا اوسط وزن $weight بڑھا۔';
  }

  @override
  String get checkInSame => 'آپ کا اوسط وزن اتنا ہی رہا۔';

  @override
  String checkInWaist(String length) {
    return 'آپ کی کمر $length کم ہوئی ہے۔';
  }

  @override
  String get checkInWhyKeep =>
      'یہ آپ کے ہدف کے مطابق ہے، اس لیے کچھ بدلنے کی ضرورت نہیں۔';

  @override
  String get checkInWhyStuck =>
      'آپ نے اپنا ہدف پورا کیا، لیکن اس سے وزن نہ ہونے کے برابر گھٹ رہا ہے۔ پروٹین اتنا ہی رہے گا، کاربس اور چکنائی تھوڑے کم ہوں گے۔';

  @override
  String get checkInWhyGain =>
      'پٹھے جتنی تیزی سے بڑھ سکتے ہیں، یہ اس سے زیادہ تیز ہے۔ پروٹین اتنا ہی رہے گا، کاربس اور چکنائی تھوڑے کم ہوں گے۔';

  @override
  String get checkInWhyKeepLess =>
      'آپ اپنا وزن تقریباً اتنا ہی رکھنا چاہتے ہیں۔ پروٹین اتنا ہی رہے گا، کاربس اور چکنائی تھوڑے کم ہوں گے۔';

  @override
  String get checkInWhyFast =>
      'یہ اتنی تیزی سے ہو رہا ہے کہ پٹھے بھی گھٹ سکتے ہیں۔ تھوڑا زیادہ کھانا انہیں برقرار رکھنے میں مدد کرتا ہے۔';

  @override
  String get checkInWhySlow =>
      'زیادہ پٹھے بنانے کے لیے یہ رفتار بہت دھیمی ہے۔ تھوڑا زیادہ کھانے سے مدد ملتی ہے۔';

  @override
  String get checkInWhyMove =>
      'آپ کا ہدف پہلے ہی سب سے کم محفوظ مقدار پر ہے۔ روزانہ تقریباً 2,000 قدم زیادہ چل کر دیکھیں، یا ہفتے میں دو بار 30 منٹ کی آسان چہل قدمی کریں۔';

  @override
  String checkInWhyMeet(String eaten, String goal) {
    return 'آپ نے روزانہ ⁦$eaten kcal⁩ کھائیں، اور آپ کا ہدف $goal ہے۔ ہدف بدلنے سے پہلے دو ہفتے اس کے اور قریب آنے کی کوشش کریں۔';
  }

  @override
  String get checkInAverage => 'اوسط وزن';

  @override
  String checkInWeights(String before, String after) {
    return '$before، پھر $after';
  }

  @override
  String get checkInEaten => 'آپ نے روزانہ کھائیں';

  @override
  String get checkInUses => 'آپ کے جسم کا روزانہ استعمال، تقریباً';

  @override
  String checkInSet(String kcal) {
    return 'ہدف ⁦$kcal kcal⁩ کریں';
  }

  @override
  String get checkInStay => 'میرا ہدف یہی رکھیں';

  @override
  String get checkInNote =>
      'جو آپ نے درج کیا، اس سے اسی فون پر حساب لگایا گیا۔ یہ ایک اندازہ ہے، طبی مشورہ نہیں۔';

  @override
  String get waistAdd => 'اپنی کمر کا ناپ شامل کریں';

  @override
  String get waistNote =>
      'مرد ناف پر، عورتیں سب سے پتلی جگہ پر۔ صبح کے وقت، مہینے میں ایک یا دو بار۔';

  @override
  String waistSaved(String length) {
    return 'کمر کا ناپ محفوظ ہو گیا: $length';
  }

  @override
  String waistOn(String length, String day) {
    return '$length، $day';
  }

  @override
  String learnedKcal(String kcal) {
    return 'اس میں روزانہ کی وہ ⁦$kcal kcal⁩ شامل ہیں جو آپ کی پیش رفت کے جائزوں سے معلوم ہوئیں۔';
  }

  @override
  String get guides => 'گائیڈز';

  @override
  String get guide => 'گائیڈ';

  @override
  String get guidesIntro =>
      'کھانے اور ٹریننگ کے بارے میں مختصر مضامین، ان تحقیقات کے ساتھ جن پر وہ مبنی ہیں۔';

  @override
  String guideMinutes(String n) {
    return 'پڑھنے میں $n منٹ';
  }

  @override
  String get guideStudies => 'اس کے پیچھے کی تحقیقات';

  @override
  String get guideNext => 'اگلا';

  @override
  String get guideBoth => 'چربی گھٹائیں اور پٹھے بنائیں';

  @override
  String get guideCalories => 'کیلوریز کیسے کام کرتی ہیں';

  @override
  String get guideProtein => 'ہندوستانی کھانے سے پروٹین';

  @override
  String get guideCarbsFat => 'کاربس اور چکنائی';

  @override
  String get guideAround => 'ورک آؤٹ کے آس پاس کا کھانا';

  @override
  String get guideTraining => 'ٹریننگ کیسے کریں';

  @override
  String get guideCardio => 'کارڈیو اور قدم';

  @override
  String get guideSleep => 'نیند اور ذہنی دباؤ';

  @override
  String get guideSupplements => 'سپلیمنٹس';

  @override
  String get guideProgress => 'پیش رفت کو ناپنا';

  @override
  String get guidesNote => 'کھانا، ٹریننگ، نیند اور بہت کچھ';

  @override
  String get foodPictures => 'غذاؤں کی تصویریں ڈاؤن لوڈ کریں';

  @override
  String get foodPicturesNote =>
      'چھوٹی تصویریں ایک ساتھ آتی ہیں، اس لیے کسی کو پتا نہیں چلتا کہ آپ کیا کھاتے ہیں۔ بڑی تصویر تب لوڈ ہوتی ہے جب آپ کوئی غذا کھولتے ہیں۔';

  @override
  String pictureBy(String author, String licence) {
    return 'تصویر: $author، $licence';
  }

  @override
  String get pictureCredits => 'ڈشوں کی تصویریں کس نے لیں';

  @override
  String get pictureCreditsIntro =>
      'یہ تصویریں Wikimedia Commons کے رضاکاروں کی ہیں۔ انہیں چھوٹا کیا گیا ہے، اور کچھ کے کنارے کاٹے گئے ہیں۔ کسی تصویر کا لائسنس دیکھنے کے لیے اس پر ٹیپ کریں۔';

  @override
  String get leavesFood => 'آپ کس غذا کی تصویر کھولتے ہیں';

  @override
  String get foodDatabase => 'غذائی ڈیٹابیس';

  @override
  String get foodDatabaseNote => 'ہر غذا، اس کے نمبر اور اس کی تصویر';

  @override
  String get allFoods => 'سب غذائیں';

  @override
  String foodCount(int count, String shown) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$shown غذائیں',
      one: '$count غذا',
    );
    return '$_temp0';
  }

  @override
  String get foodSources => 'ذرائع';

  @override
  String get foodSourcesNote =>
      'جب ایک ہی غذا دو ذرائع میں ہو تو تلاش میں وہ دکھائی جاتی ہے جس کا ذریعہ اوپر ہے۔ آپ کے درج کیے ہوئے کھانے ویسے ہی رہتے ہیں۔';

  @override
  String get yourFoods => 'آپ کی غذائیں';

  @override
  String get yourFoodsNote => 'ہمیشہ آن، ہمیشہ سب سے پہلے';

  @override
  String get indianDishes => 'ہندوستانی ڈشیں';

  @override
  String get packagedFoods => 'پیکٹ والی غذائیں';

  @override
  String get sourceUsdaLong => 'USDA کا غذائی ڈیٹا';

  @override
  String moveUp(String name) {
    return '$name کو اوپر کریں';
  }

  @override
  String moveDown(String name) {
    return '$name کو نیچے کریں';
  }

  @override
  String get pictures => 'تصویریں';

  @override
  String get picturesAll => 'سب تصویریں اس فون پر رکھیں';

  @override
  String picturesAllNote(String mb) {
    return '⁦$mb MB⁩، Wi-Fi پر بہتر رہے گا۔ نئی تصویریں خود آتی رہیں گی۔';
  }

  @override
  String picturesComing(String here, String total) {
    return '$total میں سے $here آ گئیں';
  }

  @override
  String picturesHere(String total, String mb) {
    return 'سب $total آ گئیں، ⁦$mb MB⁩';
  }

  @override
  String get picturesStopped =>
      'ڈاؤن لوڈ رک گیا۔ اپنا کنکشن چیک کریں، پھر دوبارہ کوشش کریں۔';

  @override
  String get picturesLook => 'نئی تصویریں تلاش کریں';

  @override
  String get picturesFresh => 'نئی تصویریں آ گئیں';

  @override
  String get picturesSame => 'آپ کے پاس سب سے نئی تصویریں ہیں';

  @override
  String get picturesFailed => 'تصویریں لوڈ نہیں ہوئیں۔ اپنا کنکشن چیک کریں۔';

  @override
  String get picturesDelete => 'بڑی تصویریں حذف کریں';

  @override
  String get picturesDeleted => 'بڑی تصویریں حذف ہو گئیں';

  @override
  String get nutrientsShown => 'کون سے غذائی اجزا دکھائیں';

  @override
  String get nutrientsShownNote =>
      'پروٹین، کاربس اور چکنائی کے علاوہ۔ ان میں سے کچھ کے لیے بہت سی غذاؤں کا ڈیٹا نہیں ہے۔';

  @override
  String get sugar => 'شکر';

  @override
  String get satFat => 'سیر شدہ چکنائی';

  @override
  String get sodium => 'سوڈیم';

  @override
  String get filter => 'فلٹر';

  @override
  String get filterAll => 'سب';

  @override
  String get filterEdited => 'بدلی ہوئی';

  @override
  String get filterHidden => 'چھپی ہوئی';

  @override
  String filtersOn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count فلٹر',
      one: '$count فلٹر',
    );
    return '$_temp0';
  }

  @override
  String get filterClear => 'فلٹر ہٹائیں';

  @override
  String filterShow(int count, String shown) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$shown غذائیں دکھائیں',
      one: '$count غذا دکھائیں',
      zero: 'کوئی غذا نہیں',
    );
    return '$_temp0';
  }

  @override
  String get foodKind => 'غذا کی قسم';

  @override
  String get foodSource => 'ذریعہ';

  @override
  String get foodOrder => 'ترتیب';

  @override
  String get orderName => 'نام';

  @override
  String get orderKcal => 'سب سے زیادہ کیلوریز';

  @override
  String get orderProtein => 'سب سے زیادہ پروٹین';

  @override
  String get kindFlatbread => 'روٹی اور ڈوسا';

  @override
  String get kindBread => 'بریڈ';

  @override
  String get kindGrain => 'چاول اور اناج';

  @override
  String get kindCurry => 'دال اور کری';

  @override
  String get kindMeat => 'گوشت';

  @override
  String get kindFish => 'مچھلی';

  @override
  String get kindEgg => 'انڈا';

  @override
  String get kindDairy => 'دودھ اور دہی';

  @override
  String get kindVegetable => 'سبزیاں';

  @override
  String get kindFruit => 'پھل';

  @override
  String get kindNut => 'میوے اور بیج';

  @override
  String get kindSweet => 'مٹھائیاں';

  @override
  String get kindSnack => 'اسنیکس';

  @override
  String get kindFastFood => 'فاسٹ فوڈ';

  @override
  String get kindHotDrink => 'چائے اور کافی';

  @override
  String get kindDrink => 'ٹھنڈے مشروبات';

  @override
  String get kindFat => 'تیل اور گھی';

  @override
  String get kindOther => 'دیگر';

  @override
  String get noFoodsHere => 'یہاں کچھ نہیں ہے';

  @override
  String get noFoodsYours =>
      'جو غذائیں آپ خود شامل کرتے ہیں، وہ یہاں نظر آتی ہیں۔';

  @override
  String get noFoodsEdited =>
      'کسی بھی غذا کو کھولیں اور اس کے نمبر، نام یا تصویر بدلنے کے لیے “غذا میں ترمیم کریں” پر ٹیپ کریں۔';

  @override
  String get noFoodsFavourites =>
      'کسی غذا کے ستارے پر ٹیپ کریں، پھر وہ یہاں ملے گی۔';

  @override
  String get noFoodsHidden =>
      'جو غذائیں آپ چھپاتے ہیں، وہ ہر فہرست اور تلاش سے ہٹ جاتی ہیں اور یہاں موجود رہتی ہیں۔';

  @override
  String get noFoodsFilter =>
      'کوئی غذا نہیں ملی۔ کم فلٹر یا کوئی اور لفظ آزمائیں۔';

  @override
  String get noData => 'ڈیٹا نہیں';

  @override
  String get hideFood => 'چھپائیں';

  @override
  String get unhideFood => 'پھر سے دکھائیں';

  @override
  String get foodHidden => 'غذا چھپا دی گئی۔ درج کیے ہوئے کھانے باقی رہیں گے۔';

  @override
  String get foodShown => 'غذا واپس آ گئی';

  @override
  String get addToMeal => 'کھانے میں شامل کریں';

  @override
  String get backToOriginal => 'اصل پر واپس جائیں';

  @override
  String get originalBack => 'اصل غذا واپس آ گئی';

  @override
  String get similarFood => 'ملتی جلتی غذا';

  @override
  String updateOldMeals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count پرانے کھانوں میں مختلف نمبر ہیں۔',
      one: '$count پرانے کھانے میں مختلف نمبر ہیں۔',
    );
    return '$_temp0';
  }

  @override
  String get updateOldMealsYes => 'اپ ڈیٹ کریں';

  @override
  String oldMealsUpdated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count کھانے اپ ڈیٹ ہوئے',
      one: '$count کھانا اپ ڈیٹ ہوا',
    );
    return '$_temp0';
  }

  @override
  String get picture => 'تصویر';

  @override
  String get pictureTake => 'تصویر لیں';

  @override
  String get pictureChoose => 'ایپ میں سے چنیں';

  @override
  String get pictureNone => 'کوئی تصویر نہیں';

  @override
  String get pictureUsual => 'عام تصویر';

  @override
  String get pictureYours => 'آپ کی تصویر';

  @override
  String get searchPictures => 'تصویریں تلاش کریں';

  @override
  String get searchPackaged => 'پیکٹ والی غذائیں آن لائن تلاش کریں';

  @override
  String get searchPackagedNote =>
      'صرف یہ لفظ Open Food Facts کو بھیجا جاتا ہے';

  @override
  String packagedNone(String query) {
    return 'Open Food Facts میں “$query” کے لیے کوئی ایسی پروڈکٹ نہیں ہے جس کی معلومات مکمل ہوں۔';
  }

  @override
  String get packagedBusy =>
      'Open Food Facts پر اس وقت بہت زیادہ تلاشیں ہو رہی ہیں۔ ایک منٹ بعد دوبارہ کوشش کریں۔';

  @override
  String get ukBody =>
      'بہت سی غذاؤں کا ڈیٹا McCance and Widdowson’s Composition of Foods سے آتا ہے، جسے برطانیہ کی حکومت نے شائع کیا ہے۔ اس میں سرکاری شعبے (پبلک سیکٹر) کی معلومات شامل ہیں، جو Open Government Licence v3.0 کے تحت لائسنس یافتہ ہیں۔ برطانیہ اس ایپ کی توثیق نہیں کرتا۔ اس ڈیٹا کے کاربس میں فائبر شامل نہیں ہے، USDA کے کاربس میں شامل ہے۔';

  @override
  String howToDo(String name) {
    return '$name کیسے کریں';
  }

  @override
  String figureOf(String name, String muscles) {
    return '$name کی تصویر۔ $muscles۔';
  }

  @override
  String get worksMost => 'سب سے زیادہ کام';

  @override
  String get helps => 'مدد';

  @override
  String get youNeed => 'کیا چاہیے';

  @override
  String get gearDumbbell => 'ڈمبل';

  @override
  String get gearBarbell => 'باربیل';

  @override
  String get gearMachine => 'مشین یا کیبل';

  @override
  String get stopFigure => 'حرکت روکیں';

  @override
  String get playFigure => 'حرکت دکھائیں';

  @override
  String get figureStart => 'شروع';

  @override
  String get figureEnd => 'آخر';

  @override
  String get tipsUnchecked =>
      'تصویر اور مشورے CaloLens نے بنائے ہیں۔ ابھی تک کسی ٹرینر نے انہیں نہیں جانچا۔';

  @override
  String get tipsInEnglish => 'مشورے ابھی صرف انگریزی اور ہندی میں ہیں۔';

  @override
  String get logScan => 'اسکین';

  @override
  String get scanTitle => 'پیکٹ اسکین کریں';

  @override
  String get scanPoint => 'بارکوڈ یا غذائی جدول';

  @override
  String get scanPointTable => 'کیمرا غذائی جدول کی طرف کریں';

  @override
  String get scanReading => 'جدول پڑھا جا رہا ہے، فون نہ ہلائیں';

  @override
  String get scanReadingPhoto => 'تصویر پڑھی جا رہی ہے';

  @override
  String get scanReadTable => 'اس کے بجائے جدول پڑھیں';

  @override
  String get scanNowTable => 'اب غذائی جدول';

  @override
  String get scanNotFound =>
      'Open Food Facts میں یہ بارکوڈ ابھی نہیں ہے۔ کیمرا غذائی جدول کی طرف کریں۔ پھر یہ غذا آپ کی فہرست میں رہے گی اور دوبارہ کام آئے گی۔';

  @override
  String get scanNoValues =>
      'Open Food Facts میں یہ پروڈکٹ ہے، لیکن اس کی غذائی قدریں غائب یا غلط ہیں۔ کیمرا پیکٹ کے غذائی جدول کی طرف کریں۔';

  @override
  String get scanTableOffline =>
      'یا کیمرا غذائی جدول کی طرف کریں۔ یہ انٹرنیٹ کے بغیر بھی چلتا ہے۔';

  @override
  String get scanType => 'غذائی قدریں لکھیں';

  @override
  String get scanUnclear => 'جدول پڑھنا مشکل ہے';

  @override
  String get scanUnclearTip => 'فون قریب اور سیدھا رکھیں، چمک سے بچا کر۔';

  @override
  String scanMissing(String names) {
    return 'نہیں ملا: $names۔';
  }

  @override
  String get scanNoTable => 'غذائی جدول نہیں ملا';

  @override
  String get scanNoTableTip =>
      'تصویر میں پورا جدول ہونا چاہیے، انگریزی میں اور صاف۔';

  @override
  String scanReadWith(String provider) {
    return '$provider سے پڑھوائیں';
  }

  @override
  String scanAsking(String provider) {
    return '$provider جدول پڑھ رہا ہے';
  }

  @override
  String get scanTableRead => 'جدول پڑھ لیا گیا';

  @override
  String get scanNumber => 'یا بارکوڈ لکھیں';

  @override
  String get scanAgain => 'دوبارہ اسکین کریں';

  @override
  String get scanTableOpen => 'نمبر چیک کرنے کے لیے ٹیپ کریں۔';

  @override
  String get scanPrivacy =>
      'جدول اسی فون پر پڑھے جاتے ہیں۔ صرف بارکوڈ نمبر بھیجا جاتا ہے، Open Food Facts کو۔ اس کا ڈیٹا رضاکار دیتے ہیں، اس لیے اسے لیبل سے ملا لیں۔';

  @override
  String get scanRowNote => 'غذائی جدول سے یہ فارم بھرتا ہے';

  @override
  String get labelPhoto => 'غذائی جدول';

  @override
  String get labelPhotoOpen => 'غذائی جدول کی تصویر، کھولیں';

  @override
  String get labelCompare => 'نمبر تصویر سے ملا لیں۔';

  @override
  String labelDoubts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تصویر سے ملا لیں۔ $count نمبر چیک کرنے ہیں۔',
      one: 'تصویر سے ملا لیں۔ 1 نمبر چیک کرنا ہے۔',
    );
    return '$_temp0';
  }

  @override
  String get labelCheck => 'چیک کریں';

  @override
  String get labelNotRead => 'پڑھا نہیں گیا۔ لکھیں۔';

  @override
  String get hundredMl => '⁦100 ml⁩ میں';

  @override
  String get frontPhoto => 'پیکٹ کے سامنے والے حصے کی تصویر';

  @override
  String get frontNoName => 'نام پڑھا نہیں جا سکا۔ اب یہی اس غذا کی تصویر ہے۔';

  @override
  String get units => 'پیمائش کی اکائیاں';

  @override
  String get unitsMetric => 'میٹرک';

  @override
  String get unitsUs => 'امریکی';

  @override
  String get lockBackup => 'پاس ورڈ سے لاک کریں';

  @override
  String get lockBackupOn => 'جسے پاس ورڈ معلوم ہو، صرف وہی فائل کھول سکتا ہے۔';

  @override
  String get lockBackupOff => 'جس کے پاس فائل ہو، وہ اسے پڑھ سکتا ہے۔';

  @override
  String get backupPhotos => 'کھانوں کی تصویریں شامل کریں';

  @override
  String backupPhotosNote(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count تصویریں، تقریباً $size',
      one: '1 تصویر، تقریباً $size',
    );
    return '$_temp0';
  }

  @override
  String get backupNoPhotos => 'ابھی کھانے کی کوئی تصویر نہیں رکھی گئی';

  @override
  String get backupSaving => 'محفوظ ہو رہا ہے';

  @override
  String backupSavedOpen(String file) {
    return '$file\nاسے محفوظ جگہ پر رکھیں۔ جس کے پاس یہ ہو، وہ اسے پڑھ سکتا ہے۔';
  }

  @override
  String photosRestored(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count تصویریں دوبارہ اپنے کھانوں کے ساتھ ہیں۔',
      one: '1 تصویر دوبارہ اپنے کھانے کے ساتھ ہے۔',
    );
    return '$_temp0';
  }

  @override
  String get startSkip => 'چھوڑیں';

  @override
  String get startNext => 'آگے';

  @override
  String get startNotNow => 'ابھی نہیں';

  @override
  String get startLater => 'بعد میں';

  @override
  String startPageOf(int n, int all) {
    return '$all میں سے صفحہ $n';
  }

  @override
  String get startSkipped =>
      'آپ کے جواب محفوظ ہیں۔ سیٹنگز سے کسی بھی وقت آگے بڑھ سکتے ہیں۔';

  @override
  String get typeNumber => 'لکھنے کے لیے ٹیپ کریں';

  @override
  String get startHello => 'السلام علیکم۔';

  @override
  String get startHelloNote =>
      'ہم تین نقطے ہیں اور ہمارے کچھ سوال ہیں۔ ہر جواب بعد میں بدلا جا سکتا ہے۔';

  @override
  String get startHaveBackup => 'میرے پاس بیک اپ ہے';

  @override
  String get startPlate => 'آپ کی پلیٹ میں کیا ہے؟';

  @override
  String get startPlateNote =>
      'کچھ چیزوں پر ٹیپ کریں۔ چائے بھی گنی جاتی ہے۔ معاف کیجیے۔';

  @override
  String startPlateAdd(String food, String kcal) {
    return 'پلیٹ میں رکھیں: $food، ⁦$kcal kcal⁩';
  }

  @override
  String get startPlateOff => 'آخری چیز ہٹائیں';

  @override
  String get startAte => 'میں نے واقعی یہ کھایا';

  @override
  String get startPlaying => 'بس کھیل تھا';

  @override
  String get startAteSaved => 'یہ آپ کی ڈائری میں ہے۔';

  @override
  String get startKitchen => 'کون سا باورچی خانہ گھر جیسا لگتا ہے؟';

  @override
  String get startKitchenNote =>
      'اس سے آپ کا کھانا پہچاننے میں مدد ملتی ہے۔ باقی سب بھی شوق سے کھائیں۔';

  @override
  String get startBothKitchens => 'دونوں';

  @override
  String get startAge => 'آپ کی عمر کیا ہے؟';

  @override
  String get startAgeNote => 'کیک صرف سجاوٹ کے لیے ہے۔';

  @override
  String get startYoung =>
      'کیلوری کیلکولیٹر صرف بالغوں کے لیے ہے، اس لیے ہم وہ سوال چھوڑ دیتے ہیں۔ باقی سب آپ کے لیے بھی ہے۔';

  @override
  String get startHeight => 'آپ کا قد کتنا ہے؟';

  @override
  String get startHeightNote => 'ہر لمحہ اور اونچے۔';

  @override
  String get startWeight => 'آپ کا وزن کتنا ہے؟';

  @override
  String get startWeightNote => 'شروعات کے لیے ایک نمبر، بس اتنا ہی۔';

  @override
  String get startFat => 'اور جسم کی چربی؟';

  @override
  String get startFatNote =>
      'ایک اندازہ ہی کافی ہے۔ اس سے صحیح پروٹین طے کرنے میں مدد ملتی ہے۔';

  @override
  String get startFatEstimate => 'اندازہ لگا دیں';

  @override
  String get startFatChoose => 'چنیں یا ناپیں';

  @override
  String get startMove => 'آپ کتنا چلتے پھرتے ہیں؟';

  @override
  String get startTraining => 'کیا آپ ویٹ ٹریننگ کرتے ہیں؟';

  @override
  String get startTrainingNote => 'سبزی کے تھیلے نہیں گنے جاتے۔ فی الحال۔';

  @override
  String startTrainingDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'ہفتے میں $days دن',
      zero: 'فی الحال نہیں',
    );
    return '$_temp0';
  }

  @override
  String get startPlan => 'ورک آؤٹ پلان چاہیے؟';

  @override
  String get startPlanNote => 'یہ بتاتا ہے کہ کس دن کیا کرنا ہے۔';

  @override
  String get startPlanFits => 'آپ کے دنوں کے مطابق';

  @override
  String get startPlanTake => 'یہ پلان اپنائیں';

  @override
  String get startNoPlan => 'کوئی پلان نہیں';

  @override
  String get startAim => 'آپ کیا چاہتے ہیں؟';

  @override
  String get startOwnNumber => 'مجھے اپنی کیلوریز معلوم ہیں';

  @override
  String get startCalculate => 'میرے لیے حساب کریں';

  @override
  String get startOwnNote => 'آپ عام دن میں کتنی کیلوریز کھانا چاہتے ہیں؟';

  @override
  String get startGoal => 'آپ کا دن ایک نمبر میں';

  @override
  String get startApp => 'اسے اپنا بنائیں';

  @override
  String get startAppNote => 'تین سوئچ، ہر نقطے کے لیے ایک۔';

  @override
  String get startLock => 'بیک اپ فائلیں لاک کریں';

  @override
  String get startAi => 'بولیں یا فوٹو لیں';

  @override
  String get startAiNote =>
      'ایک جملے یا فوٹو سے کھانا درج ہو جاتا ہے۔ اس کے لیے کسی AI سروس کی کلید چاہیے۔ اسے صرف وہی ملتا ہے جو آپ بھیجتے ہیں۔';

  @override
  String get startAiConnect => 'جوڑیں';

  @override
  String startAiConnected(String name) {
    return '$name جڑ گیا ہے۔';
  }

  @override
  String get startReady => 'سب تیار۔';

  @override
  String get startReadyNote => 'نقطے اب تھوڑا سوئیں گے۔ آپ شروع کریں۔';

  @override
  String get startNoGoal => 'ابھی کوئی ہدف نہیں ہے۔ یہ سیٹنگز میں ملے گا۔';

  @override
  String get startAgain => 'شروعات پھر سے چلائیں';

  @override
  String get startAgainNote =>
      'آپ کے جواب بھرے ہوئے ملیں گے اور درج کیا ہوا کھانا محفوظ رہے گا۔';

  @override
  String get logHoldTip =>
      'مشورہ: جلدی چننے کے لیے “درج کریں” کو دبائے رکھیں اور انگلی اوپر سرکائیں۔';

  @override
  String get notifications => 'نوٹیفکیشنز';

  @override
  String get notificationsOff => 'سب بند';

  @override
  String get notificationsNote => 'کھانے، ورک آؤٹ، وزن اور بیک اپ';

  @override
  String get notificationsIntro =>
      'یاد دہانیاں اسی فون پر بنتی ہیں۔ ان میں کبھی نہیں دکھایا جاتا کہ آپ نے کیا کھایا یا آپ کا وزن کتنا ہے۔';

  @override
  String get remindMeals => 'کھانے جو ابھی درج نہیں ہوئے';

  @override
  String get remindMealsNote => 'صرف تب جب کھانا ابھی خالی ہو';

  @override
  String remindAt(String time) {
    return '⁦$time⁩ بجے';
  }

  @override
  String remindUsual(String time) {
    return '⁦$time⁩ بجے، آپ کے معمول کے وقت کے بعد';
  }

  @override
  String get remindNever => 'آپ یہ کھانا درج نہیں کرتے';

  @override
  String get remindFollow => 'میرے معمول کے وقت کے مطابق رکھیں';

  @override
  String get remindWorkout => 'ورک آؤٹ کے دن';

  @override
  String get remindWorkoutNote => 'آپ کے پلان کے دنوں میں';

  @override
  String get remindNoPlan => 'جب آپ کوئی پلان اپنائیں گے تب شروع ہوگی';

  @override
  String get remindRest => 'وقفہ ختم ہونے پر';

  @override
  String get remindRestNote => 'دو سیٹوں کے درمیان اشارہ، اسکرین بند ہو تب بھی';

  @override
  String get remindRestOpen =>
      'صرف جب ایپ کھلی ہو۔ اسکرین بند ہونے پر بھی اشارہ ملے، اس کے لیے فون میں ٹھیک وقت پر اشارہ دینے کی اجازت چاہیے۔';

  @override
  String get remindAllow => 'اجازت دیں';

  @override
  String get remindWeight => 'ہفتے میں ایک بار وزن';

  @override
  String get remindWeightNote => 'صرف تب جب 7 دن سے وزن نہ کیا ہو';

  @override
  String get remindCheckIn => 'ہر دو ہفتے بعد پیش رفت کا جائزہ';

  @override
  String get remindCheckInNote => 'صرف تب جب کافی کھانے اور وزن درج ہوں';

  @override
  String get remindBackup => 'مہینے میں ایک بار بیک اپ';

  @override
  String get remindBackupNote => 'صرف تب جب پچھلے بیک اپ کے بعد نئے کھانے ہوں';

  @override
  String get remindBlocked =>
      'آپ کا فون CaloLens کے نوٹیفکیشنز نہیں دکھاتا۔ فون کی سیٹنگز میں ان کی اجازت دیں۔';

  @override
  String get remindTest => 'ٹیسٹ بھیجیں';

  @override
  String get remindTestTitle => 'یہ ایک ٹیسٹ ہے';

  @override
  String get remindTestBody => 'آپ کی یاد دہانیاں ایسی دکھائی دیں گی۔';

  @override
  String get remindMissing => 'یاد دہانی نہیں آئی؟';

  @override
  String get remindMissingBody =>
      'کچھ فون بیٹری بچانے کے لیے یاد دہانیاں روک لیتے ہیں۔ فون کی سیٹنگز کھولیں، CaloLens چنیں اور اسے خود شروع ہونے اور بیٹری کی پابندی کے بغیر چلنے کی اجازت دیں۔ یاد دہانی ایک گھنٹے تک دیر سے بھی آ سکتی ہے۔';

  @override
  String get noticeMealBody => 'آپ نے کیا کھایا؟ بول کر بتائیں، یا تصویر لیں۔';

  @override
  String get noticeWorkout => 'ورک آؤٹ کا دن';

  @override
  String noticeWorkoutBody(String name) {
    return 'اگلا: $name';
  }

  @override
  String get noticeRest => 'وقفہ ختم ہوا';

  @override
  String get noticeRestBody => 'اگلے سیٹ کا وقت';

  @override
  String get noticeWeight => 'وزن کرنے کا وقت';

  @override
  String get noticeWeightBody =>
      'ہفتے میں ایک بار کافی ہے۔ اہم یہ ہے کہ وزن کس طرف جا رہا ہے۔';

  @override
  String get noticeCheckIn => 'دو ہفتے پورے ہو گئے';

  @override
  String get noticeCheckInBody => 'دیکھیں کہ آپ کا ہدف کیسا چل رہا ہے۔';

  @override
  String get noticeBackup => 'بیک اپ محفوظ کریں';

  @override
  String get noticeBackupBody => 'آپ کی ڈائری صرف اس فون پر ہے۔';

  @override
  String get startRemind => 'مجھے کھانا درج کرنا یاد دلائیں';

  @override
  String restLeft(String time) {
    return 'وقفہ: ⁦$time⁩';
  }

  @override
  String restOver(String time) {
    return 'وقفہ ختم ہوئے ⁦$time⁩';
  }

  @override
  String restLength(String time) {
    return '⁦$time⁩ کا وقفہ۔ بدلنے کے لیے ٹیپ کریں۔';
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
  String get startNew => 'کیا کیلوریز گننا آپ کے لیے نیا ہے؟';

  @override
  String get startNewYes => 'ہاں، مجھے سمجھائیں';

  @override
  String get startNewYesNote => '5 چھوٹے صفحے';

  @override
  String get startNewNo => 'میں نے پہلے بھی گنی ہیں';

  @override
  String get startNewNoNote => 'صرف کھانا درج کرنے کا طریقہ';

  @override
  String get startEnergy => 'کیلوری کیا ہے؟';

  @override
  String get startEnergyNote =>
      'توانائی کی ایک چھوٹی سی مقدار۔ یہ کھانے سے ملتی ہے، اور آپ کا جسم اسے استعمال کرتا ہے، سوتے وقت بھی۔ ایپ اسے kcal لکھتی ہے۔';

  @override
  String get startEnergySame =>
      'ایک چمچ تیل میں تقریباً اتنی ہی توانائی ہے جتنی ان میں سے کسی ایک میں:';

  @override
  String get startBalance => 'کم کھائیں، اتنا ہی یا زیادہ؟';

  @override
  String get startBalanceNote =>
      'آپ کا جسم جتنا استعمال کرتا ہے، اس کے مقابلے میں۔';

  @override
  String get startLess => 'کم';

  @override
  String get startSame => 'اتنا ہی';

  @override
  String get startMore => 'زیادہ';

  @override
  String get startLessNote => 'کئی ہفتوں میں آپ کا وزن آہستہ آہستہ کم ہوتا ہے۔';

  @override
  String get startSameNote => 'آپ کا وزن تقریباً اتنا ہی رہتا ہے۔';

  @override
  String get startMoreNote => 'کئی ہفتوں میں آپ کا وزن آہستہ آہستہ بڑھتا ہے۔';

  @override
  String get startOneDay =>
      'ایک دن سے بہت کم فرق پڑتا ہے۔ نمک اور پانی سے بھی مشین پر وزن گھٹتا بڑھتا ہے۔';

  @override
  String get startThree => 'ہم ہیں پروٹین، کاربس اور چکنائی۔';

  @override
  String get startThreeNote =>
      'کھانا ہم سے مل کر بنتا ہے۔ ہمارے رنگ آپ کو پوری ایپ میں نظر آئیں گے۔';

  @override
  String get startProtein =>
      'جسم کو بناتا ہے اور اس کی مرمت کرتا ہے۔ دال، دہی، انڈے، پنیر، مچھلی۔';

  @override
  String get startCarbs => 'جلدی ملنے والی توانائی۔ چاول، روٹی، پھل، چینی۔';

  @override
  String get startFatIs =>
      'تھوڑی سی مقدار میں بہت توانائی۔ تیل، گھی، بادام، مونگ پھلی۔';

  @override
  String get startDay => 'ہر دن کا ایک نمبر';

  @override
  String get startDayNote =>
      'آپ کا ہدف بتاتا ہے کہ دن میں تقریباً کتنا کھانا ہے۔ یہ صرف ایک مثال ہے۔';

  @override
  String startDayOf(Object kcal) {
    return '$kcal میں سے';
  }

  @override
  String get startDayWeek =>
      'تھوڑا کم یا زیادہ ہو تو کوئی بات نہیں۔ پورا ہفتہ اہم ہے، ایک دن نہیں۔';

  @override
  String startLog(Object log) {
    return 'کھانے کے بعد “$log” دبائیں';
  }

  @override
  String get startLogNote =>
      'یہ ایپ میں سب سے نیچے سبز بٹن ہے۔ یہاں آزما کر دیکھیں۔ کچھ بھی محفوظ نہیں ہوگا۔';

  @override
  String get startLogEmpty => 'ابھی یہاں کچھ نہیں';

  @override
  String get startWay => 'ایک طریقہ چنیں';

  @override
  String get startWayNote =>
      'آواز اور تصویر کے لیے کسی AI سروس کی کلید چاہیے۔ اس کی بات ہم بعد میں کریں گے۔';

  @override
  String get startCheck => 'چیک کریں';

  @override
  String get startCheckSaid => 'آپ نے کہا: “دال اور دو روٹی۔”';

  @override
  String get startCheckPhoto => 'آپ نے اپنی پلیٹ کی تصویر لی۔';

  @override
  String get startCheckSearch => 'آپ نے “دال” لکھا۔';

  @override
  String get startCheckScan => 'آپ نے کیمرا ایک پیکٹ کے سامنے رکھا۔';

  @override
  String get startCheckNote =>
      'کیلوریز غذائی ٹیبل سے آتی ہیں۔ ایپ میں کسی غذا یا اس کی مقدار کو بدلنے کے لیے اس غذا پر ٹیپ کریں۔';

  @override
  String get startLogged => 'بس اتنا ہی۔';

  @override
  String get startLoggedNote =>
      'ہر کھانے اور اسنیک کے بعد، اور کچھ پینے کے بعد بھی، یہی کریں۔ اندازہ لکھنا کچھ نہ لکھنے سے بہتر ہے۔';

  @override
  String get startOtherWay => 'دوسرا طریقہ آزمائیں';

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
