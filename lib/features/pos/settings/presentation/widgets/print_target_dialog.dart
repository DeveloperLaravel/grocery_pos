import 'package:go_router/go_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../terminals/domain/entities/pos_terminal.dart';
import '../bloc/print_target_bloc.dart';

class PrintTargetDialog extends StatelessWidget {
  final PrintTargetState state;
  final ValueChanged<PosTerminal> onSelect;
  const PrintTargetDialog({
    super.key,
    required this.state,
    required this.onSelect,
  });
  @override
  Widget build(BuildContext context) {
    final state = this.state;
    final choices = state is TargetsReady
        ? state.targets.choices
        : const <PosTerminal>[];
    final busy = state is FindingTerminal;
    return AlertDialog(
      title: const Text('إعدادات الطباعة'),
      content: SizedBox(
        width: 420,
        child: busy
            ? const LinearProgressIndicator()
            : state is LookupFailed
            ? const Text('تعذّر جلب أجهزة الكاشير.')
            : choices.isEmpty
            ? const Text(
                'لا توجد أجهزة نشطة. أضف جهازًا أو فعّله من نقطة البيع.',
              )
            : SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('اختر جهاز الكاشير'),
                    for (final row in choices)
                      Material(
                        type: MaterialType.transparency,
                        child: ListTile(
                          leading: Icon(
                            Icons.print_outlined,
                            color: Theme.of(context).colorScheme.primary,
                          ),
                          title: Text(row.name),
                          subtitle: Text(
                            '${row.terminalCode} • متجر ${row.storeId}',
                          ),
                          onTap: () => onSelect(row),
                        ),
                      ),
                  ],
                ),
              ),
      ),
      actions: [
        if (!busy && choices.isEmpty)
          TextButton(
            onPressed: () =>
                context.read<PrintTargetBloc>().add(PrintRequest.load),
            child: const Text('إعادة المحاولة'),
          ),
        TextButton(
          onPressed: () =>
              context.canPop() ? context.pop() : context.go('/settings'),
          child: const Text('إلغاء'),
        ),
      ],
    );
  }
}
