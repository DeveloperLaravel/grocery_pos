// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'coupons_dao.dart';

// ignore_for_file: type=lint
mixin _$CouponsDaoMixin on DatabaseAccessor<AppDatabase> {
  $CategoriesTable get categories => attachedDatabase.categories;
  $BrandsTable get brands => attachedDatabase.brands;
  $ProductsTable get products => attachedDatabase.products;
  $DiscountRulesTable get discountRules => attachedDatabase.discountRules;
  $CouponsTable get coupons => attachedDatabase.coupons;
  CouponsDaoManager get managers => CouponsDaoManager(this);
}

class CouponsDaoManager {
  final _$CouponsDaoMixin _db;
  CouponsDaoManager(this._db);
  $$CategoriesTableTableManager get categories =>
      $$CategoriesTableTableManager(_db.attachedDatabase, _db.categories);
  $$BrandsTableTableManager get brands =>
      $$BrandsTableTableManager(_db.attachedDatabase, _db.brands);
  $$ProductsTableTableManager get products =>
      $$ProductsTableTableManager(_db.attachedDatabase, _db.products);
  $$DiscountRulesTableTableManager get discountRules =>
      $$DiscountRulesTableTableManager(_db.attachedDatabase, _db.discountRules);
  $$CouponsTableTableManager get coupons =>
      $$CouponsTableTableManager(_db.attachedDatabase, _db.coupons);
}
