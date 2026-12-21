import 'dart:io';

import 'package:args/args.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:security_center/app_permissions/snap_metadata_providers.dart';
import 'package:security_center/routes.dart';
import 'package:security_center/security_center_app.dart';
import 'package:security_center/services/app_permissions_service.dart';
import 'package:security_center/services/disk_encryption_service.dart';
import 'package:security_center/services/fake_app_permissions_service.dart';
import 'package:security_center/services/fake_disk_encryption_service.dart';
import 'package:security_center/services/fake_power_service.dart';
import 'package:security_center/services/fake_system_disk_encryption_service.dart';
import 'package:security_center/services/fake_ubuntu_pro_dbus_service.dart';
import 'package:security_center/services/fake_ubuntu_pro_service.dart';
import 'package:security_center/services/feature_service.dart';
import 'package:security_center/services/power_service.dart';
import 'package:security_center/services/snapd_app_permissions_service.dart';
import 'package:security_center/services/snapd_disk_encryption_service.dart';
import 'package:security_center/services/snapd_service.dart';
import 'package:security_center/services/system_disk_encryption_service.dart';
import 'package:security_center/services/ubuntu_pro_dbus_service.dart';
import 'package:security_center/services/ubuntu_pro_service.dart';
import 'package:security_center/services/udisks2_system_disk_encryption_service.dart';
import 'package:snapd/snapd.dart';
import 'package:ubuntu_logger/ubuntu_logger.dart';
import 'package:ubuntu_service/ubuntu_service.dart';
import 'package:xdg_desktop_portal/xdg_desktop_portal.dart';
import 'package:yaru/yaru.dart';

Future<void> main(List<String> args) async {
  await YaruWindowTitleBar.ensureInitialized();
  Logger.setup(path: '');

  final parser = ArgParser()
    ..addFlag(
      'dry-run',
      help: 'Use a fake rules service instead of snapd',
    )
    ..addFlag(
      'enable-camera-interface',
      help: 'Enable the experimental camera interface',
    )
    ..addOption(
      'test-rules',
      help: 'Path to a JSON file containing test rules',
      defaultsTo: 'integration_test/assets/test_rules.json',
    )
    ..addOption(
      'test-fde-repair',
      help: 'TPM/FDE repair scenario for --dry-run',
      allowed: FakeRepairScenario.values.map((scenario) => scenario.flag),
      defaultsTo: FakeRepairScenario.none.flag,
    )
    ..addOption(
      'test-disk-encryption',
      help: 'Disk encryption state for --dry-run',
      allowed: ['tpm', 'luks', 'none'],
      defaultsTo: 'tpm',
    );

  final ArgResults argResults;
  try {
    argResults = parser.parse(args);
  } on FormatException catch (_) {
    stdout.writeln(parser.usage);
    exit(2);
  }

  registerService<SnapdService>(SnapdService.new);

  // Create and register feature service to determine available features
  final featureService = FeatureService(
    isDryRun: argResults.flag('dry-run'),
    snapdVersion: await getService<SnapdService>()
        .systemInfo()
        .then((info) => info.version),
  );
  registerServiceInstance<FeatureService>(featureService);

  registerService(XdgDesktopPortalClient.new);

  final snapMetadata = await getService<SnapdService>().getSnaps();
  registerServiceInstance<LocalSnapData>(snapMetadata);

  if (featureService.isDryRun) {
    registerService<AppPermissionsService>(
      () => FakeAppPermissionsService.fromFile(
        argResults['test-rules'] as String,
      )..init(),
      dispose: (service) => service.dispose(),
    );
  } else {
    registerService<AppPermissionsService>(
      () => SnapdAppPermissionsService(
        getService<SnapdService>(),
      )..init(),
      dispose: (service) => service.dispose(),
    );
  }

  // Register disk encryption services
  final dryRunEncryption = argResults['test-disk-encryption'] as String;
  if (featureService.isDryRun) {
    registerService<DiskEncryptionService>(
      () => FakeDiskEncryptionService.fromFile(
        'integration_test/assets/test_containers.json',
        storageEncryptionStatus: dryRunEncryption == 'tpm'
            ? SnapdStorageEncryptionStatus.active
            : SnapdStorageEncryptionStatus.inactive,
        repairScenario: FakeRepairScenario.values.firstWhere(
          (scenario) => scenario.flag == argResults['test-fde-repair'],
        ),
      ),
    );
    registerService<SystemDiskEncryptionService>(
      () => FakeSystemDiskEncryptionService(
        switch (dryRunEncryption) {
          'luks' => const SystemDiskEncryptionStatus.encrypted(
              device: '/dev/mapper/dm_crypt-0',
              backingDevice: '/dev/nvme0n1p3',
            ),
          'none' => const SystemDiskEncryptionStatus.notEncrypted(
              device: '/dev/nvme0n1p3',
            ),
          _ => const SystemDiskEncryptionStatus.unknown(),
        },
      ),
    );
  } else {
    registerService<DiskEncryptionService>(
      () => SnapdDiskEncryptionService(getService<SnapdService>()),
    );
    registerService<SystemDiskEncryptionService>(
      Udisks2SystemDiskEncryptionService.new,
    );
  }

  // Register power service, for the repair steps that restart or power off
  if (featureService.isDryRun) {
    registerService<PowerService>(FakePowerService.new);
  } else {
    registerService<PowerService>(PowerService.new);
  }

  // Register Ubuntu Pro services
  if (featureService.isDryRun) {
    registerService<UbuntuProFeatureService>(
      () => FakeUbuntuProFeatureService()..init(),
      dispose: (service) => service.dispose(),
    );
    registerService<UbuntuProManagerService>(
      () => FakeUbuntuProManagerService()..init(),
      dispose: (service) => service.dispose(),
    );
    registerService<MagicAttachService>(FakeMagicAttachService.new);
    registerService<GSettingsIconService>(
      () => FakeGSettingsIconService()..init(),
      dispose: (service) => service.dispose(),
    );
  } else {
    registerService<UbuntuProFeatureService>(
      () => UbuntuProFeatureService()..init(),
      dispose: (service) => service.dispose(),
    );
    registerService<UbuntuProManagerService>(
      () => UbuntuProManagerService()..init(),
      dispose: (service) => service.dispose(),
    );
    registerService<MagicAttachService>(MagicAttachService.new);
    registerService<GSettingsIconService>(
      () => GSettingsIconService()..init(),
      dispose: (service) => service.dispose(),
    );
  }

  // Initialize available routes
  await AvailableRoutes.init();

  runApp(const ProviderScope(child: SecurityCenterApp()));
}
