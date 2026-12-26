import 'dart:convert';
import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'issuer.dart';
import 'features/customers/customer.dart';

class History extends GeneratedDatabase {
  History(File file) : super(NativeDatabase.createInBackground(file));
  @override
  int get schemaVersion => 1;
  @override
  Iterable<TableInfo<Table, Object?>> get allTables => const [];
  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) =>
        customStatement('CREATE TABLE issues (document TEXT PRIMARY KEY)'),
  );
  Future<void> _add(String document) => customStatement(
    'INSERT OR IGNORE INTO issues(document) VALUES (?)',
    [document],
  );
  Future<List<String>> list() => customSelect(
    'SELECT document FROM issues ORDER BY rowid DESC',
  ).map((r) => r.read<String>('document')).get();
  Future<void> restore(List<String> docs, List<String> configs) =>
      transaction(() async {
        final issuer = Issuer();
        for (final doc in docs.reversed) {
          if (!await issuer.trustedDocument(doc, configs)) {
            throw const FormatException('توقيع غير موثوق في نسخة السجل');
          }
          final data = jsonDecode(doc);
          final claims = jsonDecode(data['payload']);
          if (data['signature'] is! String ||
              claims['customer'] is! String ||
              claims['shop'] is! String ||
              claims['allowedDeviceFingerprints'] is! List ||
              DateTime.tryParse(claims['expiresAt']) == null ||
              DateTime.tryParse(claims['issuedAt']) == null) {
            throw const FormatException();
          }
          await _add(doc);
        }
      });

  // One authoritative ledger. Intervals are half-open; a renewal may
  // replace a device only after its previous entitlement has ended.
  Future<String> issue(
    String customer,
    String shop,
    List<String> devices,
    int limit,
    DateTime start,
    DateTime end,
    Future<String> Function() sign,
  ) => transaction(() async {
    final events =
        <({DateTime from, DateTime until, int cap, List<String> ids})>[
          (from: start, until: end, cap: limit, ids: devices),
        ];
    for (final doc in await list()) {
      final c = jsonDecode(jsonDecode(doc)['payload']);
      if (customerIdentity(c['customer'], c['shop']) !=
          customerIdentity(customer, shop)) {
        continue;
      }
      final from = DateTime.parse(c['issuedAt']);
      final until = DateTime.parse(c['expiresAt']);
      if (from.isBefore(end) && until.isAfter(start)) {
        events.add((
          from: from,
          until: until,
          cap: c['maxDevices'] as int,
          ids: (c['allowedDeviceFingerprints'] as List).cast<String>(),
        ));
      }
    }
    for (final point in events.map((e) => e.from)) {
      if (point.isBefore(start)) continue;
      final active = events.where(
        (e) => !e.from.isAfter(point) && e.until.isAfter(point),
      );
      final count = active.expand((e) => e.ids).toSet().length;
      if (active.any((e) => count > e.cap)) {
        throw const FormatException('تجاوز حد الأجهزة للتراخيص المتزامنة');
      }
    }
    final document = await sign();
    await _add(document);
    return document;
  });
}
