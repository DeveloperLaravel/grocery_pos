
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/customer_payment_allocation.dart';


part 'customer_payment_allocations_state.freezed.dart';

@freezed
abstract class CustomerPaymentAllocationsState
    with _$CustomerPaymentAllocationsState {

  const factory CustomerPaymentAllocationsState({
    @Default([])
    List<CustomerPaymentAllocation> allocations,

    @Default(false) bool isLoading,

    @Default(false) bool isSaving,

    @Default(false) bool isWatching,

    @Default(false) bool isSuccess,

    int? selectedPaymentId,

    int? selectedSaleId,

    @Default(0.0) double totalAllocated,

    String? errorMessage,

    String? successMessage,
  }) = _CustomerPaymentAllocationsState;
}
