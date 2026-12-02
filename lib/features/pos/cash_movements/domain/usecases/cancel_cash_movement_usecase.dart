
import 'package:injectable/injectable.dart';

import '../repositories/cash_movements_repository.dart';

@lazySingleton
class CancelCashMovementUseCase {
  final CashMovementsRepository repository;

  CancelCashMovementUseCase(this.repository);

  Future<int> call({
    required int movementId,
    required String reason,
    int? cancelledBy,
  }) {
    return repository.cancelMovement(
      movementId: movementId,
      reason: reason,
      cancelledBy: cancelledBy,
    );
  }
}