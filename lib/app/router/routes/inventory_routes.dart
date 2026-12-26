part of '../app_route.dart';

StatefulShellBranch _branchInventory() => StatefulShellBranch(
      routes: [
        GoRoute(
          path: '/inventory',
          name: AppRoutes.inventory,
          builder: (context, state) {
            return BlocProvider(
              create: (_) => getIt<StockMovementsBloc>(),
              child: const StockMovementsPage(),
            );
          },
          routes: [
            GoRoute(
              path: 'movements',
              name: AppRoutes.stockMovements,
              builder: (context, state) {
                return BlocProvider(
                  create: (_) => getIt<StockMovementsBloc>(),
                  child: const StockMovementsPage(),
                );
              },
            ),
            GoRoute(
              path: 'transfers',
              name: AppRoutes.stockTransfers,
              builder: (context, state) {
                return const StockTransfersPage();
              },
            ),
            GoRoute(
              path: 'low-stock',
              name: AppRoutes.lowStock,
              builder: (context, state) => BlocProvider(
                create: (_) => getIt<ProductStocksBloc>(),
                child: const LowStockPage(),
              ),
            ),
            GoRoute(
              path: 'counts',
              name: AppRoutes.stockCounts,
              builder: (context, state) => const StockCountsPage(),
            ),
            GoRoute(
              path: 'adjustments',
              name: AppRoutes.stockAdjustments,
              builder: (context, state) => const StockAdjustmentsPage(),
            ),
          ],
        ),
      ],
    );
