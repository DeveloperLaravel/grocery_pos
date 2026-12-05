
import 'package:freezed_annotation/freezed_annotation.dart';

part 'customer_payment_model.freezed.dart';

@freezed
abstract class CustomerPaymentModel with _$CustomerPaymentModel {
  const factory CustomerPaymentModel({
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
  }) = _CustomerPaymentModel;
}
