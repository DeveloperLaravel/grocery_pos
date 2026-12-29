import '../../domain/entities/expense_input.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../app/di/injection.dart';
import '../../../expense_categories/presentation/bloc/expense_categories_bloc.dart';
import '../../../expense_categories/presentation/bloc/expense_categories_event.dart'
    show ExpenseCategoriesEvent;
import '../../../payment_methods/presentation/bloc/payment_methods_bloc.dart';
import '../../../payment_methods/presentation/bloc/payment_methods_event.dart'
    show PaymentMethodsEvent;
import '../../domain/entities/expense.dart';
import '../bloc/expenses_bloc.dart';
import '../bloc/expenses_state.dart';

part '../widgets/expense_dialog.dart';

Future<void> editExpense(
  BuildContext context,
  int? userId, [
  Expense? expense,
]) {
  final bloc = context.read<ExpensesBloc>();
  return showDialog<void>(
    context: context,
    barrierDismissible: false,
    builder: (_) => MultiBlocProvider(
      providers: [
        BlocProvider.value(value: bloc),
        BlocProvider(
          create: (_) =>
              getIt<ExpenseCategoriesBloc>()
                ..add(const ExpenseCategoriesEvent.started()),
        ),
        BlocProvider(
          create: (_) =>
              getIt<PaymentMethodsBloc>()
                ..add(const PaymentMethodsEvent.watchAll()),
        ),
      ],
      child: _Editor(expense, userId),
    ),
  );
}
