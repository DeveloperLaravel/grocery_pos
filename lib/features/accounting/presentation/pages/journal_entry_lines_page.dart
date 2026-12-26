import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../app/di/injection.dart';
import '../bloc/journal_entry_lines_bloc.dart';
import '../bloc/journal_entry_lines_event.dart';
import '../bloc/journal_entry_lines_state.dart';

class JournalEntryLinesPage extends StatelessWidget {
  const JournalEntryLinesPage({super.key, required this.entryId});
  String money(int value) =>
      '${value ~/ 1000}.${(value % 1000).toString().padLeft(3, '0')}';
  final int entryId;

  @override
  Widget build(BuildContext context) => BlocProvider(
        create: (_) => getIt<JournalEntryLinesBloc>()
          ..add(JournalEntryLinesEvent.watch(entryId)),
        child: Scaffold(
          appBar: AppBar(title: const Text('بنود القيد')),
          body: BlocBuilder<JournalEntryLinesBloc, JournalEntryLinesState>(
            builder: (context, state) {
              if (state is JournalEntryLinesError) {
                return const Center(child: Text('تعذر عرض التفاصيل'));
              }
              if (state is! JournalEntryLinesLoaded) {
                return const Center(child: CircularProgressIndicator());
              }
              final debit =
                  state.lines.fold<int>(0, (s, line) => s + line.debitAmount);
              final credit =
                  state.lines.fold<int>(0, (s, line) => s + line.creditAmount);
              return ListView(children: [
                ListTile(
                    title: Text(debit == credit && debit > 0
                        ? 'متوازن'
                        : 'غير مكتمل أو غير متوازن'),
                    subtitle: Text(
                        'مدين ${money(debit)}   •   دائن ${money(credit)}')),
                for (final line in state.lines)
                  ListTile(
                      title: Text('حساب ${line.accountId}'),
                      subtitle:
                          Text(line.description ?? 'بند ${line.lineNumber}'),
                      trailing: Text(line.debitAmount > 0
                          ? 'مدين ${money(line.debitAmount)}'
                          : 'دائن ${money(line.creditAmount)}')),
              ]);
            },
          ),
        ),
      );
}
