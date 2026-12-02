
import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';

import '../../../../../core/database/app_database.dart';
import '../mappers/cash_movement_mapper.dart';
import '../models/cash_movement_model.dart';
import 'cash_movements_local_data_source.dart';

@LazySingleton(as: CashMovementsLocalDataSource)
class CashMovementsLocalDataSourceImpl
    implements CashMovementsLocalDataSource {
  final AppDatabase _database;

  CashMovementsLocalDataSourceImpl(this._database);

  @override
  Future<List<CashMovementModel>> getMovements({
    int? shiftId,
    int? registerId,
    String? movementType,
    String? status,
    DateTime? from,
    DateTime? to,
  }) async {
    final movements = await _database.cashMovementsDao.getMovements(
      shiftId: shiftId,
      registerId: registerId,
      movementType: movementType,
      status: status,
      from: from,
      to: to,
    );

    return movements.map((e) => e.toModel()).toList();
  }

  @override
  Stream<List<CashMovementModel>> watchMovements({
    int? shiftId,
    int? registerId,
    String? movementType,
    String? status,
    DateTime? from,
    DateTime? to,
  }) {
    return _database.cashMovementsDao
        .watchMovements(
          shiftId: shiftId,
          registerId: registerId,
          movementType: movementType,
          status: status,
          from: from,
          to: to,
        )
        .map((movements) {
      return movements.map((e) => e.toModel()).toList();
    });
  }

  @override
  Future<CashMovementModel?> getMovementById(int id) async {
    final movement =
        await _database.cashMovementsDao.getMovementById(id);

    return movement?.toModel();
  }

  @override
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
  }) {
    final companion = CashMovementsCompanion(
      shiftId: Value(shiftId),
      registerId: Value(registerId),
      movementNumber: Value(movementNumber),
      movementType: Value(movementType),
      amount: Value(amount),
      reason: Value(reason),
      description: Value(description),
      referenceType: Value(referenceType),
      referenceId: Value(referenceId),
      paymentMethod: Value(paymentMethod),
      createdBy: Value(createdBy),
      movementDate: movementDate != null
          ? Value(movementDate)
          : const Value.absent(),
    );

    return _database.cashMovementsDao.insertMovement(companion);
  }

  @override
  Future<int> cancelMovement({
    required int movementId,
    required String reason,
    int? cancelledBy,
  }) {
    return _database.cashMovementsDao.cancelMovement(
      movementId: movementId,
      reason: reason,
      cancelledBy: cancelledBy,
    );
  }

  @override
  Future<double> getNetCashForShift(int shiftId) {
    return _database.cashMovementsDao.getNetCashForShift(shiftId);
  }
}