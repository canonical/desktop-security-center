import 'package:barcode_widget/barcode_widget.dart';
import 'package:file/memory.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:path/path.dart' as p;
import 'package:security_center/disk_encryption/disk_encryption_page.dart';
import 'package:security_center/disk_encryption/disk_encryption_providers.dart';
import 'package:security_center/disk_encryption/repair_dialog.dart';
import 'package:security_center/l10n.dart';
import 'package:security_center/services/disk_encryption_service.dart';
import 'package:security_center/services/power_service.dart';
import 'package:security_center/services/system_disk_encryption_service.dart';
import 'package:snapd/snapd.dart';
import 'package:yaru/yaru.dart';

import '../test_utils.dart';

void main() {
  const debounceDelay = Duration(milliseconds: 500);

  testWidgets('recovery key is valid', (tester) async {
    final container = createContainer();
    registerMockDiskEncryptionService();
    await tester.pumpAppWithProviders(
      (_) => const DiskEncryptionPage(),
      container,
    );
    await tester.pumpAndSettle();

    expect(find.text(tester.l10n.diskEncryptionPageCheckKey), findsOneWidget);
    await tester.tap(find.text(tester.l10n.diskEncryptionPageCheckKey));
    await tester.pumpAndSettle();

    await tester.enterText(
      find.byWidgetPredicate(
        (w) =>
            w is TextField &&
            w.decoration?.labelText ==
                tester.l10n.diskEncryptionPageRecoveryKey,
      ),
      'abcdef',
    );
    await tester.pump();

    await tester.tap(find.text(tester.l10n.diskEncryptionPageCheck));
    await tester.pumpAndSettle();

    expect(find.text(tester.l10n.diskEncryptionPageKeyWorks), findsOneWidget);
  });

  testWidgets('error is thrown checking recovery key', (tester) async {
    final container = createContainer();
    registerMockDiskEncryptionService(
      checkRecoveryKey: false,
      checkError: true,
    );
    await tester.pumpAppWithProviders(
      (_) => const DiskEncryptionPage(),
      container,
    );
    await tester.pumpAndSettle();

    expect(find.text(tester.l10n.diskEncryptionPageCheckKey), findsOneWidget);
    await tester.tap(find.text(tester.l10n.diskEncryptionPageCheckKey));
    await tester.pumpAndSettle();

    await tester.enterText(
      find.byWidgetPredicate(
        (w) =>
            w is TextField &&
            w.decoration?.labelText ==
                tester.l10n.diskEncryptionPageRecoveryKey,
      ),
      'abcdef',
    );
    await tester.pump();

    await tester.tap(find.text(tester.l10n.diskEncryptionPageCheck));
    await tester.pumpAndSettle();

    expect(
      find.text(tester.l10n.recoveryKeySomethingWentWrongHeader),
      findsOneWidget,
    );
  });

  testWidgets('recovery key is invalid', (tester) async {
    final container = createContainer();
    registerMockDiskEncryptionService(checkRecoveryKey: false);
    await tester.pumpAppWithProviders(
      (_) => const DiskEncryptionPage(),
      container,
    );
    await tester.pumpAndSettle();

    expect(find.text(tester.l10n.diskEncryptionPageCheckKey), findsOneWidget);
    await tester.tap(find.text(tester.l10n.diskEncryptionPageCheckKey));
    await tester.pumpAndSettle();

    await tester.enterText(
      find.byWidgetPredicate(
        (w) =>
            w is TextField &&
            w.decoration?.labelText ==
                tester.l10n.diskEncryptionPageRecoveryKey,
      ),
      'abcdef',
    );
    await tester.pump();

    await tester.tap(find.text(tester.l10n.diskEncryptionPageCheck));
    await tester.pumpAndSettle();

    expect(
      find.text(tester.l10n.recoveryKeySomethingWentWrongHeader),
      findsOneWidget,
    );
  });

  testWidgets('recovery key is invalid', (tester) async {
    final container = createContainer();
    registerMockDiskEncryptionService(authCancelled: true);
    await tester.pumpAppWithProviders(
      (_) => const DiskEncryptionPage(),
      container,
    );
    await tester.pumpAndSettle();

    expect(find.text(tester.l10n.diskEncryptionPageCheckKey), findsOneWidget);
    await tester.tap(find.text(tester.l10n.diskEncryptionPageCheckKey));
    await tester.pumpAndSettle();

    await tester.enterText(
      find.byWidgetPredicate(
        (w) =>
            w is TextField &&
            w.decoration?.labelText ==
                tester.l10n.diskEncryptionPageRecoveryKey,
      ),
      'abcdef',
    );
    await tester.pump();

    await tester.tap(find.text(tester.l10n.diskEncryptionPageCheck));
    await tester.pumpAndSettle();

    expect(
      find.text(tester.l10n.recoveryKeySomethingWentWrongHeader),
      findsNothing,
    );

    // Check button is still enabled.
    final checkButton = find.widgetWithText(
      OutlinedButton,
      tester.l10n.diskEncryptionPageCheck,
    );
    expect(checkButton, findsOneWidget);
    expect(tester.widget<OutlinedButton>(checkButton).enabled, isTrue);
  });

  group('replace recovery key', () {
    final cases = <({String name, bool replaceError})>[
      (name: 'success', replaceError: false),
      (name: 'error', replaceError: true),
    ];

    for (final tc in cases) {
      testWidgets(tc.name, (tester) async {
        final container = createContainer();
        registerMockDiskEncryptionService(replaceError: tc.replaceError);

        await tester.pumpAppWithProviders(
          (_) => const DiskEncryptionPage(),
          container,
        );
        await tester.pumpAndSettle();

        // Open dialog
        expect(
          find.text(tester.l10n.diskEncryptionPageReplaceButton),
          findsOneWidget,
        );
        await tester.tap(
          find.text(tester.l10n.diskEncryptionPageReplaceButton),
        );
        await tester.pumpAndSettle();

        expect(find.text('mock-recovery-key'), findsOneWidget);

        // Checkbox starts unchecked and replace button disabled
        final checkBox = find.byType(YaruCheckButton);
        expect(tester.widget<YaruCheckButton>(checkBox).value, isFalse);

        final replaceButton = find.widgetWithText(
          ElevatedButton,
          tester.l10n.diskEncryptionPageReplaceDialogReplace,
        );
        expect(tester.widget<ElevatedButton>(replaceButton).enabled, isFalse);

        // Tick and submit
        await tester.tap(checkBox);
        await tester.pumpAndSettle();
        expect(tester.widget<YaruCheckButton>(checkBox).value, isTrue);
        expect(tester.widget<ElevatedButton>(replaceButton).enabled, isTrue);

        await tester.tap(replaceButton);
        await tester.pumpAndSettle();

        // Verify outcome
        if (tc.replaceError) {
          expect(
            find.text(tester.l10n.recoveryKeySomethingWentWrongHeader),
            findsOneWidget,
          );
        } else {
          expect(
            find.text(tester.l10n.diskEncryptionPageReplaceDialogSuccessHeader),
            findsOneWidget,
          );
        }
      });
    }
  });

  testWidgets('discard replacement recovery key', (tester) async {
    final container = createContainer();
    registerMockDiskEncryptionService();
    await tester.pumpAppWithProviders(
      (_) => const DiskEncryptionPage(),
      container,
    );
    await tester.pumpAndSettle();

    expect(
      find.text(tester.l10n.diskEncryptionPageReplaceButton),
      findsOneWidget,
    );
    await tester.tap(find.text(tester.l10n.diskEncryptionPageReplaceButton));
    await tester.pumpAndSettle();

    final discardButton = find.widgetWithText(
      OutlinedButton,
      tester.l10n.diskEncryptionPageReplaceDialogDiscard,
    );
    expect(discardButton, findsOneWidget);
    expect(tester.widget<OutlinedButton>(discardButton).enabled, equals(true));

    await tester.tap(discardButton);
    await tester.pumpAndSettle();

    expect(
      find.text(tester.l10n.diskEncryptionPageReplaceButton),
      findsOneWidget,
    );
    expect(discardButton, findsNothing);
  });

  testWidgets('Show recovery key replacement QR code', (tester) async {
    final container = createContainer();
    registerMockDiskEncryptionService();
    await tester.pumpAppWithProviders(
      (_) => const DiskEncryptionPage(),
      container,
    );
    await tester.pumpAndSettle();

    expect(
      find.text(tester.l10n.diskEncryptionPageReplaceButton),
      findsOneWidget,
    );
    await tester.tap(find.text(tester.l10n.diskEncryptionPageReplaceButton));
    await tester.pumpAndSettle();

    final qrCodeButton = find.widgetWithText(
      OutlinedButton,
      tester.l10n.diskEncryptionPageReplaceDialogShowQR,
    );
    expect(qrCodeButton, findsOneWidget);
    expect(tester.widget<OutlinedButton>(qrCodeButton).enabled, equals(true));

    await tester.tap(qrCodeButton);
    await tester.pumpAndSettle();

    final qrCode = find.byType(BarcodeWidget);
    expect(qrCode, findsOneWidget);
    expect(find.text('mock-recovery-key'), findsOneWidget);
  });

  testWidgets('Show recovery key replacement QR code', (tester) async {
    final container = createContainer();
    registerMockDiskEncryptionService();
    await tester.pumpAppWithProviders(
      (_) => const DiskEncryptionPage(),
      container,
    );
    await tester.pumpAndSettle();

    expect(
      find.text(tester.l10n.diskEncryptionPageReplaceButton),
      findsOneWidget,
    );
    await tester.tap(find.text(tester.l10n.diskEncryptionPageReplaceButton));
    await tester.pumpAndSettle();

    final qrCodeButton = find.widgetWithText(
      OutlinedButton,
      tester.l10n.diskEncryptionPageReplaceDialogShowQR,
    );
    expect(qrCodeButton, findsOneWidget);
    expect(tester.widget<OutlinedButton>(qrCodeButton).enabled, equals(true));

    await tester.tap(qrCodeButton);
    await tester.pumpAndSettle();

    final qrCode = find.byType(BarcodeWidget);
    expect(qrCode, findsOneWidget);
    expect(find.text('mock-recovery-key'), findsOneWidget);
  });

  testWidgets('recovery key generation fails', (tester) async {
    final container = createContainer();
    registerMockDiskEncryptionService(generateError: true);
    await tester.pumpAppWithProviders(
      (_) => const DiskEncryptionPage(),
      container,
    );
    await tester.pumpAndSettle();

    expect(
      find.text(tester.l10n.diskEncryptionPageReplaceButton),
      findsOneWidget,
    );
    await tester.tap(find.text(tester.l10n.diskEncryptionPageReplaceButton));
    await tester.pumpAndSettle();

    // Expect everything to be disabled
    final qrCodeButton = find.widgetWithText(
      OutlinedButton,
      tester.l10n.diskEncryptionPageReplaceDialogShowQR,
    );
    expect(qrCodeButton, findsOneWidget);
    expect(tester.widget<OutlinedButton>(qrCodeButton).enabled, equals(false));

    final saveButton = find.widgetWithText(
      OutlinedButton,
      tester.l10n.diskEncryptionPageReplaceDialogSave,
    );
    expect(saveButton, findsOneWidget);
    expect(tester.widget<OutlinedButton>(saveButton).enabled, equals(false));

    final discardButton = find.widgetWithText(
      OutlinedButton,
      tester.l10n.diskEncryptionPageReplaceDialogDiscard,
    );
    expect(discardButton, findsOneWidget);
    expect(tester.widget<OutlinedButton>(discardButton).enabled, equals(false));

    final replaceButton = find.widgetWithText(
      ElevatedButton,
      tester.l10n.diskEncryptionPageReplaceDialogReplace,
    );
    expect(replaceButton, findsOneWidget);
    expect(tester.widget<ElevatedButton>(replaceButton).enabled, equals(false));

    final checkBox = find.byType(YaruCheckButton);
    expect(tester.widget<YaruCheckButton>(checkBox).value, isFalse);
  });

  testWidgets('recovery key generation auth cancelled', (tester) async {
    final container = createContainer();
    registerMockDiskEncryptionService(generateAuthCancelled: true);
    await tester.pumpAppWithProviders(
      (_) => const DiskEncryptionPage(),
      container,
    );
    await tester.pumpAndSettle();

    expect(
      find.text(tester.l10n.diskEncryptionPageReplaceButton),
      findsOneWidget,
    );
    await tester.tap(find.text(tester.l10n.diskEncryptionPageReplaceButton));
    await tester.pumpAndSettle();

    // Dialog should be closed automatically
    expect(
      find.text(tester.l10n.diskEncryptionPageReplaceDialogHeader),
      findsNothing,
    );
    // Should be back to main page
    expect(
      find.text(tester.l10n.diskEncryptionPageReplaceButton),
      findsOneWidget,
    );
  });

  group('save key to file', () {
    final cases = [
      (
        name: 'valid path writes file',
        uri: Uri.file('/home/user/key.txt'),
        expectError: false,
      ),
      (
        name: 'error on restriced path',
        uri: Uri.file('/root/key.txt'),
        expectError: true,
      ),
    ];

    for (final tc in cases) {
      testWidgets(tc.name, (tester) async {
        // Prepare container with mocks
        final memFs = MemoryFileSystem();
        if (!tc.expectError) {
          memFs.directory(p.dirname(tc.uri.path)).createSync(recursive: true);
        }
        final fsOv = fileSystemOverride(memFs);
        final pickerOv =
            filePickerOverride(tc.expectError ? Uri.parse('') : tc.uri);
        final runnerOv = processRunnerOverride({
          p.dirname(tc.uri.path): '/dev/sda1',
        });

        final container = createContainer(
          overrides: [pickerOv, fsOv, runnerOv],
        );
        registerMockDiskEncryptionService();

        // Pump the page
        await tester.pumpAppWithProviders(
          (_) => const DiskEncryptionPage(),
          container,
        );
        await tester.pumpAndSettle();
        expect(
          find.text(tester.l10n.diskEncryptionPageReplaceButton),
          findsOneWidget,
        );
        await tester.tap(
          find.text(tester.l10n.diskEncryptionPageReplaceButton),
        );
        await tester.pumpAndSettle();

        // Click “Save to file”
        final saveBtn = find.text(
          tester.l10n.diskEncryptionPageReplaceDialogSave,
        );
        await tester.tap(saveBtn);
        await tester.pumpAndSettle();

        // Assert
        if (tc.expectError) {
          expect(
            find.text(tester.l10n.recoveryKeyExceptionFilePermissionTitle),
            findsOneWidget,
          );
        } else {
          // verify the in-memory FS got the right content
          final content = memFs.file(tc.uri.path).readAsStringSync();
          expect(content, 'mock-recovery-key');
        }
      });
    }
  });

  // We want the user to still be able to save the recovery key after hitting replace.
  group('save key to file post replace', () {
    final cases = [
      (
        name: 'valid path writes file',
        uri: Uri.file('/home/user/key.txt'),
        expectError: false,
      ),
      (
        name: 'error on restricted path',
        uri: Uri.file('/root/key.txt'),
        expectError: true,
      ),
    ];

    for (final tc in cases) {
      testWidgets(tc.name, (tester) async {
        // Prepare container with mocks
        final memFs = MemoryFileSystem();
        if (!tc.expectError) {
          memFs.directory(p.dirname(tc.uri.path)).createSync(recursive: true);
        }
        final fsOv = fileSystemOverride(memFs);
        final pickerOv =
            filePickerOverride(tc.expectError ? Uri.parse('') : tc.uri);
        final runnerOv = processRunnerOverride({
          p.dirname(tc.uri.path): '/dev/sda1',
        });
        final container = createContainer(
          overrides: [pickerOv, fsOv, runnerOv],
        );
        registerMockDiskEncryptionService();

        // Pump the page
        await tester.pumpAppWithProviders(
          (_) => const DiskEncryptionPage(),
          container,
        );
        await tester.pumpAndSettle();
        expect(
          find.text(tester.l10n.diskEncryptionPageReplaceButton),
          findsOneWidget,
        );
        await tester.tap(
          find.text(tester.l10n.diskEncryptionPageReplaceButton),
        );
        await tester.pumpAndSettle();

        // Go through replace flow
        final checkBox = find.byType(YaruCheckButton);
        expect(tester.widget<YaruCheckButton>(checkBox).value, isFalse);

        final replaceButton = find.widgetWithText(
          ElevatedButton,
          tester.l10n.diskEncryptionPageReplaceDialogReplace,
        );
        expect(tester.widget<ElevatedButton>(replaceButton).enabled, isFalse);
        await tester.tap(checkBox);
        await tester.pumpAndSettle();
        expect(tester.widget<YaruCheckButton>(checkBox).value, isTrue);
        expect(tester.widget<ElevatedButton>(replaceButton).enabled, isTrue);
        await tester.tap(replaceButton);
        await tester.pumpAndSettle();
        expect(
          find.text(tester.l10n.diskEncryptionPageReplaceDialogSuccessHeader),
          findsOneWidget,
        );

        // Click “Save to file”
        final saveBtn = find.text(
          tester.l10n.diskEncryptionPageReplaceDialogSave,
        );
        await tester.tap(saveBtn);
        await tester.pumpAndSettle();

        // Assert
        if (tc.expectError) {
          expect(
            find.text(tester.l10n.recoveryKeyExceptionFilePermissionTitle),
            findsOneWidget,
          );
          expect(
            find.text(tester.l10n.diskEncryptionPageReplaceDialogSuccessHeader),
            findsNothing,
          );
        } else {
          // verify the in-memory FS got the right content
          final content = memFs.file(tc.uri.path).readAsStringSync();
          expect(content, 'mock-recovery-key');
          expect(
            find.text(tester.l10n.diskEncryptionPageReplaceDialogSuccessHeader),
            findsOneWidget,
          );
        }
      });
    }
  });

  testWidgets('change passphrase - show toggles visibility', (tester) async {
    final container = createContainer();
    registerMockDiskEncryptionService();
    await tester.pumpAppWithProviders(
      (_) => const DiskEncryptionPage(),
      container,
    );
    await tester.pumpAndSettle();

    expect(find.text(tester.l10n.recoveryKeyPinButton), findsOneWidget);
    await tester.tap(find.text(tester.l10n.recoveryKeyPinButton));
    await tester.pumpAndSettle();

    // Find Show button
    final showButtons = find.text(tester.l10n.recoveryKeyPassphraseShow);
    expect(showButtons, findsOneWidget);

    // Find the text fields and enter text
    final textFields = find.byType(TextField);
    expect(textFields, findsNWidgets(3));

    await tester.enterText(textFields.at(0), '1234');
    await tester.enterText(textFields.at(1), '5678');
    await tester.enterText(textFields.at(2), '5678');
    await tester.pump();

    // Verify text is obscured initially
    expect(tester.widget<TextField>(textFields.at(0)).obscureText, isTrue);
    expect(tester.widget<TextField>(textFields.at(1)).obscureText, isTrue);
    expect(tester.widget<TextField>(textFields.at(2)).obscureText, isTrue);

    // Tap the first show button
    await tester.tap(showButtons.first);
    await tester.pumpAndSettle();

    // Verify text is now not obscured
    expect(tester.widget<TextField>(textFields.at(0)).obscureText, isFalse);
    expect(tester.widget<TextField>(textFields.at(1)).obscureText, isFalse);
    expect(tester.widget<TextField>(textFields.at(2)).obscureText, isFalse);

    // Verify buttons now show 'Hide' instead of 'Show'
    final hideButton = find.text(tester.l10n.recoveryKeyPassphraseHide);
    expect(hideButton, findsOneWidget);
    expect(find.text(tester.l10n.recoveryKeyPassphraseShow), findsNothing);
  });

  group('change auth - submit disabled when new and confirm do not match', () {
    final cases = [
      (name: 'Pin', authMode: AuthMode.pin),
      (name: 'passphrase', authMode: AuthMode.passphrase),
    ];

    for (final tc in cases) {
      testWidgets(tc.name, (tester) async {
        final container = createContainer();
        registerMockDiskEncryptionService(authMode: tc.authMode);
        await tester.pumpAppWithProviders(
          (_) => const DiskEncryptionPage(),
          container,
        );
        await tester.pumpAndSettle();

        // Open change dialog based on auth mode
        final buttonText = tc.authMode == AuthMode.pin
            ? tester.l10n.recoveryKeyPinButton
            : tester.l10n.recoveryKeyPassphraseButton;

        expect(find.text(buttonText), findsOneWidget);
        await tester.tap(find.text(buttonText));
        await tester.pumpAndSettle();

        // Find the text fields and change button
        final textFields = find.byType(TextField);
        expect(textFields, findsNWidgets(3));

        final changeButton = find.widgetWithText(
          ElevatedButton,
          tester.l10n.recoveryKeyPassphraseChange,
        );
        expect(changeButton, findsOneWidget);

        // Initially button should be disabled (no input)
        expect(tester.widget<ElevatedButton>(changeButton).enabled, isFalse);

        // Enter valid current auth and valid new auth, but mismatched confirm
        if (tc.authMode == AuthMode.pin) {
          await tester.enterText(textFields.at(0), '1234');
          await tester.enterText(textFields.at(1), '5678');
          await tester.enterText(textFields.at(2), '9999');
        } else {
          await tester.enterText(textFields.at(0), 'currentpass');
          await tester.enterText(textFields.at(1), 'newpass');
          await tester.enterText(textFields.at(2), 'different');
        }
        await tester.pumpAndSettle(debounceDelay);

        // Button should still be disabled due to validation error
        expect(tester.widget<ElevatedButton>(changeButton).enabled, isFalse);

        // Check that appropriate mismatch error message is visible
        final expectedError = tc.authMode == AuthMode.pin
            ? tester.l10n.recoveryKeyPinConfirmError
            : tester.l10n.recoveryKeyPassphraseConfirmError;
        expect(find.text(expectedError), findsOneWidget);
      });
    }
  });

  group('change auth - entropy hinting', () {
    final cases = [
      (name: 'Pin', authMode: AuthMode.pin),
      (name: 'passphrase', authMode: AuthMode.passphrase),
    ];

    for (final tc in cases) {
      testWidgets(tc.name, (tester) async {
        final container = createContainer();
        registerMockDiskEncryptionService(authMode: tc.authMode);
        await tester.pumpAppWithProviders(
          (_) => const DiskEncryptionPage(),
          container,
        );
        await tester.pumpAndSettle();

        // Open change dialog based on auth mode
        final buttonText = tc.authMode == AuthMode.pin
            ? tester.l10n.recoveryKeyPinButton
            : tester.l10n.recoveryKeyPassphraseButton;

        expect(find.text(buttonText), findsOneWidget);
        await tester.tap(find.text(buttonText));
        await tester.pumpAndSettle();

        // Find the text fields and change button
        final textFields = find.byType(TextField);
        expect(textFields, findsNWidgets(3));

        final changeButton = find.widgetWithText(
          ElevatedButton,
          tester.l10n.recoveryKeyPassphraseChange,
        );
        expect(changeButton, findsOneWidget);

        // Initially button should be disabled (no input)
        expect(tester.widget<ElevatedButton>(changeButton).enabled, isFalse);

        // Enter auth that is too short
        if (tc.authMode == AuthMode.pin) {
          await tester.enterText(textFields.at(0), '1234');
          await tester.enterText(textFields.at(1), '321');
          await tester.enterText(textFields.at(2), '321');
        } else {
          await tester.enterText(textFields.at(0), 'currentpass');
          await tester.enterText(textFields.at(1), 'new');
          await tester.enterText(textFields.at(2), 'new');
        }
        await tester.pumpAndSettle(debounceDelay);

        // Button should still be disabled due to validation error
        expect(tester.widget<ElevatedButton>(changeButton).enabled, isFalse);

        // Check that we have a below min error hint
        final expectedError = tc.authMode == AuthMode.pin
            ? tester.l10n.recoveryKeyPinEntropyBelowMin
            : tester.l10n.recoveryKeyPassphraseEntropyBelowMin;
        expect(find.text(expectedError), findsOneWidget);

        // Enter auth that is at min entropy threshold
        if (tc.authMode == AuthMode.pin) {
          await tester.enterText(textFields.at(1), '3210');
          await tester.enterText(textFields.at(2), '3210');
        } else {
          await tester.enterText(textFields.at(1), 'newp');
          await tester.enterText(textFields.at(2), 'newp');
        }
        await tester.pumpAndSettle(debounceDelay);

        // Button should be active
        expect(tester.widget<ElevatedButton>(changeButton).enabled, isTrue);

        // Check that we have a below optimal hint
        final expectedBelowOptimal = tc.authMode == AuthMode.pin
            ? tester.l10n.recoveryKeyPinEntropyBelowOptimal
            : tester.l10n.recoveryKeyPassphraseEntropyBelowOptimal;
        expect(find.text(expectedBelowOptimal), findsOneWidget);

        // Enter auth that is at opimal entropy threshold
        if (tc.authMode == AuthMode.pin) {
          await tester.enterText(textFields.at(1), '321098');
          await tester.enterText(textFields.at(2), '321098');
        } else {
          await tester.enterText(textFields.at(1), 'newpas');
          await tester.enterText(textFields.at(2), 'newpas');
        }
        await tester.pumpAndSettle(debounceDelay);

        // Button should still be active
        expect(tester.widget<ElevatedButton>(changeButton).enabled, isTrue);

        // Check that we have optimal hint
        final expectedOptimal = tc.authMode == AuthMode.pin
            ? tester.l10n.recoveryKeyPinEntropyOptimal
            : tester.l10n.recoveryKeyPassphraseEntropyOptimal;
        expect(find.text(expectedOptimal), findsOneWidget);
      });
    }
  });

  testWidgets('change auth - snapd errors are fatal', (tester) async {
    final container = createContainer();
    registerMockDiskEncryptionService(entropyCheckError: true);
    await tester.pumpAppWithProviders(
      (_) => const DiskEncryptionPage(),
      container,
    );
    await tester.pumpAndSettle();

    expect(find.text(tester.l10n.recoveryKeyPinButton), findsOneWidget);
    await tester.tap(find.text(tester.l10n.recoveryKeyPinButton));
    await tester.pumpAndSettle(debounceDelay);

    // Find new auth text field and enter text
    final textFields = find.byType(TextField);
    expect(textFields, findsNWidgets(3));

    await tester.enterText(textFields.at(1), '5678');
    await tester.pumpAndSettle(debounceDelay);

    // Find the snapd error header
    expect(
      find.text(tester.l10n.recoveryKeySomethingWentWrongHeader),
      findsOneWidget,
    );

    // All text fields are disabled on a fatal error
    for (var i = 0; i < 3; i++) {
      final textField = tester.widget<TextField>(textFields.at(i));
      expect(textField.enabled, isFalse);
    }

    // Submit button is disabled
    final changeButton = find.widgetWithText(
      ElevatedButton,
      tester.l10n.recoveryKeyPassphraseChange,
    );
    expect(changeButton, findsOneWidget);
    expect(tester.widget<ElevatedButton>(changeButton).enabled, isFalse);
  });

  group('change auth - submit with valid inputs', () {
    final cases = [
      (
        name: 'Pin success',
        authMode: AuthMode.pin,
        changePinPassphraseError: false,
      ),
      (
        name: 'Pin failure',
        authMode: AuthMode.pin,
        changePinPassphraseError: true,
      ),
      (
        name: 'passphrase success',
        authMode: AuthMode.passphrase,
        changePinPassphraseError: false,
      ),
      (
        name: 'passphrase failure',
        authMode: AuthMode.passphrase,
        changePinPassphraseError: true,
      ),
    ];

    for (final tc in cases) {
      testWidgets(tc.name, (tester) async {
        final container = createContainer();
        registerMockDiskEncryptionService(
          authMode: tc.authMode,
          changePinPassphraseError: tc.changePinPassphraseError,
        );
        await tester.pumpAppWithProviders(
          (_) => const DiskEncryptionPage(),
          container,
        );
        await tester.pumpAndSettle();

        // Open change dialog based on auth mode
        final buttonText = tc.authMode == AuthMode.pin
            ? tester.l10n.recoveryKeyPinButton
            : tester.l10n.recoveryKeyPassphraseButton;

        expect(find.text(buttonText), findsOneWidget);
        await tester.tap(find.text(buttonText));
        await tester.pumpAndSettle();

        // Find the text fields and change button
        final textFields = find.byType(TextField);
        expect(textFields, findsNWidgets(3));

        final changeButton = find.widgetWithText(
          ElevatedButton,
          tester.l10n.recoveryKeyPassphraseChange,
        );
        expect(changeButton, findsOneWidget);

        // Initially button should be disabled (no input)
        expect(tester.widget<ElevatedButton>(changeButton).enabled, isFalse);

        // Enter valid inputs for all fields
        if (tc.authMode == AuthMode.pin) {
          await tester.enterText(textFields.at(0), '1234');
          await tester.enterText(textFields.at(1), '5678');
          await tester.enterText(textFields.at(2), '5678');
        } else {
          await tester.enterText(textFields.at(0), 'currentpass');
          await tester.enterText(textFields.at(1), 'newpass');
          await tester.enterText(textFields.at(2), 'newpass');
        }
        await tester.pumpAndSettle(debounceDelay);

        // Button should now be enabled with valid inputs
        expect(tester.widget<ElevatedButton>(changeButton).enabled, isTrue);

        // Submit the form
        await tester.tap(changeButton);
        await tester.pumpAndSettle(debounceDelay);

        // Check the result based on success/failure
        if (tc.changePinPassphraseError) {
          // Should show error message
          expect(
            find.text(tester.l10n.recoveryKeySomethingWentWrongHeader),
            findsOneWidget,
          );
          expect(
            find.text('Exception: Mock change PIN/passphrase error'),
            findsOneWidget,
          );
          expect(
            find.textContaining('TpmFdeOperationException'),
            findsNothing,
          );

          // Fields should remain enabled on error (so user can retry)
          for (var i = 0; i < 3; i++) {
            final textField = tester.widget<TextField>(textFields.at(i));
            expect(textField.enabled, isTrue);
          }
        } else {
          // Should show success message based on auth mode
          final expectedSuccess = tc.authMode == AuthMode.pin
              ? tester.l10n.recoveryKeyPassphrasePinSuccessHeader
              : tester.l10n.recoveryKeyPassphrasePassphraseSuccessHeader;
          expect(find.text(expectedSuccess), findsOneWidget);

          // All fields should be disabled on success
          for (var i = 0; i < 3; i++) {
            final textField = tester.widget<TextField>(textFields.at(i));
            expect(textField.enabled, isFalse);
          }
        }
        // Submit button is disabled either way
        expect(tester.widget<ElevatedButton>(changeButton).enabled, isFalse);
      });
    }
  });

  testWidgets('change auth - auth cancelled preserves input with no error',
      (tester) async {
    final container = createContainer();
    registerMockDiskEncryptionService(
      changePinPassphraseSnapdAuthErrorKind: SnapdAuthErrorKind.authCancelled,
    );
    await tester.pumpAppWithProviders(
      (_) => const DiskEncryptionPage(),
      container,
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text(tester.l10n.recoveryKeyPinButton));
    await tester.pumpAndSettle();

    final textFields = find.byType(TextField);
    await tester.enterText(textFields.at(0), '1234');
    await tester.enterText(textFields.at(1), '5678');
    await tester.enterText(textFields.at(2), '5678');
    await tester.pumpAndSettle(debounceDelay);

    await tester.tap(
      find.widgetWithText(
        ElevatedButton,
        tester.l10n.recoveryKeyPassphraseChange,
      ),
    );
    await tester.pumpAndSettle(debounceDelay);

    expect(
      find.text(tester.l10n.recoveryKeySomethingWentWrongHeader),
      findsNothing,
    );
    expect(find.byType(TextField), findsNWidgets(3));
    expect(tester.widget<TextField>(textFields.at(0)).controller?.text, '1234');
    expect(tester.widget<TextField>(textFields.at(1)).controller?.text, '5678');
    expect(tester.widget<TextField>(textFields.at(2)).controller?.text, '5678');
  });

  group('change auth - input filtering validation', () {
    final cases = [
      (name: 'Pin', authMode: AuthMode.pin),
      (name: 'passphrase', authMode: AuthMode.passphrase),
    ];

    for (final tc in cases) {
      testWidgets(tc.name, (tester) async {
        final container = createContainer();
        registerMockDiskEncryptionService(authMode: tc.authMode);
        await tester.pumpAppWithProviders(
          (_) => const DiskEncryptionPage(),
          container,
        );
        await tester.pumpAndSettle();

        // Open change dialog based on auth mode
        final buttonText = tc.authMode == AuthMode.pin
            ? tester.l10n.recoveryKeyPinButton
            : tester.l10n.recoveryKeyPassphraseButton;

        expect(find.text(buttonText), findsOneWidget);
        await tester.tap(find.text(buttonText));
        await tester.pumpAndSettle();

        // Find the text fields
        final textFields = find.byType(TextField);
        expect(textFields, findsNWidgets(3));

        // Test input filtering by entering mixed alphanumeric text
        const mixedInput = 'a1b2c3d4';

        // Enter mixed text in all three fields
        await tester.enterText(textFields.at(0), mixedInput);
        await tester.enterText(textFields.at(1), mixedInput);
        await tester.enterText(textFields.at(2), mixedInput);
        await tester.pumpAndSettle(debounceDelay);

        // Check the actual text in the controllers based on auth mode
        final expectedText = tc.authMode == AuthMode.pin ? '1234' : mixedInput;

        // Verify filtering behavior in all text fields
        for (var i = 0; i < 3; i++) {
          final textField = tester.widget<TextField>(textFields.at(i));
          expect(textField.controller?.text, expectedText);
        }
      });
    }
  });

  group('TPM authentication error handling', () {
    testWidgets('storage encryption status parse error', (tester) async {
      final container = createContainer();
      registerMockDiskEncryptionService(
        storageEncryptionError: ArgumentError('Unknown enum value'),
      );
      await tester.pumpAppWithProviders(
        (_) => const DiskEncryptionPage(),
        container,
      );
      await tester.pumpAndSettle();

      expect(
        find.text(
          tester.l10n.diskEncryptionPageErrorFailedToRetrieveStatusHeader,
        ),
        findsOneWidget,
      );
      expect(
        find.text(
          tester.l10n.diskEncryptionPageErrorFailedToRetrieveStatusBody,
        ),
        findsOneWidget,
      );
    });

    final cases = [
      (
        name: '404 error from enumerate keyslots API',
        authMode: AuthMode.pin,
        enumerateKeySlots404Error: true,
        enumerateKeySlots403Error: false,
        enumerateKeySlotsFailure: false,
        missingDefaultKeySlot: false,
        invalidTpmPlatformName: false,
        authModeMismatch: false,
        storageEncryptionStatus: SnapdStorageEncryptionStatus.active,
      ),
      (
        name: 'general failure from enumerate keyslots endpoint',
        authMode: AuthMode.pin,
        enumerateKeySlots404Error: false,
        enumerateKeySlots403Error: false,
        enumerateKeySlotsFailure: true,
        missingDefaultKeySlot: false,
        invalidTpmPlatformName: false,
        authModeMismatch: false,
        storageEncryptionStatus: SnapdStorageEncryptionStatus.active,
      ),
      (
        name: 'Status banners shown - authmode none',
        authMode: AuthMode.none,
        enumerateKeySlots404Error: false,
        enumerateKeySlots403Error: false,
        enumerateKeySlotsFailure: false,
        missingDefaultKeySlot: false,
        invalidTpmPlatformName: false,
        authModeMismatch: false,
        storageEncryptionStatus: SnapdStorageEncryptionStatus.active,
      ),
      (
        name: 'Status banners shown - authmode PIN',
        authMode: AuthMode.pin,
        enumerateKeySlots404Error: false,
        enumerateKeySlots403Error: false,
        enumerateKeySlotsFailure: false,
        missingDefaultKeySlot: false,
        invalidTpmPlatformName: false,
        authModeMismatch: false,
        storageEncryptionStatus: SnapdStorageEncryptionStatus.active,
      ),
      (
        name: 'Status banners shown - authmode passphrase',
        authMode: AuthMode.passphrase,
        enumerateKeySlots404Error: false,
        enumerateKeySlots403Error: false,
        enumerateKeySlotsFailure: false,
        missingDefaultKeySlot: false,
        invalidTpmPlatformName: false,
        authModeMismatch: false,
        storageEncryptionStatus: SnapdStorageEncryptionStatus.active,
      ),
      (
        name: 'storage encryption status failed',
        authMode: AuthMode.pin,
        enumerateKeySlots404Error: false,
        enumerateKeySlots403Error: false,
        enumerateKeySlotsFailure: false,
        missingDefaultKeySlot: false,
        invalidTpmPlatformName: false,
        authModeMismatch: false,
        storageEncryptionStatus: SnapdStorageEncryptionStatus.failed,
      ),
      (
        name: 'storage encryption status degraded - success',
        authMode: AuthMode.pin,
        enumerateKeySlots404Error: false,
        enumerateKeySlots403Error: false,
        enumerateKeySlotsFailure: false,
        missingDefaultKeySlot: false,
        invalidTpmPlatformName: false,
        authModeMismatch: false,
        storageEncryptionStatus: SnapdStorageEncryptionStatus.degraded,
      ),
      (
        name: 'storage encryption status recovery - success',
        authMode: AuthMode.pin,
        enumerateKeySlots404Error: false,
        enumerateKeySlots403Error: false,
        enumerateKeySlotsFailure: false,
        missingDefaultKeySlot: false,
        invalidTpmPlatformName: false,
        authModeMismatch: false,
        storageEncryptionStatus: SnapdStorageEncryptionStatus.recovery,
      ),
      (
        name: 'storage encryption status indeterminate - error after retries',
        authMode: AuthMode.pin,
        enumerateKeySlots404Error: false,
        enumerateKeySlots403Error: false,
        enumerateKeySlotsFailure: false,
        missingDefaultKeySlot: false,
        invalidTpmPlatformName: false,
        authModeMismatch: false,
        storageEncryptionStatus: SnapdStorageEncryptionStatus.indeterminate,
      ),
      (
        name:
            '403 error from enumerate keyslots API (snap-fde-control interface)',
        authMode: AuthMode.pin,
        enumerateKeySlots404Error: false,
        enumerateKeySlots403Error: true,
        enumerateKeySlotsFailure: false,
        missingDefaultKeySlot: false,
        invalidTpmPlatformName: false,
        authModeMismatch: false,
        storageEncryptionStatus: SnapdStorageEncryptionStatus.active,
      ),
      (
        name: 'missing default keyslot',
        authMode: AuthMode.pin,
        enumerateKeySlots404Error: false,
        enumerateKeySlots403Error: false,
        enumerateKeySlotsFailure: false,
        missingDefaultKeySlot: true,
        invalidTpmPlatformName: false,
        authModeMismatch: false,
        storageEncryptionStatus: SnapdStorageEncryptionStatus.active,
      ),
    ];

    for (final tc in cases) {
      testWidgets(tc.name, (tester) async {
        final prevMaxRetry = TpmAuthenticationModel.maxRetryDuration;
        final prevInitialDelay = TpmAuthenticationModel.initialRetryDelay;
        TpmAuthenticationModel.maxRetryDuration = Duration.zero;
        TpmAuthenticationModel.initialRetryDelay = Duration.zero;
        addTearDown(() {
          TpmAuthenticationModel.maxRetryDuration = prevMaxRetry;
          TpmAuthenticationModel.initialRetryDelay = prevInitialDelay;
        });
        final container = createContainer();
        registerMockDiskEncryptionService(
          enumerateKeySlots404Error: tc.enumerateKeySlots404Error,
          enumerateKeySlots403Error: tc.enumerateKeySlots403Error,
          enumerateKeySlotsFailure: tc.enumerateKeySlotsFailure,
          missingDefaultKeySlot: tc.missingDefaultKeySlot,
          invalidTpmPlatformName: tc.invalidTpmPlatformName,
          authMode: tc.authMode,
          authModeMismatch: tc.authModeMismatch,
          storageEncryptionStatus: tc.storageEncryptionStatus,
        );
        await tester.pumpAppWithProviders(
          (_) => const DiskEncryptionPage(),
          container,
        );
        await tester.pumpAndSettle();

        // Check if this is a happy path (no errors)
        final isHappyPath = !tc.enumerateKeySlots404Error &&
            !tc.enumerateKeySlots403Error &&
            !tc.enumerateKeySlotsFailure &&
            !tc.missingDefaultKeySlot &&
            tc.storageEncryptionStatus != SnapdStorageEncryptionStatus.failed &&
            tc.storageEncryptionStatus !=
                SnapdStorageEncryptionStatus.indeterminate;

        if (isHappyPath) {
          // Verify TPM enabled message is always shown in happy path
          expect(
            find.text(tester.l10n.recoveryKeyTPMEnabled),
            findsOneWidget,
          );

          // Verify auth mode specific message based on auth mode
          switch (tc.authMode) {
            case AuthMode.none:
              // For none mode, no additional auth text should be shown
              expect(
                find.text(tester.l10n.recoveryKeyPinEnabled),
                findsNothing,
              );
              expect(
                find.text(tester.l10n.recoveryKeyPassphraseEnabled),
                findsNothing,
              );
              break;
            case AuthMode.pin:
              expect(
                find.text(tester.l10n.recoveryKeyPinEnabled),
                findsOneWidget,
              );
              break;
            case AuthMode.passphrase:
              expect(
                find.text(
                  tester.l10n.recoveryKeyPassphraseEnabled,
                ),
                findsOneWidget,
              );
              break;
          }
        } else {
          // Verify the expected error message is displayed based on the error type
          if (tc.enumerateKeySlots404Error) {
            expect(
              find.text(
                tester.l10n.diskEncryptionPageErrorUnsupportedSnapdHeader,
              ),
              findsOneWidget,
            );
            expect(
              find.text(
                tester.l10n.diskEncryptionPageErrorUnsupportedSnapdBody,
              ),
              findsOneWidget,
            );
          } else if (tc.enumerateKeySlots403Error) {
            expect(
              find.text(
                tester
                    .l10n.diskEncryptionPageErrorUnconnectedSnapInterfaceHeader,
              ),
              findsOneWidget,
            );
            expect(
              find.byWidgetPredicate(
                (widget) =>
                    widget is RichText &&
                    widget.text.toPlainText().contains(
                          tester.l10n
                              .diskEncryptionPageErrorUnconnectedSnapInterfaceBody,
                        ),
              ),
              findsOneWidget,
            );
          } else if (tc.enumerateKeySlotsFailure ||
              tc.storageEncryptionStatus ==
                  SnapdStorageEncryptionStatus.failed ||
              tc.storageEncryptionStatus ==
                  SnapdStorageEncryptionStatus.indeterminate) {
            expect(
              find.text(
                tester.l10n.diskEncryptionPageErrorFailedToRetrieveStatusHeader,
              ),
              findsOneWidget,
            );
            expect(
              find.text(
                tester.l10n.diskEncryptionPageErrorFailedToRetrieveStatusBody,
              ),
              findsOneWidget,
            );
          } else if (tc.missingDefaultKeySlot) {
            expect(
              find.text(
                tester.l10n.diskEncryptionPageErrorFailedToRetrieveStatusHeader,
              ),
              findsOneWidget,
            );
            expect(
              find.text(
                tester.l10n.diskEncryptionPageErrorUnsupportedStateBody,
              ),
              findsOneWidget,
            );
          }
        }
      });
    }
  });

  group('classic disk encryption status', () {
    testWidgets('shows encrypted system drive with LUKS details',
        (tester) async {
      registerMockDiskEncryptionService(
        storageEncryptionStatus: SnapdStorageEncryptionStatus.inactive,
        systemDiskEncryptionStatus: const SystemDiskEncryptionStatus.encrypted(
          device: '/dev/mapper/dm_crypt-0',
          backingDevice: '/dev/nvme0n1p3',
        ),
      );
      await tester.pumpAppWithProviders(
        (_) => const DiskEncryptionPage(),
        createContainer(),
      );
      await tester.pumpAndSettle();

      expect(
        find.text(tester.l10n.diskEncryptionPageLuksEnabledTitle),
        findsOneWidget,
      );
      expect(
        find.text(
          tester.l10n.diskEncryptionPageLuksEnabledBody('/dev/nvme0n1p3'),
        ),
        findsOneWidget,
      );
      expect(
        find.text(tester.l10n.diskEncryptionPageLuksEnabledInfoTitle),
        findsOneWidget,
      );
      expect(
        find.text(tester.l10n.diskEncryptionPageLuksEnabledInfoBody),
        findsOneWidget,
      );
      expect(find.text(tester.l10n.recoveryKeyTPMEnabled), findsNothing);
      expect(find.text(tester.l10n.diskEncryptionPageCheckKey), findsNothing);
      expect(
        find.text(tester.l10n.diskEncryptionPageAddPinButton),
        findsNothing,
      );
    });

    testWidgets('shows unencrypted system drive', (tester) async {
      registerMockDiskEncryptionService(
        storageEncryptionStatus: SnapdStorageEncryptionStatus.inactive,
        systemDiskEncryptionStatus:
            const SystemDiskEncryptionStatus.notEncrypted(
          device: '/dev/nvme0n1p2',
        ),
      );
      await tester.pumpAppWithProviders(
        (_) => const DiskEncryptionPage(),
        createContainer(),
      );
      await tester.pumpAndSettle();

      expect(
        find.text(tester.l10n.diskEncryptionPageNotEncryptedTitle),
        findsOneWidget,
      );
      expect(
        find.text(
          tester.l10n.diskEncryptionPageNotEncryptedBody('/dev/nvme0n1p2'),
        ),
        findsOneWidget,
      );
      expect(find.text(tester.l10n.recoveryKeyTPMEnabled), findsNothing);
      expect(find.text(tester.l10n.diskEncryptionPageCheckKey), findsNothing);
    });

    testWidgets('shows unknown status when detection fails', (tester) async {
      registerMockDiskEncryptionService(
        storageEncryptionStatus: SnapdStorageEncryptionStatus.inactive,
        systemDiskEncryptionStatus: const SystemDiskEncryptionStatus.unknown(),
      );
      await tester.pumpAppWithProviders(
        (_) => const DiskEncryptionPage(),
        createContainer(),
      );
      await tester.pumpAndSettle();

      expect(
        find.text(tester.l10n.diskEncryptionPageUnknownTitle),
        findsOneWidget,
      );
      expect(
        find.text(tester.l10n.diskEncryptionPageUnknownBody),
        findsOneWidget,
      );
    });

    testWidgets('shows unknown status when service throws', (tester) async {
      registerMockDiskEncryptionService(
        storageEncryptionStatus: SnapdStorageEncryptionStatus.inactive,
        systemDiskEncryptionError: Exception('udisks unavailable'),
      );
      await tester.pumpAppWithProviders(
        (_) => const DiskEncryptionPage(),
        createContainer(),
      );
      await tester.pumpAndSettle();

      expect(
        find.text(tester.l10n.diskEncryptionPageUnknownTitle),
        findsOneWidget,
      );
      expect(
        find.text(tester.l10n.diskEncryptionPageUnknownBody),
        findsOneWidget,
      );
    });
  });

  group('add auth mode - show toggles visibility', () {
    final cases = [
      (name: 'Pin', authMode: AuthMode.pin),
      (name: 'Passphrase', authMode: AuthMode.passphrase),
    ];

    for (final tc in cases) {
      testWidgets(tc.name, (tester) async {
        final container = createContainer();
        registerMockDiskEncryptionService(authMode: AuthMode.none);
        await tester.pumpAppWithProviders(
          (_) => const DiskEncryptionPage(),
          container,
        );
        await tester.pumpAndSettle();

        // Find and tap the appropriate add button
        final buttonText = tc.authMode == AuthMode.pin
            ? tester.l10n.diskEncryptionPageAddPinButton
            : tester.l10n.diskEncryptionPageAddPassphraseButton;

        expect(find.text(buttonText), findsOneWidget);
        await tester.tap(find.text(buttonText));
        await tester.pumpAndSettle();

        // Find Show button
        final showButtons = find.text(tester.l10n.recoveryKeyPassphraseShow);
        expect(showButtons, findsOneWidget);

        // Find the text fields and enter text
        final textFields = find.byType(TextField);
        expect(textFields, findsNWidgets(2));

        await tester.enterText(textFields.at(0), '5678');
        await tester.enterText(textFields.at(1), '5678');
        await tester.pump();

        // Verify text is obscured initially
        expect(tester.widget<TextField>(textFields.at(0)).obscureText, isTrue);
        expect(tester.widget<TextField>(textFields.at(1)).obscureText, isTrue);

        // Tap the show button
        await tester.tap(showButtons.first);
        await tester.pumpAndSettle();

        // Verify text is now not obscured
        expect(tester.widget<TextField>(textFields.at(0)).obscureText, isFalse);
        expect(tester.widget<TextField>(textFields.at(1)).obscureText, isFalse);

        // Verify buttons now show 'Hide' instead of 'Show'
        final hideButton = find.text(tester.l10n.recoveryKeyPassphraseHide);
        expect(hideButton, findsOneWidget);
        expect(find.text(tester.l10n.recoveryKeyPassphraseShow), findsNothing);
      });
    }
  });

  group('add auth mode - submit disabled when new and confirm do not match',
      () {
    final cases = [
      (name: 'Pin', authMode: AuthMode.pin),
      (name: 'Passphrase', authMode: AuthMode.passphrase),
    ];

    for (final tc in cases) {
      testWidgets(tc.name, (tester) async {
        final container = createContainer();
        registerMockDiskEncryptionService(authMode: AuthMode.none);
        await tester.pumpAppWithProviders(
          (_) => const DiskEncryptionPage(),
          container,
        );
        await tester.pumpAndSettle();

        // Open add dialog based on auth mode
        final buttonText = tc.authMode == AuthMode.pin
            ? tester.l10n.diskEncryptionPageAddPinButton
            : tester.l10n.diskEncryptionPageAddPassphraseButton;

        expect(find.text(buttonText), findsOneWidget);
        await tester.tap(find.text(buttonText));
        await tester.pumpAndSettle();

        // Find the text fields and save button
        final textFields = find.byType(TextField);
        expect(textFields, findsNWidgets(2));

        final saveButton = find.widgetWithText(
          ElevatedButton,
          tester.l10n.diskEncryptionPageAddPinDialogSaveButton,
        );
        expect(saveButton, findsOneWidget);

        // Initially button should be disabled (no input)
        expect(tester.widget<ElevatedButton>(saveButton).enabled, isFalse);

        // Enter valid new auth, but mismatched confirm
        if (tc.authMode == AuthMode.pin) {
          await tester.enterText(textFields.at(0), '5678');
          await tester.enterText(textFields.at(1), '9999');
        } else {
          await tester.enterText(textFields.at(0), 'newpass');
          await tester.enterText(textFields.at(1), 'different');
        }
        await tester.pumpAndSettle(debounceDelay);

        // Button should still be disabled due to validation error
        expect(tester.widget<ElevatedButton>(saveButton).enabled, isFalse);

        // Check that appropriate mismatch error message is visible
        final expectedError = tc.authMode == AuthMode.pin
            ? tester.l10n.recoveryKeyPinConfirmError
            : tester.l10n.recoveryKeyPassphraseConfirmError;
        expect(find.text(expectedError), findsOneWidget);
      });
    }
  });

  group('add auth mode - entropy hinting', () {
    final cases = [
      (name: 'Pin', authMode: AuthMode.pin),
      (name: 'Passphrase', authMode: AuthMode.passphrase),
    ];

    for (final tc in cases) {
      testWidgets(tc.name, (tester) async {
        final container = createContainer();
        registerMockDiskEncryptionService(authMode: AuthMode.none);
        await tester.pumpAppWithProviders(
          (_) => const DiskEncryptionPage(),
          container,
        );
        await tester.pumpAndSettle();

        // Open add dialog based on auth mode
        final buttonText = tc.authMode == AuthMode.pin
            ? tester.l10n.diskEncryptionPageAddPinButton
            : tester.l10n.diskEncryptionPageAddPassphraseButton;

        expect(find.text(buttonText), findsOneWidget);
        await tester.tap(find.text(buttonText));
        await tester.pumpAndSettle();

        // Find the text fields and save button
        final textFields = find.byType(TextField);
        expect(textFields, findsNWidgets(2));

        final saveButton = find.widgetWithText(
          ElevatedButton,
          tester.l10n.diskEncryptionPageAddPinDialogSaveButton,
        );
        expect(saveButton, findsOneWidget);

        // Initially button should be disabled (no input)
        expect(tester.widget<ElevatedButton>(saveButton).enabled, isFalse);

        // Enter auth that is too short
        if (tc.authMode == AuthMode.pin) {
          await tester.enterText(textFields.at(0), '321');
          await tester.enterText(textFields.at(1), '321');
        } else {
          await tester.enterText(textFields.at(0), 'new');
          await tester.enterText(textFields.at(1), 'new');
        }
        await tester.pumpAndSettle(debounceDelay);

        // Button should still be disabled due to validation error
        expect(tester.widget<ElevatedButton>(saveButton).enabled, isFalse);

        // Check that we have a below min error hint
        final expectedError = tc.authMode == AuthMode.pin
            ? tester.l10n.recoveryKeyPinEntropyBelowMin
            : tester.l10n.recoveryKeyPassphraseEntropyBelowMin;
        expect(find.text(expectedError), findsOneWidget);

        // Enter auth that is at min entropy threshold
        if (tc.authMode == AuthMode.pin) {
          await tester.enterText(textFields.at(0), '3210');
          await tester.enterText(textFields.at(1), '3210');
        } else {
          await tester.enterText(textFields.at(0), 'newp');
          await tester.enterText(textFields.at(1), 'newp');
        }
        await tester.pumpAndSettle(debounceDelay);

        // Button should be active
        expect(tester.widget<ElevatedButton>(saveButton).enabled, isTrue);

        // Check that we have a below optimal hint
        final expectedBelowOptimal = tc.authMode == AuthMode.pin
            ? tester.l10n.recoveryKeyPinEntropyBelowOptimal
            : tester.l10n.recoveryKeyPassphraseEntropyBelowOptimal;
        expect(find.text(expectedBelowOptimal), findsOneWidget);

        // Enter auth that is at optimal entropy threshold
        if (tc.authMode == AuthMode.pin) {
          await tester.enterText(textFields.at(0), '321098');
          await tester.enterText(textFields.at(1), '321098');
        } else {
          await tester.enterText(textFields.at(0), 'newpas');
          await tester.enterText(textFields.at(1), 'newpas');
        }
        await tester.pumpAndSettle(debounceDelay);

        // Button should still be active
        expect(tester.widget<ElevatedButton>(saveButton).enabled, isTrue);

        // Check that we have optimal hint
        final expectedOptimal = tc.authMode == AuthMode.pin
            ? tester.l10n.recoveryKeyPinEntropyOptimal
            : tester.l10n.recoveryKeyPassphraseEntropyOptimal;
        expect(find.text(expectedOptimal), findsOneWidget);
      });
    }
  });

  testWidgets('add auth mode - snapd errors are fatal', (tester) async {
    final container = createContainer();
    registerMockDiskEncryptionService(
      authMode: AuthMode.none,
      entropyCheckError: true,
    );
    await tester.pumpAppWithProviders(
      (_) => const DiskEncryptionPage(),
      container,
    );
    await tester.pumpAndSettle();

    expect(
      find.text(tester.l10n.diskEncryptionPageAddPassphraseButton),
      findsOneWidget,
    );
    await tester
        .tap(find.text(tester.l10n.diskEncryptionPageAddPassphraseButton));
    await tester.pumpAndSettle(debounceDelay);

    // Find new auth text field and enter text
    final textFields = find.byType(TextField);
    expect(textFields, findsNWidgets(2));

    await tester.enterText(textFields.at(0), '5678');
    await tester.pumpAndSettle(debounceDelay);

    // Find the snapd error header
    expect(
      find.text(tester.l10n.recoveryKeySomethingWentWrongHeader),
      findsOneWidget,
    );

    // All text fields are disabled on a fatal error
    for (var i = 0; i < 2; i++) {
      final textField = tester.widget<TextField>(textFields.at(i));
      expect(textField.enabled, isFalse);
    }

    // Submit button is disabled
    final saveButton = find.widgetWithText(
      ElevatedButton,
      tester.l10n.diskEncryptionPageAddPinDialogSaveButton,
    );
    expect(saveButton, findsOneWidget);
    expect(tester.widget<ElevatedButton>(saveButton).enabled, isFalse);
  });

  group('add auth mode - submit with valid inputs', () {
    final cases = [
      (
        name: 'Pin success',
        authMode: AuthMode.pin,
        replacePlatformKeyError: false,
      ),
      (
        name: 'Pin failure',
        authMode: AuthMode.pin,
        replacePlatformKeyError: true,
      ),
      (
        name: 'Passphrase success',
        authMode: AuthMode.passphrase,
        replacePlatformKeyError: false,
      ),
      (
        name: 'Passphrase failure',
        authMode: AuthMode.passphrase,
        replacePlatformKeyError: true,
      ),
    ];

    for (final tc in cases) {
      testWidgets(tc.name, (tester) async {
        final container = createContainer();
        registerMockDiskEncryptionService(
          authMode: AuthMode.none,
          replacePlatformKeyError: tc.replacePlatformKeyError,
        );
        await tester.pumpAppWithProviders(
          (_) => const DiskEncryptionPage(),
          container,
        );
        await tester.pumpAndSettle();

        // Open add dialog based on auth mode
        final buttonText = tc.authMode == AuthMode.pin
            ? tester.l10n.diskEncryptionPageAddPinButton
            : tester.l10n.diskEncryptionPageAddPassphraseButton;

        expect(find.text(buttonText), findsOneWidget);
        await tester.tap(find.text(buttonText));
        await tester.pumpAndSettle();

        // Find the text fields and save button
        final textFields = find.byType(TextField);
        expect(textFields, findsNWidgets(2));

        final saveButton = find.widgetWithText(
          ElevatedButton,
          tester.l10n.diskEncryptionPageAddPinDialogSaveButton,
        );
        expect(saveButton, findsOneWidget);

        // Initially button should be disabled (no input)
        expect(tester.widget<ElevatedButton>(saveButton).enabled, isFalse);

        // Enter valid inputs for both fields
        if (tc.authMode == AuthMode.pin) {
          await tester.enterText(textFields.at(0), '5678');
          await tester.enterText(textFields.at(1), '5678');
        } else {
          await tester.enterText(textFields.at(0), 'newpass');
          await tester.enterText(textFields.at(1), 'newpass');
        }
        await tester.pumpAndSettle(debounceDelay);

        // Button should now be enabled with valid inputs
        expect(tester.widget<ElevatedButton>(saveButton).enabled, isTrue);

        await tester.tap(saveButton);
        await tester.pumpAndSettle();

        // Check the result based on success/failure
        if (tc.replacePlatformKeyError) {
          expect(
            find.text(tester.l10n.recoveryKeySomethingWentWrongHeader),
            findsOneWidget,
          );
          expect(
            find.text('Exception: Mock replace platform key error'),
            findsOneWidget,
          );
          expect(
            find.textContaining('TpmFdeOperationException'),
            findsNothing,
          );

          // Add buttons should be re-enabled after error
          final addButtonText = tc.authMode == AuthMode.pin
              ? tester.l10n.diskEncryptionPageAddPinButton
              : tester.l10n.diskEncryptionPageAddPassphraseButton;
          final addButton = find.widgetWithText(OutlinedButton, addButtonText);
          expect(tester.widget<OutlinedButton>(addButton).enabled, isTrue);
        } else {
          expect(
            find.text(tester.l10n.recoveryKeySomethingWentWrongHeader),
            findsNothing,
          );
        }
      });
    }
  });

  testWidgets('add auth mode - auth cancelled preserves input with no error',
      (tester) async {
    final container = createContainer();
    registerMockDiskEncryptionService(
      authMode: AuthMode.none,
      replacePlatformKeySnapdAuthErrorKind: SnapdAuthErrorKind.authCancelled,
    );
    await tester.pumpAppWithProviders(
      (_) => const DiskEncryptionPage(),
      container,
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text(tester.l10n.diskEncryptionPageAddPinButton));
    await tester.pumpAndSettle();

    final textFields = find.byType(TextField);
    await tester.enterText(textFields.at(0), '5678');
    await tester.enterText(textFields.at(1), '5678');
    await tester.pumpAndSettle(debounceDelay);

    await tester.tap(
      find.widgetWithText(
        ElevatedButton,
        tester.l10n.diskEncryptionPageAddPinDialogSaveButton,
      ),
    );
    await tester.pumpAndSettle();

    expect(
      find.text(tester.l10n.recoveryKeySomethingWentWrongHeader),
      findsNothing,
    );
    expect(find.byType(TextField), findsNWidgets(2));
    expect(tester.widget<TextField>(textFields.at(0)).controller?.text, '5678');
    expect(tester.widget<TextField>(textFields.at(1)).controller?.text, '5678');
  });

  testWidgets('add auth mode - generic snapd error shows cause message',
      (tester) async {
    const snapdKind = 'some-other-snapd-error';
    final container = createContainer();
    registerMockDiskEncryptionService(
      authMode: AuthMode.none,
      replacePlatformKeySnapdErrorKind: snapdKind,
    );
    await tester.pumpAppWithProviders(
      (_) => const DiskEncryptionPage(),
      container,
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text(tester.l10n.diskEncryptionPageAddPinButton));
    await tester.pumpAndSettle();

    final textFields = find.byType(TextField);
    await tester.enterText(textFields.at(0), '5678');
    await tester.enterText(textFields.at(1), '5678');
    await tester.pumpAndSettle(debounceDelay);

    await tester.tap(
      find.widgetWithText(
        ElevatedButton,
        tester.l10n.diskEncryptionPageAddPinDialogSaveButton,
      ),
    );
    await tester.pumpAndSettle();

    expect(
      find.text('Mock replace platform key snapd error'),
      findsOneWidget,
    );
    expect(
      find.textContaining('SnapdException(kind: $snapdKind'),
      findsNothing,
    );
    expect(find.textContaining('TpmFdeOperationException'), findsNothing);
  });

  group('add auth mode - input filtering validation', () {
    final cases = [
      (name: 'Pin', authMode: AuthMode.pin),
      (name: 'Passphrase', authMode: AuthMode.passphrase),
    ];

    for (final tc in cases) {
      testWidgets(tc.name, (tester) async {
        final container = createContainer();
        registerMockDiskEncryptionService(authMode: AuthMode.none);
        await tester.pumpAppWithProviders(
          (_) => const DiskEncryptionPage(),
          container,
        );
        await tester.pumpAndSettle();

        // Open add dialog based on auth mode
        final buttonText = tc.authMode == AuthMode.pin
            ? tester.l10n.diskEncryptionPageAddPinButton
            : tester.l10n.diskEncryptionPageAddPassphraseButton;

        expect(find.text(buttonText), findsOneWidget);
        await tester.tap(find.text(buttonText));
        await tester.pumpAndSettle();

        // Find the text fields
        final textFields = find.byType(TextField);
        expect(textFields, findsNWidgets(2));

        // Test input filtering by entering mixed alphanumeric text
        const mixedInput = 'a1b2c3d4';

        // Enter mixed text in both fields
        await tester.enterText(textFields.at(0), mixedInput);
        await tester.enterText(textFields.at(1), mixedInput);
        await tester.pumpAndSettle(debounceDelay);

        // Check the actual text in the controllers based on auth mode
        final expectedText = tc.authMode == AuthMode.pin ? '1234' : mixedInput;

        // Verify filtering behavior in both text fields
        for (var i = 0; i < 2; i++) {
          final textField = tester.widget<TextField>(textFields.at(i));
          expect(textField.controller?.text, expectedText);
        }
      });
    }
  });

  group('remove auth mode', () {
    final cases = [
      (
        name: 'Remove PIN success',
        authMode: AuthMode.pin,
        replacePlatformKeyError: false,
      ),
      (
        name: 'Remove PIN failure',
        authMode: AuthMode.pin,
        replacePlatformKeyError: true,
      ),
      (
        name: 'Remove passphrase success',
        authMode: AuthMode.passphrase,
        replacePlatformKeyError: false,
      ),
      (
        name: 'Remove passphrase failure',
        authMode: AuthMode.passphrase,
        replacePlatformKeyError: true,
      ),
    ];

    for (final tc in cases) {
      testWidgets(tc.name, (tester) async {
        final container = createContainer();
        registerMockDiskEncryptionService(
          authMode: tc.authMode,
          replacePlatformKeyError: tc.replacePlatformKeyError,
        );
        await tester.pumpAppWithProviders(
          (_) => const DiskEncryptionPage(),
          container,
        );
        await tester.pumpAndSettle();

        // Find and tap the appropriate remove button
        final buttonText = tc.authMode == AuthMode.pin
            ? tester.l10n.diskEncryptionPageRemovePinButton
            : tester.l10n.diskEncryptionPageRemovePassphraseButton;

        expect(find.text(buttonText), findsOneWidget);
        await tester.tap(find.text(buttonText));

        await tester.pumpAndSettle();

        if (tc.replacePlatformKeyError) {
          // On error, verify error box appears on main page
          expect(
            find.text(tester.l10n.recoveryKeySomethingWentWrongHeader),
            findsOneWidget,
          );
          // Button should still be visible and re-enabled
          final removeButton = find.widgetWithText(OutlinedButton, buttonText);
          expect(removeButton, findsOneWidget);
          expect(
            tester.widget<OutlinedButton>(removeButton).enabled,
            isTrue,
          );
          final statusText = tc.authMode == AuthMode.pin
              ? tester.l10n.recoveryKeyPinEnabled
              : tester.l10n.recoveryKeyPassphraseEnabled;
          expect(find.text(statusText), findsOneWidget);
        } else {
          expect(
            find.text(tester.l10n.recoveryKeySomethingWentWrongHeader),
            findsNothing,
          );
        }
      });
    }
  });

  testWidgets('remove auth mode - auth cancelled leaves state unchanged',
      (tester) async {
    final container = createContainer();
    registerMockDiskEncryptionService(
      replacePlatformKeySnapdAuthErrorKind: SnapdAuthErrorKind.authCancelled,
    );
    await tester.pumpAppWithProviders(
      (_) => const DiskEncryptionPage(),
      container,
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text(tester.l10n.diskEncryptionPageRemovePinButton));
    await tester.pumpAndSettle();

    expect(
      find.text(tester.l10n.recoveryKeySomethingWentWrongHeader),
      findsNothing,
    );
    expect(find.text(tester.l10n.recoveryKeyPinEnabled), findsOneWidget);
    final removeButton = find.widgetWithText(
      OutlinedButton,
      tester.l10n.diskEncryptionPageRemovePinButton,
    );
    expect(removeButton, findsOneWidget);
    expect(tester.widget<OutlinedButton>(removeButton).enabled, isTrue);
  });

  group('TpmAuthenticationModel retry logic', () {
    final cases = [
      (
        name: 'retries on indeterminate status and resolves when active',
        indeterminateCallCount: 3,
        maxRetryDuration: const Duration(minutes: 2),
        storageEncryptionStatus: SnapdStorageEncryptionStatus.active,
        expectError: false,
      ),
      (
        name: 'fails after maxRetryDuration with persistent indeterminate',
        indeterminateCallCount: 0,
        maxRetryDuration: Duration.zero,
        storageEncryptionStatus: SnapdStorageEncryptionStatus.indeterminate,
        expectError: true,
      ),
    ];

    for (final tc in cases) {
      test(tc.name, () async {
        final prevMaxRetry = TpmAuthenticationModel.maxRetryDuration;
        final prevInitialDelay = TpmAuthenticationModel.initialRetryDelay;
        TpmAuthenticationModel.maxRetryDuration = tc.maxRetryDuration;
        TpmAuthenticationModel.initialRetryDelay = Duration.zero;
        addTearDown(() {
          TpmAuthenticationModel.maxRetryDuration = prevMaxRetry;
          TpmAuthenticationModel.initialRetryDelay = prevInitialDelay;
        });

        final service = registerMockDiskEncryptionService(
          storageEncryptionStatus: tc.storageEncryptionStatus,
          indeterminateCallCount: tc.indeterminateCallCount,
        );

        final container = createContainer();
        if (tc.expectError) {
          await expectLater(
            container.read(tpmAuthenticationModelProvider.future),
            throwsA(isA<TpmStateExceptionFailed>()),
          );
        } else {
          await container.read(tpmAuthenticationModelProvider.future);
        }

        verify(service.getStorageEncrypted())
            .called(tc.indeterminateCallCount + 1);
      });
    }
  });

  test('TpmAuthenticationModel reports inactive storage encryption', () async {
    registerMockDiskEncryptionService(
      storageEncryptionStatus: SnapdStorageEncryptionStatus.inactive,
    );
    final container = createContainer();

    await expectLater(
      container.read(tpmAuthenticationModelProvider.future),
      throwsA(isA<TpmStateExceptionInactive>()),
    );
  });

  group('repair dialog before a restart', () {
    Future<PowerService> showRestartSolution(WidgetTester tester) async {
      registerMockDiskEncryptionService(
        recommendations: [SnapdRecommendedRemedialAction.requireReprovision],
        availabilityCheckErrors: [
          _issue(
            SnapdAvailabilityCheckErrorKind.rebootRequired,
            [SnapdFixAction.reboot],
          ),
        ],
      );
      final power = registerMockPowerService();
      await _showRepairDialog(tester);
      await _openSolution(tester, 1, tester.l10n.tpmActionFixActionReboot);
      await tester.ensureVisible(
        find.text(UbuntuLocalizations.of(tester.context).continueLabel),
      );
      return power;
    }

    final closeCases = <({
      String name,
      Future<void> Function(WidgetTester tester) close,
    })>[
      (
        name: 'closes on Not now',
        close: (tester) => tester.tap(
              find.text(tester.l10n.diskEncryptionPageRepairDialogNotNow),
            ),
      ),
      // With the focus on Restart now, as when the step shows
      (
        name: 'closes on Esc',
        close: (tester) => tester.sendKeyEvent(LogicalKeyboardKey.escape),
      ),
    ];

    for (final tc in closeCases) {
      testWidgets(tc.name, (tester) async {
        final power = await showRestartSolution(tester);
        await tester.tap(
          find.text(UbuntuLocalizations.of(tester.context).continueLabel),
        );
        await tester.pumpAndSettle();

        await tc.close(tester);
        await tester.pumpAndSettle();

        expect(find.byType(RepairDialog), findsNothing);
        verifyZeroInteractions(power);
      });
    }

    testWidgets('ignores a key held down from the step before', (tester) async {
      final power = await showRestartSolution(tester);
      final continueButton =
          find.text(UbuntuLocalizations.of(tester.context).continueLabel);
      Focus.of(tester.element(continueButton)).requestFocus();
      await tester.pump();

      // Continues, then Restart now has the focus
      await tester.sendKeyDownEvent(LogicalKeyboardKey.enter);
      await tester.pumpAndSettle();
      expect(
        find.text(tester.l10n.diskEncryptionPageRepairDialogRestartNow),
        findsOneWidget,
      );
      await tester.sendKeyRepeatEvent(LogicalKeyboardKey.enter);
      await tester.sendKeyUpEvent(LogicalKeyboardKey.enter);
      await tester.pump();
      verifyZeroInteractions(power);

      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pump();
      verify(power.reboot()).called(1);
    });
  });

  group('repair dialog restarting to the firmware settings', () {
    final cases = [
      (
        name: 'opens them when logind can',
        supportsRebootToFirmwareSetup: true,
        canRebootToFirmwareSetup: true,
        error: null,
        hangs: false,
        restartError: null,
        opensFirmwareSettings: true,
      ),
      (
        name: 'says how to open them when snapd is too old',
        supportsRebootToFirmwareSetup: false,
        canRebootToFirmwareSetup: true,
        error: null,
        hangs: false,
        restartError: null,
        opensFirmwareSettings: false,
      ),
      (
        name: 'says how to open them when logind cannot',
        supportsRebootToFirmwareSetup: true,
        canRebootToFirmwareSetup: false,
        error: null,
        hangs: false,
        restartError: null,
        opensFirmwareSettings: false,
      ),
      // As when the shutdown interface is disconnected
      (
        name: 'says how to open them when the check is denied',
        supportsRebootToFirmwareSetup: true,
        canRebootToFirmwareSetup: true,
        error: Exception('AccessDenied'),
        hangs: false,
        restartError: null,
        opensFirmwareSettings: false,
      ),
      (
        name: 'says how to open them when the check hangs',
        supportsRebootToFirmwareSetup: true,
        canRebootToFirmwareSetup: true,
        error: null,
        hangs: true,
        restartError: null,
        opensFirmwareSettings: false,
      ),
      (
        name: 'says how to open them when the restart fails',
        supportsRebootToFirmwareSetup: true,
        canRebootToFirmwareSetup: true,
        error: null,
        hangs: false,
        restartError: Exception('NotAuthorized'),
        opensFirmwareSettings: true,
      ),
    ];

    for (final tc in cases) {
      testWidgets(tc.name, (tester) async {
        registerMockDiskEncryptionService(
          recommendations: [SnapdRecommendedRemedialAction.requireReprovision],
          availabilityCheckErrors: [
            _issue(
              SnapdAvailabilityCheckErrorKind.noSuitablePcrBank,
              [SnapdFixAction.rebootToFwSettings],
            ),
          ],
        );
        final power = registerMockPowerService(
          canRebootToFirmwareSetup: tc.canRebootToFirmwareSetup,
          canRebootToFirmwareSetupError: tc.error,
          canRebootToFirmwareSetupHangs: tc.hangs,
          rebootToFirmwareSetupError: tc.restartError,
        );
        await _showRepairDialog(
          tester,
          supportsRebootToFirmwareSetup: tc.supportsRebootToFirmwareSetup,
        );
        final l10n = tester.l10n;
        await _openSolution(
          tester,
          1,
          l10n.tpmActionFixActionRebootToFwSettingsNoSuitablePcrBank,
        );
        final continueButton =
            find.text(UbuntuLocalizations.of(tester.context).continueLabel);
        await tester.ensureVisible(continueButton);
        await tester.tap(continueButton);
        // The check gives up after 5 s
        if (tc.hangs) await tester.pump(const Duration(seconds: 5));
        await tester.pumpAndSettle();

        if (!tc.supportsRebootToFirmwareSetup) {
          verifyNever(power.canRebootToFirmwareSetup());
        }
        expect(
          find.text(l10n.tpmActionFixActionRebootToFwSettingsAutomatic),
          tc.opensFirmwareSettings ? findsOneWidget : findsNothing,
        );
        expect(
          find.text(l10n.tpmActionFixActionRebootToFwSettingsInstructions),
          tc.opensFirmwareSettings ? findsNothing : findsOneWidget,
        );

        await tester
            .tap(find.text(l10n.diskEncryptionPageRepairDialogRestartNow));
        await tester.pump();
        verify(
          tc.opensFirmwareSettings
              ? power.rebootToFirmwareSetup()
              : power.reboot(),
        ).called(1);
        verifyNever(
          tc.opensFirmwareSettings
              ? power.reboot()
              : power.rebootToFirmwareSetup(),
        );

        await tester.pumpAndSettle();
        expect(
          find.text(l10n.tpmActionFixActionRebootToFwSettingsInstructions),
          tc.opensFirmwareSettings && tc.restartError == null
              ? findsNothing
              : findsOneWidget,
        );
        expect(
          find.text(l10n.diskEncryptionPageRepairDialogRestartFailed),
          tc.restartError == null ? findsNothing : findsOneWidget,
        );

        if (tc.restartError != null) {
          // A retry restarts plainly, as the instructions on screen say
          clearInteractions(power);
          await tester
              .tap(find.text(l10n.diskEncryptionPageRepairDialogRestartNow));
          await tester.pump();
          verify(power.reboot()).called(1);
          verifyNever(power.rebootToFirmwareSetup());
        }
      });
    }
  });

  group('repair dialog clearing the TPM', () {
    final tpmDisabled = _issue(
      SnapdAvailabilityCheckErrorKind.tpmDeviceDisabled,
      [SnapdFixAction.enableAndClearTpmViaFirmware],
    );

    final cases = [
      (
        name: 'needs the recovery key and the risk accepted',
        storageEncryptionStatus: SnapdStorageEncryptionStatus.degraded,
        expectKeyCheck: true,
        checkRecoveryKey: true,
      ),
      (
        name: 'needs only the risk accepted after a recovery key boot',
        storageEncryptionStatus: SnapdStorageEncryptionStatus.recovery,
        expectKeyCheck: false,
        checkRecoveryKey: true,
      ),
      (
        name: 'stays disabled when the recovery key check fails',
        storageEncryptionStatus: SnapdStorageEncryptionStatus.degraded,
        expectKeyCheck: true,
        checkRecoveryKey: false,
      ),
    ];

    for (final tc in cases) {
      testWidgets(tc.name, (tester) async {
        final service = registerMockDiskEncryptionService(
          recommendations: [SnapdRecommendedRemedialAction.requireReprovision],
          storageEncryptionStatus: tc.storageEncryptionStatus,
          availabilityCheckErrors: [tpmDisabled],
          checkRecoveryKeySnapdErrorKind:
              tc.checkRecoveryKey ? null : 'invalid-recovery-key',
        );
        await _showRepairDialog(tester);

        final l10n = tester.l10n;
        await _openSolution(
          tester,
          1,
          l10n.tpmActionFixActionEnableAndClearTpmViaFirmware,
        );
        expect(find.text(l10n.tpmActionFixActionCaveatConfirm), findsOneWidget);
        expect(find.text(l10n.tpmActionFixActionCaveatRetry), findsOneWidget);
        final fixButton = find.widgetWithText(
          OutlinedButton,
          l10n.tpmActionFixActionEnableAndClearTpmViaFirmware,
        );
        expect(tester.widget<OutlinedButton>(fixButton).enabled, isFalse);

        await _acceptClearTpmRisk(tester);
        expect(tester.widget<OutlinedButton>(fixButton).enabled, isTrue);

        await tester.ensureVisible(fixButton);
        await tester.tap(fixButton);
        await tester.pump();
        expect(
          find.text(l10n.diskEncryptionPageRepairDialogCheckKeyBody),
          tc.expectKeyCheck ? findsOneWidget : findsNothing,
        );

        if (tc.expectKeyCheck) {
          verifyNever(
            service.fixEncryptionSupport(any, args: anyNamed('args')),
          );
          final checkedFixButton = find.widgetWithText(
            ElevatedButton,
            l10n.tpmActionFixActionEnableAndClearTpmViaFirmware,
          );
          expect(
            tester.widget<ElevatedButton>(checkedFixButton).enabled,
            isFalse,
          );

          await _checkRecoveryKey(tester);
          expect(
            find.text(l10n.diskEncryptionPageRepairDialogKeyDoesntWorkBody),
            tc.checkRecoveryKey ? findsNothing : findsOneWidget,
          );
          expect(
            tester.widget<ElevatedButton>(checkedFixButton).enabled,
            tc.checkRecoveryKey,
          );

          await tester.tap(checkedFixButton);
          await tester.pump();
        }

        if (tc.checkRecoveryKey) {
          verify(
            service.fixEncryptionSupport(
              SnapdFixAction.enableAndClearTpmViaFirmware,
            ),
          ).called(1);
        } else {
          verifyNever(
            service.fixEncryptionSupport(any, args: anyNamed('args')),
          );
        }
      });
    }
  });

  testWidgets('repair dialog clearing the TPM manually needs the same checks',
      (tester) async {
    registerMockDiskEncryptionService(
      recommendations: [SnapdRecommendedRemedialAction.requireReprovision],
      storageEncryptionStatus: SnapdStorageEncryptionStatus.degraded,
      availabilityCheckErrors: [
        _issue(
          SnapdAvailabilityCheckErrorKind.tpmHierarchiesOwned,
          [SnapdFixAction.rebootToFwSettings],
        ),
      ],
    );
    registerMockPowerService();
    await _showRepairDialog(tester);

    final l10n = tester.l10n;
    final fixTitle =
        l10n.tpmActionFixActionRebootToFwSettingsTpmHierarchiesOwned;
    await _openSolution(tester, 1, fixTitle);
    final continueButton = find.widgetWithText(
      OutlinedButton,
      UbuntuLocalizations.of(tester.context).continueLabel,
    );
    expect(tester.widget<OutlinedButton>(continueButton).enabled, isFalse);

    await _acceptClearTpmRisk(tester);
    await tester.ensureVisible(continueButton);
    await tester.tap(continueButton);
    await tester.pumpAndSettle();
    expect(
      find.text(l10n.diskEncryptionPageRepairDialogCheckKeyBody),
      findsOneWidget,
    );

    await _checkRecoveryKey(tester);
    await tester.tap(find.widgetWithText(ElevatedButton, fixTitle));
    await tester.pumpAndSettle();

    expect(
      find.text(l10n.diskEncryptionPageRepairDialogRestartNow),
      findsOneWidget,
    );
  });

  testWidgets('repair dialog fails when snapd supports no PIN or passphrase',
      (tester) async {
    final service = registerMockDiskEncryptionService(
      recommendations: [SnapdRecommendedRemedialAction.requireReprovision],
      volumesAuthRequired: true,
      encryptionFeatures: [],
    );
    await _showRepairDialog(tester);

    expect(
      find.text(tester.l10n.diskEncryptionPageErrorUnsupportedStateBody),
      findsOneWidget,
    );
    verifyNever(service.generateReprovisionRecoveryKey());
  });

  group('repair dialog saves the new recovery key', () {
    final cases = [
      (name: 'to a file', uri: Uri.file('/key.txt'), expectError: false),
      (name: 'not to a restricted path', uri: Uri.parse(''), expectError: true),
    ];

    for (final tc in cases) {
      testWidgets(tc.name, (tester) async {
        final memFs = MemoryFileSystem();
        registerMockDiskEncryptionService(
          recommendations: [SnapdRecommendedRemedialAction.requireReprovision],
          authMode: AuthMode.none,
        );
        await _showRepairDialog(
          tester,
          overrides: [filePickerOverride(tc.uri), fileSystemOverride(memFs)],
        );

        await tester.tap(
          find.text(tester.l10n.diskEncryptionPageReplaceDialogSave),
        );
        await tester.pumpAndSettle();

        expect(
          find.text(tester.l10n.recoveryKeyExceptionFilePermissionTitle),
          tc.expectError ? findsOneWidget : findsNothing,
        );
        if (!tc.expectError) {
          expect(
            memFs.file(tc.uri.path).readAsStringSync(),
            'mock-reprovision-key',
          );
        }
      });
    }
  });

  testWidgets('repair dialog repairs only once the new key is saved',
      (tester) async {
    final service = registerMockDiskEncryptionService(
      recommendations: [SnapdRecommendedRemedialAction.requireReprovision],
      authMode: AuthMode.none,
    );
    await _showRepairDialog(tester);

    expect(find.text('mock-reprovision-key'), findsOneWidget);
    final repairButton = find.widgetWithText(
      ElevatedButton,
      tester.l10n.diskEncryptionPageRepairDialogRepair,
    );
    expect(tester.widget<ElevatedButton>(repairButton).enabled, isFalse);

    await _startRepair(tester);
    await tester.pumpAndSettle();

    verify(service.reprovision(onAuthorized: anyNamed('onAuthorized')))
        .called(1);
  });

  group('repair dialog stops the repair when', () {
    final cases = [
      (
        name: 'the admin prompt is cancelled',
        reprovisionRefusal: SnapdException(
          message: 'Mock auth cancelled',
          kind: SnapdAuthErrorKind.authCancelled.snapdKind,
        ),
        // The user can try again with the same key
        expectText: 'mock-reprovision-key',
      ),
      (
        name: 'snapd refuses it',
        reprovisionRefusal: SnapdException(
          message: 'Mock reprovision snapd error',
          kind: 'snap-change-conflict',
        ),
        expectText: 'Mock reprovision snapd error',
      ),
    ];

    for (final tc in cases) {
      testWidgets(tc.name, (tester) async {
        final service = registerMockDiskEncryptionService(
          recommendations: [SnapdRecommendedRemedialAction.requireReprovision],
          authMode: AuthMode.none,
          reprovisionRefusal: tc.reprovisionRefusal,
        );
        await _showRepairDialog(tester);

        await _startRepair(tester);
        await tester.pumpAndSettle();

        expect(
          find.descendant(
            of: find.byType(RepairDialog),
            matching: find.text(tc.expectText),
          ),
          findsOneWidget,
        );
        verify(service.reprovision(onAuthorized: anyNamed('onAuthorized')))
            .called(1);
      });
    }
  });

  testWidgets('repair dialog checks again that the disk needs a repair',
      (tester) async {
    final service = registerMockDiskEncryptionService(
      recommendations: [SnapdRecommendedRemedialAction.requireReprovision],
      authMode: AuthMode.none,
      // The page, the dialog's check, the check before the repair, then the
      // page again
      storageEncryptionStatusSequence: [
        SnapdStorageEncryptionStatus.active,
        SnapdStorageEncryptionStatus.active,
        SnapdStorageEncryptionStatus.inactive,
        SnapdStorageEncryptionStatus.inactive,
      ],
    );
    await _showRepairDialog(tester);

    final l10n = tester.l10n;
    await _startRepair(tester);
    await tester.pumpAndSettle();

    // The user saved a key that won't be used
    for (final text in [
      l10n.diskEncryptionPageRepairDialogNotNeeded,
      l10n.diskEncryptionPageRepairDialogKeyNotUsed,
    ]) {
      expect(find.text(text), findsOneWidget);
    }
    verifyNever(service.reprovision(onAuthorized: anyNamed('onAuthorized')));
    expect(find.text(l10n.diskEncryptionPageRepairHeader), findsNothing);
  });

  testWidgets('repair progress reports a failed repair', (tester) async {
    registerMockDiskEncryptionService(
      recommendations: [SnapdRecommendedRemedialAction.requireReprovision],
      reprovisionError: true,
    );
    await _showRepairDialog(tester);

    final l10n = tester.l10n;
    // The dialog first warns that the repair removes the PIN or passphrase
    await tester.tap(find.text(l10n.diskEncryptionPageRepairDialogRepair));
    await tester.pumpAndSettle();
    await _startRepair(tester);
    await tester.pumpAndSettle();

    expect(find.text(l10n.recoveryKeySomethingWentWrongHeader), findsOneWidget);
    // The disk keeps its old keys, so the page offers the repair again
    expect(find.text(l10n.diskEncryptionPageRepairHeader), findsOneWidget);
    expect(find.text(l10n.recoveryKeyPinEnabled), findsOneWidget);
  });

  testWidgets('repair progress reports a failure to add the new PIN',
      (tester) async {
    final service = registerMockDiskEncryptionService(
      recommendations: [SnapdRecommendedRemedialAction.requireReprovision],
      authMode: AuthMode.none,
      volumesAuthRequired: true,
      replacePlatformKeyError: true,
    );
    await _repairWithNewPin(tester, '5678');

    final l10n = tester.l10n;
    expect(find.byType(RepairDialog), findsNothing);
    expect(find.text(l10n.diskEncryptionPageRepairHeader), findsNothing);
    expect(find.text(l10n.recoveryKeySomethingWentWrongHeader), findsOneWidget);
    verify(
      service.replacePlatformKey(
        authMode: AuthMode.pin,
        pin: '5678',
        onAuthorized: anyNamed('onAuthorized'),
      ),
    ).called(1);
  });

  // SD201: after a reprovision, a system that requires volumes-auth must get
  // its PIN or passphrase back, whatever happens to the status check
  testWidgets(
      'repair adds the new PIN when the status check after reprovision fails',
      (tester) async {
    final service = registerMockDiskEncryptionService(
      recommendations: [SnapdRecommendedRemedialAction.requireReprovision],
      authMode: AuthMode.none,
      volumesAuthRequired: true,
      storageEncryptionErrorAfterRepair: SnapdException(message: 'restarting'),
    );
    await _repairWithNewPin(tester, '5678');

    verify(
      service.replacePlatformKey(
        authMode: AuthMode.pin,
        pin: '5678',
        onAuthorized: anyNamed('onAuthorized'),
      ),
    ).called(1);
  });
}

// Opens the repair dialog from the page's banner, as the user does, on a snapd
// that can repair the disk
Future<void> _showRepairDialog(
  WidgetTester tester, {
  List<Override> overrides = const [],
  bool supportsRebootToFirmwareSetup = true,
}) async {
  registerMockFeatureService(
    supportsReprovision: true,
    supportsRebootToFirmwareSetup: supportsRebootToFirmwareSetup,
  );
  await tester.pumpAppWithProviders(
    (_) => const DiskEncryptionPage(),
    createContainer(overrides: overrides),
  );
  await tester.pumpAndSettle();
  await tester.tap(find.text(tester.l10n.diskEncryptionPageRepairButton));
  await tester.pumpAndSettle();
}

SnapdAvailabilityCheckError _issue(
  SnapdAvailabilityCheckErrorKind kind,
  List<SnapdFixAction> actions,
) =>
    SnapdAvailabilityCheckError(
      kind: kind,
      message: 'Mock issue',
      actions: actions,
    );

Future<void> _openSolution(
  WidgetTester tester,
  int number,
  String fixTitle,
) async {
  await tester.tap(
    find.text(tester.l10n.tpmActionSolutionLabel(number, fixTitle)),
  );
  await tester.pumpAndSettle();
}

Future<void> _acceptClearTpmRisk(WidgetTester tester) async {
  final riskCheck =
      find.text(tester.l10n.tpmActionFixActionClearTpmConfirmationLabel);
  await tester.ensureVisible(riskCheck);
  await tester.tap(riskCheck);
  await tester.pumpAndSettle();
}

Future<void> _checkRecoveryKey(WidgetTester tester) async {
  await tester.enterText(find.byType(TextField), 'mock-recovery-key');
  await tester.pump();
  await tester.tap(find.text(tester.l10n.diskEncryptionPageCheck));
  await tester.pumpAndSettle();
}

// Ticks that the new recovery key is saved, then starts the repair
Future<void> _startRepair(WidgetTester tester) async {
  final l10n = tester.l10n;
  final acknowledge =
      find.text(l10n.diskEncryptionPageReplaceDialogAcknowledge);
  await tester.ensureVisible(acknowledge);
  await tester.tap(acknowledge);
  await tester.pump();
  final repairButton = find.text(l10n.diskEncryptionPageRepairDialogRepair);
  await tester.ensureVisible(repairButton);
  await tester.tap(repairButton);
}

// Runs the whole repair with a new PIN, as a system that requires volumes-auth
// asks for one
Future<void> _repairWithNewPin(WidgetTester tester, String pin) async {
  await _showRepairDialog(tester);
  final continueButton =
      find.text(UbuntuLocalizations.of(tester.context).continueLabel);
  await tester.tap(find.text(tester.l10n.passphraseTypePinTileTitle));
  await tester.tap(continueButton);
  await tester.pumpAndSettle();
  await tester.enterText(find.byType(TextField).at(0), pin);
  await tester.enterText(find.byType(TextField).at(1), pin);
  await tester.pumpAndSettle(ChangeAuthModeDialogModel.debounceDuration);
  await tester.tap(continueButton);
  await tester.pumpAndSettle();
  await _startRepair(tester);
  await tester.pumpAndSettle();
}
