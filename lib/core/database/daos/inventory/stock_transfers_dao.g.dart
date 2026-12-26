// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stock_transfers_dao.dart';

// ignore_for_file: type=lint
mixin _$StockTransfersDaoMixin on DatabaseAccessor<AppDatabase> {
  $StoresTable get stores => attachedDatabase.stores;
  $StockTransfersTable get stockTransfers => attachedDatabase.stockTransfers;
  $CategoriesTable get categories => attachedDatabase.categories;
  $BrandsTable get brands => attachedDatabase.brands;
  $ProductsTable get products => attachedDatabase.products;
  $ProductUnitsTable get productUnits => attachedDatabase.productUnits;
  $StockTransferItemsTable get stockTransferItems =>
      attachedDatabase.stockTransferItems;
  $ProductStocksTable get productStocks => attachedDatabase.productStocks;
  StockTransfersDaoManager get managers => StockTransfersDaoManager(this);
}

class StockTransfersDaoManager {
  final _$StockTransfersDaoMixin _db;
  StockTransfersDaoManager(this._db);
  $$StoresTableTableManager get stores =>
      $$StoresTableTableManager(_db.attachedDatabase, _db.stores);
  $$StockTransfersTableTableManager get stockTransfers =>
      $$StockTransfersTableTableManager(
        _db.attachedDatabase,
        _db.stockTransfers,
      );
  $$CategoriesTableTableManager get categories =>
      $$CategoriesTableTableManager(_db.attachedDatabase, _db.categories);
  $$BrandsTableTableManager get brands =>
      $$BrandsTableTableManager(_db.attachedDatabase, _db.brands);
  $$ProductsTableTableManager get products =>
      $$ProductsTableTableManager(_db.attachedDatabase, _db.products);
  $$ProductUnitsTableTableManager get productUnits =>
      $$ProductUnitsTableTableManager(_db.attachedDatabase, _db.productUnits);
  $$StockTransferItemsTableTableManager get stockTransferItems =>
      $$StockTransferItemsTableTableManager(
        _db.attachedDatabase,
        _db.stockTransferItems,
      );
  $$ProductStocksTableTableManager get productStocks =>
      $$ProductStocksTableTableManager(_db.attachedDatabase, _db.productStocks);
}
