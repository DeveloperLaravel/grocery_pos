
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/stock_transfer.dart';
import '../../domain/entities/stock_transfer_item.dart';

part 'stock_transfers_state.freezed.dart';

@freezed
abstract class StockTransfersState with _$StockTransfersState {
  const factory StockTransfersState({
    @Default([]) List<StockTransfer> transfers,
    @Default([]) List<StockTransferItem> items,

    StockTransfer? selectedTransfer,

    @Default(false) bool isLoading,
    @Default(false) bool isSubmitting,

    @Default(0) int totalCount,
    @Default(0) int statusCount,

    String? selectedStatus,
    String? errorMessage,
    String? successMessage,
  }) = _StockTransfersState;
}