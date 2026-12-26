import '../../error/failure.dart';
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

  Future<LicenseClaims?> validateClaims(LicenseEntity license,
      {required String deviceFingerprint, bool firstActivation = false}) async {
    try {
      return await checked(license,
          deviceFingerprint: deviceFingerprint,
          firstActivation: firstActivation);
    } catch (_) {
      return null;
    }
  }

  Future<LicenseClaims> checked(
    LicenseEntity license, {
    required String deviceFingerprint,
    bool firstActivation = false,
  }) async {
    if (!await verifier.verify(
        payload: license.payload, signature: license.signature)) {
      throw const LicenseFailure(message: 'توقيع الترخيص غير صحيح.');
    }
    try {
      final claims = LicenseClaims.fromPayload(license.payload);
      if (claims.licenseKey != license.licenseKey ||
          !claims.allowedDeviceFingerprints.contains(deviceFingerprint)) {
        throw const LicenseFailure(
            message: 'الترخيص لا يطابق الجهاز أو المفتاح.');
      }
      final now = await clock.now(firstActivation: firstActivation);
      if (now.isBefore(claims.issuedAt)) {
        throw const LicenseFailure(message: 'لم يبدأ الترخيص بعد.');
      }
      if (!now.isBefore(claims.expiresAt)) {
        throw const LicenseFailure(
            code: 'expired', message: 'انتهى الترخيص. استورد ملف التجديد.');
      }
      return claims;
    } on LicenseFailure {
      rethrow;
    } on FormatException {
      throw const LicenseFailure(message: 'بيانات الترخيص غير سليمة.');
    } catch (_) {
      throw const LicenseFailure(
          code: 'clock',
          message:
              'تعذر التحقق من الوقت الآمن. راجع ساعة الجهاز والتخزين الآمن.');
    }
  }

  Future<bool> isValid(LicenseEntity license, String fingerprint) async {
    return await validateClaims(license, deviceFingerprint: fingerprint) !=
        null;
  }
}
