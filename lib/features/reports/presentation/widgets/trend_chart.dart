import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../../domain/entities/analysis.dart';

class TrendChart extends StatelessWidget {
  final Analysis data;
  const TrendChart(this.data, {super.key});
  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final entries = data.trend;
    final max = entries.fold<int>(
      1,
      (x, p) => math.max(x, math.max(p.sales.abs(), p.profit.abs())),
    );
    Widget bar(int amount, Color color) => SizedBox(
      width: 8,
      height: 130,
      child: Align(
        alignment: Alignment.center,
        child: Transform.translate(
          offset: Offset(0, -31 * amount / max),
          child: Container(
            width: 8,
            height: 62 * amount.abs() / max,
            color: color,
          ),
        ),
      ),
    );
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Wrap(
              spacing: 20,
              children: [
                Text(
                  '● إيراد المبيعات',
                  style: TextStyle(color: colors.primary),
                ),
                Text('● الربح', style: TextStyle(color: colors.tertiary)),
                Text('● الخسارة', style: TextStyle(color: colors.error)),
              ],
            ),
            SizedBox(
              height: 162,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: entries.length,
                itemBuilder: (_, i) {
                  final point = entries[i];
                  return Tooltip(
                    message:
                        '${point.day}\nالإيراد ${(point.sales / 1000).toStringAsFixed(3)}\nالنتيجة ${(point.profit / 1000).toStringAsFixed(3)}',
                    child: SizedBox(
                      width: 68,
                      child: Column(
                        children: [
                          Stack(
                            alignment: Alignment.center,
                            children: [
                              const Divider(height: 1),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  bar(point.sales, colors.primary),
                                  const SizedBox(width: 4),
                                  bar(
                                    point.profit,
                                    point.profit < 0
                                        ? colors.error
                                        : colors.tertiary,
                                  ),
                                ],
                              ),
                            ],
                          ),
                          Text(
                            point.day.substring(5),
                            style: Theme.of(context).textTheme.labelSmall,
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
