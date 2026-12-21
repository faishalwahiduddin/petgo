// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appTitle => 'PetGo';

  @override
  String get appTagline => 'Tierprofile, Pflegepläne & Tagesprotokoll';

  @override
  String get navPets => 'Tiere';

  @override
  String get navCare => 'Pflege';

  @override
  String get navDaily => 'Alltag';

  @override
  String get navDocs => 'Dokumente';

  @override
  String get navSettings => 'Einstellungen';

  @override
  String get onboardingHeadline => 'PetGo';

  @override
  String get onboardingDescription =>
      'Verwalte Tierprofile, Impf- und Entwurmungspläne, Tierarztbesuche sowie den Alltag — komplett offline.\n\nKein Konto nötig. Deine Daten verlassen niemals dein Gerät.';

  @override
  String get onboardingContinue => 'Verstanden — weiter';

  @override
  String get onbSkip => 'Überspringen';

  @override
  String get onbNext => 'Weiter';

  @override
  String get onbGetStarted => 'Jetzt starten';

  @override
  String get onbSlide1Title => 'Tierprofile';

  @override
  String get onbSlide1Sub => 'Hunde, Katzen und weitere Tiere';

  @override
  String get onbSlide1Badge => '100 % offline & privat';

  @override
  String get onbSlide2Title => 'Pflegepläne';

  @override
  String get onbSlide2Sub => 'Impfungen, Entwurmung, Flohschutz & Fellpflege';

  @override
  String get onbSlide2Badge => 'Lokale Erinnerungen';

  @override
  String get onbSlide3Title => 'Tagesprotokoll';

  @override
  String get onbSlide3Sub => 'Fütterung, Gassi und Katzentoilette';

  @override
  String get onbSlide3Badge => 'Keine Werbung, kein Konto';

  @override
  String get onbSlide4Title => 'Lokale Dokumente';

  @override
  String get onbSlide4Sub => 'Impfpass und Rezepte sicher aufbewahrt';

  @override
  String get onbSlide4Badge => 'Daten auf dem Gerät';

  @override
  String get onbPrivacyHeadline => 'Datenschutz & Offline garantiert';

  @override
  String get onbPrivacyDetail =>
      'Alle Daten bleiben sicher auf deinem Gerät — ganz ohne Tracker.';

  @override
  String get loadingLabel => 'Wird geladen…';

  @override
  String get homeActivePet => 'Aktives Tier';

  @override
  String get homeNoPets => 'Noch keine Tiere. Füge zuerst ein Profil hinzu.';

  @override
  String get homeDueSoon => 'Bald fällig';

  @override
  String get homeNoDue => 'Keine dringenden Termine.';

  @override
  String get homeAllPets => 'Alle Tiere';

  @override
  String get actionAddPet => 'Tier hinzufügen';

  @override
  String get actionAddSchedule => 'Termin hinzufügen';

  @override
  String get actionAddVet => 'Tierarztbesuch erfassen';

  @override
  String get actionAddWeight => 'Gewicht erfassen';

  @override
  String get actionAddDoc => 'Dokument hinzufügen';

  @override
  String get actionSave => 'Speichern';

  @override
  String get actionCancel => 'Abbrechen';

  @override
  String get speciesDog => 'Hund';

  @override
  String get speciesCat => 'Katze';

  @override
  String get speciesBird => 'Vogel';

  @override
  String get speciesRabbit => 'Kaninchen';

  @override
  String get speciesOther => 'Sonstige';

  @override
  String get fieldPetName => 'Name';

  @override
  String get fieldSpecies => 'Tierart';

  @override
  String get fieldBreed => 'Rasse';

  @override
  String get fieldWeightKg => 'Gewicht (kg)';

  @override
  String get fieldTitle => 'Titel';

  @override
  String get fieldIntervalMonths => 'Intervall (Monate)';

  @override
  String get fieldClinic => 'Tierarztpraxis';

  @override
  String get fieldMedication => 'Medikament';

  @override
  String get careSchedulesTitle => 'Pflegepläne';

  @override
  String get vetLogsTitle => 'Tierarztbesuche & Medikamente';

  @override
  String get careEmptySchedules => 'Noch keine Pflegepläne.';

  @override
  String get careEmptyVet => 'Noch keine Tierarzt-Einträge.';

  @override
  String get careVaccine => 'Impfung';

  @override
  String get careDeworm => 'Entwurmung';

  @override
  String get careFlea => 'Floh- & Zeckenschutz';

  @override
  String get careGrooming => 'Fellpflege';

  @override
  String get careOther => 'Sonstiges';

  @override
  String everyMonths(int months) {
    return 'alle $months Mon.';
  }

  @override
  String daysRemaining(int days) {
    return 'noch $days Tage';
  }

  @override
  String get urgencyOverdue => 'Überfällig';

  @override
  String get dailyQuickAdd => 'Schnelleintrag';

  @override
  String get dailyTimeline => 'Verlauf';

  @override
  String get dailyEmpty => 'Noch keine Tageseinträge.';

  @override
  String get dailyFeed => 'Fütterung';

  @override
  String get dailyWalk => 'Gassi';

  @override
  String get dailyLitter => 'Katzenstreu';

  @override
  String get dailyOther => 'Sonstiges';

  @override
  String get weightHistory => 'Gewichtsverlauf';

  @override
  String get docsEmpty => 'Noch keine Dokumente.';

  @override
  String get docVaccineCard => 'Impfpass';

  @override
  String get docPrescription => 'Rezept';

  @override
  String get docInsurance => 'Tierversicherung';

  @override
  String get docOther => 'Sonstiges';

  @override
  String get settingsLanguage => 'Sprache';

  @override
  String get settingsPets => 'Tierprofile';

  @override
  String get settingsBackup => 'Datensicherung';

  @override
  String get settingsVersion => 'Version';

  @override
  String get tileExportBackup => 'Sicherung exportieren';

  @override
  String get tileImportBackup => 'Sicherung importieren';

  @override
  String get snackbarImportSuccess => 'Sicherung erfolgreich importiert';

  @override
  String get errorPetNameRequired => 'Name muss mindestens 2 Zeichen lang sein';

  @override
  String get errorPetNameTooLong => 'Name ist zu lang';

  @override
  String get errorWeightInvalid => 'Ungültiges Gewicht';

  @override
  String get errorMinOnePet => 'Mindestens ein Tierprofil erforderlich';

  @override
  String get errorTitleRequired => 'Titel ist erforderlich';

  @override
  String get errorIntervalRequired =>
      'Intervall muss mindestens 1 Monat betragen';

  @override
  String get errorBackupNotPetGo => 'Datei ist keine gültige PetGo-Sicherung';

  @override
  String get actionEditPet => 'Tier bearbeiten';

  @override
  String get actionMarkDone => 'Als erledigt markieren';

  @override
  String get actionEditSchedule => 'Plan bearbeiten';

  @override
  String get actionEditVet => 'Tierarztbesuch bearbeiten';

  @override
  String get actionEditDoc => 'Dokument bearbeiten';

  @override
  String get actionAttachFile => 'Datei anhängen';

  @override
  String get fieldOptional => 'Optional';

  @override
  String get fieldDateOfBirth => 'Geburtsdatum';

  @override
  String get fieldLastDone => 'Zuletzt erledigt';

  @override
  String get fieldCost => 'Kosten';

  @override
  String get fieldNotes => 'Notizen';

  @override
  String get fieldDate => 'Datum';

  @override
  String get fieldExpires => 'Ablaufdatum';

  @override
  String get docHasFile => 'Datei angehängt';

  @override
  String get settingsReminders => 'Pflege-Erinnerungen';

  @override
  String get settingsRemindersSubtitle =>
      'Vor fälligen Terminen benachrichtigen';

  @override
  String get commercialContactTitle => 'Kommerzielle Nutzung';

  @override
  String get commercialContactDesc =>
      'Benötigst du eine kommerzielle Lizenz, White-Label oder Anpassung? Schreib uns.';

  @override
  String get acquireAppTitle => 'Diese App erwerben';

  @override
  String get acquireAppDesc =>
      'Interesse am Erwerb dieser App inklusive Quellcode und Assets? Lass uns sprechen.';

  @override
  String get contactEmailCopied => 'E-Mail-Adresse kopiert: contact@faishal.id';

  @override
  String get licenseUsageTitle => 'Nutzungslizenz';

  @override
  String get licenseUsageNotice =>
      'Frei nutzbar für persönliche und gemeinnützige Zwecke.';

  @override
  String get licenseBadgeText => 'Privat & Gemeinnützig';

  @override
  String dialogDeletePetTitle(String petName) {
    return '$petName löschen?';
  }

  @override
  String dialogDeletePetMessage(String petName, int count) {
    return '$petName und $count zugehörige Einträge löschen? Dies kann nicht rückgängig gemacht werden.';
  }

  @override
  String get dialogDeleteRecordTitle => 'Eintrag löschen?';

  @override
  String get dialogDeleteRecordMessage =>
      'Möchtest du diesen Eintrag wirklich löschen?';

  @override
  String get actionDelete => 'Löschen';

  @override
  String get actionUndo => 'Rückgängig';

  @override
  String get snackbarDeleted => 'Gelöscht';

  @override
  String get snackbarRecordDeleted => 'Eintrag gelöscht';

  @override
  String get snackbarDailyLogDeleted => 'Tageseintrag gelöscht';

  @override
  String snackbarScheduleDone(String title) {
    return '$title als erledigt markiert';
  }

  @override
  String snackbarQuickLogDone(String label) {
    return '$label erfasst';
  }

  @override
  String get snackbarSaved => 'Erfolgreich gespeichert';

  @override
  String fieldTotalCost(String cost) {
    return 'Tierarztkosten gesamt: $cost';
  }

  @override
  String get errorCostInvalid => 'Ungültiger Betrag';

  @override
  String get settingsTheme => 'Design';

  @override
  String get themeSystem => 'Systemstandard';

  @override
  String get themeLight => 'Hell';

  @override
  String get themeDark => 'Dunkel';

  @override
  String get notificationPermissionTitle => 'Pflege-Erinnerungen';

  @override
  String get notificationPermissionMessage =>
      'PetGo benötigt die Benachrichtigungsberechtigung, um dich rechtzeitig an Impfungen und Pflegetermine zu erinnern.';

  @override
  String get actionAllow => 'Erlauben';

  @override
  String get actionNotNow => 'Später';

  @override
  String get notificationPermissionDenied =>
      'Benachrichtigungsberechtigung abgelehnt. Du kannst sie in den Geräteeinstellungen aktivieren.';
}
