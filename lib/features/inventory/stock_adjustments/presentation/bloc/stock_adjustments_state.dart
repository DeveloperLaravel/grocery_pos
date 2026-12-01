
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/stock_adjustment.dart';
import '../../domain/entities/stock_adjustment_item.dart';

part 'stock_adjustments_state.freezed.dart';

@freezed
abstract class StockAdjustmentsState with _$StockAdjustmentsState {
  const factory StockAdjustmentsState({
    // Loading
    @Default(false) bool isLoading,
    @Default(false) bool isSaving,
    @Default(false) bool isDeleting,
    @Default(false) bool isProcessing,

    // Adjustments
    @Default([]) List<StockAdjustment> adjustments,

    // Selected Adjustment
    StockAdjustment? selectedAdjustment,

    // Items
    @Default([]) List<StockAdjustmentItem> items,

    // Messages
    String? errorMessage,
    String? successMessage,

    // Stream
    @Default(false) bool isWatching,
  }) = _StockAdjustmentsState;
}
