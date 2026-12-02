

import '../../../../../core/database/app_database.dart';
import '../../domain/entities/cash_movement.dart';
import '../models/cash_movement_model.dart';

extension CashMovementMapper on CashMovementDb {
  CashMovementModel toModel() {
    return CashMovementModel(
      id: id,
      shiftId: shiftId,
      registerId: registerId,
      movementNumber: movementNumber,
      movementType: movementType,
      amount: amount,
      reason: reason,
      description: description,
      referenceType: referenceType,
      referenceId: referenceId,
      paymentMethod: paymentMethod,
      createdBy: createdBy,
      movementDate: movementDate,
      status: status,
      cancelledBy: cancelledBy,
      cancelledAt: cancelledAt,
      cancellationReason: cancellationReason,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}

extension CashMovementModelMapper on CashMovementModel {
  CashMovement toEntity() {
    return CashMovement(
      id: id,
      shiftId: shiftId,
      registerId: registerId,
      movementNumber: movementNumber,
      movementType: movementType,
      amount: amount,
      reason: reason,
      description: description,
      referenceType: referenceType,
      referenceId: referenceId,
      paymentMethod: paymentMethod,
      createdBy: createdBy,
      movementDate: movementDate,
      status: status,
      cancelledBy: cancelledBy,
      cancelledAt: cancelledAt,
      cancellationReason: cancellationReason,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}