part of '../pages/expense_editor.dart';

class _Editor extends StatefulWidget {
  final Expense? original;
  final int? userId;
  const _Editor(this.original, this.userId);

  @override
  State<_Editor> createState() => _EditorState();
}

class _EditorState extends State<_Editor> {
  final form = GlobalKey<FormState>();
  late final original = widget.original;
  late String title = original?.title ?? '';
  late String amount = original?.amount.toString() ?? '';
  late int? category = original?.expenseCategoryId;
  late int? method = original?.paymentMethodId;
  late bool paid = original?.status == 'paid';
  bool submitted = false;

  ExpenseInput get input => ExpenseInput(original, amount);
  void save() {
    if (submitted || !form.currentState!.validate()) return;
    setState(() => submitted = true);
    context.read<ExpensesBloc>().submitExpense(
      input,
      title,
      category!,
      method!,
      paid,
      widget.userId,
    );
  }

  Widget choice(
    String label,
    Map<int, String> options,
    int? current,
    ValueChanged<int?> change,
  ) {
    return DropdownButtonFormField<int>(
      key: ValueKey('$label-${options.containsKey(current)}'),
      isExpanded: true,
      initialValue: options.containsKey(current) ? current : null,
      decoration: InputDecoration(labelText: label),
      items: [
        for (final entry in options.entries)
          DropdownMenuItem(
            value: entry.key,
            child: Text(entry.value, overflow: TextOverflow.ellipsis),
          ),
      ],
      onChanged: change,
      validator: (id) =>
          id == null || !options.containsKey(id) ? 'اختر $label' : null,
    );
  }

  @override
  Widget build(BuildContext context) {
    final categories = context.watch<ExpenseCategoriesBloc>().state;
    final methods = context.watch<PaymentMethodsBloc>().state;
    final groups = categories.optionsFor(original?.expenseCategoryId);
    final payments = methods.optionsFor(original?.paymentMethodId);
    final loading = methods.isLoading || categories.isLoading;
    final empty = groups.isEmpty || payments.isEmpty;
    return BlocConsumer<ExpensesBloc, ExpensesState>(
      listenWhen: (before, after) =>
          submitted && before.isSaving && !after.isSaving,
      listener: (context, state) {
        if (state.successMessage != null) {
          Navigator.pop(context);
        } else {
          setState(() => submitted = false);
        }
      },
      builder: (context, state) => PopScope(
        canPop: !submitted,
        child: AlertDialog(
          scrollable: true,
          title: Text(original == null ? 'إضافة مصروف' : 'تعديل المصروف'),
          content: SizedBox(
            width: 400,
            child: AbsorbPointer(
              absorbing: submitted,
              child: Form(
                key: form,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (loading || submitted) const LinearProgressIndicator(),
                    if (empty && !loading)
                      Text(
                        categories.errorMessage ??
                            methods.errorMessage ??
                            'أضف تصنيفًا وطريقة دفع نشطة من التبويبات أولًا.',
                      ),
                    TextFormField(
                      initialValue: title,
                      maxLength: 150,
                      decoration: const InputDecoration(
                        labelText: 'اسم المصروف',
                      ),
                      validator: (s) =>
                          (s ?? '').trim().isEmpty ? 'اكتب اسم المصروف' : null,
                      onChanged: (s) => title = s,
                    ),
                    choice('التصنيف', groups, category, (id) => category = id),
                    const SizedBox(height: 12),
                    choice(
                      'طريقة الدفع',
                      payments,
                      method,
                      (id) => method = id,
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      initialValue: amount,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      decoration: const InputDecoration(
                        labelText: 'المبلغ بالدينار الليبي',
                      ),
                      onChanged: (s) => setState(() => amount = s),
                      validator: (_) => input.error,
                    ),
                    const SizedBox(height: 12),
                    if (original == null || original?.status == 'draft')
                      SwitchListTile(
                        title: const Text('تم الدفع'),
                        subtitle: Text(
                          paid ? 'سيُسجّل كمدفوع' : 'سيُحفظ كمسودة',
                        ),
                        value: paid,
                        onChanged: (v) => setState(() => paid = v),
                      ),
                    if (original != null)
                      Text(
                        'الضريبة ${original!.taxAmount} • الخصم ${original!.discountAmount}',
                      ),
                    if (input.error == null)
                      Text(
                        'الإجمالي ${input.total.toStringAsFixed(3)} د.ل',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                    if (state.errorMessage != null)
                      Text(
                        state.errorMessage!,
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.error,
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: submitted ? null : () => Navigator.pop(context),
              child: const Text('إلغاء'),
            ),
            FilledButton.icon(
              onPressed: empty || loading || submitted || state.isSaving
                  ? null
                  : save,
              icon: const Icon(Icons.check),
              label: const Text('حفظ'),
            ),
          ],
        ),
      ),
    );
  }
}
