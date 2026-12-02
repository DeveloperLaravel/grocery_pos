

import 'package:injectable/injectable.dart';

import '../repositories/cashier_shift_repository.dart';

@lazySingleton
class CancelCashierShift {
  final CashierShiftsRepository repository;

  const CancelCashierShift(this.repository);

  Future<int> run({
    required int shiftId,
    required String reason,  
  }) {
    return repository.cancelShift(
      shiftId: shiftId,
      reason: reason,
    );
  }
}