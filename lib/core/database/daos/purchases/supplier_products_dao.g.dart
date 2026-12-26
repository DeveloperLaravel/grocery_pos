// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'supplier_products_dao.dart';

// ignore_for_file: type=lint
mixin _$SupplierProductsDaoMixin on DatabaseAccessor<AppDatabase> {
  $SuppliersTable get suppliers => attachedDatabase.suppliers;
  $CategoriesTable get categories => attachedDatabase.categories;
  $BrandsTable get brands => attachedDatabase.brands;
  $ProductsTable get products => attachedDatabase.products;
  $ProductUnitsTable get productUnits => attachedDatabase.productUnits;
  $SupplierProductsTable get supplierProducts =>
      attachedDatabase.supplierProducts;
  SupplierProductsDaoManager get managers => SupplierProductsDaoManager(this);
}

class SupplierProductsDaoManager {
  final _$SupplierProductsDaoMixin _db;
  SupplierProductsDaoManager(this._db);
  $$SuppliersTableTableManager get suppliers =>
      $$SuppliersTableTableManager(_db.attachedDatabase, _db.suppliers);
  $$CategoriesTableTableManager get categories =>
      $$CategoriesTableTableManager(_db.attachedDatabase, _db.categories);
  $$BrandsTableTableManager get brands =>
      $$BrandsTableTableManager(_db.attachedDatabase, _db.brands);
  $$ProductsTableTableManager get products =>
      $$ProductsTableTableManager(_db.attachedDatabase, _db.products);
  $$ProductUnitsTableTableManager get productUnits =>
      $$ProductUnitsTableTableManager(_db.attachedDatabase, _db.productUnits);
  $$SupplierProductsTableTableManager get supplierProducts =>
      $$SupplierProductsTableTableManager(
        _db.attachedDatabase,
        _db.supplierProducts,
      );
}
