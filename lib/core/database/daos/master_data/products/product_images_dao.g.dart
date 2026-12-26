// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_images_dao.dart';

// ignore_for_file: type=lint
mixin _$ProductImagesDaoMixin on DatabaseAccessor<AppDatabase> {
  $CategoriesTable get categories => attachedDatabase.categories;
  $BrandsTable get brands => attachedDatabase.brands;
  $ProductsTable get products => attachedDatabase.products;
  $ProductImagesTable get productImages => attachedDatabase.productImages;
  ProductImagesDaoManager get managers => ProductImagesDaoManager(this);
}

class ProductImagesDaoManager {
  final _$ProductImagesDaoMixin _db;
  ProductImagesDaoManager(this._db);
  $$CategoriesTableTableManager get categories =>
      $$CategoriesTableTableManager(_db.attachedDatabase, _db.categories);
  $$BrandsTableTableManager get brands =>
      $$BrandsTableTableManager(_db.attachedDatabase, _db.brands);
  $$ProductsTableTableManager get products =>
      $$ProductsTableTableManager(_db.attachedDatabase, _db.products);
  $$ProductImagesTableTableManager get productImages =>
      $$ProductImagesTableTableManager(_db.attachedDatabase, _db.productImages);
}
