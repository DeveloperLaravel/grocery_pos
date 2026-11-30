
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/purchase_payment.dart';

part 'purchase_payment_state.freezed.dart';

@freezed
sealed class PurchasePaymentState with _$PurchasePaymentState {
  const factory PurchasePaymentState.initial() = _Initial;

  const factory PurchasePaymentState.loading() = _Loading;

  const factory PurchasePaymentState.loaded({
    @Default([]) List<PurchasePayment> payments,

    PurchasePayment? selectedPayment,

    @Default(0.0) double totalPaid,

    @Default(0) int paymentCount,

    int? activeOrderId,

    @Default(false) bool isSaving,

    @Default(false) bool isDeleting,

    String? errorMessage,

    String? successMessage,
  }) = _Loaded;

  const factory PurchasePaymentState.error({
    required String message,
  }) = _Error;
}
