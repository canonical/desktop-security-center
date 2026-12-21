import 'dart:convert';

import 'package:dbus/dbus.dart';
import 'package:file/memory.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:security_center/services/system_disk_encryption_service.dart';
import 'package:security_center/services/udisks2_system_disk_encryption_service.dart';

import 'udisks2_system_disk_encryption_service_test.mocks.dart';

@GenerateMocks([DBusClient])
void main() {
  const dmCrypt = '/org/freedesktop/UDisks2/block_devices/dm_2d0';
  const lvmLv = '/org/freedesktop/UDisks2/block_devices/dm_2d1';
  const luksPartition = '/org/freedesktop/UDisks2/block_devices/nvme0n1p3';

  test('detects LVM on LUKS through the backing device chain', () async {
    final fs = MemoryFileSystem.test();
    _slave(fs, 'dm-1', 'dm-0');
    _slave(fs, 'dm-0', 'nvme0n1p3');

    final service = Udisks2SystemDiskEncryptionService(
      client: _mockClient({
        lvmLv: _block(
          device: '/dev/dm-1',
          preferredDevice: '/dev/mapper/ubuntu--vg-ubuntu--lv',
          idUsage: 'filesystem',
          mountPoints: ['/'],
        ),
        dmCrypt: _block(
          device: '/dev/dm-0',
          preferredDevice: '/dev/mapper/dm_crypt-0',
          idUsage: 'raid',
          cryptoBackingDevice: luksPartition,
        ),
        luksPartition: _block(
          device: '/dev/nvme0n1p3',
          idUsage: 'crypto',
        ),
      }),
      fs: fs,
    );

    expect(
      await service.getStatus(),
      const SystemDiskEncryptionStatus.encrypted(
        device: '/dev/mapper/ubuntu--vg-ubuntu--lv',
        backingDevice: '/dev/nvme0n1p3',
      ),
    );
  });

  test('detects a filesystem directly on a LUKS mapping', () async {
    final service = Udisks2SystemDiskEncryptionService(
      client: _mockClient({
        dmCrypt: _block(
          device: '/dev/dm-0',
          preferredDevice: '/dev/mapper/dm_crypt-0',
          idUsage: 'filesystem',
          cryptoBackingDevice: luksPartition,
          mountPoints: ['/'],
        ),
        luksPartition: _block(
          device: '/dev/nvme0n1p3',
          idUsage: 'crypto',
        ),
      }),
      fs: MemoryFileSystem.test(),
    );

    expect(
      await service.getStatus(),
      const SystemDiskEncryptionStatus.encrypted(
        device: '/dev/mapper/dm_crypt-0',
        backingDevice: '/dev/nvme0n1p3',
      ),
    );
  });

  test('detects an unencrypted root filesystem', () async {
    final service = Udisks2SystemDiskEncryptionService(
      client: _mockClient({
        '/org/freedesktop/UDisks2/block_devices/nvme0n1p2': _block(
          device: '/dev/nvme0n1p2',
          idUsage: 'filesystem',
          mountPoints: ['/'],
        ),
      }),
      fs: MemoryFileSystem.test(),
    );

    expect(
      await service.getStatus(),
      const SystemDiskEncryptionStatus.notEncrypted(
        device: '/dev/nvme0n1p2',
      ),
    );
  });

  test('detects an unencrypted LVM root filesystem', () async {
    final fs = MemoryFileSystem.test();
    _slave(fs, 'dm-1', 'dm-0');
    _slave(fs, 'dm-0', 'nvme0n1p3');

    final service = Udisks2SystemDiskEncryptionService(
      client: _mockClient({
        lvmLv: _block(
          device: '/dev/dm-1',
          preferredDevice: '/dev/mapper/ubuntu--vg-ubuntu--lv',
          idUsage: 'filesystem',
          mountPoints: ['/'],
        ),
        dmCrypt: _block(
          device: '/dev/dm-0',
          preferredDevice: '/dev/mapper/ubuntu--vg-ubuntu--lv',
          idUsage: 'raid',
        ),
        luksPartition: _block(
          device: '/dev/nvme0n1p3',
          idUsage: 'raid',
        ),
      }),
      fs: fs,
    );

    expect(
      await service.getStatus(),
      const SystemDiskEncryptionStatus.notEncrypted(
        device: '/dev/mapper/ubuntu--vg-ubuntu--lv',
      ),
    );
  });

  test('reports unknown when no block device is mounted on root', () async {
    final service = Udisks2SystemDiskEncryptionService(
      client: _mockClient({
        '/org/freedesktop/UDisks2/block_devices/nvme0n1p1': _block(
          device: '/dev/nvme0n1p1',
          idUsage: 'filesystem',
          mountPoints: ['/boot/efi'],
        ),
      }),
      fs: MemoryFileSystem.test(),
    );

    expect(
      await service.getStatus(),
      isA<SystemDiskEncryptionUnknown>(),
    );
  });

  test('reports unknown when UDisks2 is not available', () async {
    final service = Udisks2SystemDiskEncryptionService(
      client: _mockClient(
        null,
        error: DBusMethodResponseException(
          DBusMethodErrorResponse('org.freedesktop.DBus.Error.ServiceUnknown'),
        ),
      ),
      fs: MemoryFileSystem.test(),
    );

    expect(
      await service.getStatus(),
      isA<SystemDiskEncryptionUnknown>(),
    );
  });
}

void _slave(MemoryFileSystem fs, String device, String slave) {
  fs.directory('/sys/class/block/$device/slaves/$slave').createSync(
        recursive: true,
      );
}

DBusClient _mockClient(
  Map<String, Map<String, Map<String, DBusValue>>>? objects, {
  Exception? error,
}) {
  final client = MockDBusClient();
  when(
    client.callMethod(
      destination: anyNamed('destination'),
      path: anyNamed('path'),
      interface: anyNamed('interface'),
      name: anyNamed('name'),
      values: anyNamed('values'),
      replySignature: anyNamed('replySignature'),
      allowInteractiveAuthorization: anyNamed('allowInteractiveAuthorization'),
    ),
  ).thenAnswer((_) async {
    if (error != null) {
      throw error;
    }
    return DBusMethodSuccessResponse([_managedObjects(objects!)]);
  });
  return client;
}

DBusValue _managedObjects(
  Map<String, Map<String, Map<String, DBusValue>>> objects,
) {
  return DBusDict(
    DBusSignature('o'),
    DBusSignature('a{sa{sv}}'),
    {
      for (final object in objects.entries)
        DBusObjectPath(object.key): DBusDict(
          DBusSignature('s'),
          DBusSignature('a{sv}'),
          {
            for (final interface in object.value.entries)
              DBusString(interface.key):
                  DBusDict.stringVariant(interface.value),
          },
        ),
    },
  );
}

Map<String, Map<String, DBusValue>> _block({
  required String device,
  required String idUsage,
  String? preferredDevice,
  String? cryptoBackingDevice,
  List<String>? mountPoints,
}) {
  return {
    'org.freedesktop.UDisks2.Block': {
      'Device': _path(device),
      'PreferredDevice': _path(preferredDevice ?? device),
      'IdUsage': DBusString(idUsage),
      'CryptoBackingDevice': DBusObjectPath(cryptoBackingDevice ?? '/'),
    },
    if (mountPoints != null)
      'org.freedesktop.UDisks2.Filesystem': {
        'MountPoints': DBusArray(
          DBusSignature('ay'),
          mountPoints.map(_path),
        ),
      },
  };
}

DBusValue _path(String path) {
  return DBusArray.byte([...utf8.encode(path), 0]);
}
