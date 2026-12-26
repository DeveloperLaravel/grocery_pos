part of '../app_route.dart';

StatefulShellBranch _branchPurchaseOrders() => StatefulShellBranch(
      routes: [
        GoRoute(
          path: '/purchase-orders',
          name: AppRoutes.purchaseOrders,
          builder: (context, state) => BlocProvider(
            create: (_) => getIt<PurchaseOrderBloc>(),
            child: const PurchaseOrdersPage(),
          ),
          routes: [
            GoRoute(
              path: ':orderId/details',
              name: AppRoutes.purchaseOrderDetails,
              builder: (context, state) {
                final orderId = _tryParsePositiveInt(
                  state.pathParameters['orderId'],
                );
                final order = state.extra;
                if (orderId == null ||
                    order is! PurchaseOrder ||
                    order.id != orderId) {
                  return const _InvalidRouteParameterPage();
                }

                return BlocProvider(
                  create: (_) => getIt<PurchaseOrderBloc>(),
                  child: PurchaseOrderDetailsPage(order: order),
                );
              },
            ),
            GoRoute(
              path: ':orderId/receipts',
              name: AppRoutes.purchaseReceipts,
              builder: (context, state) {
                final orderId = _tryParsePositiveInt(
                  state.pathParameters['orderId'],
                );
                if (orderId == null) {
                  return const _InvalidRouteParameterPage();
                }

                return MultiBlocProvider(
                  providers: [
                    BlocProvider(
                      create: (_) => getIt<PurchaseOrderBloc>(),
                    ),
                    BlocProvider(
                      create: (_) => getIt<PurchaseReceiptBloc>(),
                    ),
                  ],
                  child: PurchaseReceiptPage(
                    purchaseOrderId: orderId,
                  ),
                );
              },
            ),
            GoRoute(
              path: ':orderId/payments',
              name: AppRoutes.purchasePayments,
              builder: (context, state) {
                final orderId = _tryParsePositiveInt(
                  state.pathParameters['orderId'],
                );
                if (orderId == null) {
                  return const _InvalidRouteParameterPage();
                }

                return BlocProvider(
                  create: (_) => getIt<PurchasePaymentBloc>()
                    ..add(
                      PurchasePaymentEvent.watchByOrder(
                        orderId: orderId,
                      ),
                    ),
                  child: PurchasePaymentPage(orderId: orderId),
                );
              },
            ),
          ],
        ),
      ],
    );
