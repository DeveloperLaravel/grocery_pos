import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/repositories/terminal_device.dart';

part 'terminal_device_state.freezed.dart';

@freezed
abstract class TerminalDeviceState with _$TerminalDeviceState {
  const factory TerminalDeviceState({
    @Default(false) bool loading,
    TerminalDevice? device,
    String? message,
    @Default(false) bool blocked,
  }) = _TerminalDeviceState;
}
