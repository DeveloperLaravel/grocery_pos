
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/stock_count.dart';
import '../../domain/entities/stock_count_item.dart';


part 'stock_counts_state.freezed.dart';

@freezed
abstract class StockCountsState with _$StockCountsState {
  const factory StockCountsState({
    @Default([]) List<StockCount> counts,
    StockCount? selectedCount,

    @Default([]) List<StockCountItem> items,
    StockCountItem? selectedItem,

    @Default(0) int totalItems,
    @Default(0) int countedItems,
    @Default(0) int pendingItems,

    @Default(false) bool isLoading,
    @Default(false) bool isSaving,
    @Default(false) bool isDeleting,
    @Default(false) bool isWatching,

    @Default(false) bool isSuccess,

    String? errorMessage,
    String? successMessage,
  }) = _StockCountsState;

  const StockCountsState._();

  bool get hasCounts => counts.isNotEmpty;

  bool get hasItems => items.isNotEmpty;

  bool get hasError => errorMessage != null;

  bool get hasSelectedCount => selectedCount != null;

  double get progress {
    if (totalItems == 0) return 0;

    return countedItems / totalItems;
  }

  double get progressPercentage => progress * 100;
}
