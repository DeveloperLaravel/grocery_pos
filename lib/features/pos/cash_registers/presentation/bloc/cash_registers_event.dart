import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/cash_register.dart';

part 'cash_registers_event.freezed.dart';

@freezed
sealed class CashRegistersEvent with _$CashRegistersEvent {
  // Load all registers
  const factory CashRegistersEvent.load({
    int? storeId,
    int? terminalId,
    @Default(false) bool activeOnly,
  }) = LoadCashRegisters;
  const factory CashRegistersEvent.registersUpdated({
    required List<CashRegister> registers,
  }) = RegistersUpdated;

  const factory CashRegistersEvent.watchFailed({
    required String message,
  }) = WatchRegistersFailed;
  // Watch registers
  const factory CashRegistersEvent.watch({
    int? storeId,
    int? terminalId,
    @Default(false) bool activeOnly,
  }) = WatchCashRegisters;

  // Get register by ID
  const factory CashRegistersEvent.getById({
    required int id,
  }) = GetCashRegisterById;

  // Create register
  const factory CashRegistersEvent.create({
    required CashRegister register,
  }) = CreateCashRegister;

  // Update register
  const factory CashRegistersEvent.update({
    required CashRegister register,
  }) = UpdateCashRegister;

  // Activate / Deactivate register
  const factory CashRegistersEvent.setActive({
    required int id,
    required bool isActive,
  }) = SetCashRegisterActive;

  // Set default register
  const factory CashRegistersEvent.setDefault({
    required int terminalId,
    required int registerId,
  }) = SetDefaultCashRegister;

  // Delete register
  const factory CashRegistersEvent.delete({
    required int id,
  }) = DeleteCashRegister;

  // Stop watching
  const factory CashRegistersEvent.stopWatching() = StopWatchingCashRegisters;
}
