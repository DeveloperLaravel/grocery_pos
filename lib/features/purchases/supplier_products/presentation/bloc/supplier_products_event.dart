import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/supplier_product.dart';

part 'supplier_products_event.freezed.dart';

@freezed
sealed class SupplierProductsEvent with _$SupplierProductsEvent {
  // Queries
  const factory SupplierProductsEvent.loadBySupplier({
    required int supplierId,
  }) = _LoadBySupplier;

  const factory SupplierProductsEvent.loadByProduct({
    required int productId,
  }) = _LoadByProduct;

  const factory SupplierProductsEvent.loadPreferredSuppliers({
    required int productId,
  }) = _LoadPreferredSuppliers;

  const factory SupplierProductsEvent.loadActiveProducts() =
      _LoadActiveProducts;

  const factory SupplierProductsEvent.getById({
    required int id,
  }) = _GetById;

  const factory SupplierProductsEvent.searchByCode({
    required String code,
  }) = _SearchByCode;

  // Stream
  const factory SupplierProductsEvent.watchBySupplier({
    required int supplierId,
  }) = _WatchBySupplier;

  const factory SupplierProductsEvent.stopWatching() = _StopWatching;

  const factory SupplierProductsEvent.streamUpdated({
    required int subscriptionId,
    required List<SupplierProduct> products,
  }) = _StreamUpdated;

  const factory SupplierProductsEvent.streamFailed({
    required int subscriptionId,
    required String message,
  }) = _StreamFailed;

  // CRUD
  const factory SupplierProductsEvent.insert({
    required SupplierProduct product,
  }) = _Insert;

  const factory SupplierProductsEvent.update({
    required SupplierProduct product,
  }) = _Update;

  const factory SupplierProductsEvent.delete({
    required int id,
  }) = _Delete;

  const factory SupplierProductsEvent.archive({
    required int id,
  }) = _Archive;

  // Purchase History
  const factory SupplierProductsEvent.updatePurchaseHistory({
    required int id,
    required double price,
    required DateTime purchasedAt,
  }) = _UpdatePurchaseHistory;

  // UI
  const factory SupplierProductsEvent.clearMessages() = _ClearMessages;

  const factory SupplierProductsEvent.clearSelection() = _ClearSelection;
}
