
import 'package:drift/drift.dart';

import '../../../../../core/database/app_database.dart';
import '../../domain/entities/customer_transaction.dart';
import '../models/customer_transaction_model.dart';

extension CustomerTransactionDbMapper on CustomerTransactionDb {
  CustomerTransactionModel toModel() {
    return CustomerTransactionModel(
      id: id,
      transactionNumber: transactionNumber,
      customerId: customerId,
      transactionType: transactionType,
      sourceType: sourceType,
      sourceId: sourceId,
      referenceNumber: referenceNumber,
      journalEntryId: journalEntryId,
      debitAmount: debitAmount,
      creditAmount: creditAmount,
      balanceAfter: balanceAfter,
      description: description,
      transactionDate: transactionDate,
      isReversal: isReversal,
      reversedTransactionId: reversedTransactionId,
      status: status,
      createdBy: createdBy,
      createdAt: createdAt,
      notes: notes,
    );
  }
}

extension CustomerTransactionModelMapper
    on CustomerTransactionModel {
  CustomerTransaction toEntity() {
    return CustomerTransaction(
      id: id,
      transactionNumber: transactionNumber,
      customerId: customerId,
      transactionType: transactionType,
      sourceType: sourceType,
      sourceId: sourceId,
      referenceNumber: referenceNumber,
      journalEntryId: journalEntryId,
      debitAmount: debitAmount,
      creditAmount: creditAmount,
      balanceAfter: balanceAfter,
      description: description,
      transactionDate: transactionDate,
      isReversal: isReversal,
      reversedTransactionId: reversedTransactionId,
      status: status,
      createdBy: createdBy,
      createdAt: createdAt,
      notes: notes,
    );
  }
}

extension CustomerTransactionEntityMapper
    on CustomerTransaction {
  CustomerTransactionsCompanion toCompanion() {
    return CustomerTransactionsCompanion.insert(
      transactionNumber: transactionNumber,
      customerId: customerId,
      transactionType: transactionType,
      transactionDate: transactionDate,
      sourceType: Value(sourceType),
      sourceId: Value(sourceId),
      referenceNumber: Value(referenceNumber),
      journalEntryId: Value(journalEntryId),
      debitAmount: Value(debitAmount),
      creditAmount: Value(creditAmount),
      balanceAfter: Value(balanceAfter),
      description: Value(description),
      isReversal: Value(isReversal),
      reversedTransactionId: Value(reversedTransactionId),
      status: Value(status),
      createdBy: Value(createdBy),
      notes: Value(notes),
    );
  }
}

extension CustomerTransactionEntityToModel
    on CustomerTransaction {
  CustomerTransactionModel toModel() {
    return CustomerTransactionModel(
      id: id,
      transactionNumber: transactionNumber,
      customerId: customerId,
      transactionType: transactionType,
      sourceType: sourceType,
      sourceId: sourceId,
      referenceNumber: referenceNumber,
      journalEntryId: journalEntryId,
      debitAmount: debitAmount,
      creditAmount: creditAmount,
      balanceAfter: balanceAfter,
      description: description,
      transactionDate: transactionDate,
      isReversal: isReversal,
      reversedTransactionId: reversedTransactionId,
      status: status,
      createdBy: createdBy,
      createdAt: createdAt,
      notes: notes,
    );
  }
}


