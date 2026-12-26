// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cash_registers_dao.dart';

// ignore_for_file: type=lint
mixin _$CashRegistersDaoMixin on DatabaseAccessor<AppDatabase> {
  $StoresTable get stores => attachedDatabase.stores;
  $PosTerminalsTable get posTerminals => attachedDatabase.posTerminals;
  $CashRegistersTable get cashRegisters => attachedDatabase.cashRegisters;
  CashRegistersDaoManager get managers => CashRegistersDaoManager(this);
}

class CashRegistersDaoManager {
  final _$CashRegistersDaoMixin _db;
  CashRegistersDaoManager(this._db);
  $$StoresTableTableManager get stores =>
      $$StoresTableTableManager(_db.attachedDatabase, _db.stores);
  $$PosTerminalsTableTableManager get posTerminals =>
      $$PosTerminalsTableTableManager(_db.attachedDatabase, _db.posTerminals);
  $$CashRegistersTableTableManager get cashRegisters =>
      $$CashRegistersTableTableManager(_db.attachedDatabase, _db.cashRegisters);
}
