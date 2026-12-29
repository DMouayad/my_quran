import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_quran/app/localization.dart';
import 'package:my_quran/app/models.dart';
import 'package:my_quran/app/services/settings_service.dart';
import 'package:my_quran/app/settings_controller.dart';
import 'package:my_quran/app/widgets/settings/settings_screen.dart';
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

      useInMemoryPrefs({'language': 'fr'});
      expect(await SettingsService().loadLanguage(), 'fr');
    });

    test('first-run default follows a supported device language', () {
      expect(SettingsService.firstRunLanguageFor('fr'), 'fr');
      expect(SettingsService.firstRunLanguageFor('en'), 'en');
      expect(SettingsService.firstRunLanguageFor('ar'), 'ar');
      expect(SettingsService.firstRunLanguageFor('de'), 'ar');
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

  group('SettingsService.defaultNumeralStyleForLocale', () {
    test('supported non-Arabic languages use Western digits', () {
      expect(
        SettingsService.defaultNumeralStyleForLocale(const Locale('fr')),
        NumeralStyle.western,
      );
      expect(
        SettingsService.defaultNumeralStyleForLocale(const Locale('en')),
        NumeralStyle.western,
      );
    });

    test('Arabic uses Arabic-Indic except in Western-digit regions', () {
      expect(
        SettingsService.defaultNumeralStyleForLocale(const Locale('ar')),
        NumeralStyle.arabicIndic,
      );
      expect(
        SettingsService.defaultNumeralStyleForLocale(const Locale('ar', 'DZ')),
        NumeralStyle.western,
      );
      // An unsupported language gets no Western-digit default from this.
      expect(
        SettingsService.defaultNumeralStyleForLocale(const Locale('de')),
        NumeralStyle.arabicIndic,
      );
    });
  });

  group('SettingsController.language', () {
    test('ignores unsupported language codes', () async {
      useInMemoryPrefs({'language': 'ar'});
      final controller = SettingsController(settingsService: SettingsService());
      await controller.init();

      expect(controller.language, 'ar');
      expect(controller.locale.languageCode, 'ar');
      expect(controller.isLatin, isFalse);

      controller.language = 'de';
      expect(controller.language, 'ar');

      controller.language = 'en';
      expect(controller.language, 'en');
      expect(controller.isLatin, isTrue);

      controller.language = 'fr';
      expect(controller.language, 'fr');
      expect(controller.locale.languageCode, 'fr');
      expect(controller.isLatin, isTrue);

      controller.language = 'de';
      expect(controller.language, 'fr');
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

  group('GeneralSettings at narrow widths', () {
    for (final width in [360.0, 320.0]) {
      testWidgets('shows the three-language picker without overflow at '
          '${width.toInt()} px', (tester) async {
        tester.view.physicalSize = Size(width, 900);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.reset);

        useInMemoryPrefs({'language': 'fr'});
        final controller = SettingsController(
          settingsService: SettingsService(),
        );
        await controller.init();

        await tester.pumpWidget(
          MaterialApp(
            locale: const Locale('fr'),
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: const [
              AppLocalizations.delegate,
              ...GlobalMaterialLocalizations.delegates,
            ],
            home: Scaffold(
              body: SingleChildScrollView(
                child: GeneralSettings(settingsController: controller),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('Français'), findsOneWidget);
        expect(tester.takeException(), isNull);
      });
    }
  });
}
