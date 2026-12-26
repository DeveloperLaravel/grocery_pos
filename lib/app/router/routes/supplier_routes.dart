part of '../app_route.dart';

StatefulShellBranch _branchSuppliers() => StatefulShellBranch(
  routes: [
    GoRoute(
      path: '/suppliers',
      name: AppRoutes.suppliers,
      builder: (context, state) => BlocProvider(
        create: (_) => getIt<SupplierBloc>(),
        child: const SupplierPage(),
      ),
      routes: [
        GoRoute(
          path: ':supplierId/products',
          name: AppRoutes.supplierProducts,
          builder: (context, state) {
            final supplierId = int.tryParse(
              state.pathParameters['supplierId'] ?? '',
            );
            if (supplierId == null || supplierId <= 0) {
              return const _InvalidRouteParameterPage();
            }

            return MultiBlocProvider(
              providers: [
                BlocProvider(create: (_) => getIt<SupplierProductsBloc>()),
                BlocProvider(
                  create: (_) =>
                      getIt<ProductsBloc>()..add(const WatchProducts()),
                ),
              ],
              child: SupplierProductsPage(supplierId: supplierId),
            );
          },
          routes: [
            GoRoute(
              path: 'add',
              name: AppRoutes.supplierProductAdd,
              builder: (context, state) {
                final supplierId = int.tryParse(
                  state.pathParameters['supplierId'] ?? '',
                );
                if (supplierId == null || supplierId <= 0) {
                  return const _InvalidRouteParameterPage();
                }

                return MultiBlocProvider(
                  providers: [
                    BlocProvider(create: (_) => getIt<SupplierProductsBloc>()),
                    BlocProvider(
                      create: (_) =>
                          getIt<ProductsBloc>()..add(const WatchProducts()),
                    ),
                  ],
                  child: SupplierProductFormPage(supplierId: supplierId),
                );
              },
            ),
            GoRoute(
              path: ':id',
              name: AppRoutes.supplierProductDetails,
              builder: (context, state) {
                final supplierId = int.tryParse(
                  state.pathParameters['supplierId'] ?? '',
                );
                final productId = int.tryParse(
                  state.pathParameters['id'] ?? '',
                );
                if (supplierId == null ||
                    supplierId <= 0 ||
                    productId == null ||
                    productId <= 0) {
                  return const _InvalidRouteParameterPage();
                }

                final extra = state.extra;
                return BlocProvider(
                  create: (_) => getIt<SupplierProductsBloc>(),
                  child: SupplierProductDetailsPage(
                    supplierId: supplierId,
                    productId: productId,
                    initialProduct: extra is SupplierProduct ? extra : null,
                  ),
                );
              },
              routes: [
                GoRoute(
                  path: 'edit',
                  name: AppRoutes.supplierProductEdit,
                  builder: (context, state) {
                    final supplierId = int.tryParse(
                      state.pathParameters['supplierId'] ?? '',
                    );
                    final extra = state.extra;
                    if (supplierId == null ||
                        supplierId <= 0 ||
                        extra is! SupplierProduct) {
                      return const _InvalidRouteParameterPage();
                    }

                    return MultiBlocProvider(
                      providers: [
                        BlocProvider(
                          create: (_) => getIt<SupplierProductsBloc>(),
                        ),
                        BlocProvider(
                          create: (_) =>
                              getIt<ProductsBloc>()..add(const WatchProducts()),
                        ),
                      ],
                      child: SupplierProductFormPage(
                        supplierId: supplierId,
                        product: extra,
                      ),
                    );
                  },
                ),
              ],
            ),
          ],
        ),
      ],
    ),
  ],
);
