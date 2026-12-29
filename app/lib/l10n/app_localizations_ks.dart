// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Kashmiri (`ks`).
class AppLocalizationsKs extends AppLocalizations {
  AppLocalizationsKs([String locale = 'ks']) : super(locale);

  @override
  String get today => 'اَز';

  @override
  String get yesterday => 'راتھ';

  @override
  String get diary => 'ڈایری';

  @override
  String get trends => 'رُجحان';

  @override
  String get settings => 'سیٹنگز';

  @override
  String get slotBreakfast => 'ناشتہٕ';

  @override
  String get slotLunch => 'دۄپہرُک بَتہٕ';

  @override
  String get slotSnack => 'سنیکس';

  @override
  String get slotDinner => 'شامُک بَتہٕ';

  @override
  String kcal(String value) {
    return '⁦$value kcal⁩';
  }

  @override
  String get protein => 'پروٹیٖن';

  @override
  String get carbs => 'کاربز';

  @override
  String get fatName => 'چَربی';

  @override
  String get fiber => 'فایبَر';

  @override
  String get energy => 'توانٲیی';

  @override
  String unitPiece(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'دانہٕ',
      one: 'دانہٕ',
    );
    return '$_temp0';
  }

  @override
  String unitKatori(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'کٹورٕ',
      one: 'کٹورٕ',
    );
    return '$_temp0';
  }

  @override
  String unitBowl(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'پیالہٕ',
      one: 'پیالہٕ',
    );
    return '$_temp0';
  }

  @override
  String unitCup(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'کَپ',
      one: 'کَپ',
    );
    return '$_temp0';
  }

  @override
  String unitGlass(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'گِلاس',
      one: 'گِلاس',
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
      other: 'کَرٕچھی',
      one: 'کَرٕچھی',
    );
    return '$_temp0';
  }

  @override
  String get unitTablespoon => 'بۆڈ چَمچہٕ';

  @override
  String get unitTeaspoon => 'لۆکُٹ چَمچہٕ';

  @override
  String unitSlice(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'ٹُکرٕ',
      one: 'ٹُکرٕ',
    );
    return '$_temp0';
  }

  @override
  String unitServing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'حِصہٕ',
      one: 'حِصہٕ',
    );
    return '$_temp0';
  }

  @override
  String get fatNone => 'کیٚنٛہہ نہٕ';

  @override
  String get fatLittle => 'رَژھاہ';

  @override
  String get fatNormal => 'عام';

  @override
  String get fatLots => 'وارِیاہ';

  @override
  String get fatQuestion => 'تیٖل، گیَو یا تھٔنۍ کوٗتاہ اوس؟';

  @override
  String get sourceUsda => 'USDA';

  @override
  String get sourceUk => 'برطانیہُک کھیٚن ڈیٹا';

  @override
  String get sourceRecipe => 'سٲنۍ ترکیٖب، اَکھ اَندازہٕ';

  @override
  String get sourceOff => 'Open Food Facts';

  @override
  String get sourceUser => 'تُہُنٛد کھیٚن چیٖز';

  @override
  String get sourceAi => 'AI اَندازہٕ';

  @override
  String get cancel => 'رَد کٔرِو';

  @override
  String get save => 'محفوٗظ کٔرِو';

  @override
  String get done => 'مُکَمَل';

  @override
  String get undo => 'واپَس کٔرِو';

  @override
  String get delete => 'مِٹٲوِو';

  @override
  String get remove => 'ہَٹٲوِو';

  @override
  String get add => 'شٲمِل کٔرِو';

  @override
  String get search => 'ژھانٛڈِو';

  @override
  String get clear => 'صاف کٔرِو';

  @override
  String get tryAgain => 'بیٚیہِ کوٗشِش کٔرِو';

  @override
  String mealsLogged(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'کھیٚن دَرٕج',
      one: 'کھیٚن دَرٕج',
    );
    return '$_temp0';
  }

  @override
  String get setGoal => 'دۄہُک ہَدَف تھٲوِو';

  @override
  String copyPreviousDay(int count, String day) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count کھیٚن کاپی کٔرِو ($day)',
      one: '$count کھیٚن کاپی کٔرِو ($day)',
    );
    return '$_temp0';
  }

  @override
  String copied(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count کھیٚن آیہِ کاپی کَرنہٕ',
      one: '$count کھیٚن آو کاپی کَرنہٕ',
    );
    return '$_temp0';
  }

  @override
  String get logSpeak => 'وَنِو یا لیکھِو';

  @override
  String get logPhoto => 'فوٹو';

  @override
  String get logSearch => 'ژھانٛڈِو';

  @override
  String added(String food) {
    return '$food: شٲمِل کَرنہٕ آو';
  }

  @override
  String get amount => 'مِقدار';

  @override
  String amountInvalid(String least, String most) {
    return '$least تہٕ $most دَرمِیان مِقدار لیکھِو۔';
  }

  @override
  String get addFavourite => 'پَسَنٛدیٖدٕ منٛز شٲمِل کٔرِو';

  @override
  String get removeFavourite => 'پَسَنٛدیٖدٕ منٛزٕ ہَٹٲوِو';

  @override
  String get searchHint => 'کھیٚن چیٖز ژھانٛڈِو';

  @override
  String get favourites => 'پَسَنٛدیٖدٕ';

  @override
  String get recent => 'حالٕکۍ';

  @override
  String get searchFailed => 'تَلاش گٔیہِ نہٕ کامیاب۔';

  @override
  String noResults(String query) {
    return '“$query” خٲطرٕ میوٗل نہٕ کیٚنٛہہ';
  }

  @override
  String get addOwnFood => 'پَنُن کھیٚن چیٖز شٲمِل کٔرِو';

  @override
  String get editFood => 'کھیٚن چیٖز بَدلٲوِو';

  @override
  String get notANumber => 'نَمبَر لیکھِو۔';

  @override
  String get valuesImplausible =>
      'یِمَن ہُنٛد وَزَن چھُ کھیٚن چیٖزٕ کھۄتہٕ تہِ زیادٕ۔ نَمبَر وُچھِو۔';

  @override
  String get aiEstimateNote =>
      'یِم نَمبَر چھِ AI اَندازہٕ، کھیٚن چیٖزَن ہٕنٛدِ ڈیٹابیسٕ پؠٹھہٕ نہٕ۔ محفوٗظ کَرنہٕ برٛونٛہہ وُچھِو یِم۔';

  @override
  String get foodName => 'کھیٚن چیٖزُک ناو';

  @override
  String get usualMeasure => 'عام پیمانہٕ';

  @override
  String get speakTitle => 'وَنِو یا لیکھِو';

  @override
  String get speakHint => '2 اِڈلی، سامبَر تہٕ کھَنٛڈِ سان فِلٹَر کافی';

  @override
  String get listeningStops =>
      'ایپ چھےٚ بوزان۔ ییٚلہِ تُہۍ ژھۄپہٕ کٔرِو، یہِ رُکہِ پانے۔';

  @override
  String transcribing(String provider) {
    return '$provider چھُ تُہٕنٛز آواز لَفظَن منٛز بَدلاوان';
  }

  @override
  String analysing(String provider) {
    return '$provider چھُ کھیٚن چیٖز ژھانٛڈان';
  }

  @override
  String get matching => 'کھیٚن چیٖز چھِ ژھانٛڈنہٕ یِوان';

  @override
  String get speakNeedsProvider =>
      'AI کَمپٔنی چھےٚ ضَروٗری۔ ژارنہٕ خٲطرٕ دَبٲوِو۔';

  @override
  String get micDenied =>
      'CaloLens ایپِ چھےٚ نہٕ مایکروفون اِستِعمال کَرنٕچ اِجازَت۔ پَنٕنہِ فونٕچَن سیٹنگَن منٛز اِجازَت دِیِو، یا پَنُن کھیٚن لیکھِو۔';

  @override
  String get micFailed => 'بیٚیہِ کوٗشِش کٔرِو، یا پَنُن کھیٚن لیکھِو۔';

  @override
  String get noFoodInText =>
      'اَتھ منٛز میوٗل نہٕ کانٛہہ کھیٚن چیٖز۔ پَکوانَن ہٕنٛدۍ ناو لیکھِو، مَثلَن “2 اِڈلی تہٕ سامبَر”۔';

  @override
  String get workOffline => 'یَتھ فونَس پؠٹھ ژھانٛڈِو';

  @override
  String get findFoods => 'کھیٚن چیٖز ژھانٛڈِو';

  @override
  String get staysOnPhone =>
      'یَتھی فونَس پؠٹھ ژھانٛڈنہٕ آمٕتۍ۔ کیٚنٛہہ تہِ چھُ نہٕ سوزنہٕ یِوان۔';

  @override
  String textGoesTo(String provider) {
    return 'تُہٕنٛدۍ لَفٕظ چھِ تُہٕنٛزِ کُنٛزِ سۭتۍ $provider کُن گَژھان۔';
  }

  @override
  String get openAiSettings => 'AI سیٹنگز کھولِو';

  @override
  String get photoTitle => 'کھیٚنُک فوٹو';

  @override
  String get camera => 'کیمرٕ';

  @override
  String get gallery => 'گیلَری';

  @override
  String get noteOptional => 'نوٹ (ضَروٗری نہٕ)';

  @override
  String get noteHint => 'گیَوَس منٛز رۆنمُت، اۆڈ کھیۆمُت';

  @override
  String get cameraFailed => 'بیٚیہِ کوٗشِش کٔرِو، یا گیلَری منٛزٕ فوٹو ژارِو۔';

  @override
  String get photoUnreadable =>
      'یہِ فایِل چھےٚ نہٕ تیُتھ فوٹو یُس ایپ پٔرِتھ ہیٚکِ۔';

  @override
  String get noFoodInPhoto => 'بیٛاکھ فوٹو وَرتٲوِو، یا کھیٚن چیٖز ژھانٛڈِو۔';

  @override
  String photoGoesTo(String provider) {
    return 'فوٹو چھُ تُہٕنٛزِ کُنٛزِ سۭتۍ $provider کُن گَژھان، لوکیشَنہٕ وَرٲے۔';
  }

  @override
  String get mealPhoto => 'تُہٕنٛدِ کھیٚنُک فوٹو';

  @override
  String get reviewTitle => 'پَنُن کھیٚن وُچھِو';

  @override
  String get editMeal => 'کھیٚن بَدلٲوِو';

  @override
  String pleaseCheck(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count وُچھٕنۍ',
      one: 'مہربٲنی کٔرِتھ وُچھِو',
    );
    return '$_temp0';
  }

  @override
  String get decisionsFailed =>
      'AI رُکیوو اَڈٕ وَتہِ، توَے وُچھِو پرٛیتھ کھیٚن چیٖز۔';

  @override
  String youSaid(String text) {
    return '“$text”';
  }

  @override
  String get workedOutHere => 'یَتھی فونَس پؠٹھ حِساب کۆرمُت';

  @override
  String sentTo(String provider) {
    return 'تُہٕنٛزِ کُنٛزِ سۭتۍ $provider کُن سوٗزمُت';
  }

  @override
  String get addFood => 'کھیٚن چیٖز شٲمِل کٔرِو';

  @override
  String get photoLimits =>
      'فوٹو چھُ نہٕ کھٔٹِتھ تیٖل یا تَلہٕ کِنۍ کھیٚن چیٖز ہٲوِتھ ہیٚکان، توَے چھےٚ مِقدار اَکھ اَندازہٕ۔';

  @override
  String removed(String food) {
    return '$food: ہَٹاونہٕ آو';
  }

  @override
  String get mealDeleted => 'کھیٚن آو مِٹاونہٕ';

  @override
  String get mealNotDeleted => 'کھیٚن آو نہٕ مِٹاونہٕ۔ بیٚیہِ کوٗشِش کٔرِو۔';

  @override
  String get changeFood => 'کھیٚن چیٖز بَدلٲوِو';

  @override
  String heardAs(String name) {
    return '“$name” پؠٹھہٕ';
  }

  @override
  String askFood(String name) {
    return '“$name” کُس چھُ یِمَو منٛزٕ؟';
  }

  @override
  String get somethingElse => 'بیٚیہِ کیٚنٛہہ';

  @override
  String get askAmount => 'کوٗتاہ اوس؟';

  @override
  String get askHidden => 'کیٚنٛہہ ہیٚکِ کھٔٹِتھ ٲسِتھ۔ کوٗتاہ اوس؟';

  @override
  String noMatch(String name) {
    return '“$name” خٲطرٕ میوٗل نہٕ کیٚنٛہہ';
  }

  @override
  String chooseFirst(String name) {
    return '“$name” خٲطرٕ کھیٚن چیٖز ژارِو یا یہِ ہَٹٲوِو۔';
  }

  @override
  String askForEstimate(String provider) {
    return '$provider نِش اَندازہٕ مَنٛگِو';
  }

  @override
  String rangeAndMacros(String low, String high, String protein) {
    return 'شایَد $low پؠٹھہٕ $high تام، ⁦$protein g⁩ پروٹیٖن سان';
  }

  @override
  String get saveMeal => 'کھیٚن محفوٗظ کٔرِو';

  @override
  String get mealMissing => 'یہِ کھیٚن چھُ نہٕ وۄنۍ تُہٕنٛزِ ڈایری منٛز۔';

  @override
  String get savedTitle => 'کھیٚن گۄو محفوٗظ';

  @override
  String get writingSummary => 'خُلاصہٕ چھُ لیکھنہٕ یِوان';

  @override
  String writtenBy(String provider) {
    return 'تُہٕنٛدیَو تَصدیٖق شُدٕ نَمبَرَو پؠٹھہٕ $provider ذٔریعہٕ لیوٗکھمُت';
  }

  @override
  String get readAloud => 'پٔرِتھ بوزنٲوِو';

  @override
  String get preparingVoice => 'آواز چھےٚ تَیار گَژھان';

  @override
  String summaryPlain(String foods) {
    return 'تۄہہِ کۆروٕ دَرٕج: $foods۔';
  }

  @override
  String summaryTemplate(
    String foods,
    String kcal,
    String protein,
    String carbs,
    String fat,
  ) {
    return '$foods: ⁦$kcal kcal⁩، ⁦$protein g⁩ پروٹیٖن، ⁦$carbs g⁩ کاربز تہٕ ⁦$fat g⁩ چَربی سان۔';
  }

  @override
  String get lookUp => 'ژھانٛڈِو';

  @override
  String get barcodeInvalid =>
      'کھیٚن چیٖزٕ کِس بارکوڈَس چھِ 8 پؠٹھہٕ 14 تام ہِنٛدسہٕ آسان۔';

  @override
  String get barcodeOffline =>
      'پَنُن اِنٹرنیٹ وُچھِو۔ یِم پروڈَکٹ تۄہہِ برٛونٛہہ سکین کٔرِوٕ، تِم چھِ اِنٹرنیٹ وَرٲے تہِ کٲم کَران۔';

  @override
  String get barcodeUnavailable =>
      'Open Food Facts چھُ نہٕ جَواب دِوان۔ پَتہٕ کٔرِو بیٚیہِ کوٗشِش۔';

  @override
  String get barcodeOff =>
      'یہِ پروڈَکٹ چھُ نہٕ تُہٕنٛدِس فونَس پؠٹھ محفوٗظ۔ ژھانٛڈنہٕ سۭتۍ چھُ صِرف بارکوڈ نَمبَر Open Food Facts کُن گَژھان۔';

  @override
  String lastDays(int count) {
    return '$count دۄہ';
  }

  @override
  String get trendsEmpty => 'یہِ صَفہٕ بَرنہٕ خٲطرٕ کٔرِو کیٚنٛہہ کھیٚن دَرٕج۔';

  @override
  String get weight => 'وَزَن';

  @override
  String weightInvalid(String least, String most) {
    return '$least تہٕ $most دَرمِیان وَزَن لیکھِو۔';
  }

  @override
  String get goalTitle => 'دۄہُک ہَدَف';

  @override
  String get goalCalculate => 'حِساب کٔرِو';

  @override
  String get goalOwn => 'میون نَمبَر';

  @override
  String get dailyEnergy => 'میون ہَدَف';

  @override
  String get age => 'وٲنٛس';

  @override
  String get height => 'قَد';

  @override
  String get sex => 'جِنٛس';

  @override
  String get sexHelp =>
      'صِرف فارموٗلا خٲطرٕ۔ جَواب نہٕ دِنہٕ پؠٹھ چھِ دَرمِیٲنۍ قَدٕر اِستِعمال یِوان کَرنہٕ۔';

  @override
  String get female => 'زَنانہٕ';

  @override
  String get male => 'مَرٕد';

  @override
  String get preferNotToSay => 'جَواب نہٕ';

  @override
  String get activity => 'میٲنۍ دۄہٕچ حَرکَت';

  @override
  String get activitySedentary => 'اَکثَر بِہِتھ';

  @override
  String get pace => 'مےٚ کیا گَژھِ';

  @override
  String get goalAdultsOnly =>
      'یہِ کیلکولیٹَر چھُ بالِغَن خٲطرٕ بَناونہٕ آمُت۔ اَگَر تُہٕنٛز وٲنٛس 18 ؤرِیَو کھۄتہٕ کَم چھےٚ، مہربٲنی کٔرِتھ پرٛژھِو ڈاکٹَرَس یا ڈایٹیشَنَس۔';

  @override
  String perDay(String kcal) {
    return 'دۄہَس ⁦$kcal kcal⁩';
  }

  @override
  String maintenance(String kcal) {
    return 'تُہۍ چھِوٕ شایَد دۄہَس تَقریٖبَن ⁦$kcal kcal⁩ خَرٕچ کَران۔';
  }

  @override
  String warnFloor(String kcal) {
    return 'ایپ چھےٚ نہٕ ⁦$kcal kcal⁩ کھۄتہٕ کَم ہَدَف تھاوان۔ اَمہِ کھۄتہٕ کَم کھیٚنُک مَنصوٗبہٕ گَژھِ ڈاکٹَرَس سۭتۍ بَناوُن۔';
  }

  @override
  String get warnDeficit =>
      'یوٗت تُہۍ شایَد خَرٕچ کَران چھِوٕ، یہِ چھُ تَمہِ کھۄتہٕ وارِیاہ کَم۔ وارٕ وارٕ پَکُن چھُ جٲری تھاوُن زیادٕ آسان۔';

  @override
  String get warnUnderweight =>
      'تُہٕنٛدِ قَدٕ حِسابہٕ چھُ تُہُنٛد وَزَن گۄڈَے کَم۔ مہربٲنی کٔرِتھ بیٚیہِ کَم کَرنہٕ برٛونٛہہ کٔرِو ڈاکٹَرَس سۭتۍ کَتھ۔';

  @override
  String get notMedical =>
      'CaloLens چھُ اَندازہٕ دِوان، طِبی مَشوَرٕ نہٕ۔ اَگَر تُہۍ حامِلہٕ یا بیمار چھِوٕ، یا تۄہہِ کھیٚنہٕ چیٚنہٕ ہٕنٛز بیمٲری ٲسمٕژ چھےٚ، مہربٲنی کٔرِتھ پرٛژھِو گۄڈٕ ماہِرَس۔';

  @override
  String get saveGoal => 'ہَدَف محفوٗظ کٔرِو';

  @override
  String get inUse => 'اِستِعمالَس منٛز';

  @override
  String get offlineNow => 'صِرف یہِ فون';

  @override
  String agreeAgain(String provider) {
    return '$provider پرٛارِ، یوٗتام نہٕ تُہۍ بیٚیہِ اَکہِ لَٹہِ مَنٛظوٗر کٔرِو';
  }

  @override
  String get customServer => 'تُہُنٛد پَنُن سَروَر';

  @override
  String get sarvamNote => 'سورُے کیٚنٛہہ، ہِنٛدوستٲنۍ زَبانَن خٲطرٕ بَنیومُت';

  @override
  String get openaiNote => 'فوٹو تہٕ آواز، پٔرِتھ بوزناوُن نہٕ';

  @override
  String get anthropicNote => 'فوٹو تہٕ لَفٕظ، آواز نہٕ';

  @override
  String get customNote => 'کانٛہہ تہِ OpenAI سۭتۍ مِلَن وول ایڈریس';

  @override
  String get sarvamData =>
      'فوٹوہَن خٲطرٕ چھِ Sarvam کِس سَروَرَس پؠٹھ اوپَن ماڈَل اِستِعمال یِوان کَرنہٕ۔ ٹریننگ مُتعلِق چھِ Sarvam ہٕنٛدۍ دَستاویز اَکھ أکِس خَلاف۔ اَمٕچ پرایویسی پالیسی چھےٚ وَنان زِ مَواد چھُ اِستِعمال یِوان کَرنہٕ، یوٗتام نہٕ تُہۍ اِنکار کٔرِو۔ اَمیُک لایسَنس چھُ وَنان زِ یہِ چھُ نہٕ اِستِعمال یِوان کَرنہٕ، یوٗتام نہٕ تُہۍ اِجازَت دِیِو۔ پَنٕنِس Sarvam اَکاونٹَس منٛز وُچھِو یہِ سیٹنگ۔';

  @override
  String get openaiData =>
      'تُہُنٛد ڈیٹا کوٗتِس کالَس چھُ تھاونہٕ یِوان تہٕ کِتھہٕ پٲٹھۍ چھُ اِستِعمال یِوان کَرنہٕ، یہِ چھِ OpenAI ہٕنٛدۍ پَنٕنۍ قٲعِدٕ طَے کَران۔ مَنٛظوٗر کَرنہٕ برٛونٛہہ پٔرِو اَمٕچ پرایویسی پالیسی۔';

  @override
  String get anthropicData =>
      'تُہُنٛد ڈیٹا کوٗتِس کالَس چھُ تھاونہٕ یِوان تہٕ کِتھہٕ پٲٹھۍ چھُ اِستِعمال یِوان کَرنہٕ، یہِ چھِ Anthropic ہٕنٛدۍ پَنٕنۍ قٲعِدٕ طَے کَران۔ ڈیفالٹ ماڈَلَس چھُ 30 دۄہَن ڈیٹا تھاوُن ضَروٗری۔ مَنٛظوٗر کَرنہٕ برٛونٛہہ پٔرِو اَمٕچ پرایویسی پالیسی۔';

  @override
  String get customData =>
      'یُس یہِ سَروَر چَلاوان چھُ، سُہ ہیٚکِ پٔرِتھ یہِ کیٚنٛہہ تُہۍ سوزان چھِوٕ۔ صِرف تیُتھ سَروَر وَرتٲوِو یَتھ پؠٹھ تۄہہِ بَروسہٕ چھُ۔';

  @override
  String get sendsPhoto =>
      'کھیٚنٕکۍ تِم فوٹو یِم تُہۍ جانٛچ خٲطرٕ ژارِو، لۆکٕٹۍ کٔرِتھ تہٕ لوکیشَنہٕ وَرٲے';

  @override
  String get sendsVoice =>
      'آوازٕ ہٕنٛزٕ رِکارڈِنٛگ، یِم یہِ فون سوزنہٕ پَتہٕ یَکدَم مِٹاوان چھُ';

  @override
  String get sendsNumbers =>
      'یہِ کیٚنٛہہ تُہۍ لیکھان چھِوٕ تہٕ یُس کھیٚن تُہۍ زیادٕ کھیوان چھِوٕ۔ خُلاصہٕ خٲطرٕ: محفوٗظ کۆرمُت کھیٚن، دۄہُک کُل تہٕ تُہُنٛد ہَدَف';

  @override
  String get neverSends =>
      'زانٛہہ نہٕ: تُہُنٛد وَزَن یا بیٚیَن دۄہَن ہٕنٛدۍ کھیٚن';

  @override
  String get getKey => 'کُنٛز حٲصِل کٔرِو';

  @override
  String get readPrivacyPolicy => 'پرایویسی پالیسی';

  @override
  String get serverAddress => 'سَروَرُک ایڈریس';

  @override
  String get apiKey => 'API کُنٛز';

  @override
  String get apiKeyOptional => 'API کُنٛز، اَگَر چھےٚ';

  @override
  String get keySaved => 'کُنٛز چھےٚ محفوٗظ۔ یِہَے تھاونہٕ خٲطرٕ تھٲوِو خٲلی۔';

  @override
  String get keyStored =>
      'صِرف یَمہِ فونٕچ محفوٗظ سٹوریج منٛز چھےٚ تھاونہٕ یِوان۔ اِستِعمالُک بِل چھےٚ تُہٕنٛز کَمپٔنی سوزان۔';

  @override
  String get jobPhoto => 'فوٹو';

  @override
  String get jobText => 'لَفٕظ';

  @override
  String get jobPhotoDecision => 'فوٹو پؠٹھہٕ اِنتِخاب';

  @override
  String get jobTextDecision => 'لَفظَو پؠٹھہٕ اِنتِخاب';

  @override
  String get jobSummary => 'خُلاصہٕ';

  @override
  String get jobSpeech => 'آواز پؠٹھہٕ لَفٕظ';

  @override
  String get jobVoice => 'پٔرِتھ بوزناوُن';

  @override
  String get adultConfirm => 'میٲنۍ وٲنٛس چھےٚ 18 ؤری یا زیادٕ';

  @override
  String consent(String provider) {
    return 'مےٚ چھُ یہِ ڈیٹا $provider کُن سوزُن مَنٛظوٗر';
  }

  @override
  String get httpsNeeded =>
      'تیُتھ ایڈریس لیکھِو یُس https:// سۭتۍ شُروٗع گَژھان چھُ';

  @override
  String get modelNeeded =>
      'یَمۍ سَروَرَن دِژ نہٕ کانٛہہ فِہرِست۔ ماڈَلُک ناو لیکھِو۔';

  @override
  String get keyNeeded => 'پَنٕنۍ API کُنٛز لیکھِو۔';

  @override
  String get checkingKey => 'کُنٛز چھےٚ چیک یِوان کَرنہٕ';

  @override
  String get checkAndUse => 'کُنٛز چیک کٔرِتھ وَرتٲوِو';

  @override
  String providerReady(String provider) {
    return '$provider چھُ تَیار';
  }

  @override
  String get keyRemoved => 'کُنٛز آیہِ یَمہِ فونٕ پؠٹھہٕ ہَٹاونہٕ';

  @override
  String get removeKey => 'کُنٛز تہٕ رَضامَنٛدی ہَٹٲوِو';

  @override
  String errorAuth(String provider) {
    return '$provider چھُ نہٕ یہِ کُنٛز مانان۔ وُچھِو زِ یہِ چھےٚ پوٗرٕ تہٕ وُنہِ تہِ چالوٗ۔';
  }

  @override
  String errorPayment(String provider) {
    return 'تُہٕنٛدِس $provider اَکاونٹَس منٛز چھُ کریڈِٹ خَتٕم گۆمُت۔';
  }

  @override
  String errorRateLimited(String provider) {
    return 'تُہٕنٛدِ اَکاونٹٕ پؠٹھہٕ چھِ $provider کُن حَدٕ کھۄتہٕ زیادٕ دَرخواستہٕ یِوان۔ اَکھ مِنَٹ پرٛٲرِتھ کٔرِو بیٚیہِ کوٗشِش۔';
  }

  @override
  String errorModel(String provider) {
    return 'ایپِ منٛز یُس ماڈَل چھُ، سُہ چھُ نہٕ $provider زانان۔ بیٛاکھ ژارِو۔';
  }

  @override
  String errorRefused(String provider) {
    return '$provider چھُ جَواب دِنہٕ نِشہِ اِنکار کَران۔ بیٚیہِ کُنہِ طَریٖقہٕ کوٗشِش کٔرِو۔';
  }

  @override
  String get errorTooLarge =>
      'یہِ چھُ سوزنہٕ خٲطرٕ سؠٹھاہ بۆڈ۔ لۆکُٹ فوٹو وَرتٲوِو۔';

  @override
  String errorNetwork(String provider) {
    return '$provider سۭتۍ گۄو نہٕ رٲبطہٕ۔ پَنُن اِنٹرنیٹ وُچھِو۔';
  }

  @override
  String errorTimeout(String provider) {
    return '$provider نِشہِ آو نہٕ وَقتَس پؠٹھ جَواب۔ بیٚیہِ کوٗشِش کٔرِو۔';
  }

  @override
  String get errorNoSpeech =>
      'فون تھٲوِو نَزدیٖکھ تہٕ بیٚیہِ کوٗشِش کٔرِو، یا پَنُن کھیٚن لیکھِو۔';

  @override
  String errorBadResponse(String provider) {
    return '$provider نِشہِ آو تیُتھ جَواب یُس ایپ ہیٚکِ نہٕ اِستِعمال کٔرِتھ۔ بیٚیہِ کوٗشِش کٔرِو۔';
  }

  @override
  String errorServer(String provider) {
    return '$provider کُن چھُ وُنۍ کیٚنٛہہ مَسلہٕ۔ پَتہٕ کٔرِو بیٚیہِ کوٗشِش۔';
  }

  @override
  String get errorNotFood =>
      'AI چھُ نہٕ یہِ کھیٚن چیٖز زانان۔ پانہٕ شٲمِل کٔرِو۔';

  @override
  String get errorCancelled => 'بَنٛد گۄو۔';

  @override
  String get backupTitle => 'بیک اَپ';

  @override
  String get backupIntro =>
      'اَکھ فایِل، محفوٗظ تھاونہٕ یا نَوِس فونَس پؠٹھ نِنہٕ خٲطرٕ۔';

  @override
  String get passphrase => 'خُفیہ جُملہٕ';

  @override
  String get passphraseAgain => 'سُے بیٚیہِ اَکہِ لَٹہِ';

  @override
  String passphraseShort(int count) {
    return 'کَم اَز کَم $count حَرٕف لیکھِو۔';
  }

  @override
  String get passphraseMismatch => 'دۄشوَے خُفیہ جُملہٕ چھِ اَلَگ اَلَگ۔';

  @override
  String get passphraseNeeded => 'بیک اَپُک خُفیہ جُملہٕ لیکھِو۔';

  @override
  String get passphraseWarning =>
      'روومُت خُفیہ جُملہٕ ہیٚکِ نہٕ کانٛہہ واپَس أنِتھ۔ یہِ تھٲوِو کُنہِ محفوٗظ جایہِ لیٖکھِتھ۔';

  @override
  String get showPassphrase => 'خُفیہ جُملہٕ ہٲوِو';

  @override
  String get hidePassphrase => 'خُفیہ جُملہٕ کھٔٹِو';

  @override
  String get createBackup => 'فایِل محفوٗظ کٔرِو';

  @override
  String get restoreBackup => 'واپَس أنِو';

  @override
  String get backupNotABackup =>
      'یہِ چھُ نہٕ CaloLens بیک اَپ۔ بیٛاکھ فایِل ژارِو۔';

  @override
  String get backupTooNew =>
      'یہِ بیک اَپ چھُ نَوِ وَرجَنُک۔ گۄڈٕ کٔرِو CaloLens اَپڈیٹ۔';

  @override
  String get backupWrongPassphrase =>
      'خُفیہ جُملہٕ چھُ غَلَط، یا فایِل چھےٚ بَدلاونہٕ آمٕژ۔';

  @override
  String get backupDamaged =>
      'بیک اَپ چھُ خَراب گۆمُت۔ کیٚنٛہہ تہِ آو نہٕ بَدلاونہٕ۔';

  @override
  String get summaries => 'خُلاصہٕ';

  @override
  String get aiSummaries => 'AI خُلاصہٕ';

  @override
  String get aiSummariesNote =>
      'تُہٕنٛدیَو تَصدیٖق شُدٕ نَمبَرَو پؠٹھہٕ تُہٕنٛزِ AI کَمپٔنی ذٔریعہٕ لیٖکھؠمٕتۍ';

  @override
  String get summaryLanguage => 'خُلاصٕچ زَبان';

  @override
  String get foodISeeMost => 'میون عام کھیٚن';

  @override
  String get southIndian => 'جَنوٗبی ہِنٛدوستٲنۍ';

  @override
  String get northIndian => 'شُمٲلی ہِنٛدوستٲنۍ';

  @override
  String get privacyAndNumbers => 'پرایویسی تہٕ نَمبَر';

  @override
  String get hideNumbers => 'نَمبَر کھٔٹِو';

  @override
  String get hideNumbersNote => 'کیلوری وُچھنہٕ وَرٲے پَنُن کھیٚن دَرٕج کٔرِو';

  @override
  String get keepPhotos => 'کھیٚنٕکۍ فوٹو تھٲوِو';

  @override
  String get keepPhotosNote =>
      'صِرف یَتھ فونَس پؠٹھ۔ تُہۍ ہیٚکِو پرٛیتھ اَکھ مِٹٲوِتھ۔';

  @override
  String get barcodeLookup => 'پیکٹ وٲلۍ کھیٚن چیٖز آن لاین ژھانٛڈِو';

  @override
  String get barcodeLookupNote =>
      'بارکوڈ نَمبَر، یا سُہ لَفٕظ یُس تُہۍ ژھانٛڈان چھِوٕ، چھُ Open Food Facts کُن گَژھان';

  @override
  String get dataTitle => 'ڈیٹا';

  @override
  String get aiActivity => 'AI کُن کیا آو سوزنہٕ';

  @override
  String get privacyIntro =>
      'یہِ فِہرِست چھےٚ تُہٕنٛدِسٕے فونَس پؠٹھ روزان۔ فوٹو تہٕ رِکارڈِنٛگ چھِ نہٕ اَتھ منٛز تھاونہٕ یِوان۔';

  @override
  String get nothingSent => 'فِہرِست چھےٚ خٲلی۔';

  @override
  String requests(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count دَرخواستہٕ',
      one: '$count دَرخواست',
    );
    return '$_temp0';
  }

  @override
  String get latestRequests => 'تازٕ دَرخواستہٕ';

  @override
  String get failed => 'ناکام';

  @override
  String get kindPhoto => 'کھیٚنُک فوٹو';

  @override
  String get kindText => 'لیٖکھؠمٕتۍ یا ؤنؠمٕتۍ لَفٕظ';

  @override
  String get kindDecide => 'کھیٚنَس مُتعلِق سَوال';

  @override
  String get kindSummary => 'خُلاصہٕ خٲطرٕ کھیٚنٕکۍ نَمبَر';

  @override
  String get kindSpeech => 'آوازٕ ہٕنٛز رِکارڈِنٛگ';

  @override
  String get kindVoice => 'پٔرِتھ بوزناونہٕ خٲطرٕ خُلاصہٕ';

  @override
  String get kindEstimate => 'کھیٚن چیٖزُک ناو';

  @override
  String get deleteHistory => 'یہِ ہِسٹری مِٹٲوِو';

  @override
  String get deleteHistoryBody =>
      'یہِ مِٹاونہٕ سۭتۍ چھُ نہٕ تِہ مِٹان یہِ کُنہِ کَمپٔنی پانَس نِش تھوومُت آسِ۔';

  @override
  String get sourcesTitle => 'ڈیٹا تہٕ لایسَنس';

  @override
  String get usdaBody =>
      'وارِیاہ بُنیٲدی کھیٚن چیٖز چھِ اَمریٖکہٕ کِس زِراعَت مَحکمَس (USDA) نِشہِ یِوان۔ یہِ ڈیٹا چھُ پَبلِک ڈومینَس منٛز (CC0)۔ USDA چھُ نہٕ یَمہِ ایپِ ہٕنٛز تٲیید کَران۔';

  @override
  String get recipesTitle => 'CaloLens ترکیٖبہٕ';

  @override
  String get recipesBody =>
      'ہِنٛدوستٲنۍ پَکوانَن ہُنٛد حِساب چھُ سانیَو پَننیَو ترکیٖبَو تہٕ USDA تہٕ برطانیہٕ کہِ ڈیٹا کیَو چیٖزَو پؠٹھہٕ کَرنہٕ یِوان۔ یِم چھِ گۄڈنِکۍ ڈرافٹ، یِم کٲنٛسہِ وُنہِ تولِتھ چھِ نہٕ وُچھؠمٕتۍ۔ تُہُنٛد رَنُن ہیٚکِ وارِیاہ اَلَگ ٲسِتھ، خاص کٔرِتھ تیٖلَس منٛز۔';

  @override
  String get offBody =>
      'پیکٹ وٲلۍ کھیٚن چیٖز چھِ Open Food Facts تہٕ تَمٕکیَو رَضاکارَو نِشہِ یِوان، Open Database License (ODbL) تَحَت۔ یِم چھِ باقی کھیٚن چیٖزَو نِشہِ اَلَگ تھاونہٕ یِوان۔';

  @override
  String get rangesTitle => 'کیلوری رینجَن مُتعلِق';

  @override
  String get rangesBody =>
      'کھیٚن وُچھنہٕ وِزِ یۄسہٕ رینج تُہۍ وُچھان چھِوٕ، سۄ چھےٚ اَکھ اَنداز، مینٛنہٕ آمٕژ غَلطی نہٕ: تَقریٖبَن 10% تولنہٕ آمٕتؠن کھیٚن چیٖزَن خٲطرٕ، 20% گَرٕکؠن پیمانَن خٲطرٕ، 25% لیکھنہٕ یا وَننہٕ آمَژَن مِقدارَن خٲطرٕ تہٕ 35% فوٹوہَن خٲطرٕ۔';

  @override
  String databaseVersion(String version) {
    return 'کھیٚن چیٖزَن ہُنٛد ڈیٹابیس $version';
  }

  @override
  String get softwareLicences => 'سافٹویر لایسَنس';

  @override
  String get legalese => 'AGPL-3.0 لایسَنسَس تَحَت مُفت سافٹویر۔';

  @override
  String get welcomeBody =>
      'ہِنٛدوستٲنۍ تہٕ باقی کھیٚنٕچہٕ کیلوری، یَتھی فونَس پؠٹھ اِنکرِپٹ۔ نہٕ کانٛہہ اَکاونٹ، نہٕ کانٛہہ CaloLens سَروَر۔';

  @override
  String get quickMatch => 'تیز پَہچان';

  @override
  String get quickMatchBody =>
      'یَتھی فونَس پؠٹھ چھِ فوٹو وُچھِتھ پَکوان تَجویٖز کَرنہٕ یِوان، AI کَمپٔنی وَرٲے تہٕ اِنٹرنیٹ وَرٲے۔ صٔحیح پَکوان تہٕ مِقدار چھِوٕ تُہۍ ژاران۔';

  @override
  String get quickMatchAskBody =>
      'فایِل چھےٚ Hugging Face پؠٹھہٕ یِوان تہٕ تُہٕنٛدِس فونَس پؠٹھ چھےٚ تیٖژٕے جاے نِوان۔ اَگَر تُہُنٛد ڈیٹا کَم چھُ، Wi-Fi وَرتٲوِو۔';

  @override
  String get quickMatchFailed =>
      'ڈاونلوڈ رُکیوو۔ پَنُن اِنٹرنیٹ وُچھِو، تہٕ یَتہِ رُکیوو تَتہِ پؠٹھہٕ جٲری تھٲوِو۔';

  @override
  String quickMatchRemove(int mb) {
    return 'ہَٹٲوِو (⁦$mb MB⁩)';
  }

  @override
  String get quickMatchUse => 'یَتھ فونَس پؠٹھ تَجویٖز کٔرِو';

  @override
  String get quickMatchPick => 'یِمَو منٛزٕ کُس چھُ؟';

  @override
  String get quickMatchBroken =>
      'یَتھ فونَس پؠٹھ گٔیہِ نہٕ تیز پَہچان کامیاب۔ اَمہِ بَدلہٕ کھیٚن چیٖز ژھانٛڈِو۔';

  @override
  String get textSource =>
      'غِذٲیی ٹیبَل چھِ PaddlePaddle ہٕنٛدِ PP-OCRv6 سۭتۍ پَرنہٕ یِوان، Apache 2.0 لایسَنسَس تَحَت۔ CaloLens ذٔریعہٕ چھُ یہِ فونَن خٲطرٕ بَدلاونہٕ آمُت۔';

  @override
  String get quickMatchSource =>
      'فوٹو تَجویٖزَن خٲطرٕ چھُ Google سُنٛد SigLIP 2 اِستِعمال یِوان کَرنہٕ، یُس litert-community ذٔریعہٕ فونَن خٲطرٕ بَدلاونہٕ آمُت چھُ، Apache 2.0 لایسَنسَس تَحَت۔';

  @override
  String downloaded(int percent, int mb) {
    return '⁦$mb MB⁩ منٛزٕ $percent%';
  }

  @override
  String get startFailedTitle => 'تُہٕنٛز ڈایری ہیٚچ نہٕ کھُلِتھ';

  @override
  String get startFailed =>
      'ایپِ ہُنٛد ڈیٹا کھولنہٕ وِزِ گٔیہِ کیٚنٛہہ غَلطی۔ تُہٕنٛز ڈایری آیہِ نہٕ بَدلاونہٕ۔';

  @override
  String get startKeyLost =>
      'یۄسہٕ کُنٛز تُہٕنٛز ڈایری کھولان چھےٚ، سۄ چھےٚ نہٕ مِلان یا چھےٚ نہٕ لَگان۔ فون ریسٹارٹ کَرنہٕ سۭتۍ چھُ کُنہِ وِزِ فٲیدٕ گَژھان۔ تُہٕنٛز ڈایری فایِل آیہِ نہٕ بَدلاونہٕ۔';

  @override
  String get startOver => 'نٔو ڈایری شُروٗع کٔرِو';

  @override
  String get startOverTitle => 'نٔو ڈایری شُروٗع کٔرِو؟';

  @override
  String get startOverBody =>
      'پرٛٲنۍ ڈایری چھےٚ اَکہِ طَرفہٕ تھاونہٕ یِوان، مِٹاونہٕ نہٕ، مگر ایپ ہیٚکِ نہٕ یہِ وۄنۍ پٔرِتھ۔ اَگَر تۄہہِ نِش بیک اَپ فایِل چھےٚ، تُہۍ ہیٚکِو سۄ نَوِ ڈایری منٛز واپَس أنِتھ۔';

  @override
  String get addAgain => 'بیٚیہِ شٲمِل کٔرِو';

  @override
  String addedMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count کھیٚن چیٖز آیہِ شٲمِل کَرنہٕ',
      one: '$count کھیٚن چیٖز آو شٲمِل کَرنہٕ',
    );
    return '$_temp0';
  }

  @override
  String addTo(String slot) {
    return 'شٲمِل کٔرِو: $slot';
  }

  @override
  String chosen(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count کھیٚن چیٖز',
      one: '$count کھیٚن چیٖز',
    );
    return '$_temp0';
  }

  @override
  String lessOf(String food) {
    return '$food کَم کٔرِو';
  }

  @override
  String moreOf(String food) {
    return '$food زیادٕ کٔرِو';
  }

  @override
  String quickAdd(String food) {
    return '$food شٲمِل کٔرِو';
  }

  @override
  String quickRemove(String food) {
    return '$food کٔڈِو';
  }

  @override
  String get chooseDay => 'دۄہ ژارِو';

  @override
  String dayLogged(String day) {
    return '$day، کیٚنٛہہ چھُ دَرٕج';
  }

  @override
  String get setGoalNote => 'وُچھِو پرٛیتھ دۄہ ہَدَفَس مُقابلہٕ کیُتھ چھُ';

  @override
  String get tryExample => 'یِمَو منٛزٕ اَکھ وَرتٲوِو';

  @override
  String get example1 => '2 اِڈلی تہٕ سامبَر';

  @override
  String get example2 => 'دال تہٕ 2 چَپاتی';

  @override
  String get example3 => '1 پلیٹ چِکَن بِریٲنی';

  @override
  String get log => 'دَرٕج کٔرِو';

  @override
  String ofGrams(String grams) {
    return '⁦$grams g⁩ منٛزٕ';
  }

  @override
  String get eatenToday => 'kcal اَز کھیٚمَژٕ';

  @override
  String get eatenThen => 'kcal کھیٚمَژٕ';

  @override
  String kcalLeft(String kcal) {
    return '⁦$kcal kcal⁩ باقی';
  }

  @override
  String kcalOver(String kcal) {
    return '⁦$kcal kcal⁩ زیادٕ';
  }

  @override
  String goalOf(String kcal) {
    return 'ہَدَف $kcal';
  }

  @override
  String get offlineChoice => 'صِرف یہِ فون';

  @override
  String get offlineChoiceNote =>
      'کیٚنٛہہ تہِ چھُ نہٕ سوزنہٕ یِوان۔ لیکھِو، ژھانٛڈِو یا سکین کٔرِو';

  @override
  String get aiOff => 'AI چھُ بَنٛد';

  @override
  String nowInUse(String provider) {
    return '$provider چھُ اِستِعمالَس منٛز';
  }

  @override
  String whatItGets(String provider) {
    return '$provider کُن کیا گَژھِ';
  }

  @override
  String get whatServerGets => 'تُہٕنٛدِس سَروَرَس کُن کیا گَژھِ';

  @override
  String get yourKey => 'تُہٕنٛز کُنٛز';

  @override
  String get yourServer => 'تُہُنٛد سَروَر';

  @override
  String get paste => 'پیسٹ کٔرِو';

  @override
  String get nothingToPaste =>
      'پیسٹ کَرنہٕ خٲطرٕ چھُ نہٕ کیٚنٛہہ۔ گۄڈٕ کٔرِو پَنٕنۍ کُنٛز کاپی۔';

  @override
  String get showKey => 'کُنٛز ہٲوِو';

  @override
  String get hideKey => 'کُنٛز کھٔٹِو';

  @override
  String get modelName => 'ماڈَلُک ناو';

  @override
  String get modelNameHelp =>
      'پَنٕنہِ سَروَرٕچہِ فِہرِستہِ منٛزٕ ژارنہٕ خٲطرٕ تھٲوِو یہِ خٲلی';

  @override
  String get checkAndSave => 'چیک کٔرِتھ محفوٗظ کٔرِو';

  @override
  String get tickBoth => 'برٛونٛہہ پَکنہٕ خٲطرٕ کٔرِو دۄشوَے خانہٕ ٹِک';

  @override
  String get startDiary => 'میٲنۍ ڈایری شُروٗع کٔرِو';

  @override
  String get quickMatchOffer => 'فوٹو پؠٹھہٕ پَکوان، اِنٹرنیٹ وَرٲے';

  @override
  String get quickMatchOn => 'تَیار، اِنٹرنیٹ وَرٲے چھےٚ چَلان';

  @override
  String get quickMatchStopped => 'مُکَمَل نہٕ';

  @override
  String downloadSize(int mb) {
    return '⁦$mb MB⁩ ڈاونلوڈ کٔرِو';
  }

  @override
  String get continueDownload => 'ڈاونلوڈ جٲری تھٲوِو';

  @override
  String get quickMatchRemoveTitle => 'تیز پَہچان ہَٹٲوِو؟';

  @override
  String quickMatchRemoveBody(int mb) {
    return 'بیٚیہِ اِستِعمال کَرنہٕ خٲطرٕ پیٚیہِ ⁦$mb MB⁩ بیٚیہِ ڈاونلوڈ کَرٕنۍ۔';
  }

  @override
  String get whatDidYouEat => 'تۄہہِ کیا کھیۆوٕ؟';

  @override
  String get typeHint => 'یا لیکھِو، مَثلَن 3 ڈوسا تہٕ چَٹنی';

  @override
  String get speakReady => 'دَبٲوِتھ کَتھ کٔرِو';

  @override
  String get speakReadyNote => 'پَنٕنہِ زَبانِ منٛز وَنِو تۄہہِ کیا کھیۆوٕ';

  @override
  String secondsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count سیکَنڈ باقی',
      one: '$count سیکَنڈ باقی',
    );
    return '$_temp0';
  }

  @override
  String get writingDown => 'لیکھنہٕ چھُ یِوان';

  @override
  String get speakInstead => 'اَمہِ بَدلہٕ وَنِو';

  @override
  String get speakSetUp => 'پَنُن کھیٚن وَنِو';

  @override
  String get speakAgain => 'بیٚیہِ وَنِو';

  @override
  String get noMicrophone => 'مایکروفون چھُ بَنٛد';

  @override
  String get photoTipTitle => 'پوٗرٕ پلیٹ فوٹوہَس منٛز أنِو';

  @override
  String get photoLoading => 'تَیار چھُ یِوان کَرنہٕ';

  @override
  String get otherPhoto => 'بیٛاکھ فوٹو ژارِو';

  @override
  String get newPhoto => 'نۆو فوٹو تُلِو';

  @override
  String get photoReaders => 'تُہُنٛد فوٹو کُس وُچھِ؟';

  @override
  String get photoAi => 'AI کَمپٔنی';

  @override
  String get photoAiNote =>
      'پرٛیتھ کھیٚن چیٖز تہٕ اَمٕچ مِقدار چھِ ژھانٛڈنہٕ یِوان۔ تُہٕنٛز پَنٕنۍ کُنٛز چھےٚ ضَروٗری۔';

  @override
  String get searchTheFood => 'کھیٚن چیٖز ژھانٛڈِو';

  @override
  String get noneOfThese => 'یِمَو منٛزٕ کانٛہہ نہٕ؟ ژھانٛڈِو';

  @override
  String get noFoodTitle => 'کانٛہہ کھیٚن چیٖز میوٗل نہٕ';

  @override
  String get cameraClosed => 'کیمرٕ ہیۆک نہٕ کھُلِتھ';

  @override
  String get lookingUp => 'ژھانٛڈنہٕ چھُ یِوان';

  @override
  String get chooseAmount => 'مِقدار ژارِو';

  @override
  String get cameraStarting => 'کیمرٕ چھُ شُروٗع گَژھان';

  @override
  String get scannerDenied =>
      'CaloLens ایپِ چھےٚ نہٕ کیمرٕ اِستِعمال کَرنٕچ اِجازَت۔ پَنٕنہِ فونٕچَن سیٹنگَن منٛز اِجازَت دِیِو، یا نَمبَر لیکھِو۔';

  @override
  String get scannerFailed => 'بیٚیہِ کوٗشِش کٔرِو، یا نَمبَر لیکھِو۔';

  @override
  String get lightOn => 'لایٹ آن کٔرِو';

  @override
  String get lightOff => 'لایٹ بَنٛد کٔرِو';

  @override
  String get barcodeDigits => '8 پؠٹھہٕ 14 تام ہِنٛدسہٕ';

  @override
  String get barcodeOffTitle => 'آن لاین تَلاش چھےٚ بَنٛد';

  @override
  String get barcodeTurnOn => 'آن کٔرِتھ ژھانٛڈِو';

  @override
  String get failedKey => 'کُنٛز چھےٚ نہٕ کٲم کَران';

  @override
  String get failedCredit => 'کریڈِٹ چھُ خَتٕم';

  @override
  String get failedBusy => 'حَدٕ کھۄتہٕ زیادٕ دَرخواستہٕ';

  @override
  String get failedModel => 'نامَعلوٗم ماڈَل';

  @override
  String get failedNetwork => 'اِنٹرنیٹ چھُ نہٕ';

  @override
  String get failedSlow => 'اَتھ لۆگ سؠٹھاہ وَقت';

  @override
  String get failedSpeech => 'کانٛہہ لَفٕظ آو نہٕ بوزنہٕ';

  @override
  String get failedOther => 'یہِ گۄو نہٕ کامیاب';

  @override
  String quickMatchNote(int mb) {
    return 'یَتھی فونَس پؠٹھ چھِ پَکوان تَجویٖز کَرنہٕ یِوان، AI یا اِنٹرنیٹ وَرٲے۔ ⁦$mb MB⁩۔';
  }

  @override
  String get quickMatchLooking => 'یَتھی فونَس پؠٹھ چھُ وُچھنہٕ یِوان';

  @override
  String get kcalInMeal => 'kcal یَتھ کھیٚنَس منٛز';

  @override
  String foodsInMeal(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'کھیٚن چیٖز یَتھ کھیٚنَس منٛز',
      one: 'کھیٚن چیٖز یَتھ کھیٚنَس منٛز',
    );
    return '$_temp0';
  }

  @override
  String get foods => 'کھیٚن چیٖز';

  @override
  String get mealNotSaved => 'کھیٚن گۄو نہٕ محفوٗظ';

  @override
  String get changesNotSaved => 'تَبدیٖلی گٔیہِ نہٕ محفوٗظ';

  @override
  String get saveFailed => 'کھیٚن گۄو نہٕ محفوٗظ۔ بیٚیہِ کوٗشِش کٔرِو۔';

  @override
  String fatNote(String level) {
    return 'تیٖل یا گیَو: $level';
  }

  @override
  String ourGuess(String amount) {
    return 'سون اَندازہٕ: $amount';
  }

  @override
  String get otherAmount => 'بیٚیہِ کیٚنٛہہ';

  @override
  String get noFoodsLeft =>
      'یہِ کھیٚن چھُ خٲلی۔ محفوٗظ کَرنہٕ خٲطرٕ کٔرِو کھیٚن چیٖز شٲمِل۔';

  @override
  String get searchFood => 'یہِ ژھانٛڈِو';

  @override
  String kcalFrom(String foods) {
    return 'kcal، $foods منٛزٕ';
  }

  @override
  String leftToday(String kcal) {
    return 'اَز ⁦$kcal kcal⁩ باقی';
  }

  @override
  String noSummary(String reason) {
    return 'اَمہِ لَٹہِ چھُ نہٕ خُلاصہٕ۔ $reason';
  }

  @override
  String get stopReading => 'پَرُن بَنٛد کٔرِو';

  @override
  String get kcalUnit => 'kcal';

  @override
  String get searchAnyLanguage => 'کانٛہہ تہِ کھیٚن چیٖز، کانٛہہ تہِ زَبان';

  @override
  String get searchAnyLanguageBody =>
      'تَلاش چھےٚ اِنٹرنیٹ وَرٲے تہِ چَلان۔ یِمَو منٛزٕ اَکھ وَرتٲوِو:';

  @override
  String get tryEnglish => 'idli';

  @override
  String get tryMalayalam => 'ചോറ്';

  @override
  String get tryHindi => 'दाल';

  @override
  String get noResultsBody =>
      'کَم حَرٕف لیکھِو یا بیٚیہِ کُنہِ طَریٖقہٕ لیکھِو۔ یا کٔرِو یہِ اَکہِ لَٹہِ شٲمِل، تہٕ بیٚیہِ لَٹہِ میلہِ یہِ ییٚتی۔';

  @override
  String get dishesNote =>
      'پَکوان چھِ سانیَو پَننیَو ترکیٖبَو پؠٹھہٕ، یِم وُنہِ ڈرافٹ چھِ۔ بُنیٲدی کھیٚن چیٖز چھِ USDA تہٕ برطانیہٕ پؠٹھہٕ۔';

  @override
  String get tagYours => 'تُہُنٛد';

  @override
  String editNamed(String food) {
    return '$food بَدلٲوِو';
  }

  @override
  String get chosenFoods => 'ژٲرؠمٕتۍ کھیٚن چیٖز';

  @override
  String get showChosen => 'ژٲرؠمٕتۍ کھیٚن چیٖز ہٲوِو';

  @override
  String takenOut(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count کھیٚن چیٖز آیہِ کَڈنہٕ',
      one: '$count کھیٚن چیٖز آو کَڈنہٕ',
    );
    return '$_temp0';
  }

  @override
  String get newFood => 'نۆو کھیٚن چیٖز';

  @override
  String get saveFood => 'کھیٚن چیٖز محفوٗظ کٔرِو';

  @override
  String get foodDeleted =>
      'کھیٚن چیٖز آو مِٹاونہٕ۔ دَرٕج کٔرؠمٕتۍ کھیٚن چھِ روزان۔';

  @override
  String get nameNeeded => 'کھیٚن چیٖزَس ناو دِیِو۔';

  @override
  String get kcalNeeded => 'kcal لیکھِو۔';

  @override
  String get energyIn => 'یَتھ منٛز توانٲیی';

  @override
  String get hundredGrams => '⁦100 g⁩';

  @override
  String oneOf(String unit) {
    return '1 $unit';
  }

  @override
  String oneWeighs(String unit) {
    return '1 $unit، وَزَن';
  }

  @override
  String get usualWeight =>
      'یہِ چھُ عام وَزَن۔ اَگَر تُہُنٛد اَلَگ چھُ، بَدلٲوِو یہِ۔';

  @override
  String get energyWorkedOut => 'پروٹیٖن، کاربز تہٕ چَربی پؠٹھہٕ حِساب کٔرمٕژ';

  @override
  String kcalTooHigh(String grams, String max) {
    return '⁦$grams g⁩ کھیٚن چیٖزَس منٛز چھِ زیادٕ کھۄتہٕ زیادٕ ⁦$max kcal⁩ آسان۔';
  }

  @override
  String isForOne(String unit) {
    return 'یہِ چھُ 1 $unit خٲطرٕ';
  }

  @override
  String get macros => 'پروٹیٖن، کاربز تہٕ چَربی';

  @override
  String get optional => 'ضَروٗری نہٕ';

  @override
  String macrosAddUp(String kcal, String typed) {
    return 'یِمَن ہُنٛد جَمع چھُ تَقریٖبَن ⁦$kcal kcal⁩، $typed نہٕ۔';
  }

  @override
  String useKcal(String kcal) {
    return '⁦$kcal kcal⁩ وَرتٲوِو';
  }

  @override
  String get brandAndMeasure => 'برٛینٛڈ تہٕ پیمانہٕ';

  @override
  String get brand => 'برٛینٛڈ';

  @override
  String get trendsAverage => 'kcal دۄہَس، اوسَطَن';

  @override
  String get trendsTodayOnly => 'kcal اَز وُنۍ تام';

  @override
  String trendsOneDay(String day) {
    return 'kcal، $day';
  }

  @override
  String nearGoal(String goal) {
    return 'تُہٕنٛدِس ہَدَفَس ($goal) نَزدیٖکھ۔';
  }

  @override
  String underGoal(String kcal, String goal) {
    return 'تُہٕنٛدِ ہَدَفٕ ($goal) کھۄتہٕ ⁦$kcal kcal⁩ کَم۔';
  }

  @override
  String overGoal(String kcal, String goal) {
    return 'تُہٕنٛدِ ہَدَفٕ ($goal) کھۄتہٕ ⁦$kcal kcal⁩ زیادٕ۔';
  }

  @override
  String betweenDays(String low, String high) {
    return 'دۄہٕ حِسابہٕ $low پؠٹھہٕ ⁦$high kcal⁩ تام۔';
  }

  @override
  String get averageSoon =>
      'تُہُنٛد اوسَط چھُ گۄڈنِکہِ پوٗرٕ دۄہہٕ پَتہٕ بوزنہٕ یِوان۔';

  @override
  String fromFullDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count پوٗرٕ دۄہَو پؠٹھہٕ۔',
      one: '$count پوٗرٕ دۄہہٕ پؠٹھہٕ۔',
    );
    return '$_temp0';
  }

  @override
  String get todayLater => 'اَزیُک دۄہ یِیہِ خَتٕم گَژھنہٕ پَتہٕ گَنٛزراونہٕ۔';

  @override
  String factsSoon(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'خاص کَتھہٕ وُچھنہٕ خٲطرٕ کٔرِو بیٚیہِ $count دۄہ دَرٕج۔',
      one: 'خاص کَتھہٕ وُچھنہٕ خٲطرٕ کٔرِو بیٚیہِ $count دۄہ دَرٕج۔',
    );
    return '$_temp0';
  }

  @override
  String factTarget(int hit, int days) {
    return '$days دۄہَو منٛزٕ $hit دۄہ ہَدَفَس پؠٹھ';
  }

  @override
  String factTargetNote(String goal) {
    return 'ہَدَف $goal، 10% فَرقَس تام';
  }

  @override
  String factMore(String kcal) {
    return 'دۄہَس ⁦$kcal kcal⁩ زیادٕ';
  }

  @override
  String factLess(String kcal) {
    return 'دۄہَس ⁦$kcal kcal⁩ کَم';
  }

  @override
  String factThanBefore(int count) {
    return 'تَمہِ برٛونٛہہ $count دۄہَو کھۄتہٕ';
  }

  @override
  String get factSame => 'تَقریٖبَن ہِشی توانٲیی';

  @override
  String factAsBefore(int count) {
    return 'تَمہِ برٛونٛہہ $count دۄہَن ہِش';
  }

  @override
  String factWeekendMore(String kcal) {
    return 'وِیکینڈَس پؠٹھ ⁦$kcal kcal⁩ زیادٕ';
  }

  @override
  String factWeekendLess(String kcal) {
    return 'وِیکینڈَس پؠٹھ ⁦$kcal kcal⁩ کَم';
  }

  @override
  String get factWeekendNote => 'ہَفتہٕ کیَو باقی دۄہَو کھۄتہٕ';

  @override
  String factHighest(String day) {
    return 'ساروِے کھۄتہٕ زیادٕ: $day';
  }

  @override
  String get factHighestToday => 'ساروِے کھۄتہٕ زیادٕ اَز';

  @override
  String factProtein(String grams) {
    return 'دۄہَس ⁦$grams g⁩ پروٹیٖن';
  }

  @override
  String factProteinShort(String grams) {
    return '⁦$grams g⁩ کَم';
  }

  @override
  String get factProteinNear => 'تُہٕنٛدِس ہَدَفَس نَزدیٖکھ';

  @override
  String get factProteinReached => 'ہَدَف گۄو پوٗرٕ';

  @override
  String get touchBar => 'دۄہ وُچھنہٕ خٲطرٕ کُنہِ بارَس اَتھہٕ لٲگِو';

  @override
  String get notLogged => 'دَرٕج نہٕ';

  @override
  String get todaySoFar => 'اَز وُنۍ تام';

  @override
  String get goalWord => 'ہَدَف';

  @override
  String get averageWord => 'اوسَط';

  @override
  String openDay(String day) {
    return '$day کھولِو';
  }

  @override
  String barsWords(int days, String said, int empty) {
    String _temp0 = intl.Intl.pluralLogic(
      empty,
      locale: localeName,
      other: '$empty دۄہَن چھُ نہٕ کیٚنٛہہ دَرٕج۔',
      one: '$empty دۄہَس چھُ نہٕ کیٚنٛہہ دَرٕج۔',
      zero: 'پرٛیتھ دۄہَس چھُ کیٚنٛہہ دَرٕج۔',
    );
    return '$days دۄہَن ہُنٛد بار چارٹ۔ $said۔ $_temp0';
  }

  @override
  String get averageDay => 'اَکھ اوسَط دۄہ';

  @override
  String get macroShare =>
      'پرٛیتھ کارڈ چھُ تیوٗت بَران یوٗت تُہٕنٛزِ توانٲیی منٛز تَمیُک حِصہٕ چھُ۔';

  @override
  String daysWithMeals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'دۄہ، یِمَن کھیٚن دَرٕج چھُ',
      one: 'دۄہ، یَتھ کھیٚن دَرٕج چھُ',
    );
    return '$_temp0';
  }

  @override
  String ofLastDays(int count) {
    return 'پٔتمیَو $count دۄہَو منٛزٕ۔';
  }

  @override
  String factInARow(int count) {
    return 'لَگاتار $count دۄہ دَرٕج';
  }

  @override
  String get upToToday => 'اَز تام';

  @override
  String get upToYesterday => 'راتھ تام';

  @override
  String factMost(String meal) {
    return 'ساروِے کھۄتہٕ زیادٕ لَٹہِ دَرٕج: $meal';
  }

  @override
  String onDays(int count) {
    return '$count دۄہَن';
  }

  @override
  String mealCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count کھیٚن',
      one: '$count کھیٚن',
    );
    return '$_temp0';
  }

  @override
  String get trendsEmptyTitle => 'پَنُن ہَفتہٕ وُچھِو';

  @override
  String get lookBack => 'بیٚیہِ پَتھ کُن وُچھِو، یا کھیٚن دَرٕج کٔرِو۔';

  @override
  String get highestWord => 'زیادٕ کھۄتہٕ زیادٕ';

  @override
  String get logMeal => 'کھیٚن دَرٕج کٔرِو';

  @override
  String nothingInDays(int count) {
    return 'پٔتمؠن $count دۄہَن منٛز کیٚنٛہہ نہٕ';
  }

  @override
  String showDays(int count) {
    return '$count دۄہ ہٲوِو';
  }

  @override
  String get trendsFailed =>
      'تُہٕنٛدۍ دۄہ گٔیہِ نہٕ لوڈ۔ تُہٕنٛز ڈایری آیہِ نہٕ بَدلاونہٕ۔';

  @override
  String get weightFailed => 'تُہُنٛد وَزَن گۄو نہٕ لوڈ۔';

  @override
  String get weightFirst => 'پَنُن وَزَن شٲمِل کٔرِو';

  @override
  String get weightFirstNote => 'وُچھِو وَقتہٕ سۭتۍ کِتھہٕ پٲٹھۍ چھُ بَدلان';

  @override
  String weightLess(String weight, String day) {
    return '$day کھۄتہٕ $weight کَم';
  }

  @override
  String weightMore(String weight, String day) {
    return '$day کھۄتہٕ $weight زیادٕ';
  }

  @override
  String weightSame(String day) {
    return 'تَقریٖبَن تیوٗتُے یوٗت $day اوس';
  }

  @override
  String get weightNow => 'اَزیُک وَزَن';

  @override
  String get weightChangeToday => 'اَزیُک وَزَن بَدلٲوِو';

  @override
  String get weightSaved => 'وَزَن گۄو محفوٗظ';

  @override
  String get weightDeleted => 'وَزَن آو مِٹاونہٕ';

  @override
  String weightDelete(String day) {
    return 'وَزَن مِٹٲوِو: $day';
  }

  @override
  String weightWords(int count, String low, String high) {
    return 'تُہٕنٛدِ وَزنُک لاین چارٹ۔ $count اَنٛدراج، $low پؠٹھہٕ $high تام۔';
  }

  @override
  String get goalNotSet => 'وُنہِ چھُ نہٕ تھوومُت';

  @override
  String get goalIs => 'میون دۄہُک ہَدَف، kcal منٛز';

  @override
  String get goalExample => 'اَکھ مِثال، دۄہٕچ kcal';

  @override
  String get goalExampleNote =>
      'بۄنہٕ کَنہِ لیکھِو پَنٕنۍ وٲنٛس، قَد تہٕ وَزَن۔';

  @override
  String get goalExampleOwn => 'سُہ نَمبَر لیکھِو یُس تۄہہِ گَژھِ۔';

  @override
  String get goalOwnNote => 'یہِ نَمبَر چھُوٕ تۄہہِ پانہٕ ژورمُت۔';

  @override
  String get goalSplit =>
      'اَکھ مُتَوازِن دۄہ: 20% توانٲیی پروٹیٖن پؠٹھہٕ، 50% کاربز پؠٹھہٕ، 30% چَربی پؠٹھہٕ۔';

  @override
  String get forAdults => 'کیلکولیٹَر چھُ بالِغَن خٲطرٕ';

  @override
  String get aboutMe => 'مےٚ مُتعلِق';

  @override
  String get unitYears => 'ؤری';

  @override
  String get unitKcal => 'kcal دۄہَس';

  @override
  String unitHeight(String feet, String inches) {
    return 'cm (⁦$feet ft $inches in⁩)';
  }

  @override
  String get typeYours => 'ییٚتہِ لیکھِو پَنُن۔';

  @override
  String typeBetween(String min, String max) {
    return '$min پؠٹھہٕ $max تام کانٛہہ نَمبَر لیکھِو۔';
  }

  @override
  String get aimLose => 'کَم کَرُن';

  @override
  String get aimKeep => 'یوٗتُے تھاوُن';

  @override
  String get aimGain => 'ہُراوُن';

  @override
  String goalSaved(String kcal) {
    return 'تُہُنٛد ہَدَف چھُ دۄہَس ⁦$kcal kcal⁩';
  }

  @override
  String get removeGoal => 'ہَدَف ہَٹٲوِو';

  @override
  String get goalRemoved => 'ہَدَف آو ہَٹاونہٕ';

  @override
  String get backupNote =>
      'پَنٕنۍ ڈایری فایِلہِ منٛز محفوٗظ کٔرِو، یا واپَس أنِو';

  @override
  String get backupSave => 'محفوٗظ کٔرِو';

  @override
  String get backupRestore => 'واپَس أنِو';

  @override
  String get backupHolds => 'فایِلہِ منٛز';

  @override
  String get backupHoldsList => 'ڈایری تہٕ کھیٚن چیٖز\nہَدَف تہٕ وَزَن\nسیٹنگز';

  @override
  String get backupLeavesOut => 'شٲمِل نہٕ';

  @override
  String get backupLeavesOutList => 'API کُنٛزٕ\nAI ہِسٹری';

  @override
  String get restoreIntro =>
      'تُہٕنٛزِ ڈایری منٛز چھُ بیک اَپ شٲمِل گَژھان۔ کیٚنٛہہ تہِ چھُ نہٕ مِٹاونہٕ یِوان۔';

  @override
  String get restoreAdds => 'شٲمِل گَژھَن';

  @override
  String get restoreAddsList => 'کھیٚن تہٕ کھیٚن چیٖز\nہَدَف تہٕ وَزَن';

  @override
  String get restoreKeeps => 'تِتھے روزَن';

  @override
  String get restoreKeepsList =>
      'تُہٕنٛدۍ نٔوۍ کھیٚن\nتُہٕنٛزٕ API کُنٛزٕ\nتُہٕنٛدۍ فوٹو';

  @override
  String get chooseBackup => 'فایِل ژارِو';

  @override
  String get chooseOtherBackup => 'بیٛاکھ فایِل ژارنہٕ خٲطرٕ دَبٲوِو';

  @override
  String get passphraseRepeat =>
      'یہِ لیکھِو دۄیِمہِ لَٹہِ، یا وُچھنہٕ خٲطرٕ دَبٲوِو أچھ۔';

  @override
  String passphraseHint(int count) {
    return '$count حَرٕف یا زیادٕ۔ لۆکُٹ جُملہٕ چھُ جان۔';
  }

  @override
  String passphraseLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'بیٚیہِ $count حَرٕف',
      one: 'بیٚیہِ $count حَرٕف',
    );
    return '$_temp0';
  }

  @override
  String get passphraseGood => 'کٲفی زیوٗٹھ۔ یوٗت زیوٗٹھ، تیوٗت محفوٗظ۔';

  @override
  String get backupLocking => 'لاک چھُ یِوان کَرنہٕ';

  @override
  String get backupOpening => 'کھولنہٕ چھُ یِوان';

  @override
  String get backupIs => 'تُہُنٛد بیک اَپ چھُ';

  @override
  String get backupSavedWord => 'محفوٗظ';

  @override
  String backupSavedNote(String file) {
    return '$file\nفایِل تہٕ اَمیُک خُفیہ جُملہٕ تھٲوِو دۄن محفوٗظ جایَن۔';
  }

  @override
  String mealsRestored(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'کھیٚن آیہِ واپَس أننہٕ',
      one: 'کھیٚن آو واپَس أننہٕ',
    );
    return '$_temp0';
  }

  @override
  String get backupNothingNew =>
      'یَتھ بیک اَپَس منٛز یِم کھیٚن تہٕ کھیٚن چیٖز چھِ، تِم سٲری ٲسۍ گۄڈَے تُہٕنٛزِ ڈایری منٛز۔';

  @override
  String backupUpToDate(int foods) {
    String _temp0 = intl.Intl.pluralLogic(
      foods,
      locale: localeName,
      other: '، تُہٕنٛدۍ $foods پَنٕنۍ کھیٚن چیٖز تہِ چھِ اَتھ منٛز',
      one: '، تُہُنٛد $foods پَنُن کھیٚن چیٖز تہِ چھُ اَتھ منٛز',
      zero: '',
    );
    return 'تُہٕنٛز ڈایری چھےٚ تازٕ$_temp0۔';
  }

  @override
  String get aiSummariesOffline =>
      'شُروٗع گَژھِ، ییٚلہِ تُہۍ ژارِو زِ یِم کُس لیکھِ';

  @override
  String get foodISeeMostNote => 'ژھانٛڈنہٕ وِزِ چھِ یِم پَکوان گۄڈٕ یِوان۔';

  @override
  String get aiActivityNote =>
      'پرٛیتھ دَرخواست، تہٕ Sarvam AI خٲطرٕ خَرچُک اَندازہٕ';

  @override
  String get requestsSoFar => 'AI دَرخواستہٕ یَتھ فِہرِستہِ منٛز';

  @override
  String get costSoFar => 'یِمَن دَرخواستَن ہٕنٛدِ خَرچُک اَندازہٕ';

  @override
  String rupees(String amount) {
    return '₹$amount';
  }

  @override
  String get costNote =>
      'صِرف Sarvam، ٹیکسہٕ برٛونٛہہ، دسمبر 2026 چہِ قیٖمَت فِہرِستہِ پؠٹھہٕ۔ اَصٕل خَرچہٕ چھُ تُہُنٛد Sarvam اَکاونٹ ہاوان۔';

  @override
  String get showOlder => 'پرٛانہِ دَرخواستہٕ ہٲوِو';

  @override
  String get historyDeleted => 'ہِسٹری آیہِ مِٹاونہٕ';

  @override
  String get historyFailed => 'فِہرِست ہیٚچ نہٕ پَرنہٕ یِتھ۔';

  @override
  String get sourcesIntro =>
      'نَمبَر کَتہِ چھِ یِوان، تہٕ یِمَن پؠٹھ کوٗتاہ یَقیٖن چھُ۔';

  @override
  String get barcodeFoundNote => 'میوٗل۔ مِقدار ژارنہٕ خٲطرٕ دَبٲوِو۔';

  @override
  String goalMacros(String protein, String carbs, String fat) {
    return '⁦$protein g⁩ پروٹیٖن، ⁦$carbs g⁩ کاربز، ⁦$fat g⁩ چَربی';
  }

  @override
  String quickMatchAskTitle(int mb) {
    return '⁦$mb MB⁩ ڈاونلوڈ کٔرِو؟';
  }

  @override
  String get download => 'ڈاونلوڈ کٔرِو';

  @override
  String get openingDiary => 'تُہٕنٛز ڈایری چھےٚ کھولنہٕ یِوان';

  @override
  String get startFailedAgain =>
      'فون ریسٹارٹ کٔرِو، پَتہٕ کٔرِو بیٚیہِ کوٗشِش۔ تُہٕنٛز ڈایری فایِل آیہِ نہٕ بَدلاونہٕ۔';

  @override
  String get foodGone => 'یہِ کھیٚن چیٖز چھُ نہٕ وۄنۍ تُہٕنٛدِس فونَس پؠٹھ۔';

  @override
  String get goBack => 'واپَس گٔژھِو';

  @override
  String get checkServerAndUse => 'سَروَر چیک کٔرِتھ وَرتٲوِو';

  @override
  String get checkingServer => 'سَروَر چھُ چیک یِوان کَرنہٕ';

  @override
  String get serverKeyStored =>
      'صِرف اَگَر تُہُنٛد سَروَر کُنٛز مَنٛگِ۔ یَمہِ فونٕچ محفوٗظ سٹوریج منٛز چھےٚ تھاونہٕ یِوان۔';

  @override
  String get removeServer => 'یہِ سَروَر ہَٹٲوِو';

  @override
  String get serverRemoved => 'سَروَر آو یَمہِ فونٕ پؠٹھہٕ ہَٹاونہٕ';

  @override
  String get adultConfirmed => 'تُہٕنٛز وٲنٛس چھےٚ 18 ؤری یا زیادٕ';

  @override
  String consented(String provider) {
    return 'تۄہہِ کۆروٕ یہِ ڈیٹا $provider کُن سوزُن مَنٛظوٗر';
  }

  @override
  String get quickMatchDamaged => 'فایِل وٲژ خَراب۔ بیٚیہِ کٔرِو ڈاونلوڈ۔';

  @override
  String quickMatchFull(int mb) {
    return 'یَتھ فونَس پؠٹھ چھےٚ سؠٹھاہ کَم جاے۔ ⁦$mb MB⁩ خٲلی کٔرِو، پَتہٕ جٲری تھٲوِو۔';
  }

  @override
  String get cancelDownload => 'ڈاونلوڈ رَد کٔرِو';

  @override
  String get restoreKeepsSettings => 'تُہٕنٛزٕ سیٹنگز';

  @override
  String get goalNotSaved => 'ہَدَف گۄو نہٕ محفوٗظ';

  @override
  String goalSavedWeight(String kcal, String weight) {
    return 'تُہُنٛد ہَدَف چھُ دۄہَس ⁦$kcal kcal⁩۔ وَزَن گۄو محفوٗظ: $weight۔';
  }

  @override
  String get todayWord => 'اَز';

  @override
  String barsOnly(String day) {
    return 'صِرف $day چھُ دَرٕج';
  }

  @override
  String barsOneFull(String day) {
    return 'صِرف $day چھُ پوٗرٕ دۄہ';
  }

  @override
  String barsEnds(String high, String low) {
    return 'زیادٕ کھۄتہٕ زیادٕ $high، کَم کھۄتہٕ کَم $low';
  }

  @override
  String get barsSame => 'پرٛیتھ پوٗرٕ دۄہَس ہِشی مِقدار';

  @override
  String barsMeals(int low, int high) {
    return 'دۄہَس $low پؠٹھہٕ $high تام کھیٚن';
  }

  @override
  String barsMealsSame(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count کھیٚن',
      one: '$count کھیٚن',
    );
    return 'دۄہَس $_temp0';
  }

  @override
  String get weightAboveZero => '⁦0 g⁩ کھۄتہٕ زیادٕ وَزَن لیکھِو۔';

  @override
  String get foodNotSaved => 'کھیٚن چیٖز گۄو نہٕ محفوٗظ';

  @override
  String get searching => 'ژھانٛڈنہٕ چھُ یِوان';

  @override
  String foodsFound(int count, String query) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count کھیٚن چیٖز',
      one: '$count کھیٚن چیٖز',
    );
    return '“$query” خٲطرٕ $_temp0';
  }

  @override
  String saveMealOpen(int count) {
    return 'کھیٚن محفوٗظ کٔرِو، $count وُچھٕنۍ';
  }

  @override
  String get deleteMeal => 'کھیٚن مِٹٲوِو';

  @override
  String get savedMealEmpty =>
      'یہِ کھیٚن چھُ خٲلی۔ کھیٚن چیٖز شٲمِل کٔرِو یا یہِ مِٹٲوِو۔';

  @override
  String get whichMeal => 'یہِ کُس کھیٚن چھُ؟';

  @override
  String get micFailedTitle => 'مایکروفون گۄو نہٕ شُروٗع';

  @override
  String get micStarting => 'اَکھ مِنَٹ';

  @override
  String get micStartingNote => 'مایکروفون چھُ شُروٗع گَژھان';

  @override
  String get recordingLost =>
      'رِکارڈِنٛگ ہیٚچ نہٕ اِستِعمال یِتھ۔ بیٚیہِ کوٗشِش کٔرِو، یا پَنُن کھیٚن لیکھِو۔';

  @override
  String get speakMore => 'ؤنِتھ شٲمِل کٔرِو';

  @override
  String get openPhoneSettings => 'فونٕچہٕ سیٹنگز کھولِو';

  @override
  String get noCamera => 'کیمرٕ چھُ بَنٛد';

  @override
  String get cameraDenied =>
      'CaloLens ایپِ چھےٚ نہٕ کیمرٕ اِستِعمال کَرنٕچ اِجازَت۔ پَنٕنہِ فونٕچَن سیٹنگَن منٛز اِجازَت دِیِو، یا گیلَری منٛزٕ فوٹو ژارِو۔';

  @override
  String get galleryClosed => 'گیلَری ہیٚچ نہٕ کھُلِتھ';

  @override
  String get galleryFailed => 'بیٚیہِ کوٗشِش کٔرِو، یا فوٹو تُلِو۔';

  @override
  String get photoStays =>
      'یَتھی فونَس پؠٹھ چھُ وُچھنہٕ یِوان۔ کیٚنٛہہ تہِ چھُ نہٕ سوزنہٕ یِوان۔';

  @override
  String get appFailed => 'ایپِ منٛز گٔیہِ کیٚنٛہہ غَلطی۔ بیٚیہِ کوٗشِش کٔرِو۔';

  @override
  String photoAsk(String provider) {
    return 'اَمہِ بَدلہٕ $provider نِش پرٛژھِو';
  }

  @override
  String dayEmpty(String day) {
    return '$day، کیٚنٛہہ چھُ نہٕ دَرٕج';
  }

  @override
  String dayKcal(String day, String kcal) {
    return '$day، ⁦$kcal kcal⁩';
  }

  @override
  String dayKcalOf(String day, String kcal, String goal) {
    return '$day، $goal منٛزٕ ⁦$kcal kcal⁩';
  }

  @override
  String get whatDidYouEatYesterday => 'تۄہہِ کیا کھیۆوٕ راتھ؟';

  @override
  String whatDidYouEatOn(String day) {
    return '$day: تۄہہِ کیا کھیۆوٕ؟';
  }

  @override
  String foodChanged(String food) {
    return '$food: بَدلاونہٕ آو';
  }

  @override
  String triedTimes(int count) {
    return '$count لَٹہِ آیہِ کوٗشِش کَرنہٕ۔';
  }

  @override
  String get serverNeedsKey =>
      'تُہُنٛد سَروَر چھُ کُنٛز مَنٛگان۔ ییٚتہِ لیکھِو۔';

  @override
  String get noServerHere =>
      'یَتھ ایڈریسَس پؠٹھ چھےٚ نہٕ کانٛہہ AI سَروِس۔ اَکثَر چھُ یہِ /v1 پؠٹھ خَتٕم گَژھان۔';

  @override
  String setupNotSaved(String provider) {
    return '$provider چھُ کٲم کَران، مگر یہِ فون ہیۆک نہٕ تُہُنٛد سیٹ اَپ محفوٗظ کٔرِتھ۔ بیٚیہِ کوٗشِش کٔرِو۔';
  }

  @override
  String get aiNotOpened => 'تُہٕنٛزٕ AI سیٹنگز ہیٚچہِ نہٕ کھُلِتھ۔';

  @override
  String get keyNotRemoved => 'کُنٛز آیہِ نہٕ ہَٹاونہٕ۔';

  @override
  String get serverNotRemoved => 'سَروَر آو نہٕ ہَٹاونہٕ۔';

  @override
  String get setupNotRestored => 'واپَس آو نہٕ أننہٕ۔ بیٚیہِ کٔرِو سیٹ اَپ۔';

  @override
  String get backupSaveFailed =>
      'بیک اَپ گۄو نہٕ محفوٗظ۔ بیٚیہِ کوٗشِش کٔرِو، یا بیٛاکھ جاے ژارِو۔';

  @override
  String get backupReadFailed => 'فایِل ہیٚچ نہٕ پَرنہٕ یِتھ۔ بیٚیہِ ژارِو۔';

  @override
  String get backupRestoreFailed =>
      'بیک اَپ آو نہٕ واپَس أننہٕ۔ کیٚنٛہہ تہِ آو نہٕ بَدلاونہٕ۔ بیٚیہِ کوٗشِش کٔرِو۔';

  @override
  String get backupSaved => 'بیک اَپ گۄو محفوٗظ';

  @override
  String get backupNotSaved => 'بیک اَپ گۄو نہٕ محفوٗظ';

  @override
  String get backupRestored => 'بیک اَپ آو واپَس أننہٕ';

  @override
  String get backupNotRestored => 'بیک اَپ آو نہٕ واپَس أننہٕ';

  @override
  String get openAgain => 'کھولِو';

  @override
  String get shortcutsFailed =>
      'تُہٕنٛدۍ پَسَنٛدیٖدٕ تہٕ حالٕکۍ کھیٚن چیٖز گٔیہِ نہٕ لوڈ۔';

  @override
  String foodsNotAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count کھیٚن چیٖز آیہِ نہٕ شٲمِل کَرنہٕ',
      one: '$count کھیٚن چیٖز آو نہٕ شٲمِل کَرنہٕ',
    );
    return '$_temp0';
  }

  @override
  String get checkEstimate => 'اَندازہٕ وُچھِو';

  @override
  String withProtein(String protein) {
    return '⁦$protein g⁩ پروٹیٖن سان';
  }

  @override
  String get mealChanged => 'کھیٚن آو بَدلاونہٕ';

  @override
  String get micLeftTitle => 'رِکارڈِنٛگ گٔیہِ بَنٛد';

  @override
  String get micLeft =>
      'یہِ چھےٚ بَنٛد گَژھان ییٚلہِ تُہۍ ایپ ترٛٲوِو یا سکریٖن بَنٛد گَژھِ۔ کیٚنٛہہ تہِ آو نہٕ سوزنہٕ۔';

  @override
  String get setupLeft => 'سیٹ اَپ گۄو نہٕ محفوٗظ';

  @override
  String get photosTitle => 'کھیٚنٕکۍ فوٹو';

  @override
  String get photosNote => 'تِم سٲری کھیٚن یِمَن ہُنٛد فوٹو تۄہہِ تُلمُت چھُوٕ';

  @override
  String get photosEmpty => 'وُنہِ چھُ نہٕ کانٛہہ فوٹو';

  @override
  String get photosEmptyBody =>
      'فوٹو سۭتۍ کھیٚن دَرٕج کٔرِو، تہٕ تُہۍ ہیٚکِو سُہ ییٚتہِ بیٚیہِ وُچھِتھ۔';

  @override
  String get photosOff => 'فوٹو چھِ نہٕ تھاونہٕ یِوان';

  @override
  String get photosOffBody =>
      'یہِ آن کٔرِو، تہٕ یُس تہِ کھیٚن تُہۍ دَرٕج کٔرِو، تَمیُک فوٹو روزِ یَتھی فونَس پؠٹھ۔';

  @override
  String get photosFailed => 'تُہٕنٛدۍ فوٹو ہیٚکۍ نہٕ پَرنہٕ یِتھ۔';

  @override
  String get photosWhere =>
      'تُہٕنٛدۍ فوٹو چھِ صِرف یَتھ فونَس پؠٹھ۔ بیک اَپ ہیٚکہِ یِم تہِ سۭتۍ نِتھ۔';

  @override
  String get photosDeleteAll => 'سٲری فوٹو مِٹٲوِو';

  @override
  String get photosDeleteAllTitle => 'کھیٚنٕکۍ سٲری فوٹو مِٹٲوِو؟';

  @override
  String get photosDeleteAllBody =>
      'تُہٕنٛدۍ کھیٚن تہٕ تِہٕنٛزٕ کیلوری روزَن۔ فوٹو ہیٚکَن نہٕ واپَس یِتھ۔';

  @override
  String get photosDeleted => 'سٲری فوٹو آیہِ مِٹاونہٕ';

  @override
  String get photosNotDeleted => 'فوٹو آیہِ نہٕ مِٹاونہٕ۔ بیٚیہِ کوٗشِش کٔرِو۔';

  @override
  String get photoDelete => 'فوٹو مِٹٲوِو';

  @override
  String get photoDeleted => 'فوٹو آو مِٹاونہٕ';

  @override
  String get photoNotDeleted => 'فوٹو آو نہٕ مِٹاونہٕ۔ بیٚیہِ کوٗشِش کٔرِو۔';

  @override
  String get photoKept => 'فوٹو گۄو محفوٗظ';

  @override
  String get photoKeptNote => 'کھیٚنٕکۍ سٲری فوٹو وُچھِو';

  @override
  String get photoOpen => 'تُہٕنٛدِ کھیٚنُک فوٹو، یہِ کھولِو';

  @override
  String photoOf(int n, int count) {
    return 'فوٹو $n، کُل $count';
  }

  @override
  String get engineTitle => 'اِنجَن';

  @override
  String get engineQuestion => 'کُس چھُ کیا کَران؟';

  @override
  String get engineIntro =>
      'CaloLens چھُ نہٕ پَنُن کانٛہہ سَروَر تہٕ نہٕ پَنُن AI۔ یہِ چھُ تُہٕنٛدِس اَکاونٹَس پؠٹھ تِمَن کَمپٔنِیَن سۭتۍ کٲم کَران یِم تُہۍ ژارِو، تہٕ پرٛیتھ کٲم ہیٚکِ اَلَگ کَمپٔنی کُن گٔژھِتھ۔';

  @override
  String get readAgain => 'پٔرِتھ مَنٛظوٗر کٔرِو';

  @override
  String get setupTitle => 'تُہٕنٛزَن کُنٛزَن خٲطرٕ تَجویٖز';

  @override
  String get setupBest => 'ساروِے کھۄتہٕ جان نَتیٖجہٕ';

  @override
  String get setupLow => 'ساروِے کھۄتہٕ کَم قیٖمَت';

  @override
  String get setupOne => 'صِرف اَکھ کَمپٔنی';

  @override
  String get setupOneNote => 'سورُے کیٚنٛہہ گَژھِ تَتھ کُن یۄسہٕ تُہۍ ژارِو';

  @override
  String setupOnly(String provider) {
    return 'صِرف $provider';
  }

  @override
  String get setupOwn => 'تُہُنٛد پَنُن اِنتِخاب';

  @override
  String setupAll(String provider) {
    return '$provider: سورُے کیٚنٛہہ۔';
  }

  @override
  String setupAllBut(String provider, String jobs) {
    return '$provider: سورُے کیٚنٛہہ، یِمَو وَرٲے: $jobs۔';
  }

  @override
  String setupPart(String provider, String jobs) {
    return '$provider: $jobs۔';
  }

  @override
  String setupRest(String provider) {
    return '$provider: باقی سورُے۔';
  }

  @override
  String andJoin(String first, String last) {
    return '$first تہٕ $last';
  }

  @override
  String get jobsTitle => 'پرٛیتھ کٲم';

  @override
  String get jobsUnderstand => 'کھیٚن سَمجُن';

  @override
  String get jobsDecide => 'صٔحیح کھیٚن چیٖز تہٕ مِقدار ژارُن';

  @override
  String get jobsTell => 'تۄہہِ اَمہِ مُتعلِق وَنُن';

  @override
  String modelBy(String model, String provider) {
    return '$model, $provider';
  }

  @override
  String get keysTitle => 'تُہٕنٛزٕ کُنٛزٕ';

  @override
  String get keyReady => 'کُنٛز چھےٚ محفوٗظ';

  @override
  String get googleNote => 'فوٹو، آواز تہٕ پٔرِتھ بوزناوُن';

  @override
  String get googleData =>
      'Google ہٕنٛزٕ شَرطہٕ چھےٚ وَنان زِ یہِ سَروِس چھےٚ پیشہٕ وَر یا کارُبٲری اِستِعمالہٕ خٲطرٕ، عام گاہکَن خٲطرٕ نہٕ، تہٕ صِرف بالِغَن خٲطرٕ۔ مُفت کُنٛزِ سۭتۍ ہیٚکِ Google تُہٕنٛدۍ فوٹو تہٕ لَفٕظ پَنٕنۍ پروڈَکٹ بِہتَر بَناونہٕ خٲطرٕ اِستِعمال کٔرِتھ، تہٕ لُکھ ہیٚکَن یِم پٔرِتھ۔ بِلِنٛگ آن ٲسِتھ چھُ نہٕ یہِ سَپدان۔ یوٗرپی اِقتِصٲدی عَلاقَس (EEA)، سوِٹزَرلینٛڈَس تہٕ برطانیہَس منٛز چھےٚ بِلِنٛگ ضَروٗری۔ مَنٛظوٗر کَرنہٕ برٛونٛہہ پٔرِو شَرطہٕ۔';

  @override
  String get readTerms => 'شَرطہٕ پٔرِو';

  @override
  String get whichKey => 'بہٕ کۄسہٕ کُنٛز نِمہٕ؟';

  @override
  String get whichKeySarvam =>
      'اَکھ کُنٛز: Sarvam AI چھُ پرٛیتھ کٲم کَران تہٕ یہِ چھُ ہِنٛدوستٲنۍ زَبانَن خٲطرٕ بَنیومُت۔ صِرف یہَے کَمپٔنی چھےٚ أسہِ اَصٕل کھیٚنَن سۭتۍ آزمٲومٕژ۔';

  @override
  String get whichKeyGoogle =>
      'اَکھ کُنٛز: Google تہِ چھُ پرٛیتھ کٲم کَران تہٕ اَتھ چھُ مُفت پلان تہِ۔ مُفت کُنٛزِ سۭتۍ ہیٚکِ Google تِہ اِستِعمال کٔرِتھ یہِ تُہۍ سوزِو، تہٕ لُکھ ہیٚکَن یہِ پٔرِتھ۔';

  @override
  String get whichKeyTwo =>
      'زٕ کُنٛزٕ: Sarvam AI تہٕ Google۔ Google چھُ فوٹو وُچھان، Sarvam AI چھُ باقی سورُے کَران۔';

  @override
  String get whichKeyOthers =>
      'OpenAI چھُ نہٕ ییٚتہِ پٔرِتھ بوزناوان، تہٕ Anthropic چھُ نہٕ آوازٕ ہٕنٛز کانٛہہ تہِ کٲم کَران۔ دۄشوَے چھِ Sarvam AI یا Google سۭتۍ رَلِتھ ساروِے کھۄتہٕ جان کٲم کَران۔';

  @override
  String get whichKeyHonest =>
      'یہِ مَشوَرٕ چھُ تَتھ پؠٹھ مَبنی یہِ کَمپٔنِیہٕ پَنٕنؠن ماڈَلَن مُتعلِق وَنان چھےٚ، تہٕ یہِ أسہِ پانہٕ Sarvam AI چیک کٔرِتھ وُچھ۔ أسہِ چھُ نہٕ کَمپٔنِیَن دَرمِیان فوٹوہَن ہُنٛد مُقابلہٕ کۆرمُت۔';

  @override
  String get howTitle => 'CaloLens کِتھہٕ پٲٹھۍ چھُ کٲم کَران';

  @override
  String get howNote => 'فوٹو پؠٹھہٕ نَمبَرَس تام، قَدَم بہٕ قَدَم';

  @override
  String get jobPhotoAbout =>
      'تُہُنٛد فوٹو وُچھِتھ چھُ پرٛیتھ کھیٚن چیٖزُک ناو تہٕ مِقدار وَنان۔';

  @override
  String get jobTextAbout =>
      'تُہُنٛد لیوٗکھمُت یا وۆنمُت پٔرِتھ چھُ کھیٚن چیٖزَن ہٕنٛدۍ ناو وَنان۔ یُس کھیٚن چیٖز کھیٚن ٹیبَلَس منٛز چھُ نہٕ، تَمیُک اَندازہٕ تہِ چھُ لَگاوان۔';

  @override
  String get jobPhotoDecisionAbout =>
      'فوٹو بیٚیہِ وُچھِتھ چھُ لۆکٕٹؠن سَوالَن جَواب دِوان۔ ٹیبَلُک کُس کھیٚن چیٖز چھُ یہِ؟ کوٗتاہ چھُ؟ تیٖل کوٗتاہ چھُ؟ ییٚلہِ یَقیٖن آسِ نہٕ، ایپ چھےٚ تۄہہِ پرٛژھان۔';

  @override
  String get jobTextDecisionAbout =>
      'تُہٕنٛدۍ لَفٕظ بیٚیہِ پٔرِتھ چھُ لۆکٕٹؠن سَوالَن جَواب دِوان۔ ٹیبَلُک کُس کھیٚن چیٖز چھُ یہِ؟ تیٖل کوٗتاہ چھُ؟ ییٚلہِ یَقیٖن آسِ نہٕ، ایپ چھےٚ تۄہہِ پرٛژھان۔';

  @override
  String get jobSummaryAbout =>
      'محفوٗظ کٔرؠمٕتِس کھیٚنَس مُتعلِق چھُ کیٚنٛہہ جُملہٕ لیکھان، صِرف تِمَو نَمبَرَو پؠٹھہٕ یِم تۄہہِ تَصدیٖق کٔرِوٕ۔';

  @override
  String get jobSpeechAbout => 'یہِ تُہۍ وَنان چھِوٕ، تِہ چھُ لیکھان۔';

  @override
  String get jobVoiceAbout => 'تۄہہِ چھُ خُلاصہٕ پٔرِتھ بوزناوان۔';

  @override
  String get jobPhotoOff =>
      'کھیٚن چیٖز چھِوٕ تُہۍ ژاران، یا چھےٚ تیز پَہچان تَجویٖز کَران';

  @override
  String get jobTextOff =>
      'یَتھ فونَس پؠٹھ چھِ سادٕ قٲعِدٕ کھیٚن چیٖز ژھانٛڈان';

  @override
  String get jobDecisionOff =>
      'سادٕ قٲعِدٕ چھِ ژاران، تہٕ ایپ چھےٚ تۄہہِ زیادٕ پرٛژھان';

  @override
  String get jobSummaryOff => 'ایپ چھےٚ اَکھ سادٕ جُملہٕ لیکھان';

  @override
  String get jobSpeechOff => 'اَمہِ بَدلہٕ چھِوٕ تُہۍ لیکھان';

  @override
  String get jobVoiceOff => 'پٔرِتھ چھُ نہٕ بوزناونہٕ یِوان';

  @override
  String jobIsOff(String job) {
    return '$job: بَنٛد';
  }

  @override
  String jobNowBy(String job, String model) {
    return '$job: $model';
  }

  @override
  String get withoutAi => 'AI وَرٲے';

  @override
  String get moreProviders => 'بیٚیہِ کَمپٔنِیہٕ';

  @override
  String get addKey => 'پَنٕنۍ کُنٛز شٲمِل کٔرِو';

  @override
  String get addServer => 'اَمیُک ایڈریس شٲمِل کٔرِو';

  @override
  String get suggested => 'تَجویٖز';

  @override
  String get freeTier => 'مُفت پلان';

  @override
  String get traitStrongest => 'ساروِے کھۄتہٕ قٲبِل، زیادٕ سُست تہٕ زیادٕ درۆگ';

  @override
  String get traitBalanced => 'جان تَوازُن';

  @override
  String get traitFast => 'تیز، کَم قیٖمَت';

  @override
  String get traitDecides =>
      'اِنتِخابہٕ خٲطرٕ بَنیومُت، وَنان چھُ یَقیٖن کوٗتاہ چھُ';

  @override
  String get traitIndian => 'ہِنٛدوستٲنۍ زَبانَن خٲطرٕ بَنیومُت';

  @override
  String priceTokens(String input, String output) {
    return 'سوزُن $input، جَواب $output';
  }

  @override
  String priceTokensIn(String input) {
    return 'سوزُن $input، جَواب مُفت';
  }

  @override
  String priceMinute(String price) {
    return 'اَکھ مِنَٹ $price';
  }

  @override
  String priceCharacters(String price) {
    return '1,000 حَرفَن $price';
  }

  @override
  String get priceNote =>
      'دسمبر 2026 چہِ فِہرِست قیٖمَژٕ، ٹیکسہٕ برٛونٛہہ۔ اَزٕچ قیٖمَت چھےٚ تُہٕنٛزِ کَمپٔنی ہٕنٛدِس پَنٕنِس صَفَس پؠٹھ۔';

  @override
  String get openaiNoVoice =>
      'OpenAI چھُ 6 جنوری 2027 دۄہہٕ پَنٕنۍ پٔرِتھ بوزناوَن وٲلۍ ماڈَل بَنٛد کَران، توَے چھُ نہٕ CaloLens تِم پیش کَران۔';

  @override
  String cannotDo(String provider) {
    return '$provider نِش چھُ نہٕ اَمہِ خٲطرٕ کانٛہہ ماڈَل۔';
  }

  @override
  String otherModelsOf(String provider) {
    return '$provider: بیٚیہِ ماڈَل';
  }

  @override
  String modelCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ماڈَل',
      one: '$n ماڈَل',
    );
    return '$_temp0';
  }

  @override
  String get otherModelsNote =>
      'اَز چھِ یِم تُہٕنٛزِ کَمپٔنی ہٕنٛزِ فِہرِستہِ منٛز۔ کٲنٛسہِ چھِ نہٕ یِم CaloLens سۭتۍ آزمٲومٕتۍ۔';

  @override
  String get loadingModels => 'اَزٕکۍ ماڈَل چھِ ژھانٛڈنہٕ یِوان';

  @override
  String get listNotLoaded =>
      'اَزٕچ فِہرِست گٔیہِ نہٕ لوڈ۔ یِم چھِ تِم ماڈَل یِم یہِ وَرجَن زانان چھُ۔';

  @override
  String get serverNoList =>
      'یَمۍ سَروَرَن دِژ نہٕ پَنٕنؠن ماڈَلَن ہٕنٛز کانٛہہ فِہرِست۔';

  @override
  String get modelGone =>
      'وۄنۍ چھُ نہٕ یہِ کَمپٔنی ہٕنٛزِ فِہرِستہِ منٛز۔ بیٛاکھ ژارِو۔';

  @override
  String get modelNameServer =>
      'ہُو بَہُو سُے ناو یُس تُہٕنٛدِس سَروَرَس پؠٹھ چھُ';

  @override
  String get useIt => 'وَرتٲوِو';

  @override
  String get pickMainModel => 'کُس ماڈَل؟';

  @override
  String get speakNotSet =>
      'آواز لَفظَن منٛز بَدلاوَن وول چھُ نہٕ وُنہِ کانٛہہ۔ ژارِو زِ یہِ کُس کَرِ۔';

  @override
  String get placePhone => 'یَتھ فونَس پؠٹھ';

  @override
  String get placeProvider => 'کَمپٔنی کُن سوٗزمُت';

  @override
  String get placeYou => 'تُہۍ';

  @override
  String get mapTable => 'کھیٚن ٹیبَل';

  @override
  String get mapMaths => 'حِساب';

  @override
  String get mapDiary => 'ڈایری';

  @override
  String get mapPhoto => 'فوٹو';

  @override
  String get mapVoice => 'آواز';

  @override
  String get mapWordsIn => 'لَفٕظ';

  @override
  String mapWords(String providers) {
    return 'اَکھ تَصویٖر۔ تُہۍ چھِوٕ فونَس فوٹو، پَنٕنۍ آواز یا لَفٕظ دِوان۔ کھیٚن ٹیبَل، حِساب تہٕ ڈایری چھِ فونَس پؠٹھ۔ یہِ چھُ $providers نِشہِ مَدَد مَنٛگان تہٕ جَوابَس منٛز چھِ لَفٕظ واپَس یِوان۔';
  }

  @override
  String get mapWordsOffline =>
      'اَکھ تَصویٖر۔ تُہۍ چھِوٕ فونَس فوٹو، پَنٕنۍ آواز یا لَفٕظ دِوان۔ کھیٚن ٹیبَل، حِساب تہٕ ڈایری چھِ فونَس پؠٹھ۔ کیٚنٛہہ تہِ چھُ نہٕ فونٕ نِشہِ نیبَر گَژھان۔';

  @override
  String get mapNote =>
      'نیبَر چھِ گَژھان فوٹو، تُہٕنٛز آواز یا لَفٕظ۔ واپَس چھِ یِوان ناو، اِنتِخاب تہٕ جُملہٕ۔ کیلوری ہُنٛد حِساب چھُ فون کَران۔';

  @override
  String get mapNoteOffline =>
      'وُنۍ چھُ نہٕ کیٚنٛہہ تہِ فونٕ نِشہِ نیبَر گَژھان۔ کُنٛزِ سۭتۍ آسِہے کَمپٔنی اَتھ بۄنہٕ کَنہِ۔';

  @override
  String get howHeadline => 'AI چھُ کھیٚنَس ناو دِوان۔ فون چھُ حِساب کَران۔';

  @override
  String get howIntro =>
      'پلیٹِ منٛز کیا چھُ، یہِ وُچھنَس منٛز چھُ AI جان، مگر کیلوری زاننَس منٛز چھُ کَمزور۔ توَے چھُ CaloLens اَمِس صِرف ناو تہٕ اِنتِخاب پرٛژھان، تہٕ نَمبَر چھُ کھیٚن ٹیبَلَس منٛز ژھانٛڈان۔';

  @override
  String get howSteps => 'اَکھ کھیٚن، قَدَم بہٕ قَدَم';

  @override
  String jobIs(String what, String who) {
    return '$what: $who';
  }

  @override
  String get how1 => 'تُہۍ چھِوٕ کھیٚن ہاوان';

  @override
  String get how1Note => 'فوٹو، پَنٕنۍ آواز یا کیٚنٛہہ لَفظَو سۭتۍ۔';

  @override
  String get how1Photo =>
      'فون چھُ فوٹو لۆکُٹ کَران تہٕ فوٹوہَس منٛزٕ لوکیشَن ہَٹاوان۔';

  @override
  String get how1Voice =>
      'رِکارڈِنٛگ چھےٚ زیادٕ کھۄتہٕ زیادٕ 30 سیکَنڈ زیٖٹھ تہٕ سوزنہٕ پَتہٕ چھےٚ یَکدَم فونٕ پؠٹھہٕ مِٹاونہٕ یِوان۔';

  @override
  String get how1Other =>
      'تَلاش، بارکوڈ تہٕ حالٕکؠن کھیٚن چیٖزَن خٲطرٕ چھُ نہٕ AI بِلکُل ضَروٗری۔';

  @override
  String get how1Scan =>
      'پیکٹُک غِذٲیی ٹیبَل چھُ فونَسٕے پؠٹھ پَرنہٕ یِوان۔ محفوٗظ کَرنہٕ برٛونٛہہ چھِوٕ تُہۍ نَمبَر فوٹوہَس سۭتۍ مِلٲوِتھ وُچھان۔';

  @override
  String get how2 => 'کھیٚن چیٖزَن چھُ ناو میلان';

  @override
  String get how2Note =>
      'AI چھُ کھیٚن وُچھِتھ وَنان، مَثلَن “دال تَڑکا، 1 کٹورٕ”۔';

  @override
  String get how2More =>
      'اَتھ چھِ فوٹو یا لَفٕظ، دۄہُک کُس کھیٚن چھُ تہٕ تُہٕنٛدۍ ژٲرؠمٕتۍ پَکوان قِسٕم میلان۔ یہِ چھُ جَوابَس منٛز ناو، مِقدار تہٕ رَننُک طَریٖقہٕ وَنان۔';

  @override
  String get how3 => 'فون چھُ یِم ژھانٛڈان';

  @override
  String get how3Note =>
      '13,000 کھۄتہٕ زیادٕ کھیٚن چیٖزَن ہٕنٛدِس ٹیبَلَس منٛز، یُس ایپِ ہُنٛد حِصہٕ چھُ۔';

  @override
  String get how3More =>
      'زیادٕتَر چھِ اَمریٖکہٕ کِس زِراعَت مَحکمہٕ کہِ کھیٚن ڈیٹا پؠٹھہٕ۔ ہِنٛدوستٲنۍ پَکوان چھِ سانہِ پَنٕنہِ ترکیٖبہٕ، یِمَن ہُنٛد حِساب اَمی ڈیٹا پؠٹھہٕ کَرنہٕ آو تہٕ یِم وُنہِ تولِتھ چھِ نہٕ وُچھنہٕ آمَژٕ۔';

  @override
  String get how3Names =>
      'پَکوان چھِ وارِیاہَو ہِنٛدوستٲنۍ زَبانَو کیَو ناوَو سۭتۍ تہِ میلان، تہٕ اِنٹرنیٹ وَرٲے تہِ۔';

  @override
  String get how3Missing =>
      'اَگَر کانٛہہ کھیٚن چیٖز ٹیبَلَس منٛز چھُ نہٕ، تُہۍ ہیٚکِو AI نِش اَندازہٕ مَنٛگِتھ۔ تِتھِس نَمبَرَس پؠٹھ چھُ ہَمیشہٕ لیٖکھِتھ آسان زِ یہِ چھُ AI اَندازہٕ۔';

  @override
  String get how4 => 'ساروِے کھۄتہٕ جان مِلان وول چھُ ژارنہٕ یِوان';

  @override
  String get how4Note =>
      'دال تَڑکا چھا کِنہٕ دال مَکھنی؟ اَکھ کٹورٕ کِنہٕ زٕ؟ AI چھُ ژاران۔';

  @override
  String get how4More =>
      'یہِ ہیٚکِ صِرف ٹیبَلٕکۍ کھیٚن چیٖز، مِقدار تہٕ تیٖلٕکۍ ژور دَرجہٕ ژٲرِتھ۔ پرٛیتھ اِنتِخابَس سۭتۍ چھُ وَنان زِ یَقیٖن کوٗتاہ چھُ۔';

  @override
  String get how4Judge =>
      'اِنتِخابہٕ خٲطرٕ بَنیٲمٕتۍ ماڈَل چھِ اَصٕل اِمکان وَنان۔ باقی ماڈَل چھِ صِرف اَنداز کَران زِ یَقیٖن کوٗتاہ چھُ، توَے چھےٚ ایپ تَمہِ وِزِ تۄہہِ زیادٕ لَٹہِ پرٛژھان۔';

  @override
  String get how5 => 'باقی جَواب چھِوٕ تُہۍ دِوان';

  @override
  String get how5Note => 'یَتھ پؠٹھ یَقیٖن آسِ نہٕ، تِہ چھُ لۆکُٹ سَوال بَنان۔';

  @override
  String get how5More =>
      'محفوٗظ کَرنہٕ برٛونٛہہ ہیٚکِو تُہۍ پرٛیتھ کھیٚن چیٖز تہٕ پرٛیتھ مِقدار بَدلٲوِتھ۔ یوٗتام نہٕ تُہۍ محفوٗظ کٔرِو، کیٚنٛہہ تہِ چھُ نہٕ محفوٗظ گَژھان۔';

  @override
  String get how6 => 'حِساب چھُ فون کَران';

  @override
  String get how6Note =>
      'وَزَن ضَرٕب تیوٗت یوٗت کھیٚن چیٖزٕ کہِ ⁦100 g⁩ منٛز چھُ۔';

  @override
  String get how6Hidden =>
      'تۄہہِ چھِوٕ نَمبَر کھٔٹِتھ تھٲوؠمٕتۍ، توَے چھےٚ نہٕ ییٚتہِ کانٛہہ مِثال ہاونہٕ یِوان۔';

  @override
  String how6Sum(String portion, String food, String per100, String kcal) {
    return '$food، $portion: ⁦100 g⁩ منٛز ⁦$per100 kcal⁩، یَعنی کُل ⁦$kcal kcal⁩۔';
  }

  @override
  String get how6Oil =>
      'تیٖل تہٕ گیَو چھِ ساروِے کھۄتہٕ زیادٕ فَرٕق تراوان، تہٕ یِم وُچھٕنۍ چھِ ساروِے کھۄتہٕ مُشکِل۔ سۄے دال، یِمَن سۭتۍ:';

  @override
  String get how7 => 'ڈایری چھےٚ یہِ تھاوان';

  @override
  String get how7Note => 'اِنکرِپٹ، تہٕ صِرف یَتھ فونَس پؠٹھ۔';

  @override
  String get how7More =>
      'نہٕ چھُ کانٛہہ اَکاونٹ تہٕ نہٕ چھےٚ بیٚیہِ کُنہِ جایہِ کانٛہہ کاپی۔ بیک اَپ چھُ اَکھ فایِل یۄسہٕ تُہۍ بَناوان چھِوٕ۔';

  @override
  String get how8 => 'تۄہہِ چھُ خُلاصہٕ میلان';

  @override
  String get how8Note =>
      'تُہٕنٛزِ زَبانِ منٛز کیٚنٛہہ جُملہٕ، تہٕ یِم پَرنہٕ خٲطرٕ اَکھ آواز۔';

  @override
  String get how8More =>
      'اَتھ چھِ صِرف تِم نَمبَر میلان یِم تۄہہِ تَصدیٖق کٔرِوٕ۔ ییٚلہِ اَمہِ کِس لیٖکھؠمٕتِس منٛز بیٛاکھ نَمبَر یا بیٛاکھ زَبان آسِ، ایپ چھےٚ یہِ رَد کَران تہٕ پانے اَکھ سادٕ جُملہٕ لیکھان۔';

  @override
  String get howLeaves => 'فونٕ نِشہِ کیا چھُ نیبَر گَژھان';

  @override
  String get leavesPhoto => 'کھیٚنُک فوٹو';

  @override
  String get leavesVoice => 'تُہٕنٛز آواز';

  @override
  String get leavesWords => 'تُہٕنٛدۍ لَفٕظ';

  @override
  String get leavesNumbers =>
      'کھیٚنٕکۍ نَمبَر تہٕ تُہُنٛد ہَدَف، خُلاصہٕ خٲطرٕ';

  @override
  String get leavesNobody => 'ییٚتی چھُ روزان';

  @override
  String get howLimits => 'یہِ کیا ہیٚکِ نہٕ کٔرِتھ';

  @override
  String get howLimit1 =>
      'فوٹو چھُ نہٕ تیٖل، کھَنٛڈ یا تَلہٕ کِنۍ چیٖز ہاوان۔ توَے چھےٚ ایپ پرٛژھان۔';

  @override
  String get howLimit2 =>
      'گَرُک پَکوان چھُ نہٕ زانٛہہ تہِ ہُو بَہُو سُے آسان یُس ٹیبَلَس منٛز چھُ۔ زیادٕ صٔحیح نَمبَر خٲطرٕ تولِو کھیٚن چیٖز اَکہِ لَٹہِ تہٕ پَنُن بَنٲوِتھ محفوٗظ کٔرِو۔';

  @override
  String get howLimit3 =>
      'AI ہیٚکِ کھیٚن چیٖزَس غَلَط ناو دِتھ تہٕ تۄتہِ پوٗرٕ یَقیٖنہٕ سان ؤنِتھ۔ محفوٗظ کَرنہٕ برٛونٛہہ وُچھِو ناو۔';

  @override
  String sureWords(int share) {
    return '$share فیٖصَد تام یَقیٖن ٲسِتھ چھےٚ ایپ تۄہہِ پرٛژھان۔ اَمہِ کھۄتہٕ زیادٕ ٲسِتھ چھےٚ پانے ژاران، تہٕ تُہۍ ہیٚکِو تۄتہِ یہِ بَدلٲوِتھ۔';
  }

  @override
  String sureBelow(int share) {
    return '$share% کھۄتہٕ کَم یَقیٖن: تۄہہِ یِیہِ پرٛژھنہٕ';
  }

  @override
  String sureAbove(int share) {
    return '$share% یا زیادٕ: تُہٕنٛدِ خٲطرٕ یِیہِ ژارنہٕ';
  }

  @override
  String get priceNoteTokens =>
      '“سوزُن” تہٕ “جَواب” چھِ مِلیَن ٹوکَنَن ہٕنٛزٕ قیٖمَژٕ۔ ٹوکَن چھِ لَفظَن یا فوٹوہَس ہٕنٛدۍ ٹُکرٕ۔';

  @override
  String get appLanguage => 'ایپِ ہٕنٛز زَبان';

  @override
  String get languageAuto => 'یۄسہٕ فونٕچ چھےٚ';

  @override
  String get languageBeta => 'بیٹا';

  @override
  String get languageChanges =>
      'تُہٕنٛدِ اِنتِخابہٕ سۭتۍ چھِ ایپِ ہٕنٛدۍ لَفٕظ، سانؠن ہِنٛدوستٲنۍ پَکوانَن ہٕنٛدۍ ناو تہٕ کھیٚنُک خُلاصہٕ بَدلان۔ باقی کھیٚن چیٖز چھِ اَنٛگریٖزی منٛز روزان۔';

  @override
  String languageSummaryStays(String language) {
    return 'خُلاصہٕ روزَن $language زَبانِ منٛز۔ یَتھ زَبانِ منٛز چھِ نہٕ یِم وُنہِ دَستِیاب۔';
  }

  @override
  String get languageByAi =>
      'یِم تَرجَمہٕ چھِ AI ذٔریعہٕ لیکھنہٕ آمٕتۍ، تہٕ وُنہِ چھِ نہٕ کٲنٛسہِ مادری زَبان بولَن وٲلۍ یِم وُچھؠمٕتۍ۔ یِمَن پؠٹھ بیٹا لیٖکھِتھ چھُ، تِمَن منٛز چھےٚ شایَد زیادٕ غَلطِیہٕ۔';

  @override
  String get languageReport => 'غَلطی ہٕنٛز خَبَر دِیِو';

  @override
  String dishName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'roti': 'روٹی (چَپاتی)',
      'ghee_roti': 'گیَو روٹی',
      'paratha': 'سادٕ پَراٹھہٕ',
      'aloo_paratha': 'آلوٗ پَراٹھہٕ',
      'naan': 'نان',
      'poori': 'پوٗری',
      'jeera_rice': 'زیٖرٕ بَتہٕ',
      'veg_pulao': 'سَبزی پُلاو',
      'chicken_biryani': 'چِکَن بِریٲنی',
      'veg_biryani': 'سَبزی بِریٲنی',
      'khichdi': 'مۄنٛگ دال کھِچڑی',
      'dal_tadka': 'دال تَڑکا',
      'dal_makhani': 'دال مَکھنی',
      'rajma': 'راجما مَسالہٕ',
      'chole': 'چھولے (چَنا مَسالہٕ)',
      'kadhi': 'کَڑھی',
      'palak_paneer': 'پالَکھ ژامَن',
      'paneer_butter_masala': 'پَنیٖر بَٹَر مَسالہٕ',
      'matar_paneer': 'مَٹَر ژامَن',
      'aloo_gobi': 'آلوٗ گوبی',
      'aloo_sabzi': 'آلوٗ سَبزی',
      'bhindi_masala': 'بِنٛڈی مَسالہٕ',
      'baingan_bharta': 'وانٛگَن بھَرتہٕ',
      'chicken_curry': 'چِکَن کَری',
      'butter_chicken': 'بَٹَر چِکَن',
      'tandoori_chicken': 'تَنٛدوٗری چِکَن',
      'mutton_curry': 'مَٹَن کَری',
      'raita': 'لٲرِ رایتہٕ',
      'chicken_65': 'چِکَن 65',
      'poha': 'پوہا',
      'samosa': 'سَموسہٕ',
      'pakora': 'گَنٛڈٕ پَکوڑٕ',
      'parippu_vada': 'پَرِپّو وَڑا',
      'dhokla': 'ڈھوکلا',
      'besan_chilla': 'بیسَن چیٖلا',
      'pav_bhaji': 'پاو بھاجی (صِرف بھاجی)',
      'masala_omelette': 'مَسالہٕ آملیٹ',
      'gulab_jamun': 'گُلاب جامُن',
      'kheer': 'تۄملٕچ کھیٖر',
      'gajar_halwa': 'گاجَر حَلوہٕ',
      'sooji_halwa': 'سوٗجی حَلوہٕ',
      'besan_ladoo': 'بیسَن لَڈوٗ',
      'masala_chai_sugar': 'کھَنٛڈِ سان دۄدٕ چاے',
      'masala_chai_plain': 'کھَنٛڈِ وَرٲے دۄدٕ چاے',
      'sweet_lassi': 'مۄدٕر لَسی',
      'buttermilk': 'نوٗنہٕ گُرُس (چھاچھ)',
      'idli': 'اِڈلی',
      'dosa': 'سادٕ ڈوسا',
      'masala_dosa': 'مَسالہٕ ڈوسا',
      'uttapam': 'گَنٛڈٕ اُتَّپَم',
      'medu_vada': 'میدوٗ وَڑا',
      'upma': 'رَوا اُپما',
      'ven_pongal': 'وین پونٛگَل',
      'sambar': 'سامبَر',
      'rasam': 'رَسَم',
      'coconut_chutney': 'ناریٖل چَٹنی',
      'lemon_rice': 'نِمبوٗ بَتہٕ',
      'curd_rice': 'زامُت دۄد بَتہٕ',
      'puttu': 'پُٹّوٗ',
      'kadala_curry': 'کَڈَلا کَری (کرٛہٕنۍ چَنہٕ)',
      'appam': 'اَپَّم',
      'idiyappam': 'اِڈِیَپَّم',
      'vegetable_stew': 'کیرَلا سَبزی سٹوٗ',
      'avial': 'اَوِیَل',
      'cabbage_thoran': 'بَنٛد گوبی تھورَن',
      'beans_thoran': 'بیٖنز تھورَن',
      'kerala_parotta': 'کیرَلا پَروٹا',
      'kerala_fish_curry': 'کیرَلا گاڈٕ کَری',
      'fish_fry': 'تٔلِتھ گاڈٕ',
      'beef_ularthiyathu': 'کیرَلا بیٖف فرٛای',
      'egg_curry': 'ٹھوٗلہٕ کَری',
      'pazham_pori': 'پَزَم پوری (کیلہٕ پَکوڑٕ)',
      'banana_chips': 'کیرَلا کیلہٕ چِپس',
      'semiya_payasam': 'سیمِیا پایَسَم',
      'filter_coffee_sugar': 'کھَنٛڈِ سان فِلٹَر کافی',
      'filter_coffee_plain': 'کھَنٛڈِ وَرٲے فِلٹَر کافی',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get changeAmount => 'مِقدار بَدلٲوِو';

  @override
  String get activityWalks => 'رَژھاہ پَکُن یا ہَلکہٕ کھیل';

  @override
  String get activityFeet => 'زیادٕ وَقت کھۄرَن پؠٹھ، یا زیادٕتَر دۄہَن کھیل';

  @override
  String get activityJob => 'جِسمٲنی کٲم یا سَخٕت کھیل';

  @override
  String get activityHardest => 'جِسمٲنی کٲم تہٕ سَخٕت کھیل';

  @override
  String get activityNote => 'ویٹ ٹریننگ وَرٲے۔ تَمیُک سَوال چھُ اَمہِ پَتہٕ۔';

  @override
  String get weightTraining => 'ویٹ ٹریننگ';

  @override
  String get trainingAge => 'میٲنۍ ٹریننگ، کوٗتِس کالَس پؠٹھہٕ';

  @override
  String get trainingUnder2 => '2 ؤرِیَو کھۄتہٕ کَم';

  @override
  String get training2to5 => '2 پؠٹھہٕ 5 ؤری';

  @override
  String get trainingOver5 => '5 ؤرِیَو کھۄتہٕ زیادٕ';

  @override
  String get aimLoseFat => 'چَربی کَم کَرٕنۍ';

  @override
  String get aimBoth => 'دۄشوَے';

  @override
  String get aimMuscle => 'مَسَل بَناوٕنۍ';

  @override
  String get aimBothNote =>
      'وَزَن تیوٗتُے، چَربی کَم تہٕ مَسَل زیادٕ۔ یہِ چھُ نَوؠن ہیٚچھَن والؠن خٲطرٕ تہٕ تِمَن خٲطرٕ ساروِے کھۄتہٕ جان، یِمَن جِسمَس منٛز زیادٕ چَربی چھےٚ۔';

  @override
  String get paceGentle => 'وارٕ وارٕ';

  @override
  String get paceSteady => 'ہَموار';

  @override
  String get paceFast => 'تیز';

  @override
  String loseAbout(String weight, String percent) {
    return 'ہَفتَس منٛز تَقریٖبَن $weight کَم۔ یوٗت تُہۍ شایَد خَرٕچ کَران چھِوٕ، تَمہِ کھۄتہٕ $percent% کَم توانٲیی سۭتۍ۔';
  }

  @override
  String gainAbout(String weight, String percent) {
    return 'ہَفتَس منٛز تَقریٖبَن $weight زیادٕ۔ یوٗت تُہۍ شایَد خَرٕچ کَران چھِوٕ، تَمہِ کھۄتہٕ $percent% زیادٕ توانٲیی سۭتۍ۔';
  }

  @override
  String get gainFastNote =>
      'اَکھ لۆکٕٹ تَحقیٖق چھےٚ اِشارٕ کَران زِ زیادٕ تیزی سان وَزَن ہُراونہٕ سۭتۍ چھےٚ زیادٕتَر چَربی ہُران۔ وارِیاہَن لُکَن خٲطرٕ چھُ وارٕ وارٕ ہُراوُن کٲفی۔';

  @override
  String get bodyFat => 'جِسمٕچ چَربی';

  @override
  String bodyFatEstimated(String percent) {
    return 'تَقریٖبَن $percent%، اَندازہٕ';
  }

  @override
  String bodyFatTape(String percent) {
    return 'تَقریٖبَن $percent%، اِنچ ٹیپ سۭتۍ';
  }

  @override
  String bodyFatOwn(String percent) {
    return '$percent%، تُہُنٛد نَمبَر';
  }

  @override
  String bodyFatDrawn(String percent) {
    return 'تَقریٖبَن $percent%، خاکہٕ پؠٹھہٕ';
  }

  @override
  String get fromEstimate => 'اَندازہٕ';

  @override
  String get fromTape => 'اِنچ ٹیپ';

  @override
  String get fromDrawing => 'خاکہٕ';

  @override
  String get bodyFatWhy =>
      'ہَدَفَس منٛز چھُ پروٹیٖنُک حِساب تُہٕنٛدِ چَربی وَرٲے وَزنہٕ پؠٹھہٕ کَرنہٕ یِوان۔';

  @override
  String get bodyFatEstimateNote =>
      'تُہٕنٛدِ قَد، وَزَن، وٲنٛس تہٕ جِنٛس پؠٹھہٕ حِساب کۆرمُت۔ یہِ فارموٗلا چھُ یورپی لُکَن پؠٹھ بَناونہٕ آمُت، تہٕ ہِنٛدوستٲنؠن خٲطرٕ چھُ اَکثَر اَصٕل کھۄتہٕ کَم نَمبَر دِوان۔ اِنچ ٹیپ چھےٚ بہتَر۔';

  @override
  String get tapeHelp =>
      'گَردَن: حَنجَرَس (وایِس باکس) بِلکُل بۄنہٕ کَنہِ۔ کَمَر: مَردَن خٲطرٕ ناف پؠٹھ، زَنانَن خٲطرٕ ساروِے کھۄتہٕ زٲوِجہِ جایہِ۔ ہِپس: ساروِے کھۄتہٕ کھُلہِ جایہِ۔ ٹیپ تھٲوِو ہَموار، مگر تَنٛگ نہٕ۔';

  @override
  String get tapeWrong =>
      'یِم نَمبَر چھِ نہٕ اَکھ أکِس سۭتۍ مِلان۔ مہربٲنی کٔرِتھ مینِو بیٚیہِ اَکہِ لَٹہِ۔';

  @override
  String get bodyFatOwnNote =>
      'سکین یا وَزَن مَشیٖنہِ پؠٹھہٕ۔ گَرِچہٕ وَزَن مَشیٖنہٕ ہیٚکَن کیٚنٛہہ فیٖصَد غَلَط ٲسِتھ۔';

  @override
  String get drawingNote =>
      'سُہ خاکہٕ ژارِو یُس ساروِے کھۄتہٕ زیادٕ تۄہہِ ہیُو چھُ۔ یہِ چھُ صِرف اَکھ موٹہٕ اَندازہٕ۔';

  @override
  String bodyDrawing(String percent) {
    return 'تَقریٖبَن $percent% چَربی والِس جِسمَس ہُنٛد خاکہٕ';
  }

  @override
  String useBodyFat(String percent) {
    return '$percent% وَرتٲوِو';
  }

  @override
  String get waist => 'کَمَر';

  @override
  String get neck => 'گَردَن';

  @override
  String get hips => 'ہِپس';

  @override
  String get unitPercent => 'فیٖصَد';

  @override
  String get editMacros => 'پروٹیٖن، کاربز، چَربی';

  @override
  String macroPart(String percent, String grams, String unit) {
    return 'توانٲیی ہُنٛد $percent%\nپرٛیتھ $unit خٲطرٕ ⁦$grams g⁩';
  }

  @override
  String macroPartShort(String percent) {
    return 'توانٲیی ہُنٛد $percent%';
  }

  @override
  String energyStays(String kcal) {
    return 'دۄہُک کُل چھُ ⁦$kcal kcal⁩ روزان۔ ییٚلہِ اَکھ مِقدار بَدلان چھےٚ، تَمہِ حِسابہٕ چھےٚ بیٛاکھ تہِ بَدلان۔';
  }

  @override
  String get backToSuggested => 'تَجویٖزَس کُن واپَس';

  @override
  String get noteProteinLow =>
      'یہِ پروٹیٖن چھُ تَمہِ کھۄتہٕ کَم، یوٗت زیادٕتَر بالِغَن ضَروٗری چھُ۔';

  @override
  String get noteProteinHigh =>
      'زیادٕتَر لُکَن چھُ نہٕ اَمہِ کھۄتہٕ زیادٕ پروٹیٖن سۭتۍ کانٛہہ اِضٲفی فٲیدٕ گَژھان۔';

  @override
  String get noteFatLow =>
      'اَگَر 20% کھۄتہٕ کَم توانٲیی چَربی پؠٹھہٕ یِیہِ، جِسمَس منٛز ہیٚکِ ضَروٗری چَربی تہٕ وِٹامِنَن ہٕنٛز کٔمی گٔژھِتھ۔';

  @override
  String get noteFatHigh =>
      'چَربی یوٗت زیادٕ ٲسِتھ چھےٚ کاربز خٲطرٕ کَم جاے روزان۔ ٹریننگ تہٕ دۄہدِشٕچ زِنٛدگی چھےٚ کاربز سۭتۍ چَلان۔';

  @override
  String get goalTapMacro => 'مِقدار بَدلاونہٕ خٲطرٕ تَتھ پؠٹھ دَبٲوِو۔';

  @override
  String get goalLifterProtein =>
      'پروٹیٖن زیادٕ، تِکیازِ تُہۍ چھِوٕ ویٹ ٹریننگ کَران۔ مِقدار بَدلاونہٕ خٲطرٕ تَتھ پؠٹھ دَبٲوِو۔';

  @override
  String get goalOwnMacros =>
      'یِمہٕ مِقدارہٕ چھےٚ تۄہہِ بَدلاومَژٕ۔ بیٚیہِ بَدلاونہٕ خٲطرٕ اَکِس پؠٹھ دَبٲوِو۔';

  @override
  String get goalAskDoctor =>
      'اَگَر گُردٕچ بیمٲری یا شُگَر (ذَیابیطِس) چھےٚ، زیادٕ پروٹیٖن کھیٚنہٕ یا کاربز بَدلاونہٕ برٛونٛہہ پرٛژھِو ڈاکٹَرَس۔';

  @override
  String get warnLean =>
      'تُہٕنٛدِس جِسمَس منٛز چھےٚ گۄڈَے کَم چَربی۔ بیٚیہِ کَم کَرنہٕ سۭتۍ ہیٚکِ مَسَلَن تہٕ صِحتَس نۄقصان گٔژھِتھ۔';

  @override
  String get moreCarbs => 'ٹریننگ ہٕنٛدؠن دۄہَن زیادٕ کاربز';

  @override
  String moreCarbsNote(String training, String rest) {
    return 'ٹریننگ ہٕنٛدؠن دۄہَن ⁦$training kcal⁩، باقی دۄہَن ⁦$rest kcal⁩';
  }

  @override
  String get trainingDaysName => 'ٹریننگ ہٕنٛدۍ دۄہ';

  @override
  String get unitAWeek => 'ہَفتَس منٛز';

  @override
  String get workout => 'ورک آوٹ';

  @override
  String workoutGoOn(String name) {
    return 'جٲری تھٲوِو: $name';
  }

  @override
  String workoutToday(String name) {
    return 'اَز: $name';
  }

  @override
  String setsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n سیٚٹ',
      one: '$n سیٚٹ',
    );
    return '$_temp0';
  }

  @override
  String minutesShort(String n) {
    return '$n مِنَٹ';
  }

  @override
  String get workoutRunning => 'جٲری چھُ';

  @override
  String get startWorkout => 'شُروٗع کٔرِو';

  @override
  String get continueWorkout => 'جٲری تھٲوِو';

  @override
  String get finishWorkout => 'ورک آوٹ مُکَمَل کٔرِو';

  @override
  String get repeatLast => 'پٔتیُم ورک آوٹ بیٚیہِ کٔرِو';

  @override
  String get emptyWorkout => 'خٲلی ورک آوٹ';

  @override
  String get emptyWorkoutNote => 'ورک آوٹ کَران کَران وَرزِشہٕ ژارِو';

  @override
  String get nextWorkout => 'پلانَس منٛز اَمہِ پَتہٕ';

  @override
  String get otherWorkouts => 'یا بیٛاکھ';

  @override
  String get plans => 'پلان';

  @override
  String get plansNote =>
      'یَتھ پلانَس پؠٹھ پَکُن چھُ، تَتھ پؠٹھ دَبٲوِو۔ تُہۍ ہیٚکِو پرٛیتھ پلان بَدلٲوِتھ۔';

  @override
  String get planFullBody => 'پوٗرٕ جِسٕم';

  @override
  String get planFullBodyNote =>
      'ہَفتَس منٛز 3 دۄہ، جِمَس منٛز۔ نَوؠن ہیٚچھَن والؠن خٲطرٕ جان شُروٗعات۔';

  @override
  String get planUpperLower => 'ہیٚریُم تہٕ بۄنیُم جِسٕم';

  @override
  String get planUpperLowerNote =>
      'ہَفتَس منٛز 4 دۄہ، جِمَس منٛز۔ تِمَن خٲطرٕ یِمَو کیٚنٛہہ ریتھ ٹریننگ کٔرمٕژ چھےٚ۔';

  @override
  String get planPushPull => 'پُش، پُل، زَنٛگہٕ';

  @override
  String get planPushPullNote =>
      'ہَفتَس منٛز 6 دۄہ، جِمَس منٛز۔ تِمَن خٲطرٕ یِمَن نِش تَجرُبہٕ تہٕ وَقت چھُ۔';

  @override
  String get planHome => 'گَرَس منٛز';

  @override
  String get planHomeNote =>
      'ہَفتَس منٛز 3 دۄہ، پَنُن جِسٕم، اَکھ بیک پیک تہٕ اَکھ کُرسی وَرتٲوِتھ۔';

  @override
  String get ownPlan => 'میون پَنُن پلان';

  @override
  String get ownPlanNote => 'پرٛیتھ وَرزِش پانہٕ ژارِو';

  @override
  String get sessionUpper => 'ہیٚریُم جِسٕم';

  @override
  String get sessionLower => 'بۄنیُم جِسٕم';

  @override
  String get sessionPush => 'پُش';

  @override
  String get sessionPull => 'پُل';

  @override
  String get sessionLegs => 'زَنٛگہٕ';

  @override
  String planFollowed(String name) {
    return 'وۄنۍ چھُ تُہُنٛد پلان: $name';
  }

  @override
  String get planStopped => 'تُہۍ چھِوٕ نہٕ وۄنۍ کُنہِ پلانَس پؠٹھ پَکان';

  @override
  String get planDeleted => 'پلان آو مِٹاونہٕ';

  @override
  String get deletePlan => 'پلان مِٹٲوِو';

  @override
  String get copyPlan => 'پلان کاپی کٔرِو';

  @override
  String copyName(String name) {
    return '$name (کاپی)';
  }

  @override
  String editPlan(String name) {
    return '$name بَدلٲوِو';
  }

  @override
  String get planName => 'ناو';

  @override
  String get workoutName => 'ناو';

  @override
  String get addWorkout => 'ورک آوٹ شٲمِل کٔرِو';

  @override
  String get removeWorkout => 'یہِ ورک آوٹ ہَٹٲوِو';

  @override
  String get workoutRemoved => 'ورک آوٹ آو ہَٹاونہٕ';

  @override
  String get addExercise => 'وَرزِش شٲمِل کٔرِو';

  @override
  String get exercises => 'وَرزِشہٕ';

  @override
  String get searchExercise => 'وَرزِش ژھانٛڈِو';

  @override
  String get noEquipment => 'سامانہٕ وَرٲے';

  @override
  String ownExercise(String name) {
    return '“$name” شٲمِل کٔرِو';
  }

  @override
  String get ownExerciseNote => 'پَنٕنۍ وَرزِش بَنٲوِتھ';

  @override
  String get ownExerciseMuscle => 'یہِ وَرزِش کَتھ مَسَلَس خٲطرٕ چھےٚ؟';

  @override
  String get ownExerciseKind => 'تُہۍ کیا لیکھِو؟';

  @override
  String get kindLoad => 'وَزَن';

  @override
  String get kindBody => 'لَٹہِ';

  @override
  String get kindHold => 'سیکَنڈ';

  @override
  String get kindCardio => 'مِنَٹ';

  @override
  String get muscleChest => 'سیٖنہٕ';

  @override
  String get muscleBack => 'تھَر';

  @override
  String get muscleShoulders => 'پھیٚکۍ';

  @override
  String get muscleBiceps => 'بایسیپس';

  @override
  String get muscleTriceps => 'ٹرایسیپس';

  @override
  String get muscleQuads => 'ران، برٛونٛہہ کِنۍ';

  @override
  String get muscleHamstrings => 'ران، پَتہٕ کِنۍ';

  @override
  String get muscleGlutes => 'گلوٗٹس';

  @override
  String get muscleCalves => 'پِنڈلی';

  @override
  String get muscleCore => 'کور';

  @override
  String get muscleCardio => 'کارڈِیو';

  @override
  String muscleAlso(String main, String others) {
    return '$main، مَدَد: $others';
  }

  @override
  String repsShort(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n لَٹہِ',
      one: '$n لَٹہِ',
    );
    return '$_temp0';
  }

  @override
  String secondsShort(String n) {
    return '$n سیکَنڈ';
  }

  @override
  String extraWeightShort(String weight) {
    return '⁦+$weight⁩';
  }

  @override
  String get extraWeight => 'اِضٲفی وَزَن';

  @override
  String setNumber(String n) {
    return 'سیٚٹ $n';
  }

  @override
  String rangeReps(String low, String high) {
    return '$low پؠٹھہٕ $high لَٹہِ';
  }

  @override
  String rangeSeconds(String low, String high) {
    return '$low پؠٹھہٕ $high سیکَنڈ';
  }

  @override
  String rangeMinutes(String low, String high) {
    return '$low پؠٹھہٕ $high مِنَٹ';
  }

  @override
  String get heavierNote =>
      'پٔتمہِ وِزِ کٔرِوٕ تۄہہِ پرٛیتھ سیٚٹَس منٛز سارِے لَٹہِ پوٗرٕ۔ اَز چھُ وَزَن رَژھاہ زیادٕ۔';

  @override
  String get addSet => 'سیٚٹ شٲمِل کٔرِو';

  @override
  String get deleteSet => 'یہِ سیٚٹ مِٹٲوِو';

  @override
  String get setDeleted => 'سیٚٹ آو مِٹاونہٕ';

  @override
  String exerciseRemoved(String name) {
    return '$name: ہَٹاونہٕ آو';
  }

  @override
  String removeExercise(String name) {
    return '$name ہَٹٲوِو';
  }

  @override
  String setDone(String n, String name, String amount) {
    return '$name، سیٚٹ $n، $amount';
  }

  @override
  String changeSet(String n, String name) {
    return '$name، سیٚٹ $n بَدلٲوِو';
  }

  @override
  String workoutSaved(String sets) {
    return 'ورک آوٹ گۄو محفوٗظ: $sets';
  }

  @override
  String get workoutNothing =>
      'کانٛہہ سیٚٹ آو نہٕ کَرنہٕ، توَے گۄو نہٕ کیٚنٛہہ محفوٗظ';

  @override
  String get workoutDeleted => 'ورک آوٹ آو مِٹاونہٕ';

  @override
  String get deleteWorkout => 'ورک آوٹ مِٹٲوِو';

  @override
  String get workoutNotInGoal =>
      'ٹریننگ منٛز خَرٕچ گٔمٕژ توانٲیی چھےٚ نہٕ تَتھ کھیٚنَس منٛز جَمع کَرنہٕ یِوان، یُس تُہۍ کھیٚتھ ہیٚکِو۔ تُہٕنٛدِس دۄہٕکِس ہَدَفَس منٛز چھےٚ ٹریننگ ہٕنٛدؠن دۄہَن خٲطرٕ جاے۔';

  @override
  String get workoutCare =>
      'ییٚلہِ کُنہِ جایہِ دَگ گَژھِ، رُکِو۔ اَگَر تُہۍ بیمار، زَخمی یا حامِلہٕ چھِوٕ، شُروٗع کَرنہٕ برٛونٛہہ پرٛژھِو ڈاکٹَرَس۔';

  @override
  String get workoutNoExercises => 'گۄڈنِچ وَرزِش شٲمِل کٔرِو';

  @override
  String get sets => 'سیٚٹ';

  @override
  String get least => 'کَم کھۄتہٕ کَم';

  @override
  String get most => 'زیادٕ کھۄتہٕ زیادٕ';

  @override
  String get workoutFailed => 'تُہٕنٛدۍ ورک آوٹ گٔیہِ نہٕ لوڈ۔';

  @override
  String get workoutGone => 'یہِ ورک آوٹ چھُ نہٕ وۄنۍ مَوجوٗد۔';

  @override
  String get trainingTitle => 'ٹریننگ';

  @override
  String trainingCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ورک آوٹ',
      one: '$n ورک آوٹ',
    );
    return '$_temp0';
  }

  @override
  String get setsPerWeek => 'ہَفتَس منٛز پرٛیتھ مَسَلٕکۍ سیٚٹ';

  @override
  String setsRangeNote(String low, String high) {
    return 'یِمہٕ زٕ لایِنہٕ چھےٚ $low پؠٹھہٕ $high تام سیٚٹ ہاوان، یۄس تُہٕنٛدِ خٲطرٕ جان مِقدار چھےٚ۔ یُس مَسَل صِرف مَدَد کَران چھُ، سُہ چھُ اۆڈ گَنٛزراونہٕ یِوان۔';
  }

  @override
  String muscleSets(String muscle, String sets) {
    return '$muscle: ہَفتَس منٛز $sets سیٚٹ';
  }

  @override
  String get progress => 'تَرَقی';

  @override
  String progressLoad(String unit) {
    return 'اَکہِ لَٹہِ زیادٕ کھۄتہٕ زیادٕ کوٗت وَزَن تُلِتھ ہیٚکِو، اَندازہٕ $unit منٛز';
  }

  @override
  String get progressReps => 'اَکِس سیٚٹَس منٛز زیادٕ کھۄتہٕ زیادٕ لَٹہِ';

  @override
  String get progressSeconds => 'ساروِے کھۄتہٕ زیوٗٹھ سیٚٹ، سیکَنڈَن منٛز';

  @override
  String get progressMinutes => 'ساروِے کھۄتہٕ زیوٗٹھ سیشن، مِنَٹَن منٛز';

  @override
  String get progressSoon =>
      'لایِن چھےٚ اَمہِ وَرزِشہِ ہٕنٛدِ دۄیِمہِ ورک آوٹہٕ پَتہٕ شُروٗع گَژھان۔';

  @override
  String get chooseExercise => 'وَرزِش';

  @override
  String progressWords(String n, String low, String high) {
    return '$n ورک آوٹ، $low پؠٹھہٕ $high تام';
  }

  @override
  String get weightMissing => 'وَزَن لیکھِو';

  @override
  String get checkIn => 'ہَدَفُک جٲیزٕ';

  @override
  String checkInFrom(String day) {
    return 'تُہٕنٛدِ ہَدَفُک بیٛاکھ جٲیزٕ چھُ $day دۄہہٕ۔';
  }

  @override
  String checkInNeeds(String days, String first, String second) {
    return 'پرٛیتھ دۄن ہَفتَن منٛز ہیٚکِ CaloLens وُچھِتھ زِ تُہُنٛد ہَدَف چھُ کٲم کَران کِنہٕ نہٕ۔ اَمہِ خٲطرٕ چھُ ضَروٗری زِ پٔتمؠن 14 دۄہَن منٛز آسَن 10 دۄہَن ہٕنٛدۍ کھیٚن دَرٕج (وُنۍ $days) تہٕ پرٛیتھ ہَفتَس منٛز 4 صُبحَن ہُنٛد وَزَن (وُنۍ $first تہٕ $second)۔';
  }

  @override
  String get checkInKeep => 'یِتھٕے پٲٹھۍ جٲری تھٲوِو';

  @override
  String get checkInLess => 'رَژھاہ کَم کھیٚیِو';

  @override
  String get checkInMore => 'رَژھاہ زیادٕ کھیٚیِو';

  @override
  String get checkInMove => 'رَژھاہ زیادٕ پَکِو';

  @override
  String get checkInMeet => 'گۄڈٕ ہَدَف پوٗرٕ کٔرِو';

  @override
  String get checkInNumbers => 'تُہٕنٛدۍ پٔتمۍ زٕ ہَفتہٕ';

  @override
  String checkInDown(String weight) {
    return 'اَکِس ہَفتَس منٛز گۄو تُہُنٛد اوسَط وَزَن $weight کَم۔';
  }

  @override
  String checkInUp(String weight) {
    return 'اَکِس ہَفتَس منٛز گۄو تُہُنٛد اوسَط وَزَن $weight زیادٕ۔';
  }

  @override
  String get checkInSame => 'تُہُنٛد اوسَط وَزَن روٗد تیوٗتُے۔';

  @override
  String checkInWaist(String length) {
    return 'تُہٕنٛز کَمَر چھےٚ $length کَم گٔمٕژ۔';
  }

  @override
  String get checkInWhyKeep =>
      'یہِ چھُ تُہٕنٛدِس ہَدَفَس سۭتۍ مِلان، توَے چھےٚ نہٕ کیٚنٛہہ تہِ بَدلاونٕچ ضَروٗرَت۔';

  @override
  String get checkInWhyStuck =>
      'تۄہہِ کۆروٕ ہَدَف پوٗرٕ، مگر اَمہِ سۭتۍ چھُ وَزَن بَراے نام کَم گَژھان۔ پروٹیٖن چھُ تیوٗتُے روزان، کاربز تہٕ چَربی چھِ رَژھاہ کَم گَژھان۔';

  @override
  String get checkInWhyGain =>
      'مَسَل یوٗت تیز ہُرِتھ ہیٚکَن، یہِ چھُ تَمہِ کھۄتہٕ تیز۔ پروٹیٖن چھُ تیوٗتُے روزان، کاربز تہٕ چَربی چھِ رَژھاہ کَم گَژھان۔';

  @override
  String get checkInWhyKeepLess =>
      'تُہۍ چھِوٕ وَزَن تَقریٖبَن یوٗتُے تھاوُن یَژھان۔ پروٹیٖن چھُ تیوٗتُے روزان، کاربز تہٕ چَربی چھِ رَژھاہ کَم گَژھان۔';

  @override
  String get checkInWhyFast =>
      'یہِ چھُ یوٗت تیز زِ مَسَل تہِ ہیٚکَن کَم گٔژھِتھ۔ رَژھاہ زیادٕ کھیٚن چھُ تِم بَچاونَس منٛز مَدَد کَران۔';

  @override
  String get checkInWhySlow =>
      'وارِیاہ مَسَل بَناونہٕ خٲطرٕ چھُ یہِ حَدٕ کھۄتہٕ زیادٕ سُست۔ رَژھاہ زیادٕ کھیٚن چھُ مَدَد کَران۔';

  @override
  String get checkInWhyMove =>
      'تُہُنٛد ہَدَف چھُ گۄڈَے ساروِے کھۄتہٕ کَم محفوٗظ مِقدارَس پؠٹھ۔ دۄہَس تَقریٖبَن 2,000 قَدَم زیادٕ پَکنٕچ کوٗشِش کٔرِو، یا ہَفتَس منٛز دۄیہِ لَٹہِ 30 مِنَٹ آرامہٕ سان پَکِو۔';

  @override
  String checkInWhyMeet(String eaten, String goal) {
    return 'تُہۍ ٲسِوٕ دۄہَس ⁦$eaten kcal⁩ کھیوان، تہٕ تُہُنٛد ہَدَف چھُ $goal۔ ہَدَف بَدلاونہٕ برٛونٛہہ کٔرِو زٕ ہَفتہٕ اَتھ زیادٕ نَزدیٖکھ یِنٕچ کوٗشِش۔';
  }

  @override
  String get checkInAverage => 'اوسَط وَزَن';

  @override
  String checkInWeights(String before, String after) {
    return 'گۄڈٕ $before، پَتہٕ $after';
  }

  @override
  String get checkInEaten => 'تۄہہِ کھیۆوٕ دۄہَس';

  @override
  String get checkInUses => 'تُہُنٛد جِسٕم چھُ دۄہَس خَرٕچ کَران، تَقریٖبَن';

  @override
  String checkInSet(String kcal) {
    return 'ہَدَف ⁦$kcal kcal⁩ تھٲوِو';
  }

  @override
  String get checkInStay => 'میون ہَدَف یوٗتُے تھٲوِو';

  @override
  String get checkInNote =>
      'یہِ تۄہہِ دَرٕج کۆروٕ، تَمہِ پؠٹھہٕ یَتھی فونَس پؠٹھ حِساب کۆرمُت۔ یہِ چھُ اَندازہٕ، طِبی مَشوَرٕ نہٕ۔';

  @override
  String get waistAdd => 'پَنٕنہِ کَمرِ ہُنٛد ماپ شٲمِل کٔرِو';

  @override
  String get waistNote =>
      'مَردَن خٲطرٕ ناف پؠٹھ، زَنانَن خٲطرٕ ساروِے کھۄتہٕ زٲوِجہِ جایہِ۔ صُبحَس، ریتَس منٛز اَکہِ یا دۄیہِ لَٹہِ۔';

  @override
  String waistSaved(String length) {
    return 'کَمرِ ہُنٛد ماپ گۄو محفوٗظ: $length';
  }

  @override
  String waistOn(String length, String day) {
    return '$length، $day';
  }

  @override
  String learnedKcal(String kcal) {
    return 'اَتھ منٛز چھِ دۄہَس ⁦$kcal kcal⁩ شٲمِل، یِم ہَدَفٕکِس جٲیزَس منٛز لَبنہٕ آیہِ۔';
  }

  @override
  String get guides => 'گایِڈ';

  @override
  String get guide => 'گایِڈ';

  @override
  String get guidesIntro =>
      'کھیٚنَس تہٕ ٹریننگ مُتعلِق لۆکٕٹۍ مَضموٗن، تِمَن تَحقیٖقَن سان یِمَن پؠٹھ یِم مَبنی چھِ۔';

  @override
  String guideMinutes(String n) {
    return 'پَرنُک وَقت: $n مِنَٹ';
  }

  @override
  String get guideStudies => 'یِمَن تَحقیٖقَن پؠٹھ یہِ مَبنی چھُ';

  @override
  String get guideNext => 'اَمہِ پَتہٕ';

  @override
  String get guideBoth => 'چَربی کَم کٔرِو تہٕ مَسَل بَنٲوِو';

  @override
  String get guideCalories => 'کیلوری کِتھہٕ پٲٹھۍ چھِ کٲم کَران';

  @override
  String get guideProtein => 'ہِنٛدوستٲنِس کھیٚنَس منٛزٕ پروٹیٖن';

  @override
  String get guideCarbsFat => 'کاربز تہٕ چَربی';

  @override
  String get guideAround => 'ورک آوٹہٕ برٛونٛہہ تہٕ پَتہٕ کھیٚن';

  @override
  String get guideTraining => 'ٹریننگ کِتھہٕ پٲٹھۍ کَرٕنۍ';

  @override
  String get guideCardio => 'کارڈِیو تہٕ قَدَم';

  @override
  String get guideSleep => 'نیٚنٛدٕر تہٕ ذِہنی دَباو';

  @override
  String get guideSupplements => 'سَپلیٖمَنٹ';

  @override
  String get guideProgress => 'تَرَقی مینٕنۍ';

  @override
  String get guidesNote => 'کھیٚن، ٹریننگ، نیٚنٛدٕر تہٕ بیٚیہِ وارِیاہ';

  @override
  String get foodPictures => 'کھیٚن چیٖزَن ہٕنٛدۍ فوٹو ڈاونلوڈ کٔرِو';

  @override
  String get foodPicturesNote =>
      'لۆکٕٹۍ فوٹو چھِ اِکہِ وَٹہٕ یِوان، توَے چھُ نہٕ کٲنٛسہِ پَتاہ لَگان زِ تُہۍ کیا چھِوٕ کھیوان۔ بۆڈ فوٹو چھُ تیٚلہِ لوڈ گَژھان، ییٚلہِ تُہۍ کانٛہہ کھیٚن چیٖز کھولان چھِوٕ۔';

  @override
  String pictureBy(String author, String licence) {
    return 'فوٹو: $author، $licence';
  }

  @override
  String get pictureCredits => 'فوٹو کٔمۍ تُلۍ';

  @override
  String get pictureCreditsIntro =>
      'یِم فوٹو چھِ Wikimedia Commons کیَو رَضاکارَو نِشہِ یِوان۔ یِم چھِ لۆکٕٹۍ کَرنہٕ آمٕتۍ، تہٕ کیٚنٛژَن ہٕنٛدۍ کِنارٕ چھِ ژَٹنہٕ آمٕتۍ۔ لایسَنس وُچھنہٕ خٲطرٕ اَکِس پؠٹھ دَبٲوِو۔';

  @override
  String get leavesFood => 'تُہۍ کَمہِ کھیٚن چیٖزُک فوٹو کھولان چھِوٕ';

  @override
  String get foodDatabase => 'کھیٚن چیٖزَن ہُنٛد ڈیٹابیس';

  @override
  String get foodDatabaseNote =>
      'پرٛیتھ کھیٚن چیٖز، تَمٕکۍ نَمبَر تہٕ تَمیُک فوٹو';

  @override
  String get allFoods => 'سٲری کھیٚن چیٖز';

  @override
  String foodCount(int count, String shown) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$shown کھیٚن چیٖز',
      one: '$count کھیٚن چیٖز',
    );
    return '$_temp0';
  }

  @override
  String get foodSources => 'ذٔریعہٕ';

  @override
  String get foodSourcesNote =>
      'ییٚلہِ دۄن ذٔریعَن منٛز کُنے کھیٚن چیٖز آسِ، تَلاش چھےٚ تَمیُک ہاوان یُس ہیوٚر چھُ۔ تُہٕنٛدۍ دَرٕج کٔرؠمٕتۍ کھیٚن چھِ تِتھے پٲٹھۍ روزان۔';

  @override
  String get yourFoods => 'تُہٕنٛدۍ کھیٚن چیٖز';

  @override
  String get yourFoodsNote => 'ہَمیشہٕ آن، ہَمیشہٕ گۄڈٕ';

  @override
  String get indianDishes => 'ہِنٛدوستٲنۍ پَکوان';

  @override
  String get packagedFoods => 'پیکٹ وٲلۍ کھیٚن چیٖز';

  @override
  String get sourceUsdaLong => 'USDA کھیٚن ڈیٹا';

  @override
  String moveUp(String name) {
    return '$name ہیوٚر کٔرِو';
  }

  @override
  String moveDown(String name) {
    return '$name بۄن کٔرِو';
  }

  @override
  String get pictures => 'فوٹو';

  @override
  String get picturesAll => 'سٲری فوٹو یَتھ فونَس پؠٹھ تھٲوِو';

  @override
  String picturesAllNote(String mb) {
    return '⁦$mb MB⁩، Wi-Fi پؠٹھ چھُ بِہتَر۔ نٔوۍ فوٹو یِن پانے۔';
  }

  @override
  String picturesComing(String here, String total) {
    return '$total منٛزٕ وٲتۍ $here';
  }

  @override
  String picturesHere(String total, String mb) {
    return 'سٲری $total وٲتۍ، ⁦$mb MB⁩';
  }

  @override
  String get picturesStopped =>
      'ڈاونلوڈ رُکیوو۔ پَنُن اِنٹرنیٹ وُچھِو، تہٕ بیٚیہِ کوٗشِش کٔرِو۔';

  @override
  String get picturesLook => 'نٔوۍ فوٹو ژھانٛڈِو';

  @override
  String get picturesFresh => 'نٔوۍ فوٹو وٲتۍ';

  @override
  String get picturesSame => 'تۄہہِ نِشہِ چھِ ساروِے کھۄتہٕ نٔوۍ فوٹو';

  @override
  String get picturesFailed => 'فوٹو گٔیہِ نہٕ لوڈ۔ پَنُن اِنٹرنیٹ وُچھِو۔';

  @override
  String get picturesDelete => 'بٔڈۍ فوٹو مِٹٲوِو';

  @override
  String get picturesDeleted => 'بٔڈۍ فوٹو آیہِ مِٹاونہٕ';

  @override
  String get nutrientsShown => 'ہاونہٕ خٲطرٕ غِذٲیی اَجزا';

  @override
  String get nutrientsShownNote =>
      'پروٹیٖن، کاربز تہٕ چَربی ہٕنٛدِ عَلاوٕ۔ یِمَو منٛزٕ کیٚنٛژَن ہُنٛد ڈیٹا چھُ نہٕ وارِیاہَن کھیٚن چیٖزَن منٛز۔';

  @override
  String get sugar => 'کھَنٛڈ';

  @override
  String get satFat => 'سیچوریٹِڈ چَربی';

  @override
  String get sodium => 'سوڈِیَم';

  @override
  String get filter => 'فِلٹَر';

  @override
  String get filterAll => 'سٲری';

  @override
  String get filterEdited => 'بَدلٲوؠمٕتۍ';

  @override
  String get filterHidden => 'کھٔٹِتھ';

  @override
  String filtersOn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count فِلٹَر',
      one: '$count فِلٹَر',
    );
    return '$_temp0';
  }

  @override
  String get filterClear => 'فِلٹَر ہَٹٲوِو';

  @override
  String filterShow(int count, String shown) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$shown کھیٚن چیٖز ہٲوِو',
      one: '$count کھیٚن چیٖز ہٲوِو',
      zero: 'کانٛہہ کھیٚن چیٖز نہٕ',
    );
    return '$_temp0';
  }

  @override
  String get foodKind => 'کھیٚن چیٖزٕچ قِسٕم';

  @override
  String get foodSource => 'ذٔریعہٕ';

  @override
  String get foodOrder => 'تَرتیٖب';

  @override
  String get orderName => 'ناو';

  @override
  String get orderKcal => 'ساروِے کھۄتہٕ زیادٕ کیلوری';

  @override
  String get orderProtein => 'ساروِے کھۄتہٕ زیادٕ پروٹیٖن';

  @override
  String get kindFlatbread => 'روٹی تہٕ ڈوسا';

  @override
  String get kindBread => 'ڈَبَل روٹی';

  @override
  String get kindGrain => 'بَتہٕ تہٕ اَناج';

  @override
  String get kindCurry => 'دال تہٕ کَری';

  @override
  String get kindMeat => 'ماز';

  @override
  String get kindFish => 'گاڈٕ';

  @override
  String get kindEgg => 'ٹھوٗل';

  @override
  String get kindDairy => 'دۄد تہٕ زامُت دۄد';

  @override
  String get kindVegetable => 'سَبزی';

  @override
  String get kindFruit => 'میوٕ';

  @override
  String get kindNut => 'ڈرٛاے فروٗٹ تہٕ بیول';

  @override
  String get kindSweet => 'مِٹھٲے';

  @override
  String get kindSnack => 'سنیکس';

  @override
  String get kindFastFood => 'فاسٹ فوڈ';

  @override
  String get kindHotDrink => 'چاے تہٕ کافی';

  @override
  String get kindDrink => 'کولڈ ڈرِنٛکس';

  @override
  String get kindFat => 'تیٖل تہٕ گیَو';

  @override
  String get kindOther => 'باقی';

  @override
  String get noFoodsHere => 'ییٚتہِ چھُ نہٕ کیٚنٛہہ';

  @override
  String get noFoodsYours =>
      'یِم کھیٚن چیٖز تُہۍ پانہٕ شٲمِل کٔرِو، تِم آسَن ییٚتہِ۔';

  @override
  String get noFoodsEdited =>
      'کانٛہہ تہِ کھیٚن چیٖز کھولِو تہٕ اَمٕکۍ نَمبَر، ناو یا فوٹو بَدلاونہٕ خٲطرٕ “کھیٚن چیٖز بَدلٲوِو” پؠٹھ دَبٲوِو۔';

  @override
  String get noFoodsFavourites =>
      'کُنہِ کھیٚن چیٖزٕ کِس تارکَس پؠٹھ دَبٲوِو، تیٚلہِ میلہِ سُہ ییٚتہِ۔';

  @override
  String get noFoodsHidden =>
      'یِم کھیٚن چیٖز تُہۍ کھٔٹِو، تِم چھِ پرٛیتھ فِہرِستہِ تہٕ تَلاشہٕ منٛزٕ ہَٹان، تہٕ ییٚتہِ روزان۔';

  @override
  String get noFoodsFilter =>
      'کانٛہہ کھیٚن چیٖز میوٗل نہٕ۔ کَم فِلٹَر یا بیٛاکھ لَفٕظ وَرتٲوِو۔';

  @override
  String get noData => 'ڈیٹا نہٕ';

  @override
  String get hideFood => 'کھٔٹِو';

  @override
  String get unhideFood => 'بیٚیہِ ہٲوِو';

  @override
  String get foodHidden =>
      'کھیٚن چیٖز آو کھَٹنہٕ۔ دَرٕج کٔرؠمٕتۍ کھیٚن چھِ روزان۔';

  @override
  String get foodShown => 'کھیٚن چیٖز آو واپَس';

  @override
  String get addToMeal => 'کھیٚنَس منٛز شٲمِل کٔرِو';

  @override
  String get backToOriginal => 'اَصٕل واپَس اَنِو';

  @override
  String get originalBack => 'اَصٕل آو واپَس';

  @override
  String get similarFood => 'اَتھ ہیُو کھیٚن چیٖز';

  @override
  String updateOldMeals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count پرٛانؠن کھیٚنَن منٛز چھِ اَلَگ نَمبَر۔',
      one: '$count پرٛانِس کھیٚنَس منٛز چھِ اَلَگ نَمبَر۔',
    );
    return '$_temp0';
  }

  @override
  String get updateOldMealsYes => 'اَپڈیٹ کٔرِو';

  @override
  String oldMealsUpdated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count کھیٚن آیہِ اَپڈیٹ کَرنہٕ',
      one: '$count کھیٚن آو اَپڈیٹ کَرنہٕ',
    );
    return '$_temp0';
  }

  @override
  String get picture => 'فوٹو';

  @override
  String get pictureTake => 'فوٹو تُلِو';

  @override
  String get pictureChoose => 'ایپِ منٛزٕ ژارِو';

  @override
  String get pictureNone => 'کانٛہہ فوٹو نہٕ';

  @override
  String get pictureUsual => 'عام فوٹو';

  @override
  String get pictureYours => 'تُہُنٛد فوٹو';

  @override
  String get searchPictures => 'فوٹو ژھانٛڈِو';

  @override
  String get searchPackaged => 'پیکٹ وٲلۍ کھیٚن چیٖز آن لاین ژھانٛڈِو';

  @override
  String get searchPackagedNote =>
      'صِرف یہِ لَفٕظ چھُ Open Food Facts کُن گَژھان';

  @override
  String packagedNone(String query) {
    return 'Open Food Facts منٛز چھُ نہٕ “$query” خٲطرٕ کانٛہہ تیُتھ پروڈَکٹ یَمیُک ڈیٹا مُکَمَل آسِ۔';
  }

  @override
  String get packagedBusy =>
      'Open Food Facts پؠٹھ چھےٚ وُنۍ حَدٕ کھۄتہٕ زیادٕ تَلاش سَپدان۔ اَکھ مِنَٹ پرٛٲرِتھ کٔرِو بیٚیہِ کوٗشِش۔';

  @override
  String get ukBody =>
      'وارِیاہ کھیٚن چیٖز چھِ McCance and Widdowson’s Composition of Foods پؠٹھہٕ یِوان، یُس برطانیہٕ چہِ حکوٗمَتِ شایع کۆرمُت چھُ۔ اَتھ منٛز چھےٚ پَبلِک سیکٹَرٕچ معلوٗمات، یۄسہٕ Open Government Licence v3.0 لایسَنسَس تَحَت چھےٚ۔ برطانیہ چھُ نہٕ یَمہِ ایپِ ہٕنٛز تٲیید کَران۔ اَمہِ ڈیٹا کؠن کاربزَن منٛز چھُ نہٕ فایبَر شٲمِل، USDA کؠن کاربزَن منٛز چھُ شٲمِل۔';

  @override
  String howToDo(String name) {
    return '$name کِتھہٕ پٲٹھۍ کَرُن';
  }

  @override
  String figureOf(String name, String muscles) {
    return '$name ہٕنٛز تَصویر۔ $muscles۔';
  }

  @override
  String get worksMost => 'ساروٕے کھۄتہٕ زیادٕ کٲم';

  @override
  String get helps => 'مَدَد';

  @override
  String get youNeed => 'کیٛاہ چھُ ضروٗری';

  @override
  String get gearDumbbell => 'ڈَمبَل';

  @override
  String get gearBarbell => 'باربیل';

  @override
  String get gearMachine => 'مَشیٖن یا کیبَل';

  @override
  String get stopFigure => 'حَرکَت رُکٲوِو';

  @override
  String get playFigure => 'حَرکَت ہٲوِو';

  @override
  String get figureStart => 'شُروٗع';

  @override
  String get figureEnd => 'اَنٛد';

  @override
  String get tipsUnchecked =>
      'تَصویر تہٕ مَشوَرٕ چھِ CaloLens اَن بَنٲوِمٕتۍ۔ وُنۍ تام چھےٚ نہٕ کٲنٛسہِ ٹرینَرَن یِمَن ہٕنٛز جانٛچ کٔرمٕژ۔';

  @override
  String get tipsInEnglish =>
      'مَشوَرٕ چھِ وُنۍ صِرف اَنٛگریٖزی تہٕ ہِنٛدی منٛز۔';

  @override
  String get logScan => 'سکین';

  @override
  String get scanTitle => 'پیکٹ سکین کٔرِو';

  @override
  String get scanPoint => 'بارکوڈ یا غِذٲیی ٹیبَل';

  @override
  String get scanPointTable => 'کیمرٕ غِذٲیی ٹیبَلَس کُن کٔرِو';

  @override
  String get scanReading => 'ٹیبَل چھُ پَرنہٕ یِوان، فون مَہ ہِلٲوِو';

  @override
  String get scanReadingPhoto => 'فوٹو چھُ پَرنہٕ یِوان';

  @override
  String get scanReadTable => 'اَمہِ بَدلہٕ پٔرِو ٹیبَل';

  @override
  String get scanNowTable => 'وۄنۍ غِذٲیی ٹیبَل';

  @override
  String get scanNotFound =>
      'Open Food Facts منٛز چھُ نہٕ یہِ بارکوڈ وُنہِ۔ کیمرٕ غِذٲیی ٹیبَلَس کُن کٔرِو۔ پَتہٕ روزِ یہِ کھیٚن چیٖز تُہُنٛد، بیٚیہِ اِستِعمال کَرنہٕ خٲطرٕ۔';

  @override
  String get scanNoValues =>
      'Open Food Facts منٛز چھُ یہِ پروڈَکٹ، مگر اَمٕکۍ غِذٲیی نَمبَر چھِ نہٕ یا چھِ غَلَط۔ کیمرٕ پیکٹہٕ کِس غِذٲیی ٹیبَلَس کُن کٔرِو۔';

  @override
  String get scanTableOffline =>
      'یا کٔرِو کیمرٕ غِذٲیی ٹیبَلَس کُن۔ یہِ چھُ اِنٹرنیٹ وَرٲے تہِ چَلان۔';

  @override
  String get scanType => 'نَمبَر لیکھِو';

  @override
  String get scanUnclear => 'ٹیبَل چھُ پَرُن مُشکِل';

  @override
  String get scanUnclearTip =>
      'فون تھٲوِو نَزدیٖکھ تہٕ سیوٚد، چَمَک نِشہِ دوٗر۔';

  @override
  String scanMissing(String names) {
    return 'میوٗل نہٕ: $names۔';
  }

  @override
  String get scanNoTable => 'غِذٲیی ٹیبَل میوٗل نہٕ';

  @override
  String get scanNoTableTip =>
      'فوٹوہَس منٛز گَژھِ پوٗرٕ ٹیبَل آسُن، اَنٛگریٖزی منٛز تہٕ صاف۔';

  @override
  String scanReadWith(String provider) {
    return '$provider سۭتۍ پَرناوِو';
  }

  @override
  String scanAsking(String provider) {
    return '$provider چھُ ٹیبَل پَران';
  }

  @override
  String get scanTableRead => 'ٹیبَل آو پَرنہٕ';

  @override
  String get scanNumber => 'یا بارکوڈ لیکھِو';

  @override
  String get scanAgain => 'بیٚیہِ سکین کٔرِو';

  @override
  String get scanTableOpen => 'نَمبَر وُچھنہٕ خٲطرٕ دَبٲوِو۔';

  @override
  String get scanPrivacy =>
      'ٹیبَل چھِ یَتھی فونَس پؠٹھ پَرنہٕ یِوان۔ صِرف بارکوڈ نَمبَر چھُ سوزنہٕ یِوان، Open Food Facts کُن۔ اَمیُک ڈیٹا چھُ رَضاکارَو نِشہِ یِوان، توَے وُچھِو یہِ لیبَلَس سۭتۍ مِلٲوِتھ۔';

  @override
  String get scanRowNote => 'غِذٲیی ٹیبَلہٕ پؠٹھہٕ چھُ یہِ فارم بَران';

  @override
  String get labelPhoto => 'غِذٲیی ٹیبَل';

  @override
  String get labelPhotoOpen => 'غِذٲیی ٹیبَلُک فوٹو، کھولِو';

  @override
  String get labelCompare => 'نَمبَر وُچھِو فوٹوہَس سۭتۍ مِلٲوِتھ۔';

  @override
  String labelDoubts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'فوٹوہَس سۭتۍ وُچھِو مِلٲوِتھ۔ $count نَمبَر چھِ وُچھٕنۍ۔',
      one: 'فوٹوہَس سۭتۍ وُچھِو مِلٲوِتھ۔ 1 نَمبَر چھُ وُچھُن۔',
    );
    return '$_temp0';
  }

  @override
  String get labelCheck => 'وُچھِو';

  @override
  String get labelNotRead => 'آو نہٕ پَرنہٕ۔ لیکھِو۔';

  @override
  String get hundredMl => '⁦100 ml⁩';

  @override
  String get frontPhoto => 'برٛونٛہمہِ طَرفُک فوٹو';

  @override
  String get frontNoName =>
      'ناو ہیۆک نہٕ پَرنہٕ یِتھ۔ یہِ فوٹو چھُ وۄنۍ اَمہِ کھیٚن چیٖزٕچ تَصویٖر۔';

  @override
  String get units => 'ماپنٕکۍ یوٗنِٹ';

  @override
  String get unitsMetric => 'میٹرِک';

  @override
  String get unitsUs => 'امریکی';

  @override
  String get lockBackup => 'خُفیہ جُملہٕ سۭتۍ کٔرِو لاک';

  @override
  String get lockBackupOn =>
      'یَس خُفیہ جُملہٕ پَتاہ آسہِ، صِرف سُہ ہیٚکہِ فایِل کھوٗلِتھ۔';

  @override
  String get lockBackupOff => 'یَس نِش فایِل آسہِ، سُہ ہیٚکہِ یہِ پٔرِتھ۔';

  @override
  String get backupPhotos => 'کھیٚنٕکۍ فوٹو تہِ رٔلٲوِو';

  @override
  String backupPhotosNote(int count, String size) {
    return '$count فوٹو، تَقریٖبَن $size';
  }

  @override
  String get backupNoPhotos => 'وُنہِ چھُ نہٕ کھیٚنُک کانٛہہ فوٹو تھاونہٕ آمُت';

  @override
  String get backupSaving => 'محفوٗظ چھُ یِوان کَرنہٕ';

  @override
  String backupSavedOpen(String file) {
    return '$file\nیہِ تھٲوِو محفوٗظ جایہِ۔ یَس نِش یہِ آسہِ، سُہ ہیٚکہِ یہِ پٔرِتھ۔';
  }

  @override
  String photosRestored(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count فوٹو آے واپَس پَنٕنِس کھیٚنَس سۭتۍ۔',
      one: '1 فوٹو آو واپَس پَنٕنِس کھیٚنَس سۭتۍ۔',
    );
    return '$_temp0';
  }

  @override
  String get startSkip => 'ترٛٲوِو';

  @override
  String get startNext => 'برٛونٛہہ';

  @override
  String get startNotNow => 'وُنۍ نہٕ';

  @override
  String get startLater => 'پَتہٕ';

  @override
  String startPageOf(int n, int all) {
    return '$all مَنٛزٕ صَفہٕ $n';
  }

  @override
  String get startSkipped =>
      'تُہٕنٛدۍ جَواب چھِ مَحفوٗظ۔ سیٹنگز مَنٛزٕ ہیٚکِو کُنہِ تہِ وِزِ برٛونٛہہ پٔکِتھ۔';

  @override
  String get typeNumber => 'لیٚکھنہٕ خٲطرٕ دَبٲوِو';

  @override
  String get startHello => 'آداب۔';

  @override
  String get startHelloNote =>
      'أسۍ چھِ ترٛےٚ نۄقطہٕ تہٕ سانۍ چھِ کینٛہہ سَوال۔ تُہۍ ہیٚکِو پرٛیتھ جَواب پَتہٕ بَدلٲوِتھ۔';

  @override
  String get startHaveBackup => 'مےٚ نِش چھُ بیک اَپ';

  @override
  String get startPlate => 'تُہنٛزِ پلیٹہِ منٛز کیٛا چھُ؟';

  @override
  String get startPlateNote =>
      'کینٛژَن چیٖزَن پؠٹھ دَبٲوِو۔ چاے تہِ چھےٚ گَنزرنہٕ یِوان۔ مٲفی۔';

  @override
  String startPlateAdd(String food, String kcal) {
    return 'پلیٹہِ منٛز تھٲوِو: $food، ⁦$kcal kcal⁩';
  }

  @override
  String get startPlateOff => 'ٲخری چیٖز ہَٹٲوِو';

  @override
  String get startAte => 'مےٚ چھُ پٔزۍ یہِ کھیوٚمُت';

  @override
  String get startPlaying => 'صِرف اوس کھیل';

  @override
  String get startAteSaved => 'یہِ چھُ تُہنٛزِ ڈایریِہ منٛز۔';

  @override
  String get startKitchen => 'کُس چوکہٕ چھُ گَرٕ ہیوٗ باسان؟';

  @override
  String get startKitchenNote =>
      'یَمہِ سۭتۍ چھےٚ تُہُنٛد کھیٚن پَرزناوَنَس منٛز مَدَد میلان۔ باقی سورُے تہِ کھیٚیِو۔';

  @override
  String get startBothKitchens => 'دۄشوَے';

  @override
  String get startAge => 'تُہٕنٛز وٲنٛس کٔژ چھےٚ؟';

  @override
  String get startAgeNote => 'کیک چھُ صِرف سَجاوَٹہِ خٲطرٕ۔';

  @override
  String get startYoung =>
      'کیلوری کیلکولیٹَر چھُ صِرف بالِغَن خٲطرٕ، اَوَے چھِ أسۍ تِم سَوال ترٛاوان۔ باقی سورُے چھُ تُہنٛدِ خٲطرٕ تہِ۔';

  @override
  String get startHeight => 'تُہُنٛد قَد کوٗت چھُ؟';

  @override
  String get startHeightNote => 'پرٛیتھ لَمحہٕ بیٚیہِ تھوٚد۔';

  @override
  String get startWeight => 'تُہُنٛد وَزَن کوٗت چھُ؟';

  @override
  String get startWeightNote => 'شُروٗ کرنہٕ خٲطرٕ اَکھ نَمبَر، بَس یوٗتُے۔';

  @override
  String get startFat => 'تہٕ جِسمٕچ چَربی؟';

  @override
  String get startFatNote =>
      'اَنٛدازٕ چھُ کٲفی۔ یَمہِ سۭتۍ چھےٚ صٔحیح پروٹین طَے کَرنَس منٛز مَدَد میلان۔';

  @override
  String get startFatEstimate => 'اَنٛدازٕ کٔرِو';

  @override
  String get startFatChoose => 'ژٲرِو یا میٖنِو';

  @override
  String get startMove => 'تُہۍ کوٗتاہ چھِوٕ پَکان پھیران؟';

  @override
  String get startTraining => 'تُہۍ چھِوا ویٹ ٹریننگ کَران؟';

  @override
  String get startTrainingNote =>
      'سَبزی ہٕنٛدۍ تھیلہٕ چھِ نہٕ گَنزرنہٕ یِوان۔ وُنۍ تام۔';

  @override
  String startTrainingDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'ہَفتَس منٛز $days دۄہ',
      zero: 'وُنۍ کینٛس نہٕ',
    );
    return '$_temp0';
  }

  @override
  String get startPlan => 'ورک آوُٹ پلان گَژھیا؟';

  @override
  String get startPlanNote => 'یہِ چھُ وَنان زِ کَمہِ دۄہہٕ کیٛا چھُ کَرُن۔';

  @override
  String get startPlanFits => 'تُہنٛدیَن دۄہَن مُطٲبِق';

  @override
  String get startPlanTake => 'یہِ پلان اَپنٲوِو';

  @override
  String get startNoPlan => 'کانٛہہ پلان نہٕ';

  @override
  String get startAim => 'تُہۍ کیٛا چھِوٕ یَژھان؟';

  @override
  String get startOwnNumber => 'مےٚ چھُ پَنُن نَمبَر';

  @override
  String get startCalculate => 'میٛانہِ خٲطرٕ کٔرِو حِساب';

  @override
  String get startOwnNote => 'عام دۄہہٕ یِژٕ کیلوری تُہۍ کھیٚنہِ یَژھان چھِوٕ۔';

  @override
  String get startGoal => 'تُہُنٛد دۄہ أکِس نَمبَرَس منٛز';

  @override
  String get startApp => 'پَنُن بَنٲوِو';

  @override
  String get startAppNote => 'ترٛےٚ سوِچ، پرٛیتھ نۄقطَس اَکھ۔';

  @override
  String get startLock => 'بیک اَپ فایلہٕ کٔرِو لاک';

  @override
  String get startAi => 'ؤنِو یا فوٹو تُلِو';

  @override
  String get startAiNote =>
      'أکِس جُملَس یا فوٹو پؠٹھہٕ چھُ کھیٚن دَرٕج گَژھان۔ اَمہِ خٲطرٕ چھےٚ کُنہِ AI خٕدمَتٕچ کُنٛز ضروٗری۔ تَتھ چھُ صِرف تی میلان یہِ تُہۍ سوزان چھِوٕ۔';

  @override
  String get startAiConnect => 'جوڑِو';

  @override
  String startAiConnected(String name) {
    return '$name آو جوڑنہٕ۔';
  }

  @override
  String get startReady => 'سورُے تَیار۔';

  @override
  String get startReadyNote => 'نۄقطہٕ کَرَن وۄنۍ ہَنا آرام۔ تُہۍ کٔرِو شُروٗ۔';

  @override
  String get startNoGoal => 'وُنۍ چھُ نہٕ کانٛہہ ہَدَف۔ یہِ میلہِ سیٹنگز منٛز۔';

  @override
  String get startAgain => 'شُروٗعات بیٚیہِ چَلٲوِو';

  @override
  String get startAgainNote =>
      'تُہٕنٛدۍ جَواب آسَن بٔرِتھ تہٕ تُہُنٛد کھیٚن روزِ تِتھُے۔';

  @override
  String get logHoldTip =>
      'مَشوَرٕ: جَلدی ژارنہٕ خٲطرٕ تھٲوِو “دَرٕج کٔرِو” دَبٲوِتھ تہٕ اۆنٛگٕج نِیِو ہیۆر کُن۔';

  @override
  String get notifications => 'نوٹِفِکیشَن';

  @override
  String get notificationsOff => 'سورُے بَنٛد';

  @override
  String get notificationsNote => 'کھیٚن، ورک آوٹ، وَزَن تہٕ بیک اَپ';

  @override
  String get notificationsIntro =>
      'یاد دِہٲنی چھےٚ یَتھی فونَس پؠٹھ بَنان۔ اَتھ منٛز چھُ نہٕ زانٛہہ ہاونہٕ یِوان زِ تۄہہِ کیا کھیۆوٕ یا تُہُنٛد وَزَن کوٗت چھُ۔';

  @override
  String get remindMeals => 'کھیٚن یِم وُنہِ دَرٕج چھِ نہٕ';

  @override
  String get remindMealsNote => 'صِرف اَگَر کھیٚن وُنہِ خٲلی آسہِ';

  @override
  String remindAt(String time) {
    return '⁦$time⁩ بَجہِ';
  }

  @override
  String remindUsual(String time) {
    return '⁦$time⁩ بَجہِ، تُہٕنٛدِ عام وَقتہٕ پَتہٕ';
  }

  @override
  String get remindNever => 'تُہۍ چھِوٕ نہٕ یہِ کھیٚن دَرٕج کَران';

  @override
  String get remindFollow => 'میٲنِس عام وَقتَس مُطٲبِق تھٲوِو';

  @override
  String get remindWorkout => 'ورک آوٹٕکۍ دۄہ';

  @override
  String get remindWorkoutNote => 'تُہٕنٛدِ پلانٕکؠن دۄہَن';

  @override
  String get remindNoPlan =>
      'ییٚلہِ تُہۍ کُنہِ پلانَس پؠٹھ پَکِو، تیٚلہِ گَژھِ شُروٗع';

  @override
  String get remindRest => 'وَقفہٕ خَتٕم گَژھنَس پؠٹھ';

  @override
  String get remindRestNote =>
      'دۄن سیٚٹَن دَرمِیان اِشارٕ، سکریٖن بَنٛد ٲسِتھ تہِ';

  @override
  String get remindRestOpen =>
      'صِرف ییٚلہِ ایپ کھُلِتھ آسہِ۔ سکریٖن بَنٛد ٲسِتھ تہِ اِشارٕ میلنہٕ خٲطرٕ چھےٚ فونَس منٛز ٹھیٖک وَقتَس پؠٹھ اِشارٕ دِنٕچ اِجازَت ضَروٗری۔';

  @override
  String get remindAllow => 'اِجازَت دِیِو';

  @override
  String get remindWeight => 'ہَفتَس منٛز اَکہِ لَٹہِ وَزَن';

  @override
  String get remindWeightNote =>
      'صِرف اَگَر 7 دۄہَو پؠٹھہٕ وَزَن آسہِ نہٕ کۆرمُت';

  @override
  String get remindCheckIn => 'پرٛیتھ دۄن ہَفتَن منٛز ہَدَفُک جٲیزٕ';

  @override
  String get remindCheckInNote => 'صِرف اَگَر کٲفی کھیٚن تہٕ وَزَن دَرٕج آسَن';

  @override
  String get remindBackup => 'ریتَس منٛز اَکہِ لَٹہِ بیک اَپ';

  @override
  String get remindBackupNote =>
      'صِرف اَگَر پٔتمہِ بیک اَپہٕ پَتہٕ نٔوۍ کھیٚن آسَن';

  @override
  String get remindBlocked =>
      'تُہُنٛد فون چھُ نہٕ CaloLens ایپِ ہٕنٛز نوٹِفِکیشَن ہاوان۔ پَنٕنہِ فونٕچَن سیٹنگَن منٛز دِیِو اِجازَت۔';

  @override
  String get remindTest => 'ٹیسٹ سوزِو';

  @override
  String get remindTestTitle => 'یہِ چھُ اَکھ ٹیسٹ';

  @override
  String get remindTestBody => 'تُہٕنٛز یاد دِہٲنی یِیہِ یِتھے پٲٹھۍ بوزنہٕ۔';

  @override
  String get remindMissing => 'یاد دِہٲنی آیہِ نہٕ؟';

  @override
  String get remindMissingBody =>
      'کیٚنٛہہ فون چھِ بیٹری بَچاونہٕ خٲطرٕ یاد دِہٲنی رُکاوان۔ فونٕچہٕ سیٹنگز کھولِو، CaloLens ژارِو، تہٕ اَتھ دِیِو پانے شُروٗع گَژھنٕچ تہٕ بیٹری ہٕنٛدِ حَدٕ وَرٲے چَلنٕچ اِجازَت۔ یاد دِہٲنی ہیٚکہِ اَکِس گھَنٹَس تام ژیٖرۍ تہِ یِتھ۔';

  @override
  String get noticeMealBody => 'تۄہہِ کیا کھیۆوٕ؟ وَنِو، یا فوٹو تُلِو۔';

  @override
  String get noticeWorkout => 'ورک آوٹُک دۄہ';

  @override
  String noticeWorkoutBody(String name) {
    return 'اَمہِ پَتہٕ: $name';
  }

  @override
  String get noticeRest => 'وَقفہٕ گۄو خَتٕم';

  @override
  String get noticeRestBody => 'وۄنۍ چھُ بیٛاکھ سیٚٹ کَرنُک وَقت';

  @override
  String get noticeWeight => 'وَزَن کَرنُک وَقت';

  @override
  String get noticeWeightBody =>
      'ہَفتَس منٛز اَکہِ لَٹہِ چھُ کٲفی۔ اَہَم چھُ یہِ زِ وَزَن کَتھ کُن چھُ گَژھان۔';

  @override
  String get noticeCheckIn => 'زٕ ہَفتہٕ گٔیہِ پوٗرٕ';

  @override
  String get noticeCheckInBody =>
      'وُچھِو تُہُنٛد ہَدَف کِتھہٕ پٲٹھۍ چھُ پَکان۔';

  @override
  String get noticeBackup => 'بیک اَپ محفوٗظ کٔرِو';

  @override
  String get noticeBackupBody => 'تُہٕنٛز ڈایری چھےٚ صِرف یَتھ فونَس پؠٹھ۔';

  @override
  String get startRemind => 'مےٚ پٲوِو کھیٚن دَرٕج کَرُن یاد';

  @override
  String restLeft(String time) {
    return 'وَقفہٕ: ⁦$time⁩';
  }

  @override
  String restOver(String time) {
    return 'وَقفہٕ خَتٕم گَژھنہٕ پَتہٕ ⁦$time⁩';
  }

  @override
  String restLength(String time) {
    return '⁦$time⁩ وَقفہٕ۔ بَدلاونہٕ خٲطرٕ دَبٲوِو۔';
  }

  @override
  String get timeHour => 'گھَنٹہٕ';

  @override
  String get timeMinutes => 'مِنَٹ';

  @override
  String get timeHalf => 'دۄپہرٕ برٛونٛہہ یا پَتہٕ';

  @override
  String remindFollows(String name) {
    return '$name: یاد دِہٲنی وۄنۍ تُہٕنٛدِس عام وَقتَس مُطٲبِق';
  }

  @override
  String get startNew => 'تُہۍ چھِوا گۄڈنِچہِ لَٹہِ کیلوری گَنزران؟';

  @override
  String get startNewYes => 'آ، مےٚ سَمجھٲوِو';

  @override
  String get startNewYesNote => '5 لۄکٕٹۍ صَفہٕ';

  @override
  String get startNewNo => 'مےٚ چھُ برٛونٛہہ تہِ یہِ حِساب کۆرمُت';

  @override
  String get startNewNoNote => 'صِرف کھیٚن دَرٕج کَرنُک طَریٖقہٕ';

  @override
  String get startEnergy => 'کیلوری کیٛا چھےٚ؟';

  @override
  String get startEnergyNote =>
      'رَژھاہ توانٲیی۔ یہِ چھےٚ کھیٚنہٕ سۭتۍ میلان، تہٕ تُہُنٛد جِسٕم چھُ یہِ خَرٕچ کَران، نیٚنٛدرِ منٛز تہِ۔ ایپ چھےٚ یہِ kcal لیکھان۔';

  @override
  String get startEnergySame =>
      'تیٖلٕکِس اَکِس چَمچَس منٛز تہٕ یِمَو منٛزٕ پرٛیتھ اَکِس منٛز چھےٚ تَقریٖبَن ہِشی توانٲیی:';

  @override
  String get startBalance => 'کَم کھیٚیِو، تیوٗتُے یا زیادٕ؟';

  @override
  String get startBalanceNote =>
      'تُہُنٛد جِسٕم یوٗت خَرٕچ کَران چھُ، تَمہِ حِسابہٕ۔';

  @override
  String get startLess => 'کَم';

  @override
  String get startSame => 'تیوٗتُے';

  @override
  String get startMore => 'زیادٕ';

  @override
  String get startLessNote =>
      'کیٚنٛژَن ہَفتَن منٛز چھُ تُہُنٛد وَزَن وارٕ وارٕ کَم گَژھان۔';

  @override
  String get startSameNote => 'تُہُنٛد وَزَن چھُ تَقریٖبَن تیوٗتُے روزان۔';

  @override
  String get startMoreNote =>
      'کیٚنٛژَن ہَفتَن منٛز چھُ تُہُنٛد وَزَن وارٕ وارٕ زیادٕ گَژھان۔';

  @override
  String get startOneDay =>
      'اَکہِ دۄہہٕ سۭتۍ چھُ سؠٹھاہ کَم فَرٕق پیوان۔ نوٗنہٕ تہٕ آبہٕ سۭتۍ تہِ چھُ مَشیٖنہِ پؠٹھ وَزَن کَم زیادٕ گَژھان۔';

  @override
  String get startThree => 'أسۍ چھِ پروٹیٖن، کاربز تہٕ چَربی۔';

  @override
  String get startThreeNote =>
      'کھیٚن چھُ أسہِ سۭتۍ مِلِتھ بَنان۔ سٲنۍ رَنٛگ یِن تۄہہِ پوٗرٕ ایپِ منٛز بوزنہٕ۔';

  @override
  String get startProtein =>
      'یہِ چھُ جِسٕم بَناوان تہٕ مَرمَت کَران۔ دال، زامُت دۄد، ٹھوٗل، ژامَن، گاڈٕ۔';

  @override
  String get startCarbs =>
      'یِم چھِ جَلدی توانٲیی دِوان۔ بَتہٕ، چَپاتی، میوٕ، کھَنٛڈ۔';

  @override
  String get startFatIs =>
      'کَم مِقدارَس منٛز سؠٹھاہ توانٲیی۔ تیٖل، گیَو، بادام، ڈوٗن۔';

  @override
  String get startDay => 'دۄہَس اَکھ نَمبَر';

  @override
  String get startDayNote =>
      'تُہُنٛد ہَدَف چھُ وَنان زِ دۄہَس تَقریٖبَن کوٗتاہ چھُ کھیوٚن۔ یہِ چھےٚ صِرف اَکھ مِثال۔';

  @override
  String startDayOf(Object kcal) {
    return '$kcal منٛزٕ';
  }

  @override
  String get startDayWeek =>
      'رَژھاہ کَم یا زیادٕ چھُ ٹھیٖک۔ پوٗرٕ ہَفتہٕ چھُ اَہَم، اَکھ دۄہ نہٕ۔';

  @override
  String startLog(Object log) {
    return 'کھیٚنہٕ پَتہٕ دَبٲوِو “$log”';
  }

  @override
  String get startLogNote =>
      'یہِ چھُ ایپِ منٛز بۄنہٕ کَنہِ سَبٕز بَٹَن۔ ییٚتہِ وَرتٲوِتھ وُچھِو۔ کیٚنٛہہ تہِ گَژھِ نہٕ محفوٗظ۔';

  @override
  String get startLogEmpty => 'وُنۍ چھُ نہٕ ییٚتہِ کیٚنٛہہ';

  @override
  String get startWay => 'اَکھ طَریٖقہٕ ژارِو';

  @override
  String get startWayNote =>
      'آواز تہٕ فوٹو خٲطرٕ چھےٚ کُنہِ AI خٕدمَتٕچ کُنٛز ضَروٗری۔ اَتھ پؠٹھ کَرَو پَتہٕ کَتھ۔';

  @override
  String get startCheck => 'چیک کٔرِو';

  @override
  String get startCheckSaid => 'تۄہہِ وۆنوٕ: “دال تہٕ زٕ چَپاتی۔”';

  @override
  String get startCheckPhoto => 'تۄہہِ تُلوٕ پَنٕنہِ پلیٹہِ ہُنٛد فوٹو۔';

  @override
  String get startCheckSearch => 'تۄہہِ لیوٗکھوٕ “دال”۔';

  @override
  String get startCheckScan => 'تۄہہِ کۆروٕ کیمرٕ سۭتۍ اَکھ پیکٹ سکین۔';

  @override
  String get startCheckNote =>
      'کیلوری چھِ کھیٚن ٹیبَلہٕ منٛزٕ یِوان۔ ایپِ منٛز کُنہِ کھیٚن چیٖزَس پؠٹھ دَبٲوِتھ ہیٚکِو تُہۍ سُہ چیٖز یا تَمٕچ مِقدار بَدلٲوِتھ۔';

  @override
  String get startLogged => 'بَس یوٗتُے۔';

  @override
  String get startLoggedNote =>
      'کھیٚن آسہِ، سنیکس یا چیٚنُک کانٛہہ چیٖز، پرٛیتھ لَٹہِ کٔرِو یِتھے پٲٹھۍ۔ اَندازہٕ لیکھُن چھُ کیٚنٛہہ نہٕ لیکھنہٕ کھۄتہٕ بہتَر۔';

  @override
  String get startOtherWay => 'بیٛاکھ طَریٖقہٕ وَرتٲوِو';

  @override
  String get takePhoto => 'فوٹو تُلِو';

  @override
  String get liveCamera => 'کیمرٕچ لایِو تَصویٖر';

  @override
  String get lamp => 'لایٹ';

  @override
  String get hintLight => 'زیادٕ گاش گَژھِ آسُن';

  @override
  String get hintTilt =>
      'فون کٔرِو رَژھاہ ہوٚل، یُتھ کھیٚنُک تھَزَر بوزنہٕ یِیہِ';

  @override
  String get hintAbove => 'رَژھاہ زیادٕ تھَزرٕ پؠٹھہٕ';

  @override
  String get noteAsk => 'بیٚیہِ کیٚنٛہہ وَنُن چھا؟';

  @override
  String get noteHomeMade => 'گَرِ رۆنمُت';

  @override
  String get noteRestaurant => 'ریستوران';

  @override
  String get noteLittleOil => 'کَم تیٖل';

  @override
  String get noteNoSugar => 'کھَنٛڈِ وَرٲے';

  @override
  String get noteWrite => 'لیکھِو';

  @override
  String get phoneCamera => 'فونٕچ کیمرٕ ایپ وَرتٲوِو';

  @override
  String get typeInstead => 'اَمہِ بَدلہٕ لیکھِو';

  @override
  String get sameAsYesterday => 'سُے یُس راتھ کھیۆوٕ';
}
