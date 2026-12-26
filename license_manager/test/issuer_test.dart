import 'dart:convert';
import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:license_manager/issuer.dart';
import 'package:license_manager/history.dart';
import 'package:license_manager/manager_bloc.dart';
import 'package:uuid/uuid.dart';

void main() {
  test(
    'encrypted seed round trip and signing',
    () async {
      final issuer = Issuer();
      final password = const Uuid().v4();
      final pair = await issuer.algorithm.newKeyPair();
      final seed = base64Encode(await pair.extractPrivateKeyBytes());
      final vault = await issuer.protect(password, seed: seed);
      expect(vault.contains(seed), isFalse);
      final restored = await issuer.unlock(vault, password);
      expect(await issuer.config(restored), await issuer.config(pair));
      await expectLater(
        issuer.unlock(vault, const Uuid().v4()),
        throwsA(anything),
      );
    },
    timeout: const Timeout(Duration(minutes: 4)),
  );
  test('history restore is idempotent and bloc loads it', () async {
    final dir = await Directory.systemTemp.createTemp();
    final history = History(File('${dir.path}/history.db'));
    final bloc = ManagerBloc(history);
    try {
      final issuer = Issuer();
      final pair = await issuer.algorithm.newKeyPair();
      final config = await issuer.config(pair);
      final doc = await issuer.issue(
        pair,
        'عميل',
        'محل',
        ['a'],
        1,
        DateTime.utc(2026),
        DateTime.utc(2027),
      );
      await expectLater(
        history.restore([doc.replaceFirst('عميل', 'تغيير'), doc], [config]),
        throwsFormatException,
      );
      expect(await history.list(), isEmpty);
      await history.restore(await issuer.readHistory(jsonEncode([doc]), ''), [
        config,
      ]);
      await history.restore([doc], [config]);
      final done = bloc.stream.firstWhere((s) => !s.busy);
      bloc.add((
        type: ActionType.load,
        fields: <String>[],
        trustFiles: <String>[],
        source: null,
        target: null,
      ));
      expect((await done).docs, [doc]);
      Future<String> issue(String id, int year) {
        final start = DateTime.utc(year);
        final end = DateTime.utc(year + 1);
        return history.issue(
          ' عميل ',
          'محل',
          [id],
          1,
          start,
          end,
          () => issuer.issue(pair, 'عميل', 'محل', [id], 1, start, end),
        );
      }

      await expectLater(issue('b', 2026), throwsFormatException);
      expect(await history.list(), [doc]);
      await issue('a', 2026);
      await issue('b', 2027);
      expect(await history.list(), hasLength(3));
    } finally {
      await bloc.close();
      await dir.delete(recursive: true);
    }
  });
  test(
    'backup encryption rejects the wrong password',
    () async {
      final issuer = Issuer();
      final secret = const Uuid().v4();
      final encrypted = await issuer.encryptHistory([
        'بيانات الاختبار',
      ], secret);
      expect(encrypted, isNot(contains('بيانات الاختبار')));
      expect(await issuer.readHistory(encrypted, secret), ['بيانات الاختبار']);
      await expectLater(
        issuer.readHistory(encrypted, const Uuid().v4()),
        throwsA(anything),
      );
    },
    timeout: const Timeout(Duration(minutes: 4)),
  );
}
