part of '../app_route.dart';

StatefulShellBranch _branchStores() => StatefulShellBranch(
      routes: [
        GoRoute(
          path: '/stores',
          name: AppRoutes.stores,
          builder: (context, state) => BlocProvider(
            create: (_) => getIt<StoresBloc>(),
            child: const StoresPage(),
          ),
          routes: [
            GoRoute(
              path: ':storeId/stocks',
              name: AppRoutes.productStocks,
              builder: (context, state) {
                final storeId = int.tryParse(
                  state.pathParameters['storeId'] ?? '',
                );
                if (storeId == null || storeId <= 0) {
                  return const _InvalidRouteParameterPage();
                }

                final extra = state.extra;
                return BlocProvider(
                  create: (_) => getIt<ProductStocksBloc>(),
                  child: ProductStocksPage(
                    storeId: storeId,
                    storeName: extra is String ? extra : null,
                  ),
                );
              },
            ),
          ],
        ),
      ],
    );
