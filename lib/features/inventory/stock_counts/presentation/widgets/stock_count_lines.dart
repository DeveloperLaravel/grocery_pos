part of '../pages/stock_counts_page.dart';

extension _StockCountLines on _StockCountsViewState {
  void _showCountDetails(BuildContext context, StockCount original) {
    final bloc = context.read<StockCountsBloc>();
    final names = bloc.productNames(original.id);
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      builder: (sheet) => FractionallySizedBox(
        heightFactor: 0.83,
        child: FutureBuilder<Map<int, String>>(
          future: names,
          builder: (_, snapshot) => BlocBuilder<StockCountsBloc, StockCountsState>(
            bloc: bloc,
            builder: (_, state) {
              final count = state.counts.firstWhere(
                (row) => row.id == original.id,
                orElse: () => original,
              );
              final blind = count.isBlindCount && count.isInProgress;
              return Column(children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(children: [
                    Expanded(child: Text(count.countNumber, style: Theme.of(sheet).textTheme.titleLarge)),
                    IconButton(onPressed: () => Navigator.pop(sheet), icon: const Icon(Icons.close)),
                  ]),
                ),
                if (state.isSaving) const LinearProgressIndicator(),
                if (state.hasError) Text(state.errorMessage!, style: TextStyle(color: Theme.of(sheet).colorScheme.error)),
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: count.items.length + 1,
                    itemBuilder: (ctx, index) {
                      if (index == 0) {
                        return Column(children: [
                          _DetailRow(label: 'المخزن', value: count.storeId.toString()),
                          _DetailRow(label: 'التاريخ', value: DateFormat('yyyy/MM/dd').format(count.countDate)),
                          _DetailRow(label: 'الحالة', value: _statusName(count.status)),
                          _DetailRow(label: 'تم العد / الإجمالي', value: '${count.countedItems} / ${count.totalItems}'),
                          _DetailRow(label: 'المتبقي', value: '${count.pendingItems}'),
                          if (!blind) _DetailRow(label: 'فائض / عجز', value: '${count.surplusItems} / ${count.shortageItems}'),
                          if (count.note?.isNotEmpty == true) Text(count.note!),
                          if (count.isDraft) const Text('ابدأ الجرد من قائمة البطاقة لتحميل الأصناف.'),
                          if (count.isInProgress) const Text('اضغط على الصنف لإدخال الكمية الفعلية.'),
                          const Divider(),
                        ]);
                      }
                      final line = count.items[index - 1];
                      final name = snapshot.data?[line.productId] ?? 'صنف رقم ${line.productId}';
                      final value = line.countedEnteredQuantity ?? line.countedQuantity;
                      return ListTile(
                        contentPadding: EdgeInsets.zero,
                        title: Text('$name  (#${line.productId})'),
                        subtitle: Text([
                          'العد: ${value ?? "لم يُعدّ"} ${line.unitName}',
                          if (!blind) 'رصيد النظام بالوحدة الأساسية: ${line.systemQuantity}',
                          if (!blind && line.isCounted) 'الفرق: ${line.differenceValue}',
                        ].join('\n')),
                        trailing: Icon(line.isCounted ? Icons.check_circle_outline : Icons.edit_outlined),
                        onTap: !count.isInProgress || state.isSaving ? null : () async {
                          final entered = await _quantity(sheet, name, line);
                          if (entered != null && sheet.mounted && !bloc.isClosed) {
                            bloc.recordQuantity(count, line, entered);
                          }
                        },
                      );
                    },
                  ),
                ),
              ]);
            },
          ),
        ),
      ),
    );
  }

  Future<double?> _quantity(BuildContext context, String name, StockCountItem item) {
    final form = GlobalKey<FormState>();
    double? entered;
    return showDialog<double>(
      context: context,
      builder: (dialog) => AlertDialog(
        title: Text(name),
        content: Form(
          key: form,
          child: TextFormField(
            initialValue: item.countedEnteredQuantity?.toString(),
            autofocus: true,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: InputDecoration(labelText: 'الكمية الفعلية (${item.unitName})'),
            validator: (text) {
              entered = StockCountRules.parseQuantity(text ?? '');
              return entered == null || !(entered! * item.conversionFactor).isFinite
                  ? 'أدخل كمية صحيحة تساوي صفرًا أو أكثر' : null;
            },
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(dialog), child: const Text('إلغاء')),
          FilledButton(
            onPressed: () {
              if (form.currentState!.validate()) Navigator.pop(dialog, entered);
            },
            child: const Text('حفظ'),
          ),
        ],
      ),
    );
  }
}
