import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:grocery_pos/core/database/app_database.dart';
import 'package:grocery_pos/core/database/licensed_writes.dart';

void main() {
  test('a denied second write rolls back the entire transaction', () async {
    var allowed = true;
    final guard = LicensedWrites();
    final db =
        AppDatabase.forTesting(NativeDatabase.memory().interceptWith(guard));
    addTearDown(db.close);
    guard.authorize = () async {
      await db.select(db.localLicenses).get();
      return allowed;
    };
    await db.select(db.products).get();
    await expectLater(db.transaction(() async {
      await db.into(db.products).insert(ProductsCompanion.insert(name: 'A'));
      allowed = false;
      await db.into(db.products).insert(ProductsCompanion.insert(name: 'B'));
    }), throwsStateError);
    expect(await db.select(db.products).get(), isEmpty);
    await expectLater(
        db.customStatement('DELETE FROM products'), throwsStateError);
  });
}
