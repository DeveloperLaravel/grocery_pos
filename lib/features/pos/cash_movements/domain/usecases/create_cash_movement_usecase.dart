
import 'package:injectable/injectable.dart';

import '../repositories/cash_movements_repository.dart';

@lazySingleton
class CreateCashMovementUseCase {
  final CashMovementsRepository repository;

  CreateCashMovementUseCase(this.repository);

  Future<int> call({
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
    return repository.createMovement(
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
}