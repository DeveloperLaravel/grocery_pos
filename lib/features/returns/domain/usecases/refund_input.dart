import '../../../../core/utils/checkout_totals.dart';
import '../entities/return_entity.dart';

class RefundInput {
  final ReturnEntity item;
  String amount, key, method = 'cash', shift = '';
  RefundInput(this.item)
    : amount = item.remainingRefundAmount.toStringAsFixed(3),
      key = 'REF-${item.id}-${DateTime.now().microsecondsSinceEpoch}';
  bool get needsShift => method == 'cash';
  static int? positiveId(String raw) {
    final value = int.tryParse(raw.trim());
    return value != null && value > 0 ? value : null;
  }

  int? get shiftId => needsShift ? positiveId(shift) : null;
  int? get _amount => readMoney(amount.replaceAll(',', '.'));
  String? get amountError {
    final n = _amount;
    if (!item.canRefund ||
        n == null ||
        n <= 0 ||
        n > (item.remainingRefundAmount * 1000).round()) {
      return 'راجع المبلغ حتى ثلاث منازل';
    }
    return null;
  }

  String? get keyError => key.trim().isEmpty ? 'أدخل مرجع العملية' : null;
  String? get shiftError =>
      needsShift && shiftId == null ? 'حدد الوردية' : null;
  double get value {
    if (amountError != null || keyError != null || shiftError != null) {
      throw StateError('راجع بيانات الاسترداد');
    }
    return _amount! / 1000;
  }
}
