import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_am.dart';
import 'app_localizations_ar.dart';
import 'app_localizations_az.dart';
import 'app_localizations_be.dart';
import 'app_localizations_bg.dart';
import 'app_localizations_bn.dart';
import 'app_localizations_bo.dart';
import 'app_localizations_bs.dart';
import 'app_localizations_ca.dart';
import 'app_localizations_cs.dart';
import 'app_localizations_cy.dart';
import 'app_localizations_da.dart';
import 'app_localizations_de.dart';
import 'app_localizations_dz.dart';
import 'app_localizations_el.dart';
import 'app_localizations_en.dart';
import 'app_localizations_eo.dart';
import 'app_localizations_es.dart';
import 'app_localizations_et.dart';
import 'app_localizations_eu.dart';
import 'app_localizations_fa.dart';
import 'app_localizations_fi.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_ga.dart';
import 'app_localizations_gl.dart';
import 'app_localizations_gu.dart';
import 'app_localizations_he.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_hr.dart';
import 'app_localizations_hu.dart';
import 'app_localizations_id.dart';
import 'app_localizations_is.dart';
import 'app_localizations_it.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_ka.dart';
import 'app_localizations_kk.dart';
import 'app_localizations_km.dart';
import 'app_localizations_kn.dart';
import 'app_localizations_ko.dart';
import 'app_localizations_ku.dart';
import 'app_localizations_lo.dart';
import 'app_localizations_lt.dart';
import 'app_localizations_lv.dart';
import 'app_localizations_mk.dart';
import 'app_localizations_ml.dart';
import 'app_localizations_mr.dart';
import 'app_localizations_my.dart';
import 'app_localizations_nb.dart';
import 'app_localizations_ne.dart';
import 'app_localizations_nl.dart';
import 'app_localizations_nn.dart';
import 'app_localizations_oc.dart';
import 'app_localizations_pa.dart';
import 'app_localizations_pl.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ro.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_se.dart';
import 'app_localizations_si.dart';
import 'app_localizations_sk.dart';
import 'app_localizations_sl.dart';
import 'app_localizations_sq.dart';
import 'app_localizations_sr.dart';
import 'app_localizations_sv.dart';
import 'app_localizations_ta.dart';
import 'app_localizations_te.dart';
import 'app_localizations_tg.dart';
import 'app_localizations_th.dart';
import 'app_localizations_tl.dart';
import 'app_localizations_tr.dart';
import 'app_localizations_ug.dart';
import 'app_localizations_uk.dart';
import 'app_localizations_vi.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('am'),
    Locale('ar'),
    Locale('az'),
    Locale('be'),
    Locale('bg'),
    Locale('bn'),
    Locale('bo'),
    Locale('bs'),
    Locale('ca'),
    Locale('cs'),
    Locale('cy'),
    Locale('da'),
    Locale('de'),
    Locale('dz'),
    Locale('el'),
    Locale('en'),
    Locale('en', 'GB'),
    Locale('eo'),
    Locale('es'),
    Locale('et'),
    Locale('eu'),
    Locale('fa'),
    Locale('fi'),
    Locale('fr'),
    Locale('ga'),
    Locale('gl'),
    Locale('gu'),
    Locale('he'),
    Locale('hi'),
    Locale('hr'),
    Locale('hu'),
    Locale('id'),
    Locale('is'),
    Locale('it'),
    Locale('ja'),
    Locale('ka'),
    Locale('kk'),
    Locale('km'),
    Locale('kn'),
    Locale('ko'),
    Locale('ku'),
    Locale('lo'),
    Locale('lt'),
    Locale('lv'),
    Locale('mk'),
    Locale('ml'),
    Locale('mr'),
    Locale('my'),
    Locale('nb'),
    Locale('ne'),
    Locale('nl'),
    Locale('nn'),
    Locale('oc'),
    Locale('pa'),
    Locale('pl'),
    Locale('pt'),
    Locale('pt', 'BR'),
    Locale('ro'),
    Locale('ru'),
    Locale('se'),
    Locale('si'),
    Locale('sk'),
    Locale('sl'),
    Locale('sq'),
    Locale('sr'),
    Locale('sv'),
    Locale('ta'),
    Locale('te'),
    Locale('tg'),
    Locale('th'),
    Locale('tl'),
    Locale('tr'),
    Locale('ug'),
    Locale('uk'),
    Locale('vi'),
    Locale('zh'),
    Locale('zh', 'TW')
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Security Center'**
  String get appTitle;

  /// No description provided for @snapdRuleCategorySessionAllowed.
  ///
  /// In en, this message translates to:
  /// **'Allow until logout'**
  String get snapdRuleCategorySessionAllowed;

  /// No description provided for @snapdRuleCategorySessionDenied.
  ///
  /// In en, this message translates to:
  /// **'Deny until logout'**
  String get snapdRuleCategorySessionDenied;

  /// No description provided for @snapdRuleCategoryForeverAllowed.
  ///
  /// In en, this message translates to:
  /// **'Allow always'**
  String get snapdRuleCategoryForeverAllowed;

  /// No description provided for @permissionRulePopupMenuSemanticLabel.
  ///
  /// In en, this message translates to:
  /// **'Update Permissions'**
  String get permissionRulePopupMenuSemanticLabel;

  /// No description provided for @snapdRuleCategoryForeverDenied.
  ///
  /// In en, this message translates to:
  /// **'Deny always'**
  String get snapdRuleCategoryForeverDenied;

  /// No description provided for @snapdRuleCategoryTemporarilyAllowed.
  ///
  /// In en, this message translates to:
  /// **'Allow temporarily'**
  String get snapdRuleCategoryTemporarilyAllowed;

  /// No description provided for @snapdRuleCategoryTemporarilyDenied.
  ///
  /// In en, this message translates to:
  /// **'Deny temporarily'**
  String get snapdRuleCategoryTemporarilyDenied;

  /// No description provided for @snapdRuleCategoryAskAlways.
  ///
  /// In en, this message translates to:
  /// **'Ask always'**
  String get snapdRuleCategoryAskAlways;

  /// No description provided for @snapPermissionReadLabel.
  ///
  /// In en, this message translates to:
  /// **'Read'**
  String get snapPermissionReadLabel;

  /// No description provided for @snapPermissionWriteLabel.
  ///
  /// In en, this message translates to:
  /// **'Write'**
  String get snapPermissionWriteLabel;

  /// No description provided for @snapPermissionExecuteLabel.
  ///
  /// In en, this message translates to:
  /// **'Execute'**
  String get snapPermissionExecuteLabel;

  /// No description provided for @snapPermissionAccessLabel.
  ///
  /// In en, this message translates to:
  /// **'Access'**
  String get snapPermissionAccessLabel;

  /// No description provided for @snapPermissionsEnableTitle.
  ///
  /// In en, this message translates to:
  /// **'Require sandboxed apps to ask for permissions'**
  String get snapPermissionsEnableTitle;

  /// No description provided for @snapPermissionsEnableWarning.
  ///
  /// In en, this message translates to:
  /// **'This is an experimental feature for controlling access to your system’s resources.'**
  String get snapPermissionsEnableWarning;

  /// No description provided for @snapPermissionsEnablingLabel.
  ///
  /// In en, this message translates to:
  /// **'Enabling, this may take a few seconds...'**
  String get snapPermissionsEnablingLabel;

  /// No description provided for @snapPermissionsDisablingLabel.
  ///
  /// In en, this message translates to:
  /// **'Disabling, this may take a few seconds...'**
  String get snapPermissionsDisablingLabel;

  /// No description provided for @snapPermissionsExperimentalLabel.
  ///
  /// In en, this message translates to:
  /// **'Experimental'**
  String get snapPermissionsExperimentalLabel;

  /// No description provided for @snapPermissionsOtherDescription.
  ///
  /// In en, this message translates to:
  /// **'You can manage other permissions in Settings › Apps.'**
  String get snapPermissionsOtherDescription;

  /// No description provided for @snapPermissionsPageTitle.
  ///
  /// In en, this message translates to:
  /// **'App permissions'**
  String get snapPermissionsPageTitle;

  /// No description provided for @snapPermissionsErrorTitle.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong'**
  String get snapPermissionsErrorTitle;

  /// No description provided for @snapRulesCount.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =0{no rules} =1{1 rule} other{{n} rules}}'**
  String snapRulesCount(int n);

  /// No description provided for @snapRulesPageDescription.
  ///
  /// In en, this message translates to:
  /// **'Manage {interface} permissions for {snap}.'**
  String snapRulesPageDescription(String interface, String snap);

  /// No description provided for @snapRulesPageEmptyTileLabel.
  ///
  /// In en, this message translates to:
  /// **'No rules yet'**
  String get snapRulesPageEmptyTileLabel;

  /// No description provided for @cameraRulesPageEmptyTileLabel.
  ///
  /// In en, this message translates to:
  /// **'No apps requested access yet'**
  String get cameraRulesPageEmptyTileLabel;

  /// No description provided for @snapRulesRemoveAll.
  ///
  /// In en, this message translates to:
  /// **'Remove all rules'**
  String get snapRulesRemoveAll;

  /// No description provided for @snapRulesResetAllPermissions.
  ///
  /// In en, this message translates to:
  /// **'Reset all permissions'**
  String get snapRulesResetAllPermissions;

  /// No description provided for @homeInterfacePageTitle.
  ///
  /// In en, this message translates to:
  /// **'Home folder'**
  String get homeInterfacePageTitle;

  /// No description provided for @homeInterfacePageDescription.
  ///
  /// In en, this message translates to:
  /// **'Manage permissions to access files in your Home folder.'**
  String get homeInterfacePageDescription;

  /// No description provided for @cameraInterfacePageTitle.
  ///
  /// In en, this message translates to:
  /// **'Camera'**
  String get cameraInterfacePageTitle;

  /// No description provided for @cameraInterfacePageDescription.
  ///
  /// In en, this message translates to:
  /// **'Allow apps to access your cameras.'**
  String get cameraInterfacePageDescription;

  /// No description provided for @microphoneInterfacePageTitle.
  ///
  /// In en, this message translates to:
  /// **'Microphone'**
  String get microphoneInterfacePageTitle;

  /// No description provided for @microphoneInterfacePageDescription.
  ///
  /// In en, this message translates to:
  /// **'Allow apps to access your microphone.'**
  String get microphoneInterfacePageDescription;

  /// No description provided for @interfacePageTitle.
  ///
  /// In en, this message translates to:
  /// **'Manage permissions'**
  String get interfacePageTitle;

  /// No description provided for @interfacePageLinkLearnMore.
  ///
  /// In en, this message translates to:
  /// **'Learn more'**
  String get interfacePageLinkLearnMore;

  /// No description provided for @interfacePageLinkReportIssues.
  ///
  /// In en, this message translates to:
  /// **'Report issues'**
  String get interfacePageLinkReportIssues;

  /// No description provided for @interfaceSnapCount.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =0{no apps} =1{1 app} other {{n} apps}}'**
  String interfaceSnapCount(int n);

  /// No description provided for @diskEncryptionPageTitle.
  ///
  /// In en, this message translates to:
  /// **'Disk encryption'**
  String get diskEncryptionPageTitle;

  /// No description provided for @diskEncryptionPageRecoveryKey.
  ///
  /// In en, this message translates to:
  /// **'Recovery key'**
  String get diskEncryptionPageRecoveryKey;

  /// No description provided for @diskEncryptionPageStoreYourKey.
  ///
  /// In en, this message translates to:
  /// **'The recovery key lets you regain access to your data if the disk fails to unlock during startup. Save it somewhere safe.'**
  String get diskEncryptionPageStoreYourKey;

  /// No description provided for @diskEncryptionPageStoreYourKeyWithLink.
  ///
  /// In en, this message translates to:
  /// **'The recovery key lets you regain access to your data if the disk fails to unlock during startup. Save it somewhere safe. {learnMoreLink}'**
  String diskEncryptionPageStoreYourKeyWithLink(String learnMoreLink);

  /// No description provided for @diskEncryptionPageLearnMore.
  ///
  /// In en, this message translates to:
  /// **'Learn more about hardware-backed encryption'**
  String get diskEncryptionPageLearnMore;

  /// No description provided for @diskEncryptionPageCheckKey.
  ///
  /// In en, this message translates to:
  /// **'Check recovery key...'**
  String get diskEncryptionPageCheckKey;

  /// No description provided for @diskEncryptionPageDialogHeaderCheckKey.
  ///
  /// In en, this message translates to:
  /// **'Check recovery key'**
  String get diskEncryptionPageDialogHeaderCheckKey;

  /// No description provided for @diskEncryptionPageCheck.
  ///
  /// In en, this message translates to:
  /// **'Check'**
  String get diskEncryptionPageCheck;

  /// No description provided for @diskEncryptionPageValidKey.
  ///
  /// In en, this message translates to:
  /// **'Valid key'**
  String get diskEncryptionPageValidKey;

  /// No description provided for @diskEncryptionPageInvalidKey.
  ///
  /// In en, this message translates to:
  /// **'Invalid key'**
  String get diskEncryptionPageInvalidKey;

  /// No description provided for @diskEncryptionPageEnterKey.
  ///
  /// In en, this message translates to:
  /// **'Enter your recovery key'**
  String get diskEncryptionPageEnterKey;

  /// No description provided for @diskEncryptionPageKeyWorks.
  ///
  /// In en, this message translates to:
  /// **'Recovery key works'**
  String get diskEncryptionPageKeyWorks;

  /// No description provided for @diskEncryptionPageKeyWorksBody.
  ///
  /// In en, this message translates to:
  /// **'Remember to keep it somewhere safe.'**
  String get diskEncryptionPageKeyWorksBody;

  /// No description provided for @diskEncryptionPageKeyDoesntWork.
  ///
  /// In en, this message translates to:
  /// **'Recovery key does not work'**
  String get diskEncryptionPageKeyDoesntWork;

  /// No description provided for @diskEncryptionPageKeyDoesntWorkBody.
  ///
  /// In en, this message translates to:
  /// **'Check the key or replace it with a new one.'**
  String get diskEncryptionPageKeyDoesntWorkBody;

  /// No description provided for @diskEncryptionPageError.
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get diskEncryptionPageError;

  /// No description provided for @diskEncryptionPageReplaceButton.
  ///
  /// In en, this message translates to:
  /// **'Replace recovery key...'**
  String get diskEncryptionPageReplaceButton;

  /// No description provided for @diskEncryptionPageReplaceDialogHeader.
  ///
  /// In en, this message translates to:
  /// **'Replace recovery key'**
  String get diskEncryptionPageReplaceDialogHeader;

  /// No description provided for @diskEncryptionPageReplaceDialogBody.
  ///
  /// In en, this message translates to:
  /// **'Save the new recovery key somewhere safe. Once you replace it, you will not be able to use the old key anymore.'**
  String get diskEncryptionPageReplaceDialogBody;

  /// No description provided for @diskEncryptionPageReplaceDialogShowQR.
  ///
  /// In en, this message translates to:
  /// **'Show QR code'**
  String get diskEncryptionPageReplaceDialogShowQR;

  /// No description provided for @diskEncryptionPageReplaceDialogSave.
  ///
  /// In en, this message translates to:
  /// **'Save to file'**
  String get diskEncryptionPageReplaceDialogSave;

  /// No description provided for @diskEncryptionPageReplaceDialogAcknowledge.
  ///
  /// In en, this message translates to:
  /// **'I saved my recovery key somewhere safe'**
  String get diskEncryptionPageReplaceDialogAcknowledge;

  /// No description provided for @diskEncryptionPageReplaceDialogReplace.
  ///
  /// In en, this message translates to:
  /// **'Replace'**
  String get diskEncryptionPageReplaceDialogReplace;

  /// No description provided for @diskEncryptionPageReplaceDialogDiscard.
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get diskEncryptionPageReplaceDialogDiscard;

  /// No description provided for @diskEncryptionPageReplaceDialogSuccessHeader.
  ///
  /// In en, this message translates to:
  /// **'Recovery key replaced'**
  String get diskEncryptionPageReplaceDialogSuccessHeader;

  /// No description provided for @diskEncryptionPageReplaceDialogSuccessBody.
  ///
  /// In en, this message translates to:
  /// **'Remember to keep it somewhere safe.'**
  String get diskEncryptionPageReplaceDialogSuccessBody;

  /// No description provided for @diskEncryptionPageReplaceDialogErrorHeader.
  ///
  /// In en, this message translates to:
  /// **'Recovery key replacement failed'**
  String get diskEncryptionPageReplaceDialogErrorHeader;

  /// No description provided for @diskEncryptionPageReplaceDialogErrorBody.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong replacing your recovery key, your old key will remain vaild.'**
  String get diskEncryptionPageReplaceDialogErrorBody;

  /// No description provided for @diskEncryptionPageReplaceDialogQRHeader.
  ///
  /// In en, this message translates to:
  /// **'Ubuntu Desktop - Encryption recovery key'**
  String get diskEncryptionPageReplaceDialogQRHeader;

  /// No description provided for @diskEncryptionPageReplaceDialogQRBody.
  ///
  /// In en, this message translates to:
  /// **'Scan the QR code to copy the recovery key and save it somewhere safe, such as a password manager. You can also take a photo for later use.'**
  String get diskEncryptionPageReplaceDialogQRBody;

  /// No description provided for @diskEncryptionPageClipboardNotification.
  ///
  /// In en, this message translates to:
  /// **'Copied to clipboard'**
  String get diskEncryptionPageClipboardNotification;

  /// No description provided for @diskEncryptionPageCopySemanticLabel.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get diskEncryptionPageCopySemanticLabel;

  /// No description provided for @diskEncryptionPageErrorFailedToRetrieveStatusHeader.
  ///
  /// In en, this message translates to:
  /// **'Encryption settings not available'**
  String get diskEncryptionPageErrorFailedToRetrieveStatusHeader;

  /// No description provided for @diskEncryptionPageErrorFailedToRetrieveStatusBody.
  ///
  /// In en, this message translates to:
  /// **'Failed to retrieve the encryption status of this computer.'**
  String get diskEncryptionPageErrorFailedToRetrieveStatusBody;

  /// No description provided for @diskEncryptionPageErrorUnsupportedStateBody.
  ///
  /// In en, this message translates to:
  /// **'Your computer\'s TPM configuration is not in a supported state.'**
  String get diskEncryptionPageErrorUnsupportedStateBody;

  /// No description provided for @diskEncryptionPageErrorUnsupportedSnapdHeader.
  ///
  /// In en, this message translates to:
  /// **'Your snapd version is not supported'**
  String get diskEncryptionPageErrorUnsupportedSnapdHeader;

  /// No description provided for @diskEncryptionPageErrorUnsupportedSnapdBody.
  ///
  /// In en, this message translates to:
  /// **'Check the Security Center and snapd are up to date.'**
  String get diskEncryptionPageErrorUnsupportedSnapdBody;

  /// No description provided for @diskEncryptionPageErrorUnconnectedSnapInterfaceHeader.
  ///
  /// In en, this message translates to:
  /// **'Security Center cannot connect to the snapd interface'**
  String get diskEncryptionPageErrorUnconnectedSnapInterfaceHeader;

  /// No description provided for @diskEncryptionPageErrorUnconnectedSnapInterfaceBody.
  ///
  /// In en, this message translates to:
  /// **'To fix this, run this command in the terminal:'**
  String get diskEncryptionPageErrorUnconnectedSnapInterfaceBody;

  /// No description provided for @diskEncryptionPageAddPinButton.
  ///
  /// In en, this message translates to:
  /// **'Add PIN...'**
  String get diskEncryptionPageAddPinButton;

  /// No description provided for @diskEncryptionPageAddPassphraseButton.
  ///
  /// In en, this message translates to:
  /// **'Add passphrase...'**
  String get diskEncryptionPageAddPassphraseButton;

  /// No description provided for @diskEncryptionPageAddPassphraseDialogHeading.
  ///
  /// In en, this message translates to:
  /// **'Add passphrase'**
  String get diskEncryptionPageAddPassphraseDialogHeading;

  /// No description provided for @diskEncryptionPageAddPinDialogHeading.
  ///
  /// In en, this message translates to:
  /// **'Add PIN'**
  String get diskEncryptionPageAddPinDialogHeading;

  /// No description provided for @diskEncryptionPageAddPinDialogBodyMain.
  ///
  /// In en, this message translates to:
  /// **'You will need to enter your PIN every time your computer starts. This PIN is different from your user password.'**
  String get diskEncryptionPageAddPinDialogBodyMain;

  /// No description provided for @diskEncryptionPageAddPinDialogBodyRecovery.
  ///
  /// In en, this message translates to:
  /// **'If you forget your PIN, you can regain access to the disk by using the recovery key.'**
  String get diskEncryptionPageAddPinDialogBodyRecovery;

  /// No description provided for @diskEncryptionPageAddPassphraseDialogBodyMain.
  ///
  /// In en, this message translates to:
  /// **'You will need to enter your passphrase every time your computer starts. This passphrase is different from your user password.'**
  String get diskEncryptionPageAddPassphraseDialogBodyMain;

  /// No description provided for @diskEncryptionPageAddPassphraseDialogBodyRecovery.
  ///
  /// In en, this message translates to:
  /// **'If you forget your passphrase, you can regain access to the disk by using the recovery key.'**
  String get diskEncryptionPageAddPassphraseDialogBodyRecovery;

  /// No description provided for @diskEncryptionPageAdditionalSecurityHeader.
  ///
  /// In en, this message translates to:
  /// **'Additional security'**
  String get diskEncryptionPageAdditionalSecurityHeader;

  /// No description provided for @diskEncryptionPageAdditionalSecurityBody.
  ///
  /// In en, this message translates to:
  /// **'You can set a passphrase or a PIN for additional security. You will need to enter it every time the computer starts.'**
  String get diskEncryptionPageAdditionalSecurityBody;

  /// No description provided for @diskEncryptionPageAdditionalSecurityLearnMore.
  ///
  /// In en, this message translates to:
  /// **'Learn more'**
  String get diskEncryptionPageAdditionalSecurityLearnMore;

  /// No description provided for @diskEncryptionPageAddPinDialogSaveButton.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get diskEncryptionPageAddPinDialogSaveButton;

  /// No description provided for @diskEncryptionPageRemovePinButton.
  ///
  /// In en, this message translates to:
  /// **'Remove PIN...'**
  String get diskEncryptionPageRemovePinButton;

  /// No description provided for @diskEncryptionPageRemovePassphraseButton.
  ///
  /// In en, this message translates to:
  /// **'Remove passphrase...'**
  String get diskEncryptionPageRemovePassphraseButton;

  /// No description provided for @diskEncryptionPageAddingPin.
  ///
  /// In en, this message translates to:
  /// **'Adding PIN, this may take a few seconds...'**
  String get diskEncryptionPageAddingPin;

  /// No description provided for @diskEncryptionPageAddingPassphrase.
  ///
  /// In en, this message translates to:
  /// **'Adding passphrase, this may take a few seconds...'**
  String get diskEncryptionPageAddingPassphrase;

  /// No description provided for @diskEncryptionPageRemovingPin.
  ///
  /// In en, this message translates to:
  /// **'Removing PIN, this may take a few seconds...'**
  String get diskEncryptionPageRemovingPin;

  /// No description provided for @diskEncryptionPageRemovingPassphrase.
  ///
  /// In en, this message translates to:
  /// **'Removing passphrase, this may take a few seconds...'**
  String get diskEncryptionPageRemovingPassphrase;

  /// No description provided for @diskEncryptionPageRepairHeader.
  ///
  /// In en, this message translates to:
  /// **'Disk encryption needs repair'**
  String get diskEncryptionPageRepairHeader;

  /// No description provided for @diskEncryptionPageRepairBody.
  ///
  /// In en, this message translates to:
  /// **'Automatic repair failed during decryption. Repair the disk now to start the computer without a recovery key.'**
  String get diskEncryptionPageRepairBody;

  /// No description provided for @diskEncryptionPageRepairButton.
  ///
  /// In en, this message translates to:
  /// **'Start repair...'**
  String get diskEncryptionPageRepairButton;

  /// No description provided for @diskEncryptionPageRepairing.
  ///
  /// In en, this message translates to:
  /// **'Repairing...'**
  String get diskEncryptionPageRepairing;

  /// No description provided for @diskEncryptionPageRepairDialogHeader.
  ///
  /// In en, this message translates to:
  /// **'Repair encryption'**
  String get diskEncryptionPageRepairDialogHeader;

  /// No description provided for @diskEncryptionPageRepairDialogErrorHeader.
  ///
  /// In en, this message translates to:
  /// **'Hardware-backed encryption could not be repaired'**
  String get diskEncryptionPageRepairDialogErrorHeader;

  /// No description provided for @diskEncryptionPageRepairDialogNotNeeded.
  ///
  /// In en, this message translates to:
  /// **'Disk encryption no longer needs repair.'**
  String get diskEncryptionPageRepairDialogNotNeeded;

  /// No description provided for @diskEncryptionPageRepairDialogPinOrPassphraseRemovedHeader.
  ///
  /// In en, this message translates to:
  /// **'Any PIN and passphrase will be removed'**
  String get diskEncryptionPageRepairDialogPinOrPassphraseRemovedHeader;

  /// No description provided for @diskEncryptionPageRepairDialogPinOrPassphraseRemovedBody.
  ///
  /// In en, this message translates to:
  /// **'You can add them again after repair.'**
  String get diskEncryptionPageRepairDialogPinOrPassphraseRemovedBody;

  /// No description provided for @diskEncryptionPageRepairDialogCheckKeyBody.
  ///
  /// In en, this message translates to:
  /// **'Clearing the TPM erases all encryption keys. Check that your recovery key works before continuing, since you may need it to start the computer.'**
  String get diskEncryptionPageRepairDialogCheckKeyBody;

  /// No description provided for @diskEncryptionPageRepairDialogKeyDoesntWorkBody.
  ///
  /// In en, this message translates to:
  /// **'Check the key and try again.'**
  String get diskEncryptionPageRepairDialogKeyDoesntWorkBody;

  /// No description provided for @diskEncryptionPageRepairDialogKeyHeader.
  ///
  /// In en, this message translates to:
  /// **'New recovery key'**
  String get diskEncryptionPageRepairDialogKeyHeader;

  /// No description provided for @diskEncryptionPageRepairDialogKeyBody.
  ///
  /// In en, this message translates to:
  /// **'Repairing replaces your recovery key. Save the new recovery key somewhere safe. Once repairing completes, you will not be able to use the old key anymore.'**
  String get diskEncryptionPageRepairDialogKeyBody;

  /// No description provided for @diskEncryptionPageRepairDialogKeyWarningHeader.
  ///
  /// In en, this message translates to:
  /// **'Old recovery keys will stop working'**
  String get diskEncryptionPageRepairDialogKeyWarningHeader;

  /// No description provided for @diskEncryptionPageRepairDialogKeyWarningBody.
  ///
  /// In en, this message translates to:
  /// **'You may want to let your IT administrator know you are re-encrypting the disk in case they are storing any recovery keys.'**
  String get diskEncryptionPageRepairDialogKeyWarningBody;

  /// No description provided for @diskEncryptionPageRepairDialogKeyNotUsed.
  ///
  /// In en, this message translates to:
  /// **'Your current recovery key still works. The new key was not used, so you can discard it.'**
  String get diskEncryptionPageRepairDialogKeyNotUsed;

  /// No description provided for @diskEncryptionPageRepairDialogRepair.
  ///
  /// In en, this message translates to:
  /// **'Repair'**
  String get diskEncryptionPageRepairDialogRepair;

  /// No description provided for @diskEncryptionPageRepairDialogNotNow.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get diskEncryptionPageRepairDialogNotNow;

  /// No description provided for @diskEncryptionPageRepairDialogRestartBody.
  ///
  /// In en, this message translates to:
  /// **'Restart the computer to complete previous actions. Then start the repair again.'**
  String get diskEncryptionPageRepairDialogRestartBody;

  /// No description provided for @diskEncryptionPageRepairDialogRestartNow.
  ///
  /// In en, this message translates to:
  /// **'Restart now'**
  String get diskEncryptionPageRepairDialogRestartNow;

  /// No description provided for @diskEncryptionPageRepairDialogRestartFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not restart the computer. Restart it from the system menu instead.'**
  String get diskEncryptionPageRepairDialogRestartFailed;

  /// No description provided for @diskEncryptionPageRepairDialogPowerOffBody.
  ///
  /// In en, this message translates to:
  /// **'Power off the computer to complete previous actions. Then start the repair again.'**
  String get diskEncryptionPageRepairDialogPowerOffBody;

  /// No description provided for @diskEncryptionPageRepairDialogPowerOffNow.
  ///
  /// In en, this message translates to:
  /// **'Power off now'**
  String get diskEncryptionPageRepairDialogPowerOffNow;

  /// No description provided for @diskEncryptionPageRepairDialogPowerOffFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not power off the computer. Power it off from the system menu instead.'**
  String get diskEncryptionPageRepairDialogPowerOffFailed;

  /// No description provided for @recoveryKeyExceptionFileSystemTitle.
  ///
  /// In en, this message translates to:
  /// **'Recovery key file not saved'**
  String get recoveryKeyExceptionFileSystemTitle;

  /// No description provided for @recoveryKeyExceptionDisallowedPathTitle.
  ///
  /// In en, this message translates to:
  /// **'Recovery key file cannot be saved in a temporary location'**
  String get recoveryKeyExceptionDisallowedPathTitle;

  /// No description provided for @recoveryKeyExceptionUnknownTitle.
  ///
  /// In en, this message translates to:
  /// **'Unknown error'**
  String get recoveryKeyExceptionUnknownTitle;

  /// No description provided for @recoveryKeyExceptionFilePermissionTitle.
  ///
  /// In en, this message translates to:
  /// **'Failed to save your recovery key to file'**
  String get recoveryKeyExceptionFilePermissionTitle;

  /// No description provided for @recoveryKeyExceptionFilePermissionBody.
  ///
  /// In en, this message translates to:
  /// **'You do not have permission to write to that file location.'**
  String get recoveryKeyExceptionFilePermissionBody;

  /// No description provided for @recoveryKeyExceptionFileSystemBody.
  ///
  /// In en, this message translates to:
  /// **'You do not have permission to write to that folder. Try a different location or use another method.'**
  String get recoveryKeyExceptionFileSystemBody;

  /// No description provided for @recoveryKeyExceptionDisallowedPathBody.
  ///
  /// In en, this message translates to:
  /// **'Try a different location, such as a removable drive, or use another method.'**
  String get recoveryKeyExceptionDisallowedPathBody;

  /// No description provided for @recoveryKeyFilePickerTitle.
  ///
  /// In en, this message translates to:
  /// **'Save recovery key file'**
  String get recoveryKeyFilePickerTitle;

  /// No description provided for @recoveryKeyFilePickerFilter.
  ///
  /// In en, this message translates to:
  /// **'Text files'**
  String get recoveryKeyFilePickerFilter;

  /// No description provided for @recoveryKeyTPMEnabled.
  ///
  /// In en, this message translates to:
  /// **'Hardware-backed encryption is enabled'**
  String get recoveryKeyTPMEnabled;

  /// No description provided for @recoveryKeyTPMNeedsRepair.
  ///
  /// In en, this message translates to:
  /// **'Hardware-backed encryption is enabled but needs repair'**
  String get recoveryKeyTPMNeedsRepair;

  /// No description provided for @recoveryKeyTPMExplanationBody.
  ///
  /// In en, this message translates to:
  /// **'The encryption keys are stored in your computer\'s Trusted Platform Module (TPM).'**
  String get recoveryKeyTPMExplanationBody;

  /// No description provided for @recoveryKeyTPMExplanationLearnMore.
  ///
  /// In en, this message translates to:
  /// **'Learn more about hardware-backed encryption'**
  String get recoveryKeyTPMExplanationLearnMore;

  /// No description provided for @recoveryKeyPassphraseEnabled.
  ///
  /// In en, this message translates to:
  /// **'Encryption passphrase is enabled'**
  String get recoveryKeyPassphraseEnabled;

  /// No description provided for @recoveryKeyPassphraseHeader.
  ///
  /// In en, this message translates to:
  /// **'Change passphrase'**
  String get recoveryKeyPassphraseHeader;

  /// No description provided for @recoveryKeyPassphraseBody.
  ///
  /// In en, this message translates to:
  /// **'You need to enter your passphrase every time your computer starts.'**
  String get recoveryKeyPassphraseBody;

  /// No description provided for @recoveryKeyPassphraseButton.
  ///
  /// In en, this message translates to:
  /// **'Change passphrase...'**
  String get recoveryKeyPassphraseButton;

  /// No description provided for @recoveryKeyPassphrase.
  ///
  /// In en, this message translates to:
  /// **'Passphrase'**
  String get recoveryKeyPassphrase;

  /// No description provided for @recoveryKeyPassphraseCurrent.
  ///
  /// In en, this message translates to:
  /// **'Current passphrase'**
  String get recoveryKeyPassphraseCurrent;

  /// No description provided for @recoveryKeyPassphraseNew.
  ///
  /// In en, this message translates to:
  /// **'New passphrase'**
  String get recoveryKeyPassphraseNew;

  /// No description provided for @recoveryKeyPassphraseConfirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm passphrase'**
  String get recoveryKeyPassphraseConfirm;

  /// No description provided for @recoveryKeyPassphraseCurrentError.
  ///
  /// In en, this message translates to:
  /// **'Incorrect passphrase, try again'**
  String get recoveryKeyPassphraseCurrentError;

  /// No description provided for @recoveryKeyPassphraseNewError.
  ///
  /// In en, this message translates to:
  /// **'Must be at least 4 characters long'**
  String get recoveryKeyPassphraseNewError;

  /// No description provided for @recoveryKeyPassphraseConfirmError.
  ///
  /// In en, this message translates to:
  /// **'Passphrases do not match, try again'**
  String get recoveryKeyPassphraseConfirmError;

  /// No description provided for @recoveryKeyPassphraseDialogHeader.
  ///
  /// In en, this message translates to:
  /// **'Change passphrase'**
  String get recoveryKeyPassphraseDialogHeader;

  /// No description provided for @recoveryKeyPinEnabled.
  ///
  /// In en, this message translates to:
  /// **'Encryption PIN is enabled'**
  String get recoveryKeyPinEnabled;

  /// No description provided for @recoveryKeyPinHeader.
  ///
  /// In en, this message translates to:
  /// **'Encryption PIN'**
  String get recoveryKeyPinHeader;

  /// No description provided for @recoveryKeyEncrpytionPassphraseHeader.
  ///
  /// In en, this message translates to:
  /// **'Encryption passphrase'**
  String get recoveryKeyEncrpytionPassphraseHeader;

  /// No description provided for @recoveryKeyPinBody.
  ///
  /// In en, this message translates to:
  /// **'You need to enter your PIN every time your computer starts.'**
  String get recoveryKeyPinBody;

  /// No description provided for @recoveryKeyPinButton.
  ///
  /// In en, this message translates to:
  /// **'Change PIN...'**
  String get recoveryKeyPinButton;

  /// No description provided for @recoveryKeyPin.
  ///
  /// In en, this message translates to:
  /// **'PIN'**
  String get recoveryKeyPin;

  /// No description provided for @recoveryKeyPinCurrent.
  ///
  /// In en, this message translates to:
  /// **'Current PIN'**
  String get recoveryKeyPinCurrent;

  /// No description provided for @recoveryKeyPinNew.
  ///
  /// In en, this message translates to:
  /// **'New PIN'**
  String get recoveryKeyPinNew;

  /// No description provided for @recoveryKeyPinConfirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm PIN'**
  String get recoveryKeyPinConfirm;

  /// No description provided for @recoveryKeyPinCurrentError.
  ///
  /// In en, this message translates to:
  /// **'Incorrect PIN, try again'**
  String get recoveryKeyPinCurrentError;

  /// No description provided for @recoveryKeyPinConfirmError.
  ///
  /// In en, this message translates to:
  /// **'PINs do not match, try again'**
  String get recoveryKeyPinConfirmError;

  /// No description provided for @recoveryKeyPinDialogHeader.
  ///
  /// In en, this message translates to:
  /// **'Change PIN'**
  String get recoveryKeyPinDialogHeader;

  /// No description provided for @recoveryKeyPassphraseShow.
  ///
  /// In en, this message translates to:
  /// **'Show'**
  String get recoveryKeyPassphraseShow;

  /// No description provided for @recoveryKeyPassphraseHide.
  ///
  /// In en, this message translates to:
  /// **'Hide'**
  String get recoveryKeyPassphraseHide;

  /// No description provided for @recoveryKeyPassphraseChange.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get recoveryKeyPassphraseChange;

  /// No description provided for @recoveryKeyPassphrasePinSuccessHeader.
  ///
  /// In en, this message translates to:
  /// **'PIN updated'**
  String get recoveryKeyPassphrasePinSuccessHeader;

  /// No description provided for @recoveryKeyPassphrasePinSuccessBody.
  ///
  /// In en, this message translates to:
  /// **'You PIN was successfully updated.'**
  String get recoveryKeyPassphrasePinSuccessBody;

  /// No description provided for @recoveryKeyPassphrasePassphraseSuccessHeader.
  ///
  /// In en, this message translates to:
  /// **'Passphrase updated'**
  String get recoveryKeyPassphrasePassphraseSuccessHeader;

  /// No description provided for @recoveryKeyPassphrasePassphraseSuccessBody.
  ///
  /// In en, this message translates to:
  /// **'You passphrase was successfully updated.'**
  String get recoveryKeyPassphrasePassphraseSuccessBody;

  /// No description provided for @recoveryKeyPassphraseEntropyBelowMin.
  ///
  /// In en, this message translates to:
  /// **'Weak passphrase, make it longer or more complex'**
  String get recoveryKeyPassphraseEntropyBelowMin;

  /// No description provided for @recoveryKeyPassphraseEntropyBelowOptimal.
  ///
  /// In en, this message translates to:
  /// **'Fair passphrase, make it longer or more complex for better security'**
  String get recoveryKeyPassphraseEntropyBelowOptimal;

  /// No description provided for @recoveryKeyPassphraseEntropyOptimal.
  ///
  /// In en, this message translates to:
  /// **'Strong passphrase'**
  String get recoveryKeyPassphraseEntropyOptimal;

  /// No description provided for @recoveryKeyPinEntropyBelowMin.
  ///
  /// In en, this message translates to:
  /// **'Weak PIN, make it longer or less predictable'**
  String get recoveryKeyPinEntropyBelowMin;

  /// No description provided for @recoveryKeyPinEntropyBelowOptimal.
  ///
  /// In en, this message translates to:
  /// **'Fair PIN, make it longer or less predictable for better security'**
  String get recoveryKeyPinEntropyBelowOptimal;

  /// No description provided for @recoveryKeyPinEntropyOptimal.
  ///
  /// In en, this message translates to:
  /// **'PIN is long enough'**
  String get recoveryKeyPinEntropyOptimal;

  /// No description provided for @recoveryKeySomethingWentWrongHeader.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong'**
  String get recoveryKeySomethingWentWrongHeader;

  /// No description provided for @passphraseTypePassphraseTileTitle.
  ///
  /// In en, this message translates to:
  /// **'Require a passphrase on startup'**
  String get passphraseTypePassphraseTileTitle;

  /// No description provided for @passphraseTypePinTileTitle.
  ///
  /// In en, this message translates to:
  /// **'Require a PIN on startup'**
  String get passphraseTypePinTileTitle;

  /// No description provided for @passphraseTypePageBodyAuthRequired.
  ///
  /// In en, this message translates to:
  /// **'Hardware-backed encryption requires additional security in this computer.'**
  String get passphraseTypePageBodyAuthRequired;

  /// No description provided for @tpmActionPageTitleActionable.
  ///
  /// In en, this message translates to:
  /// **'There is an issue with hardware-backed encryption'**
  String get tpmActionPageTitleActionable;

  /// No description provided for @tpmActionDetailsLabel.
  ///
  /// In en, this message translates to:
  /// **'Technical details'**
  String get tpmActionDetailsLabel;

  /// No description provided for @tpmActionSolutionLabel.
  ///
  /// In en, this message translates to:
  /// **'Solution {n}: {text}'**
  String tpmActionSolutionLabel(int n, String text);

  /// No description provided for @tpmActionErrorSupportLabel.
  ///
  /// In en, this message translates to:
  /// **'Try the solutions below or contact IT support.'**
  String get tpmActionErrorSupportLabel;

  /// No description provided for @tpmActionErrorSupportLabelSingle.
  ///
  /// In en, this message translates to:
  /// **'Try the solution below or contact IT support.'**
  String get tpmActionErrorSupportLabelSingle;

  /// No description provided for @tpmActionErrorKindInternal.
  ///
  /// In en, this message translates to:
  /// **'Internal error.'**
  String get tpmActionErrorKindInternal;

  /// No description provided for @tpmActionErrorKindShutdownRequired.
  ///
  /// In en, this message translates to:
  /// **'Power off is required.'**
  String get tpmActionErrorKindShutdownRequired;

  /// No description provided for @tpmActionErrorKindRebootRequired.
  ///
  /// In en, this message translates to:
  /// **'Restart is required.'**
  String get tpmActionErrorKindRebootRequired;

  /// No description provided for @tpmActionErrorKindUnexpectedAction.
  ///
  /// In en, this message translates to:
  /// **'Unexpected action.'**
  String get tpmActionErrorKindUnexpectedAction;

  /// No description provided for @tpmActionErrorKindMissingArgument.
  ///
  /// In en, this message translates to:
  /// **'Missing argument.'**
  String get tpmActionErrorKindMissingArgument;

  /// No description provided for @tpmActionErrorKindInvalidArgument.
  ///
  /// In en, this message translates to:
  /// **'Invalid argument.'**
  String get tpmActionErrorKindInvalidArgument;

  /// No description provided for @tpmActionErrorKindActionFailed.
  ///
  /// In en, this message translates to:
  /// **'Action failed.'**
  String get tpmActionErrorKindActionFailed;

  /// No description provided for @tpmActionErrorKindRunningInVm.
  ///
  /// In en, this message translates to:
  /// **'The current environment is a virtual machine.'**
  String get tpmActionErrorKindRunningInVm;

  /// No description provided for @tpmActionErrorKindSystemNotEfi.
  ///
  /// In en, this message translates to:
  /// **'This computer is using older firmware (legacy BIOS) that is not compatible with this encryption method.'**
  String get tpmActionErrorKindSystemNotEfi;

  /// No description provided for @tpmActionErrorKindEfiVariableAccess.
  ///
  /// In en, this message translates to:
  /// **'There is an issue with this computer\'s firmware.'**
  String get tpmActionErrorKindEfiVariableAccess;

  /// No description provided for @tpmActionErrorKindNoSuitableTpm2Device.
  ///
  /// In en, this message translates to:
  /// **'This computer does not have the required security hardware (TPM 2.0) for this encryption method.'**
  String get tpmActionErrorKindNoSuitableTpm2Device;

  /// No description provided for @tpmActionErrorKindTpmDeviceDisabled.
  ///
  /// In en, this message translates to:
  /// **'This computer\'s TPM is disabled.'**
  String get tpmActionErrorKindTpmDeviceDisabled;

  /// No description provided for @tpmActionErrorKindTpmHierarchiesOwned.
  ///
  /// In en, this message translates to:
  /// **'This computer\'s TPM is already in use by another system or application.'**
  String get tpmActionErrorKindTpmHierarchiesOwned;

  /// No description provided for @tpmActionErrorKindTpmDeviceLockoutLockedOut.
  ///
  /// In en, this message translates to:
  /// **'This computer\'s TPM is currently locked.'**
  String get tpmActionErrorKindTpmDeviceLockoutLockedOut;

  /// No description provided for @tpmActionErrorKindInsufficientTpmStorage.
  ///
  /// In en, this message translates to:
  /// **'This computer\'s TPM does not have enough storage available.'**
  String get tpmActionErrorKindInsufficientTpmStorage;

  /// No description provided for @tpmActionErrorKindUnsupportedPlatform.
  ///
  /// In en, this message translates to:
  /// **'This computer is not compatible with hardware-backed encryption.'**
  String get tpmActionErrorKindUnsupportedPlatform;

  /// No description provided for @tpmActionErrorKindInsufficientDmaProtection.
  ///
  /// In en, this message translates to:
  /// **'This computer is missing a required security feature (DMA protection).'**
  String get tpmActionErrorKindInsufficientDmaProtection;

  /// No description provided for @tpmActionErrorKindNoKernelIommu.
  ///
  /// In en, this message translates to:
  /// **'This computer is missing a required security feature (IOMMU).'**
  String get tpmActionErrorKindNoKernelIommu;

  /// No description provided for @tpmActionErrorKindHostSecurity.
  ///
  /// In en, this message translates to:
  /// **'There is an issue with this computer\'s security configuration.'**
  String get tpmActionErrorKindHostSecurity;

  /// No description provided for @tpmActionErrorKindSysPrepApplicationsPresent.
  ///
  /// In en, this message translates to:
  /// **'There is software running at startup that might prevent a secure connection with the computer\'s TPM.'**
  String get tpmActionErrorKindSysPrepApplicationsPresent;

  /// No description provided for @tpmActionErrorKindAbsolutePresent.
  ///
  /// In en, this message translates to:
  /// **'Absolute Persistence Module is enabled in this computer.'**
  String get tpmActionErrorKindAbsolutePresent;

  /// No description provided for @tpmActionErrorKindInvalidSecureBootMode.
  ///
  /// In en, this message translates to:
  /// **'Secure boot is disabled in this computer or is not set in deployed mode.'**
  String get tpmActionErrorKindInvalidSecureBootMode;

  /// No description provided for @tpmActionErrorKindWeakSecureBootAlgorithmDetected.
  ///
  /// In en, this message translates to:
  /// **'Some of the certificates verifying software in this computer are outdated or use weak protection.'**
  String get tpmActionErrorKindWeakSecureBootAlgorithmDetected;

  /// No description provided for @tpmActionErrorKindPreOsSecureBootAuthByEnrolledDigests.
  ///
  /// In en, this message translates to:
  /// **'This computer is using a manual allowlist to verify software at startup.'**
  String get tpmActionErrorKindPreOsSecureBootAuthByEnrolledDigests;

  /// No description provided for @tpmActionErrorKindAddonDriversPresent.
  ///
  /// In en, this message translates to:
  /// **'Add-on drivers are present.'**
  String get tpmActionErrorKindAddonDriversPresent;

  /// No description provided for @tpmActionErrorKindNoHardwareRootOfTrust.
  ///
  /// In en, this message translates to:
  /// **'This computer is missing a required security feature (hardware root of trust).'**
  String get tpmActionErrorKindNoHardwareRootOfTrust;

  /// No description provided for @tpmActionErrorKindGenericTpm.
  ///
  /// In en, this message translates to:
  /// **'There is an issue with this computer\'s TPM.'**
  String get tpmActionErrorKindGenericTpm;

  /// No description provided for @tpmActionErrorKindGenericFirmware.
  ///
  /// In en, this message translates to:
  /// **'There is an issue with this computer\'s firmware.'**
  String get tpmActionErrorKindGenericFirmware;

  /// No description provided for @tpmActionFixActionReboot.
  ///
  /// In en, this message translates to:
  /// **'Restart'**
  String get tpmActionFixActionReboot;

  /// No description provided for @tpmActionFixActionShutdown.
  ///
  /// In en, this message translates to:
  /// **'Power off'**
  String get tpmActionFixActionShutdown;

  /// No description provided for @tpmActionFixActionRebootToFwSettings.
  ///
  /// In en, this message translates to:
  /// **'Restart to firmware settings'**
  String get tpmActionFixActionRebootToFwSettings;

  /// No description provided for @tpmActionFixActionRebootToFwSettingsInstructions.
  ///
  /// In en, this message translates to:
  /// **'Restart and press the settings key repeatedly during startup (commonly F2, F10 or Delete).'**
  String get tpmActionFixActionRebootToFwSettingsInstructions;

  /// No description provided for @tpmActionFixActionRebootToFwSettingsAutomatic.
  ///
  /// In en, this message translates to:
  /// **'The computer will restart and open its firmware settings.'**
  String get tpmActionFixActionRebootToFwSettingsAutomatic;

  /// No description provided for @tpmActionFixActionRebootToFwSettingsInsufficientDmaProtection.
  ///
  /// In en, this message translates to:
  /// **'Enable DMA protection manually'**
  String get tpmActionFixActionRebootToFwSettingsInsufficientDmaProtection;

  /// No description provided for @tpmActionFixActionRebootToFwSettingsInsufficientTpmStorage.
  ///
  /// In en, this message translates to:
  /// **'Clear TPM manually'**
  String get tpmActionFixActionRebootToFwSettingsInsufficientTpmStorage;

  /// No description provided for @tpmActionFixActionRebootToFwSettingsInvalidSecureBootMode.
  ///
  /// In en, this message translates to:
  /// **'Enable secure boot manually'**
  String get tpmActionFixActionRebootToFwSettingsInvalidSecureBootMode;

  /// No description provided for @tpmActionFixActionRebootToFwSettingsNoKernelIommu.
  ///
  /// In en, this message translates to:
  /// **'Enable IOMMU manually'**
  String get tpmActionFixActionRebootToFwSettingsNoKernelIommu;

  /// No description provided for @tpmActionFixActionRebootToFwSettingsNoSuitablePcrBank.
  ///
  /// In en, this message translates to:
  /// **'Enable PCR banks manually'**
  String get tpmActionFixActionRebootToFwSettingsNoSuitablePcrBank;

  /// No description provided for @tpmActionFixActionRebootToFwSettingsTpmDeviceDisabled.
  ///
  /// In en, this message translates to:
  /// **'Enable TPM manually'**
  String get tpmActionFixActionRebootToFwSettingsTpmDeviceDisabled;

  /// No description provided for @tpmActionFixActionRebootToFwSettingsTpmDeviceLockoutLockedOut.
  ///
  /// In en, this message translates to:
  /// **'Clear TPM manually'**
  String get tpmActionFixActionRebootToFwSettingsTpmDeviceLockoutLockedOut;

  /// No description provided for @tpmActionFixActionRebootToFwSettingsTpmHierarchiesOwned.
  ///
  /// In en, this message translates to:
  /// **'Clear TPM manually'**
  String get tpmActionFixActionRebootToFwSettingsTpmHierarchiesOwned;

  /// No description provided for @tpmActionFixActionRebootToFwSettingsAbsolutePresent.
  ///
  /// In en, this message translates to:
  /// **'Disable Absolute Persistence Module manually'**
  String get tpmActionFixActionRebootToFwSettingsAbsolutePresent;

  /// No description provided for @tpmActionFixActionContactOem.
  ///
  /// In en, this message translates to:
  /// **'Contact OEM'**
  String get tpmActionFixActionContactOem;

  /// No description provided for @tpmActionFixActionContactOsVendor.
  ///
  /// In en, this message translates to:
  /// **'Contact OS vendor'**
  String get tpmActionFixActionContactOsVendor;

  /// No description provided for @tpmActionFixActionEnableTpmViaFirmware.
  ///
  /// In en, this message translates to:
  /// **'Enable TPM on restart'**
  String get tpmActionFixActionEnableTpmViaFirmware;

  /// No description provided for @tpmActionFixActionEnableAndClearTpmViaFirmware.
  ///
  /// In en, this message translates to:
  /// **'Enable and clear TPM on restart'**
  String get tpmActionFixActionEnableAndClearTpmViaFirmware;

  /// No description provided for @tpmActionFixActionClearTpmViaFirmware.
  ///
  /// In en, this message translates to:
  /// **'Clear TPM on restart'**
  String get tpmActionFixActionClearTpmViaFirmware;

  /// No description provided for @tpmActionFixActionClearTpm.
  ///
  /// In en, this message translates to:
  /// **'Clear TPM'**
  String get tpmActionFixActionClearTpm;

  /// No description provided for @tpmActionFixActionProceed.
  ///
  /// In en, this message translates to:
  /// **'Ignore'**
  String get tpmActionFixActionProceed;

  /// No description provided for @tpmActionFixActionRebootDescription.
  ///
  /// In en, this message translates to:
  /// **'Restart the computer to complete previous actions.'**
  String get tpmActionFixActionRebootDescription;

  /// No description provided for @tpmActionFixActionRebootTpmDeviceFailureDescription.
  ///
  /// In en, this message translates to:
  /// **'Restarting the computer may fix the issue.'**
  String get tpmActionFixActionRebootTpmDeviceFailureDescription;

  /// No description provided for @tpmActionFixActionShutdownDescription.
  ///
  /// In en, this message translates to:
  /// **'Power off the computer to complete previous actions.'**
  String get tpmActionFixActionShutdownDescription;

  /// No description provided for @tpmActionFixActionRebootToFwSettingsDescription.
  ///
  /// In en, this message translates to:
  /// **'You can do this in your computer\'s firmware settings.'**
  String get tpmActionFixActionRebootToFwSettingsDescription;

  /// No description provided for @tpmActionFixActionRebootToFwSettingsWithDocsDescription.
  ///
  /// In en, this message translates to:
  /// **'You might be able to do this in your computer\'s firmware settings. Check the documentation of the CPU vendor for guidance.'**
  String get tpmActionFixActionRebootToFwSettingsWithDocsDescription;

  /// No description provided for @tpmActionFixActionRebootToFwSettingsInvalidSecureBootModeHint.
  ///
  /// In en, this message translates to:
  /// **'Check secure boot mode is set to \"deployed\".'**
  String get tpmActionFixActionRebootToFwSettingsInvalidSecureBootModeHint;

  /// No description provided for @tpmActionFixActionRebootToFwSettingsNoKernelIommuHint.
  ///
  /// In en, this message translates to:
  /// **'This feature might be referred to as \"Virtualization Technology\", \"VT-d\" or \"AMD-Vi\".'**
  String get tpmActionFixActionRebootToFwSettingsNoKernelIommuHint;

  /// No description provided for @tpmActionFixActionProceedDescription.
  ///
  /// In en, this message translates to:
  /// **'Ignoring the issue might make this computer less secure.'**
  String get tpmActionFixActionProceedDescription;

  /// No description provided for @tpmActionIgnoreAndContinueLabel.
  ///
  /// In en, this message translates to:
  /// **'Ignore and continue'**
  String get tpmActionIgnoreAndContinueLabel;

  /// No description provided for @tpmActionFixActionClearTpmWarningTitle.
  ///
  /// In en, this message translates to:
  /// **'Clearing the TPM erases all encryption keys'**
  String get tpmActionFixActionClearTpmWarningTitle;

  /// No description provided for @tpmActionFixActionClearTpmWarningBody.
  ///
  /// In en, this message translates to:
  /// **'You will lose access to all data in encrypted drives for which you do not have recovery keys. It will also break other features that depend on the TPM, such as authentication and certificates.'**
  String get tpmActionFixActionClearTpmWarningBody;

  /// No description provided for @tpmActionFixActionClearTpmConfirmationLabel.
  ///
  /// In en, this message translates to:
  /// **'I understand the risk'**
  String get tpmActionFixActionClearTpmConfirmationLabel;

  /// No description provided for @tpmActionFixActionCaveatConfirm.
  ///
  /// In en, this message translates to:
  /// **'You might be asked to confirm this action on restart.'**
  String get tpmActionFixActionCaveatConfirm;

  /// No description provided for @tpmActionFixActionCaveatRetry.
  ///
  /// In en, this message translates to:
  /// **'Then you will need to start the repair again.'**
  String get tpmActionFixActionCaveatRetry;

  /// No description provided for @ubuntuProPageTitle.
  ///
  /// In en, this message translates to:
  /// **'Ubuntu Pro'**
  String get ubuntuProPageTitle;

  /// No description provided for @ubuntuProNotSupported.
  ///
  /// In en, this message translates to:
  /// **'Ubuntu Pro is not available for this Ubuntu version'**
  String get ubuntuProNotSupported;

  /// No description provided for @ubuntuProNotSupportedDetails.
  ///
  /// In en, this message translates to:
  /// **'Ubuntu Pro requires an LTS release'**
  String get ubuntuProNotSupportedDetails;

  /// No description provided for @ubuntuProNotSupportedSnapd.
  ///
  /// In en, this message translates to:
  /// **'Ubuntu Pro is not supported by this snapd version'**
  String get ubuntuProNotSupportedSnapd;

  /// No description provided for @ubuntuProNotSupportedSnapdDetails.
  ///
  /// In en, this message translates to:
  /// **'Update snapd to manage Ubuntu Pro'**
  String get ubuntuProNotSupportedSnapdDetails;

  /// No description provided for @ubuntuProEnabled.
  ///
  /// In en, this message translates to:
  /// **'Ubuntu Pro is enabled'**
  String get ubuntuProEnabled;

  /// No description provided for @ubuntuProLoadingLabel.
  ///
  /// In en, this message translates to:
  /// **'This may take a few seconds...'**
  String get ubuntuProLoadingLabel;

  /// No description provided for @ubuntuProDisabled.
  ///
  /// In en, this message translates to:
  /// **'Enterprise-grade security and compliance for your computer. Always free for personal use. {learnMoreLink}'**
  String ubuntuProDisabled(String learnMoreLink);

  /// No description provided for @ubuntuProLearnMore.
  ///
  /// In en, this message translates to:
  /// **'Learn about Ubuntu Pro'**
  String get ubuntuProLearnMore;

  /// No description provided for @ubuntuProEnablePro.
  ///
  /// In en, this message translates to:
  /// **'Enable Ubuntu Pro'**
  String get ubuntuProEnablePro;

  /// No description provided for @ubuntuProEnableMagic.
  ///
  /// In en, this message translates to:
  /// **'Enable with Ubuntu One account'**
  String get ubuntuProEnableMagic;

  /// No description provided for @ubuntuProEnableMagicSubtitle.
  ///
  /// In en, this message translates to:
  /// **'You will be able to create an account for free'**
  String get ubuntuProEnableMagicSubtitle;

  /// No description provided for @ubuntuProMagicPrompt.
  ///
  /// In en, this message translates to:
  /// **'Log in with your Ubuntu One account, or create one for free.'**
  String get ubuntuProMagicPrompt;

  /// No description provided for @ubuntuProMagicContinueInBrowser.
  ///
  /// In en, this message translates to:
  /// **'Continue in browser'**
  String get ubuntuProMagicContinueInBrowser;

  /// No description provided for @ubuntuProMagicDescription.
  ///
  /// In en, this message translates to:
  /// **'You can also log in at {attachLink} and enter the code {attachCode}'**
  String ubuntuProMagicDescription(String attachLink, String attachCode);

  /// No description provided for @ubuntuProMagicError.
  ///
  /// In en, this message translates to:
  /// **'Unable to enable Ubuntu Pro, try again'**
  String get ubuntuProMagicError;

  /// No description provided for @ubuntuProEnableToken.
  ///
  /// In en, this message translates to:
  /// **'Enable with a token'**
  String get ubuntuProEnableToken;

  /// No description provided for @ubuntuProEnableTokenError.
  ///
  /// In en, this message translates to:
  /// **'Unable to enable Ubuntu Pro'**
  String get ubuntuProEnableTokenError;

  /// No description provided for @ubuntuProEnableTokenSubtitle.
  ///
  /// In en, this message translates to:
  /// **'From your IT admin or from {proLink}'**
  String ubuntuProEnableTokenSubtitle(String proLink);

  /// No description provided for @ubuntuProTokenPrompt.
  ///
  /// In en, this message translates to:
  /// **'Get an Ubuntu Pro token from your administrator or from {proLink}'**
  String ubuntuProTokenPrompt(String proLink);

  /// No description provided for @ubuntuProTokenLabel.
  ///
  /// In en, this message translates to:
  /// **'Token'**
  String get ubuntuProTokenLabel;

  /// No description provided for @ubuntuProDisablePro.
  ///
  /// In en, this message translates to:
  /// **'Disable Ubuntu Pro'**
  String get ubuntuProDisablePro;

  /// No description provided for @ubuntuProDisable.
  ///
  /// In en, this message translates to:
  /// **'Disable'**
  String get ubuntuProDisable;

  /// No description provided for @ubuntuProDisablePrompt.
  ///
  /// In en, this message translates to:
  /// **'Disabling Ubuntu Pro will detach your subscription from this computer. Do you want to proceed?'**
  String get ubuntuProDisablePrompt;

  /// No description provided for @ubuntuProDisableError.
  ///
  /// In en, this message translates to:
  /// **'Could not disable Ubuntu Pro, try again'**
  String get ubuntuProDisableError;

  /// No description provided for @ubuntuProEnable.
  ///
  /// In en, this message translates to:
  /// **'Enable'**
  String get ubuntuProEnable;

  /// No description provided for @ubuntuProCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get ubuntuProCancel;

  /// No description provided for @ubuntuProFeatureEnableError.
  ///
  /// In en, this message translates to:
  /// **'Could not enable the feature, try again.'**
  String get ubuntuProFeatureEnableError;

  /// No description provided for @ubuntuProFeatureDisableError.
  ///
  /// In en, this message translates to:
  /// **'Could not disable the feature, try again.'**
  String get ubuntuProFeatureDisableError;

  /// No description provided for @ubuntuProCompliance.
  ///
  /// In en, this message translates to:
  /// **'Compliance and hardening'**
  String get ubuntuProCompliance;

  /// No description provided for @ubuntuProComplianceDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Only recommended to assist with FedRAMP, HIPAA and other compliance and hardening requirements.'**
  String get ubuntuProComplianceDisclaimer;

  /// No description provided for @ubuntuProComplianceUSGTitle.
  ///
  /// In en, this message translates to:
  /// **'Ubuntu Security Guide (USG)'**
  String get ubuntuProComplianceUSGTitle;

  /// No description provided for @ubuntuProComplianceUSGDescription.
  ///
  /// In en, this message translates to:
  /// **'Automates hardening and auditing with CIS benchmark and DISA-STIG profiles while allowing for environment-specific customizations.'**
  String get ubuntuProComplianceUSGDescription;

  /// No description provided for @ubuntuProComplianceFIPSTitle.
  ///
  /// In en, this message translates to:
  /// **'FIPS 140-2'**
  String get ubuntuProComplianceFIPSTitle;

  /// No description provided for @ubuntuProComplianceFIPSDescription.
  ///
  /// In en, this message translates to:
  /// **'A US and Canada government cryptographic module certification of compliance with the FIPS 140-2 data protection standard.'**
  String get ubuntuProComplianceFIPSDescription;

  /// No description provided for @ubuntuProComplianceFIPSEnable.
  ///
  /// In en, this message translates to:
  /// **'Enable FIPS'**
  String get ubuntuProComplianceFIPSEnable;

  /// No description provided for @ubuntuProComplianceFIPSDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Enabling FIPS cannot be reversed and Livepatch will be permanently disabled.'**
  String get ubuntuProComplianceFIPSDisclaimer;

  /// No description provided for @ubuntuProComplianceFIPSPrompt.
  ///
  /// In en, this message translates to:
  /// **'Choose your preferred FIPS option'**
  String get ubuntuProComplianceFIPSPrompt;

  /// No description provided for @ubuntuProComplianceFIPSUpdates.
  ///
  /// In en, this message translates to:
  /// **'FIPS with updates'**
  String get ubuntuProComplianceFIPSUpdates;

  /// No description provided for @ubuntuProComplianceFIPSUpdatesDescription.
  ///
  /// In en, this message translates to:
  /// **'Installs FIPS 140-2 validated packages and allows for regular security updates.'**
  String get ubuntuProComplianceFIPSUpdatesDescription;

  /// No description provided for @ubuntuProComplianceFIPSNoUpdates.
  ///
  /// In en, this message translates to:
  /// **'FIPS without updates'**
  String get ubuntuProComplianceFIPSNoUpdates;

  /// No description provided for @ubuntuProComplianceFIPSNoUpdatesDescription.
  ///
  /// In en, this message translates to:
  /// **'Installs FIPS 140-2 validated packages. These will not be updated until the next recertification.'**
  String get ubuntuProComplianceFIPSNoUpdatesDescription;

  /// No description provided for @ubuntuProComplianceDocumentation.
  ///
  /// In en, this message translates to:
  /// **'Security compliance documentation'**
  String get ubuntuProComplianceDocumentation;

  /// No description provided for @ubuntuProESMTitle.
  ///
  /// In en, this message translates to:
  /// **'Expanded Security Maintenance (ESM)'**
  String get ubuntuProESMTitle;

  /// No description provided for @ubuntuProESMDescription.
  ///
  /// In en, this message translates to:
  /// **'ESM provides 10 years of security patches for the entire Ubuntu Archive. Get continuous vulnerability management for critical, high and selected medium CVEs.'**
  String get ubuntuProESMDescription;

  /// No description provided for @ubuntuProESMMainTitle.
  ///
  /// In en, this message translates to:
  /// **'Main packages (esm-infra)'**
  String get ubuntuProESMMainTitle;

  /// No description provided for @ubuntuProESMMainDescription.
  ///
  /// In en, this message translates to:
  /// **'Security updates for Ubuntu Main packages until {year}'**
  String ubuntuProESMMainDescription(int year);

  /// No description provided for @ubuntuProESMUniverseTitle.
  ///
  /// In en, this message translates to:
  /// **'Universe packages (esm-apps)'**
  String get ubuntuProESMUniverseTitle;

  /// No description provided for @ubuntuProESMUniverseDescription.
  ///
  /// In en, this message translates to:
  /// **'Additional security updates for Ubuntu Universe packages until {year}'**
  String ubuntuProESMUniverseDescription(int year);

  /// No description provided for @ubuntuProLivepatchTitle.
  ///
  /// In en, this message translates to:
  /// **'Kernel Livepatch'**
  String get ubuntuProLivepatchTitle;

  /// No description provided for @ubuntuProLivepatchEnableTitle.
  ///
  /// In en, this message translates to:
  /// **'Enable Livepatch'**
  String get ubuntuProLivepatchEnableTitle;

  /// No description provided for @ubuntuProLivepatchEnableDescription.
  ///
  /// In en, this message translates to:
  /// **'Apply kernel security updates while the system runs'**
  String get ubuntuProLivepatchEnableDescription;

  /// No description provided for @ubuntuProLivepatchShowTitle.
  ///
  /// In en, this message translates to:
  /// **'Show Livepatch status in the top bar'**
  String get ubuntuProLivepatchShowTitle;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
        'am',
        'ar',
        'az',
        'be',
        'bg',
        'bn',
        'bo',
        'bs',
        'ca',
        'cs',
        'cy',
        'da',
        'de',
        'dz',
        'el',
        'en',
        'eo',
        'es',
        'et',
        'eu',
        'fa',
        'fi',
        'fr',
        'ga',
        'gl',
        'gu',
        'he',
        'hi',
        'hr',
        'hu',
        'id',
        'is',
        'it',
        'ja',
        'ka',
        'kk',
        'km',
        'kn',
        'ko',
        'ku',
        'lo',
        'lt',
        'lv',
        'mk',
        'ml',
        'mr',
        'my',
        'nb',
        'ne',
        'nl',
        'nn',
        'oc',
        'pa',
        'pl',
        'pt',
        'ro',
        'ru',
        'se',
        'si',
        'sk',
        'sl',
        'sq',
        'sr',
        'sv',
        'ta',
        'te',
        'tg',
        'th',
        'tl',
        'tr',
        'ug',
        'uk',
        'vi',
        'zh'
      ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'en':
      {
        switch (locale.countryCode) {
          case 'GB':
            return AppLocalizationsEnGb();
        }
        break;
      }
    case 'pt':
      {
        switch (locale.countryCode) {
          case 'BR':
            return AppLocalizationsPtBr();
        }
        break;
      }
    case 'zh':
      {
        switch (locale.countryCode) {
          case 'TW':
            return AppLocalizationsZhTw();
        }
        break;
      }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'am':
      return AppLocalizationsAm();
    case 'ar':
      return AppLocalizationsAr();
    case 'az':
      return AppLocalizationsAz();
    case 'be':
      return AppLocalizationsBe();
    case 'bg':
      return AppLocalizationsBg();
    case 'bn':
      return AppLocalizationsBn();
    case 'bo':
      return AppLocalizationsBo();
    case 'bs':
      return AppLocalizationsBs();
    case 'ca':
      return AppLocalizationsCa();
    case 'cs':
      return AppLocalizationsCs();
    case 'cy':
      return AppLocalizationsCy();
    case 'da':
      return AppLocalizationsDa();
    case 'de':
      return AppLocalizationsDe();
    case 'dz':
      return AppLocalizationsDz();
    case 'el':
      return AppLocalizationsEl();
    case 'en':
      return AppLocalizationsEn();
    case 'eo':
      return AppLocalizationsEo();
    case 'es':
      return AppLocalizationsEs();
    case 'et':
      return AppLocalizationsEt();
    case 'eu':
      return AppLocalizationsEu();
    case 'fa':
      return AppLocalizationsFa();
    case 'fi':
      return AppLocalizationsFi();
    case 'fr':
      return AppLocalizationsFr();
    case 'ga':
      return AppLocalizationsGa();
    case 'gl':
      return AppLocalizationsGl();
    case 'gu':
      return AppLocalizationsGu();
    case 'he':
      return AppLocalizationsHe();
    case 'hi':
      return AppLocalizationsHi();
    case 'hr':
      return AppLocalizationsHr();
    case 'hu':
      return AppLocalizationsHu();
    case 'id':
      return AppLocalizationsId();
    case 'is':
      return AppLocalizationsIs();
    case 'it':
      return AppLocalizationsIt();
    case 'ja':
      return AppLocalizationsJa();
    case 'ka':
      return AppLocalizationsKa();
    case 'kk':
      return AppLocalizationsKk();
    case 'km':
      return AppLocalizationsKm();
    case 'kn':
      return AppLocalizationsKn();
    case 'ko':
      return AppLocalizationsKo();
    case 'ku':
      return AppLocalizationsKu();
    case 'lo':
      return AppLocalizationsLo();
    case 'lt':
      return AppLocalizationsLt();
    case 'lv':
      return AppLocalizationsLv();
    case 'mk':
      return AppLocalizationsMk();
    case 'ml':
      return AppLocalizationsMl();
    case 'mr':
      return AppLocalizationsMr();
    case 'my':
      return AppLocalizationsMy();
    case 'nb':
      return AppLocalizationsNb();
    case 'ne':
      return AppLocalizationsNe();
    case 'nl':
      return AppLocalizationsNl();
    case 'nn':
      return AppLocalizationsNn();
    case 'oc':
      return AppLocalizationsOc();
    case 'pa':
      return AppLocalizationsPa();
    case 'pl':
      return AppLocalizationsPl();
    case 'pt':
      return AppLocalizationsPt();
    case 'ro':
      return AppLocalizationsRo();
    case 'ru':
      return AppLocalizationsRu();
    case 'se':
      return AppLocalizationsSe();
    case 'si':
      return AppLocalizationsSi();
    case 'sk':
      return AppLocalizationsSk();
    case 'sl':
      return AppLocalizationsSl();
    case 'sq':
      return AppLocalizationsSq();
    case 'sr':
      return AppLocalizationsSr();
    case 'sv':
      return AppLocalizationsSv();
    case 'ta':
      return AppLocalizationsTa();
    case 'te':
      return AppLocalizationsTe();
    case 'tg':
      return AppLocalizationsTg();
    case 'th':
      return AppLocalizationsTh();
    case 'tl':
      return AppLocalizationsTl();
    case 'tr':
      return AppLocalizationsTr();
    case 'ug':
      return AppLocalizationsUg();
    case 'uk':
      return AppLocalizationsUk();
    case 'vi':
      return AppLocalizationsVi();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
