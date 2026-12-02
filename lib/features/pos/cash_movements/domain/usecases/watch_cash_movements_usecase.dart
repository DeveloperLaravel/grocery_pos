
import 'package:injectable/injectable.dart';

import '../entities/cash_movement.dart';
import '../entities/cash_movement_filter.dart';
import '../repositories/cash_movements_repository.dart';

@lazySingleton
class WatchCashMovementsUseCase {
  final CashMovementsRepository repository;

  WatchCashMovementsUseCase(this.repository);

  Stream<List<CashMovement>> call(
    CashMovementFilter filter,
  ) {
    return repository.watchMovements(filter);
  }
}