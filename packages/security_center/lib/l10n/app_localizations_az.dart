// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Azerbaijani (`az`).
class AppLocalizationsAz extends AppLocalizations {
  AppLocalizationsAz([String locale = 'az']) : super(locale);

  @override
  String get appTitle => 'Təhlükəsizlik Mərkəzi';

  @override
  String get snapdRuleCategorySessionAllowed => 'Çıxışa qədər icazə ver';

  @override
  String get snapdRuleCategorySessionDenied => 'Çıxışa qədər icazə vermə';

  @override
  String get snapdRuleCategoryForeverAllowed => 'Həmişə icazə ver';

  @override
  String get permissionRulePopupMenuSemanticLabel => 'İcazələri yenilə';

  @override
  String get snapdRuleCategoryForeverDenied => 'Həmişə icazə vermə';

  @override
  String get snapdRuleCategoryTemporarilyAllowed => 'Müvəqqəti icazə ver';

  @override
  String get snapdRuleCategoryTemporarilyDenied => 'Müvəqqəti icazə vermə';

  @override
  String get snapdRuleCategoryAskAlways => 'Həmişə soruş';

  @override
  String get snapPermissionReadLabel => 'Oxuma';

  @override
  String get snapPermissionWriteLabel => 'Yazma';

  @override
  String get snapPermissionExecuteLabel => 'İcra et';

  @override
  String get snapPermissionAccessLabel => 'Giriş';

  @override
  String get snapPermissionsEnableTitle =>
      'İzolyasiya olunmuş tətbiqlərin icazə istəməsini tələb et';

  @override
  String get snapPermissionsEnableWarning =>
      'This is an experimental feature for controlling access to your system’s resources.';

  @override
  String get snapPermissionsEnablingLabel =>
      'Fəallaşdırılır. Bu bir neçə saniyə çəkə bilər...';

  @override
  String get snapPermissionsDisablingLabel =>
      'Söndürülür, bu bir neçə saniyə çəkə bilər...';

  @override
  String get snapPermissionsExperimentalLabel => 'Təcrübi';

  @override
  String get snapPermissionsOtherDescription =>
      'Digər icazələri Ayarlar › Tətbiqlər bölməsində idarə edə bilərsiniz.';

  @override
  String get snapPermissionsPageTitle => 'Tətbiq icazələri';

  @override
  String get snapPermissionsErrorTitle => 'Nəsə düz getmədi';

  @override
  String snapRulesCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n rules',
      one: '1 rule',
      zero: 'no rules',
    );
    return '$_temp0';
  }

  @override
  String snapRulesPageDescription(String interface, String snap) {
    return '$snap üçün $interface icazələrini idarə et.';
  }

  @override
  String get snapRulesPageEmptyTileLabel => 'Hələ qayda yoxdur';

  @override
  String get cameraRulesPageEmptyTileLabel =>
      'Hələ heç bir tətbiq giriş sorğulamayıb';

  @override
  String get snapRulesRemoveAll => 'Bütün qaydaları yığışdır';

  @override
  String get snapRulesResetAllPermissions => 'Bütün icazələri sıfırla';

  @override
  String get homeInterfacePageTitle => 'Ev qovluğu';

  @override
  String get homeInterfacePageDescription =>
      'Ev qovluğunuzdakı fayllara çatmaq üçün icazələrinizi idarə edin.';

  @override
  String get cameraInterfacePageTitle => 'Kamera';

  @override
  String get cameraInterfacePageDescription =>
      'Tətbiqlərə kameralarınıza girişə icazə verin.';

  @override
  String get microphoneInterfacePageTitle => 'Mikrofon';

  @override
  String get microphoneInterfacePageDescription =>
      'Tətbiqlərə mikrofonunuza girişə icazə verin.';

  @override
  String get interfacePageTitle => 'İcazələri idarə edin';

  @override
  String get interfacePageLinkLearnMore => 'Daha çox öyrən';

  @override
  String get interfacePageLinkReportIssues => 'Problemləri bildir';

  @override
  String interfaceSnapCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n apps',
      one: '1 app',
      zero: 'no apps',
    );
    return '$_temp0';
  }

  @override
  String get diskEncryptionPageTitle => 'Disk şifrələnməsi';

  @override
  String get diskEncryptionPageRecoveryKey => 'Bərpa açarı';

  @override
  String get diskEncryptionPageStoreYourKey =>
      'The recovery key lets you regain access to your data if the disk fails to unlock during startup. Save it somewhere safe.';

  @override
  String diskEncryptionPageStoreYourKeyWithLink(String learnMoreLink) {
    return 'The recovery key lets you regain access to your data if the disk fails to unlock during startup. Save it somewhere safe. $learnMoreLink';
  }

  @override
  String get diskEncryptionPageLearnMore =>
      'Learn more about hardware-backed encryption';

  @override
  String get diskEncryptionPageCheckKey => 'Bərpa açarını yoxla...';

  @override
  String get diskEncryptionPageDialogHeaderCheckKey => 'Bərpa açarını yoxla';

  @override
  String get diskEncryptionPageCheck => 'Yoxla';

  @override
  String get diskEncryptionPageValidKey => 'Etibarlı açar';

  @override
  String get diskEncryptionPageInvalidKey => 'Etibarsız açar';

  @override
  String get diskEncryptionPageEnterKey => 'Bərpa açarınızı daxil edin';

  @override
  String get diskEncryptionPageKeyWorks => 'Bərpa açarı işləyir';

  @override
  String get diskEncryptionPageKeyWorksBody =>
      'Onu təhlükəsiz yerdə saxlamağı unutmayın.';

  @override
  String get diskEncryptionPageKeyDoesntWork => 'Bərpa açarı işləmir';

  @override
  String get diskEncryptionPageKeyDoesntWorkBody =>
      'Açarı yoxlayın və ya onu yenisi ilə əvəz edin.';

  @override
  String get diskEncryptionPageError => 'Xəta';

  @override
  String get diskEncryptionPageReplaceButton => 'Bərpa açarını əvəz et...';

  @override
  String get diskEncryptionPageReplaceDialogHeader => 'Bərpa açarını əvəz et';

  @override
  String get diskEncryptionPageReplaceDialogBody =>
      'Save the new recovery key somewhere safe. Once you replace it, you will not be able to use the old key anymore.';

  @override
  String get diskEncryptionPageReplaceDialogShowQR => 'QR kodu göstər';

  @override
  String get diskEncryptionPageReplaceDialogSave => 'Fayla saxla';

  @override
  String get diskEncryptionPageReplaceDialogAcknowledge =>
      'Bərpa açarımı təhlükəsiz bir yerdə saxladım';

  @override
  String get diskEncryptionPageReplaceDialogReplace => 'Əvəz et';

  @override
  String get diskEncryptionPageReplaceDialogDiscard => 'Ləğv et';

  @override
  String get diskEncryptionPageReplaceDialogSuccessHeader =>
      'Bərpa açarı əvəz edildi';

  @override
  String get diskEncryptionPageReplaceDialogSuccessBody =>
      'Onu təhlükəsiz yerdə saxlamağı unutmayın.';

  @override
  String get diskEncryptionPageReplaceDialogErrorHeader =>
      'Bərpa açarının əvəz olunması uğursuz oldu';

  @override
  String get diskEncryptionPageReplaceDialogErrorBody =>
      'Something went wrong replacing your recovery key, your old key will remain vaild.';

  @override
  String get diskEncryptionPageReplaceDialogQRHeader =>
      'Ubuntu Masaüstü - Şifrələmə bərpa açarı';

  @override
  String get diskEncryptionPageReplaceDialogQRBody =>
      'Scan the QR code to copy the recovery key and save it somewhere safe, such as a password manager. You can also take a photo for later use.';

  @override
  String get diskEncryptionPageClipboardNotification =>
      'Mübadilə buferinə köçürüldü';

  @override
  String get diskEncryptionPageCopySemanticLabel => 'Köçür';

  @override
  String get diskEncryptionPageErrorFailedToRetrieveStatusHeader =>
      'Şifrələmə ayarları əlçatan deyil';

  @override
  String get diskEncryptionPageErrorFailedToRetrieveStatusBody =>
      'Failed to retrieve the encryption status of this computer.';

  @override
  String get diskEncryptionPageErrorUnsupportedStateBody =>
      'Your computer\'s TPM configuration is not in a supported state.';

  @override
  String get diskEncryptionPageErrorUnsupportedSnapdHeader =>
      'Sizin snapd versiyanız dəstəklənmir';

  @override
  String get diskEncryptionPageErrorUnsupportedSnapdBody =>
      'Check the Security Center and snapd are up to date.';

  @override
  String get diskEncryptionPageErrorUnconnectedSnapInterfaceHeader =>
      'Security Center cannot connect to the snapd interface';

  @override
  String get diskEncryptionPageErrorUnconnectedSnapInterfaceBody =>
      'Bunu düzəltmək üçün terminalda bu əmri icra edin:';

  @override
  String get diskEncryptionPageAddPinButton => 'PIN əlavə et...';

  @override
  String get diskEncryptionPageAddPassphraseButton => 'Keçid sözü əlavə et...';

  @override
  String get diskEncryptionPageAddPassphraseDialogHeading =>
      'Keçid sözü əlavə et';

  @override
  String get diskEncryptionPageAddPinDialogHeading => 'PIN əlavə et';

  @override
  String get diskEncryptionPageAddPinDialogBodyMain =>
      'You will need to enter your PIN every time your computer starts. This PIN is different from your user password.';

  @override
  String get diskEncryptionPageAddPinDialogBodyRecovery =>
      'If you forget your PIN, you can regain access to the disk by using the recovery key.';

  @override
  String get diskEncryptionPageAddPassphraseDialogBodyMain =>
      'You will need to enter your passphrase every time your computer starts. This passphrase is different from your user password.';

  @override
  String get diskEncryptionPageAddPassphraseDialogBodyRecovery =>
      'If you forget your passphrase, you can regain access to the disk by using the recovery key.';

  @override
  String get diskEncryptionPageAdditionalSecurityHeader =>
      'Əlavə təhlükəsizlik';

  @override
  String get diskEncryptionPageAdditionalSecurityBody =>
      'You can set a passphrase or a PIN for additional security. You will need to enter it every time the computer starts.';

  @override
  String get diskEncryptionPageAdditionalSecurityLearnMore => 'Daha çox öyrən';

  @override
  String get diskEncryptionPageAddPinDialogSaveButton => 'Əlavə et';

  @override
  String get diskEncryptionPageRemovePinButton => 'PIN-i yığışdır...';

  @override
  String get diskEncryptionPageRemovePassphraseButton =>
      'Keçid sözünü yığışdır...';

  @override
  String get diskEncryptionPageAddingPin =>
      'PIN əlavə edilir, bu bir neçə saniyə çəkə bilər...';

  @override
  String get diskEncryptionPageAddingPassphrase =>
      'Keçid sözü əlavə edilir, bu bir neçə saniyə çəkə bilər...';

  @override
  String get diskEncryptionPageRemovingPin =>
      'PIN yığışdırılır. Bu bir neçə saniyə çəkə bilər...';

  @override
  String get diskEncryptionPageRemovingPassphrase =>
      'Keçid sözü yığışdırılır. Bu bir neçə saniyə çəkə bilər...';

  @override
  String get diskEncryptionPageRepairHeader =>
      'Disk şifrələməsinin bərpaya ehtiyacı var';

  @override
  String get diskEncryptionPageRepairBody =>
      'Automatic repair failed during decryption. Repair the disk now to start the computer without a recovery key.';

  @override
  String get diskEncryptionPageRepairButton => 'Bərpanı başlat...';

  @override
  String get diskEncryptionPageRepairing => 'Bərpa edilir...';

  @override
  String get diskEncryptionPageRepairDialogHeader => 'Şifrələməni bərpa et';

  @override
  String get diskEncryptionPageRepairDialogErrorHeader =>
      'Hardware-backed encryption could not be repaired';

  @override
  String get diskEncryptionPageRepairDialogNotNeeded =>
      'Disk encryption no longer needs repair.';

  @override
  String get diskEncryptionPageRepairDialogPinOrPassphraseRemovedHeader =>
      'Any PIN and passphrase will be removed';

  @override
  String get diskEncryptionPageRepairDialogPinOrPassphraseRemovedBody =>
      'You can add them again after repair.';

  @override
  String get diskEncryptionPageRepairDialogCheckKeyBody =>
      'Clearing the TPM erases all encryption keys. Check that your recovery key works before continuing, since you may need it to start the computer.';

  @override
  String get diskEncryptionPageRepairDialogKeyDoesntWorkBody =>
      'Açarı yoxlayıb yenidən cəhd edin.';

  @override
  String get diskEncryptionPageRepairDialogKeyHeader => 'Yeni bərpa açarı';

  @override
  String get diskEncryptionPageRepairDialogKeyBody =>
      'Repairing replaces your recovery key. Save the new recovery key somewhere safe. Once repairing completes, you will not be able to use the old key anymore.';

  @override
  String get diskEncryptionPageRepairDialogKeyWarningHeader =>
      'Old recovery keys will stop working';

  @override
  String get diskEncryptionPageRepairDialogKeyWarningBody =>
      'You may want to let your IT administrator know you are re-encrypting the disk in case they are storing any recovery keys.';

  @override
  String get diskEncryptionPageRepairDialogKeyNotUsed =>
      'Your current recovery key still works. The new key was not used, so you can discard it.';

  @override
  String get diskEncryptionPageRepairDialogRepair => 'Təmir et';

  @override
  String get diskEncryptionPageRepairDialogNotNow => 'İndi yox';

  @override
  String get diskEncryptionPageRepairDialogRestartBody =>
      'Restart the computer to complete previous actions. Then start the repair again.';

  @override
  String get diskEncryptionPageRepairDialogRestartNow => 'İndi yenidən başlat';

  @override
  String get diskEncryptionPageRepairDialogRestartFailed =>
      'Could not restart the computer. Restart it from the system menu instead.';

  @override
  String get diskEncryptionPageRepairDialogPowerOffBody =>
      'Power off the computer to complete previous actions. Then start the repair again.';

  @override
  String get diskEncryptionPageRepairDialogPowerOffNow => 'İndi söndür';

  @override
  String get diskEncryptionPageRepairDialogPowerOffFailed =>
      'Could not power off the computer. Power it off from the system menu instead.';

  @override
  String get recoveryKeyExceptionFileSystemTitle =>
      'Recovery key file not saved';

  @override
  String get recoveryKeyExceptionDisallowedPathTitle =>
      'Recovery key file cannot be saved in a temporary location';

  @override
  String get recoveryKeyExceptionUnknownTitle => 'Naməlum xəta';

  @override
  String get recoveryKeyExceptionFilePermissionTitle =>
      'Failed to save your recovery key to file';

  @override
  String get recoveryKeyExceptionFilePermissionBody =>
      'You do not have permission to write to that file location.';

  @override
  String get recoveryKeyExceptionFileSystemBody =>
      'You do not have permission to write to that folder. Try a different location or use another method.';

  @override
  String get recoveryKeyExceptionDisallowedPathBody =>
      'Try a different location, such as a removable drive, or use another method.';

  @override
  String get recoveryKeyFilePickerTitle => 'Save recovery key file';

  @override
  String get recoveryKeyFilePickerFilter => 'Mətn faylları';

  @override
  String get recoveryKeyTPMEnabled => 'Hardware-backed encryption is enabled';

  @override
  String get recoveryKeyTPMNeedsRepair =>
      'Hardware-backed encryption is enabled but needs repair';

  @override
  String get recoveryKeyTPMExplanationBody =>
      'The encryption keys are stored in your computer\'s Trusted Platform Module (TPM).';

  @override
  String get recoveryKeyTPMExplanationLearnMore =>
      'Learn more about hardware-backed encryption';

  @override
  String get recoveryKeyPassphraseEnabled => 'Encryption passphrase is enabled';

  @override
  String get recoveryKeyPassphraseHeader => 'Keçid sözünü dəyiş';

  @override
  String get recoveryKeyPassphraseBody =>
      'You need to enter your passphrase every time your computer starts.';

  @override
  String get recoveryKeyPassphraseButton => 'Keçid sözünü dəyiş...';

  @override
  String get recoveryKeyPassphrase => 'Keçid sözü';

  @override
  String get recoveryKeyPassphraseCurrent => 'Hazırki keçid sözü';

  @override
  String get recoveryKeyPassphraseNew => 'Yeni keçid sözü';

  @override
  String get recoveryKeyPassphraseConfirm => 'Keçid sözünü təsdiqlə';

  @override
  String get recoveryKeyPassphraseCurrentError =>
      'Etibarsız keçid sözü. Yenidən cəhd edin';

  @override
  String get recoveryKeyPassphraseNewError =>
      'Ən az 4 simvoldan ibarət olmalıdır';

  @override
  String get recoveryKeyPassphraseConfirmError =>
      'Keçid sözləri uyğunlaşmır. Yenidən cəhd edin';

  @override
  String get recoveryKeyPassphraseDialogHeader => 'Keçid sözünü dəyiş';

  @override
  String get recoveryKeyPinEnabled => 'Şifrələmə PIN-i açıqdır';

  @override
  String get recoveryKeyPinHeader => 'Şifrələmə PIN-i';

  @override
  String get recoveryKeyEncrpytionPassphraseHeader => 'Şifrələmə keçid sözü';

  @override
  String get recoveryKeyPinBody =>
      'You need to enter your PIN every time your computer starts.';

  @override
  String get recoveryKeyPinButton => 'PIN-i dəyiş...';

  @override
  String get recoveryKeyPin => 'PIN';

  @override
  String get recoveryKeyPinCurrent => 'Hazırki PIN';

  @override
  String get recoveryKeyPinNew => 'Yeni PIN';

  @override
  String get recoveryKeyPinConfirm => 'PIN kodu təsdiqləyin';

  @override
  String get recoveryKeyPinCurrentError => 'Yanlış PIN. Yenidən cəhd edin';

  @override
  String get recoveryKeyPinConfirmError =>
      'PIN-lər uyğunlaşmır. Yenidən cəhd edin';

  @override
  String get recoveryKeyPinDialogHeader => 'PIN-i dəyiş';

  @override
  String get recoveryKeyPassphraseShow => 'Göstər';

  @override
  String get recoveryKeyPassphraseHide => 'Gizlə';

  @override
  String get recoveryKeyPassphraseChange => 'Dəyiş';

  @override
  String get recoveryKeyPassphrasePinSuccessHeader => 'PIN yeniləndi';

  @override
  String get recoveryKeyPassphrasePinSuccessBody =>
      'You PIN was successfully updated.';

  @override
  String get recoveryKeyPassphrasePassphraseSuccessHeader =>
      'Keçid sözü yeniləndi';

  @override
  String get recoveryKeyPassphrasePassphraseSuccessBody =>
      'Keçid sözünüz uğurla yeniləndi.';

  @override
  String get recoveryKeyPassphraseEntropyBelowMin =>
      'Weak passphrase, make it longer or more complex';

  @override
  String get recoveryKeyPassphraseEntropyBelowOptimal =>
      'Fair passphrase, make it longer or more complex for better security';

  @override
  String get recoveryKeyPassphraseEntropyOptimal => 'Güclü keçid sözü';

  @override
  String get recoveryKeyPinEntropyBelowMin =>
      'Weak PIN, make it longer or less predictable';

  @override
  String get recoveryKeyPinEntropyBelowOptimal =>
      'Fair PIN, make it longer or less predictable for better security';

  @override
  String get recoveryKeyPinEntropyOptimal => 'PIN kifayət qədər uzundur';

  @override
  String get recoveryKeySomethingWentWrongHeader => 'Nəsə düz getmədi';

  @override
  String get passphraseTypePassphraseTileTitle =>
      'Başlanğıcda keçid sözünü tələb et';

  @override
  String get passphraseTypePinTileTitle => 'Başlanğıcda PIN kod tələb et';

  @override
  String get passphraseTypePageBodyAuthRequired =>
      'Hardware-backed encryption requires additional security in this computer.';

  @override
  String get tpmActionPageTitleActionable =>
      'There is an issue with hardware-backed encryption';

  @override
  String get tpmActionDetailsLabel => 'Texniki təfərrüatlar';

  @override
  String tpmActionSolutionLabel(int n, String text) {
    return 'Solution $n: $text';
  }

  @override
  String get tpmActionErrorSupportLabel =>
      'Try the solutions below or contact IT support.';

  @override
  String get tpmActionErrorSupportLabelSingle =>
      'Try the solution below or contact IT support.';

  @override
  String get tpmActionErrorKindInternal => 'Daxili xəta.';

  @override
  String get tpmActionErrorKindShutdownRequired => 'Söndürülmə tələb olunur.';

  @override
  String get tpmActionErrorKindRebootRequired =>
      'Yenidən başladılma tələb olunur.';

  @override
  String get tpmActionErrorKindUnexpectedAction => 'Gözlənilməyən əməliyyat.';

  @override
  String get tpmActionErrorKindMissingArgument => 'Çatışmayan arqument.';

  @override
  String get tpmActionErrorKindInvalidArgument => 'Etibarsız arqument.';

  @override
  String get tpmActionErrorKindActionFailed => 'Əməliyyat uğursuz oldu.';

  @override
  String get tpmActionErrorKindRunningInVm => 'Hazırki mühit virtual maşındır.';

  @override
  String get tpmActionErrorKindSystemNotEfi =>
      'This computer is using older firmware (legacy BIOS) that is not compatible with this encryption method.';

  @override
  String get tpmActionErrorKindEfiVariableAccess =>
      'There is an issue with this computer\'s firmware.';

  @override
  String get tpmActionErrorKindNoSuitableTpm2Device =>
      'This computer does not have the required security hardware (TPM 2.0) for this encryption method.';

  @override
  String get tpmActionErrorKindTpmDeviceDisabled =>
      'This computer\'s TPM is disabled.';

  @override
  String get tpmActionErrorKindTpmHierarchiesOwned =>
      'This computer\'s TPM is already in use by another system or application.';

  @override
  String get tpmActionErrorKindTpmDeviceLockoutLockedOut =>
      'This computer\'s TPM is currently locked.';

  @override
  String get tpmActionErrorKindInsufficientTpmStorage =>
      'This computer\'s TPM does not have enough storage available.';

  @override
  String get tpmActionErrorKindUnsupportedPlatform =>
      'This computer is not compatible with hardware-backed encryption.';

  @override
  String get tpmActionErrorKindInsufficientDmaProtection =>
      'This computer is missing a required security feature (DMA protection).';

  @override
  String get tpmActionErrorKindNoKernelIommu =>
      'This computer is missing a required security feature (IOMMU).';

  @override
  String get tpmActionErrorKindHostSecurity =>
      'There is an issue with this computer\'s security configuration.';

  @override
  String get tpmActionErrorKindSysPrepApplicationsPresent =>
      'There is software running at startup that might prevent a secure connection with the computer\'s TPM.';

  @override
  String get tpmActionErrorKindAbsolutePresent =>
      'Absolute Persistence Module is enabled in this computer.';

  @override
  String get tpmActionErrorKindInvalidSecureBootMode =>
      'Secure boot is disabled in this computer or is not set in deployed mode.';

  @override
  String get tpmActionErrorKindWeakSecureBootAlgorithmDetected =>
      'Some of the certificates verifying software in this computer are outdated or use weak protection.';

  @override
  String get tpmActionErrorKindPreOsSecureBootAuthByEnrolledDigests =>
      'This computer is using a manual allowlist to verify software at startup.';

  @override
  String get tpmActionErrorKindAddonDriversPresent =>
      'Add-on drivers are present.';

  @override
  String get tpmActionErrorKindNoHardwareRootOfTrust =>
      'This computer is missing a required security feature (hardware root of trust).';

  @override
  String get tpmActionErrorKindGenericTpm =>
      'There is an issue with this computer\'s TPM.';

  @override
  String get tpmActionErrorKindGenericFirmware =>
      'There is an issue with this computer\'s firmware.';

  @override
  String get tpmActionFixActionReboot => 'Restart';

  @override
  String get tpmActionFixActionShutdown => 'Power off';

  @override
  String get tpmActionFixActionRebootToFwSettings =>
      'Restart to firmware settings';

  @override
  String get tpmActionFixActionRebootToFwSettingsInstructions =>
      'Restart and press the settings key repeatedly during startup (commonly F2, F10 or Delete).';

  @override
  String get tpmActionFixActionRebootToFwSettingsAutomatic =>
      'The computer will restart and open its firmware settings.';

  @override
  String get tpmActionFixActionRebootToFwSettingsInsufficientDmaProtection =>
      'Enable DMA protection manually';

  @override
  String get tpmActionFixActionRebootToFwSettingsInsufficientTpmStorage =>
      'Clear TPM manually';

  @override
  String get tpmActionFixActionRebootToFwSettingsInvalidSecureBootMode =>
      'Enable secure boot manually';

  @override
  String get tpmActionFixActionRebootToFwSettingsNoKernelIommu =>
      'Enable IOMMU manually';

  @override
  String get tpmActionFixActionRebootToFwSettingsNoSuitablePcrBank =>
      'Enable PCR banks manually';

  @override
  String get tpmActionFixActionRebootToFwSettingsTpmDeviceDisabled =>
      'Enable TPM manually';

  @override
  String get tpmActionFixActionRebootToFwSettingsTpmDeviceLockoutLockedOut =>
      'Clear TPM manually';

  @override
  String get tpmActionFixActionRebootToFwSettingsTpmHierarchiesOwned =>
      'Clear TPM manually';

  @override
  String get tpmActionFixActionRebootToFwSettingsAbsolutePresent =>
      'Disable Absolute Persistence Module manually';

  @override
  String get tpmActionFixActionContactOem => 'Contact OEM';

  @override
  String get tpmActionFixActionContactOsVendor => 'Contact OS vendor';

  @override
  String get tpmActionFixActionEnableTpmViaFirmware => 'Enable TPM on restart';

  @override
  String get tpmActionFixActionEnableAndClearTpmViaFirmware =>
      'Enable and clear TPM on restart';

  @override
  String get tpmActionFixActionClearTpmViaFirmware => 'Clear TPM on restart';

  @override
  String get tpmActionFixActionClearTpm => 'Clear TPM';

  @override
  String get tpmActionFixActionProceed => 'Ignore';

  @override
  String get tpmActionFixActionRebootDescription =>
      'Restart the computer to complete previous actions.';

  @override
  String get tpmActionFixActionRebootTpmDeviceFailureDescription =>
      'Restarting the computer may fix the issue.';

  @override
  String get tpmActionFixActionShutdownDescription =>
      'Power off the computer to complete previous actions.';

  @override
  String get tpmActionFixActionRebootToFwSettingsDescription =>
      'You can do this in your computer\'s firmware settings.';

  @override
  String get tpmActionFixActionRebootToFwSettingsWithDocsDescription =>
      'You might be able to do this in your computer\'s firmware settings. Check the documentation of the CPU vendor for guidance.';

  @override
  String get tpmActionFixActionRebootToFwSettingsInvalidSecureBootModeHint =>
      'Check secure boot mode is set to \"deployed\".';

  @override
  String get tpmActionFixActionRebootToFwSettingsNoKernelIommuHint =>
      'This feature might be referred to as \"Virtualization Technology\", \"VT-d\" or \"AMD-Vi\".';

  @override
  String get tpmActionFixActionProceedDescription =>
      'Ignoring the issue might make this computer less secure.';

  @override
  String get tpmActionIgnoreAndContinueLabel => 'Ignore and continue';

  @override
  String get tpmActionFixActionClearTpmWarningTitle =>
      'Clearing the TPM erases all encryption keys';

  @override
  String get tpmActionFixActionClearTpmWarningBody =>
      'You will lose access to all data in encrypted drives for which you do not have recovery keys. It will also break other features that depend on the TPM, such as authentication and certificates.';

  @override
  String get tpmActionFixActionClearTpmConfirmationLabel =>
      'I understand the risk';

  @override
  String get tpmActionFixActionCaveatConfirm =>
      'You might be asked to confirm this action on restart.';

  @override
  String get tpmActionFixActionCaveatRetry =>
      'Then you will need to start the repair again.';

  @override
  String get ubuntuProPageTitle => 'Ubuntu Pro';

  @override
  String get ubuntuProNotSupported =>
      'Ubuntu Pro bu Ubuntu versiyasında əlçatan deyil';

  @override
  String get ubuntuProNotSupportedDetails =>
      'Ubuntu Pro, LTS buraxılışı tələb edir';

  @override
  String get ubuntuProNotSupportedSnapd =>
      'Ubuntu Pro bu snapd versiyası tərəfindən dəstəklənmir';

  @override
  String get ubuntuProNotSupportedSnapdDetails =>
      'Ubuntu Pronu idarə etmək üçün snapd-ni yeniləyin';

  @override
  String get ubuntuProEnabled => 'Ubuntu Pro fəaldır';

  @override
  String get ubuntuProLoadingLabel => 'Bu bir neçə saniyə çəkə bilər...';

  @override
  String ubuntuProDisabled(String learnMoreLink) {
    return 'Enterprise-grade security and compliance for your computer. Always free for personal use. $learnMoreLink';
  }

  @override
  String get ubuntuProLearnMore => 'Ubuntu Pro haqqında öyrən';

  @override
  String get ubuntuProEnablePro => 'Ubuntu Pronu fəallaşdır';

  @override
  String get ubuntuProEnableMagic => 'Ubuntu One hesabı ilə fəallaşdır';

  @override
  String get ubuntuProEnableMagicSubtitle => 'Pulsuz hesab yarada biləcəksiniz';

  @override
  String get ubuntuProMagicPrompt =>
      'Ubuntu One hesabınızla giriş edin və ya yenisini pulsuz yaradın.';

  @override
  String get ubuntuProMagicContinueInBrowser => 'Səyyahda davam edin';

  @override
  String ubuntuProMagicDescription(String attachLink, String attachCode) {
    return 'You can also log in at $attachLink and enter the code $attachCode';
  }

  @override
  String get ubuntuProMagicError =>
      'Ubuntu Pro fəallaşdırıla bilmir. Yenidən cəhd edin';

  @override
  String get ubuntuProEnableToken => 'Token ilə fəallaşdır';

  @override
  String get ubuntuProEnableTokenError => 'Ubuntu Pro fəallaşdırıla bilmir';

  @override
  String ubuntuProEnableTokenSubtitle(String proLink) {
    return 'From your IT admin or from $proLink';
  }

  @override
  String ubuntuProTokenPrompt(String proLink) {
    return 'Get an Ubuntu Pro token from your administrator or from $proLink';
  }

  @override
  String get ubuntuProTokenLabel => 'Token';

  @override
  String get ubuntuProDisablePro => 'Ubuntu Pronu söndür';

  @override
  String get ubuntuProDisable => 'Söndür';

  @override
  String get ubuntuProDisablePrompt =>
      'Disabling Ubuntu Pro will detach your subscription from this computer. Do you want to proceed?';

  @override
  String get ubuntuProDisableError =>
      'Ubuntu Pro söndürülə bilmədi. Yenidən cəhd edin';

  @override
  String get ubuntuProEnable => 'Fəallaşdır';

  @override
  String get ubuntuProCancel => 'İmtina';

  @override
  String get ubuntuProFeatureEnableError =>
      'Özəllik fəallaşdırıla bilmədi. Yenidən cəhd edin.';

  @override
  String get ubuntuProFeatureDisableError =>
      'Özəllik söndürülə bilmədi. Yenidən cəhd edin.';

  @override
  String get ubuntuProCompliance => 'Compliance and hardening';

  @override
  String get ubuntuProComplianceDisclaimer =>
      'Only recommended to assist with FedRAMP, HIPAA and other compliance and hardening requirements.';

  @override
  String get ubuntuProComplianceUSGTitle =>
      'Ubuntu Təhlükəsizlik Bələdçisi (USG)';

  @override
  String get ubuntuProComplianceUSGDescription =>
      'Automates hardening and auditing with CIS benchmark and DISA-STIG profiles while allowing for environment-specific customizations.';

  @override
  String get ubuntuProComplianceFIPSTitle => 'FIPS 140-2';

  @override
  String get ubuntuProComplianceFIPSDescription =>
      'A US and Canada government cryptographic module certification of compliance with the FIPS 140-2 data protection standard.';

  @override
  String get ubuntuProComplianceFIPSEnable => 'FIPS-i fəallaşdır';

  @override
  String get ubuntuProComplianceFIPSDisclaimer =>
      'Enabling FIPS cannot be reversed and Livepatch will be permanently disabled.';

  @override
  String get ubuntuProComplianceFIPSPrompt =>
      'Tərcih etdiyiniz FIPS seçiminizi seçin';

  @override
  String get ubuntuProComplianceFIPSUpdates => 'FIPS with updates';

  @override
  String get ubuntuProComplianceFIPSUpdatesDescription =>
      'Installs FIPS 140-2 validated packages and allows for regular security updates.';

  @override
  String get ubuntuProComplianceFIPSNoUpdates => 'FIPS without updates';

  @override
  String get ubuntuProComplianceFIPSNoUpdatesDescription =>
      'Installs FIPS 140-2 validated packages. These will not be updated until the next recertification.';

  @override
  String get ubuntuProComplianceDocumentation =>
      'Security compliance documentation';

  @override
  String get ubuntuProESMTitle =>
      'Genişləndirilmiş Təhlükəsizlik Xidməti (ESM)';

  @override
  String get ubuntuProESMDescription =>
      'ESM bütün Ubuntu Arxivi üçün 10 illik təhlükəsizlik yamaqları təmin edir. Kritik, yüksək və seçilmiş orta CVE-lər üçün davamlı həssaslıq idarəetməsi əldə edin.';

  @override
  String get ubuntuProESMMainTitle => 'Əsas paketlər (esm-infra)';

  @override
  String ubuntuProESMMainDescription(int year) {
    return 'Security updates for Ubuntu Main packages until $year';
  }

  @override
  String get ubuntuProESMUniverseTitle => 'Univers paketləri (esm-apps)';

  @override
  String ubuntuProESMUniverseDescription(int year) {
    return 'Additional security updates for Ubuntu Universe packages until $year';
  }

  @override
  String get ubuntuProLivepatchTitle => 'Kernel Livepatch';

  @override
  String get ubuntuProLivepatchEnableTitle => 'Enable Livepatch';

  @override
  String get ubuntuProLivepatchEnableDescription =>
      'Apply kernel security updates while the system runs';

  @override
  String get ubuntuProLivepatchShowTitle =>
      'Show Livepatch status in the top bar';
}
