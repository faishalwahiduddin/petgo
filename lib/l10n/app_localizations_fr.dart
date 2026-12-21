// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'PetGo';

  @override
  String get appTagline => 'Profils d\'animaux, soins et suivi quotidien';

  @override
  String get navPets => 'Animaux';

  @override
  String get navCare => 'Soins';

  @override
  String get navDaily => 'Quotidien';

  @override
  String get navDocs => 'Documents';

  @override
  String get navSettings => 'Paramètres';

  @override
  String get onboardingHeadline => 'PetGo';

  @override
  String get onboardingDescription =>
      'Gérez les profils de vos animaux, les rappels de vaccins et vermifuges, les visites vétérinaires et le suivi quotidien — entièrement hors ligne.\n\nSans compte. Vos données ne quittent jamais votre appareil.';

  @override
  String get onboardingContinue => 'Compris — continuer';

  @override
  String get onbSkip => 'Passer';

  @override
  String get onbNext => 'Suivant';

  @override
  String get onbGetStarted => 'Commencer';

  @override
  String get onbSlide1Title => 'Profils d\'animaux';

  @override
  String get onbSlide1Sub => 'Chiens, chats et autres compagnons';

  @override
  String get onbSlide1Badge => '100 % hors ligne et privé';

  @override
  String get onbSlide2Title => 'Calendrier de soins';

  @override
  String get onbSlide2Sub => 'Vaccins, vermifuge, antipuces et toilettage';

  @override
  String get onbSlide2Badge => 'Rappels locaux';

  @override
  String get onbSlide3Title => 'Journal quotidien';

  @override
  String get onbSlide3Sub => 'Repas, promenades et litière';

  @override
  String get onbSlide3Badge => 'Sans pub, sans compte';

  @override
  String get onbSlide4Title => 'Documents locaux';

  @override
  String get onbSlide4Sub => 'Carnet de santé et ordonnances bien rangés';

  @override
  String get onbSlide4Badge => 'Stocké sur l\'appareil';

  @override
  String get onbPrivacyHeadline => 'Confidentialité et hors ligne garantis';

  @override
  String get onbPrivacyDetail =>
      'Toutes vos données restent en sécurité sur votre appareil, sans aucun traceur.';

  @override
  String get loadingLabel => 'Chargement…';

  @override
  String get homeActivePet => 'Animal actif';

  @override
  String get homeNoPets =>
      'Aucun animal pour l\'instant. Ajoutez d\'abord un profil.';

  @override
  String get homeDueSoon => 'À prévoir bientôt';

  @override
  String get homeNoDue => 'Aucun soin urgent.';

  @override
  String get homeAllPets => 'Tous les animaux';

  @override
  String get actionAddPet => 'Ajouter un animal';

  @override
  String get actionAddSchedule => 'Ajouter un rappel';

  @override
  String get actionAddVet => 'Noter une visite véto';

  @override
  String get actionAddWeight => 'Noter le poids';

  @override
  String get actionAddDoc => 'Ajouter un document';

  @override
  String get actionSave => 'Enregistrer';

  @override
  String get actionCancel => 'Annuler';

  @override
  String get speciesDog => 'Chien';

  @override
  String get speciesCat => 'Chat';

  @override
  String get speciesBird => 'Oiseau';

  @override
  String get speciesRabbit => 'Lapin';

  @override
  String get speciesOther => 'Autre';

  @override
  String get fieldPetName => 'Nom';

  @override
  String get fieldSpecies => 'Espèce';

  @override
  String get fieldBreed => 'Race';

  @override
  String get fieldWeightKg => 'Poids (kg)';

  @override
  String get fieldTitle => 'Titre';

  @override
  String get fieldIntervalMonths => 'Intervalle (mois)';

  @override
  String get fieldClinic => 'Clinique vétérinaire';

  @override
  String get fieldMedication => 'Traitement';

  @override
  String get careSchedulesTitle => 'Rappels de soins';

  @override
  String get vetLogsTitle => 'Visites vétérinaires & traitements';

  @override
  String get careEmptySchedules => 'Aucun rappel programmé.';

  @override
  String get careEmptyVet => 'Aucune visite vétérinaire enregistrée.';

  @override
  String get careVaccine => 'Vaccin';

  @override
  String get careDeworm => 'Vermifuge';

  @override
  String get careFlea => 'Antipuces & tiques';

  @override
  String get careGrooming => 'Toilettage';

  @override
  String get careOther => 'Autre';

  @override
  String everyMonths(int months) {
    return 'tous les $months mois';
  }

  @override
  String daysRemaining(int days) {
    return 'dans $days j';
  }

  @override
  String get urgencyOverdue => 'En retard';

  @override
  String get dailyQuickAdd => 'Ajout rapide';

  @override
  String get dailyTimeline => 'Historique';

  @override
  String get dailyEmpty => 'Aucune entrée aujourd\'hui.';

  @override
  String get dailyFeed => 'Repas';

  @override
  String get dailyWalk => 'Promenade';

  @override
  String get dailyLitter => 'Litière';

  @override
  String get dailyOther => 'Autre';

  @override
  String get weightHistory => 'Suivi du poids';

  @override
  String get docsEmpty => 'Aucun document.';

  @override
  String get docVaccineCard => 'Carnet de vaccination';

  @override
  String get docPrescription => 'Ordonnance';

  @override
  String get docInsurance => 'Assurance';

  @override
  String get docOther => 'Autre';

  @override
  String get settingsLanguage => 'Langue';

  @override
  String get settingsPets => 'Profils d\'animaux';

  @override
  String get settingsBackup => 'Sauvegarde';

  @override
  String get settingsVersion => 'Version';

  @override
  String get tileExportBackup => 'Exporter la sauvegarde';

  @override
  String get tileImportBackup => 'Importer une sauvegarde';

  @override
  String get snackbarImportSuccess => 'Sauvegarde importée avec succès';

  @override
  String get errorPetNameRequired =>
      'Le nom doit contenir au moins 2 caractères';

  @override
  String get errorPetNameTooLong => 'Le nom est trop long';

  @override
  String get errorWeightInvalid => 'Poids invalide';

  @override
  String get errorMinOnePet => 'Au moins un profil d\'animal requis';

  @override
  String get errorTitleRequired => 'Le titre est requis';

  @override
  String get errorIntervalRequired =>
      'L\'intervalle doit être d\'au moins 1 mois';

  @override
  String get errorBackupNotPetGo =>
      'Ce fichier n\'est pas une sauvegarde PetGo';

  @override
  String get actionEditPet => 'Modifier l\'animal';

  @override
  String get actionMarkDone => 'Marquer comme fait';

  @override
  String get actionEditSchedule => 'Modifier le rappel';

  @override
  String get actionEditVet => 'Modifier la visite véto';

  @override
  String get actionEditDoc => 'Modifier le document';

  @override
  String get actionAttachFile => 'Joindre un fichier';

  @override
  String get fieldOptional => 'Facultatif';

  @override
  String get fieldDateOfBirth => 'Date de naissance';

  @override
  String get fieldLastDone => 'Dernière fois';

  @override
  String get fieldCost => 'Coût';

  @override
  String get fieldNotes => 'Notes';

  @override
  String get fieldDate => 'Date';

  @override
  String get fieldExpires => 'Expire le';

  @override
  String get docHasFile => 'Fichier joint';

  @override
  String get settingsReminders => 'Rappels de soins';

  @override
  String get settingsRemindersSubtitle =>
      'Alerter avant l\'échéance d\'un soin';

  @override
  String get commercialContactTitle => 'Usage commercial';

  @override
  String get commercialContactDesc =>
      'Besoin d\'une licence commerciale, d\'une marque blanche ou de personnalisation ? Contactez-nous.';

  @override
  String get acquireAppTitle => 'Acquérir cette application';

  @override
  String get acquireAppDesc =>
      'Intéressé par l\'acquisition de cette application avec son code source et ses ressources ? Parlons-en.';

  @override
  String get contactEmailCopied => 'Adresse e-mail copiée : contact@faishal.id';

  @override
  String get licenseUsageTitle => 'Licence d\'utilisation';

  @override
  String get licenseUsageNotice =>
      'Utilisation libre à des fins personnelles et non lucratives.';

  @override
  String get licenseBadgeText => 'Personnel & Non lucratif';

  @override
  String dialogDeletePetTitle(String petName) {
    return 'Supprimer $petName ?';
  }

  @override
  String dialogDeletePetMessage(String petName, int count) {
    return 'Supprimer $petName et ses $count enregistrements associés ? Cette action est irréversible.';
  }

  @override
  String get dialogDeleteRecordTitle => 'Supprimer l\'entrée ?';

  @override
  String get dialogDeleteRecordMessage =>
      'Voulez-vous vraiment supprimer cette entrée ?';

  @override
  String get actionDelete => 'Supprimer';

  @override
  String get actionUndo => 'Annuler';

  @override
  String get snackbarDeleted => 'Supprimé';

  @override
  String get snackbarRecordDeleted => 'Entrée supprimée';

  @override
  String get snackbarDailyLogDeleted => 'Entrée quotidienne supprimée';

  @override
  String snackbarScheduleDone(String title) {
    return '$title marqué comme fait';
  }

  @override
  String snackbarQuickLogDone(String label) {
    return '$label enregistré';
  }

  @override
  String get snackbarSaved => 'Enregistré avec succès';

  @override
  String fieldTotalCost(String cost) {
    return 'Coût vétérinaire total : $cost';
  }

  @override
  String get errorCostInvalid => 'Montant invalide';

  @override
  String get settingsTheme => 'Thème';

  @override
  String get themeSystem => 'Système';

  @override
  String get themeLight => 'Clair';

  @override
  String get themeDark => 'Sombre';

  @override
  String get notificationPermissionTitle => 'Rappels de soins';

  @override
  String get notificationPermissionMessage =>
      'PetGo a besoin de l\'autorisation de notification pour vous rappeler à temps les vaccins et soins de vos animaux.';

  @override
  String get actionAllow => 'Autoriser';

  @override
  String get actionNotNow => 'Plus tard';

  @override
  String get notificationPermissionDenied =>
      'Autorisation de notification refusée. Vous pouvez l\'activer dans les réglages de l\'appareil.';
}
