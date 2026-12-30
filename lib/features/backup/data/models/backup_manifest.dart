import 'dart:convert';
import 'dart:typed_data';

class BackupManifest {
  final int schemaVersion;
  final String filename;
  final int bytes;
  const BackupManifest({
    required this.schemaVersion,
    required this.filename,
    required this.bytes,
  });
  List<int> encode({
    required String appVersion,
    required String platform,
    required DateTime time,
  }) => utf8.encode(
    jsonEncode({
      'type': 'grocery_pos_backup',
      'formatVersion': 1,
      'schemaVersion': schemaVersion,
      'appVersion': appVersion,
      'createdAt': time.toUtc().toIso8601String(),
      'databaseFile': filename,
      'sourcePlatform': platform,
      'databaseSize': bytes,
    }),
  );
  factory BackupManifest.decode(List<int> data) {
    final json = jsonDecode(utf8.decode(data));
    if (json is! Map<String, dynamic> ||
        json['type'] != 'grocery_pos_backup' ||
        json['formatVersion'] != 1 ||
        json['databaseFile'] is! String ||
        json['databaseSize'] is! int) {
      throw const FormatException('صيغة النسخة غير مدعومة.');
    }
    final version = int.tryParse(json['schemaVersion'].toString());
    if (version == null || version < 1) {
      throw const FormatException('إصدار قاعدة البيانات غير صالح.');
    }
    return BackupManifest(
      schemaVersion: version,
      filename: json['databaseFile'] as String,
      bytes: json['databaseSize'] as int,
    );
  }
  void validate(
    List<int> data, {
    required String expectedFile,
    required int maxVersion,
  }) {
    if (filename != expectedFile ||
        schemaVersion > maxVersion ||
        data.length != bytes ||
        bytes < 100) {
      throw const FormatException(
        'النسخة غير مكتملة أو غير متوافقة مع إصدار التطبيق.',
      );
    }
    final header = Uint8List.fromList(data.sublist(0, 100));
    if (latin1.decode(header.sublist(0, 16)) != 'SQLite format 3\x00' ||
        ByteData.sublistView(header).getUint32(60) != schemaVersion) {
      throw const FormatException('ترويسة قاعدة البيانات غير صالحة.');
    }
  }
}
