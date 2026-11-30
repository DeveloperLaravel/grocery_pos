
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/purchase_order.dart';
import '../../domain/enums/purchase_order.dart';

part 'purchase_order_state.freezed.dart';

enum PurchaseOrderStatusView {
  initial,
  loading,
  success,
  failure,
}

@freezed
abstract class PurchaseOrderState with _$PurchaseOrderState {
  const factory PurchaseOrderState({
    @Default(PurchaseOrderStatusView.initial)
    PurchaseOrderStatusView status,

    @Default([])
    List<PurchaseOrder> orders,

    PurchaseOrder? selectedOrder,

    @Default([])
    List<PurchaseItem> items,

    @Default(0)
    int itemsCount,

    @Default(0.0)
    double itemsTotal,

    String? errorMessage,

    String? successMessage,
  }) = _PurchaseOrderState;
}
