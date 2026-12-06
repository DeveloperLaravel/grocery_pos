
import 'package:drift/drift.dart';

import '../../../../../core/database/app_database.dart';
import '../../domain/entities/supplier_transaction.dart';
import '../models/supplier_transaction_model.dart';

extension SupplierTransactionDbMapper on SupplierTransactionDb {
  SupplierTransactionModel toModel() {
    return SupplierTransactionModel(
      id: id,
      transactionNumber: transactionNumber,
      supplierId: supplierId,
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

extension SupplierTransactionModelMapper
    on SupplierTransactionModel {
  SupplierTransaction toEntity() {
    return SupplierTransaction(
      id: id,
      transactionNumber: transactionNumber,
      supplierId: supplierId,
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

extension SupplierTransactionEntityMapper
    on SupplierTransaction {
  SupplierTransactionsCompanion toCompanion() {
    return SupplierTransactionsCompanion.insert(
      transactionNumber: transactionNumber,
      supplierId: supplierId,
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

extension SupplierTransactionEntityToModel
    on SupplierTransaction {
  SupplierTransactionModel toModel() {
    return SupplierTransactionModel(
      id: id,
      transactionNumber: transactionNumber,
      supplierId: supplierId,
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
