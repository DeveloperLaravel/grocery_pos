
import 'package:freezed_annotation/freezed_annotation.dart';

part 'customer_payment_allocations_event.freezed.dart';

@freezed
sealed class CustomerPaymentAllocationsEvent
    with _$CustomerPaymentAllocationsEvent {

  // Allocate payment to sale
  const factory CustomerPaymentAllocationsEvent.allocate({
    required int customerPaymentId,
    required int saleId,
    required double amount,
  }) = AllocateCustomerPaymentEvent;

  // Load allocations by payment
  const factory CustomerPaymentAllocationsEvent.loadByPayment({
    required int paymentId,
  }) = LoadAllocationsByPaymentEvent;

  // Load allocations by sale
  const factory CustomerPaymentAllocationsEvent.loadBySale({
    required int saleId,
  }) = LoadAllocationsBySaleEvent;

  // Watch allocations by payment
  const factory CustomerPaymentAllocationsEvent.watchByPayment({
    required int paymentId,
  }) = WatchAllocationsByPaymentEvent;

  // Delete / reverse allocation
  const factory CustomerPaymentAllocationsEvent.deleteAllocation({
    required int allocationId,
  }) = DeleteCustomerPaymentAllocationEvent;

  // Clear messages
  const factory CustomerPaymentAllocationsEvent.clearMessages() =
      ClearCustomerPaymentAllocationMessages;
}
