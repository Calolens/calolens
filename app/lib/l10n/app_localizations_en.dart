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
  String get sourceRecipe => 'Our recipe, draft';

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
  String ofGoal(String goal) {
    return 'of $goal kcal';
  }

  @override
  String katoriFull(String slot, String kcal) {
    return '$slot, $kcal kcal logged. Add more';
  }

  @override
  String katoriLogged(String slot) {
    return '$slot, logged. Add more';
  }

  @override
  String katoriEmpty(String slot) {
    return '$slot, nothing logged. Add a meal';
  }

  @override
  String get setGoal => 'Set a daily goal';

  @override
  String get nothingLogged => 'Nothing logged for this day yet.';

  @override
  String copyPreviousDay(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Copy $count meals from the day before',
      one: 'Copy 1 meal from the day before',
    );
    return '$_temp0';
  }

  @override
  String get copied => 'Copied from the day before';

  @override
  String get logSpeak => 'Say or type';

  @override
  String get logPhoto => 'Photo';

  @override
  String get logSearch => 'Search';

  @override
  String get logBarcode => 'Barcode';

  @override
  String logTo(String slot) {
    return 'Add to $slot';
  }

  @override
  String added(String food) {
    return '$food added';
  }

  @override
  String get amount => 'Amount';

  @override
  String get amountInvalid => 'Enter an amount between 1 g and 2 kg.';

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
  String get searchIntro =>
      'Search works offline. Try \"idli\", \"ചോറ്\" or \"दाल\".';

  @override
  String get searchFailed => 'Search did not work. Try again.';

  @override
  String noResults(String query) {
    return 'No food matches \"$query\".';
  }

  @override
  String get addOwnFood => 'Add your own food';

  @override
  String get editFood => 'Edit food';

  @override
  String get deleteFoodTitle => 'Delete this food?';

  @override
  String get deleteFoodBody =>
      'It disappears from search. Meals you already logged stay as they are.';

  @override
  String get required => 'Needed';

  @override
  String get notANumber => 'Enter a number';

  @override
  String get servingWeightNeeded => 'Enter how much one serving weighs.';

  @override
  String get valuesImplausible =>
      'These numbers cannot be right for 100 g of food. Check them and try again.';

  @override
  String get aiEstimateNote =>
      'These numbers are an AI estimate, not from a food database. Check them before you save.';

  @override
  String get foodName => 'Food name';

  @override
  String get brandOptional => 'Brand (optional)';

  @override
  String get usualMeasure => 'Usual measure';

  @override
  String get weighs => 'Weight of one';

  @override
  String get per100g => 'Per 100 g';

  @override
  String get perServing => 'Per measure';

  @override
  String get speakTitle => 'Say or type your meal';

  @override
  String get speakHint => '2 idli, sambar and filter coffee with sugar';

  @override
  String get listening => 'Listening. Tap to stop.';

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
  String get tapToSpeak => 'Tap and say what you ate, in your language';

  @override
  String get speakNeedsProvider =>
      'Speaking needs an AI provider. Typing works offline.';

  @override
  String speakUnsupported(String provider) {
    return '$provider does not turn speech into text here. Type your meal.';
  }

  @override
  String get setUpAi => 'Set up AI';

  @override
  String get micDenied =>
      'CaloLens may not use the microphone. Allow it in your phone\'s settings, or type your meal.';

  @override
  String get micFailed =>
      'The microphone did not start. Type your meal, or try again.';

  @override
  String get noFoodInText =>
      'No food found in that. Try naming the dishes, for example \"2 idli and sambar\".';

  @override
  String get workOffline => 'Match on this phone instead';

  @override
  String get findFoods => 'Find foods';

  @override
  String get staysOnPhone => 'Matched on this phone. Nothing is sent.';

  @override
  String textGoesTo(String provider) {
    return 'Your words go to $provider with your key.';
  }

  @override
  String get stopRecording => 'Stop recording';

  @override
  String get openAiSettings => 'Open AI settings';

  @override
  String get photoTitle => 'Photo of your meal';

  @override
  String get photoTips =>
      'Take the photo from slightly above, with the whole plate in view.';

  @override
  String get camera => 'Camera';

  @override
  String get gallery => 'Gallery';

  @override
  String get noteOptional => 'Note (optional)';

  @override
  String get noteHint => 'Cooked in ghee, half eaten';

  @override
  String get cameraFailed =>
      'The camera or gallery did not open. Check the app\'s permissions.';

  @override
  String get photoUnreadable => 'This file is not a photo the app can read.';

  @override
  String get noFoodInPhoto =>
      'No food found in this photo. Try another photo, or search for the food.';

  @override
  String photoGoesTo(String provider) {
    return 'The photo goes to $provider with your key, without its location.';
  }

  @override
  String get photoNeedsAi => 'Finding food in photos needs an AI provider.';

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
      other: 'Please check $count foods',
      one: 'Please check 1 food',
    );
    return '$_temp0';
  }

  @override
  String get decisionsFailed =>
      'The second AI step did not answer, so simple rules picked these. Please check each food.';

  @override
  String youSaid(String text) {
    return '\"$text\"';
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
  String get discardTitle => 'Leave without saving?';

  @override
  String get discardBody => 'Your changes to this meal will be lost.';

  @override
  String get discard => 'Leave';

  @override
  String moreFor(String food) {
    return 'More options for $food';
  }

  @override
  String get changeFood => 'Change food';

  @override
  String heardAs(String name) {
    return 'from \"$name\"';
  }

  @override
  String get askFood => 'Is this the right food?';

  @override
  String get somethingElse => 'Something else';

  @override
  String get askAmount => 'How much was it?';

  @override
  String get askHidden => 'Some food may be hidden. How much was it?';

  @override
  String get amountIsRight => 'This amount is right';

  @override
  String noMatch(String name) {
    return 'No match for \"$name\"';
  }

  @override
  String chooseFirst(String name) {
    return 'Choose a food for \"$name\" or remove it, then save.';
  }

  @override
  String get noMatchBody => 'Search for it, add it yourself, or remove it.';

  @override
  String askForEstimate(String provider) {
    return 'Ask $provider for an estimate';
  }

  @override
  String rangeAndMacros(String low, String high, String protein) {
    return '$low to $high kcal, $protein g protein';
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
  String get writtenHere => 'Written on this phone';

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
  String get barcodeTitle => 'Barcode';

  @override
  String get scanBarcode => 'Scan a barcode';

  @override
  String get barcodeNumber => 'Barcode number';

  @override
  String get lookUp => 'Look up';

  @override
  String get barcodeInvalid => 'A food barcode has 8 to 14 digits.';

  @override
  String get barcodeNotFound =>
      'Open Food Facts does not have this product yet.';

  @override
  String get barcodeIncomplete =>
      'Open Food Facts has this product, but its nutrition values are missing or wrong.';

  @override
  String get barcodeOffline =>
      'No connection. Products you scanned before still work offline.';

  @override
  String get barcodeUnavailable =>
      'Open Food Facts is not answering. Try again later.';

  @override
  String get barcodeOff =>
      'Online lookup is turned off in Settings, and this product is not saved on your phone.';

  @override
  String get barcodePrivacy =>
      'Only the barcode number is sent, to Open Food Facts. Its data comes from volunteers, so check it against the label.';

  @override
  String get addFromLabel => 'Add it from the label';

  @override
  String lastDays(int count) {
    return '$count days';
  }

  @override
  String get energyByDay => 'Energy by day';

  @override
  String get daysLoggedTitle => 'Days logged';

  @override
  String daysLogged(int count, int days) {
    return '$count of $days days logged';
  }

  @override
  String get trendsEmpty => 'Log a few meals to see how your days compare.';

  @override
  String averageKcal(String value) {
    return '$value kcal on average';
  }

  @override
  String get averagePerDay => 'Average on logged days';

  @override
  String goalLine(String goal) {
    return 'Dashed line: your goal of $goal kcal';
  }

  @override
  String get weight => 'Weight';

  @override
  String get addWeight => 'Add weight';

  @override
  String get weightToday => 'Weight today';

  @override
  String get weightInvalid => 'Enter a weight between 20 and 400 kg.';

  @override
  String get weightEmpty => 'No weight added in this period.';

  @override
  String get goalTitle => 'Daily goal';

  @override
  String get goalCalculate => 'Work it out';

  @override
  String get goalOwn => 'I have a goal';

  @override
  String get dailyEnergy => 'Daily energy';

  @override
  String get age => 'Age';

  @override
  String get height => 'Height';

  @override
  String get sex => 'Sex';

  @override
  String get sexHelp =>
      'The formula uses this. Without it, the app uses the middle value.';

  @override
  String get female => 'Female';

  @override
  String get male => 'Male';

  @override
  String get preferNotToSay => 'Prefer not to say';

  @override
  String get activity => 'Activity';

  @override
  String get activitySedentary => 'Mostly sitting';

  @override
  String get activityLight => 'Light exercise 1 to 3 days a week';

  @override
  String get activityModerate => 'Exercise 3 to 5 days a week';

  @override
  String get activityActive => 'Exercise 6 to 7 days a week';

  @override
  String get activityVeryActive => 'Physical job or hard training';

  @override
  String get pace => 'Aim';

  @override
  String get paceMaintain => 'Keep my weight';

  @override
  String paceLose(String kg) {
    return 'Lose $kg kg a week';
  }

  @override
  String paceGain(String kg) {
    return 'Gain $kg kg a week';
  }

  @override
  String get goalAdultsOnly =>
      'The calculator is made for adults. If you are under 18, please ask a doctor or dietitian.';

  @override
  String perDay(String kcal) {
    return '$kcal kcal a day';
  }

  @override
  String goalMacros(String protein, String carbs, String fat) {
    return '$protein g protein, $carbs g carbs, $fat g fat';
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
  String get aiTitle => 'AI provider';

  @override
  String get aiIntro =>
      'AI can find foods in photos and speech. It runs on your own account with a provider you pick. CaloLens has no server and never sees your meals.';

  @override
  String get inUse => 'In use';

  @override
  String get offlineNow => 'Staying offline';

  @override
  String get goOffline => 'Stop using AI';

  @override
  String get customServer => 'Your own server';

  @override
  String get sarvamNote =>
      'Best for speech and summaries in Indian languages. Photos use open models hosted by Sarvam.';

  @override
  String get openaiNote => 'Photos, speech and text.';

  @override
  String get anthropicNote => 'Photos and text. No speech.';

  @override
  String get customNote => 'Any OpenAI-compatible server with HTTPS.';

  @override
  String get sarvamData =>
      'Sarvam\'s documents disagree about training. Its privacy policy says content is used unless you opt out. Its licence says it is not used unless you opt in. Check the setting in your Sarvam account.';

  @override
  String get openaiData =>
      'OpenAI\'s own terms decide how long your data is kept and how it is used. Read them before you agree.';

  @override
  String get anthropicData =>
      'Anthropic\'s own terms decide how long your data is kept and how it is used. The default model needs 30 days of data retention. Read the terms before you agree.';

  @override
  String get customData =>
      'Whoever runs this server can read what you send. Only use a server you trust.';

  @override
  String get whatIsSent => 'What this provider gets';

  @override
  String get sendsPhoto =>
      'Meal photos you choose to analyse, made smaller and without location';

  @override
  String get sendsVoice =>
      'Voice recordings, which this phone deletes right after sending';

  @override
  String get sendsNumbers =>
      'What you type, and the foods and numbers of saved meals for a summary';

  @override
  String get neverSends =>
      'Never your weight, your earlier diary days or your other settings';

  @override
  String get getKey => 'Get a key';

  @override
  String get readPrivacyPolicy => 'Privacy policy';

  @override
  String get serverAddress => 'Server address';

  @override
  String get apiKey => 'API key';

  @override
  String get apiKeyOptional => 'API key (if needed)';

  @override
  String get keySaved => 'A key is saved. Leave empty to keep it.';

  @override
  String get keyStored =>
      'Kept only in this phone\'s secure storage. Your provider bills you for use.';

  @override
  String get models => 'Models';

  @override
  String get modelsHelp => 'Change these only if a model name stops working';

  @override
  String get jobPhoto => 'Photos';

  @override
  String get jobText => 'Text';

  @override
  String get jobPhotoDecision => 'Photo decisions';

  @override
  String get jobTextDecision => 'Text decisions';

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
  String get modelNeeded => 'Enter a model name for photos.';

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
    return '$provider does not know the model set in the app. Check the model names.';
  }

  @override
  String errorRefused(String provider) {
    return '$provider declined to answer. Try different words or another photo.';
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
      'No words were heard. Hold the phone closer and try again, or type your meal.';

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
  String get backupIntro =>
      'A backup file holds your diary, foods, goals and weight, locked with a passphrase. It leaves out photos, API keys and AI history. Restoring adds to your diary and deletes nothing.';

  @override
  String get passphrase => 'Passphrase';

  @override
  String get passphraseAgain => 'Passphrase again, for a new backup';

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
  String get createBackup => 'Create backup file';

  @override
  String get restoreBackup => 'Restore from a file';

  @override
  String get backupSaved => 'Backup saved.';

  @override
  String backupRestored(int meals, int foods) {
    String _temp0 = intl.Intl.pluralLogic(
      meals,
      locale: localeName,
      other: '$meals meals',
      one: '1 meal',
    );
    String _temp1 = intl.Intl.pluralLogic(
      foods,
      locale: localeName,
      other: ' and $foods foods',
      one: ' and 1 food',
      zero: '',
    );
    return 'Restored $_temp0$_temp1.';
  }

  @override
  String get backupNotABackup => 'This is not a CaloLens backup.';

  @override
  String get backupTooNew =>
      'This backup comes from a newer version. Update CaloLens first.';

  @override
  String get backupWrongPassphrase =>
      'The passphrase is wrong, or the file was changed.';

  @override
  String get backupDamaged => 'The backup is damaged. Nothing was changed.';

  @override
  String get backupFailed => 'That did not work. Nothing was changed.';

  @override
  String get summaries => 'Summaries';

  @override
  String get aiSummaries => 'AI summaries';

  @override
  String get appearance => 'Appearance';

  @override
  String get themeAutomatic => 'Automatic';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get themeNote => 'Automatic follows your phone.';

  @override
  String get aiSummariesNote =>
      'Written by your AI provider from confirmed numbers';

  @override
  String get summaryLanguage => 'Language for AI summaries';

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
  String get keepPhotosNote => 'Otherwise they are deleted after logging';

  @override
  String get barcodeLookup => 'Look up barcodes online';

  @override
  String get barcodeLookupNote => 'Sends the barcode number to Open Food Facts';

  @override
  String get dataTitle => 'Data';

  @override
  String get aiActivity => 'What was sent to AI';

  @override
  String get privacyIntro =>
      'Every request to an AI provider is listed here, on this phone only. Photos and recordings are not kept in this list.';

  @override
  String get nothingSent => 'Nothing has been sent.';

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
  String estimatedCost(String amount) {
    return 'About Rs $amount before tax, from Sarvam\'s December 2026 prices. Your Sarvam account shows the real cost.';
  }

  @override
  String get latestRequests => 'Latest requests';

  @override
  String failed(String kind) {
    return '$kind, failed';
  }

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
  String get deleteHistoryTitle => 'Delete the AI history?';

  @override
  String get deleteHistoryBody =>
      'This clears the list on your phone. It does not delete what a provider may have kept.';

  @override
  String get sourcesTitle => 'Food data and licences';

  @override
  String get usdaBody =>
      'Basic foods come from the U.S. Department of Agriculture. This data is in the public domain (CC0). USDA does not endorse this app.';

  @override
  String get recipesTitle => 'CaloLens recipes';

  @override
  String get recipesBody =>
      'Indian dishes are calculated from our own recipes and USDA ingredients. They are first drafts that nobody has checked by weighing yet. Your cooking may differ a lot, above all in oil.';

  @override
  String get offBody =>
      'Scanned products come from Open Food Facts and its volunteers, under the Open Database License (ODbL). They are stored apart from other foods.';

  @override
  String get rangesTitle => 'About the calorie ranges';

  @override
  String get rangesBody =>
      'The range on the review screen is an assumption, not a measured error: about 10% for weighed food, 20% for household measures, 25% for typed or spoken amounts and 35% for photos.';

  @override
  String databaseVersion(String version) {
    return 'Food database $version';
  }

  @override
  String get softwareLicences => 'Software licences';

  @override
  String get legalese => 'Free software under the AGPL-3.0 licence.';

  @override
  String get welcomeTitle => 'Say it or snap it';

  @override
  String get welcomeBody =>
      'Log Indian and other meals by voice, photo or search. Your diary is encrypted and stays on this phone. There is no account and no CaloLens server.';

  @override
  String get useSarvam => 'Use Sarvam AI';

  @override
  String get chooseOther => 'Choose another provider';

  @override
  String get continueOffline => 'Continue offline';

  @override
  String get quickMatch => 'Quick match';

  @override
  String get quickMatchBody =>
      'Suggests dishes from a photo on this phone, without an AI provider and without internet. You choose the right one and the amount.';

  @override
  String quickMatchGet(int mb) {
    return 'Download ($mb MB)';
  }

  @override
  String quickMatchAskTitle(int mb) {
    return 'Download $mb MB?';
  }

  @override
  String get quickMatchAskBody =>
      'The file comes from Hugging Face and takes the same space on your phone. Use Wi-Fi if your data is limited.';

  @override
  String get quickMatchFailed =>
      'The download stopped. It continues where it left off.';

  @override
  String quickMatchRemove(int mb) {
    return 'Remove from this phone ($mb MB)';
  }

  @override
  String get quickMatchUse => 'Suggest on this phone';

  @override
  String get quickMatchPick => 'Which one is it?';

  @override
  String get quickMatchBroken =>
      'Quick match did not work on this phone. Search for the food instead.';

  @override
  String get quickMatchSource =>
      'Photo suggestions use SigLIP 2 by Google, converted for phones by litert-community, under the Apache 2.0 licence.';

  @override
  String get download => 'Download';

  @override
  String downloaded(int percent, int mb) {
    return '$percent% of $mb MB';
  }

  @override
  String get startFailedTitle => 'Your diary did not open';

  @override
  String get startFailed =>
      'Something went wrong while opening the app\'s data. Your diary has not been changed.';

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
  String get addMeal => 'Add a meal';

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
  String get emptyDayTitle => 'What did you eat?';

  @override
  String get tryExample => 'Try one of these';

  @override
  String get example1 => '2 idli, sambar and filter coffee';

  @override
  String get example2 => '1 katori dal, 2 roti and curd';

  @override
  String get example3 => 'Chicken biryani, half a plate';

  @override
  String get allSet => 'Everything is matched. Save, or change an amount.';
}
