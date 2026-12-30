import 'dart:io';
import '../../../../core/constants/app_constants.dart';

import 'package:googleapis/drive/v3.dart' as drive;
import 'package:injectable/injectable.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../models/drive_backup_model.dart';
import '../mappers/drive_backup_mapper.dart';
import 'google_auth_datasource.dart';
import 'google_auth_http_client.dart';

@lazySingleton
class GoogleDriveDataSource {
  final GoogleAuthDataSource auth;

  GoogleDriveDataSource(this.auth);

  /// ينشئ HTTP Client و DriveApi،
  /// ثم يغلق الـ Client بشكل صحيح بعد انتهاء العملية.
  Future<T> _withApi<T>(Future<T> Function(drive.DriveApi api) action) async {
    if (!await auth.isConnected()) {
      throw StateError('Google Drive غير متصل. قم بربط الحساب أولاً.');
    }

    final client = GoogleAuthHttpClient(auth);
    final api = drive.DriveApi(client);

    try {
      return await action(api);
    } finally {
      client.close();
    }
  }

  /// رفع Backup إلى Google Drive appDataFolder
  Future<DriveBackupModel> uploadBackup(File localFile) {
    return _withApi((api) async {
      if (!await localFile.exists()) {
        throw StateError('ملف النسخة الاحتياطية غير موجود: ${localFile.path}');
      }

      final length = await localFile.length();

      if (length <= 0) {
        throw StateError('ملف النسخة الاحتياطية فارغ.');
      }

      final metadata = drive.File()
        ..name = p.basename(localFile.path)
        ..parents = const <String>['appDataFolder'];

      final media = drive.Media(localFile.openRead(), length);

      final uploaded = await api.files.create(
        metadata,
        uploadMedia: media,
        $fields: 'id,name,size,modifiedTime',
      );

      return uploaded.toBackupModel();
    });
  }

  /// جلب قائمة النسخ الاحتياطية
  Future<List<DriveBackupModel>> listBackups() {
    return _withApi((api) async {
      final backups = <DriveBackupModel>[];

      String? pageToken;

      do {
        final result = await api.files.list(
          spaces: 'appDataFolder',
          q:
              'trashed = false '
              "and name contains '${AppConstants.databaseName}_backup_'",
          orderBy: 'modifiedTime desc',
          pageSize: 100,
          pageToken: pageToken,
          $fields: 'nextPageToken,files(id,name,size,modifiedTime)',
        );

        final files = result.files ?? const <drive.File>[];

        backups.addAll(
          files
              .where((file) => file.id != null && file.id!.isNotEmpty)
              .map((file) => file.toBackupModel()),
        );

        pageToken = result.nextPageToken;
      } while (pageToken != null && pageToken.isNotEmpty);

      return backups;
    });
  }

  /// تنزيل Backup من Google Drive
  Future<File> downloadBackup(String fileId) {
    return _withApi((api) async {
      if (fileId.trim().isEmpty) {
        throw ArgumentError('Google Drive File ID فارغ.');
      }

      final response = await api.files.get(
        fileId,
        downloadOptions: drive.DownloadOptions.fullMedia,
      );

      if (response is! drive.Media) {
        throw StateError('Google Drive لم يرجع بيانات الملف.');
      }

      final tempDirectory = await getTemporaryDirectory();

      final outputFile = File(
        p.join(
          tempDirectory.path,
          'grocery_pos_restore_'
          '${DateTime.now().millisecondsSinceEpoch}.zip',
        ),
      );

      try {
        await response.stream.pipe(outputFile.openWrite());
        if (await outputFile.length() == 0) {
          throw const FormatException('النسخة فارغة.');
        }
        return outputFile;
      } catch (_) {
        if (await outputFile.exists()) await outputFile.delete();
        rethrow;
      }
    });
  }

  /// حذف Backup من Google Drive
  ///
  /// ملاحظة:
  /// ملفات appDataFolder يتم حذفها نهائياً.
  Future<void> deleteBackup(String fileId) {
    return _withApi((api) async {
      if (fileId.trim().isEmpty) {
        throw ArgumentError('Google Drive File ID فارغ.');
      }

      await api.files.delete(fileId);
    });
  }
}
