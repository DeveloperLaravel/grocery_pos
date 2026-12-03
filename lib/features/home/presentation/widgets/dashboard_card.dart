
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../app/router/app_navigation.dart';
import '../../../../app/theme/app_colors.dart';

import '../../domain/entities/home_dashboard.dart';
import '../bloc/home_bloc.dart';
import '../bloc/home_event.dart';

import '../bloc/home_state.dart';
import 'header/dashboard_header.dart';
import 'sections/welcome_section.dart';
import 'sections/section_header.dart';
import 'cards/stat_card.dart';
import 'quick_actions.dart';

import 'recent_sales.dart';
import 'low_stock_section.dart';

class DashboardView extends StatelessWidget {
  final HomeDashboard dashboard;

  const DashboardView({
    super.key,
    required this.dashboard,
  });

  int _getGridColumns(double width) {
    if (width >= 850) return 4;
    return 2;
  }

  double _getHorizontalPadding(double width) {
    if (width >= 1100) return 32;
    if (width >= 800) return 24;
    if (width >= 600) return 20;
    return 14;
  }

  double _getSectionSpacing(double width) {
    if (width >= 1000) return 32;
    if (width >= 600) return 26;
    return 22;
  }

  Future<void> _refresh(BuildContext context) async {
    final bloc = context.read<HomeBloc>();
    final refreshComplete = bloc.stream.firstWhere(
      (state) => state.maybeMap(
        loaded: (_) => true,
        error: (_) => true,
        orElse: () => false,
      ),
    );
    bloc.add(const HomeEvent.refresh());
    await refreshComplete;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;

        final horizontalPadding = _getHorizontalPadding(width);
        final sectionSpacing = _getSectionSpacing(width);
        final columns = _getGridColumns(width);

        final statCards = [
          StatCard(
            title: 'مبيعات اليوم',
            value: dashboard.todaySalesTotal.toStringAsFixed(2),
            subtitle: 'إجمالي المبيعات',
            icon: Icons.account_balance_wallet_rounded,
            color: AppColors.revenue,
            currency: 'د.ل',
            badgeText: 'اليوم',
          ),
          StatCard(
            title: 'فواتير اليوم',
            value: '${dashboard.todaySalesCount}',
            subtitle: 'عمليات البيع',
            icon: Icons.receipt_long_rounded,
            color: AppColors.info,
            badgeText: 'اليوم',
          ),
          StatCard(
            title: 'المنتجات',
            value: '${dashboard.productsCount}',
            subtitle: 'إجمالي الأصناف',
            icon: Icons.inventory_2_rounded,
            color: const Color(0xFF8B65BE),
            badgeText: 'المخزون',
          ),
          StatCard(
            title: 'مخزون منخفض',
            value: '${dashboard.lowStockCount}',
            subtitle: 'تحتاج إلى متابعة',
            icon: Icons.warning_amber_rounded,
            color: AppColors.warning,
            badgeText: 'تنبيه',
          ),
        ];

        return RefreshIndicator(
          color: colors.primary,
          backgroundColor: colors.surface,
          onRefresh: () => _refresh(context),
          child: Align(
            alignment: Alignment.topCenter,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1440),
              child: ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: EdgeInsets.fromLTRB(
                  horizontalPadding,
                  width >= 900 ? 24 : 16,
                  horizontalPadding,
                  30,
                ),
                children: [
                  const DashboardHeader(),
                  SizedBox(height: sectionSpacing),
                  const WelcomeSection(),
                  SizedBox(height: sectionSpacing),
                  const SectionHeader(
                    title: 'نظرة عامة',
                    subtitle: 'ملخص نشاط المتجر',
                    icon: Icons.analytics_outlined,
                  ),
                  const SizedBox(height: 16),
                  _ResponsiveGrid(
                    columns: columns,
                    aspectRatio: width >= 1400
                        ? 1.05
                        : width >= 600
                            ? 1.12
                            : 1.02,
                    spacing: width >= 600 ? 14 : 10,
                    children: statCards,
                  ),
                  SizedBox(height: sectionSpacing),
                  const SectionHeader(
                    title: 'الوصول السريع',
                    subtitle: 'اختصارات المهام اليومية',
                    icon: Icons.bolt_rounded,
                  ),
                  const SizedBox(height: 16),
                  QuickActions(
                    onNewSale: () => AppNavigation.pos(context),
                    onProducts: () => AppNavigation.products(context),
                    onInventory: () => AppNavigation.inventory(context),
                    onReports: () => AppNavigation.reports(context),
                  ),
                  SizedBox(height: sectionSpacing),
                  SectionHeader(
                    title: 'آخر المبيعات',
                    subtitle: 'أحدث عمليات البيع في المتجر',
                    icon: Icons.receipt_long_rounded,
                    actionText: 'عرض الكل',
                    onAction: () => AppNavigation.sales(context),
                  ),
                  const SizedBox(height: 14),
                  RecentSales(sales: dashboard.recentSales),
                  SizedBox(height: sectionSpacing),
                  SectionHeader(
                    title: 'تنبيهات المخزون',
                    subtitle: 'المنتجات التي تحتاج إلى إعادة طلب',
                    icon: Icons.notifications_active_rounded,
                    actionText: 'عرض الكل',
                    onAction: () => AppNavigation.lowStock(context),
                  ),
                  const SizedBox(height: 14),
                  LowStockSection(products: dashboard.lowStockProducts),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _ResponsiveGrid extends StatelessWidget {
  final int columns;
  final double aspectRatio;
  final double spacing;
  final List<Widget> children;

  const _ResponsiveGrid({
    required this.columns,
    required this.aspectRatio,
    required this.spacing,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      itemCount: children.length,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: columns,
        crossAxisSpacing: spacing,
        mainAxisSpacing: spacing,
        childAspectRatio: aspectRatio,
      ),
      itemBuilder: (context, index) => children[index],
    );
  }
}
