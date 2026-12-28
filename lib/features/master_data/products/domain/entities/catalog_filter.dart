import 'package:freezed_annotation/freezed_annotation.dart';
import 'catalog.dart';
import 'product/product.dart';

part 'catalog_filter.freezed.dart';

bool low(Product p) => p.quantity > 0 && p.quantity <= p.minStock;

@freezed
abstract class CatalogFilter with _$CatalogFilter {
  const CatalogFilter._();
  const factory CatalogFilter({
    @Default('') String query,
    int? category,
    int? brand,
    @Default(0) int activity,
    @Default(0) int stock,
    @Default(0) int sort,
    @Default(false) bool missing,
    @Default(true) bool grid,
  }) = _CatalogFilter;

  List<Product> apply(List<Product> all, CatalogIndex index, {required bool pos}) {
    final q = query.trim().toLowerCase();
    final items =
        all.where((p) {
          if (pos && !p.isActive ||
              category != null && category != p.categoryId ||
              brand != null && brand != p.brandId ||
              activity == 1 && !p.isActive ||
              activity == 2 && p.isActive ||
              stock == 1 && !low(p) ||
              stock == 2 && p.quantity > 0 ||
              missing && index.photos.containsKey(p.id)) {
            return false;
          }
          return q.isEmpty ||
              [
                p.name,
                p.id.toString(),
                index.categories[p.categoryId] ?? '',
                index.brands[p.brandId] ?? '',
                ...?index.codes[p.id],
              ].any((v) => v.toLowerCase().contains(q));
        }).toList()..sort(
          (a, b) => switch (sort) {
            1 => a.salePrice.compareTo(b.salePrice),
            2 => a.quantity.compareTo(b.quantity),
            3 => b.id.compareTo(a.id),
            _ => a.name.compareTo(b.name),
          },
        );
    return List.unmodifiable(items);
  }
}
