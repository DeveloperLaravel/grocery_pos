// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'customer_payment_allocations_dao.dart';

// ignore_for_file: type=lint
mixin _$CustomerPaymentAllocationsDaoMixin on DatabaseAccessor<AppDatabase> {
  $CustomersTable get customers => attachedDatabase.customers;
  $PaymentMethodsTable get paymentMethods => attachedDatabase.paymentMethods;
  $CustomerPaymentsTable get customerPayments =>
      attachedDatabase.customerPayments;
  $StoresTable get stores => attachedDatabase.stores;
  $SalesTable get sales => attachedDatabase.sales;
  $CustomerPaymentAllocationsTable get customerPaymentAllocations =>
      attachedDatabase.customerPaymentAllocations;
  CustomerPaymentAllocationsDaoManager get managers =>
      CustomerPaymentAllocationsDaoManager(this);
}

class CustomerPaymentAllocationsDaoManager {
  final _$CustomerPaymentAllocationsDaoMixin _db;
  CustomerPaymentAllocationsDaoManager(this._db);
  $$CustomersTableTableManager get customers =>
      $$CustomersTableTableManager(_db.attachedDatabase, _db.customers);
  $$PaymentMethodsTableTableManager get paymentMethods =>
      $$PaymentMethodsTableTableManager(
        _db.attachedDatabase,
        _db.paymentMethods,
      );
  $$CustomerPaymentsTableTableManager get customerPayments =>
      $$CustomerPaymentsTableTableManager(
        _db.attachedDatabase,
        _db.customerPayments,
      );
  $$StoresTableTableManager get stores =>
      $$StoresTableTableManager(_db.attachedDatabase, _db.stores);
  $$SalesTableTableManager get sales =>
      $$SalesTableTableManager(_db.attachedDatabase, _db.sales);
  $$CustomerPaymentAllocationsTableTableManager
  get customerPaymentAllocations =>
      $$CustomerPaymentAllocationsTableTableManager(
        _db.attachedDatabase,
        _db.customerPaymentAllocations,
      );
}
