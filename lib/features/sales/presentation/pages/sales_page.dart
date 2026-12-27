import 'package:grocery_pos/features/sales/domain/entities/receipt_options.dart';
import 'package:grocery_pos/core/widgets/workspace_banner.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import '../../../../app/di/injection.dart';
import '../../../../app/router/app_navigation.dart';
import '../bloc/sales_bloc.dart';
import '../bloc/sales_event.dart';
import '../bloc/sales_state.dart';

class SalesPage extends StatelessWidget {
  const SalesPage({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => getIt<SalesBloc>()..add(const SalesEvent.watchRequested()),
    child: const _SalesView(),
  );
}

class _SalesView extends StatelessWidget {
  const _SalesView();

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<SalesBloc>();
    final date = DateFormat('yyyy-MM-dd HH:mm');
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          WorkspaceBanner(
            title: 'الفواتير',
            subtitle: 'بحث ومراجعة المبيعات',
            icon: Icons.receipt_long_rounded,
            action: IconButton(
              tooltip: 'إعادة تحميل الفواتير',
              color: Theme.of(context).colorScheme.onPrimary,
              onPressed: () => bloc.add(const SalesEvent.watchRequested()),
              icon: const Icon(Icons.refresh),
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            onChanged: (text) => bloc.add(SalesEvent.searchChanged(text)),
            decoration: const InputDecoration(
              prefixIcon: Icon(Icons.search),
              labelText: 'بحث برقم الفاتورة في النتائج المحمّلة',
            ),
          ),
          const SizedBox(height: 10),
          Expanded(
            child: BlocBuilder<SalesBloc, SalesState>(
              builder: (context, state) {
                final rows = state.filteredSales;
                return Column(
                  children: [
                    if (state.isLoading) const LinearProgressIndicator(),
                    if (state.errorMessage != null) Text(state.errorMessage!),
                    Expanded(
                      child: RefreshIndicator(
                        onRefresh: () async {
                          final done = bloc.stream.firstWhere(
                            (s) => !s.isLoading,
                            orElse: () => bloc.state,
                          );
                          bloc.add(const SalesEvent.loadRequested());
                          await done;
                        },
                        child: ListView.separated(
                          physics: const AlwaysScrollableScrollPhysics(),
                          itemCount: rows.length + 1,
                          separatorBuilder: (_, _) => const Divider(height: 1),
                          itemBuilder: (context, index) {
                            if (index == rows.length) {
                              return Column(
                                children: [
                                  if (rows.isEmpty &&
                                      !state.isLoading &&
                                      state.errorMessage == null)
                                    Padding(
                                      padding: const EdgeInsets.all(20),
                                      child: Text(
                                        state.searchQuery.trim().isEmpty
                                            ? 'لا توجد مبيعات'
                                            : 'لا توجد فاتورة مطابقة',
                                      ),
                                    ),
                                  if (state.sales.length >= state.limit)
                                    TextButton(
                                      onPressed: () => bloc.add(
                                        SalesEvent.limitChanged(
                                          state.limit + 100,
                                        ),
                                      ),
                                      child: const Text('تحميل فواتير أقدم'),
                                    ),
                                ],
                              );
                            }
                            final sale = rows[index];
                            return ListTile(
                              key: ValueKey(sale.id),
                              title: Text(
                                sale.invoiceNumber,
                                overflow: TextOverflow.ellipsis,
                              ),
                              subtitle: Text(
                                date.format(sale.saleDate.toLocal()),
                              ),
                              trailing: ConstrainedBox(
                                constraints: BoxConstraints(
                                  maxWidth:
                                      MediaQuery.sizeOf(context).width * .34,
                                ),
                                child: FittedBox(
                                  fit: BoxFit.scaleDown,
                                  child: Text(
                                    '${sale.total.toStringAsFixed(3)} ${ReceiptOptions.read(sale.note).symbol}',
                                  ),
                                ),
                              ),
                              onTap: () =>
                                  AppNavigation.saleDetails(context, sale.id),
                            );
                          },
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
