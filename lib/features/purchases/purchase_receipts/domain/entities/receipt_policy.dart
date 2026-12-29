import '../../../../../core/utils/sale_posting.dart';
import '../../../purchase_orders/domain/entities/purchase_item.dart';
import 'purchase_receipt.dart';

typedef ReceiptEntry = ({
  int purchaseItemId,
  double quantity,
  double rejectedQuantity,
});

abstract final class ReceiptPolicy {
  static double remaining(PurchaseItem row, List<PurchaseReceipt> receipts) {
    final used = receipts
        .where((r) => !r.isCancelled)
        .expand((r) => r.items)
        .where((v) => v.purchaseItemId == row.id)
        .fold<double>(0, (sum, i) => sum + i.acceptedQuantity);
    return (row.quantity - used).clamp(0.0, double.infinity).toDouble();
  }

  static List<ReceiptEntry> validate(
    List<PurchaseItem> lines,
    List<PurchaseReceipt> receipts,
    Map<int, ({double quantity, double rejected})> input,
  ) {
    final entries = <ReceiptEntry>[];
    for (final row in lines) {
      final v = input[row.id];
      if (v == null ||
          !v.quantity.isFinite ||
          !v.rejected.isFinite ||
          v.quantity < 0 ||
          v.rejected < 0 ||
          v.rejected > v.quantity) {
        throw StateError('راجع المستلم والمرفوض للصنف ${row.productName}');
      }
      if (v.quantity == 0) continue;
      if (v.quantity - remaining(row, receipts) > 0.000001) {
        throw StateError('تجاوزت الكمية المتبقية للصنف ${row.productName}');
      }
      entries.add((
        purchaseItemId: row.id,
        quantity: v.quantity,
        rejectedQuantity: v.rejected,
      ));
    }
    if (entries.isEmpty) {
      throw StateError('أدخل كمية مستلمة لصنف واحد على الأقل');
    }
    return List.unmodifiable(entries);
  }

  static Map<int, int> allocate(int total, Map<int, int> amounts) {
    final basis = amounts.values.fold<int>(0, (a, b) => a + b);
    if (basis == 0 && total > 0) {
      throw StateError('لا توجد قيمة بنود لتوزيع تكلفة الشراء');
    }
    final costs = <int, int>{};
    var cumulative = 0;
    var allocated = 0;
    for (final id in amounts.keys.toList()..sort()) {
      cumulative += amounts[id]!;
      final target = basis == 0
          ? 0
          : proportionalUnits(total, cumulative, basis);
      costs[id] = target - allocated;
      allocated = target;
    }
    return costs;
  }
}
