import 'package:freezed_annotation/freezed_annotation.dart';

part 'system_disk_encryption_service.freezed.dart';

/// Encryption state of the running system disk for non-TPM encryption.
@freezed
sealed class SystemDiskEncryptionStatus with _$SystemDiskEncryptionStatus {
  /// The system disk is encrypted with LUKS.
  const factory SystemDiskEncryptionStatus.encrypted({
    required String device,
    required String backingDevice,
  }) = SystemDiskEncryptionEncrypted;

  /// The system disk is not encrypted.
  const factory SystemDiskEncryptionStatus.notEncrypted({
    required String device,
  }) = SystemDiskEncryptionNotEncrypted;

  /// The encryption state could not be determined.
  const factory SystemDiskEncryptionStatus.unknown({
    String? reason,
  }) = SystemDiskEncryptionUnknown;
}

/// Reports whether the running system disk is encrypted with classic LUKS.
abstract class SystemDiskEncryptionService {
  Future<SystemDiskEncryptionStatus> getStatus();
}
