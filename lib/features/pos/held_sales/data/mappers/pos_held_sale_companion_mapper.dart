
import 'package:drift/drift.dart';

import '../../../../../core/database/app_database.dart';
import '../../domain/entities/pos_held_sale.dart';
import '../../domain/entities/pos_held_sale_item.dart';

class PosHeldSaleCompanionMapper {
  static PosHeldSalesCompanion toCompanion(PosHeldSale sale) {
    return PosHeldSalesCompanion(
      terminalId: Value(sale.terminalId),
      registerId: Value(sale.registerId),
      shiftId: Value(sale.shiftId),
      customerId: Value(sale.customerId),
      cashierId: Value(sale.cashierId),
      heldNumber: Value(sale.heldNumber),
      title: Value(sale.title),
      subtotal: Value(sale.subtotal),
      discountAmount: Value(sale.discountAmount),
      taxAmount: Value(sale.taxAmount),
      total: Value(sale.total),
      customerName: Value(sale.customerName),
      customerPhone: Value(sale.customerPhone),
      status: Value(sale.status),
      heldAt: Value(sale.heldAt),
      resumedAt: Value(sale.resumedAt),
      cancelledAt: Value(sale.cancelledAt),
      notes: Value(sale.notes),
      cancellationReason: Value(sale.cancellationReason),
      createdBy: Value(sale.createdBy),
      updatedBy: Value(sale.updatedBy),
      createdAt: Value(sale.createdAt),
      updatedAt: Value(sale.updatedAt),
    );
  }

  static PosHeldSaleItemsCompanion itemToCompanion(
    PosHeldSaleItem item,
  ) {
    return PosHeldSaleItemsCompanion(
      heldSaleId: Value(item.heldSaleId),
      productId: Value(item.productId),
      productUnitId: Value(item.productUnitId),
      productName: Value(item.productName),
      productCode: Value(item.productCode),
      barcode: Value(item.barcode),
      unitName: Value(item.unitName),
      quantity: Value(item.quantity),
      conversionFactor: Value(item.conversionFactor),
      baseQuantity: Value(item.baseQuantity),
      unitPrice: Value(item.unitPrice),
      baseUnitPrice: Value(item.baseUnitPrice),
      discountPercent: Value(item.discountPercent),
      discountAmount: Value(item.discountAmount),
      taxPercent: Value(item.taxPercent),
      taxAmount: Value(item.taxAmount),
      subtotal: Value(item.subtotal),
      total: Value(item.total),
      sortOrder: Value(item.sortOrder),
      notes: Value(item.notes),
      createdAt: Value(item.createdAt),
      updatedAt: Value(item.updatedAt),
    );
  }
}
