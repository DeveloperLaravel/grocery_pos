
import '../../../../../core/database/app_database.dart';
import '../../domain/entities/cashier_shift.dart';

class CashierShiftMapper {
  const CashierShiftMapper._();

  static CashierShift toEntity(CashierShiftDb model) {
    return CashierShift(
      id: model.id,
      registerId: model.registerId,
      terminalId: model.terminalId,
      cashierId: model.cashierId,
      shiftNumber: model.shiftNumber,
      status: model.status,

      openedAt: model.openedAt,
      openingCash: model.openingCash,
      openedBy: model.openedBy,

      closedAt: model.closedAt,
      expectedCash: model.expectedCash,
      countedCash: model.countedCash,
      cashDifference: model.cashDifference,
      closedBy: model.closedBy,

      openingNote: model.openingNote,
      closingNote: model.closingNote,
      cancellationReason: model.cancellationReason,

      createdAt: model.createdAt,
      updatedAt: model.updatedAt,
    );
  }

  static List<CashierShift> toEntityList(
    List<CashierShiftDb> models,
  ) {
    return models.map(toEntity).toList();
  }
}