import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:license_manager/issuer.dart';

// Only the public configuration is emitted. The password travels through
// a redirected anonymous pipe, never through command arguments or a file.
Future<void> main(List<String> args) async {
  if (!Platform.isWindows || stdin.hasTerminal || args.length != 2) {
    throw StateError('Use the Windows provisioning script.');
  }
  final vault = File(args[1]);
  final password = stdin.readLineSync();
  if (password == null || password.length < 32) {
    throw StateError('Missing protected credential.');
  }
  final issuer = Issuer();
  if (args[0] == 'create') {
    final encrypted = await issuer.protect(password);
    await vault.create(exclusive: true);
    await vault.writeAsString(encrypted, flush: true);
  } else if (args[0] != 'verify') {
    throw ArgumentError('Invalid operation');
  }
  final pair = await issuer.unlock(await vault.readAsString(), password);
  final random = Random.secure();
  final challenge = List.generate(64, (_) => random.nextInt(256));
  final signature = await issuer.algorithm.sign(challenge, keyPair: pair);
  final config = await issuer.config(pair);
  if (!await issuer.algorithm.verify(challenge, signature: signature) ||
      base64Encode((await pair.extractPublicKey()).bytes) !=
          jsonDecode(config)['LICENSE_PUBLIC_KEY']) {
    throw StateError('Signing self-test failed.');
  }
  stdout.write(config);
}
