import 'dart:io';
import 'package:flutter/services.dart' show PlatformException;
import 'package:injectable/injectable.dart';
import 'package:pos_license/pos_license.dart';
import '../../domain/entities/developer_license.dart';
import '../../domain/repositories/developer_repository.dart';
import '../datasources/developer_source.dart';
import '../mappers/developer_mapper.dart';

Future<T> _translate<T>(Future<T> Function() work) async {
  try {
    return await work();
  } on LicenseProblem catch (e) {
    throw ActivationFailure(e.message);
  } on StateError {
    throw const ActivationFailure(
      'تعذر التحقق من سجل الوقت الآمن. تحقق من ساعة الجهاز.',
    );
  } on FileSystemException {
    throw const ActivationFailure(
      'تعذر قراءة الملف. تحقق من المسار وإذن القراءة.',
    );
  } on PlatformException {
    throw const ActivationFailure('تعذر فتح منتقي الملفات أو التخزين الآمن.');
  }
}

@LazySingleton(as: DeveloperRepository)
class LocalDeveloperRepository implements DeveloperRepository {
  final DeveloperSource source;
  LocalDeveloperRepository(this.source);
  @override
  Future<DeveloperLicense?> verify() => activate(null);
  @override
  Future<DeveloperLicense?> activate(String? imported) =>
      _translate(() async => (await source.activate(imported))?.toDomain());
  static Future<DeveloperLicense?> verifyDocument(
    String document,
    String key,
    Future<String> Function() fingerprint,
    Future<DateTime> Function() now, {
    bool strict = false,
  }) async => (await DeveloperSource.verifyDocument(
    document,
    key,
    fingerprint,
    now,
    strict: strict,
  ))?.toDomain();
  @override
  Future<PanelInfo> details(DeveloperLicense license) async {
    final values = await source.details();
    return (
      license: license,
      version: values.version,
      database: values.database,
      sales: license.permissions.contains(Permission.saleOverride),
    );
  }

  @override
  Future<String> read(Permission permission) => source.read(permission);
}

@LazySingleton(as: DeveloperImportRepository)
class LocalDeveloperImportRepository implements DeveloperImportRepository {
  final DeveloperSource source;
  final DeveloperRepository repository;
  LocalDeveloperImportRepository(this.source, this.repository);
  @override
  Future<String> fingerprint() => _translate(source.fingerprint);
  @override
  Future<DeveloperLicense?> selectAndActivate() => _translate(() async {
    final document = await source.pickDocument();
    if (document == null) return null;
    return repository.activate(document);
  });
}
