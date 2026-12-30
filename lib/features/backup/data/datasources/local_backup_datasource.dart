import 'package:grocery_pos/core/services/product_media.dart';
import '../models/backup_manifest.dart';
import 'dart:io';
import '../../../../core/constants/app_constants.dart';

// ignore: depend_on_referenced_packages
import 'package:archive/archive_io.dart';
import 'package:injectable/injectable.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

@lazySingleton
class LocalBackupDataSource {
  static const databaseName = AppConstants.databaseName;
  static const databaseFileName = '$databaseName.sqlite';
  static const manifestFileName = 'manifest.json';

  Future<File> createArchive({
    required File snapshot,
    required int schemaVersion,
    required String appVersion,
  }) async {
    final bytes = await snapshot.readAsBytes();
    final manifest =
        BackupManifest(
          schemaVersion: schemaVersion,
          filename: databaseFileName,
          bytes: bytes.length,
        ).encode(
          appVersion: appVersion,
          platform: Platform.operatingSystem,
          time: DateTime.now(),
        );
    final archive = Archive()
      ..addFile(ArchiveFile(databaseFileName, bytes.length, bytes))
      ..addFile(ArchiveFile(manifestFileName, manifest.length, manifest));

    final media = await ProductMedia.directory();
    await for (final file in media.list(followLinks: false)) {
      if (file is! File || !_validImage(p.basename(file.path))) continue;
      final data = await file.readAsBytes();
      archive.addFile(
        ArchiveFile(
          'product_media/${p.basename(file.path)}',
          data.length,
          data,
        ),
      );
    }
    final zip = ZipEncoder().encode(archive);

    final temp = await getTemporaryDirectory();
    final stamp = DateTime.now()
        .toUtc()
        .toIso8601String()
        .replaceAll(':', '-')
        .replaceAll('.', '-');

    final output = File(p.join(temp.path, '${databaseName}_backup_$stamp.zip'));
    try {
      await output.writeAsBytes(zip, flush: true);
    } catch (_) {
      await deleteIfExists(output);
      rethrow;
    }
    return output;
  }

  bool _validImage(String name) =>
      RegExp(r'^(thumb_)?[0-9a-f-]{36}\.jpg$').hasMatch(name);
  Future<void> restoreMedia(Archive archive) async {
    final media = await ProductMedia.directory();
    for (final entry in archive.files) {
      final name = p.posix.basename(entry.name);
      if (!entry.isFile ||
          entry.name != 'product_media/$name' ||
          !_validImage(name)) {
        continue;
      }
      final file = File(p.join(media.path, name));
      if (!await file.exists()) {
        await file.writeAsBytes(entry.content as List<int>, flush: true);
      }
    }
  }

  Future<BackupExtractResult> extract(
    File zip, {
    required int maxVersion,
    required Directory folder,
  }) async {
    final archive = ZipDecoder().decodeBytes(
      await zip.readAsBytes(),
      verify: true,
    );

    ArchiveFile? dbEntry;
    ArchiveFile? manifestEntry;

    for (final entry in archive.files) {
      if (!entry.isFile) continue;

      if (entry.name == databaseFileName) {
        if (dbEntry != null) throw const FormatException('قاعدة بيانات مكررة.');
        dbEntry = entry;
      }
      if (entry.name == manifestFileName) {
        if (manifestEntry != null) {
          throw const FormatException('بيانات وصفية مكررة.');
        }
        manifestEntry = entry;
      }
    }
    if (dbEntry == null || manifestEntry == null) {
      throw const FormatException('ملفات النسخة غير مكتملة.');
    }
    final manifest = BackupManifest.decode(manifestEntry.content as List<int>);
    final bytes = dbEntry.content as List<int>;
    manifest.validate(
      bytes,
      expectedFile: databaseFileName,
      maxVersion: maxVersion,
    );
    final file = File(
      p.join(
        folder.path,
        'restore_${DateTime.now().microsecondsSinceEpoch}.tmp',
      ),
    );
    try {
      await file.writeAsBytes(bytes, flush: true);
    } catch (_) {
      await deleteIfExists(file);
      rethrow;
    }
    return (database: file, archive: archive);
  }

  Future<void> replaceDatabase(File restored, File target) async {
    for (final suffix in ['-wal', '-shm', '-journal']) {
      if (await File('${target.path}$suffix').exists()) {
        throw StateError('توجد ملفات قاعدة بيانات قيد الاستخدام');
      }
    }
    await restored.rename(target.path);
  }

  Future<void> deleteIfExists(File? file) async {
    if (file == null) return;
    try {
      if (await file.exists()) await file.delete();
    } on FileSystemException {
      // A temporary cleanup error must not undo a completed upload or restore.
    }
  }
}

typedef BackupExtractResult = ({File database, Archive archive});
