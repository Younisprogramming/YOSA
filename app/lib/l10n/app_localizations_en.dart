// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'YOSA';

  @override
  String get tagline => 'Science-Based Fitness & Nutrition';

  @override
  String get otherLanguage => 'العربية';

  @override
  String get continueLabel => 'Continue';

  @override
  String get next => 'Next';

  @override
  String get back => 'Back';

  @override
  String get skip => 'Skip';

  @override
  String get getStarted => 'Get started';

  @override
  String get save => 'Save';

  @override
  String get cancel => 'Cancel';

  @override
  String get delete => 'Delete';

  @override
  String get edit => 'EDIT';

  @override
  String get add => 'Add';

  @override
  String get undo => 'Undo';

  @override
  String get retry => 'Try again';

  @override
  String get approve => 'Approve';

  @override
  String get notNow => 'Not now';

  @override
  String get close => 'Close';

  @override
  String gramsValue(String value) {
    return '$value g';
  }

  @override
  String kcalValue(String value) {
    return '$value kcal';
  }

  @override
  String mlValue(String value) {
    return '$value ml';
  }

  @override
  String macrosLine(String protein, String carbs, String fat) {
    return 'P $protein · C $carbs · F $fat';
  }

  @override
  String get errorNetwork =>
      'No connection. Check your internet and try again.';

  @override
  String get errorGeneric => 'Something went wrong. Please try again.';

  @override
  String get errorAgeNotAllowed => 'YOSA is for ages 13 and up.';

  @override
  String get errorBudgetExceeded => 'This plan is over your daily budget.';

  @override
  String get errorInvalidDate => 'That date cannot be logged.';

  @override
  String get offlineSaved =>
      'Saved offline. It will sync when you are back online.';

  @override
  String get offlineData => 'You are offline. Showing saved data.';

  @override
  String get slide1Title => 'Lose fat';

  @override
  String get slide1Body =>
      'With YOSA you can lose fat effortlessly, with numbers built around your body.';

  @override
  String get slide2Title => 'Build muscle';

  @override
  String get slide2Body =>
      'Get the protein and energy your training needs to build muscle.';

  @override
  String get slide3Title => 'Stay consistent';

  @override
  String get slide3Body =>
      'Build an organised lifestyle you can keep, without stress.';

  @override
  String get usernameHint => 'enter your username';

  @override
  String get nameRequired => 'Please enter your name';

  @override
  String get questionGender => 'What is your gender?';

  @override
  String get male => 'Male';

  @override
  String get female => 'Female';

  @override
  String get questionAge => 'When were you born?';

  @override
  String get chooseBirthDate => 'Choose your birth date';

  @override
  String ageYears(String age) {
    return '$age years old';
  }

  @override
  String get questionWeight => 'What is your weight?';

  @override
  String get weightKg => 'Weight (kg)';

  @override
  String get questionHeight => 'What is your height?';

  @override
  String get heightCm => 'Height (cm)';

  @override
  String outOfRange(String min, String max) {
    return 'Enter a number between $min and $max';
  }

  @override
  String get questionActivity => 'How active are you?';

  @override
  String get activitySedentary => 'Mostly sitting';

  @override
  String get activitySedentaryHint => 'Little or no exercise';

  @override
  String get activityLight => 'Lightly active';

  @override
  String get activityLightHint => 'Exercise 1–3 days a week';

  @override
  String get activityModerate => 'Active';

  @override
  String get activityModerateHint => 'Exercise 3–5 days a week';

  @override
  String get activityVeryActive => 'Very active';

  @override
  String get activityVeryActiveHint => 'Hard exercise 6–7 days a week';

  @override
  String get questionGoal => 'What is your main goal?';

  @override
  String get goalCut => 'Lose weight & build muscle';

  @override
  String get goalCutHint => 'Fat loss / body recomposition';

  @override
  String get goalBulk => 'Gain weight & build muscle';

  @override
  String get goalBulkHint => 'Lean bulk';

  @override
  String get questionMeals => 'How many meals a day do you prefer?';

  @override
  String mealsCount(String count) {
    return '$count meals';
  }

  @override
  String get teenNotice =>
      'Under 18, YOSA keeps your calories at maintenance to support your growth.';

  @override
  String get food => 'FOOD';

  @override
  String get gym => 'GYM';

  @override
  String get tapToEnter => 'tap to enter';

  @override
  String get comingSoon => 'coming soon..';

  @override
  String get gymTitle => 'Workouts are coming';

  @override
  String get gymBody =>
      'The gym module is being built. Your nutrition plan is ready now.';

  @override
  String get intro1Title => 'Calories are your fuel';

  @override
  String get intro1Body =>
      'Eat less than you burn to lose fat. Eat a little more to gain muscle and weight.';

  @override
  String get intro2Title => 'Protein';

  @override
  String get intro2Body =>
      'Repairs and builds muscle, and keeps you full. Every athlete needs enough of it.';

  @override
  String get intro3Title => 'Carbs';

  @override
  String get intro3Body => 'Your main energy for training and daily life.';

  @override
  String get intro4Title => 'Fats';

  @override
  String get intro4Body =>
      'Support hormones and health. A moderate amount goes a long way.';

  @override
  String get intro5Title => 'Tracking made simple';

  @override
  String get intro5Body =>
      'Pick your foods, weigh them, and YOSA does the maths.';

  @override
  String get tabHome => 'Home';

  @override
  String get tabMeals => 'Your Meals';

  @override
  String get tabProgress => 'Goal & Progress';

  @override
  String get today => 'TODAY';

  @override
  String get targetKcal => 'kcal target';

  @override
  String eatenValue(String value) {
    return '$value eaten';
  }

  @override
  String get calorieDeficit => 'your calorie deficit';

  @override
  String get calorieSurplus => 'your calorie surplus';

  @override
  String get calorieMaintenance => 'your daily calories';

  @override
  String adjustedToday(String value) {
    return 'Adjusted today: $value kcal';
  }

  @override
  String get protein => 'Protein';

  @override
  String get carbs => 'Carbs';

  @override
  String get fat => 'Fat';

  @override
  String get proteinShort => 'P';

  @override
  String get carbsShort => 'C';

  @override
  String get fatShort => 'F';

  @override
  String get water => 'Water';

  @override
  String waterOfTarget(String target) {
    return 'of $target ml';
  }

  @override
  String get largeBottle => 'Large bottle';

  @override
  String get smallBottle => 'Small bottle';

  @override
  String get smallCup => 'Small cup';

  @override
  String get todaysMeals => 'Today\'s meals';

  @override
  String get options => 'Options';

  @override
  String get ateIt => 'Ate it';

  @override
  String get eaten => 'Eaten';

  @override
  String get addFood => 'Add food';

  @override
  String get loggedFood => 'Logged today';

  @override
  String get nothingLogged => 'Nothing logged yet.';

  @override
  String get setUpMeals => 'Set up your meals';

  @override
  String get finishDay => 'Finish day';

  @override
  String get dayFinished => 'Day finished';

  @override
  String get dayFinishedOnTarget => 'You are on target. No changes needed.';

  @override
  String get dayFinishedForgiven => 'Nothing to change. Keep going tomorrow.';

  @override
  String get confirmLowTitle => 'That is very little';

  @override
  String get confirmLowBody => 'Did you log everything you ate today?';

  @override
  String get yesFinish => 'Yes, finish';

  @override
  String get nothingToFinish => 'Log what you ate before finishing the day.';

  @override
  String get suggestionWaiting => 'You have a balance suggestion';

  @override
  String get review => 'Review';

  @override
  String get pendingSync => 'Waiting to sync';

  @override
  String get mealBreakfast => 'Breakfast';

  @override
  String get mealLunch => 'Lunch';

  @override
  String get mealDinner => 'Dinner';

  @override
  String get mealSnack => 'Snack';

  @override
  String get yourMeals => 'YOUR MEALS';

  @override
  String get tapToSetUp => 'Tap to set up';

  @override
  String get remainingBudget => 'Remaining today';

  @override
  String slightlyOver(String macros) {
    return 'Slightly over on $macros';
  }

  @override
  String overOn(String macros) {
    return 'Too much $macros';
  }

  @override
  String get calories => 'Calories';

  @override
  String mealNumber(String number) {
    return 'Meal $number';
  }

  @override
  String get emptyMeal => 'No food yet. Add something.';

  @override
  String get saveMeal => 'Save meal';

  @override
  String get customPlanTitle => 'Done-for-you plan';

  @override
  String get customPlanBody => 'A full plan built around the foods you enjoy.';

  @override
  String get searchFood => 'Search food';

  @override
  String get allCategories => 'All';

  @override
  String get categoryGrains => 'Grains';

  @override
  String get categoryBread => 'Bread';

  @override
  String get categoryProtein => 'Protein';

  @override
  String get categoryLegumes => 'Legumes';

  @override
  String get categoryDairy => 'Dairy';

  @override
  String get categoryFruit => 'Fruit';

  @override
  String get categoryVegetables => 'Vegetables';

  @override
  String get categoryFats => 'Fats';

  @override
  String get categorySweets => 'Sweets';

  @override
  String get categorySnacks => 'Nuts';

  @override
  String get categoryDrinks => 'Drinks';

  @override
  String get categoryDishes => 'Dishes';

  @override
  String per100g(String kcal) {
    return '$kcal kcal per 100 g';
  }

  @override
  String get noResults => 'No food found.';

  @override
  String get addCustomFood => 'Add your own food';

  @override
  String get foodName => 'Food name';

  @override
  String get kcalPer100 => 'Calories per 100 g';

  @override
  String get proteinPer100 => 'Protein per 100 g';

  @override
  String get carbsPer100 => 'Carbs per 100 g';

  @override
  String get fatPer100 => 'Fat per 100 g';

  @override
  String get weightGrams => 'Weight (grams)';

  @override
  String get beforeCooking => 'Before cooking';

  @override
  String get afterCooking => 'After cooking';

  @override
  String get cookingHelper =>
      'Pick the state you weighed the food in: before or after cooking. Not sure? Weighing after cooking is the more common case.';

  @override
  String get enterWeight => 'Enter a weight between 1 and 5000 g';

  @override
  String get chooseState => 'Choose before or after cooking';

  @override
  String get customNeedsConnection =>
      'Adding your own food needs a connection.';

  @override
  String get adjustTitle => 'Balance suggestion';

  @override
  String adjustSurplusIntro(String value) {
    return 'You ate $value kcal over. Here is a gentle way to balance it.';
  }

  @override
  String adjustDeficitIntro(String value) {
    return 'You have $value kcal to spare. You can add them back.';
  }

  @override
  String get adjustCancelIntro =>
      'You are back on track. You can drop the remaining changes.';

  @override
  String forgivenNote(String value) {
    return '$value kcal are not being corrected, to keep your days safe. That is fine.';
  }

  @override
  String dayOffset(String number) {
    return 'Day $number';
  }

  @override
  String get noChangeThisDay => 'No change';

  @override
  String caloriesOnly(String value) {
    return '$value kcal from your target';
  }

  @override
  String changeGrams(String food, String from, String to) {
    return '$food: $from g → $to g';
  }

  @override
  String changePieces(String food, String from, String to) {
    return '$food: $from → $to pieces';
  }

  @override
  String get approved => 'Approved. Your next days are updated.';

  @override
  String get adjustNeedsPlan =>
      'Set up all your meals to see food-by-food changes.';

  @override
  String get tutorialHook =>
      'Your meals are set. But what if today you eat more or less than your target?';

  @override
  String get tutorialExplain =>
      'No need to worry. YOSA suggests how to balance it over the next 4 days. You decide.';

  @override
  String tutorialExample1(String eaten, String target) {
    return 'You ate $eaten kcal today. Your target was $target kcal.';
  }

  @override
  String tutorialExample2(String surplus) {
    return 'That is +$surplus kcal. Here is a gentle way to handle it, without you feeling much of a difference.';
  }

  @override
  String get tutorialExample3 =>
      'With your own meals, it could look like this:';

  @override
  String get tutorialTap => 'Tap to continue';

  @override
  String get premium => 'Premium';

  @override
  String get premiumSwapTitle => 'Meal swaps are coming';

  @override
  String get premiumSwapBody =>
      'Swap any meal for one with matching calories and macros. This will be part of Premium.';

  @override
  String get premiumPlanTitle => 'Custom plans are coming';

  @override
  String get premiumPlanBody =>
      'Subscribers will get a meal plan built around the foods they enjoy.';

  @override
  String get alternativesTitle => 'Equivalent meals';

  @override
  String get noAlternatives => 'No close match for this meal yet.';

  @override
  String get useThisMeal => 'Use this meal';

  @override
  String get goalAndProgress => 'Goal & Progress';

  @override
  String get yourGoal => 'Your goal';

  @override
  String get dailyCalories => 'Daily calories';

  @override
  String get dailyWater => 'Daily water';

  @override
  String get editProfile => 'Edit my details';

  @override
  String get weeklyReport => 'Weekly report';

  @override
  String get adjustmentHistory => 'Balance history';

  @override
  String get noAdjustments => 'No suggestions yet.';

  @override
  String get statusPending => 'Waiting for you';

  @override
  String get statusApproved => 'Approved';

  @override
  String get statusRejected => 'Declined';

  @override
  String get statusExpired => 'Expired';

  @override
  String get statusReverted => 'Undone';

  @override
  String get settings => 'Settings';

  @override
  String get language => 'Language';

  @override
  String get arabicDigits => 'Use Arabic digits';

  @override
  String get deleteData => 'Delete my account and data';

  @override
  String get deleteConfirmTitle => 'Delete everything?';

  @override
  String get deleteConfirmBody =>
      'Your profile, meals and history will be removed. This cannot be undone.';

  @override
  String get disclaimer => 'YOSA gives general guidance, not medical advice.';

  @override
  String get weekAverage => 'Daily average';

  @override
  String daysLogged(String count) {
    return '$count of 7 days logged';
  }

  @override
  String get weekTotal => 'Week total';

  @override
  String versusTarget(String eaten, String target) {
    return '$eaten of $target kcal on logged days';
  }

  @override
  String get previousWeek => 'Previous week';

  @override
  String get nextWeek => 'Next week';
}
