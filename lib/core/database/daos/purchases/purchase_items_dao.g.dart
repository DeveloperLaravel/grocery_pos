// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'purchase_items_dao.dart';

// ignore_for_file: type=lint
mixin _$PurchaseItemsDaoMixin on DatabaseAccessor<AppDatabase> {
  $PurchaseItemsTable get purchaseItems => attachedDatabase.purchaseItems;
  $PurchaseOrdersTable get purchaseOrders => attachedDatabase.purchaseOrders;
  $ProductsTable get products => attachedDatabase.products;
  $ProductUnitsTable get productUnits => attachedDatabase.productUnits;
  PurchaseItemsDaoManager get managers => PurchaseItemsDaoManager(this);
}

class PurchaseItemsDaoManager {
  final _$PurchaseItemsDaoMixin _db;
  PurchaseItemsDaoManager(this._db);
  $$PurchaseItemsTableTableManager get purchaseItems =>
      $$PurchaseItemsTableTableManager(_db.attachedDatabase, _db.purchaseItems);
  $$PurchaseOrdersTableTableManager get purchaseOrders =>
      $$PurchaseOrdersTableTableManager(
          _db.attachedDatabase, _db.purchaseOrders);
  $$ProductsTableTableManager get products =>
      $$ProductsTableTableManager(_db.attachedDatabase, _db.products);
  $$ProductUnitsTableTableManager get productUnits =>
      $$ProductUnitsTableTableManager(_db.attachedDatabase, _db.productUnits);
}
