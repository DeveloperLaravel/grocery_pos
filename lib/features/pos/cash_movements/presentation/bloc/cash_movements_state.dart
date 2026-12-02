
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/cash_movement.dart';
import '../../domain/entities/cash_movement_filter.dart';

part 'cash_movements_state.freezed.dart';

@freezed
abstract class CashMovementsState with _$CashMovementsState {
  const factory CashMovementsState({
    @Default(false) bool isLoading,
    @Default(false) bool isWatching,
    @Default(false) bool isCreating,
    @Default(false) bool isCancelling,
    @Default(false) bool hasError,

    @Default([]) List<CashMovement> movements,

    CashMovement? selectedMovement,

    @Default(0.0) double netCash,

    @Default(CashMovementFilter())
    CashMovementFilter filter,

    String? successMessage,
    String? errorMessage,
  }) = _CashMovementsState;

  const CashMovementsState._();
}