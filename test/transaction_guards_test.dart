import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:grocery_pos/core/database/app_database.dart';

void main() {
  late AppDatabase db;
  setUp(() => db = AppDatabase.forTesting(NativeDatabase.memory()));
  tearDown(() => db.close());
  test('posted journal entries survive a direct delete attempt', () async {
    await db.customStatement("""
      INSERT INTO journal_entries
        (entry_number, entry_date, description, status, total_debit, total_credit)
      VALUES ('posting', 1000, 'test', 'posted', 1234, 1234)
    """);
    await expectLater(
        db.delete(db.journalEntries).go(),
        throwsA(
            predicate<Object>((e) => e.toString().contains('posted journal'))));
    expect(await db.select(db.journalEntries).get(), hasLength(1));
  });
  test('empty sales cannot be posted', () async {
    await expectLater(
        db.salesDao
            .createSaleWithItems(sale: const SalesCompanion(), items: []),
        throwsArgumentError);
    expect(await db.select(db.sales).get(), isEmpty);
  });
  test('nonpositive stock movements leave no rows', () async {
    await expectLater(
        db.stockMovementsDao.recordMovement(
            storeId: 1,
            productId: 1,
            movementNumber: 'test',
            movementType: 'sale',
            enteredQuantity: -1),
        throwsArgumentError);
    expect(await db.select(db.stockMovements).get(), isEmpty);
    expect(await db.select(db.productStocks).get(), isEmpty);
  });
  test('returns require an existing sale', () async {
    await expectLater(
        db.returnsDao.createReturn(returnNumber: 'test', saleId: 1),
        throwsA(
            predicate<Object>((e) => e.toString().contains('FOREIGN KEY'))));
    expect(await db.select(db.returns).get(), isEmpty);
  });
}
