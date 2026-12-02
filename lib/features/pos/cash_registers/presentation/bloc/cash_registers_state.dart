
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/cash_register.dart';

part 'cash_registers_state.freezed.dart';

@freezed
abstract class CashRegistersState with _$CashRegistersState {
  const factory CashRegistersState({
    @Default(false) bool isLoading,
    @Default([]) List<CashRegister> registers,
    CashRegister? selectedRegister,
    String? errorMessage,
    String? successMessage,
  }) = _CashRegistersState;

  factory CashRegistersState.initial() =>
      const CashRegistersState();
}
