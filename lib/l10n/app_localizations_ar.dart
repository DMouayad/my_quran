// ignore_for_file: deprecated_member_use

// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get cancel => 'إلغاء';

  @override
  String get delete => 'حذف';

  @override
  String get save => 'حفظ';

  @override
  String get add => 'إضافة';

  @override
  String get view => 'عرض';

  @override
  String get notes => 'الملاحظات';

  @override
  String get go => 'انتقال';

  @override
  String get start => 'بدء';

  @override
  String get stop => 'إيقاف';

  @override
  String get resume => 'استئناف';

  @override
  String get reachedEndOfQuran => 'وصلت إلى نهاية المصحف';

  @override
  String get autoScroll => 'التمرير التلقائي';

  @override
  String get autoScrollVerticalOnlyMessage =>
      'يعمل التمرير التلقائي في وضع القراءة العمودي فقط. هل تريد التبديل الآن؟';

  @override
  String get switchToVertical => 'التبديل إلى العمودي';

  @override
  String get autoScrollStopped => 'تم إيقاف التمرير التلقائي — اضغط للمتابعة';

  @override
  String get autoScrollRequiresVerticalTooltip =>
      'التمرير التلقائي (يتطلب الوضع العمودي)';

  @override
  String get autoScrollStopTooltip => 'إيقاف — اضغط مطولاً لتغيير السرعة';

  @override
  String get autoScrollStartTooltip =>
      'بدء التمرير التلقائي — اضغط مطولاً لتغيير السرعة';

  @override
  String get appearance => 'المظهر';

  @override
  String get verseNotAvailableInRiwaya => '(الآية غير متوفرة في هذه الرواية)';

  @override
  String get surahOrderLabel => 'ترتيبها';

  @override
  String get surahVersesLabel => 'آياتها';

  @override
  String surahNamed(String surahName) {
    return 'سورة $surahName';
  }

  @override
  String verseNamed(String verse) {
    return 'الآية $verse';
  }

  @override
  String get bookmarks => 'العلامات المرجعية';

  @override
  String get manageCategories => 'إدارة التصنيفات';

  @override
  String allCategoriesCount(int count) {
    return 'الكل ($count)';
  }

  @override
  String get noBookmarksInCategory => 'لا توجد علامات في هذا التصنيف';

  @override
  String get noBookmarksYet => 'لا توجد علامات مرجعية بعد';

  @override
  String get tryAnotherCategoryOrViewAll => 'جرّب اختيار تصنيف آخر أو عرض الكل';

  @override
  String get longPressVerseToAddBookmark =>
      'اضغط مطولاً على أي آية لإضافة علامة';

  @override
  String verseAndPage(String verse, String page) {
    return 'الآية $verse  •  الصفحة $page';
  }

  @override
  String get noNotes => 'لا توجد ملاحظات';

  @override
  String notesCount(String count) {
    return 'ملاحظات: $count';
  }

  @override
  String get changeCategory => 'تغيير التصنيف';

  @override
  String verseNotInRiwayaShowingVerse(String verse, String targetVerse) {
    return 'الآية $verse غير موجودة في هذه الرواية — تم عرض الآية $targetVerse';
  }

  @override
  String get changeBookmark => 'تغيير العلامة';

  @override
  String get categoryChanged => 'تم تغيير التصنيف ✓';

  @override
  String get bookmarkRemoved => 'تمت إزالة العلامة';

  @override
  String get deleteBookmark => 'حذف العلامة';

  @override
  String deleteBookmarkConfirm(String surahName, String verse) {
    return 'هل تريد حذف العلامة من سورة $surahName، الآية $verse؟';
  }

  @override
  String get bookmarkNow => 'الآن';

  @override
  String bookmarkMinutesAgo(int count) {
    return 'منذ $count دقيقة';
  }

  @override
  String bookmarkHoursAgo(int count) {
    return 'منذ $count ساعة';
  }

  @override
  String bookmarkDaysAgo(int count) {
    return 'منذ $count يوم';
  }

  @override
  String bookmarkWeeksAgo(int count) {
    return 'منذ $count أسبوع';
  }

  @override
  String get noCategories => 'لا توجد تصنيفات';

  @override
  String get defaultCategory => 'التصنيف الافتراضي';

  @override
  String get addNewCategory => 'إضافة تصنيف جديد';

  @override
  String get newCategory => 'تصنيف جديد';

  @override
  String get editCategory => 'تعديل التصنيف';

  @override
  String get create => 'إنشاء';

  @override
  String get deleteCategory => 'حذف التصنيف';

  @override
  String deleteCategoryConfirm(String title) {
    return 'هل تريد حذف تصنيف \"$title\"؟\nسيتم نقل العلامات المرتبطة به إلى التصنيف الافتراضي.';
  }

  @override
  String get categoryName => 'اسم التصنيف';

  @override
  String get color => 'اللون';

  @override
  String get sort => 'الترتيب';

  @override
  String get notesSortUpdatedDesc => 'آخر تعديل (الأحدث)';

  @override
  String get notesSortUpdatedAsc => 'آخر تعديل (الأقدم)';

  @override
  String get notesSortCreatedDesc => 'تاريخ الإنشاء (الأحدث)';

  @override
  String get notesSortCreatedAsc => 'تاريخ الإنشاء (الأقدم)';

  @override
  String get searchInNotesHint => 'ابحث داخل الملاحظات...';

  @override
  String get filterBySurah => 'تصفية بالسورة';

  @override
  String get allSurahs => 'كل السور';

  @override
  String get clearFilter => 'إلغاء التصفية';

  @override
  String noteSurahVerseLine(String surahName, String verse) {
    return 'سورة $surahName • الآية $verse';
  }

  @override
  String juzNamed(String juz) {
    return 'جزء $juz';
  }

  @override
  String hizbNamed(String hizb) {
    return 'حزب $hizb';
  }

  @override
  String get enterHizbNumber => 'أدخل رقم الحزب';

  @override
  String get quarter => 'الربع';

  @override
  String get first => 'الأول';

  @override
  String get second => 'الثاني';

  @override
  String get third => 'الثالث';

  @override
  String get enterJuzNumber => 'أدخل رقم الجزء';

  @override
  String get enterPageNumber => 'أدخل رقم الصفحة';

  @override
  String get pageNumberEmptyError => 'الرجاء إدخال رقم صفحة';

  @override
  String get pageNumberInvalidError => 'الرجاء إدخال رقم صفحة صحيح';

  @override
  String get noResultsEllipsis => 'لا توجد نتائج...';

  @override
  String get page => 'الصفحة';

  @override
  String get surah => 'السورة';

  @override
  String get juz => 'الجزء';

  @override
  String get verse => 'الآية';

  @override
  String get searchForVerseHint => 'ابحث عن آية...';

  @override
  String get searchOperatorAllWords => 'جميع الكلمات';

  @override
  String get searchOperatorAnyWord => 'أي كلمة';

  @override
  String searchOperatorMatch(String operator) {
    return 'مطابقة: $operator';
  }

  @override
  String searchShowingOf(int shown, int total) {
    return 'عرض $shown من $total';
  }

  @override
  String searchResultsCount(int total) {
    return 'عدد النتائج: $total';
  }

  @override
  String get searchMatchExact => 'مطابق';

  @override
  String get searchMatchPrefix => 'بداية';

  @override
  String get searchMatchContains => 'داخل';

  @override
  String get searchMatchFlexible => 'مرن';

  @override
  String get noResults => 'لا توجد نتائج';

  @override
  String get copied => 'تم النسخ';

  @override
  String get copyVerse => 'نسخ الآية';

  @override
  String get addBookmark => 'إضافة علامة';

  @override
  String get removeBookmark => 'إزالة العلامة';

  @override
  String notesForVerse(String surahName, String verse) {
    return 'ملاحظات • سورة $surahName • الآية $verse';
  }

  @override
  String get noNotesYet => 'لا توجد ملاحظات بعد';

  @override
  String lastEdited(String date) {
    return 'آخر تعديل: $date';
  }

  @override
  String get addNote => 'إضافة ملاحظة';

  @override
  String get note => 'ملاحظة';

  @override
  String get writeYourNoteHint => 'اكتب ملاحظتك هنا...';

  @override
  String pagesPerMinute(int ppm) {
    return '$ppm ص/د';
  }

  @override
  String get language => 'اللغة';

  @override
  String get chooseLanguage => 'اختيار اللغة';

  @override
  String get riwaya => 'الرواية';

  @override
  String get chooseRiwaya => 'اختيار الرواية';

  @override
  String get hafsAnAsim => 'حفص عن عاصم';

  @override
  String get warshAnNafi => 'ورش عن نافع';

  @override
  String get readingMethod => 'طريقة القراءة';

  @override
  String get bookMode => 'وضع الكتاب';

  @override
  String get bookModeSubtitle => 'تقليب الصفحات بالسحب يميناً ويساراً';

  @override
  String get keepScreenOn => 'إبقاء الشاشة مضاءة';

  @override
  String get keepScreenOnSubtitle => 'منع انطفاء الشاشة أثناء القراءة';

  @override
  String get pinnedBar => 'الشريط المُثبت';

  @override
  String get showHizbNumber => 'عرض رقم الحزب';

  @override
  String get showHizbNumberSubtitle =>
      'يظهر رقم الحزب بدلاً من رقم الجزء في الشريط المُثبت';

  @override
  String get hideQuarterNumber => 'إخفاء رقم الربع';

  @override
  String get hideQuarterNumberSubtitle =>
      'إظهار رقم الحزب فقط دون تقسيمه إلى أرباع';

  @override
  String get numerals => 'الأرقام';

  @override
  String get numeralType => 'نوع الأرقام';

  @override
  String get autoScrollRequiresVerticalMode => 'يتطلب الوضع العمودي';

  @override
  String get autoScrollRunningTapToStop => 'قيد التشغيل — اضغط لإيقاف';

  @override
  String get autoScrollStoppedTapToStart => 'متوقف — اضغط للبدء';

  @override
  String get speed => 'السرعة';

  @override
  String get theme => 'السمة';

  @override
  String get blackBackgroundDarkMode => 'خلفية سوداء للوضع الداكن';

  @override
  String get blackBackgroundDarkModeSubtitle =>
      'خلفية سوداء تماماً لشاشات AMOLED';

  @override
  String get font => 'الخط';

  @override
  String get fontSize => 'حجم الخط';

  @override
  String get lineHeight => 'ارتفاع الأسطر';

  @override
  String get automatic => 'تلقائي';

  @override
  String get fontWeight => 'سماكة الخط';

  @override
  String get normal => 'عادي';

  @override
  String get bold => 'عريض';

  @override
  String get fontType => 'نوع الخط';

  @override
  String get uthmanicScript => 'الرسم العثماني';

  @override
  String get madinaFont => 'خط المدينة';

  @override
  String get display => 'العرض';

  @override
  String get textAlignment => 'محاذاة النص';

  @override
  String get alignJustify => 'متساوي';

  @override
  String get alignCenter => 'وسط';

  @override
  String get alignStart => 'يمين';

  @override
  String get themeMyQuran => 'قرآني';

  @override
  String get themeSepia => 'سيبيا';

  @override
  String get themeYourDeviceColors => 'ألوان جهازك';

  @override
  String get themeMyQuranDescription =>
      'المظهر الافتراضي الخاص بتطبيق \"قرآني\"';

  @override
  String get themeSepiaDescription => 'ألوان مشابهة للورق، مريحة للعين';

  @override
  String get themeYourDeviceColorsDescription =>
      'يستخدم ألوان جهازك الشخصية مع التبديل التلقائي';

  @override
  String get sectionGeneral => 'عام';

  @override
  String get sectionBackup => 'النسخ الاحتياطي';

  @override
  String get riwayaLoadFailed => 'تعذر تحميل الرواية';

  @override
  String get defaultTooltip => 'الافتراضي';

  @override
  String get exportBackup => 'تصدير نسخة احتياطية';

  @override
  String get exportBackupSubtitle =>
      'مشاركة الملف — سيتم تنزيله تلقائياً إذا كانت المشاركة غير مدعومة';

  @override
  String get importBackup => 'استيراد نسخة احتياطية';

  @override
  String get importBackupSubtitle => 'دمج مع البيانات الحالية أو استبدالها';

  @override
  String backupDate(String date) {
    return 'التاريخ: $date';
  }

  @override
  String backupCategoriesCount(int count) {
    return 'التصنيفات: $count';
  }

  @override
  String backupBookmarksCount(int count) {
    return 'العلامات: $count';
  }

  @override
  String backupNotesCount(int count) {
    return 'الملاحظات: $count';
  }

  @override
  String get chooseImportMethod => 'اختر طريقة الاستيراد:';

  @override
  String get merge => 'دمج';

  @override
  String get replace => 'استبدال';

  @override
  String get backupImportSuccess => '✅ تم الاستيراد بنجاح';

  @override
  String backupImportFailed(String error) {
    return '❌ فشل الاستيراد: $error';
  }

  @override
  String get whatsNew => 'ما الجديد؟';

  @override
  String get currentVersion => 'الحالي';

  @override
  String get gotItThanks => 'فهمت، شكراً';

  @override
  String get whatsNewFixes => 'الإصلاحات';

  @override
  String get whatsNewNewFeatures => 'ميزات جديدة';

  @override
  String get whatsNewOther => 'أخرى';

  @override
  String get whatsNewImprovements => 'التحسينات';

  @override
  String get whatsNewBookmarks => 'العلامات';

  @override
  String get whatsNewPerformance => 'الأداء';

  @override
  String get whatsNewUserInterface => 'واجهة المستخدم';

  @override
  String get whatsNewNotes => 'الملاحظات';

  @override
  String get whatsNewSearch => 'البحث';

  @override
  String get whatsNewTextAndFonts => 'النص والخطوط';

  @override
  String get builtinCategoryDefault => 'عام';

  @override
  String get builtinCategoryMemorization => 'حفظ';

  @override
  String get builtinCategoryReview => 'مراجعة';

  @override
  String get builtinCategoryTafsir => 'تفسير';
}
