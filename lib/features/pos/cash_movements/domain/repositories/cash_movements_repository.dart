
import '../entities/cash_movement.dart';
import '../entities/cash_movement_filter.dart';

abstract class CashMovementsRepository {
  Future<List<CashMovement>> getMovements(
    CashMovementFilter filter,
  );

  Stream<List<CashMovement>> watchMovements(
    CashMovementFilter filter,
  );

  Future<CashMovement?> getMovementById(int id);

  Future<int> createMovement({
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