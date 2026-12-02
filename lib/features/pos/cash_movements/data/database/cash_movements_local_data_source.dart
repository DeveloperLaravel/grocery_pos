
import '../models/cash_movement_model.dart';

abstract class CashMovementsLocalDataSource {
  Future<List<CashMovementModel>> getMovements({
    int? shiftId,
    int? registerId,
    String? movementType,
    String? status,
    DateTime? from,
    DateTime? to,
  });

  Stream<List<CashMovementModel>> watchMovements({
    int? shiftId,
    int? registerId,
    String? movementType,
    String? status,
    DateTime? from,
    DateTime? to,
  });

  Future<CashMovementModel?> getMovementById(int id);

  Future<int> insertMovement({
    required int shiftId,
    required int registerId,
    required String movementNumber,
    required String movementType,
    required double amount,
    required String reason,
    String? description,
    String? referenceType,
    int? referenceId,
    String paymentMethod = 'cash',
    int? createdBy,
    DateTime? movementDate,
  });

  Future<int> cancelMovement({
    required int movementId,
    required String reason,
    int? cancelledBy,
  });

  Future<double> getNetCashForShift(int shiftId);
}