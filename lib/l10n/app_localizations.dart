// ignore_for_file: deprecated_member_use

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';
import 'app_localizations_fr.dart';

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
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
    Locale('fr'),
  ];

  /// No description provided for @cancel.
  ///
  /// In ar, this message translates to:
  /// **'إلغاء'**
  String get cancel;

  /// No description provided for @delete.
  ///
  /// In ar, this message translates to:
  /// **'حذف'**
  String get delete;

  /// No description provided for @save.
  ///
  /// In ar, this message translates to:
  /// **'حفظ'**
  String get save;

  /// No description provided for @add.
  ///
  /// In ar, this message translates to:
  /// **'إضافة'**
  String get add;

  /// No description provided for @view.
  ///
  /// In ar, this message translates to:
  /// **'عرض'**
  String get view;

  /// No description provided for @notes.
  ///
  /// In ar, this message translates to:
  /// **'الملاحظات'**
  String get notes;

  /// No description provided for @go.
  ///
  /// In ar, this message translates to:
  /// **'انتقال'**
  String get go;

  /// No description provided for @start.
  ///
  /// In ar, this message translates to:
  /// **'بدء'**
  String get start;

  /// No description provided for @stop.
  ///
  /// In ar, this message translates to:
  /// **'إيقاف'**
  String get stop;

  /// No description provided for @resume.
  ///
  /// In ar, this message translates to:
  /// **'استئناف'**
  String get resume;

  /// No description provided for @reachedEndOfQuran.
  ///
  /// In ar, this message translates to:
  /// **'وصلت إلى نهاية المصحف'**
  String get reachedEndOfQuran;

  /// No description provided for @autoScroll.
  ///
  /// In ar, this message translates to:
  /// **'التمرير التلقائي'**
  String get autoScroll;

  /// No description provided for @autoScrollVerticalOnlyMessage.
  ///
  /// In ar, this message translates to:
  /// **'يعمل التمرير التلقائي في وضع القراءة العمودي فقط. هل تريد التبديل الآن؟'**
  String get autoScrollVerticalOnlyMessage;

  /// No description provided for @switchToVertical.
  ///
  /// In ar, this message translates to:
  /// **'التبديل إلى العمودي'**
  String get switchToVertical;

  /// No description provided for @autoScrollStopped.
  ///
  /// In ar, this message translates to:
  /// **'تم إيقاف التمرير التلقائي — اضغط للمتابعة'**
  String get autoScrollStopped;

  /// No description provided for @autoScrollRequiresVerticalTooltip.
  ///
  /// In ar, this message translates to:
  /// **'التمرير التلقائي (يتطلب الوضع العمودي)'**
  String get autoScrollRequiresVerticalTooltip;

  /// No description provided for @autoScrollStopTooltip.
  ///
  /// In ar, this message translates to:
  /// **'إيقاف — اضغط مطولاً لتغيير السرعة'**
  String get autoScrollStopTooltip;

  /// No description provided for @autoScrollStartTooltip.
  ///
  /// In ar, this message translates to:
  /// **'بدء التمرير التلقائي — اضغط مطولاً لتغيير السرعة'**
  String get autoScrollStartTooltip;

  /// No description provided for @appearance.
  ///
  /// In ar, this message translates to:
  /// **'المظهر'**
  String get appearance;

  /// No description provided for @verseNotAvailableInRiwaya.
  ///
  /// In ar, this message translates to:
  /// **'(الآية غير متوفرة في هذه الرواية)'**
  String get verseNotAvailableInRiwaya;

  /// No description provided for @surahOrderLabel.
  ///
  /// In ar, this message translates to:
  /// **'ترتيبها'**
  String get surahOrderLabel;

  /// No description provided for @surahVersesLabel.
  ///
  /// In ar, this message translates to:
  /// **'آياتها'**
  String get surahVersesLabel;

  /// No description provided for @surahNamed.
  ///
  /// In ar, this message translates to:
  /// **'سورة {surahName}'**
  String surahNamed(String surahName);

  /// No description provided for @verseNamed.
  ///
  /// In ar, this message translates to:
  /// **'الآية {verse}'**
  String verseNamed(String verse);

  /// No description provided for @bookmarks.
  ///
  /// In ar, this message translates to:
  /// **'العلامات المرجعية'**
  String get bookmarks;

  /// No description provided for @manageCategories.
  ///
  /// In ar, this message translates to:
  /// **'إدارة التصنيفات'**
  String get manageCategories;

  /// No description provided for @allCategoriesCount.
  ///
  /// In ar, this message translates to:
  /// **'الكل ({count})'**
  String allCategoriesCount(int count);

  /// No description provided for @noBookmarksInCategory.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد علامات في هذا التصنيف'**
  String get noBookmarksInCategory;

  /// No description provided for @noBookmarksYet.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد علامات مرجعية بعد'**
  String get noBookmarksYet;

  /// No description provided for @tryAnotherCategoryOrViewAll.
  ///
  /// In ar, this message translates to:
  /// **'جرّب اختيار تصنيف آخر أو عرض الكل'**
  String get tryAnotherCategoryOrViewAll;

  /// No description provided for @longPressVerseToAddBookmark.
  ///
  /// In ar, this message translates to:
  /// **'اضغط مطولاً على أي آية لإضافة علامة'**
  String get longPressVerseToAddBookmark;

  /// No description provided for @verseAndPage.
  ///
  /// In ar, this message translates to:
  /// **'الآية {verse}  •  الصفحة {page}'**
  String verseAndPage(String verse, String page);

  /// No description provided for @noNotes.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد ملاحظات'**
  String get noNotes;

  /// No description provided for @notesCount.
  ///
  /// In ar, this message translates to:
  /// **'ملاحظات: {count}'**
  String notesCount(String count);

  /// No description provided for @changeCategory.
  ///
  /// In ar, this message translates to:
  /// **'تغيير التصنيف'**
  String get changeCategory;

  /// No description provided for @verseNotInRiwayaShowingVerse.
  ///
  /// In ar, this message translates to:
  /// **'الآية {verse} غير موجودة في هذه الرواية — تم عرض الآية {targetVerse}'**
  String verseNotInRiwayaShowingVerse(String verse, String targetVerse);

  /// No description provided for @changeBookmark.
  ///
  /// In ar, this message translates to:
  /// **'تغيير العلامة'**
  String get changeBookmark;

  /// No description provided for @categoryChanged.
  ///
  /// In ar, this message translates to:
  /// **'تم تغيير التصنيف ✓'**
  String get categoryChanged;

  /// No description provided for @bookmarkRemoved.
  ///
  /// In ar, this message translates to:
  /// **'تمت إزالة العلامة'**
  String get bookmarkRemoved;

  /// No description provided for @deleteBookmark.
  ///
  /// In ar, this message translates to:
  /// **'حذف العلامة'**
  String get deleteBookmark;

  /// No description provided for @deleteBookmarkConfirm.
  ///
  /// In ar, this message translates to:
  /// **'هل تريد حذف العلامة من سورة {surahName}، الآية {verse}؟'**
  String deleteBookmarkConfirm(String surahName, String verse);

  /// No description provided for @bookmarkNow.
  ///
  /// In ar, this message translates to:
  /// **'الآن'**
  String get bookmarkNow;

  /// No description provided for @bookmarkMinutesAgo.
  ///
  /// In ar, this message translates to:
  /// **'منذ {count} دقيقة'**
  String bookmarkMinutesAgo(int count);

  /// No description provided for @bookmarkHoursAgo.
  ///
  /// In ar, this message translates to:
  /// **'منذ {count} ساعة'**
  String bookmarkHoursAgo(int count);

  /// No description provided for @bookmarkDaysAgo.
  ///
  /// In ar, this message translates to:
  /// **'منذ {count} يوم'**
  String bookmarkDaysAgo(int count);

  /// No description provided for @bookmarkWeeksAgo.
  ///
  /// In ar, this message translates to:
  /// **'منذ {count} أسبوع'**
  String bookmarkWeeksAgo(int count);

  /// No description provided for @noCategories.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد تصنيفات'**
  String get noCategories;

  /// No description provided for @defaultCategory.
  ///
  /// In ar, this message translates to:
  /// **'التصنيف الافتراضي'**
  String get defaultCategory;

  /// No description provided for @addNewCategory.
  ///
  /// In ar, this message translates to:
  /// **'إضافة تصنيف جديد'**
  String get addNewCategory;

  /// No description provided for @newCategory.
  ///
  /// In ar, this message translates to:
  /// **'تصنيف جديد'**
  String get newCategory;

  /// No description provided for @editCategory.
  ///
  /// In ar, this message translates to:
  /// **'تعديل التصنيف'**
  String get editCategory;

  /// No description provided for @create.
  ///
  /// In ar, this message translates to:
  /// **'إنشاء'**
  String get create;

  /// No description provided for @deleteCategory.
  ///
  /// In ar, this message translates to:
  /// **'حذف التصنيف'**
  String get deleteCategory;

  /// No description provided for @deleteCategoryConfirm.
  ///
  /// In ar, this message translates to:
  /// **'هل تريد حذف تصنيف \"{title}\"؟\nسيتم نقل العلامات المرتبطة به إلى التصنيف الافتراضي.'**
  String deleteCategoryConfirm(String title);

  /// No description provided for @categoryName.
  ///
  /// In ar, this message translates to:
  /// **'اسم التصنيف'**
  String get categoryName;

  /// No description provided for @color.
  ///
  /// In ar, this message translates to:
  /// **'اللون'**
  String get color;

  /// No description provided for @sort.
  ///
  /// In ar, this message translates to:
  /// **'الترتيب'**
  String get sort;

  /// No description provided for @notesSortUpdatedDesc.
  ///
  /// In ar, this message translates to:
  /// **'آخر تعديل (الأحدث)'**
  String get notesSortUpdatedDesc;

  /// No description provided for @notesSortUpdatedAsc.
  ///
  /// In ar, this message translates to:
  /// **'آخر تعديل (الأقدم)'**
  String get notesSortUpdatedAsc;

  /// No description provided for @notesSortCreatedDesc.
  ///
  /// In ar, this message translates to:
  /// **'تاريخ الإنشاء (الأحدث)'**
  String get notesSortCreatedDesc;

  /// No description provided for @notesSortCreatedAsc.
  ///
  /// In ar, this message translates to:
  /// **'تاريخ الإنشاء (الأقدم)'**
  String get notesSortCreatedAsc;

  /// No description provided for @searchInNotesHint.
  ///
  /// In ar, this message translates to:
  /// **'ابحث داخل الملاحظات...'**
  String get searchInNotesHint;

  /// No description provided for @filterBySurah.
  ///
  /// In ar, this message translates to:
  /// **'تصفية بالسورة'**
  String get filterBySurah;

  /// No description provided for @allSurahs.
  ///
  /// In ar, this message translates to:
  /// **'كل السور'**
  String get allSurahs;

  /// No description provided for @clearFilter.
  ///
  /// In ar, this message translates to:
  /// **'إلغاء التصفية'**
  String get clearFilter;

  /// No description provided for @noteSurahVerseLine.
  ///
  /// In ar, this message translates to:
  /// **'سورة {surahName} • الآية {verse}'**
  String noteSurahVerseLine(String surahName, String verse);

  /// No description provided for @juzNamed.
  ///
  /// In ar, this message translates to:
  /// **'جزء {juz}'**
  String juzNamed(String juz);

  /// No description provided for @hizbNamed.
  ///
  /// In ar, this message translates to:
  /// **'حزب {hizb}'**
  String hizbNamed(String hizb);

  /// No description provided for @enterHizbNumber.
  ///
  /// In ar, this message translates to:
  /// **'أدخل رقم الحزب'**
  String get enterHizbNumber;

  /// No description provided for @quarter.
  ///
  /// In ar, this message translates to:
  /// **'الربع'**
  String get quarter;

  /// No description provided for @first.
  ///
  /// In ar, this message translates to:
  /// **'الأول'**
  String get first;

  /// No description provided for @second.
  ///
  /// In ar, this message translates to:
  /// **'الثاني'**
  String get second;

  /// No description provided for @third.
  ///
  /// In ar, this message translates to:
  /// **'الثالث'**
  String get third;

  /// No description provided for @enterJuzNumber.
  ///
  /// In ar, this message translates to:
  /// **'أدخل رقم الجزء'**
  String get enterJuzNumber;

  /// No description provided for @enterPageNumber.
  ///
  /// In ar, this message translates to:
  /// **'أدخل رقم الصفحة'**
  String get enterPageNumber;

  /// No description provided for @pageNumberEmptyError.
  ///
  /// In ar, this message translates to:
  /// **'الرجاء إدخال رقم صفحة'**
  String get pageNumberEmptyError;

  /// No description provided for @pageNumberInvalidError.
  ///
  /// In ar, this message translates to:
  /// **'الرجاء إدخال رقم صفحة صحيح'**
  String get pageNumberInvalidError;

  /// No description provided for @noResultsEllipsis.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد نتائج...'**
  String get noResultsEllipsis;

  /// No description provided for @page.
  ///
  /// In ar, this message translates to:
  /// **'الصفحة'**
  String get page;

  /// No description provided for @surah.
  ///
  /// In ar, this message translates to:
  /// **'السورة'**
  String get surah;

  /// No description provided for @juz.
  ///
  /// In ar, this message translates to:
  /// **'الجزء'**
  String get juz;

  /// No description provided for @verse.
  ///
  /// In ar, this message translates to:
  /// **'الآية'**
  String get verse;

  /// No description provided for @searchForVerseHint.
  ///
  /// In ar, this message translates to:
  /// **'ابحث عن آية...'**
  String get searchForVerseHint;

  /// No description provided for @searchOperatorAllWords.
  ///
  /// In ar, this message translates to:
  /// **'جميع الكلمات'**
  String get searchOperatorAllWords;

  /// No description provided for @searchOperatorAnyWord.
  ///
  /// In ar, this message translates to:
  /// **'أي كلمة'**
  String get searchOperatorAnyWord;

  /// No description provided for @searchOperatorMatch.
  ///
  /// In ar, this message translates to:
  /// **'مطابقة: {operator}'**
  String searchOperatorMatch(String operator);

  /// No description provided for @searchShowingOf.
  ///
  /// In ar, this message translates to:
  /// **'عرض {shown} من {total}'**
  String searchShowingOf(int shown, int total);

  /// No description provided for @searchResultsCount.
  ///
  /// In ar, this message translates to:
  /// **'عدد النتائج: {total}'**
  String searchResultsCount(int total);

  /// No description provided for @searchMatchExact.
  ///
  /// In ar, this message translates to:
  /// **'مطابق'**
  String get searchMatchExact;

  /// No description provided for @searchMatchPrefix.
  ///
  /// In ar, this message translates to:
  /// **'بداية'**
  String get searchMatchPrefix;

  /// No description provided for @searchMatchContains.
  ///
  /// In ar, this message translates to:
  /// **'داخل'**
  String get searchMatchContains;

  /// No description provided for @searchMatchFlexible.
  ///
  /// In ar, this message translates to:
  /// **'مرن'**
  String get searchMatchFlexible;

  /// No description provided for @noResults.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد نتائج'**
  String get noResults;

  /// No description provided for @copied.
  ///
  /// In ar, this message translates to:
  /// **'تم النسخ'**
  String get copied;

  /// No description provided for @copyVerse.
  ///
  /// In ar, this message translates to:
  /// **'نسخ الآية'**
  String get copyVerse;

  /// No description provided for @addBookmark.
  ///
  /// In ar, this message translates to:
  /// **'إضافة علامة'**
  String get addBookmark;

  /// No description provided for @removeBookmark.
  ///
  /// In ar, this message translates to:
  /// **'إزالة العلامة'**
  String get removeBookmark;

  /// No description provided for @notesForVerse.
  ///
  /// In ar, this message translates to:
  /// **'ملاحظات • سورة {surahName} • الآية {verse}'**
  String notesForVerse(String surahName, String verse);

  /// No description provided for @noNotesYet.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد ملاحظات بعد'**
  String get noNotesYet;

  /// No description provided for @lastEdited.
  ///
  /// In ar, this message translates to:
  /// **'آخر تعديل: {date}'**
  String lastEdited(String date);

  /// No description provided for @addNote.
  ///
  /// In ar, this message translates to:
  /// **'إضافة ملاحظة'**
  String get addNote;

  /// No description provided for @note.
  ///
  /// In ar, this message translates to:
  /// **'ملاحظة'**
  String get note;

  /// No description provided for @writeYourNoteHint.
  ///
  /// In ar, this message translates to:
  /// **'اكتب ملاحظتك هنا...'**
  String get writeYourNoteHint;

  /// No description provided for @pagesPerMinute.
  ///
  /// In ar, this message translates to:
  /// **'{ppm} ص/د'**
  String pagesPerMinute(int ppm);

  /// No description provided for @language.
  ///
  /// In ar, this message translates to:
  /// **'اللغة'**
  String get language;

  /// No description provided for @chooseLanguage.
  ///
  /// In ar, this message translates to:
  /// **'اختيار اللغة'**
  String get chooseLanguage;

  /// No description provided for @riwaya.
  ///
  /// In ar, this message translates to:
  /// **'الرواية'**
  String get riwaya;

  /// No description provided for @chooseRiwaya.
  ///
  /// In ar, this message translates to:
  /// **'اختيار الرواية'**
  String get chooseRiwaya;

  /// No description provided for @hafsAnAsim.
  ///
  /// In ar, this message translates to:
  /// **'حفص عن عاصم'**
  String get hafsAnAsim;

  /// No description provided for @warshAnNafi.
  ///
  /// In ar, this message translates to:
  /// **'ورش عن نافع'**
  String get warshAnNafi;

  /// No description provided for @readingMethod.
  ///
  /// In ar, this message translates to:
  /// **'طريقة القراءة'**
  String get readingMethod;

  /// No description provided for @bookMode.
  ///
  /// In ar, this message translates to:
  /// **'وضع الكتاب'**
  String get bookMode;

  /// No description provided for @bookModeSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'تقليب الصفحات بالسحب يميناً ويساراً'**
  String get bookModeSubtitle;

  /// No description provided for @keepScreenOn.
  ///
  /// In ar, this message translates to:
  /// **'إبقاء الشاشة مضاءة'**
  String get keepScreenOn;

  /// No description provided for @keepScreenOnSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'منع انطفاء الشاشة أثناء القراءة'**
  String get keepScreenOnSubtitle;

  /// No description provided for @pinnedBar.
  ///
  /// In ar, this message translates to:
  /// **'الشريط المُثبت'**
  String get pinnedBar;

  /// No description provided for @showHizbNumber.
  ///
  /// In ar, this message translates to:
  /// **'عرض رقم الحزب'**
  String get showHizbNumber;

  /// No description provided for @showHizbNumberSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'يظهر رقم الحزب بدلاً من رقم الجزء في الشريط المُثبت'**
  String get showHizbNumberSubtitle;

  /// No description provided for @hideQuarterNumber.
  ///
  /// In ar, this message translates to:
  /// **'إخفاء رقم الربع'**
  String get hideQuarterNumber;

  /// No description provided for @hideQuarterNumberSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'إظهار رقم الحزب فقط دون تقسيمه إلى أرباع'**
  String get hideQuarterNumberSubtitle;

  /// No description provided for @numerals.
  ///
  /// In ar, this message translates to:
  /// **'الأرقام'**
  String get numerals;

  /// No description provided for @numeralType.
  ///
  /// In ar, this message translates to:
  /// **'نوع الأرقام'**
  String get numeralType;

  /// No description provided for @autoScrollRequiresVerticalMode.
  ///
  /// In ar, this message translates to:
  /// **'يتطلب الوضع العمودي'**
  String get autoScrollRequiresVerticalMode;

  /// No description provided for @autoScrollRunningTapToStop.
  ///
  /// In ar, this message translates to:
  /// **'قيد التشغيل — اضغط لإيقاف'**
  String get autoScrollRunningTapToStop;

  /// No description provided for @autoScrollStoppedTapToStart.
  ///
  /// In ar, this message translates to:
  /// **'متوقف — اضغط للبدء'**
  String get autoScrollStoppedTapToStart;

  /// No description provided for @speed.
  ///
  /// In ar, this message translates to:
  /// **'السرعة'**
  String get speed;

  /// No description provided for @theme.
  ///
  /// In ar, this message translates to:
  /// **'السمة'**
  String get theme;

  /// No description provided for @blackBackgroundDarkMode.
  ///
  /// In ar, this message translates to:
  /// **'خلفية سوداء للوضع الداكن'**
  String get blackBackgroundDarkMode;

  /// No description provided for @blackBackgroundDarkModeSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'خلفية سوداء تماماً لشاشات AMOLED'**
  String get blackBackgroundDarkModeSubtitle;

  /// No description provided for @font.
  ///
  /// In ar, this message translates to:
  /// **'الخط'**
  String get font;

  /// No description provided for @fontSize.
  ///
  /// In ar, this message translates to:
  /// **'حجم الخط'**
  String get fontSize;

  /// No description provided for @lineHeight.
  ///
  /// In ar, this message translates to:
  /// **'ارتفاع الأسطر'**
  String get lineHeight;

  /// No description provided for @automatic.
  ///
  /// In ar, this message translates to:
  /// **'تلقائي'**
  String get automatic;

  /// No description provided for @fontWeight.
  ///
  /// In ar, this message translates to:
  /// **'سماكة الخط'**
  String get fontWeight;

  /// No description provided for @normal.
  ///
  /// In ar, this message translates to:
  /// **'عادي'**
  String get normal;

  /// No description provided for @bold.
  ///
  /// In ar, this message translates to:
  /// **'عريض'**
  String get bold;

  /// No description provided for @fontType.
  ///
  /// In ar, this message translates to:
  /// **'نوع الخط'**
  String get fontType;

  /// No description provided for @uthmanicScript.
  ///
  /// In ar, this message translates to:
  /// **'الرسم العثماني'**
  String get uthmanicScript;

  /// No description provided for @madinaFont.
  ///
  /// In ar, this message translates to:
  /// **'خط المدينة'**
  String get madinaFont;

  /// No description provided for @display.
  ///
  /// In ar, this message translates to:
  /// **'العرض'**
  String get display;

  /// No description provided for @textAlignment.
  ///
  /// In ar, this message translates to:
  /// **'محاذاة النص'**
  String get textAlignment;

  /// No description provided for @alignJustify.
  ///
  /// In ar, this message translates to:
  /// **'متساوي'**
  String get alignJustify;

  /// No description provided for @alignCenter.
  ///
  /// In ar, this message translates to:
  /// **'وسط'**
  String get alignCenter;

  /// No description provided for @alignStart.
  ///
  /// In ar, this message translates to:
  /// **'يمين'**
  String get alignStart;

  /// No description provided for @themeMyQuran.
  ///
  /// In ar, this message translates to:
  /// **'قرآني'**
  String get themeMyQuran;

  /// No description provided for @themeSepia.
  ///
  /// In ar, this message translates to:
  /// **'سيبيا'**
  String get themeSepia;

  /// No description provided for @themeYourDeviceColors.
  ///
  /// In ar, this message translates to:
  /// **'ألوان جهازك'**
  String get themeYourDeviceColors;

  /// No description provided for @themeMyQuranDescription.
  ///
  /// In ar, this message translates to:
  /// **'المظهر الافتراضي الخاص بتطبيق \"قرآني\"'**
  String get themeMyQuranDescription;

  /// No description provided for @themeSepiaDescription.
  ///
  /// In ar, this message translates to:
  /// **'ألوان مشابهة للورق، مريحة للعين'**
  String get themeSepiaDescription;

  /// No description provided for @themeYourDeviceColorsDescription.
  ///
  /// In ar, this message translates to:
  /// **'يستخدم ألوان جهازك الشخصية مع التبديل التلقائي'**
  String get themeYourDeviceColorsDescription;

  /// No description provided for @sectionGeneral.
  ///
  /// In ar, this message translates to:
  /// **'عام'**
  String get sectionGeneral;

  /// No description provided for @sectionBackup.
  ///
  /// In ar, this message translates to:
  /// **'النسخ الاحتياطي'**
  String get sectionBackup;

  /// No description provided for @riwayaLoadFailed.
  ///
  /// In ar, this message translates to:
  /// **'تعذر تحميل الرواية'**
  String get riwayaLoadFailed;

  /// No description provided for @defaultTooltip.
  ///
  /// In ar, this message translates to:
  /// **'الافتراضي'**
  String get defaultTooltip;

  /// No description provided for @exportBackup.
  ///
  /// In ar, this message translates to:
  /// **'تصدير نسخة احتياطية'**
  String get exportBackup;

  /// No description provided for @exportBackupSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'مشاركة الملف — سيتم تنزيله تلقائياً إذا كانت المشاركة غير مدعومة'**
  String get exportBackupSubtitle;

  /// No description provided for @importBackup.
  ///
  /// In ar, this message translates to:
  /// **'استيراد نسخة احتياطية'**
  String get importBackup;

  /// No description provided for @importBackupSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'دمج مع البيانات الحالية أو استبدالها'**
  String get importBackupSubtitle;

  /// No description provided for @backupDate.
  ///
  /// In ar, this message translates to:
  /// **'التاريخ: {date}'**
  String backupDate(String date);

  /// No description provided for @backupCategoriesCount.
  ///
  /// In ar, this message translates to:
  /// **'التصنيفات: {count}'**
  String backupCategoriesCount(int count);

  /// No description provided for @backupBookmarksCount.
  ///
  /// In ar, this message translates to:
  /// **'العلامات: {count}'**
  String backupBookmarksCount(int count);

  /// No description provided for @backupNotesCount.
  ///
  /// In ar, this message translates to:
  /// **'الملاحظات: {count}'**
  String backupNotesCount(int count);

  /// No description provided for @chooseImportMethod.
  ///
  /// In ar, this message translates to:
  /// **'اختر طريقة الاستيراد:'**
  String get chooseImportMethod;

  /// No description provided for @merge.
  ///
  /// In ar, this message translates to:
  /// **'دمج'**
  String get merge;

  /// No description provided for @replace.
  ///
  /// In ar, this message translates to:
  /// **'استبدال'**
  String get replace;

  /// No description provided for @backupImportSuccess.
  ///
  /// In ar, this message translates to:
  /// **'✅ تم الاستيراد بنجاح'**
  String get backupImportSuccess;

  /// No description provided for @backupImportFailed.
  ///
  /// In ar, this message translates to:
  /// **'❌ فشل الاستيراد: {error}'**
  String backupImportFailed(String error);

  /// No description provided for @whatsNew.
  ///
  /// In ar, this message translates to:
  /// **'ما الجديد؟'**
  String get whatsNew;

  /// No description provided for @currentVersion.
  ///
  /// In ar, this message translates to:
  /// **'الحالي'**
  String get currentVersion;

  /// No description provided for @gotItThanks.
  ///
  /// In ar, this message translates to:
  /// **'فهمت، شكراً'**
  String get gotItThanks;

  /// No description provided for @whatsNewFixes.
  ///
  /// In ar, this message translates to:
  /// **'الإصلاحات'**
  String get whatsNewFixes;

  /// No description provided for @whatsNewNewFeatures.
  ///
  /// In ar, this message translates to:
  /// **'ميزات جديدة'**
  String get whatsNewNewFeatures;

  /// No description provided for @whatsNewOther.
  ///
  /// In ar, this message translates to:
  /// **'أخرى'**
  String get whatsNewOther;

  /// No description provided for @whatsNewImprovements.
  ///
  /// In ar, this message translates to:
  /// **'التحسينات'**
  String get whatsNewImprovements;

  /// No description provided for @whatsNewBookmarks.
  ///
  /// In ar, this message translates to:
  /// **'العلامات'**
  String get whatsNewBookmarks;

  /// No description provided for @whatsNewPerformance.
  ///
  /// In ar, this message translates to:
  /// **'الأداء'**
  String get whatsNewPerformance;

  /// No description provided for @whatsNewUserInterface.
  ///
  /// In ar, this message translates to:
  /// **'واجهة المستخدم'**
  String get whatsNewUserInterface;

  /// No description provided for @whatsNewNotes.
  ///
  /// In ar, this message translates to:
  /// **'الملاحظات'**
  String get whatsNewNotes;

  /// No description provided for @whatsNewSearch.
  ///
  /// In ar, this message translates to:
  /// **'البحث'**
  String get whatsNewSearch;

  /// No description provided for @whatsNewTextAndFonts.
  ///
  /// In ar, this message translates to:
  /// **'النص والخطوط'**
  String get whatsNewTextAndFonts;

  /// No description provided for @builtinCategoryDefault.
  ///
  /// In ar, this message translates to:
  /// **'عام'**
  String get builtinCategoryDefault;

  /// No description provided for @builtinCategoryMemorization.
  ///
  /// In ar, this message translates to:
  /// **'حفظ'**
  String get builtinCategoryMemorization;

  /// No description provided for @builtinCategoryReview.
  ///
  /// In ar, this message translates to:
  /// **'مراجعة'**
  String get builtinCategoryReview;

  /// No description provided for @builtinCategoryTafsir.
  ///
  /// In ar, this message translates to:
  /// **'تفسير'**
  String get builtinCategoryTafsir;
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
      <String>['ar', 'en', 'fr'].contains(locale.languageCode);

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
    case 'fr':
      return AppLocalizationsFr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
