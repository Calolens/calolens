// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get today => 'Today';

  @override
  String get yesterday => 'Yesterday';

  @override
  String get diary => 'Diary';

  @override
  String get trends => 'Trends';

  @override
  String get settings => 'Settings';

  @override
  String get slotBreakfast => 'Breakfast';

  @override
  String get slotLunch => 'Lunch';

  @override
  String get slotSnack => 'Snack';

  @override
  String get slotDinner => 'Dinner';

  @override
  String kcal(String value) {
    return '$value kcal';
  }

  @override
  String get protein => 'Protein';

  @override
  String get carbs => 'Carbs';

  @override
  String get fatName => 'Fat';

  @override
  String get fiber => 'Fibre';

  @override
  String get energy => 'Energy';

  @override
  String unitPiece(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'pieces',
      one: 'piece',
    );
    return '$_temp0';
  }

  @override
  String unitKatori(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'katoris',
      one: 'katori',
    );
    return '$_temp0';
  }

  @override
  String unitBowl(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'bowls',
      one: 'bowl',
    );
    return '$_temp0';
  }

  @override
  String unitCup(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'cups',
      one: 'cup',
    );
    return '$_temp0';
  }

  @override
  String unitGlass(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'glasses',
      one: 'glass',
    );
    return '$_temp0';
  }

  @override
  String unitPlate(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'plates',
      one: 'plate',
    );
    return '$_temp0';
  }

  @override
  String unitLadle(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'ladles',
      one: 'ladle',
    );
    return '$_temp0';
  }

  @override
  String get unitTablespoon => 'tbsp';

  @override
  String get unitTeaspoon => 'tsp';

  @override
  String unitSlice(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'slices',
      one: 'slice',
    );
    return '$_temp0';
  }

  @override
  String unitServing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'servings',
      one: 'serving',
    );
    return '$_temp0';
  }

  @override
  String get fatNone => 'None';

  @override
  String get fatLittle => 'A little';

  @override
  String get fatNormal => 'Usual';

  @override
  String get fatLots => 'A lot';

  @override
  String get fatQuestion => 'How much oil, ghee or butter?';

  @override
  String get sourceUsda => 'USDA';

  @override
  String get sourceUk => 'UK food data';

  @override
  String get sourceRecipe => 'Our recipe, an estimate';

  @override
  String get sourceOff => 'Open Food Facts';

  @override
  String get sourceUser => 'Your food';

  @override
  String get sourceAi => 'AI estimate';

  @override
  String get cancel => 'Cancel';

  @override
  String get save => 'Save';

  @override
  String get done => 'Done';

  @override
  String get undo => 'Undo';

  @override
  String get delete => 'Delete';

  @override
  String get remove => 'Remove';

  @override
  String get add => 'Add';

  @override
  String get search => 'Search';

  @override
  String get clear => 'Clear';

  @override
  String get tryAgain => 'Try again';

  @override
  String mealsLogged(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'meals logged',
      one: 'meal logged',
    );
    return '$_temp0';
  }

  @override
  String get setGoal => 'Set a daily goal';

  @override
  String copyPreviousDay(int count, String day) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Copy $count meals from $day',
      one: 'Copy 1 meal from $day',
    );
    return '$_temp0';
  }

  @override
  String copied(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count meals copied',
      one: '1 meal copied',
    );
    return '$_temp0';
  }

  @override
  String get logSpeak => 'Say or type';

  @override
  String get logPhoto => 'Photo';

  @override
  String get logSearch => 'Search';

  @override
  String added(String food) {
    return '$food added';
  }

  @override
  String get amount => 'Amount';

  @override
  String amountInvalid(String least, String most) {
    return 'Enter an amount between $least and $most.';
  }

  @override
  String get addFavourite => 'Add to favourites';

  @override
  String get removeFavourite => 'Remove from favourites';

  @override
  String get searchHint => 'Search foods';

  @override
  String get favourites => 'Favourites';

  @override
  String get recent => 'Recent';

  @override
  String get searchFailed => 'Search did not work.';

  @override
  String noResults(String query) {
    return 'No match for “$query”';
  }

  @override
  String get addOwnFood => 'Add your own food';

  @override
  String get editFood => 'Edit food';

  @override
  String get notANumber => 'Enter a number.';

  @override
  String get valuesImplausible =>
      'These weigh more than the food itself. Check the numbers.';

  @override
  String get aiEstimateNote =>
      'These numbers are an AI estimate, not from a food database. Check them before you save.';

  @override
  String get foodName => 'Food name';

  @override
  String get usualMeasure => 'Usual measure';

  @override
  String get speakTitle => 'Say or type';

  @override
  String get speakHint => '2 idli, sambar and filter coffee with sugar';

  @override
  String get listeningStops => 'Listening. It stops when you are quiet.';

  @override
  String transcribing(String provider) {
    return '$provider is turning your speech into text';
  }

  @override
  String analysing(String provider) {
    return '$provider is finding the foods';
  }

  @override
  String get matching => 'Finding the foods';

  @override
  String get speakNeedsProvider => 'Needs an AI provider. Tap to choose one.';

  @override
  String get micDenied =>
      'CaloLens may not use the microphone. Allow it in your phone’s settings, or type your meal.';

  @override
  String get micFailed => 'Try again, or type your meal.';

  @override
  String get noFoodInText =>
      'No food found in that. Try naming the dishes, for example “2 idli and sambar”.';

  @override
  String get workOffline => 'Match on this phone';

  @override
  String get findFoods => 'Find foods';

  @override
  String get staysOnPhone => 'Matched on this phone. Nothing is sent.';

  @override
  String textGoesTo(String provider) {
    return 'Your words go to $provider with your key.';
  }

  @override
  String get openAiSettings => 'Open AI settings';

  @override
  String get photoTitle => 'Meal photo';

  @override
  String get photoTips => 'From slightly above, in good light.';

  @override
  String get camera => 'Camera';

  @override
  String get gallery => 'Gallery';

  @override
  String get noteOptional => 'Note (optional)';

  @override
  String get noteHint => 'Cooked in ghee, half eaten';

  @override
  String get cameraFailed => 'Try again, or choose a photo from the gallery.';

  @override
  String get photoUnreadable => 'This file is not a photo the app can read.';

  @override
  String get noFoodInPhoto => 'Try another photo, or search for the food.';

  @override
  String photoGoesTo(String provider) {
    return 'The photo goes to $provider with your key, without its location.';
  }

  @override
  String get mealPhoto => 'Your meal photo';

  @override
  String get reviewTitle => 'Check your meal';

  @override
  String get editMeal => 'Edit meal';

  @override
  String pleaseCheck(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count to check',
      one: 'Please check',
    );
    return '$_temp0';
  }

  @override
  String get decisionsFailed => 'The AI stopped halfway, so check every food.';

  @override
  String youSaid(String text) {
    return '“$text”';
  }

  @override
  String get workedOutHere => 'Worked out on this phone';

  @override
  String sentTo(String provider) {
    return 'Sent to $provider with your key';
  }

  @override
  String get addFood => 'Add food';

  @override
  String get photoLimits =>
      'A photo cannot show hidden oil or food underneath, so amounts are estimates.';

  @override
  String removed(String food) {
    return '$food removed';
  }

  @override
  String get mealDeleted => 'Meal deleted';

  @override
  String get mealNotDeleted => 'The meal was not deleted. Try again.';

  @override
  String get changeFood => 'Change food';

  @override
  String heardAs(String name) {
    return 'from “$name”';
  }

  @override
  String askFood(String name) {
    return 'Which one is “$name”?';
  }

  @override
  String get somethingElse => 'Something else';

  @override
  String get askAmount => 'How much was it?';

  @override
  String get askHidden => 'Some may be hidden. How much was it?';

  @override
  String noMatch(String name) {
    return 'No match for “$name”';
  }

  @override
  String chooseFirst(String name) {
    return 'Choose a food for “$name” or remove it.';
  }

  @override
  String askForEstimate(String provider) {
    return 'Ask $provider for an estimate';
  }

  @override
  String rangeAndMacros(String low, String high, String protein) {
    return 'Likely $low to $high, with $protein g protein';
  }

  @override
  String get saveMeal => 'Save meal';

  @override
  String get mealMissing => 'This meal is no longer in your diary.';

  @override
  String get savedTitle => 'Meal saved';

  @override
  String get writingSummary => 'Writing a summary';

  @override
  String writtenBy(String provider) {
    return 'Written by $provider from your confirmed numbers';
  }

  @override
  String get readAloud => 'Read aloud';

  @override
  String get preparingVoice => 'Preparing audio';

  @override
  String summaryPlain(String foods) {
    return 'You logged $foods.';
  }

  @override
  String summaryTemplate(
    String foods,
    String kcal,
    String protein,
    String carbs,
    String fat,
  ) {
    return '$foods: $kcal kcal, with $protein g protein, $carbs g carbs and $fat g fat.';
  }

  @override
  String get lookUp => 'Look up';

  @override
  String get barcodeInvalid => 'A food barcode has 8 to 14 digits.';

  @override
  String get barcodeOffline =>
      'Check your connection. Products you scanned before still work offline.';

  @override
  String get barcodeUnavailable =>
      'Open Food Facts is not answering. Try again later.';

  @override
  String get barcodeOff =>
      'This product is not saved on your phone. Looking it up sends only the barcode number to Open Food Facts.';

  @override
  String lastDays(int count) {
    return '$count days';
  }

  @override
  String get trendsEmpty => 'Log a few meals to fill this page.';

  @override
  String get weight => 'Weight';

  @override
  String weightInvalid(String least, String most) {
    return 'Enter a weight between $least and $most.';
  }

  @override
  String get goalTitle => 'Daily goal';

  @override
  String get goalCalculate => 'Work it out';

  @override
  String get goalOwn => 'My number';

  @override
  String get dailyEnergy => 'My goal';

  @override
  String get age => 'Age';

  @override
  String get height => 'Height';

  @override
  String get sex => 'Sex';

  @override
  String get sexHelp =>
      'Only for the formula. Without an answer it uses the middle value.';

  @override
  String get female => 'Female';

  @override
  String get male => 'Male';

  @override
  String get preferNotToSay => 'No answer';

  @override
  String get activity => 'How much I move';

  @override
  String get activitySedentary => 'Mostly sitting';

  @override
  String get pace => 'What I want';

  @override
  String get goalAdultsOnly =>
      'The calculator is made for adults. If you are under 18, please ask a doctor or dietitian.';

  @override
  String perDay(String kcal) {
    return '$kcal kcal a day';
  }

  @override
  String maintenance(String kcal) {
    return 'You probably use about $kcal kcal a day.';
  }

  @override
  String warnFloor(String kcal) {
    return 'The app does not set goals below $kcal kcal. Eating less than this is something to plan with a doctor.';
  }

  @override
  String get warnDeficit =>
      'This is far below what you probably use. A slower pace is easier to keep up.';

  @override
  String get warnUnderweight =>
      'Your weight is already low for your height. Please talk to a doctor before losing more.';

  @override
  String get notMedical =>
      'CaloLens gives estimates, not medical advice. If you are pregnant, ill or have had an eating disorder, please ask a professional first.';

  @override
  String get saveGoal => 'Save goal';

  @override
  String get inUse => 'In use';

  @override
  String get offlineNow => 'This phone only';

  @override
  String agreeAgain(String provider) {
    return '$provider waits until you agree once more';
  }

  @override
  String get customServer => 'Your own server';

  @override
  String get sarvamNote => 'Everything, made for Indian languages';

  @override
  String get openaiNote => 'Photos and speech, no reading aloud';

  @override
  String get anthropicNote => 'Photos and text, no speech';

  @override
  String get customNote => 'Any OpenAI-compatible address';

  @override
  String get sarvamData =>
      'Photos use open models hosted by Sarvam. Sarvam’s documents disagree about training. Its privacy policy says content is used unless you opt out. Its licence says it is not used unless you opt in. Check the setting in your Sarvam account.';

  @override
  String get openaiData =>
      'OpenAI’s own rules decide how long your data is kept and how it is used. Read its privacy policy before you agree.';

  @override
  String get anthropicData =>
      'Anthropic’s own rules decide how long your data is kept and how it is used. The default model needs 30 days of data retention. Read its privacy policy before you agree.';

  @override
  String get customData =>
      'Whoever runs this server can read what you send. Only use a server you trust.';

  @override
  String get sendsPhoto =>
      'Meal photos you choose to analyse, made smaller and without location';

  @override
  String get sendsVoice =>
      'Voice recordings, which this phone deletes right after sending';

  @override
  String get sendsNumbers =>
      'What you type and the food you eat most. For a summary: the saved meal, the day’s total and your goal';

  @override
  String get neverSends => 'Never your weight or the meals of other days';

  @override
  String get getKey => 'Get a key';

  @override
  String get readPrivacyPolicy => 'Privacy policy';

  @override
  String get serverAddress => 'Server address';

  @override
  String get apiKey => 'API key';

  @override
  String get apiKeyOptional => 'API key, if any';

  @override
  String get keySaved => 'A key is saved. Leave empty to keep it.';

  @override
  String get keyStored =>
      'Kept only in this phone’s secure storage. Your provider bills you for use.';

  @override
  String get jobPhoto => 'Photos';

  @override
  String get jobText => 'Words';

  @override
  String get jobPhotoDecision => 'Choices from a photo';

  @override
  String get jobTextDecision => 'Choices from words';

  @override
  String get jobSummary => 'Summaries';

  @override
  String get jobSpeech => 'Speech to text';

  @override
  String get jobVoice => 'Reading aloud';

  @override
  String get adultConfirm => 'I am 18 or older';

  @override
  String consent(String provider) {
    return 'I agree to send this data to $provider';
  }

  @override
  String get httpsNeeded => 'Enter an address that starts with https://';

  @override
  String get modelNeeded => 'This server gave no list. Enter a model name.';

  @override
  String get keyNeeded => 'Enter your API key.';

  @override
  String get checkingKey => 'Checking the key';

  @override
  String get checkAndUse => 'Check key and use';

  @override
  String providerReady(String provider) {
    return '$provider is ready';
  }

  @override
  String get keyRemoved => 'Key removed from this phone';

  @override
  String get removeKey => 'Remove key and consent';

  @override
  String errorAuth(String provider) {
    return '$provider did not accept the key. Check that it is complete and still active.';
  }

  @override
  String errorPayment(String provider) {
    return 'Your $provider account is out of credit.';
  }

  @override
  String errorRateLimited(String provider) {
    return '$provider is getting too many requests from your account. Wait a minute and try again.';
  }

  @override
  String errorModel(String provider) {
    return '$provider does not know the model set in the app. Choose another one.';
  }

  @override
  String errorRefused(String provider) {
    return '$provider declined to answer. Try it another way.';
  }

  @override
  String get errorTooLarge => 'This is too large to send. Try a smaller photo.';

  @override
  String errorNetwork(String provider) {
    return 'Could not reach $provider. Check your connection.';
  }

  @override
  String errorTimeout(String provider) {
    return '$provider took too long to answer. Try again.';
  }

  @override
  String get errorNoSpeech =>
      'Hold the phone closer and try again, or type your meal.';

  @override
  String errorBadResponse(String provider) {
    return '$provider gave an answer the app could not use. Try again.';
  }

  @override
  String errorServer(String provider) {
    return '$provider has a problem right now. Try again later.';
  }

  @override
  String get errorNotFood => 'The AI does not know this food. Add it yourself.';

  @override
  String get errorCancelled => 'Stopped.';

  @override
  String get backupTitle => 'Backup';

  @override
  String get backupIntro => 'One file to keep safe or take to a new phone.';

  @override
  String get passphrase => 'Passphrase';

  @override
  String get passphraseAgain => 'The same again';

  @override
  String passphraseShort(int count) {
    return 'Use at least $count characters.';
  }

  @override
  String get passphraseMismatch => 'The two passphrases are different.';

  @override
  String get passphraseNeeded => 'Enter the passphrase of the backup.';

  @override
  String get passphraseWarning =>
      'Nobody can recover a lost passphrase. Write it down somewhere safe.';

  @override
  String get showPassphrase => 'Show passphrase';

  @override
  String get hidePassphrase => 'Hide passphrase';

  @override
  String get createBackup => 'Save the file';

  @override
  String get restoreBackup => 'Restore it';

  @override
  String get backupNotABackup =>
      'This is not a CaloLens backup. Choose another file.';

  @override
  String get backupTooNew =>
      'This backup comes from a newer version. Update CaloLens first.';

  @override
  String get backupWrongPassphrase =>
      'The passphrase is wrong, or the file was changed.';

  @override
  String get backupDamaged => 'The backup is damaged. Nothing was changed.';

  @override
  String get summaries => 'Summaries';

  @override
  String get aiSummaries => 'AI summaries';

  @override
  String get aiSummariesNote =>
      'Written by your AI provider from numbers you confirmed';

  @override
  String get summaryLanguage => 'Summary language';

  @override
  String get foodISeeMost => 'Food I eat most';

  @override
  String get southIndian => 'South Indian';

  @override
  String get northIndian => 'North Indian';

  @override
  String get privacyAndNumbers => 'Privacy and numbers';

  @override
  String get hideNumbers => 'Hide numbers';

  @override
  String get hideNumbersNote => 'Log what you eat without seeing calories';

  @override
  String get keepPhotos => 'Keep meal photos';

  @override
  String get keepPhotosNote => 'Only on this phone. You can delete each one.';

  @override
  String get barcodeLookup => 'Look up packaged foods online';

  @override
  String get barcodeLookupNote =>
      'Sends the barcode number, or the word you search for, to Open Food Facts';

  @override
  String get dataTitle => 'Data';

  @override
  String get aiActivity => 'What was sent to AI';

  @override
  String get privacyIntro =>
      'This list stays on your phone. Photos and recordings are not kept in it.';

  @override
  String get nothingSent => 'The list is empty.';

  @override
  String requests(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count requests',
      one: '1 request',
    );
    return '$_temp0';
  }

  @override
  String get latestRequests => 'Latest requests';

  @override
  String get failed => 'Failed';

  @override
  String get kindPhoto => 'Photo of a meal';

  @override
  String get kindText => 'Typed or spoken text';

  @override
  String get kindDecide => 'Questions about a meal';

  @override
  String get kindSummary => 'Meal numbers for a summary';

  @override
  String get kindSpeech => 'Voice recording';

  @override
  String get kindVoice => 'Summary text to read aloud';

  @override
  String get kindEstimate => 'Name of a food';

  @override
  String get deleteHistory => 'Delete this history';

  @override
  String get deleteHistoryBody =>
      'Deleting it does not delete what a provider may have kept.';

  @override
  String get sourcesTitle => 'Data and licences';

  @override
  String get usdaBody =>
      'Many basic foods come from the U.S. Department of Agriculture. This data is in the public domain (CC0). USDA does not endorse this app.';

  @override
  String get recipesTitle => 'CaloLens recipes';

  @override
  String get recipesBody =>
      'Indian dishes are calculated from our own recipes and ingredients of the USDA and UK data. They are first drafts that nobody has checked by weighing yet. Your cooking may differ a lot, above all in oil.';

  @override
  String get offBody =>
      'Packaged foods come from Open Food Facts and its volunteers, under the Open Database License (ODbL). They are stored apart from other foods.';

  @override
  String get rangesTitle => 'About the calorie ranges';

  @override
  String get rangesBody =>
      'The range you see when you check a meal is an assumption, not a measured error: about 10% for weighed food, 20% for household measures, 25% for typed or spoken amounts and 35% for photos.';

  @override
  String databaseVersion(String version) {
    return 'Food database $version';
  }

  @override
  String get softwareLicences => 'Software licences';

  @override
  String get legalese => 'Free software under the AGPL-3.0 licence.';

  @override
  String get welcomeBody =>
      'Calories of Indian and other meals, encrypted on this phone. No account, no CaloLens server.';

  @override
  String get quickMatch => 'Quick match';

  @override
  String get quickMatchBody =>
      'Suggests dishes from a photo on this phone, without an AI provider and without internet. You choose the right one and the amount.';

  @override
  String get quickMatchAskBody =>
      'The file comes from Hugging Face and takes the same space on your phone. Use Wi-⁠Fi if your data is limited.';

  @override
  String get quickMatchFailed =>
      'The download stopped. Check your connection, then continue where it left off.';

  @override
  String quickMatchRemove(int mb) {
    return 'Remove ($mb MB)';
  }

  @override
  String get quickMatchUse => 'Suggest on this phone';

  @override
  String get quickMatchPick => 'Which one is it?';

  @override
  String get quickMatchBroken =>
      'Quick match did not work on this phone. Search for the food instead.';

  @override
  String get textSource =>
      'Nutrition tables are read with PP-OCRv6 by PaddlePaddle, under the Apache 2.0 licence. CaloLens converted it for phones.';

  @override
  String get quickMatchSource =>
      'Photo suggestions use SigLIP 2 by Google, converted for phones by litert-community, under the Apache 2.0 licence.';

  @override
  String downloaded(int percent, int mb) {
    return '$percent% of $mb MB';
  }

  @override
  String get startFailedTitle => 'Your diary did not open';

  @override
  String get startFailed =>
      'Something went wrong while opening the app’s data. Your diary has not been changed.';

  @override
  String get startKeyLost =>
      'The key that unlocks your diary is missing or does not fit. Restarting the phone sometimes helps. Your diary file has not been changed.';

  @override
  String get startOver => 'Start a new diary';

  @override
  String get startOverTitle => 'Start a new diary?';

  @override
  String get startOverBody =>
      'The old diary is set aside, not deleted, but the app can no longer read it. If you have a backup file, you can restore it into the new diary.';

  @override
  String get addAgain => 'Add again';

  @override
  String addedMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count foods added',
      one: '1 food added',
    );
    return '$_temp0';
  }

  @override
  String addTo(String slot) {
    return 'Add to $slot';
  }

  @override
  String chosen(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count foods',
      one: '1 food',
    );
    return '$_temp0';
  }

  @override
  String lessOf(String food) {
    return 'Less $food';
  }

  @override
  String moreOf(String food) {
    return 'More $food';
  }

  @override
  String quickAdd(String food) {
    return 'Add $food';
  }

  @override
  String quickRemove(String food) {
    return 'Take out $food';
  }

  @override
  String get chooseDay => 'Choose a day';

  @override
  String dayLogged(String day) {
    return '$day, something logged';
  }

  @override
  String get setGoalNote => 'See how each day compares';

  @override
  String get tryExample => 'Try one of these';

  @override
  String get example1 => '2 idli and sambar';

  @override
  String get example2 => 'Dal and 2 roti';

  @override
  String get example3 => '1 plate chicken biryani';

  @override
  String get log => 'Log';

  @override
  String ofGrams(String grams) {
    return 'of $grams g';
  }

  @override
  String get eatenToday => 'kcal eaten today';

  @override
  String get eatenThen => 'kcal eaten';

  @override
  String kcalLeft(String kcal) {
    return '$kcal kcal left';
  }

  @override
  String kcalOver(String kcal) {
    return '$kcal kcal over';
  }

  @override
  String goalOf(String kcal) {
    return 'Goal $kcal';
  }

  @override
  String get offlineChoice => 'This phone only';

  @override
  String get offlineChoiceNote => 'Nothing is sent. Type, search or scan';

  @override
  String get aiOff => 'AI is off';

  @override
  String nowInUse(String provider) {
    return '$provider is in use';
  }

  @override
  String whatItGets(String provider) {
    return 'What $provider gets';
  }

  @override
  String get whatServerGets => 'What your server gets';

  @override
  String get yourKey => 'Your key';

  @override
  String get yourServer => 'Your server';

  @override
  String get paste => 'Paste';

  @override
  String get nothingToPaste =>
      'There is nothing to paste. Copy your key first.';

  @override
  String get showKey => 'Show the key';

  @override
  String get hideKey => 'Hide the key';

  @override
  String get modelName => 'Model name';

  @override
  String get modelNameHelp =>
      'Leave it empty to pick from the list of your server';

  @override
  String get checkAndSave => 'Check and save';

  @override
  String get tickBoth => 'Tick both boxes to go on';

  @override
  String get startDiary => 'Start my diary';

  @override
  String get quickMatchOffer => 'Dishes from a photo, offline';

  @override
  String get quickMatchOn => 'Ready, works offline';

  @override
  String get quickMatchStopped => 'Not finished';

  @override
  String downloadSize(int mb) {
    return 'Download $mb MB';
  }

  @override
  String get continueDownload => 'Continue download';

  @override
  String get quickMatchRemoveTitle => 'Remove Quick match?';

  @override
  String quickMatchRemoveBody(int mb) {
    return 'To use it again, you download $mb MB again.';
  }

  @override
  String get whatDidYouEat => 'What did you eat?';

  @override
  String get typeHint => 'Or type it, like 3 dosa and chutney';

  @override
  String get speakReady => 'Tap and talk';

  @override
  String get speakReadyNote => 'Say what you ate, in your language';

  @override
  String secondsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count seconds left',
      one: '1 second left',
    );
    return '$_temp0';
  }

  @override
  String get writingDown => 'Writing it down';

  @override
  String get speakInstead => 'Speak instead';

  @override
  String get speakSetUp => 'Speak your meal';

  @override
  String get speakAgain => 'Speak again';

  @override
  String get noMicrophone => 'The microphone is off';

  @override
  String get photoTipTitle => 'Fit the whole plate in';

  @override
  String get photoLoading => 'Getting it ready';

  @override
  String get otherPhoto => 'Choose another photo';

  @override
  String get newPhoto => 'Take a new photo';

  @override
  String get photoReaders => 'Who reads your photo?';

  @override
  String get photoAi => 'An AI provider';

  @override
  String get photoAiNote =>
      'Finds every food and its amount. Needs your own key.';

  @override
  String get searchTheFood => 'Search foods';

  @override
  String get noneOfThese => 'None of these? Search';

  @override
  String get noFoodTitle => 'No food found';

  @override
  String get cameraClosed => 'The camera did not open';

  @override
  String get lookingUp => 'Looking it up';

  @override
  String get chooseAmount => 'Choose the amount';

  @override
  String get cameraStarting => 'Starting the camera';

  @override
  String get scannerDenied =>
      'CaloLens may not use the camera. Allow it in your phone’s settings, or type the number.';

  @override
  String get scannerFailed => 'Try again, or type the number.';

  @override
  String get lightOn => 'Turn the light on';

  @override
  String get lightOff => 'Turn the light off';

  @override
  String get barcodeDigits => '8 to 14 digits';

  @override
  String get barcodeOffTitle => 'Online lookup is off';

  @override
  String get barcodeTurnOn => 'Turn on and look up';

  @override
  String get failedKey => 'The key does not work';

  @override
  String get failedCredit => 'Out of credit';

  @override
  String get failedBusy => 'Too many requests';

  @override
  String get failedModel => 'Unknown model';

  @override
  String get failedNetwork => 'No connection';

  @override
  String get failedSlow => 'That took too long';

  @override
  String get failedSpeech => 'No words heard';

  @override
  String get failedOther => 'That did not work';

  @override
  String quickMatchNote(int mb) {
    return 'Suggests dishes on this phone, without AI or internet. $mb MB.';
  }

  @override
  String get quickMatchLooking => 'Looking on this phone';

  @override
  String get kcalInMeal => 'kcal in this meal';

  @override
  String foodsInMeal(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'foods in this meal',
      one: 'food in this meal',
    );
    return '$_temp0';
  }

  @override
  String get foods => 'Foods';

  @override
  String get mealNotSaved => 'Meal not saved';

  @override
  String get changesNotSaved => 'Changes not saved';

  @override
  String get saveFailed => 'The meal was not saved. Try again.';

  @override
  String fatNote(String level) {
    return 'oil or ghee: $level';
  }

  @override
  String ourGuess(String amount) {
    return 'Our guess: $amount';
  }

  @override
  String get otherAmount => 'Other';

  @override
  String get noFoodsLeft => 'This meal is empty. Add a food to save it.';

  @override
  String get searchFood => 'Search for it';

  @override
  String kcalFrom(String foods) {
    return 'kcal from $foods';
  }

  @override
  String leftToday(String kcal) {
    return '$kcal kcal left today';
  }

  @override
  String noSummary(String reason) {
    return 'No summary this time. $reason';
  }

  @override
  String get stopReading => 'Stop reading';

  @override
  String get kcalUnit => 'kcal';

  @override
  String get searchAnyLanguage => 'Any food, any language';

  @override
  String get searchAnyLanguageBody => 'Search works without internet. Try one:';

  @override
  String get tryEnglish => 'idli';

  @override
  String get tryMalayalam => 'ചോറ്';

  @override
  String get tryHindi => 'दाल';

  @override
  String get noResultsBody =>
      'Try fewer letters or another spelling. Or add it once, and find it here next time.';

  @override
  String get dishesNote =>
      'Dishes come from our own recipes, which are still drafts. Basic foods come from the USDA and the UK.';

  @override
  String get tagYours => 'Yours';

  @override
  String editNamed(String food) {
    return 'Edit $food';
  }

  @override
  String get chosenFoods => 'Chosen foods';

  @override
  String get showChosen => 'Show the chosen foods';

  @override
  String takenOut(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count foods taken out',
      one: '1 food taken out',
    );
    return '$_temp0';
  }

  @override
  String get newFood => 'New food';

  @override
  String get saveFood => 'Save food';

  @override
  String get foodDeleted => 'Food deleted. Logged meals stay.';

  @override
  String get nameNeeded => 'Give the food a name.';

  @override
  String get kcalNeeded => 'Enter the kcal.';

  @override
  String get energyIn => 'Energy in';

  @override
  String get hundredGrams => '100 g';

  @override
  String oneOf(String unit) {
    return '1 $unit';
  }

  @override
  String oneWeighs(String unit) {
    return '1 $unit weighs';
  }

  @override
  String get usualWeight =>
      'This is the usual weight. Change it if yours differs.';

  @override
  String get energyWorkedOut => 'Worked out from protein, carbs and fat';

  @override
  String kcalTooHigh(String grams, String max) {
    return '$grams g of food has at most $max kcal.';
  }

  @override
  String isForOne(String unit) {
    return 'It is for 1 $unit';
  }

  @override
  String get macros => 'Protein, carbs and fat';

  @override
  String get optional => 'Optional';

  @override
  String macrosAddUp(String kcal, String typed) {
    return 'These add up to about $kcal kcal, not $typed.';
  }

  @override
  String useKcal(String kcal) {
    return 'Use $kcal kcal';
  }

  @override
  String get brandAndMeasure => 'Brand and measure';

  @override
  String get brand => 'Brand';

  @override
  String get trendsAverage => 'kcal a day, on average';

  @override
  String get trendsTodayOnly => 'kcal today so far';

  @override
  String trendsOneDay(String day) {
    return 'kcal on $day';
  }

  @override
  String nearGoal(String goal) {
    return 'Close to your goal of $goal.';
  }

  @override
  String underGoal(String kcal, String goal) {
    return '$kcal kcal under your goal of $goal.';
  }

  @override
  String overGoal(String kcal, String goal) {
    return '$kcal kcal over your goal of $goal.';
  }

  @override
  String betweenDays(String low, String high) {
    return 'Between $low and $high kcal, depending on the day.';
  }

  @override
  String get averageSoon => 'Your average appears after the first full day.';

  @override
  String fromFullDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'From $count full days.',
      one: 'From 1 full day.',
    );
    return '$_temp0';
  }

  @override
  String get todayLater => 'Today counts once it is over.';

  @override
  String factsSoon(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Log on $count more days to see what stands out.',
      one: 'Log on 1 more day to see what stands out.',
    );
    return '$_temp0';
  }

  @override
  String factTarget(int hit, int days) {
    return 'On target $hit of $days days';
  }

  @override
  String factTargetNote(String goal) {
    return 'Within 10% of $goal';
  }

  @override
  String factMore(String kcal) {
    return '$kcal kcal more a day';
  }

  @override
  String factLess(String kcal) {
    return '$kcal kcal less a day';
  }

  @override
  String factThanBefore(int count) {
    return 'Than the $count days before';
  }

  @override
  String get factSame => 'About the same energy';

  @override
  String factAsBefore(int count) {
    return 'As the $count days before';
  }

  @override
  String factWeekendMore(String kcal) {
    return '$kcal kcal more on weekends';
  }

  @override
  String factWeekendLess(String kcal) {
    return '$kcal kcal less on weekends';
  }

  @override
  String get factWeekendNote => 'Than on weekdays';

  @override
  String factHighest(String day) {
    return 'Highest on $day';
  }

  @override
  String get factHighestToday => 'Highest today';

  @override
  String factProtein(String grams) {
    return 'Protein $grams g a day';
  }

  @override
  String factProteinShort(String grams) {
    return '$grams g short';
  }

  @override
  String get factProteinNear => 'Close to your goal';

  @override
  String get factProteinReached => 'Goal reached';

  @override
  String get touchBar => 'Touch a bar to see its day';

  @override
  String get notLogged => 'Not logged';

  @override
  String get todaySoFar => 'Today so far';

  @override
  String get goalWord => 'Goal';

  @override
  String get averageWord => 'Average';

  @override
  String openDay(String day) {
    return 'Open $day';
  }

  @override
  String barsWords(int days, String said, int empty) {
    String _temp0 = intl.Intl.pluralLogic(
      empty,
      locale: localeName,
      other: '$empty days have no entries.',
      one: '1 day has no entries.',
      zero: 'Every day has entries.',
    );
    return 'Bar chart of $days days. $said. $_temp0';
  }

  @override
  String get averageDay => 'An average day';

  @override
  String get macroShare => 'Each card fills with its share of your energy.';

  @override
  String daysWithMeals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'days with a meal logged',
      one: 'day with a meal logged',
    );
    return '$_temp0';
  }

  @override
  String ofLastDays(int count) {
    return 'Out of the last $count days.';
  }

  @override
  String factInARow(int count) {
    return 'Logged $count days in a row';
  }

  @override
  String get upToToday => 'Up to today';

  @override
  String get upToYesterday => 'Up to yesterday';

  @override
  String factMost(String meal) {
    return '$meal is logged most often';
  }

  @override
  String onDays(int count) {
    return 'On $count days';
  }

  @override
  String mealCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count meals',
      one: '1 meal',
    );
    return '$_temp0';
  }

  @override
  String get trendsEmptyTitle => 'Meet your week';

  @override
  String get lookBack => 'Look further back, or log a meal.';

  @override
  String get highestWord => 'Highest day';

  @override
  String get logMeal => 'Log a meal';

  @override
  String nothingInDays(int count) {
    return 'Nothing in the last $count days';
  }

  @override
  String showDays(int count) {
    return 'Show $count days';
  }

  @override
  String get trendsFailed =>
      'Your days did not load. Your diary has not been changed.';

  @override
  String get weightFailed => 'Your weight did not load.';

  @override
  String get weightFirst => 'Add your weight';

  @override
  String get weightFirstNote => 'See how it changes over time';

  @override
  String weightLess(String weight, String day) {
    return '$weight less than on $day';
  }

  @override
  String weightMore(String weight, String day) {
    return '$weight more than on $day';
  }

  @override
  String weightSame(String day) {
    return 'About the same as on $day';
  }

  @override
  String get weightNow => 'Weight today';

  @override
  String get weightChangeToday => 'Change today’s weight';

  @override
  String get weightSaved => 'Weight saved';

  @override
  String get weightDeleted => 'Weight deleted';

  @override
  String weightDelete(String day) {
    return 'Delete the weight of $day';
  }

  @override
  String weightWords(int count, String low, String high) {
    return 'Line chart of your weight. $count entries between $low and $high.';
  }

  @override
  String get goalNotSet => 'Not set yet';

  @override
  String get goalIs => 'my daily goal in kcal';

  @override
  String get goalExample => 'an example, in kcal a day';

  @override
  String get goalExampleNote => 'Set your age, height and weight below.';

  @override
  String get goalExampleOwn => 'Set the number you want to use.';

  @override
  String get goalOwnNote => 'You chose this number yourself.';

  @override
  String get goalSplit =>
      'A balanced day: 20% of the energy from protein, 50% from carbs, 30% from fat.';

  @override
  String get forAdults => 'the calculator is for adults';

  @override
  String get aboutMe => 'About me';

  @override
  String get unitYears => 'years';

  @override
  String get unitKcal => 'kcal a day';

  @override
  String unitHeight(String feet, String inches) {
    return 'cm ($feet ft $inches in)';
  }

  @override
  String get typeYours => 'Set yours here.';

  @override
  String typeBetween(String min, String max) {
    return 'Use a number from $min to $max.';
  }

  @override
  String get aimLose => 'Lose';

  @override
  String get aimKeep => 'Keep';

  @override
  String get aimGain => 'Gain';

  @override
  String goalSaved(String kcal) {
    return 'Your goal is $kcal kcal a day';
  }

  @override
  String get removeGoal => 'Remove goal';

  @override
  String get goalRemoved => 'Goal removed';

  @override
  String get backupNote => 'Save your diary to a file, or bring it back';

  @override
  String get backupSave => 'Save';

  @override
  String get backupRestore => 'Restore';

  @override
  String get backupHolds => 'In the file';

  @override
  String get backupHoldsList => 'Diary and foods\nGoal and weight\nSettings';

  @override
  String get backupLeavesOut => 'Left out';

  @override
  String get backupLeavesOutList => 'API keys\nAI history';

  @override
  String get restoreIntro => 'Adds a backup to your diary. Nothing is deleted.';

  @override
  String get restoreAdds => 'Adds';

  @override
  String get restoreAddsList => 'Meals and foods\nGoals and weight';

  @override
  String get restoreKeeps => 'Keeps';

  @override
  String get restoreKeepsList => 'Your newer meals\nYour API keys\nYour photos';

  @override
  String get chooseBackup => 'Choose the file';

  @override
  String get chooseOtherBackup => 'Tap to choose another file';

  @override
  String get passphraseRepeat =>
      'Type it a second time, or tap the eye to check it.';

  @override
  String passphraseHint(int count) {
    return '$count characters or more. A short sentence works well.';
  }

  @override
  String passphraseLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count more characters',
      one: '1 more character',
    );
    return '$_temp0';
  }

  @override
  String get passphraseGood => 'Long enough. Longer is safer.';

  @override
  String get backupLocking => 'Locking';

  @override
  String get backupOpening => 'Opening';

  @override
  String get backupIs => 'your backup is';

  @override
  String get backupSavedWord => 'Saved';

  @override
  String backupSavedNote(String file) {
    return '$file\nKeep the file and its passphrase in two safe places.';
  }

  @override
  String mealsRestored(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'meals restored',
      one: 'meal restored',
    );
    return '$_temp0';
  }

  @override
  String get backupNothingNew =>
      'Your diary already had every meal and food in this backup.';

  @override
  String backupUpToDate(int foods) {
    String _temp0 = intl.Intl.pluralLogic(
      foods,
      locale: localeName,
      other: ', with $foods foods of your own',
      one: ', with 1 food of your own',
      zero: '',
    );
    return 'Your diary is up to date$_temp0.';
  }

  @override
  String get aiSummariesOffline => 'Starts when you choose who writes them';

  @override
  String get foodISeeMostNote => 'These dishes come first when you search.';

  @override
  String get aiActivityNote =>
      'Every request, and for Sarvam AI an estimated cost';

  @override
  String get requestsSoFar => 'AI requests in this list';

  @override
  String get costSoFar => 'estimated cost of these requests';

  @override
  String rupees(String amount) {
    return '₹$amount';
  }

  @override
  String get costNote =>
      'Sarvam only, before tax, from its December 2026 prices. Your Sarvam account shows the real cost.';

  @override
  String get showOlder => 'Show older requests';

  @override
  String get historyDeleted => 'History deleted';

  @override
  String get historyFailed => 'The list could not be read.';

  @override
  String get sourcesIntro =>
      'Where the numbers come from, and how sure they are.';

  @override
  String get barcodeFoundNote => 'Found. Tap to choose the amount.';

  @override
  String goalMacros(String protein, String carbs, String fat) {
    return '$protein g protein, $carbs g carbs, $fat g fat';
  }

  @override
  String quickMatchAskTitle(int mb) {
    return 'Download $mb MB?';
  }

  @override
  String get download => 'Download';

  @override
  String get openingDiary => 'Opening your diary';

  @override
  String get startFailedAgain =>
      'Restart the phone, then try again. Your diary file has not been changed.';

  @override
  String get foodGone => 'This food is not on your phone any more.';

  @override
  String get goBack => 'Go back';

  @override
  String get checkServerAndUse => 'Check server and use';

  @override
  String get checkingServer => 'Checking the server';

  @override
  String get serverKeyStored =>
      'Only if your server asks for one. Kept in this phone’s secure storage.';

  @override
  String get removeServer => 'Remove this server';

  @override
  String get serverRemoved => 'Server removed from this phone';

  @override
  String get adultConfirmed => 'You are 18 or older';

  @override
  String consented(String provider) {
    return 'You agreed to send this data to $provider';
  }

  @override
  String get quickMatchDamaged =>
      'The file arrived damaged. Download it again.';

  @override
  String quickMatchFull(int mb) {
    return 'This phone has too little space. Free $mb MB, then continue.';
  }

  @override
  String get cancelDownload => 'Cancel download';

  @override
  String get restoreKeepsSettings => 'Your settings';

  @override
  String get goalNotSaved => 'Goal not saved';

  @override
  String goalSavedWeight(String kcal, String weight) {
    return 'Your goal is $kcal kcal a day. Weight saved: $weight.';
  }

  @override
  String get todayWord => 'today';

  @override
  String barsOnly(String day) {
    return 'Only $day is logged';
  }

  @override
  String barsOneFull(String day) {
    return '$day is the only full day';
  }

  @override
  String barsEnds(String high, String low) {
    return 'Highest $high, lowest $low';
  }

  @override
  String get barsSame => 'The same on each full day';

  @override
  String barsMeals(int low, int high) {
    return '$low to $high meals a day';
  }

  @override
  String barsMealsSame(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count meals',
      one: '1 meal',
    );
    return '$_temp0 a day';
  }

  @override
  String get weightAboveZero => 'Enter a weight above 0 g.';

  @override
  String get foodNotSaved => 'Food not saved';

  @override
  String get searching => 'Searching';

  @override
  String foodsFound(int count, String query) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count foods',
      one: '1 food',
    );
    return '$_temp0 for “$query”';
  }

  @override
  String saveMealOpen(int count) {
    return 'Save meal, $count to check';
  }

  @override
  String get deleteMeal => 'Delete meal';

  @override
  String get savedMealEmpty => 'This meal is empty. Add a food or delete it.';

  @override
  String get whichMeal => 'Which meal is this?';

  @override
  String get micFailedTitle => 'The microphone did not start';

  @override
  String get micStarting => 'One moment';

  @override
  String get micStartingNote => 'Starting the microphone';

  @override
  String get recordingLost =>
      'The recording could not be used. Try again, or type your meal.';

  @override
  String get speakMore => 'Add by speaking';

  @override
  String get openPhoneSettings => 'Open phone settings';

  @override
  String get noCamera => 'The camera is off';

  @override
  String get cameraDenied =>
      'CaloLens may not use the camera. Allow it in your phone’s settings, or choose a photo from the gallery.';

  @override
  String get galleryClosed => 'The gallery did not open';

  @override
  String get galleryFailed => 'Try again, or take a photo.';

  @override
  String get photoStays => 'Read on this phone. Nothing is sent.';

  @override
  String get appFailed => 'Something went wrong in the app. Try again.';

  @override
  String photoAsk(String provider) {
    return 'Ask $provider instead';
  }

  @override
  String dayEmpty(String day) {
    return '$day, nothing logged';
  }

  @override
  String dayKcal(String day, String kcal) {
    return '$day, $kcal kcal';
  }

  @override
  String dayKcalOf(String day, String kcal, String goal) {
    return '$day, $kcal of $goal kcal';
  }

  @override
  String get whatDidYouEatYesterday => 'What did you eat yesterday?';

  @override
  String whatDidYouEatOn(String day) {
    return 'What did you eat on $day?';
  }

  @override
  String foodChanged(String food) {
    return '$food changed';
  }

  @override
  String triedTimes(int count) {
    return 'Tried $count times.';
  }

  @override
  String get serverNeedsKey => 'Your server asks for a key. Enter it here.';

  @override
  String get noServerHere =>
      'There is no AI service at this address. It often ends in /v1.';

  @override
  String setupNotSaved(String provider) {
    return '$provider works, but this phone could not save your setup. Try again.';
  }

  @override
  String get aiNotOpened => 'Your AI settings did not open.';

  @override
  String get keyNotRemoved => 'The key was not removed.';

  @override
  String get serverNotRemoved => 'The server was not removed.';

  @override
  String get setupNotRestored => 'Not restored. Set it up again.';

  @override
  String get backupSaveFailed =>
      'The backup was not saved. Try again, or choose another place.';

  @override
  String get backupReadFailed => 'The file could not be read. Choose it again.';

  @override
  String get backupRestoreFailed =>
      'The backup was not restored. Nothing was changed. Try again.';

  @override
  String get backupSaved => 'Backup saved';

  @override
  String get backupNotSaved => 'Backup not saved';

  @override
  String get backupRestored => 'Backup restored';

  @override
  String get backupNotRestored => 'Backup not restored';

  @override
  String get openAgain => 'Open';

  @override
  String get shortcutsFailed =>
      'Your favourites and recent foods did not load.';

  @override
  String foodsNotAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count foods not added',
      one: '1 food not added',
    );
    return '$_temp0';
  }

  @override
  String get checkEstimate => 'Check the estimate';

  @override
  String withProtein(String protein) {
    return 'With $protein g protein';
  }

  @override
  String get mealChanged => 'Meal changed';

  @override
  String get micLeftTitle => 'The recording stopped';

  @override
  String get micLeft =>
      'It ends when you leave the app or the screen goes dark. Nothing was sent.';

  @override
  String get setupLeft => 'Setup not saved';

  @override
  String get photosTitle => 'Meal photos';

  @override
  String get photosNote => 'All the meals you took a photo of';

  @override
  String get photosEmpty => 'No photos yet';

  @override
  String get photosEmptyBody =>
      'Log a meal with a photo, and you can look back at it here.';

  @override
  String get photosOff => 'Photos are not kept';

  @override
  String get photosOffBody =>
      'Switch it on, and the photo of each meal you log stays on this phone.';

  @override
  String get photosFailed => 'Your photos could not be read.';

  @override
  String get photosWhere =>
      'Your photos are only on this phone. A backup can take them along.';

  @override
  String get photosDeleteAll => 'Delete all photos';

  @override
  String get photosDeleteAllTitle => 'Delete all meal photos?';

  @override
  String get photosDeleteAllBody =>
      'Your meals and their calories stay. The photos cannot be brought back.';

  @override
  String get photosDeleted => 'All photos deleted';

  @override
  String get photosNotDeleted => 'The photos were not deleted. Try again.';

  @override
  String get photoDelete => 'Delete photo';

  @override
  String get photoDeleted => 'Photo deleted';

  @override
  String get photoNotDeleted => 'The photo was not deleted. Try again.';

  @override
  String get photoKept => 'Photo saved';

  @override
  String get photoKeptNote => 'See all your meal photos';

  @override
  String get photoOpen => 'Your meal photo, open it';

  @override
  String photoOf(int n, int count) {
    return 'Photo $n of $count';
  }

  @override
  String get engineTitle => 'Engine';

  @override
  String get engineQuestion => 'Who does what?';

  @override
  String get engineIntro =>
      'CaloLens has no server and no AI of its own. It works on your account with the providers you pick, and every job can go to a different one.';

  @override
  String get readAgain => 'Read and agree';

  @override
  String get setupTitle => 'Suggested for your keys';

  @override
  String get setupBest => 'Best results';

  @override
  String get setupLow => 'Lowest price';

  @override
  String get setupOne => 'One company only';

  @override
  String get setupOneNote => 'Everything goes to the one you choose';

  @override
  String setupOnly(String provider) {
    return 'Only $provider';
  }

  @override
  String get setupOwn => 'Your own mix';

  @override
  String setupAll(String provider) {
    return '$provider: everything.';
  }

  @override
  String setupAllBut(String provider, String jobs) {
    return '$provider: everything except $jobs.';
  }

  @override
  String setupPart(String provider, String jobs) {
    return '$provider: $jobs.';
  }

  @override
  String setupRest(String provider) {
    return '$provider: the rest.';
  }

  @override
  String andJoin(String first, String last) {
    return '$first and $last';
  }

  @override
  String get jobsTitle => 'Every job';

  @override
  String get jobsUnderstand => 'Understand the meal';

  @override
  String get jobsDecide => 'Choose the right food and amount';

  @override
  String get jobsTell => 'Tell you about it';

  @override
  String modelBy(String model, String provider) {
    return '$model, $provider';
  }

  @override
  String get keysTitle => 'Your keys';

  @override
  String get keyReady => 'Key saved';

  @override
  String get googleNote => 'Photos, speech and reading aloud';

  @override
  String get googleData =>
      'Google’s terms say this service is for professional or business use, not for consumers, and for adults only. With a free key, Google may use your photos and words to improve its products, and people may read them. With billing switched on it does not. In the EEA, Switzerland and the UK you need billing. Read the terms before you agree.';

  @override
  String get readTerms => 'Read the terms';

  @override
  String get whichKey => 'Which key should I get?';

  @override
  String get whichKeySarvam =>
      'One key: Sarvam AI does every job and is made for Indian languages. It is the only provider we have tried with real meals.';

  @override
  String get whichKeyGoogle =>
      'One key: Google does every job too and has a free tier. With a free key, Google may use what you send and people may read it.';

  @override
  String get whichKeyTwo =>
      'Two keys: Sarvam AI and Google. Google looks at the photos, Sarvam AI does the rest.';

  @override
  String get whichKeyOthers =>
      'OpenAI has no reading aloud here, and Anthropic has no speech at all. Both work best beside Sarvam AI or Google.';

  @override
  String get whichKeyHonest =>
      'This advice comes from what the providers say about their models and from our own checks of Sarvam AI. We have not compared photos between providers.';

  @override
  String get howTitle => 'How CaloLens works';

  @override
  String get howNote => 'From a photo to a number, step by step';

  @override
  String get jobPhotoAbout =>
      'Looks at your photo and names every food and its amount.';

  @override
  String get jobTextAbout =>
      'Reads what you typed or said and names the foods. It also estimates a food that is not in the food table.';

  @override
  String get jobPhotoDecisionAbout =>
      'Looks at the photo again and answers short questions. Which food of the table is it? How much? How much oil? When it is not sure, the app asks you.';

  @override
  String get jobTextDecisionAbout =>
      'Reads your words again and answers short questions. Which food of the table is it? How much oil? When it is not sure, the app asks you.';

  @override
  String get jobSummaryAbout =>
      'Writes a few sentences about a saved meal, only from numbers you confirmed.';

  @override
  String get jobSpeechAbout => 'Writes down what you say.';

  @override
  String get jobVoiceAbout => 'Reads the summary to you.';

  @override
  String get jobPhotoOff => 'You pick the foods, or Quick match suggests them';

  @override
  String get jobTextOff => 'Simple rules on this phone find the foods';

  @override
  String get jobDecisionOff => 'Simple rules choose, and the app asks you more';

  @override
  String get jobSummaryOff => 'The app writes one plain line';

  @override
  String get jobSpeechOff => 'You type instead';

  @override
  String get jobVoiceOff => 'No reading aloud';

  @override
  String jobIsOff(String job) {
    return '$job: off';
  }

  @override
  String jobNowBy(String job, String model) {
    return '$job: $model';
  }

  @override
  String get withoutAi => 'Without AI';

  @override
  String get moreProviders => 'More providers';

  @override
  String get addKey => 'Add your key';

  @override
  String get addServer => 'Add its address';

  @override
  String get suggested => 'Suggested';

  @override
  String get freeTier => 'Free tier';

  @override
  String get traitStrongest => 'The most able, slower and dearer';

  @override
  String get traitBalanced => 'A good balance';

  @override
  String get traitFast => 'Fast, at a low price';

  @override
  String get traitDecides => 'Made for choices, says how sure it is';

  @override
  String get traitIndian => 'Made for Indian languages';

  @override
  String priceTokens(String input, String output) {
    return '$input in, $output out';
  }

  @override
  String priceTokensIn(String input) {
    return '$input in, answers free';
  }

  @override
  String priceMinute(String price) {
    return '$price a minute';
  }

  @override
  String priceCharacters(String price) {
    return '$price for 1,000 letters';
  }

  @override
  String get priceNote =>
      'List prices from December 2026, before tax. Your provider’s own page has the price of today.';

  @override
  String get openaiNoVoice =>
      'OpenAI closes its models for reading aloud on 6 January 2027, so CaloLens does not offer them.';

  @override
  String cannotDo(String provider) {
    return '$provider has no model for this.';
  }

  @override
  String otherModelsOf(String provider) {
    return 'More from $provider';
  }

  @override
  String modelCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n models',
      one: '1 model',
    );
    return '$_temp0';
  }

  @override
  String get otherModelsNote =>
      'On your provider’s list today. Nobody has tried these with CaloLens.';

  @override
  String get loadingModels => 'Looking up the models of today';

  @override
  String get listNotLoaded =>
      'Today’s list did not load. These are the models this version knows.';

  @override
  String get serverNoList => 'This server gave no list of its models.';

  @override
  String get modelGone =>
      'No longer on the provider’s list. Choose another one.';

  @override
  String get modelNameServer => 'Exactly as your server calls it';

  @override
  String get useIt => 'Use';

  @override
  String get pickMainModel => 'Which model?';

  @override
  String get speakNotSet =>
      'Nobody turns speech into text yet. Choose who does it.';

  @override
  String get placePhone => 'On this phone';

  @override
  String get placeProvider => 'Sent to a provider';

  @override
  String get placeYou => 'You';

  @override
  String get mapTable => 'Food table';

  @override
  String get mapMaths => 'Maths';

  @override
  String get mapDiary => 'Diary';

  @override
  String get mapPhoto => 'Photo';

  @override
  String get mapVoice => 'Voice';

  @override
  String get mapWordsIn => 'Words';

  @override
  String mapWords(String providers) {
    return 'A drawing. You give a photo, your voice or words to the phone. The food table, the maths and the diary are on the phone. It asks $providers for help and gets words back.';
  }

  @override
  String get mapWordsOffline =>
      'A drawing. You give a photo, your voice or words to the phone. The food table, the maths and the diary are on the phone. Nothing leaves it.';

  @override
  String get mapNote =>
      'Out go a photo, your voice or words. Back come names, choices and sentences. The phone works out the calories.';

  @override
  String get mapNoteOffline =>
      'Nothing leaves the phone now. With a key, a provider would stand below it.';

  @override
  String get howHeadline => 'AI names the food. The phone counts.';

  @override
  String get howIntro =>
      'AI is good at seeing what is on a plate and bad at knowing its calories. So CaloLens asks it for names and choices, and looks the numbers up in a food table.';

  @override
  String get howSteps => 'One meal, step by step';

  @override
  String jobIs(String what, String who) {
    return '$what: $who';
  }

  @override
  String get how1 => 'You show the meal';

  @override
  String get how1Note => 'With a photo, your voice or a few words.';

  @override
  String get how1Photo =>
      'The phone makes the photo smaller and takes out the place where it was taken.';

  @override
  String get how1Voice =>
      'A recording is at most 30 seconds long and is deleted from the phone right after it was sent.';

  @override
  String get how1Other =>
      'Search, a barcode and your recent foods need no AI at all.';

  @override
  String get how1Scan =>
      'A nutrition table on a packet is read on the phone itself. You compare its numbers with the photo before you save.';

  @override
  String get how2 => 'The foods get names';

  @override
  String get how2Note =>
      'AI looks at the meal and says, for example, “dal tadka, 1 katori”.';

  @override
  String get how2More =>
      'It gets the photo or the words, the meal of the day and the cuisines you chose. It answers with names, amounts and how the food was cooked.';

  @override
  String get how3 => 'The phone looks them up';

  @override
  String get how3Note =>
      'In a table of more than 13,000 foods that is part of the app.';

  @override
  String get how3More =>
      'Most come from the food data of the US Department of Agriculture. The Indian dishes are our own recipes, worked out from the same data and not yet checked by weighing.';

  @override
  String get how3Names =>
      'Dishes are found by their names in several Indian languages too, and without an internet connection.';

  @override
  String get how3Missing =>
      'If a food is not in the table, you can ask AI to estimate it. Such a number is always marked as an AI estimate.';

  @override
  String get how4 => 'The best match is picked';

  @override
  String get how4Note =>
      'Is it dal tadka or dal makhani? One katori or two? AI chooses.';

  @override
  String get how4More =>
      'It can only choose between foods of the table, amounts and four levels of oil. Together with each choice it says how sure it is.';

  @override
  String get how4Judge =>
      'Models made for choices give a real chance. Any other model only guesses how sure it is, so the app then asks you more often.';

  @override
  String get how5 => 'You answer the rest';

  @override
  String get how5Note => 'Whatever is not sure becomes a short question.';

  @override
  String get how5More =>
      'You can change every food and every amount before you save. Nothing is saved until you do.';

  @override
  String get how6 => 'The phone does the maths';

  @override
  String get how6Note => 'The weight times what 100 g of the food has.';

  @override
  String get how6Hidden =>
      'You have hidden numbers, so no example is shown here.';

  @override
  String how6Sum(String portion, String food, String per100, String kcal) {
    return '$portion of $food, with $per100 kcal in 100 g, makes $kcal kcal.';
  }

  @override
  String get how6Oil =>
      'Oil and ghee change the most and are the hardest to see. The same dal with:';

  @override
  String get how7 => 'The diary keeps it';

  @override
  String get how7Note => 'Encrypted, and only on this phone.';

  @override
  String get how7More =>
      'There is no account and no copy anywhere else. A backup is a file that you make.';

  @override
  String get how8 => 'You get a summary';

  @override
  String get how8Note =>
      'A few sentences in your language, and a voice to read them.';

  @override
  String get how8More =>
      'It gets only the numbers you confirmed. When its text has another number or another language, the app throws it away and writes a plain line itself.';

  @override
  String get howLeaves => 'What leaves the phone';

  @override
  String get leavesPhoto => 'A meal photo';

  @override
  String get leavesVoice => 'Your voice';

  @override
  String get leavesWords => 'Your words';

  @override
  String get leavesNumbers => 'A meal’s numbers and your goal, for the summary';

  @override
  String get leavesNobody => 'stays here';

  @override
  String get howLimits => 'What it cannot do';

  @override
  String get howLimit1 =>
      'A photo does not show oil, sugar or what lies underneath. That is why the app asks.';

  @override
  String get howLimit2 =>
      'A home dish is never exactly the one in the table. Weigh a food once and save it as your own to be closer.';

  @override
  String get howLimit3 =>
      'AI can name a food wrong and sound sure. Look at the names before you save.';

  @override
  String sureWords(int share) {
    return 'Up to $share percent sure, the app asks you. Above that it chooses by itself, and you can still change it.';
  }

  @override
  String sureBelow(int share) {
    return 'Less than $share% sure: you are asked';
  }

  @override
  String sureAbove(int share) {
    return '$share% or more: chosen for you';
  }

  @override
  String get priceNoteTokens =>
      '“In” and “out” are for a million tokens, which are pieces of words or of a photo.';

  @override
  String get appLanguage => 'App language';

  @override
  String get languageAuto => 'Same as the phone';

  @override
  String get languageBeta => 'Beta';

  @override
  String get languageChanges =>
      'Your choice changes the app’s text, the names of our Indian dishes and the meal summary. Other foods stay in English.';

  @override
  String languageSummaryStays(String language) {
    return 'Summaries stay in $language. They are not available in this language yet.';
  }

  @override
  String get languageByAi =>
      'AI wrote these translations, and no native speaker has checked them yet. Those marked Beta probably have more mistakes.';

  @override
  String get languageReport => 'Report a mistake';

  @override
  String dishName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'roti': 'Roti (chapati)',
      'ghee_roti': 'Roti with ghee',
      'paratha': 'Plain paratha',
      'aloo_paratha': 'Aloo paratha',
      'naan': 'Naan',
      'poori': 'Poori',
      'jeera_rice': 'Jeera rice',
      'veg_pulao': 'Vegetable pulao',
      'chicken_biryani': 'Chicken biryani',
      'veg_biryani': 'Vegetable biryani',
      'khichdi': 'Moong dal khichdi',
      'dal_tadka': 'Dal tadka',
      'dal_makhani': 'Dal makhani',
      'rajma': 'Rajma masala',
      'chole': 'Chole (chana masala)',
      'kadhi': 'Kadhi',
      'palak_paneer': 'Palak paneer',
      'paneer_butter_masala': 'Paneer butter masala',
      'matar_paneer': 'Matar paneer',
      'aloo_gobi': 'Aloo gobi',
      'aloo_sabzi': 'Aloo sabzi',
      'bhindi_masala': 'Bhindi masala',
      'baingan_bharta': 'Baingan bharta',
      'chicken_curry': 'Chicken curry',
      'butter_chicken': 'Butter chicken',
      'tandoori_chicken': 'Tandoori chicken',
      'mutton_curry': 'Mutton curry',
      'raita': 'Cucumber raita',
      'chicken_65': 'Chicken 65',
      'poha': 'Poha',
      'samosa': 'Samosa',
      'pakora': 'Onion pakora',
      'parippu_vada': 'Parippu vada',
      'dhokla': 'Dhokla',
      'besan_chilla': 'Besan chilla',
      'pav_bhaji': 'Pav bhaji (bhaji only)',
      'masala_omelette': 'Masala omelette',
      'gulab_jamun': 'Gulab jamun',
      'kheer': 'Rice kheer',
      'gajar_halwa': 'Gajar halwa',
      'sooji_halwa': 'Sooji halwa',
      'besan_ladoo': 'Besan ladoo',
      'masala_chai_sugar': 'Milk tea with sugar',
      'masala_chai_plain': 'Milk tea without sugar',
      'sweet_lassi': 'Sweet lassi',
      'buttermilk': 'Salted buttermilk (chaas)',
      'idli': 'Idli',
      'dosa': 'Plain dosa',
      'masala_dosa': 'Masala dosa',
      'uttapam': 'Onion uttapam',
      'medu_vada': 'Medu vada',
      'upma': 'Rava upma',
      'ven_pongal': 'Ven pongal',
      'sambar': 'Sambar',
      'rasam': 'Rasam',
      'coconut_chutney': 'Coconut chutney',
      'lemon_rice': 'Lemon rice',
      'curd_rice': 'Curd rice',
      'puttu': 'Puttu',
      'kadala_curry': 'Kadala curry',
      'appam': 'Appam',
      'idiyappam': 'Idiyappam',
      'vegetable_stew': 'Kerala vegetable stew',
      'avial': 'Avial',
      'cabbage_thoran': 'Cabbage thoran',
      'beans_thoran': 'Green bean thoran',
      'kerala_parotta': 'Kerala parotta',
      'kerala_fish_curry': 'Kerala fish curry',
      'fish_fry': 'Fish fry',
      'beef_ularthiyathu': 'Kerala beef fry',
      'egg_curry': 'Egg curry',
      'pazham_pori': 'Pazham pori',
      'banana_chips': 'Kerala banana chips',
      'semiya_payasam': 'Semiya payasam',
      'filter_coffee_sugar': 'Filter coffee with sugar',
      'filter_coffee_plain': 'Filter coffee without sugar',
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
  String loseAbout(String weight, String percent) {
    return 'About $weight less a week, with $percent% less energy than you probably use.';
  }

  @override
  String gainAbout(String weight, String percent) {
    return 'About $weight more a week, with $percent% more energy than you probably use.';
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
  String macroPart(String percent, String grams, String unit) {
    return '$percent% of the energy\n$grams g per $unit';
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
  String extraWeightShort(String weight) {
    return '+$weight';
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
  String progressLoad(String unit) {
    return 'Estimated best single lift, in $unit';
  }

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
  String checkInDown(String weight) {
    return 'In a week your average weight went down by $weight.';
  }

  @override
  String checkInUp(String weight) {
    return 'In a week your average weight went up by $weight.';
  }

  @override
  String get checkInSame => 'Your average weight stayed the same.';

  @override
  String checkInWaist(String length) {
    return 'Your waist is $length smaller.';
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
    return '$before, then $after';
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
  String waistSaved(String length) {
    return 'Waist saved: $length';
  }

  @override
  String waistOn(String length, String day) {
    return '$length, $day';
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

  @override
  String get foodPictures => 'Download food pictures';

  @override
  String get foodPicturesNote =>
      'The small ones come together, so nobody learns what you eat. The large one loads when you open a food.';

  @override
  String pictureBy(String author, String licence) {
    return 'Photo: $author, $licence';
  }

  @override
  String get pictureCredits => 'Photo credits';

  @override
  String get pictureCreditsIntro =>
      'The pictures come from volunteers on Wikimedia Commons. They are made smaller, and some are cut. Tap one to see its licence.';

  @override
  String get leavesFood => 'Which picture of a food you open';

  @override
  String get foodDatabase => 'Food database';

  @override
  String get foodDatabaseNote => 'Every food, its numbers and its picture';

  @override
  String get allFoods => 'All foods';

  @override
  String foodCount(int count, String shown) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$shown foods',
      one: '1 food',
    );
    return '$_temp0';
  }

  @override
  String get foodSources => 'Sources';

  @override
  String get foodSourcesNote =>
      'When two sources have the same food, the search shows the one that stands higher. Meals you logged stay as they are.';

  @override
  String get yourFoods => 'Your foods';

  @override
  String get yourFoodsNote => 'Always on, always first';

  @override
  String get indianDishes => 'Indian dishes';

  @override
  String get packagedFoods => 'Packaged foods';

  @override
  String get sourceUsdaLong => 'USDA food data';

  @override
  String moveUp(String name) {
    return 'Move $name up';
  }

  @override
  String moveDown(String name) {
    return 'Move $name down';
  }

  @override
  String get pictures => 'Pictures';

  @override
  String get picturesAll => 'Keep all pictures on this phone';

  @override
  String picturesAllNote(String mb) {
    return '$mb MB, best over Wi-Fi. New ones follow by themselves.';
  }

  @override
  String picturesComing(String here, String total) {
    return '$here of $total are here';
  }

  @override
  String picturesHere(String total, String mb) {
    return 'All $total are here, $mb MB';
  }

  @override
  String get picturesStopped =>
      'It stopped. Check your connection, then try again.';

  @override
  String get picturesLook => 'Look for new pictures';

  @override
  String get picturesFresh => 'New pictures are here';

  @override
  String get picturesSame => 'You have the newest pictures';

  @override
  String get picturesFailed =>
      'The pictures did not load. Check your connection.';

  @override
  String get picturesDelete => 'Delete large pictures';

  @override
  String get picturesDeleted => 'Large pictures deleted';

  @override
  String get nutrientsShown => 'Nutrients to show';

  @override
  String get nutrientsShownNote =>
      'Besides protein, carbs and fat. Many foods have no data for some of these.';

  @override
  String get sugar => 'Sugar';

  @override
  String get satFat => 'Saturated fat';

  @override
  String get sodium => 'Sodium';

  @override
  String get filter => 'Filter';

  @override
  String get filterAll => 'All';

  @override
  String get filterEdited => 'Edited';

  @override
  String get filterHidden => 'Hidden';

  @override
  String filtersOn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count filters',
      one: '1 filter',
    );
    return '$_temp0';
  }

  @override
  String get filterClear => 'Clear filters';

  @override
  String filterShow(int count, String shown) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Show $shown foods',
      one: 'Show 1 food',
      zero: 'No foods',
    );
    return '$_temp0';
  }

  @override
  String get foodKind => 'Kind of food';

  @override
  String get foodSource => 'Source';

  @override
  String get foodOrder => 'Order';

  @override
  String get orderName => 'Name';

  @override
  String get orderKcal => 'Most calories';

  @override
  String get orderProtein => 'Most protein';

  @override
  String get kindFlatbread => 'Roti and dosa';

  @override
  String get kindBread => 'Bread';

  @override
  String get kindGrain => 'Rice and grains';

  @override
  String get kindCurry => 'Dal and curry';

  @override
  String get kindMeat => 'Meat';

  @override
  String get kindFish => 'Fish';

  @override
  String get kindEgg => 'Egg';

  @override
  String get kindDairy => 'Milk and curd';

  @override
  String get kindVegetable => 'Vegetables';

  @override
  String get kindFruit => 'Fruit';

  @override
  String get kindNut => 'Nuts and seeds';

  @override
  String get kindSweet => 'Sweets';

  @override
  String get kindSnack => 'Snacks';

  @override
  String get kindFastFood => 'Fast food';

  @override
  String get kindHotDrink => 'Tea and coffee';

  @override
  String get kindDrink => 'Cold drinks';

  @override
  String get kindFat => 'Oil and ghee';

  @override
  String get kindOther => 'Other';

  @override
  String get noFoodsHere => 'Nothing here';

  @override
  String get noFoodsYours => 'Foods you add yourself stand here.';

  @override
  String get noFoodsEdited =>
      'Open any food and tap Edit to change its numbers, name or picture.';

  @override
  String get noFoodsFavourites => 'Tap the star of a food to find it here.';

  @override
  String get noFoodsHidden =>
      'Foods you hide leave every list and search, and wait here.';

  @override
  String get noFoodsFilter =>
      'No food fits. Try fewer filters or another word.';

  @override
  String get noData => 'No data';

  @override
  String get hideFood => 'Hide';

  @override
  String get unhideFood => 'Show again';

  @override
  String get foodHidden => 'Hidden. Logged meals stay.';

  @override
  String get foodShown => 'The food is back';

  @override
  String get addToMeal => 'Add to a meal';

  @override
  String get backToOriginal => 'Back to the original';

  @override
  String get originalBack => 'The original is back';

  @override
  String get similarFood => 'A similar food';

  @override
  String updateOldMeals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count old meals have other numbers.',
      one: '1 old meal has other numbers.',
    );
    return '$_temp0';
  }

  @override
  String get updateOldMealsYes => 'Update';

  @override
  String oldMealsUpdated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count meals updated',
      one: '1 meal updated',
    );
    return '$_temp0';
  }

  @override
  String get picture => 'Picture';

  @override
  String get pictureTake => 'Take a photo';

  @override
  String get pictureChoose => 'Choose from the app';

  @override
  String get pictureNone => 'No picture';

  @override
  String get pictureUsual => 'The usual picture';

  @override
  String get pictureYours => 'Your photo';

  @override
  String get searchPictures => 'Search pictures';

  @override
  String get searchPackaged => 'Search packaged foods online';

  @override
  String get searchPackagedNote => 'Sends only this word to Open Food Facts';

  @override
  String packagedNone(String query) {
    return 'Open Food Facts has no complete product for “$query”.';
  }

  @override
  String get packagedBusy =>
      'Open Food Facts gets too many searches now. Try again in a minute.';

  @override
  String get ukBody =>
      'Many foods come from McCance and Widdowson’s Composition of Foods, published by the UK government. It contains public sector information licensed under the Open Government Licence v3.0. The UK does not endorse this app. Its carbs leave out fibre, those of the USDA include it.';

  @override
  String howToDo(String name) {
    return 'How to do $name';
  }

  @override
  String figureOf(String name, String muscles) {
    return 'Drawing of $name. $muscles.';
  }

  @override
  String get worksMost => 'Works most';

  @override
  String get helps => 'Helps';

  @override
  String get youNeed => 'You need';

  @override
  String get gearDumbbell => 'Dumbbells';

  @override
  String get gearBarbell => 'A barbell';

  @override
  String get gearMachine => 'A machine or a cable';

  @override
  String get stopFigure => 'Stop the movement';

  @override
  String get playFigure => 'Show the movement';

  @override
  String get figureStart => 'Start';

  @override
  String get figureEnd => 'End';

  @override
  String get tipsUnchecked =>
      'The drawing and the tips come from CaloLens. No trainer has checked them yet.';

  @override
  String get tipsInEnglish => 'The tips are only in English and Hindi for now.';

  @override
  String get logScan => 'Scan';

  @override
  String get scanTitle => 'Scan a packet';

  @override
  String get scanPoint => 'Barcode or nutrition table';

  @override
  String get scanPointTable => 'Point at the nutrition table';

  @override
  String get scanReading => 'Reading the table, hold still';

  @override
  String get scanReadingPhoto => 'Reading the photo';

  @override
  String get scanReadTable => 'Read the table instead';

  @override
  String get scanNowTable => 'Now the nutrition table';

  @override
  String get scanNotFound =>
      'Open Food Facts does not have this barcode yet. Point at the nutrition table, and the food is yours to use again.';

  @override
  String get scanNoValues =>
      'Open Food Facts has this product, but its nutrition values are missing or wrong. Point at the nutrition table on the packet.';

  @override
  String get scanTableOffline =>
      'Or point at the nutrition table. That works without internet.';

  @override
  String get scanType => 'Type the values';

  @override
  String get scanUnclear => 'The table is hard to read';

  @override
  String get scanUnclearTip =>
      'Hold the phone close and straight, away from shine.';

  @override
  String scanMissing(String names) {
    return 'Not found: $names.';
  }

  @override
  String get scanNoTable => 'No nutrition table found';

  @override
  String get scanNoTableTip =>
      'The whole table has to be in the photo, in English and in focus.';

  @override
  String scanReadWith(String provider) {
    return 'Read with $provider';
  }

  @override
  String scanAsking(String provider) {
    return '$provider is reading the table';
  }

  @override
  String get scanTableRead => 'The table is read';

  @override
  String get scanNumber => 'Or type the barcode';

  @override
  String get scanAgain => 'Scan again';

  @override
  String get scanTableOpen => 'Tap to check the numbers.';

  @override
  String get scanPrivacy =>
      'Tables are read on this phone. Only the barcode number is sent, to Open Food Facts. Its data comes from volunteers, so check it against the label.';

  @override
  String get scanRowNote => 'Fills in this form from its nutrition table';

  @override
  String get labelPhoto => 'Nutrition table';

  @override
  String get labelPhotoOpen => 'Photo of the nutrition table, open it';

  @override
  String get labelCompare => 'Compare the numbers with the photo.';

  @override
  String labelDoubts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Compare with the photo. $count numbers need a check.',
      one: 'Compare with the photo. 1 number needs a check.',
    );
    return '$_temp0';
  }

  @override
  String get labelCheck => 'Check';

  @override
  String get labelNotRead => 'Not read. Type it.';

  @override
  String get hundredMl => '100 ml';

  @override
  String get frontPhoto => 'Photo of the front';

  @override
  String get frontNoName =>
      'No name could be read. The photo is now its picture.';

  @override
  String get units => 'Units';

  @override
  String get unitsMetric => 'Metric';

  @override
  String get unitsUs => 'US';

  @override
  String get lockBackup => 'Lock with a passphrase';

  @override
  String get lockBackupOn =>
      'Only someone with the passphrase can open the file.';

  @override
  String get lockBackupOff => 'Anyone who has the file can read it.';

  @override
  String get backupPhotos => 'Add meal photos';

  @override
  String backupPhotosNote(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count photos',
      one: '1 photo',
    );
    return '$_temp0, about $size';
  }

  @override
  String get backupNoPhotos => 'No meal photos saved yet';

  @override
  String get backupSaving => 'Saving';

  @override
  String backupSavedOpen(String file) {
    return '$file\nKeep it in a safe place. Anyone who has it can read it.';
  }

  @override
  String photosRestored(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count photos are back beside their meals.',
      one: '1 photo is back beside its meal.',
    );
    return '$_temp0';
  }

  @override
  String get startSkip => 'Skip';

  @override
  String get startNext => 'Next';

  @override
  String get startNotNow => 'Not now';

  @override
  String get startLater => 'Later';

  @override
  String startPageOf(int n, int all) {
    return 'Page $n of $all';
  }

  @override
  String get startSkipped =>
      'Your answers are kept. You can go on in Settings at any time.';

  @override
  String get typeNumber => 'Tap to type it';

  @override
  String get startHello => 'Hello.';

  @override
  String get startHelloNote =>
      'We are three dots, and we have a few questions. You can change every answer later.';

  @override
  String get startHaveBackup => 'I have a backup';

  @override
  String get startPlate => 'What is on your plate?';

  @override
  String get startPlateNote => 'Tap a few foods. Chai counts. Sorry.';

  @override
  String startPlateAdd(String food, String kcal) {
    return 'Put on the plate: $food, $kcal kcal';
  }

  @override
  String get startPlateOff => 'Take the last one off';

  @override
  String get startAte => 'I really ate this';

  @override
  String get startPlaying => 'Just playing';

  @override
  String get startAteSaved => 'It is in your diary.';

  @override
  String get startKitchen => 'Which kitchen feels like home?';

  @override
  String get startKitchenNote =>
      'It helps to recognise your meals. Eat everything else too.';

  @override
  String get startBothKitchens => 'Both';

  @override
  String get startAge => 'How old are you?';

  @override
  String get startAgeNote => 'The cake is only decoration.';

  @override
  String get startYoung =>
      'The calorie calculator is only for adults, so we leave those questions out. Everything else works for you too.';

  @override
  String get startHeight => 'How tall are you?';

  @override
  String get startHeightNote => 'Taller by the second.';

  @override
  String get startWeight => 'What do you weigh?';

  @override
  String get startWeightNote => 'A number to start from, nothing more.';

  @override
  String get startFat => 'And your body fat?';

  @override
  String get startFatNote =>
      'A rough number is enough. It helps to find the right protein.';

  @override
  String get startFatEstimate => 'Estimate it for me';

  @override
  String get startFatChoose => 'Choose or measure';

  @override
  String get startMove => 'How much do you move?';

  @override
  String get startTraining => 'Do you lift weights?';

  @override
  String get startTrainingNote => 'Shopping bags don’t count. Yet.';

  @override
  String startTrainingDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days days a week',
      one: '1 day a week',
      zero: 'Not at the moment',
    );
    return '$_temp0';
  }

  @override
  String get startPlan => 'Want a workout plan?';

  @override
  String get startPlanNote => 'It tells you what to do on which day.';

  @override
  String get startPlanFits => 'Fits your days';

  @override
  String get startPlanTake => 'Follow this plan';

  @override
  String get startNoPlan => 'No plan';

  @override
  String get startAim => 'What would you like?';

  @override
  String get startOwnNumber => 'I have my own number';

  @override
  String get startCalculate => 'Work it out for me';

  @override
  String get startOwnNote => 'The calories you want to eat on a normal day.';

  @override
  String get startGoal => 'Your day in one number';

  @override
  String get startApp => 'Make it yours';

  @override
  String get startAppNote => 'Three switches, one dot each.';

  @override
  String get startLock => 'Lock backup files';

  @override
  String get startAi => 'Say it or snap it';

  @override
  String get startAiNote =>
      'A sentence or a photo becomes a meal. That needs a key from an AI service, and only gets what you send.';

  @override
  String get startAiConnect => 'Connect';

  @override
  String startAiConnected(String name) {
    return '$name is connected.';
  }

  @override
  String get startReady => 'Ready.';

  @override
  String get startReadyNote => 'The dots need a nap now. You can start.';

  @override
  String get startNoGoal => 'No goal yet. You find it in Settings.';

  @override
  String get startAgain => 'Play the start again';

  @override
  String get startAgainNote =>
      'Your answers are filled in, and your meals stay.';

  @override
  String get logHoldTip => 'Tip: hold Log and slide up to choose faster.';

  @override
  String get notifications => 'Notifications';

  @override
  String get notificationsOff => 'All off';

  @override
  String get notificationsNote => 'Meals, workouts, weight and backup';

  @override
  String get notificationsIntro =>
      'Reminders are made on this phone. They never show what you ate or what you weigh.';

  @override
  String get remindMeals => 'Meals not logged yet';

  @override
  String get remindMealsNote => 'Only while the meal is still empty';

  @override
  String remindAt(String time) {
    return 'At $time';
  }

  @override
  String remindUsual(String time) {
    return 'At $time, after your usual time';
  }

  @override
  String get remindNever => 'You do not log this meal';

  @override
  String get remindFollow => 'Follow my usual time';

  @override
  String get remindWorkout => 'Workout days';

  @override
  String get remindWorkoutNote => 'On the days of your plan';

  @override
  String get remindNoPlan => 'Starts when you follow a plan';

  @override
  String get remindRest => 'End of a rest';

  @override
  String get remindRestNote =>
      'A signal between two sets, also with the screen off';

  @override
  String get remindRestOpen =>
      'Only while the app is open. For a signal with the screen off, the phone has to allow exact times.';

  @override
  String get remindAllow => 'Allow';

  @override
  String get remindWeight => 'Weight once a week';

  @override
  String get remindWeightNote =>
      'Only if you did not weigh yourself for 7 days';

  @override
  String get remindCheckIn => 'Check-in every two weeks';

  @override
  String get remindCheckInNote => 'Only with enough meals and weights';

  @override
  String get remindBackup => 'Backup once a month';

  @override
  String get remindBackupNote => 'Only with new meals since the last one';

  @override
  String get remindBlocked =>
      'Your phone does not show messages from CaloLens. Allow them in the phone settings.';

  @override
  String get remindTest => 'Send a test';

  @override
  String get remindTestTitle => 'This is a test';

  @override
  String get remindTestBody => 'Your reminders will look like this.';

  @override
  String get remindMissing => 'No reminder came?';

  @override
  String get remindMissingBody =>
      'Some phones hold reminders back to save battery. Open the phone settings, choose CaloLens and allow it to start by itself and to run without battery limits. A reminder can also come up to an hour late.';

  @override
  String get noticeMealBody => 'What did you have? Say it, or take a photo.';

  @override
  String get noticeWorkout => 'Workout day';

  @override
  String noticeWorkoutBody(String name) {
    return 'Next: $name';
  }

  @override
  String get noticeRest => 'The rest is over';

  @override
  String get noticeRestBody => 'Time for the next set';

  @override
  String get noticeWeight => 'Time to weigh yourself';

  @override
  String get noticeWeightBody => 'Once a week is enough. The trend counts.';

  @override
  String get noticeCheckIn => 'Two weeks are over';

  @override
  String get noticeCheckInBody => 'See how your goal is going.';

  @override
  String get noticeBackup => 'Save a backup';

  @override
  String get noticeBackupBody => 'Your diary is only on this phone.';

  @override
  String get startRemind => 'Remind me of meals';

  @override
  String restLeft(String time) {
    return 'Rest: $time';
  }

  @override
  String restOver(String time) {
    return 'Rest over for $time';
  }

  @override
  String restLength(String time) {
    return 'Rest of $time. Tap to change it.';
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
  String get startNew => 'Is counting calories new to you?';

  @override
  String get startNewYes => 'Yes, explain it to me';

  @override
  String get startNewYesNote => '5 short pages';

  @override
  String get startNewNo => 'I have counted before';

  @override
  String get startNewNoNote => 'Only how to log a meal';

  @override
  String get startEnergy => 'What is a calorie?';

  @override
  String get startEnergyNote =>
      'A small amount of energy. Food gives it, and your body uses it, even while you sleep. The app writes it as kcal.';

  @override
  String get startEnergySame =>
      'One spoon of oil has about as much energy as one of these:';

  @override
  String get startBalance => 'Eat less, the same or more?';

  @override
  String get startBalanceNote => 'Compared with what your body uses.';

  @override
  String get startLess => 'Less';

  @override
  String get startSame => 'The same';

  @override
  String get startMore => 'More';

  @override
  String get startLessNote => 'Over weeks, your weight slowly goes down.';

  @override
  String get startSameNote => 'Your weight stays about the same.';

  @override
  String get startMoreNote => 'Over weeks, your weight slowly goes up.';

  @override
  String get startOneDay =>
      'One day changes very little. Salt and water move the scales too.';

  @override
  String get startThree => 'We are protein, carbs and fat.';

  @override
  String get startThreeNote =>
      'Food is a mix of us. You will see our colours all over the app.';

  @override
  String get startProtein =>
      'Builds and repairs your body. Dal, curd, eggs, paneer, fish.';

  @override
  String get startCarbs => 'Quick energy. Rice, roti, fruit, sugar.';

  @override
  String get startFatIs => 'A lot of energy in a small space. Oil, ghee, nuts.';

  @override
  String get startDay => 'One number a day';

  @override
  String get startDayNote =>
      'Your goal is about how much to eat in a day. This one is only an example.';

  @override
  String startDayOf(Object kcal) {
    return 'of $kcal';
  }

  @override
  String get startDayWeek =>
      'A little more or less is fine. The week counts, not one day.';

  @override
  String startLog(Object log) {
    return 'After you eat, tap $log';
  }

  @override
  String get startLogNote =>
      'It is the green button at the bottom of the app. Try it here. Nothing is saved.';

  @override
  String get startLogEmpty => 'Nothing here yet';

  @override
  String get startWay => 'Choose a way';

  @override
  String get startWayNote =>
      'Voice and photos need a key from an AI service. We come to that later.';

  @override
  String get startCheck => 'Check it';

  @override
  String get startCheckSaid => 'You said: “Dal and two rotis.”';

  @override
  String get startCheckPhoto => 'You took a photo of your plate.';

  @override
  String get startCheckSearch => 'You typed “dal”.';

  @override
  String get startCheckScan => 'You held the camera on a packet.';

  @override
  String get startCheckNote =>
      'The calories come from a food table. In the app you tap a food to change it or its amount.';

  @override
  String get startLogged => 'That is all.';

  @override
  String get startLoggedNote =>
      'The same after every meal, snack and drink. A guess is better than nothing.';

  @override
  String get startOtherWay => 'Try another way';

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
