
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/pos_settings.dart';


part 'pos_settings_event.freezed.dart';

@freezed
sealed class PosSettingsEvent with _$PosSettingsEvent {
  // Load settings
  const factory PosSettingsEvent.load({
    required int terminalId,
  }) = LoadPosSettings;

  // Watch settings
  const factory PosSettingsEvent.watch({
    required int terminalId,
  }) = WatchPosSettings;

  // Internal stream update
  const factory PosSettingsEvent.streamUpdated({
    required PosSetting? settings,
  }) = PosSettingsStreamUpdated;

  // Internal stream error
  const factory PosSettingsEvent.watchFailed({
    required String message,
  }) = PosSettingsWatchFailed;

  // Save new settings
  const factory PosSettingsEvent.save({
    required PosSetting settings,
  }) = SavePosSettingsRequested;

  // Update existing settings
  const factory PosSettingsEvent.update({
    required PosSetting settings,
  }) = UpdatePosSettingsRequested;

  // Delete settings
  const factory PosSettingsEvent.delete({
    required int terminalId,
  }) = DeletePosSettingsRequested;

  // Stop watching
  const factory PosSettingsEvent.stopWatching() =
      StopWatchingPosSettings;

  // Clear messages
  const factory PosSettingsEvent.clearMessages() =
      ClearPosSettingsMessages;
}
