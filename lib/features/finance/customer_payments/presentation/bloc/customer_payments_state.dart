
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/customer_payment.dart';

part 'customer_payments_state.freezed.dart';

@freezed
abstract class CustomerPaymentsState with _$CustomerPaymentsState {
  const factory CustomerPaymentsState({
    @Default([]) List<CustomerPayment> payments,
    CustomerPayment? selectedPayment,

    @Default(0.0) double totalPayments,
    @Default(0.0) double allocatedAmount,
    @Default(0.0) double unallocatedAmount,

    @Default(false) bool isLoading,
    @Default(false) bool isSaving,
    @Default(false) bool isWatching,

    @Default(false) bool isSuccess,

    String? errorMessage,
    String? successMessage,
  }) = _CustomerPaymentsState;
}
