// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'customer_transactions_dao.dart';

// ignore_for_file: type=lint
mixin _$CustomerTransactionsDaoMixin on DatabaseAccessor<AppDatabase> {
  $CustomersTable get customers => attachedDatabase.customers;
  $JournalEntriesTable get journalEntries => attachedDatabase.journalEntries;
  $CustomerTransactionsTable get customerTransactions =>
      attachedDatabase.customerTransactions;
  CustomerTransactionsDaoManager get managers =>
      CustomerTransactionsDaoManager(this);
}

class CustomerTransactionsDaoManager {
  final _$CustomerTransactionsDaoMixin _db;
  CustomerTransactionsDaoManager(this._db);
  $$CustomersTableTableManager get customers =>
      $$CustomersTableTableManager(_db.attachedDatabase, _db.customers);
  $$JournalEntriesTableTableManager get journalEntries =>
      $$JournalEntriesTableTableManager(
        _db.attachedDatabase,
        _db.journalEntries,
      );
  $$CustomerTransactionsTableTableManager get customerTransactions =>
      $$CustomerTransactionsTableTableManager(
        _db.attachedDatabase,
        _db.customerTransactions,
      );
}
