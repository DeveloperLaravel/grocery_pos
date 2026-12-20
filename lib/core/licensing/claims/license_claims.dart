import 'dart:convert';

/// The only license values that are trusted by the client.
///
/// This object is built from the signed payload, never from Drift columns.
/// The issuer should sign a payload such as:
/// `{licenseId, licenseKey, issuedAt, expiresAt, maxDevices,
/// allowedDeviceFingerprints}`.
class LicenseClaims {
  final String licenseId;
  final String licenseKey;
  final DateTime issuedAt;
  final DateTime expiresAt;
  final int maxDevices;
  final Set<String> allowedDeviceFingerprints;

  const LicenseClaims({
    required this.licenseId,
    required this.licenseKey,
    required this.issuedAt,
    required this.expiresAt,
    required this.maxDevices,
    required this.allowedDeviceFingerprints,
  });

  factory LicenseClaims.fromPayload(String payload) {
    final decoded = jsonDecode(payload);
    if (decoded is! Map<String, dynamic>) {
      throw const FormatException('License payload must be a JSON object.');
    }

    DateTime date(String key) {
      final value = decoded[key];
      final parsed = value is String
          ? DateTime.tryParse(value)
          : value is int
              ? DateTime.fromMillisecondsSinceEpoch(value, isUtc: true)
              : null;
      if (parsed == null) throw FormatException('Invalid $key.');
      return parsed.toUtc();
    }

    final licenseId = decoded['licenseId'];
    final licenseKey = decoded['licenseKey'];
    final maxDevices = decoded['maxDevices'];
    final fingerprints = decoded['allowedDeviceFingerprints'];
    if (licenseId is! String || licenseId.isEmpty ||
        licenseKey is! String || licenseKey.isEmpty ||
        maxDevices is! int || maxDevices < 1 || fingerprints is! List) {
      throw const FormatException('License payload is missing required claims.');
    }

    final devices = fingerprints.whereType<String>().where((item) => item.isNotEmpty).toSet();
    if (devices.isEmpty || devices.length > maxDevices) {
      throw const FormatException('Invalid device claims.');
    }

    return LicenseClaims(
      licenseId: licenseId,
      licenseKey: licenseKey,
      issuedAt: date('issuedAt'),
      expiresAt: date('expiresAt'),
      maxDevices: maxDevices,
      allowedDeviceFingerprints: devices,
    );
  }
}
