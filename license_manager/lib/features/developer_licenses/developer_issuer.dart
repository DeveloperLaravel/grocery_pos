import 'dart:convert';
import 'dart:io';
import 'package:cryptography/cryptography.dart';

const permissions = {
  'dashboard': 'لوحة المطور',
  'database': 'قاعدة البيانات',
  'logs': 'السجلات',
  'device': 'الجهاز',
  'licenses': 'التراخيص',
  'settings': 'الإعدادات',
  'saleOverride': 'استثناء البيع دون ترخيص عميل',
};

class DeveloperIssuer {
  final algorithm = Ed25519();
  Future<SimpleKeyPair> read(File file) async => algorithm.newKeyPairFromSeed(
    base64Decode((await file.readAsString()).trim()),
  );
  Future<String> generate(File file) async {
    final pair = await algorithm.newKeyPair();
    await file.create(exclusive: true);
    await file.writeAsString(
      base64Encode(await pair.extractPrivateKeyBytes()),
      flush: true,
    );
    return publicKey(pair);
  }

  Future<String> publicKey(SimpleKeyPair pair) async =>
      base64Encode((await pair.extractPublicKey()).bytes);
  Future<String> issue(
    SimpleKeyPair pair,
    String fingerprint,
    DateTime expires,
    Set<String> selected, {
    required String customerKey,
    String? expected,
  }) async {
    final now = DateTime.now().toUtc();
    final key = await publicKey(pair);
    if (base64Decode(customerKey).length != 32 ||
        key == base64.normalize(customerKey) ||
        (expected != null && key != expected) ||
        fingerprint.trim().isEmpty ||
        !expires.isAfter(now) ||
        !permissions.keys.toSet().containsAll(selected)) {
      throw const FormatException();
    }
    final payload = utf8.encode(
      jsonEncode({
        'type': 'grocery-pos/developer/v1',
        'fingerprint': fingerprint.trim(),
        'issued': now.millisecondsSinceEpoch,
        'expires': expires.millisecondsSinceEpoch,
        'permissions': {'dashboard', ...selected}.toList(),
      }),
    );
    final signature = await algorithm.sign(payload, keyPair: pair);
    final doc = jsonEncode({
      'payload': base64Encode(payload),
      'signature': base64Encode(signature.bytes),
    });
    if (utf8.encode(doc).length > 16384) throw const FormatException();
    return doc;
  }
}
