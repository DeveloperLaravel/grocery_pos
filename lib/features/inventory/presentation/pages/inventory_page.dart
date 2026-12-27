import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grocery_pos/app/di/injection.dart';
import 'package:grocery_pos/app/theme/app_colors.dart';
import 'package:grocery_pos/features/inventory/product_stocks/presentation/bloc/product_stocks_bloc.dart';
import 'package:grocery_pos/features/inventory/product_stocks/presentation/pages/low_stock_page.dart';
import 'package:grocery_pos/features/inventory/stock_counts/presentation/pages/stock_counts_page.dart';
import 'package:grocery_pos/features/inventory/stock_adjustments/presentation/pages/stock_adjustments_page.dart';
import 'package:grocery_pos/features/inventory/stock_movements/presentation/bloc/stock_movements_bloc.dart';
import 'package:grocery_pos/features/inventory/stock_movements/presentation/pages/stock_movements_page.dart';
import 'package:grocery_pos/features/inventory/stock_transfers/presentation/pages/stock_transfers_page.dart';

class InventoryPage extends StatelessWidget {
  const InventoryPage({super.key});

  static const _tabs = [
    Tab(icon: Icon(Icons.swap_vert), text: 'الحركات'),
    Tab(icon: Icon(Icons.warning_amber_rounded), text: 'النواقص'),
    Tab(icon: Icon(Icons.sync_alt), text: 'التحويلات'),
    Tab(icon: Icon(Icons.fact_check_outlined), text: 'الجرد'),
    Tab(icon: Icon(Icons.tune), text: 'التسويات'),
  ];

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: DefaultTabController(
        length: _tabs.length,
        child: Material(
          color: Theme.of(context).colorScheme.surface,
          child: SafeArea(
            bottom: false,
            child: Column(
              children: [
                LayoutBuilder(
                  builder: (context, constraints) {
                    final scale = MediaQuery.textScalerOf(context).scale(14);
                    final scroll = constraints.maxWidth < 42 * scale;
                    return TabBar(
                      isScrollable: scroll,
                      tabAlignment: scroll ? TabAlignment.start : TabAlignment.fill,
                      labelColor: AppColors.primary,
                      indicatorColor: AppColors.primary,
                      indicatorWeight: 3,
                      tabs: _tabs,
                    );
                  },
                ),
                Expanded(
                  child: TabBarView(
                    children: [
                      BlocProvider(
                        create: (_) => getIt<StockMovementsBloc>(),
                        child: const StockMovementsPage(),
                      ),
                      BlocProvider(
                        create: (_) => getIt<ProductStocksBloc>(),
                        child: const LowStockPage(),
                      ),
                      const StockTransfersPage(),
                      const StockCountsPage(),
                      const StockAdjustmentsPage(),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
