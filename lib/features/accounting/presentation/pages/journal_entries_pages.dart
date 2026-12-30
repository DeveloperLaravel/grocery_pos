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
  Future<void> _confirm(BuildContext context, int id, bool reverse) async {
    var reason = '';
    final form = GlobalKey<FormState>();
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialog) => AlertDialog(
        title: Text(
          reverse
              ? context.ui('إنشاء قيد عكسي مستقل؟')
              : context.ui('اعتماد المسودة؟'),
        ),
        content: reverse
            ? Form(
                key: form,
                child: TextFormField(
                  validator: (value) {
                    final issue = JournalReview.reasonError(value);
                    return issue == null ? null : context.ui(issue);
                  },
                  onChanged: (text) => reason = text,
                  decoration: InputDecoration(
                    labelText: context.ui('سبب العكس'),
                  ),
                ),
              )
            : Text(context.ui('بعد الاعتماد لن يمكن تعديل البنود مباشرة.')),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialog, false),
            child: Text(context.ui('إلغاء')),
          ),
          FilledButton(
            onPressed: () {
              if (!reverse || form.currentState!.validate()) {
                Navigator.pop(dialog, true);
              }
            },
            child: Text(context.ui('تأكيد')),
          ),
        ],
      ),
    );
    if (context.mounted && confirmed == true) {
      context.read<JournalEntriesBloc>().add(
        JournalEntriesEvent.changePosting(id, reverse, reason),
      );
    }
  }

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
            return Center(
              child: TextButton(
                onPressed: () => context.read<JournalEntriesBloc>().add(
                  const JournalEntriesEvent.watch(),
                ),
                child: Text(context.ui('تعذر عرض القيود • إعادة المحاولة')),
              ),
            );
          }
          if (state is! JournalEntriesLoaded) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state.entries.isEmpty) {
            return Center(child: Text(context.ui('لم تُسجل قيود بعد')));
          }
          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: state.entries.length,
            itemBuilder: (context, i) {
              final entry = state.entries[i];
              return JournalTile(
                entry,
                open: () => context.push('/journal/${entry.id}'),
                act: (action) => _confirm(
                  context,
                  entry.id,
                  action == PostingAction.reverse,
                ),
              );
            },
          );
        },
      ),
    ),
  );
}
