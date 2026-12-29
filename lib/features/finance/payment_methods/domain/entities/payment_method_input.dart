import 'payment_method.dart';

abstract final class PaymentInput {
  static String? optional(String s) => s.trim().isEmpty ? null : s.trim();
  static String? validateField(
    String? text,
    bool mandatory,
    bool sort, {
    bool name = false,
    bool code = false,
  }) {
    final s = text?.trim() ?? '';
    if (mandatory && s.isEmpty) return 'هذا الحقل مطلوب';
    if (name && s.length > 100) return 'الاسم يجب ألا يتجاوز 100 حرف';
    if (code && s.length > 30) return 'الكود يجب ألا يتجاوز 30 حرفاً';
    if (sort && s.isNotEmpty && int.tryParse(s) == null) {
      return 'أدخل رقماً صحيحاً';
    }
    return null;
  }

  static ({bool active, bool preferred}) flags({
    required bool active,
    required bool preferred,
    bool? setActive,
    bool? setPreferred,
  }) {
    final enabled = setPreferred == true ? true : (setActive ?? active);
    return (active: enabled, preferred: enabled && (setPreferred ?? preferred));
  }

  static PaymentMethod build({
    PaymentMethod? old,
    required String name,
    required String code,
    required String description,
    required PaymentMethodType type,
    required String accountName,
    required String accountNumber,
    required String bankName,
    required bool active,
    required bool preferred,
    required String order,
  }) {
    final now = DateTime.now();
    return PaymentMethod(
      id: old?.id ?? 0,
      name: name.trim(),
      code: code.trim(),
      description: optional(description),
      type: type,
      accountName: optional(accountName),
      accountNumber: optional(accountNumber),
      bankName: optional(bankName),
      isActive: active,
      isDefault: active && preferred,
      sortOrder: int.tryParse(order.trim()) ?? 0,
      createdAt: old?.createdAt ?? now,
      updatedAt: now,
    );
  }
}
