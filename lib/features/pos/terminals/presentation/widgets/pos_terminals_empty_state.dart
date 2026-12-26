part of '../pages/pos_terminals_pages.dart';

extension _EmptyStateSection on _PosTerminalsPageState {
  Widget _buildEmptyState(BuildContext context) {
    final searching =
        _searchController.text.isNotEmpty || _activeFilter != null;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 45),
      child: Center(
        child: Column(
          children: [
            Icon(
              Icons.point_of_sale_outlined,
              size: 65,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
            const SizedBox(height: 14),
            Text(
              searching ? 'لا توجد نتائج مطابقة' : 'لا توجد نقاط بيع حتى الآن',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              searching
                  ? 'غيّر كلمات البحث أو الفلتر'
                  : 'ابدأ بإضافة أول نقطة بيع إلى النظام',
            ),
            if (!searching) ...[
              const SizedBox(height: 18),
              FilledButton.icon(
                onPressed: _openCreateDialog,
                icon: const Icon(Icons.add),
                label: const Text('إضافة نقطة بيع'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
