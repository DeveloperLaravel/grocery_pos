// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sale_taxes_dao.dart';

// ignore_for_file: type=lint
mixin _$SaleTaxesDaoMixin on DatabaseAccessor<AppDatabase> {
  $CustomersTable get customers => attachedDatabase.customers;
  $StoresTable get stores => attachedDatabase.stores;
  $SalesTable get sales => attachedDatabase.sales;
  $TaxesTable get taxes => attachedDatabase.taxes;
  $CategoriesTable get categories => attachedDatabase.categories;
  $BrandsTable get brands => attachedDatabase.brands;
  $ProductsTable get products => attachedDatabase.products;
  $SaleTaxesTable get saleTaxes => attachedDatabase.saleTaxes;
  SaleTaxesDaoManager get managers => SaleTaxesDaoManager(this);
}

class SaleTaxesDaoManager {
  final _$SaleTaxesDaoMixin _db;
  SaleTaxesDaoManager(this._db);
  $$CustomersTableTableManager get customers =>
      $$CustomersTableTableManager(_db.attachedDatabase, _db.customers);
  $$StoresTableTableManager get stores =>
      $$StoresTableTableManager(_db.attachedDatabase, _db.stores);
  $$SalesTableTableManager get sales =>
      $$SalesTableTableManager(_db.attachedDatabase, _db.sales);
  $$TaxesTableTableManager get taxes =>
      $$TaxesTableTableManager(_db.attachedDatabase, _db.taxes);
  $$CategoriesTableTableManager get categories =>
      $$CategoriesTableTableManager(_db.attachedDatabase, _db.categories);
  $$BrandsTableTableManager get brands =>
      $$BrandsTableTableManager(_db.attachedDatabase, _db.brands);
  $$ProductsTableTableManager get products =>
      $$ProductsTableTableManager(_db.attachedDatabase, _db.products);
  $$SaleTaxesTableTableManager get saleTaxes =>
      $$SaleTaxesTableTableManager(_db.attachedDatabase, _db.saleTaxes);
}
