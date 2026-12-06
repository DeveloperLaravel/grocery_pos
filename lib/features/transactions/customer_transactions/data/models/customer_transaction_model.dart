
import 'package:freezed_annotation/freezed_annotation.dart';

part 'customer_transaction_model.freezed.dart';

@freezed
abstract class CustomerTransactionModel
    with _$CustomerTransactionModel {
  const factory CustomerTransactionModel({
    required int id,
    required String transactionNumber,
    required int customerId,
    required String transactionType,
    String? sourceType,
    int? sourceId,
    String? referenceNumber,
    int? journalEntryId,
    required int debitAmount,
    required int creditAmount,
    required int balanceAfter,
    String? description,
    required DateTime transactionDate,
    required bool isReversal,
    int? reversedTransactionId,
    required String status,
    int? createdBy,
    required DateTime createdAt,
    String? notes,
  }) = _CustomerTransactionModel;
}
