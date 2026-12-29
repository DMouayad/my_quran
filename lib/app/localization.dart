import 'package:flutter/widgets.dart';
import 'package:my_quran/app/models.dart';
import 'package:my_quran/app/services/bookmark_service.dart';
import 'package:my_quran/l10n/app_localizations.dart';
import 'package:my_quran/quran/quran.dart';

export 'package:my_quran/l10n/app_localizations.dart' show AppLocalizations;

/// Localization accessors shared by widgets across the app.
extension LocalizationContext on BuildContext {
  /// The localized strings for the current locale.
  AppLocalizations get l10n => AppLocalizations.of(this);

  /// Whether the current locale is written in Latin letters, which the bundled
  /// Arabic fonts lack.
  bool get isLatinLocale => Localizations.localeOf(this).languageCode != 'ar';

  /// Surah name in the current locale's language (Arabic name for Arabic
  /// locales, transliteration for the others).
  String localizedSurahName(int surahNumber) => Quran.instance
      .getSurahNameLocalized(surahNumber, Localizations.localeOf(this));

  /// Display title for a bookmark [category].
  ///
  /// Built-in categories are translated by id, but only while their stored
  /// title is still the shipped Arabic default: a title the user renamed is
  /// user content and is always shown as stored.
  String localizedCategoryTitle(BookmarkCategory category) {
    final l10n = this.l10n;
    final localization = switch (category.id) {
      'default' => l10n.builtinCategoryDefault,
      'memorization' => l10n.builtinCategoryMemorization,
      'review' => l10n.builtinCategoryReview,
      'tafsir' => l10n.builtinCategoryTafsir,
      _ => null,
    };
    if (localization == null) return category.title;

    final shipped = BookmarkService.defaultCategories
        .where((c) => c.id == category.id)
        .firstOrNull;
    return shipped != null && category.title == shipped.title
        ? localization
        : category.title;
  }
}
