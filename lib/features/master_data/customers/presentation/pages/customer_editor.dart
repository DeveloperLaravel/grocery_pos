import 'package:flutter_bloc/flutter_bloc.dart';
import '../customer/editor_models.dart';
import '../customer/customer_editor_bloc.dart';
import 'package:flutter/material.dart';
import 'package:grocery_pos/app/di/injection.dart';

import 'package:grocery_pos/core/utils/checkout_totals.dart';
import '../../domain/entities/customer.dart';

Future<int?> editCustomer(BuildContext context, [Customer? customer]) async {
  final name = TextEditingController(text: customer?.name);
  final phone = TextEditingController(text: customer?.phone);
  final limit = TextEditingController(
    text: customer?.creditLimit.toStringAsFixed(3),
  );
  var credit = customer?.allowCredit ?? false;

  return showDialog<int>(
    context: context,
    barrierDismissible: false,
    builder: (ctx) => BlocProvider(
      create: (_) => getIt<CustomerEditorBloc>(),
      child: BlocConsumer<CustomerEditorBloc, CustomerEditorState>(
        listener: (context, state) {
          if (state.savedId != null) Navigator.pop(ctx, state.savedId);
        },
        builder: (context, state) {
          final busy = state.busy, error = state.error;
          return StatefulBuilder(
            builder: (context, refresh) => PopScope(
              canPop: !busy,
              child: AlertDialog(
                scrollable: true,
                title: Text(customer == null ? 'عميل جديد' : 'حساب العميل'),
                content: SizedBox(
                  width: 400,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (customer != null)
                        Text(
                          'الرصيد الحالي • ${balanceText((customer.currentBalance * 1000).round())} د.ل',
                        ),
                      TextField(
                        controller: name,
                        maxLength: 150,
                        decoration: const InputDecoration(
                          labelText: 'اسم العميل',
                        ),
                      ),
                      TextField(
                        controller: phone,
                        maxLength: 30,
                        keyboardType: TextInputType.phone,
                        decoration: const InputDecoration(labelText: 'الهاتف'),
                      ),
                      SwitchListTile(
                        contentPadding: EdgeInsets.zero,
                        title: const Text('السماح بالدين'),
                        value: credit,
                        onChanged: busy
                            ? null
                            : (v) => refresh(() => credit = v),
                      ),
                      if (credit)
                        TextField(
                          controller: limit,
                          keyboardType: const TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                          decoration: const InputDecoration(
                            labelText: 'أقصى دين بالدينار',
                            helperText:
                                'يشمل الدين السابق وجميع الفواتير الجديدة',
                          ),
                        ),
                      if (error != null)
                        Text(
                          error,
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.error,
                          ),
                        ),
                    ],
                  ),
                ),
                actions: [
                  TextButton(
                    onPressed: busy ? null : () => Navigator.pop(ctx),
                    child: const Text('إلغاء'),
                  ),
                  FilledButton(
                    onPressed: busy
                        ? null
                        : () => context.read<CustomerEditorBloc>().add(
                            SaveCustomerProfile(
                              id: customer?.id,
                              name: name.text,
                              phone: phone.text,
                              credit: credit,
                              limit: limit.text,
                            ),
                          ),
                    child: const Text('حفظ'),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    ),
  );
}
