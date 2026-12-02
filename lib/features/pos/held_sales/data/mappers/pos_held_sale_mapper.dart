import '../../../../../core/database/app_database.dart';
import '../../domain/entities/pos_held_sale.dart';
import '../models/pos_held_sale_model.dart';

class PosHeldSaleMapper {
  static PosHeldSaleModel fromDb(PosHeldSaleDb db) {
    return PosHeldSaleModel(
      id: db.id,
      terminalId: db.terminalId,
      registerId: db.registerId,
      shiftId: db.shiftId,
      customerId: db.customerId,
      cashierId: db.cashierId,
      heldNumber: db.heldNumber,
      title: db.title,
      subtotal: db.subtotal,
      discountAmount: db.discountAmount,
      taxAmount: db.taxAmount,
      total: db.total,
      customerName: db.customerName,
      customerPhone: db.customerPhone,
      status: db.status,
      heldAt: db.heldAt,
      resumedAt: db.resumedAt,
      cancelledAt: db.cancelledAt,
      notes: db.notes,
      cancellationReason: db.cancellationReason,
      createdBy: db.createdBy,
      updatedBy: db.updatedBy,
      createdAt: db.createdAt,
      updatedAt: db.updatedAt,
    );
  }

  static PosHeldSale toEntity(PosHeldSaleDb db) {
    return fromDb(db).toEntity();
  }
}
