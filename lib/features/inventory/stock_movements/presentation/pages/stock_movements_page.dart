import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../app/theme/app_colors.dart';
import '../bloc/stock_movements_bloc.dart';
import '../bloc/stock_movements_event.dart';
import '../bloc/stock_movements_state.dart';
import '../../domain/entities/stock_movement.dart';

class StockMovementsPage extends StatefulWidget {
  const StockMovementsPage({super.key});

  @override
  State<StockMovementsPage> createState() => _StockMovementsPageState();
}

class _StockMovementsPageState extends State<StockMovementsPage> {
  final TextEditingController _searchController = TextEditingController();

  String _searchQuery = '';
  String? _selectedType;

  DateTimeRange? _dateRange;

  bool _initialized = false;

  static const int _pageSize = 20;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (!_initialized) {
      _initialized = true;

      final bloc = context.read<StockMovementsBloc>();

      bloc.add(
        const StockMovementsEvent.loadAll(
          limit: _pageSize,
          offset: 0,
        ),
      );

      bloc.add(
        const StockMovementsEvent.loadStatistics(),
      );
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  // =====================================================
  // Helpers
  // =====================================================

  String _formatNumber(double value) {
    return value.toStringAsFixed(2);
  }

  String _formatDate(DateTime date) {
    final day = date.day.toString().padLeft(2, '0');
    final month = date.month.toString().padLeft(2, '0');

    return '$day/$month/${date.year}';
  }

  String _formatDateTime(DateTime date) {
    final day = date.day.toString().padLeft(2, '0');
    final month = date.month.toString().padLeft(2, '0');

    final hour = date.hour.toString().padLeft(2, '0');
    final minute = date.minute.toString().padLeft(2, '0');

    return '$day/$month/${date.year} - $hour:$minute';
  }

  String _movementTypeLabel(String type) {
    switch (type) {
      case 'in':
        return 'إدخال مخزون';

      case 'purchase':
        return 'شراء';

      case 'out':
        return 'إخراج مخزون';

      case 'sale':
        return 'بيع';

      case 'return':
        return 'مرتجع';

      case 'adjustment':
        return 'تسوية مخزون';

      case 'transfer_in':
        return 'تحويل وارد';

      case 'transfer_out':
        return 'تحويل صادر';

      default:
        return type;
    }
  }

  IconData _movementIcon(String type) {
    switch (type) {
      case 'in':
      case 'purchase':
      case 'return':
      case 'transfer_in':
        return Icons.south_west_rounded;

      case 'out':
      case 'sale':
      case 'transfer_out':
        return Icons.north_east_rounded;

      case 'adjustment':
        return Icons.tune_rounded;

      default:
        return Icons.swap_horiz_rounded;
    }
  }

  Color _movementColor(String type) {
    switch (type) {
      case 'in':
      case 'purchase':
      case 'return':
      case 'transfer_in':
        return AppColors.success;

      case 'out':
      case 'sale':
      case 'transfer_out':
        return AppColors.error;

      case 'adjustment':
        return AppColors.warning;

      default:
        return AppColors.info;
    }
  }

  String _movementNumber(StockMovement movement) {
    return movement.movementNumber?.isNotEmpty == true
        ? movement.movementNumber!
        : '#${movement.id}';
  }

  // =====================================================
  // Search and Filter
  // =====================================================

  List<StockMovement> _filterMovements(
    List<StockMovement> movements,
  ) {
    return movements.where((movement) {
      // Search
      if (_searchQuery.isNotEmpty) {
        final query = _searchQuery.toLowerCase();

        final searchable = [
          movement.id.toString(),
          movement.movementNumber ?? '',
          movement.productId.toString(),
          movement.storeId.toString(),
          movement.unitName,
          movement.note ?? '',
          movement.referenceType ?? '',
          movement.referenceId?.toString() ?? '',
        ].join(' ').toLowerCase();

        if (!searchable.contains(query)) {
          return false;
        }
      }

      // Type
      if (_selectedType != null && movement.movementType != _selectedType) {
        return false;
      }

      // Date
      if (_dateRange != null) {
        final date = movement.movementDate;

        final start = DateTime(
          _dateRange!.start.year,
          _dateRange!.start.month,
          _dateRange!.start.day,
        );

        final end = DateTime(
          _dateRange!.end.year,
          _dateRange!.end.month,
          _dateRange!.end.day,
          23,
          59,
          59,
        );

        if (date.isBefore(start) || date.isAfter(end)) {
          return false;
        }
      }

      return true;
    }).toList();
  }

  void _onSearchChanged(String value) {
    setState(() {
      _searchQuery = value.trim();
    });
  }

  void _onTypeChanged(String? value) {
    setState(() {
      _selectedType = value;
    });
  }

  Future<void> _selectDateRange() async {
    final now = DateTime.now();

    final result = await showDateRangePicker(
      context: context,
      firstDate: DateTime(2020),
      lastDate: DateTime(now.year + 5),
      initialDateRange: _dateRange,
      builder: (context, child) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: child!,
        );
      },
    );

    if (result == null || !mounted) return;

    setState(() {
      _dateRange = result;
    });
  }

  void _clearFilters() {
    setState(() {
      _searchController.clear();
      _searchQuery = '';
      _selectedType = null;
      _dateRange = null;
    });
  }

  // =====================================================
  // Data Actions
  // =====================================================

  Future<void> _refresh() async {
    final bloc = context.read<StockMovementsBloc>();
    final refreshed = bloc.stream.firstWhere(
      (state) => !state.isLoading && !state.isLoadingStatistics,
    );

    bloc.add(
      const StockMovementsEvent.loadAll(
        limit: _pageSize,
        offset: 0,
      ),
    );

    bloc.add(
      const StockMovementsEvent.loadStatistics(),
    );

    await refreshed;
  }

  void _loadNextPage(StockMovementsState state) {
    if (state.isLoading || !state.hasMore) return;

    final nextOffset = (state.currentPage + 1) * state.pageSize;

    context.read<StockMovementsBloc>().add(
          StockMovementsEvent.loadAll(
            limit: state.pageSize,
            offset: nextOffset,
          ),
        );
  }

  void _loadPreviousPage(StockMovementsState state) {
    if (state.isLoading || state.currentPage <= 0) return;

    final previousOffset = (state.currentPage - 1) * state.pageSize;

    context.read<StockMovementsBloc>().add(
          StockMovementsEvent.loadAll(
            limit: state.pageSize,
            offset: previousOffset,
          ),
        );
  }

  void _showMovementDetails(StockMovement movement) {
    showDialog(
      context: context,
      builder: (context) {
        return MovementDetailsDialog(
          movement: movement,
          formatNumber: _formatNumber,
          formatDateTime: _formatDateTime,
          movementTypeLabel: _movementTypeLabel,
          movementColor: _movementColor,
          movementIcon: _movementIcon,
        );
      },
    );
  }

  // =====================================================
  // Build
  // =====================================================

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return BlocConsumer<StockMovementsBloc, StockMovementsState>(
      listenWhen: (previous, current) =>
          previous.errorMessage != current.errorMessage ||
          previous.statisticsError != current.statisticsError ||
          previous.recordError != current.recordError ||
          previous.transferError != current.transferError,
      listener: (context, state) {
        final error = state.recordError ??
            state.transferError ??
            state.errorMessage ??
            state.statisticsError;

        if (error != null && error.isNotEmpty) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(error),
              backgroundColor: colors.error,
            ),
          );
          context.read<StockMovementsBloc>().add(
                const StockMovementsEvent.clearError(),
              );
        }
      },
      builder: (context, state) {
        final movements = _filterMovements(state.movements);

        return Scaffold(
          backgroundColor: theme.scaffoldBackgroundColor,
          body: SafeArea(
            child: RefreshIndicator(
              onRefresh: _refresh,
              child: CustomScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                slivers: [
                  SliverPadding(
                    padding: const EdgeInsets.all(20),
                    sliver: SliverList(
                      delegate: SliverChildListDelegate([
                        _buildHeader(context),
                        const SizedBox(height: 24),
                        _buildStatistics(context, state),
                        const SizedBox(height: 24),
                        _buildFilters(context),
                        const SizedBox(height: 18),
                        _buildResultsHeader(
                          context,
                          movements.length,
                          state.movements.length,
                        ),
                        const SizedBox(height: 14),
                        if (state.isLoading && state.movements.isEmpty)
                          const _LoadingState()
                        else if (state.errorMessage != null &&
                            state.movements.isEmpty)
                          _ErrorState(
                            message: state.errorMessage!,
                            onRetry: _refresh,
                          )
                        else if (movements.isEmpty)
                          _EmptyState(
                            searching: _searchQuery.isNotEmpty ||
                                _selectedType != null ||
                                _dateRange != null,
                            onClear: _clearFilters,
                          )
                        else
                          _buildMovementsContent(
                            context,
                            movements,
                          ),
                        const SizedBox(height: 20),
                        _buildPagination(context, state),
                        const SizedBox(height: 30),
                      ]),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  // =====================================================
  // Header
  // =====================================================

  Widget _buildHeader(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return LayoutBuilder(
      builder: (context, constraints) {
        final compact = constraints.maxWidth < 550;

        final title = Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'حركات المخزون',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: colors.onSurface,
                  ),
            ),
            const SizedBox(height: 5),
            Text(
              'متابعة جميع عمليات الإدخال والإخراج والتحويل والتسوية',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
            ),
          ],
        );

        final actions = Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            OutlinedButton.icon(
              onPressed: _refresh,
              icon: const Icon(Icons.refresh_rounded, size: 19),
              label: const Text('تحديث'),
            ),
          ],
        );

        if (compact) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              title,
              const SizedBox(height: 14),
              actions,
            ],
          );
        }

        return Row(
          children: [
            Expanded(child: title),
            actions,
          ],
        );
      },
    );
  }

  // =====================================================
  // Statistics
  // =====================================================

  Widget _buildStatistics(
    BuildContext context,
    StockMovementsState state,
  ) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;

        final columns = width >= 1100
            ? 5
            : width >= 650
                ? 3
                : 2;

        final cards = [
          _StatisticsCard(
            title: 'إجمالي الحركات',
            value: state.totalMovements.toString(),
            icon: Icons.swap_horiz_rounded,
            color: AppColors.info,
          ),
          _StatisticsCard(
            title: 'حركات الوارد',
            value: state.incomingCount.toString(),
            icon: Icons.south_west_rounded,
            color: AppColors.success,
          ),
          _StatisticsCard(
            title: 'حركات الصادر',
            value: state.outgoingCount.toString(),
            icon: Icons.north_east_rounded,
            color: AppColors.error,
          ),
          _StatisticsCard(
            title: 'التسويات',
            value: state.adjustmentCount.toString(),
            icon: Icons.tune_rounded,
            color: AppColors.warning,
          ),
          _StatisticsCard(
            title: 'التحويلات',
            value: state.transferCount.toString(),
            icon: Icons.compare_arrows_rounded,
            color: AppColors.secondary,
          ),
        ];

        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: cards.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: columns,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            mainAxisExtent: 108,
          ),
          itemBuilder: (context, index) => cards[index],
        );
      },
    );
  }

  // =====================================================
  // Filters
  // =====================================================

  Widget _buildFilters(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: colors.outlineVariant.withValues(alpha: 0.6),
        ),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final compact = constraints.maxWidth < 700;

          final search = TextField(
            controller: _searchController,
            onChanged: _onSearchChanged,
            decoration: InputDecoration(
              hintText: 'بحث برقم الحركة أو المنتج أو الملاحظة...',
              prefixIcon: const Icon(Icons.search_rounded),
              suffixIcon: _searchQuery.isNotEmpty
                  ? IconButton(
                      onPressed: () {
                        _searchController.clear();
                        _onSearchChanged('');
                      },
                      icon: const Icon(Icons.close_rounded),
                    )
                  : null,
            ),
          );

          final typeFilter = DropdownButtonFormField<String>(
            initialValue: _selectedType,
            isExpanded: true,
            decoration: const InputDecoration(
              labelText: 'نوع الحركة',
              prefixIcon: Icon(Icons.filter_list_rounded),
            ),
            items: const [
              DropdownMenuItem(
                value: null,
                child: Text('جميع الحركات'),
              ),
              DropdownMenuItem(
                value: 'in',
                child: Text('إدخال مخزون'),
              ),
              DropdownMenuItem(
                value: 'purchase',
                child: Text('شراء'),
              ),
              DropdownMenuItem(
                value: 'out',
                child: Text('إخراج مخزون'),
              ),
              DropdownMenuItem(
                value: 'sale',
                child: Text('بيع'),
              ),
              DropdownMenuItem(
                value: 'return',
                child: Text('مرتجع'),
              ),
              DropdownMenuItem(
                value: 'adjustment',
                child: Text('تسوية'),
              ),
              DropdownMenuItem(
                value: 'transfer_in',
                child: Text('تحويل وارد'),
              ),
              DropdownMenuItem(
                value: 'transfer_out',
                child: Text('تحويل صادر'),
              ),
            ],
            onChanged: _onTypeChanged,
          );

          final dateButton = OutlinedButton.icon(
            onPressed: _selectDateRange,
            icon: const Icon(Icons.calendar_month_rounded),
            label: Text(
              _dateRange == null
                  ? 'تحديد الفترة'
                  : '${_formatDate(_dateRange!.start)} - '
                      '${_formatDate(_dateRange!.end)}',
              overflow: TextOverflow.ellipsis,
            ),
          );

          final clearButton = TextButton.icon(
            onPressed: _clearFilters,
            icon: const Icon(Icons.restart_alt_rounded),
            label: const Text('مسح الفلاتر'),
          );

          if (compact) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                search,
                const SizedBox(height: 12),
                typeFilter,
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    dateButton,
                    clearButton,
                  ],
                ),
              ],
            );
          }

          return Column(
            children: [
              search,
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(child: typeFilter),
                  const SizedBox(width: 12),
                  dateButton,
                  const SizedBox(width: 8),
                  clearButton,
                ],
              ),
            ],
          );
        },
      ),
    );
  }

  // =====================================================
  // Results Header
  // =====================================================

  Widget _buildResultsHeader(
    BuildContext context,
    int filteredCount,
    int totalCount,
  ) {
    final colors = Theme.of(context).colorScheme;

    return Row(
      children: [
        Icon(
          Icons.receipt_long_rounded,
          color: colors.primary,
          size: 21,
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            'سجل الحركات',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
        ),
        Text(
          '$filteredCount من $totalCount',
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: colors.onSurfaceVariant,
                fontWeight: FontWeight.bold,
              ),
        ),
      ],
    );
  }

  // =====================================================
  // Movements Content
  // =====================================================

  Widget _buildMovementsContent(
    BuildContext context,
    List<StockMovement> movements,
  ) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth < 750) {
          return Column(
            children: movements.map((movement) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: MovementCard(
                  movement: movement,
                  movementNumber: _movementNumber(movement),
                  movementTypeLabel: _movementTypeLabel(movement.movementType),
                  movementColor: _movementColor(movement.movementType),
                  movementIcon: _movementIcon(movement.movementType),
                  formatNumber: _formatNumber,
                  formatDate: _formatDateTime,
                  onTap: () => _showMovementDetails(movement),
                ),
              );
            }).toList(),
          );
        }

        return MovementTable(
          movements: movements,
          movementNumber: _movementNumber,
          movementTypeLabel: _movementTypeLabel,
          movementColor: _movementColor,
          movementIcon: _movementIcon,
          formatNumber: _formatNumber,
          formatDate: _formatDateTime,
          onTap: _showMovementDetails,
        );
      },
    );
  }

  // =====================================================
  // Pagination
  // =====================================================

  Widget _buildPagination(
    BuildContext context,
    StockMovementsState state,
  ) {
    final colors = Theme.of(context).colorScheme;

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        IconButton.outlined(
          tooltip: 'الصفحة السابقة',
          onPressed: state.currentPage > 0 && !state.isLoading
              ? () => _loadPreviousPage(state)
              : null,
          icon: const Icon(Icons.chevron_right_rounded),
        ),
        const SizedBox(width: 16),
        Text(
          'الصفحة ${state.currentPage + 1}',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: colors.onSurface,
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(width: 16),
        IconButton.outlined(
          tooltip: 'الصفحة التالية',
          onPressed: state.hasMore && !state.isLoading
              ? () => _loadNextPage(state)
              : null,
          icon: const Icon(Icons.chevron_left_rounded),
        ),
        if (state.isLoading) ...[
          const SizedBox(width: 12),
          const SizedBox(
            width: 18,
            height: 18,
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
        ],
      ],
    );
  }
}

// =========================================================
// Statistics Card
// =========================================================

class _StatisticsCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;

  const _StatisticsCard({
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: colors.outlineVariant.withValues(alpha: 0.6),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(13),
            ),
            child: Icon(icon, color: color, size: 21),
          ),
          const SizedBox(width: 11),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  value,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: colors.onSurface,
                      ),
                ),
                const SizedBox(height: 3),
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: colors.onSurfaceVariant,
                        fontSize: 11,
                      ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// =========================================================
// Movement Card - Mobile
// =========================================================

class MovementCard extends StatelessWidget {
  final StockMovement movement;
  final String movementNumber;
  final String movementTypeLabel;
  final Color movementColor;
  final IconData movementIcon;
  final String Function(double) formatNumber;
  final String Function(DateTime) formatDate;
  final VoidCallback onTap;

  const MovementCard({
    super.key,
    required this.movement,
    required this.movementNumber,
    required this.movementTypeLabel,
    required this.movementColor,
    required this.movementIcon,
    required this.formatNumber,
    required this.formatDate,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Material(
      color: colors.surface,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: colors.outlineVariant.withValues(alpha: 0.6),
            ),
          ),
          child: Column(
            children: [
              Row(
                children: [
                  Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      color: movementColor.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      movementIcon,
                      color: movementColor,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          movementNumber,
                          style:
                              Theme.of(context).textTheme.titleSmall?.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          movementTypeLabel,
                          style: TextStyle(
                            fontSize: 12,
                            color: movementColor,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Icon(
                    Icons.arrow_back_ios_new_rounded,
                    size: 15,
                    color: colors.onSurfaceVariant,
                  ),
                ],
              ),
              const Divider(height: 25),
              Row(
                children: [
                  Expanded(
                    child: _MovementInfo(
                      label: 'المنتج',
                      value: '#${movement.productId}',
                    ),
                  ),
                  Expanded(
                    child: _MovementInfo(
                      label: 'المخزن',
                      value: '#${movement.storeId}',
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 15),
              Row(
                children: [
                  Expanded(
                    child: _MovementInfo(
                      label: 'الكمية',
                      value:
                          '${formatNumber(movement.enteredQuantity)} ${movement.unitName}',
                    ),
                  ),
                  Expanded(
                    child: _MovementInfo(
                      label: 'التكلفة الإجمالية',
                      value: formatNumber(movement.totalCost),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 15),
              Row(
                children: [
                  Icon(
                    Icons.calendar_today_rounded,
                    size: 14,
                    color: colors.onSurfaceVariant,
                  ),
                  const SizedBox(width: 7),
                  Expanded(
                    child: Text(
                      formatDate(movement.movementDate),
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ),
                  Text(
                    'عرض التفاصيل',
                    style: TextStyle(
                      color: colors.primary,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// =========================================================
// Movement Table - Desktop
// =========================================================

class MovementTable extends StatelessWidget {
  final List<StockMovement> movements;
  final String Function(StockMovement) movementNumber;
  final String Function(String) movementTypeLabel;
  final Color Function(String) movementColor;
  final IconData Function(String) movementIcon;
  final String Function(double) formatNumber;
  final String Function(DateTime) formatDate;
  final ValueChanged<StockMovement> onTap;

  const MovementTable({
    super.key,
    required this.movements,
    required this.movementNumber,
    required this.movementTypeLabel,
    required this.movementColor,
    required this.movementIcon,
    required this.formatNumber,
    required this.formatDate,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: colors.outlineVariant.withValues(alpha: 0.6),
        ),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: DataTable(
            headingRowHeight: 54,
            dataRowMinHeight: 65,
            dataRowMaxHeight: 75,
            columnSpacing: 25,
            horizontalMargin: 18,
            headingRowColor: WidgetStatePropertyAll(
              colors.surfaceContainerHighest.withValues(alpha: 0.55),
            ),
            columns: const [
              DataColumn(label: Text('رقم الحركة')),
              DataColumn(label: Text('نوع الحركة')),
              DataColumn(label: Text('المنتج')),
              DataColumn(label: Text('المخزن')),
              DataColumn(label: Text('الكمية')),
              DataColumn(label: Text('التكلفة')),
              DataColumn(label: Text('التاريخ')),
              DataColumn(label: Text('التفاصيل')),
            ],
            rows: movements.map((movement) {
              final color = movementColor(movement.movementType);

              return DataRow(
                onSelectChanged: (_) => onTap(movement),
                cells: [
                  DataCell(
                    Text(
                      movementNumber(movement),
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  DataCell(
                    _MovementTypeBadge(
                      label: movementTypeLabel(
                        movement.movementType,
                      ),
                      color: color,
                      icon: movementIcon(movement.movementType),
                    ),
                  ),
                  DataCell(
                    Text('#${movement.productId}'),
                  ),
                  DataCell(
                    Text('#${movement.storeId}'),
                  ),
                  DataCell(
                    Text(
                      '${formatNumber(movement.enteredQuantity)} ${movement.unitName}',
                    ),
                  ),
                  DataCell(
                    Text(formatNumber(movement.totalCost)),
                  ),
                  DataCell(
                    Text(formatDate(movement.movementDate)),
                  ),
                  DataCell(
                    IconButton(
                      tooltip: 'عرض التفاصيل',
                      onPressed: () => onTap(movement),
                      icon: Icon(
                        Icons.visibility_outlined,
                        color: colors.primary,
                      ),
                    ),
                  ),
                ],
              );
            }).toList(),
          ),
        ),
      ),
    );
  }
}

// =========================================================
// Movement Type Badge
// =========================================================

class _MovementTypeBadge extends StatelessWidget {
  final String label;
  final Color color;
  final IconData icon;

  const _MovementTypeBadge({
    required this.label,
    required this.color,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 6,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(9),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: color, size: 15),
          const SizedBox(width: 6),
          Text(
            label,
            style: TextStyle(
              color: color,
              fontSize: 11,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

// =========================================================
// Movement Details Dialog
// =========================================================

class MovementDetailsDialog extends StatelessWidget {
  final StockMovement movement;

  final String Function(double) formatNumber;
  final String Function(DateTime) formatDateTime;
  final String Function(String) movementTypeLabel;
  final Color Function(String) movementColor;
  final IconData Function(String) movementIcon;

  const MovementDetailsDialog({
    super.key,
    required this.movement,
    required this.formatNumber,
    required this.formatDateTime,
    required this.movementTypeLabel,
    required this.movementColor,
    required this.movementIcon,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    final typeColor = movementColor(movement.movementType);

    return Dialog(
      insetPadding: const EdgeInsets.all(16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(22),
      ),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 550),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  Container(
                    width: 45,
                    height: 45,
                    decoration: BoxDecoration(
                      color: typeColor.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Icon(
                      movementIcon(movement.movementType),
                      color: typeColor,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'تفاصيل حركة المخزون',
                          style:
                              Theme.of(context).textTheme.titleMedium?.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          movement.movementNumber ?? '#${movement.id}',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.close_rounded),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              _MovementTypeBadge(
                label: movementTypeLabel(movement.movementType),
                color: typeColor,
                icon: movementIcon(movement.movementType),
              ),
              const SizedBox(height: 18),
              _DetailSection(
                title: 'البيانات الأساسية',
                children: [
                  _DetailRow(
                    label: 'رقم الحركة',
                    value: movement.movementNumber ?? '#${movement.id}',
                  ),
                  _DetailRow(
                    label: 'نوع الحركة',
                    value: movementTypeLabel(movement.movementType),
                  ),
                  _DetailRow(
                    label: 'رقم المنتج',
                    value: movement.productId.toString(),
                  ),
                  _DetailRow(
                    label: 'رقم المخزن',
                    value: movement.storeId.toString(),
                  ),
                  _DetailRow(
                    label: 'معرف وحدة المنتج',
                    value: movement.productUnitId?.toString() ?? '—',
                  ),
                  _DetailRow(
                    label: 'تاريخ الحركة',
                    value: formatDateTime(movement.movementDate),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              _DetailSection(
                title: 'بيانات الكمية',
                children: [
                  _DetailRow(
                    label: 'الكمية المدخلة',
                    value:
                        '${formatNumber(movement.enteredQuantity)} ${movement.unitName}',
                  ),
                  _DetailRow(
                    label: 'معامل التحويل',
                    value: formatNumber(movement.conversionFactor),
                  ),
                  _DetailRow(
                    label: 'الكمية الأساسية',
                    value: formatNumber(movement.quantity),
                  ),
                  _DetailRow(
                    label: 'الرصيد السابق',
                    value: formatNumber(movement.previousQuantity),
                  ),
                  _DetailRow(
                    label: 'الرصيد الجديد',
                    value: formatNumber(movement.newQuantity),
                  ),
                  _DetailRow(
                    label: 'الفرق',
                    value: formatNumber(movement.difference),
                    valueColor: movement.difference >= 0
                        ? AppColors.success
                        : AppColors.error,
                  ),
                ],
              ),
              const SizedBox(height: 16),
              _DetailSection(
                title: 'التكاليف',
                children: [
                  _DetailRow(
                    label: 'تكلفة الوحدة',
                    value: formatNumber(movement.unitCost),
                  ),
                  _DetailRow(
                    label: 'التكلفة الإجمالية',
                    value: formatNumber(movement.totalCost),
                    valueColor: colors.primary,
                  ),
                ],
              ),
              const SizedBox(height: 16),
              _DetailSection(
                title: 'المرجع والملاحظات',
                children: [
                  _DetailRow(
                    label: 'نوع المرجع',
                    value: movement.referenceType ?? '—',
                  ),
                  _DetailRow(
                    label: 'رقم المرجع',
                    value: movement.referenceId?.toString() ?? '—',
                  ),
                  _DetailRow(
                    label: 'أنشئت بواسطة',
                    value: movement.createdBy?.toString() ?? '—',
                  ),
                  _DetailRow(
                    label: 'الملاحظات',
                    value: movement.note?.isNotEmpty == true
                        ? movement.note!
                        : 'لا توجد ملاحظات',
                  ),
                  _DetailRow(
                    label: 'تاريخ الإنشاء',
                    value: formatDateTime(movement.createdAt),
                  ),
                ],
              ),
              const SizedBox(height: 22),
              FilledButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('إغلاق'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// =========================================================
// Detail Section
// =========================================================

class _DetailSection extends StatelessWidget {
  final String title;
  final List<Widget> children;

  const _DetailSection({
    required this.title,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: colors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: colors.outlineVariant.withValues(alpha: 0.5),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: colors.primary,
                ),
          ),
          const SizedBox(height: 10),
          ...children,
        ],
      ),
    );
  }
}

// =========================================================
// Detail Row
// =========================================================

class _DetailRow extends StatelessWidget {
  final String label;
  final String value;
  final Color? valueColor;

  const _DetailRow({
    required this.label,
    required this.value,
    this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Text(
              label,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
            ),
          ),
          const SizedBox(width: 12),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: valueColor ?? colors.onSurface,
                    fontWeight: FontWeight.bold,
                  ),
            ),
          ),
        ],
      ),
    );
  }
}

// =========================================================
// Movement Info
// =========================================================

class _MovementInfo extends StatelessWidget {
  final String label;
  final String value;

  const _MovementInfo({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: colors.onSurfaceVariant,
                fontSize: 11,
              ),
        ),
        const SizedBox(height: 5),
        Text(
          value,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
      ],
    );
  }
}

// =========================================================
// Loading State
// =========================================================

class _LoadingState extends StatelessWidget {
  const _LoadingState();

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.all(55),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(18),
      ),
      child: const Center(
        child: CircularProgressIndicator(),
      ),
    );
  }
}

// =========================================================
// Empty State
// =========================================================

class _EmptyState extends StatelessWidget {
  final bool searching;
  final VoidCallback onClear;

  const _EmptyState({
    required this.searching,
    required this.onClear,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: 20,
        vertical: 50,
      ),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: colors.outlineVariant.withValues(alpha: 0.5),
        ),
      ),
      child: Column(
        children: [
          Container(
            width: 75,
            height: 75,
            decoration: BoxDecoration(
              color: colors.primaryContainer,
              borderRadius: BorderRadius.circular(24),
            ),
            child: Icon(
              searching ? Icons.search_off_rounded : Icons.swap_horiz_rounded,
              size: 36,
              color: colors.primary,
            ),
          ),
          const SizedBox(height: 18),
          Text(
            searching ? 'لا توجد نتائج مطابقة' : 'لا توجد حركات مخزون حتى الآن',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 8),
          Text(
            searching
                ? 'جرّب تغيير البحث أو الفلاتر'
                : 'ستظهر هنا جميع عمليات حركة المخزون',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
          ),
          if (searching) ...[
            const SizedBox(height: 18),
            OutlinedButton.icon(
              onPressed: onClear,
              icon: const Icon(Icons.restart_alt_rounded),
              label: const Text('مسح الفلاتر'),
            ),
          ],
        ],
      ),
    );
  }
}

// =========================================================
// Error State
// =========================================================

class _ErrorState extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const _ErrorState({
    required this.message,
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(35),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: colors.error.withValues(alpha: 0.3),
        ),
      ),
      child: Column(
        children: [
          Icon(
            Icons.error_outline_rounded,
            color: colors.error,
            size: 45,
          ),
          const SizedBox(height: 12),
          const Text(
            'تعذر تحميل حركات المخزون',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            message,
            textAlign: TextAlign.center,
            style: TextStyle(color: colors.onSurfaceVariant),
          ),
          const SizedBox(height: 18),
          FilledButton.icon(
            onPressed: onRetry,
            icon: const Icon(Icons.refresh_rounded),
            label: const Text('إعادة المحاولة'),
          ),
        ],
      ),
    );
  }
}
