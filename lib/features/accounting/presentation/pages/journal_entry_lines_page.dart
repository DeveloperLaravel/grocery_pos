import 'package:grocery_pos/core/l10n/store_strings.dart';
import '../../../reports/presentation/bloc/analysis_bloc.dart';
import '../../../reports/domain/entities/analysis.dart';
import '../widgets/ledger_tiles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../app/di/injection.dart';
import '../bloc/journal_entry_lines_bloc.dart';
import '../bloc/journal_entry_lines_event.dart';
import '../bloc/journal_entry_lines_state.dart';

class JournalEntryLinesPage extends StatelessWidget {
  const JournalEntryLinesPage({super.key, required this.entryId});
  final int entryId;

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) =>
        getIt<JournalEntryLinesBloc>()
          ..add(JournalEntryLinesEvent.watch(entryId)),
    child: Scaffold(
      appBar: AppBar(title: Text(context.ui('بنود القيد'))),
      body: BlocBuilder<JournalEntryLinesBloc, JournalEntryLinesState>(
        builder: (context, state) {
          if (state is JournalEntryLinesError) {
            return Center(child: Text(context.ui('تعذر عرض التفاصيل')));
          }
          if (state is! JournalEntryLinesLoaded) {
            return const Center(child: CircularProgressIndicator());
          }
          final review = state.review;
          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: state.lines.length + 1,
            itemBuilder: (_, i) => i == 0
                ? Column(
                    children: [
                      BlocProvider(
                        create: (_) => getIt<InvoiceBloc>()..add(entryId),
                        child:
                            BlocBuilder<
                              InvoiceBloc,
                              ({SourceInvoice? value, bool failed})
                            >(
                              builder: (context, state) {
                                final sale = state.value;
                                if (state.failed) {
                                  return Text(
                                    context.ui('تعذر تحميل الفاتورة المرتبطة'),
                                  );
                                }
                                if (sale == null) {
                                  return const SizedBox.shrink();
                                }
                                return Card(
                                  color: Theme.of(
                                    context,
                                  ).colorScheme.primaryContainer,
                                  child: ListTile(
                                    title: Text(
                                      '${context.ui('فاتورة البيع الأصلية')}  ${sale.number}',
                                    ),
                                    subtitle: Text(
                                      '${context.ui('قيمة الفاتورة')}  ${ledgerAmount(sale.amount, english: context.storeEnglish)}',
                                    ),
                                  ),
                                );
                              },
                            ),
                      ),
                      ReviewTile(review),
                    ],
                  )
                : LineTile(state.lines[i - 1]),
          );
        },
      ),
    ),
  );
}
