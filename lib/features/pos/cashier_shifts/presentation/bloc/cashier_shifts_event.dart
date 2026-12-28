import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/cashier_shift.dart';
import '../../domain/entities/cashier_shift_filter.dart';

part 'cashier_shifts_event.freezed.dart';

@freezed
abstract class CashierShiftsEvent with _$CashierShiftsEvent {
  const factory CashierShiftsEvent.selectRegister(int? id) =
      SelectShiftRegister;
  const factory CashierShiftsEvent.directory() = LoadShiftDirectory;
  // Load all shifts
  const factory CashierShiftsEvent.load({
    @Default(CashierShiftFilter()) CashierShiftFilter filter,
  }) = LoadCashierShifts;

  // Watch shifts
  const factory CashierShiftsEvent.watch({
    @Default(CashierShiftFilter()) CashierShiftFilter filter,
  }) = WatchCashierShifts;

  // Stop watching
  const factory CashierShiftsEvent.stopWatching() = StopWatchingCashierShifts;

  // Get shift by ID
  const factory CashierShiftsEvent.getById({required int id}) =
      GetCashierShiftByIdEvent;

  // Get open shift for register
  const factory CashierShiftsEvent.getOpenForRegister({
    required int registerId,
  }) = GetOpenShiftForRegisterEvent;

  // Open shift
  const factory CashierShiftsEvent.open({
    required int registerId,
    required int terminalId,
    required int cashierId,
    @Default('') String shiftNumber,
    required double openingCash,
    int? openedBy,
    String? openingNote,
  }) = OpenCashierShiftEvent;

  // Close shift
  const factory CashierShiftsEvent.close({
    required int shiftId,
    required double? countedCash,
    int? closedBy,
    String? closingNote,
  }) = CloseCashierShiftEvent;

  // Cancel shift
  const factory CashierShiftsEvent.cancel({
    required int shiftId,
    required String reason,
  }) = CancelCashierShiftEvent;

  // Internal stream events
  const factory CashierShiftsEvent.updated({
    int? generation,
    required List<CashierShift> shifts,
  }) = CashierShiftsUpdated;

  const factory CashierShiftsEvent.watchFailed({
    int? generation,
    required String message,
  }) = CashierShiftsWatchFailed;

  // Clear messages
  const factory CashierShiftsEvent.clearMessage() = ClearCashierShiftsMessage;
}
