import 'dart:async';

import 'package:dynamic_color/dynamic_color.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:my_quran/app/font_size_controller.dart';
import 'package:my_quran/l10n/app_localizations.dart';
import 'package:my_quran/app/models.dart';
import 'package:my_quran/app/pages/home_page.dart';
import 'package:my_quran/app/services/data_migration_service.dart';
import 'package:my_quran/app/services/reading_position_service.dart';
import 'package:my_quran/app/services/search_service.dart';
import 'package:my_quran/app/services/settings_service.dart';
import 'package:my_quran/app/settings_controller.dart';
import 'package:my_quran/app/theme.dart';
import 'package:my_quran/app/utils.dart';
import 'package:my_quran/quran/quran.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Initialize search index in background

  final settingsController = SettingsController(
    settingsService: SettingsService(),
  );
  await settingsController.init();

  unawaited(SearchService.init(settingsController.fontFamily.name));

  await Quran.instance.initialize(fontFamily: settingsController.fontFamily);
  await FontSizeController().initialize();

  SearchService.plainVerseProvider = Quran.instance.getVerseInPlainText;

  final lastPosition = await ReadingPositionService.loadPosition();
  debugPrint('📱 Last Position: $lastPosition');

  // FORCE TRANSPARENT STATUS BAR
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
    ),
  );

  // Edge-to-Edge mode for Android 10+ (Removes bottom black bar)
  await SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);

  await DataMigrationService.migrateBookmarkNotesToNotes();

  if (kIsWeb) {
    // Needed to show verse menu dialog correctly on Web right-clicking.
    await BrowserContextMenu.disableContextMenu();
  }

  runApp(MyApp(lastPosition, settingsController));
}

class MyApp extends StatelessWidget {
  const new(this.lastPosition, this.settingsController, {super.key});
  final ReadingPosition? lastPosition;
  final SettingsController settingsController;

  @override
  Widget build(BuildContext context) {
    return DynamicColorBuilder(
      builder: (lightDynamic, darkDynamic) {
        // dynamic_color 2.x schemes come from package:material_ui, a
        // different ColorScheme type than flutter/material's, so carry
        // over only the colors the app uses (see DynamicSchemeColors).
        final DynamicSchemeColors? lightScheme = lightDynamic == null
            ? null
            : (
                primary: lightDynamic.primary,
                secondary: lightDynamic.secondary,
                tertiary: lightDynamic.tertiary,
                primaryContainer: lightDynamic.primaryContainer,
              );
        final DynamicSchemeColors? darkScheme = darkDynamic == null
            ? null
            : (
                primary: darkDynamic.primary,
                secondary: darkDynamic.secondary,
                tertiary: darkDynamic.tertiary,
                primaryContainer: darkDynamic.primaryContainer,
              );
        settingsController.setDynamicColorSupport(
          supported: lightDynamic != null,
          lightScheme: lightScheme,
          darkScheme: darkScheme,
        );

        return ListenableBuilder(
          listenable: settingsController,
          builder: (context, child) {
            var appTheme = settingsController.appTheme;
            if (appTheme == AppTheme.dynamic &&
                !settingsController.supportsDynamicColor) {
              appTheme = AppTheme.myQuran;
            }

            final themes = buildThemes(
              appTheme,
              themeMode: settingsController.themeMode,
              deviceLightScheme: lightScheme,
              deviceDarkScheme: darkScheme,
            );

            return MaterialApp(
              title: 'My Quran',
              debugShowCheckedModeBanner: false,
              locale: settingsController.locale,
              supportedLocales: AppLocalizations.supportedLocales,
              // AppLocalizations.delegate only (not .localizationsDelegates):
              // material_ui has its own Material/Cupertino localizations,
              // and GlobalMaterialLocalizations here resolves to
              // material_ui's, matching its MaterialApp.
              localizationsDelegates: const [
                AppLocalizations.delegate,
                ...GlobalMaterialLocalizations.delegates,
              ],
              theme: themes.theme,
              darkTheme: themes.darkTheme,
              themeMode: settingsController.themeMode,
              builder: (context, child) => Theme(
                data: Theme.of(context).copyWith(
                  textTheme: context.textTheme.apply(
                    bodyColor: context.colorScheme.onSurface,
                    displayColor: context.colorScheme.onSurface,
                  ),
                ),
                child: child!,
              ),
              home: HomePage(
                initialPosition: lastPosition,
                settingsController: settingsController,
              ),
            );
          },
        );
      },
    );
  }
}
