import 'package:injectable/injectable.dart';

enum Permission {
  dashboard,
  database,
  logs,
  licenses,
  device,
  settings,
  saleOverride,
}

typedef DeveloperLicense = ({
  String fingerprint,
  DateTime issued,
  DateTime expires,
  Set<Permission> permissions,
});
typedef PanelInfo = ({
  DeveloperLicense license,
  String version,
  String database,
  bool sales,
});

abstract interface class DeveloperRepository implements DeveloperActivation {
  Future<DeveloperLicense?> verify();
  Future<PanelInfo> details(DeveloperLicense license);
  Future<String> read(Permission permission);
}

abstract interface class DeveloperActivation {
  Future<DeveloperLicense?> activate(String? imported);
}

@lazySingleton
class DeveloperGuard {
  DeveloperGuard(this._repository);
  final DeveloperRepository _repository;
  Future<DeveloperLicense?> activate(String? document) =>
      _repository.activate(document);
  Future<Set<Permission>> access() async {
    try {
      return (await _repository.verify())?.permissions ?? {};
    } catch (_) {
      return {};
    }
  }

  Future<PanelInfo?> panel() async {
    try {
      final license = await _repository.verify();
      if (license == null ||
          !license.permissions.contains(Permission.dashboard)) {
        return null;
      }
      return await _repository.details(license);
    } catch (_) {
      return null;
    }
  }

  Future<bool> allows(Permission permission) async =>
      (await access()).contains(permission);
  Future<String> inspect(Permission permission) async {
    if (!await allows(permission)) throw StateError('Access denied');
    return _repository.read(permission);
  }
}
