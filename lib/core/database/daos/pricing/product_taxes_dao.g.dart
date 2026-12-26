// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_taxes_dao.dart';

// ignore_for_file: type=lint
mixin _$ProductTaxesDaoMixin on DatabaseAccessor<AppDatabase> {
  $CategoriesTable get categories => attachedDatabase.categories;
  $BrandsTable get brands => attachedDatabase.brands;
  $ProductsTable get products => attachedDatabase.products;
  $TaxesTable get taxes => attachedDatabase.taxes;
  $ProductTaxesTable get productTaxes => attachedDatabase.productTaxes;
  ProductTaxesDaoManager get managers => ProductTaxesDaoManager(this);
}

class ProductTaxesDaoManager {
  final _$ProductTaxesDaoMixin _db;
  ProductTaxesDaoManager(this._db);
  $$CategoriesTableTableManager get categories =>
      $$CategoriesTableTableManager(_db.attachedDatabase, _db.categories);
  $$BrandsTableTableManager get brands =>
      $$BrandsTableTableManager(_db.attachedDatabase, _db.brands);
  $$ProductsTableTableManager get products =>
      $$ProductsTableTableManager(_db.attachedDatabase, _db.products);
  $$TaxesTableTableManager get taxes =>
      $$TaxesTableTableManager(_db.attachedDatabase, _db.taxes);
  $$ProductTaxesTableTableManager get productTaxes =>
      $$ProductTaxesTableTableManager(_db.attachedDatabase, _db.productTaxes);
}
