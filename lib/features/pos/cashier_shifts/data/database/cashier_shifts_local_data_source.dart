
import '../../domain/entities/cashier_shift.dart';
import '../../domain/entities/cashier_shift_filter.dart';

abstract class CashierShiftsLocalDataSource {
  Future<List<CashierShift>> getShifts(
    CashierShiftFilter filter,
  );

  Stream<List<CashierShift>> watchShifts(
    CashierShiftFilter filter,
  );

  Future<CashierShift?> getShiftById(int id);

  Future<CashierShift?> getOpenShiftForRegister(
    int registerId,
  );

  Future<int> openShift({
    required int registerId,
    required int terminalId,
    required int cashierId,
    required String shiftNumber,
    required double openingCash,
    int? openedBy,
    String? openingNote,
  });

  Future<CashierShift> closeShift({
    required int shiftId,
    required double countedCash,
    int? closedBy,
    String? closingNote,
  });

  Future<int> cancelShift({
    required int shiftId,
    required String reason,
  });
}