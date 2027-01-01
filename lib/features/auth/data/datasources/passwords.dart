import 'dart:convert';
import 'dart:math';
import 'dart:isolate';
import 'package:cryptography/cryptography.dart';
import '../../domain/usecases/credentials.dart';

Future<List<int>> _derive(String value, List<int> salt) =>
    Isolate.run(() async {
      final algo = Argon2id(
        memory: 19456,
        iterations: 2,
        parallelism: 1,
        hashLength: 32,
      );
      return (await algo.deriveKeyFromPassword(
        password: value,
        nonce: salt,
      )).extractBytes();
    });
Future<String> protect(String value) async {
  validatePassword(value);
  final rng = Random.secure();
  final salt = List.generate(16, (_) => rng.nextInt(256));
  return 'v1:${base64Encode(salt)}:${base64Encode(await _derive(value, salt))}';
}

Future<bool> matches(String value, String encoded) async {
  final parts = encoded.split(':');
  if (parts.first != 'v1' || value.length > 128) return false;
  return Mac(await _derive(value, base64Decode(parts[1]))) ==
      Mac(base64Decode(parts[2]));
}
