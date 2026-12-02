
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/pos_settings.dart';


part 'pos_settings_state.freezed.dart';

@freezed
abstract class PosSettingsState with _$PosSettingsState {
  const factory PosSettingsState({
    // Current settings
    PosSetting? settings,

    // Current terminal
    int? terminalId,

    // Loading
    @Default(false) bool isLoading,

    // Saving
    @Default(false) bool isSaving,

    // Updating
    @Default(false) bool isUpdating,

    // Deleting
    @Default(false) bool isDeleting,

    // Watching
    @Default(false) bool isWatching,

    // Error
    String? errorMessage,

    // Success
    String? successMessage,
  }) = _PosSettingsState;
}
