part of '../app_route.dart';

StatefulShellBranch _branchSales() => StatefulShellBranch(
      routes: [
        GoRoute(
          path: '/sales',
          name: AppRoutes.sales,
          builder: (context, state) => const SalesPage(),
          routes: [
            GoRoute(
              path: ':id',
              name: AppRoutes.saleDetails,
              builder: (context, state) {
                final saleId = _tryParsePositiveInt(
                  state.pathParameters['id'],
                );
                if (saleId == null) {
                  return const _InvalidRouteParameterPage();
                }

                return SaleDetailsPage(
                  saleId: saleId,
                );
              },
              routes: [
                GoRoute(
                  path: 'print',
                  name: AppRoutes.salePrint,
                  builder: (context, state) {
                    final saleId = _tryParsePositiveInt(
                      state.pathParameters['id'],
                    );
                    if (saleId == null) {
                      return const _InvalidRouteParameterPage();
                    }

                    return ReceiptPrintPreviewPage(
                      saleId: saleId,
                    );
                  },
                ),
              ],
            ),
          ],
        ),
      ],
    );
