import 'dart:convert';

import 'package:collection/collection.dart';
import 'package:dbus/dbus.dart';
import 'package:file/file.dart';
import 'package:file/local.dart';
import 'package:flutter/foundation.dart';
import 'package:path/path.dart' as p;
import 'package:security_center/services/system_disk_encryption_service.dart';
import 'package:ubuntu_logger/ubuntu_logger.dart';

final _log = Logger('udisks2_system_disk_encryption_service');

/// Reads the block device tree from UDisks2 and follows its backing devices
/// to check whether the filesystem mounted on / is on a LUKS mapping.
class Udisks2SystemDiskEncryptionService
    implements SystemDiskEncryptionService {
  Udisks2SystemDiskEncryptionService({
    DBusClient? client,
    @visibleForTesting FileSystem? fs,
  })  : _client = client ?? DBusClient.system(),
        _fs = fs ?? LocalFileSystem();

  final DBusClient _client;
  final FileSystem _fs;

  @override
  Future<SystemDiskEncryptionStatus> getStatus() async {
    try {
      final objects = await _getManagedObjects();
      final devices = _parseBlockDevices(objects);
      final root = devices.values.firstWhereOrNull(
        (device) => device.mountPoints.contains('/'),
      );
      if (root == null) {
        _log.warning('Could not find the block device mounted on /');
        return const SystemDiskEncryptionStatus.unknown(
          reason: 'Root filesystem block device not found',
        );
      }

      final encrypted = _findEncryption(
        root,
        devices,
        {},
        rootDevice: root.preferredDevice,
      );
      if (encrypted != null) {
        return encrypted;
      }
      return SystemDiskEncryptionStatus.notEncrypted(
        device: root.preferredDevice,
      );
    } on DBusServiceUnknownException catch (e) {
      _log.error('UDisks2 service is not available: $e');
      return const SystemDiskEncryptionStatus.unknown(
        reason: 'UDisks2 service is not available',
      );
    } on DBusMethodResponseException catch (e) {
      _log.error('Cannot read UDisks2 objects: $e');
      return const SystemDiskEncryptionStatus.unknown(
        reason: 'Cannot access UDisks2',
      );
    } on FileSystemException catch (e) {
      _log.error('Cannot read block device topology: $e');
      return const SystemDiskEncryptionStatus.unknown(
        reason: 'Cannot read block device topology',
      );
    } on Exception catch (e) {
      _log.error('Failed to determine disk encryption status: $e');
      return const SystemDiskEncryptionStatus.unknown();
    }
  }

  Future<Map<String, Map<String, Map<String, DBusValue>>>>
      _getManagedObjects() async {
    final result = await _client.callMethod(
      destination: 'org.freedesktop.UDisks2',
      path: DBusObjectPath('/org/freedesktop/UDisks2'),
      interface: 'org.freedesktop.DBus.ObjectManager',
      name: 'GetManagedObjects',
      replySignature: DBusSignature('a{oa{sa{sv}}}'),
    );
    final objects = result.returnValues.single.asDict();
    return objects.map(
      (path, value) => MapEntry(
        path.asObjectPath().value,
        value.asDict().map(
              (interface, properties) => MapEntry(
                interface.asString(),
                properties.asStringVariantDict(),
              ),
            ),
      ),
    );
  }

  Map<String, _BlockDevice> _parseBlockDevices(
    Map<String, Map<String, Map<String, DBusValue>>> objects,
  ) {
    final devices = <String, _BlockDevice>{};
    for (final entry in objects.entries) {
      final interfaces = entry.value;
      final block = interfaces['org.freedesktop.UDisks2.Block'];
      if (block == null) {
        continue;
      }
      final device = _decodePath(block['Device']);
      if (device == null) {
        continue;
      }
      final filesystem = interfaces['org.freedesktop.UDisks2.Filesystem'];
      final mountPoints = filesystem?['MountPoints']
              ?.asArray()
              .map(_decodePath)
              .whereType<String>()
              .toList() ??
          const <String>[];
      devices[entry.key] = _BlockDevice(
        objectPath: entry.key,
        device: device,
        preferredDevice: _decodePath(block['PreferredDevice']) ?? device,
        kernelName: p.basename(device),
        idUsage: block['IdUsage']?.asString() ?? '',
        cryptoBackingDevice: block['CryptoBackingDevice']?.asObjectPath().value,
        mountPoints: mountPoints,
      );
    }
    return devices;
  }

  SystemDiskEncryptionStatus? _findEncryption(
    _BlockDevice device,
    Map<String, _BlockDevice> devices,
    Set<String> visited, {
    required String rootDevice,
  }) {
    if (!visited.add(device.objectPath)) {
      return null;
    }

    final backingPath = device.cryptoBackingDevice;
    if (backingPath != null && backingPath != '/') {
      final backing = devices[backingPath];
      return SystemDiskEncryptionStatus.encrypted(
        device: rootDevice,
        backingDevice: backing?.preferredDevice ?? backingPath,
      );
    }
    if (device.idUsage == 'crypto') {
      return SystemDiskEncryptionStatus.encrypted(
        device: rootDevice,
        backingDevice: device.preferredDevice,
      );
    }

    for (final slave in _slavesOf(device.kernelName)) {
      final slaveDevice = devices.values.firstWhereOrNull(
        (candidate) => candidate.kernelName == slave,
      );
      if (slaveDevice == null) {
        continue;
      }
      final result = _findEncryption(
        slaveDevice,
        devices,
        visited,
        rootDevice: rootDevice,
      );
      if (result != null) {
        return result;
      }
    }
    return null;
  }

  List<String> _slavesOf(String kernelName) {
    final directory = _fs.directory('/sys/class/block/$kernelName/slaves');
    if (!directory.existsSync()) {
      return const [];
    }
    return directory
        .listSync(followLinks: false)
        .map((entity) => p.basename(entity.path))
        .toList();
  }

  String? _decodePath(DBusValue? value) {
    if (value == null) {
      return null;
    }
    final bytes = value.asByteArray().where((byte) => byte != 0).toList();
    return utf8.decode(bytes);
  }
}

class _BlockDevice {
  const _BlockDevice({
    required this.objectPath,
    required this.device,
    required this.preferredDevice,
    required this.kernelName,
    required this.idUsage,
    required this.cryptoBackingDevice,
    required this.mountPoints,
  });

  final String objectPath;
  final String device;
  final String preferredDevice;
  final String kernelName;
  final String idUsage;
  final String? cryptoBackingDevice;
  final List<String> mountPoints;
}
