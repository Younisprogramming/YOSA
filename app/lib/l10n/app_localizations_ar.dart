// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appName => 'يوسا';

  @override
  String get tagline => 'لياقة وتغذية على أسس علمية';

  @override
  String get otherLanguage => 'English';

  @override
  String get continueLabel => 'متابعة';

  @override
  String get next => 'التالي';

  @override
  String get back => 'رجوع';

  @override
  String get skip => 'تخطي';

  @override
  String get getStarted => 'ابدأ الآن';

  @override
  String get save => 'حفظ';

  @override
  String get cancel => 'إلغاء';

  @override
  String get delete => 'حذف';

  @override
  String get edit => 'تعديل';

  @override
  String get add => 'إضافة';

  @override
  String get undo => 'تراجع';

  @override
  String get retry => 'حاول مرة أخرى';

  @override
  String get approve => 'موافق';

  @override
  String get notNow => 'ليس الآن';

  @override
  String get close => 'إغلاق';

  @override
  String gramsValue(String value) {
    return '$value جم';
  }

  @override
  String kcalValue(String value) {
    return '$value سعرة';
  }

  @override
  String mlValue(String value) {
    return '$value مل';
  }

  @override
  String macrosLine(String protein, String carbs, String fat) {
    return 'بروتين $protein · كارب $carbs · دهون $fat';
  }

  @override
  String get errorNetwork => 'لا يوجد اتصال. تأكد من الإنترنت وحاول مرة أخرى.';

  @override
  String get errorGeneric => 'حدث خطأ. حاول مرة أخرى.';

  @override
  String get errorAgeNotAllowed => 'تطبيق يوسا لمن هم 13 سنة فأكبر.';

  @override
  String get errorBudgetExceeded => 'هذه الخطة تتجاوز ميزانيتك اليومية.';

  @override
  String get errorInvalidDate => 'لا يمكن التسجيل في هذا التاريخ.';

  @override
  String get offlineSaved =>
      'تم الحفظ دون اتصال. ستتم المزامنة عند عودة الإنترنت.';

  @override
  String get offlineData => 'أنت غير متصل. نعرض البيانات المحفوظة.';

  @override
  String get slide1Title => 'اخسر الدهون';

  @override
  String get slide1Body =>
      'مع يوسا تخسر الدهون بسهولة، بأرقام محسوبة على جسمك أنت.';

  @override
  String get slide2Title => 'ابنِ العضلات';

  @override
  String get slide2Body =>
      'احصل على البروتين والطاقة التي يحتاجها تمرينك لبناء العضلات.';

  @override
  String get slide3Title => 'التزم بسهولة';

  @override
  String get slide3Body =>
      'ابنِ أسلوب حياة منظمًا تستطيع الاستمرار عليه بدون ضغط.';

  @override
  String get usernameHint => 'اكتب اسمك';

  @override
  String get nameRequired => 'من فضلك اكتب اسمك';

  @override
  String get questionGender => 'ما هو جنسك؟';

  @override
  String get male => 'ذكر';

  @override
  String get female => 'أنثى';

  @override
  String get questionAge => 'ما تاريخ ميلادك؟';

  @override
  String get chooseBirthDate => 'اختر تاريخ ميلادك';

  @override
  String ageYears(String age) {
    return 'العمر $age سنة';
  }

  @override
  String get questionWeight => 'كم وزنك؟';

  @override
  String get weightKg => 'الوزن (كجم)';

  @override
  String get questionHeight => 'كم طولك؟';

  @override
  String get heightCm => 'الطول (سم)';

  @override
  String outOfRange(String min, String max) {
    return 'اكتب رقمًا بين $min و$max';
  }

  @override
  String get questionActivity => 'ما مستوى نشاطك؟';

  @override
  String get activitySedentary => 'جلوس معظم الوقت';

  @override
  String get activitySedentaryHint => 'رياضة قليلة أو لا توجد';

  @override
  String get activityLight => 'نشاط خفيف';

  @override
  String get activityLightHint => 'تمرين من يوم إلى 3 أيام أسبوعيًا';

  @override
  String get activityModerate => 'نشيط';

  @override
  String get activityModerateHint => 'تمرين من 3 إلى 5 أيام أسبوعيًا';

  @override
  String get activityVeryActive => 'نشيط جدًا';

  @override
  String get activityVeryActiveHint => 'تمرين قوي من 6 إلى 7 أيام أسبوعيًا';

  @override
  String get questionGoal => 'ما هدفك الأساسي؟';

  @override
  String get goalCut => 'خسارة الوزن وبناء العضلات';

  @override
  String get goalCutHint => 'حرق الدهون وإعادة تشكيل الجسم';

  @override
  String get goalBulk => 'زيادة الوزن وبناء العضلات';

  @override
  String get goalBulkHint => 'تضخيم نظيف';

  @override
  String get questionMeals => 'كم وجبة تفضل في اليوم؟';

  @override
  String mealsCount(String count) {
    return '$count وجبات';
  }

  @override
  String get teenNotice =>
      'لمن هم أقل من 18 سنة، يحافظ يوسا على سعرات ثبات الوزن لدعم النمو.';

  @override
  String get food => 'التغذية';

  @override
  String get gym => 'التمرين';

  @override
  String get tapToEnter => 'اضغط للدخول';

  @override
  String get comingSoon => 'قيد التطوير..';

  @override
  String get gymTitle => 'التمارين في الطريق';

  @override
  String get gymBody => 'قسم التمرين قيد التطوير. خطة التغذية جاهزة الآن.';

  @override
  String get intro1Title => 'السعرات هي وقودك';

  @override
  String get intro1Body =>
      'كُل أقل مما تحرق لتخسر الدهون، وأكثر قليلًا لتزيد وزنك وعضلاتك.';

  @override
  String get intro2Title => 'البروتين';

  @override
  String get intro2Body =>
      'يبني العضلات ويصلحها ويشعرك بالشبع. كل رياضي يحتاج قدرًا كافيًا منه.';

  @override
  String get intro3Title => 'الكربوهيدرات';

  @override
  String get intro3Body => 'مصدر طاقتك الأساسي للتمرين وللحياة اليومية.';

  @override
  String get intro4Title => 'الدهون';

  @override
  String get intro4Body => 'تدعم الهرمونات والصحة، والكمية المعتدلة تكفي.';

  @override
  String get intro5Title => 'متابعة سهلة';

  @override
  String get intro5Body => 'اختر أكلك ووزنه، ويوسا يتولى الحساب.';

  @override
  String get tabHome => 'الرئيسية';

  @override
  String get tabMeals => 'وجباتك';

  @override
  String get tabProgress => 'الهدف وتقدمك';

  @override
  String get today => 'اليوم';

  @override
  String get targetKcal => 'هدف السعرات';

  @override
  String eatenValue(String value) {
    return 'أكلت $value';
  }

  @override
  String get calorieDeficit => 'عجز السعرات الخاص بك';

  @override
  String get calorieSurplus => 'فائض السعرات الخاص بك';

  @override
  String get calorieMaintenance => 'سعراتك اليومية';

  @override
  String adjustedToday(String value) {
    return 'تعديل اليوم: $value سعرة';
  }

  @override
  String get protein => 'بروتين';

  @override
  String get carbs => 'كربوهيدرات';

  @override
  String get fat => 'دهون';

  @override
  String get proteinShort => 'ب';

  @override
  String get carbsShort => 'ك';

  @override
  String get fatShort => 'د';

  @override
  String get water => 'الماء';

  @override
  String waterOfTarget(String target) {
    return 'من $target مل';
  }

  @override
  String get largeBottle => 'زجاجة كبيرة';

  @override
  String get smallBottle => 'زجاجة صغيرة';

  @override
  String get smallCup => 'كوب صغير';

  @override
  String get todaysMeals => 'وجبات اليوم';

  @override
  String get options => 'البدائل';

  @override
  String get ateIt => 'أكلتها';

  @override
  String get eaten => 'تم أكلها';

  @override
  String get addFood => 'إضافة طعام';

  @override
  String get loggedFood => 'المسجل اليوم';

  @override
  String get nothingLogged => 'لم تسجل شيئًا بعد.';

  @override
  String get setUpMeals => 'جهّز وجباتك';

  @override
  String get finishDay => 'إنهاء اليوم';

  @override
  String get dayFinished => 'تم إنهاء اليوم';

  @override
  String get dayFinishedOnTarget => 'أنت على الهدف. لا حاجة لأي تعديل.';

  @override
  String get dayFinishedForgiven => 'لا يوجد ما نغيره. أكمل غدًا.';

  @override
  String get confirmLowTitle => 'الكمية قليلة جدًا';

  @override
  String get confirmLowBody => 'هل سجلت كل ما أكلته اليوم؟';

  @override
  String get yesFinish => 'نعم، أنهِ اليوم';

  @override
  String get nothingToFinish => 'سجل ما أكلته قبل إنهاء اليوم.';

  @override
  String get suggestionWaiting => 'لديك اقتراح للموازنة';

  @override
  String get review => 'عرض';

  @override
  String get pendingSync => 'في انتظار المزامنة';

  @override
  String get mealBreakfast => 'فطار';

  @override
  String get mealLunch => 'غداء';

  @override
  String get mealDinner => 'عشاء';

  @override
  String get mealSnack => 'سناك';

  @override
  String get yourMeals => 'وجباتك';

  @override
  String get tapToSetUp => 'اضغط للإعداد';

  @override
  String get remainingBudget => 'المتبقي لليوم';

  @override
  String slightlyOver(String macros) {
    return 'زيادة طفيفة في $macros';
  }

  @override
  String overOn(String macros) {
    return 'الكمية كبيرة من $macros';
  }

  @override
  String get calories => 'السعرات';

  @override
  String mealNumber(String number) {
    return 'وجبة $number';
  }

  @override
  String get emptyMeal => 'لا يوجد طعام بعد. أضف شيئًا.';

  @override
  String get saveMeal => 'حفظ الوجبة';

  @override
  String get customPlanTitle => 'خطة جاهزة لك';

  @override
  String get customPlanBody => 'خطة كاملة مبنية على الأكل الذي تحبه.';

  @override
  String get searchFood => 'ابحث عن طعام';

  @override
  String get allCategories => 'الكل';

  @override
  String get categoryGrains => 'نشويات';

  @override
  String get categoryBread => 'خبز';

  @override
  String get categoryProtein => 'بروتين';

  @override
  String get categoryLegumes => 'بقوليات';

  @override
  String get categoryDairy => 'ألبان';

  @override
  String get categoryFruit => 'فاكهة';

  @override
  String get categoryVegetables => 'خضروات';

  @override
  String get categoryFats => 'دهون';

  @override
  String get categorySweets => 'حلويات';

  @override
  String get categorySnacks => 'مكسرات';

  @override
  String get categoryDrinks => 'مشروبات';

  @override
  String get categoryDishes => 'أطباق';

  @override
  String per100g(String kcal) {
    return '$kcal سعرة لكل 100 جم';
  }

  @override
  String get noResults => 'لا توجد نتائج.';

  @override
  String get addCustomFood => 'أضف طعامًا خاصًا بك';

  @override
  String get foodName => 'اسم الطعام';

  @override
  String get kcalPer100 => 'السعرات لكل 100 جم';

  @override
  String get proteinPer100 => 'البروتين لكل 100 جم';

  @override
  String get carbsPer100 => 'الكربوهيدرات لكل 100 جم';

  @override
  String get fatPer100 => 'الدهون لكل 100 جم';

  @override
  String get weightGrams => 'الوزن (جرام)';

  @override
  String get beforeCooking => 'قبل الطبخ';

  @override
  String get afterCooking => 'بعد الطبخ';

  @override
  String get cookingHelper =>
      'اختار الحالة اللي وزنت فيها الأكل: قبل الطبخ أو بعده. لو مش متأكد، الغالب إن الوزن بعد الطبخ.';

  @override
  String get enterWeight => 'اكتب وزنًا بين 1 و5000 جم';

  @override
  String get chooseState => 'اختر قبل الطبخ أو بعده';

  @override
  String get customNeedsConnection => 'إضافة طعام خاص تحتاج إلى اتصال.';

  @override
  String get adjustTitle => 'اقتراح للموازنة';

  @override
  String adjustSurplusIntro(String value) {
    return 'أكلت $value سعرة زيادة. هذه طريقة هادئة لموازنتها.';
  }

  @override
  String adjustDeficitIntro(String value) {
    return 'لديك $value سعرة متبقية. يمكنك إضافتها.';
  }

  @override
  String get adjustCancelIntro =>
      'عدت إلى مسارك. يمكنك إلغاء التعديلات المتبقية.';

  @override
  String forgivenNote(String value) {
    return 'لن نعوّض $value سعرة حتى تبقى أيامك آمنة. لا مشكلة.';
  }

  @override
  String dayOffset(String number) {
    return 'اليوم $number';
  }

  @override
  String get noChangeThisDay => 'بدون تغيير';

  @override
  String caloriesOnly(String value) {
    return '$value سعرة من هدفك';
  }

  @override
  String changeGrams(String food, String from, String to) {
    return '$food: من $from جم إلى $to جم';
  }

  @override
  String changePieces(String food, String from, String to) {
    return '$food: من $from إلى $to حبة';
  }

  @override
  String get approved => 'تمت الموافقة وتحديث أيامك القادمة.';

  @override
  String get adjustNeedsPlan => 'جهّز كل وجباتك لترى التغييرات لكل صنف.';

  @override
  String get tutorialHook =>
      'وجباتك جاهزة. لكن ماذا لو أكلت اليوم أكثر أو أقل من هدفك؟';

  @override
  String get tutorialExplain =>
      'لا تقلق. يقترح يوسا طريقة لموازنة الفرق على الأيام الأربعة القادمة، والقرار لك.';

  @override
  String tutorialExample1(String eaten, String target) {
    return 'أكلت اليوم $eaten سعرة، وهدفك كان $target سعرة.';
  }

  @override
  String tutorialExample2(String surplus) {
    return 'أي +$surplus سعرة. هذه طريقة هادئة للتعامل معها دون أن تشعر بفرق كبير.';
  }

  @override
  String get tutorialExample3 => 'وبوجباتك أنت قد يكون الشكل هكذا:';

  @override
  String get tutorialTap => 'اضغط للمتابعة';

  @override
  String get premium => 'بريميوم';

  @override
  String get premiumSwapTitle => 'تبديل الوجبات قريبًا';

  @override
  String get premiumSwapBody =>
      'بدّل أي وجبة بأخرى لها نفس السعرات والعناصر. ستكون ضمن باقة بريميوم.';

  @override
  String get premiumPlanTitle => 'الخطط المخصصة قريبًا';

  @override
  String get premiumPlanBody =>
      'سيحصل المشتركون على خطة وجبات مبنية على الأكل الذي يحبونه.';

  @override
  String get alternativesTitle => 'وجبات مكافئة';

  @override
  String get noAlternatives => 'لا يوجد بديل قريب لهذه الوجبة بعد.';

  @override
  String get useThisMeal => 'استخدم هذه الوجبة';

  @override
  String get goalAndProgress => 'الهدف وتقدمك';

  @override
  String get yourGoal => 'هدفك';

  @override
  String get dailyCalories => 'السعرات اليومية';

  @override
  String get dailyWater => 'الماء اليومي';

  @override
  String get editProfile => 'تعديل بياناتي';

  @override
  String get weeklyReport => 'التقرير الأسبوعي';

  @override
  String get adjustmentHistory => 'سجل الموازنة';

  @override
  String get noAdjustments => 'لا توجد اقتراحات بعد.';

  @override
  String get statusPending => 'في انتظارك';

  @override
  String get statusApproved => 'تمت الموافقة';

  @override
  String get statusRejected => 'مرفوض';

  @override
  String get statusExpired => 'منتهي';

  @override
  String get statusReverted => 'تم التراجع';

  @override
  String get settings => 'الإعدادات';

  @override
  String get language => 'اللغة';

  @override
  String get arabicDigits => 'استخدام الأرقام العربية';

  @override
  String get deleteData => 'حذف حسابي وبياناتي';

  @override
  String get deleteConfirmTitle => 'حذف كل شيء؟';

  @override
  String get deleteConfirmBody =>
      'سيتم حذف ملفك ووجباتك وسجلك، ولا يمكن التراجع.';

  @override
  String get disclaimer => 'يوسا يقدم إرشادات عامة وليس نصيحة طبية.';

  @override
  String get weekAverage => 'المتوسط اليومي';

  @override
  String daysLogged(String count) {
    return 'سجلت $count من 7 أيام';
  }

  @override
  String get weekTotal => 'إجمالي الأسبوع';

  @override
  String versusTarget(String eaten, String target) {
    return '$eaten من $target سعرة في الأيام المسجلة';
  }

  @override
  String get previousWeek => 'الأسبوع السابق';

  @override
  String get nextWeek => 'الأسبوع التالي';
}
