import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_as.dart';
import 'app_localizations_bn.dart';
import 'app_localizations_brx.dart';
import 'app_localizations_doi.dart';
import 'app_localizations_en.dart';
import 'app_localizations_gu.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_kn.dart';
import 'app_localizations_kok.dart';
import 'app_localizations_ks.dart';
import 'app_localizations_mai.dart';
import 'app_localizations_ml.dart';
import 'app_localizations_mni.dart';
import 'app_localizations_mr.dart';
import 'app_localizations_ne.dart';
import 'app_localizations_or.dart';
import 'app_localizations_pa.dart';
import 'app_localizations_sa.dart';
import 'app_localizations_sat.dart';
import 'app_localizations_sd.dart';
import 'app_localizations_ta.dart';
import 'app_localizations_te.dart';
import 'app_localizations_ur.dart';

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
  static const List<Locale> supportedLocales = <Locale>[
    Locale('as'),
    Locale('bn'),
    Locale('brx'),
    Locale('doi'),
    Locale('en'),
    Locale('gu'),
    Locale('hi'),
    Locale('kn'),
    Locale('kok'),
    Locale('ks'),
    Locale('mai'),
    Locale('ml'),
    Locale('mni'),
    Locale('mr'),
    Locale('ne'),
    Locale('or'),
    Locale('pa'),
    Locale('sa'),
    Locale('sat'),
    Locale('sd'),
    Locale('ta'),
    Locale('te'),
    Locale('ur'),
  ];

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

  /// No description provided for @sourceUk.
  ///
  /// In en, this message translates to:
  /// **'UK food data'**
  String get sourceUk;

  /// No description provided for @sourceRecipe.
  ///
  /// In en, this message translates to:
  /// **'Our recipe, an estimate'**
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

  /// No description provided for @setGoal.
  ///
  /// In en, this message translates to:
  /// **'Set a daily goal'**
  String get setGoal;

  /// No description provided for @copyPreviousDay.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Copy 1 meal from {day}} other{Copy {count} meals from {day}}}'**
  String copyPreviousDay(int count, String day);

  /// No description provided for @copied.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 meal copied} other{{count} meals copied}}'**
  String copied(int count);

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
  /// **'Enter an amount between {least} and {most}.'**
  String amountInvalid(String least, String most);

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

  /// No description provided for @searchFailed.
  ///
  /// In en, this message translates to:
  /// **'Search did not work.'**
  String get searchFailed;

  /// No description provided for @noResults.
  ///
  /// In en, this message translates to:
  /// **'No match for “{query}”'**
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

  /// No description provided for @notANumber.
  ///
  /// In en, this message translates to:
  /// **'Enter a number.'**
  String get notANumber;

  /// No description provided for @valuesImplausible.
  ///
  /// In en, this message translates to:
  /// **'These weigh more than the food itself. Check the numbers.'**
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

  /// No description provided for @usualMeasure.
  ///
  /// In en, this message translates to:
  /// **'Usual measure'**
  String get usualMeasure;

  /// No description provided for @speakTitle.
  ///
  /// In en, this message translates to:
  /// **'Say or type'**
  String get speakTitle;

  /// No description provided for @speakHint.
  ///
  /// In en, this message translates to:
  /// **'2 idli, sambar and filter coffee with sugar'**
  String get speakHint;

  /// No description provided for @listeningStops.
  ///
  /// In en, this message translates to:
  /// **'Listening. It stops when you are quiet.'**
  String get listeningStops;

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

  /// No description provided for @speakNeedsProvider.
  ///
  /// In en, this message translates to:
  /// **'Needs an AI provider. Tap to choose one.'**
  String get speakNeedsProvider;

  /// No description provided for @micDenied.
  ///
  /// In en, this message translates to:
  /// **'CaloLens may not use the microphone. Allow it in your phone’s settings, or type your meal.'**
  String get micDenied;

  /// No description provided for @micFailed.
  ///
  /// In en, this message translates to:
  /// **'Try again, or type your meal.'**
  String get micFailed;

  /// No description provided for @noFoodInText.
  ///
  /// In en, this message translates to:
  /// **'No food found in that. Try naming the dishes, for example “2 idli and sambar”.'**
  String get noFoodInText;

  /// No description provided for @workOffline.
  ///
  /// In en, this message translates to:
  /// **'Match on this phone'**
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

  /// No description provided for @openAiSettings.
  ///
  /// In en, this message translates to:
  /// **'Open AI settings'**
  String get openAiSettings;

  /// No description provided for @photoTitle.
  ///
  /// In en, this message translates to:
  /// **'Meal photo'**
  String get photoTitle;

  /// No description provided for @photoTips.
  ///
  /// In en, this message translates to:
  /// **'From slightly above, in good light.'**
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
  /// **'Try again, or choose a photo from the gallery.'**
  String get cameraFailed;

  /// No description provided for @photoUnreadable.
  ///
  /// In en, this message translates to:
  /// **'This file is not a photo the app can read.'**
  String get photoUnreadable;

  /// No description provided for @noFoodInPhoto.
  ///
  /// In en, this message translates to:
  /// **'Try another photo, or search for the food.'**
  String get noFoodInPhoto;

  /// No description provided for @photoGoesTo.
  ///
  /// In en, this message translates to:
  /// **'The photo goes to {provider} with your key, without its location.'**
  String photoGoesTo(String provider);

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
  /// **'{count, plural, =1{Please check} other{{count} to check}}'**
  String pleaseCheck(int count);

  /// No description provided for @decisionsFailed.
  ///
  /// In en, this message translates to:
  /// **'The AI stopped halfway, so check every food.'**
  String get decisionsFailed;

  /// No description provided for @youSaid.
  ///
  /// In en, this message translates to:
  /// **'“{text}”'**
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

  /// No description provided for @mealNotDeleted.
  ///
  /// In en, this message translates to:
  /// **'The meal was not deleted. Try again.'**
  String get mealNotDeleted;

  /// No description provided for @changeFood.
  ///
  /// In en, this message translates to:
  /// **'Change food'**
  String get changeFood;

  /// No description provided for @heardAs.
  ///
  /// In en, this message translates to:
  /// **'from “{name}”'**
  String heardAs(String name);

  /// No description provided for @askFood.
  ///
  /// In en, this message translates to:
  /// **'Which one is “{name}”?'**
  String askFood(String name);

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
  /// **'Some may be hidden. How much was it?'**
  String get askHidden;

  /// No description provided for @noMatch.
  ///
  /// In en, this message translates to:
  /// **'No match for “{name}”'**
  String noMatch(String name);

  /// No description provided for @chooseFirst.
  ///
  /// In en, this message translates to:
  /// **'Choose a food for “{name}” or remove it.'**
  String chooseFirst(String name);

  /// No description provided for @askForEstimate.
  ///
  /// In en, this message translates to:
  /// **'Ask {provider} for an estimate'**
  String askForEstimate(String provider);

  /// No description provided for @rangeAndMacros.
  ///
  /// In en, this message translates to:
  /// **'Likely {low} to {high}, with {protein} g protein'**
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

  /// No description provided for @barcodeOffline.
  ///
  /// In en, this message translates to:
  /// **'Check your connection. Products you scanned before still work offline.'**
  String get barcodeOffline;

  /// No description provided for @barcodeUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Open Food Facts is not answering. Try again later.'**
  String get barcodeUnavailable;

  /// No description provided for @barcodeOff.
  ///
  /// In en, this message translates to:
  /// **'This product is not saved on your phone. Looking it up sends only the barcode number to Open Food Facts.'**
  String get barcodeOff;

  /// No description provided for @lastDays.
  ///
  /// In en, this message translates to:
  /// **'{count} days'**
  String lastDays(int count);

  /// No description provided for @trendsEmpty.
  ///
  /// In en, this message translates to:
  /// **'Log a few meals to fill this page.'**
  String get trendsEmpty;

  /// No description provided for @weight.
  ///
  /// In en, this message translates to:
  /// **'Weight'**
  String get weight;

  /// No description provided for @weightInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a weight between {least} and {most}.'**
  String weightInvalid(String least, String most);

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
  /// **'My number'**
  String get goalOwn;

  /// No description provided for @dailyEnergy.
  ///
  /// In en, this message translates to:
  /// **'My goal'**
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
  /// **'Only for the formula. Without an answer it uses the middle value.'**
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
  /// **'No answer'**
  String get preferNotToSay;

  /// No description provided for @activity.
  ///
  /// In en, this message translates to:
  /// **'How much I move'**
  String get activity;

  /// No description provided for @activitySedentary.
  ///
  /// In en, this message translates to:
  /// **'Mostly sitting'**
  String get activitySedentary;

  /// No description provided for @pace.
  ///
  /// In en, this message translates to:
  /// **'What I want'**
  String get pace;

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

  /// No description provided for @inUse.
  ///
  /// In en, this message translates to:
  /// **'In use'**
  String get inUse;

  /// No description provided for @offlineNow.
  ///
  /// In en, this message translates to:
  /// **'This phone only'**
  String get offlineNow;

  /// No description provided for @agreeAgain.
  ///
  /// In en, this message translates to:
  /// **'{provider} waits until you agree once more'**
  String agreeAgain(String provider);

  /// No description provided for @customServer.
  ///
  /// In en, this message translates to:
  /// **'Your own server'**
  String get customServer;

  /// No description provided for @sarvamNote.
  ///
  /// In en, this message translates to:
  /// **'Everything, made for Indian languages'**
  String get sarvamNote;

  /// No description provided for @openaiNote.
  ///
  /// In en, this message translates to:
  /// **'Photos and speech, no reading aloud'**
  String get openaiNote;

  /// No description provided for @anthropicNote.
  ///
  /// In en, this message translates to:
  /// **'Photos and text, no speech'**
  String get anthropicNote;

  /// No description provided for @customNote.
  ///
  /// In en, this message translates to:
  /// **'Any OpenAI-compatible address'**
  String get customNote;

  /// No description provided for @sarvamData.
  ///
  /// In en, this message translates to:
  /// **'Photos use open models hosted by Sarvam. Sarvam’s documents disagree about training. Its privacy policy says content is used unless you opt out. Its licence says it is not used unless you opt in. Check the setting in your Sarvam account.'**
  String get sarvamData;

  /// No description provided for @openaiData.
  ///
  /// In en, this message translates to:
  /// **'OpenAI’s own rules decide how long your data is kept and how it is used. Read its privacy policy before you agree.'**
  String get openaiData;

  /// No description provided for @anthropicData.
  ///
  /// In en, this message translates to:
  /// **'Anthropic’s own rules decide how long your data is kept and how it is used. The default model needs 30 days of data retention. Read its privacy policy before you agree.'**
  String get anthropicData;

  /// No description provided for @customData.
  ///
  /// In en, this message translates to:
  /// **'Whoever runs this server can read what you send. Only use a server you trust.'**
  String get customData;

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
  /// **'What you type and the food you eat most. For a summary: the saved meal, the day’s total and your goal'**
  String get sendsNumbers;

  /// No description provided for @neverSends.
  ///
  /// In en, this message translates to:
  /// **'Never your weight or the meals of other days'**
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
  /// **'API key, if any'**
  String get apiKeyOptional;

  /// No description provided for @keySaved.
  ///
  /// In en, this message translates to:
  /// **'A key is saved. Leave empty to keep it.'**
  String get keySaved;

  /// No description provided for @keyStored.
  ///
  /// In en, this message translates to:
  /// **'Kept only in this phone’s secure storage. Your provider bills you for use.'**
  String get keyStored;

  /// No description provided for @jobPhoto.
  ///
  /// In en, this message translates to:
  /// **'Photos'**
  String get jobPhoto;

  /// No description provided for @jobText.
  ///
  /// In en, this message translates to:
  /// **'Words'**
  String get jobText;

  /// No description provided for @jobPhotoDecision.
  ///
  /// In en, this message translates to:
  /// **'Choices from a photo'**
  String get jobPhotoDecision;

  /// No description provided for @jobTextDecision.
  ///
  /// In en, this message translates to:
  /// **'Choices from words'**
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
  /// **'This server gave no list. Enter a model name.'**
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
  /// **'{provider} does not know the model set in the app. Choose another one.'**
  String errorModel(String provider);

  /// No description provided for @errorRefused.
  ///
  /// In en, this message translates to:
  /// **'{provider} declined to answer. Try it another way.'**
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
  /// **'Hold the phone closer and try again, or type your meal.'**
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
  /// **'One file to keep safe or take to a new phone.'**
  String get backupIntro;

  /// No description provided for @passphrase.
  ///
  /// In en, this message translates to:
  /// **'Passphrase'**
  String get passphrase;

  /// No description provided for @passphraseAgain.
  ///
  /// In en, this message translates to:
  /// **'The same again'**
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
  /// **'Save the file'**
  String get createBackup;

  /// No description provided for @restoreBackup.
  ///
  /// In en, this message translates to:
  /// **'Restore it'**
  String get restoreBackup;

  /// No description provided for @backupNotABackup.
  ///
  /// In en, this message translates to:
  /// **'This is not a CaloLens backup. Choose another file.'**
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

  /// No description provided for @aiSummariesNote.
  ///
  /// In en, this message translates to:
  /// **'Written by your AI provider from numbers you confirmed'**
  String get aiSummariesNote;

  /// No description provided for @summaryLanguage.
  ///
  /// In en, this message translates to:
  /// **'Summary language'**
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
  /// **'Only on this phone. You can delete each one.'**
  String get keepPhotosNote;

  /// No description provided for @barcodeLookup.
  ///
  /// In en, this message translates to:
  /// **'Look up packaged foods online'**
  String get barcodeLookup;

  /// No description provided for @barcodeLookupNote.
  ///
  /// In en, this message translates to:
  /// **'Sends the barcode number, or the word you search for, to Open Food Facts'**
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
  /// **'This list stays on your phone. Photos and recordings are not kept in it.'**
  String get privacyIntro;

  /// No description provided for @nothingSent.
  ///
  /// In en, this message translates to:
  /// **'The list is empty.'**
  String get nothingSent;

  /// No description provided for @requests.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 request} other{{count} requests}}'**
  String requests(int count);

  /// No description provided for @latestRequests.
  ///
  /// In en, this message translates to:
  /// **'Latest requests'**
  String get latestRequests;

  /// No description provided for @failed.
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get failed;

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

  /// No description provided for @deleteHistoryBody.
  ///
  /// In en, this message translates to:
  /// **'Deleting it does not delete what a provider may have kept.'**
  String get deleteHistoryBody;

  /// No description provided for @sourcesTitle.
  ///
  /// In en, this message translates to:
  /// **'Data and licences'**
  String get sourcesTitle;

  /// No description provided for @usdaBody.
  ///
  /// In en, this message translates to:
  /// **'Many basic foods come from the U.S. Department of Agriculture. This data is in the public domain (CC0). USDA does not endorse this app.'**
  String get usdaBody;

  /// No description provided for @recipesTitle.
  ///
  /// In en, this message translates to:
  /// **'CaloLens recipes'**
  String get recipesTitle;

  /// No description provided for @recipesBody.
  ///
  /// In en, this message translates to:
  /// **'Indian dishes are calculated from our own recipes and ingredients of the USDA and UK data. They are first drafts that nobody has checked by weighing yet. Your cooking may differ a lot, above all in oil.'**
  String get recipesBody;

  /// No description provided for @offBody.
  ///
  /// In en, this message translates to:
  /// **'Packaged foods come from Open Food Facts and its volunteers, under the Open Database License (ODbL). They are stored apart from other foods.'**
  String get offBody;

  /// No description provided for @rangesTitle.
  ///
  /// In en, this message translates to:
  /// **'About the calorie ranges'**
  String get rangesTitle;

  /// No description provided for @rangesBody.
  ///
  /// In en, this message translates to:
  /// **'The range you see when you check a meal is an assumption, not a measured error: about 10% for weighed food, 20% for household measures, 25% for typed or spoken amounts and 35% for photos.'**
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

  /// No description provided for @welcomeBody.
  ///
  /// In en, this message translates to:
  /// **'Calories of Indian and other meals, encrypted on this phone. No account, no CaloLens server.'**
  String get welcomeBody;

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

  /// No description provided for @quickMatchAskBody.
  ///
  /// In en, this message translates to:
  /// **'The file comes from Hugging Face and takes the same space on your phone. Use Wi-⁠Fi if your data is limited.'**
  String get quickMatchAskBody;

  /// No description provided for @quickMatchFailed.
  ///
  /// In en, this message translates to:
  /// **'The download stopped. Check your connection, then continue where it left off.'**
  String get quickMatchFailed;

  /// No description provided for @quickMatchRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove ({mb} MB)'**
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

  /// No description provided for @textSource.
  ///
  /// In en, this message translates to:
  /// **'Nutrition tables are read with PP-OCRv6 by PaddlePaddle, under the Apache 2.0 licence. CaloLens converted it for phones.'**
  String get textSource;

  /// No description provided for @quickMatchSource.
  ///
  /// In en, this message translates to:
  /// **'Photo suggestions use SigLIP 2 by Google, converted for phones by litert-community, under the Apache 2.0 licence.'**
  String get quickMatchSource;

  /// No description provided for @downloaded.
  ///
  /// In en, this message translates to:
  /// **'{percent}% of {mb} MB'**
  String downloaded(int percent, int mb);

  /// No description provided for @startFailedTitle.
  ///
  /// In en, this message translates to:
  /// **'Your diary did not open'**
  String get startFailedTitle;

  /// No description provided for @startFailed.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong while opening the app’s data. Your diary has not been changed.'**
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

  /// No description provided for @tryExample.
  ///
  /// In en, this message translates to:
  /// **'Try one of these'**
  String get tryExample;

  /// No description provided for @example1.
  ///
  /// In en, this message translates to:
  /// **'2 idli and sambar'**
  String get example1;

  /// No description provided for @example2.
  ///
  /// In en, this message translates to:
  /// **'Dal and 2 roti'**
  String get example2;

  /// No description provided for @example3.
  ///
  /// In en, this message translates to:
  /// **'1 plate chicken biryani'**
  String get example3;

  /// No description provided for @log.
  ///
  /// In en, this message translates to:
  /// **'Log'**
  String get log;

  /// No description provided for @ofGrams.
  ///
  /// In en, this message translates to:
  /// **'of {grams} g'**
  String ofGrams(String grams);

  /// No description provided for @eatenToday.
  ///
  /// In en, this message translates to:
  /// **'kcal eaten today'**
  String get eatenToday;

  /// No description provided for @eatenThen.
  ///
  /// In en, this message translates to:
  /// **'kcal eaten'**
  String get eatenThen;

  /// No description provided for @kcalLeft.
  ///
  /// In en, this message translates to:
  /// **'{kcal} kcal left'**
  String kcalLeft(String kcal);

  /// No description provided for @kcalOver.
  ///
  /// In en, this message translates to:
  /// **'{kcal} kcal over'**
  String kcalOver(String kcal);

  /// No description provided for @goalOf.
  ///
  /// In en, this message translates to:
  /// **'Goal {kcal}'**
  String goalOf(String kcal);

  /// No description provided for @offlineChoice.
  ///
  /// In en, this message translates to:
  /// **'This phone only'**
  String get offlineChoice;

  /// No description provided for @offlineChoiceNote.
  ///
  /// In en, this message translates to:
  /// **'Nothing is sent. Type, search or scan'**
  String get offlineChoiceNote;

  /// No description provided for @aiOff.
  ///
  /// In en, this message translates to:
  /// **'AI is off'**
  String get aiOff;

  /// No description provided for @nowInUse.
  ///
  /// In en, this message translates to:
  /// **'{provider} is in use'**
  String nowInUse(String provider);

  /// No description provided for @whatItGets.
  ///
  /// In en, this message translates to:
  /// **'What {provider} gets'**
  String whatItGets(String provider);

  /// No description provided for @whatServerGets.
  ///
  /// In en, this message translates to:
  /// **'What your server gets'**
  String get whatServerGets;

  /// No description provided for @yourKey.
  ///
  /// In en, this message translates to:
  /// **'Your key'**
  String get yourKey;

  /// No description provided for @yourServer.
  ///
  /// In en, this message translates to:
  /// **'Your server'**
  String get yourServer;

  /// No description provided for @paste.
  ///
  /// In en, this message translates to:
  /// **'Paste'**
  String get paste;

  /// No description provided for @nothingToPaste.
  ///
  /// In en, this message translates to:
  /// **'There is nothing to paste. Copy your key first.'**
  String get nothingToPaste;

  /// No description provided for @showKey.
  ///
  /// In en, this message translates to:
  /// **'Show the key'**
  String get showKey;

  /// No description provided for @hideKey.
  ///
  /// In en, this message translates to:
  /// **'Hide the key'**
  String get hideKey;

  /// No description provided for @modelName.
  ///
  /// In en, this message translates to:
  /// **'Model name'**
  String get modelName;

  /// No description provided for @modelNameHelp.
  ///
  /// In en, this message translates to:
  /// **'Leave it empty to pick from the list of your server'**
  String get modelNameHelp;

  /// No description provided for @checkAndSave.
  ///
  /// In en, this message translates to:
  /// **'Check and save'**
  String get checkAndSave;

  /// No description provided for @tickBoth.
  ///
  /// In en, this message translates to:
  /// **'Tick both boxes to go on'**
  String get tickBoth;

  /// No description provided for @startDiary.
  ///
  /// In en, this message translates to:
  /// **'Start my diary'**
  String get startDiary;

  /// No description provided for @quickMatchOffer.
  ///
  /// In en, this message translates to:
  /// **'Dishes from a photo, offline'**
  String get quickMatchOffer;

  /// No description provided for @quickMatchOn.
  ///
  /// In en, this message translates to:
  /// **'Ready, works offline'**
  String get quickMatchOn;

  /// No description provided for @quickMatchStopped.
  ///
  /// In en, this message translates to:
  /// **'Not finished'**
  String get quickMatchStopped;

  /// No description provided for @downloadSize.
  ///
  /// In en, this message translates to:
  /// **'Download {mb} MB'**
  String downloadSize(int mb);

  /// No description provided for @continueDownload.
  ///
  /// In en, this message translates to:
  /// **'Continue download'**
  String get continueDownload;

  /// No description provided for @quickMatchRemoveTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove Quick match?'**
  String get quickMatchRemoveTitle;

  /// No description provided for @quickMatchRemoveBody.
  ///
  /// In en, this message translates to:
  /// **'To use it again, you download {mb} MB again.'**
  String quickMatchRemoveBody(int mb);

  /// No description provided for @whatDidYouEat.
  ///
  /// In en, this message translates to:
  /// **'What did you eat?'**
  String get whatDidYouEat;

  /// No description provided for @typeHint.
  ///
  /// In en, this message translates to:
  /// **'Or type it, like 3 dosa and chutney'**
  String get typeHint;

  /// No description provided for @speakReady.
  ///
  /// In en, this message translates to:
  /// **'Tap and talk'**
  String get speakReady;

  /// No description provided for @speakReadyNote.
  ///
  /// In en, this message translates to:
  /// **'Say what you ate, in your language'**
  String get speakReadyNote;

  /// No description provided for @secondsLeft.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 second left} other{{count} seconds left}}'**
  String secondsLeft(int count);

  /// No description provided for @writingDown.
  ///
  /// In en, this message translates to:
  /// **'Writing it down'**
  String get writingDown;

  /// No description provided for @speakInstead.
  ///
  /// In en, this message translates to:
  /// **'Speak instead'**
  String get speakInstead;

  /// No description provided for @speakSetUp.
  ///
  /// In en, this message translates to:
  /// **'Speak your meal'**
  String get speakSetUp;

  /// No description provided for @speakAgain.
  ///
  /// In en, this message translates to:
  /// **'Speak again'**
  String get speakAgain;

  /// No description provided for @noMicrophone.
  ///
  /// In en, this message translates to:
  /// **'The microphone is off'**
  String get noMicrophone;

  /// No description provided for @photoTipTitle.
  ///
  /// In en, this message translates to:
  /// **'Fit the whole plate in'**
  String get photoTipTitle;

  /// No description provided for @photoLoading.
  ///
  /// In en, this message translates to:
  /// **'Getting it ready'**
  String get photoLoading;

  /// No description provided for @otherPhoto.
  ///
  /// In en, this message translates to:
  /// **'Choose another photo'**
  String get otherPhoto;

  /// No description provided for @newPhoto.
  ///
  /// In en, this message translates to:
  /// **'Take a new photo'**
  String get newPhoto;

  /// No description provided for @photoReaders.
  ///
  /// In en, this message translates to:
  /// **'Who reads your photo?'**
  String get photoReaders;

  /// No description provided for @photoAi.
  ///
  /// In en, this message translates to:
  /// **'An AI provider'**
  String get photoAi;

  /// No description provided for @photoAiNote.
  ///
  /// In en, this message translates to:
  /// **'Finds every food and its amount. Needs your own key.'**
  String get photoAiNote;

  /// No description provided for @searchTheFood.
  ///
  /// In en, this message translates to:
  /// **'Search foods'**
  String get searchTheFood;

  /// No description provided for @noneOfThese.
  ///
  /// In en, this message translates to:
  /// **'None of these? Search'**
  String get noneOfThese;

  /// No description provided for @noFoodTitle.
  ///
  /// In en, this message translates to:
  /// **'No food found'**
  String get noFoodTitle;

  /// No description provided for @cameraClosed.
  ///
  /// In en, this message translates to:
  /// **'The camera did not open'**
  String get cameraClosed;

  /// No description provided for @lookingUp.
  ///
  /// In en, this message translates to:
  /// **'Looking it up'**
  String get lookingUp;

  /// No description provided for @chooseAmount.
  ///
  /// In en, this message translates to:
  /// **'Choose the amount'**
  String get chooseAmount;

  /// No description provided for @cameraStarting.
  ///
  /// In en, this message translates to:
  /// **'Starting the camera'**
  String get cameraStarting;

  /// No description provided for @scannerDenied.
  ///
  /// In en, this message translates to:
  /// **'CaloLens may not use the camera. Allow it in your phone’s settings, or type the number.'**
  String get scannerDenied;

  /// No description provided for @scannerFailed.
  ///
  /// In en, this message translates to:
  /// **'Try again, or type the number.'**
  String get scannerFailed;

  /// No description provided for @lightOn.
  ///
  /// In en, this message translates to:
  /// **'Turn the light on'**
  String get lightOn;

  /// No description provided for @lightOff.
  ///
  /// In en, this message translates to:
  /// **'Turn the light off'**
  String get lightOff;

  /// No description provided for @barcodeDigits.
  ///
  /// In en, this message translates to:
  /// **'8 to 14 digits'**
  String get barcodeDigits;

  /// No description provided for @barcodeOffTitle.
  ///
  /// In en, this message translates to:
  /// **'Online lookup is off'**
  String get barcodeOffTitle;

  /// No description provided for @barcodeTurnOn.
  ///
  /// In en, this message translates to:
  /// **'Turn on and look up'**
  String get barcodeTurnOn;

  /// No description provided for @failedKey.
  ///
  /// In en, this message translates to:
  /// **'The key does not work'**
  String get failedKey;

  /// No description provided for @failedCredit.
  ///
  /// In en, this message translates to:
  /// **'Out of credit'**
  String get failedCredit;

  /// No description provided for @failedBusy.
  ///
  /// In en, this message translates to:
  /// **'Too many requests'**
  String get failedBusy;

  /// No description provided for @failedModel.
  ///
  /// In en, this message translates to:
  /// **'Unknown model'**
  String get failedModel;

  /// No description provided for @failedNetwork.
  ///
  /// In en, this message translates to:
  /// **'No connection'**
  String get failedNetwork;

  /// No description provided for @failedSlow.
  ///
  /// In en, this message translates to:
  /// **'That took too long'**
  String get failedSlow;

  /// No description provided for @failedSpeech.
  ///
  /// In en, this message translates to:
  /// **'No words heard'**
  String get failedSpeech;

  /// No description provided for @failedOther.
  ///
  /// In en, this message translates to:
  /// **'That did not work'**
  String get failedOther;

  /// No description provided for @quickMatchNote.
  ///
  /// In en, this message translates to:
  /// **'Suggests dishes on this phone, without AI or internet. {mb} MB.'**
  String quickMatchNote(int mb);

  /// No description provided for @quickMatchLooking.
  ///
  /// In en, this message translates to:
  /// **'Looking on this phone'**
  String get quickMatchLooking;

  /// No description provided for @kcalInMeal.
  ///
  /// In en, this message translates to:
  /// **'kcal in this meal'**
  String get kcalInMeal;

  /// No description provided for @foodsInMeal.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{food in this meal} other{foods in this meal}}'**
  String foodsInMeal(int count);

  /// No description provided for @foods.
  ///
  /// In en, this message translates to:
  /// **'Foods'**
  String get foods;

  /// No description provided for @mealNotSaved.
  ///
  /// In en, this message translates to:
  /// **'Meal not saved'**
  String get mealNotSaved;

  /// No description provided for @changesNotSaved.
  ///
  /// In en, this message translates to:
  /// **'Changes not saved'**
  String get changesNotSaved;

  /// No description provided for @saveFailed.
  ///
  /// In en, this message translates to:
  /// **'The meal was not saved. Try again.'**
  String get saveFailed;

  /// No description provided for @fatNote.
  ///
  /// In en, this message translates to:
  /// **'oil or ghee: {level}'**
  String fatNote(String level);

  /// No description provided for @ourGuess.
  ///
  /// In en, this message translates to:
  /// **'Our guess: {amount}'**
  String ourGuess(String amount);

  /// No description provided for @otherAmount.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get otherAmount;

  /// No description provided for @noFoodsLeft.
  ///
  /// In en, this message translates to:
  /// **'This meal is empty. Add a food to save it.'**
  String get noFoodsLeft;

  /// No description provided for @searchFood.
  ///
  /// In en, this message translates to:
  /// **'Search for it'**
  String get searchFood;

  /// No description provided for @kcalFrom.
  ///
  /// In en, this message translates to:
  /// **'kcal from {foods}'**
  String kcalFrom(String foods);

  /// No description provided for @leftToday.
  ///
  /// In en, this message translates to:
  /// **'{kcal} kcal left today'**
  String leftToday(String kcal);

  /// No description provided for @noSummary.
  ///
  /// In en, this message translates to:
  /// **'No summary this time. {reason}'**
  String noSummary(String reason);

  /// No description provided for @stopReading.
  ///
  /// In en, this message translates to:
  /// **'Stop reading'**
  String get stopReading;

  /// No description provided for @kcalUnit.
  ///
  /// In en, this message translates to:
  /// **'kcal'**
  String get kcalUnit;

  /// No description provided for @searchAnyLanguage.
  ///
  /// In en, this message translates to:
  /// **'Any food, any language'**
  String get searchAnyLanguage;

  /// No description provided for @searchAnyLanguageBody.
  ///
  /// In en, this message translates to:
  /// **'Search works without internet. Try one:'**
  String get searchAnyLanguageBody;

  /// No description provided for @tryEnglish.
  ///
  /// In en, this message translates to:
  /// **'idli'**
  String get tryEnglish;

  /// No description provided for @tryMalayalam.
  ///
  /// In en, this message translates to:
  /// **'ചോറ്'**
  String get tryMalayalam;

  /// No description provided for @tryHindi.
  ///
  /// In en, this message translates to:
  /// **'दाल'**
  String get tryHindi;

  /// No description provided for @noResultsBody.
  ///
  /// In en, this message translates to:
  /// **'Try fewer letters or another spelling. Or add it once, and find it here next time.'**
  String get noResultsBody;

  /// No description provided for @dishesNote.
  ///
  /// In en, this message translates to:
  /// **'Dishes come from our own recipes, which are still drafts. Basic foods come from the USDA and the UK.'**
  String get dishesNote;

  /// No description provided for @tagYours.
  ///
  /// In en, this message translates to:
  /// **'Yours'**
  String get tagYours;

  /// No description provided for @editNamed.
  ///
  /// In en, this message translates to:
  /// **'Edit {food}'**
  String editNamed(String food);

  /// No description provided for @chosenFoods.
  ///
  /// In en, this message translates to:
  /// **'Chosen foods'**
  String get chosenFoods;

  /// No description provided for @showChosen.
  ///
  /// In en, this message translates to:
  /// **'Show the chosen foods'**
  String get showChosen;

  /// No description provided for @takenOut.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 food taken out} other{{count} foods taken out}}'**
  String takenOut(int count);

  /// No description provided for @newFood.
  ///
  /// In en, this message translates to:
  /// **'New food'**
  String get newFood;

  /// No description provided for @saveFood.
  ///
  /// In en, this message translates to:
  /// **'Save food'**
  String get saveFood;

  /// No description provided for @foodDeleted.
  ///
  /// In en, this message translates to:
  /// **'Food deleted. Logged meals stay.'**
  String get foodDeleted;

  /// No description provided for @nameNeeded.
  ///
  /// In en, this message translates to:
  /// **'Give the food a name.'**
  String get nameNeeded;

  /// No description provided for @kcalNeeded.
  ///
  /// In en, this message translates to:
  /// **'Enter the kcal.'**
  String get kcalNeeded;

  /// No description provided for @energyIn.
  ///
  /// In en, this message translates to:
  /// **'Energy in'**
  String get energyIn;

  /// No description provided for @hundredGrams.
  ///
  /// In en, this message translates to:
  /// **'100 g'**
  String get hundredGrams;

  /// No description provided for @oneOf.
  ///
  /// In en, this message translates to:
  /// **'1 {unit}'**
  String oneOf(String unit);

  /// No description provided for @oneWeighs.
  ///
  /// In en, this message translates to:
  /// **'1 {unit} weighs'**
  String oneWeighs(String unit);

  /// No description provided for @usualWeight.
  ///
  /// In en, this message translates to:
  /// **'This is the usual weight. Change it if yours differs.'**
  String get usualWeight;

  /// No description provided for @energyWorkedOut.
  ///
  /// In en, this message translates to:
  /// **'Worked out from protein, carbs and fat'**
  String get energyWorkedOut;

  /// No description provided for @kcalTooHigh.
  ///
  /// In en, this message translates to:
  /// **'{grams} g of food has at most {max} kcal.'**
  String kcalTooHigh(String grams, String max);

  /// No description provided for @isForOne.
  ///
  /// In en, this message translates to:
  /// **'It is for 1 {unit}'**
  String isForOne(String unit);

  /// No description provided for @macros.
  ///
  /// In en, this message translates to:
  /// **'Protein, carbs and fat'**
  String get macros;

  /// No description provided for @optional.
  ///
  /// In en, this message translates to:
  /// **'Optional'**
  String get optional;

  /// No description provided for @macrosAddUp.
  ///
  /// In en, this message translates to:
  /// **'These add up to about {kcal} kcal, not {typed}.'**
  String macrosAddUp(String kcal, String typed);

  /// No description provided for @useKcal.
  ///
  /// In en, this message translates to:
  /// **'Use {kcal} kcal'**
  String useKcal(String kcal);

  /// No description provided for @brandAndMeasure.
  ///
  /// In en, this message translates to:
  /// **'Brand and measure'**
  String get brandAndMeasure;

  /// No description provided for @brand.
  ///
  /// In en, this message translates to:
  /// **'Brand'**
  String get brand;

  /// No description provided for @trendsAverage.
  ///
  /// In en, this message translates to:
  /// **'kcal a day, on average'**
  String get trendsAverage;

  /// No description provided for @trendsTodayOnly.
  ///
  /// In en, this message translates to:
  /// **'kcal today so far'**
  String get trendsTodayOnly;

  /// No description provided for @trendsOneDay.
  ///
  /// In en, this message translates to:
  /// **'kcal on {day}'**
  String trendsOneDay(String day);

  /// No description provided for @nearGoal.
  ///
  /// In en, this message translates to:
  /// **'Close to your goal of {goal}.'**
  String nearGoal(String goal);

  /// No description provided for @underGoal.
  ///
  /// In en, this message translates to:
  /// **'{kcal} kcal under your goal of {goal}.'**
  String underGoal(String kcal, String goal);

  /// No description provided for @overGoal.
  ///
  /// In en, this message translates to:
  /// **'{kcal} kcal over your goal of {goal}.'**
  String overGoal(String kcal, String goal);

  /// No description provided for @betweenDays.
  ///
  /// In en, this message translates to:
  /// **'Between {low} and {high} kcal, depending on the day.'**
  String betweenDays(String low, String high);

  /// No description provided for @averageSoon.
  ///
  /// In en, this message translates to:
  /// **'Your average appears after the first full day.'**
  String get averageSoon;

  /// No description provided for @fromFullDays.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{From 1 full day.} other{From {count} full days.}}'**
  String fromFullDays(int count);

  /// No description provided for @todayLater.
  ///
  /// In en, this message translates to:
  /// **'Today counts once it is over.'**
  String get todayLater;

  /// No description provided for @factsSoon.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Log on 1 more day to see what stands out.} other{Log on {count} more days to see what stands out.}}'**
  String factsSoon(int count);

  /// No description provided for @factTarget.
  ///
  /// In en, this message translates to:
  /// **'On target {hit} of {days} days'**
  String factTarget(int hit, int days);

  /// No description provided for @factTargetNote.
  ///
  /// In en, this message translates to:
  /// **'Within 10% of {goal}'**
  String factTargetNote(String goal);

  /// No description provided for @factMore.
  ///
  /// In en, this message translates to:
  /// **'{kcal} kcal more a day'**
  String factMore(String kcal);

  /// No description provided for @factLess.
  ///
  /// In en, this message translates to:
  /// **'{kcal} kcal less a day'**
  String factLess(String kcal);

  /// No description provided for @factThanBefore.
  ///
  /// In en, this message translates to:
  /// **'Than the {count} days before'**
  String factThanBefore(int count);

  /// No description provided for @factSame.
  ///
  /// In en, this message translates to:
  /// **'About the same energy'**
  String get factSame;

  /// No description provided for @factAsBefore.
  ///
  /// In en, this message translates to:
  /// **'As the {count} days before'**
  String factAsBefore(int count);

  /// No description provided for @factWeekendMore.
  ///
  /// In en, this message translates to:
  /// **'{kcal} kcal more on weekends'**
  String factWeekendMore(String kcal);

  /// No description provided for @factWeekendLess.
  ///
  /// In en, this message translates to:
  /// **'{kcal} kcal less on weekends'**
  String factWeekendLess(String kcal);

  /// No description provided for @factWeekendNote.
  ///
  /// In en, this message translates to:
  /// **'Than on weekdays'**
  String get factWeekendNote;

  /// No description provided for @factHighest.
  ///
  /// In en, this message translates to:
  /// **'Highest on {day}'**
  String factHighest(String day);

  /// No description provided for @factHighestToday.
  ///
  /// In en, this message translates to:
  /// **'Highest today'**
  String get factHighestToday;

  /// No description provided for @factProtein.
  ///
  /// In en, this message translates to:
  /// **'Protein {grams} g a day'**
  String factProtein(String grams);

  /// No description provided for @factProteinShort.
  ///
  /// In en, this message translates to:
  /// **'{grams} g short'**
  String factProteinShort(String grams);

  /// No description provided for @factProteinNear.
  ///
  /// In en, this message translates to:
  /// **'Close to your goal'**
  String get factProteinNear;

  /// No description provided for @factProteinReached.
  ///
  /// In en, this message translates to:
  /// **'Goal reached'**
  String get factProteinReached;

  /// No description provided for @touchBar.
  ///
  /// In en, this message translates to:
  /// **'Touch a bar to see its day'**
  String get touchBar;

  /// No description provided for @notLogged.
  ///
  /// In en, this message translates to:
  /// **'Not logged'**
  String get notLogged;

  /// No description provided for @todaySoFar.
  ///
  /// In en, this message translates to:
  /// **'Today so far'**
  String get todaySoFar;

  /// No description provided for @goalWord.
  ///
  /// In en, this message translates to:
  /// **'Goal'**
  String get goalWord;

  /// No description provided for @averageWord.
  ///
  /// In en, this message translates to:
  /// **'Average'**
  String get averageWord;

  /// No description provided for @openDay.
  ///
  /// In en, this message translates to:
  /// **'Open {day}'**
  String openDay(String day);

  /// No description provided for @barsWords.
  ///
  /// In en, this message translates to:
  /// **'Bar chart of {days} days. {said}. {empty, plural, =0{Every day has entries.} =1{1 day has no entries.} other{{empty} days have no entries.}}'**
  String barsWords(int days, String said, int empty);

  /// No description provided for @averageDay.
  ///
  /// In en, this message translates to:
  /// **'An average day'**
  String get averageDay;

  /// No description provided for @macroShare.
  ///
  /// In en, this message translates to:
  /// **'Each card fills with its share of your energy.'**
  String get macroShare;

  /// No description provided for @daysWithMeals.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{day with a meal logged} other{days with a meal logged}}'**
  String daysWithMeals(int count);

  /// No description provided for @ofLastDays.
  ///
  /// In en, this message translates to:
  /// **'Out of the last {count} days.'**
  String ofLastDays(int count);

  /// No description provided for @factInARow.
  ///
  /// In en, this message translates to:
  /// **'Logged {count} days in a row'**
  String factInARow(int count);

  /// No description provided for @upToToday.
  ///
  /// In en, this message translates to:
  /// **'Up to today'**
  String get upToToday;

  /// No description provided for @upToYesterday.
  ///
  /// In en, this message translates to:
  /// **'Up to yesterday'**
  String get upToYesterday;

  /// No description provided for @factMost.
  ///
  /// In en, this message translates to:
  /// **'{meal} is logged most often'**
  String factMost(String meal);

  /// No description provided for @onDays.
  ///
  /// In en, this message translates to:
  /// **'On {count} days'**
  String onDays(int count);

  /// No description provided for @mealCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 meal} other{{count} meals}}'**
  String mealCount(int count);

  /// No description provided for @trendsEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Meet your week'**
  String get trendsEmptyTitle;

  /// No description provided for @lookBack.
  ///
  /// In en, this message translates to:
  /// **'Look further back, or log a meal.'**
  String get lookBack;

  /// No description provided for @highestWord.
  ///
  /// In en, this message translates to:
  /// **'Highest day'**
  String get highestWord;

  /// No description provided for @logMeal.
  ///
  /// In en, this message translates to:
  /// **'Log a meal'**
  String get logMeal;

  /// No description provided for @nothingInDays.
  ///
  /// In en, this message translates to:
  /// **'Nothing in the last {count} days'**
  String nothingInDays(int count);

  /// No description provided for @showDays.
  ///
  /// In en, this message translates to:
  /// **'Show {count} days'**
  String showDays(int count);

  /// No description provided for @trendsFailed.
  ///
  /// In en, this message translates to:
  /// **'Your days did not load. Your diary has not been changed.'**
  String get trendsFailed;

  /// No description provided for @weightFailed.
  ///
  /// In en, this message translates to:
  /// **'Your weight did not load.'**
  String get weightFailed;

  /// No description provided for @weightFirst.
  ///
  /// In en, this message translates to:
  /// **'Add your weight'**
  String get weightFirst;

  /// No description provided for @weightFirstNote.
  ///
  /// In en, this message translates to:
  /// **'See how it changes over time'**
  String get weightFirstNote;

  /// No description provided for @weightLess.
  ///
  /// In en, this message translates to:
  /// **'{weight} less than on {day}'**
  String weightLess(String weight, String day);

  /// No description provided for @weightMore.
  ///
  /// In en, this message translates to:
  /// **'{weight} more than on {day}'**
  String weightMore(String weight, String day);

  /// No description provided for @weightSame.
  ///
  /// In en, this message translates to:
  /// **'About the same as on {day}'**
  String weightSame(String day);

  /// No description provided for @weightNow.
  ///
  /// In en, this message translates to:
  /// **'Weight today'**
  String get weightNow;

  /// No description provided for @weightChangeToday.
  ///
  /// In en, this message translates to:
  /// **'Change today’s weight'**
  String get weightChangeToday;

  /// No description provided for @weightSaved.
  ///
  /// In en, this message translates to:
  /// **'Weight saved'**
  String get weightSaved;

  /// No description provided for @weightDeleted.
  ///
  /// In en, this message translates to:
  /// **'Weight deleted'**
  String get weightDeleted;

  /// No description provided for @weightDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete the weight of {day}'**
  String weightDelete(String day);

  /// No description provided for @weightWords.
  ///
  /// In en, this message translates to:
  /// **'Line chart of your weight. {count} entries between {low} and {high}.'**
  String weightWords(int count, String low, String high);

  /// No description provided for @goalNotSet.
  ///
  /// In en, this message translates to:
  /// **'Not set yet'**
  String get goalNotSet;

  /// No description provided for @goalIs.
  ///
  /// In en, this message translates to:
  /// **'my daily goal in kcal'**
  String get goalIs;

  /// No description provided for @goalExample.
  ///
  /// In en, this message translates to:
  /// **'an example, in kcal a day'**
  String get goalExample;

  /// No description provided for @goalExampleNote.
  ///
  /// In en, this message translates to:
  /// **'Set your age, height and weight below.'**
  String get goalExampleNote;

  /// No description provided for @goalExampleOwn.
  ///
  /// In en, this message translates to:
  /// **'Set the number you want to use.'**
  String get goalExampleOwn;

  /// No description provided for @goalOwnNote.
  ///
  /// In en, this message translates to:
  /// **'You chose this number yourself.'**
  String get goalOwnNote;

  /// No description provided for @goalSplit.
  ///
  /// In en, this message translates to:
  /// **'A balanced day: 20% of the energy from protein, 50% from carbs, 30% from fat.'**
  String get goalSplit;

  /// No description provided for @forAdults.
  ///
  /// In en, this message translates to:
  /// **'the calculator is for adults'**
  String get forAdults;

  /// No description provided for @aboutMe.
  ///
  /// In en, this message translates to:
  /// **'About me'**
  String get aboutMe;

  /// No description provided for @unitYears.
  ///
  /// In en, this message translates to:
  /// **'years'**
  String get unitYears;

  /// No description provided for @unitKcal.
  ///
  /// In en, this message translates to:
  /// **'kcal a day'**
  String get unitKcal;

  /// No description provided for @unitHeight.
  ///
  /// In en, this message translates to:
  /// **'cm ({feet} ft {inches} in)'**
  String unitHeight(String feet, String inches);

  /// No description provided for @typeYours.
  ///
  /// In en, this message translates to:
  /// **'Set yours here.'**
  String get typeYours;

  /// No description provided for @typeBetween.
  ///
  /// In en, this message translates to:
  /// **'Use a number from {min} to {max}.'**
  String typeBetween(String min, String max);

  /// No description provided for @aimLose.
  ///
  /// In en, this message translates to:
  /// **'Lose'**
  String get aimLose;

  /// No description provided for @aimKeep.
  ///
  /// In en, this message translates to:
  /// **'Keep'**
  String get aimKeep;

  /// No description provided for @aimGain.
  ///
  /// In en, this message translates to:
  /// **'Gain'**
  String get aimGain;

  /// No description provided for @goalSaved.
  ///
  /// In en, this message translates to:
  /// **'Your goal is {kcal} kcal a day'**
  String goalSaved(String kcal);

  /// No description provided for @removeGoal.
  ///
  /// In en, this message translates to:
  /// **'Remove goal'**
  String get removeGoal;

  /// No description provided for @goalRemoved.
  ///
  /// In en, this message translates to:
  /// **'Goal removed'**
  String get goalRemoved;

  /// No description provided for @backupNote.
  ///
  /// In en, this message translates to:
  /// **'Save your diary to a file, or bring it back'**
  String get backupNote;

  /// No description provided for @backupSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get backupSave;

  /// No description provided for @backupRestore.
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get backupRestore;

  /// No description provided for @backupHolds.
  ///
  /// In en, this message translates to:
  /// **'In the file'**
  String get backupHolds;

  /// No description provided for @backupHoldsList.
  ///
  /// In en, this message translates to:
  /// **'Diary and foods\nGoal and weight\nSettings'**
  String get backupHoldsList;

  /// No description provided for @backupLeavesOut.
  ///
  /// In en, this message translates to:
  /// **'Left out'**
  String get backupLeavesOut;

  /// No description provided for @backupLeavesOutList.
  ///
  /// In en, this message translates to:
  /// **'API keys\nAI history'**
  String get backupLeavesOutList;

  /// No description provided for @restoreIntro.
  ///
  /// In en, this message translates to:
  /// **'Adds a backup to your diary. Nothing is deleted.'**
  String get restoreIntro;

  /// No description provided for @restoreAdds.
  ///
  /// In en, this message translates to:
  /// **'Adds'**
  String get restoreAdds;

  /// No description provided for @restoreAddsList.
  ///
  /// In en, this message translates to:
  /// **'Meals and foods\nGoals and weight'**
  String get restoreAddsList;

  /// No description provided for @restoreKeeps.
  ///
  /// In en, this message translates to:
  /// **'Keeps'**
  String get restoreKeeps;

  /// No description provided for @restoreKeepsList.
  ///
  /// In en, this message translates to:
  /// **'Your newer meals\nYour API keys\nYour photos'**
  String get restoreKeepsList;

  /// No description provided for @chooseBackup.
  ///
  /// In en, this message translates to:
  /// **'Choose the file'**
  String get chooseBackup;

  /// No description provided for @chooseOtherBackup.
  ///
  /// In en, this message translates to:
  /// **'Tap to choose another file'**
  String get chooseOtherBackup;

  /// No description provided for @passphraseRepeat.
  ///
  /// In en, this message translates to:
  /// **'Type it a second time, or tap the eye to check it.'**
  String get passphraseRepeat;

  /// No description provided for @passphraseHint.
  ///
  /// In en, this message translates to:
  /// **'{count} characters or more. A short sentence works well.'**
  String passphraseHint(int count);

  /// No description provided for @passphraseLeft.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 more character} other{{count} more characters}}'**
  String passphraseLeft(int count);

  /// No description provided for @passphraseGood.
  ///
  /// In en, this message translates to:
  /// **'Long enough. Longer is safer.'**
  String get passphraseGood;

  /// No description provided for @backupLocking.
  ///
  /// In en, this message translates to:
  /// **'Locking'**
  String get backupLocking;

  /// No description provided for @backupOpening.
  ///
  /// In en, this message translates to:
  /// **'Opening'**
  String get backupOpening;

  /// No description provided for @backupIs.
  ///
  /// In en, this message translates to:
  /// **'your backup is'**
  String get backupIs;

  /// No description provided for @backupSavedWord.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get backupSavedWord;

  /// No description provided for @backupSavedNote.
  ///
  /// In en, this message translates to:
  /// **'{file}\nKeep the file and its passphrase in two safe places.'**
  String backupSavedNote(String file);

  /// No description provided for @mealsRestored.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{meal restored} other{meals restored}}'**
  String mealsRestored(int count);

  /// No description provided for @backupNothingNew.
  ///
  /// In en, this message translates to:
  /// **'Your diary already had every meal and food in this backup.'**
  String get backupNothingNew;

  /// No description provided for @backupUpToDate.
  ///
  /// In en, this message translates to:
  /// **'Your diary is up to date{foods, plural, =0{} =1{, with 1 food of your own} other{, with {foods} foods of your own}}.'**
  String backupUpToDate(int foods);

  /// No description provided for @aiSummariesOffline.
  ///
  /// In en, this message translates to:
  /// **'Starts when you choose who writes them'**
  String get aiSummariesOffline;

  /// No description provided for @foodISeeMostNote.
  ///
  /// In en, this message translates to:
  /// **'These dishes come first when you search.'**
  String get foodISeeMostNote;

  /// No description provided for @aiActivityNote.
  ///
  /// In en, this message translates to:
  /// **'Every request, and for Sarvam AI an estimated cost'**
  String get aiActivityNote;

  /// No description provided for @requestsSoFar.
  ///
  /// In en, this message translates to:
  /// **'AI requests in this list'**
  String get requestsSoFar;

  /// No description provided for @costSoFar.
  ///
  /// In en, this message translates to:
  /// **'estimated cost of these requests'**
  String get costSoFar;

  /// No description provided for @rupees.
  ///
  /// In en, this message translates to:
  /// **'₹{amount}'**
  String rupees(String amount);

  /// No description provided for @costNote.
  ///
  /// In en, this message translates to:
  /// **'Sarvam only, before tax, from its December 2026 prices. Your Sarvam account shows the real cost.'**
  String get costNote;

  /// No description provided for @showOlder.
  ///
  /// In en, this message translates to:
  /// **'Show older requests'**
  String get showOlder;

  /// No description provided for @historyDeleted.
  ///
  /// In en, this message translates to:
  /// **'History deleted'**
  String get historyDeleted;

  /// No description provided for @historyFailed.
  ///
  /// In en, this message translates to:
  /// **'The list could not be read.'**
  String get historyFailed;

  /// No description provided for @sourcesIntro.
  ///
  /// In en, this message translates to:
  /// **'Where the numbers come from, and how sure they are.'**
  String get sourcesIntro;

  /// No description provided for @barcodeFoundNote.
  ///
  /// In en, this message translates to:
  /// **'Found. Tap to choose the amount.'**
  String get barcodeFoundNote;

  /// No description provided for @goalMacros.
  ///
  /// In en, this message translates to:
  /// **'{protein} g protein, {carbs} g carbs, {fat} g fat'**
  String goalMacros(String protein, String carbs, String fat);

  /// No description provided for @quickMatchAskTitle.
  ///
  /// In en, this message translates to:
  /// **'Download {mb} MB?'**
  String quickMatchAskTitle(int mb);

  /// No description provided for @download.
  ///
  /// In en, this message translates to:
  /// **'Download'**
  String get download;

  /// No description provided for @openingDiary.
  ///
  /// In en, this message translates to:
  /// **'Opening your diary'**
  String get openingDiary;

  /// No description provided for @startFailedAgain.
  ///
  /// In en, this message translates to:
  /// **'Restart the phone, then try again. Your diary file has not been changed.'**
  String get startFailedAgain;

  /// No description provided for @foodGone.
  ///
  /// In en, this message translates to:
  /// **'This food is not on your phone any more.'**
  String get foodGone;

  /// No description provided for @goBack.
  ///
  /// In en, this message translates to:
  /// **'Go back'**
  String get goBack;

  /// No description provided for @checkServerAndUse.
  ///
  /// In en, this message translates to:
  /// **'Check server and use'**
  String get checkServerAndUse;

  /// No description provided for @checkingServer.
  ///
  /// In en, this message translates to:
  /// **'Checking the server'**
  String get checkingServer;

  /// No description provided for @serverKeyStored.
  ///
  /// In en, this message translates to:
  /// **'Only if your server asks for one. Kept in this phone’s secure storage.'**
  String get serverKeyStored;

  /// No description provided for @removeServer.
  ///
  /// In en, this message translates to:
  /// **'Remove this server'**
  String get removeServer;

  /// No description provided for @serverRemoved.
  ///
  /// In en, this message translates to:
  /// **'Server removed from this phone'**
  String get serverRemoved;

  /// No description provided for @adultConfirmed.
  ///
  /// In en, this message translates to:
  /// **'You are 18 or older'**
  String get adultConfirmed;

  /// No description provided for @consented.
  ///
  /// In en, this message translates to:
  /// **'You agreed to send this data to {provider}'**
  String consented(String provider);

  /// No description provided for @quickMatchDamaged.
  ///
  /// In en, this message translates to:
  /// **'The file arrived damaged. Download it again.'**
  String get quickMatchDamaged;

  /// No description provided for @quickMatchFull.
  ///
  /// In en, this message translates to:
  /// **'This phone has too little space. Free {mb} MB, then continue.'**
  String quickMatchFull(int mb);

  /// No description provided for @cancelDownload.
  ///
  /// In en, this message translates to:
  /// **'Cancel download'**
  String get cancelDownload;

  /// No description provided for @restoreKeepsSettings.
  ///
  /// In en, this message translates to:
  /// **'Your settings'**
  String get restoreKeepsSettings;

  /// No description provided for @goalNotSaved.
  ///
  /// In en, this message translates to:
  /// **'Goal not saved'**
  String get goalNotSaved;

  /// No description provided for @goalSavedWeight.
  ///
  /// In en, this message translates to:
  /// **'Your goal is {kcal} kcal a day. Weight saved: {weight}.'**
  String goalSavedWeight(String kcal, String weight);

  /// No description provided for @todayWord.
  ///
  /// In en, this message translates to:
  /// **'today'**
  String get todayWord;

  /// No description provided for @barsOnly.
  ///
  /// In en, this message translates to:
  /// **'Only {day} is logged'**
  String barsOnly(String day);

  /// No description provided for @barsOneFull.
  ///
  /// In en, this message translates to:
  /// **'{day} is the only full day'**
  String barsOneFull(String day);

  /// No description provided for @barsEnds.
  ///
  /// In en, this message translates to:
  /// **'Highest {high}, lowest {low}'**
  String barsEnds(String high, String low);

  /// No description provided for @barsSame.
  ///
  /// In en, this message translates to:
  /// **'The same on each full day'**
  String get barsSame;

  /// No description provided for @barsMeals.
  ///
  /// In en, this message translates to:
  /// **'{low} to {high} meals a day'**
  String barsMeals(int low, int high);

  /// No description provided for @barsMealsSame.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 meal} other{{count} meals}} a day'**
  String barsMealsSame(int count);

  /// No description provided for @weightAboveZero.
  ///
  /// In en, this message translates to:
  /// **'Enter a weight above 0 g.'**
  String get weightAboveZero;

  /// No description provided for @foodNotSaved.
  ///
  /// In en, this message translates to:
  /// **'Food not saved'**
  String get foodNotSaved;

  /// No description provided for @searching.
  ///
  /// In en, this message translates to:
  /// **'Searching'**
  String get searching;

  /// No description provided for @foodsFound.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 food} other{{count} foods}} for “{query}”'**
  String foodsFound(int count, String query);

  /// No description provided for @saveMealOpen.
  ///
  /// In en, this message translates to:
  /// **'Save meal, {count} to check'**
  String saveMealOpen(int count);

  /// No description provided for @deleteMeal.
  ///
  /// In en, this message translates to:
  /// **'Delete meal'**
  String get deleteMeal;

  /// No description provided for @savedMealEmpty.
  ///
  /// In en, this message translates to:
  /// **'This meal is empty. Add a food or delete it.'**
  String get savedMealEmpty;

  /// No description provided for @whichMeal.
  ///
  /// In en, this message translates to:
  /// **'Which meal is this?'**
  String get whichMeal;

  /// No description provided for @micFailedTitle.
  ///
  /// In en, this message translates to:
  /// **'The microphone did not start'**
  String get micFailedTitle;

  /// No description provided for @micStarting.
  ///
  /// In en, this message translates to:
  /// **'One moment'**
  String get micStarting;

  /// No description provided for @micStartingNote.
  ///
  /// In en, this message translates to:
  /// **'Starting the microphone'**
  String get micStartingNote;

  /// No description provided for @recordingLost.
  ///
  /// In en, this message translates to:
  /// **'The recording could not be used. Try again, or type your meal.'**
  String get recordingLost;

  /// No description provided for @speakMore.
  ///
  /// In en, this message translates to:
  /// **'Add by speaking'**
  String get speakMore;

  /// No description provided for @openPhoneSettings.
  ///
  /// In en, this message translates to:
  /// **'Open phone settings'**
  String get openPhoneSettings;

  /// No description provided for @noCamera.
  ///
  /// In en, this message translates to:
  /// **'The camera is off'**
  String get noCamera;

  /// No description provided for @cameraDenied.
  ///
  /// In en, this message translates to:
  /// **'CaloLens may not use the camera. Allow it in your phone’s settings, or choose a photo from the gallery.'**
  String get cameraDenied;

  /// No description provided for @galleryClosed.
  ///
  /// In en, this message translates to:
  /// **'The gallery did not open'**
  String get galleryClosed;

  /// No description provided for @galleryFailed.
  ///
  /// In en, this message translates to:
  /// **'Try again, or take a photo.'**
  String get galleryFailed;

  /// No description provided for @photoStays.
  ///
  /// In en, this message translates to:
  /// **'Read on this phone. Nothing is sent.'**
  String get photoStays;

  /// No description provided for @appFailed.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong in the app. Try again.'**
  String get appFailed;

  /// No description provided for @photoAsk.
  ///
  /// In en, this message translates to:
  /// **'Ask {provider} instead'**
  String photoAsk(String provider);

  /// No description provided for @dayEmpty.
  ///
  /// In en, this message translates to:
  /// **'{day}, nothing logged'**
  String dayEmpty(String day);

  /// No description provided for @dayKcal.
  ///
  /// In en, this message translates to:
  /// **'{day}, {kcal} kcal'**
  String dayKcal(String day, String kcal);

  /// No description provided for @dayKcalOf.
  ///
  /// In en, this message translates to:
  /// **'{day}, {kcal} of {goal} kcal'**
  String dayKcalOf(String day, String kcal, String goal);

  /// No description provided for @whatDidYouEatYesterday.
  ///
  /// In en, this message translates to:
  /// **'What did you eat yesterday?'**
  String get whatDidYouEatYesterday;

  /// No description provided for @whatDidYouEatOn.
  ///
  /// In en, this message translates to:
  /// **'What did you eat on {day}?'**
  String whatDidYouEatOn(String day);

  /// No description provided for @foodChanged.
  ///
  /// In en, this message translates to:
  /// **'{food} changed'**
  String foodChanged(String food);

  /// No description provided for @triedTimes.
  ///
  /// In en, this message translates to:
  /// **'Tried {count} times.'**
  String triedTimes(int count);

  /// No description provided for @serverNeedsKey.
  ///
  /// In en, this message translates to:
  /// **'Your server asks for a key. Enter it here.'**
  String get serverNeedsKey;

  /// No description provided for @noServerHere.
  ///
  /// In en, this message translates to:
  /// **'There is no AI service at this address. It often ends in /v1.'**
  String get noServerHere;

  /// No description provided for @setupNotSaved.
  ///
  /// In en, this message translates to:
  /// **'{provider} works, but this phone could not save your setup. Try again.'**
  String setupNotSaved(String provider);

  /// No description provided for @aiNotOpened.
  ///
  /// In en, this message translates to:
  /// **'Your AI settings did not open.'**
  String get aiNotOpened;

  /// No description provided for @keyNotRemoved.
  ///
  /// In en, this message translates to:
  /// **'The key was not removed.'**
  String get keyNotRemoved;

  /// No description provided for @serverNotRemoved.
  ///
  /// In en, this message translates to:
  /// **'The server was not removed.'**
  String get serverNotRemoved;

  /// No description provided for @setupNotRestored.
  ///
  /// In en, this message translates to:
  /// **'Not restored. Set it up again.'**
  String get setupNotRestored;

  /// No description provided for @backupSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'The backup was not saved. Try again, or choose another place.'**
  String get backupSaveFailed;

  /// No description provided for @backupReadFailed.
  ///
  /// In en, this message translates to:
  /// **'The file could not be read. Choose it again.'**
  String get backupReadFailed;

  /// No description provided for @backupRestoreFailed.
  ///
  /// In en, this message translates to:
  /// **'The backup was not restored. Nothing was changed. Try again.'**
  String get backupRestoreFailed;

  /// No description provided for @backupSaved.
  ///
  /// In en, this message translates to:
  /// **'Backup saved'**
  String get backupSaved;

  /// No description provided for @backupNotSaved.
  ///
  /// In en, this message translates to:
  /// **'Backup not saved'**
  String get backupNotSaved;

  /// No description provided for @backupRestored.
  ///
  /// In en, this message translates to:
  /// **'Backup restored'**
  String get backupRestored;

  /// No description provided for @backupNotRestored.
  ///
  /// In en, this message translates to:
  /// **'Backup not restored'**
  String get backupNotRestored;

  /// No description provided for @openAgain.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get openAgain;

  /// No description provided for @shortcutsFailed.
  ///
  /// In en, this message translates to:
  /// **'Your favourites and recent foods did not load.'**
  String get shortcutsFailed;

  /// No description provided for @foodsNotAdded.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 food not added} other{{count} foods not added}}'**
  String foodsNotAdded(int count);

  /// No description provided for @checkEstimate.
  ///
  /// In en, this message translates to:
  /// **'Check the estimate'**
  String get checkEstimate;

  /// No description provided for @withProtein.
  ///
  /// In en, this message translates to:
  /// **'With {protein} g protein'**
  String withProtein(String protein);

  /// No description provided for @mealChanged.
  ///
  /// In en, this message translates to:
  /// **'Meal changed'**
  String get mealChanged;

  /// No description provided for @micLeftTitle.
  ///
  /// In en, this message translates to:
  /// **'The recording stopped'**
  String get micLeftTitle;

  /// No description provided for @micLeft.
  ///
  /// In en, this message translates to:
  /// **'It ends when you leave the app or the screen goes dark. Nothing was sent.'**
  String get micLeft;

  /// No description provided for @setupLeft.
  ///
  /// In en, this message translates to:
  /// **'Setup not saved'**
  String get setupLeft;

  /// No description provided for @photosTitle.
  ///
  /// In en, this message translates to:
  /// **'Meal photos'**
  String get photosTitle;

  /// No description provided for @photosNote.
  ///
  /// In en, this message translates to:
  /// **'All the meals you took a photo of'**
  String get photosNote;

  /// No description provided for @photosEmpty.
  ///
  /// In en, this message translates to:
  /// **'No photos yet'**
  String get photosEmpty;

  /// No description provided for @photosEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Log a meal with a photo, and you can look back at it here.'**
  String get photosEmptyBody;

  /// No description provided for @photosOff.
  ///
  /// In en, this message translates to:
  /// **'Photos are not kept'**
  String get photosOff;

  /// No description provided for @photosOffBody.
  ///
  /// In en, this message translates to:
  /// **'Switch it on, and the photo of each meal you log stays on this phone.'**
  String get photosOffBody;

  /// No description provided for @photosFailed.
  ///
  /// In en, this message translates to:
  /// **'Your photos could not be read.'**
  String get photosFailed;

  /// No description provided for @photosWhere.
  ///
  /// In en, this message translates to:
  /// **'Your photos are only on this phone. A backup can take them along.'**
  String get photosWhere;

  /// No description provided for @photosDeleteAll.
  ///
  /// In en, this message translates to:
  /// **'Delete all photos'**
  String get photosDeleteAll;

  /// No description provided for @photosDeleteAllTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete all meal photos?'**
  String get photosDeleteAllTitle;

  /// No description provided for @photosDeleteAllBody.
  ///
  /// In en, this message translates to:
  /// **'Your meals and their calories stay. The photos cannot be brought back.'**
  String get photosDeleteAllBody;

  /// No description provided for @photosDeleted.
  ///
  /// In en, this message translates to:
  /// **'All photos deleted'**
  String get photosDeleted;

  /// No description provided for @photosNotDeleted.
  ///
  /// In en, this message translates to:
  /// **'The photos were not deleted. Try again.'**
  String get photosNotDeleted;

  /// No description provided for @photoDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete photo'**
  String get photoDelete;

  /// No description provided for @photoDeleted.
  ///
  /// In en, this message translates to:
  /// **'Photo deleted'**
  String get photoDeleted;

  /// No description provided for @photoNotDeleted.
  ///
  /// In en, this message translates to:
  /// **'The photo was not deleted. Try again.'**
  String get photoNotDeleted;

  /// No description provided for @photoKept.
  ///
  /// In en, this message translates to:
  /// **'Photo saved'**
  String get photoKept;

  /// No description provided for @photoKeptNote.
  ///
  /// In en, this message translates to:
  /// **'See all your meal photos'**
  String get photoKeptNote;

  /// No description provided for @photoOpen.
  ///
  /// In en, this message translates to:
  /// **'Your meal photo, open it'**
  String get photoOpen;

  /// No description provided for @photoOf.
  ///
  /// In en, this message translates to:
  /// **'Photo {n} of {count}'**
  String photoOf(int n, int count);

  /// No description provided for @engineTitle.
  ///
  /// In en, this message translates to:
  /// **'Engine'**
  String get engineTitle;

  /// No description provided for @engineQuestion.
  ///
  /// In en, this message translates to:
  /// **'Who does what?'**
  String get engineQuestion;

  /// No description provided for @engineIntro.
  ///
  /// In en, this message translates to:
  /// **'CaloLens has no server and no AI of its own. It works on your account with the providers you pick, and every job can go to a different one.'**
  String get engineIntro;

  /// No description provided for @readAgain.
  ///
  /// In en, this message translates to:
  /// **'Read and agree'**
  String get readAgain;

  /// No description provided for @setupTitle.
  ///
  /// In en, this message translates to:
  /// **'Suggested for your keys'**
  String get setupTitle;

  /// No description provided for @setupBest.
  ///
  /// In en, this message translates to:
  /// **'Best results'**
  String get setupBest;

  /// No description provided for @setupLow.
  ///
  /// In en, this message translates to:
  /// **'Lowest price'**
  String get setupLow;

  /// No description provided for @setupOne.
  ///
  /// In en, this message translates to:
  /// **'One company only'**
  String get setupOne;

  /// No description provided for @setupOneNote.
  ///
  /// In en, this message translates to:
  /// **'Everything goes to the one you choose'**
  String get setupOneNote;

  /// No description provided for @setupOnly.
  ///
  /// In en, this message translates to:
  /// **'Only {provider}'**
  String setupOnly(String provider);

  /// No description provided for @setupOwn.
  ///
  /// In en, this message translates to:
  /// **'Your own mix'**
  String get setupOwn;

  /// No description provided for @setupAll.
  ///
  /// In en, this message translates to:
  /// **'{provider}: everything.'**
  String setupAll(String provider);

  /// No description provided for @setupAllBut.
  ///
  /// In en, this message translates to:
  /// **'{provider}: everything except {jobs}.'**
  String setupAllBut(String provider, String jobs);

  /// No description provided for @setupPart.
  ///
  /// In en, this message translates to:
  /// **'{provider}: {jobs}.'**
  String setupPart(String provider, String jobs);

  /// No description provided for @setupRest.
  ///
  /// In en, this message translates to:
  /// **'{provider}: the rest.'**
  String setupRest(String provider);

  /// No description provided for @andJoin.
  ///
  /// In en, this message translates to:
  /// **'{first} and {last}'**
  String andJoin(String first, String last);

  /// No description provided for @jobsTitle.
  ///
  /// In en, this message translates to:
  /// **'Every job'**
  String get jobsTitle;

  /// No description provided for @jobsUnderstand.
  ///
  /// In en, this message translates to:
  /// **'Understand the meal'**
  String get jobsUnderstand;

  /// No description provided for @jobsDecide.
  ///
  /// In en, this message translates to:
  /// **'Choose the right food and amount'**
  String get jobsDecide;

  /// No description provided for @jobsTell.
  ///
  /// In en, this message translates to:
  /// **'Tell you about it'**
  String get jobsTell;

  /// No description provided for @modelBy.
  ///
  /// In en, this message translates to:
  /// **'{model}, {provider}'**
  String modelBy(String model, String provider);

  /// No description provided for @keysTitle.
  ///
  /// In en, this message translates to:
  /// **'Your keys'**
  String get keysTitle;

  /// No description provided for @keyReady.
  ///
  /// In en, this message translates to:
  /// **'Key saved'**
  String get keyReady;

  /// No description provided for @googleNote.
  ///
  /// In en, this message translates to:
  /// **'Photos, speech and reading aloud'**
  String get googleNote;

  /// No description provided for @googleData.
  ///
  /// In en, this message translates to:
  /// **'Google’s terms say this service is for professional or business use, not for consumers, and for adults only. With a free key, Google may use your photos and words to improve its products, and people may read them. With billing switched on it does not. In the EEA, Switzerland and the UK you need billing. Read the terms before you agree.'**
  String get googleData;

  /// No description provided for @readTerms.
  ///
  /// In en, this message translates to:
  /// **'Read the terms'**
  String get readTerms;

  /// No description provided for @whichKey.
  ///
  /// In en, this message translates to:
  /// **'Which key should I get?'**
  String get whichKey;

  /// No description provided for @whichKeySarvam.
  ///
  /// In en, this message translates to:
  /// **'One key: Sarvam AI does every job and is made for Indian languages. It is the only provider we have tried with real meals.'**
  String get whichKeySarvam;

  /// No description provided for @whichKeyGoogle.
  ///
  /// In en, this message translates to:
  /// **'One key: Google does every job too and has a free tier. With a free key, Google may use what you send and people may read it.'**
  String get whichKeyGoogle;

  /// No description provided for @whichKeyTwo.
  ///
  /// In en, this message translates to:
  /// **'Two keys: Sarvam AI and Google. Google looks at the photos, Sarvam AI does the rest.'**
  String get whichKeyTwo;

  /// No description provided for @whichKeyOthers.
  ///
  /// In en, this message translates to:
  /// **'OpenAI has no reading aloud here, and Anthropic has no speech at all. Both work best beside Sarvam AI or Google.'**
  String get whichKeyOthers;

  /// No description provided for @whichKeyHonest.
  ///
  /// In en, this message translates to:
  /// **'This advice comes from what the providers say about their models and from our own checks of Sarvam AI. We have not compared photos between providers.'**
  String get whichKeyHonest;

  /// No description provided for @howTitle.
  ///
  /// In en, this message translates to:
  /// **'How CaloLens works'**
  String get howTitle;

  /// No description provided for @howNote.
  ///
  /// In en, this message translates to:
  /// **'From a photo to a number, step by step'**
  String get howNote;

  /// No description provided for @jobPhotoAbout.
  ///
  /// In en, this message translates to:
  /// **'Looks at your photo and names every food and its amount.'**
  String get jobPhotoAbout;

  /// No description provided for @jobTextAbout.
  ///
  /// In en, this message translates to:
  /// **'Reads what you typed or said and names the foods. It also estimates a food that is not in the food table.'**
  String get jobTextAbout;

  /// No description provided for @jobPhotoDecisionAbout.
  ///
  /// In en, this message translates to:
  /// **'Looks at the photo again and answers short questions. Which food of the table is it? How much? How much oil? When it is not sure, the app asks you.'**
  String get jobPhotoDecisionAbout;

  /// No description provided for @jobTextDecisionAbout.
  ///
  /// In en, this message translates to:
  /// **'Reads your words again and answers short questions. Which food of the table is it? How much oil? When it is not sure, the app asks you.'**
  String get jobTextDecisionAbout;

  /// No description provided for @jobSummaryAbout.
  ///
  /// In en, this message translates to:
  /// **'Writes a few sentences about a saved meal, only from numbers you confirmed.'**
  String get jobSummaryAbout;

  /// No description provided for @jobSpeechAbout.
  ///
  /// In en, this message translates to:
  /// **'Writes down what you say.'**
  String get jobSpeechAbout;

  /// No description provided for @jobVoiceAbout.
  ///
  /// In en, this message translates to:
  /// **'Reads the summary to you.'**
  String get jobVoiceAbout;

  /// No description provided for @jobPhotoOff.
  ///
  /// In en, this message translates to:
  /// **'You pick the foods, or Quick match suggests them'**
  String get jobPhotoOff;

  /// No description provided for @jobTextOff.
  ///
  /// In en, this message translates to:
  /// **'Simple rules on this phone find the foods'**
  String get jobTextOff;

  /// No description provided for @jobDecisionOff.
  ///
  /// In en, this message translates to:
  /// **'Simple rules choose, and the app asks you more'**
  String get jobDecisionOff;

  /// No description provided for @jobSummaryOff.
  ///
  /// In en, this message translates to:
  /// **'The app writes one plain line'**
  String get jobSummaryOff;

  /// No description provided for @jobSpeechOff.
  ///
  /// In en, this message translates to:
  /// **'You type instead'**
  String get jobSpeechOff;

  /// No description provided for @jobVoiceOff.
  ///
  /// In en, this message translates to:
  /// **'No reading aloud'**
  String get jobVoiceOff;

  /// No description provided for @jobIsOff.
  ///
  /// In en, this message translates to:
  /// **'{job}: off'**
  String jobIsOff(String job);

  /// No description provided for @jobNowBy.
  ///
  /// In en, this message translates to:
  /// **'{job}: {model}'**
  String jobNowBy(String job, String model);

  /// No description provided for @withoutAi.
  ///
  /// In en, this message translates to:
  /// **'Without AI'**
  String get withoutAi;

  /// No description provided for @moreProviders.
  ///
  /// In en, this message translates to:
  /// **'More providers'**
  String get moreProviders;

  /// No description provided for @addKey.
  ///
  /// In en, this message translates to:
  /// **'Add your key'**
  String get addKey;

  /// No description provided for @addServer.
  ///
  /// In en, this message translates to:
  /// **'Add its address'**
  String get addServer;

  /// No description provided for @suggested.
  ///
  /// In en, this message translates to:
  /// **'Suggested'**
  String get suggested;

  /// No description provided for @freeTier.
  ///
  /// In en, this message translates to:
  /// **'Free tier'**
  String get freeTier;

  /// No description provided for @traitStrongest.
  ///
  /// In en, this message translates to:
  /// **'The most able, slower and dearer'**
  String get traitStrongest;

  /// No description provided for @traitBalanced.
  ///
  /// In en, this message translates to:
  /// **'A good balance'**
  String get traitBalanced;

  /// No description provided for @traitFast.
  ///
  /// In en, this message translates to:
  /// **'Fast, at a low price'**
  String get traitFast;

  /// No description provided for @traitDecides.
  ///
  /// In en, this message translates to:
  /// **'Made for choices, says how sure it is'**
  String get traitDecides;

  /// No description provided for @traitIndian.
  ///
  /// In en, this message translates to:
  /// **'Made for Indian languages'**
  String get traitIndian;

  /// No description provided for @priceTokens.
  ///
  /// In en, this message translates to:
  /// **'{input} in, {output} out'**
  String priceTokens(String input, String output);

  /// No description provided for @priceTokensIn.
  ///
  /// In en, this message translates to:
  /// **'{input} in, answers free'**
  String priceTokensIn(String input);

  /// No description provided for @priceMinute.
  ///
  /// In en, this message translates to:
  /// **'{price} a minute'**
  String priceMinute(String price);

  /// No description provided for @priceCharacters.
  ///
  /// In en, this message translates to:
  /// **'{price} for 1,000 letters'**
  String priceCharacters(String price);

  /// No description provided for @priceNote.
  ///
  /// In en, this message translates to:
  /// **'List prices from December 2026, before tax. Your provider’s own page has the price of today.'**
  String get priceNote;

  /// No description provided for @openaiNoVoice.
  ///
  /// In en, this message translates to:
  /// **'OpenAI closes its models for reading aloud on 6 January 2027, so CaloLens does not offer them.'**
  String get openaiNoVoice;

  /// No description provided for @cannotDo.
  ///
  /// In en, this message translates to:
  /// **'{provider} has no model for this.'**
  String cannotDo(String provider);

  /// No description provided for @otherModelsOf.
  ///
  /// In en, this message translates to:
  /// **'More from {provider}'**
  String otherModelsOf(String provider);

  /// No description provided for @modelCount.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 model} other{{n} models}}'**
  String modelCount(int n);

  /// No description provided for @otherModelsNote.
  ///
  /// In en, this message translates to:
  /// **'On your provider’s list today. Nobody has tried these with CaloLens.'**
  String get otherModelsNote;

  /// No description provided for @loadingModels.
  ///
  /// In en, this message translates to:
  /// **'Looking up the models of today'**
  String get loadingModels;

  /// No description provided for @listNotLoaded.
  ///
  /// In en, this message translates to:
  /// **'Today’s list did not load. These are the models this version knows.'**
  String get listNotLoaded;

  /// No description provided for @serverNoList.
  ///
  /// In en, this message translates to:
  /// **'This server gave no list of its models.'**
  String get serverNoList;

  /// No description provided for @modelGone.
  ///
  /// In en, this message translates to:
  /// **'No longer on the provider’s list. Choose another one.'**
  String get modelGone;

  /// No description provided for @modelNameServer.
  ///
  /// In en, this message translates to:
  /// **'Exactly as your server calls it'**
  String get modelNameServer;

  /// No description provided for @useIt.
  ///
  /// In en, this message translates to:
  /// **'Use'**
  String get useIt;

  /// No description provided for @pickMainModel.
  ///
  /// In en, this message translates to:
  /// **'Which model?'**
  String get pickMainModel;

  /// No description provided for @speakNotSet.
  ///
  /// In en, this message translates to:
  /// **'Nobody turns speech into text yet. Choose who does it.'**
  String get speakNotSet;

  /// No description provided for @placePhone.
  ///
  /// In en, this message translates to:
  /// **'On this phone'**
  String get placePhone;

  /// No description provided for @placeProvider.
  ///
  /// In en, this message translates to:
  /// **'Sent to a provider'**
  String get placeProvider;

  /// No description provided for @placeYou.
  ///
  /// In en, this message translates to:
  /// **'You'**
  String get placeYou;

  /// No description provided for @mapTable.
  ///
  /// In en, this message translates to:
  /// **'Food table'**
  String get mapTable;

  /// No description provided for @mapMaths.
  ///
  /// In en, this message translates to:
  /// **'Maths'**
  String get mapMaths;

  /// No description provided for @mapDiary.
  ///
  /// In en, this message translates to:
  /// **'Diary'**
  String get mapDiary;

  /// No description provided for @mapPhoto.
  ///
  /// In en, this message translates to:
  /// **'Photo'**
  String get mapPhoto;

  /// No description provided for @mapVoice.
  ///
  /// In en, this message translates to:
  /// **'Voice'**
  String get mapVoice;

  /// No description provided for @mapWordsIn.
  ///
  /// In en, this message translates to:
  /// **'Words'**
  String get mapWordsIn;

  /// No description provided for @mapWords.
  ///
  /// In en, this message translates to:
  /// **'A drawing. You give a photo, your voice or words to the phone. The food table, the maths and the diary are on the phone. It asks {providers} for help and gets words back.'**
  String mapWords(String providers);

  /// No description provided for @mapWordsOffline.
  ///
  /// In en, this message translates to:
  /// **'A drawing. You give a photo, your voice or words to the phone. The food table, the maths and the diary are on the phone. Nothing leaves it.'**
  String get mapWordsOffline;

  /// No description provided for @mapNote.
  ///
  /// In en, this message translates to:
  /// **'Out go a photo, your voice or words. Back come names, choices and sentences. The phone works out the calories.'**
  String get mapNote;

  /// No description provided for @mapNoteOffline.
  ///
  /// In en, this message translates to:
  /// **'Nothing leaves the phone now. With a key, a provider would stand below it.'**
  String get mapNoteOffline;

  /// No description provided for @howHeadline.
  ///
  /// In en, this message translates to:
  /// **'AI names the food. The phone counts.'**
  String get howHeadline;

  /// No description provided for @howIntro.
  ///
  /// In en, this message translates to:
  /// **'AI is good at seeing what is on a plate and bad at knowing its calories. So CaloLens asks it for names and choices, and looks the numbers up in a food table.'**
  String get howIntro;

  /// No description provided for @howSteps.
  ///
  /// In en, this message translates to:
  /// **'One meal, step by step'**
  String get howSteps;

  /// No description provided for @jobIs.
  ///
  /// In en, this message translates to:
  /// **'{what}: {who}'**
  String jobIs(String what, String who);

  /// No description provided for @how1.
  ///
  /// In en, this message translates to:
  /// **'You show the meal'**
  String get how1;

  /// No description provided for @how1Note.
  ///
  /// In en, this message translates to:
  /// **'With a photo, your voice or a few words.'**
  String get how1Note;

  /// No description provided for @how1Photo.
  ///
  /// In en, this message translates to:
  /// **'The phone makes the photo smaller and takes out the place where it was taken.'**
  String get how1Photo;

  /// No description provided for @how1Voice.
  ///
  /// In en, this message translates to:
  /// **'A recording is at most 30 seconds long and is deleted from the phone right after it was sent.'**
  String get how1Voice;

  /// No description provided for @how1Other.
  ///
  /// In en, this message translates to:
  /// **'Search, a barcode and your recent foods need no AI at all.'**
  String get how1Other;

  /// No description provided for @how1Scan.
  ///
  /// In en, this message translates to:
  /// **'A nutrition table on a packet is read on the phone itself. You compare its numbers with the photo before you save.'**
  String get how1Scan;

  /// No description provided for @how2.
  ///
  /// In en, this message translates to:
  /// **'The foods get names'**
  String get how2;

  /// No description provided for @how2Note.
  ///
  /// In en, this message translates to:
  /// **'AI looks at the meal and says, for example, “dal tadka, 1 katori”.'**
  String get how2Note;

  /// No description provided for @how2More.
  ///
  /// In en, this message translates to:
  /// **'It gets the photo or the words, the meal of the day and the cuisines you chose. It answers with names, amounts and how the food was cooked.'**
  String get how2More;

  /// No description provided for @how3.
  ///
  /// In en, this message translates to:
  /// **'The phone looks them up'**
  String get how3;

  /// No description provided for @how3Note.
  ///
  /// In en, this message translates to:
  /// **'In a table of more than 13,000 foods that is part of the app.'**
  String get how3Note;

  /// No description provided for @how3More.
  ///
  /// In en, this message translates to:
  /// **'Most come from the food data of the US Department of Agriculture. The Indian dishes are our own recipes, worked out from the same data and not yet checked by weighing.'**
  String get how3More;

  /// No description provided for @how3Names.
  ///
  /// In en, this message translates to:
  /// **'Dishes are found by their names in several Indian languages too, and without an internet connection.'**
  String get how3Names;

  /// No description provided for @how3Missing.
  ///
  /// In en, this message translates to:
  /// **'If a food is not in the table, you can ask AI to estimate it. Such a number is always marked as an AI estimate.'**
  String get how3Missing;

  /// No description provided for @how4.
  ///
  /// In en, this message translates to:
  /// **'The best match is picked'**
  String get how4;

  /// No description provided for @how4Note.
  ///
  /// In en, this message translates to:
  /// **'Is it dal tadka or dal makhani? One katori or two? AI chooses.'**
  String get how4Note;

  /// No description provided for @how4More.
  ///
  /// In en, this message translates to:
  /// **'It can only choose between foods of the table, amounts and four levels of oil. Together with each choice it says how sure it is.'**
  String get how4More;

  /// No description provided for @how4Judge.
  ///
  /// In en, this message translates to:
  /// **'Models made for choices give a real chance. Any other model only guesses how sure it is, so the app then asks you more often.'**
  String get how4Judge;

  /// No description provided for @how5.
  ///
  /// In en, this message translates to:
  /// **'You answer the rest'**
  String get how5;

  /// No description provided for @how5Note.
  ///
  /// In en, this message translates to:
  /// **'Whatever is not sure becomes a short question.'**
  String get how5Note;

  /// No description provided for @how5More.
  ///
  /// In en, this message translates to:
  /// **'You can change every food and every amount before you save. Nothing is saved until you do.'**
  String get how5More;

  /// No description provided for @how6.
  ///
  /// In en, this message translates to:
  /// **'The phone does the maths'**
  String get how6;

  /// No description provided for @how6Note.
  ///
  /// In en, this message translates to:
  /// **'The weight times what 100 g of the food has.'**
  String get how6Note;

  /// No description provided for @how6Hidden.
  ///
  /// In en, this message translates to:
  /// **'You have hidden numbers, so no example is shown here.'**
  String get how6Hidden;

  /// No description provided for @how6Sum.
  ///
  /// In en, this message translates to:
  /// **'{portion} of {food}, with {per100} kcal in 100 g, makes {kcal} kcal.'**
  String how6Sum(String portion, String food, String per100, String kcal);

  /// No description provided for @how6Oil.
  ///
  /// In en, this message translates to:
  /// **'Oil and ghee change the most and are the hardest to see. The same dal with:'**
  String get how6Oil;

  /// No description provided for @how7.
  ///
  /// In en, this message translates to:
  /// **'The diary keeps it'**
  String get how7;

  /// No description provided for @how7Note.
  ///
  /// In en, this message translates to:
  /// **'Encrypted, and only on this phone.'**
  String get how7Note;

  /// No description provided for @how7More.
  ///
  /// In en, this message translates to:
  /// **'There is no account and no copy anywhere else. A backup is a file that you make.'**
  String get how7More;

  /// No description provided for @how8.
  ///
  /// In en, this message translates to:
  /// **'You get a summary'**
  String get how8;

  /// No description provided for @how8Note.
  ///
  /// In en, this message translates to:
  /// **'A few sentences in your language, and a voice to read them.'**
  String get how8Note;

  /// No description provided for @how8More.
  ///
  /// In en, this message translates to:
  /// **'It gets only the numbers you confirmed. When its text has another number or another language, the app throws it away and writes a plain line itself.'**
  String get how8More;

  /// No description provided for @howLeaves.
  ///
  /// In en, this message translates to:
  /// **'What leaves the phone'**
  String get howLeaves;

  /// No description provided for @leavesPhoto.
  ///
  /// In en, this message translates to:
  /// **'A meal photo'**
  String get leavesPhoto;

  /// No description provided for @leavesVoice.
  ///
  /// In en, this message translates to:
  /// **'Your voice'**
  String get leavesVoice;

  /// No description provided for @leavesWords.
  ///
  /// In en, this message translates to:
  /// **'Your words'**
  String get leavesWords;

  /// No description provided for @leavesNumbers.
  ///
  /// In en, this message translates to:
  /// **'A meal’s numbers and your goal, for the summary'**
  String get leavesNumbers;

  /// No description provided for @leavesNobody.
  ///
  /// In en, this message translates to:
  /// **'stays here'**
  String get leavesNobody;

  /// No description provided for @howLimits.
  ///
  /// In en, this message translates to:
  /// **'What it cannot do'**
  String get howLimits;

  /// No description provided for @howLimit1.
  ///
  /// In en, this message translates to:
  /// **'A photo does not show oil, sugar or what lies underneath. That is why the app asks.'**
  String get howLimit1;

  /// No description provided for @howLimit2.
  ///
  /// In en, this message translates to:
  /// **'A home dish is never exactly the one in the table. Weigh a food once and save it as your own to be closer.'**
  String get howLimit2;

  /// No description provided for @howLimit3.
  ///
  /// In en, this message translates to:
  /// **'AI can name a food wrong and sound sure. Look at the names before you save.'**
  String get howLimit3;

  /// No description provided for @sureWords.
  ///
  /// In en, this message translates to:
  /// **'Up to {share} percent sure, the app asks you. Above that it chooses by itself, and you can still change it.'**
  String sureWords(int share);

  /// No description provided for @sureBelow.
  ///
  /// In en, this message translates to:
  /// **'Less than {share}% sure: you are asked'**
  String sureBelow(int share);

  /// No description provided for @sureAbove.
  ///
  /// In en, this message translates to:
  /// **'{share}% or more: chosen for you'**
  String sureAbove(int share);

  /// No description provided for @priceNoteTokens.
  ///
  /// In en, this message translates to:
  /// **'“In” and “out” are for a million tokens, which are pieces of words or of a photo.'**
  String get priceNoteTokens;

  /// No description provided for @appLanguage.
  ///
  /// In en, this message translates to:
  /// **'App language'**
  String get appLanguage;

  /// No description provided for @languageAuto.
  ///
  /// In en, this message translates to:
  /// **'Same as the phone'**
  String get languageAuto;

  /// No description provided for @languageBeta.
  ///
  /// In en, this message translates to:
  /// **'Beta'**
  String get languageBeta;

  /// No description provided for @languageChanges.
  ///
  /// In en, this message translates to:
  /// **'Your choice changes the app’s text, the names of our Indian dishes and the meal summary. Other foods stay in English.'**
  String get languageChanges;

  /// No description provided for @languageSummaryStays.
  ///
  /// In en, this message translates to:
  /// **'Summaries stay in {language}. They are not available in this language yet.'**
  String languageSummaryStays(String language);

  /// No description provided for @languageByAi.
  ///
  /// In en, this message translates to:
  /// **'AI wrote these translations, and no native speaker has checked them yet. Those marked Beta probably have more mistakes.'**
  String get languageByAi;

  /// No description provided for @languageReport.
  ///
  /// In en, this message translates to:
  /// **'Report a mistake'**
  String get languageReport;

  /// The dishes of our recipes by their ID. Empty for every other food.
  ///
  /// In en, this message translates to:
  /// **'{id, select, roti{Roti (chapati)} ghee_roti{Roti with ghee} paratha{Plain paratha} aloo_paratha{Aloo paratha} naan{Naan} poori{Poori} jeera_rice{Jeera rice} veg_pulao{Vegetable pulao} chicken_biryani{Chicken biryani} veg_biryani{Vegetable biryani} khichdi{Moong dal khichdi} dal_tadka{Dal tadka} dal_makhani{Dal makhani} rajma{Rajma masala} chole{Chole (chana masala)} kadhi{Kadhi} palak_paneer{Palak paneer} paneer_butter_masala{Paneer butter masala} matar_paneer{Matar paneer} aloo_gobi{Aloo gobi} aloo_sabzi{Aloo sabzi} bhindi_masala{Bhindi masala} baingan_bharta{Baingan bharta} chicken_curry{Chicken curry} butter_chicken{Butter chicken} tandoori_chicken{Tandoori chicken} mutton_curry{Mutton curry} raita{Cucumber raita} chicken_65{Chicken 65} poha{Poha} samosa{Samosa} pakora{Onion pakora} parippu_vada{Parippu vada} dhokla{Dhokla} besan_chilla{Besan chilla} pav_bhaji{Pav bhaji (bhaji only)} masala_omelette{Masala omelette} gulab_jamun{Gulab jamun} kheer{Rice kheer} gajar_halwa{Gajar halwa} sooji_halwa{Sooji halwa} besan_ladoo{Besan ladoo} masala_chai_sugar{Milk tea with sugar} masala_chai_plain{Milk tea without sugar} sweet_lassi{Sweet lassi} buttermilk{Salted buttermilk (chaas)} idli{Idli} dosa{Plain dosa} masala_dosa{Masala dosa} uttapam{Onion uttapam} medu_vada{Medu vada} upma{Rava upma} ven_pongal{Ven pongal} sambar{Sambar} rasam{Rasam} coconut_chutney{Coconut chutney} lemon_rice{Lemon rice} curd_rice{Curd rice} puttu{Puttu} kadala_curry{Kadala curry} appam{Appam} idiyappam{Idiyappam} vegetable_stew{Kerala vegetable stew} avial{Avial} cabbage_thoran{Cabbage thoran} beans_thoran{Green bean thoran} kerala_parotta{Kerala parotta} kerala_fish_curry{Kerala fish curry} fish_fry{Fish fry} beef_ularthiyathu{Kerala beef fry} egg_curry{Egg curry} pazham_pori{Pazham pori} banana_chips{Kerala banana chips} semiya_payasam{Semiya payasam} filter_coffee_sugar{Filter coffee with sugar} filter_coffee_plain{Filter coffee without sugar} other{}}'**
  String dishName(String id);

  /// No description provided for @changeAmount.
  ///
  /// In en, this message translates to:
  /// **'change the amount'**
  String get changeAmount;

  /// No description provided for @activityWalks.
  ///
  /// In en, this message translates to:
  /// **'Some walking or light sport'**
  String get activityWalks;

  /// No description provided for @activityFeet.
  ///
  /// In en, this message translates to:
  /// **'On my feet a lot, or sport most days'**
  String get activityFeet;

  /// No description provided for @activityJob.
  ///
  /// In en, this message translates to:
  /// **'A physical job or hard sport'**
  String get activityJob;

  /// No description provided for @activityHardest.
  ///
  /// In en, this message translates to:
  /// **'A physical job and hard sport'**
  String get activityHardest;

  /// No description provided for @activityNote.
  ///
  /// In en, this message translates to:
  /// **'Without weight training. That comes next.'**
  String get activityNote;

  /// No description provided for @weightTraining.
  ///
  /// In en, this message translates to:
  /// **'Weight training'**
  String get weightTraining;

  /// No description provided for @trainingAge.
  ///
  /// In en, this message translates to:
  /// **'How long I have trained'**
  String get trainingAge;

  /// No description provided for @trainingUnder2.
  ///
  /// In en, this message translates to:
  /// **'Under 2 years'**
  String get trainingUnder2;

  /// No description provided for @training2to5.
  ///
  /// In en, this message translates to:
  /// **'2 to 5 years'**
  String get training2to5;

  /// No description provided for @trainingOver5.
  ///
  /// In en, this message translates to:
  /// **'Over 5 years'**
  String get trainingOver5;

  /// No description provided for @aimLoseFat.
  ///
  /// In en, this message translates to:
  /// **'Lose fat'**
  String get aimLoseFat;

  /// No description provided for @aimBoth.
  ///
  /// In en, this message translates to:
  /// **'Both'**
  String get aimBoth;

  /// No description provided for @aimMuscle.
  ///
  /// In en, this message translates to:
  /// **'Build muscle'**
  String get aimMuscle;

  /// No description provided for @aimBothNote.
  ///
  /// In en, this message translates to:
  /// **'The same weight, with less fat and more muscle. This works best for beginners and for people with more body fat.'**
  String get aimBothNote;

  /// No description provided for @paceGentle.
  ///
  /// In en, this message translates to:
  /// **'Gentle'**
  String get paceGentle;

  /// No description provided for @paceSteady.
  ///
  /// In en, this message translates to:
  /// **'Steady'**
  String get paceSteady;

  /// No description provided for @paceFast.
  ///
  /// In en, this message translates to:
  /// **'Fast'**
  String get paceFast;

  /// No description provided for @loseAbout.
  ///
  /// In en, this message translates to:
  /// **'About {weight} less a week, with {percent}% less energy than you probably use.'**
  String loseAbout(String weight, String percent);

  /// No description provided for @gainAbout.
  ///
  /// In en, this message translates to:
  /// **'About {weight} more a week, with {percent}% more energy than you probably use.'**
  String gainAbout(String weight, String percent);

  /// No description provided for @gainFastNote.
  ///
  /// In en, this message translates to:
  /// **'A small study suggests that gaining faster adds mostly fat. Gentle is enough for many people.'**
  String get gainFastNote;

  /// No description provided for @bodyFat.
  ///
  /// In en, this message translates to:
  /// **'Body fat'**
  String get bodyFat;

  /// No description provided for @bodyFatEstimated.
  ///
  /// In en, this message translates to:
  /// **'About {percent}%, estimated'**
  String bodyFatEstimated(String percent);

  /// No description provided for @bodyFatTape.
  ///
  /// In en, this message translates to:
  /// **'About {percent}%, by tape measure'**
  String bodyFatTape(String percent);

  /// No description provided for @bodyFatOwn.
  ///
  /// In en, this message translates to:
  /// **'{percent}%, your number'**
  String bodyFatOwn(String percent);

  /// No description provided for @bodyFatDrawn.
  ///
  /// In en, this message translates to:
  /// **'About {percent}%, from a drawing'**
  String bodyFatDrawn(String percent);

  /// No description provided for @fromEstimate.
  ///
  /// In en, this message translates to:
  /// **'Estimate'**
  String get fromEstimate;

  /// No description provided for @fromTape.
  ///
  /// In en, this message translates to:
  /// **'Tape measure'**
  String get fromTape;

  /// No description provided for @fromDrawing.
  ///
  /// In en, this message translates to:
  /// **'Drawing'**
  String get fromDrawing;

  /// No description provided for @bodyFatWhy.
  ///
  /// In en, this message translates to:
  /// **'The goal uses your weight without fat to work out protein.'**
  String get bodyFatWhy;

  /// No description provided for @bodyFatEstimateNote.
  ///
  /// In en, this message translates to:
  /// **'Worked out from your height, weight, age and sex. The formula was made with Europeans and often comes out too low for Indians. A tape measure is better.'**
  String get bodyFatEstimateNote;

  /// No description provided for @tapeHelp.
  ///
  /// In en, this message translates to:
  /// **'Neck: just below the voice box. Waist: at the navel for men, at the narrowest point for women. Hips: at the widest point. Keep the tape flat, but not tight.'**
  String get tapeHelp;

  /// No description provided for @tapeWrong.
  ///
  /// In en, this message translates to:
  /// **'These numbers do not fit together. Please measure once more.'**
  String get tapeWrong;

  /// No description provided for @bodyFatOwnNote.
  ///
  /// In en, this message translates to:
  /// **'From a scan or a scale. Scales at home can be several points off.'**
  String get bodyFatOwnNote;

  /// No description provided for @drawingNote.
  ///
  /// In en, this message translates to:
  /// **'Choose the one that looks most like you. This is only a rough guess.'**
  String get drawingNote;

  /// No description provided for @bodyDrawing.
  ///
  /// In en, this message translates to:
  /// **'Outline of a body with about {percent}% fat'**
  String bodyDrawing(String percent);

  /// No description provided for @useBodyFat.
  ///
  /// In en, this message translates to:
  /// **'Use {percent}%'**
  String useBodyFat(String percent);

  /// No description provided for @waist.
  ///
  /// In en, this message translates to:
  /// **'Waist'**
  String get waist;

  /// No description provided for @neck.
  ///
  /// In en, this message translates to:
  /// **'Neck'**
  String get neck;

  /// No description provided for @hips.
  ///
  /// In en, this message translates to:
  /// **'Hips'**
  String get hips;

  /// No description provided for @unitPercent.
  ///
  /// In en, this message translates to:
  /// **'percent'**
  String get unitPercent;

  /// No description provided for @editMacros.
  ///
  /// In en, this message translates to:
  /// **'Protein, carbs, fat'**
  String get editMacros;

  /// No description provided for @macroPart.
  ///
  /// In en, this message translates to:
  /// **'{percent}% of the energy\n{grams} g per {unit}'**
  String macroPart(String percent, String grams, String unit);

  /// No description provided for @macroPartShort.
  ///
  /// In en, this message translates to:
  /// **'{percent}% of the energy'**
  String macroPartShort(String percent);

  /// No description provided for @energyStays.
  ///
  /// In en, this message translates to:
  /// **'The day stays at {kcal} kcal. When one amount changes, another gives way.'**
  String energyStays(String kcal);

  /// No description provided for @backToSuggested.
  ///
  /// In en, this message translates to:
  /// **'Back to suggested'**
  String get backToSuggested;

  /// No description provided for @noteProteinLow.
  ///
  /// In en, this message translates to:
  /// **'This is less protein than most adults need.'**
  String get noteProteinLow;

  /// No description provided for @noteProteinHigh.
  ///
  /// In en, this message translates to:
  /// **'For most people, more protein than this brings nothing extra.'**
  String get noteProteinHigh;

  /// No description provided for @noteFatLow.
  ///
  /// In en, this message translates to:
  /// **'With less than 20% of the energy from fat, the body can miss essential fats and vitamins.'**
  String get noteFatLow;

  /// No description provided for @noteFatHigh.
  ///
  /// In en, this message translates to:
  /// **'This much fat leaves less room for carbs, which training and daily life run on.'**
  String get noteFatHigh;

  /// No description provided for @goalTapMacro.
  ///
  /// In en, this message translates to:
  /// **'Tap an amount to change it.'**
  String get goalTapMacro;

  /// No description provided for @goalLifterProtein.
  ///
  /// In en, this message translates to:
  /// **'More protein, because you train with weights. Tap an amount to change it.'**
  String get goalLifterProtein;

  /// No description provided for @goalOwnMacros.
  ///
  /// In en, this message translates to:
  /// **'You changed these amounts. Tap one to change it again.'**
  String get goalOwnMacros;

  /// No description provided for @goalAskDoctor.
  ///
  /// In en, this message translates to:
  /// **'With kidney disease or diabetes, ask a doctor before you eat more protein or change your carbs.'**
  String get goalAskDoctor;

  /// No description provided for @warnLean.
  ///
  /// In en, this message translates to:
  /// **'You already have little body fat. Losing more can cost you muscle and health.'**
  String get warnLean;

  /// No description provided for @moreCarbs.
  ///
  /// In en, this message translates to:
  /// **'More carbs on training days'**
  String get moreCarbs;

  /// No description provided for @moreCarbsNote.
  ///
  /// In en, this message translates to:
  /// **'{training} kcal on training days, {rest} kcal on the others'**
  String moreCarbsNote(String training, String rest);

  /// No description provided for @trainingDaysName.
  ///
  /// In en, this message translates to:
  /// **'Training days'**
  String get trainingDaysName;

  /// No description provided for @unitAWeek.
  ///
  /// In en, this message translates to:
  /// **'a week'**
  String get unitAWeek;

  /// No description provided for @workout.
  ///
  /// In en, this message translates to:
  /// **'Workout'**
  String get workout;

  /// No description provided for @workoutGoOn.
  ///
  /// In en, this message translates to:
  /// **'Go on: {name}'**
  String workoutGoOn(String name);

  /// No description provided for @workoutToday.
  ///
  /// In en, this message translates to:
  /// **'Today: {name}'**
  String workoutToday(String name);

  /// No description provided for @setsCount.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 set} other{{n} sets}}'**
  String setsCount(int n);

  /// No description provided for @minutesShort.
  ///
  /// In en, this message translates to:
  /// **'{n} min'**
  String minutesShort(String n);

  /// No description provided for @workoutRunning.
  ///
  /// In en, this message translates to:
  /// **'In progress'**
  String get workoutRunning;

  /// No description provided for @startWorkout.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get startWorkout;

  /// No description provided for @continueWorkout.
  ///
  /// In en, this message translates to:
  /// **'Go on'**
  String get continueWorkout;

  /// No description provided for @finishWorkout.
  ///
  /// In en, this message translates to:
  /// **'Finish workout'**
  String get finishWorkout;

  /// No description provided for @repeatLast.
  ///
  /// In en, this message translates to:
  /// **'Repeat the last one'**
  String get repeatLast;

  /// No description provided for @emptyWorkout.
  ///
  /// In en, this message translates to:
  /// **'Empty workout'**
  String get emptyWorkout;

  /// No description provided for @emptyWorkoutNote.
  ///
  /// In en, this message translates to:
  /// **'Choose exercises as you go'**
  String get emptyWorkoutNote;

  /// No description provided for @nextWorkout.
  ///
  /// In en, this message translates to:
  /// **'Next in your plan'**
  String get nextWorkout;

  /// No description provided for @otherWorkouts.
  ///
  /// In en, this message translates to:
  /// **'Or another one'**
  String get otherWorkouts;

  /// No description provided for @plans.
  ///
  /// In en, this message translates to:
  /// **'Plans'**
  String get plans;

  /// No description provided for @plansNote.
  ///
  /// In en, this message translates to:
  /// **'Tap a plan to follow it. You can change each one.'**
  String get plansNote;

  /// No description provided for @planFullBody.
  ///
  /// In en, this message translates to:
  /// **'Full body'**
  String get planFullBody;

  /// No description provided for @planFullBodyNote.
  ///
  /// In en, this message translates to:
  /// **'3 days a week, in a gym. A good start for beginners.'**
  String get planFullBodyNote;

  /// No description provided for @planUpperLower.
  ///
  /// In en, this message translates to:
  /// **'Upper and lower body'**
  String get planUpperLower;

  /// No description provided for @planUpperLowerNote.
  ///
  /// In en, this message translates to:
  /// **'4 days a week, in a gym. For people who have trained for some months.'**
  String get planUpperLowerNote;

  /// No description provided for @planPushPull.
  ///
  /// In en, this message translates to:
  /// **'Push, pull, legs'**
  String get planPushPull;

  /// No description provided for @planPushPullNote.
  ///
  /// In en, this message translates to:
  /// **'6 days a week, in a gym. For people with experience and time.'**
  String get planPushPullNote;

  /// No description provided for @planHome.
  ///
  /// In en, this message translates to:
  /// **'At home'**
  String get planHome;

  /// No description provided for @planHomeNote.
  ///
  /// In en, this message translates to:
  /// **'3 days a week, with your own body, a backpack and a chair.'**
  String get planHomeNote;

  /// No description provided for @ownPlan.
  ///
  /// In en, this message translates to:
  /// **'My own plan'**
  String get ownPlan;

  /// No description provided for @ownPlanNote.
  ///
  /// In en, this message translates to:
  /// **'Choose every exercise yourself'**
  String get ownPlanNote;

  /// No description provided for @sessionUpper.
  ///
  /// In en, this message translates to:
  /// **'Upper body'**
  String get sessionUpper;

  /// No description provided for @sessionLower.
  ///
  /// In en, this message translates to:
  /// **'Lower body'**
  String get sessionLower;

  /// No description provided for @sessionPush.
  ///
  /// In en, this message translates to:
  /// **'Push'**
  String get sessionPush;

  /// No description provided for @sessionPull.
  ///
  /// In en, this message translates to:
  /// **'Pull'**
  String get sessionPull;

  /// No description provided for @sessionLegs.
  ///
  /// In en, this message translates to:
  /// **'Legs'**
  String get sessionLegs;

  /// No description provided for @planFollowed.
  ///
  /// In en, this message translates to:
  /// **'You now follow: {name}'**
  String planFollowed(String name);

  /// No description provided for @planStopped.
  ///
  /// In en, this message translates to:
  /// **'You follow no plan now'**
  String get planStopped;

  /// No description provided for @planDeleted.
  ///
  /// In en, this message translates to:
  /// **'Plan deleted'**
  String get planDeleted;

  /// No description provided for @deletePlan.
  ///
  /// In en, this message translates to:
  /// **'Delete plan'**
  String get deletePlan;

  /// No description provided for @copyPlan.
  ///
  /// In en, this message translates to:
  /// **'Copy plan'**
  String get copyPlan;

  /// No description provided for @copyName.
  ///
  /// In en, this message translates to:
  /// **'{name} (copy)'**
  String copyName(String name);

  /// No description provided for @editPlan.
  ///
  /// In en, this message translates to:
  /// **'Change {name}'**
  String editPlan(String name);

  /// No description provided for @planName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get planName;

  /// No description provided for @workoutName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get workoutName;

  /// No description provided for @addWorkout.
  ///
  /// In en, this message translates to:
  /// **'Add a workout'**
  String get addWorkout;

  /// No description provided for @removeWorkout.
  ///
  /// In en, this message translates to:
  /// **'Remove this workout'**
  String get removeWorkout;

  /// No description provided for @workoutRemoved.
  ///
  /// In en, this message translates to:
  /// **'Workout removed'**
  String get workoutRemoved;

  /// No description provided for @addExercise.
  ///
  /// In en, this message translates to:
  /// **'Add an exercise'**
  String get addExercise;

  /// No description provided for @exercises.
  ///
  /// In en, this message translates to:
  /// **'Exercises'**
  String get exercises;

  /// No description provided for @searchExercise.
  ///
  /// In en, this message translates to:
  /// **'Search exercises'**
  String get searchExercise;

  /// No description provided for @noEquipment.
  ///
  /// In en, this message translates to:
  /// **'No equipment'**
  String get noEquipment;

  /// No description provided for @ownExercise.
  ///
  /// In en, this message translates to:
  /// **'Add “{name}”'**
  String ownExercise(String name);

  /// No description provided for @ownExerciseNote.
  ///
  /// In en, this message translates to:
  /// **'As your own exercise'**
  String get ownExerciseNote;

  /// No description provided for @ownExerciseMuscle.
  ///
  /// In en, this message translates to:
  /// **'Which muscle is it for?'**
  String get ownExerciseMuscle;

  /// No description provided for @ownExerciseKind.
  ///
  /// In en, this message translates to:
  /// **'What do you write down?'**
  String get ownExerciseKind;

  /// No description provided for @kindLoad.
  ///
  /// In en, this message translates to:
  /// **'Weight'**
  String get kindLoad;

  /// No description provided for @kindBody.
  ///
  /// In en, this message translates to:
  /// **'Reps'**
  String get kindBody;

  /// No description provided for @kindHold.
  ///
  /// In en, this message translates to:
  /// **'Seconds'**
  String get kindHold;

  /// No description provided for @kindCardio.
  ///
  /// In en, this message translates to:
  /// **'Minutes'**
  String get kindCardio;

  /// No description provided for @muscleChest.
  ///
  /// In en, this message translates to:
  /// **'Chest'**
  String get muscleChest;

  /// No description provided for @muscleBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get muscleBack;

  /// No description provided for @muscleShoulders.
  ///
  /// In en, this message translates to:
  /// **'Shoulders'**
  String get muscleShoulders;

  /// No description provided for @muscleBiceps.
  ///
  /// In en, this message translates to:
  /// **'Biceps'**
  String get muscleBiceps;

  /// No description provided for @muscleTriceps.
  ///
  /// In en, this message translates to:
  /// **'Triceps'**
  String get muscleTriceps;

  /// No description provided for @muscleQuads.
  ///
  /// In en, this message translates to:
  /// **'Front of thighs'**
  String get muscleQuads;

  /// No description provided for @muscleHamstrings.
  ///
  /// In en, this message translates to:
  /// **'Back of thighs'**
  String get muscleHamstrings;

  /// No description provided for @muscleGlutes.
  ///
  /// In en, this message translates to:
  /// **'Glutes'**
  String get muscleGlutes;

  /// No description provided for @muscleCalves.
  ///
  /// In en, this message translates to:
  /// **'Calves'**
  String get muscleCalves;

  /// No description provided for @muscleCore.
  ///
  /// In en, this message translates to:
  /// **'Core'**
  String get muscleCore;

  /// No description provided for @muscleCardio.
  ///
  /// In en, this message translates to:
  /// **'Cardio'**
  String get muscleCardio;

  /// No description provided for @muscleAlso.
  ///
  /// In en, this message translates to:
  /// **'{main}, helped by {others}'**
  String muscleAlso(String main, String others);

  /// No description provided for @repsShort.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 rep} other{{n} reps}}'**
  String repsShort(int n);

  /// No description provided for @secondsShort.
  ///
  /// In en, this message translates to:
  /// **'{n} s'**
  String secondsShort(String n);

  /// No description provided for @extraWeightShort.
  ///
  /// In en, this message translates to:
  /// **'+{weight}'**
  String extraWeightShort(String weight);

  /// No description provided for @extraWeight.
  ///
  /// In en, this message translates to:
  /// **'Extra weight'**
  String get extraWeight;

  /// No description provided for @setNumber.
  ///
  /// In en, this message translates to:
  /// **'Set {n}'**
  String setNumber(String n);

  /// No description provided for @rangeReps.
  ///
  /// In en, this message translates to:
  /// **'{low} to {high} repetitions'**
  String rangeReps(String low, String high);

  /// No description provided for @rangeSeconds.
  ///
  /// In en, this message translates to:
  /// **'{low} to {high} seconds'**
  String rangeSeconds(String low, String high);

  /// No description provided for @rangeMinutes.
  ///
  /// In en, this message translates to:
  /// **'{low} to {high} minutes'**
  String rangeMinutes(String low, String high);

  /// No description provided for @heavierNote.
  ///
  /// In en, this message translates to:
  /// **'Last time you did all the repetitions in every set. Today it is a little heavier.'**
  String get heavierNote;

  /// No description provided for @addSet.
  ///
  /// In en, this message translates to:
  /// **'Add a set'**
  String get addSet;

  /// No description provided for @deleteSet.
  ///
  /// In en, this message translates to:
  /// **'Delete this set'**
  String get deleteSet;

  /// No description provided for @setDeleted.
  ///
  /// In en, this message translates to:
  /// **'Set deleted'**
  String get setDeleted;

  /// No description provided for @exerciseRemoved.
  ///
  /// In en, this message translates to:
  /// **'{name} removed'**
  String exerciseRemoved(String name);

  /// No description provided for @removeExercise.
  ///
  /// In en, this message translates to:
  /// **'Remove {name}'**
  String removeExercise(String name);

  /// No description provided for @setDone.
  ///
  /// In en, this message translates to:
  /// **'Set {n} of {name}, {amount}'**
  String setDone(String n, String name, String amount);

  /// No description provided for @changeSet.
  ///
  /// In en, this message translates to:
  /// **'Change set {n} of {name}'**
  String changeSet(String n, String name);

  /// No description provided for @workoutSaved.
  ///
  /// In en, this message translates to:
  /// **'Workout saved: {sets}'**
  String workoutSaved(String sets);

  /// No description provided for @workoutNothing.
  ///
  /// In en, this message translates to:
  /// **'No set was done, so nothing was saved'**
  String get workoutNothing;

  /// No description provided for @workoutDeleted.
  ///
  /// In en, this message translates to:
  /// **'Workout deleted'**
  String get workoutDeleted;

  /// No description provided for @deleteWorkout.
  ///
  /// In en, this message translates to:
  /// **'Delete workout'**
  String get deleteWorkout;

  /// No description provided for @workoutNotInGoal.
  ///
  /// In en, this message translates to:
  /// **'Energy from training is not added to the food you can eat. Your daily goal has a place for your training days.'**
  String get workoutNotInGoal;

  /// No description provided for @workoutCare.
  ///
  /// In en, this message translates to:
  /// **'Stop when something hurts. With an illness, an injury or during pregnancy, ask a doctor before you start.'**
  String get workoutCare;

  /// No description provided for @workoutNoExercises.
  ///
  /// In en, this message translates to:
  /// **'Add the first exercise'**
  String get workoutNoExercises;

  /// No description provided for @sets.
  ///
  /// In en, this message translates to:
  /// **'Sets'**
  String get sets;

  /// No description provided for @least.
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get least;

  /// No description provided for @most.
  ///
  /// In en, this message translates to:
  /// **'To'**
  String get most;

  /// No description provided for @workoutFailed.
  ///
  /// In en, this message translates to:
  /// **'Your workouts did not load.'**
  String get workoutFailed;

  /// No description provided for @workoutGone.
  ///
  /// In en, this message translates to:
  /// **'This workout is not there any more.'**
  String get workoutGone;

  /// No description provided for @trainingTitle.
  ///
  /// In en, this message translates to:
  /// **'Training'**
  String get trainingTitle;

  /// No description provided for @trainingCount.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 workout} other{{n} workouts}}'**
  String trainingCount(int n);

  /// No description provided for @setsPerWeek.
  ///
  /// In en, this message translates to:
  /// **'Sets per muscle in a week'**
  String get setsPerWeek;

  /// No description provided for @setsRangeNote.
  ///
  /// In en, this message translates to:
  /// **'The two lines mark {low} to {high} sets, a good amount for you. A muscle that only helps counts half.'**
  String setsRangeNote(String low, String high);

  /// No description provided for @muscleSets.
  ///
  /// In en, this message translates to:
  /// **'{muscle}: {sets} sets a week'**
  String muscleSets(String muscle, String sets);

  /// No description provided for @progress.
  ///
  /// In en, this message translates to:
  /// **'Progress'**
  String get progress;

  /// No description provided for @progressLoad.
  ///
  /// In en, this message translates to:
  /// **'Estimated best single lift, in {unit}'**
  String progressLoad(String unit);

  /// No description provided for @progressReps.
  ///
  /// In en, this message translates to:
  /// **'Most repetitions in a set'**
  String get progressReps;

  /// No description provided for @progressSeconds.
  ///
  /// In en, this message translates to:
  /// **'Longest set, in seconds'**
  String get progressSeconds;

  /// No description provided for @progressMinutes.
  ///
  /// In en, this message translates to:
  /// **'Longest session, in minutes'**
  String get progressMinutes;

  /// No description provided for @progressSoon.
  ///
  /// In en, this message translates to:
  /// **'The line starts after a second workout with this exercise.'**
  String get progressSoon;

  /// No description provided for @chooseExercise.
  ///
  /// In en, this message translates to:
  /// **'Exercise'**
  String get chooseExercise;

  /// No description provided for @progressWords.
  ///
  /// In en, this message translates to:
  /// **'{n} workouts, from {low} to {high}'**
  String progressWords(String n, String low, String high);

  /// No description provided for @weightMissing.
  ///
  /// In en, this message translates to:
  /// **'Add weight'**
  String get weightMissing;

  /// No description provided for @checkIn.
  ///
  /// In en, this message translates to:
  /// **'Check-in'**
  String get checkIn;

  /// No description provided for @checkInFrom.
  ///
  /// In en, this message translates to:
  /// **'Your next check-in is on {day}.'**
  String checkInFrom(String day);

  /// No description provided for @checkInNeeds.
  ///
  /// In en, this message translates to:
  /// **'Every two weeks CaloLens can check if your goal works. In the last 14 days it needs meals on 10 days (now {days}) and your weight on 4 mornings of each week (now {first} and {second}).'**
  String checkInNeeds(String days, String first, String second);

  /// No description provided for @checkInKeep.
  ///
  /// In en, this message translates to:
  /// **'Keep going'**
  String get checkInKeep;

  /// No description provided for @checkInLess.
  ///
  /// In en, this message translates to:
  /// **'Eat a little less'**
  String get checkInLess;

  /// No description provided for @checkInMore.
  ///
  /// In en, this message translates to:
  /// **'Eat a little more'**
  String get checkInMore;

  /// No description provided for @checkInMove.
  ///
  /// In en, this message translates to:
  /// **'Move a little more'**
  String get checkInMove;

  /// No description provided for @checkInMeet.
  ///
  /// In en, this message translates to:
  /// **'First meet your goal'**
  String get checkInMeet;

  /// No description provided for @checkInNumbers.
  ///
  /// In en, this message translates to:
  /// **'Your last two weeks'**
  String get checkInNumbers;

  /// No description provided for @checkInDown.
  ///
  /// In en, this message translates to:
  /// **'In a week your average weight went down by {weight}.'**
  String checkInDown(String weight);

  /// No description provided for @checkInUp.
  ///
  /// In en, this message translates to:
  /// **'In a week your average weight went up by {weight}.'**
  String checkInUp(String weight);

  /// No description provided for @checkInSame.
  ///
  /// In en, this message translates to:
  /// **'Your average weight stayed the same.'**
  String get checkInSame;

  /// No description provided for @checkInWaist.
  ///
  /// In en, this message translates to:
  /// **'Your waist is {length} smaller.'**
  String checkInWaist(String length);

  /// No description provided for @checkInWhyKeep.
  ///
  /// In en, this message translates to:
  /// **'That fits your goal, so nothing needs to change.'**
  String get checkInWhyKeep;

  /// No description provided for @checkInWhyStuck.
  ///
  /// In en, this message translates to:
  /// **'You met your goal, but it hardly makes you lighter. Protein stays the same, carbs and fat go down a little.'**
  String get checkInWhyStuck;

  /// No description provided for @checkInWhyGain.
  ///
  /// In en, this message translates to:
  /// **'That is faster than muscle can grow. Protein stays the same, carbs and fat go down a little.'**
  String get checkInWhyGain;

  /// No description provided for @checkInWhyKeepLess.
  ///
  /// In en, this message translates to:
  /// **'You want to stay about the same weight. Protein stays the same, carbs and fat go down a little.'**
  String get checkInWhyKeepLess;

  /// No description provided for @checkInWhyFast.
  ///
  /// In en, this message translates to:
  /// **'That is so fast that you can lose muscle too. A little more food helps to keep it.'**
  String get checkInWhyFast;

  /// No description provided for @checkInWhySlow.
  ///
  /// In en, this message translates to:
  /// **'That is too slow to build much muscle. A little more food helps.'**
  String get checkInWhySlow;

  /// No description provided for @checkInWhyMove.
  ///
  /// In en, this message translates to:
  /// **'Your goal is already at the lowest safe amount. Try about 2,000 steps more a day, or an easy walk of 30 minutes twice a week.'**
  String get checkInWhyMove;

  /// No description provided for @checkInWhyMeet.
  ///
  /// In en, this message translates to:
  /// **'You ate {eaten} kcal a day, and your goal is {goal}. Try to get closer to it for two weeks before you change it.'**
  String checkInWhyMeet(String eaten, String goal);

  /// No description provided for @checkInAverage.
  ///
  /// In en, this message translates to:
  /// **'Average weight'**
  String get checkInAverage;

  /// No description provided for @checkInWeights.
  ///
  /// In en, this message translates to:
  /// **'{before}, then {after}'**
  String checkInWeights(String before, String after);

  /// No description provided for @checkInEaten.
  ///
  /// In en, this message translates to:
  /// **'You ate a day'**
  String get checkInEaten;

  /// No description provided for @checkInUses.
  ///
  /// In en, this message translates to:
  /// **'Your body uses a day, about'**
  String get checkInUses;

  /// No description provided for @checkInSet.
  ///
  /// In en, this message translates to:
  /// **'Set goal to {kcal} kcal'**
  String checkInSet(String kcal);

  /// No description provided for @checkInStay.
  ///
  /// In en, this message translates to:
  /// **'Keep my goal'**
  String get checkInStay;

  /// No description provided for @checkInNote.
  ///
  /// In en, this message translates to:
  /// **'Worked out on this phone from what you logged. An estimate, not medical advice.'**
  String get checkInNote;

  /// No description provided for @waistAdd.
  ///
  /// In en, this message translates to:
  /// **'Add your waist'**
  String get waistAdd;

  /// No description provided for @waistNote.
  ///
  /// In en, this message translates to:
  /// **'Men at the navel, women at the narrowest point. In the morning, once or twice a month.'**
  String get waistNote;

  /// No description provided for @waistSaved.
  ///
  /// In en, this message translates to:
  /// **'Waist saved: {length}'**
  String waistSaved(String length);

  /// No description provided for @waistOn.
  ///
  /// In en, this message translates to:
  /// **'{length}, {day}'**
  String waistOn(String length, String day);

  /// No description provided for @learnedKcal.
  ///
  /// In en, this message translates to:
  /// **'Includes {kcal} kcal a day that your check-ins found.'**
  String learnedKcal(String kcal);

  /// No description provided for @guides.
  ///
  /// In en, this message translates to:
  /// **'Guides'**
  String get guides;

  /// No description provided for @guide.
  ///
  /// In en, this message translates to:
  /// **'Guide'**
  String get guide;

  /// No description provided for @guidesIntro.
  ///
  /// In en, this message translates to:
  /// **'Short reads about eating and training, with the studies behind them.'**
  String get guidesIntro;

  /// No description provided for @guideMinutes.
  ///
  /// In en, this message translates to:
  /// **'{n} min to read'**
  String guideMinutes(String n);

  /// No description provided for @guideStudies.
  ///
  /// In en, this message translates to:
  /// **'The studies behind this'**
  String get guideStudies;

  /// No description provided for @guideNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get guideNext;

  /// No description provided for @guideBoth.
  ///
  /// In en, this message translates to:
  /// **'Lose fat and build muscle'**
  String get guideBoth;

  /// No description provided for @guideCalories.
  ///
  /// In en, this message translates to:
  /// **'How calories work'**
  String get guideCalories;

  /// No description provided for @guideProtein.
  ///
  /// In en, this message translates to:
  /// **'Protein from Indian food'**
  String get guideProtein;

  /// No description provided for @guideCarbsFat.
  ///
  /// In en, this message translates to:
  /// **'Carbs and fat'**
  String get guideCarbsFat;

  /// No description provided for @guideAround.
  ///
  /// In en, this message translates to:
  /// **'Eating around a workout'**
  String get guideAround;

  /// No description provided for @guideTraining.
  ///
  /// In en, this message translates to:
  /// **'How to train'**
  String get guideTraining;

  /// No description provided for @guideCardio.
  ///
  /// In en, this message translates to:
  /// **'Cardio and steps'**
  String get guideCardio;

  /// No description provided for @guideSleep.
  ///
  /// In en, this message translates to:
  /// **'Sleep and stress'**
  String get guideSleep;

  /// No description provided for @guideSupplements.
  ///
  /// In en, this message translates to:
  /// **'Supplements'**
  String get guideSupplements;

  /// No description provided for @guideProgress.
  ///
  /// In en, this message translates to:
  /// **'Measuring progress'**
  String get guideProgress;

  /// No description provided for @guidesNote.
  ///
  /// In en, this message translates to:
  /// **'Eating, training, sleep and more'**
  String get guidesNote;

  /// No description provided for @foodPictures.
  ///
  /// In en, this message translates to:
  /// **'Download food pictures'**
  String get foodPictures;

  /// No description provided for @foodPicturesNote.
  ///
  /// In en, this message translates to:
  /// **'The small ones come together, so nobody learns what you eat. The large one loads when you open a food.'**
  String get foodPicturesNote;

  /// No description provided for @pictureBy.
  ///
  /// In en, this message translates to:
  /// **'Photo: {author}, {licence}'**
  String pictureBy(String author, String licence);

  /// No description provided for @pictureCredits.
  ///
  /// In en, this message translates to:
  /// **'Photo credits'**
  String get pictureCredits;

  /// No description provided for @pictureCreditsIntro.
  ///
  /// In en, this message translates to:
  /// **'The pictures come from volunteers on Wikimedia Commons. They are made smaller, and some are cut. Tap one to see its licence.'**
  String get pictureCreditsIntro;

  /// No description provided for @leavesFood.
  ///
  /// In en, this message translates to:
  /// **'Which picture of a food you open'**
  String get leavesFood;

  /// No description provided for @foodDatabase.
  ///
  /// In en, this message translates to:
  /// **'Food database'**
  String get foodDatabase;

  /// No description provided for @foodDatabaseNote.
  ///
  /// In en, this message translates to:
  /// **'Every food, its numbers and its picture'**
  String get foodDatabaseNote;

  /// No description provided for @allFoods.
  ///
  /// In en, this message translates to:
  /// **'All foods'**
  String get allFoods;

  /// No description provided for @foodCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 food} other{{shown} foods}}'**
  String foodCount(int count, String shown);

  /// No description provided for @foodSources.
  ///
  /// In en, this message translates to:
  /// **'Sources'**
  String get foodSources;

  /// No description provided for @foodSourcesNote.
  ///
  /// In en, this message translates to:
  /// **'When two sources have the same food, the search shows the one that stands higher. Meals you logged stay as they are.'**
  String get foodSourcesNote;

  /// No description provided for @yourFoods.
  ///
  /// In en, this message translates to:
  /// **'Your foods'**
  String get yourFoods;

  /// No description provided for @yourFoodsNote.
  ///
  /// In en, this message translates to:
  /// **'Always on, always first'**
  String get yourFoodsNote;

  /// No description provided for @indianDishes.
  ///
  /// In en, this message translates to:
  /// **'Indian dishes'**
  String get indianDishes;

  /// No description provided for @packagedFoods.
  ///
  /// In en, this message translates to:
  /// **'Packaged foods'**
  String get packagedFoods;

  /// No description provided for @sourceUsdaLong.
  ///
  /// In en, this message translates to:
  /// **'USDA food data'**
  String get sourceUsdaLong;

  /// No description provided for @moveUp.
  ///
  /// In en, this message translates to:
  /// **'Move {name} up'**
  String moveUp(String name);

  /// No description provided for @moveDown.
  ///
  /// In en, this message translates to:
  /// **'Move {name} down'**
  String moveDown(String name);

  /// No description provided for @pictures.
  ///
  /// In en, this message translates to:
  /// **'Pictures'**
  String get pictures;

  /// No description provided for @picturesAll.
  ///
  /// In en, this message translates to:
  /// **'Keep all pictures on this phone'**
  String get picturesAll;

  /// No description provided for @picturesAllNote.
  ///
  /// In en, this message translates to:
  /// **'{mb} MB, best over Wi-Fi. New ones follow by themselves.'**
  String picturesAllNote(String mb);

  /// No description provided for @picturesComing.
  ///
  /// In en, this message translates to:
  /// **'{here} of {total} are here'**
  String picturesComing(String here, String total);

  /// No description provided for @picturesHere.
  ///
  /// In en, this message translates to:
  /// **'All {total} are here, {mb} MB'**
  String picturesHere(String total, String mb);

  /// No description provided for @picturesStopped.
  ///
  /// In en, this message translates to:
  /// **'It stopped. Check your connection, then try again.'**
  String get picturesStopped;

  /// No description provided for @picturesLook.
  ///
  /// In en, this message translates to:
  /// **'Look for new pictures'**
  String get picturesLook;

  /// No description provided for @picturesFresh.
  ///
  /// In en, this message translates to:
  /// **'New pictures are here'**
  String get picturesFresh;

  /// No description provided for @picturesSame.
  ///
  /// In en, this message translates to:
  /// **'You have the newest pictures'**
  String get picturesSame;

  /// No description provided for @picturesFailed.
  ///
  /// In en, this message translates to:
  /// **'The pictures did not load. Check your connection.'**
  String get picturesFailed;

  /// No description provided for @picturesDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete large pictures'**
  String get picturesDelete;

  /// No description provided for @picturesDeleted.
  ///
  /// In en, this message translates to:
  /// **'Large pictures deleted'**
  String get picturesDeleted;

  /// No description provided for @nutrientsShown.
  ///
  /// In en, this message translates to:
  /// **'Nutrients to show'**
  String get nutrientsShown;

  /// No description provided for @nutrientsShownNote.
  ///
  /// In en, this message translates to:
  /// **'Besides protein, carbs and fat. Many foods have no data for some of these.'**
  String get nutrientsShownNote;

  /// No description provided for @sugar.
  ///
  /// In en, this message translates to:
  /// **'Sugar'**
  String get sugar;

  /// No description provided for @satFat.
  ///
  /// In en, this message translates to:
  /// **'Saturated fat'**
  String get satFat;

  /// No description provided for @sodium.
  ///
  /// In en, this message translates to:
  /// **'Sodium'**
  String get sodium;

  /// No description provided for @filter.
  ///
  /// In en, this message translates to:
  /// **'Filter'**
  String get filter;

  /// No description provided for @filterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get filterAll;

  /// No description provided for @filterEdited.
  ///
  /// In en, this message translates to:
  /// **'Edited'**
  String get filterEdited;

  /// No description provided for @filterHidden.
  ///
  /// In en, this message translates to:
  /// **'Hidden'**
  String get filterHidden;

  /// No description provided for @filtersOn.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 filter} other{{count} filters}}'**
  String filtersOn(int count);

  /// No description provided for @filterClear.
  ///
  /// In en, this message translates to:
  /// **'Clear filters'**
  String get filterClear;

  /// No description provided for @filterShow.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No foods} =1{Show 1 food} other{Show {shown} foods}}'**
  String filterShow(int count, String shown);

  /// No description provided for @foodKind.
  ///
  /// In en, this message translates to:
  /// **'Kind of food'**
  String get foodKind;

  /// No description provided for @foodSource.
  ///
  /// In en, this message translates to:
  /// **'Source'**
  String get foodSource;

  /// No description provided for @foodOrder.
  ///
  /// In en, this message translates to:
  /// **'Order'**
  String get foodOrder;

  /// No description provided for @orderName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get orderName;

  /// No description provided for @orderKcal.
  ///
  /// In en, this message translates to:
  /// **'Most calories'**
  String get orderKcal;

  /// No description provided for @orderProtein.
  ///
  /// In en, this message translates to:
  /// **'Most protein'**
  String get orderProtein;

  /// No description provided for @kindFlatbread.
  ///
  /// In en, this message translates to:
  /// **'Roti and dosa'**
  String get kindFlatbread;

  /// No description provided for @kindBread.
  ///
  /// In en, this message translates to:
  /// **'Bread'**
  String get kindBread;

  /// No description provided for @kindGrain.
  ///
  /// In en, this message translates to:
  /// **'Rice and grains'**
  String get kindGrain;

  /// No description provided for @kindCurry.
  ///
  /// In en, this message translates to:
  /// **'Dal and curry'**
  String get kindCurry;

  /// No description provided for @kindMeat.
  ///
  /// In en, this message translates to:
  /// **'Meat'**
  String get kindMeat;

  /// No description provided for @kindFish.
  ///
  /// In en, this message translates to:
  /// **'Fish'**
  String get kindFish;

  /// No description provided for @kindEgg.
  ///
  /// In en, this message translates to:
  /// **'Egg'**
  String get kindEgg;

  /// No description provided for @kindDairy.
  ///
  /// In en, this message translates to:
  /// **'Milk and curd'**
  String get kindDairy;

  /// No description provided for @kindVegetable.
  ///
  /// In en, this message translates to:
  /// **'Vegetables'**
  String get kindVegetable;

  /// No description provided for @kindFruit.
  ///
  /// In en, this message translates to:
  /// **'Fruit'**
  String get kindFruit;

  /// No description provided for @kindNut.
  ///
  /// In en, this message translates to:
  /// **'Nuts and seeds'**
  String get kindNut;

  /// No description provided for @kindSweet.
  ///
  /// In en, this message translates to:
  /// **'Sweets'**
  String get kindSweet;

  /// No description provided for @kindSnack.
  ///
  /// In en, this message translates to:
  /// **'Snacks'**
  String get kindSnack;

  /// No description provided for @kindFastFood.
  ///
  /// In en, this message translates to:
  /// **'Fast food'**
  String get kindFastFood;

  /// No description provided for @kindHotDrink.
  ///
  /// In en, this message translates to:
  /// **'Tea and coffee'**
  String get kindHotDrink;

  /// No description provided for @kindDrink.
  ///
  /// In en, this message translates to:
  /// **'Cold drinks'**
  String get kindDrink;

  /// No description provided for @kindFat.
  ///
  /// In en, this message translates to:
  /// **'Oil and ghee'**
  String get kindFat;

  /// No description provided for @kindOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get kindOther;

  /// No description provided for @noFoodsHere.
  ///
  /// In en, this message translates to:
  /// **'Nothing here'**
  String get noFoodsHere;

  /// No description provided for @noFoodsYours.
  ///
  /// In en, this message translates to:
  /// **'Foods you add yourself stand here.'**
  String get noFoodsYours;

  /// No description provided for @noFoodsEdited.
  ///
  /// In en, this message translates to:
  /// **'Open any food and tap Edit to change its numbers, name or picture.'**
  String get noFoodsEdited;

  /// No description provided for @noFoodsFavourites.
  ///
  /// In en, this message translates to:
  /// **'Tap the star of a food to find it here.'**
  String get noFoodsFavourites;

  /// No description provided for @noFoodsHidden.
  ///
  /// In en, this message translates to:
  /// **'Foods you hide leave every list and search, and wait here.'**
  String get noFoodsHidden;

  /// No description provided for @noFoodsFilter.
  ///
  /// In en, this message translates to:
  /// **'No food fits. Try fewer filters or another word.'**
  String get noFoodsFilter;

  /// No description provided for @noData.
  ///
  /// In en, this message translates to:
  /// **'No data'**
  String get noData;

  /// No description provided for @hideFood.
  ///
  /// In en, this message translates to:
  /// **'Hide'**
  String get hideFood;

  /// No description provided for @unhideFood.
  ///
  /// In en, this message translates to:
  /// **'Show again'**
  String get unhideFood;

  /// No description provided for @foodHidden.
  ///
  /// In en, this message translates to:
  /// **'Hidden. Logged meals stay.'**
  String get foodHidden;

  /// No description provided for @foodShown.
  ///
  /// In en, this message translates to:
  /// **'The food is back'**
  String get foodShown;

  /// No description provided for @addToMeal.
  ///
  /// In en, this message translates to:
  /// **'Add to a meal'**
  String get addToMeal;

  /// No description provided for @backToOriginal.
  ///
  /// In en, this message translates to:
  /// **'Back to the original'**
  String get backToOriginal;

  /// No description provided for @originalBack.
  ///
  /// In en, this message translates to:
  /// **'The original is back'**
  String get originalBack;

  /// No description provided for @similarFood.
  ///
  /// In en, this message translates to:
  /// **'A similar food'**
  String get similarFood;

  /// No description provided for @updateOldMeals.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 old meal has other numbers.} other{{count} old meals have other numbers.}}'**
  String updateOldMeals(int count);

  /// No description provided for @updateOldMealsYes.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get updateOldMealsYes;

  /// No description provided for @oldMealsUpdated.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 meal updated} other{{count} meals updated}}'**
  String oldMealsUpdated(int count);

  /// No description provided for @picture.
  ///
  /// In en, this message translates to:
  /// **'Picture'**
  String get picture;

  /// No description provided for @pictureTake.
  ///
  /// In en, this message translates to:
  /// **'Take a photo'**
  String get pictureTake;

  /// No description provided for @pictureChoose.
  ///
  /// In en, this message translates to:
  /// **'Choose from the app'**
  String get pictureChoose;

  /// No description provided for @pictureNone.
  ///
  /// In en, this message translates to:
  /// **'No picture'**
  String get pictureNone;

  /// No description provided for @pictureUsual.
  ///
  /// In en, this message translates to:
  /// **'The usual picture'**
  String get pictureUsual;

  /// No description provided for @pictureYours.
  ///
  /// In en, this message translates to:
  /// **'Your photo'**
  String get pictureYours;

  /// No description provided for @searchPictures.
  ///
  /// In en, this message translates to:
  /// **'Search pictures'**
  String get searchPictures;

  /// No description provided for @searchPackaged.
  ///
  /// In en, this message translates to:
  /// **'Search packaged foods online'**
  String get searchPackaged;

  /// No description provided for @searchPackagedNote.
  ///
  /// In en, this message translates to:
  /// **'Sends only this word to Open Food Facts'**
  String get searchPackagedNote;

  /// No description provided for @packagedNone.
  ///
  /// In en, this message translates to:
  /// **'Open Food Facts has no complete product for “{query}”.'**
  String packagedNone(String query);

  /// No description provided for @packagedBusy.
  ///
  /// In en, this message translates to:
  /// **'Open Food Facts gets too many searches now. Try again in a minute.'**
  String get packagedBusy;

  /// No description provided for @ukBody.
  ///
  /// In en, this message translates to:
  /// **'Many foods come from McCance and Widdowson’s Composition of Foods, published by the UK government. It contains public sector information licensed under the Open Government Licence v3.0. The UK does not endorse this app. Its carbs leave out fibre, those of the USDA include it.'**
  String get ukBody;

  /// No description provided for @howToDo.
  ///
  /// In en, this message translates to:
  /// **'How to do {name}'**
  String howToDo(String name);

  /// No description provided for @figureOf.
  ///
  /// In en, this message translates to:
  /// **'Drawing of {name}. {muscles}.'**
  String figureOf(String name, String muscles);

  /// No description provided for @worksMost.
  ///
  /// In en, this message translates to:
  /// **'Works most'**
  String get worksMost;

  /// No description provided for @helps.
  ///
  /// In en, this message translates to:
  /// **'Helps'**
  String get helps;

  /// No description provided for @youNeed.
  ///
  /// In en, this message translates to:
  /// **'You need'**
  String get youNeed;

  /// No description provided for @gearDumbbell.
  ///
  /// In en, this message translates to:
  /// **'Dumbbells'**
  String get gearDumbbell;

  /// No description provided for @gearBarbell.
  ///
  /// In en, this message translates to:
  /// **'A barbell'**
  String get gearBarbell;

  /// No description provided for @gearMachine.
  ///
  /// In en, this message translates to:
  /// **'A machine or a cable'**
  String get gearMachine;

  /// No description provided for @stopFigure.
  ///
  /// In en, this message translates to:
  /// **'Stop the movement'**
  String get stopFigure;

  /// No description provided for @playFigure.
  ///
  /// In en, this message translates to:
  /// **'Show the movement'**
  String get playFigure;

  /// No description provided for @figureStart.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get figureStart;

  /// No description provided for @figureEnd.
  ///
  /// In en, this message translates to:
  /// **'End'**
  String get figureEnd;

  /// No description provided for @tipsUnchecked.
  ///
  /// In en, this message translates to:
  /// **'The drawing and the tips come from CaloLens. No trainer has checked them yet.'**
  String get tipsUnchecked;

  /// No description provided for @tipsInEnglish.
  ///
  /// In en, this message translates to:
  /// **'The tips are only in English and Hindi for now.'**
  String get tipsInEnglish;

  /// No description provided for @logScan.
  ///
  /// In en, this message translates to:
  /// **'Scan'**
  String get logScan;

  /// No description provided for @scanTitle.
  ///
  /// In en, this message translates to:
  /// **'Scan a packet'**
  String get scanTitle;

  /// No description provided for @scanPoint.
  ///
  /// In en, this message translates to:
  /// **'Barcode or nutrition table'**
  String get scanPoint;

  /// No description provided for @scanPointTable.
  ///
  /// In en, this message translates to:
  /// **'Point at the nutrition table'**
  String get scanPointTable;

  /// No description provided for @scanReading.
  ///
  /// In en, this message translates to:
  /// **'Reading the table, hold still'**
  String get scanReading;

  /// No description provided for @scanReadingPhoto.
  ///
  /// In en, this message translates to:
  /// **'Reading the photo'**
  String get scanReadingPhoto;

  /// No description provided for @scanReadTable.
  ///
  /// In en, this message translates to:
  /// **'Read the table instead'**
  String get scanReadTable;

  /// No description provided for @scanNowTable.
  ///
  /// In en, this message translates to:
  /// **'Now the nutrition table'**
  String get scanNowTable;

  /// No description provided for @scanNotFound.
  ///
  /// In en, this message translates to:
  /// **'Open Food Facts does not have this barcode yet. Point at the nutrition table, and the food is yours to use again.'**
  String get scanNotFound;

  /// No description provided for @scanNoValues.
  ///
  /// In en, this message translates to:
  /// **'Open Food Facts has this product, but its nutrition values are missing or wrong. Point at the nutrition table on the packet.'**
  String get scanNoValues;

  /// No description provided for @scanTableOffline.
  ///
  /// In en, this message translates to:
  /// **'Or point at the nutrition table. That works without internet.'**
  String get scanTableOffline;

  /// No description provided for @scanType.
  ///
  /// In en, this message translates to:
  /// **'Type the values'**
  String get scanType;

  /// No description provided for @scanUnclear.
  ///
  /// In en, this message translates to:
  /// **'The table is hard to read'**
  String get scanUnclear;

  /// No description provided for @scanUnclearTip.
  ///
  /// In en, this message translates to:
  /// **'Hold the phone close and straight, away from shine.'**
  String get scanUnclearTip;

  /// No description provided for @scanMissing.
  ///
  /// In en, this message translates to:
  /// **'Not found: {names}.'**
  String scanMissing(String names);

  /// No description provided for @scanNoTable.
  ///
  /// In en, this message translates to:
  /// **'No nutrition table found'**
  String get scanNoTable;

  /// No description provided for @scanNoTableTip.
  ///
  /// In en, this message translates to:
  /// **'The whole table has to be in the photo, in English and in focus.'**
  String get scanNoTableTip;

  /// No description provided for @scanReadWith.
  ///
  /// In en, this message translates to:
  /// **'Read with {provider}'**
  String scanReadWith(String provider);

  /// No description provided for @scanAsking.
  ///
  /// In en, this message translates to:
  /// **'{provider} is reading the table'**
  String scanAsking(String provider);

  /// No description provided for @scanTableRead.
  ///
  /// In en, this message translates to:
  /// **'The table is read'**
  String get scanTableRead;

  /// No description provided for @scanNumber.
  ///
  /// In en, this message translates to:
  /// **'Or type the barcode'**
  String get scanNumber;

  /// No description provided for @scanAgain.
  ///
  /// In en, this message translates to:
  /// **'Scan again'**
  String get scanAgain;

  /// No description provided for @scanTableOpen.
  ///
  /// In en, this message translates to:
  /// **'Tap to check the numbers.'**
  String get scanTableOpen;

  /// No description provided for @scanPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Tables are read on this phone. Only the barcode number is sent, to Open Food Facts. Its data comes from volunteers, so check it against the label.'**
  String get scanPrivacy;

  /// No description provided for @scanRowNote.
  ///
  /// In en, this message translates to:
  /// **'Fills in this form from its nutrition table'**
  String get scanRowNote;

  /// No description provided for @labelPhoto.
  ///
  /// In en, this message translates to:
  /// **'Nutrition table'**
  String get labelPhoto;

  /// No description provided for @labelPhotoOpen.
  ///
  /// In en, this message translates to:
  /// **'Photo of the nutrition table, open it'**
  String get labelPhotoOpen;

  /// No description provided for @labelCompare.
  ///
  /// In en, this message translates to:
  /// **'Compare the numbers with the photo.'**
  String get labelCompare;

  /// No description provided for @labelDoubts.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Compare with the photo. 1 number needs a check.} other{Compare with the photo. {count} numbers need a check.}}'**
  String labelDoubts(int count);

  /// No description provided for @labelCheck.
  ///
  /// In en, this message translates to:
  /// **'Check'**
  String get labelCheck;

  /// No description provided for @labelNotRead.
  ///
  /// In en, this message translates to:
  /// **'Not read. Type it.'**
  String get labelNotRead;

  /// No description provided for @hundredMl.
  ///
  /// In en, this message translates to:
  /// **'100 ml'**
  String get hundredMl;

  /// No description provided for @frontPhoto.
  ///
  /// In en, this message translates to:
  /// **'Photo of the front'**
  String get frontPhoto;

  /// No description provided for @frontNoName.
  ///
  /// In en, this message translates to:
  /// **'No name could be read. The photo is now its picture.'**
  String get frontNoName;

  /// No description provided for @units.
  ///
  /// In en, this message translates to:
  /// **'Units'**
  String get units;

  /// No description provided for @unitsMetric.
  ///
  /// In en, this message translates to:
  /// **'Metric'**
  String get unitsMetric;

  /// No description provided for @unitsUs.
  ///
  /// In en, this message translates to:
  /// **'US'**
  String get unitsUs;

  /// No description provided for @lockBackup.
  ///
  /// In en, this message translates to:
  /// **'Lock with a passphrase'**
  String get lockBackup;

  /// No description provided for @lockBackupOn.
  ///
  /// In en, this message translates to:
  /// **'Only someone with the passphrase can open the file.'**
  String get lockBackupOn;

  /// No description provided for @lockBackupOff.
  ///
  /// In en, this message translates to:
  /// **'Anyone who has the file can read it.'**
  String get lockBackupOff;

  /// No description provided for @backupPhotos.
  ///
  /// In en, this message translates to:
  /// **'Add meal photos'**
  String get backupPhotos;

  /// No description provided for @backupPhotosNote.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 photo} other{{count} photos}}, about {size}'**
  String backupPhotosNote(int count, String size);

  /// No description provided for @backupNoPhotos.
  ///
  /// In en, this message translates to:
  /// **'No meal photos saved yet'**
  String get backupNoPhotos;

  /// No description provided for @backupSaving.
  ///
  /// In en, this message translates to:
  /// **'Saving'**
  String get backupSaving;

  /// No description provided for @backupSavedOpen.
  ///
  /// In en, this message translates to:
  /// **'{file}\nKeep it in a safe place. Anyone who has it can read it.'**
  String backupSavedOpen(String file);

  /// No description provided for @photosRestored.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 photo is back beside its meal.} other{{count} photos are back beside their meals.}}'**
  String photosRestored(int count);

  /// No description provided for @startSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get startSkip;

  /// No description provided for @startNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get startNext;

  /// No description provided for @startNotNow.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get startNotNow;

  /// No description provided for @startLater.
  ///
  /// In en, this message translates to:
  /// **'Later'**
  String get startLater;

  /// No description provided for @startPageOf.
  ///
  /// In en, this message translates to:
  /// **'Page {n} of {all}'**
  String startPageOf(int n, int all);

  /// No description provided for @startSkipped.
  ///
  /// In en, this message translates to:
  /// **'Your answers are kept. You can go on in Settings at any time.'**
  String get startSkipped;

  /// No description provided for @typeNumber.
  ///
  /// In en, this message translates to:
  /// **'Tap to type it'**
  String get typeNumber;

  /// No description provided for @startHello.
  ///
  /// In en, this message translates to:
  /// **'Hello.'**
  String get startHello;

  /// No description provided for @startHelloNote.
  ///
  /// In en, this message translates to:
  /// **'We are three dots, and we have a few questions. You can change every answer later.'**
  String get startHelloNote;

  /// No description provided for @startHaveBackup.
  ///
  /// In en, this message translates to:
  /// **'I have a backup'**
  String get startHaveBackup;

  /// No description provided for @startPlate.
  ///
  /// In en, this message translates to:
  /// **'What is on your plate?'**
  String get startPlate;

  /// No description provided for @startPlateNote.
  ///
  /// In en, this message translates to:
  /// **'Tap a few foods. Chai counts. Sorry.'**
  String get startPlateNote;

  /// No description provided for @startPlateAdd.
  ///
  /// In en, this message translates to:
  /// **'Put on the plate: {food}, {kcal} kcal'**
  String startPlateAdd(String food, String kcal);

  /// No description provided for @startPlateOff.
  ///
  /// In en, this message translates to:
  /// **'Take the last one off'**
  String get startPlateOff;

  /// No description provided for @startAte.
  ///
  /// In en, this message translates to:
  /// **'I really ate this'**
  String get startAte;

  /// No description provided for @startPlaying.
  ///
  /// In en, this message translates to:
  /// **'Just playing'**
  String get startPlaying;

  /// No description provided for @startAteSaved.
  ///
  /// In en, this message translates to:
  /// **'It is in your diary.'**
  String get startAteSaved;

  /// No description provided for @startKitchen.
  ///
  /// In en, this message translates to:
  /// **'Which kitchen feels like home?'**
  String get startKitchen;

  /// No description provided for @startKitchenNote.
  ///
  /// In en, this message translates to:
  /// **'It helps to recognise your meals. Eat everything else too.'**
  String get startKitchenNote;

  /// No description provided for @startBothKitchens.
  ///
  /// In en, this message translates to:
  /// **'Both'**
  String get startBothKitchens;

  /// No description provided for @startAge.
  ///
  /// In en, this message translates to:
  /// **'How old are you?'**
  String get startAge;

  /// No description provided for @startAgeNote.
  ///
  /// In en, this message translates to:
  /// **'The cake is only decoration.'**
  String get startAgeNote;

  /// No description provided for @startYoung.
  ///
  /// In en, this message translates to:
  /// **'The calorie calculator is only for adults, so we leave those questions out. Everything else works for you too.'**
  String get startYoung;

  /// No description provided for @startHeight.
  ///
  /// In en, this message translates to:
  /// **'How tall are you?'**
  String get startHeight;

  /// No description provided for @startHeightNote.
  ///
  /// In en, this message translates to:
  /// **'Taller by the second.'**
  String get startHeightNote;

  /// No description provided for @startWeight.
  ///
  /// In en, this message translates to:
  /// **'What do you weigh?'**
  String get startWeight;

  /// No description provided for @startWeightNote.
  ///
  /// In en, this message translates to:
  /// **'A number to start from, nothing more.'**
  String get startWeightNote;

  /// No description provided for @startFat.
  ///
  /// In en, this message translates to:
  /// **'And your body fat?'**
  String get startFat;

  /// No description provided for @startFatNote.
  ///
  /// In en, this message translates to:
  /// **'A rough number is enough. It helps to find the right protein.'**
  String get startFatNote;

  /// No description provided for @startFatEstimate.
  ///
  /// In en, this message translates to:
  /// **'Estimate it for me'**
  String get startFatEstimate;

  /// No description provided for @startFatChoose.
  ///
  /// In en, this message translates to:
  /// **'Choose or measure'**
  String get startFatChoose;

  /// No description provided for @startMove.
  ///
  /// In en, this message translates to:
  /// **'How much do you move?'**
  String get startMove;

  /// No description provided for @startTraining.
  ///
  /// In en, this message translates to:
  /// **'Do you lift weights?'**
  String get startTraining;

  /// No description provided for @startTrainingNote.
  ///
  /// In en, this message translates to:
  /// **'Shopping bags don’t count. Yet.'**
  String get startTrainingNote;

  /// No description provided for @startTrainingDays.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =0{Not at the moment} =1{1 day a week} other{{days} days a week}}'**
  String startTrainingDays(int days);

  /// No description provided for @startPlan.
  ///
  /// In en, this message translates to:
  /// **'Want a workout plan?'**
  String get startPlan;

  /// No description provided for @startPlanNote.
  ///
  /// In en, this message translates to:
  /// **'It tells you what to do on which day.'**
  String get startPlanNote;

  /// No description provided for @startPlanFits.
  ///
  /// In en, this message translates to:
  /// **'Fits your days'**
  String get startPlanFits;

  /// No description provided for @startPlanTake.
  ///
  /// In en, this message translates to:
  /// **'Follow this plan'**
  String get startPlanTake;

  /// No description provided for @startNoPlan.
  ///
  /// In en, this message translates to:
  /// **'No plan'**
  String get startNoPlan;

  /// No description provided for @startAim.
  ///
  /// In en, this message translates to:
  /// **'What would you like?'**
  String get startAim;

  /// No description provided for @startOwnNumber.
  ///
  /// In en, this message translates to:
  /// **'I have my own number'**
  String get startOwnNumber;

  /// No description provided for @startCalculate.
  ///
  /// In en, this message translates to:
  /// **'Work it out for me'**
  String get startCalculate;

  /// No description provided for @startOwnNote.
  ///
  /// In en, this message translates to:
  /// **'The calories you want to eat on a normal day.'**
  String get startOwnNote;

  /// No description provided for @startGoal.
  ///
  /// In en, this message translates to:
  /// **'Your day in one number'**
  String get startGoal;

  /// No description provided for @startApp.
  ///
  /// In en, this message translates to:
  /// **'Make it yours'**
  String get startApp;

  /// No description provided for @startAppNote.
  ///
  /// In en, this message translates to:
  /// **'Three switches, one dot each.'**
  String get startAppNote;

  /// No description provided for @startLock.
  ///
  /// In en, this message translates to:
  /// **'Lock backup files'**
  String get startLock;

  /// No description provided for @startAi.
  ///
  /// In en, this message translates to:
  /// **'Say it or snap it'**
  String get startAi;

  /// No description provided for @startAiNote.
  ///
  /// In en, this message translates to:
  /// **'A sentence or a photo becomes a meal. That needs a key from an AI service, and only gets what you send.'**
  String get startAiNote;

  /// No description provided for @startAiConnect.
  ///
  /// In en, this message translates to:
  /// **'Connect'**
  String get startAiConnect;

  /// No description provided for @startAiConnected.
  ///
  /// In en, this message translates to:
  /// **'{name} is connected.'**
  String startAiConnected(String name);

  /// No description provided for @startReady.
  ///
  /// In en, this message translates to:
  /// **'Ready.'**
  String get startReady;

  /// No description provided for @startReadyNote.
  ///
  /// In en, this message translates to:
  /// **'The dots need a nap now. You can start.'**
  String get startReadyNote;

  /// No description provided for @startNoGoal.
  ///
  /// In en, this message translates to:
  /// **'No goal yet. You find it in Settings.'**
  String get startNoGoal;

  /// No description provided for @startAgain.
  ///
  /// In en, this message translates to:
  /// **'Play the start again'**
  String get startAgain;

  /// No description provided for @startAgainNote.
  ///
  /// In en, this message translates to:
  /// **'Your answers are filled in, and your meals stay.'**
  String get startAgainNote;

  /// No description provided for @logHoldTip.
  ///
  /// In en, this message translates to:
  /// **'Tip: hold Log and slide up to choose faster.'**
  String get logHoldTip;

  /// No description provided for @notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// No description provided for @notificationsOff.
  ///
  /// In en, this message translates to:
  /// **'All off'**
  String get notificationsOff;

  /// No description provided for @notificationsNote.
  ///
  /// In en, this message translates to:
  /// **'Meals, workouts, weight and backup'**
  String get notificationsNote;

  /// No description provided for @notificationsIntro.
  ///
  /// In en, this message translates to:
  /// **'Reminders are made on this phone. They never show what you ate or what you weigh.'**
  String get notificationsIntro;

  /// No description provided for @remindMeals.
  ///
  /// In en, this message translates to:
  /// **'Meals not logged yet'**
  String get remindMeals;

  /// No description provided for @remindMealsNote.
  ///
  /// In en, this message translates to:
  /// **'Only while the meal is still empty'**
  String get remindMealsNote;

  /// No description provided for @remindAt.
  ///
  /// In en, this message translates to:
  /// **'At {time}'**
  String remindAt(String time);

  /// No description provided for @remindUsual.
  ///
  /// In en, this message translates to:
  /// **'At {time}, after your usual time'**
  String remindUsual(String time);

  /// No description provided for @remindNever.
  ///
  /// In en, this message translates to:
  /// **'You do not log this meal'**
  String get remindNever;

  /// No description provided for @remindFollow.
  ///
  /// In en, this message translates to:
  /// **'Follow my usual time'**
  String get remindFollow;

  /// No description provided for @remindWorkout.
  ///
  /// In en, this message translates to:
  /// **'Workout days'**
  String get remindWorkout;

  /// No description provided for @remindWorkoutNote.
  ///
  /// In en, this message translates to:
  /// **'On the days of your plan'**
  String get remindWorkoutNote;

  /// No description provided for @remindNoPlan.
  ///
  /// In en, this message translates to:
  /// **'Starts when you follow a plan'**
  String get remindNoPlan;

  /// No description provided for @remindRest.
  ///
  /// In en, this message translates to:
  /// **'End of a rest'**
  String get remindRest;

  /// No description provided for @remindRestNote.
  ///
  /// In en, this message translates to:
  /// **'A signal between two sets, also with the screen off'**
  String get remindRestNote;

  /// No description provided for @remindRestOpen.
  ///
  /// In en, this message translates to:
  /// **'Only while the app is open. For a signal with the screen off, the phone has to allow exact times.'**
  String get remindRestOpen;

  /// No description provided for @remindAllow.
  ///
  /// In en, this message translates to:
  /// **'Allow'**
  String get remindAllow;

  /// No description provided for @remindWeight.
  ///
  /// In en, this message translates to:
  /// **'Weight once a week'**
  String get remindWeight;

  /// No description provided for @remindWeightNote.
  ///
  /// In en, this message translates to:
  /// **'Only if you did not weigh yourself for 7 days'**
  String get remindWeightNote;

  /// No description provided for @remindCheckIn.
  ///
  /// In en, this message translates to:
  /// **'Check-in every two weeks'**
  String get remindCheckIn;

  /// No description provided for @remindCheckInNote.
  ///
  /// In en, this message translates to:
  /// **'Only with enough meals and weights'**
  String get remindCheckInNote;

  /// No description provided for @remindBackup.
  ///
  /// In en, this message translates to:
  /// **'Backup once a month'**
  String get remindBackup;

  /// No description provided for @remindBackupNote.
  ///
  /// In en, this message translates to:
  /// **'Only with new meals since the last one'**
  String get remindBackupNote;

  /// No description provided for @remindBlocked.
  ///
  /// In en, this message translates to:
  /// **'Your phone does not show messages from CaloLens. Allow them in the phone settings.'**
  String get remindBlocked;

  /// No description provided for @remindTest.
  ///
  /// In en, this message translates to:
  /// **'Send a test'**
  String get remindTest;

  /// No description provided for @remindTestTitle.
  ///
  /// In en, this message translates to:
  /// **'This is a test'**
  String get remindTestTitle;

  /// No description provided for @remindTestBody.
  ///
  /// In en, this message translates to:
  /// **'Your reminders will look like this.'**
  String get remindTestBody;

  /// No description provided for @remindMissing.
  ///
  /// In en, this message translates to:
  /// **'No reminder came?'**
  String get remindMissing;

  /// No description provided for @remindMissingBody.
  ///
  /// In en, this message translates to:
  /// **'Some phones hold reminders back to save battery. Open the phone settings, choose CaloLens and allow it to start by itself and to run without battery limits. A reminder can also come up to an hour late.'**
  String get remindMissingBody;

  /// No description provided for @noticeMealBody.
  ///
  /// In en, this message translates to:
  /// **'What did you have? Say it, or take a photo.'**
  String get noticeMealBody;

  /// No description provided for @noticeWorkout.
  ///
  /// In en, this message translates to:
  /// **'Workout day'**
  String get noticeWorkout;

  /// No description provided for @noticeWorkoutBody.
  ///
  /// In en, this message translates to:
  /// **'Next: {name}'**
  String noticeWorkoutBody(String name);

  /// No description provided for @noticeRest.
  ///
  /// In en, this message translates to:
  /// **'The rest is over'**
  String get noticeRest;

  /// No description provided for @noticeRestBody.
  ///
  /// In en, this message translates to:
  /// **'Time for the next set'**
  String get noticeRestBody;

  /// No description provided for @noticeWeight.
  ///
  /// In en, this message translates to:
  /// **'Time to weigh yourself'**
  String get noticeWeight;

  /// No description provided for @noticeWeightBody.
  ///
  /// In en, this message translates to:
  /// **'Once a week is enough. The trend counts.'**
  String get noticeWeightBody;

  /// No description provided for @noticeCheckIn.
  ///
  /// In en, this message translates to:
  /// **'Two weeks are over'**
  String get noticeCheckIn;

  /// No description provided for @noticeCheckInBody.
  ///
  /// In en, this message translates to:
  /// **'See how your goal is going.'**
  String get noticeCheckInBody;

  /// No description provided for @noticeBackup.
  ///
  /// In en, this message translates to:
  /// **'Save a backup'**
  String get noticeBackup;

  /// No description provided for @noticeBackupBody.
  ///
  /// In en, this message translates to:
  /// **'Your diary is only on this phone.'**
  String get noticeBackupBody;

  /// No description provided for @startRemind.
  ///
  /// In en, this message translates to:
  /// **'Remind me of meals'**
  String get startRemind;

  /// No description provided for @restLeft.
  ///
  /// In en, this message translates to:
  /// **'Rest: {time}'**
  String restLeft(String time);

  /// No description provided for @restOver.
  ///
  /// In en, this message translates to:
  /// **'Rest over for {time}'**
  String restOver(String time);

  /// No description provided for @restLength.
  ///
  /// In en, this message translates to:
  /// **'Rest of {time}. Tap to change it.'**
  String restLength(String time);

  /// No description provided for @timeHour.
  ///
  /// In en, this message translates to:
  /// **'Hour'**
  String get timeHour;

  /// No description provided for @timeMinutes.
  ///
  /// In en, this message translates to:
  /// **'Minutes'**
  String get timeMinutes;

  /// No description provided for @timeHalf.
  ///
  /// In en, this message translates to:
  /// **'Half of the day'**
  String get timeHalf;

  /// No description provided for @remindFollows.
  ///
  /// In en, this message translates to:
  /// **'{name} follows your usual time'**
  String remindFollows(String name);

  /// No description provided for @startNew.
  ///
  /// In en, this message translates to:
  /// **'Is counting calories new to you?'**
  String get startNew;

  /// No description provided for @startNewYes.
  ///
  /// In en, this message translates to:
  /// **'Yes, explain it to me'**
  String get startNewYes;

  /// No description provided for @startNewYesNote.
  ///
  /// In en, this message translates to:
  /// **'5 short pages'**
  String get startNewYesNote;

  /// No description provided for @startNewNo.
  ///
  /// In en, this message translates to:
  /// **'I have counted before'**
  String get startNewNo;

  /// No description provided for @startNewNoNote.
  ///
  /// In en, this message translates to:
  /// **'Only how to log a meal'**
  String get startNewNoNote;

  /// No description provided for @startEnergy.
  ///
  /// In en, this message translates to:
  /// **'What is a calorie?'**
  String get startEnergy;

  /// No description provided for @startEnergyNote.
  ///
  /// In en, this message translates to:
  /// **'A small amount of energy. Food gives it, and your body uses it, even while you sleep. The app writes it as kcal.'**
  String get startEnergyNote;

  /// No description provided for @startEnergySame.
  ///
  /// In en, this message translates to:
  /// **'One spoon of oil has about as much energy as one of these:'**
  String get startEnergySame;

  /// No description provided for @startBalance.
  ///
  /// In en, this message translates to:
  /// **'Eat less, the same or more?'**
  String get startBalance;

  /// No description provided for @startBalanceNote.
  ///
  /// In en, this message translates to:
  /// **'Compared with what your body uses.'**
  String get startBalanceNote;

  /// No description provided for @startLess.
  ///
  /// In en, this message translates to:
  /// **'Less'**
  String get startLess;

  /// No description provided for @startSame.
  ///
  /// In en, this message translates to:
  /// **'The same'**
  String get startSame;

  /// No description provided for @startMore.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get startMore;

  /// No description provided for @startLessNote.
  ///
  /// In en, this message translates to:
  /// **'Over weeks, your weight slowly goes down.'**
  String get startLessNote;

  /// No description provided for @startSameNote.
  ///
  /// In en, this message translates to:
  /// **'Your weight stays about the same.'**
  String get startSameNote;

  /// No description provided for @startMoreNote.
  ///
  /// In en, this message translates to:
  /// **'Over weeks, your weight slowly goes up.'**
  String get startMoreNote;

  /// No description provided for @startOneDay.
  ///
  /// In en, this message translates to:
  /// **'One day changes very little. Salt and water move the scales too.'**
  String get startOneDay;

  /// No description provided for @startThree.
  ///
  /// In en, this message translates to:
  /// **'We are protein, carbs and fat.'**
  String get startThree;

  /// No description provided for @startThreeNote.
  ///
  /// In en, this message translates to:
  /// **'Food is a mix of us. You will see our colours all over the app.'**
  String get startThreeNote;

  /// No description provided for @startProtein.
  ///
  /// In en, this message translates to:
  /// **'Builds and repairs your body. Dal, curd, eggs, paneer, fish.'**
  String get startProtein;

  /// No description provided for @startCarbs.
  ///
  /// In en, this message translates to:
  /// **'Quick energy. Rice, roti, fruit, sugar.'**
  String get startCarbs;

  /// No description provided for @startFatIs.
  ///
  /// In en, this message translates to:
  /// **'A lot of energy in a small space. Oil, ghee, nuts.'**
  String get startFatIs;

  /// No description provided for @startDay.
  ///
  /// In en, this message translates to:
  /// **'One number a day'**
  String get startDay;

  /// No description provided for @startDayNote.
  ///
  /// In en, this message translates to:
  /// **'Your goal is about how much to eat in a day. This one is only an example.'**
  String get startDayNote;

  /// No description provided for @startDayOf.
  ///
  /// In en, this message translates to:
  /// **'of {kcal}'**
  String startDayOf(Object kcal);

  /// No description provided for @startDayWeek.
  ///
  /// In en, this message translates to:
  /// **'A little more or less is fine. The week counts, not one day.'**
  String get startDayWeek;

  /// No description provided for @startLog.
  ///
  /// In en, this message translates to:
  /// **'After you eat, tap {log}'**
  String startLog(Object log);

  /// No description provided for @startLogNote.
  ///
  /// In en, this message translates to:
  /// **'It is the green button at the bottom of the app. Try it here. Nothing is saved.'**
  String get startLogNote;

  /// No description provided for @startLogEmpty.
  ///
  /// In en, this message translates to:
  /// **'Nothing here yet'**
  String get startLogEmpty;

  /// No description provided for @startWay.
  ///
  /// In en, this message translates to:
  /// **'Choose a way'**
  String get startWay;

  /// No description provided for @startWayNote.
  ///
  /// In en, this message translates to:
  /// **'Voice and photos need a key from an AI service. We come to that later.'**
  String get startWayNote;

  /// No description provided for @startCheck.
  ///
  /// In en, this message translates to:
  /// **'Check it'**
  String get startCheck;

  /// No description provided for @startCheckSaid.
  ///
  /// In en, this message translates to:
  /// **'You said: “Dal and two rotis.”'**
  String get startCheckSaid;

  /// No description provided for @startCheckPhoto.
  ///
  /// In en, this message translates to:
  /// **'You took a photo of your plate.'**
  String get startCheckPhoto;

  /// No description provided for @startCheckSearch.
  ///
  /// In en, this message translates to:
  /// **'You typed “dal”.'**
  String get startCheckSearch;

  /// No description provided for @startCheckScan.
  ///
  /// In en, this message translates to:
  /// **'You held the camera on a packet.'**
  String get startCheckScan;

  /// No description provided for @startCheckNote.
  ///
  /// In en, this message translates to:
  /// **'The calories come from a food table. In the app you tap a food to change it or its amount.'**
  String get startCheckNote;

  /// No description provided for @startLogged.
  ///
  /// In en, this message translates to:
  /// **'That is all.'**
  String get startLogged;

  /// No description provided for @startLoggedNote.
  ///
  /// In en, this message translates to:
  /// **'The same after every meal, snack and drink. A guess is better than nothing.'**
  String get startLoggedNote;

  /// No description provided for @startOtherWay.
  ///
  /// In en, this message translates to:
  /// **'Try another way'**
  String get startOtherWay;

  /// No description provided for @takePhoto.
  ///
  /// In en, this message translates to:
  /// **'Take the photo'**
  String get takePhoto;

  /// No description provided for @liveCamera.
  ///
  /// In en, this message translates to:
  /// **'Live picture of the camera'**
  String get liveCamera;

  /// No description provided for @lamp.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get lamp;

  /// No description provided for @hintLight.
  ///
  /// In en, this message translates to:
  /// **'More light'**
  String get hintLight;

  /// No description provided for @hintTilt.
  ///
  /// In en, this message translates to:
  /// **'Tilt the phone a little, so the height shows'**
  String get hintTilt;

  /// No description provided for @hintAbove.
  ///
  /// In en, this message translates to:
  /// **'A little more from above'**
  String get hintAbove;

  /// No description provided for @noteAsk.
  ///
  /// In en, this message translates to:
  /// **'Anything to add?'**
  String get noteAsk;

  /// No description provided for @noteHomeMade.
  ///
  /// In en, this message translates to:
  /// **'Home-made'**
  String get noteHomeMade;

  /// No description provided for @noteRestaurant.
  ///
  /// In en, this message translates to:
  /// **'Restaurant'**
  String get noteRestaurant;

  /// No description provided for @noteLittleOil.
  ///
  /// In en, this message translates to:
  /// **'Little oil'**
  String get noteLittleOil;

  /// No description provided for @noteNoSugar.
  ///
  /// In en, this message translates to:
  /// **'No sugar'**
  String get noteNoSugar;

  /// No description provided for @noteWrite.
  ///
  /// In en, this message translates to:
  /// **'Write'**
  String get noteWrite;

  /// No description provided for @phoneCamera.
  ///
  /// In en, this message translates to:
  /// **'Use the phone’s camera app'**
  String get phoneCamera;

  /// No description provided for @typeInstead.
  ///
  /// In en, this message translates to:
  /// **'Type instead'**
  String get typeInstead;

  /// No description provided for @sameAsYesterday.
  ///
  /// In en, this message translates to:
  /// **'Same as yesterday'**
  String get sameAsYesterday;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'as',
    'bn',
    'brx',
    'doi',
    'en',
    'gu',
    'hi',
    'kn',
    'kok',
    'ks',
    'mai',
    'ml',
    'mni',
    'mr',
    'ne',
    'or',
    'pa',
    'sa',
    'sat',
    'sd',
    'ta',
    'te',
    'ur',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'as':
      return AppLocalizationsAs();
    case 'bn':
      return AppLocalizationsBn();
    case 'brx':
      return AppLocalizationsBrx();
    case 'doi':
      return AppLocalizationsDoi();
    case 'en':
      return AppLocalizationsEn();
    case 'gu':
      return AppLocalizationsGu();
    case 'hi':
      return AppLocalizationsHi();
    case 'kn':
      return AppLocalizationsKn();
    case 'kok':
      return AppLocalizationsKok();
    case 'ks':
      return AppLocalizationsKs();
    case 'mai':
      return AppLocalizationsMai();
    case 'ml':
      return AppLocalizationsMl();
    case 'mni':
      return AppLocalizationsMni();
    case 'mr':
      return AppLocalizationsMr();
    case 'ne':
      return AppLocalizationsNe();
    case 'or':
      return AppLocalizationsOr();
    case 'pa':
      return AppLocalizationsPa();
    case 'sa':
      return AppLocalizationsSa();
    case 'sat':
      return AppLocalizationsSat();
    case 'sd':
      return AppLocalizationsSd();
    case 'ta':
      return AppLocalizationsTa();
    case 'te':
      return AppLocalizationsTe();
    case 'ur':
      return AppLocalizationsUr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
