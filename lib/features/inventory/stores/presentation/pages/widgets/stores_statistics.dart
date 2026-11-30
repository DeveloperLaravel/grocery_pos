import 'package:flutter/material.dart';

import '../../../domain/entities/store.dart';


class StoresStatistics extends StatelessWidget {
  final int totalCount;
  final int activeCount;
  final Store? mainStore;

  const StoresStatistics({
    super.key,
    required this.totalCount,
    required this.activeCount,
    required this.mainStore,
  });

  @override
  Widget build(BuildContext context) {
    final inactiveCount = totalCount - activeCount;

    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = constraints.maxWidth < 500 ? 2 : 3;

        return GridView.count(
          crossAxisCount: columns,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: constraints.maxWidth < 500 ? 1.8 : 2.2,
          children: [
            _StatisticsCard(
              title: 'إجمالي المخازن',
              value: totalCount.toString(),
              icon: Icons.warehouse_outlined,
              color: Colors.blue,
            ),
            _StatisticsCard(
              title: 'المخازن النشطة',
              value: activeCount.toString(),
              icon: Icons.check_circle_outline,
              color: Colors.green,
            ),
            _StatisticsCard(
              title: 'غير النشطة',
              value: inactiveCount < 0 ? '0' : inactiveCount.toString(),
              icon: Icons.pause_circle_outline,
              color: Colors.orange,
            ),
          ],
        );
      },
    );
  }
}

class _StatisticsCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;

  const _StatisticsCard({
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      elevation: 0,
      color: theme.colorScheme.surfaceContainerLow,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(color: theme.colorScheme.outlineVariant),
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: color, size: 24),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    value,
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}