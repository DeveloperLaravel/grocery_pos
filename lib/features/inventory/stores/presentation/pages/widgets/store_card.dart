import 'package:flutter/material.dart';

import '../../../domain/entities/store.dart';
import 'store_main_badge.dart';
import 'store_status_badge.dart';

class StoreCard extends StatelessWidget {
  final Store store;

  final VoidCallback onDetails;
  final VoidCallback onEdit;
  final VoidCallback onSetMain;
  final VoidCallback onToggleStatus;

  const StoreCard({
    super.key,
    required this.store,
    required this.onDetails,
    required this.onEdit,
    required this.onSetMain,
    required this.onToggleStatus,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Card(
      elevation: 0,
      color: colors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(color: colors.outlineVariant),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  backgroundColor: colors.primaryContainer,
                  foregroundColor: colors.onPrimaryContainer,
                  child: const Icon(Icons.warehouse_outlined),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        store.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      if (store.storeCode != null &&
                          store.storeCode!.isNotEmpty) ...[
                        const SizedBox(height: 4),
                        Text(
                          'الرمز: ${store.storeCode}',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                PopupMenuButton<String>(
                  tooltip: 'خيارات المخزن',
                  onSelected: (value) {
                    switch (value) {
                      case 'details':
                        onDetails();
                      case 'edit':
                        onEdit();
                      case 'main':
                        onSetMain();
                      case 'status':
                        onToggleStatus();
                    }
                  },
                  itemBuilder: (context) => [
                    const PopupMenuItem(
                      value: 'details',
                      child: ListTile(
                        dense: true,
                        leading: Icon(Icons.visibility_outlined),
                        title: Text('التفاصيل'),
                      ),
                    ),
                    const PopupMenuItem(
                      value: 'edit',
                      child: ListTile(
                        dense: true,
                        leading: Icon(Icons.edit_outlined),
                        title: Text('تعديل'),
                      ),
                    ),
                    if (store.isActive && !store.isMain)
                      const PopupMenuItem(
                        value: 'main',
                        child: ListTile(
                          dense: true,
                          leading: Icon(Icons.star_outline),
                          title: Text('تعيين كمخزن رئيسي'),
                        ),
                      ),
                    PopupMenuItem(
                      value: 'status',
                      child: ListTile(
                        dense: true,
                        leading: Icon(
                          store.isActive
                              ? Icons.pause_circle_outline
                              : Icons.check_circle_outline,
                        ),
                        title: Text(
                          store.isActive ? 'تعطيل المخزن' : 'تفعيل المخزن',
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 14),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                StoreStatusBadge(isActive: store.isActive),
                if (store.isMain) const StoreMainBadge(),
              ],
            ),
            const Divider(height: 24),
            _InfoRow(
              icon: Icons.location_city_outlined,
              label: 'المدينة',
              value: store.city ?? 'غير محدد',
            ),
            const SizedBox(height: 8),
            _InfoRow(
              icon: Icons.phone_outlined,
              label: 'الهاتف',
              value: store.phone ?? 'غير محدد',
            ),
            const SizedBox(height: 8),
            _InfoRow(
              icon: Icons.location_on_outlined,
              label: 'العنوان',
              value: store.address ?? 'غير محدد',
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: onDetails,
                    icon: const Icon(Icons.visibility_outlined, size: 18),
                    label: const Text('التفاصيل'),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: FilledButton.tonalIcon(
                    onPressed: onEdit,
                    icon: const Icon(Icons.edit_outlined, size: 18),
                    label: const Text('تعديل'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Row(
      children: [
        Icon(icon, size: 18, color: colors.onSurfaceVariant),
        const SizedBox(width: 8),
        Text(
          '$label:',
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: colors.onSurfaceVariant,
              ),
        ),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ),
      ],
    );
  }
}
