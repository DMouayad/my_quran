part of 'settings_screen.dart';

class AppearanceSettings extends StatelessWidget {
  const new({
    required this.fontController,
    required this.settingsController,
    super.key,
  });

  final SettingsController settingsController;
  final FontSizeController fontController;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final isWarsh = settingsController.fontFamily == FontFamily.warsh;
    final showFontWeight = settingsController.fontFamily != FontFamily.rustam;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SettingsGroup(
          title: l10n.theme,
          children: [
            _ThemeExpansionRow(settingsController: settingsController),
            _ToggleRow(
              icon: Icons.contrast,
              title: l10n.blackBackgroundDarkMode,
              subtitle: l10n.blackBackgroundDarkModeSubtitle,
              value: settingsController.useTrueBlackBgColor,
              onChanged: (v) => settingsController.useTrueBlackBgColor = v,
            ),
          ],
        ),

        SettingsGroup(
          title: l10n.font,
          children: [
            _StepperRow(
              label: l10n.fontSize,
              icon: Icons.format_size,
              value: fontController.fontSize.round().toString(),
              onDecrease: fontController.isAtMinFont
                  ? null
                  : fontController.decreaseFontSize,
              onIncrease: fontController.isAtMaxFont
                  ? null
                  : fontController.increaseFontSize,
            ),
            _StepperRow(
              label: l10n.lineHeight,
              icon: Icons.height,
              value: fontController.isDefaultLineHeight
                  ? l10n.automatic
                  : fontController.lineHeight!.toStringAsFixed(1),
              onDecrease: fontController.isAtMinLineHeight
                  ? null
                  : fontController.decreaseLineHeight,
              onIncrease: fontController.isAtMaxLineHeight
                  ? null
                  : fontController.increaseLineHeight,
              onReset: fontController.resetLineHeight,
              isDefault: fontController.isDefaultLineHeight,
            ),
            if (showFontWeight)
              _SegmentedRow(
                label: l10n.fontWeight,
                icon: Icons.format_bold,
                child: SegmentedButton<FontWeight>(
                  segments: [
                    ButtonSegment(
                      value: FontWeight.w500,
                      label: Text(l10n.normal),
                    ),
                    ButtonSegment(
                      value: FontWeight.w600,
                      label: Text(l10n.bold),
                    ),
                  ],
                  style: _segmentStyle(context.colorScheme),
                  selected: {settingsController.fontWeight},
                  onSelectionChanged: (newSet) {
                    settingsController.fontWeight = newSet.first;
                  },
                ),
              ),
            if (!isWarsh)
              _SegmentedRow(
                label: l10n.fontType,
                icon: Icons.type_specimen,
                child: SegmentedButton<FontFamily>(
                  segments: [
                    ButtonSegment(
                      value: FontFamily.hafs,
                      label: Text(
                        l10n.uthmanicScript,
                        style: TextStyle(fontFamily: FontFamily.hafs.name),
                      ),
                    ),
                    ButtonSegment(
                      value: FontFamily.rustam,
                      label: Text(
                        l10n.madinaFont,
                        style: TextStyle(fontFamily: FontFamily.rustam.name),
                      ),
                    ),
                  ],
                  style: _segmentStyle(context.colorScheme),
                  selected: {settingsController.fontFamily},
                  onSelectionChanged: settingsController.isSwitchingDataset
                      ? null
                      : (newSet) => _switchDataset(
                          context,
                          settingsController,
                          newSet.first,
                        ),
                ),
              ),
          ],
        ),

        SettingsGroup(
          title: l10n.display,
          children: [
            _SegmentedRow(
              label: l10n.textAlignment,
              icon: Icons.format_align_center,
              child: SegmentedButton<TextAlignOption>(
                segments: [
                  ButtonSegment(
                    value: TextAlignOption.justify,
                    label: Text(l10n.alignJustify),
                  ),
                  ButtonSegment(
                    value: TextAlignOption.center,
                    label: Text(l10n.alignCenter),
                  ),
                  ButtonSegment(
                    value: TextAlignOption.start,
                    label: Text(l10n.alignStart),
                  ),
                ],
                style: _segmentStyle(context.colorScheme),
                selected: {settingsController.textAlign},
                onSelectionChanged: (v) =>
                    settingsController.textAlign = v.first,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

// ───────────────────────── theme picker ─────────────────────────

String _themeLabel(BuildContext context, AppTheme theme) {
  final l10n = context.l10n;
  return switch (theme) {
    AppTheme.myQuran => l10n.themeMyQuran,
    AppTheme.sepia => l10n.themeSepia,
    AppTheme.dynamic => l10n.themeYourDeviceColors,
  };
}

/// Themed row that expands inline to reveal [ThemeTilesPicker].
/// Kept as its own widget (instead of `ExpansionTile` styled ad-hoc)
/// so it visually matches every other row in the group — same leading
/// icon chip, same title/subtitle typography — while still expanding.
class _ThemeExpansionRow extends StatelessWidget {
  const new({required this.settingsController});

  final SettingsController settingsController;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Theme(
      // Kill the default ExpansionTile top/bottom border lines so it
      // blends seamlessly into the surrounding SettingsGroup card.
      data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
      child: ExpansionTile(
        key: const ValueKey('appearance-theme-tile'),
        tilePadding: const EdgeInsets.symmetric(horizontal: 14),
        childrenPadding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
        leading: const _SettingsIcon(Icons.palette_outlined),
        title: Text(
          l10n.theme,
          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
        ),
        subtitle: Text(_themeLabel(context, settingsController.appTheme)),
        children: [
          ThemeTilesPicker(
            selected: settingsController.appTheme,
            onChanged: (theme) => settingsController.appTheme = theme,
            supportsDynamic: settingsController.supportsDynamicColor,
            deviceLightScheme: settingsController.deviceLightScheme,
          ),
        ],
      ),
    );
  }
}

class ThemeTilesPicker extends StatelessWidget {
  const new({
    required this.selected,
    required this.onChanged,
    required this.supportsDynamic,
    super.key,
    this.deviceLightScheme,
  });

  final AppTheme selected;
  final ValueChanged<AppTheme> onChanged;
  final bool supportsDynamic;
  final DynamicSchemeColors? deviceLightScheme;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Column(
      children: [
        _ThemeTile(
          title: l10n.themeMyQuran,
          description: l10n.themeMyQuranDescription,
          previewColors: (
            bg: const Color(0xFFFAFDFC),
            accent: const Color(0xFF0F766E),
          ),
          isSelected: selected == AppTheme.myQuran,
          onTap: () => onChanged(AppTheme.myQuran),
        ),
        _ThemeTile(
          title: l10n.themeSepia,
          description: l10n.themeSepiaDescription,
          previewColors: (
            bg: const Color(0xFFF2E7DA),
            accent: const Color(0xFF7A5A3A),
          ),
          isSelected: selected == AppTheme.sepia,
          onTap: () => onChanged(AppTheme.sepia),
        ),
        if (supportsDynamic)
          _ThemeTile(
            title: l10n.themeYourDeviceColors,
            description: l10n.themeYourDeviceColorsDescription,
            previewColors: (
              bg:
                  deviceLightScheme?.primaryContainer ??
                  const Color(0xFFE8DEF8),
              accent: deviceLightScheme?.primary ?? const Color(0xFF6750A4),
            ),
            isSelected: selected == AppTheme.dynamic,
            onTap: () => onChanged(AppTheme.dynamic),
          ),
      ],
    );
  }
}

class _ThemeTile extends StatelessWidget {
  const new({
    required this.title,
    required this.description,
    required this.previewColors,
    required this.isSelected,
    required this.onTap,
  });

  final String title;
  final String description;
  final ({Color bg, Color accent}) previewColors;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;

    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Material(
        color: isSelected
            ? scheme.primaryContainer.applyOpacity(0.3)
            : Colors.transparent,
        borderRadius: BorderRadius.circular(12),
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: onTap,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isSelected
                    ? scheme.primary
                    : scheme.outlineVariant.applyOpacity(0.5),
                width: isSelected ? 2 : 1,
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: previewColors.bg,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: scheme.outlineVariant,
                      width: 0.5,
                    ),
                  ),
                  child: Center(
                    child: Container(
                      width: 16,
                      height: 16,
                      decoration: BoxDecoration(
                        color: previewColors.accent,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: scheme.onSurface,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        description,
                        style: TextStyle(
                          fontSize: 12.5,
                          height: 1.3,
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                if (isSelected)
                  Icon(Icons.check_circle, color: scheme.primary, size: 22),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
