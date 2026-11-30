import 'package:flutter/material.dart';

class SupplierProductEmptyState extends StatelessWidget {
  final bool searching;
  final VoidCallback onAdd;

  const SupplierProductEmptyState({
    super.key,
    required this.searching,
    required this.onAdd,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              searching
                  ? Icons.search_off
                  : Icons.inventory_2_outlined,
              size: 65,
              color: colors.primary,
            ),
            const SizedBox(height: 16),
            Text(
              searching
                  ? 'لا توجد نتائج للبحث'
                  : 'لا توجد منتجات مرتبطة بهذا المورد',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 8),
            Text(
              searching
                  ? 'حاول البحث باستخدام كود آخر'
                  : 'ابدأ بإضافة المنتجات التي يوفرها المورد',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: colors.onSurfaceVariant,
              ),
            ),
            if (!searching) ...[
              const SizedBox(height: 20),
              FilledButton.icon(
                onPressed: onAdd,
                icon: const Icon(Icons.add),
                label: const Text('إضافة منتج للمورد'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}