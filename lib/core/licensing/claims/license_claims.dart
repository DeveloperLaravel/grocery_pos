import 'dart:convert';

/// The only license values that are trusted by the client.
///
/// This object is built from the signed payload, never from Drift columns.
/// The issuer should sign a payload such as:
/// `{licenseId, licenseKey, issuedAt, expiresAt, maxDevices,
/// allowedDeviceFingerprints}`.
class LicenseClaims {
  final String licenseId;
  final String plan;
  String get label => switch (plan) {
    'trial' => 'تجريبي ٧ أيام',
    'monthly' => 'شهري',
    'quarterly' => 'ربع سنوي',
    'sixMonths' => 'ستة أشهر',
    'custom' => 'مدة مخصصة',
    'yearly' => 'سنوي',
    'lifetime' => 'دائم',
    _ => 'محدد المدة',
  };
  String get summary {
    if (plan == 'lifetime') return 'دائم • بلا انتهاء';
    final day = expiresAt.toLocal().toString().split(' ').first;
    final left =
        (expiresAt.difference(DateTime.now()).inMilliseconds / 86400000)
            .ceil()
            .clamp(0, 3652500);
    return '$label • ينتهي $day • الأيام المتبقية $left';
  }

  final String licenseKey;
  final DateTime issuedAt;
  final DateTime expiresAt;
  final int maxDevices;
  final Set<String> allowedDeviceFingerprints;

  const LicenseClaims({
    this.plan = 'legacy',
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
    if (licenseId is! String ||
        licenseId.trim().isEmpty ||
        licenseKey is! String ||
        licenseKey.trim().isEmpty ||
        maxDevices is! int ||
        maxDevices < 1 ||
        fingerprints is! List) {
      throw const FormatException(
        'License payload is missing required claims.',
      );
    }

    final devices = fingerprints
        .whereType<String>()
        .where((item) => item.trim().isNotEmpty)
        .toSet();
    if (devices.length != fingerprints.length ||
        devices.isEmpty ||
        devices.length > maxDevices) {
      throw const FormatException('Invalid device claims.');
    }

    final plan = decoded.containsKey('licenseType')
        ? decoded['licenseType']
        : 'legacy';
    final start = date('issuedAt'), end = date('expiresAt');
    if (!end.isAfter(start) ||
        !const {
          'trial',
          'monthly',
          'quarterly',
          'yearly',
          'lifetime',
          'legacy',
        }.contains(plan) ||
        (plan == 'lifetime' && end != DateTime.utc(9999, 12, 31)) ||
        (plan == 'trial' && end.difference(start) != const Duration(days: 7))) {
      throw const FormatException('Invalid license period');
    }
    return LicenseClaims(
      plan:
          plan == 'legacy' &&
              const {'sixMonths', 'custom'}.contains(decoded['term'])
          ? decoded['term'] as String
          : plan as String,
      licenseId: licenseId,
      licenseKey: licenseKey,
      issuedAt: start,
      expiresAt: end,
      maxDevices: maxDevices,
      allowedDeviceFingerprints: Set.unmodifiable(devices),
    );
  }
}
