
import 'package:injectable/injectable.dart';

import '../repositories/cash_movements_repository.dart';

@lazySingleton
class GetNetCashForShiftUseCase {
  final CashMovementsRepository repository;

  GetNetCashForShiftUseCase(this.repository);

  Future<double> call(int shiftId) {
    return repository.getNetCashForShift(shiftId);
  }
}