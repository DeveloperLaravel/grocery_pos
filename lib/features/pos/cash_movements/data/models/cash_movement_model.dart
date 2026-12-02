
import '../../domain/entities/cash_movement.dart';

class CashMovementModel extends CashMovement {
  const CashMovementModel({
    required super.id,
    required super.shiftId,
    required super.registerId,
    required super.movementNumber,
    required super.movementType,
    required super.amount,
    required super.reason,
    super.description,
    super.referenceType,
    super.referenceId,
    required super.paymentMethod,
    super.createdBy,
    required super.movementDate,
    required super.status,
    super.cancelledBy,
    super.cancelledAt,
    super.cancellationReason,
    required super.createdAt,
    super.updatedAt,
  });
}