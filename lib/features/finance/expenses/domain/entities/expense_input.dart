import 'expense.dart';

class ExpenseInput {
  final Expense? original;
  final String amount;
  const ExpenseInput(this.original, this.amount);
  double? get value {
    var raw = amount.trim().replaceAll('٫', '.');
    for (var i = 0; i < 10; i++) {
      raw = raw.replaceAll('٠١٢٣٤٥٦٧٨٩'[i], '$i');
    }
    if (!RegExp(r'^\d+(\.\d{1,3})?$').hasMatch(raw)) return null;
    final parsed = double.tryParse(raw);
    return parsed != null && parsed.isFinite ? parsed : null;
  }

  double get total =>
      (value ?? 0) +
      (original?.taxAmount ?? 0) -
      (original?.discountAmount ?? 0);

  String? get error =>
      value == null || value! <= 0 || !total.isFinite || total <= 0
      ? 'أدخل مبلغًا موجبًا حتى 3 منازل عشرية'
      : null;
  Expense build({
    required String title,
    required int category,
    required int method,
    required bool paid,
    int? userId,
  }) {
    if (error != null ||
        title.trim().isEmpty ||
        category <= 0 ||
        method <= 0 ||
        original?.status == 'cancelled') {
      throw ArgumentError('بيانات المصروف غير صالحة');
    }
    final status = original?.status == 'paid' || paid ? 'paid' : 'draft';
    final now = DateTime.now();
    final old = original;
    return old == null
        ? Expense(
            expenseNumber: 'EXP-${now.microsecondsSinceEpoch}',
            expenseCategoryId: category,
            paymentMethodId: method,
            title: title.trim(),
            amount: value!,
            totalAmount: total,
            expenseDate: now,
            createdBy: userId,
            status: status,
            paidAt: status == 'paid' ? now : null,
          )
        : old.copyWith(
            title: title.trim(),
            amount: value!,
            totalAmount: total,
            expenseCategoryId: category,
            paymentMethodId: method,
            status: status,
            paidAt: old.status == 'draft' && status == 'paid'
                ? now
                : old.paidAt,
            updatedBy: userId,
            updatedAt: now,
          );
  }
}
