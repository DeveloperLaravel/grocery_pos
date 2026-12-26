part of '../app_route.dart';

StatefulShellBranch _branchProducts() => StatefulShellBranch(
      routes: [
        GoRoute(
          path: '/products',
          name: AppRoutes.products,
          builder: (context, state) => BlocProvider(
            create: (_) => getIt<ProductsBloc>(),
            child: const ProductsPage(),
          ),
          routes: [
            GoRoute(
              path: 'barcodes',
              name: AppRoutes.barcodeProducts,
              builder: (context, state) => BlocProvider(
                create: (_) =>
                    getIt<ProductsBloc>()..add(const WatchProducts()),
                child: const BarcodeProductsPage(),
              ),
            ),
            GoRoute(
              path: 'add',
              name: AppRoutes.productAdd,
              builder: (context, state) => MultiBlocProvider(
                providers: [
                  BlocProvider(create: (_) => getIt<ProductsBloc>()),
                  BlocProvider(create: (_) => getIt<CategoryBloc>()),
                  BlocProvider(create: (_) => getIt<BrandBloc>()),
                ],
                child: const ProductFormPage(),
              ),
            ),
            GoRoute(
              path: 'categories',
              name: AppRoutes.categories,
              builder: (context, state) => BlocProvider(
                create: (_) => getIt<CategoryBloc>(),
                child: const CategoryPage(),
              ),
            ),
            GoRoute(
              path: 'brands',
              name: AppRoutes.brands,
              builder: (context, state) => BlocProvider(
                create: (_) => getIt<BrandBloc>(),
                child: BrandPage(
                  imageStorageService: getIt<ImageStorageService>(),
                ),
              ),
            ),
            GoRoute(
              path: ':id',
              name: AppRoutes.productDetails,
              builder: (context, state) {
                final productId = _tryParsePositiveInt(
                  state.pathParameters['id'],
                );
                if (productId == null) {
                  return const _InvalidRouteParameterPage();
                }

                return BlocProvider(
                  create: (_) => getIt<ProductsBloc>()
                    ..add(ProductsEvent.getById(id: productId)),
                  child: ProductDetailsPage(productId: productId),
                );
              },
              routes: [
                GoRoute(
                  path: 'edit',
                  name: AppRoutes.productEdit,
                  builder: (context, state) {
                    final productId = _tryParsePositiveInt(
                      state.pathParameters['id'],
                    );
                    if (productId == null) {
                      return const _InvalidRouteParameterPage();
                    }

                    return MultiBlocProvider(
                      providers: [
                        BlocProvider(
                          create: (_) => getIt<ProductsBloc>()
                            ..add(ProductsEvent.getById(id: productId)),
                        ),
                        BlocProvider(create: (_) => getIt<CategoryBloc>()),
                        BlocProvider(create: (_) => getIt<BrandBloc>()),
                      ],
                      child: ProductFormPage(productId: productId),
                    );
                  },
                ),
                GoRoute(
                  path: 'images',
                  name: AppRoutes.productImages,
                  builder: (context, state) {
                    final productId = _tryParsePositiveInt(
                      state.pathParameters['id'],
                    );
                    if (productId == null) {
                      return const _InvalidRouteParameterPage();
                    }

                    return ProductImagesPage(
                      productId: productId,
                      bloc: getIt<ProductImagesBloc>(),
                    );
                  },
                ),
                GoRoute(
                  path: 'units',
                  name: AppRoutes.productUnits,
                  builder: (context, state) {
                    final productId = _tryParsePositiveInt(
                      state.pathParameters['id'],
                    );
                    final extra = state.extra;
                    if (productId == null) {
                      return const _InvalidRouteParameterPage();
                    }

                    return ProductUnitsPage(
                      productId: productId,
                      productName: extra is String ? extra : '',
                      bloc: getIt<ProductUnitsBloc>(),
                    );
                  },
                ),
                GoRoute(
                  path: 'barcodes',
                  name: AppRoutes.productBarcodes,
                  builder: (context, state) {
                    final productId = _tryParsePositiveInt(
                      state.pathParameters['id'],
                    );
                    if (productId == null) {
                      return const _InvalidRouteParameterPage();
                    }

                    final extra = state.extra;
                    return BlocProvider(
                      create: (_) => getIt<ProductBarcodesBloc>(),
                      child: ProductBarcodesPage(
                        productId: productId,
                        productName: extra is String ? extra : null,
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
