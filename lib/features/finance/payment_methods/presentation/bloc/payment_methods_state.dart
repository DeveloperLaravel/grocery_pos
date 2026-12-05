
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/payment_method.dart';

part 'payment_methods_state.freezed.dart';

@freezed
abstract class PaymentMethodsState with _$PaymentMethodsState {
  const factory PaymentMethodsState({
    @Default([]) List<PaymentMethod> methods,

    PaymentMethod? selectedMethod,

    @Default(false) bool isLoading,

    @Default(false) bool isSaving,

    @Default(false) bool isDeleting,

    @Default(false) bool isSearching,

    String? errorMessage,

    String? successMessage,

    @Default(0) int count,

    bool? codeExists,
  }) = _PaymentMethodsState;

  factory PaymentMethodsState.initial() =>
      const PaymentMethodsState();
}