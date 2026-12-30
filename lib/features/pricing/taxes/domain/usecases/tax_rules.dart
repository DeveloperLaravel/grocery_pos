import '../entities/tax.dart';

abstract final class TaxRules {
  static List<Tax> filter(List<Tax> rows, String search, String mode) {
    final query = search.trim().toLowerCase();
    return rows.where((row) {
      final matches = switch (mode) {
        'active' => row.isActive,
        'inactive' => !row.isActive,
        _ => true,
      };
      return matches &&
          (row.name.toLowerCase().contains(query) ||
              (row.code ?? '').toLowerCase().contains(query));
    }).toList();
  }

  static (int, int) totals(List<Tax> rows) {
    final active = rows.where((e) => e.isActive).length;
    return (active, rows.length - active);
  }

  static String? nameError(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'يرجى إدخال اسم الضريبة';
    }
    if (value.trim().length > 100) {
      return 'الاسم طويل جداً';
    }
    return null;
  }

  static String? rateError(String? value, TaxType type) {
    if (value == null || value.trim().isEmpty) {
      return 'يرجى إدخال قيمة الضريبة';
    }

    final rate = double.tryParse(value.trim());

    if (rate == null || !rate.isFinite || rate < 0) {
      return 'أدخل قيمة رقمية صحيحة';
    }

    if (type == TaxType.percentage && rate > 100) {
      return 'النسبة يجب ألا تتجاوز 100%';
    }

    return null;
  }

  static Tax build({
    Tax? oldTax,
    required String name,
    required String code,
    required String rateText,
    required String description,
    required TaxType type,
    required bool inclusive,
    required bool compound,
    required bool isDefault,
    required bool active,
  }) {
    if (nameError(name) != null || rateError(rateText, type) != null) {
      throw ArgumentError('Invalid tax');
    }
    final now = DateTime.now();
    return Tax(
      id: oldTax?.id ?? 0,
      name: name.trim(),
      code: code.trim().isEmpty ? null : code.trim(),
      taxType: type,
      rate: double.parse(rateText.trim()),
      isInclusive: inclusive,
      isCompound: compound,
      isDefault: isDefault,
      isActive: active,
      description: description.trim().isEmpty ? null : description.trim(),
      createdAt: oldTax?.createdAt ?? now,
      updatedAt: oldTax == null ? null : now,
    );
  }
}
