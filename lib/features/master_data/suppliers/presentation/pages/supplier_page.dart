import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import '../../../../../app/router/app_navigation.dart';
import '../../domain/entities/supplier.dart';
import '../bloc/supplier_bloc.dart';
import '../bloc/supplier_event.dart';
import '../bloc/supplier_state.dart';
import '../widgets/supplier_details_dialog.dart';
import '../widgets/supplier_form_dialog.dart';

class SupplierPage extends StatefulWidget {
  const SupplierPage({super.key});

  @override
  State<SupplierPage> createState() => _SupplierPageState();
}

class _SupplierPageState extends State<SupplierPage> {
  ColorScheme get _colors => Theme.of(context).colorScheme;

  Color get primary => _colors.primary;
  Color get gold => _colors.tertiary;
  Color get background => Theme.of(context).scaffoldBackgroundColor;

  final TextEditingController _searchController = TextEditingController();

  SupplierListQuery get _filter =>
      context.read<SupplierBloc>().state.currentQuery ?? SupplierListQuery.all;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;

      final bloc = context.read<SupplierBloc>();

      bloc.add(const SupplierEvent(
        type: SupplierEventType.loadList,
        query: SupplierListQuery.all,
      ));

      bloc.add(const SupplierEvent(
        type: SupplierEventType.loadStatistics,
      ));
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _search(String value) {
    context.read<SupplierBloc>().add(SupplierEvent(
          type: SupplierEventType.loadList,
          query: SupplierListQuery.search,
          value: value.trim(),
        ));
  }

  void _changeFilter(SupplierListQuery filter) {
    _searchController.clear();

    context.read<SupplierBloc>().add(SupplierEvent(
          type: SupplierEventType.loadList,
          query: filter,
        ));
  }

  void _openForm({Supplier? supplier}) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => SupplierFormDialog(
        supplier: supplier,
      ),
    );
  }

  void _showDetails(Supplier supplier) {
    showDialog(
      context: context,
      builder: (dialogContext) => SupplierDetailsDialog(
        supplier: supplier,
        onEdit: () {
          Navigator.pop(dialogContext);
          _openForm(supplier: supplier);
        },
        onManageProducts: () {
          Navigator.pop(dialogContext);
          AppNavigation.supplierProducts(context, supplier.id);
        },
      ),
    );
  }

  void _confirmDelete(Supplier supplier) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        icon: Icon(
          Icons.delete_outline,
          color: _colors.error,
          size: 35,
        ),
        title: const Text('حذف المورد'),
        content: Text(
          'هل أنت متأكد من حذف المورد "${supplier.name}"؟',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('إلغاء'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: _colors.error,
            ),
            onPressed: () {
              context.read<SupplierBloc>().add(SupplierEvent(
                    type: SupplierEventType.delete,
                    id: supplier.id,
                  ));
              Navigator.pop(dialogContext);
            },
            child: const Text('حذف'),
          ),
        ],
      ),
    );
  }

  String _money(double value) {
    return '${NumberFormat('#,##0.00').format(value)} د.ل';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      body: BlocConsumer<SupplierBloc, SupplierState>(
        listener: (context, state) {
          if (state.successMessage != null) {
            ScaffoldMessenger.of(context)
              ..hideCurrentSnackBar()
              ..showSnackBar(SnackBar(
                content: Text(state.successMessage!),
                backgroundColor: primary,
                behavior: SnackBarBehavior.floating,
              ));

            context.read<SupplierBloc>().add(
                  const SupplierEvent(
                    type: SupplierEventType.clearMessages,
                  ),
                );
          }

          if (state.errorMessage != null) {
            ScaffoldMessenger.of(context)
              ..hideCurrentSnackBar()
              ..showSnackBar(SnackBar(
                content: Text(state.errorMessage!),
                backgroundColor: _colors.error,
                behavior: SnackBarBehavior.floating,
              ));

            context.read<SupplierBloc>().add(
                  const SupplierEvent(
                    type: SupplierEventType.clearError,
                  ),
                );
          }
        },
        builder: (context, state) {
          return LayoutBuilder(
            builder: (context, constraints) {
              final isMobile = constraints.maxWidth < 650;

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildHeader(isMobile),
                  Expanded(
                    child: RefreshIndicator(
                      color: primary,
                      onRefresh: () async {
                        context.read<SupplierBloc>().add(
                              SupplierEvent(
                                type: SupplierEventType.loadList,
                                query: _filter,
                                value: _filter == SupplierListQuery.search
                                    ? _searchController.text
                                    : null,
                              ),
                            );

                        context.read<SupplierBloc>().add(
                              const SupplierEvent(
                                type: SupplierEventType.loadStatistics,
                              ),
                            );
                      },
                      child: SingleChildScrollView(
                        physics: const AlwaysScrollableScrollPhysics(),
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildStatistics(state, isMobile),
                            const SizedBox(height: 24),
                            _buildSearchAndFilters(isMobile),
                            const SizedBox(height: 20),
                            _buildSupplierSection(
                              state,
                              isMobile,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        heroTag: 'suppliers-add',
        onPressed: () => _openForm(),
        backgroundColor: primary,
        foregroundColor: _colors.onPrimary,
        icon: const Icon(Icons.person_add_alt_1),
        label: const Text('إضافة مورد'),
      ),
    );
  }

  // =========================================================
  // Header
  // =========================================================

  Widget _buildHeader(bool isMobile) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: 24,
        vertical: isMobile ? 18 : 24,
      ),
      decoration: BoxDecoration(
        color: _colors.surface,
        border: Border(
          bottom: BorderSide(color: _colors.outlineVariant),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: primary.withValues(alpha: 0.10),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(
              Icons.local_shipping_outlined,
              color: primary,
              size: 26,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'إدارة الموردين',
                  style: TextStyle(
                    fontSize: isMobile ? 18 : 23,
                    fontWeight: FontWeight.bold,
                    color: _colors.onSurface,
                  ),
                ),
                if (!isMobile)
                  Text(
                    'إدارة بيانات الموردين والحسابات والمشتريات',
                    style: TextStyle(
                      fontSize: 12,
                      color: _colors.onSurfaceVariant,
                    ),
                  ),
              ],
            ),
          ),
          IconButton(
            tooltip: 'تحديث',
            onPressed: () {
              context.read<SupplierBloc>().add(
                    SupplierEvent(
                      type: SupplierEventType.loadList,
                      query: _filter,
                    ),
                  );
              context.read<SupplierBloc>().add(
                    const SupplierEvent(
                      type: SupplierEventType.loadStatistics,
                    ),
                  );
            },
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
    );
  }

  // =========================================================
  // Statistics
  // =========================================================

  Widget _buildStatistics(
    SupplierState state,
    bool isMobile,
  ) {
    final favoriteCount = state.suppliers.where((e) => e.isPreferred).length;

    final cards = [
      _StatData(
        title: 'إجمالي الموردين',
        value: state.totalSuppliers.toString(),
        icon: Icons.groups_outlined,
        color: _colors.tertiary,
      ),
      _StatData(
        title: 'الموردون النشطون',
        value: state.activeSuppliers.toString(),
        icon: Icons.verified_user_outlined,
        color: primary,
      ),
      _StatData(
        title: 'الموردون المفضلون',
        value: favoriteCount.toString(),
        icon: Icons.star_outline,
        color: gold,
      ),
      _StatData(
        title: 'إجمالي الأرصدة',
        value: _money(state.totalBalance),
        icon: Icons.account_balance_wallet_outlined,
        color: _colors.secondary,
      ),
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: cards.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: isMobile ? 2 : 4,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        mainAxisExtent: 112,
      ),
      itemBuilder: (context, index) {
        final item = cards[index];

        return Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: _colors.surface,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: _colors.outlineVariant),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(item.icon, color: item.color, size: 20),
                  const SizedBox(width: 7),
                  Expanded(
                    child: Text(
                      item.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 11,
                        color: _colors.onSurfaceVariant,
                      ),
                    ),
                  ),
                ],
              ),
              Text(
                item.value,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: _colors.onSurface,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  // =========================================================
  // Search and filters
  // =========================================================

  Widget _buildSearchAndFilters(bool isMobile) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _colors.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: _colors.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'البحث والتصفية',
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 14),
          TextField(
            controller: _searchController,
            textDirection: ui.TextDirection.rtl,
            onSubmitted: _search,
            decoration: InputDecoration(
              hintText: 'ابحث بالاسم أو رقم المورد...',
              prefixIcon: const Icon(Icons.search),
              suffixIcon: IconButton(
                onPressed: () {
                  _searchController.clear();
                  _changeFilter(SupplierListQuery.all);
                },
                icon: const Icon(Icons.close),
              ),
              filled: true,
              fillColor: background,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _filterChip('الكل', SupplierListQuery.all),
              _filterChip('النشطون', SupplierListQuery.active),
              _filterChip('المفضلون', SupplierListQuery.preferred),
              _filterChip('لديهم رصيد', SupplierListQuery.withDebt),
              _filterChip('الائتمان', SupplierListQuery.credit),
            ],
          ),
          const SizedBox(height: 12),
          const Divider(height: 1),
          const SizedBox(height: 12),
          Text(
            'تصفية إضافية',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: _colors.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _filterChip('أفراد', SupplierListQuery.byType,
                  value: 'individual'),
              _filterChip('شركات', SupplierListQuery.byType, value: 'company'),
              _filterChip('جهات حكومية', SupplierListQuery.byType,
                  value: 'government'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _filterChip(
    String label,
    SupplierListQuery query, {
    String? value,
  }) {
    final selected = _filter == query &&
        (query != SupplierListQuery.byType || _selectedType == value);

    return FilterChip(
      label: Text(label),
      selected: selected,
      showCheckmark: false,
      selectedColor: primary.withValues(alpha: 0.12),
      checkmarkColor: primary,
      labelStyle: TextStyle(
        fontSize: 12,
        color: selected ? primary : _colors.onSurface,
        fontWeight: selected ? FontWeight.bold : FontWeight.normal,
      ),
      side: BorderSide(
        color: selected ? primary : _colors.outlineVariant,
      ),
      onSelected: (_) {
        _searchController.clear();

        context.read<SupplierBloc>().add(SupplierEvent(
              type: SupplierEventType.loadList,
              query: query,
              value: value,
            ));
      },
    );
  }

  String? get _selectedType => context.read<SupplierBloc>().state.typeFilter;

  // =========================================================
  // Supplier list
  // =========================================================

  Widget _buildSupplierSection(
    SupplierState state,
    bool isMobile,
  ) {
    return Container(
      decoration: BoxDecoration(
        color: _colors.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: _colors.outlineVariant),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                const Expanded(
                  child: Text(
                    'قائمة الموردين',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Text(
                  '${state.suppliers.length} مورد',
                  style: TextStyle(
                    fontSize: 12,
                    color: _colors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          const Divider(height: 1),
          if (state.isLoading)
            Padding(
              padding: const EdgeInsets.all(40),
              child: CircularProgressIndicator(color: primary),
            )
          else if (state.suppliers.isEmpty)
            _buildEmptyState()
          else if (isMobile)
            ...state.suppliers.map(_buildSupplierCard)
          else
            _buildSupplierTable(state),
          if (state.isLoadingMore)
            Padding(
              padding: const EdgeInsets.all(16),
              child: CircularProgressIndicator(color: primary),
            ),
          if (state.hasMore && !state.isLoadingMore)
            Padding(
              padding: const EdgeInsets.all(16),
              child: OutlinedButton.icon(
                onPressed: () {
                  context.read<SupplierBloc>().add(
                        const SupplierEvent(
                          type: SupplierEventType.loadNextPage,
                        ),
                      );
                },
                icon: const Icon(Icons.expand_more),
                label: const Text('تحميل المزيد'),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 50),
      child: Column(
        children: [
          Icon(
            Icons.inventory_2_outlined,
            size: 55,
            color: _colors.onSurfaceVariant,
          ),
          const SizedBox(height: 12),
          const Text(
            'لا يوجد موردون',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'ابدأ بإضافة المورد الأول إلى النظام',
            style: TextStyle(
              color: _colors.onSurfaceVariant,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  // =========================================================
  // Desktop table
  // =========================================================

  Widget _buildSupplierTable(SupplierState state) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: DataTable(
        headingRowColor: WidgetStateProperty.all(
          _colors.surfaceContainerHighest,
        ),
        columnSpacing: 24,
        horizontalMargin: 20,
        columns: const [
          DataColumn(label: Text('المورد')),
          DataColumn(label: Text('رقم المورد')),
          DataColumn(label: Text('الهاتف')),
          DataColumn(label: Text('التصنيف')),
          DataColumn(label: Text('الرصيد')),
          DataColumn(label: Text('التقييم')),
          DataColumn(label: Text('الحالة')),
          DataColumn(label: Text('الإجراءات')),
        ],
        rows: state.suppliers.map((supplier) {
          return DataRow(
            cells: [
              DataCell(
                InkWell(
                  onTap: () => _showDetails(supplier),
                  child: Row(
                    children: [
                      _avatar(supplier.name),
                      const SizedBox(width: 9),
                      SizedBox(
                        width: 130,
                        child: Text(
                          supplier.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      if (supplier.isPreferred)
                        Icon(Icons.star, color: gold, size: 16),
                    ],
                  ),
                ),
              ),
              DataCell(Text(supplier.supplierCode ?? '-')),
              DataCell(Text(supplier.phone ?? '-')),
              DataCell(Text(supplier.supplierCategory)),
              DataCell(
                Text(
                  _money(supplier.currentBalance),
                  style: TextStyle(
                    color:
                        supplier.currentBalance > 0 ? _colors.error : primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              DataCell(_rating(supplier.rating)),
              DataCell(_status(supplier.isActive)),
              DataCell(Row(mainAxisSize: MainAxisSize.min, children: [_products(supplier), _actions(supplier)])),
            ],
          );
        }).toList(),
      ),
    );
  }

  // =========================================================
  // Mobile cards
  // =========================================================

  Widget _buildSupplierCard(Supplier supplier) {
    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 7,
      ),
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: _colors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: _colors.outlineVariant),
      ),
      child: Column(
        children: [
          Row(
            children: [
              _avatar(supplier.name, size: 44),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            supplier.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        if (supplier.isPreferred)
                          Icon(
                            Icons.star,
                            color: gold,
                            size: 17,
                          ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      supplier.supplierCode ?? 'بدون رقم',
                      style: TextStyle(
                        color: _colors.onSurfaceVariant,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ),
              _status(supplier.isActive),
            ],
          ),
          const Divider(height: 22),
          Row(
            children: [
              Expanded(
                child: _miniInfo(
                  Icons.phone_outlined,
                  supplier.phone ?? '-',
                ),
              ),
              Expanded(
                child: _miniInfo(
                  Icons.category_outlined,
                  supplier.supplierCategory,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _miniInfo(
                  Icons.account_balance_wallet_outlined,
                  _money(supplier.currentBalance),
                  valueColor:
                      supplier.currentBalance > 0 ? _colors.error : primary,
                ),
              ),
              Expanded(child: _rating(supplier.rating)),
              _products(supplier),
              _actions(supplier),
            ],
          ),
        ],
      ),
    );
  }

  Widget _miniInfo(
    IconData icon,
    String value, {
    Color? valueColor,
  }) {
    return Row(
      children: [
        Icon(icon, size: 16, color: _colors.onSurfaceVariant),
        const SizedBox(width: 5),
        Flexible(
          child: Text(
            value,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 11,
              color: valueColor ?? _colors.onSurface,
            ),
          ),
        ),
      ],
    );
  }

  Widget _avatar(String name, {double size = 38}) {
    return CircleAvatar(
      radius: size / 2,
      backgroundColor: primary.withValues(alpha: 0.10),
      child: Text(
        name.isNotEmpty ? name.characters.first : '?',
        style: TextStyle(
          color: primary,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _status(bool active) {
    final color = active ? primary : _colors.error;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 9,
        vertical: 5,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        active ? 'نشط' : 'متوقف',
        style: TextStyle(
          color: color,
          fontSize: 10,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _rating(double rating) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.star, color: gold, size: 16),
        const SizedBox(width: 3),
        Text(
          rating.toStringAsFixed(1),
          style: const TextStyle(fontSize: 12),
        ),
      ],
    );
  }

  // =========================================================
  // Actions
  // =========================================================

  Widget _products(Supplier supplier) => IconButton(
    tooltip: 'منتجات المورد',
    onPressed: () => AppNavigation.supplierProducts(context, supplier.id),
    icon: Icon(Icons.inventory_2_outlined, color: _colors.primary),
  );

  Widget _actions(Supplier supplier) {
    return PopupMenuButton<String>(
      tooltip: 'الإجراءات',
      icon: const Icon(Icons.more_vert, size: 20),
      onSelected: (value) {
        final bloc = context.read<SupplierBloc>();

        switch (value) {
          case 'details':
            _showDetails(supplier);
            break;

          case 'products':
            AppNavigation.supplierProducts(context, supplier.id);
            break;

          case 'edit':
            _openForm(supplier: supplier);
            break;

          case 'favorite':
            bloc.add(SupplierEvent(
              type: SupplierEventType.togglePreferred,
              id: supplier.id,
              isPreferred: !supplier.isPreferred,
            ));
            break;

          case 'status':
            bloc.add(SupplierEvent(
              type: SupplierEventType.toggleStatus,
              id: supplier.id,
              isActive: !supplier.isActive,
            ));
            break;

          case 'balance':
            _showBalanceDialog(supplier);
            break;

          case 'rating':
            _showRatingDialog(supplier);
            break;

          case 'archive':
            bloc.add(SupplierEvent(
              type: SupplierEventType.archive,
              id: supplier.id,
            ));
            break;

          case 'delete':
            _confirmDelete(supplier);
            break;
        }
      },
      itemBuilder: (_) => [
        const PopupMenuItem(
          value: 'details',
          child: _MenuItem(Icons.visibility_outlined, 'التفاصيل'),
        ),
        const PopupMenuItem(
          value: 'products',
          child: _MenuItem(Icons.inventory_2_outlined, 'منتجات المورد'),
        ),
        const PopupMenuItem(
          value: 'edit',
          child: _MenuItem(Icons.edit_outlined, 'تعديل'),
        ),
        PopupMenuItem(
          value: 'favorite',
          child: _MenuItem(
            Icons.star_outline,
            supplier.isPreferred ? 'إزالة من المفضلين' : 'إضافة للمفضلين',
          ),
        ),
        PopupMenuItem(
          value: 'status',
          child: _MenuItem(
            Icons.toggle_on_outlined,
            supplier.isActive ? 'إيقاف المورد' : 'تفعيل المورد',
          ),
        ),
        const PopupMenuItem(
          value: 'balance',
          child: _MenuItem(
            Icons.account_balance_wallet_outlined,
            'تعديل الرصيد',
          ),
        ),
        const PopupMenuItem(
          value: 'rating',
          child: _MenuItem(Icons.star_outline, 'تعديل التقييم'),
        ),
        const PopupMenuItem(
          value: 'archive',
          child: _MenuItem(Icons.archive_outlined, 'أرشفة'),
        ),
        PopupMenuItem(
          value: 'delete',
          child: _MenuItem(
            Icons.delete_outline,
            'حذف',
            color: _colors.error,
          ),
        ),
      ],
    );
  }

  void _showBalanceDialog(Supplier supplier) {
    final controller = TextEditingController(
      text: supplier.currentBalance.toString(),
    );

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('تعديل رصيد المورد'),
        content: TextField(
          controller: controller,
          keyboardType: const TextInputType.numberWithOptions(
            decimal: true,
            signed: true,
          ),
          decoration: const InputDecoration(
            labelText: 'الرصيد الجديد',
            suffixText: 'د.ل',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('إلغاء'),
          ),
          FilledButton(
            onPressed: () {
              final balance = double.tryParse(controller.text);

              if (balance == null) return;

              context.read<SupplierBloc>().add(SupplierEvent(
                    type: SupplierEventType.updateBalance,
                    id: supplier.id,
                    balance: balance,
                  ));

              Navigator.pop(dialogContext);
            },
            child: const Text('حفظ'),
          ),
        ],
      ),
    ).then((_) => controller.dispose());
  }

  void _showRatingDialog(Supplier supplier) {
    double rating = supplier.rating;

    showDialog(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: const Text('تقييم المورد'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                rating.toStringAsFixed(1),
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Slider(
                value: rating.clamp(0, 5),
                min: 0,
                max: 5,
                divisions: 10,
                activeColor: gold,
                onChanged: (value) {
                  setDialogState(() => rating = value);
                },
              ),
              const Text('من 0 إلى 5 نجوم'),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('إلغاء'),
            ),
            FilledButton(
              onPressed: () {
                context.read<SupplierBloc>().add(SupplierEvent(
                      type: SupplierEventType.updateRating,
                      id: supplier.id,
                      rating: rating,
                    ));
                Navigator.pop(dialogContext);
              },
              child: const Text('حفظ'),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatData {
  final String title;
  final String value;
  final IconData icon;
  final Color color;

  const _StatData({
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
  });
}

class _MenuItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final Color? color;

  const _MenuItem(
    this.icon,
    this.title, {
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 18, color: color),
        const SizedBox(width: 10),
        Text(
          title,
          style: TextStyle(color: color),
        ),
      ],
    );
  }
}
