
import 'package:freezed_annotation/freezed_annotation.dart';

part 'customer_payment_allocation.freezed.dart';

@freezed
abstract class CustomerPaymentAllocation
    with _$CustomerPaymentAllocation {
  const factory CustomerPaymentAllocation({
    required int id,
    required int customerPaymentId,
    required int saleId,
    required double amount,
    required DateTime createdAt,
  }) = _CustomerPaymentAllocation;
}
