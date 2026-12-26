import 'package:flutter/material.dart';
import 'package:grocery_pos/features/master_data/products/domain/entities/product/product.dart';
import 'package:grocery_pos/features/master_data/products/data/catalog_repository.dart';
import 'package:grocery_pos/features/master_data/products/presentation/widgets/product_photo.dart';

bool low(Product p) => p.quantity > 0 && p.quantity <= p.minStock;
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
  Widget status(Product p) => Text(
    '${p.isActive ? "" : 'معطّل • '}${p.quantity <= 0
        ? 'نافد'
        : low(p)
        ? 'منخفض'
        : 'متوفر'}',
    style: TextStyle(
      fontWeight: FontWeight.bold,
      color: p.quantity <= 0
          ? Colors.red.shade800
          : low(p)
          ? Colors.orange.shade900
          : const Color(0xff087f5b),
    ),
  );
  Widget actions(Product p) => IconButton(
    tooltip: 'إجراءات',
    icon: const Icon(Icons.more_vert),
    onPressed: () => more!(p),
  );
  String category(Product p) => index.categories[p.categoryId] ?? 'بلا تصنيف';
  String brand(Product p) => index.brands[p.brandId] ?? 'بلا ماركة';
  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) {
      return const SliverToBoxAdapter(
        child: Padding(
          padding: EdgeInsets.all(50),
          child: Center(child: Text('لا توجد منتجات مطابقة')),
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
                'الصورة',
                'المنتج',
                'الباركود',
                'التصنيف',
                'الماركة',
                if (more != null) 'الشراء',
                'البيع',
                'المتاح',
                'الحالة',
                if (more != null) 'إجراءات',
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
                      category(p),
                      brand(p),
                      if (more != null) money(p.costPrice),
                      money(p.salePrice),
                      p.quantity.toString(),
                    ])
                      DataCell(Text(text)),
                    DataCell(status(p)),
                    if (more != null) DataCell(actions(p)),
                  ],
                ),
            ],
          ),
        ),
      );
    }
    return SliverGrid.builder(
      gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: 320,
        mainAxisExtent: 275,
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
                          if (more != null) actions(p),
                        ],
                      ),
                      Text(
                        '${category(p)} • ${brand(p)}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        money(p.salePrice),
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 17,
                        ),
                      ),
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              '${p.quantity} ${p.baseUnit}',
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          status(p),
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
