
import 'package:injectable/injectable.dart';

import '../entities/cashier_shift.dart';
import '../entities/cashier_shift_filter.dart';
import '../repositories/cashier_shift_repository.dart';

@lazySingleton
class GetCashierShifts {
  final CashierShiftsRepository repository;

  const GetCashierShifts(this.repository);

  Future<List<CashierShift>> run({
    CashierShiftFilter filter = const CashierShiftFilter(),
  }) {
    return repository.getShifts(filter);
  }
}