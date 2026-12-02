
import 'package:injectable/injectable.dart';

import '../../domain/entities/cash_movement.dart';
import '../../domain/entities/cash_movement_filter.dart';
import '../../domain/repositories/cash_movements_repository.dart';
import '../database/cash_movements_local_data_source.dart';

@LazySingleton(as: CashMovementsRepository)
class CashMovementsRepositoryImpl
    implements CashMovementsRepository {
  final CashMovementsLocalDataSource _localDataSource;

  CashMovementsRepositoryImpl(this._localDataSource);

  @override
  Future<List<CashMovement>> getMovements(
    CashMovementFilter filter,
  ) {
    return _localDataSource.getMovements(
      shiftId: filter.shiftId,
      registerId: filter.registerId,
      movementType: filter.movementType,
      status: filter.status,
      from: filter.from,
      to: filter.to,
    );
  }

  @override
  Stream<List<CashMovement>> watchMovements(
    CashMovementFilter filter,
  ) {
    return _localDataSource.watchMovements(
      shiftId: filter.shiftId,
      registerId: filter.registerId,
      movementType: filter.movementType,
      status: filter.status,
      from: filter.from,
      to: filter.to,
    );
  }

  @override
  Future<CashMovement?> getMovementById(int id) {
    return _localDataSource.getMovementById(id);
  }

  @override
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
  }) {
    return _localDataSource.insertMovement(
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
    );
  }

  @override
  Future<int> cancelMovement({
    required int movementId,
    required String reason,
    int? cancelledBy,
  }) {
    return _localDataSource.cancelMovement(
      movementId: movementId,
      reason: reason,
      cancelledBy: cancelledBy,
    );
  }

  @override
  Future<double> getNetCashForShift(int shiftId) {
    return _localDataSource.getNetCashForShift(shiftId);
  }
}