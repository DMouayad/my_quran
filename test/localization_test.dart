import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_quran/app/localization.dart';
import 'package:my_quran/app/models.dart';
import 'package:my_quran/app/services/settings_service.dart';
import 'package:my_quran/app/settings_controller.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';

typedef CapturedStrings = ({
  String cancel,
  String surahName,
  String builtinCategory,
  String renamedCategory,
  bool isLatin,
});

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('ARB files', () {
    Map<String, dynamic> readArb(String language) =>
        jsonDecode(File('lib/l10n/app_$language.arb').readAsStringSync())
            as Map<String, dynamic>;

    for (final language in ['en', 'fr']) {
      test('ar and $language translate exactly the same keys', () {
        Set<String> messageKeys(Map<String, dynamic> arb) =>
            arb.keys.where((k) => !k.startsWith('@')).toSet();

        expect(messageKeys(readArb(language)), messageKeys(readArb('ar')));
      });

      test('no $language message is empty', () {
        for (final entry in readArb(language).entries) {
          if (entry.key.startsWith('@')) continue;
          expect(entry.value, isNotEmpty, reason: entry.key);
        }
      });
    }
  });

  void useInMemoryPrefs(Map<String, Object> data) {
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.withData(data);
  }

  group('SettingsService.loadLanguage', () {
    test('returns the saved language when supported', () async {
      useInMemoryPrefs({'language': 'en'});
      expect(await SettingsService().loadLanguage(), 'en');

      useInMemoryPrefs({'language': 'ar'});
      expect(await SettingsService().loadLanguage(), 'ar');
    });

    test(
      'unsupported saved values fall back to a supported language',
      () async {
        useInMemoryPrefs({'language': 'de'});
        final loaded = await SettingsService().loadLanguage();
        expect(SettingsService.supportedLanguages, contains(loaded));
      },
    );
  });

  group('SettingsController.language', () {
    test('ignores unsupported language codes', () async {
      useInMemoryPrefs({'language': 'ar'});
      final controller = SettingsController(settingsService: SettingsService());
      await controller.init();

      expect(controller.language, 'ar');
      expect(controller.locale.languageCode, 'ar');
      expect(controller.isEnglish, isFalse);

      controller.language = 'de';
      expect(controller.language, 'ar');

      controller.language = 'en';
      expect(controller.language, 'en');
      expect(controller.isEnglish, isTrue);
    });
  });

  group('localized helpers', () {
    Future<CapturedStrings> capture(WidgetTester tester, Locale locale) async {
      late CapturedStrings captured;

      await tester.pumpWidget(
        MaterialApp(
          locale: locale,
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: const [
            AppLocalizations.delegate,
            ...GlobalMaterialLocalizations.delegates,
          ],
          home: Builder(
            builder: (context) {
              captured = (
                cancel: context.l10n.cancel,
                surahName: context.localizedSurahName(1),
                builtinCategory: context.localizedCategoryTitle(
                  const BookmarkCategory(
                    id: 'default',
                    title: 'عام',
                    color: Colors.blue,
                  ),
                ),
                renamedCategory: context.localizedCategoryTitle(
                  const BookmarkCategory(
                    id: 'memorization',
                    title: 'My renamed category',
                    color: Colors.green,
                  ),
                ),
                isLatin: context.isLatinLocale,
              );
              return const SizedBox.shrink();
            },
          ),
        ),
      );
      await tester.pumpAndSettle();
      return captured;
    }

    testWidgets('English locale localizes strings and surah names', (
      tester,
    ) async {
      final captured = await capture(tester, const Locale('en'));

      expect(captured.cancel, 'Cancel');
      expect(captured.surahName, 'Al Fatiha');
      expect(captured.builtinCategory, 'General');
      // A renamed built-in category keeps the user's own title.
      expect(captured.renamedCategory, 'My renamed category');
      expect(captured.isLatin, isTrue);
    });

    testWidgets('French locale localizes strings and transliterates surahs', (
      tester,
    ) async {
      final captured = await capture(tester, const Locale('fr'));

      expect(captured.cancel, 'Annuler');
      expect(captured.surahName, 'Al Fatiha');
      expect(captured.builtinCategory, 'Général');
      expect(captured.renamedCategory, 'My renamed category');
      expect(captured.isLatin, isTrue);
    });

    testWidgets('Arabic locale keeps the original strings', (tester) async {
      final captured = await capture(tester, const Locale('ar'));

      expect(captured.cancel, 'إلغاء');
      expect(captured.surahName, 'الفاتحة');
      expect(captured.builtinCategory, 'عام');
      expect(captured.renamedCategory, 'My renamed category');
      expect(captured.isLatin, isFalse);
    });
  });
}
