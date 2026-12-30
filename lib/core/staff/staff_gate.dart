import 'package:injectable/injectable.dart';
import 'staff_store.dart';

@lazySingleton
class StaffGate {
  final StaffStore store;
  StaffGate(this.store);
  // License decisions have priority. A licensed home redirect still needs a session.
  Future<String?> afterLicense(String path, String? licenseTarget) async {
    final target = licenseTarget ?? path;
    if (target == '/developer' ||
        target == '/developer/activate' ||
        target == '/license/activate' ||
        target == '/license/expired') {
      store.session.clear();
    }
    if (licenseTarget != null && licenseTarget != '/home') {
      return licenseTarget;
    }
    final staffTarget = await redirect(target);
    return staffTarget ?? licenseTarget;
  }

  Future<String?> redirect(String path) async {
    if (const {
      '/developer',
      '/developer/activate',
      '/license',
      '/license/activate',
      '/license/status',
      '/license/expired',
    }.contains(path)) {
      return null;
    }
    try {
      if (await store.refresh()) {
        if (path == '/staff-login') return '/home';
        return store.session.allows(path) ? null : '/staff';
      }
    } catch (_) {
      store.session.clear();
    }
    return path == '/staff-login' ? null : '/staff-login';
  }
}
