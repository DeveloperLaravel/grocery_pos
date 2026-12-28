import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/repositories/shift_directory.dart';

import '../../domain/entities/cashier_shift.dart';
import '../../domain/entities/cashier_shift_filter.dart';

part 'cashier_shifts_state.freezed.dart';

@freezed
abstract class CashierShiftsState with _$CashierShiftsState {
  const CashierShiftsState._();
  bool get mutating => isOpening || isClosing || isCancelling;
  int count(String status) => shifts.where((s) => s.status == status).length;

  const factory CashierShiftsState({
    ShiftSetup? setup,
    int? selectedRegisterId,
    @Default(<ShiftDesk>[]) List<ShiftDesk> desks,
    @Default(false) bool directoryLoading,
    String? directoryError,
    // Main list
    @Default([]) List<CashierShift> shifts,

    // Selected shift
    CashierShift? selectedShift,

    // Open shift for register
    CashierShift? openShift,

    // Current filter
    @Default(CashierShiftFilter()) CashierShiftFilter filter,

    // Loading states
    @Default(false) bool isLoading,
    @Default(false) bool isWatching,
    @Default(false) bool isOpening,
    @Default(false) bool isClosing,
    @Default(false) bool isCancelling,
    @Default(false) bool isLoadingDetails,
    @Default(false) bool isLoadingOpenShift,

    // Operation result
    int? lastCreatedShiftId,

    // Error and success
    String? errorMessage,
    String? successMessage,
  }) = _CashierShiftsState;
}
