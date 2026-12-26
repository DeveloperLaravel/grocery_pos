import 'dart:io';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:grocery_pos/core/database/app_database.dart';

void main() {
  test(
    'v11 to v14 preserves rows and adds refund records and guards',
    () async {
      final dir = await Directory.systemTemp.createTemp('grocery-upgrade-');
      final file = File('${dir.path}/fixture.sqlite');
      final old = AppDatabase.forTesting(NativeDatabase(file));
      try {
        await old.customStatement(
          'CREATE TABLE marker (id INTEGER PRIMARY KEY)',
        );
        await old.customStatement('INSERT INTO marker VALUES (42)');
        await old.customStatement('DROP TRIGGER guard_returns_sale_id_insert');
        await old.customStatement('DROP TABLE refund_records');
        await old.customStatement('PRAGMA user_version = 11');
      } finally {
        await old.close();
      }
      final db = AppDatabase.forTesting(NativeDatabase(file));
      try {
        expect(
          (await db.customSelect('SELECT id FROM marker').getSingle())
              .read<int>('id'),
          42,
        );
        expect(await db.select(db.refundRecords).get(), isEmpty);
        await expectLater(
          db.returnsDao.createReturn(returnNumber: 'missing', saleId: 123),
          throwsA(
            predicate<Object>((e) => e.toString().contains('FOREIGN KEY')),
          ),
        );
        expect(
          await db.customSelect('PRAGMA foreign_key_check').get(),
          isEmpty,
        );
      } finally {
        await db.close();
        await file.delete();
        await dir.delete();
      }
    },
  );
  test(
    'v13 restores missing keys without discarding rows or reusing IDs',
    () async {
      final dir = await Directory.systemTemp.createTemp('pos-v13-');
      final file = File('${dir.path}/fixture.sqlite');
      addTearDown(() async {
        await file.delete();
        await dir.delete();
      });
      final old = AppDatabase.forTesting(NativeDatabase(file));
      try {
        await old.customStatement('DROP TABLE reference_test_children');
        await old.customStatement(
          'CREATE TABLE reference_test_children (id INTEGER PRIMARY KEY AUTOINCREMENT, parent_id INTEGER NOT NULL)',
        );
        await old.customStatement(
          'INSERT INTO reference_test_parents VALUES (1)',
        );
        await old.customStatement(
          'INSERT INTO reference_test_children VALUES (1,1),(2,99),(9,1)',
        );
        await old.customStatement(
          'DELETE FROM reference_test_children WHERE id=9',
        );
        await old.customStatement("INSERT INTO stores (name) VALUES ('store')");
        await old.customStatement(
          "INSERT INTO sales (invoice_number,store_id) VALUES ('S1',1)",
        );
        await old.customStatement(
          "INSERT INTO returns (return_number,sale_id) VALUES ('R1',1)",
        );
        await old.customStatement('PRAGMA user_version = 13');
      } finally {
        await old.close();
      }
      final db = AppDatabase.forTesting(NativeDatabase(file));
      addTearDown(db.close);
      final record = await db.select(db.returns).getSingle();
      expect(record.returnNumber, 'R1');
      expect(record.returnType, 'partial');
      expect(record.status, 'draft');
      expect(record.refundStatus, 'pending');
      await expectLater(
        db.customStatement("UPDATE returns SET status='invalid'"),
        throwsA(predicate<Object>((e) => e.toString().contains('CHECK'))),
      );
      final rows = await db.select(db.referenceTestChildren).get();
      expect(rows.map((r) => r.parentId), unorderedEquals([1, 99]));
      await expectLater(
        db.customStatement(
          'INSERT INTO reference_test_children(parent_id) VALUES (99)',
        ),
        throwsA(predicate<Object>((e) => e.toString().contains('FOREIGN KEY'))),
      );
      await db.customStatement(
        'INSERT INTO reference_test_children(parent_id) VALUES (1)',
      );
      expect(
        (await db.select(db.referenceTestChildren).get()).map((r) => r.id),
        contains(10),
      );
    },
  );

  test(
    'all declared foreign keys and return defaults are present in SQLite',
    () async {
      final db = AppDatabase.forTesting(NativeDatabase.memory());
      addTearDown(db.close);
      final keys = await db
          .customSelect(
            "SELECT m.name, fk.* FROM sqlite_master m JOIN pragma_foreign_key_list(m.name) fk WHERE m.type='table'",
          )
          .get();
      expect(keys, hasLength(100));
      final info = await db.customSelect('PRAGMA table_info("returns")').get();
      for (final entry in {
        'return_type': 'partial',
        'status': 'draft',
        'refund_status': 'pending',
      }.entries) {
        final row = info.singleWhere(
          (r) => r.read<String>('name') == entry.key,
        );
        expect(row.read<int>('notnull'), 1);
        expect(row.read<String>('dflt_value'), "'${entry.value}'");
      }
    },
  );
}
