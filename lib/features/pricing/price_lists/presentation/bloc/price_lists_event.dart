import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/price_list.dart';

part 'price_lists_event.freezed.dart';

@freezed
sealed class PriceListsEvent with _$PriceListsEvent {
  // =====================================================
  // LOAD
  // =====================================================

  const factory PriceListsEvent.load() = LoadPriceLists;

  const factory PriceListsEvent.watch() = WatchPriceListsEvent;

  // =====================================================
  // SEARCH
  // =====================================================

  const factory PriceListsEvent.search({
    required String query,
  }) = SearchPriceListsEvent;

  // =====================================================
  // GET BY ID
  // =====================================================

  const factory PriceListsEvent.getById({
    required int id,
  }) = GetPriceListByIdEvent;

  // =====================================================
  // GET BY CODE
  // =====================================================

  const factory PriceListsEvent.getByCode({
    required String code,
  }) = GetPriceListByCodeEvent;

  // =====================================================
  // GET DEFAULT
  // =====================================================

  const factory PriceListsEvent.getDefault() = GetDefaultPriceListEvent;

  // =====================================================
  // GET ACTIVE
  // =====================================================

  const factory PriceListsEvent.getActive() = GetActivePriceListsEvent;

  // =====================================================
  // GET BY CUSTOMER
  // =====================================================

  const factory PriceListsEvent.getByCustomer({
    required int customerId,
  }) = GetPriceListsByCustomerEvent;

  // =====================================================
  // CREATE
  // =====================================================

  const factory PriceListsEvent.create({
    required PriceList priceList,
  }) = CreatePriceListEvent;

  // =====================================================
  // UPDATE
  // =====================================================

  const factory PriceListsEvent.update({
    required int id,
    required PriceList priceList,
  }) = UpdatePriceListEvent;

  // =====================================================
  // SET DEFAULT
  // =====================================================

  const factory PriceListsEvent.setDefault({
    required int id,
  }) = SetDefaultPriceListEvent;

  // =====================================================
  // SET ACTIVE
  // =====================================================

  const factory PriceListsEvent.setActive({
    required int id,
    required bool active,
  }) = SetPriceListActiveEvent;

  // =====================================================
  // DELETE
  // =====================================================

  const factory PriceListsEvent.delete({
    required int id,
  }) = DeletePriceListEvent;

  // =====================================================
  // CLEAR MESSAGES
  // =====================================================
  const factory PriceListsEvent.streamUpdated({
    required List<PriceList> lists,
  }) = PriceListsStreamUpdatedEvent;

  const factory PriceListsEvent.streamError({
    required String message,
  }) = PriceListsStreamErrorEvent;

  const factory PriceListsEvent.clearMessages() = ClearPriceListsMessagesEvent;
}
