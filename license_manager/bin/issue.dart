import 'dart:io';
import 'dart:convert';
import 'package:license_manager/features/developer_licenses/developer_issuer.dart';

Future<void> main(List<String> args) async {
  try {
    final signer = DeveloperIssuer();
    if (args.length == 2 && args.first == 'keygen') {
      stdout.writeln(await signer.generate(File(args.last)));
      return;
    }
    if (args.length < 5 || args.first != 'issue' || !args[3].endsWith('Z')) {
      throw const FormatException();
    }
    final config = jsonDecode(
      await File(
        args.length > 5 ? args[5] : 'license_config.json',
      ).readAsString(),
    );
    final doc = await signer.issue(
      await signer.read(File(args[1])),
      args[2],
      DateTime.parse(args[3]),
      args[4].split(',').where((e) => e.isNotEmpty).toSet(),
      customerKey: config['LICENSE_PUBLIC_KEY'],
      expected: config['DEVELOPER_PUBLIC_KEY'],
    );
    final file = File('developer.json');
    await file.create(exclusive: true);
    await file.writeAsString(doc, flush: true);
  } catch (_) {
    stderr.writeln(
      'Check key, config, device, permissions, UTC expiry and output path.',
    );
    exitCode = 1;
  }
}
