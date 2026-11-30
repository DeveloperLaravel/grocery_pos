
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/stock_movement.dart';
import 'stock_movements_event.dart';

part 'stock_movements_state.freezed.dart';

@freezed
abstract class StockMovementsState with _$StockMovementsState {
  const factory StockMovementsState({
    // =====================================================
    // Main Data
    // =====================================================

    @Default([]) List<StockMovement> movements,

    StockMovement? selectedMovement,

    // =====================================================
    // Loading States
    // =====================================================

    @Default(false) bool isLoading,

    @Default(false) bool isRecording,

    @Default(false) bool isTransferring,

    @Default(false) bool isLoadingStatistics,

    @Default(false) bool isLoadingBalance,

    // =====================================================
    // Watch
    // =====================================================

    @Default(false) bool isWatching,

    StockMovementsWatchList? activeWatch,

    // =====================================================
    // Statistics
    // =====================================================

    @Default(0) int totalMovements,

    @Default(0) int incomingCount,

    @Default(0) int outgoingCount,

    @Default(0) int adjustmentCount,

    @Default(0) int transferCount,

    // =====================================================
    // Filter Counts
    // =====================================================

    int? storeMovementCount,

    int? productMovementCount,

    int? typeMovementCount,

    // =====================================================
    // Stock Balance
    // =====================================================

    double? currentStock,

    double? availableStock,

    double? averageCost,

    // =====================================================
    // Filters
    // =====================================================

    int? selectedStoreId,

    int? selectedProductId,

    String? selectedMovementType,

    DateTime? startDate,

    DateTime? endDate,

    // =====================================================
    // Pagination
    // =====================================================

    @Default(0) int currentPage,

    @Default(20) int pageSize,

    @Default(false) bool hasMore,

    // =====================================================
    // Operation Result
    // =====================================================

    int? lastCreatedMovementId,

    @Default(false) bool operationSuccess,

    String? successMessage,

    // =====================================================
    // Errors
    // =====================================================

    String? errorMessage,

    String? recordError,

    String? transferError,

    String? statisticsError,

    String? balanceError,
  }) = _StockMovementsState;
}

