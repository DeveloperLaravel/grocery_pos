import 'analysis_page.dart';
import '../../domain/entities/report_period.dart';
import '../widgets/sales_summary.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import '../../../../app/di/injection.dart';
import '../bloc/reports_bloc.dart';

class ReportsPage extends StatelessWidget {
  const ReportsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final today = DateUtils.dateOnly(DateTime.now());
    final date = DateFormat('yyyy/MM/dd');
    return BlocProvider(
      create: (_) => getIt<ReportsBloc>()..add(ReportsEvent.load(today, today)),
      child: Scaffold(
        appBar: AppBar(title: const Text('تقرير المبيعات')),
        body: BlocBuilder<ReportsBloc, ReportsState>(
          builder: (context, state) {
            final report = state.summary;
            return ListView(
              padding: const EdgeInsets.all(18),
              children: [
                FilledButton.tonalIcon(
                  onPressed: state.loading
                      ? null
                      : () => Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => AnalysisPage(
                              ReportPeriod(
                                state.start ?? today,
                                state.end ?? today,
                              ),
                            ),
                          ),
                        ),
                  icon: const Icon(Icons.analytics_outlined),
                  label: const Text('التقارير التفصيلية والتصدير'),
                ),
                const SizedBox(height: 12),
                OutlinedButton.icon(
                  icon: const Icon(Icons.date_range),
                  label: Text(
                    '${date.format(state.start ?? today)} – ${date.format(state.end ?? today)}',
                  ),
                  onPressed: state.loading
                      ? null
                      : () async {
                          final range = await showDateRangePicker(
                            context: context,
                            firstDate: DateTime(1970),
                            lastDate: today,
                            initialDateRange: DateTimeRange(
                              start: state.start ?? today,
                              end: state.end ?? today,
                            ),
                          );
                          if (range != null && context.mounted) {
                            context.read<ReportsBloc>().add(
                              ReportsEvent.load(range.start, range.end),
                            );
                          }
                        },
                ),
                if (state.loading) const LinearProgressIndicator(),
                if (state.error != null)
                  Text(
                    state.error!,
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.error,
                    ),
                  ),
                if (report != null) ...[
                  SalesSummary(report),
                  const Divider(),
                  const Text('المبيعات اليومية قبل المرتجعات'),
                  for (final day in state.days)
                    ListTile(
                      title: Text(date.format(day.saleDate)),
                      subtitle: Text('عدد الفواتير  ${day.salesCount}'),
                      trailing: Text(day.totalSales.toStringAsFixed(3)),
                    ),
                  const Divider(),
                  const Text('الأكثر بيعاً حسب الكمية قبل المرتجعات'),
                  for (final product in state.products)
                    ListTile(
                      title: Text(product.productName),
                      trailing: Text('${product.quantitySold}'),
                    ),
                ],
              ],
            );
          },
        ),
      ),
    );
  }
}
