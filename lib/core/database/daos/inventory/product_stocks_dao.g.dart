// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_stocks_dao.dart';

// ignore_for_file: type=lint
mixin _$ProductStocksDaoMixin on DatabaseAccessor<AppDatabase> {
  $StoresTable get stores => attachedDatabase.stores;
  $CategoriesTable get categories => attachedDatabase.categories;
  $BrandsTable get brands => attachedDatabase.brands;
  $ProductsTable get products => attachedDatabase.products;
  $ProductStocksTable get productStocks => attachedDatabase.productStocks;
  ProductStocksDaoManager get managers => ProductStocksDaoManager(this);
}

class ProductStocksDaoManager {
  final _$ProductStocksDaoMixin _db;
  ProductStocksDaoManager(this._db);
  $$StoresTableTableManager get stores =>
      $$StoresTableTableManager(_db.attachedDatabase, _db.stores);
  $$CategoriesTableTableManager get categories =>
      $$CategoriesTableTableManager(_db.attachedDatabase, _db.categories);
  $$BrandsTableTableManager get brands =>
      $$BrandsTableTableManager(_db.attachedDatabase, _db.brands);
  $$ProductsTableTableManager get products =>
      $$ProductsTableTableManager(_db.attachedDatabase, _db.products);
  $$ProductStocksTableTableManager get productStocks =>
      $$ProductStocksTableTableManager(_db.attachedDatabase, _db.productStocks);
}
