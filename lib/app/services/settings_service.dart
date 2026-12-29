import 'dart:async';
import 'dart:ui' show FontWeight, Locale, PlatformDispatcher;

import 'package:material_ui/material_ui.dart' show ThemeMode;
import 'package:my_quran/app/models.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsService {
  static const String _appThemeKey = 'app_theme';
  static const String _trueBlackKey = 'true_black';
  static const String _hizbDisplayKey = 'hizb_display';
  static const String _numeralStyleKey = 'numeral_style';

  final _prefs = SharedPreferencesAsync();

  static const String _languageKey = 'language';

  /// Language codes the UI is localized for (`ar` template, `en`, `fr`).
  static const Set<String> supportedLanguages = {'ar', 'en', 'fr'};

  Future<void> setLanguage(String language) async {
    if (!supportedLanguages.contains(language)) return;
    await _prefs.setString(_languageKey, language);
  }

  /// App language (`ar`/`en`/`fr`). First run (nothing saved yet) follows the
  /// device locale when it is supported, and is Arabic otherwise —
  /// and the computed default is persisted so it stays stable afterwards.
  /// An explicit choice in Settings always wins.
  Future<String> loadLanguage() async {
    final saved = await _prefs.getString(_languageKey);
    if (saved != null && supportedLanguages.contains(saved)) return saved;

    final language = firstRunLanguageFor(
      PlatformDispatcher.instance.locale.languageCode,
    );
    unawaited(setLanguage(language)); // persist first-run default
    return language;
  }

  /// First-run language for a device reporting [deviceLanguageCode]: that
  /// language when it is supported, Arabic otherwise.
  static String firstRunLanguageFor(String deviceLanguageCode) =>
      supportedLanguages.contains(deviceLanguageCode)
      ? deviceLanguageCode
      : 'ar';

  Future<void> setFontFamily(FontFamily fontFamily) async {
    await _prefs.setInt('fontFamily', fontFamily.index);
  }

  Future<FontFamily> loadFontFamily() async {
    final index = await _prefs.getInt('fontFamily');
    if (index != null && index >= 0 && index < FontFamily.values.length) {
      return FontFamily.values[index];
    }
    unawaited(setFontFamily(FontFamily.defaultFontFamily)); // update if invalid
    return FontFamily.defaultFontFamily;
  }

  Future<void> setFontSize(int fontSize) async {
    await _prefs.setInt('fontSize', fontSize);
  }

  Future<int> loadFontSize() async {
    final fontSize = await _prefs.getInt('fontSize') ?? 18;
    return fontSize;
  }

  Future<void> setTheme(ThemeMode themeMode) async {
    await _prefs.setInt('theme', themeMode.index);
  }

  Future<ThemeMode> loadTheme() async {
    final themeIndex = await _prefs.getInt('theme') ?? 0;
    return ThemeMode.values[themeIndex];
  }

  Future<void> setFontWeight(FontWeight fontWeight) async {
    await _prefs.setInt('fontWeight', fontWeight.index);
  }

  Future<FontWeight> loadFontWeight() async {
    final index = await _prefs.getInt('fontWeight');
    if (index != null && index >= 0 && index < FontWeight.values.length) {
      return FontWeight.values[index];
    }
    return FontWeight.w500;
  }

  Future<void> setIsHorizontalScrolling(bool value) async {
    await _prefs.setBool('is_horizontal', value);
  }

  Future<bool> loadIsHorizontalScroling() async {
    return await _prefs.getBool('is_horizontal') ?? false;
  }

  Future<bool> loadKeepScreenOn() async {
    return await _prefs.getBool('keep_screen_on') ?? false;
  }

  Future<void> setKeepScreenOn(bool value) async {
    await _prefs.setBool('keep_screen_on', value);
  }

  static const String _autoScrollEnabledKey = 'auto_scroll_enabled';
  static const String _autoScrollIntervalKey = 'auto_scroll_interval_ms';

  Future<bool> loadAutoScrollEnabled() async {
    return await _prefs.getBool(_autoScrollEnabledKey) ?? false;
  }

  Future<void> setAutoScrollEnabled(bool value) async {
    await _prefs.setBool(_autoScrollEnabledKey, value);
  }

  /// Auto-scroll advance interval in milliseconds (smaller = faster).
  Future<int> loadAutoScrollIntervalMs() async {
    return await _prefs.getInt(_autoScrollIntervalKey) ?? 20000;
  }

  Future<void> setAutoScrollIntervalMs(int value) async {
    await _prefs.setInt(_autoScrollIntervalKey, value);
  }

  Future<AppTheme> loadAppTheme() async {
    final value = await _prefs.getString(_appThemeKey);
    return AppTheme.values.firstWhere(
      (e) => e.name == value,
      orElse: () => AppTheme.myQuran,
    );
  }

  Future<void> setAppTheme(AppTheme theme) async {
    await _prefs.setString(_appThemeKey, theme.name);
  }

  static const String _textAlignKey = 'text_align';

  Future<TextAlignOption> loadTextAlign() async {
    final value = await _prefs.getString(_textAlignKey);
    return TextAlignOption.values.firstWhere(
      (e) => e.name == value,
      orElse: () => TextAlignOption.justify,
    );
  }

  static const String _themeModeKey = 'theme_mode';
  Future<void> setTextAlign(TextAlignOption align) async {
    await _prefs.setString(_textAlignKey, align.name);
  }

  Future<ThemeMode> loadThemeMode() async {
    final value = await _prefs.getString(_themeModeKey);
    return switch (value) {
      'light' => ThemeMode.light,
      'dark' => ThemeMode.dark,
      _ => ThemeMode.system,
    };
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    await _prefs.setString(_themeModeKey, mode.name);
  }

  Future<void> setUseTrueBlackBgColor(bool value) async {
    await _prefs.setBool(_trueBlackKey, value);
  }

  Future<bool> loadUseTrueBlackBgColor() async {
    return await _prefs.getBool(_trueBlackKey) ?? false;
  }

  Future<void> setHizbDisplay(HizbDisplay value) async {
    await _prefs.setString(_hizbDisplayKey, value.name);
  }

  Future<HizbDisplay> loadHizbDisplay() async {
    final name = await _prefs.getString(_hizbDisplayKey);
    try {
      return name == null
          ? HizbDisplay.hidden
          : HizbDisplay.values.byName(name);
    } catch (e) {
      return HizbDisplay.hidden;
    }
  }

  Future<void> setNumeralStyle(NumeralStyle value) async {
    await _prefs.setString(_numeralStyleKey, value.name);
  }

  /// First-run default (no saved preference): Western digits for devices
  /// in a supported non-Arabic language (currently English and French),
  /// and where the device locale's region conventionally uses them —
  /// Algeria, Morocco and Tunisia (CLDR ar-DZ/ar-MA/ar-TN default
  /// numbering system is `latn`) — and Eastern Arabic numerals everywhere
  /// else, which is also the historical app behaviour. The computed
  /// default is persisted so it stays stable afterwards. An explicit user
  /// choice in Settings always wins over this.
  Future<NumeralStyle> loadNumeralStyle() async {
    final name = await _prefs.getString(_numeralStyleKey);
    if (name != null) {
      try {
        return NumeralStyle.values.byName(name);
      } catch (e) {
        // fall through to the device default below
      }
    }
    final style = defaultNumeralStyleForLocale(
      PlatformDispatcher.instance.locale,
    );
    unawaited(setNumeralStyle(style)); // persist first-run default
    return style;
  }

  /// First-run numeral style for a device in [locale]: Western digits for
  /// any supported non-Arabic language, plus the Western-digit Arabic
  /// regions, Eastern Arabic numerals otherwise. Derived from
  /// [supportedLanguages] so a new language needs no second edit here.
  static NumeralStyle defaultNumeralStyleForLocale(Locale locale) {
    if (locale.languageCode != 'ar' &&
        supportedLanguages.contains(locale.languageCode)) {
      return NumeralStyle.western;
    }
    const westernDigitRegions = {'DZ', 'MA', 'TN'};
    if (westernDigitRegions.contains(locale.countryCode)) {
      return NumeralStyle.western;
    }
    return NumeralStyle.arabicIndic;
  }
}
