import 'dart:io';
import 'dart:convert';
import 'package:license_manager/features/developer_licenses/developer_issuer.dart';
import 'package:license_manager/issuer.dart';

Future<void> main(List<String> args) async {
  final issuer = Issuer();
  final pair = await issuer.algorithm.newKeyPair();
  final now = DateTime.now();
  final dir = args.first;
  final dev = DeveloperIssuer();
  final key = await dev.algorithm.newKeyPair();
  final customer = jsonDecode(await issuer.config(pair))['LICENSE_PUBLIC_KEY'];
  await File('$dir/developer_config.json').writeAsString(
    jsonEncode({
      'LICENSE_PUBLIC_KEY': customer,
      'DEVELOPER_PUBLIC_KEY': await dev.publicKey(key),
    }),
  );
  await File('$dir/developer.json').writeAsString(
    await dev.issue(key, 'device', now.add(const Duration(hours: 1)), {
      'logs',
    }, customerKey: customer),
  );
  await File('$dir/expired.license').writeAsString(
    await issuer.issue(
      pair,
      'expired',
      'shop',
      ['device'],
      1,
      now.subtract(const Duration(days: 8)),
      now.subtract(const Duration(days: 1)),
      plan: 'trial',
    ),
  );
  await File('$dir/renewal.license').writeAsString(
    await issuer.issue(
      pair,
      'renewal',
      'shop',
      ['device'],
      1,
      now.subtract(const Duration(hours: 1)),
      now.add(const Duration(days: 182)),
      plan: 'sixMonths',
    ),
  );
  await File(
    '${args.first}/config.json',
  ).writeAsString(await issuer.config(pair));
  await File('${args.first}/test.license').writeAsString(
    await issuer.issue(
      pair,
      'اختبار',
      'متجر',
      ['device'],
      1,
      now.subtract(const Duration(hours: 1)),
      now.add(const Duration(hours: 1)),
    ),
  );
}
