// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'price_list_items_dao.dart';

// ignore_for_file: type=lint
mixin _$PriceListItemsDaoMixin on DatabaseAccessor<AppDatabase> {
  $CustomersTable get customers => attachedDatabase.customers;
  $PriceListsTable get priceLists => attachedDatabase.priceLists;
  $CategoriesTable get categories => attachedDatabase.categories;
  $BrandsTable get brands => attachedDatabase.brands;
  $ProductsTable get products => attachedDatabase.products;
  $ProductUnitsTable get productUnits => attachedDatabase.productUnits;
  $PriceListItemsTable get priceListItems => attachedDatabase.priceListItems;
  PriceListItemsDaoManager get managers => PriceListItemsDaoManager(this);
}

class PriceListItemsDaoManager {
  final _$PriceListItemsDaoMixin _db;
  PriceListItemsDaoManager(this._db);
  $$CustomersTableTableManager get customers =>
      $$CustomersTableTableManager(_db.attachedDatabase, _db.customers);
  $$PriceListsTableTableManager get priceLists =>
      $$PriceListsTableTableManager(_db.attachedDatabase, _db.priceLists);
  $$CategoriesTableTableManager get categories =>
      $$CategoriesTableTableManager(_db.attachedDatabase, _db.categories);
  $$BrandsTableTableManager get brands =>
      $$BrandsTableTableManager(_db.attachedDatabase, _db.brands);
  $$ProductsTableTableManager get products =>
      $$ProductsTableTableManager(_db.attachedDatabase, _db.products);
  $$ProductUnitsTableTableManager get productUnits =>
      $$ProductUnitsTableTableManager(_db.attachedDatabase, _db.productUnits);
  $$PriceListItemsTableTableManager get priceListItems =>
      $$PriceListItemsTableTableManager(
        _db.attachedDatabase,
        _db.priceListItems,
      );
}
