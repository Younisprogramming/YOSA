import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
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
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
  ];

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'YOSA'**
  String get appName;

  /// No description provided for @tagline.
  ///
  /// In en, this message translates to:
  /// **'Science-Based Fitness & Nutrition'**
  String get tagline;

  /// No description provided for @otherLanguage.
  ///
  /// In en, this message translates to:
  /// **'العربية'**
  String get otherLanguage;

  /// No description provided for @continueLabel.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueLabel;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @skip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip;

  /// No description provided for @getStarted.
  ///
  /// In en, this message translates to:
  /// **'Get started'**
  String get getStarted;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'EDIT'**
  String get edit;

  /// No description provided for @add.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get add;

  /// No description provided for @undo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get undo;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get retry;

  /// No description provided for @approve.
  ///
  /// In en, this message translates to:
  /// **'Approve'**
  String get approve;

  /// No description provided for @notNow.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get notNow;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @gramsValue.
  ///
  /// In en, this message translates to:
  /// **'{value} g'**
  String gramsValue(String value);

  /// No description provided for @kcalValue.
  ///
  /// In en, this message translates to:
  /// **'{value} kcal'**
  String kcalValue(String value);

  /// No description provided for @mlValue.
  ///
  /// In en, this message translates to:
  /// **'{value} ml'**
  String mlValue(String value);

  /// No description provided for @macrosLine.
  ///
  /// In en, this message translates to:
  /// **'P {protein} · C {carbs} · F {fat}'**
  String macrosLine(String protein, String carbs, String fat);

  /// No description provided for @errorNetwork.
  ///
  /// In en, this message translates to:
  /// **'No connection. Check your internet and try again.'**
  String get errorNetwork;

  /// No description provided for @errorGeneric.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get errorGeneric;

  /// No description provided for @errorAgeNotAllowed.
  ///
  /// In en, this message translates to:
  /// **'YOSA is for ages 13 and up.'**
  String get errorAgeNotAllowed;

  /// No description provided for @errorBudgetExceeded.
  ///
  /// In en, this message translates to:
  /// **'This plan is over your daily budget.'**
  String get errorBudgetExceeded;

  /// No description provided for @errorInvalidDate.
  ///
  /// In en, this message translates to:
  /// **'That date cannot be logged.'**
  String get errorInvalidDate;

  /// No description provided for @offlineSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved offline. It will sync when you are back online.'**
  String get offlineSaved;

  /// No description provided for @offlineData.
  ///
  /// In en, this message translates to:
  /// **'You are offline. Showing saved data.'**
  String get offlineData;

  /// No description provided for @slide1Title.
  ///
  /// In en, this message translates to:
  /// **'Lose fat'**
  String get slide1Title;

  /// No description provided for @slide1Body.
  ///
  /// In en, this message translates to:
  /// **'With YOSA you can lose fat effortlessly, with numbers built around your body.'**
  String get slide1Body;

  /// No description provided for @slide2Title.
  ///
  /// In en, this message translates to:
  /// **'Build muscle'**
  String get slide2Title;

  /// No description provided for @slide2Body.
  ///
  /// In en, this message translates to:
  /// **'Get the protein and energy your training needs to build muscle.'**
  String get slide2Body;

  /// No description provided for @slide3Title.
  ///
  /// In en, this message translates to:
  /// **'Stay consistent'**
  String get slide3Title;

  /// No description provided for @slide3Body.
  ///
  /// In en, this message translates to:
  /// **'Build an organised lifestyle you can keep, without stress.'**
  String get slide3Body;

  /// No description provided for @usernameHint.
  ///
  /// In en, this message translates to:
  /// **'enter your username'**
  String get usernameHint;

  /// No description provided for @nameRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter your name'**
  String get nameRequired;

  /// No description provided for @questionGender.
  ///
  /// In en, this message translates to:
  /// **'What is your gender?'**
  String get questionGender;

  /// No description provided for @male.
  ///
  /// In en, this message translates to:
  /// **'Male'**
  String get male;

  /// No description provided for @female.
  ///
  /// In en, this message translates to:
  /// **'Female'**
  String get female;

  /// No description provided for @questionAge.
  ///
  /// In en, this message translates to:
  /// **'When were you born?'**
  String get questionAge;

  /// No description provided for @chooseBirthDate.
  ///
  /// In en, this message translates to:
  /// **'Choose your birth date'**
  String get chooseBirthDate;

  /// No description provided for @ageYears.
  ///
  /// In en, this message translates to:
  /// **'{age} years old'**
  String ageYears(String age);

  /// No description provided for @questionWeight.
  ///
  /// In en, this message translates to:
  /// **'What is your weight?'**
  String get questionWeight;

  /// No description provided for @weightKg.
  ///
  /// In en, this message translates to:
  /// **'Weight (kg)'**
  String get weightKg;

  /// No description provided for @questionHeight.
  ///
  /// In en, this message translates to:
  /// **'What is your height?'**
  String get questionHeight;

  /// No description provided for @heightCm.
  ///
  /// In en, this message translates to:
  /// **'Height (cm)'**
  String get heightCm;

  /// No description provided for @outOfRange.
  ///
  /// In en, this message translates to:
  /// **'Enter a number between {min} and {max}'**
  String outOfRange(String min, String max);

  /// No description provided for @questionActivity.
  ///
  /// In en, this message translates to:
  /// **'How active are you?'**
  String get questionActivity;

  /// No description provided for @activitySedentary.
  ///
  /// In en, this message translates to:
  /// **'Mostly sitting'**
  String get activitySedentary;

  /// No description provided for @activitySedentaryHint.
  ///
  /// In en, this message translates to:
  /// **'Little or no exercise'**
  String get activitySedentaryHint;

  /// No description provided for @activityLight.
  ///
  /// In en, this message translates to:
  /// **'Lightly active'**
  String get activityLight;

  /// No description provided for @activityLightHint.
  ///
  /// In en, this message translates to:
  /// **'Exercise 1–3 days a week'**
  String get activityLightHint;

  /// No description provided for @activityModerate.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get activityModerate;

  /// No description provided for @activityModerateHint.
  ///
  /// In en, this message translates to:
  /// **'Exercise 3–5 days a week'**
  String get activityModerateHint;

  /// No description provided for @activityVeryActive.
  ///
  /// In en, this message translates to:
  /// **'Very active'**
  String get activityVeryActive;

  /// No description provided for @activityVeryActiveHint.
  ///
  /// In en, this message translates to:
  /// **'Hard exercise 6–7 days a week'**
  String get activityVeryActiveHint;

  /// No description provided for @questionGoal.
  ///
  /// In en, this message translates to:
  /// **'What is your main goal?'**
  String get questionGoal;

  /// No description provided for @goalCut.
  ///
  /// In en, this message translates to:
  /// **'Lose weight & build muscle'**
  String get goalCut;

  /// No description provided for @goalCutHint.
  ///
  /// In en, this message translates to:
  /// **'Fat loss / body recomposition'**
  String get goalCutHint;

  /// No description provided for @goalBulk.
  ///
  /// In en, this message translates to:
  /// **'Gain weight & build muscle'**
  String get goalBulk;

  /// No description provided for @goalBulkHint.
  ///
  /// In en, this message translates to:
  /// **'Lean bulk'**
  String get goalBulkHint;

  /// No description provided for @questionMeals.
  ///
  /// In en, this message translates to:
  /// **'How many meals a day do you prefer?'**
  String get questionMeals;

  /// No description provided for @mealsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} meals'**
  String mealsCount(String count);

  /// No description provided for @teenNotice.
  ///
  /// In en, this message translates to:
  /// **'Under 18, YOSA keeps your calories at maintenance to support your growth.'**
  String get teenNotice;

  /// No description provided for @food.
  ///
  /// In en, this message translates to:
  /// **'FOOD'**
  String get food;

  /// No description provided for @gym.
  ///
  /// In en, this message translates to:
  /// **'GYM'**
  String get gym;

  /// No description provided for @tapToEnter.
  ///
  /// In en, this message translates to:
  /// **'tap to enter'**
  String get tapToEnter;

  /// No description provided for @comingSoon.
  ///
  /// In en, this message translates to:
  /// **'coming soon..'**
  String get comingSoon;

  /// No description provided for @gymTitle.
  ///
  /// In en, this message translates to:
  /// **'Workouts are coming'**
  String get gymTitle;

  /// No description provided for @gymBody.
  ///
  /// In en, this message translates to:
  /// **'The gym module is being built. Your nutrition plan is ready now.'**
  String get gymBody;

  /// No description provided for @intro1Title.
  ///
  /// In en, this message translates to:
  /// **'Calories are your fuel'**
  String get intro1Title;

  /// No description provided for @intro1Body.
  ///
  /// In en, this message translates to:
  /// **'Eat less than you burn to lose fat. Eat a little more to gain muscle and weight.'**
  String get intro1Body;

  /// No description provided for @intro2Title.
  ///
  /// In en, this message translates to:
  /// **'Protein'**
  String get intro2Title;

  /// No description provided for @intro2Body.
  ///
  /// In en, this message translates to:
  /// **'Repairs and builds muscle, and keeps you full. Every athlete needs enough of it.'**
  String get intro2Body;

  /// No description provided for @intro3Title.
  ///
  /// In en, this message translates to:
  /// **'Carbs'**
  String get intro3Title;

  /// No description provided for @intro3Body.
  ///
  /// In en, this message translates to:
  /// **'Your main energy for training and daily life.'**
  String get intro3Body;

  /// No description provided for @intro4Title.
  ///
  /// In en, this message translates to:
  /// **'Fats'**
  String get intro4Title;

  /// No description provided for @intro4Body.
  ///
  /// In en, this message translates to:
  /// **'Support hormones and health. A moderate amount goes a long way.'**
  String get intro4Body;

  /// No description provided for @intro5Title.
  ///
  /// In en, this message translates to:
  /// **'Tracking made simple'**
  String get intro5Title;

  /// No description provided for @intro5Body.
  ///
  /// In en, this message translates to:
  /// **'Pick your foods, weigh them, and YOSA does the maths.'**
  String get intro5Body;

  /// No description provided for @tabHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get tabHome;

  /// No description provided for @tabMeals.
  ///
  /// In en, this message translates to:
  /// **'Your Meals'**
  String get tabMeals;

  /// No description provided for @tabProgress.
  ///
  /// In en, this message translates to:
  /// **'Goal & Progress'**
  String get tabProgress;

  /// No description provided for @today.
  ///
  /// In en, this message translates to:
  /// **'TODAY'**
  String get today;

  /// No description provided for @targetKcal.
  ///
  /// In en, this message translates to:
  /// **'kcal target'**
  String get targetKcal;

  /// No description provided for @eatenValue.
  ///
  /// In en, this message translates to:
  /// **'{value} eaten'**
  String eatenValue(String value);

  /// No description provided for @calorieDeficit.
  ///
  /// In en, this message translates to:
  /// **'your calorie deficit'**
  String get calorieDeficit;

  /// No description provided for @calorieSurplus.
  ///
  /// In en, this message translates to:
  /// **'your calorie surplus'**
  String get calorieSurplus;

  /// No description provided for @calorieMaintenance.
  ///
  /// In en, this message translates to:
  /// **'your daily calories'**
  String get calorieMaintenance;

  /// No description provided for @adjustedToday.
  ///
  /// In en, this message translates to:
  /// **'Adjusted today: {value} kcal'**
  String adjustedToday(String value);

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

  /// No description provided for @fat.
  ///
  /// In en, this message translates to:
  /// **'Fat'**
  String get fat;

  /// No description provided for @proteinShort.
  ///
  /// In en, this message translates to:
  /// **'P'**
  String get proteinShort;

  /// No description provided for @carbsShort.
  ///
  /// In en, this message translates to:
  /// **'C'**
  String get carbsShort;

  /// No description provided for @fatShort.
  ///
  /// In en, this message translates to:
  /// **'F'**
  String get fatShort;

  /// No description provided for @water.
  ///
  /// In en, this message translates to:
  /// **'Water'**
  String get water;

  /// No description provided for @waterOfTarget.
  ///
  /// In en, this message translates to:
  /// **'of {target} ml'**
  String waterOfTarget(String target);

  /// No description provided for @largeBottle.
  ///
  /// In en, this message translates to:
  /// **'Large bottle'**
  String get largeBottle;

  /// No description provided for @smallBottle.
  ///
  /// In en, this message translates to:
  /// **'Small bottle'**
  String get smallBottle;

  /// No description provided for @smallCup.
  ///
  /// In en, this message translates to:
  /// **'Small cup'**
  String get smallCup;

  /// No description provided for @todaysMeals.
  ///
  /// In en, this message translates to:
  /// **'Today\'s meals'**
  String get todaysMeals;

  /// No description provided for @options.
  ///
  /// In en, this message translates to:
  /// **'Options'**
  String get options;

  /// No description provided for @ateIt.
  ///
  /// In en, this message translates to:
  /// **'Ate it'**
  String get ateIt;

  /// No description provided for @eaten.
  ///
  /// In en, this message translates to:
  /// **'Eaten'**
  String get eaten;

  /// No description provided for @addFood.
  ///
  /// In en, this message translates to:
  /// **'Add food'**
  String get addFood;

  /// No description provided for @loggedFood.
  ///
  /// In en, this message translates to:
  /// **'Logged today'**
  String get loggedFood;

  /// No description provided for @nothingLogged.
  ///
  /// In en, this message translates to:
  /// **'Nothing logged yet.'**
  String get nothingLogged;

  /// No description provided for @setUpMeals.
  ///
  /// In en, this message translates to:
  /// **'Set up your meals'**
  String get setUpMeals;

  /// No description provided for @finishDay.
  ///
  /// In en, this message translates to:
  /// **'Finish day'**
  String get finishDay;

  /// No description provided for @dayFinished.
  ///
  /// In en, this message translates to:
  /// **'Day finished'**
  String get dayFinished;

  /// No description provided for @dayFinishedOnTarget.
  ///
  /// In en, this message translates to:
  /// **'You are on target. No changes needed.'**
  String get dayFinishedOnTarget;

  /// No description provided for @dayFinishedForgiven.
  ///
  /// In en, this message translates to:
  /// **'Nothing to change. Keep going tomorrow.'**
  String get dayFinishedForgiven;

  /// No description provided for @confirmLowTitle.
  ///
  /// In en, this message translates to:
  /// **'That is very little'**
  String get confirmLowTitle;

  /// No description provided for @confirmLowBody.
  ///
  /// In en, this message translates to:
  /// **'Did you log everything you ate today?'**
  String get confirmLowBody;

  /// No description provided for @yesFinish.
  ///
  /// In en, this message translates to:
  /// **'Yes, finish'**
  String get yesFinish;

  /// No description provided for @nothingToFinish.
  ///
  /// In en, this message translates to:
  /// **'Log what you ate before finishing the day.'**
  String get nothingToFinish;

  /// No description provided for @suggestionWaiting.
  ///
  /// In en, this message translates to:
  /// **'You have a balance suggestion'**
  String get suggestionWaiting;

  /// No description provided for @review.
  ///
  /// In en, this message translates to:
  /// **'Review'**
  String get review;

  /// No description provided for @pendingSync.
  ///
  /// In en, this message translates to:
  /// **'Waiting to sync'**
  String get pendingSync;

  /// No description provided for @mealBreakfast.
  ///
  /// In en, this message translates to:
  /// **'Breakfast'**
  String get mealBreakfast;

  /// No description provided for @mealLunch.
  ///
  /// In en, this message translates to:
  /// **'Lunch'**
  String get mealLunch;

  /// No description provided for @mealDinner.
  ///
  /// In en, this message translates to:
  /// **'Dinner'**
  String get mealDinner;

  /// No description provided for @mealSnack.
  ///
  /// In en, this message translates to:
  /// **'Snack'**
  String get mealSnack;

  /// No description provided for @yourMeals.
  ///
  /// In en, this message translates to:
  /// **'YOUR MEALS'**
  String get yourMeals;

  /// No description provided for @tapToSetUp.
  ///
  /// In en, this message translates to:
  /// **'Tap to set up'**
  String get tapToSetUp;

  /// No description provided for @remainingBudget.
  ///
  /// In en, this message translates to:
  /// **'Remaining today'**
  String get remainingBudget;

  /// No description provided for @slightlyOver.
  ///
  /// In en, this message translates to:
  /// **'Slightly over on {macros}'**
  String slightlyOver(String macros);

  /// No description provided for @overOn.
  ///
  /// In en, this message translates to:
  /// **'Too much {macros}'**
  String overOn(String macros);

  /// No description provided for @calories.
  ///
  /// In en, this message translates to:
  /// **'Calories'**
  String get calories;

  /// No description provided for @mealNumber.
  ///
  /// In en, this message translates to:
  /// **'Meal {number}'**
  String mealNumber(String number);

  /// No description provided for @emptyMeal.
  ///
  /// In en, this message translates to:
  /// **'No food yet. Add something.'**
  String get emptyMeal;

  /// No description provided for @saveMeal.
  ///
  /// In en, this message translates to:
  /// **'Save meal'**
  String get saveMeal;

  /// No description provided for @customPlanTitle.
  ///
  /// In en, this message translates to:
  /// **'Done-for-you plan'**
  String get customPlanTitle;

  /// No description provided for @customPlanBody.
  ///
  /// In en, this message translates to:
  /// **'A full plan built around the foods you enjoy.'**
  String get customPlanBody;

  /// No description provided for @searchFood.
  ///
  /// In en, this message translates to:
  /// **'Search food'**
  String get searchFood;

  /// No description provided for @allCategories.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get allCategories;

  /// No description provided for @categoryGrains.
  ///
  /// In en, this message translates to:
  /// **'Grains'**
  String get categoryGrains;

  /// No description provided for @categoryBread.
  ///
  /// In en, this message translates to:
  /// **'Bread'**
  String get categoryBread;

  /// No description provided for @categoryProtein.
  ///
  /// In en, this message translates to:
  /// **'Protein'**
  String get categoryProtein;

  /// No description provided for @categoryLegumes.
  ///
  /// In en, this message translates to:
  /// **'Legumes'**
  String get categoryLegumes;

  /// No description provided for @categoryDairy.
  ///
  /// In en, this message translates to:
  /// **'Dairy'**
  String get categoryDairy;

  /// No description provided for @categoryFruit.
  ///
  /// In en, this message translates to:
  /// **'Fruit'**
  String get categoryFruit;

  /// No description provided for @categoryVegetables.
  ///
  /// In en, this message translates to:
  /// **'Vegetables'**
  String get categoryVegetables;

  /// No description provided for @categoryFats.
  ///
  /// In en, this message translates to:
  /// **'Fats'**
  String get categoryFats;

  /// No description provided for @categorySweets.
  ///
  /// In en, this message translates to:
  /// **'Sweets'**
  String get categorySweets;

  /// No description provided for @categorySnacks.
  ///
  /// In en, this message translates to:
  /// **'Nuts'**
  String get categorySnacks;

  /// No description provided for @categoryDrinks.
  ///
  /// In en, this message translates to:
  /// **'Drinks'**
  String get categoryDrinks;

  /// No description provided for @categoryDishes.
  ///
  /// In en, this message translates to:
  /// **'Dishes'**
  String get categoryDishes;

  /// No description provided for @per100g.
  ///
  /// In en, this message translates to:
  /// **'{kcal} kcal per 100 g'**
  String per100g(String kcal);

  /// No description provided for @noResults.
  ///
  /// In en, this message translates to:
  /// **'No food found.'**
  String get noResults;

  /// No description provided for @addCustomFood.
  ///
  /// In en, this message translates to:
  /// **'Add your own food'**
  String get addCustomFood;

  /// No description provided for @foodName.
  ///
  /// In en, this message translates to:
  /// **'Food name'**
  String get foodName;

  /// No description provided for @kcalPer100.
  ///
  /// In en, this message translates to:
  /// **'Calories per 100 g'**
  String get kcalPer100;

  /// No description provided for @proteinPer100.
  ///
  /// In en, this message translates to:
  /// **'Protein per 100 g'**
  String get proteinPer100;

  /// No description provided for @carbsPer100.
  ///
  /// In en, this message translates to:
  /// **'Carbs per 100 g'**
  String get carbsPer100;

  /// No description provided for @fatPer100.
  ///
  /// In en, this message translates to:
  /// **'Fat per 100 g'**
  String get fatPer100;

  /// No description provided for @weightGrams.
  ///
  /// In en, this message translates to:
  /// **'Weight (grams)'**
  String get weightGrams;

  /// No description provided for @beforeCooking.
  ///
  /// In en, this message translates to:
  /// **'Before cooking'**
  String get beforeCooking;

  /// No description provided for @afterCooking.
  ///
  /// In en, this message translates to:
  /// **'After cooking'**
  String get afterCooking;

  /// No description provided for @cookingHelper.
  ///
  /// In en, this message translates to:
  /// **'Pick the state you weighed the food in: before or after cooking. Not sure? Weighing after cooking is the more common case.'**
  String get cookingHelper;

  /// No description provided for @enterWeight.
  ///
  /// In en, this message translates to:
  /// **'Enter a weight between 1 and 5000 g'**
  String get enterWeight;

  /// No description provided for @chooseState.
  ///
  /// In en, this message translates to:
  /// **'Choose before or after cooking'**
  String get chooseState;

  /// No description provided for @customNeedsConnection.
  ///
  /// In en, this message translates to:
  /// **'Adding your own food needs a connection.'**
  String get customNeedsConnection;

  /// No description provided for @adjustTitle.
  ///
  /// In en, this message translates to:
  /// **'Balance suggestion'**
  String get adjustTitle;

  /// No description provided for @adjustSurplusIntro.
  ///
  /// In en, this message translates to:
  /// **'You ate {value} kcal over. Here is a gentle way to balance it.'**
  String adjustSurplusIntro(String value);

  /// No description provided for @adjustDeficitIntro.
  ///
  /// In en, this message translates to:
  /// **'You have {value} kcal to spare. You can add them back.'**
  String adjustDeficitIntro(String value);

  /// No description provided for @adjustCancelIntro.
  ///
  /// In en, this message translates to:
  /// **'You are back on track. You can drop the remaining changes.'**
  String get adjustCancelIntro;

  /// No description provided for @forgivenNote.
  ///
  /// In en, this message translates to:
  /// **'{value} kcal are not being corrected, to keep your days safe. That is fine.'**
  String forgivenNote(String value);

  /// No description provided for @dayOffset.
  ///
  /// In en, this message translates to:
  /// **'Day {number}'**
  String dayOffset(String number);

  /// No description provided for @noChangeThisDay.
  ///
  /// In en, this message translates to:
  /// **'No change'**
  String get noChangeThisDay;

  /// No description provided for @caloriesOnly.
  ///
  /// In en, this message translates to:
  /// **'{value} kcal from your target'**
  String caloriesOnly(String value);

  /// No description provided for @changeGrams.
  ///
  /// In en, this message translates to:
  /// **'{food}: {from} g → {to} g'**
  String changeGrams(String food, String from, String to);

  /// No description provided for @changePieces.
  ///
  /// In en, this message translates to:
  /// **'{food}: {from} → {to} pieces'**
  String changePieces(String food, String from, String to);

  /// No description provided for @approved.
  ///
  /// In en, this message translates to:
  /// **'Approved. Your next days are updated.'**
  String get approved;

  /// No description provided for @adjustNeedsPlan.
  ///
  /// In en, this message translates to:
  /// **'Set up all your meals to see food-by-food changes.'**
  String get adjustNeedsPlan;

  /// No description provided for @tutorialHook.
  ///
  /// In en, this message translates to:
  /// **'Your meals are set. But what if today you eat more or less than your target?'**
  String get tutorialHook;

  /// No description provided for @tutorialExplain.
  ///
  /// In en, this message translates to:
  /// **'No need to worry. YOSA suggests how to balance it over the next 4 days. You decide.'**
  String get tutorialExplain;

  /// No description provided for @tutorialExample1.
  ///
  /// In en, this message translates to:
  /// **'You ate {eaten} kcal today. Your target was {target} kcal.'**
  String tutorialExample1(String eaten, String target);

  /// No description provided for @tutorialExample2.
  ///
  /// In en, this message translates to:
  /// **'That is +{surplus} kcal. Here is a gentle way to handle it, without you feeling much of a difference.'**
  String tutorialExample2(String surplus);

  /// No description provided for @tutorialExample3.
  ///
  /// In en, this message translates to:
  /// **'With your own meals, it could look like this:'**
  String get tutorialExample3;

  /// No description provided for @tutorialTap.
  ///
  /// In en, this message translates to:
  /// **'Tap to continue'**
  String get tutorialTap;

  /// No description provided for @premium.
  ///
  /// In en, this message translates to:
  /// **'Premium'**
  String get premium;

  /// No description provided for @premiumSwapTitle.
  ///
  /// In en, this message translates to:
  /// **'Meal swaps are coming'**
  String get premiumSwapTitle;

  /// No description provided for @premiumSwapBody.
  ///
  /// In en, this message translates to:
  /// **'Swap any meal for one with matching calories and macros. This will be part of Premium.'**
  String get premiumSwapBody;

  /// No description provided for @premiumPlanTitle.
  ///
  /// In en, this message translates to:
  /// **'Custom plans are coming'**
  String get premiumPlanTitle;

  /// No description provided for @premiumPlanBody.
  ///
  /// In en, this message translates to:
  /// **'Subscribers will get a meal plan built around the foods they enjoy.'**
  String get premiumPlanBody;

  /// No description provided for @alternativesTitle.
  ///
  /// In en, this message translates to:
  /// **'Equivalent meals'**
  String get alternativesTitle;

  /// No description provided for @noAlternatives.
  ///
  /// In en, this message translates to:
  /// **'No close match for this meal yet.'**
  String get noAlternatives;

  /// No description provided for @useThisMeal.
  ///
  /// In en, this message translates to:
  /// **'Use this meal'**
  String get useThisMeal;

  /// No description provided for @goalAndProgress.
  ///
  /// In en, this message translates to:
  /// **'Goal & Progress'**
  String get goalAndProgress;

  /// No description provided for @yourGoal.
  ///
  /// In en, this message translates to:
  /// **'Your goal'**
  String get yourGoal;

  /// No description provided for @dailyCalories.
  ///
  /// In en, this message translates to:
  /// **'Daily calories'**
  String get dailyCalories;

  /// No description provided for @dailyWater.
  ///
  /// In en, this message translates to:
  /// **'Daily water'**
  String get dailyWater;

  /// No description provided for @editProfile.
  ///
  /// In en, this message translates to:
  /// **'Edit my details'**
  String get editProfile;

  /// No description provided for @weeklyReport.
  ///
  /// In en, this message translates to:
  /// **'Weekly report'**
  String get weeklyReport;

  /// No description provided for @adjustmentHistory.
  ///
  /// In en, this message translates to:
  /// **'Balance history'**
  String get adjustmentHistory;

  /// No description provided for @noAdjustments.
  ///
  /// In en, this message translates to:
  /// **'No suggestions yet.'**
  String get noAdjustments;

  /// No description provided for @statusPending.
  ///
  /// In en, this message translates to:
  /// **'Waiting for you'**
  String get statusPending;

  /// No description provided for @statusApproved.
  ///
  /// In en, this message translates to:
  /// **'Approved'**
  String get statusApproved;

  /// No description provided for @statusRejected.
  ///
  /// In en, this message translates to:
  /// **'Declined'**
  String get statusRejected;

  /// No description provided for @statusExpired.
  ///
  /// In en, this message translates to:
  /// **'Expired'**
  String get statusExpired;

  /// No description provided for @statusReverted.
  ///
  /// In en, this message translates to:
  /// **'Undone'**
  String get statusReverted;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @arabicDigits.
  ///
  /// In en, this message translates to:
  /// **'Use Arabic digits'**
  String get arabicDigits;

  /// No description provided for @deleteData.
  ///
  /// In en, this message translates to:
  /// **'Delete my account and data'**
  String get deleteData;

  /// No description provided for @deleteConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete everything?'**
  String get deleteConfirmTitle;

  /// No description provided for @deleteConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'Your profile, meals and history will be removed. This cannot be undone.'**
  String get deleteConfirmBody;

  /// No description provided for @disclaimer.
  ///
  /// In en, this message translates to:
  /// **'YOSA gives general guidance, not medical advice.'**
  String get disclaimer;

  /// No description provided for @weekAverage.
  ///
  /// In en, this message translates to:
  /// **'Daily average'**
  String get weekAverage;

  /// No description provided for @daysLogged.
  ///
  /// In en, this message translates to:
  /// **'{count} of 7 days logged'**
  String daysLogged(String count);

  /// No description provided for @weekTotal.
  ///
  /// In en, this message translates to:
  /// **'Week total'**
  String get weekTotal;

  /// No description provided for @versusTarget.
  ///
  /// In en, this message translates to:
  /// **'{eaten} of {target} kcal on logged days'**
  String versusTarget(String eaten, String target);

  /// No description provided for @previousWeek.
  ///
  /// In en, this message translates to:
  /// **'Previous week'**
  String get previousWeek;

  /// No description provided for @nextWeek.
  ///
  /// In en, this message translates to:
  /// **'Next week'**
  String get nextWeek;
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
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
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
