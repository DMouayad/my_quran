import 'package:material_ui/material_ui.dart';
import 'package:my_quran/app/localization.dart';
import 'package:my_quran/app/models.dart';
import 'package:my_quran/app/settings_controller.dart';
import 'package:my_quran/app/utils.dart';
import 'package:my_quran/quran/quran.dart';

class PinnedHeader extends StatelessWidget {
  const new({
    required this.settingsController,
    required this.currentPositionNotifier,
    required this.goToPage,
    required this.decoration,
    super.key,
  });

  final ValueNotifier<ReadingPosition> currentPositionNotifier;
  final void Function(int page, {int? highlightSurah, int? highlightVerse})
  goToPage;
  final BoxDecoration decoration;
  final SettingsController settingsController;

  @override
  Widget build(BuildContext context) {
    // Outside Arabic the header texts (transliterated surah names, localized
    // juz/hizb labels) are Latin; the bundled Arabic fonts have no Latin
    // glyphs, so inherit the theme font instead of falling back per-glyph.
    return DefaultTextStyle(
      style: TextStyle(
        fontFamily: context.isLatinLocale
            ? null
            : FontFamily.arabicNumbersFontFamily.name,
        color: Theme.of(context).colorScheme.onSurface,
        fontWeight: FontWeight.w700,
        fontSize: 16,
      ),
      child: Container(
        decoration: decoration,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: ValueListenableBuilder<ReadingPosition>(
          valueListenable: currentPositionNotifier,
          builder: (context, position, _) {
            final surahName = context.localizedSurahName(position.surahNumber);
            return Stack(
              alignment: Alignment.center,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () => onSurahTapped(context),
                      child: ListenableBuilder(
                        listenable: settingsController,
                        builder: (context, child) {
                          final style = settingsController.numeralStyle;
                          final label =
                              '${formatNumber(position.surahNumber, style)}'
                              ' - $surahName';
                          return Text(label);
                        },
                      ),
                    ),
                    // Juz + Hizb
                    ListenableBuilder(
                      listenable: settingsController,
                      builder: (context, child) {
                        final hizbDisplay = settingsController.hizbDisplay;
                        final parts = <String>[];

                        final style = settingsController.numeralStyle;
                        final l10n = context.l10n;

                        if (!hizbDisplay.isReplaceJuz) {
                          parts.add(
                            l10n.juzNamed(
                              formatNumber(position.juzNumber, style),
                            ),
                          );
                        }

                        if (!hizbDisplay.isHidden) {
                          parts.add(
                            l10n.hizbNamed(
                              formatNumber(position.hizbNumber, style),
                            ),
                          );
                          if (hizbDisplay.withQuarter) {
                            parts.add(
                              ' (${formatNumber(position.hizbQuarter, style)}/${formatNumber(4, style)})',
                            );
                          }
                        }

                        return GestureDetector(
                          onTap: () => hizbDisplay.isReplaceJuz
                              ? onHizbTapped(context)
                              : onJuzTapped(context),
                          child: Text(parts.join(' - ')),
                        );
                      },
                    ),
                  ],
                ),
                Positioned(
                  left: 0,
                  right: 0,
                  child: GestureDetector(
                    onTap: () => onPageNumberTapped(context),
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 200),
                      child: ListenableBuilder(
                        listenable: settingsController,
                        builder: (context, child) => Text(
                          formatNumber(
                            position.pageNumber,
                            settingsController.numeralStyle,
                          ),
                          key: ValueKey(position.pageNumber),
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 20,
                            color: Theme.of(context).colorScheme.primary,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  void onHizbTapped(BuildContext context) {
    int? hizb;
    int selectedQuarter = 1;

    void validateAndGo(int? hizb, int quarter) {
      if (hizb is! int || hizb < 1 || hizb > 60) return;

      final (surah, verse) = Quran.instance.getHizbQuarterStart(
        hizb,
        quarter: quarter,
      );
      Navigator.pop(context);
      // hizb starts are Hafs-numbered; clamp for riwayat with fewer verses.
      final target = Quran.instance.resolveNavigation(surah, verse);
      goToPage(
        target.page,
        highlightSurah: surah,
        highlightVerse: target.verse,
      );
    }

    showAdaptiveDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) {
          final colorScheme = Theme.of(context).colorScheme;

          return SimpleDialog(
            title: Text(context.l10n.enterHizbNumber),
            contentPadding: const EdgeInsets.all(24),
            children: [
              TextField(
                maxLength: 2,
                buildCounter: (
                  context, {
                  required currentLength,
                  required isFocused,
                  required maxLength,
                }) => const SizedBox.shrink(),
                autofocus: true,
                inputFormatters: [localizedDigitsFormatter],
                keyboardType: TextInputType.number,
                style: const TextStyle(fontSize: 18),
                onChanged: (value) => hizb = parseLocalizedInt(value),
                onSubmitted: (_) => validateAndGo(hizb, selectedQuarter),
              ),
              const SizedBox(height: 16),

              // Quarter selector
              Text(
                context.l10n.quarter,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 8),
              SegmentedButton<int>(
                showSelectedIcon: false,
                segments: [
                  ButtonSegment(value: 1, label: Text(context.l10n.first)),
                  ButtonSegment(value: 2, label: Text(context.l10n.second)),
                  ButtonSegment(value: 3, label: Text(context.l10n.third)),
                ],
                style: ButtonStyle(
                  textStyle: const WidgetStatePropertyAll(
                    TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
                  ),
                  foregroundColor: WidgetStateColor.resolveWith(
                    (states) => states.contains(WidgetState.selected)
                        ? colorScheme.onPrimary
                        : colorScheme.onSurfaceVariant,
                  ),
                  backgroundColor: WidgetStateColor.resolveWith(
                    (states) => states.contains(WidgetState.selected)
                        ? colorScheme.primary
                        : Colors.transparent,
                  ),
                  side: WidgetStatePropertyAll(
                    BorderSide(
                      color: colorScheme.outlineVariant.applyOpacity(0.5),
                    ),
                  ),
                ),
                selected: {selectedQuarter},
                onSelectionChanged: (v) {
                  setState(() => selectedQuarter = v.first);
                },
              ),

              const SizedBox(height: 20),
              FilledButton(
                onPressed: () => validateAndGo(hizb, selectedQuarter),
                child: Text(context.l10n.go),
              ),
            ],
          );
        },
      ),
    );
  }

  void onJuzTapped(BuildContext context) {
    int? juz;
    void validateAndGo(int? juz) {
      if (juz is! int || juz < 1 || juz > 30) {
        return;
      }
      final firstSurahOfJuz = Quran.instance
          .getSurahAndVersesFromJuz(juz)
          .entries
          .first;
      final surahNumber = firstSurahOfJuz.key;
      final verseNumber = firstSurahOfJuz.value.first;
      Navigator.pop(context);
      // juzData uses Hafs numbering; clamp for riwayat with fewer verses.
      final target = Quran.instance.resolveNavigation(surahNumber, verseNumber);
      goToPage(
        target.page,
        highlightSurah: surahNumber,
        highlightVerse: target.verse,
      );
    }

    showAdaptiveDialog(
      context: context,
      builder: (context) => SimpleDialog(
        title: Text(context.l10n.enterJuzNumber),
        contentPadding: const EdgeInsets.all(24),
        children: [
          TextField(
            maxLength: 2,
            buildCounter: (
              context, {
              required currentLength,
              required isFocused,
              required maxLength,
            }) => const SizedBox.shrink(),
            autofocus: true,
            inputFormatters: [localizedDigitsFormatter],
            keyboardType: TextInputType.number,
            style: const TextStyle(fontSize: 18),
            onChanged: (value) => juz = parseLocalizedInt(value),
            onSubmitted: (value) {
              validateAndGo(parseLocalizedInt(value));
            },
          ),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: () => validateAndGo(juz),
            child: Text(context.l10n.go),
          ),
        ],
      ),
    );
  }

  void onPageNumberTapped(BuildContext context) {
    int? page;
    void validateAndGo() {
      if (page == null) return;
      if (page is! int || page! < 1 || page! > Quran.totalPagesCount) {
        return;
      }

      Navigator.pop(context);
      goToPage(page!);
    }

    showAdaptiveDialog(
      context: context,
      builder: (context) => SimpleDialog(
        title: Text(context.l10n.enterPageNumber),
        contentPadding: const EdgeInsets.all(24),
        children: [
          TextFormField(
            autofocus: true,
            inputFormatters: [localizedDigitsFormatter],
            keyboardType: TextInputType.number,
            style: const TextStyle(fontSize: 18),
            autovalidateMode: AutovalidateMode.onUserInteraction,
            validator: (value) {
              if (value?.isEmpty ?? true) {
                return context.l10n.pageNumberEmptyError;
              }

              final page = parseLocalizedInt(value);
              if (page is! int || page < 1 || page > Quran.totalPagesCount) {
                return context.l10n.pageNumberInvalidError;
              }
              return null;
            },
            onChanged: (value) => page = parseLocalizedInt(value),
            onFieldSubmitted: (value) => validateAndGo(),
          ),
          const SizedBox(height: 16),
          FilledButton(onPressed: validateAndGo, child: Text(context.l10n.go)),
        ],
      ),
    );
  }

  void onSurahTapped(BuildContext context) {
    showAdaptiveDialog(
      context: context,
      builder: (context) => _SearchSurahDialog(
        numeralStyle: settingsController.numeralStyle,
        onSurahTapped: (surahNumber) {
          Navigator.pop(context);
          final target = Quran.instance.resolveNavigation(surahNumber, 1);
          goToPage(
            target.page,
            highlightSurah: surahNumber,
            highlightVerse: target.verse,
          );
        },
      ),
    );
  }
}

class _SearchSurahDialog extends StatefulWidget {
  const new({required this.onSurahTapped, required this.numeralStyle});
  final void Function(int surahNumber) onSurahTapped;
  final NumeralStyle numeralStyle;
  @override
  State<_SearchSurahDialog> createState() => _SearchSurahDialogState();
}

class _SearchSurahDialogState extends State<_SearchSurahDialog> {
  late final searchController = TextEditingController();

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screen = MediaQuery.of(context).size;
    return SimpleDialog(
      contentPadding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
      children: [
        TextField(controller: searchController, autofocus: true),
        SizedBox(
          width: screen.width * .8,
          height: screen.height * .5,
          child: ValueListenableBuilder(
            valueListenable: searchController,
            builder: (context, value, _) {
              final items = value.text.isEmpty
                  ? Quran.surahNames
                  : Quran.surahNames
                        .where(
                          (e) =>
                              e.arabic.contains(value.text) ||
                              e.english.toLowerCase().contains(
                                value.text.toLowerCase(),
                              ),
                        )
                        .toList();
              if (items.isEmpty) {
                return Center(child: Text(context.l10n.noResultsEllipsis));
              }
              return ListView.builder(
                itemCount: items.length,
                padding: const EdgeInsets.only(top: 10, bottom: 32),
                itemBuilder: (context, index) => ListTile(
                  onTap: () => widget.onSurahTapped(items[index].number),
                  leading: Text(
                    formatNumber(items[index].number, widget.numeralStyle),
                    style: TextStyle(
                      fontFamily: FontFamily.arabicNumbersFontFamily.name,
                      fontSize: 16,
                    ),
                  ),
                  title: Text(
                    '${items[index].arabic} - ${items[index].english}',
                    style: TextStyle(
                      fontFamily: FontFamily.rustam.name,
                      letterSpacing: 0,
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
