// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cashier_shifts_dao.dart';

// ignore_for_file: type=lint
mixin _$CashierShiftsDaoMixin on DatabaseAccessor<AppDatabase> {
  $StoresTable get stores => attachedDatabase.stores;
  $PosTerminalsTable get posTerminals => attachedDatabase.posTerminals;
  $CashRegistersTable get cashRegisters => attachedDatabase.cashRegisters;
  $CashierShiftsTable get cashierShifts => attachedDatabase.cashierShifts;
  $PosSettingsTable get posSettings => attachedDatabase.posSettings;
  $CashMovementsTable get cashMovements => attachedDatabase.cashMovements;
  CashierShiftsDaoManager get managers => CashierShiftsDaoManager(this);
}

class CashierShiftsDaoManager {
  final _$CashierShiftsDaoMixin _db;
  CashierShiftsDaoManager(this._db);
  $$StoresTableTableManager get stores =>
      $$StoresTableTableManager(_db.attachedDatabase, _db.stores);
  $$PosTerminalsTableTableManager get posTerminals =>
      $$PosTerminalsTableTableManager(_db.attachedDatabase, _db.posTerminals);
  $$CashRegistersTableTableManager get cashRegisters =>
      $$CashRegistersTableTableManager(_db.attachedDatabase, _db.cashRegisters);
  $$CashierShiftsTableTableManager get cashierShifts =>
      $$CashierShiftsTableTableManager(_db.attachedDatabase, _db.cashierShifts);
  $$PosSettingsTableTableManager get posSettings =>
      $$PosSettingsTableTableManager(_db.attachedDatabase, _db.posSettings);
  $$CashMovementsTableTableManager get cashMovements =>
      $$CashMovementsTableTableManager(_db.attachedDatabase, _db.cashMovements);
}
