
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/pos_held_sale.dart';
import '../../domain/entities/pos_held_sale_item.dart';
import '../../domain/entities/pos_held_sale_details.dart';

part 'pos_held_sales_state.freezed.dart';

@freezed
abstract class PosHeldSalesState with _$PosHeldSalesState {
  const factory PosHeldSalesState({
    // Main data
    @Default([]) List<PosHeldSale> sales,

    // Selected sale
    PosHeldSale? selectedSale,

    // Sale details
    PosHeldSaleDetails? details,

    // Sale items
    @Default([]) List<PosHeldSaleItem> items,

    // Filters
    int? terminalId,
    int? registerId,
    int? cashierId,
    @Default('held') String status,

    // Loading
    @Default(false) bool isLoading,
    @Default(false) bool isActionLoading,
    @Default(false) bool isItemsLoading,

    // Streams
    @Default(false) bool isWatching,

    // Operation results
    int? createdSaleId,
    PosHeldSale? resumedSale,

    // Messages
    String? errorMessage,
    String? successMessage,
  }) = _PosHeldSalesState;
}
