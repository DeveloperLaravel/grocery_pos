import 'package:flutter/material.dart';
import '../../domain/entities/sales_report.dart';

class SalesSummary extends StatelessWidget {
  final SalesReportEntity report;
  const SalesSummary(this.report, {super.key});
  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final metrics = [
      ('عدد الفواتير', report.salesCount.toString()),
      ('قيمة الفواتير', '${report.salesTotal.toStringAsFixed(3)} د.ل'),
      ('المرتجعات المعتمدة', '${report.returnsTotal.toStringAsFixed(3)} د.ل'),
      ('صافي المبيعات', '${report.netSales.toStringAsFixed(3)} د.ل'),
    ];
    return LayoutBuilder(
      builder: (context, box) {
        final count = box.maxWidth >= 950
            ? 4
            : box.maxWidth >= 430
            ? 2
            : 1;
        return Wrap(
          runSpacing: 10,
          spacing: 10,
          children: [
            for (final row in metrics)
              SizedBox(
                width: (box.maxWidth - 10 * (count - 1)) / count,
                child: Card(
                  color: row == metrics.last
                      ? colors.primaryContainer
                      : colors.surfaceContainerLow,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          row.$1,
                          style: TextStyle(
                            color: row == metrics.last
                                ? colors.onPrimaryContainer
                                : colors.onSurface,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          row.$2,
                          style: Theme.of(context).textTheme.titleLarge
                              ?.copyWith(
                                color: row == metrics.last
                                    ? colors.onPrimaryContainer
                                    : colors.onSurface,
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}
