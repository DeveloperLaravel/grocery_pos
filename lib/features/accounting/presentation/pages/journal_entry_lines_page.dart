import '../../../reports/presentation/bloc/analysis_bloc.dart';
import '../widgets/linked_invoice.dart';
import '../widgets/ledger_feedback.dart';
import 'package:grocery_pos/core/l10n/store_strings.dart';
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
  Widget build(BuildContext context) => MultiBlocProvider(
    key: ValueKey(entryId),
    providers: [
      BlocProvider(
        create: (_) =>
            getIt<JournalEntryLinesBloc>()
              ..add(JournalEntryLinesEvent.watch(entryId)),
      ),
      BlocProvider(create: (_) => getIt<InvoiceBloc>()..add(entryId)),
    ],
    child: Scaffold(
      appBar: AppBar(title: Text(context.ui('بنود القيد'))),
      body: BlocBuilder<JournalEntryLinesBloc, JournalEntryLinesState>(
        builder: (context, state) {
          if (state is JournalEntryLinesError) {
            return LedgerFeedback(
              'تعذر عرض التفاصيل',
              retry: () => context.read<JournalEntryLinesBloc>().add(
                JournalEntryLinesEvent.watch(entryId),
              ),
            );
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
                      LinkedInvoice(entryId, key: ValueKey(entryId)),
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
