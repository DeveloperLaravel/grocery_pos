import 'dart:convert';
import 'dart:io';
import 'package:license_manager/features/developer_licenses/developer_issuer.dart';

Future<void> main(List<String> args) async {
  try {
    if (args.length < 3) {
      throw StateError('Usage: dart run issue_developer.dart ROOT INSTALLATION_ID DAYS [permissions...]');
    }
    final root = Directory(args[0]).absolute;
    final id = args[1].trim();
    final days = int.tryParse(args[2]);
    final grants = {'dashboard', ...args.skip(3)};
    if (id.isEmpty || days == null || days < 1 ||
        !permissions.keys.toSet().containsAll(grants)) {
      throw StateError('Check device ID, days and permission names.');
    }
    final files = root.listSync(recursive: true, followLinks: false).whereType<File>();
    File one(RegExp pattern, String name) {
      final matches = files.where((f) => pattern.hasMatch(f.uri.pathSegments.last.toLowerCase())).toList();
      if (matches.length != 1) {
        throw StateError('Expected one $name in ${root.path}, found ${matches.length}. Select a more specific directory or export the missing file.');
      }
      return matches.single;
    }
    final config = one(RegExp(r'^developer_config(_new)?\.json$'), 'developer_config.json');
    final seed = one(RegExp(r'^developer\.seed$'), 'developer.seed');
    final data = jsonDecode(await config.readAsString()) as Map<String,dynamic>;
    final customer = normalizeDeveloperKey(data['LICENSE_PUBLIC_KEY'] as String);
    final expected = normalizeDeveloperKey(data['DEVELOPER_PUBLIC_KEY'] as String);
    final issuer = DeveloperIssuer();
    final pair = await issuer.read(seed);
    if (await issuer.publicKey(pair) != expected) {
      throw StateError('Developer seed does not match the selected config.');
    }
    final expires = DateTime.now().toUtc().add(Duration(days: days));
    final output = File.fromUri(root.uri.resolve('issued-${DateTime.now().microsecondsSinceEpoch}/developer.json'));
    stdout.writeln('Config: ${config.path}\nDevice: $id\nExpires UTC: $expires\nPermissions: ${grants.join(", ")}\nOutput: ${output.path}');
    stdout.write('Type YES to issue: ');
    if (stdin.readLineSync()?.trim() != 'YES') {
      stdout.writeln('Cancelled.');
      return;
    }
    final doc = await issuer.issue(pair, id, expires, grants,
        customerKey: customer, expected: expected);
    await output.parent.create();
    await output.create(exclusive: true);
    await output.writeAsString(doc, flush: true);
    stdout.writeln('Saved: ${output.path}');
  } on StateError catch (e) {
    stderr.writeln(e.message);
    exitCode = 1;
  } on FileSystemException catch (e) {
    stderr.writeln('Check file access: ${e.path}');
    exitCode = 1;
  } catch (_) {
    stderr.writeln('Could not issue. Check the JSON, seed, and issuer version.');
    exitCode = 1;
  }
}

String normalizeDeveloperKey(String input) {
  final bytes = base64Decode(input.trim());
  if (bytes.length != 32) {
    throw const FormatException('Invalid public key length');
  }
  return base64Encode(bytes);
}
