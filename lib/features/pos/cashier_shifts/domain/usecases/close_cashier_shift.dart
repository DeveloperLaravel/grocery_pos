import 'package:injectable/injectable.dart';

import '../entities/cashier_shift.dart';
import '../repositories/cashier_shift_repository.dart';

@lazySingleton
class CloseCashierShift {
  final CashierShiftsRepository repository;

  const CloseCashierShift(this.repository);

  Future<CashierShift> run({
    required int shiftId,
    required double? countedCash,
    int? closedBy,
    String? closingNote,
  }) {
    return repository.closeShift(
      shiftId: shiftId,
      countedCash: countedCash,
      closedBy: closedBy,
      closingNote: closingNote,
    );
  }
}
