// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stock_adjustments_dao.dart';

// ignore_for_file: type=lint
mixin _$StockAdjustmentsDaoMixin on DatabaseAccessor<AppDatabase> {
  $StoresTable get stores => attachedDatabase.stores;
  $StockAdjustmentsTable get stockAdjustments =>
      attachedDatabase.stockAdjustments;
  $CategoriesTable get categories => attachedDatabase.categories;
  $BrandsTable get brands => attachedDatabase.brands;
  $ProductsTable get products => attachedDatabase.products;
  $ProductUnitsTable get productUnits => attachedDatabase.productUnits;
  $StockAdjustmentItemsTable get stockAdjustmentItems =>
      attachedDatabase.stockAdjustmentItems;
  StockAdjustmentsDaoManager get managers => StockAdjustmentsDaoManager(this);
}

class StockAdjustmentsDaoManager {
  final _$StockAdjustmentsDaoMixin _db;
  StockAdjustmentsDaoManager(this._db);
  $$StoresTableTableManager get stores =>
      $$StoresTableTableManager(_db.attachedDatabase, _db.stores);
  $$StockAdjustmentsTableTableManager get stockAdjustments =>
      $$StockAdjustmentsTableTableManager(
        _db.attachedDatabase,
        _db.stockAdjustments,
      );
  $$CategoriesTableTableManager get categories =>
      $$CategoriesTableTableManager(_db.attachedDatabase, _db.categories);
  $$BrandsTableTableManager get brands =>
      $$BrandsTableTableManager(_db.attachedDatabase, _db.brands);
  $$ProductsTableTableManager get products =>
      $$ProductsTableTableManager(_db.attachedDatabase, _db.products);
  $$ProductUnitsTableTableManager get productUnits =>
      $$ProductUnitsTableTableManager(_db.attachedDatabase, _db.productUnits);
  $$StockAdjustmentItemsTableTableManager get stockAdjustmentItems =>
      $$StockAdjustmentItemsTableTableManager(
        _db.attachedDatabase,
        _db.stockAdjustmentItems,
      );
}
