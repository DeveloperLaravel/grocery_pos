// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_barcodes_dao.dart';

// ignore_for_file: type=lint
mixin _$ProductBarcodesDaoMixin on DatabaseAccessor<AppDatabase> {
  $CategoriesTable get categories => attachedDatabase.categories;
  $BrandsTable get brands => attachedDatabase.brands;
  $ProductsTable get products => attachedDatabase.products;
  $ProductUnitsTable get productUnits => attachedDatabase.productUnits;
  $ProductBarcodesTable get productBarcodes => attachedDatabase.productBarcodes;
  ProductBarcodesDaoManager get managers => ProductBarcodesDaoManager(this);
}

class ProductBarcodesDaoManager {
  final _$ProductBarcodesDaoMixin _db;
  ProductBarcodesDaoManager(this._db);
  $$CategoriesTableTableManager get categories =>
      $$CategoriesTableTableManager(_db.attachedDatabase, _db.categories);
  $$BrandsTableTableManager get brands =>
      $$BrandsTableTableManager(_db.attachedDatabase, _db.brands);
  $$ProductsTableTableManager get products =>
      $$ProductsTableTableManager(_db.attachedDatabase, _db.products);
  $$ProductUnitsTableTableManager get productUnits =>
      $$ProductUnitsTableTableManager(_db.attachedDatabase, _db.productUnits);
  $$ProductBarcodesTableTableManager get productBarcodes =>
      $$ProductBarcodesTableTableManager(
        _db.attachedDatabase,
        _db.productBarcodes,
      );
}
