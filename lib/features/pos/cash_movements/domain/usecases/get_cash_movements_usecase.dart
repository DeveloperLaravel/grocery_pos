
import 'package:injectable/injectable.dart';

import '../entities/cash_movement.dart';
import '../entities/cash_movement_filter.dart';
import '../repositories/cash_movements_repository.dart';

@lazySingleton
class GetCashMovementsUseCase {
  final CashMovementsRepository repository;

  GetCashMovementsUseCase(this.repository);

  Future<List<CashMovement>> call(CashMovementFilter filter) {
    return repository.getMovements(filter);
  }
}