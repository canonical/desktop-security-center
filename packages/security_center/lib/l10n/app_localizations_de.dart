// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appTitle => 'Sicherheitszentrum';

  @override
  String get snapdRuleCategorySessionAllowed => 'Bis zur Abmeldung zulassen';

  @override
  String get snapdRuleCategorySessionDenied => 'Bis zur Abmeldung verweigern';

  @override
  String get snapdRuleCategoryForeverAllowed => 'Immer zulassen';

  @override
  String get permissionRulePopupMenuSemanticLabel =>
      'Berechtigungen aktualisieren';

  @override
  String get snapdRuleCategoryForeverDenied => 'Immer verweigern';

  @override
  String get snapdRuleCategoryTemporarilyAllowed => 'Vorübergehend zulassen';

  @override
  String get snapdRuleCategoryTemporarilyDenied => 'Vorübergehend verweigern';

  @override
  String get snapdRuleCategoryAskAlways => 'Immer nachfragen';

  @override
  String get snapPermissionReadLabel => 'Lesen';

  @override
  String get snapPermissionWriteLabel => 'Schreiben';

  @override
  String get snapPermissionExecuteLabel => 'Ausführen';

  @override
  String get snapPermissionAccessLabel => 'Zugriff';

  @override
  String get snapPermissionsEnableTitle =>
      'In einer Sandbox ausgeführte Apps müssen nach Berechtigungen fragen';

  @override
  String get snapPermissionsEnableWarning =>
      'Dies ist eine experimentelle Funktion zur Kontrolle des Zugriffs auf die Ressourcen Ihres Systems.';

  @override
  String get snapPermissionsEnablingLabel =>
      'Wird aktiviert, dies kann einige Sekunden dauern ...';

  @override
  String get snapPermissionsDisablingLabel =>
      'Wird deaktiviert, dies kann einige Sekunden dauern ...';

  @override
  String get snapPermissionsExperimentalLabel => 'Experimentell';

  @override
  String get snapPermissionsOtherDescription =>
      'Sie können andere Berechtigungen unter Einstellungen › Apps verwalten.';

  @override
  String get snapPermissionsPageTitle => 'App-Berechtigungen';

  @override
  String get snapPermissionsErrorTitle => 'Irgendetwas ist schiefgelaufen';

  @override
  String snapRulesCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Regeln',
      one: '1 Regel',
      zero: 'keine Regeln',
    );
    return '$_temp0';
  }

  @override
  String snapRulesPageDescription(String interface, String snap) {
    return '$interface-Berechtigungen für $snap verwalten.';
  }

  @override
  String get snapRulesPageEmptyTileLabel => 'Noch keine Regeln';

  @override
  String get cameraRulesPageEmptyTileLabel =>
      'Noch keine Apps haben Zugriff angefordert';

  @override
  String get snapRulesRemoveAll => 'Alle Regeln entfernen';

  @override
  String get snapRulesResetAllPermissions => 'Alle Berechtigungen zurücksetzen';

  @override
  String get homeInterfacePageTitle => 'Benutzerordner';

  @override
  String get homeInterfacePageDescription =>
      'Berechtigungen für den Zugriff auf Dateien in Ihrem Benutzerordner verwalten.';

  @override
  String get cameraInterfacePageTitle => 'Kamera';

  @override
  String get cameraInterfacePageDescription =>
      'Erlauben Sie Apps den Zugriff auf Ihre Kameras.';

  @override
  String get microphoneInterfacePageTitle => 'Mikrofon';

  @override
  String get microphoneInterfacePageDescription =>
      'Apps den Zugriff auf Ihr Mikrofon erlauben.';

  @override
  String get interfacePageTitle => 'Berechtigungen verwalten';

  @override
  String get interfacePageLinkLearnMore => 'Mehr erfahren';

  @override
  String get interfacePageLinkReportIssues => 'Probleme melden';

  @override
  String interfaceSnapCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Apps',
      one: '1 App',
      zero: 'keine Apps',
    );
    return '$_temp0';
  }

  @override
  String get diskEncryptionPageTitle => 'Festplattenverschlüsselung';

  @override
  String get diskEncryptionPageRecoveryKey => 'Wiederherstellungsschlüssel';

  @override
  String get diskEncryptionPageStoreYourKey =>
      'Mit dem Wiederherstellungsschlüssel können Sie wieder auf Ihre Daten zugreifen, wenn der Datenträger beim Start nicht entsperrt werden kann. Speichern Sie ihn an einem sicheren Ort.';

  @override
  String diskEncryptionPageStoreYourKeyWithLink(String learnMoreLink) {
    return 'Mit dem Wiederherstellungsschlüssel können Sie wieder auf Ihre Daten zugreifen, wenn die Festplatte beim Start nicht entsperrt werden kann. Bewahren Sie ihn an einem sicheren Ort auf. $learnMoreLink';
  }

  @override
  String get diskEncryptionPageLearnMore =>
      'Erfahren Sie mehr über hardwarebasierte Verschlüsselung';

  @override
  String get diskEncryptionPageCheckKey =>
      'Wiederherstellungsschlüssel wird geprüft ...';

  @override
  String get diskEncryptionPageDialogHeaderCheckKey =>
      'Wiederherstellungsschlüssel prüfen';

  @override
  String get diskEncryptionPageCheck => 'Prüfen';

  @override
  String get diskEncryptionPageValidKey => 'Gültiger Schlüssel';

  @override
  String get diskEncryptionPageInvalidKey => 'Ungültiger Schlüssel';

  @override
  String get diskEncryptionPageEnterKey =>
      'Ihren Wiederherstellungsschlüssel eingeben';

  @override
  String get diskEncryptionPageKeyWorks =>
      'Wiederherstellungsschlüssel funktioniert';

  @override
  String get diskEncryptionPageKeyWorksBody =>
      'Bewahren Sie ihn an einem sicheren Ort auf.';

  @override
  String get diskEncryptionPageKeyDoesntWork =>
      'Wiederherstellungsschlüssel funktioniert nicht';

  @override
  String get diskEncryptionPageKeyDoesntWorkBody =>
      'Überprüfen Sie den Schlüssel oder ersetzen Sie ihn durch einen neuen.';

  @override
  String get diskEncryptionPageError => 'Fehler';

  @override
  String get diskEncryptionPageReplaceButton =>
      'Wiederherstellungsschlüssel ersetzen ...';

  @override
  String get diskEncryptionPageReplaceDialogHeader =>
      'Wiederherstellungsschlüssel ersetzen';

  @override
  String get diskEncryptionPageReplaceDialogBody =>
      'Speichern Sie den neuen Wiederherstellungsschlüssel an einem sicheren Ort. Sobald Sie ihn ersetzt haben, können Sie den alten Schlüssel nicht mehr verwenden.';

  @override
  String get diskEncryptionPageReplaceDialogShowQR => 'QR-Code anzeigen';

  @override
  String get diskEncryptionPageReplaceDialogSave => 'In Datei speichern';

  @override
  String get diskEncryptionPageReplaceDialogAcknowledge =>
      'Ich habe meinen Wiederherstellungsschlüssel an einem sicheren Ort gespeichert';

  @override
  String get diskEncryptionPageReplaceDialogReplace => 'Ersetzen';

  @override
  String get diskEncryptionPageReplaceDialogDiscard => 'Verwerfen';

  @override
  String get diskEncryptionPageReplaceDialogSuccessHeader =>
      'Wiederherstellungsschlüssel ersetzt';

  @override
  String get diskEncryptionPageReplaceDialogSuccessBody =>
      'Denken Sie daran, ihn an einem sicheren Ort aufzubewahren.';

  @override
  String get diskEncryptionPageReplaceDialogErrorHeader =>
      'Ersetzung des Wiederherstellungsschlüssels fehlgeschlagen';

  @override
  String get diskEncryptionPageReplaceDialogErrorBody =>
      'Beim Ersetzen Ihres Wiederherstellungsschlüssels ist etwas schiefgelaufen, Ihr alter Schlüssel bleibt gültig.';

  @override
  String get diskEncryptionPageReplaceDialogQRHeader =>
      'Ubuntu Desktop - Wiederherstellungsschlüssel für die Verschlüsselung';

  @override
  String get diskEncryptionPageReplaceDialogQRBody =>
      'Scannen Sie den QR-Code, um den Wiederherstellungsschlüssel zu kopieren, und speichern Sie ihn an einem sicheren Ort, z. B. in einem Passwortmanager. Sie können auch ein Foto zur späteren Verwendung machen.';

  @override
  String get diskEncryptionPageClipboardNotification =>
      'In die Zwischenablage kopiert';

  @override
  String get diskEncryptionPageCopySemanticLabel => 'Kopieren';

  @override
  String get diskEncryptionPageErrorFailedToRetrieveStatusHeader =>
      'Verschlüsselungseinstellungen nicht verfügbar';

  @override
  String get diskEncryptionPageErrorFailedToRetrieveStatusBody =>
      'Der Verschlüsselungsstatus dieses Computers konnte nicht abgerufen werden.';

  @override
  String get diskEncryptionPageErrorUnsupportedStateBody =>
      'Die TPM-Konfiguration Ihres Computers befindet sich nicht in einem unterstützten Zustand.';

  @override
  String get diskEncryptionPageErrorUnsupportedSnapdHeader =>
      'Ihre snapd-Version wird nicht unterstützt';

  @override
  String get diskEncryptionPageErrorUnsupportedSnapdBody =>
      'Überprüfen Sie, ob das Sicherheitszentrum und snapd auf dem neuesten Stand sind.';

  @override
  String get diskEncryptionPageErrorUnconnectedSnapInterfaceHeader =>
      'Das Sicherheitszentrum kann keine Verbindung zur snapd-Schnittstelle herstellen';

  @override
  String get diskEncryptionPageErrorUnconnectedSnapInterfaceBody =>
      'Um dies zu beheben, führen Sie diesen Befehl im Terminal aus:';

  @override
  String get diskEncryptionPageAddPinButton => 'PIN hinzufügen ...';

  @override
  String get diskEncryptionPageAddPassphraseButton =>
      'Passphrase hinzufügen ...';

  @override
  String get diskEncryptionPageAddPassphraseDialogHeading =>
      'Passphrase hinzufügen';

  @override
  String get diskEncryptionPageAddPinDialogHeading => 'PIN hinzufügen';

  @override
  String get diskEncryptionPageAddPinDialogBodyMain =>
      'Sie müssen Ihre PIN bei jedem Start Ihres Computers eingeben. Diese PIN unterscheidet sich von Ihrem Benutzerpasswort.';

  @override
  String get diskEncryptionPageAddPinDialogBodyRecovery =>
      'Wenn Sie Ihre PIN vergessen haben, können Sie mithilfe des Wiederherstellungsschlüssels wieder Zugriff auf die Festplatte erhalten.';

  @override
  String get diskEncryptionPageAddPassphraseDialogBodyMain =>
      'Sie müssen Ihre Passphrase bei jedem Start Ihres Computers eingeben. Diese Passphrase unterscheidet sich von Ihrem Benutzerpasswort.';

  @override
  String get diskEncryptionPageAddPassphraseDialogBodyRecovery =>
      'Wenn Sie Ihre Passphrase vergessen haben, können Sie mithilfe des Wiederherstellungsschlüssels wieder Zugriff auf die Festplatte erhalten.';

  @override
  String get diskEncryptionPageAdditionalSecurityHeader =>
      'Zusätzliche Sicherheit';

  @override
  String get diskEncryptionPageAdditionalSecurityBody =>
      'Sie können für zusätzliche Sicherheit eine Passphrase oder eine PIN festlegen. Diese müssen Sie bei jedem Start des Computers eingeben.';

  @override
  String get diskEncryptionPageAdditionalSecurityLearnMore => 'Mehr erfahren';

  @override
  String get diskEncryptionPageAddPinDialogSaveButton => 'Hinzufügen';

  @override
  String get diskEncryptionPageRemovePinButton => 'PIN entfernen ...';

  @override
  String get diskEncryptionPageRemovePassphraseButton =>
      'Passphrase entfernen ...';

  @override
  String get diskEncryptionPageAddingPin =>
      'PIN wird hinzugefügt, dies kann einige Sekunden dauern ...';

  @override
  String get diskEncryptionPageAddingPassphrase =>
      'Passphrase wird hinzugefügt, dies kann einige Sekunden dauern ...';

  @override
  String get diskEncryptionPageRemovingPin =>
      'PIN wird entfernt, dies kann einige Sekunden dauern ...';

  @override
  String get diskEncryptionPageRemovingPassphrase =>
      'Passphrase wird entfernt, dies kann einige Sekunden dauern ...';

  @override
  String get diskEncryptionPageRepairHeader =>
      'Festplattenverschlüsselung benötigt eine Reparatur';

  @override
  String get diskEncryptionPageRepairBody =>
      'Die automatische Reparatur ist während der Entschlüsselung fehlgeschlagen. Führen Sie jetzt eine Reparatur der Festplatte durch, um den Computer ohne Wiederherstellungsschlüssel zu starten.';

  @override
  String get diskEncryptionPageRepairButton => 'Reparatur starten ...';

  @override
  String get diskEncryptionPageRepairing => 'Wird repariert ...';

  @override
  String get diskEncryptionPageRepairDialogHeader =>
      'Verschlüsselung reparieren';

  @override
  String get diskEncryptionPageRepairDialogErrorHeader =>
      'Hardwarebasierte Verschlüsselung konnte nicht repariert werden';

  @override
  String get diskEncryptionPageRepairDialogNotNeeded =>
      'Festplattenverschlüsselung benötigt keine Reparatur mehr.';

  @override
  String get diskEncryptionPageRepairDialogPinOrPassphraseRemovedHeader =>
      'Jede PIN und Passphrase wird entfernt';

  @override
  String get diskEncryptionPageRepairDialogPinOrPassphraseRemovedBody =>
      'Sie können sie nach der Reparatur wieder hinzufügen.';

  @override
  String get diskEncryptionPageRepairDialogCheckKeyBody =>
      'Durch das Leeren des TPM werden alle Verschlüsselungsschlüssel gelöscht. Überprüfen Sie, ob Ihr Wiederherstellungsschlüssel funktioniert, bevor Sie fortfahren, da Sie ihn möglicherweise zum Starten des Computers benötigen.';

  @override
  String get diskEncryptionPageRepairDialogKeyDoesntWorkBody =>
      'Überprüfen Sie den Schlüssel und versuchen Sie es erneut.';

  @override
  String get diskEncryptionPageRepairDialogKeyHeader =>
      'Neuer Wiederherstellungsschlüssel';

  @override
  String get diskEncryptionPageRepairDialogKeyBody =>
      'Durch die Reparatur wird Ihr Wiederherstellungsschlüssel ersetzt. Bewahren Sie den neuen Wiederherstellungsschlüssel an einem sicheren Ort auf. Sobald die Reparatur abgeschlossen ist, können Sie den alten Schlüssel nicht mehr verwenden.';

  @override
  String get diskEncryptionPageRepairDialogKeyWarningHeader =>
      'Alte Wiederherstellungsschlüssel funktionieren nicht mehr';

  @override
  String get diskEncryptionPageRepairDialogKeyWarningBody =>
      'Sie sollten Ihren IT-Administrator vielleicht darüber informieren, dass Sie die Festplatte erneut verschlüsseln, falls dieser Wiederherstellungsschlüssel gespeichert hat.';

  @override
  String get diskEncryptionPageRepairDialogKeyNotUsed =>
      'Ihr aktueller Wiederherstellungsschlüssel funktioniert weiterhin. Der neue Schlüssel wurde nicht verwendet, daher können Sie ihn verwerfen.';

  @override
  String get diskEncryptionPageRepairDialogRepair => 'Reparatur';

  @override
  String get diskEncryptionPageRepairDialogNotNow => 'Nicht jetzt';

  @override
  String get diskEncryptionPageRepairDialogRestartBody =>
      'Starten Sie den Computer neu, um die vorherigen Aktionen abzuschließen. Starten Sie anschließend die Reparatur erneut.';

  @override
  String get diskEncryptionPageRepairDialogRestartNow => 'Jetzt neu starten';

  @override
  String get diskEncryptionPageRepairDialogRestartFailed =>
      'Der Computer konnte nicht neu gestartet werden. Starten Sie ihn stattdessen über das Systemmenü neu.';

  @override
  String get diskEncryptionPageRepairDialogPowerOffBody =>
      'Schalten Sie den Computer aus, um die vorherigen Aktionen abzuschließen. Starten Sie anschließend die Reparatur erneut.';

  @override
  String get diskEncryptionPageRepairDialogPowerOffNow => 'Jetzt ausschalten';

  @override
  String get diskEncryptionPageRepairDialogPowerOffFailed =>
      'Der Computer konnte nicht ausgeschaltet werden. Schalten Sie ihn stattdessen über das Systemmenü aus.';

  @override
  String get recoveryKeyExceptionFileSystemTitle =>
      'Wiederherstellungsschlüsseldatei nicht gespeichert';

  @override
  String get recoveryKeyExceptionDisallowedPathTitle =>
      'Die Wiederherstellungsschlüsseldatei kann nicht an einem temporären Ort gespeichert werden';

  @override
  String get recoveryKeyExceptionUnknownTitle => 'Unbekannter Fehler';

  @override
  String get recoveryKeyExceptionFilePermissionTitle =>
      'Fehler beim Speichern Ihres Wiederherstellungsschlüssels in einer Datei';

  @override
  String get recoveryKeyExceptionFilePermissionBody =>
      'Sie haben keine Berechtigung, in diesen Dateispeicherort zu schreiben.';

  @override
  String get recoveryKeyExceptionFileSystemBody =>
      'Sie haben keine Berechtigung, in diesen Ordner zu schreiben. Versuchen Sie es an einem anderen Ort oder mit einer anderen Methode.';

  @override
  String get recoveryKeyExceptionDisallowedPathBody =>
      'Versuchen Sie es an einem anderen Ort, z. B. auf einem Wechsellaufwerk, oder verwenden Sie eine andere Methode.';

  @override
  String get recoveryKeyFilePickerTitle =>
      'Wiederherstellungsschlüsseldatei speichern';

  @override
  String get recoveryKeyFilePickerFilter => 'Textdateien';

  @override
  String get recoveryKeyTPMEnabled =>
      'Hardwaregestützte Verschlüsselung ist aktiviert';

  @override
  String get recoveryKeyTPMNeedsRepair =>
      'Die hardwarebasierte Verschlüsselung ist aktiviert, benötigt jedoch eine Reparatur';

  @override
  String get recoveryKeyTPMExplanationBody =>
      'Die Verschlüsselungsschlüssel werden im Trusted Platform Module (TPM) Ihres Computers gespeichert.';

  @override
  String get recoveryKeyTPMExplanationLearnMore =>
      'Erfahren Sie mehr über hardwaregestützte Verschlüsselung';

  @override
  String get recoveryKeyPassphraseEnabled =>
      'Verschlüsselungspassphrase ist aktiviert';

  @override
  String get recoveryKeyPassphraseHeader => 'Passphrase ändern';

  @override
  String get recoveryKeyPassphraseBody =>
      'Sie müssen Ihre Passphrase bei jedem Start Ihres Computers eingeben.';

  @override
  String get recoveryKeyPassphraseButton => 'Passphrase ändern ...';

  @override
  String get recoveryKeyPassphrase => 'Passphrase';

  @override
  String get recoveryKeyPassphraseCurrent => 'Aktuelle Passphrase';

  @override
  String get recoveryKeyPassphraseNew => 'Neue Passphrase';

  @override
  String get recoveryKeyPassphraseConfirm => 'Passphrase bestätigen';

  @override
  String get recoveryKeyPassphraseCurrentError =>
      'Falsche Passphrase, bitte erneut versuchen';

  @override
  String get recoveryKeyPassphraseNewError =>
      'Muss mindestens 4 Zeichen lang sein';

  @override
  String get recoveryKeyPassphraseConfirmError =>
      'Passphrasen stimmen nicht überein, bitte erneut versuchen';

  @override
  String get recoveryKeyPassphraseDialogHeader => 'Passphrase ändern';

  @override
  String get recoveryKeyPinEnabled => 'Verschlüsselungs-PIN ist aktiviert';

  @override
  String get recoveryKeyPinHeader => 'Verschlüsselungs-PIN';

  @override
  String get recoveryKeyEncrpytionPassphraseHeader =>
      'Verschlüsselungspassphrase';

  @override
  String get recoveryKeyPinBody =>
      'Sie müssen Ihre PIN bei jedem Start Ihres Computers eingeben.';

  @override
  String get recoveryKeyPinButton => 'PIN ändern ...';

  @override
  String get recoveryKeyPin => 'PIN';

  @override
  String get recoveryKeyPinCurrent => 'Aktuelle PIN';

  @override
  String get recoveryKeyPinNew => 'Neue PIN';

  @override
  String get recoveryKeyPinConfirm => 'PIN bestätigen';

  @override
  String get recoveryKeyPinCurrentError =>
      'Falsche PIN, bitte erneut versuchen';

  @override
  String get recoveryKeyPinConfirmError =>
      'PINs stimmen nicht überein, bitte erneut versuchen';

  @override
  String get recoveryKeyPinDialogHeader => 'PIN ändern';

  @override
  String get recoveryKeyPassphraseShow => 'Anzeigen';

  @override
  String get recoveryKeyPassphraseHide => 'Ausblenden';

  @override
  String get recoveryKeyPassphraseChange => 'Ändern';

  @override
  String get recoveryKeyPassphrasePinSuccessHeader => 'PIN aktualisiert';

  @override
  String get recoveryKeyPassphrasePinSuccessBody =>
      'Ihre PIN wurde erfolgreich aktualisiert.';

  @override
  String get recoveryKeyPassphrasePassphraseSuccessHeader =>
      'Passphrase aktualisiert';

  @override
  String get recoveryKeyPassphrasePassphraseSuccessBody =>
      'Ihre Passphrase wurde erfolgreich aktualisiert.';

  @override
  String get recoveryKeyPassphraseEntropyBelowMin =>
      'Schwache Passphrase, verlängern Sie sie oder machen Sie sie komplexer';

  @override
  String get recoveryKeyPassphraseEntropyBelowOptimal =>
      'Angemessene Passphrase, machen Sie sie länger oder komplexer, um die Sicherheit zu erhöhen';

  @override
  String get recoveryKeyPassphraseEntropyOptimal => 'Starke Passphrase';

  @override
  String get recoveryKeyPinEntropyBelowMin =>
      'Schwache PIN, machen Sie sie länger oder weniger vorhersehbar';

  @override
  String get recoveryKeyPinEntropyBelowOptimal =>
      'Angemessene PIN, machen Sie sie länger oder weniger vorhersehbar, um die Sicherheit zu erhöhen';

  @override
  String get recoveryKeyPinEntropyOptimal => 'PIN ist lang genug';

  @override
  String get recoveryKeySomethingWentWrongHeader =>
      'Irgendetwas ist schiefgelaufen';

  @override
  String get passphraseTypePassphraseTileTitle =>
      'Beim Start eine Passphrase verlangen';

  @override
  String get passphraseTypePinTileTitle => 'Beim Start eine PIN verlangen';

  @override
  String get passphraseTypePageBodyAuthRequired =>
      'Für die hardwarebasierte Verschlüsselung sind zusätzliche Sicherheitsmaßnahmen auf diesem Computer erforderlich.';

  @override
  String get tpmActionPageTitleActionable =>
      'Es gibt ein Problem mit der hardwarebasierten Verschlüsselung';

  @override
  String get tpmActionDetailsLabel => 'Technische Details';

  @override
  String tpmActionSolutionLabel(int n, String text) {
    return 'Lösung $n: $text';
  }

  @override
  String get tpmActionErrorSupportLabel =>
      'Probieren Sie die folgenden Lösungen aus oder wenden Sie sich an den IT-Support.';

  @override
  String get tpmActionErrorSupportLabelSingle =>
      'Probieren Sie die folgende Lösung aus oder wenden Sie sich an den IT-Support.';

  @override
  String get tpmActionErrorKindInternal => 'Interner Fehler.';

  @override
  String get tpmActionErrorKindShutdownRequired =>
      'Ausschalten ist erforderlich.';

  @override
  String get tpmActionErrorKindRebootRequired => 'Neustart ist erforderlich.';

  @override
  String get tpmActionErrorKindUnexpectedAction => 'Unerwartete Aktion.';

  @override
  String get tpmActionErrorKindMissingArgument => 'Fehlendes Argument.';

  @override
  String get tpmActionErrorKindInvalidArgument => 'Ungültiges Argument.';

  @override
  String get tpmActionErrorKindActionFailed => 'Aktion fehlgeschlagen.';

  @override
  String get tpmActionErrorKindRunningInVm =>
      'Die aktuelle Umgebung ist eine virtuelle Maschine.';

  @override
  String get tpmActionErrorKindSystemNotEfi =>
      'Dieser Computer verwendet eine ältere Firmware (veraltetes BIOS), die mit dieser Verschlüsselungsmethode nicht kompatibel ist.';

  @override
  String get tpmActionErrorKindEfiVariableAccess =>
      'Es liegt ein Problem mit der Firmware dieses Computers vor.';

  @override
  String get tpmActionErrorKindNoSuitableTpm2Device =>
      'Dieser Computer verfügt nicht über die für diese Verschlüsselungsmethode erforderliche Sicherheitshardware (TPM 2.0).';

  @override
  String get tpmActionErrorKindTpmDeviceDisabled =>
      'Das TPM dieses Computers ist deaktiviert.';

  @override
  String get tpmActionErrorKindTpmHierarchiesOwned =>
      'Das TPM dieses Computers wird bereits von einem anderen System oder einer anderen Anwendung genutzt.';

  @override
  String get tpmActionErrorKindTpmDeviceLockoutLockedOut =>
      'Das TPM dieses Computers ist derzeit gesperrt.';

  @override
  String get tpmActionErrorKindInsufficientTpmStorage =>
      'Das TPM dieses Computers verfügt nicht über genügend freien Speicherplatz.';

  @override
  String get tpmActionErrorKindUnsupportedPlatform =>
      'Dieser Computer ist nicht mit hardwarebasierter Verschlüsselung kompatibel.';

  @override
  String get tpmActionErrorKindInsufficientDmaProtection =>
      'Diesem Computer fehlt eine erforderliche Sicherheitsfunktion (DMA-Schutz).';

  @override
  String get tpmActionErrorKindNoKernelIommu =>
      'Diesem Computer fehlt eine erforderliche Sicherheitsfunktion (IOMMU).';

  @override
  String get tpmActionErrorKindHostSecurity =>
      'Es gibt ein Problem mit der Sicherheitskonfiguration dieses Computers.';

  @override
  String get tpmActionErrorKindSysPrepApplicationsPresent =>
      'Beim Systemstart wird Software ausgeführt, die möglicherweise eine sichere Verbindung mit dem TPM des Computers verhindert.';

  @override
  String get tpmActionErrorKindAbsolutePresent =>
      'Das Absolute Persistence-Modul ist auf diesem Computer aktiviert.';

  @override
  String get tpmActionErrorKindInvalidSecureBootMode =>
      'Secure Boot ist auf diesem Computer deaktiviert oder im Bereitstellungsmodus nicht festgelegt.';

  @override
  String get tpmActionErrorKindWeakSecureBootAlgorithmDetected =>
      'Einige der Zertifikate, die die Software auf diesem Computer verifizieren, sind veraltet oder weisen einen schwachen Schutz auf.';

  @override
  String get tpmActionErrorKindPreOsSecureBootAuthByEnrolledDigests =>
      'Dieser Computer verwendet eine manuelle Zulassungsliste, um Software beim Systemstart zu verifizieren.';

  @override
  String get tpmActionErrorKindAddonDriversPresent =>
      'Es sind Zusatztreiber vorhanden.';

  @override
  String get tpmActionErrorKindNoHardwareRootOfTrust =>
      'Auf diesem Computer fehlt eine erforderliche Sicherheitsfunktion (Hardware-Vertrauensanker).';

  @override
  String get tpmActionErrorKindGenericTpm =>
      'Es gibt ein Problem mit dem TPM dieses Computers.';

  @override
  String get tpmActionErrorKindGenericFirmware =>
      'Es gibt ein Problem mit der Firmware dieses Computers.';

  @override
  String get tpmActionFixActionReboot => 'Neustart';

  @override
  String get tpmActionFixActionShutdown => 'Ausschalten';

  @override
  String get tpmActionFixActionRebootToFwSettings =>
      'Neustart zu Firmware-Einstellungen';

  @override
  String get tpmActionFixActionRebootToFwSettingsInstructions =>
      'Starten Sie neu und drücken Sie während des Startvorgangs wiederholt die Einstellungstaste (in der Regel F2, F10 oder Entf).';

  @override
  String get tpmActionFixActionRebootToFwSettingsAutomatic =>
      'Der Computer wird neu gestartet und die Firmware-Einstellungen werden geöffnet.';

  @override
  String get tpmActionFixActionRebootToFwSettingsInsufficientDmaProtection =>
      'DMA-Schutz manuell aktivieren';

  @override
  String get tpmActionFixActionRebootToFwSettingsInsufficientTpmStorage =>
      'TPM manuell löschen';

  @override
  String get tpmActionFixActionRebootToFwSettingsInvalidSecureBootMode =>
      'Secure Boot manuell aktivieren';

  @override
  String get tpmActionFixActionRebootToFwSettingsNoKernelIommu =>
      'IOMMU manuell aktivieren';

  @override
  String get tpmActionFixActionRebootToFwSettingsNoSuitablePcrBank =>
      'PCR-Banken manuell aktivieren';

  @override
  String get tpmActionFixActionRebootToFwSettingsTpmDeviceDisabled =>
      'TPM manuell aktivieren';

  @override
  String get tpmActionFixActionRebootToFwSettingsTpmDeviceLockoutLockedOut =>
      'TPM manuell löschen';

  @override
  String get tpmActionFixActionRebootToFwSettingsTpmHierarchiesOwned =>
      'TPM manuell löschen';

  @override
  String get tpmActionFixActionRebootToFwSettingsAbsolutePresent =>
      'Absolute Persistence-Modul manuell deaktivieren';

  @override
  String get tpmActionFixActionContactOem => 'OEM kontaktieren';

  @override
  String get tpmActionFixActionContactOsVendor =>
      'Betriebssystemanbieter kontaktieren';

  @override
  String get tpmActionFixActionEnableTpmViaFirmware =>
      'TPM beim Neustart aktivieren';

  @override
  String get tpmActionFixActionEnableAndClearTpmViaFirmware =>
      'TPM beim Neustart aktivieren und leeren';

  @override
  String get tpmActionFixActionClearTpmViaFirmware =>
      'TPM beim Neustart leeren';

  @override
  String get tpmActionFixActionClearTpm => 'TPM löschen';

  @override
  String get tpmActionFixActionProceed => 'Ignorieren';

  @override
  String get tpmActionFixActionRebootDescription =>
      'Starten Sie den Computer neu, um die vorherigen Aktionen abzuschließen.';

  @override
  String get tpmActionFixActionRebootTpmDeviceFailureDescription =>
      'Ein Neustart des Computers könnte das Problem beheben.';

  @override
  String get tpmActionFixActionShutdownDescription =>
      'Schalten Sie den Computer aus, um die vorherigen Aktionen abzuschließen.';

  @override
  String get tpmActionFixActionRebootToFwSettingsDescription =>
      'Sie können dies in den Firmware-Einstellungen Ihres Computers vornehmen.';

  @override
  String get tpmActionFixActionRebootToFwSettingsWithDocsDescription =>
      'Dies können Sie möglicherweise in den Firmware-Einstellungen Ihres Computers vornehmen. Weitere Informationen finden Sie in der Dokumentation des CPU-Herstellers.';

  @override
  String get tpmActionFixActionRebootToFwSettingsInvalidSecureBootModeHint =>
      'Überprüfen Sie, ob der Secure-Boot-Modus auf „deployed“ eingestellt ist.';

  @override
  String get tpmActionFixActionRebootToFwSettingsNoKernelIommuHint =>
      'Diese Funktion kann als „Virtualisierungstechnologie“, „VT-d“ oder „AMD-Vi“ bezeichnet werden.';

  @override
  String get tpmActionFixActionProceedDescription =>
      'Das Ignorieren dieses Problems kann zu einem weniger sicheren Computer führen.';

  @override
  String get tpmActionIgnoreAndContinueLabel => 'Ignorieren und fortfahren';

  @override
  String get tpmActionFixActionClearTpmWarningTitle =>
      'Durch das Löschen des TPM werden alle Verschlüsselungsschlüssel gelöscht';

  @override
  String get tpmActionFixActionClearTpmWarningBody =>
      'Sie werden den Zugriff auf alle Daten in verschlüsselten Laufwerken verlieren, für die Sie keine Wiederherstellungsschlüssel haben. Außerdem werden andere Funktionen, die vom TPM abhängig sind, wie Authentifizierung und Zertifikate, nicht mehr funktionieren.';

  @override
  String get tpmActionFixActionClearTpmConfirmationLabel =>
      'Ich bin mir des Risikos bewusst';

  @override
  String get tpmActionFixActionCaveatConfirm =>
      'Möglicherweise werden Sie beim Neustart aufgefordert, diesen Aktion zu bestätigen.';

  @override
  String get tpmActionFixActionCaveatRetry =>
      'Dann müssen Sie die Reparatur erneut starten.';

  @override
  String get ubuntuProPageTitle => 'Ubuntu Pro';

  @override
  String get ubuntuProNotSupported =>
      'Ubuntu Pro ist für diese Ubuntu-Version nicht verfügbar';

  @override
  String get ubuntuProNotSupportedDetails =>
      'Ubuntu Pro erfordert eine LTS-Version';

  @override
  String get ubuntuProNotSupportedSnapd =>
      'Ubuntu Pro wird von dieser snapd-Version nicht unterstützt';

  @override
  String get ubuntuProNotSupportedSnapdDetails =>
      'Aktualisieren Sie snapd zum Verwalten von Ubuntu Pro';

  @override
  String get ubuntuProEnabled => 'Ubuntu Pro ist aktiviert';

  @override
  String get ubuntuProLoadingLabel => 'Das kann ein paar Sekunden dauern ...';

  @override
  String ubuntuProDisabled(String learnMoreLink) {
    return 'Sicherheit und Compliance auf Unternehmensniveau für Ihren Computer. Für den privaten Gebrauch immer kostenlos. $learnMoreLink';
  }

  @override
  String get ubuntuProLearnMore => 'Mehr über Ubuntu Pro erfahren';

  @override
  String get ubuntuProEnablePro => 'Ubuntu Pro aktivieren';

  @override
  String get ubuntuProEnableMagic => 'Mit Ubuntu One-Konto aktivieren';

  @override
  String get ubuntuProEnableMagicSubtitle =>
      'Sie können kostenlos ein Konto erstellen';

  @override
  String get ubuntuProMagicPrompt =>
      'Melden Sie sich mit Ihrem Ubuntu One-Konto an oder erstellen Sie eines kostenlos.';

  @override
  String get ubuntuProMagicContinueInBrowser => 'Im Browser fortfahren';

  @override
  String ubuntuProMagicDescription(String attachLink, String attachCode) {
    return 'Sie können sich auch unter $attachLink anmelden und den Code $attachCode eingeben';
  }

  @override
  String get ubuntuProMagicError =>
      'Ubuntu Pro kann nicht aktiviert werden, versuchen Sie es erneut';

  @override
  String get ubuntuProEnableToken => 'Mit einem Token aktivieren';

  @override
  String get ubuntuProEnableTokenError =>
      'Ubuntu Pro kann nicht aktiviert werden';

  @override
  String ubuntuProEnableTokenSubtitle(String proLink) {
    return 'Von Ihrem IT-Administrator oder von $proLink';
  }

  @override
  String ubuntuProTokenPrompt(String proLink) {
    return 'Beziehen Sie einen Ubuntu Pro-Token von Ihrem Administrator oder von $proLink';
  }

  @override
  String get ubuntuProTokenLabel => 'Token';

  @override
  String get ubuntuProDisablePro => 'Ubuntu Pro deaktivieren';

  @override
  String get ubuntuProDisable => 'Deaktivieren';

  @override
  String get ubuntuProDisablePrompt =>
      'Durch die Deaktivierung von Ubuntu Pro wird Ihr Abonnement von diesem Computer getrennt. Möchten Sie fortfahren?';

  @override
  String get ubuntuProDisableError =>
      'Ubuntu Pro konnte nicht deaktiviert werden, versuchen Sie es erneut';

  @override
  String get ubuntuProEnable => 'Aktivieren';

  @override
  String get ubuntuProCancel => 'Abbrechen';

  @override
  String get ubuntuProFeatureEnableError =>
      'Die Funktion konnte nicht aktiviert werden, versuchen Sie es erneut.';

  @override
  String get ubuntuProFeatureDisableError =>
      'Die Funktion konnte nicht deaktiviert werden, versuchen Sie es erneut.';

  @override
  String get ubuntuProCompliance => 'Compliance und Härtung';

  @override
  String get ubuntuProComplianceDisclaimer =>
      'Nur zur Erfüllung von FedRAMP- und HIPAA-Anforderungen sowie anderen Compliance- und Sicherheitsanforderungen empfohlen.';

  @override
  String get ubuntuProComplianceUSGTitle => 'Ubuntu Security Guide (USG)';

  @override
  String get ubuntuProComplianceUSGDescription =>
      'Automatisiert die Härtung und Auditierung mit CIS-Benchmark- und DISA-STIG-Profilen und ermöglicht gleichzeitig umgebungsspezifische Anpassungen.';

  @override
  String get ubuntuProComplianceFIPSTitle => 'FIPS 140-2';

  @override
  String get ubuntuProComplianceFIPSDescription =>
      'Eine Zertifizierung von Kryptografiemodulen durch die Regierungen der USA und Kanadas hinsichtlich der Einhaltung des Datenschutzstandards FIPS 140-2.';

  @override
  String get ubuntuProComplianceFIPSEnable => 'FIPS aktivieren';

  @override
  String get ubuntuProComplianceFIPSDisclaimer =>
      'Die Aktivierung von FIPS kann nicht rückgängig gemacht werden und Livepatch wird dauerhaft deaktiviert.';

  @override
  String get ubuntuProComplianceFIPSPrompt =>
      'Wählen Sie Ihre bevorzugte FIPS-Option aus';

  @override
  String get ubuntuProComplianceFIPSUpdates => 'FIPS mit Aktualisierungen';

  @override
  String get ubuntuProComplianceFIPSUpdatesDescription =>
      'Installiert FIPS 140-2-validierte Pakete und ermöglicht regelmäßige Sicherheitsaktualisierungen.';

  @override
  String get ubuntuProComplianceFIPSNoUpdates => 'FIPS ohne Aktualisierungen';

  @override
  String get ubuntuProComplianceFIPSNoUpdatesDescription =>
      'Installiert FIPS 140-2-validierte Pakete. Diese werden bis zur nächsten Rezertifizierung nicht aktualisiert.';

  @override
  String get ubuntuProComplianceDocumentation =>
      'Dokumentation zur Einhaltung von Sicherheitsvorschriften';

  @override
  String get ubuntuProESMTitle => 'Erweiterte Sicherheitswartung (ESM)';

  @override
  String get ubuntuProESMDescription =>
      'ESM stellt 10 Jahre lang Sicherheitspatches für das gesamte Ubuntu-Archiv bereit. Profitieren Sie von einem kontinuierlichen Schwachstellenmanagement für kritische, hohe und ausgewählte mittlere CVEs.';

  @override
  String get ubuntuProESMMainTitle => 'Hauptpakete (esm-infra)';

  @override
  String ubuntuProESMMainDescription(int year) {
    return 'Sicherheitsaktualisierungen für Ubuntu-Hauptpakete bis $year';
  }

  @override
  String get ubuntuProESMUniverseTitle => 'Universe-Pakete (esm-apps)';

  @override
  String ubuntuProESMUniverseDescription(int year) {
    return 'Zusätzliche Sicherheitsaktualisierungen für Ubuntu-Universe-Pakete bis $year';
  }

  @override
  String get ubuntuProLivepatchTitle => 'Kernel-Livepatch';

  @override
  String get ubuntuProLivepatchEnableTitle => 'Livepatch aktivieren';

  @override
  String get ubuntuProLivepatchEnableDescription =>
      'Kernel-Sicherheitsaktualisierungen während des laufenden Systems anwenden';

  @override
  String get ubuntuProLivepatchShowTitle =>
      'Livepatch-Status in der oberen Leiste anzeigen';
}
