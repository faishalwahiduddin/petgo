// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class AppLocalizationsPl extends AppLocalizations {
  AppLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get appTitle => 'PetGo';

  @override
  String get appTagline => 'Profile pupili, terminarz opieki i dziennik';

  @override
  String get navPets => 'Pupile';

  @override
  String get navCare => 'Opieka';

  @override
  String get navDaily => 'Dziennik';

  @override
  String get navDocs => 'Dokumenty';

  @override
  String get navSettings => 'Ustawienia';

  @override
  String get onboardingHeadline => 'PetGo';

  @override
  String get onboardingDescription =>
      'Zarządzaj profilami pupili, kalendarzem szczepień i odrobaczania, wizytami u weterynarza oraz codzienną opieką — w pełni offline.\n\nBez konta. Dane nigdy nie opuszczają urządzenia.';

  @override
  String get onboardingContinue => 'Rozumiem — dalej';

  @override
  String get onbSkip => 'Pomiń';

  @override
  String get onbNext => 'Dalej';

  @override
  String get onbGetStarted => 'Rozpocznij';

  @override
  String get onbSlide1Title => 'Profile pupili';

  @override
  String get onbSlide1Sub => 'Psy, koty i inne zwierzęta';

  @override
  String get onbSlide1Badge => '100% offline i prywatnie';

  @override
  String get onbSlide2Title => 'Terminarz opieki';

  @override
  String get onbSlide2Sub =>
      'Szczepienia, odrobaczanie, kleszcze i pielęgnacja';

  @override
  String get onbSlide2Badge => 'Lokalne przypomnienia';

  @override
  String get onbSlide3Title => 'Dziennik codzienny';

  @override
  String get onbSlide3Sub => 'Posiłki, spacery i kuweta';

  @override
  String get onbSlide3Badge => 'Bez reklam i bez konta';

  @override
  String get onbSlide4Title => 'Lokalne dokumenty';

  @override
  String get onbSlide4Sub => 'Książeczka zdrowia i recepty zawsze pod ręką';

  @override
  String get onbSlide4Badge => 'Dane na urządzeniu';

  @override
  String get onbPrivacyHeadline => 'Prywatność i praca offline';

  @override
  String get onbPrivacyDetail =>
      'Wszystkie dane pozostają bezpieczne na urządzeniu, bez śledzenia.';

  @override
  String get loadingLabel => 'Wczytywanie…';

  @override
  String get homeActivePet => 'Aktywny pupil';

  @override
  String get homeNoPets => 'Brak pupili. Dodaj najpierw profil.';

  @override
  String get homeDueSoon => 'Wkrótce termin';

  @override
  String get homeNoDue => 'Brak pilnych zadań.';

  @override
  String get homeAllPets => 'Wszystkie pupile';

  @override
  String get actionAddPet => 'Dodaj pupila';

  @override
  String get actionAddSchedule => 'Dodaj termin';

  @override
  String get actionAddVet => 'Zapisz wizytę';

  @override
  String get actionAddWeight => 'Zapisz wagę';

  @override
  String get actionAddDoc => 'Dodaj dokument';

  @override
  String get actionSave => 'Zapisz';

  @override
  String get actionCancel => 'Anuluj';

  @override
  String get speciesDog => 'Pies';

  @override
  String get speciesCat => 'Kot';

  @override
  String get speciesBird => 'Ptak';

  @override
  String get speciesRabbit => 'Królik';

  @override
  String get speciesOther => 'Inne';

  @override
  String get fieldPetName => 'Imię';

  @override
  String get fieldSpecies => 'Gatunek';

  @override
  String get fieldBreed => 'Rasa';

  @override
  String get fieldWeightKg => 'Waga (kg)';

  @override
  String get fieldTitle => 'Tytuł';

  @override
  String get fieldIntervalMonths => 'Co ile (mies.)';

  @override
  String get fieldClinic => 'Przychodnia weterynaryjna';

  @override
  String get fieldMedication => 'Lek';

  @override
  String get careSchedulesTitle => 'Harmonogram opieki';

  @override
  String get vetLogsTitle => 'Wizyty u weterynarza i leki';

  @override
  String get careEmptySchedules => 'Brak zaplanowanych terminów.';

  @override
  String get careEmptyVet => 'Brak wpisów z wizyt.';

  @override
  String get careVaccine => 'Szczepienie';

  @override
  String get careDeworm => 'Odrobaczanie';

  @override
  String get careFlea => 'Pchły i kleszcze';

  @override
  String get careGrooming => 'Pielęgnacja';

  @override
  String get careOther => 'Inne';

  @override
  String everyMonths(int months) {
    return 'co $months mies.';
  }

  @override
  String daysRemaining(int days) {
    return 'za $days dni';
  }

  @override
  String get urgencyOverdue => 'Po terminie';

  @override
  String get dailyQuickAdd => 'Szybki wpis';

  @override
  String get dailyTimeline => 'Oś czasu';

  @override
  String get dailyEmpty => 'Brak wpisów dziennych.';

  @override
  String get dailyFeed => 'Karmienie';

  @override
  String get dailyWalk => 'Spacer';

  @override
  String get dailyLitter => 'Kuweta';

  @override
  String get dailyOther => 'Inne';

  @override
  String get weightHistory => 'Historia wagi';

  @override
  String get docsEmpty => 'Brak dokumentów.';

  @override
  String get docVaccineCard => 'Książeczka szczepień';

  @override
  String get docPrescription => 'Recepta';

  @override
  String get docInsurance => 'Ubezpieczenie';

  @override
  String get docOther => 'Inne';

  @override
  String get settingsLanguage => 'Język';

  @override
  String get settingsPets => 'Profile pupili';

  @override
  String get settingsBackup => 'Kopia zapasowa';

  @override
  String get settingsVersion => 'Wersja';

  @override
  String get tileExportBackup => 'Eksportuj kopię';

  @override
  String get tileImportBackup => 'Importuj kopię';

  @override
  String get snackbarImportSuccess => 'Kopia zapasowa zaimportowana';

  @override
  String get errorPetNameRequired => 'Imię musi mieć co najmniej 2 znaki';

  @override
  String get errorPetNameTooLong => 'Imię jest za długie';

  @override
  String get errorWeightInvalid => 'Nieprawidłowa waga';

  @override
  String get errorMinOnePet => 'Wymagany co najmniej jeden profil';

  @override
  String get errorTitleRequired => 'Tytuł jest wymagany';

  @override
  String get errorIntervalRequired =>
      'Odstęp musi wynosić co najmniej 1 miesiąc';

  @override
  String get errorBackupNotPetGo => 'Ten plik nie jest kopią zapasową PetGo';

  @override
  String get actionEditPet => 'Edytuj pupila';

  @override
  String get actionMarkDone => 'Oznacz jako wykonane';

  @override
  String get actionEditSchedule => 'Edytuj termin';

  @override
  String get actionEditVet => 'Edytuj wizytę';

  @override
  String get actionEditDoc => 'Edytuj dokument';

  @override
  String get actionAttachFile => 'Załącz plik';

  @override
  String get fieldOptional => 'Opcjonalnie';

  @override
  String get fieldDateOfBirth => 'Data urodzenia';

  @override
  String get fieldLastDone => 'Ostatnio wykonano';

  @override
  String get fieldCost => 'Koszt';

  @override
  String get fieldNotes => 'Notatki';

  @override
  String get fieldDate => 'Data';

  @override
  String get fieldExpires => 'Ważne do';

  @override
  String get docHasFile => 'Załączono plik';

  @override
  String get settingsReminders => 'Przypomnienia o opiece';

  @override
  String get settingsRemindersSubtitle =>
      'Powiadamiaj przed nadchodzącym terminem';

  @override
  String get commercialContactTitle => 'Użytek komercyjny';

  @override
  String get commercialContactDesc =>
      'Potrzebujesz licencji komercyjnej, wersji white-label lub modyfikacji? Skontaktuj się z nami.';

  @override
  String get acquireAppTitle => 'Przejmij tę aplikację';

  @override
  String get acquireAppDesc =>
      'Zainteresowany zakupem tej aplikacji wraz z kodem źródłowym i zasobami? Porozmawiajmy.';

  @override
  String get contactEmailCopied =>
      'Skopiowano adres e-mail: contact@faishal.id';

  @override
  String get licenseUsageTitle => 'Licencja użytkowania';

  @override
  String get licenseUsageNotice =>
      'Do bezpłatnego użytku osobistego i niekomercyjnego.';

  @override
  String get licenseBadgeText => 'Prywatne i non-profit';

  @override
  String dialogDeletePetTitle(String petName) {
    return 'Usunąć $petName?';
  }

  @override
  String dialogDeletePetMessage(String petName, int count) {
    return 'Usunąć $petName oraz powiązane wpisy ($count)? Tej operacji nie można cofnąć.';
  }

  @override
  String get dialogDeleteRecordTitle => 'Usunąć wpis?';

  @override
  String get dialogDeleteRecordMessage =>
      'Czy na pewno chcesz usunąć ten wpis?';

  @override
  String get actionDelete => 'Usuń';

  @override
  String get actionUndo => 'Cofnij';

  @override
  String get snackbarDeleted => 'Usunięto';

  @override
  String get snackbarRecordDeleted => 'Wpis usunięty';

  @override
  String get snackbarDailyLogDeleted => 'Wpis dzienny usunięty';

  @override
  String snackbarScheduleDone(String title) {
    return '$title oznaczono jako wykonane';
  }

  @override
  String snackbarQuickLogDone(String label) {
    return 'Zapisano: $label';
  }

  @override
  String get snackbarSaved => 'Zapisano pomyślnie';

  @override
  String fieldTotalCost(String cost) {
    return 'Łączny koszt weterynarza: $cost';
  }

  @override
  String get errorCostInvalid => 'Nieprawidłowa kwota';

  @override
  String get settingsTheme => 'Motyw';

  @override
  String get themeSystem => 'Systemowy';

  @override
  String get themeLight => 'Jasny';

  @override
  String get themeDark => 'Ciemny';

  @override
  String get notificationPermissionTitle => 'Przypomnienia o opiece';

  @override
  String get notificationPermissionMessage =>
      'PetGo potrzebuje zgody na powiadomienia, aby przypominać na czas o szczepieniach i opiece.';

  @override
  String get actionAllow => 'Zezwól';

  @override
  String get actionNotNow => 'Nie teraz';

  @override
  String get notificationPermissionDenied =>
      'Odmówiono zgody na powiadomienia. Możesz ją włączyć w ustawieniach urządzenia.';
}
