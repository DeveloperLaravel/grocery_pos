// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cash_movements_dao.dart';

// ignore_for_file: type=lint
mixin _$CashMovementsDaoMixin on DatabaseAccessor<AppDatabase> {
  $StoresTable get stores => attachedDatabase.stores;
  $PosTerminalsTable get posTerminals => attachedDatabase.posTerminals;
  $CashRegistersTable get cashRegisters => attachedDatabase.cashRegisters;
  $CashierShiftsTable get cashierShifts => attachedDatabase.cashierShifts;
  $CashMovementsTable get cashMovements => attachedDatabase.cashMovements;
  CashMovementsDaoManager get managers => CashMovementsDaoManager(this);
}

class CashMovementsDaoManager {
  final _$CashMovementsDaoMixin _db;
  CashMovementsDaoManager(this._db);
  $$StoresTableTableManager get stores =>
      $$StoresTableTableManager(_db.attachedDatabase, _db.stores);
  $$PosTerminalsTableTableManager get posTerminals =>
      $$PosTerminalsTableTableManager(_db.attachedDatabase, _db.posTerminals);
  $$CashRegistersTableTableManager get cashRegisters =>
      $$CashRegistersTableTableManager(_db.attachedDatabase, _db.cashRegisters);
  $$CashierShiftsTableTableManager get cashierShifts =>
      $$CashierShiftsTableTableManager(_db.attachedDatabase, _db.cashierShifts);
  $$CashMovementsTableTableManager get cashMovements =>
      $$CashMovementsTableTableManager(_db.attachedDatabase, _db.cashMovements);
}
