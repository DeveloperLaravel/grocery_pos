// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'purchase_transactions_dao.dart';

// ignore_for_file: type=lint
mixin _$PurchaseTransactionsDaoMixin on DatabaseAccessor<AppDatabase> {
  $SuppliersTable get suppliers => attachedDatabase.suppliers;
  $PurchaseOrdersTable get purchaseOrders => attachedDatabase.purchaseOrders;
  $CategoriesTable get categories => attachedDatabase.categories;
  $BrandsTable get brands => attachedDatabase.brands;
  $ProductsTable get products => attachedDatabase.products;
  $ProductUnitsTable get productUnits => attachedDatabase.productUnits;
  $PurchaseItemsTable get purchaseItems => attachedDatabase.purchaseItems;
  $PurchasePaymentsTable get purchasePayments =>
      attachedDatabase.purchasePayments;
  PurchaseTransactionsDaoManager get managers =>
      PurchaseTransactionsDaoManager(this);
}

class PurchaseTransactionsDaoManager {
  final _$PurchaseTransactionsDaoMixin _db;
  PurchaseTransactionsDaoManager(this._db);
  $$SuppliersTableTableManager get suppliers =>
      $$SuppliersTableTableManager(_db.attachedDatabase, _db.suppliers);
  $$PurchaseOrdersTableTableManager get purchaseOrders =>
      $$PurchaseOrdersTableTableManager(
        _db.attachedDatabase,
        _db.purchaseOrders,
      );
  $$CategoriesTableTableManager get categories =>
      $$CategoriesTableTableManager(_db.attachedDatabase, _db.categories);
  $$BrandsTableTableManager get brands =>
      $$BrandsTableTableManager(_db.attachedDatabase, _db.brands);
  $$ProductsTableTableManager get products =>
      $$ProductsTableTableManager(_db.attachedDatabase, _db.products);
  $$ProductUnitsTableTableManager get productUnits =>
      $$ProductUnitsTableTableManager(_db.attachedDatabase, _db.productUnits);
  $$PurchaseItemsTableTableManager get purchaseItems =>
      $$PurchaseItemsTableTableManager(_db.attachedDatabase, _db.purchaseItems);
  $$PurchasePaymentsTableTableManager get purchasePayments =>
      $$PurchasePaymentsTableTableManager(
        _db.attachedDatabase,
        _db.purchasePayments,
      );
}
