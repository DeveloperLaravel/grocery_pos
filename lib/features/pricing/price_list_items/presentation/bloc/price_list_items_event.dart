import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/price_list_item.dart';

part 'price_list_items_event.freezed.dart';

@freezed
sealed class PriceListItemsEvent with _$PriceListItemsEvent {
  // =====================================================
  // LOAD
  // =====================================================

  const factory PriceListItemsEvent.load() = LoadPriceListItems;

  const factory PriceListItemsEvent.watch() = WatchPriceListItemsEvent;

  // =====================================================
  // GET BY PRICE LIST
  // =====================================================

  const factory PriceListItemsEvent.getByPriceList({
    required int priceListId,
  }) = GetPriceListItemsByListEvent;

  const factory PriceListItemsEvent.watchByPriceList({
    required int priceListId,
  }) = WatchPriceListItemsByListEvent;

  // =====================================================
  // GET BY PRODUCT
  // =====================================================

  const factory PriceListItemsEvent.getByProduct({
    required int productId,
  }) = GetPriceListItemsByProductEvent;

  // =====================================================
  // GET BY ID
  // =====================================================

  const factory PriceListItemsEvent.getById({
    required int id,
  }) = GetPriceListItemByIdEvent;

  // =====================================================
  // GET APPLICABLE PRICE
  // =====================================================

  const factory PriceListItemsEvent.getApplicablePrice({
    required int priceListId,
    required int productId,
    required double quantity,
    int? productUnitId,
  }) = GetApplicablePriceEvent;

  // =====================================================
  // CHECK EXISTS
  // =====================================================

  const factory PriceListItemsEvent.checkExists({
    required int priceListId,
    required int productId,
    int? productUnitId,
  }) = CheckPriceListItemExistsEvent;

  // =====================================================
  // CREATE
  // =====================================================

  const factory PriceListItemsEvent.create({
    required PriceListItem item,
  }) = CreatePriceListItemEvent;

  // =====================================================
  // UPDATE
  // =====================================================

  const factory PriceListItemsEvent.update({
    required int id,
    required PriceListItem item,
  }) = UpdatePriceListItemEvent;

  // =====================================================
  // SET ACTIVE
  // =====================================================

  const factory PriceListItemsEvent.setActive({
    required int id,
    required bool active,
  }) = SetPriceListItemActiveEvent;

  // =====================================================
  // DELETE
  // =====================================================

  const factory PriceListItemsEvent.delete({
    required int id,
  }) = DeletePriceListItemEvent;

  // =====================================================
  // DELETE BY PRICE LIST
  // =====================================================

  const factory PriceListItemsEvent.deleteByPriceList({
    required int priceListId,
  }) = DeletePriceListItemsByListEvent;

  // =====================================================
  // CLEAR MESSAGES
  // =====================================================
  const factory PriceListItemsEvent.streamUpdated({
    required List<PriceListItem> items,
  }) = PriceListItemsStreamUpdatedEvent;
  const factory PriceListItemsEvent.clearMessages() =
      ClearPriceListItemsMessagesEvent;
}
