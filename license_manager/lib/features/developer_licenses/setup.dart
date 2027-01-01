import 'dart:convert';
import 'dart:io';
import 'developer_issuer.dart';

const project = r'E:\grocery_pos';
const defaultSeed = r'C:\Users\hnarf\OneDrive\Desktop\انويجي\developer.seed';
const licenses = r'E:\GroceryPOS_Licenses';

class DeveloperSetup {
  DeveloperSetup(this.config, this.seed);
  final String config, seed;
  final issuer = DeveloperIssuer();
  Future<String> run({
    String? fingerprint,
    DateTime? expiration,
    Set<String>? grants,
  }) async {
    final pair = await issuer.read(File(seed));
    final pub = await issuer.publicKey(pair);
    final source = jsonDecode(await File(config).readAsString());
    final customer = base64.normalize(source['LICENSE_PUBLIC_KEY']);
    if (base64Decode(customer).length != 32 || customer == pub) {
      throw const FormatException();
    }
    // The client config owns only the customer key for this independent build.
    final file = File('$project/developer_config.json');
    if (await file.exists()) {
      final old = jsonDecode(await file.readAsString());
      if (old['LICENSE_PUBLIC_KEY'] != customer ||
          old['DEVELOPER_PUBLIC_KEY'] != pub) {
        throw const FormatException();
      }
    } else {
      await file.create(exclusive: true);
      await file.writeAsString(
        jsonEncode({
          'LICENSE_PUBLIC_KEY': customer,
          'DEVELOPER_PUBLIC_KEY': pub,
          'DEVELOPER_BUILD': true,
          for (final k in ['LICENSE_API_URL', 'LICENSE_CONTACT'])
            if (source[k] != null) k: source[k],
        }),
        flush: true,
      );
    }
    if (fingerprint == null) return file.path;
    if (!grants!.contains('dashboard')) throw const FormatException();
    final doc = await issuer.issue(
      pair,
      fingerprint,
      expiration!,
      grants,
      customerKey: customer,
      expected: pub,
    );
    final dir = await Directory('$licenses/Developer').create(recursive: true);
    final out = File.fromUri(
      (await dir.createTemp(
        DateTime.now().millisecondsSinceEpoch.toString(),
      )).uri.resolve('developer.json'),
    );
    await out.create(exclusive: true);
    await out.writeAsString(doc, flush: true);
    return out.path;
  }
}

