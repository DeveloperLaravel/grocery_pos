import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/pos_terminal.dart';

part 'pos_terminals_state.freezed.dart';

@freezed
abstract class PosTerminalsState with _$PosTerminalsState {
  const factory PosTerminalsState({
    @Default([]) List<PosTerminal> terminals,
    @Default('') String query,
    bool? activeFilter,
    PosTerminal? selectedTerminal,
    @Default(false) bool isLoading,
    @Default(false) bool isWatching,
    @Default(false) bool isSaving,
    @Default(false) bool isDeleting,
    int? storeId,
    @Default(false) bool activeOnly,
    String? errorMessage,
    String? successMessage,
  }) = _PosTerminalsState;

  factory PosTerminalsState.initial() => const PosTerminalsState();
}
