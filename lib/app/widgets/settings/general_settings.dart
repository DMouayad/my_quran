part of 'settings_screen.dart';

/// Autonyms for `SettingsService.supportedLanguages`, shown untranslated in
/// the language picker so it stays usable in any active language.
const _languageAutonyms = {'ar': 'العربية', 'en': 'English', 'fr': 'Français'};

class GeneralSettings extends StatelessWidget {
  const new({required this.settingsController, super.key});

  final SettingsController settingsController;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final hizbHidden = settingsController.hizbDisplay.isHidden;
    final isWarsh = settingsController.fontFamily == FontFamily.warsh;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SettingsGroup(
          title: l10n.language,
          children: [
            _SegmentedRow(
              label: l10n.chooseLanguage,
              icon: Icons.language,
              child: SegmentedButton<String>(
                style: _segmentStyle(context.colorScheme),
                // The check mark would leave no room for three names on a
                // narrow phone.
                showSelectedIcon: false,
                // Autonyms: intentionally not translated, so the picker
                // stays usable whichever language is currently active.
                // Built from supportedLanguages so adding a language needs
                // no second edit here.
                segments: [
                  for (final language in SettingsService.supportedLanguages)
                    ButtonSegment(
                      value: language,
                      label: Text(_languageAutonyms[language] ?? language),
                    ),
                ],
                selected: {settingsController.language},
                onSelectionChanged: (selected) =>
                    settingsController.language = selected.first,
              ),
            ),
          ],
        ),
        SettingsGroup(
          title: l10n.riwaya,
          children: [
            _SegmentedRow(
              label: l10n.chooseRiwaya,
              icon: Icons.record_voice_over_outlined,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SegmentedButton<bool>(
                    segments: [
                      ButtonSegment(value: false, label: Text(l10n.hafsAnAsim)),
                      ButtonSegment(
                        value: true,
                        label: Text(
                          l10n.warshAnNafi,
                          style: TextStyle(fontFamily: FontFamily.warsh.name),
                        ),
                      ),
                    ],
                    style: _segmentStyle(context.colorScheme),
                    selected: {isWarsh},
                    onSelectionChanged: settingsController.isSwitchingDataset
                        ? null
                        : (newSet) => _switchDataset(
                            context,
                            settingsController,
                            newSet.first ? FontFamily.warsh : FontFamily.hafs,
                          ),
                  ),
                  if (settingsController.isSwitchingDataset) ...[
                    const SizedBox(height: 8),
                    const LinearProgressIndicator(),
                  ],
                ],
              ),
            ),
          ],
        ),
        SettingsGroup(
          title: l10n.readingMethod,
          children: [
            _ToggleRow(
              icon: Icons.swipe,
              title: l10n.bookMode,
              subtitle: l10n.bookModeSubtitle,
              value: settingsController.isHorizontalScrolling,
              onChanged: (v) => settingsController.isHorizontalScrolling = v,
            ),
            _ToggleRow(
              icon: Icons.lightbulb_outline,
              title: l10n.keepScreenOn,
              subtitle: l10n.keepScreenOnSubtitle,
              value: settingsController.keepScreenOn,
              onChanged: (_) => settingsController.toggleKeepScreenOn(),
            ),
          ],
        ),
        SettingsGroup(
          title: l10n.pinnedBar,
          children: [
            _ToggleRow(
              icon: Icons.numbers_outlined,
              title: l10n.showHizbNumber,
              subtitle: l10n.showHizbNumberSubtitle,
              value: !hizbHidden,
              onChanged: (displayed) =>
                  settingsController.hizbDisplay = displayed
                  ? HizbDisplay.replaceJuzWithQuarter
                  : HizbDisplay.hidden,
            ),
            _ToggleRow(
              enabled: !hizbHidden,
              icon: Icons.hide_source,
              title: l10n.hideQuarterNumber,
              subtitle: l10n.hideQuarterNumberSubtitle,
              value: !settingsController.hizbDisplay.withQuarter,
              onChanged: (hidden) => settingsController.hizbDisplay = hidden
                  ? HizbDisplay.replaceJuz
                  : HizbDisplay.replaceJuzWithQuarter,
            ),
          ],
        ),
        SettingsGroup(
          title: l10n.numerals,
          children: [
            _SegmentedRow(
              label: l10n.numeralType,
              icon: Icons.numbers_outlined,
              child: SegmentedButton<NumeralStyle>(
                style: _segmentStyle(context.colorScheme),
                segments: const [
                  ButtonSegment(
                    value: NumeralStyle.arabicIndic,
                    label: Text('٠١٢٣'),
                  ),
                  ButtonSegment(
                    value: NumeralStyle.western,
                    label: Text('0123'),
                  ),
                ],
                selected: {settingsController.numeralStyle},
                onSelectionChanged: (selected) =>
                    settingsController.numeralStyle = selected.first,
              ),
            ),
          ],
        ),
        SettingsGroup(
          title: l10n.autoScroll,
          children: [
            ListenableBuilder(
              listenable: settingsController,
              builder: (context, _) {
                final isHorizontal = settingsController.isHorizontalScrolling;
                final isScrolling = settingsController.autoScrollEnabled;
                final l10n = context.l10n;
                return _ToggleRow(
                  icon: isScrolling
                      ? Icons.pause_circle_filled_outlined
                      : Icons.keyboard_double_arrow_down_outlined,
                  title: l10n.autoScroll,
                  subtitle: isHorizontal
                      ? l10n.autoScrollRequiresVerticalMode
                      : isScrolling
                      ? l10n.autoScrollRunningTapToStop
                      : l10n.autoScrollStoppedTapToStart,
                  value: isScrolling && !isHorizontal,
                  enabled: !isHorizontal,
                  onChanged: (_) {
                    settingsController.autoScrollEnabled = !isScrolling;
                  },
                );
              },
            ),
            ListenableBuilder(
              listenable: settingsController,
              builder: (context, _) {
                final interval = settingsController.autoScrollIntervalMs;
                final ppm = (60000 / interval).round().clamp(1, 12);
                return _StepperRow(
                  label: context.l10n.speed,
                  icon: Icons.speed_outlined,
                  value: context.l10n.pagesPerMinute(ppm),
                  isDefault: ppm == 4,
                  onReset: () =>
                      settingsController.autoScrollIntervalMs = 15000,
                  onDecrease: ppm <= 1
                      ? null
                      : () => settingsController.autoScrollIntervalMs =
                            60000 ~/ (ppm - 1),
                  onIncrease: ppm >= 12
                      ? null
                      : () => settingsController.autoScrollIntervalMs =
                            60000 ~/ (ppm + 1),
                );
              },
            ),
          ],
        ),
      ],
    );
  }
}
