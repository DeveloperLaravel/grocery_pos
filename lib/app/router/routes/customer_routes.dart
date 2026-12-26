part of '../app_route.dart';

StatefulShellBranch _branchCustomers() => StatefulShellBranch(
      routes: [
        GoRoute(
          path: '/customers',
          name: AppRoutes.customers,
          builder: (context, state) => BlocProvider(
            create: (_) => getIt<CustomerBloc>(),
            child: const CustomerPage(),
          ),
        ),
      ],
    );
