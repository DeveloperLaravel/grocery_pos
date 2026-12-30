import 'package:grocery_pos/features/master_data/products/presentation/widgets/unit_text.dart';
import 'pack_editor.dart';
import 'package:grocery_pos/app/theme/app_colors.dart';
import '../../domain/entities/catalog_filter.dart';
import 'package:flutter/material.dart';
import 'package:grocery_pos/features/master_data/products/domain/entities/product/product.dart';
import 'package:grocery_pos/features/master_data/products/domain/entities/catalog.dart';
import 'package:grocery_pos/features/master_data/products/presentation/widgets/product_photo.dart';

String money(double value) => '${value.toStringAsFixed(3)} د.ل';

class CatalogResults extends StatelessWidget {
  final List<Product> items;
  final CatalogIndex index;
  final bool grid;
  final ValueChanged<Product> open;
  final ValueChanged<Product>? more;
  const CatalogResults({
    super.key,
    required this.items,
    required this.index,
    required this.grid,
    required this.open,
    this.more,
  });
  Widget status(BuildContext context, Product p) {
    final theme = Theme.of(context);
    final empty = p.quantity <= 0;
    final warning = theme.brightness == Brightness.dark
        ? AppColors.accentLight
        : AppColors.accentDark;
    final label = empty
        ? trUnit(context, 'نافد', 'Out of stock')
        : low(p)
        ? trUnit(context, 'منخفض', 'Low')
        : trUnit(context, 'متوفر', 'In stock');
    return AnimatedSwitcher(
      duration: motion(context),
      child: Text(
        p.isActive
            ? label
            : trUnit(context, 'معطّل • $label', 'Disabled • $label'),
        key: ValueKey((label, p.isActive)),
        style: TextStyle(
          fontWeight: FontWeight.bold,
          color: empty
              ? theme.colorScheme.error
              : low(p)
              ? warning
              : theme.colorScheme.primary,
        ),
      ),
    );
  }

  Widget actions(BuildContext context, Product p) => IconButton(
    tooltip: trUnit(context, 'إجراءات', 'Actions'),
    icon: const Icon(Icons.more_vert),
    onPressed: () => more!(p),
  );
  String category(BuildContext context, Product p) =>
      index.categories[p.categoryId] ??
      trUnit(context, 'بلا تصنيف', 'Uncategorized');
  String brand(BuildContext context, Product p) =>
      index.brands[p.brandId] ?? trUnit(context, 'بلا ماركة', 'No brand');
  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) {
      return SliverToBoxAdapter(
        child: Padding(
          padding: EdgeInsets.all(50),
          child: Center(
            child: Text(
              trUnit(context, 'لا توجد منتجات مطابقة', 'No matching products'),
            ),
          ),
        ),
      );
    }
    if (!grid) {
      return SliverToBoxAdapter(
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: DataTable(
            columnSpacing: 22,
            showCheckboxColumn: false,
            columns: [
              for (final label in [
                trUnit(context, 'الصورة', 'Image'),
                trUnit(context, 'المنتج', 'Product'),
                trUnit(context, 'الباركود', 'Barcode'),
                trUnit(context, 'التصنيف', 'Category'),
                trUnit(context, 'الماركة', 'Brand'),
                if (more != null) trUnit(context, 'الشراء', 'Cost'),
                trUnit(context, 'البيع', 'Sale'),
                trUnit(context, 'المتاح', 'Available'),
                trUnit(context, 'الحالة', 'Status'),
                if (more != null) trUnit(context, 'إجراءات', 'Actions'),
              ])
                DataColumn(label: Text(label)),
            ],
            rows: [
              for (final p in items)
                DataRow(
                  onSelectChanged: (_) => open(p),
                  cells: [
                    DataCell(
                      SizedBox.square(
                        dimension: 44,
                        child: ProductPhoto(index.photos[p.id]),
                      ),
                    ),
                    for (final text in [
                      p.name,
                      index.codes[p.id]?.join('، ') ?? '—',
                      category(context, p),
                      brand(context, p),
                      if (more != null) unitMoney(context, p.costPrice),
                      unitMoney(context, p.salePrice),
                      p.quantity.toString(),
                    ])
                      DataCell(Text(text)),
                    DataCell(status(context, p)),
                    if (more != null) DataCell(actions(context, p)),
                  ],
                ),
            ],
          ),
        ),
      );
    }
    return SliverGrid.builder(
      gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: 320,
        mainAxisExtent:
            330 +
            (MediaQuery.textScalerOf(context).scale(16) - 16)
                    .clamp(0, 60)
                    .toDouble() *
                6,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
      ),
      itemCount: items.length,
      itemBuilder: (_, i) {
        final p = items[i];
        return Card(
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: () => open(p),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(child: ProductPhoto(index.photos[p.id])),
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              p.name,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                          ),
                          if (more != null) actions(context, p),
                        ],
                      ),
                      Text(
                        '${category(context, p)} • ${brand(context, p)}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        '${unitMoney(context, p.salePrice)} / ${p.baseUnit}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 17,
                        ),
                      ),
                      Text(
                        trUnit(
                          context,
                          'وحدات البيع • ${index.units[p.id]?.where((u) => u.sale > 0).length ?? 0}',
                          'Sales units • ${index.units[p.id]?.where((u) => u.sale > 0).length ?? 0}',
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      for (final u
                          in (index.units[p.id] ?? <PackDraft>[])
                              .where((u) => !u.base)
                              .take(1))
                        Text(
                          trUnit(
                            context,
                            'يعادل ${quantityText(p.quantity / u.factor)} ${u.name}',
                            'Equivalent to ${quantityText(p.quantity / u.factor)} ${u.name}',
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              trUnit(
                                context,
                                'المتاح ${quantityText(p.quantity)} ${p.baseUnit}',
                                'Available ${quantityText(p.quantity)} ${p.baseUnit}',
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          status(context, p),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
