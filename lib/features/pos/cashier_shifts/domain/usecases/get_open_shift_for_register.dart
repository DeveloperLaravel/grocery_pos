
import 'package:injectable/injectable.dart';

import '../entities/cashier_shift.dart';
import '../repositories/cashier_shift_repository.dart';

@lazySingleton
class GetOpenShiftForRegister {
  final CashierShiftsRepository repository;

  const GetOpenShiftForRegister(this.repository);

  Future<CashierShift?> run(int registerId) {
    return repository.getOpenShiftForRegister(registerId);
  }
}