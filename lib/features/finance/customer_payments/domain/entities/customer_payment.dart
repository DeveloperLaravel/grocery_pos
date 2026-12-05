
import 'package:freezed_annotation/freezed_annotation.dart';

part 'customer_payment.freezed.dart';

@freezed
abstract class CustomerPayment with _$CustomerPayment {
  const factory CustomerPayment({
    required int id,
    required int customerId,
    required int paymentMethodId,
    required double amount,
    String? referenceNumber,
    String? transactionReference,
    required DateTime paymentDate,
    @Default('posted') String status,
    String? notes,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _CustomerPayment;

  const CustomerPayment._();

  bool get isPosted => status == 'posted';

  bool get isVoided => status == 'voided';
}
