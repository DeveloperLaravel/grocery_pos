import 'dart:convert';
import 'dart:math';
import 'package:cryptography/cryptography.dart';
import 'package:uuid/uuid.dart';

class Issuer {
  final algorithm = Ed25519();
  final cipher = AesGcm.with256bits();
  Future<SecretKey> derive(String password, List<int> salt) => Pbkdf2(
    macAlgorithm: Hmac.sha256(),
    iterations: 600000,
    bits: 256,
  ).deriveKey(secretKey: SecretKey(utf8.encode(password)), nonce: salt);

  Future<String> protect(String password, {String? seed}) async {
    if (password.length < 12) {
      throw const FormatException('استخدم 12 محرفاً على الأقل');
    }
    final pair = seed == null
        ? await algorithm.newKeyPair()
        : await algorithm.newKeyPairFromSeed(base64Decode(seed));
    final random = Random.secure();
    final salt = List.generate(16, (_) => random.nextInt(256));
    final box = await cipher.encrypt(
      await pair.extractPrivateKeyBytes(),
      secretKey: await derive(password, salt),
    );
    return jsonEncode({
      'version': 1,
      'salt': base64Encode(salt),
      'box': base64Encode(box.concatenation()),
    });
  }

  Future<SimpleKeyPair> unlock(String vault, String password) async {
    final m = jsonDecode(vault);
    if (m['version'] != 1) throw const FormatException();
    final box = SecretBox.fromConcatenation(
      base64Decode(m['box']),
      nonceLength: 12,
      macLength: 16,
    );
    return algorithm.newKeyPairFromSeed(
      await cipher.decrypt(
        box,
        secretKey: await derive(password, base64Decode(m['salt'])),
      ),
    );
  }

  Future<String> config(SimpleKeyPair pair) async => jsonEncode({
    'LICENSE_PUBLIC_KEY': base64Encode((await pair.extractPublicKey()).bytes),
  });

  static const _historyFormat = 'grocery-pos-history-v1';

  Future<String> encryptHistory(List<String> docs, String password) async {
    if (password.length < 12) {
      throw const FormatException(
        'استخدم كلمة مرور للنسخة من 12 محرفاً على الأقل',
      );
    }
    final random = Random.secure();
    final salt = List.generate(16, (_) => random.nextInt(256));
    final box = await cipher.encrypt(
      utf8.encode(jsonEncode(docs)),
      secretKey: await derive(password, salt),
      aad: utf8.encode(_historyFormat),
    );
    return jsonEncode({
      'format': _historyFormat,
      'salt': base64Encode(salt),
      'box': base64Encode(box.concatenation()),
    });
  }

  Future<List<String>> readHistory(String input, String password) async {
    final data = jsonDecode(input);
    // Legacy plaintext exports also go through signature checks on restore.
    if (data is List) return data.cast<String>();
    if (data['format'] != _historyFormat) throw const FormatException();
    final box = SecretBox.fromConcatenation(
      base64Decode(data['box']),
      nonceLength: 12,
      macLength: 16,
    );
    final bytes = await cipher.decrypt(
      box,
      secretKey: await derive(password, base64Decode(data['salt'])),
      aad: utf8.encode(_historyFormat),
    );
    return (jsonDecode(utf8.decode(bytes)) as List).cast<String>();
  }

  Future<bool> trustedDocument(String doc, List<String> configs) async {
    final data = jsonDecode(doc);
    final payload = data['payload'] as String;
    final claims = jsonDecode(payload);
    if (claims['licenseKey'] != data['licenseKey'] ||
        claims['licenseKey'] is! String ||
        claims['licenseId'] is! String ||
        claims['maxDevices'] is! int ||
        claims['allowedDeviceFingerprints'] is! List) {
      return false;
    }
    final devices = (claims['allowedDeviceFingerprints'] as List)
        .cast<String>();
    if (devices.isEmpty ||
        devices.any((d) => d.trim().isEmpty) ||
        devices.length > (claims['maxDevices'] as int) ||
        devices.length != devices.toSet().length) {
      return false;
    }
    final bytes = base64Decode(data['signature']);
    if (bytes.length != 64) return false;
    for (final config in configs) {
      final key = base64Decode(jsonDecode(config)['LICENSE_PUBLIC_KEY']);
      if (key.length != 32) continue;
      final sig = Signature(
        bytes,
        publicKey: SimplePublicKey(key, type: KeyPairType.ed25519),
      );
      if (await algorithm.verify(utf8.encode(payload), signature: sig)) {
        return true;
      }
    }
    return false;
  }

  Future<String> issue(
    SimpleKeyPair pair,
    String customer,
    String shop,
    List<String> devices,
    int limit,
    DateTime start,
    DateTime end, {
    String? plan,
    String? phone,
    String? number,
  }) async {
    if ((number != null && number.trim().isEmpty) ||
        (plan == 'trial' && end.difference(start) != const Duration(days: 7)) ||
        (plan == 'lifetime' && end.toUtc() != DateTime.utc(9999, 12, 31)) ||
        customer.trim().isEmpty ||
        shop.trim().isEmpty ||
        devices.isEmpty ||
        devices.any((d) => d.trim().isEmpty) ||
        devices.toSet().length != devices.length ||
        devices.length > limit ||
        !end.isAfter(start)) {
      throw const FormatException('راجع الاسم والأجهزة والمدة');
    }
    final key = const Uuid().v4();
    final payload = jsonEncode({
      'licenseId': number ?? const Uuid().v4(),
      if (plan != null)
        'licenseType': const {'sixMonths', 'custom'}.contains(plan)
            ? 'legacy'
            : plan,
      if (const {'sixMonths', 'custom'}.contains(plan)) 'term': plan,
      'phone': ?phone,
      'licenseKey': key,
      'customer': customer,
      'shop': shop,
      'allowedDeviceFingerprints': devices,
      'maxDevices': limit,
      'issuedAt': start.toUtc().toIso8601String(),
      'expiresAt': end.toUtc().toIso8601String(),
    });
    final sig = await algorithm.sign(utf8.encode(payload), keyPair: pair);
    final file = jsonEncode({
      'licenseKey': key,
      'payload': payload,
      'signature': base64Encode(sig.bytes),
    });
    if (utf8.encode(file).length > 262144) {
      throw const FormatException('حجم الترخيص كبير');
    }
    return file;
  }
}
