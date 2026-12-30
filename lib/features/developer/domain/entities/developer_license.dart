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

enum DeveloperDestination { sales, licenseStatus, licenseActivation }

class ActivationFailure implements Exception {
  final String message;
  const ActivationFailure(this.message);
}
