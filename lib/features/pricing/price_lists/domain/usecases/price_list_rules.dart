import '../entities/price_list.dart';

abstract final class PriceListRules {
  static List<PriceList> filter(
    List<PriceList> rows,
    String search,
    String mode,
  ) {
    final query = search.trim().toLowerCase();
    return rows.where((row) {
      final matches = switch (mode) {
        'active' => row.isActive,
        'inactive' => !row.isActive,
        'default' => row.isDefault,
        _ => true,
      };
      return matches &&
          (row.name.toLowerCase().contains(query) ||
              (row.code ?? '').toLowerCase().contains(query));
    }).toList();
  }

  static String? nameError(String? name) =>
      (name ?? '').trim().isEmpty ? 'اسم القائمة مطلوب' : null;
  static PriceList build({
    PriceList? item,
    required String name,
    required String code,
    required String description,
    required String type,
    required bool isDefault,
    required bool active,
  }) {
    if (nameError(name) != null) {
      throw ArgumentError('Missing name');
    }
    final now = DateTime.now();
    return PriceList(
      id: item?.id ?? 0,
      name: name.trim(),
      code: code.trim().isEmpty ? null : code.trim(),
      description: description.trim().isEmpty ? null : description.trim(),
      listType: type,
      customerId: item?.customerId,
      isDefault: isDefault,
      isActive: active,
      startsAt: item?.startsAt,
      endsAt: item?.endsAt,
      createdAt: item?.createdAt ?? now,
      updatedAt: now,
    );
  }
}
