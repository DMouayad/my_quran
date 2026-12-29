// ignore_for_file: deprecated_member_use

// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get cancel => 'Cancel';

  @override
  String get delete => 'Delete';

  @override
  String get save => 'Save';

  @override
  String get add => 'Add';

  @override
  String get view => 'View';

  @override
  String get notes => 'Notes';

  @override
  String get go => 'Go';

  @override
  String get start => 'Start';

  @override
  String get stop => 'Stop';

  @override
  String get resume => 'Resume';

  @override
  String get reachedEndOfQuran => 'You have reached the end of the Quran';

  @override
  String get autoScroll => 'Auto-scroll';

  @override
  String get autoScrollVerticalOnlyMessage =>
      'Auto-scroll only works in vertical reading mode. Switch to vertical mode now?';

  @override
  String get switchToVertical => 'Switch to vertical';

  @override
  String get autoScrollStopped => 'Auto-scroll paused — tap to resume';

  @override
  String get autoScrollRequiresVerticalTooltip =>
      'Auto-scroll (requires vertical mode)';

  @override
  String get autoScrollStopTooltip => 'Stop — long-press to change speed';

  @override
  String get autoScrollStartTooltip =>
      'Start auto-scroll — long-press to change speed';

  @override
  String get appearance => 'Appearance';

  @override
  String get verseNotAvailableInRiwaya =>
      '(This verse is not available in this riwaya)';

  @override
  String get surahOrderLabel => 'Order';

  @override
  String get surahVersesLabel => 'Verses';

  @override
  String surahNamed(String surahName) {
    return 'Surah $surahName';
  }

  @override
  String verseNamed(String verse) {
    return 'Verse $verse';
  }

  @override
  String get bookmarks => 'Bookmarks';

  @override
  String get manageCategories => 'Manage categories';

  @override
  String allCategoriesCount(int count) {
    return 'All ($count)';
  }

  @override
  String get noBookmarksInCategory => 'No bookmarks in this category';

  @override
  String get noBookmarksYet => 'No bookmarks yet';

  @override
  String get tryAnotherCategoryOrViewAll =>
      'Try choosing another category or view all';

  @override
  String get longPressVerseToAddBookmark =>
      'Long-press any verse to add a bookmark';

  @override
  String verseAndPage(String verse, String page) {
    return 'Verse $verse  •  Page $page';
  }

  @override
  String get noNotes => 'No notes';

  @override
  String notesCount(String count) {
    return 'Notes: $count';
  }

  @override
  String get changeCategory => 'Change category';

  @override
  String verseNotInRiwayaShowingVerse(String verse, String targetVerse) {
    return 'Verse $verse is not available in this riwaya — showing verse $targetVerse';
  }

  @override
  String get changeBookmark => 'Edit bookmark';

  @override
  String get categoryChanged => 'Category changed ✓';

  @override
  String get bookmarkRemoved => 'Bookmark removed';

  @override
  String get deleteBookmark => 'Delete bookmark';

  @override
  String deleteBookmarkConfirm(String surahName, String verse) {
    return 'Delete the bookmark from Surah $surahName, verse $verse?';
  }

  @override
  String get bookmarkNow => 'Now';

  @override
  String bookmarkMinutesAgo(int count) {
    return '$count min ago';
  }

  @override
  String bookmarkHoursAgo(int count) {
    return '$count h ago';
  }

  @override
  String bookmarkDaysAgo(int count) {
    return '$count d ago';
  }

  @override
  String bookmarkWeeksAgo(int count) {
    return '$count w ago';
  }

  @override
  String get noCategories => 'No categories';

  @override
  String get defaultCategory => 'Default category';

  @override
  String get addNewCategory => 'Add new category';

  @override
  String get newCategory => 'New category';

  @override
  String get editCategory => 'Edit category';

  @override
  String get create => 'Create';

  @override
  String get deleteCategory => 'Delete category';

  @override
  String deleteCategoryConfirm(String title) {
    return 'Delete category \"$title\"?\nIts bookmarks will be moved to the default category.';
  }

  @override
  String get categoryName => 'Category name';

  @override
  String get color => 'Color';

  @override
  String get sort => 'Sort';

  @override
  String get notesSortUpdatedDesc => 'Last updated (newest)';

  @override
  String get notesSortUpdatedAsc => 'Last updated (oldest)';

  @override
  String get notesSortCreatedDesc => 'Creation date (newest)';

  @override
  String get notesSortCreatedAsc => 'Creation date (oldest)';

  @override
  String get searchInNotesHint => 'Search in notes...';

  @override
  String get filterBySurah => 'Filter by surah';

  @override
  String get allSurahs => 'All surahs';

  @override
  String get clearFilter => 'Clear filter';

  @override
  String noteSurahVerseLine(String surahName, String verse) {
    return 'Surah $surahName • Verse $verse';
  }

  @override
  String juzNamed(String juz) {
    return 'Juz $juz';
  }

  @override
  String hizbNamed(String hizb) {
    return 'Hizb $hizb';
  }

  @override
  String get enterHizbNumber => 'Enter hizb number';

  @override
  String get quarter => 'Quarter';

  @override
  String get first => 'First';

  @override
  String get second => 'Second';

  @override
  String get third => 'Third';

  @override
  String get enterJuzNumber => 'Enter juz number';

  @override
  String get enterPageNumber => 'Enter page number';

  @override
  String get pageNumberEmptyError => 'Please enter a page number';

  @override
  String get pageNumberInvalidError => 'Please enter a valid page number';

  @override
  String get noResultsEllipsis => 'No results...';

  @override
  String get page => 'Page';

  @override
  String get surah => 'Surah';

  @override
  String get juz => 'Juz';

  @override
  String get verse => 'Verse';

  @override
  String get searchForVerseHint => 'Search for a verse...';

  @override
  String get searchOperatorAllWords => 'All words';

  @override
  String get searchOperatorAnyWord => 'Any word';

  @override
  String searchOperatorMatch(String operator) {
    return 'Match: $operator';
  }

  @override
  String searchShowingOf(int shown, int total) {
    return 'Showing $shown of $total';
  }

  @override
  String searchResultsCount(int total) {
    return 'Results: $total';
  }

  @override
  String get searchMatchExact => 'Exact';

  @override
  String get searchMatchPrefix => 'Prefix';

  @override
  String get searchMatchContains => 'Contains';

  @override
  String get searchMatchFlexible => 'Flexible';

  @override
  String get noResults => 'No results';

  @override
  String get copied => 'Copied';

  @override
  String get copyVerse => 'Copy verse';

  @override
  String get addBookmark => 'Add bookmark';

  @override
  String get removeBookmark => 'Remove bookmark';

  @override
  String notesForVerse(String surahName, String verse) {
    return 'Notes • Surah $surahName • Verse $verse';
  }

  @override
  String get noNotesYet => 'No notes yet';

  @override
  String lastEdited(String date) {
    return 'Last edited: $date';
  }

  @override
  String get addNote => 'Add note';

  @override
  String get note => 'Note';

  @override
  String get writeYourNoteHint => 'Write your note here...';

  @override
  String pagesPerMinute(int ppm) {
    return '$ppm pages/min';
  }

  @override
  String get language => 'Language';

  @override
  String get chooseLanguage => 'Choose language';

  @override
  String get riwaya => 'Riwaya';

  @override
  String get chooseRiwaya => 'Choose riwaya';

  @override
  String get hafsAnAsim => 'Hafs an Asim';

  @override
  String get warshAnNafi => 'Warsh an Nafi';

  @override
  String get readingMethod => 'Reading method';

  @override
  String get bookMode => 'Book mode';

  @override
  String get bookModeSubtitle => 'Swipe to turn pages';

  @override
  String get keepScreenOn => 'Keep screen on';

  @override
  String get keepScreenOnSubtitle =>
      'Prevent the screen from switching off while reading';

  @override
  String get pinnedBar => 'Pinned bar';

  @override
  String get showHizbNumber => 'Show hizb number';

  @override
  String get showHizbNumberSubtitle =>
      'Show the hizb number instead of the juz number in the pinned bar';

  @override
  String get hideQuarterNumber => 'Hide quarter number';

  @override
  String get hideQuarterNumberSubtitle =>
      'Show only the hizb number without dividing it into quarters';

  @override
  String get numerals => 'Numerals';

  @override
  String get numeralType => 'Numeral type';

  @override
  String get autoScrollRequiresVerticalMode => 'Requires vertical mode';

  @override
  String get autoScrollRunningTapToStop => 'Running — tap to stop';

  @override
  String get autoScrollStoppedTapToStart => 'Stopped — tap to start';

  @override
  String get speed => 'Speed';

  @override
  String get theme => 'Theme';

  @override
  String get blackBackgroundDarkMode => 'Black background in dark mode';

  @override
  String get blackBackgroundDarkModeSubtitle =>
      'Pure black background for AMOLED screens';

  @override
  String get font => 'Font';

  @override
  String get fontSize => 'Font size';

  @override
  String get lineHeight => 'Line height';

  @override
  String get automatic => 'Automatic';

  @override
  String get fontWeight => 'Font weight';

  @override
  String get normal => 'Normal';

  @override
  String get bold => 'Bold';

  @override
  String get fontType => 'Font type';

  @override
  String get uthmanicScript => 'Uthmanic script';

  @override
  String get madinaFont => 'Madina font';

  @override
  String get display => 'Display';

  @override
  String get textAlignment => 'Text alignment';

  @override
  String get alignJustify => 'Justify';

  @override
  String get alignCenter => 'Center';

  @override
  String get alignStart => 'Start';

  @override
  String get themeMyQuran => 'My Quran';

  @override
  String get themeSepia => 'Sepia';

  @override
  String get themeYourDeviceColors => 'Your device colors';

  @override
  String get themeMyQuranDescription =>
      'The default look of the \"My Quran\" app';

  @override
  String get themeSepiaDescription => 'Paper-like colors, easy on the eyes';

  @override
  String get themeYourDeviceColorsDescription =>
      'Uses your device colors with automatic switching';

  @override
  String get sectionGeneral => 'General';

  @override
  String get sectionBackup => 'Backup';

  @override
  String get riwayaLoadFailed => 'Could not load the riwaya';

  @override
  String get defaultTooltip => 'Default';

  @override
  String get exportBackup => 'Export backup';

  @override
  String get exportBackupSubtitle =>
      'Share the file — it downloads automatically if sharing is unsupported';

  @override
  String get importBackup => 'Import backup';

  @override
  String get importBackupSubtitle => 'Merge with existing data or replace it';

  @override
  String backupDate(String date) {
    return 'Date: $date';
  }

  @override
  String backupCategoriesCount(int count) {
    return 'Categories: $count';
  }

  @override
  String backupBookmarksCount(int count) {
    return 'Bookmarks: $count';
  }

  @override
  String backupNotesCount(int count) {
    return 'Notes: $count';
  }

  @override
  String get chooseImportMethod => 'Choose how to import:';

  @override
  String get merge => 'Merge';

  @override
  String get replace => 'Replace';

  @override
  String get backupImportSuccess => '✅ Import successful';

  @override
  String backupImportFailed(String error) {
    return '❌ Import failed: $error';
  }

  @override
  String get whatsNew => 'What\'\'s new?';

  @override
  String get currentVersion => 'Current';

  @override
  String get gotItThanks => 'Got it, thanks';

  @override
  String get whatsNewFixes => 'Fixes';

  @override
  String get whatsNewNewFeatures => 'New features';

  @override
  String get whatsNewOther => 'Other';

  @override
  String get whatsNewImprovements => 'Improvements';

  @override
  String get whatsNewBookmarks => 'Bookmarks';

  @override
  String get whatsNewPerformance => 'Performance';

  @override
  String get whatsNewUserInterface => 'User interface';

  @override
  String get whatsNewNotes => 'Notes';

  @override
  String get whatsNewSearch => 'Search';

  @override
  String get whatsNewTextAndFonts => 'Text and fonts';

  @override
  String get builtinCategoryDefault => 'General';

  @override
  String get builtinCategoryMemorization => 'Memorization';

  @override
  String get builtinCategoryReview => 'Review';

  @override
  String get builtinCategoryTafsir => 'Tafsir';
}
