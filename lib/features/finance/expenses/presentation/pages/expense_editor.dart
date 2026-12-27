import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../app/di/injection.dart';
import '../../../expense_categories/presentation/bloc/expense_categories_bloc.dart';
import '../../../expense_categories/presentation/bloc/expense_categories_event.dart' show ExpenseCategoriesEvent;
import '../../../payment_methods/presentation/bloc/payment_methods_bloc.dart';
import '../../../payment_methods/presentation/bloc/payment_methods_event.dart' show PaymentMethodsEvent;
import '../../domain/entities/expense.dart';
import '../bloc/expenses_bloc.dart';
import '../bloc/expenses_event.dart';
import '../bloc/expenses_state.dart';

Future<void> editExpense(BuildContext context, int? userId, [Expense? expense]) {
  final bloc = context.read<ExpensesBloc>();
  return showDialog<void>(
    context: context,
    barrierDismissible: false,
    builder: (_) => MultiBlocProvider(
      providers: [
        BlocProvider.value(value: bloc),
        BlocProvider(create: (_) => getIt<ExpenseCategoriesBloc>()
          ..add(const ExpenseCategoriesEvent.started())),
        BlocProvider(create: (_) => getIt<PaymentMethodsBloc>()
          ..add(const PaymentMethodsEvent.watchAll())),
      ],
      child: _Editor(expense, userId),
    ),
  );
}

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
  late String status = original?.status ?? 'draft';
  bool submitted = false;

  double? get value {
    var raw = amount.trim().replaceAll('٫', '.');
    for (var i = 0; i < 10; i++) {
      raw = raw.replaceAll('٠١٢٣٤٥٦٧٨٩'[i], '$i');
    }
    if (!RegExp(r'^\d+(\.\d+)?$').hasMatch(raw)) return null;
    return double.tryParse(raw);
  }

  double get total => (value ?? 0) + (original?.taxAmount ?? 0) -
      (original?.discountAmount ?? 0);

  void save() {
    if (submitted || !form.currentState!.validate()) return;
    final now = DateTime.now();
    final old = original;
    final result = old == null
        ? Expense(
            expenseNumber: 'EXP-${now.microsecondsSinceEpoch}',
            expenseCategoryId: category!, paymentMethodId: method!,
            title: title.trim(), amount: value!, totalAmount: total,
            expenseDate: now, createdBy: widget.userId,
            status: status, paidAt: status == 'paid' ? now : null,
          )
        : old.copyWith(
            title: title.trim(), amount: value!, totalAmount: total,
            expenseCategoryId: category!, paymentMethodId: method!,
            status: status,
            paidAt: old.status == 'draft' && status == 'paid' ? now : old.paidAt,
            updatedBy: widget.userId, updatedAt: now,
          );
    setState(() => submitted = true);
    context.read<ExpensesBloc>().add(old == null
        ? ExpensesEvent.createExpense(expense: result)
        : ExpensesEvent.updateExpense(expense: result));
  }

  Widget choice(String label, Map<int, String> options, int? current,
      ValueChanged<int?> change) {
    return DropdownButtonFormField<int>(
      key: ValueKey('$label-${options.containsKey(current)}'),
      isExpanded: true,
      initialValue: options.containsKey(current) ? current : null,
      decoration: InputDecoration(labelText: label),
      items: [
        for (final entry in options.entries)
          DropdownMenuItem(value: entry.key, child: Text(entry.value,
            overflow: TextOverflow.ellipsis)),
      ],
      onChanged: change,
      validator: (id) => id == null || !options.containsKey(id) ? 'اختر $label' : null,
    );
  }

  @override
  Widget build(BuildContext context) {
    final categories = context.watch<ExpenseCategoriesBloc>().state;
    final methods = context.watch<PaymentMethodsBloc>().state;
    final groups = {for (final c in categories.categories)
      if (c.isActive || c.id == original?.expenseCategoryId) c.id: c.name};
    final payments = {for (final m in methods.methods)
      if (m.isActive || m.id == original?.paymentMethodId) m.id: m.name};
    final loading = methods.isLoading || categories.isLoading;
    final empty = groups.isEmpty || payments.isEmpty;
    return BlocConsumer<ExpensesBloc, ExpensesState>(
      listenWhen: (before, after) => submitted && before.isSaving && !after.isSaving,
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
              child: Form(key: form, child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (loading || submitted) const LinearProgressIndicator(),
                  if (empty && !loading)
                    Text(categories.errorMessage ?? methods.errorMessage ??
                      'أضف تصنيفًا وطريقة دفع نشطة من التبويبات أولًا.'),
                  TextFormField(
                    initialValue: title, maxLength: 150,
                    decoration: const InputDecoration(labelText: 'اسم المصروف'),
                    validator: (s) => (s ?? '').trim().isEmpty ? 'اكتب اسم المصروف' : null,
                    onChanged: (s) => title = s,
                  ),
                  choice('التصنيف', groups, category, (id) => category = id),
                  const SizedBox(height: 12),
                  choice('طريقة الدفع', payments, method, (id) => method = id),
                  const SizedBox(height: 12),
                  TextFormField(
                    initialValue: amount,
                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                    decoration: const InputDecoration(labelText: 'المبلغ بالدينار الليبي'),
                    onChanged: (s) => setState(() => amount = s),
                    validator: (_) => value == null || value! <= 0 ||
                        !total.isFinite || total <= 0 ? 'أدخل مبلغًا موجبًا صالحًا' : null,
                  ),
                  const SizedBox(height: 12),
                  if (original == null || original?.status == 'draft')
                    SwitchListTile(
                      title: const Text('تم الدفع'),
                      subtitle: Text(status == 'paid' ? 'سيُسجّل كمدفوع' : 'سيُحفظ كمسودة'),
                      value: status == 'paid',
                      onChanged: (v) => setState(() => status = v ? 'paid' : 'draft'),
                    ),
                  if (original != null)
                    Text('الضريبة ${original!.taxAmount} • الخصم ${original!.discountAmount}'),
                  if (total.isFinite && value != null)
                    Text('الإجمالي ${total.toStringAsFixed(3)} د.ل',
                      style: Theme.of(context).textTheme.titleMedium),
                  if (state.errorMessage != null)
                    Text(state.errorMessage!, style: TextStyle(color: Theme.of(context).colorScheme.error)),
                ],
              )),
            ),
          ),
          actions: [
            TextButton(onPressed: submitted ? null : () => Navigator.pop(context),
              child: const Text('إلغاء')),
            FilledButton.icon(
              onPressed: empty || loading || submitted || state.isSaving ? null : save,
              icon: const Icon(Icons.check), label: const Text('حفظ')),
          ],
        ),
      ),
    );
  }
}
