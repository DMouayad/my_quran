import 'package:flutter_test/flutter_test.dart';
import 'package:my_quran/app/models.dart';
import 'package:my_quran/app/utils.dart';

void main() {
  group('formatNumber', () {
    test('arabicIndic maps digits to Eastern Arabic numerals', () {
      expect(formatNumber(0, NumeralStyle.arabicIndic), '٠');
      expect(formatNumber(604, NumeralStyle.arabicIndic), '٦٠٤');
      expect(formatNumber(286, NumeralStyle.arabicIndic), '٢٨٦');
    });

    test('western keeps Latin digits', () {
      expect(formatNumber(604, NumeralStyle.western), '604');
      expect(formatNumber(0, NumeralStyle.western), '0');
    });

    test('negative numbers keep their sign in both styles', () {
      expect(formatNumber(-12, NumeralStyle.arabicIndic), '-١٢');
      expect(formatNumber(-12, NumeralStyle.western), '-12');
    });
  });

  group('parseLocalizedInt', () {
    test('accepts Western digits', () {
      expect(parseLocalizedInt('604'), 604);
    });

    test('accepts Arabic-Indic digits', () {
      expect(parseLocalizedInt('٦٠٤'), 604);
    });

    test('accepts Extended Arabic-Indic digits', () {
      expect(parseLocalizedInt('۶۰۴'), 604);
    });

    test('accepts mixed digit sets', () {
      expect(parseLocalizedInt('6٠4'), 604);
    });

    test('returns null for empty/invalid input', () {
      expect(parseLocalizedInt(null), isNull);
      expect(parseLocalizedInt(''), isNull);
      expect(parseLocalizedInt('abc'), isNull);
    });

    test('round-trips formatNumber output', () {
      for (final style in NumeralStyle.values) {
        expect(parseLocalizedInt(formatNumber(286, style)), 286);
      }
    });
  });
}
