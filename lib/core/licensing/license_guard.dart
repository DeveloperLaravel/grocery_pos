import '../../features/developer/domain/repositories/developer.dart';
import 'package:injectable/injectable.dart';

import '../../features/licensing/domain/repositories/license_repository.dart';

enum LicenseAccess { allowed, expired, blocked }

@lazySingleton
class LicenseGuard {
  final LicenseRepository repository;

  final DeveloperGuard developer;
  LicenseGuard(this.repository, this.developer);
  Future<String?> redirect(String path) async {
    const dev = bool.fromEnvironment('DEVELOPER_BUILD');
    if (dev && path == '/developer/activate') return null;
    final permissions = await developer.access();
    final panel = permissions.contains(Permission.dashboard);
    if (dev) {
      if (!panel) return '/developer/activate';
      if (path == '/developer') return null;
      if (path == '/splash' || !permissions.contains(Permission.saleOverride)) {
        return '/developer';
      }
      return path == '/license/expired' ? '/home' : null;
    }
    if (const {
      '/license',
      '/license/status',
      '/license/activate',
    }.contains(path)) {
      return null;
    }
    if (path == '/developer') return '/license/activate';
    final access = await check();
    if (access == LicenseAccess.expired) {
      return path == '/license/expired' ? null : '/license/expired';
    }
    if (access != LicenseAccess.allowed) return '/license/activate';
    return path == '/splash' || path == '/license/expired' ? '/home' : null;
  }

  Future<LicenseAccess> check() async {
    if (const bool.fromEnvironment('DEVELOPER_BUILD')) {
      final permissions = await developer.access();
      return permissions.contains(Permission.dashboard) &&
              permissions.contains(Permission.saleOverride)
          ? LicenseAccess.allowed
          : LicenseAccess.blocked;
    }
    final result = await repository.validate().run();
    return result.match(
      (failure) => failure.code == 'expired'
          ? LicenseAccess.expired
          : LicenseAccess.blocked,
      (valid) => valid ? LicenseAccess.allowed : LicenseAccess.blocked,
    );
  }

  Future<bool> canUseLicensedFeatures() async =>
      await check() == LicenseAccess.allowed;
}
