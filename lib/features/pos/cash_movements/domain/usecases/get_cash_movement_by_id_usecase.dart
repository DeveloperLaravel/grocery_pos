
import 'package:injectable/injectable.dart';

import '../entities/cash_movement.dart';
import '../repositories/cash_movements_repository.dart';

@lazySingleton
class GetCashMovementByIdUseCase {
  final CashMovementsRepository repository;

  GetCashMovementByIdUseCase(this.repository);

  Future<CashMovement?> call(int id) {
    return repository.getMovementById(id);
  }
}