import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/pos_terminal.dart';

part 'pos_terminals_event.freezed.dart';

@freezed
abstract class PosTerminalsEvent with _$PosTerminalsEvent {
  const factory PosTerminalsEvent.filter({
    required String query,
    bool? active,
  }) = _Filter;
  // Load all terminals
  const factory PosTerminalsEvent.load({
    int? storeId,
    @Default(false) bool activeOnly,
  }) = _Load;

  // Watch terminals
  const factory PosTerminalsEvent.watch({
    int? storeId,
    @Default(false) bool activeOnly,
  }) = _Watch;

  // Stop watching
  const factory PosTerminalsEvent.stopWatching() = _StopWatching;

  // Get by ID
  const factory PosTerminalsEvent.getById({required int id}) = _GetById;

  // Get by Code
  const factory PosTerminalsEvent.getByCode({required String code}) =
      _GetByCode;

  // Get by Device ID
  const factory PosTerminalsEvent.getByDeviceId({required String deviceId}) =
      _GetByDeviceId;

  // Create
  const factory PosTerminalsEvent.create({
    required int storeId,
    required String terminalCode,
    required String name,
    String? deviceId,
    String? description,
    String? deviceName,
    String? operatingSystem,
    String? appVersion,
    @Default(true) bool isActive,
    @Default(false) bool isDefault,
    int? createdBy,
    String? notes,
  }) = _Create;

  // Update
  const factory PosTerminalsEvent.update({required PosTerminal terminal}) =
      _Update;

  // Set Active
  const factory PosTerminalsEvent.setActive({
    required int id,
    required bool isActive,
  }) = _SetActive;

  // Set Default
  const factory PosTerminalsEvent.setDefault({
    required int storeId,
    required int terminalId,
  }) = _SetDefault;

  // Delete
  const factory PosTerminalsEvent.delete({required int id}) = _Delete;

  // Internal stream events
  const factory PosTerminalsEvent.watchData({
    required List<PosTerminal> terminals,
  }) = _WatchData;

  const factory PosTerminalsEvent.watchError({required String message}) =
      _WatchError;

  // Clear messages
  const factory PosTerminalsEvent.clearMessages() = _ClearMessages;
}
