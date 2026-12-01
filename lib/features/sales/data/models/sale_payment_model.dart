
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/sale_payment.dart';

part 'sale_payment_model.freezed.dart';

@freezed
abstract class SalePaymentModel with _$SalePaymentModel {
  const SalePaymentModel._();

  const factory SalePaymentModel({
    required int id,
    required int saleId,
    required double amount,
    @Default('cash') String paymentMethod,
    String? transactionReference,
    String? note,
    required DateTime paidAt,
    @Default('completed') String status,
  }) = _SalePaymentModel;

  factory SalePaymentModel.fromEntity(SalePayment entity) {
    return SalePaymentModel(
      id: entity.id,
      saleId: entity.saleId,
      amount: entity.amount,
      paymentMethod: entity.paymentMethod,
      transactionReference: entity.transactionReference,
      note: entity.note,
      paidAt: entity.paidAt,
      status: entity.status,
    );
  }

  SalePayment toEntity() {
    return SalePayment(
      id: id,
      saleId: saleId,
      amount: amount,
      paymentMethod: paymentMethod,
      transactionReference: transactionReference,
      note: note,
      paidAt: paidAt,
      status: status,
    );
  }
}
