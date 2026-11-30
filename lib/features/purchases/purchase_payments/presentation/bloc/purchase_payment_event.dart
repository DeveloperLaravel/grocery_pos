import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/purchase_payment.dart';

part 'purchase_payment_event.freezed.dart';

@freezed
sealed class PurchasePaymentEvent with _$PurchasePaymentEvent {
  const factory PurchasePaymentEvent.loadAll() = _LoadAll;

  const factory PurchasePaymentEvent.loadById({
    required int id,
  }) = _LoadById;

  const factory PurchasePaymentEvent.loadByOrder({
    required int orderId,
  }) = _LoadByOrder;

  const factory PurchasePaymentEvent.watchAll() = _WatchAll;

  const factory PurchasePaymentEvent.watchByOrder({
    required int orderId,
  }) = _WatchByOrder;

  const factory PurchasePaymentEvent.create({
    required PurchasePayment payment,
  }) = _Create;

  const factory PurchasePaymentEvent.update({
    required PurchasePayment payment,
  }) = _Update;

  const factory PurchasePaymentEvent.delete({
    required int id,
  }) = _Delete;

  const factory PurchasePaymentEvent.loadStatistics({
    required int orderId,
  }) = _LoadStatistics;

  const factory PurchasePaymentEvent.refresh() = _Refresh;

  const factory PurchasePaymentEvent.clearMessages() = _ClearMessages;

  // Internal stream events
  const factory PurchasePaymentEvent.allPaymentsUpdated({
    required List<PurchasePayment> payments,
  }) = _AllPaymentsUpdated;

  const factory PurchasePaymentEvent.orderPaymentsUpdated({
    required int orderId,
    required List<PurchasePayment> payments,
  }) = _OrderPaymentsUpdated;

  const factory PurchasePaymentEvent.watchFailed({
    required String message,
  }) = _WatchFailed;
}
