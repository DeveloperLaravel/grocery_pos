// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'purchase_payments_dao.dart';

// ignore_for_file: type=lint
mixin _$PurchasePaymentsDaoMixin on DatabaseAccessor<AppDatabase> {
  $SuppliersTable get suppliers => attachedDatabase.suppliers;
  $PurchaseOrdersTable get purchaseOrders => attachedDatabase.purchaseOrders;
  $PurchasePaymentsTable get purchasePayments =>
      attachedDatabase.purchasePayments;
  PurchasePaymentsDaoManager get managers => PurchasePaymentsDaoManager(this);
}

class PurchasePaymentsDaoManager {
  final _$PurchasePaymentsDaoMixin _db;
  PurchasePaymentsDaoManager(this._db);
  $$SuppliersTableTableManager get suppliers =>
      $$SuppliersTableTableManager(_db.attachedDatabase, _db.suppliers);
  $$PurchaseOrdersTableTableManager get purchaseOrders =>
      $$PurchaseOrdersTableTableManager(
        _db.attachedDatabase,
        _db.purchaseOrders,
      );
  $$PurchasePaymentsTableTableManager get purchasePayments =>
      $$PurchasePaymentsTableTableManager(
        _db.attachedDatabase,
        _db.purchasePayments,
      );
}
