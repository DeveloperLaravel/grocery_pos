

import 'package:injectable/injectable.dart';

import '../repositories/cashier_shift_repository.dart';

@lazySingleton
class OpenCashierShift {
  final CashierShiftsRepository repository;

  const OpenCashierShift(this.repository);

  Future<int> run({
    required int registerId,
    required int terminalId,
    required int cashierId,
    required String shiftNumber,
    required double openingCash,
    int? openedBy,
    String? openingNote,
  }) {
    return repository.openShift(
      registerId: registerId,
      terminalId: terminalId,
      cashierId: cashierId,
      shiftNumber: shiftNumber,
      openingCash: openingCash,
      openedBy: openedBy,
      openingNote: openingNote,
    );
  }
}