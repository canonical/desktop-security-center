import 'package:security_center/services/system_disk_encryption_service.dart';

class FakeSystemDiskEncryptionService implements SystemDiskEncryptionService {
  FakeSystemDiskEncryptionService(this.status);

  final SystemDiskEncryptionStatus status;

  @override
  Future<SystemDiskEncryptionStatus> getStatus() async => status;
}
