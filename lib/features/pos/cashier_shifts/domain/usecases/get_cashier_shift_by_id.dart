
import 'package:injectable/injectable.dart';

import '../entities/cashier_shift.dart';
import '../repositories/cashier_shift_repository.dart';

@lazySingleton
class GetCashierShiftById {
  final CashierShiftsRepository repository;

  const GetCashierShiftById(this.repository);

  Future<CashierShift?> run(int id) {
    return repository.getShiftById(id);
  }
}