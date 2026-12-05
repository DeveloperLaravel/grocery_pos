
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/customer_payment.dart';

part 'customer_payments_event.freezed.dart';

@freezed
sealed class CustomerPaymentsEvent with _$CustomerPaymentsEvent {
  // =====================================================
  // LOAD PAYMENTS
  // =====================================================

  const factory CustomerPaymentsEvent.loadAll() =
      LoadAllCustomerPayments;

  const factory CustomerPaymentsEvent.loadById({
    required int paymentId,
  }) = LoadCustomerPaymentById;

  const factory CustomerPaymentsEvent.loadByCustomer({
    required int customerId,
  }) = LoadCustomerPaymentsByCustomer;

  // =====================================================
  // WATCH PAYMENTS
  // =====================================================

  const factory CustomerPaymentsEvent.watchByCustomer({
    required int customerId,
  }) = WatchCustomerPayments;

  const factory CustomerPaymentsEvent.streamUpdated({
    required int customerId,
    required List<CustomerPayment> payments,
  }) = CustomerPaymentsStreamUpdated;

  const factory CustomerPaymentsEvent.watchFailed({
    required String message,
  }) = CustomerPaymentsWatchFailed;

  // =====================================================
  // INSERT PAYMENT
  // =====================================================

  const factory CustomerPaymentsEvent.insert({
    required int customerId,
    required int paymentMethodId,
    required double amount,
    String? referenceNumber,
    String? transactionReference,
    DateTime? paymentDate,
    String? notes,
  }) = InsertCustomerPayment;

  // =====================================================
  // PAYMENT TOTALS
  // =====================================================

  const factory CustomerPaymentsEvent.loadTotal({
    required int customerId,
  }) = LoadCustomerTotalPayments;

  const factory CustomerPaymentsEvent.loadAllocatedAmount({
    required int paymentId,
  }) = LoadCustomerPaymentAllocatedAmount;

  const factory CustomerPaymentsEvent.loadUnallocatedAmount({
    required int paymentId,
  }) = LoadCustomerPaymentUnallocatedAmount;

  // =====================================================
  // VOID PAYMENT
  // =====================================================

  const factory CustomerPaymentsEvent.voidPayment({
    required int paymentId,
  }) = VoidCustomerPaymentEvent;

  // =====================================================
  // CLEAR MESSAGES
  // =====================================================

  const factory CustomerPaymentsEvent.clearMessages() =
      ClearCustomerPaymentMessages;
}
