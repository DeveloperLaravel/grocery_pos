
import 'package:freezed_annotation/freezed_annotation.dart';

part 'sale_payment.freezed.dart';

@freezed
abstract class SalePayment with _$SalePayment {
  const factory SalePayment({
    required int id,
    required int saleId,

    required double amount,
    @Default('cash') String paymentMethod,

    String? transactionReference,
    String? note,

    required DateTime paidAt,

    @Default('completed') String status,
  }) = _SalePayment;
}
