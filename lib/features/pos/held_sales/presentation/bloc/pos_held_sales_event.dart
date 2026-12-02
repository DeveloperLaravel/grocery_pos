
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/pos_held_sale_details.dart';
import '../../domain/entities/pos_held_sale_item.dart';

part 'pos_held_sales_event.freezed.dart';

@freezed
sealed class PosHeldSalesEvent with _$PosHeldSalesEvent {
  // Load held sales
  const factory PosHeldSalesEvent.load({
    int? terminalId,
    int? registerId,
    int? cashierId,
    @Default('held') String status,
  }) = LoadHeldSales;

  // Watch held sales
  const factory PosHeldSalesEvent.watch({
    int? terminalId,
    int? registerId,
    int? cashierId,
  }) = WatchHeldSalesEvent;

  // Stop watching
  const factory PosHeldSalesEvent.stopWatching() =
      StopWatchingHeldSales;

  // Get sale by id
  const factory PosHeldSalesEvent.getById({
    required int heldSaleId,
  }) = GetHeldSaleByIdEvent;

  // Get sale details
  const factory PosHeldSalesEvent.getDetails({
    required int heldSaleId,
  }) = GetHeldSaleDetailsEvent;

  // Create held sale
  const factory PosHeldSalesEvent.create({
    required PosHeldSaleDetails details,
  }) = CreateHeldSaleEvent;

  // Resume held sale
  const factory PosHeldSalesEvent.resume({
    required int heldSaleId,
  }) = ResumeHeldSaleEvent;

  // Cancel held sale
  const factory PosHeldSalesEvent.cancel({
    required int heldSaleId,
    required String reason,
    int? updatedBy,
  }) = CancelHeldSaleEvent;

  // Permanently delete cancelled sale
  const factory PosHeldSalesEvent.delete({
    required int heldSaleId,
  }) = DeleteHeldSaleEvent;

  // Insert item
  const factory PosHeldSalesEvent.insertItem({
    required PosHeldSaleItem item,
  }) = InsertHeldSaleItemEvent;

  // Update item
  const factory PosHeldSalesEvent.updateItem({
    required PosHeldSaleItem item,
  }) = UpdateHeldSaleItemEvent;

  // Delete item
  const factory PosHeldSalesEvent.deleteItem({
    required int itemId,
  }) = DeleteHeldSaleItemEvent;

  // Load sale items
  const factory PosHeldSalesEvent.loadItems({
    required int heldSaleId,
  }) = LoadHeldSaleItemsEvent;

  // Watch sale items
  const factory PosHeldSalesEvent.watchItems({
    required int heldSaleId,
  }) = WatchHeldSaleItemsEvent;

  // Stop watching items
  const factory PosHeldSalesEvent.stopWatchingItems() =
      StopWatchingHeldSaleItems;
}
