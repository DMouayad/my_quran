// ignore_for_file: deprecated_member_use

// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get cancel => 'Annuler';

  @override
  String get delete => 'Supprimer';

  @override
  String get save => 'Enregistrer';

  @override
  String get add => 'Ajouter';

  @override
  String get view => 'Afficher';

  @override
  String get notes => 'Notes';

  @override
  String get go => 'Aller';

  @override
  String get start => 'Démarrer';

  @override
  String get stop => 'Arrêter';

  @override
  String get resume => 'Reprendre';

  @override
  String get reachedEndOfQuran => 'Vous êtes arrivé à la fin du Coran';

  @override
  String get autoScroll => 'Défilement automatique';

  @override
  String get autoScrollVerticalOnlyMessage =>
      'Le défilement automatique ne fonctionne qu’en lecture verticale. Passer en mode vertical maintenant ?';

  @override
  String get switchToVertical => 'Passer en vertical';

  @override
  String get autoScrollStopped => 'Défilement automatique arrêté';

  @override
  String get autoScrollRequiresVerticalTooltip =>
      'Défilement automatique (mode vertical requis)';

  @override
  String get autoScrollStopTooltip =>
      'Arrêter — appui long pour changer la vitesse';

  @override
  String get autoScrollStartTooltip =>
      'Démarrer le défilement automatique — appui long pour changer la vitesse';

  @override
  String get appearance => 'Apparence';

  @override
  String get verseNotAvailableInRiwaya =>
      '(Ce verset n’existe pas dans cette riwaya)';

  @override
  String get surahOrderLabel => 'Numéro';

  @override
  String get surahVersesLabel => 'Versets';

  @override
  String surahNamed(String surahName) {
    return 'Sourate $surahName';
  }

  @override
  String verseNamed(String verse) {
    return 'Verset $verse';
  }

  @override
  String get bookmarks => 'Signets';

  @override
  String get manageCategories => 'Gérer les catégories';

  @override
  String allCategoriesCount(int count) {
    return 'Tous ($count)';
  }

  @override
  String get noBookmarksInCategory => 'Aucun signet dans cette catégorie';

  @override
  String get noBookmarksYet => 'Aucun signet pour le moment';

  @override
  String get tryAnotherCategoryOrViewAll =>
      'Choisissez une autre catégorie ou affichez tout';

  @override
  String get longPressVerseToAddBookmark =>
      'Appuyez longuement sur un verset pour ajouter un signet';

  @override
  String verseAndPage(String verse, String page) {
    return 'Verset $verse  •  Page $page';
  }

  @override
  String get noNotes => 'Aucune note';

  @override
  String notesCount(String count) {
    return 'Notes : $count';
  }

  @override
  String get changeCategory => 'Changer de catégorie';

  @override
  String verseNotInRiwayaShowingVerse(String verse, String targetVerse) {
    return 'Le verset $verse n’existe pas dans cette riwaya — affichage du verset $targetVerse';
  }

  @override
  String get changeBookmark => 'Modifier le signet';

  @override
  String get categoryChanged => 'Catégorie modifiée ✓';

  @override
  String get bookmarkRemoved => 'Signet retiré';

  @override
  String get deleteBookmark => 'Supprimer le signet';

  @override
  String deleteBookmarkConfirm(String surahName, String verse) {
    return 'Supprimer le signet de la sourate $surahName, verset $verse ?';
  }

  @override
  String get bookmarkNow => 'À l’instant';

  @override
  String bookmarkMinutesAgo(int count) {
    return 'Il y a $count min';
  }

  @override
  String bookmarkHoursAgo(int count) {
    return 'Il y a $count h';
  }

  @override
  String bookmarkDaysAgo(int count) {
    return 'Il y a $count j';
  }

  @override
  String bookmarkWeeksAgo(int count) {
    return 'Il y a $count sem.';
  }

  @override
  String get noCategories => 'Aucune catégorie';

  @override
  String get defaultCategory => 'Catégorie par défaut';

  @override
  String get addNewCategory => 'Ajouter une catégorie';

  @override
  String get newCategory => 'Nouvelle catégorie';

  @override
  String get editCategory => 'Modifier la catégorie';

  @override
  String get create => 'Créer';

  @override
  String get deleteCategory => 'Supprimer la catégorie';

  @override
  String deleteCategoryConfirm(String title) {
    return 'Supprimer la catégorie « $title » ?\nSes signets seront déplacés vers la catégorie par défaut.';
  }

  @override
  String get categoryName => 'Nom de la catégorie';

  @override
  String get color => 'Couleur';

  @override
  String get sort => 'Trier';

  @override
  String get notesSortUpdatedDesc => 'Dernière modification (plus récente)';

  @override
  String get notesSortUpdatedAsc => 'Dernière modification (plus ancienne)';

  @override
  String get notesSortCreatedDesc => 'Date de création (plus récente)';

  @override
  String get notesSortCreatedAsc => 'Date de création (plus ancienne)';

  @override
  String get searchInNotesHint => 'Rechercher dans les notes…';

  @override
  String get filterBySurah => 'Filtrer par sourate';

  @override
  String get allSurahs => 'Toutes les sourates';

  @override
  String get clearFilter => 'Effacer le filtre';

  @override
  String noteSurahVerseLine(String surahName, String verse) {
    return 'Sourate $surahName • Verset $verse';
  }

  @override
  String juzNamed(String juz) {
    return 'Juz $juz';
  }

  @override
  String hizbNamed(String hizb) {
    return 'Hizb $hizb';
  }

  @override
  String get enterHizbNumber => 'Entrez le numéro du hizb';

  @override
  String get quarter => 'Quart';

  @override
  String get first => 'Premier';

  @override
  String get second => 'Deuxième';

  @override
  String get third => 'Troisième';

  @override
  String get enterJuzNumber => 'Entrez le numéro du juz';

  @override
  String get enterPageNumber => 'Entrez le numéro de la page';

  @override
  String get pageNumberEmptyError => 'Veuillez entrer un numéro de page';

  @override
  String get pageNumberInvalidError =>
      'Veuillez entrer un numéro de page valide';

  @override
  String get noResultsEllipsis => 'Aucun résultat…';

  @override
  String get page => 'Page';

  @override
  String get surah => 'Sourate';

  @override
  String get juz => 'Juz';

  @override
  String get verse => 'Verset';

  @override
  String get searchForVerseHint => 'Rechercher un verset…';

  @override
  String get searchOperatorAllWords => 'Tous les mots';

  @override
  String get searchOperatorAnyWord => 'Au moins un mot';

  @override
  String searchOperatorMatch(String operator) {
    return 'Recherche : $operator';
  }

  @override
  String searchShowingOf(int shown, int total) {
    return '$shown sur $total';
  }

  @override
  String searchResultsCount(int total) {
    return 'Résultats : $total';
  }

  @override
  String get searchMatchExact => 'Exact';

  @override
  String get searchMatchPrefix => 'Début du mot';

  @override
  String get searchMatchContains => 'Contient';

  @override
  String get searchMatchFlexible => 'Souple';

  @override
  String get noResults => 'Aucun résultat';

  @override
  String get copied => 'Copié';

  @override
  String get copyVerse => 'Copier le verset';

  @override
  String get addBookmark => 'Ajouter un signet';

  @override
  String get removeBookmark => 'Retirer le signet';

  @override
  String notesForVerse(String surahName, String verse) {
    return 'Notes • Sourate $surahName • Verset $verse';
  }

  @override
  String get noNotesYet => 'Aucune note pour le moment';

  @override
  String lastEdited(String date) {
    return 'Dernière modification : $date';
  }

  @override
  String get addNote => 'Ajouter une note';

  @override
  String get note => 'Note';

  @override
  String get writeYourNoteHint => 'Écrivez votre note ici…';

  @override
  String pagesPerMinute(int ppm) {
    return '$ppm pages/min';
  }

  @override
  String get language => 'Langue';

  @override
  String get chooseLanguage => 'Choisir la langue';

  @override
  String get riwaya => 'Riwaya';

  @override
  String get chooseRiwaya => 'Choisir la riwaya';

  @override
  String get hafsAnAsim => 'Hafs an Asim';

  @override
  String get warshAnNafi => 'Warsh an Nafi';

  @override
  String get readingMethod => 'Mode de lecture';

  @override
  String get bookMode => 'Mode livre';

  @override
  String get bookModeSubtitle => 'Balayez pour tourner les pages';

  @override
  String get keepScreenOn => 'Garder l’écran allumé';

  @override
  String get keepScreenOnSubtitle =>
      'Empêche l’écran de s’éteindre pendant la lecture';

  @override
  String get pinnedBar => 'Barre fixe';

  @override
  String get showHizbNumber => 'Afficher le numéro du hizb';

  @override
  String get showHizbNumberSubtitle =>
      'Affiche le numéro du hizb au lieu de celui du juz dans la barre fixe';

  @override
  String get hideQuarterNumber => 'Masquer le numéro du quart';

  @override
  String get hideQuarterNumberSubtitle =>
      'Affiche seulement le numéro du hizb, sans les quarts';

  @override
  String get numerals => 'Chiffres';

  @override
  String get numeralType => 'Type de chiffres';

  @override
  String get autoScrollRequiresVerticalMode => 'Mode vertical requis';

  @override
  String get autoScrollRunningTapToStop => 'En cours — touchez pour arrêter';

  @override
  String get autoScrollStoppedTapToStart => 'Arrêté — touchez pour démarrer';

  @override
  String get speed => 'Vitesse';

  @override
  String get theme => 'Thème';

  @override
  String get blackBackgroundDarkMode => 'Fond noir en mode sombre';

  @override
  String get blackBackgroundDarkModeSubtitle =>
      'Fond entièrement noir pour les écrans AMOLED';

  @override
  String get font => 'Police';

  @override
  String get fontSize => 'Taille du texte';

  @override
  String get lineHeight => 'Interligne';

  @override
  String get automatic => 'Automatique';

  @override
  String get fontWeight => 'Épaisseur du texte';

  @override
  String get normal => 'Normal';

  @override
  String get bold => 'Gras';

  @override
  String get fontType => 'Type de police';

  @override
  String get uthmanicScript => 'Écriture othmanienne';

  @override
  String get madinaFont => 'Police de Médine';

  @override
  String get display => 'Affichage';

  @override
  String get textAlignment => 'Alignement du texte';

  @override
  String get alignJustify => 'Justifié';

  @override
  String get alignCenter => 'Centré';

  @override
  String get alignStart => 'Au début';

  @override
  String get themeMyQuran => 'My Quran';

  @override
  String get themeSepia => 'Sépia';

  @override
  String get themeYourDeviceColors => 'Couleurs de votre appareil';

  @override
  String get themeMyQuranDescription =>
      'L’apparence par défaut de l’application « My Quran »';

  @override
  String get themeSepiaDescription =>
      'Des couleurs proches du papier, reposantes pour les yeux';

  @override
  String get themeYourDeviceColorsDescription =>
      'Suit les couleurs de votre appareil et change automatiquement';

  @override
  String get sectionGeneral => 'Général';

  @override
  String get sectionBackup => 'Sauvegarde';

  @override
  String get riwayaLoadFailed => 'Impossible de charger la riwaya';

  @override
  String get defaultTooltip => 'Par défaut';

  @override
  String get exportBackup => 'Exporter une sauvegarde';

  @override
  String get exportBackupSubtitle =>
      'Partage le fichier, ou le télécharge si le partage n’est pas possible';

  @override
  String get importBackup => 'Importer une sauvegarde';

  @override
  String get importBackupSubtitle =>
      'Fusionner avec les données actuelles ou les remplacer';

  @override
  String backupDate(String date) {
    return 'Date : $date';
  }

  @override
  String backupCategoriesCount(int count) {
    return 'Catégories : $count';
  }

  @override
  String backupBookmarksCount(int count) {
    return 'Signets : $count';
  }

  @override
  String backupNotesCount(int count) {
    return 'Notes : $count';
  }

  @override
  String get chooseImportMethod => 'Choisissez comment importer :';

  @override
  String get merge => 'Fusionner';

  @override
  String get replace => 'Remplacer';

  @override
  String get backupImportSuccess => '✅ Importation réussie';

  @override
  String backupImportFailed(String error) {
    return '❌ Échec de l’importation : $error';
  }

  @override
  String get whatsNew => 'Nouveautés';

  @override
  String get currentVersion => 'Actuelle';

  @override
  String get gotItThanks => 'Compris, merci';

  @override
  String get whatsNewFixes => 'Corrections';

  @override
  String get whatsNewNewFeatures => 'Nouvelles fonctions';

  @override
  String get whatsNewOther => 'Autres';

  @override
  String get whatsNewImprovements => 'Améliorations';

  @override
  String get whatsNewBookmarks => 'Signets';

  @override
  String get whatsNewPerformance => 'Performances';

  @override
  String get whatsNewUserInterface => 'Interface';

  @override
  String get whatsNewNotes => 'Notes';

  @override
  String get whatsNewSearch => 'Recherche';

  @override
  String get whatsNewTextAndFonts => 'Texte et polices';

  @override
  String get builtinCategoryDefault => 'Général';

  @override
  String get builtinCategoryMemorization => 'Mémorisation';

  @override
  String get builtinCategoryReview => 'Révision';

  @override
  String get builtinCategoryTafsir => 'Tafsir';
}
