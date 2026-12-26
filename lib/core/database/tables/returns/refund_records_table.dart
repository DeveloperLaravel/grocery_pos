import 'package:drift/drift.dart';
import 'returns_table.dart';
import '../pos/cashier_shifts_table.dart';

@DataClassName('RefundRecordDb')
class RefundRecords extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get returnId => integer().references(Returns, #id)();
  TextColumn get operationKey => text().unique().withLength(min: 1, max: 100)();
  IntColumn get amountMillimes => integer()();
  TextColumn get method => text()();
  IntColumn get shiftId =>
      integer().nullable().references(CashierShifts, #id)();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  @override
  List<String> get customConstraints => [
        'CHECK (amount_millimes > 0)',
        "CHECK (method IN ('cash','card','bank_transfer'))",
        "CHECK ((method = 'cash') = (shift_id IS NOT NULL))",
      ];
}
