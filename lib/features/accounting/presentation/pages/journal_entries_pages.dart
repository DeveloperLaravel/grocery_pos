import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../app/di/injection.dart';
import '../bloc/journal_entries_bloc.dart';
import '../bloc/journal_entries_event.dart';
import '../bloc/journal_entries_state.dart';

class JournalEntriesPage extends StatelessWidget {
  const JournalEntriesPage({super.key});
  String money(int value) =>
      '${value ~/ 1000}.${(value % 1000).toString().padLeft(3, '0')}';
  Future<void> _confirm(BuildContext context, int id, bool reverse) async {
    var reason = '';
    final confirmed = await showDialog<bool>(
        context: context,
        builder: (dialog) => AlertDialog(
              title:
                  Text(reverse ? 'إنشاء قيد عكسي مستقل؟' : 'اعتماد المسودة؟'),
              content: reverse
                  ? TextField(
                      onChanged: (text) => reason = text,
                      decoration: const InputDecoration(labelText: 'سبب العكس'))
                  : const Text('بعد الاعتماد لن يمكن تعديل البنود مباشرة.'),
              actions: [
                TextButton(
                    onPressed: () => Navigator.pop(dialog, false),
                    child: const Text('إلغاء')),
                FilledButton(
                    onPressed: () {
                      if (!reverse || reason.trim().isNotEmpty) {
                        Navigator.pop(dialog, true);
                      }
                    },
                    child: const Text('تأكيد')),
              ],
            ));
    if (context.mounted && confirmed == true) {
      context
          .read<JournalEntriesBloc>()
          .add(JournalEntriesEvent.changePosting(id, reverse, reason));
    }
  }

  @override
  Widget build(BuildContext context) => BlocProvider(
        create: (_) =>
            getIt<JournalEntriesBloc>()..add(JournalEntriesEvent.load()),
        child: Scaffold(
          appBar: AppBar(title: const Text('دفتر اليومية')),
          body: BlocConsumer<JournalEntriesBloc, JournalEntriesState>(
            listener: (context, state) {
              if (state is JournalEntriesSuccess ||
                  state is JournalEntriesError) {
                final message = state is JournalEntriesSuccess
                    ? state.message
                    : 'تعذرت العملية. راجع الحسابات وتوازن القيد وحالته.';
                ScaffoldMessenger.of(context)
                    .showSnackBar(SnackBar(content: Text(message)));
              }
            },
            builder: (context, state) {
              if (state is JournalEntriesError) {
                return Center(
                    child: TextButton(
                        onPressed: () => context
                            .read<JournalEntriesBloc>()
                            .add(const JournalEntriesEvent.load()),
                        child: const Text('تعذر عرض القيود • إعادة المحاولة')));
              }
              if (state is! JournalEntriesLoaded) {
                return const Center(child: CircularProgressIndicator());
              }
              if (state.entries.isEmpty) {
                return const Center(child: Text('لم تُسجل قيود بعد'));
              }
              return ListView.builder(
                  itemCount: state.entries.length,
                  itemBuilder: (context, i) {
                    final entry = state.entries[i];
                    final reverse = entry.status == 'posted';
                    final manual = entry.sourceType == 'manual' &&
                        entry.sourceId == null &&
                        !entry.isReversal &&
                        (reverse || entry.status == 'draft');
                    return ListTile(
                      title:
                          Text('${entry.entryNumber} • ${entry.description}'),
                      subtitle: Text(
                          '${entry.status}   ${money(entry.totalDebit)} د.ل'),
                      onTap: () => context.push('/journal/${entry.id}'),
                      trailing: manual
                          ? TextButton(
                              onPressed: () =>
                                  _confirm(context, entry.id, reverse),
                              child: Text(reverse ? 'عكس' : 'اعتماد'),
                            )
                          : null,
                    );
                  });
            },
          ),
        ),
      );
}
