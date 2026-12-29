import 'dart:async';
import 'dart:ui' show FontWeight, Locale;

import 'package:flutter/foundation.dart' show ChangeNotifier, debugPrint;
import 'package:material_ui/material_ui.dart' show ThemeMode;
import 'package:my_quran/app/models.dart';
import 'package:my_quran/app/theme.dart';
import 'package:my_quran/app/services/search_service.dart';
import 'package:my_quran/app/services/settings_service.dart';
import 'package:my_quran/quran/quran.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

class SettingsController extends ChangeNotifier {
  new({required this.settingsService});

  final SettingsService settingsService;

  SettingSection _section = SettingSection.appearance;
  String _language = 'ar';
  FontFamily _fontFamily = FontFamily.rustam;
  FontWeight _fontWeight = FontWeight.w500;
  AppTheme _appTheme = AppTheme.myQuran;
  bool _isHorizontalScrolling = true;
  bool _keepScreenOn = true;
  bool _autoScrollEnabled = false;
  int _autoScrollIntervalMs = 20000;

  TextAlignOption _textAlign = TextAlignOption.justify;
  bool _supportsDynamicColor = false;
  DynamicSchemeColors? _deviceLightScheme;
  DynamicSchemeColors? _deviceDarkScheme;
  ThemeMode _themeMode = ThemeMode.system;
  bool _useTrueBlackBgColor = false;
  HizbDisplay _hizbDisplay = HizbDisplay.hidden;
  NumeralStyle _numeralStyle = NumeralStyle.arabicIndic;
  bool _isSwitchingDataset = false;

  // ── Getters ──

  SettingSection get section => _section;
  bool get supportsDynamicColor => _supportsDynamicColor;
  AppTheme get appTheme => _appTheme;
  bool get keepScreenOn => _keepScreenOn;
  bool get autoScrollEnabled => _autoScrollEnabled;
  int get autoScrollIntervalMs => _autoScrollIntervalMs;

  set autoScrollEnabled(bool value) {
    _autoScrollEnabled = value;
    notifyListeners();
  }

  set autoScrollIntervalMs(int value) {
    _autoScrollIntervalMs = value;
    settingsService.setAutoScrollIntervalMs(value);
    notifyListeners();
  }

  bool get isHorizontalScrolling => _isHorizontalScrolling;
  String get language => _language;

  /// Current app locale, derived from [language] (`ar`/`en`/`fr`).
  Locale get locale => Locale(_language);

  /// Whether the UI language is written in Latin letters (English/French),
  /// which the bundled Arabic fonts lack — the context-free counterpart of
  /// `BuildContext.isLatinLocale`.
  bool get isLatin => _language != 'ar';
  FontFamily get fontFamily => _fontFamily;
  FontWeight get fontWeight => _fontWeight;
  TextAlignOption get textAlign => _textAlign;

  /// True while a riwaya/script dataset swap is in flight. Settings tabs that
  /// can trigger one disable their switchers so rapid taps can't stack
  /// concurrent loads (the data layer in `Quran._applyFont` is token-guarded
  /// too; this is the UI half).
  bool get isSwitchingDataset => _isSwitchingDataset;

  ThemeMode get themeMode => _themeMode;
  bool get useTrueBlackBgColor => _useTrueBlackBgColor;

  DynamicSchemeColors? get deviceLightScheme => _deviceLightScheme;
  DynamicSchemeColors? get deviceDarkScheme => _deviceDarkScheme;
  HizbDisplay get hizbDisplay => _hizbDisplay;
  NumeralStyle get numeralStyle => _numeralStyle;

  FontWeight get fontWeightForCurrentFamily =>
      fontFamily == FontFamily.rustam ? FontWeight.w500 : _fontWeight;

  // ── Setters ──

  set section(SettingSection value) {
    _section = value;
    notifyListeners();
  }

  set appTheme(AppTheme value) {
    _appTheme = value;
    notifyListeners();
    settingsService.setAppTheme(value);
  }

  set isHorizontalScrolling(bool value) {
    _isHorizontalScrolling = value;
    notifyListeners();
    settingsService.setIsHorizontalScrolling(value);
  }

  set language(String value) {
    if (!SettingsService.supportedLanguages.contains(value)) return;
    if (_language == value) return;
    _language = value;
    notifyListeners();
    settingsService.setLanguage(value);
  }

  set fontFamily(FontFamily value) {
    _fontFamily = value;
    settingsService.setFontFamily(value);
    notifyListeners();
  }

  set fontWeight(FontWeight value) {
    _fontWeight = value;
    notifyListeners();
    settingsService.setFontWeight(value);
  }

  set textAlign(TextAlignOption value) {
    _textAlign = value;
    notifyListeners();
    settingsService.setTextAlign(value);
  }

  set themeMode(ThemeMode value) {
    _themeMode = value;
    notifyListeners();
    settingsService.setThemeMode(value);
  }

  set useTrueBlackBgColor(bool value) {
    _useTrueBlackBgColor = value;
    notifyListeners();
    settingsService.setUseTrueBlackBgColor(value);
  }

  set hizbDisplay(HizbDisplay value) {
    _hizbDisplay = value;
    settingsService.setHizbDisplay(value);
    notifyListeners();
  }

  set numeralStyle(NumeralStyle value) {
    _numeralStyle = value;
    settingsService.setNumeralStyle(value);
    notifyListeners();
  }
  // ── Actions ──

  /// Loads the dataset backing [next] first and only then persists the font,
  /// so the persisted font never points at not-yet-loaded data (not even if
  /// the app is killed mid-switch). A failed load keeps the current font —
  /// there is nothing to revert.
  ///
  /// Returns `true` when the switch happened, `false` when the dataset
  /// failed to load and `null` when the request was ignored (a switch is
  /// already in flight, or [next] is already active).
  Future<bool?> switchDataset(FontFamily next) async {
    if (_isSwitchingDataset || next == _fontFamily) return null;
    _isSwitchingDataset = true;
    notifyListeners();
    try {
      await Quran.instance.useDatasourceForFont(next);
      fontFamily = next;
      // Idempotent per index file, so this is a no-op unless the riwaya
      // actually changed — and it keeps the index from going stale.
      unawaited(SearchService.init(next.name));
      return true;
    } catch (_) {
      return false;
    } finally {
      _isSwitchingDataset = false;
      notifyListeners();
    }
  }

  void toggleThemeMode() {
    _themeMode = switch (_themeMode) {
      ThemeMode.system => ThemeMode.light,
      ThemeMode.light => ThemeMode.dark,
      ThemeMode.dark => ThemeMode.system,
    };
    notifyListeners();
    settingsService.setThemeMode(_themeMode);
  }

  Future<void> toggleKeepScreenOn() async {
    _keepScreenOn = !_keepScreenOn;
    await _applyWakelock();
    await settingsService.setKeepScreenOn(_keepScreenOn);
    notifyListeners();
  }

  Future<void> _applyWakelock() async {
    try {
      if (_keepScreenOn) {
        await WakelockPlus.enable();
      } else {
        await WakelockPlus.disable();
      }
    } catch (_) {
      // errors due to unsupported platforms, etc..
    }
  }

  void setDynamicColorSupport({
    required bool supported,
    DynamicSchemeColors? lightScheme,
    DynamicSchemeColors? darkScheme,
  }) {
    _supportsDynamicColor = supported;
    _deviceLightScheme = lightScheme;
    _deviceDarkScheme = darkScheme;
  }

  Future<void> init() async {
    _language = await settingsService.loadLanguage();
    _appTheme = await settingsService.loadAppTheme();
    _fontFamily = await settingsService.loadFontFamily();
    _fontWeight = await settingsService.loadFontWeight();
    _isHorizontalScrolling = await settingsService.loadIsHorizontalScroling();
    _themeMode = await settingsService.loadThemeMode();
    _keepScreenOn = await settingsService.loadKeepScreenOn();
    final loadedInterval = await settingsService.loadAutoScrollIntervalMs();
    _autoScrollIntervalMs = loadedInterval.clamp(5000, 60000);

    _textAlign = await settingsService.loadTextAlign();
    _useTrueBlackBgColor = await settingsService.loadUseTrueBlackBgColor();
    _hizbDisplay = await settingsService.loadHizbDisplay();
    _numeralStyle = await settingsService.loadNumeralStyle();

    unawaited(_applyWakelock());

    debugPrint('✅ Loaded settings');
    debugPrint('📏 Theme: $appTheme');
    debugPrint('📏 Font Family: ${_fontFamily.name}');
    debugPrint('📏 Font Weight: ${_fontWeight.value}');
    debugPrint('Keep screen on: $_keepScreenOn');
    debugPrint('Is book mode: $_isHorizontalScrolling');
    notifyListeners();
  }
}
