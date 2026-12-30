import 'package:googleapis/drive/v3.dart' as drive;
import '../../domain/entities/backup_file.dart';
import '../models/drive_backup_model.dart';

extension DriveFileMapping on drive.File {
  DriveBackupModel toBackupModel() {
    final key = id;
    if (key == null || key.trim().isEmpty) {
      throw const FormatException('معرّف النسخة غير صالح.');
    }
    return DriveBackupModel(
      id: key,
      name: name,
      size: size,
      modifiedTime: modifiedTime,
    );
  }
}

extension BackupMapping on DriveBackupModel {
  BackupFile toDomain() {
    final bytes = int.tryParse(size ?? '');
    return BackupFile(
      id: id,
      name: name?.trim().isNotEmpty == true ? name! : 'grocery_pos_backup.zip',
      sizeBytes: bytes != null && bytes >= 0 ? bytes : null,
      modifiedTime: modifiedTime,
    );
  }
}
