import '../../features/store_launch/domain/entities/workspace.dart';
import '../../features/store_launch/domain/usecases/store_actions.dart';
import '../../features/store_launch/presentation/pages/launch_page.dart';
import 'package:grocery_pos/core/l10n/store_strings.dart';
import '../../features/pos/settings/presentation/pages/printing_page.dart';
import '../../core/staff/staff_gate.dart';
import '../../features/auth/presentation/pages/auth_page.dart';
import '../../features/users/presentation/pages/users_page.dart';
import '../../features/roles/presentation/pages/roles_page.dart';
import '../../features/permissions/presentation/pages/permissions_page.dart';
import '../../features/activity_logs/presentation/pages/activity_logs_page.dart';
import '../../features/pos/cashier_shifts/domain/entities/cashier_shift_filter.dart';
import '../../features/developer/presentation/pages/developer_activation_page.dart';
import '../../features/developer/presentation/pages/developer_dashboard_page.dart';
import '../../features/developer/presentation/bloc/developer_bloc.dart';
import '../settings_page.dart';
import '../../features/pricing/taxes/presentation/pages/taxe_page.dart';
import '../../features/accounting/presentation/pages/accounts_page.dart';
import '../../features/accounting/presentation/pages/journal_entries_pages.dart';
import '../../features/accounting/presentation/pages/journal_entry_lines_page.dart';
import '../../features/reports/presentation/pages/reports_page.dart';
import '../../features/pricing/price_lists/presentation/pages/price_lists_pages.dart';
import '../../features/pricing/sale_taxes/presentation/pages/sale_taxes_pages.dart';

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
import '../../features/master_data/brands/presentation/bloc/brand_bloc.dart';
import '../../features/master_data/brands/presentation/pages/brand_page.dart';
import '../../features/master_data/categories/presentation/bloc/category_bloc.dart';
import '../../features/master_data/categories/presentation/pages/category_page.dart';
import '../../features/master_data/customers/presentation/bloc/customer_bloc.dart';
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
import '../../features/purchases/purchase_orders/domain/entities/purchase_order.dart';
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
import '../../core/licensing/license_guard.dart';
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
import '../../features/licensing/presentation/pages/license_devices_page.dart';
import '../../features/licensing/presentation/pages/subscription_page.dart';
import '../../features/finance/payment_methods/presentation/pages/payment_methods_page.dart';
import '../../features/finance/expense_categories/domain/entities/expense_category.dart';
import '../../features/finance/expense_categories/presentation/bloc/expense_categories_bloc.dart';
import '../../features/finance/expense_categories/presentation/bloc/expense_categories_event.dart';
import '../../features/finance/expense_categories/presentation/pages/expense_categories_page.dart';
import '../../features/finance/expense_categories/presentation/pages/expense_category_details_page.dart';
import '../../features/finance/expense_categories/presentation/pages/expense_category_form_page.dart';

// Reports

// Settings

part 'routes/customer_routes.dart';
part 'routes/finance_routes.dart';
part 'routes/home_routes.dart';
part 'routes/inventory_routes.dart';
part 'routes/pos_routes.dart';
part 'routes/product_routes.dart';
part 'routes/purchase_routes.dart';
part 'routes/sales_routes.dart';
part 'routes/store_routes.dart';
part 'routes/supplier_routes.dart';

class AppRouter {
  AppRouter._();
  static final GoRouter router = GoRouter(
    initialLocation: '/splash',
    redirect: (_, state) async {
      final path = state.fullPath == '/developer'
          ? '/developer'
          : state.uri.path;
      final licenseTarget = await getIt<LicenseGuard>().redirect(path);
      final target = await getIt<StaffGate>().afterLicense(path, licenseTarget);
      if (target != null) return target;
      if (path == '/staff-login' || path == '/developer' ||
          path.startsWith('/developer/') || path == '/license' ||
          path.startsWith('/license/')) {
        return null;
      }
      final actions = getIt<StoreActions>();
      try {
        return await actions.setupRedirect(path);
      } catch (_) {
        // Keep the shell closed on a read error. The setup screen can retry.
        final fallback = actions.isManager ? StoreActions.setupPath : '/staff';
        return path == fallback ? null : fallback;
      }
    },

    routes: [
      GoRoute(
        path: StoreActions.setupPath,
        builder: (_, _) => const PopScope(
          canPop: false,
          child: LaunchPage(LaunchScreen.home, setupOnly: true),
        ),
      ),
      GoRoute(path:'/pos/start',builder:(_,_)=>const LaunchPage(LaunchScreen.sale)),
      GoRoute(path:'/pos/settings/choose',builder:(_,_)=>const LaunchPage(LaunchScreen.terminals)),
      GoRoute(path:'/pos/settings/drawers',builder:(_,_)=>const LaunchPage(LaunchScreen.registers)),
      GoRoute(
        path: '/pos/settings/printing',
        builder: (_, _) => const PrintingPage(),
      ),
      GoRoute(path: '/staff-login', builder: (_, _) => const StaffAuthPage()),
      GoRoute(path: '/staff', builder: (_, _) => const StaffAuthPage()),
      GoRoute(path: '/staff/users', builder: (_, _) => const StaffUsersPage()),
      GoRoute(path: '/staff/roles', builder: (_, _) => const StaffRolesPage()),
      GoRoute(
        path: '/staff/permissions',
        builder: (_, _) => const StaffPermissionsPage(),
      ),
      GoRoute(
        path: '/staff/logs',
        builder: (_, _) => const StaffActivityLogsPage(),
      ),
      GoRoute(path: '/license', redirect: (_, _) => '/license/status'),
      GoRoute(path: '/checkout', redirect: (_, _) => '/pos/start'),
      GoRoute(
        path: '/splash',
        builder: (_, _) => const Center(child: CircularProgressIndicator()),
      ),
      if (const bool.fromEnvironment('DEVELOPER_BUILD'))
        GoRoute(
          path: '/developer/activate',
          builder: (_, _) => const DeveloperActivationPage(),
        ),
      if (const bool.fromEnvironment('DEVELOPER_BUILD'))
        GoRoute(
          path: '/developer',
          name: AppRoutes.developer,
          builder: (_, _) => BlocProvider(
            create: (_) => getIt<DeveloperBloc>()..refresh(),
            child: const DeveloperPanelPage(),
          ),
        ),
      GoRoute(
        path: '/license/expired',
        builder: (_, _) => const LicenseExpiredPage(),
      ),

      // =========================================
      // Main Shell
      // =========================================
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return MainShellPage(
            navigationShell: navigationShell,
            path: state.uri.path,
          );
        },
        branches: [
          // =====================================
          // 0 - Home
          // =====================================
          _branchHome(),

          // 1 - Point of sale
          _branchPos(),

          _branchStores(),

          // =====================================
          // 3 - Products
          // =====================================
          _branchProducts(),
          _branchPaymentMethods(),

          _branchCustomers(),

          _branchSuppliers(),
          _branchPurchaseOrders(),

          // =====================================
          // 6 - Inventory
          // =====================================

          // =====================================
          // 6 - Inventory
          // =====================================
          _branchInventory(),

          // =====================================
          // 8 - Sales
          // =====================================
          _branchSales(),

          _branchExpenses(),
          _branchExpenseCategories(),
          _workspaceBranch('/manage/returns', const ReturnsPage()),
          _workspaceBranch('/manage/prices', const PriceListsScreen()),
          _workspaceBranch('/manage/taxes', const TaxesPage()),
          _workspaceBranch('/manage/reports', const ReportsPage()),
          _workspaceBranch('/manage/accounts', const AccountsPage()),
          _workspaceBranch('/manage/journal', const JournalEntriesPage()),
          _workspaceBranch('/manage/settings', const SettingsPage()),
          _workspaceBranch('/manage/backup', const BackupPage()),
          _workspaceBranch('/manage/license', const LicenseStatusPage()),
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
      GoRoute(path: '/accounts', builder: (_, _) => const AccountsPage()),
      GoRoute(path: '/journal', builder: (_, _) => const JournalEntriesPage()),
      GoRoute(
        path: '/journal/:id',
        builder: (_, state) {
          final id = _tryParsePositiveInt(state.pathParameters['id']);
          return id == null
              ? const _InvalidRouteParameterPage()
              : JournalEntryLinesPage(entryId: id);
        },
      ),
      GoRoute(path: '/prices', builder: (_, _) => const PriceListsScreen()),
      GoRoute(
        path: '/sale-taxes/:id',
        builder: (_, state) {
          final id = _tryParsePositiveInt(state.pathParameters['id']);
          return id == null
              ? const _InvalidRouteParameterPage()
              : SaleTaxesPage(saleId: id);
        },
      ),
      GoRoute(
        path: '/reports',
        name: AppRoutes.reports,
        builder: (context, state) => const ReportsPage(),
      ),
      GoRoute(
        path: '/settings',
        name: AppRoutes.settings,
        builder: (context, state) => const SettingsPage(),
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
        path: '/license/devices',
        name: AppRoutes.licenseDevices,
        builder: (_, _) => const LicenseDevicesPage(),
      ),
      GoRoute(
        path: '/license/subscription',
        name: AppRoutes.subscription,
        builder: (_, _) => const SubscriptionPage(),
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
                  context.ui('الصفحة غير موجودة'),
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
                  label: Text(context.ui('العودة للرئيسية')),
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}

StatefulShellBranch _workspaceBranch(String path, Widget child) =>
    StatefulShellBranch(
      routes: [GoRoute(path: path, builder: (_, _) => child)],
    );

class _InvalidRouteParameterPage extends StatelessWidget {
  const _InvalidRouteParameterPage();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: Text(context.ui('بيانات المسار غير صالحة'))),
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
