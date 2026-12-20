import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

// Navigation
import '../../features/finance/expenses/presentation/bloc/expenses_bloc.dart';
import '../../features/finance/expenses/presentation/pages/expenses_page.dart';
import '../../features/home/presentation/pages/home_page.dart';
import '../../features/inventory/product_stocks/presentation/pages/product_stores_page.dart';
import '../../features/inventory/product_stocks/presentation/bloc/product_stocks_bloc.dart';
import '../../features/inventory/product_stocks/presentation/pages/low_stock_page.dart';
import '../../features/inventory/stock_counts/presentation/pages/stock_counts_page.dart';
import '../../features/inventory/stock_adjustments/presentation/pages/stock_adjustments_page.dart';
import '../../features/inventory/stock_movements/presentation/bloc/stock_movements_bloc.dart';
import '../../features/inventory/stock_movements/presentation/pages/stock_movements_page.dart';
import '../../features/inventory/stock_transfers/presentation/pages/stock_transfers_page.dart';
import '../../features/master_data/barcodes/presentation/bloc/product_barcodes_bloc.dart';
import '../../features/master_data/products/product_images/presentation/bloc/product_images_bloc.dart';
import '../../features/master_data/products/product_images/presentation/pages/product_images_page.dart';
import '../../features/master_data/products/product_units/presentation/bloc/product_units_bloc.dart';
import '../../features/master_data/products/product_units/presentation/pages/product_units_pages.dart';
import '../../features/pos/cash_movements/presentation/bloc/cash_movements_bloc.dart';
import '../../features/pos/cash_movements/presentation/bloc/cash_movements_event.dart';
import '../../features/pos/cash_movements/presentation/pages/add_cash_movement_page.dart';
import '../../features/pos/cash_movements/presentation/pages/cash_movement_details_page.dart';
import '../../features/pos/cash_movements/presentation/pages/cash_movements_page.dart';
import '../../features/pos/cash_registers/presentation/bloc/cash_registers_bloc.dart';
import '../../features/pos/cash_registers/presentation/pages/cash_registers_page.dart';
import '../../features/pos/cash_movements/domain/entities/cash_movement_filter.dart';
import '../../features/pos/cashier_shifts/presentation/bloc/cashier_shifts_bloc.dart';
import '../../features/pos/cashier_shifts/presentation/bloc/cashier_shifts_event.dart';
import '../../features/pos/cashier_shifts/presentation/pages/cashier_shifts_page.dart';
import '../../features/pos/held_sales/presentation/bloc/pos_held_sales_bloc.dart';
import '../../features/pos/held_sales/presentation/pages/pos_held_sale_details_page.dart';
import '../../features/pos/held_sales/presentation/pages/pos_held_sales_pages.dart';
import '../../features/master_data/brands/presentation/brand/brand_bloc.dart';
import '../../features/master_data/brands/presentation/pages/brand_page.dart';
import '../../features/master_data/categories/presentation/bloc/category_bloc.dart';
import '../../features/master_data/categories/presentation/pages/category_page.dart';
import '../../features/master_data/customers/presentation/customer/customer_bloc.dart';
import '../../features/master_data/customers/presentation/pages/customer_page.dart';
import '../../features/master_data/products/presentation/bloc/products_bloc.dart';
import '../../features/master_data/products/presentation/bloc/products_event.dart';
import '../../features/master_data/barcodes/presentation/pages/product_barcodes_page.dart';
import '../../features/master_data/products/presentation/pages/product_details_page.dart';
import '../../features/master_data/products/presentation/pages/product_form_page.dart';
import '../../features/master_data/products/presentation/pages/products_page.dart';
import '../../features/master_data/suppliers/presentation/bloc/supplier_bloc.dart';
import '../../features/master_data/suppliers/presentation/pages/supplier_page.dart';
import '../../features/pos/terminals/presentation/bloc/pos_terminals_bloc.dart';
import '../../features/pos/terminals/presentation/pages/pos_terminals_pages.dart';
import '../../features/pos/terminals/domain/entities/pos_terminal.dart';
import '../../features/pos/terminals/presentation/pages/pos_terminal_details_page.dart';
import '../../features/pos/settings/presentation/pages/pos_settings_pages.dart';
import '../../features/purchases/purchase_orders/domain/enums/purchase_order.dart';
import '../../features/purchases/supplier_products/domain/entities/supplier_product.dart';
import '../../features/purchases/supplier_products/presentation/bloc/supplier_products_bloc.dart';
import '../../features/purchases/supplier_products/presentation/pages/supplier_product_details_page.dart';
import '../../features/purchases/supplier_products/presentation/pages/supplier_product_form_page.dart';
import '../../features/purchases/supplier_products/presentation/pages/supplier_products_page.dart';
import '../../features/purchases/purchase_orders/presentation/bloc/purchase_order_bloc.dart';
import '../../features/purchases/purchase_orders/presentation/pages/purchase_orders_pages.dart';
import '../../features/purchases/purchase_receipts/presentation/bloc/purchase_receipt_bloc.dart';
import '../../features/purchases/purchase_receipts/presentation/pages/purchase_receipts_pages.dart';
import '../../features/purchases/purchase_payments/presentation/bloc/purchase_payment_bloc.dart';
import '../../features/purchases/purchase_payments/presentation/bloc/purchase_payment_event.dart';
import '../../features/purchases/purchase_payments/presentation/pages/purchase_payment_page.dart';
import '../../features/returns/presentation/pages/returns_page.dart';
import '../di/injection.dart';
import '../../core/services/image_storage_service.dart';
import '../../core/widgets/main_shell_page.dart';
import 'app_routes.dart';
import '../../features/sales/presentation/pages/receipt_print_preview_page.dart';
// Home

// POS

// Inventory
import '../../features/inventory/stores/presentation/pages/stores_page.dart';
import '../../features/inventory/stores/presentation/bloc/stores_bloc.dart';

// Sales
import '../../features/sales/presentation/pages/sales_page.dart';
import '../../features/sales/presentation/pages/sale_details_page.dart';
import '../../features/backup/backup.dart';
import '../../features/licensing/presentation/pages/license_activation_page.dart';
import '../../features/licensing/presentation/pages/license_status_page.dart';
import '../../features/finance/payment_methods/presentation/pages/payment_methods_page.dart';
import '../../features/finance/expense_categories/domain/entities/expense_category.dart';
import '../../features/finance/expense_categories/presentation/bloc/expense_categories_bloc.dart';
import '../../features/finance/expense_categories/presentation/bloc/expense_categories_event.dart';
import '../../features/finance/expense_categories/presentation/pages/expense_categories_page.dart';
import '../../features/finance/expense_categories/presentation/pages/expense_category_details_page.dart';
import '../../features/finance/expense_categories/presentation/pages/expense_category_form_page.dart';

// Reports

// Settings

class AppRouter {
  AppRouter._();
  static final GoRouter router = GoRouter(
    initialLocation: '/home',
    debugLogDiagnostics: true,

    routes: [
      // =========================================
      // Main Shell
      // =========================================

      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return MainShellPage(
            navigationShell: navigationShell,
          );
        },
        branches: [
          // =====================================
          // 0 - Home
          // =====================================

          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/home',
                name: AppRoutes.home,
                builder: (context, state) => const HomePage(),
              ),
            ],
          ),

          // 1 - Point of sale
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/pos',
                name: AppRoutes.pos,
                builder: (context, state) => BlocProvider(
                  create: (_) => getIt<PosTerminalsBloc>(),
                  child: const PosTerminalsPage(),
                ),
                routes: [
                  GoRoute(
                    path: 'cash-movements',
                    name: AppRoutes.cashMovements,
                    builder: (context, state) {
                      final extra = state.extra;
                      final shiftId = extra is Map && extra['shiftId'] is int
                          ? extra['shiftId'] as int
                          : null;
                      final registerId =
                          extra is Map && extra['registerId'] is int
                              ? extra['registerId'] as int
                              : null;
                      final filter = shiftId != null &&
                              shiftId > 0 &&
                              registerId != null &&
                              registerId > 0
                          ? CashMovementFilter(
                              shiftId: shiftId,
                              registerId: registerId,
                            )
                          : const CashMovementFilter();

                      return BlocProvider(
                        create: (_) => getIt<CashMovementsBloc>()
                          ..add(CashMovementsEvent.watch(filter: filter)),
                        child: CashMovementsPage(
                          shiftId: filter.shiftId,
                          registerId: filter.registerId,
                        ),
                      );
                    },
                    routes: [
                      GoRoute(
                        path: 'add',
                        name: AppRoutes.addCashMovement,
                        builder: (context, state) {
                          final extra = state.extra;
                          if (extra is! Map ||
                              extra['shiftId'] is! int ||
                              extra['registerId'] is! int ||
                              (extra['shiftId'] as int) <= 0 ||
                              (extra['registerId'] as int) <= 0) {
                            return const Scaffold(
                              body: Center(
                                child: Text(
                                  'بيانات الوردية والصندوق غير متوفرة',
                                ),
                              ),
                            );
                          }

                          return BlocProvider(
                            create: (_) => getIt<CashMovementsBloc>(),
                            child: AddCashMovementPage(
                              shiftId: extra['shiftId'] as int,
                              registerId: extra['registerId'] as int,
                            ),
                          );
                        },
                      ),
                      GoRoute(
                        path: ':id',
                        name: AppRoutes.cashMovementDetails,
                        builder: (context, state) {
                          final id = _tryParsePositiveInt(
                            state.pathParameters['id'],
                          );
                          if (id == null) {
                            return const _InvalidRouteParameterPage();
                          }

                          return BlocProvider(
                            create: (_) => getIt<CashMovementsBloc>()
                              ..add(CashMovementsEvent.getById(id: id)),
                            child: CashMovementDetailsPage(movementId: id),
                          );
                        },
                      ),
                    ],
                  ),
                  GoRoute(
                    path: 'cashier-shifts',
                    name: AppRoutes.cashierShifts,
                    builder: (context, state) => BlocProvider(
                      create: (_) => getIt<CashierShiftsBloc>()
                        ..add(const CashierShiftsEvent.watch()),
                      child: const CashierShiftsPage(),
                    ),
                  ),
                  GoRoute(
                    path: 'terminals/:id',
                    name: AppRoutes.posTerminalDetails,
                    builder: (context, state) {
                      final id = _tryParsePositiveInt(
                        state.pathParameters['id'],
                      );
                      final terminal = state.extra;
                      if (id == null ||
                          terminal is! PosTerminal ||
                          terminal.id != id) {
                        return const _InvalidRouteParameterPage();
                      }

                      return PosTerminalDetailsPage(
                        terminal: terminal,
                        onEdit: () => context.pop(true),
                      );
                    },
                  ),
                  GoRoute(
                    path: 'held-sales/:terminalId/:registerId/:cashierId',
                    name: AppRoutes.posHeldSales,
                    builder: (context, state) {
                      final terminalId = _tryParsePositiveInt(
                        state.pathParameters['terminalId'],
                      );
                      final registerId = _tryParsePositiveInt(
                        state.pathParameters['registerId'],
                      );
                      final cashierId = _tryParsePositiveInt(
                        state.pathParameters['cashierId'],
                      );
                      if (terminalId == null ||
                          registerId == null ||
                          cashierId == null) {
                        return const _InvalidRouteParameterPage();
                      }

                      return BlocProvider(
                        create: (_) => getIt<PosHeldSalesBloc>(),
                        child: PosHeldSalesPage(
                          terminalId: terminalId,
                          registerId: registerId,
                          cashierId: cashierId,
                        ),
                      );
                    },
                  ),
                  GoRoute(
                    path:
                        'held-sales/:terminalId/:registerId/:cashierId/:heldSaleId',
                    name: AppRoutes.posHeldSaleDetails,
                    builder: (context, state) {
                      final terminalId = _tryParsePositiveInt(
                        state.pathParameters['terminalId'],
                      );
                      final registerId = _tryParsePositiveInt(
                        state.pathParameters['registerId'],
                      );
                      final cashierId = _tryParsePositiveInt(
                        state.pathParameters['cashierId'],
                      );
                      final heldSaleId = _tryParsePositiveInt(
                        state.pathParameters['heldSaleId'],
                      );
                      if (terminalId == null ||
                          registerId == null ||
                          cashierId == null ||
                          heldSaleId == null) {
                        return const _InvalidRouteParameterPage();
                      }

                      return BlocProvider(
                        create: (_) => getIt<PosHeldSalesBloc>(),
                        child: PosHeldSaleDetailsPage(
                          heldSaleId: heldSaleId,
                        ),
                      );
                    },
                  ),
                  GoRoute(
                    path: 'settings/:terminalId/:storeId',
                    name: AppRoutes.posSettings,
                    builder: (context, state) {
                      final terminalId = _tryParsePositiveInt(
                        state.pathParameters['terminalId'],
                      );
                      final storeId = _tryParsePositiveInt(
                        state.pathParameters['storeId'],
                      );
                      if (terminalId == null || storeId == null) {
                        return const _InvalidRouteParameterPage();
                      }

                      return PosSettingsPage(
                        terminalId: terminalId,
                        storeId: storeId,
                      );
                    },
                  ),
                  GoRoute(
                    path:
                        'stores/:storeId/terminals/:terminalId/cash-registers',
                    name: AppRoutes.cashRegisters,
                    builder: (context, state) {
                      final storeId = _tryParsePositiveInt(
                        state.pathParameters['storeId'],
                      );
                      final terminalId = _tryParsePositiveInt(
                        state.pathParameters['terminalId'],
                      );
                      if (storeId == null || terminalId == null) {
                        return const _InvalidRouteParameterPage();
                      }

                      return BlocProvider(
                        create: (_) => getIt<CashRegistersBloc>(),
                        child: CashRegistersPage(
                          storeId: storeId,
                          terminalId: terminalId,
                        ),
                      );
                    },
                  ),
                ],
              ),
            ],
          ),

          StatefulShellBranch(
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
          ),
          // =====================================
          // 3 - Products
          // =====================================

          StatefulShellBranch(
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
                              BlocProvider(
                                  create: (_) => getIt<CategoryBloc>()),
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
          ),
          StatefulShellBranch(routes: [
            GoRoute(
              path: '/payment-methods',
              name: AppRoutes.paymentMethods,
              builder: (context, state) => const PaymentMethodsPage(),
            ),
          ]),

          StatefulShellBranch(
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
          ),

          StatefulShellBranch(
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
                          BlocProvider(
                            create: (_) => getIt<SupplierProductsBloc>(),
                          ),
                          BlocProvider(
                            create: (_) => getIt<ProductsBloc>()
                              ..add(const LoadProducts()),
                          ),
                        ],
                        child: SupplierProductsPage(
                          supplierId: supplierId,
                        ),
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
                              BlocProvider(
                                create: (_) => getIt<SupplierProductsBloc>(),
                              ),
                              BlocProvider(
                                create: (_) => getIt<ProductsBloc>()
                                  ..add(const LoadProducts()),
                              ),
                            ],
                            child: SupplierProductFormPage(
                              supplierId: supplierId,
                            ),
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
                              initialProduct:
                                  extra is SupplierProduct ? extra : null,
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
                                    create: (_) =>
                                        getIt<SupplierProductsBloc>(),
                                  ),
                                  BlocProvider(
                                    create: (_) => getIt<ProductsBloc>()
                                      ..add(const LoadProducts()),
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
          ),
          StatefulShellBranch(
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
          ),

          // =====================================
          // 6 - Inventory
          // =====================================

          // =====================================
// 6 - Inventory
// =====================================

          StatefulShellBranch(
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
          ),

          // =====================================
          // 8 - Sales
          // =====================================

          StatefulShellBranch(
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
          ),

          StatefulShellBranch(routes: [
            GoRoute(
              path: '/expenses',
              name: AppRoutes.expenses,
              builder: (context, state) => BlocProvider(
                create: (_) => getIt<ExpensesBloc>(),
                child: const ExpensesPage(),
              ),
            ),
          ]),
          StatefulShellBranch(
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
          ),
        ],
      ),

      // =========================================
      // Pages Outside Main Shell
      // =========================================

      GoRoute(
        path: '/pos-terminals',
        name: AppRoutes.posTerminals,
        redirect: (context, state) => '/pos',
      ),
      GoRoute(
        path: '/reports',
        name: AppRoutes.reports,
        builder: (context, state) =>
            const _FeatureUnavailablePage(title: 'التقارير'),
      ),
      GoRoute(
        path: '/settings',
        name: AppRoutes.settings,
        builder: (context, state) =>
            const _FeatureUnavailablePage(title: 'الإعدادات'),
      ),
      GoRoute(
        path: '/backup',
        name: AppRoutes.backup,
        builder: (context, state) => const BackupPage(),
      ),
      GoRoute(
        path: '/license/activate',
        name: AppRoutes.licenseActivation,
        builder: (context, state) => const LicenseActivationPage(),
      ),
      GoRoute(
        path: '/license/status',
        name: AppRoutes.licenseStatus,
        builder: (context, state) => const LicenseStatusPage(),
      ),
      GoRoute(
        path: '/returns',
        name: AppRoutes.returns,
        builder: (context, state) => const ReturnsPage(),
      ),
    ],

    // =========================================
    // Error Page
    // =========================================

    errorBuilder: (context, state) {
      return Scaffold(
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.error_outline_rounded,
                  size: 60,
                  color: Colors.red,
                ),
                const SizedBox(height: 16),
                Text(
                  'الصفحة غير موجودة',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 8),
                Text(
                  state.error?.toString() ?? '',
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 20),
                ElevatedButton.icon(
                  onPressed: () {
                    context.goNamed(AppRoutes.home);
                  },
                  icon: const Icon(Icons.home_rounded),
                  label: const Text('العودة للرئيسية'),
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}

class _InvalidRouteParameterPage extends StatelessWidget {
  const _InvalidRouteParameterPage();

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Text('بيانات المسار غير صالحة'),
      ),
    );
  }
}

int? _tryParsePositiveInt(String? value) {
  if (value == null) {
    return null;
  }
  final parsed = int.tryParse(value);
  return parsed != null && parsed > 0 ? parsed : null;
}

class _FeatureUnavailablePage extends StatelessWidget {
  final String title;

  const _FeatureUnavailablePage({
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: const Center(
        child: Text('هذه الصفحة قيد التطوير'),
      ),
    );
  }
}
