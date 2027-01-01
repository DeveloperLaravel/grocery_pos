import '../widgets/ledger_feedback.dart';
import '../widgets/posting_dialog.dart';
import 'package:grocery_pos/core/l10n/store_strings.dart';
import '../../domain/entities/journal_review.dart';
import '../widgets/ledger_tiles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../app/di/injection.dart';
import '../bloc/journal_entries_bloc.dart';
import '../bloc/journal_entries_event.dart';
import '../bloc/journal_entries_state.dart';

class JournalEntriesPage extends StatelessWidget {
  const JournalEntriesPage({super.key});
  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) =>
        getIt<JournalEntriesBloc>()..add(JournalEntriesEvent.watch()),
    child: Scaffold(
      appBar: AppBar(title: Text(context.ui('دفتر اليومية'))),
      body: BlocConsumer<JournalEntriesBloc, JournalEntriesState>(
        listener: (context, state) {
          if (state is JournalEntriesSuccess || state is JournalEntriesError) {
            final message = state is JournalEntriesSuccess
                ? (state.message.startsWith('تم حفظ القيد رقم ')
                      ? "${context.ui('تم حفظ القيد رقم')} ${state.message.substring('تم حفظ القيد رقم '.length)}"
                      : context.ui(state.message))
                : context.ui(
                    'تعذرت العملية. راجع الحسابات وتوازن القيد وحالته.',
                  );
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(message)));
          }
        },
        builder: (context, state) {
          if (state is JournalEntriesError) {
            return LedgerFeedback(
              'تعذر عرض القيود',
              retry: () => context.read<JournalEntriesBloc>().add(
                const JournalEntriesEvent.watch(),
              ),
            );
          }
          if (state is! JournalEntriesLoaded) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state.entries.isEmpty) {
            return const LedgerFeedback('لم تُسجل قيود بعد');
          }
          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: state.entries.length,
            itemBuilder: (context, i) {
              final entry = state.entries[i];
              return JournalTile(
                entry,
                open: () => context.push('/journal/${entry.id}'),
                act: (action) async {
                  final reason = await confirmPosting(context, action);
                  if (!context.mounted || reason == null) return;
                  context.read<JournalEntriesBloc>().add(
                    JournalEntriesEvent.changePosting(
                      entry.id,
                      action == PostingAction.reverse,
                      reason,
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    ),
  );
}
