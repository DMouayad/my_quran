import 'package:flutter/foundation.dart' show defaultTargetPlatform, kIsWeb;
import 'package:flutter/services.dart'
    show FilteringTextInputFormatter, TextInputFormatter;
import 'package:material_ui/material_ui.dart';
import 'package:my_quran/app/models.dart';

bool get isDesktopPlatform {
  return switch (defaultTargetPlatform) {
    TargetPlatform.windows ||
    TargetPlatform.macOS ||
    TargetPlatform.linux => true,
    _ => false,
  };
}

bool get isMobilePlatform {
  return switch (defaultTargetPlatform) {
    TargetPlatform.android || TargetPlatform.iOS => true,
    _ => false,
  };
}

// Legacy aliases — keep for compat with PR72 code that uses isDesktop/isMobile
bool get isDesktop => isDesktopPlatform;
bool get isMobile => isMobilePlatform;

bool get isDesktopOrWeb => kIsWeb || isDesktopPlatform;

/// Width-based layout signal (<700 = compact/phone)
bool isCompactWidth(BuildContext context) => MediaQuery.widthOf(context) < 700;
bool isCompactWidthFromConstraints(BoxConstraints c) => c.maxWidth < 700;

/// Formats [number] in the digit set of [style].
///
/// Deliberately keyed off the explicit [NumeralStyle] setting instead of
/// `package:intl`'s `NumberFormat`: in intl the generic `ar` locale
/// defaults to Latin digits (see dart-lang/i18n#197), which would
/// silently flip every Arabic UI user to `0–9`.
String formatNumber(int number, NumeralStyle style) {
  if (style.isWestern) return number.toString();

  const arabicNumerals = ['٠', '١', '٢', '٣', '٤', '٥', '٦', '٧', '٨', '٩'];
  final sign = number < 0 ? '-' : '';
  final digits = number.abs().toString().split('');
  return sign + digits.map((d) => arabicNumerals[int.parse(d)]).join();
}

/// Parses an integer typed/pasted in any supported digit set — Western
/// `0–9`, Arabic-Indic `٠–٩` (U+0660–U+0669) or Extended Arabic-Indic
/// `۰–۹` (U+06F0–U+06F9) — so numeric inputs accept whichever digits
/// the user's keyboard produces, regardless of [NumeralStyle].
int? parseLocalizedInt(String? value) {
  if (value == null || value.isEmpty) return null;

  final normalized = StringBuffer();
  for (final rune in value.runes) {
    if (rune >= 0x0660 && rune <= 0x0669) {
      normalized.writeCharCode(0x30 + (rune - 0x0660));
    } else if (rune >= 0x06F0 && rune <= 0x06F9) {
      normalized.writeCharCode(0x30 + (rune - 0x06F0));
    } else {
      normalized.writeCharCode(rune);
    }
  }
  return int.tryParse(normalized.toString());
}

/// [FilteringTextInputFormatter.digitsOnly] equivalent that also lets
/// Arabic-Indic digits through (see [parseLocalizedInt]).
TextInputFormatter get localizedDigitsFormatter =>
    FilteringTextInputFormatter.allow(
      RegExp('[0-9\u0660-\u0669\u06F0-\u06F9]'),
    );

extension ColorOpacity on Color {
  Color applyOpacity(double opacity) {
    assert(opacity >= 0.0 && opacity <= 1.0);
    return withAlpha((255.0 * opacity).round());
  }
}

extension ThemeContext on BuildContext {
  ColorScheme get colorScheme => Theme.of(this).colorScheme;
  TextTheme get textTheme => Theme.of(this).textTheme;
  String? get fontFamily => textTheme.bodyLarge?.fontFamily;
  bool get isDarkMode => colorScheme.brightness == Brightness.dark;

  bool get isHafsFontFamily => fontFamily == FontFamily.hafs.name;
  bool get isRustamFontFamily => fontFamily == FontFamily.rustam.name;
}

extension HexColor on Color {
  /// Converts this [Color] to a hexadecimal string in format #RRGGBB.
  /// Set `withAlpha` to `true` to include the alpha channel.
  String toHex({bool withAlpha = false, bool leadingHashSign = true}) {
    final int argb32 = toARGB32();
    final String hex =
        (withAlpha
            ? (argb32 >> 24 & 0xFF).toRadixString(16).padLeft(2, '0')
            : '') +
        (argb32 >> 16 & 0xFF).toRadixString(16).padLeft(2, '0') +
        (argb32 >> 8 & 0xFF).toRadixString(16).padLeft(2, '0') +
        (argb32 & 0xFF).toRadixString(16).padLeft(2, '0');

    return '${leadingHashSign ? '#' : ''}$hex';
  }
}
