import '../../domain/repositories/terminal_stores.dart';

import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/repositories/terminal_device.dart';

part 'terminal_device_state.freezed.dart';

@freezed
abstract class TerminalDeviceState with _$TerminalDeviceState {
  const factory TerminalDeviceState({
    @Default(false) bool loading,
    @Default(<TerminalStore>[]) List<TerminalStore> stores,
    TerminalDevice? device,
    String? message,
    @Default(false) bool blocked,
  }) = _TerminalDeviceState;
}

@freezed
abstract class DetectTerminalDevice with _$DetectTerminalDevice {
  const factory DetectTerminalDevice({int? editingId, String? savedId}) =
      _DetectTerminalDevice;
}
