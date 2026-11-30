// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Macedonian (`mk`).
class AppLocalizationsMk extends AppLocalizations {
  AppLocalizationsMk([String locale = 'mk']) : super(locale);

  @override
  String get appTitle => 'Центар за безбедност';

  @override
  String get snapdRuleCategorySessionAllowed => 'Дозволи до одјавување';

  @override
  String get snapdRuleCategorySessionDenied => 'Одбиј до одјавување';

  @override
  String get snapdRuleCategoryForeverAllowed => 'Секогаш дозволи';

  @override
  String get permissionRulePopupMenuSemanticLabel => 'Ажурирај дозволи';

  @override
  String get snapdRuleCategoryForeverDenied => 'Секогаш одбиј';

  @override
  String get snapdRuleCategoryTemporarilyAllowed => 'Привремено дозволи';

  @override
  String get snapdRuleCategoryTemporarilyDenied => 'Привремено одбиј';

  @override
  String get snapdRuleCategoryAskAlways => 'Секогаш прашувај';

  @override
  String get snapPermissionReadLabel => 'Читање';

  @override
  String get snapPermissionWriteLabel => 'Запишување';

  @override
  String get snapPermissionExecuteLabel => 'Извршување';

  @override
  String get snapPermissionAccessLabel => 'Пристап';

  @override
  String get snapPermissionsEnableTitle =>
      'Апликациите во песочник да бараат дозвола';

  @override
  String get snapPermissionsEnableWarning =>
      'Ова е експериментална функција за контрола на пристапот до ресурсите на вашиот систем.';

  @override
  String get snapPermissionsEnablingLabel =>
      'Се вклучува, ова може да трае неколку секунди...';

  @override
  String get snapPermissionsDisablingLabel =>
      'Се исклучува, ова може да трае неколку секунди...';

  @override
  String get snapPermissionsExperimentalLabel => 'Експериментално';

  @override
  String get snapPermissionsOtherDescription =>
      'Со другите дозволи можете да управувате во Поставки › Апликации.';

  @override
  String get snapPermissionsPageTitle => 'Дозволи за апликации';

  @override
  String get snapPermissionsErrorTitle => 'Нешто тргна наопаку';

  @override
  String snapRulesCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n правила',
      one: '$n правило',
      zero: 'нема правила',
    );
    return '$_temp0';
  }

  @override
  String snapRulesPageDescription(String interface, String snap) {
    return 'Управувајте со дозволите за $interface на $snap.';
  }

  @override
  String get snapRulesPageEmptyTileLabel => 'Сè уште нема правила';

  @override
  String get cameraRulesPageEmptyTileLabel =>
      'Сè уште ниедна апликација не побарала пристап';

  @override
  String get snapRulesRemoveAll => 'Отстрани ги сите правила';

  @override
  String get snapRulesResetAllPermissions => 'Ресетирај ги сите дозволи';

  @override
  String get homeInterfacePageTitle => 'Домашна папка';

  @override
  String get homeInterfacePageDescription =>
      'Управувајте со дозволите за пристап до датотеките во вашата Домашна папка.';

  @override
  String get cameraInterfacePageTitle => 'Камера';

  @override
  String get cameraInterfacePageDescription =>
      'Дозволете им на апликациите пристап до вашите камери.';

  @override
  String get microphoneInterfacePageTitle => 'Микрофон';

  @override
  String get microphoneInterfacePageDescription =>
      'Дозволете им на апликациите пристап до вашиот микрофон.';

  @override
  String get interfacePageTitle => 'Управување со дозволи';

  @override
  String get interfacePageLinkLearnMore => 'Дознај повеќе';

  @override
  String get interfacePageLinkReportIssues => 'Пријави проблеми';

  @override
  String interfaceSnapCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n апликации',
      one: '$n апликација',
      zero: 'нема апликации',
    );
    return '$_temp0';
  }

  @override
  String get diskEncryptionPageTitle => 'Шифрирање на дискот';

  @override
  String get diskEncryptionPageRecoveryKey => 'Клуч за обновување';

  @override
  String get diskEncryptionPageStoreYourKey =>
      'Клучот за обновување ви овозможува повторно да пристапите до податоците ако дискот не се отклучи при подигнувањето. Чувајте го на безбедно место.';

  @override
  String diskEncryptionPageStoreYourKeyWithLink(String learnMoreLink) {
    return 'Клучот за обновување ви овозможува повторно да пристапите до податоците ако дискот не се отклучи при подигнувањето. Чувајте го на безбедно место. $learnMoreLink';
  }

  @override
  String get diskEncryptionPageLearnMore =>
      'Дознај повеќе за хардверското шифрирање';

  @override
  String get diskEncryptionPageCheckKey => 'Провери го клучот за обновување...';

  @override
  String get diskEncryptionPageDialogHeaderCheckKey =>
      'Проверка на клучот за обновување';

  @override
  String get diskEncryptionPageCheck => 'Провери';

  @override
  String get diskEncryptionPageValidKey => 'Важечки клуч';

  @override
  String get diskEncryptionPageInvalidKey => 'Неважечки клуч';

  @override
  String get diskEncryptionPageEnterKey => 'Внесете го клучот за обновување';

  @override
  String get diskEncryptionPageKeyWorks => 'Клучот за обновување работи';

  @override
  String get diskEncryptionPageKeyWorksBody =>
      'Не заборавајте да го чувате на безбедно место.';

  @override
  String get diskEncryptionPageKeyDoesntWork =>
      'Клучот за обновување не работи';

  @override
  String get diskEncryptionPageKeyDoesntWorkBody =>
      'Проверете го клучот или заменете го со нов.';

  @override
  String get diskEncryptionPageError => 'Грешка';

  @override
  String get diskEncryptionPageReplaceButton =>
      'Замени го клучот за обновување...';

  @override
  String get diskEncryptionPageReplaceDialogHeader =>
      'Замена на клучот за обновување';

  @override
  String get diskEncryptionPageReplaceDialogBody =>
      'Зачувајте го новиот клуч за обновување на безбедно место. Откако ќе го замените, стариот клуч повеќе нема да може да се користи.';

  @override
  String get diskEncryptionPageReplaceDialogShowQR => 'Прикажи QR-код';

  @override
  String get diskEncryptionPageReplaceDialogSave => 'Зачувај во датотека';

  @override
  String get diskEncryptionPageReplaceDialogAcknowledge =>
      'Го зачував клучот за обновување на безбедно место';

  @override
  String get diskEncryptionPageReplaceDialogReplace => 'Замени';

  @override
  String get diskEncryptionPageReplaceDialogDiscard => 'Отфрли';

  @override
  String get diskEncryptionPageReplaceDialogSuccessHeader =>
      'Клучот за обновување е заменет';

  @override
  String get diskEncryptionPageReplaceDialogSuccessBody =>
      'Не заборавајте да го чувате на безбедно место.';

  @override
  String get diskEncryptionPageReplaceDialogErrorHeader =>
      'Замената на клучот за обновување не успеа';

  @override
  String get diskEncryptionPageReplaceDialogErrorBody =>
      'Нешто тргна наопаку при замената на клучот за обновување, стариот клуч останува важечки.';

  @override
  String get diskEncryptionPageReplaceDialogQRHeader =>
      'Ubuntu Desktop - Клуч за обновување на шифрирањето';

  @override
  String get diskEncryptionPageReplaceDialogQRBody =>
      'Скенирајте го QR-кодот за да го копирате клучот за обновување и зачувајте го на безбедно место, на пример во менаџер на лозинки. Можете и да го фотографирате за подоцна.';

  @override
  String get diskEncryptionPageClipboardNotification =>
      'Копирано во таблата со исечоци';

  @override
  String get diskEncryptionPageCopySemanticLabel => 'Копирај';

  @override
  String get diskEncryptionPageErrorFailedToRetrieveStatusHeader =>
      'Поставките за шифрирање не се достапни';

  @override
  String get diskEncryptionPageErrorFailedToRetrieveStatusBody =>
      'Не може да се добие состојбата на шифрирањето на овој компјутер.';

  @override
  String get diskEncryptionPageErrorUnsupportedStateBody =>
      'Конфигурацијата на TPM на вашиот компјутер не е во поддржана состојба.';

  @override
  String get diskEncryptionPageErrorUnsupportedSnapdHeader =>
      'Вашата верзија на snapd не е поддржана';

  @override
  String get diskEncryptionPageErrorUnsupportedSnapdBody =>
      'Проверете дали Центарот за безбедност и snapd се ажурирани.';

  @override
  String get diskEncryptionPageErrorUnconnectedSnapInterfaceHeader =>
      'Центарот за безбедност не може да се поврзе со интерфејсот на snapd';

  @override
  String get diskEncryptionPageErrorUnconnectedSnapInterfaceBody =>
      'За да го поправите ова, извршете ја оваа наредба во терминалот:';

  @override
  String get diskEncryptionPageAddPinButton => 'Додај PIN...';

  @override
  String get diskEncryptionPageAddPassphraseButton => 'Додај тајна фраза...';

  @override
  String get diskEncryptionPageAddPassphraseDialogHeading =>
      'Додавање тајна фраза';

  @override
  String get diskEncryptionPageAddPinDialogHeading => 'Додавање PIN';

  @override
  String get diskEncryptionPageAddPinDialogBodyMain =>
      'PIN-от ќе треба да го внесувате секогаш кога ќе се вклучи компјутерот. Овој PIN е различен од лозинката на вашиот кориснички профил.';

  @override
  String get diskEncryptionPageAddPinDialogBodyRecovery =>
      'Ако го заборавите PIN-от, пристапот до дискот можете да го вратите со клучот за обновување.';

  @override
  String get diskEncryptionPageAddPassphraseDialogBodyMain =>
      'Тајната фраза ќе треба да ја внесувате секогаш кога ќе се вклучи компјутерот. Оваа тајна фраза е различна од лозинката на вашиот кориснички профил.';

  @override
  String get diskEncryptionPageAddPassphraseDialogBodyRecovery =>
      'Ако ја заборавите тајната фраза, пристапот до дискот можете да го вратите со клучот за обновување.';

  @override
  String get diskEncryptionPageAdditionalSecurityHeader =>
      'Дополнителна безбедност';

  @override
  String get diskEncryptionPageAdditionalSecurityBody =>
      'За дополнителна безбедност можете да поставите тајна фраза или PIN. Ќе треба да го внесувате секогаш кога ќе се вклучи компјутерот.';

  @override
  String get diskEncryptionPageAdditionalSecurityLearnMore => 'Дознај повеќе';

  @override
  String get diskEncryptionPageAddPinDialogSaveButton => 'Додај';

  @override
  String get diskEncryptionPageRemovePinButton => 'Отстрани го PIN-от...';

  @override
  String get diskEncryptionPageRemovePassphraseButton =>
      'Отстрани ја тајната фраза...';

  @override
  String get diskEncryptionPageAddingPin =>
      'Се додава PIN, ова може да трае неколку секунди...';

  @override
  String get diskEncryptionPageAddingPassphrase =>
      'Се додава тајна фраза, ова може да трае неколку секунди...';

  @override
  String get diskEncryptionPageRemovingPin =>
      'Се отстранува PIN-от, ова може да трае неколку секунди...';

  @override
  String get diskEncryptionPageRemovingPassphrase =>
      'Се отстранува тајната фраза, ова може да трае неколку секунди...';

  @override
  String get diskEncryptionPageRepairHeader =>
      'Шифрирањето на дискот треба да се поправи';

  @override
  String get diskEncryptionPageRepairBody =>
      'Автоматската поправка не успеа при дешифрирањето. Поправете го дискот сега за компјутерот да се подигнува без клуч за обновување.';

  @override
  String get diskEncryptionPageRepairButton => 'Започни поправка...';

  @override
  String get diskEncryptionPageRepairing => 'Се поправа...';

  @override
  String get diskEncryptionPageRepairDialogHeader => 'Поправка на шифрирањето';

  @override
  String get diskEncryptionPageRepairDialogErrorHeader =>
      'Хардверското шифрирање не можеше да се поправи';

  @override
  String get diskEncryptionPageRepairDialogNotNeeded =>
      'Шифрирањето на дискот повеќе не треба да се поправа.';

  @override
  String get diskEncryptionPageRepairDialogPinOrPassphraseRemovedHeader =>
      'Сите PIN-ови и тајни фрази ќе бидат отстранети';

  @override
  String get diskEncryptionPageRepairDialogPinOrPassphraseRemovedBody =>
      'Можете повторно да ги додадете по поправката.';

  @override
  String get diskEncryptionPageRepairDialogCheckKeyBody =>
      'Чистењето на TPM ги брише сите клучеви за шифрирање. Пред да продолжите, проверете дали клучот за обновување работи, бидејќи можеби ќе ви треба за подигнување на компјутерот.';

  @override
  String get diskEncryptionPageRepairDialogKeyDoesntWorkBody =>
      'Проверете го клучот и обидете се повторно.';

  @override
  String get diskEncryptionPageRepairDialogKeyHeader =>
      'Нов клуч за обновување';

  @override
  String get diskEncryptionPageRepairDialogKeyBody =>
      'Поправката го заменува клучот за обновување. Зачувајте го новиот клуч за обновување на безбедно место. Откако поправката ќе заврши, стариот клуч повеќе нема да може да се користи.';

  @override
  String get diskEncryptionPageRepairDialogKeyWarningHeader =>
      'Старите клучеви за обновување ќе престанат да работат';

  @override
  String get diskEncryptionPageRepairDialogKeyWarningBody =>
      'Можеби е добро да му кажете на вашиот IT-администратор дека повторно го шифрирате дискот, во случај да чува клучеви за обновување.';

  @override
  String get diskEncryptionPageRepairDialogKeyNotUsed =>
      'Тековниот клуч за обновување сè уште работи. Новиот клуч не беше искористен, па можете да го отфрлите.';

  @override
  String get diskEncryptionPageRepairDialogRepair => 'Поправи';

  @override
  String get diskEncryptionPageRepairDialogNotNow => 'Не сега';

  @override
  String get diskEncryptionPageRepairDialogRestartBody =>
      'Рестартирајте го компјутерот за да се завршат претходните дејства. Потоа повторно започнете ја поправката.';

  @override
  String get diskEncryptionPageRepairDialogRestartNow => 'Рестартирај сега';

  @override
  String get diskEncryptionPageRepairDialogRestartFailed =>
      'Компјутерот не може да се рестартира. Рестартирајте го од системското мени.';

  @override
  String get diskEncryptionPageRepairDialogPowerOffBody =>
      'Исклучете го компјутерот за да се завршат претходните дејства. Потоа повторно започнете ја поправката.';

  @override
  String get diskEncryptionPageRepairDialogPowerOffNow => 'Исклучи сега';

  @override
  String get diskEncryptionPageRepairDialogPowerOffFailed =>
      'Компјутерот не може да се исклучи. Исклучете го од системското мени.';

  @override
  String get recoveryKeyExceptionFileSystemTitle =>
      'Датотеката со клучот за обновување не е зачувана';

  @override
  String get recoveryKeyExceptionDisallowedPathTitle =>
      'Датотеката со клучот за обновување не може да се зачува на привремена локација';

  @override
  String get recoveryKeyExceptionUnknownTitle => 'Непозната грешка';

  @override
  String get recoveryKeyExceptionFilePermissionTitle =>
      'Клучот за обновување не може да се зачува во датотека';

  @override
  String get recoveryKeyExceptionFilePermissionBody =>
      'Немате дозвола за запишување на таа локација.';

  @override
  String get recoveryKeyExceptionFileSystemBody =>
      'Немате дозвола за запишување во таа папка. Обидете се со друга локација или користете друг начин.';

  @override
  String get recoveryKeyExceptionDisallowedPathBody =>
      'Обидете се со друга локација, на пример преносен диск, или користете друг начин.';

  @override
  String get recoveryKeyFilePickerTitle =>
      'Зачувај ја датотеката со клучот за обновување';

  @override
  String get recoveryKeyFilePickerFilter => 'Текстуални датотеки';

  @override
  String get recoveryKeyTPMEnabled => 'Хардверското шифрирање е вклучено';

  @override
  String get recoveryKeyTPMNeedsRepair =>
      'Хардверското шифрирање е вклучено, но треба да се поправи';

  @override
  String get recoveryKeyTPMExplanationBody =>
      'Клучевите за шифрирање се чуваат во модулот Trusted Platform Module (TPM) на вашиот компјутер.';

  @override
  String get recoveryKeyTPMExplanationLearnMore =>
      'Дознај повеќе за хардверското шифрирање';

  @override
  String get recoveryKeyPassphraseEnabled =>
      'Тајната фраза за шифрирање е вклучена';

  @override
  String get recoveryKeyPassphraseHeader => 'Промена на тајната фраза';

  @override
  String get recoveryKeyPassphraseBody =>
      'Тајната фраза треба да ја внесувате секогаш кога ќе се вклучи компјутерот.';

  @override
  String get recoveryKeyPassphraseButton => 'Промени ја тајната фраза...';

  @override
  String get recoveryKeyPassphrase => 'Тајна фраза';

  @override
  String get recoveryKeyPassphraseCurrent => 'Тековна тајна фраза';

  @override
  String get recoveryKeyPassphraseNew => 'Нова тајна фраза';

  @override
  String get recoveryKeyPassphraseConfirm => 'Потврдете ја тајната фраза';

  @override
  String get recoveryKeyPassphraseCurrentError =>
      'Погрешна тајна фраза, обидете се повторно';

  @override
  String get recoveryKeyPassphraseNewError => 'Мора да има најмалку 4 знака';

  @override
  String get recoveryKeyPassphraseConfirmError =>
      'Тајните фрази не се совпаѓаат, обидете се повторно';

  @override
  String get recoveryKeyPassphraseDialogHeader => 'Промена на тајната фраза';

  @override
  String get recoveryKeyPinEnabled => 'PIN-от за шифрирање е вклучен';

  @override
  String get recoveryKeyPinHeader => 'PIN за шифрирање';

  @override
  String get recoveryKeyEncrpytionPassphraseHeader =>
      'Тајна фраза за шифрирање';

  @override
  String get recoveryKeyPinBody =>
      'PIN-от треба да го внесувате секогаш кога ќе се вклучи компјутерот.';

  @override
  String get recoveryKeyPinButton => 'Промени го PIN-от...';

  @override
  String get recoveryKeyPin => 'PIN';

  @override
  String get recoveryKeyPinCurrent => 'Тековен PIN';

  @override
  String get recoveryKeyPinNew => 'Нов PIN';

  @override
  String get recoveryKeyPinConfirm => 'Потврдете го PIN-от';

  @override
  String get recoveryKeyPinCurrentError => 'Погрешен PIN, обидете се повторно';

  @override
  String get recoveryKeyPinConfirmError =>
      'PIN-овите не се совпаѓаат, обидете се повторно';

  @override
  String get recoveryKeyPinDialogHeader => 'Промена на PIN-от';

  @override
  String get recoveryKeyPassphraseShow => 'Прикажи';

  @override
  String get recoveryKeyPassphraseHide => 'Скриј';

  @override
  String get recoveryKeyPassphraseChange => 'Промени';

  @override
  String get recoveryKeyPassphrasePinSuccessHeader => 'PIN-от е ажуриран';

  @override
  String get recoveryKeyPassphrasePinSuccessBody =>
      'Вашиот PIN е успешно ажуриран.';

  @override
  String get recoveryKeyPassphrasePassphraseSuccessHeader =>
      'Тајната фраза е ажурирана';

  @override
  String get recoveryKeyPassphrasePassphraseSuccessBody =>
      'Вашата тајна фраза е успешно ажурирана.';

  @override
  String get recoveryKeyPassphraseEntropyBelowMin =>
      'Слаба тајна фраза, направете ја подолга или посложена';

  @override
  String get recoveryKeyPassphraseEntropyBelowOptimal =>
      'Прифатлива тајна фраза, направете ја подолга или посложена за поголема безбедност';

  @override
  String get recoveryKeyPassphraseEntropyOptimal => 'Силна тајна фраза';

  @override
  String get recoveryKeyPinEntropyBelowMin =>
      'Слаб PIN, направете го подолг или помалку предвидлив';

  @override
  String get recoveryKeyPinEntropyBelowOptimal =>
      'Прифатлив PIN, направете го подолг или помалку предвидлив за поголема безбедност';

  @override
  String get recoveryKeyPinEntropyOptimal => 'PIN-от е доволно долг';

  @override
  String get recoveryKeySomethingWentWrongHeader => 'Нешто тргна наопаку';

  @override
  String get passphraseTypePassphraseTileTitle =>
      'Барај тајна фраза при подигнување';

  @override
  String get passphraseTypePinTileTitle => 'Барај PIN при подигнување';

  @override
  String get passphraseTypePageBodyAuthRequired =>
      'Хардверското шифрирање бара дополнителна безбедност на овој компјутер.';

  @override
  String get tpmActionPageTitleActionable =>
      'Има проблем со хардверското шифрирање';

  @override
  String get tpmActionDetailsLabel => 'Технички детали';

  @override
  String tpmActionSolutionLabel(int n, String text) {
    return 'Решение $n: $text';
  }

  @override
  String get tpmActionErrorSupportLabel =>
      'Пробајте ги решенијата подолу или контактирајте ја IT-поддршката.';

  @override
  String get tpmActionErrorSupportLabelSingle =>
      'Пробајте го решението подолу или контактирајте ја IT-поддршката.';

  @override
  String get tpmActionErrorKindInternal => 'Внатрешна грешка.';

  @override
  String get tpmActionErrorKindShutdownRequired => 'Потребно е исклучување.';

  @override
  String get tpmActionErrorKindRebootRequired => 'Потребно е рестартирање.';

  @override
  String get tpmActionErrorKindUnexpectedAction => 'Неочекувано дејство.';

  @override
  String get tpmActionErrorKindMissingArgument => 'Недостасува аргумент.';

  @override
  String get tpmActionErrorKindInvalidArgument => 'Неважечки аргумент.';

  @override
  String get tpmActionErrorKindActionFailed => 'Дејството не успеа.';

  @override
  String get tpmActionErrorKindRunningInVm =>
      'Тековната средина е виртуелна машина.';

  @override
  String get tpmActionErrorKindSystemNotEfi =>
      'Овој компјутер користи постар фирмвер (legacy BIOS) што не е компатибилен со овој начин на шифрирање.';

  @override
  String get tpmActionErrorKindEfiVariableAccess =>
      'Има проблем со фирмверот на овој компјутер.';

  @override
  String get tpmActionErrorKindNoSuitableTpm2Device =>
      'Овој компјутер го нема потребниот безбедносен хардвер (TPM 2.0) за овој начин на шифрирање.';

  @override
  String get tpmActionErrorKindTpmDeviceDisabled =>
      'TPM на овој компјутер е исклучен.';

  @override
  String get tpmActionErrorKindTpmHierarchiesOwned =>
      'TPM на овој компјутер веќе го користи друг систем или апликација.';

  @override
  String get tpmActionErrorKindTpmDeviceLockoutLockedOut =>
      'TPM на овој компјутер моментално е заклучен.';

  @override
  String get tpmActionErrorKindInsufficientTpmStorage =>
      'TPM на овој компјутер нема доволно слободен простор.';

  @override
  String get tpmActionErrorKindUnsupportedPlatform =>
      'Овој компјутер не е компатибилен со хардверско шифрирање.';

  @override
  String get tpmActionErrorKindInsufficientDmaProtection =>
      'На овој компјутер му недостасува потребна безбедносна функција (заштита од DMA).';

  @override
  String get tpmActionErrorKindNoKernelIommu =>
      'На овој компјутер му недостасува потребна безбедносна функција (IOMMU).';

  @override
  String get tpmActionErrorKindHostSecurity =>
      'Има проблем со безбедносната конфигурација на овој компјутер.';

  @override
  String get tpmActionErrorKindSysPrepApplicationsPresent =>
      'При подигнувањето работи софтвер што може да ја спречи безбедната врска со TPM на компјутерот.';

  @override
  String get tpmActionErrorKindAbsolutePresent =>
      'На овој компјутер е вклучен Absolute Persistence Module.';

  @override
  String get tpmActionErrorKindInvalidSecureBootMode =>
      'Secure Boot е исклучен на овој компјутер или не е поставен во режимот deployed.';

  @override
  String get tpmActionErrorKindWeakSecureBootAlgorithmDetected =>
      'Некои од сертификатите со кои се проверува софтверот на овој компјутер се застарени или користат слаба заштита.';

  @override
  String get tpmActionErrorKindPreOsSecureBootAuthByEnrolledDigests =>
      'Овој компјутер користи рачно составена листа на дозволени ставки за проверка на софтверот при подигнување.';

  @override
  String get tpmActionErrorKindAddonDriversPresent =>
      'Присутни се додатни драјвери.';

  @override
  String get tpmActionErrorKindNoHardwareRootOfTrust =>
      'На овој компјутер му недостасува потребна безбедносна функција (хардверски корен на доверба).';

  @override
  String get tpmActionErrorKindGenericTpm =>
      'Има проблем со TPM на овој компјутер.';

  @override
  String get tpmActionErrorKindGenericFirmware =>
      'Има проблем со фирмверот на овој компјутер.';

  @override
  String get tpmActionFixActionReboot => 'Рестартирај';

  @override
  String get tpmActionFixActionShutdown => 'Исклучи';

  @override
  String get tpmActionFixActionRebootToFwSettings =>
      'Рестартирај во поставките на фирмверот';

  @override
  String get tpmActionFixActionRebootToFwSettingsInstructions =>
      'Рестартирајте и притискајте го копчето за поставки неколку пати при подигнувањето (најчесто F2, F10 или Delete).';

  @override
  String get tpmActionFixActionRebootToFwSettingsAutomatic =>
      'Компјутерот ќе се рестартира и ќе ги отвори поставките на фирмверот.';

  @override
  String get tpmActionFixActionRebootToFwSettingsInsufficientDmaProtection =>
      'Рачно вклучете ја заштитата од DMA';

  @override
  String get tpmActionFixActionRebootToFwSettingsInsufficientTpmStorage =>
      'Рачно исчистете го TPM';

  @override
  String get tpmActionFixActionRebootToFwSettingsInvalidSecureBootMode =>
      'Рачно вклучете го Secure Boot';

  @override
  String get tpmActionFixActionRebootToFwSettingsNoKernelIommu =>
      'Рачно вклучете го IOMMU';

  @override
  String get tpmActionFixActionRebootToFwSettingsNoSuitablePcrBank =>
      'Рачно вклучете ги PCR-банките';

  @override
  String get tpmActionFixActionRebootToFwSettingsTpmDeviceDisabled =>
      'Рачно вклучете го TPM';

  @override
  String get tpmActionFixActionRebootToFwSettingsTpmDeviceLockoutLockedOut =>
      'Рачно исчистете го TPM';

  @override
  String get tpmActionFixActionRebootToFwSettingsTpmHierarchiesOwned =>
      'Рачно исчистете го TPM';

  @override
  String get tpmActionFixActionRebootToFwSettingsAbsolutePresent =>
      'Рачно исклучете го Absolute Persistence Module';

  @override
  String get tpmActionFixActionContactOem =>
      'Контактирајте го производителот на компјутерот';

  @override
  String get tpmActionFixActionContactOsVendor =>
      'Контактирајте го издавачот на оперативниот систем';

  @override
  String get tpmActionFixActionEnableTpmViaFirmware =>
      'Вклучи го TPM при рестартирање';

  @override
  String get tpmActionFixActionEnableAndClearTpmViaFirmware =>
      'Вклучи го и исчисти го TPM при рестартирање';

  @override
  String get tpmActionFixActionClearTpmViaFirmware =>
      'Исчисти го TPM при рестартирање';

  @override
  String get tpmActionFixActionClearTpm => 'Исчисти го TPM';

  @override
  String get tpmActionFixActionProceed => 'Игнорирај';

  @override
  String get tpmActionFixActionRebootDescription =>
      'Рестартирајте го компјутерот за да се завршат претходните дејства.';

  @override
  String get tpmActionFixActionRebootTpmDeviceFailureDescription =>
      'Рестартирањето на компјутерот може да го реши проблемот.';

  @override
  String get tpmActionFixActionShutdownDescription =>
      'Исклучете го компјутерот за да се завршат претходните дејства.';

  @override
  String get tpmActionFixActionRebootToFwSettingsDescription =>
      'Ова можете да го направите во поставките на фирмверот на компјутерот.';

  @override
  String get tpmActionFixActionRebootToFwSettingsWithDocsDescription =>
      'Ова можеби ќе можете да го направите во поставките на фирмверот на компјутерот. Упатства побарајте во документацијата на производителот на процесорот.';

  @override
  String get tpmActionFixActionRebootToFwSettingsInvalidSecureBootModeHint =>
      'Проверете дали режимот на Secure Boot е поставен на \"deployed\".';

  @override
  String get tpmActionFixActionRebootToFwSettingsNoKernelIommuHint =>
      'Оваа функција може да се нарекува \"Virtualization Technology\", \"VT-d\" или \"AMD-Vi\".';

  @override
  String get tpmActionFixActionProceedDescription =>
      'Ако го игнорирате проблемот, овој компјутер може да стане помалку безбеден.';

  @override
  String get tpmActionIgnoreAndContinueLabel => 'Игнорирај и продолжи';

  @override
  String get tpmActionFixActionClearTpmWarningTitle =>
      'Чистењето на TPM ги брише сите клучеви за шифрирање';

  @override
  String get tpmActionFixActionClearTpmWarningBody =>
      'Ќе го изгубите пристапот до сите податоци на шифрираните дискови за кои немате клучеви за обновување. Ќе престанат да работат и другите функции што зависат од TPM, како автентикацијата и сертификатите.';

  @override
  String get tpmActionFixActionClearTpmConfirmationLabel =>
      'Го разбирам ризикот';

  @override
  String get tpmActionFixActionCaveatConfirm =>
      'При рестартирањето можеби ќе треба да го потврдите ова дејство.';

  @override
  String get tpmActionFixActionCaveatRetry =>
      'Потоа ќе треба повторно да ја започнете поправката.';

  @override
  String get ubuntuProPageTitle => 'Ubuntu Pro';

  @override
  String get ubuntuProNotSupported =>
      'Ubuntu Pro не е достапен за оваа верзија на Ubuntu';

  @override
  String get ubuntuProNotSupportedDetails => 'Ubuntu Pro бара LTS-издание';

  @override
  String get ubuntuProNotSupportedSnapd =>
      'Ubuntu Pro не е поддржан од оваа верзија на snapd';

  @override
  String get ubuntuProNotSupportedSnapdDetails =>
      'Ажурирајте го snapd за да управувате со Ubuntu Pro';

  @override
  String get ubuntuProEnabled => 'Ubuntu Pro е вклучен';

  @override
  String get ubuntuProLoadingLabel => 'Ова може да трае неколку секунди...';

  @override
  String ubuntuProDisabled(String learnMoreLink) {
    return 'Безбедност и усогласеност на ниво на претпријатие за вашиот компјутер. Секогаш бесплатно за лична употреба. $learnMoreLink';
  }

  @override
  String get ubuntuProLearnMore => 'Дознај повеќе за Ubuntu Pro';

  @override
  String get ubuntuProEnablePro => 'Вклучи Ubuntu Pro';

  @override
  String get ubuntuProEnableMagic => 'Вклучи со сметка на Ubuntu One';

  @override
  String get ubuntuProEnableMagicSubtitle =>
      'Сметка можете да создадете бесплатно';

  @override
  String get ubuntuProMagicPrompt =>
      'Најавете се со вашата сметка на Ubuntu One или бесплатно создадете нова.';

  @override
  String get ubuntuProMagicContinueInBrowser => 'Продолжи во прелистувачот';

  @override
  String ubuntuProMagicDescription(String attachLink, String attachCode) {
    return 'Можете и да се најавите на $attachLink и да го внесете кодот $attachCode';
  }

  @override
  String get ubuntuProMagicError =>
      'Ubuntu Pro не може да се вклучи, обидете се повторно';

  @override
  String get ubuntuProEnableToken => 'Вклучи со токен';

  @override
  String get ubuntuProEnableTokenError => 'Ubuntu Pro не може да се вклучи';

  @override
  String ubuntuProEnableTokenSubtitle(String proLink) {
    return 'Од вашиот IT-администратор или од $proLink';
  }

  @override
  String ubuntuProTokenPrompt(String proLink) {
    return 'Земете токен за Ubuntu Pro од вашиот администратор или од $proLink';
  }

  @override
  String get ubuntuProTokenLabel => 'Токен';

  @override
  String get ubuntuProDisablePro => 'Исклучи Ubuntu Pro';

  @override
  String get ubuntuProDisable => 'Исклучи';

  @override
  String get ubuntuProDisablePrompt =>
      'Ако го исклучите Ubuntu Pro, претплатата повеќе нема да биде поврзана со овој компјутер. Дали сакате да продолжите?';

  @override
  String get ubuntuProDisableError =>
      'Ubuntu Pro не може да се исклучи, обидете се повторно';

  @override
  String get ubuntuProEnable => 'Вклучи';

  @override
  String get ubuntuProCancel => 'Откажи';

  @override
  String get ubuntuProFeatureEnableError =>
      'Функцијата не може да се вклучи, обидете се повторно.';

  @override
  String get ubuntuProFeatureDisableError =>
      'Функцијата не може да се исклучи, обидете се повторно.';

  @override
  String get ubuntuProCompliance => 'Усогласеност и зајакнување на безбедноста';

  @override
  String get ubuntuProComplianceDisclaimer =>
      'Се препорачува само за усогласување со FedRAMP, HIPAA и други барања за усогласеност и зајакнување на безбедноста.';

  @override
  String get ubuntuProComplianceUSGTitle => 'Ubuntu Security Guide (USG)';

  @override
  String get ubuntuProComplianceUSGDescription =>
      'Го автоматизира зајакнувањето на безбедноста и ревизијата со профилите CIS benchmark и DISA-STIG, а дозволува и прилагодувања според средината.';

  @override
  String get ubuntuProComplianceFIPSTitle => 'FIPS 140-2';

  @override
  String get ubuntuProComplianceFIPSDescription =>
      'Владина сертификација на САД и Канада за криптографски модули, која потврдува усогласеност со стандардот за заштита на податоци FIPS 140-2.';

  @override
  String get ubuntuProComplianceFIPSEnable => 'Вклучи FIPS';

  @override
  String get ubuntuProComplianceFIPSDisclaimer =>
      'Вклучувањето на FIPS не може да се поништи, а Livepatch ќе биде трајно исклучен.';

  @override
  String get ubuntuProComplianceFIPSPrompt =>
      'Изберете ја саканата опција за FIPS';

  @override
  String get ubuntuProComplianceFIPSUpdates => 'FIPS со ажурирања';

  @override
  String get ubuntuProComplianceFIPSUpdatesDescription =>
      'Инсталира пакети потврдени според FIPS 140-2 и овозможува редовни безбедносни ажурирања.';

  @override
  String get ubuntuProComplianceFIPSNoUpdates => 'FIPS без ажурирања';

  @override
  String get ubuntuProComplianceFIPSNoUpdatesDescription =>
      'Инсталира пакети потврдени според FIPS 140-2. Тие нема да се ажурираат до следната повторна сертификација.';

  @override
  String get ubuntuProComplianceDocumentation =>
      'Документација за безбедносна усогласеност';

  @override
  String get ubuntuProESMTitle => 'Проширено безбедносно одржување (ESM)';

  @override
  String get ubuntuProESMDescription =>
      'ESM обезбедува 10 години безбедносни закрпи за целата архива на Ubuntu. Добивате постојано управување со ранливостите за критичните, високите и избрани средни CVE.';

  @override
  String get ubuntuProESMMainTitle => 'Пакети од Main (esm-infra)';

  @override
  String ubuntuProESMMainDescription(int year) {
    return 'Безбедносни ажурирања за пакетите од Ubuntu Main до $year';
  }

  @override
  String get ubuntuProESMUniverseTitle => 'Пакети од Universe (esm-apps)';

  @override
  String ubuntuProESMUniverseDescription(int year) {
    return 'Дополнителни безбедносни ажурирања за пакетите од Ubuntu Universe до $year';
  }

  @override
  String get ubuntuProLivepatchTitle => 'Livepatch за кернелот';

  @override
  String get ubuntuProLivepatchEnableTitle => 'Вклучи Livepatch';

  @override
  String get ubuntuProLivepatchEnableDescription =>
      'Безбедносните ажурирања на кернелот се применуваат додека системот работи';

  @override
  String get ubuntuProLivepatchShowTitle =>
      'Прикажи ја состојбата на Livepatch во горната лента';
}
