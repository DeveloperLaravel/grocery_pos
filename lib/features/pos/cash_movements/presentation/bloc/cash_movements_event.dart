
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/cash_movement.dart';
import '../../domain/entities/cash_movement_filter.dart';

part 'cash_movements_event.freezed.dart';

@freezed
sealed class CashMovementsEvent with _$CashMovementsEvent {
  const factory CashMovementsEvent.load({
    @Default(CashMovementFilter()) CashMovementFilter filter,
  }) = LoadCashMovements;

  const factory CashMovementsEvent.watch({
    @Default(CashMovementFilter()) CashMovementFilter filter,
  }) = WatchCashMovements;

  const factory CashMovementsEvent.stopWatching() =
      StopWatchingCashMovements;

  const factory CashMovementsEvent.getById({
    required int id,
  }) = GetCashMovementById;
  const factory CashMovementsEvent.updated({
    required List<CashMovement> movements,
  }) = CashMovementsUpdated;
  const factory CashMovementsEvent.create({
    required int shiftId,
    required int registerId,
    required String movementNumber,
    required String movementType,
    required double amount,
    required String reason,
    String? description,
    String? referenceType,
    int? referenceId,
    @Default('cash') String paymentMethod,
    int? createdBy,
    DateTime? movementDate,
  }) = CreateCashMovement;

  const factory CashMovementsEvent.cancel({
    required int movementId,
    required String reason,
    int? cancelledBy,
  }) = CancelCashMovement;

  const factory CashMovementsEvent.getNetCash({
    required int shiftId,
  }) = GetNetCashForShift;
}