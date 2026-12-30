import 'dart:io';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:path_provider/path_provider.dart';
import '../../../../core/error/failure.dart';
import '../../domain/entities/backup_file.dart';
import '../../domain/repositories/backup_repository.dart';
import '../datasources/backup_database_source.dart';
import '../datasources/google_auth_datasource.dart';
import '../datasources/google_drive_datasource.dart';
import '../datasources/local_backup_datasource.dart';
import '../mappers/drive_backup_mapper.dart';

@LazySingleton(as: BackupRepository)
class BackupRepositoryImpl implements BackupRepository {
  final GoogleAuthDataSource auth;
  final GoogleDriveDataSource drive;
  final LocalBackupDataSource local;
  final BackupDatabaseSource database;
  BackupRepositoryImpl(this.auth, this.drive, this.local, this.database);
  bool _busy = false;
  bool _closed = false;

  TaskEither<Failure, T> _run<T>(
    String message,
    Future<T> Function() action,
  ) => TaskEither.tryCatch(
    () async {
      if (_closed || _busy) throw const _Unavailable();
      _busy = true;
      try {
        return await action();
      } finally {
        _busy = false;
      }
    },
    (error, trace) {
      if (_closed) {
        return const UnknownFailure(
          code: restartAfterRestore,
          message:
              'تعذّر إتمام الاستعادة. أعد تشغيل التطبيق وتحقق من البيانات ونسخة الأمان.',
        );
      }
      if (error is _Unavailable) {
        return const UnknownFailure(message: 'انتظر اكتمال العملية الحالية.');
      }
      if (error is FileSystemException) {
        return const UnknownFailure(
          message: 'تعذر الوصول إلى الملفات. تحقق من مساحة الجهاز والأذونات.',
        );
      }
      if (error is DriveLinkFailure) {
        return UnknownFailure(message: error.message);
      }
      if (error is SocketException) {
        return const UnknownFailure(
          message: 'تحقق من اتصال الإنترنت ثم أعد المحاولة.',
        );
      }
      if (error is UnsupportedError) {
        return const UnknownFailure(
          message: 'النسخ متاح على Windows وAndroid.',
        );
      }
      return UnknownFailure(message: message);
    },
  );
  @override
  TaskEither<Failure, Unit> connect({
    void Function(void Function()? cancel)? onWaiting,
  }) => _run('تعذّر ربط Google Drive. تحقق من الحساب والأذونات.', () async {
    await auth.connect(onWaiting: onWaiting);
    return unit;
  });
  @override
  TaskEither<Failure, Unit> disconnect() => _run('تعذّر فصل الحساب.', () async {
    await auth.disconnect();
    return unit;
  });
  @override
  TaskEither<Failure, bool> isConnected() =>
      _run('تعذر التحقق من اتصال الحساب.', auth.isConnected);
  @override
  TaskEither<Failure, List<BackupFile>> getBackups() => _run(
    'تعذر تحميل النسخ. حدّث القائمة أو أعد ربط الحساب.',
    () async => (await drive.listBackups())
        .map((m) => m.toDomain())
        .toList(growable: false),
  );
  @override
  TaskEither<Failure, BackupFile> createBackup() => _run(
    'تعذر إنشاء النسخة أو رفعها. تحقق من مساحة التخزين والاتصال.',
    () async {
      final snapshot = await database.snapshot(
        await getTemporaryDirectory(),
        'pos_snapshot',
      );
      File? zip;
      try {
        final archive = await local.createArchive(
          snapshot: snapshot,
          schemaVersion: database.version,
          appVersion: await database.appVersion(),
        );
        zip = archive;
        return (await drive.uploadBackup(archive)).toDomain();
      } finally {
        await local.deleteIfExists(zip);
        await local.deleteIfExists(snapshot);
      }
    },
  );
  @override
  TaskEither<Failure, Unit> restoreBackup(String fileId) =>
      _run('تعذرت الاستعادة. تحقق من سلامة النسخة وتوافق إصدارها.', () async {
        final zip = await drive.downloadBackup(fileId);
        File? staged;
        try {
          final target = await database.activeFile();
          final extracted = await local.extract(
            zip,
            maxVersion: database.version,
            folder: target.parent,
          );
          staged = extracted.database;
          await database.snapshot(target.parent, 'grocery_pos_before_restore');
          await local.restoreMedia(extracted.archive);
          _closed = true;
          await database.close();
          await local.replaceDatabase(extracted.database, target);
          return unit;
        } finally {
          await local.deleteIfExists(staged);
          await local.deleteIfExists(zip);
        }
      });
  @override
  TaskEither<Failure, Unit> deleteBackup(String fileId) =>
      _run('تعذّر حذف النسخة من Google Drive.', () async {
        await drive.deleteBackup(fileId);
        return unit;
      });
}

class _Unavailable implements Exception {
  const _Unavailable();
}
