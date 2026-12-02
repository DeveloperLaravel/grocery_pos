
import 'package:injectable/injectable.dart';

import '../../domain/entities/cashier_shift.dart';
import '../../domain/entities/cashier_shift_filter.dart';
import '../../domain/repositories/cashier_shift_repository.dart';
import '../database/cashier_shifts_local_data_source.dart';

@LazySingleton(as: CashierShiftsRepository)
class CashierShiftsRepositoryImpl
    implements CashierShiftsRepository {
  final CashierShiftsLocalDataSource localDataSource;

  CashierShiftsRepositoryImpl(this.localDataSource);

  @override
  Future<List<CashierShift>> getShifts(
    CashierShiftFilter filter,
  ) {
    return localDataSource.getShifts(filter);
  }

  @override
  Stream<List<CashierShift>> watchShifts(
    CashierShiftFilter filter,
  ) {
    return localDataSource.watchShifts(filter);
  }

  @override
  Future<CashierShift?> getShiftById(int id) {
    return localDataSource.getShiftById(id);
  }

  @override
  Future<CashierShift?> getOpenShiftForRegister(
    int registerId,
  ) {
    return localDataSource.getOpenShiftForRegister(registerId);
  }

  @override
  Future<int> openShift({
    required int registerId,
    required int terminalId,
    required int cashierId,
    required String shiftNumber,
    required double openingCash,
    int? openedBy,
    String? openingNote,
  }) {
    return localDataSource.openShift(
      registerId: registerId,
      terminalId: terminalId,
      cashierId: cashierId,
      shiftNumber: shiftNumber,
      openingCash: openingCash,
      openedBy: openedBy,
      openingNote: openingNote,
    );
  }

  @override
  Future<CashierShift> closeShift({
    required int shiftId,
    required double countedCash,
    int? closedBy,
    String? closingNote,
  }) {
    return localDataSource.closeShift(
      shiftId: shiftId,
      countedCash: countedCash,
      closedBy: closedBy,
      closingNote: closingNote,
    );
  }

  @override
  Future<int> cancelShift({
    required int shiftId,
    required String reason,
  }) {
    return localDataSource.cancelShift(
      shiftId: shiftId,
      reason: reason,
    );
  }
}