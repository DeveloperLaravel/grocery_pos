import '../entities/price_list_item.dart';

abstract final class PriceListItemRules {
  static (int, int) totals(List<PriceListItem> rows) {
    final active = rows.where((e) => e.isActive).length;
    return (active, rows.length - active);
  }

  static List<PriceListItem> filter(List<PriceListItem> rows, String search) {
    final query = search.trim();
    return rows
        .where(
          (row) =>
              row.productId.toString().contains(query) ||
              row.id.toString().contains(query),
        )
        .toList();
  }

  static String? productError(String? value) {
    final id = int.tryParse(value ?? '');
    if (id == null || id <= 0) {
      return 'أدخل رقم منتج صحيح';
    }
    return null;
  }

  static String? unitError(String? value) {
    if (value == null || value.trim().isEmpty) {
      return null;
    }
    final id = int.tryParse(value);
    if (id == null || id <= 0) {
      return 'رقم الوحدة غير صحيح';
    }
    return null;
  }

  static String? priceError(String? value) {
    final number = double.tryParse(value ?? '');
    if (number == null || !number.isFinite || number < 0) {
      return 'أدخل سعراً صحيحاً';
    }
    return null;
  }

  static String? minimumError(String? value) {
    final number = double.tryParse(value ?? '');
    if (number == null || !number.isFinite || number <= 0) {
      return 'كمية غير صحيحة';
    }
    return null;
  }

  static String? maximumError(String? value, String minimum) {
    if (value == null || value.trim().isEmpty) {
      return null;
    }

    final max = double.tryParse(value);
    final min = double.tryParse(minimum);

    if (max == null ||
        min == null ||
        !max.isFinite ||
        !min.isFinite ||
        max < min) {
      return 'الحد الأعلى يجب ألا يقل عن الحد الأدنى';
    }
    return null;
  }

  static PriceListItem build({
    PriceListItem? item,
    required int priceListId,
    required String productId,
    required String unitId,
    required String price,
    required String minimum,
    required String maximum,
    required bool active,
  }) {
    if (priceListId <= 0 ||
        productError(productId) != null ||
        unitError(unitId) != null ||
        priceError(price) != null ||
        minimumError(minimum) != null ||
        maximumError(maximum, minimum) != null) {
      throw ArgumentError('Invalid price tier');
    }
    final now = DateTime.now();
    return PriceListItem(
      id: item?.id ?? 0,
      priceListId: priceListId,
      productId: int.parse(productId),
      productUnitId: int.tryParse(unitId),
      price: double.parse(price),
      minimumQuantity: double.parse(minimum),
      maximumQuantity: double.tryParse(maximum),
      startsAt: item?.startsAt,
      endsAt: item?.endsAt,
      isActive: active,
      createdAt: item?.createdAt ?? now,
      updatedAt: now,
    );
  }

  static String? errorFor(PriceListItem item) {
    if (item.priceListId <= 0) {
      return 'رقم قائمة الأسعار غير صحيح';
    }
    return productError(item.productId.toString()) ??
        unitError(item.productUnitId?.toString()) ??
        priceError(item.price.toString()) ??
        minimumError(item.minimumQuantity.toString()) ??
        maximumError(
          item.maximumQuantity?.toString(),
          item.minimumQuantity.toString(),
        );
  }
}
