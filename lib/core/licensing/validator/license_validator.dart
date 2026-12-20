import 'package:injectable/injectable.dart';

import '../../../features/licensing/domain/entities/license_entity.dart';
import '../clock/trusted_clock_service.dart';
import '../crypto/license_signature_verifier.dart';
import '../claims/license_claims.dart';

@lazySingleton
class LicenseValidator {
  final LicenseSignatureVerifier verifier;
  final TrustedClockService clock;

  LicenseValidator(this.verifier, this.clock);

  Future<LicenseClaims?> validateClaims(
    LicenseEntity license, {
    String? deviceFingerprint,
  }) async {
    if (!await verifier.verify(payload: license.payload, signature: license.signature)) {
      return null;
    }
    try {
      final claims = LicenseClaims.fromPayload(license.payload);
      final now = clock.now();
      if (!now.isBefore(claims.expiresAt) || now.isBefore(claims.issuedAt)) return null;
      if (deviceFingerprint != null &&
          !claims.allowedDeviceFingerprints.contains(deviceFingerprint)) return null;
      return claims;
    } catch (_) {
      return null;
    }
  }

  Future<bool> isValid(LicenseEntity license) async {
    return await validateClaims(license) != null;
  }
}
