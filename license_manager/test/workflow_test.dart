import 'dart:convert';
import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:license_manager/features/developer_licenses/developer_issuer.dart';
import 'package:license_manager/features/licenses/plans.dart';
import 'package:license_manager/issuer.dart';
import 'package:license_manager/history.dart';
import 'package:license_manager/app/di/injection.dart';
import 'package:license_manager/manager_bloc.dart';
import 'package:cryptography/cryptography.dart';

void main() {
  test(
    'independent seed, explicit grants, signed developer envelope',
    () async {
      final dir = await Directory.systemTemp.createTemp('issuer-');
      addTearDown(() => dir.delete(recursive: true));
      final signer = DeveloperIssuer(),
          file = File('${dir.path}/developer.seed');
      final key = await signer.generate(file);
      final pair = await signer.read(file);
      final end = DateTime.now().add(const Duration(days: 1));
      final customer = await signer.publicKey(
        await signer.algorithm.newKeyPair(),
      );
      await expectLater(
        signer.generate(file),
        throwsA(isA<FileSystemException>()),
      );
      await expectLater(
        signer.issue(pair, 'device', end, {}, customerKey: key),
        throwsFormatException,
      );
      await expectLater(
        signer.issue(pair, 'device', DateTime(2020), {}, customerKey: customer),
        throwsFormatException,
      );
      final doc = jsonDecode(
        await signer.issue(
          pair,
          'device',
          end,
          {},
          customerKey: customer,
          expected: key,
        ),
      );
      final payload = base64Decode(doc['payload']);
      expect(jsonDecode(utf8.decode(payload))['permissions'], ['dashboard']);
      expect(
        await signer.algorithm.verify(
          payload,
          signature: Signature(
            base64Decode(doc['signature']),
            publicKey: await pair.extractPublicKey(),
          ),
        ),
        isTrue,
      );
      final elevated = jsonDecode(
        await signer.issue(pair, 'device', end, {
          'saleOverride',
        }, customerKey: customer),
      );
      expect(
        jsonDecode(
          utf8.decode(base64Decode(elevated['payload'])),
        )['permissions'],
        ['dashboard', 'saleOverride'],
      );
    },
  );
  test(
    'renew, encrypt and restore legacy and custom documents atomically',
    () async {
      final dir = await Directory.systemTemp.createTemp('ledger-');
      addTearDown(() => dir.delete(recursive: true));
      configure(File('${dir.path}/issues.sqlite'));
      final bloc = services<ManagerBloc>();
      addTearDown(() async {
        if (!bloc.isClosed) await bloc.close();
      });
      final issuer = Issuer(), pair = await issuer.algorithm.newKeyPair();
      final cfg = await issuer.config(pair);
      final old = await issuer.issue(
        pair,
        'Developer',
        'shop',
        ['a'],
        1,
        DateTime(2024),
        DateTime(2025),
        number: 'old',
      );
      await bloc.history.restore([old], [cfg]);
      final start = DateTime(2025);
      final end = expiry(start, 'custom', custom: DateTime(2025, 4, 12));
      final doc = await bloc.history.issue(
        'Developer',
        'shop',
        ['b'],
        1,
        start,
        end,
        () => issuer.issue(
          pair,
          'Developer',
          'shop',
          ['b'],
          1,
          start,
          end,
          plan: 'custom',
          number: claims(old)['licenseId'],
        ),
      );
      expect(claims(doc)['licenseId'], 'old');
      expect(claims(doc)['licenseType'], 'legacy');
      expect(claims(doc)['term'], 'custom');
      expect(claims(doc).containsKey('permissions'), false);

      final pass = base64Encode(issuer.cipher.newNonce());
      final encrypted = await issuer.encryptHistory(
        await bloc.history.list(),
        pass,
      );
      await bloc.close();
      final copy = History(File('${dir.path}/restored.sqlite'));
      addTearDown(copy.close);
      await copy.restore(await issuer.readHistory(encrypted, pass), [cfg]);
      expect(await copy.list(), [doc, old]);
      await expectLater(
        copy.restore([doc.replaceFirst('Developer', 'other')], [cfg]),
        throwsFormatException,
      );
      expect(await copy.list(), [doc, old]);
    },
    timeout: const Timeout(Duration(minutes: 8)),
  );
}
