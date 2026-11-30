
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/purchase_receipt.dart';

part 'purchase_receipt_state.freezed.dart';

@freezed
abstract class PurchaseReceiptState with _$PurchaseReceiptState {
  const factory PurchaseReceiptState({
    @Default([]) List<PurchaseReceipt> receipts,
    PurchaseReceipt? selectedReceipt,

    @Default(false) bool isLoading,
    @Default(false) bool isSubmitting,
    @Default(false) bool isWatching,

    String? errorMessage,
    String? successMessage,

    @Default(false) bool isLoaded,
  }) = _PurchaseReceiptState;
}
