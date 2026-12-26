class LicenseDeviceEntity {
  final int id;
  final int licenseId;
  final String fingerprint;
  final String? deviceName;
  final DateTime activatedAt;
  final DateTime? lastValidatedAt;
  final bool isActive;

  const LicenseDeviceEntity(
      {required this.id,
      required this.licenseId,
      required this.fingerprint,
      this.deviceName,
      required this.activatedAt,
      this.lastValidatedAt,
      required this.isActive});
}
