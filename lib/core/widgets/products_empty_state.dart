
import 'package:flutter/material.dart';

class ProductsEmptyState extends StatelessWidget {
  final bool searching;
  final VoidCallback onClear;
  final VoidCallback onAdd;

  const ProductsEmptyState({
    super.key,
    required this.searching,
    required this.onClear,
    required this.onAdd,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Center(
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                color: scheme.primaryContainer,
                borderRadius: BorderRadius.circular(30),
              ),

              child: Icon(
                searching
                    ? Icons.search_off_rounded
                    : Icons.inventory_2_outlined,
                size: 48,
                color: scheme.primary,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              searching
                  ? 'لا توجد نتائج'
                  : 'لا توجد منتجات حتى الآن',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
            ),
            const SizedBox(height: 8),
            Text(
              searching
                  ? 'جرّب تغيير عبارة البحث أو إزالة الفلاتر'
                  : 'ابدأ بإضافة أول منتج إلى مخزون متجرك',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
            ),
            const SizedBox(height: 20),
            if (searching)
              OutlinedButton.icon(
                onPressed: onClear,
                icon: const Icon(Icons.filter_alt_off_outlined),
                label: const Text('إزالة البحث والفلاتر'),
              )
            else
              FilledButton.icon(
                onPressed: onAdd,
                icon: const Icon(Icons.add_rounded),
                label: const Text('إضافة أول منتج'),
              ),
          ],
        ),
      ),
    );
  }
}
