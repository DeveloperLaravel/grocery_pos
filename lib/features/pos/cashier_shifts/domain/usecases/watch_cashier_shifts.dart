
import 'package:injectable/injectable.dart';

import '../entities/cashier_shift.dart';
import '../entities/cashier_shift_filter.dart';
import '../repositories/cashier_shift_repository.dart';

@lazySingleton
class WatchCashierShifts {
  final CashierShiftsRepository repository;

  const WatchCashierShifts(this.repository);

  Stream<List<CashierShift>> run({
    CashierShiftFilter filter = const CashierShiftFilter(),
  }) {
    return repository.watchShifts(filter);
  }
}