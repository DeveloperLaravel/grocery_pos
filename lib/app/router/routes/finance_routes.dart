part of '../app_route.dart';

StatefulShellBranch _branchExpenseCategories() => StatefulShellBranch(
      routes: [
        GoRoute(
          path: '/expense-categories',
          name: AppRoutes.expenseCategories,
          builder: (context, state) => BlocProvider(
            create: (_) => getIt<ExpenseCategoriesBloc>()
              ..add(const ExpenseCategoriesEvent.started()),
            child: const ExpenseCategoriesPage(),
          ),
          routes: [
            GoRoute(
              path: 'add',
              name: AppRoutes.expenseCategoryAdd,
              builder: (context, state) => BlocProvider(
                create: (_) => getIt<ExpenseCategoriesBloc>(),
                child: const ExpenseCategoryFormPage(),
              ),
            ),
            GoRoute(
              path: ':categoryId',
              name: AppRoutes.expenseCategoryDetails,
              builder: (context, state) {
                final categoryId = _tryParsePositiveInt(
                  state.pathParameters['categoryId'],
                );
                if (categoryId == null) {
                  return const _InvalidRouteParameterPage();
                }

                return BlocProvider(
                  create: (_) => getIt<ExpenseCategoriesBloc>()
                    ..add(
                      const ExpenseCategoriesEvent.watchCategories(),
                    ),
                  child: ExpenseCategoryDetailsPage(
                    categoryId: categoryId,
                  ),
                );
              },
              routes: [
                GoRoute(
                  path: 'edit',
                  name: AppRoutes.expenseCategoryEdit,
                  builder: (context, state) {
                    final categoryId = _tryParsePositiveInt(
                      state.pathParameters['categoryId'],
                    );
                    if (categoryId == null) {
                      return const _InvalidRouteParameterPage();
                    }

                    final extra = state.extra;
                    return BlocProvider(
                      create: (_) => getIt<ExpenseCategoriesBloc>(),
                      child: ExpenseCategoryFormPage(
                        category: extra is ExpenseCategory ? extra : null,
                        categoryId: categoryId,
                      ),
                    );
                  },
                ),
              ],
            ),
          ],
        ),
      ],
    );

StatefulShellBranch _branchExpenses() => StatefulShellBranch(routes: [
      GoRoute(
        path: '/expenses',
        name: AppRoutes.expenses,
        builder: (context, state) => BlocProvider(
          create: (_) => getIt<ExpensesBloc>(),
          child: const ExpensesPage(),
        ),
      ),
    ]);

StatefulShellBranch _branchPaymentMethods() => StatefulShellBranch(routes: [
      GoRoute(
        path: '/payment-methods',
        name: AppRoutes.paymentMethods,
        builder: (context, state) => const PaymentMethodsPage(),
      ),
    ]);
