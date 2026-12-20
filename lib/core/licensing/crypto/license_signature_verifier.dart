import 'dart:convert';

import 'package:cryptography/cryptography.dart';
import 'package:injectable/injectable.dart';

import 'license_public_key.dart';

@lazySingleton
class LicenseSignatureVerifier {
  final Ed25519 _algorithm = Ed25519();

  Future<bool> verify({
    required String payload,
    required String signature,
  }) async {
    try {
      final publicKeyBytes =
          base64Decode(LicensePublicKey.value);

      final signatureBytes =
          base64Decode(signature);

      if (publicKeyBytes.length != 32 ||
          signatureBytes.length != 64) {
        return false;
      }

      final publicKey = SimplePublicKey(
        publicKeyBytes,
        type: KeyPairType.ed25519,
      );

      return await _algorithm.verify(
        utf8.encode(payload),
        signature: Signature(
          signatureBytes,
          publicKey: publicKey,
        ),
      );
    } catch (_) {
      return false;
    }
  }
}