// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stock_counts_dao.dart';

// ignore_for_file: type=lint
mixin _$StockCountsDaoMixin on DatabaseAccessor<AppDatabase> {
  $StoresTable get stores => attachedDatabase.stores;
  $StockCountsTable get stockCounts => attachedDatabase.stockCounts;
  $CategoriesTable get categories => attachedDatabase.categories;
  $BrandsTable get brands => attachedDatabase.brands;
  $ProductsTable get products => attachedDatabase.products;
  $ProductUnitsTable get productUnits => attachedDatabase.productUnits;
  $StockCountItemsTable get stockCountItems => attachedDatabase.stockCountItems;
  StockCountsDaoManager get managers => StockCountsDaoManager(this);
}

class StockCountsDaoManager {
  final _$StockCountsDaoMixin _db;
  StockCountsDaoManager(this._db);
  $$StoresTableTableManager get stores =>
      $$StoresTableTableManager(_db.attachedDatabase, _db.stores);
  $$StockCountsTableTableManager get stockCounts =>
      $$StockCountsTableTableManager(_db.attachedDatabase, _db.stockCounts);
  $$CategoriesTableTableManager get categories =>
      $$CategoriesTableTableManager(_db.attachedDatabase, _db.categories);
  $$BrandsTableTableManager get brands =>
      $$BrandsTableTableManager(_db.attachedDatabase, _db.brands);
  $$ProductsTableTableManager get products =>
      $$ProductsTableTableManager(_db.attachedDatabase, _db.products);
  $$ProductUnitsTableTableManager get productUnits =>
      $$ProductUnitsTableTableManager(_db.attachedDatabase, _db.productUnits);
  $$StockCountItemsTableTableManager get stockCountItems =>
      $$StockCountItemsTableTableManager(
        _db.attachedDatabase,
        _db.stockCountItems,
      );
}
