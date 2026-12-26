// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'purchase_receipt_items_dao.dart';

// ignore_for_file: type=lint
mixin _$PurchaseReceiptItemsDaoMixin on DatabaseAccessor<AppDatabase> {
  $SuppliersTable get suppliers => attachedDatabase.suppliers;
  $PurchaseOrdersTable get purchaseOrders => attachedDatabase.purchaseOrders;
  $PurchaseReceiptsTable get purchaseReceipts =>
      attachedDatabase.purchaseReceipts;
  $CategoriesTable get categories => attachedDatabase.categories;
  $BrandsTable get brands => attachedDatabase.brands;
  $ProductsTable get products => attachedDatabase.products;
  $ProductUnitsTable get productUnits => attachedDatabase.productUnits;
  $PurchaseItemsTable get purchaseItems => attachedDatabase.purchaseItems;
  $PurchaseReceiptItemsTable get purchaseReceiptItems =>
      attachedDatabase.purchaseReceiptItems;
  PurchaseReceiptItemsDaoManager get managers =>
      PurchaseReceiptItemsDaoManager(this);
}

class PurchaseReceiptItemsDaoManager {
  final _$PurchaseReceiptItemsDaoMixin _db;
  PurchaseReceiptItemsDaoManager(this._db);
  $$SuppliersTableTableManager get suppliers =>
      $$SuppliersTableTableManager(_db.attachedDatabase, _db.suppliers);
  $$PurchaseOrdersTableTableManager get purchaseOrders =>
      $$PurchaseOrdersTableTableManager(
        _db.attachedDatabase,
        _db.purchaseOrders,
      );
  $$PurchaseReceiptsTableTableManager get purchaseReceipts =>
      $$PurchaseReceiptsTableTableManager(
        _db.attachedDatabase,
        _db.purchaseReceipts,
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
  $$PurchaseReceiptItemsTableTableManager get purchaseReceiptItems =>
      $$PurchaseReceiptItemsTableTableManager(
        _db.attachedDatabase,
        _db.purchaseReceiptItems,
      );
}
