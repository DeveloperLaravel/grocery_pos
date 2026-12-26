class LicenseEntity {
  final int? id;
  final String licenseKey;
  final String payload;
  final String signature;
  final String status;
  final DateTime issuedAt;
  final DateTime expiresAt;
  final int maxDevices;
  final bool isOffline;
  final String? deviceFingerprint;

  const LicenseEntity(
      {this.id,
      required this.licenseKey,
      required this.payload,
      required this.signature,
      required this.status,
      required this.issuedAt,
      required this.expiresAt,
      required this.maxDevices,
      required this.isOffline,
      this.deviceFingerprint});

  bool get isExpired => !DateTime.now().toUtc().isBefore(expiresAt);

  bool expiresSoon(DateTime now) {
    final remaining = expiresAt.difference(now);
    return remaining > Duration.zero && remaining <= const Duration(days: 7);
  }
}
