import 'expense_category.dart';

abstract final class CategoryInput {
  static String? validate(String? value, String label, bool required) {
    if (required && (value == null || value.trim().isEmpty)) {
      return 'هذا الحقل مطلوب';
    }

    if (label == 'اسم التصنيف' && value != null && value.trim().length > 100) {
      return 'الاسم يجب ألا يتجاوز 100 حرف';
    }

    if (label == 'كود التصنيف' && value != null && value.trim().length > 30) {
      return 'الكود يجب ألا يتجاوز 30 حرفاً';
    }

    if (label == 'ترتيب العرض' &&
        value != null &&
        value.trim().isNotEmpty &&
        int.tryParse(value.trim()) == null) {
      return 'أدخل رقماً صحيحاً';
    }

    return null;
  }

  static ExpenseCategory build({
    ExpenseCategory? loadedCategory,
    required String name,
    required String code,
    required String description,
    required String sortOrder,
    int? parentId,
    String? selectedIcon,
    String? selectedColor,
    required bool isActive,
  }) {
    final now = DateTime.now();

    return ExpenseCategory(
      id: loadedCategory?.id ?? 0,
      name: name.trim(),
      code: code.trim(),
      parentId: parentId,
      description: description.trim().isEmpty ? null : description.trim(),
      icon: selectedIcon,
      color: selectedColor,
      isActive: isActive,
      sortOrder: int.parse(sortOrder.trim().isEmpty ? '0' : sortOrder.trim()),
      createdAt: loadedCategory?.createdAt ?? now,
      updatedAt: now,
    );
  }
}
