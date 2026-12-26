// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'discount_rules_dao.dart';

// ignore_for_file: type=lint
mixin _$DiscountRulesDaoMixin on DatabaseAccessor<AppDatabase> {
  $CategoriesTable get categories => attachedDatabase.categories;
  $BrandsTable get brands => attachedDatabase.brands;
  $ProductsTable get products => attachedDatabase.products;
  $DiscountRulesTable get discountRules => attachedDatabase.discountRules;
  DiscountRulesDaoManager get managers => DiscountRulesDaoManager(this);
}

class DiscountRulesDaoManager {
  final _$DiscountRulesDaoMixin _db;
  DiscountRulesDaoManager(this._db);
  $$CategoriesTableTableManager get categories =>
      $$CategoriesTableTableManager(_db.attachedDatabase, _db.categories);
  $$BrandsTableTableManager get brands =>
      $$BrandsTableTableManager(_db.attachedDatabase, _db.brands);
  $$ProductsTableTableManager get products =>
      $$ProductsTableTableManager(_db.attachedDatabase, _db.products);
  $$DiscountRulesTableTableManager get discountRules =>
      $$DiscountRulesTableTableManager(_db.attachedDatabase, _db.discountRules);
}
