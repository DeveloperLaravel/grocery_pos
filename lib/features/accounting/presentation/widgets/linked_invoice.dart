import 'ledger_feedback.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grocery_pos/core/l10n/store_strings.dart';
import '../../../reports/presentation/bloc/analysis_bloc.dart';
import '../../../reports/domain/entities/analysis.dart';
import 'ledger_tiles.dart';

class LinkedInvoice extends StatelessWidget {
  const LinkedInvoice(this.entryId, {super.key});
  final int entryId;
  @override
  Widget build(
    BuildContext context,
  ) => BlocBuilder<InvoiceBloc, ({SourceInvoice? value, bool failed})>(
    builder: (context, state) {
      final sale = state.value;
      if (state.failed) {
        return LedgerFeedback(
          'تعذر تحميل الفاتورة المرتبطة',
          retry: () => context.read<InvoiceBloc>().add(entryId),
        );
      }
      if (sale == null) {
        return const SizedBox.shrink();
      }
      return Card(
        color: Theme.of(context).colorScheme.primaryContainer,
        child: ListTile(
          title: Text('${context.ui('فاتورة البيع الأصلية')}  ${sale.number}'),
          subtitle: Text(
            '${context.ui('قيمة الفاتورة')}  ${ledgerAmount(sale.amount, english: context.storeEnglish)}',
          ),
        ),
      );
    },
  );
}
