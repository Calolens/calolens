import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[Locale('en')];

  /// No description provided for @today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get today;

  /// No description provided for @yesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get yesterday;

  /// No description provided for @diary.
  ///
  /// In en, this message translates to:
  /// **'Diary'**
  String get diary;

  /// No description provided for @trends.
  ///
  /// In en, this message translates to:
  /// **'Trends'**
  String get trends;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @slotBreakfast.
  ///
  /// In en, this message translates to:
  /// **'Breakfast'**
  String get slotBreakfast;

  /// No description provided for @slotLunch.
  ///
  /// In en, this message translates to:
  /// **'Lunch'**
  String get slotLunch;

  /// No description provided for @slotSnack.
  ///
  /// In en, this message translates to:
  /// **'Snack'**
  String get slotSnack;

  /// No description provided for @slotDinner.
  ///
  /// In en, this message translates to:
  /// **'Dinner'**
  String get slotDinner;

  /// No description provided for @kcal.
  ///
  /// In en, this message translates to:
  /// **'{value} kcal'**
  String kcal(String value);

  /// No description provided for @protein.
  ///
  /// In en, this message translates to:
  /// **'Protein'**
  String get protein;

  /// No description provided for @carbs.
  ///
  /// In en, this message translates to:
  /// **'Carbs'**
  String get carbs;

  /// No description provided for @fatName.
  ///
  /// In en, this message translates to:
  /// **'Fat'**
  String get fatName;

  /// No description provided for @fiber.
  ///
  /// In en, this message translates to:
  /// **'Fibre'**
  String get fiber;

  /// No description provided for @energy.
  ///
  /// In en, this message translates to:
  /// **'Energy'**
  String get energy;

  /// No description provided for @unitPiece.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{piece} other{pieces}}'**
  String unitPiece(int n);

  /// No description provided for @unitKatori.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{katori} other{katoris}}'**
  String unitKatori(int n);

  /// No description provided for @unitBowl.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{bowl} other{bowls}}'**
  String unitBowl(int n);

  /// No description provided for @unitCup.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{cup} other{cups}}'**
  String unitCup(int n);

  /// No description provided for @unitGlass.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{glass} other{glasses}}'**
  String unitGlass(int n);

  /// No description provided for @unitPlate.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{plate} other{plates}}'**
  String unitPlate(int n);

  /// No description provided for @unitLadle.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{ladle} other{ladles}}'**
  String unitLadle(int n);

  /// No description provided for @unitTablespoon.
  ///
  /// In en, this message translates to:
  /// **'tbsp'**
  String get unitTablespoon;

  /// No description provided for @unitTeaspoon.
  ///
  /// In en, this message translates to:
  /// **'tsp'**
  String get unitTeaspoon;

  /// No description provided for @unitSlice.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{slice} other{slices}}'**
  String unitSlice(int n);

  /// No description provided for @unitServing.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{serving} other{servings}}'**
  String unitServing(int n);

  /// No description provided for @fatNone.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get fatNone;

  /// No description provided for @fatLittle.
  ///
  /// In en, this message translates to:
  /// **'A little'**
  String get fatLittle;

  /// No description provided for @fatNormal.
  ///
  /// In en, this message translates to:
  /// **'Usual'**
  String get fatNormal;

  /// No description provided for @fatLots.
  ///
  /// In en, this message translates to:
  /// **'A lot'**
  String get fatLots;

  /// No description provided for @fatQuestion.
  ///
  /// In en, this message translates to:
  /// **'How much oil, ghee or butter?'**
  String get fatQuestion;

  /// No description provided for @sourceUsda.
  ///
  /// In en, this message translates to:
  /// **'USDA'**
  String get sourceUsda;

  /// No description provided for @sourceRecipe.
  ///
  /// In en, this message translates to:
  /// **'Our recipe, draft'**
  String get sourceRecipe;

  /// No description provided for @sourceOff.
  ///
  /// In en, this message translates to:
  /// **'Open Food Facts'**
  String get sourceOff;

  /// No description provided for @sourceUser.
  ///
  /// In en, this message translates to:
  /// **'Your food'**
  String get sourceUser;

  /// No description provided for @sourceAi.
  ///
  /// In en, this message translates to:
  /// **'AI estimate'**
  String get sourceAi;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// No description provided for @undo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get undo;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @remove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get remove;

  /// No description provided for @add.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get add;

  /// No description provided for @search.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get search;

  /// No description provided for @clear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get clear;

  /// No description provided for @tryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get tryAgain;

  /// No description provided for @mealsLogged.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{meal logged} other{meals logged}}'**
  String mealsLogged(int count);

  /// No description provided for @ofGoal.
  ///
  /// In en, this message translates to:
  /// **'of {goal} kcal'**
  String ofGoal(String goal);

  /// No description provided for @katoriFull.
  ///
  /// In en, this message translates to:
  /// **'{slot}, {kcal} kcal logged. Add more'**
  String katoriFull(String slot, String kcal);

  /// No description provided for @katoriLogged.
  ///
  /// In en, this message translates to:
  /// **'{slot}, logged. Add more'**
  String katoriLogged(String slot);

  /// No description provided for @katoriEmpty.
  ///
  /// In en, this message translates to:
  /// **'{slot}, nothing logged. Add a meal'**
  String katoriEmpty(String slot);

  /// No description provided for @setGoal.
  ///
  /// In en, this message translates to:
  /// **'Set a daily goal'**
  String get setGoal;

  /// No description provided for @nothingLogged.
  ///
  /// In en, this message translates to:
  /// **'Nothing logged for this day yet.'**
  String get nothingLogged;

  /// No description provided for @copyPreviousDay.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Copy 1 meal from the day before} other{Copy {count} meals from the day before}}'**
  String copyPreviousDay(int count);

  /// No description provided for @copied.
  ///
  /// In en, this message translates to:
  /// **'Copied from the day before'**
  String get copied;

  /// No description provided for @logSpeak.
  ///
  /// In en, this message translates to:
  /// **'Say or type'**
  String get logSpeak;

  /// No description provided for @logPhoto.
  ///
  /// In en, this message translates to:
  /// **'Photo'**
  String get logPhoto;

  /// No description provided for @logSearch.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get logSearch;

  /// No description provided for @logBarcode.
  ///
  /// In en, this message translates to:
  /// **'Barcode'**
  String get logBarcode;

  /// No description provided for @logTo.
  ///
  /// In en, this message translates to:
  /// **'Add to {slot}'**
  String logTo(String slot);

  /// No description provided for @added.
  ///
  /// In en, this message translates to:
  /// **'{food} added'**
  String added(String food);

  /// No description provided for @amount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get amount;

  /// No description provided for @amountInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter an amount between 1 g and 2 kg.'**
  String get amountInvalid;

  /// No description provided for @addFavourite.
  ///
  /// In en, this message translates to:
  /// **'Add to favourites'**
  String get addFavourite;

  /// No description provided for @removeFavourite.
  ///
  /// In en, this message translates to:
  /// **'Remove from favourites'**
  String get removeFavourite;

  /// No description provided for @searchHint.
  ///
  /// In en, this message translates to:
  /// **'Search foods'**
  String get searchHint;

  /// No description provided for @favourites.
  ///
  /// In en, this message translates to:
  /// **'Favourites'**
  String get favourites;

  /// No description provided for @recent.
  ///
  /// In en, this message translates to:
  /// **'Recent'**
  String get recent;

  /// No description provided for @searchIntro.
  ///
  /// In en, this message translates to:
  /// **'Search works offline. Try \"idli\", \"ചോറ്\" or \"दाल\".'**
  String get searchIntro;

  /// No description provided for @searchFailed.
  ///
  /// In en, this message translates to:
  /// **'Search did not work. Try again.'**
  String get searchFailed;

  /// No description provided for @noResults.
  ///
  /// In en, this message translates to:
  /// **'No food matches \"{query}\".'**
  String noResults(String query);

  /// No description provided for @addOwnFood.
  ///
  /// In en, this message translates to:
  /// **'Add your own food'**
  String get addOwnFood;

  /// No description provided for @editFood.
  ///
  /// In en, this message translates to:
  /// **'Edit food'**
  String get editFood;

  /// No description provided for @deleteFoodTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete this food?'**
  String get deleteFoodTitle;

  /// No description provided for @deleteFoodBody.
  ///
  /// In en, this message translates to:
  /// **'It disappears from search. Meals you already logged stay as they are.'**
  String get deleteFoodBody;

  /// No description provided for @required.
  ///
  /// In en, this message translates to:
  /// **'Needed'**
  String get required;

  /// No description provided for @notANumber.
  ///
  /// In en, this message translates to:
  /// **'Enter a number'**
  String get notANumber;

  /// No description provided for @servingWeightNeeded.
  ///
  /// In en, this message translates to:
  /// **'Enter how much one serving weighs.'**
  String get servingWeightNeeded;

  /// No description provided for @valuesImplausible.
  ///
  /// In en, this message translates to:
  /// **'These numbers cannot be right for 100 g of food. Check them and try again.'**
  String get valuesImplausible;

  /// No description provided for @aiEstimateNote.
  ///
  /// In en, this message translates to:
  /// **'These numbers are an AI estimate, not from a food database. Check them before you save.'**
  String get aiEstimateNote;

  /// No description provided for @foodName.
  ///
  /// In en, this message translates to:
  /// **'Food name'**
  String get foodName;

  /// No description provided for @brandOptional.
  ///
  /// In en, this message translates to:
  /// **'Brand (optional)'**
  String get brandOptional;

  /// No description provided for @usualMeasure.
  ///
  /// In en, this message translates to:
  /// **'Usual measure'**
  String get usualMeasure;

  /// No description provided for @weighs.
  ///
  /// In en, this message translates to:
  /// **'Weight of one'**
  String get weighs;

  /// No description provided for @per100g.
  ///
  /// In en, this message translates to:
  /// **'Per 100 g'**
  String get per100g;

  /// No description provided for @perServing.
  ///
  /// In en, this message translates to:
  /// **'Per measure'**
  String get perServing;

  /// No description provided for @speakTitle.
  ///
  /// In en, this message translates to:
  /// **'Say or type your meal'**
  String get speakTitle;

  /// No description provided for @speakHint.
  ///
  /// In en, this message translates to:
  /// **'2 idli, sambar and filter coffee with sugar'**
  String get speakHint;

  /// No description provided for @listening.
  ///
  /// In en, this message translates to:
  /// **'Listening. Tap to stop.'**
  String get listening;

  /// No description provided for @transcribing.
  ///
  /// In en, this message translates to:
  /// **'{provider} is turning your speech into text'**
  String transcribing(String provider);

  /// No description provided for @analysing.
  ///
  /// In en, this message translates to:
  /// **'{provider} is finding the foods'**
  String analysing(String provider);

  /// No description provided for @matching.
  ///
  /// In en, this message translates to:
  /// **'Finding the foods'**
  String get matching;

  /// No description provided for @tapToSpeak.
  ///
  /// In en, this message translates to:
  /// **'Tap and say what you ate, in your language'**
  String get tapToSpeak;

  /// No description provided for @speakNeedsProvider.
  ///
  /// In en, this message translates to:
  /// **'Speaking needs an AI provider. Typing works offline.'**
  String get speakNeedsProvider;

  /// No description provided for @speakUnsupported.
  ///
  /// In en, this message translates to:
  /// **'{provider} does not turn speech into text here. Type your meal.'**
  String speakUnsupported(String provider);

  /// No description provided for @setUpAi.
  ///
  /// In en, this message translates to:
  /// **'Set up AI'**
  String get setUpAi;

  /// No description provided for @micDenied.
  ///
  /// In en, this message translates to:
  /// **'CaloLens may not use the microphone. Allow it in your phone\'s settings, or type your meal.'**
  String get micDenied;

  /// No description provided for @micFailed.
  ///
  /// In en, this message translates to:
  /// **'The microphone did not start. Type your meal, or try again.'**
  String get micFailed;

  /// No description provided for @noFoodInText.
  ///
  /// In en, this message translates to:
  /// **'No food found in that. Try naming the dishes, for example \"2 idli and sambar\".'**
  String get noFoodInText;

  /// No description provided for @workOffline.
  ///
  /// In en, this message translates to:
  /// **'Match on this phone instead'**
  String get workOffline;

  /// No description provided for @findFoods.
  ///
  /// In en, this message translates to:
  /// **'Find foods'**
  String get findFoods;

  /// No description provided for @staysOnPhone.
  ///
  /// In en, this message translates to:
  /// **'Matched on this phone. Nothing is sent.'**
  String get staysOnPhone;

  /// No description provided for @textGoesTo.
  ///
  /// In en, this message translates to:
  /// **'Your words go to {provider} with your key.'**
  String textGoesTo(String provider);

  /// No description provided for @stopRecording.
  ///
  /// In en, this message translates to:
  /// **'Stop recording'**
  String get stopRecording;

  /// No description provided for @openAiSettings.
  ///
  /// In en, this message translates to:
  /// **'Open AI settings'**
  String get openAiSettings;

  /// No description provided for @photoTitle.
  ///
  /// In en, this message translates to:
  /// **'Photo of your meal'**
  String get photoTitle;

  /// No description provided for @photoTips.
  ///
  /// In en, this message translates to:
  /// **'Take the photo from slightly above, with the whole plate in view.'**
  String get photoTips;

  /// No description provided for @camera.
  ///
  /// In en, this message translates to:
  /// **'Camera'**
  String get camera;

  /// No description provided for @gallery.
  ///
  /// In en, this message translates to:
  /// **'Gallery'**
  String get gallery;

  /// No description provided for @noteOptional.
  ///
  /// In en, this message translates to:
  /// **'Note (optional)'**
  String get noteOptional;

  /// No description provided for @noteHint.
  ///
  /// In en, this message translates to:
  /// **'Cooked in ghee, half eaten'**
  String get noteHint;

  /// No description provided for @cameraFailed.
  ///
  /// In en, this message translates to:
  /// **'The camera or gallery did not open. Check the app\'s permissions.'**
  String get cameraFailed;

  /// No description provided for @photoUnreadable.
  ///
  /// In en, this message translates to:
  /// **'This file is not a photo the app can read.'**
  String get photoUnreadable;

  /// No description provided for @noFoodInPhoto.
  ///
  /// In en, this message translates to:
  /// **'No food found in this photo. Try another photo, or search for the food.'**
  String get noFoodInPhoto;

  /// No description provided for @photoGoesTo.
  ///
  /// In en, this message translates to:
  /// **'The photo goes to {provider} with your key, without its location.'**
  String photoGoesTo(String provider);

  /// No description provided for @photoNeedsAi.
  ///
  /// In en, this message translates to:
  /// **'Finding food in photos needs an AI provider.'**
  String get photoNeedsAi;

  /// No description provided for @mealPhoto.
  ///
  /// In en, this message translates to:
  /// **'Your meal photo'**
  String get mealPhoto;

  /// No description provided for @reviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Check your meal'**
  String get reviewTitle;

  /// No description provided for @editMeal.
  ///
  /// In en, this message translates to:
  /// **'Edit meal'**
  String get editMeal;

  /// No description provided for @pleaseCheck.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Please check 1 food} other{Please check {count} foods}}'**
  String pleaseCheck(int count);

  /// No description provided for @decisionsFailed.
  ///
  /// In en, this message translates to:
  /// **'The second AI step did not answer, so simple rules picked these. Please check each food.'**
  String get decisionsFailed;

  /// No description provided for @youSaid.
  ///
  /// In en, this message translates to:
  /// **'\"{text}\"'**
  String youSaid(String text);

  /// No description provided for @workedOutHere.
  ///
  /// In en, this message translates to:
  /// **'Worked out on this phone'**
  String get workedOutHere;

  /// No description provided for @sentTo.
  ///
  /// In en, this message translates to:
  /// **'Sent to {provider} with your key'**
  String sentTo(String provider);

  /// No description provided for @addFood.
  ///
  /// In en, this message translates to:
  /// **'Add food'**
  String get addFood;

  /// No description provided for @photoLimits.
  ///
  /// In en, this message translates to:
  /// **'A photo cannot show hidden oil or food underneath, so amounts are estimates.'**
  String get photoLimits;

  /// No description provided for @removed.
  ///
  /// In en, this message translates to:
  /// **'{food} removed'**
  String removed(String food);

  /// No description provided for @mealDeleted.
  ///
  /// In en, this message translates to:
  /// **'Meal deleted'**
  String get mealDeleted;

  /// No description provided for @discardTitle.
  ///
  /// In en, this message translates to:
  /// **'Leave without saving?'**
  String get discardTitle;

  /// No description provided for @discardBody.
  ///
  /// In en, this message translates to:
  /// **'Your changes to this meal will be lost.'**
  String get discardBody;

  /// No description provided for @discard.
  ///
  /// In en, this message translates to:
  /// **'Leave'**
  String get discard;

  /// No description provided for @moreFor.
  ///
  /// In en, this message translates to:
  /// **'More options for {food}'**
  String moreFor(String food);

  /// No description provided for @changeFood.
  ///
  /// In en, this message translates to:
  /// **'Change food'**
  String get changeFood;

  /// No description provided for @heardAs.
  ///
  /// In en, this message translates to:
  /// **'from \"{name}\"'**
  String heardAs(String name);

  /// No description provided for @askFood.
  ///
  /// In en, this message translates to:
  /// **'Is this the right food?'**
  String get askFood;

  /// No description provided for @somethingElse.
  ///
  /// In en, this message translates to:
  /// **'Something else'**
  String get somethingElse;

  /// No description provided for @askAmount.
  ///
  /// In en, this message translates to:
  /// **'How much was it?'**
  String get askAmount;

  /// No description provided for @askHidden.
  ///
  /// In en, this message translates to:
  /// **'Some food may be hidden. How much was it?'**
  String get askHidden;

  /// No description provided for @amountIsRight.
  ///
  /// In en, this message translates to:
  /// **'This amount is right'**
  String get amountIsRight;

  /// No description provided for @noMatch.
  ///
  /// In en, this message translates to:
  /// **'No match for \"{name}\"'**
  String noMatch(String name);

  /// No description provided for @chooseFirst.
  ///
  /// In en, this message translates to:
  /// **'Choose a food for \"{name}\" or remove it, then save.'**
  String chooseFirst(String name);

  /// No description provided for @noMatchBody.
  ///
  /// In en, this message translates to:
  /// **'Search for it, add it yourself, or remove it.'**
  String get noMatchBody;

  /// No description provided for @askForEstimate.
  ///
  /// In en, this message translates to:
  /// **'Ask {provider} for an estimate'**
  String askForEstimate(String provider);

  /// No description provided for @rangeAndMacros.
  ///
  /// In en, this message translates to:
  /// **'{low} to {high} kcal, {protein} g protein'**
  String rangeAndMacros(String low, String high, String protein);

  /// No description provided for @saveMeal.
  ///
  /// In en, this message translates to:
  /// **'Save meal'**
  String get saveMeal;

  /// No description provided for @mealMissing.
  ///
  /// In en, this message translates to:
  /// **'This meal is no longer in your diary.'**
  String get mealMissing;

  /// No description provided for @savedTitle.
  ///
  /// In en, this message translates to:
  /// **'Meal saved'**
  String get savedTitle;

  /// No description provided for @writingSummary.
  ///
  /// In en, this message translates to:
  /// **'Writing a summary'**
  String get writingSummary;

  /// No description provided for @writtenBy.
  ///
  /// In en, this message translates to:
  /// **'Written by {provider} from your confirmed numbers'**
  String writtenBy(String provider);

  /// No description provided for @writtenHere.
  ///
  /// In en, this message translates to:
  /// **'Written on this phone'**
  String get writtenHere;

  /// No description provided for @readAloud.
  ///
  /// In en, this message translates to:
  /// **'Read aloud'**
  String get readAloud;

  /// No description provided for @preparingVoice.
  ///
  /// In en, this message translates to:
  /// **'Preparing audio'**
  String get preparingVoice;

  /// No description provided for @summaryPlain.
  ///
  /// In en, this message translates to:
  /// **'You logged {foods}.'**
  String summaryPlain(String foods);

  /// No description provided for @summaryTemplate.
  ///
  /// In en, this message translates to:
  /// **'{foods}: {kcal} kcal, with {protein} g protein, {carbs} g carbs and {fat} g fat.'**
  String summaryTemplate(
    String foods,
    String kcal,
    String protein,
    String carbs,
    String fat,
  );

  /// No description provided for @barcodeTitle.
  ///
  /// In en, this message translates to:
  /// **'Barcode'**
  String get barcodeTitle;

  /// No description provided for @scanBarcode.
  ///
  /// In en, this message translates to:
  /// **'Scan a barcode'**
  String get scanBarcode;

  /// No description provided for @barcodeNumber.
  ///
  /// In en, this message translates to:
  /// **'Barcode number'**
  String get barcodeNumber;

  /// No description provided for @lookUp.
  ///
  /// In en, this message translates to:
  /// **'Look up'**
  String get lookUp;

  /// No description provided for @barcodeInvalid.
  ///
  /// In en, this message translates to:
  /// **'A food barcode has 8 to 14 digits.'**
  String get barcodeInvalid;

  /// No description provided for @barcodeNotFound.
  ///
  /// In en, this message translates to:
  /// **'Open Food Facts does not have this product yet.'**
  String get barcodeNotFound;

  /// No description provided for @barcodeIncomplete.
  ///
  /// In en, this message translates to:
  /// **'Open Food Facts has this product, but its nutrition values are missing or wrong.'**
  String get barcodeIncomplete;

  /// No description provided for @barcodeOffline.
  ///
  /// In en, this message translates to:
  /// **'No connection. Products you scanned before still work offline.'**
  String get barcodeOffline;

  /// No description provided for @barcodeUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Open Food Facts is not answering. Try again later.'**
  String get barcodeUnavailable;

  /// No description provided for @barcodeOff.
  ///
  /// In en, this message translates to:
  /// **'Online lookup is turned off in Settings, and this product is not saved on your phone.'**
  String get barcodeOff;

  /// No description provided for @barcodePrivacy.
  ///
  /// In en, this message translates to:
  /// **'Only the barcode number is sent, to Open Food Facts. Its data comes from volunteers, so check it against the label.'**
  String get barcodePrivacy;

  /// No description provided for @addFromLabel.
  ///
  /// In en, this message translates to:
  /// **'Add it from the label'**
  String get addFromLabel;

  /// No description provided for @lastDays.
  ///
  /// In en, this message translates to:
  /// **'{count} days'**
  String lastDays(int count);

  /// No description provided for @energyByDay.
  ///
  /// In en, this message translates to:
  /// **'Energy by day'**
  String get energyByDay;

  /// No description provided for @daysLoggedTitle.
  ///
  /// In en, this message translates to:
  /// **'Days logged'**
  String get daysLoggedTitle;

  /// No description provided for @daysLogged.
  ///
  /// In en, this message translates to:
  /// **'{count} of {days} days logged'**
  String daysLogged(int count, int days);

  /// No description provided for @trendsEmpty.
  ///
  /// In en, this message translates to:
  /// **'Log a few meals to see how your days compare.'**
  String get trendsEmpty;

  /// No description provided for @averageKcal.
  ///
  /// In en, this message translates to:
  /// **'{value} kcal on average'**
  String averageKcal(String value);

  /// No description provided for @averagePerDay.
  ///
  /// In en, this message translates to:
  /// **'Average on logged days'**
  String get averagePerDay;

  /// No description provided for @goalLine.
  ///
  /// In en, this message translates to:
  /// **'Dashed line: your goal of {goal} kcal'**
  String goalLine(String goal);

  /// No description provided for @weight.
  ///
  /// In en, this message translates to:
  /// **'Weight'**
  String get weight;

  /// No description provided for @addWeight.
  ///
  /// In en, this message translates to:
  /// **'Add weight'**
  String get addWeight;

  /// No description provided for @weightToday.
  ///
  /// In en, this message translates to:
  /// **'Weight today'**
  String get weightToday;

  /// No description provided for @weightInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a weight between 20 and 400 kg.'**
  String get weightInvalid;

  /// No description provided for @weightEmpty.
  ///
  /// In en, this message translates to:
  /// **'No weight added in this period.'**
  String get weightEmpty;

  /// No description provided for @goalTitle.
  ///
  /// In en, this message translates to:
  /// **'Daily goal'**
  String get goalTitle;

  /// No description provided for @goalCalculate.
  ///
  /// In en, this message translates to:
  /// **'Work it out'**
  String get goalCalculate;

  /// No description provided for @goalOwn.
  ///
  /// In en, this message translates to:
  /// **'I have a goal'**
  String get goalOwn;

  /// No description provided for @dailyEnergy.
  ///
  /// In en, this message translates to:
  /// **'Daily energy'**
  String get dailyEnergy;

  /// No description provided for @age.
  ///
  /// In en, this message translates to:
  /// **'Age'**
  String get age;

  /// No description provided for @height.
  ///
  /// In en, this message translates to:
  /// **'Height'**
  String get height;

  /// No description provided for @sex.
  ///
  /// In en, this message translates to:
  /// **'Sex'**
  String get sex;

  /// No description provided for @sexHelp.
  ///
  /// In en, this message translates to:
  /// **'The formula uses this. Without it, the app uses the middle value.'**
  String get sexHelp;

  /// No description provided for @female.
  ///
  /// In en, this message translates to:
  /// **'Female'**
  String get female;

  /// No description provided for @male.
  ///
  /// In en, this message translates to:
  /// **'Male'**
  String get male;

  /// No description provided for @preferNotToSay.
  ///
  /// In en, this message translates to:
  /// **'Prefer not to say'**
  String get preferNotToSay;

  /// No description provided for @activity.
  ///
  /// In en, this message translates to:
  /// **'Activity'**
  String get activity;

  /// No description provided for @activitySedentary.
  ///
  /// In en, this message translates to:
  /// **'Mostly sitting'**
  String get activitySedentary;

  /// No description provided for @activityLight.
  ///
  /// In en, this message translates to:
  /// **'Light exercise 1 to 3 days a week'**
  String get activityLight;

  /// No description provided for @activityModerate.
  ///
  /// In en, this message translates to:
  /// **'Exercise 3 to 5 days a week'**
  String get activityModerate;

  /// No description provided for @activityActive.
  ///
  /// In en, this message translates to:
  /// **'Exercise 6 to 7 days a week'**
  String get activityActive;

  /// No description provided for @activityVeryActive.
  ///
  /// In en, this message translates to:
  /// **'Physical job or hard training'**
  String get activityVeryActive;

  /// No description provided for @pace.
  ///
  /// In en, this message translates to:
  /// **'Aim'**
  String get pace;

  /// No description provided for @paceMaintain.
  ///
  /// In en, this message translates to:
  /// **'Keep my weight'**
  String get paceMaintain;

  /// No description provided for @paceLose.
  ///
  /// In en, this message translates to:
  /// **'Lose {kg} kg a week'**
  String paceLose(String kg);

  /// No description provided for @paceGain.
  ///
  /// In en, this message translates to:
  /// **'Gain {kg} kg a week'**
  String paceGain(String kg);

  /// No description provided for @goalAdultsOnly.
  ///
  /// In en, this message translates to:
  /// **'The calculator is made for adults. If you are under 18, please ask a doctor or dietitian.'**
  String get goalAdultsOnly;

  /// No description provided for @perDay.
  ///
  /// In en, this message translates to:
  /// **'{kcal} kcal a day'**
  String perDay(String kcal);

  /// No description provided for @goalMacros.
  ///
  /// In en, this message translates to:
  /// **'{protein} g protein, {carbs} g carbs, {fat} g fat'**
  String goalMacros(String protein, String carbs, String fat);

  /// No description provided for @maintenance.
  ///
  /// In en, this message translates to:
  /// **'You probably use about {kcal} kcal a day.'**
  String maintenance(String kcal);

  /// No description provided for @warnFloor.
  ///
  /// In en, this message translates to:
  /// **'The app does not set goals below {kcal} kcal. Eating less than this is something to plan with a doctor.'**
  String warnFloor(String kcal);

  /// No description provided for @warnDeficit.
  ///
  /// In en, this message translates to:
  /// **'This is far below what you probably use. A slower pace is easier to keep up.'**
  String get warnDeficit;

  /// No description provided for @warnUnderweight.
  ///
  /// In en, this message translates to:
  /// **'Your weight is already low for your height. Please talk to a doctor before losing more.'**
  String get warnUnderweight;

  /// No description provided for @notMedical.
  ///
  /// In en, this message translates to:
  /// **'CaloLens gives estimates, not medical advice. If you are pregnant, ill or have had an eating disorder, please ask a professional first.'**
  String get notMedical;

  /// No description provided for @saveGoal.
  ///
  /// In en, this message translates to:
  /// **'Save goal'**
  String get saveGoal;

  /// No description provided for @aiTitle.
  ///
  /// In en, this message translates to:
  /// **'AI provider'**
  String get aiTitle;

  /// No description provided for @aiIntro.
  ///
  /// In en, this message translates to:
  /// **'AI can find foods in photos and speech. It runs on your own account with a provider you pick. CaloLens has no server and never sees your meals.'**
  String get aiIntro;

  /// No description provided for @inUse.
  ///
  /// In en, this message translates to:
  /// **'In use'**
  String get inUse;

  /// No description provided for @offlineNow.
  ///
  /// In en, this message translates to:
  /// **'Staying offline'**
  String get offlineNow;

  /// No description provided for @goOffline.
  ///
  /// In en, this message translates to:
  /// **'Stop using AI'**
  String get goOffline;

  /// No description provided for @customServer.
  ///
  /// In en, this message translates to:
  /// **'Your own server'**
  String get customServer;

  /// No description provided for @sarvamNote.
  ///
  /// In en, this message translates to:
  /// **'Best for speech and summaries in Indian languages. Photos use open models hosted by Sarvam.'**
  String get sarvamNote;

  /// No description provided for @openaiNote.
  ///
  /// In en, this message translates to:
  /// **'Photos, speech and text.'**
  String get openaiNote;

  /// No description provided for @anthropicNote.
  ///
  /// In en, this message translates to:
  /// **'Photos and text. No speech.'**
  String get anthropicNote;

  /// No description provided for @customNote.
  ///
  /// In en, this message translates to:
  /// **'Any OpenAI-compatible server with HTTPS.'**
  String get customNote;

  /// No description provided for @sarvamData.
  ///
  /// In en, this message translates to:
  /// **'Sarvam\'s documents disagree about training. Its privacy policy says content is used unless you opt out. Its licence says it is not used unless you opt in. Check the setting in your Sarvam account.'**
  String get sarvamData;

  /// No description provided for @openaiData.
  ///
  /// In en, this message translates to:
  /// **'OpenAI\'s own terms decide how long your data is kept and how it is used. Read them before you agree.'**
  String get openaiData;

  /// No description provided for @anthropicData.
  ///
  /// In en, this message translates to:
  /// **'Anthropic\'s own terms decide how long your data is kept and how it is used. The default model needs 30 days of data retention. Read the terms before you agree.'**
  String get anthropicData;

  /// No description provided for @customData.
  ///
  /// In en, this message translates to:
  /// **'Whoever runs this server can read what you send. Only use a server you trust.'**
  String get customData;

  /// No description provided for @whatIsSent.
  ///
  /// In en, this message translates to:
  /// **'What this provider gets'**
  String get whatIsSent;

  /// No description provided for @sendsPhoto.
  ///
  /// In en, this message translates to:
  /// **'Meal photos you choose to analyse, made smaller and without location'**
  String get sendsPhoto;

  /// No description provided for @sendsVoice.
  ///
  /// In en, this message translates to:
  /// **'Voice recordings, which this phone deletes right after sending'**
  String get sendsVoice;

  /// No description provided for @sendsNumbers.
  ///
  /// In en, this message translates to:
  /// **'What you type, and the foods and numbers of saved meals for a summary'**
  String get sendsNumbers;

  /// No description provided for @neverSends.
  ///
  /// In en, this message translates to:
  /// **'Never your weight, your earlier diary days or your other settings'**
  String get neverSends;

  /// No description provided for @getKey.
  ///
  /// In en, this message translates to:
  /// **'Get a key'**
  String get getKey;

  /// No description provided for @readPrivacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy policy'**
  String get readPrivacyPolicy;

  /// No description provided for @serverAddress.
  ///
  /// In en, this message translates to:
  /// **'Server address'**
  String get serverAddress;

  /// No description provided for @apiKey.
  ///
  /// In en, this message translates to:
  /// **'API key'**
  String get apiKey;

  /// No description provided for @apiKeyOptional.
  ///
  /// In en, this message translates to:
  /// **'API key (if needed)'**
  String get apiKeyOptional;

  /// No description provided for @keySaved.
  ///
  /// In en, this message translates to:
  /// **'A key is saved. Leave empty to keep it.'**
  String get keySaved;

  /// No description provided for @keyStored.
  ///
  /// In en, this message translates to:
  /// **'Kept only in this phone\'s secure storage. Your provider bills you for use.'**
  String get keyStored;

  /// No description provided for @models.
  ///
  /// In en, this message translates to:
  /// **'Models'**
  String get models;

  /// No description provided for @modelsHelp.
  ///
  /// In en, this message translates to:
  /// **'Change these only if a model name stops working'**
  String get modelsHelp;

  /// No description provided for @jobPhoto.
  ///
  /// In en, this message translates to:
  /// **'Photos'**
  String get jobPhoto;

  /// No description provided for @jobText.
  ///
  /// In en, this message translates to:
  /// **'Text'**
  String get jobText;

  /// No description provided for @jobPhotoDecision.
  ///
  /// In en, this message translates to:
  /// **'Photo decisions'**
  String get jobPhotoDecision;

  /// No description provided for @jobTextDecision.
  ///
  /// In en, this message translates to:
  /// **'Text decisions'**
  String get jobTextDecision;

  /// No description provided for @jobSummary.
  ///
  /// In en, this message translates to:
  /// **'Summaries'**
  String get jobSummary;

  /// No description provided for @jobSpeech.
  ///
  /// In en, this message translates to:
  /// **'Speech to text'**
  String get jobSpeech;

  /// No description provided for @jobVoice.
  ///
  /// In en, this message translates to:
  /// **'Reading aloud'**
  String get jobVoice;

  /// No description provided for @adultConfirm.
  ///
  /// In en, this message translates to:
  /// **'I am 18 or older'**
  String get adultConfirm;

  /// No description provided for @consent.
  ///
  /// In en, this message translates to:
  /// **'I agree to send this data to {provider}'**
  String consent(String provider);

  /// No description provided for @httpsNeeded.
  ///
  /// In en, this message translates to:
  /// **'Enter an address that starts with https://'**
  String get httpsNeeded;

  /// No description provided for @modelNeeded.
  ///
  /// In en, this message translates to:
  /// **'Enter a model name for photos.'**
  String get modelNeeded;

  /// No description provided for @keyNeeded.
  ///
  /// In en, this message translates to:
  /// **'Enter your API key.'**
  String get keyNeeded;

  /// No description provided for @checkingKey.
  ///
  /// In en, this message translates to:
  /// **'Checking the key'**
  String get checkingKey;

  /// No description provided for @checkAndUse.
  ///
  /// In en, this message translates to:
  /// **'Check key and use'**
  String get checkAndUse;

  /// No description provided for @providerReady.
  ///
  /// In en, this message translates to:
  /// **'{provider} is ready'**
  String providerReady(String provider);

  /// No description provided for @keyRemoved.
  ///
  /// In en, this message translates to:
  /// **'Key removed from this phone'**
  String get keyRemoved;

  /// No description provided for @removeKey.
  ///
  /// In en, this message translates to:
  /// **'Remove key and consent'**
  String get removeKey;

  /// No description provided for @errorAuth.
  ///
  /// In en, this message translates to:
  /// **'{provider} did not accept the key. Check that it is complete and still active.'**
  String errorAuth(String provider);

  /// No description provided for @errorPayment.
  ///
  /// In en, this message translates to:
  /// **'Your {provider} account is out of credit.'**
  String errorPayment(String provider);

  /// No description provided for @errorRateLimited.
  ///
  /// In en, this message translates to:
  /// **'{provider} is getting too many requests from your account. Wait a minute and try again.'**
  String errorRateLimited(String provider);

  /// No description provided for @errorModel.
  ///
  /// In en, this message translates to:
  /// **'{provider} does not know the model set in the app. Check the model names.'**
  String errorModel(String provider);

  /// No description provided for @errorRefused.
  ///
  /// In en, this message translates to:
  /// **'{provider} declined to answer. Try different words or another photo.'**
  String errorRefused(String provider);

  /// No description provided for @errorTooLarge.
  ///
  /// In en, this message translates to:
  /// **'This is too large to send. Try a smaller photo.'**
  String get errorTooLarge;

  /// No description provided for @errorNetwork.
  ///
  /// In en, this message translates to:
  /// **'Could not reach {provider}. Check your connection.'**
  String errorNetwork(String provider);

  /// No description provided for @errorTimeout.
  ///
  /// In en, this message translates to:
  /// **'{provider} took too long to answer. Try again.'**
  String errorTimeout(String provider);

  /// No description provided for @errorNoSpeech.
  ///
  /// In en, this message translates to:
  /// **'No words were heard. Hold the phone closer and try again, or type your meal.'**
  String get errorNoSpeech;

  /// No description provided for @errorBadResponse.
  ///
  /// In en, this message translates to:
  /// **'{provider} gave an answer the app could not use. Try again.'**
  String errorBadResponse(String provider);

  /// No description provided for @errorServer.
  ///
  /// In en, this message translates to:
  /// **'{provider} has a problem right now. Try again later.'**
  String errorServer(String provider);

  /// No description provided for @errorNotFood.
  ///
  /// In en, this message translates to:
  /// **'The AI does not know this food. Add it yourself.'**
  String get errorNotFood;

  /// No description provided for @errorCancelled.
  ///
  /// In en, this message translates to:
  /// **'Stopped.'**
  String get errorCancelled;

  /// No description provided for @backupTitle.
  ///
  /// In en, this message translates to:
  /// **'Backup'**
  String get backupTitle;

  /// No description provided for @backupIntro.
  ///
  /// In en, this message translates to:
  /// **'A backup file holds your diary, foods, goals and weight, locked with a passphrase. It leaves out photos, API keys and AI history. Restoring adds to your diary and deletes nothing.'**
  String get backupIntro;

  /// No description provided for @passphrase.
  ///
  /// In en, this message translates to:
  /// **'Passphrase'**
  String get passphrase;

  /// No description provided for @passphraseAgain.
  ///
  /// In en, this message translates to:
  /// **'Passphrase again, for a new backup'**
  String get passphraseAgain;

  /// No description provided for @passphraseShort.
  ///
  /// In en, this message translates to:
  /// **'Use at least {count} characters.'**
  String passphraseShort(int count);

  /// No description provided for @passphraseMismatch.
  ///
  /// In en, this message translates to:
  /// **'The two passphrases are different.'**
  String get passphraseMismatch;

  /// No description provided for @passphraseNeeded.
  ///
  /// In en, this message translates to:
  /// **'Enter the passphrase of the backup.'**
  String get passphraseNeeded;

  /// No description provided for @passphraseWarning.
  ///
  /// In en, this message translates to:
  /// **'Nobody can recover a lost passphrase. Write it down somewhere safe.'**
  String get passphraseWarning;

  /// No description provided for @showPassphrase.
  ///
  /// In en, this message translates to:
  /// **'Show passphrase'**
  String get showPassphrase;

  /// No description provided for @hidePassphrase.
  ///
  /// In en, this message translates to:
  /// **'Hide passphrase'**
  String get hidePassphrase;

  /// No description provided for @createBackup.
  ///
  /// In en, this message translates to:
  /// **'Create backup file'**
  String get createBackup;

  /// No description provided for @restoreBackup.
  ///
  /// In en, this message translates to:
  /// **'Restore from a file'**
  String get restoreBackup;

  /// No description provided for @backupSaved.
  ///
  /// In en, this message translates to:
  /// **'Backup saved.'**
  String get backupSaved;

  /// No description provided for @backupRestored.
  ///
  /// In en, this message translates to:
  /// **'Restored {meals, plural, =1{1 meal} other{{meals} meals}}{foods, plural, =0{} =1{ and 1 food} other{ and {foods} foods}}.'**
  String backupRestored(int meals, int foods);

  /// No description provided for @backupNotABackup.
  ///
  /// In en, this message translates to:
  /// **'This is not a CaloLens backup.'**
  String get backupNotABackup;

  /// No description provided for @backupTooNew.
  ///
  /// In en, this message translates to:
  /// **'This backup comes from a newer version. Update CaloLens first.'**
  String get backupTooNew;

  /// No description provided for @backupWrongPassphrase.
  ///
  /// In en, this message translates to:
  /// **'The passphrase is wrong, or the file was changed.'**
  String get backupWrongPassphrase;

  /// No description provided for @backupDamaged.
  ///
  /// In en, this message translates to:
  /// **'The backup is damaged. Nothing was changed.'**
  String get backupDamaged;

  /// No description provided for @backupFailed.
  ///
  /// In en, this message translates to:
  /// **'That did not work. Nothing was changed.'**
  String get backupFailed;

  /// No description provided for @summaries.
  ///
  /// In en, this message translates to:
  /// **'Summaries'**
  String get summaries;

  /// No description provided for @aiSummaries.
  ///
  /// In en, this message translates to:
  /// **'AI summaries'**
  String get aiSummaries;

  /// No description provided for @appearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get appearance;

  /// No description provided for @themeAutomatic.
  ///
  /// In en, this message translates to:
  /// **'Automatic'**
  String get themeAutomatic;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// No description provided for @themeNote.
  ///
  /// In en, this message translates to:
  /// **'Automatic follows your phone.'**
  String get themeNote;

  /// No description provided for @aiSummariesNote.
  ///
  /// In en, this message translates to:
  /// **'Written by your AI provider from confirmed numbers'**
  String get aiSummariesNote;

  /// No description provided for @summaryLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language for AI summaries'**
  String get summaryLanguage;

  /// No description provided for @foodISeeMost.
  ///
  /// In en, this message translates to:
  /// **'Food I eat most'**
  String get foodISeeMost;

  /// No description provided for @southIndian.
  ///
  /// In en, this message translates to:
  /// **'South Indian'**
  String get southIndian;

  /// No description provided for @northIndian.
  ///
  /// In en, this message translates to:
  /// **'North Indian'**
  String get northIndian;

  /// No description provided for @privacyAndNumbers.
  ///
  /// In en, this message translates to:
  /// **'Privacy and numbers'**
  String get privacyAndNumbers;

  /// No description provided for @hideNumbers.
  ///
  /// In en, this message translates to:
  /// **'Hide numbers'**
  String get hideNumbers;

  /// No description provided for @hideNumbersNote.
  ///
  /// In en, this message translates to:
  /// **'Log what you eat without seeing calories'**
  String get hideNumbersNote;

  /// No description provided for @keepPhotos.
  ///
  /// In en, this message translates to:
  /// **'Keep meal photos'**
  String get keepPhotos;

  /// No description provided for @keepPhotosNote.
  ///
  /// In en, this message translates to:
  /// **'Otherwise they are deleted after logging'**
  String get keepPhotosNote;

  /// No description provided for @barcodeLookup.
  ///
  /// In en, this message translates to:
  /// **'Look up barcodes online'**
  String get barcodeLookup;

  /// No description provided for @barcodeLookupNote.
  ///
  /// In en, this message translates to:
  /// **'Sends the barcode number to Open Food Facts'**
  String get barcodeLookupNote;

  /// No description provided for @dataTitle.
  ///
  /// In en, this message translates to:
  /// **'Data'**
  String get dataTitle;

  /// No description provided for @aiActivity.
  ///
  /// In en, this message translates to:
  /// **'What was sent to AI'**
  String get aiActivity;

  /// No description provided for @privacyIntro.
  ///
  /// In en, this message translates to:
  /// **'Every request to an AI provider is listed here, on this phone only. Photos and recordings are not kept in this list.'**
  String get privacyIntro;

  /// No description provided for @nothingSent.
  ///
  /// In en, this message translates to:
  /// **'Nothing has been sent.'**
  String get nothingSent;

  /// No description provided for @requests.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 request} other{{count} requests}}'**
  String requests(int count);

  /// No description provided for @estimatedCost.
  ///
  /// In en, this message translates to:
  /// **'About Rs {amount} before tax, from Sarvam\'s December 2026 prices. Your Sarvam account shows the real cost.'**
  String estimatedCost(String amount);

  /// No description provided for @latestRequests.
  ///
  /// In en, this message translates to:
  /// **'Latest requests'**
  String get latestRequests;

  /// No description provided for @failed.
  ///
  /// In en, this message translates to:
  /// **'{kind}, failed'**
  String failed(String kind);

  /// No description provided for @kindPhoto.
  ///
  /// In en, this message translates to:
  /// **'Photo of a meal'**
  String get kindPhoto;

  /// No description provided for @kindText.
  ///
  /// In en, this message translates to:
  /// **'Typed or spoken text'**
  String get kindText;

  /// No description provided for @kindDecide.
  ///
  /// In en, this message translates to:
  /// **'Questions about a meal'**
  String get kindDecide;

  /// No description provided for @kindSummary.
  ///
  /// In en, this message translates to:
  /// **'Meal numbers for a summary'**
  String get kindSummary;

  /// No description provided for @kindSpeech.
  ///
  /// In en, this message translates to:
  /// **'Voice recording'**
  String get kindSpeech;

  /// No description provided for @kindVoice.
  ///
  /// In en, this message translates to:
  /// **'Summary text to read aloud'**
  String get kindVoice;

  /// No description provided for @kindEstimate.
  ///
  /// In en, this message translates to:
  /// **'Name of a food'**
  String get kindEstimate;

  /// No description provided for @deleteHistory.
  ///
  /// In en, this message translates to:
  /// **'Delete this history'**
  String get deleteHistory;

  /// No description provided for @deleteHistoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete the AI history?'**
  String get deleteHistoryTitle;

  /// No description provided for @deleteHistoryBody.
  ///
  /// In en, this message translates to:
  /// **'This clears the list on your phone. It does not delete what a provider may have kept.'**
  String get deleteHistoryBody;

  /// No description provided for @sourcesTitle.
  ///
  /// In en, this message translates to:
  /// **'Food data and licences'**
  String get sourcesTitle;

  /// No description provided for @usdaBody.
  ///
  /// In en, this message translates to:
  /// **'Basic foods come from the U.S. Department of Agriculture. This data is in the public domain (CC0). USDA does not endorse this app.'**
  String get usdaBody;

  /// No description provided for @recipesTitle.
  ///
  /// In en, this message translates to:
  /// **'CaloLens recipes'**
  String get recipesTitle;

  /// No description provided for @recipesBody.
  ///
  /// In en, this message translates to:
  /// **'Indian dishes are calculated from our own recipes and USDA ingredients. They are first drafts that nobody has checked by weighing yet. Your cooking may differ a lot, above all in oil.'**
  String get recipesBody;

  /// No description provided for @offBody.
  ///
  /// In en, this message translates to:
  /// **'Scanned products come from Open Food Facts and its volunteers, under the Open Database License (ODbL). They are stored apart from other foods.'**
  String get offBody;

  /// No description provided for @rangesTitle.
  ///
  /// In en, this message translates to:
  /// **'About the calorie ranges'**
  String get rangesTitle;

  /// No description provided for @rangesBody.
  ///
  /// In en, this message translates to:
  /// **'The range on the review screen is an assumption, not a measured error: about 10% for weighed food, 20% for household measures, 25% for typed or spoken amounts and 35% for photos.'**
  String get rangesBody;

  /// No description provided for @databaseVersion.
  ///
  /// In en, this message translates to:
  /// **'Food database {version}'**
  String databaseVersion(String version);

  /// No description provided for @softwareLicences.
  ///
  /// In en, this message translates to:
  /// **'Software licences'**
  String get softwareLicences;

  /// No description provided for @legalese.
  ///
  /// In en, this message translates to:
  /// **'Free software under the AGPL-3.0 licence.'**
  String get legalese;

  /// No description provided for @welcomeTitle.
  ///
  /// In en, this message translates to:
  /// **'Say it or snap it'**
  String get welcomeTitle;

  /// No description provided for @welcomeBody.
  ///
  /// In en, this message translates to:
  /// **'Log Indian and other meals by voice, photo or search. Your diary is encrypted and stays on this phone. There is no account and no CaloLens server.'**
  String get welcomeBody;

  /// No description provided for @useSarvam.
  ///
  /// In en, this message translates to:
  /// **'Use Sarvam AI'**
  String get useSarvam;

  /// No description provided for @chooseOther.
  ///
  /// In en, this message translates to:
  /// **'Choose another provider'**
  String get chooseOther;

  /// No description provided for @continueOffline.
  ///
  /// In en, this message translates to:
  /// **'Continue offline'**
  String get continueOffline;

  /// No description provided for @quickMatch.
  ///
  /// In en, this message translates to:
  /// **'Quick match'**
  String get quickMatch;

  /// No description provided for @quickMatchBody.
  ///
  /// In en, this message translates to:
  /// **'Suggests dishes from a photo on this phone, without an AI provider and without internet. You choose the right one and the amount.'**
  String get quickMatchBody;

  /// No description provided for @quickMatchGet.
  ///
  /// In en, this message translates to:
  /// **'Download ({mb} MB)'**
  String quickMatchGet(int mb);

  /// No description provided for @quickMatchAskTitle.
  ///
  /// In en, this message translates to:
  /// **'Download {mb} MB?'**
  String quickMatchAskTitle(int mb);

  /// No description provided for @quickMatchAskBody.
  ///
  /// In en, this message translates to:
  /// **'The file comes from Hugging Face and takes the same space on your phone. Use Wi-Fi if your data is limited.'**
  String get quickMatchAskBody;

  /// No description provided for @quickMatchFailed.
  ///
  /// In en, this message translates to:
  /// **'The download stopped. It continues where it left off.'**
  String get quickMatchFailed;

  /// No description provided for @quickMatchRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove from this phone ({mb} MB)'**
  String quickMatchRemove(int mb);

  /// No description provided for @quickMatchUse.
  ///
  /// In en, this message translates to:
  /// **'Suggest on this phone'**
  String get quickMatchUse;

  /// No description provided for @quickMatchPick.
  ///
  /// In en, this message translates to:
  /// **'Which one is it?'**
  String get quickMatchPick;

  /// No description provided for @quickMatchBroken.
  ///
  /// In en, this message translates to:
  /// **'Quick match did not work on this phone. Search for the food instead.'**
  String get quickMatchBroken;

  /// No description provided for @quickMatchSource.
  ///
  /// In en, this message translates to:
  /// **'Photo suggestions use SigLIP 2 by Google, converted for phones by litert-community, under the Apache 2.0 licence.'**
  String get quickMatchSource;

  /// No description provided for @download.
  ///
  /// In en, this message translates to:
  /// **'Download'**
  String get download;

  /// No description provided for @downloaded.
  ///
  /// In en, this message translates to:
  /// **'{percent}% of {mb} MB'**
  String downloaded(int percent, int mb);

  /// No description provided for @startFailedTitle.
  ///
  /// In en, this message translates to:
  /// **'Your diary did not open'**
  String get startFailedTitle;

  /// No description provided for @startFailed.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong while opening the app\'s data. Your diary has not been changed.'**
  String get startFailed;

  /// No description provided for @startKeyLost.
  ///
  /// In en, this message translates to:
  /// **'The key that unlocks your diary is missing or does not fit. Restarting the phone sometimes helps. Your diary file has not been changed.'**
  String get startKeyLost;

  /// No description provided for @startOver.
  ///
  /// In en, this message translates to:
  /// **'Start a new diary'**
  String get startOver;

  /// No description provided for @startOverTitle.
  ///
  /// In en, this message translates to:
  /// **'Start a new diary?'**
  String get startOverTitle;

  /// No description provided for @startOverBody.
  ///
  /// In en, this message translates to:
  /// **'The old diary is set aside, not deleted, but the app can no longer read it. If you have a backup file, you can restore it into the new diary.'**
  String get startOverBody;

  /// No description provided for @addMeal.
  ///
  /// In en, this message translates to:
  /// **'Add a meal'**
  String get addMeal;

  /// No description provided for @addAgain.
  ///
  /// In en, this message translates to:
  /// **'Add again'**
  String get addAgain;

  /// No description provided for @addedMany.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 food added} other{{count} foods added}}'**
  String addedMany(int count);

  /// No description provided for @addTo.
  ///
  /// In en, this message translates to:
  /// **'Add to {slot}'**
  String addTo(String slot);

  /// No description provided for @chosen.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 food} other{{count} foods}}'**
  String chosen(int count);

  /// No description provided for @lessOf.
  ///
  /// In en, this message translates to:
  /// **'Less {food}'**
  String lessOf(String food);

  /// No description provided for @moreOf.
  ///
  /// In en, this message translates to:
  /// **'More {food}'**
  String moreOf(String food);

  /// No description provided for @quickAdd.
  ///
  /// In en, this message translates to:
  /// **'Add {food}'**
  String quickAdd(String food);

  /// No description provided for @quickRemove.
  ///
  /// In en, this message translates to:
  /// **'Take out {food}'**
  String quickRemove(String food);

  /// No description provided for @chooseDay.
  ///
  /// In en, this message translates to:
  /// **'Choose a day'**
  String get chooseDay;

  /// No description provided for @dayLogged.
  ///
  /// In en, this message translates to:
  /// **'{day}, something logged'**
  String dayLogged(String day);

  /// No description provided for @setGoalNote.
  ///
  /// In en, this message translates to:
  /// **'See how each day compares'**
  String get setGoalNote;

  /// No description provided for @emptyDayTitle.
  ///
  /// In en, this message translates to:
  /// **'What did you eat?'**
  String get emptyDayTitle;

  /// No description provided for @tryExample.
  ///
  /// In en, this message translates to:
  /// **'Try one of these'**
  String get tryExample;

  /// No description provided for @example1.
  ///
  /// In en, this message translates to:
  /// **'2 idli, sambar and filter coffee'**
  String get example1;

  /// No description provided for @example2.
  ///
  /// In en, this message translates to:
  /// **'1 katori dal, 2 roti and curd'**
  String get example2;

  /// No description provided for @example3.
  ///
  /// In en, this message translates to:
  /// **'Chicken biryani, half a plate'**
  String get example3;

  /// No description provided for @allSet.
  ///
  /// In en, this message translates to:
  /// **'Everything is matched. Save, or change an amount.'**
  String get allSet;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
