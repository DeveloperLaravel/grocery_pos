import 'dart:convert';
import 'package:injectable/injectable.dart';
import 'package:package_info_plus/package_info_plus.dart';
import '../../../licensing/domain/repositories/license_repository.dart';
import 'package:pos_license/pos_license.dart';
import 'dart:io';

import 'package:path_provider/path_provider.dart';
import '../../../../core/database/app_database.dart';
import '../../../../core/licensing/clock/trusted_clock_service.dart';
import '../../../../core/licensing/device/device_fingerprint_service.dart';
import '../../../../core/licensing/crypto/license_public_key.dart';

import '../../domain/entities/developer_license.dart';
import '../models/developer_claims.dart';
import 'package:file_picker/file_picker.dart';

@lazySingleton
class DeveloperSource {
  DeveloperSource(this.db, this.clock, this.device, this.license);
  final AppDatabase db;
  final TrustedClockService clock;
  final DeviceFingerprintService device;
  final LicenseRepository license;

  Future<String> fingerprint() => device.getFingerprint();
  Future<String?> pickDocument() async {
    final result = await FilePicker.pickFile(
      type: FileType.custom,
      allowedExtensions: ['json'],
    );
    if (result == null) return null;
    const limit = 16384;
    if (await result.length() > limit) {
      throw const LicenseProblem('ملف المطور أكبر من 16 كيلوبايت.');
    }
    final bytes = await result.readAsBytes();
    if (bytes.length > limit) {
      throw const LicenseProblem('ملف المطور أكبر من 16 كيلوبايت.');
    }
    return utf8.decode(bytes);
  }

  Future<String> _readDocument(File file) async {
    if (await file.length() > 16384) {
      throw const LicenseProblem('ملف المطور أكبر من 16 كيلوبايت.');
    }
    return file.readAsString();
  }

  Future<DeveloperClaims?> activate(String? imported) async {
    if (!const bool.fromEnvironment('DEVELOPER_BUILD')) return null;
    const key = String.fromEnvironment('DEVELOPER_PUBLIC_KEY');
    if (key.isEmpty) {
      throw const LicenseProblem(
        'أعد بناء نسخة المطور باستخدام developer_config.json.',
      );
    }
    const slot = 'developer.signed.v1';
    final saved = await clock.storage.read(slot);
    var doc = imported ?? saved;
    if (doc == null) {
      final dir = await getApplicationSupportDirectory();
      final file = File.fromUri(dir.uri.resolve('developer.json'));
      if (!await file.exists()) return null;
      doc = await _readDocument(file);
    }
    final verified = await verifyDocument(
      doc,
      key,
      device.getFingerprint,
      () async => clock.now(
        checkFirstActivation: () async =>
            await clock.storage.read('developer.initialized') == null &&
            (await db.select(db.localLicenses).get()).isEmpty,
      ),
      strict: true,
    );
    if (verified != null && doc != saved) await clock.storage.write(slot, doc);
    if (verified != null &&
        await clock.storage.read('developer.initialized') == null) {
      await clock.storage.write('developer.initialized', '1');
    }
    return verified;
  }

  static Future<DeveloperClaims?> verifyDocument(
    String document,
    String key,
    Future<String> Function() fingerprint,
    Future<DateTime> Function() now, {
    bool strict = false,
  }) async {
    late Map<String, dynamic> claims;
    try {
      claims = await checkDeveloper(
        document,
        key,
        LicensePublicKey.configured ? LicensePublicKey.value : '',
        fingerprint,
        now,
        Permission.values.map((p) => p.name).toSet(),
      );
    } on LicenseProblem {
      if (strict) rethrow;
      return null;
    }
    return DeveloperClaims.fromVerified(claims);
  }

  Future<bool> _customer() async =>
      (await license.validate().run()).getOrElse((_) => false);
  Future<({String version, String database})> details() async {
    var version = 'غير متاح', database = 'تعذر الاتصال';
    try {
      final info = await PackageInfo.fromPlatform();
      version = '${info.version} (+${info.buildNumber})';
    } catch (_) {}
    try {
      await db.customSelect('SELECT 1').getSingle();
      database = 'متصلة • إصدار المخطط ${db.schemaVersion}';
    } catch (_) {}
    return (version: version, database: database);
  }

  Future<String> read(Permission permission) async {
    switch (permission) {
      case Permission.database:
        final rows = await db.customSelect('PRAGMA quick_check(5)').get();
        return 'إصدار المخطط  ${db.schemaVersion}\nنتيجة الفحص  ${rows.map((r) => r.data.values.first).join("\n")}';
      case Permission.logs:
        final rows = await db
            .customSelect(
              "SELECT created_at, operation, message FROM sync_logs WHERE status='failed' ORDER BY created_at DESC LIMIT 30",
            )
            .get();
        return rows
            .map(
              (r) =>
                  '${r.read<DateTime>("created_at").toLocal()}  •  ${r.data["operation"] ?? ""}\n${r.data["message"] ?? "فشلت المزامنة"}',
            )
            .join('\n\n');
      case Permission.device:
        return '${Platform.operatingSystemVersion}\nبصمة التثبيت\n${await device.getFingerprint()}';
      case Permission.licenses:
        return await _customer()
            ? 'ترخيص البيع ساري'
            : 'لا يوجد ترخيص بيع صالح';
      default:
        throw ArgumentError.value(permission);
    }
  }
}
