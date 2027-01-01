part of '../pages/stock_counts_page.dart';

class _CountDialog extends StatefulWidget {
  const _CountDialog();

  @override
  State<_CountDialog> createState() => _CountDialogState();
}

class _CountDialogState extends State<_CountDialog> {
  final number = TextEditingController(text: StockCountRules.nextNumber(DateTime.now()));
  DateTime date = DateTime.now();
  bool blind = false;
  bool freeze = false;

  @override
  void dispose() {
    number.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CountSetupCubit>();
    return BlocConsumer<CountSetupCubit, CountSetupState>(
      listener: (context, state) {
        if (state.created) Navigator.of(context).pop(true);
      },
      builder: (context, state) {
        final busy = state.saving || state.created;
        return PopScope(
          canPop: !state.saving,
          child: AlertDialog(
            title: const Text('إنشاء عملية جرد'),
            scrollable: true,
            content: SizedBox(
              width: 440,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: number,
                    enabled: !busy,
                    decoration: const InputDecoration(
                      labelText: 'رقم الجرد', prefixIcon: Icon(Icons.numbers),
                    ),
                  ),
                  const SizedBox(height: 16),
                  if (state.loading)
                    const LinearProgressIndicator()
                  else if (state.stores.isNotEmpty)
                    InputDecorator(
                      decoration: const InputDecoration(
                        labelText: 'المخزن', prefixIcon: Icon(Icons.warehouse_outlined),
                      ),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<int>(
                          isDense: true,
                          isExpanded: true,
                          hint: const Text('اختر المخزن'),
                          value: state.selected,
                          items: [
                            for (final store in state.stores)
                              DropdownMenuItem<int>(
                                value: store.id,
                                child: Text(
                                  store.isMain ? '${store.label} • رئيسي' : store.label,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                          ],
                          onChanged: busy || state.stores.length == 1 ? null : cubit.selectStore,
                        ),
                      ),
                    ),
                  if (state.error != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 10),
                      child: Text(state.error!, style: TextStyle(color: Theme.of(context).colorScheme.error)),
                    ),
                  if (!state.loading && state.stores.isEmpty)
                    TextButton.icon(
                      onPressed: cubit.load,
                      icon: const Icon(Icons.refresh),
                      label: const Text('تحديث المخازن'),
                    ),
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: const Icon(Icons.calendar_month),
                    title: const Text('تاريخ الجرد'),
                    subtitle: Text(DateFormat('yyyy/MM/dd').format(date)),
                    onTap: busy ? null : () async {
                      final selected = await showDatePicker(
                        context: context, initialDate: date,
                        firstDate: DateTime(2020), lastDate: DateTime(2100),
                      );
                      if (mounted && selected != null) setState(() => date = selected);
                    },
                  ),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('الجرد الأعمى'),
                    subtitle: const Text('إخفاء رصيد النظام أثناء العد'),
                    value: blind,
                    onChanged: busy ? null : (value) => setState(() => blind = value),
                  ),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('طلب تجميد المخزون'),
                    subtitle: const Text('أوقف البيع وحركات المخزون يدويًا أثناء الجرد'),
                    value: freeze,
                    onChanged: busy ? null : (value) => setState(() => freeze = value),
                  ),
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: busy ? null : () => Navigator.pop(context, false),
                child: const Text('إلغاء'),
              ),
              FilledButton.icon(
                onPressed: busy || state.selected == null ? null
                    : () => cubit.save(number.text, date, blind, freeze),
                icon: const Icon(Icons.add),
                label: Text(state.saving ? 'جارٍ الحفظ…' : 'إنشاء'),
              ),
            ],
          ),
        );
      },
    );
  }
}
