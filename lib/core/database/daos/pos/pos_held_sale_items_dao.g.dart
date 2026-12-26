// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pos_held_sale_items_dao.dart';

// ignore_for_file: type=lint
mixin _$PosHeldSaleItemsDaoMixin on DatabaseAccessor<AppDatabase> {
  $StoresTable get stores => attachedDatabase.stores;
  $PosTerminalsTable get posTerminals => attachedDatabase.posTerminals;
  $CashRegistersTable get cashRegisters => attachedDatabase.cashRegisters;
  $CashierShiftsTable get cashierShifts => attachedDatabase.cashierShifts;
  $CustomersTable get customers => attachedDatabase.customers;
  $PosHeldSalesTable get posHeldSales => attachedDatabase.posHeldSales;
  $CategoriesTable get categories => attachedDatabase.categories;
  $BrandsTable get brands => attachedDatabase.brands;
  $ProductsTable get products => attachedDatabase.products;
  $ProductUnitsTable get productUnits => attachedDatabase.productUnits;
  $PosHeldSaleItemsTable get posHeldSaleItems =>
      attachedDatabase.posHeldSaleItems;
  PosHeldSaleItemsDaoManager get managers => PosHeldSaleItemsDaoManager(this);
}

class PosHeldSaleItemsDaoManager {
  final _$PosHeldSaleItemsDaoMixin _db;
  PosHeldSaleItemsDaoManager(this._db);
  $$StoresTableTableManager get stores =>
      $$StoresTableTableManager(_db.attachedDatabase, _db.stores);
  $$PosTerminalsTableTableManager get posTerminals =>
      $$PosTerminalsTableTableManager(_db.attachedDatabase, _db.posTerminals);
  $$CashRegistersTableTableManager get cashRegisters =>
      $$CashRegistersTableTableManager(_db.attachedDatabase, _db.cashRegisters);
  $$CashierShiftsTableTableManager get cashierShifts =>
      $$CashierShiftsTableTableManager(_db.attachedDatabase, _db.cashierShifts);
  $$CustomersTableTableManager get customers =>
      $$CustomersTableTableManager(_db.attachedDatabase, _db.customers);
  $$PosHeldSalesTableTableManager get posHeldSales =>
      $$PosHeldSalesTableTableManager(_db.attachedDatabase, _db.posHeldSales);
  $$CategoriesTableTableManager get categories =>
      $$CategoriesTableTableManager(_db.attachedDatabase, _db.categories);
  $$BrandsTableTableManager get brands =>
      $$BrandsTableTableManager(_db.attachedDatabase, _db.brands);
  $$ProductsTableTableManager get products =>
      $$ProductsTableTableManager(_db.attachedDatabase, _db.products);
  $$ProductUnitsTableTableManager get productUnits =>
      $$ProductUnitsTableTableManager(_db.attachedDatabase, _db.productUnits);
  $$PosHeldSaleItemsTableTableManager get posHeldSaleItems =>
      $$PosHeldSaleItemsTableTableManager(
        _db.attachedDatabase,
        _db.posHeldSaleItems,
      );
}
