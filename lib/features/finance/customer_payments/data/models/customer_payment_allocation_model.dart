
import 'package:freezed_annotation/freezed_annotation.dart';

part 'customer_payment_allocation_model.freezed.dart';

@freezed
abstract class CustomerPaymentAllocationModel
    with _$CustomerPaymentAllocationModel {
  const factory CustomerPaymentAllocationModel({
    required int id,
    required int customerPaymentId,
    required int saleId,
    required double amount,
    required DateTime createdAt,
  }) = _CustomerPaymentAllocationModel;
}
