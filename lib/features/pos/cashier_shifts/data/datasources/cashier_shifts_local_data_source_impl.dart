import 'package:grocery_pos/features/pos/terminals/data/repositories/pos_installation.dart';
import 'package:injectable/injectable.dart';

import '../../../../../core/database/daos/pos/cashier_shifts_dao.dart';
import '../../domain/entities/cashier_shift.dart';
import '../../domain/entities/cashier_shift_filter.dart';
import '../mappers/cashier_shift_mapper.dart';
import 'cashier_shifts_local_data_source.dart';

@LazySingleton(as: CashierShiftsLocalDataSource)
class CashierShiftsLocalDataSourceImpl implements CashierShiftsLocalDataSource {
  final CashierShiftsDao dao;

  final PosInstallation installation;
  CashierShiftsLocalDataSourceImpl(this.dao, this.installation);

  @override
  Future<List<CashierShift>> getShifts(CashierShiftFilter filter) async {
    final result = await dao.getShifts(
      registerId: filter.registerId,
      terminalId: filter.terminalId,
      cashierId: filter.cashierId,
      status: filter.status,
      from: filter.from,
      to: filter.to,
    );

    return CashierShiftMapper.toEntityList(result);
  }

  @override
  Stream<List<CashierShift>> watchShifts(CashierShiftFilter filter) {
    return dao
        .watchShifts(
          registerId: filter.registerId,
          terminalId: filter.terminalId,
          cashierId: filter.cashierId,
          status: filter.status,
          from: filter.from,
          to: filter.to,
        )
        .map(CashierShiftMapper.toEntityList);
  }

  @override
  Future<CashierShift?> getShiftById(int id) async {
    final result = await dao.getShiftById(id);

    if (result == null) return null;

    return CashierShiftMapper.toEntity(result);
  }

  @override
  Future<CashierShift?> getOpenShiftForRegister(int registerId) async {
    final result = await dao.getOpenShiftForRegister(registerId);

    if (result == null) return null;

    return CashierShiftMapper.toEntity(result);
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
    final id = installation.currentId;
    if (id == null) throw StateError('سجّل هذا الجهاز في نقاط البيع أولًا');
    return dao.openShift(
      installationId: id,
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
    required double? countedCash,
    int? closedBy,
    String? closingNote,
  }) async {
    final result = await dao.closeShift(
      shiftId: shiftId,
      countedCash: countedCash,
      closedBy: closedBy,
      closingNote: closingNote,
    );

    return CashierShiftMapper.toEntity(result);
  }

  @override
  Future<int> cancelShift({required int shiftId, required String reason}) {
    return dao.cancelShift(shiftId: shiftId, reason: reason);
  }
}
