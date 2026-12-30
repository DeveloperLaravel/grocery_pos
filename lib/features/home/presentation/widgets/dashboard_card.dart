import '../../domain/usecases/sales_comparison.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/l10n/launch_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../app/router/app_navigation.dart';
import '../../domain/entities/home_dashboard.dart';
import '../bloc/history_cubit.dart';
import '../bloc/home_bloc.dart';
import '../bloc/home_event.dart';
import '../bloc/home_state.dart';
import 'header/dashboard_header.dart';
import 'low_stock_section.dart';
import 'motion.dart';
import 'recent_sales.dart';
import 'sales_plot.dart';

class DashboardView extends StatelessWidget {
  final HomeDashboard dashboard;
  const DashboardView({super.key, required this.dashboard});

  Future<void> _refresh(BuildContext context) async {
    final bloc = context.read<HomeBloc>();
    final done = bloc.stream
        .where((s) => s is HomeLoaded || s is HomeError)
        .take(1)
        .drain<void>();
    bloc.add(const HomeEvent.refresh());
    await done;
  }

  @override
  Widget build(BuildContext context) {
    final data = context.watch<HistoryCubit>().state;
    final values = data == null || data.failed ? const <double>[] : data.values;
    final (:trend, :delta) = compareSales(values, dashboard.todaySalesTotal);
    final text = Theme.of(context).textTheme;
    final metric = Enter(0, Metric(context.tr('مبيعات اليوم','Sales today'), dashboard.todaySalesTotal,
        Icons.trending_up_rounded, money: true, trend: trend,
        change: delta == null ? null : '${delta == 0 ? '−' : delta > 0 ? '↑' : '↓'} ${delta.abs().toStringAsFixed(1)}% ${context.tr('مقارنة بأمس','vs yesterday')}'));
    final products = Enter(1, Metric(context.tr('المنتجات','Products'), dashboard.productsCount, Icons.inventory_2_outlined));
    final bills = Enter(2, Metric(context.tr('فواتير اليوم','Invoices today'), dashboard.todaySalesCount, Icons.receipt_long_outlined));
    final chart = Enter(3, RepaintBoundary(child: SalesPlot(data)));
    final sale = SaleAction(FilledButton.icon(
      onPressed: () => context.push<void>('/pos/start'),
      icon: const Icon(Icons.add_rounded),
      label: Text(context.tr('بيع جديد','New sale'), style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
      style: FilledButton.styleFrom(minimumSize: const Size(0, 52)),
    ));
    Widget link(String title, IconData icon, VoidCallback onTap) =>
        FilledButton.tonalIcon(onPressed: onTap, icon: Icon(icon), label: Text(title));
    Widget heading(String title, VoidCallback onTap) => Wrap(
      alignment: WrapAlignment.spaceBetween, crossAxisAlignment: WrapCrossAlignment.center,
      children: [Text(title, style: text.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
        TextButton(onPressed: onTap, child: Text(context.tr('عرض الكل','View all')))],
    );
    const gap = SizedBox(height: 12, width: 12);
    return LayoutBuilder(builder: (context, box) {
      final wide = box.maxWidth >= 780 && MediaQuery.textScalerOf(context).scale(14) <= 22;
      final narrow = box.maxWidth < 340 || MediaQuery.textScalerOf(context).scale(14) > 22;
      final actions = Enter(4, Panel(Column(
        crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Text(context.tr('إجراءات سريعة','Quick actions'), style: text.titleMedium?.copyWith(fontWeight: FontWeight.w800)),
          gap,
          if (wide) ...[sale, gap],
          link(context.tr('إضافة منتج','Add product'), Icons.add_box_outlined, () => AppNavigation.productAdd(context)),
          gap,
          link(context.tr('طلبات الشراء','Purchase orders'), Icons.shopping_bag_outlined, () => AppNavigation.purchaseOrders(context)),
          Wrap(alignment: WrapAlignment.spaceEvenly, children: [
            TextButton(onPressed: () => AppNavigation.inventory(context), child: Text(context.tr('المخزون','Inventory'))),
            TextButton(onPressed: () => AppNavigation.reports(context), child: Text(context.tr('التقارير','Reports'))),
            TextButton(onPressed: () => AppNavigation.products(context), child: Text(context.tr('المنتجات','Products'))),
          ]),
        ],
      )));
      final stock = Enter(5, Panel(Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        heading('${context.tr('تنبيهات المخزون','Stock alerts')}  (${dashboard.lowStockCount})', () => AppNavigation.lowStock(context)),
        LowStockSection(products: dashboard.lowStockProducts),
      ])));
      return RefreshIndicator(
        onRefresh: () => _refresh(context),
        child: SingleChildScrollView(
          key: const PageStorageKey('home-dashboard'),
          physics: const AlwaysScrollableScrollPhysics(),
          padding: EdgeInsets.all(wide ? 20 : 12),
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            DashboardHeader(lowStock: dashboard.lowStockCount, onRefresh: () => _refresh(context)),
            const SizedBox(height: 12),
            if (wide) ...[
              IntrinsicHeight(child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                Expanded(flex: 4, child: metric), gap, Expanded(flex: 3, child: products),
                gap, Expanded(flex: 3, child: bills),
              ])),
              gap,
              Row(crossAxisAlignment: CrossAxisAlignment.start,
                children: [Expanded(child: chart), gap, SizedBox(width: 264, child: actions)]),
              gap, stock,
            ] else ...[
              metric, gap,
              if (narrow) ...[products, gap, bills] else
                Row(children: [Expanded(child: products), gap, Expanded(child: bills)]),
              gap, sale, gap, chart, gap, stock, gap, actions,
            ],
            gap,
            Enter(6, Panel(Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              heading(context.tr('آخر المبيعات','Recent sales'), () => AppNavigation.sales(context)),
              RecentSales(sales: dashboard.recentSales),
            ]))),
          ]),
        ),
      );
    });
  }
}
