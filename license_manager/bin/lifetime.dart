import 'dart:io';
import 'dart:convert';
import 'package:license_manager/issuer.dart';
import 'package:license_manager/core/security/vault.dart';

Future<void> main(List<String> args) async {
  try {
    final config = await File(args[0]).readAsString();
    final device = (await File(args[1]).readAsString()).trim();
    if (!RegExp(r'^[0-9a-fA-F-]{36}$').hasMatch(device)) {
      throw const FormatException();
    }
    final issuer = Issuer();
    final pair = await openVault(
      issuer,
      jsonDecode(config)['LICENSE_PUBLIC_KEY'],
    );
    final output = File(args[2]);
    final exists = await output.exists();
    final doc = exists
        ? await output.readAsString()
        : await issuer.issue(
            pair,
            'Developer',
            'Grocery POS',
            [device],
            1,
            DateTime.now().toUtc(),
            DateTime.utc(9999, 12, 31),
            plan: 'lifetime',
          );
    final claims = jsonDecode(jsonDecode(doc)['payload']);
    if (!await issuer.trustedDocument(doc, [config]) ||
        claims['licenseType'] != 'lifetime' ||
        claims['allowedDeviceFingerprints'].single != device ||
        DateTime.parse(claims['expiresAt']) != DateTime.utc(9999, 12, 31)) {
      throw const FormatException();
    }
    if (!exists) {
      await output.create(exclusive: true);
      await output.writeAsString(doc, flush: true);
    }
    stdout.writeln('Verified customer license.');
  } catch (_) {
    stderr.writeln(
      'Check Windows vault, key, device and existing destination. No key was replaced.',
    );
    exitCode = 1;
  }
}
