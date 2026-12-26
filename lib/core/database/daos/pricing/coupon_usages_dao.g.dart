// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'coupon_usages_dao.dart';

// ignore_for_file: type=lint
mixin _$CouponUsagesDaoMixin on DatabaseAccessor<AppDatabase> {
  $CategoriesTable get categories => attachedDatabase.categories;
  $BrandsTable get brands => attachedDatabase.brands;
  $ProductsTable get products => attachedDatabase.products;
  $DiscountRulesTable get discountRules => attachedDatabase.discountRules;
  $CouponsTable get coupons => attachedDatabase.coupons;
  $CustomersTable get customers => attachedDatabase.customers;
  $StoresTable get stores => attachedDatabase.stores;
  $SalesTable get sales => attachedDatabase.sales;
  $CouponUsagesTable get couponUsages => attachedDatabase.couponUsages;
  CouponUsagesDaoManager get managers => CouponUsagesDaoManager(this);
}

class CouponUsagesDaoManager {
  final _$CouponUsagesDaoMixin _db;
  CouponUsagesDaoManager(this._db);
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
  $$CustomersTableTableManager get customers =>
      $$CustomersTableTableManager(_db.attachedDatabase, _db.customers);
  $$StoresTableTableManager get stores =>
      $$StoresTableTableManager(_db.attachedDatabase, _db.stores);
  $$SalesTableTableManager get sales =>
      $$SalesTableTableManager(_db.attachedDatabase, _db.sales);
  $$CouponUsagesTableTableManager get couponUsages =>
      $$CouponUsagesTableTableManager(_db.attachedDatabase, _db.couponUsages);
}
