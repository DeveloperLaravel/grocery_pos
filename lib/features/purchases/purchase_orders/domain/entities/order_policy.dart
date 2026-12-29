import 'purchase_item.dart';
import 'purchase_order.dart';
import '../../../../../core/utils/sale_posting.dart';

typedef OrderFields = ({
  int supplierId,
  String number,
  String supplierInvoice,
  DateTime date,
  DateTime? delivery,
  double discount,
  double tax,
  double shipping,
  double extra,
  String notes,
  String internal,
});

abstract final class OrderPolicy {
  static double subtotal(List<PurchaseItem> items) =>
      items.fold<int>(0, (sum, row) => sum + millimes(row.total)) / 1000;
  static double total(List<PurchaseItem> items, OrderFields f) =>
      subtotal(items) - f.discount + f.tax + f.shipping + f.extra;
  static String? optional(String v) => v.trim().isEmpty ? null : v.trim();
  static String nextNumber() => 'PO-${DateTime.now().microsecondsSinceEpoch}';
  static PurchaseItem line({
    required PurchaseItem? old,
    required int productId,
    required int? unitId,
    required String name,
    required String unit,
    required double quantity,
    required double price,
    required double factor,
    required String notes,
  }) {
    final item = PurchaseItem(
      id: old?.id ?? 0,
      purchaseOrderId: old?.purchaseOrderId ?? 0,
      productId: productId,
      productUnitId: unitId,
      productName: name,
      unitName: unit,
      quantity: quantity,
      conversionFactor: factor,
      baseQuantity: 0,
      baseUnitCost: 0,
      unitPrice: price,
      total: 0,
      notes: optional(notes),
    );
    return item.copyWith(
      total: item.calculatedTotal,
      baseQuantity: item.calculatedBaseQuantity,
      baseUnitCost: item.calculatedBaseUnitCost,
    );
  }

  static String? checkLine(PurchaseItem i, bool decimals) {
    if (i.productId <= 0 ||
        i.quantity <= 0 ||
        !i.quantity.isFinite ||
        !i.conversionFactor.isFinite ||
        i.conversionFactor <= 0 ||
        !i.baseQuantity.isFinite) {
      return 'راجع المنتج والكمية والوحدة';
    }
    if (!decimals && i.quantity != i.quantity.truncate()) {
      return 'لا يقبل هذا المنتج كسوراً';
    }
    try {
      millimes(i.total);
      millimes(i.unitPrice);
    } on ArgumentError {
      return 'راجع السعر والإجمالي حتى ثلاث منازل عشرية';
    }
    return null;
  }

  static PurchaseOrder compose(
    PurchaseOrder? old,
    OrderFields f,
    List<PurchaseItem> items,
    bool approve,
  ) {
    if (old != null && !old.canEdit) throw StateError('الأمر لم يعد مسودة');
    if (f.number.trim().isEmpty || f.supplierId < 1) {
      throw StateError('اختر المورد وراجع رقم الأمر');
    }
    if (items.isEmpty) throw StateError('أضف صنفاً واحداً على الأقل');
    if (f.delivery != null &&
        DateTime(f.date.year, f.date.month, f.date.day).isAfter(f.delivery!)) {
      throw StateError('موعد التسليم يسبق تاريخ الشراء');
    }
    final sub = subtotal(items);
    final units =
        millimes(sub) -
        millimes(f.discount) +
        millimes(f.tax) +
        millimes(f.shipping) +
        millimes(f.extra);
    if (f.discount > sub || units < 0 || sub == 0 && units > 0) {
      throw StateError('راجع الخصم وتكاليف الأمر');
    }
    final now = DateTime.now();
    return PurchaseOrder(
      id: old?.id ?? 0,
      supplierId: f.supplierId,
      invoiceNumber: f.number.trim(),
      supplierInvoiceNumber: optional(f.supplierInvoice),
      purchaseDate: f.date,
      expectedDeliveryDate: f.delivery,
      subtotal: sub,
      discount: f.discount,
      tax: f.tax,
      shippingCost: f.shipping,
      additionalCost: f.extra,
      total: units / 1000,
      paidAmount: 0,
      remainingAmount: units / 1000,
      status: approve
          ? PurchaseOrderStatus.confirmed
          : PurchaseOrderStatus.draft,
      notes: optional(f.notes),
      internalNotes: optional(f.internal),
      createdAt: old?.createdAt ?? now,
      updatedAt: now,
      items: List.unmodifiable(items),
    );
  }

  static ({
    int drafts,
    int confirmed,
    int received,
    double value,
    double remaining,
  })
  summary(List<PurchaseOrder> rows) {
    final live = rows.where((r) => !r.isCancelled && !r.isDraft);
    return (
      drafts: rows.where((r) => r.isDraft).length,
      confirmed: rows
          .where((r) => r.status == PurchaseOrderStatus.confirmed)
          .length,
      received: rows
          .where((r) => r.status == PurchaseOrderStatus.received)
          .length,
      value: live.fold<double>(0, (a, b) => a + b.total),
      remaining: live.fold<double>(0, (a, b) => a + b.remainingAmount),
    );
  }

  static List<PurchaseOrder> filter(
    List<PurchaseOrder> orders,
    String search,
    String status,
    String payment,
  ) {
    return orders.where((order) {
      final query = search.trim().toLowerCase();

      final matchesSearch =
          query.isEmpty ||
          order.invoiceNumber.toLowerCase().contains(query) ||
          (order.supplierInvoiceNumber ?? '').toLowerCase().contains(query) ||
          order.supplierId.toString().contains(query);

      final matchesStatus = status == 'all' || order.status.name == status;

      final matchesPayment =
          payment == 'all' || order.paymentStatus.name == payment;

      return matchesSearch && matchesStatus && matchesPayment;
    }).toList();
  }
}
