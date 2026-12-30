import 'dart:io';
import 'package:injectable/injectable.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:path/path.dart' as p;
import '../../../../core/database/app_database.dart';

@lazySingleton
class BackupDatabaseSource {
  final AppDatabase db;
  BackupDatabaseSource(this.db);
  int get version => db.schemaVersion;
  Future<String> appVersion() async =>
      (await PackageInfo.fromPlatform()).version;
  Future<File> activeFile() async {
    final rows = await db.customSelect('PRAGMA database_list').get();
    final path = rows
        .singleWhere((r) => r.data['name'] == 'main')
        .read<String>('file');
    if (path.isEmpty || !await File(path).exists()) {
      throw StateError('لم يتم العثور على قاعدة البيانات.');
    }
    return File(path);
  }

  Future<File> snapshot(Directory folder, String prefix) async {
    final path = p.join(
      folder.path,
      '${prefix}_${DateTime.now().microsecondsSinceEpoch}.sqlite',
    );
    try {
      await db.customStatement('VACUUM INTO ?', [path]);
      return File(path);
    } catch (_) {
      final partial = File(path);
      if (await partial.exists()) await partial.delete();
      rethrow;
    }
  }

  Future<void> close() => db.close();
}
