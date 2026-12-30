import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart' show DateFormat;
import '../../../../app/di/injection.dart';
import '../../domain/entities/analysis.dart';
import '../../domain/entities/report_period.dart';

import '../bloc/analysis_bloc.dart';
import '../widgets/trend_chart.dart';

class AnalysisPage extends StatelessWidget {
  final ReportPeriod initial;
  const AnalysisPage(this.initial, {super.key});
  static const choices = {
    AnalysisKind.sales: 'ملخص المبيعات',
    AnalysisKind.profit: 'الأرباح والخسائر',
    AnalysisKind.expenses: 'المصروفات',
    AnalysisKind.products: 'ربح المنتجات',
    AnalysisKind.cashiers: 'الكاشير',
    AnalysisKind.trial: 'ميزان المراجعة',
    AnalysisKind.customers: 'العملاء',
    AnalysisKind.suppliers: 'الموردون',
  };
  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => getIt<AnalysisBloc>()..change(period: initial),
    child: BlocBuilder<AnalysisBloc, AnalysisState>(
      builder: (context, state) {
        final bloc = context.read<AnalysisBloc>();
        final r = state.request;
        final data = state.result;
        final period = r.period;
        final colors = Theme.of(context).colorScheme;
        final date = DateFormat('yyyy/MM/dd');
        final parties =
            r.kind == AnalysisKind.customers ||
            r.kind == AnalysisKind.suppliers;
        return Scaffold(
          appBar: AppBar(
            title: const Text('التقارير التفصيلية'),
            actions: [
              PopupMenuButton<ReportFormat>(
                tooltip: 'تصدير التقرير',
                enabled: !state.busy && data != null,
                icon: const Icon(Icons.file_download_outlined),
                onSelected: (format) => bloc.add(SaveAnalysis(format)),
                itemBuilder: (_) => const [
                  PopupMenuItem(value: ReportFormat.pdf, child: Text('PDF')),
                  PopupMenuItem(
                    value: ReportFormat.xlsx,
                    child: Text('Excel (.xlsx)'),
                  ),
                ],
              ),
            ],
          ),
          body: SafeArea(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Wrap(
                  spacing: 8,
                  runSpacing: 4,
                  children: [
                    for (final choice in choices.entries)
                      ChoiceChip(
                        label: Text(choice.value),
                        selected: r.kind == choice.key,
                        onSelected: state.busy
                            ? null
                            : (_) => bloc.change(kind: choice.key),
                      ),
                  ],
                ),
                const SizedBox(height: 12),
                if (r.statement)
                  Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: TextButton.icon(
                      icon: const Icon(Icons.arrow_back),
                      label: const Text('قائمة الأرصدة'),
                      onPressed: state.busy
                          ? null
                          : () => bloc.change(
                              kind: r.supplier
                                  ? AnalysisKind.suppliers
                                  : AnalysisKind.customers,
                            ),
                    ),
                  ),
                Wrap(
                  spacing: 6,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    for (final entry in const {
                      PeriodChoice.day: 'اليوم',
                      PeriodChoice.week: 'هذا الأسبوع',
                      PeriodChoice.month: 'هذا الشهر',
                      PeriodChoice.year: 'هذه السنة',
                    }.entries)
                      TextButton(
                        onPressed: state.busy
                            ? null
                            : () => bloc.quickPeriod(entry.key),
                        child: Text(entry.value),
                      ),
                    OutlinedButton.icon(
                      icon: const Icon(Icons.calendar_month),
                      label: Text(
                        '${parties ? "فترة الكشف • " : ""}${date.format(period.start)} – ${date.format(period.end)}',
                      ),
                      onPressed: state.busy
                          ? null
                          : () async {
                              final range = await showDateRangePicker(
                                context: context,
                                firstDate: DateTime(1970),
                                lastDate: DateTime.now(),
                                initialDateRange: DateTimeRange(
                                  start: period.start,
                                  end: period.end,
                                ),
                              );
                              if (context.mounted && range != null) {
                                bloc.change(
                                  period: ReportPeriod(range.start, range.end),
                                );
                              }
                            },
                    ),
                    IconButton(
                      tooltip: 'تحديث',
                      onPressed: state.busy ? null : () => bloc.change(),
                      icon: const Icon(Icons.refresh),
                    ),
                  ],
                ),
                if (state.busy) const LinearProgressIndicator(),
                if (state.message != null) SelectableText(state.message!),
                if (data != null) ...[
                  const SizedBox(height: 16),
                  Text(
                    data.title,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    data.note,
                    style: TextStyle(color: colors.onSurfaceVariant),
                  ),
                  if (data.trend.isNotEmpty) TrendChart(data),
                  if (data.rows.isEmpty)
                    const Padding(
                      padding: EdgeInsets.all(24),
                      child: Text('لا توجد بيانات لعرضها'),
                    )
                  else
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: DataTable(
                        columnSpacing: 24,
                        showCheckboxColumn: false,
                        headingRowColor: WidgetStatePropertyAll(
                          colors.surfaceContainerHigh,
                        ),
                        columns: [
                          for (final label in data.columns)
                            DataColumn(label: Text(label)),
                        ],
                        rows: [
                          for (final row in data.rows)
                            DataRow(
                              onSelectChanged: parties && !state.busy
                                  ? (_) => bloc.select(row)
                                  : null,
                              cells: [
                                for (final v in row)
                                  DataCell(
                                    Text(
                                      v is double
                                          ? v.toStringAsFixed(3)
                                          : v.toString(),
                                      textDirection: v is num
                                          ? TextDirection.ltr
                                          : null,
                                    ),
                                  ),
                              ],
                            ),
                        ],
                      ),
                    ),
                ],
              ],
            ),
          ),
        );
      },
    ),
  );
}
