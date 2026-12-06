
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:grocery_pos/features/returns/domain/entities/return_item_entity.dart';


part 'return_items_event.freezed.dart';

@freezed
sealed class ReturnItemsEvent with _$ReturnItemsEvent {
  // =====================================================
  // QUERY
  // =====================================================

  const factory ReturnItemsEvent.loadAll() = LoadAllReturnItems;

  const factory ReturnItemsEvent.loadById({
    required int id,
  }) = LoadReturnItemById;

  const factory ReturnItemsEvent.loadByReturnId({
    required int returnId,
  }) = LoadReturnItemsByReturnId;

  const factory ReturnItemsEvent.watchByReturnId({
    required int returnId,
  }) = WatchReturnItemsByReturnId;

  const factory ReturnItemsEvent.loadByProductId({
    required int productId,
  }) = LoadReturnItemsByProductId;

  const factory ReturnItemsEvent.loadBySaleItemId({
    required int saleItemId,
  }) = LoadReturnItemsBySaleItemId;

  // =====================================================
  // CRUD
  // =====================================================

  const factory ReturnItemsEvent.add({
    required int returnId,
    required int saleItemId,
    required int productId,
    int? productUnitId,
    required String productName,
    required String unitName,
    required double quantity,
    required double conversionFactor,
    required double baseQuantity,
    required String baseUnit,
    required double unitPrice,
    required double originalQuantity,
    required double originalBaseQuantity,
    @Default(0) double discountPercentage,
    @Default(0) double discountAmount,
    @Default(0) double taxPercentage,
    @Default(0) double taxAmount,
    required double subtotal,
    required double totalAmount,
    @Default('good') String itemCondition,
    @Default('restock') String inventoryDisposition,
    @Default(false) bool addedToStock,
    String? reason,
    String? notes,
  }) = AddReturnItemEvent;

  const factory ReturnItemsEvent.update({
    required int itemId,
    required double quantity,
    required double conversionFactor,
    required double baseQuantity,
    required double unitPrice,
    required double discountPercentage,
    required double discountAmount,
    required double taxPercentage,
    required double taxAmount,
    required double subtotal,
    required double totalAmount,
    required String itemCondition,
    required String inventoryDisposition,
    String? reason,
    String? notes,
  }) = UpdateReturnItemEvent;

  const factory ReturnItemsEvent.delete({
    required int itemId,
  }) = DeleteReturnItemEvent;

  const factory ReturnItemsEvent.deleteAll({
    required int returnId,
  }) = DeleteAllReturnItemsEvent;

  // =====================================================
  // QUANTITY
  // =====================================================

  const factory ReturnItemsEvent.loadPreviouslyReturnedQuantity({
    required int saleItemId,
    required int saleId,
  }) = LoadPreviouslyReturnedQuantity;

  const factory ReturnItemsEvent.loadAvailableQuantity({
    required int saleItemId,
    required int saleId,
    required double originalQuantity,
  }) = LoadAvailableReturnQuantity;

  // =====================================================
  // STATISTICS
  // =====================================================

  const factory ReturnItemsEvent.loadStatistics({
    required int returnId,
  }) = LoadReturnItemsStatistics;

  // =====================================================
  // INTERNAL STREAM EVENTS
  // =====================================================

  const factory ReturnItemsEvent.streamUpdated({
    required List<ReturnItemEntity> items,
  }) = ReturnItemsStreamUpdated;

  const factory ReturnItemsEvent.streamFailed({
    required String message,
  }) = ReturnItemsStreamFailed;

  // =====================================================
  // INTERNAL
  // =====================================================

  const factory ReturnItemsEvent.clearMessage() = ClearReturnItemsMessage;
}
