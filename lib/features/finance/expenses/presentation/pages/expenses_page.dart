import 'dart:ui' as ui;
import 'expense_editor.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import '../../domain/entities/expense.dart';
import '../bloc/expenses_bloc.dart';
import '../bloc/expenses_event.dart';
import '../bloc/expenses_state.dart';

class ExpensesPage extends StatefulWidget {
  final int? currentUserId;
  final VoidCallback? onAddExpense;
  final ValueChanged<Expense>? onExpenseTap;
  final ValueChanged<Expense>? onEditExpense;

  const ExpensesPage({
    super.key,
    this.currentUserId,
    this.onAddExpense,
    this.onExpenseTap,
    this.onEditExpense,
  });

  @override
  State<ExpensesPage> createState() => _ExpensesPageState();
}

class _ExpensesPageState extends State<ExpensesPage> {
  final TextEditingController _searchController = TextEditingController();

  String _selectedFilter = 'all';

  static const Color _primary = Color(0xFF087F5B);

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;

      final bloc = context.read<ExpensesBloc>();

      bloc.add(const ExpensesEvent.watchExpenses());
      bloc.add(const ExpensesEvent.loadStatistics());
      bloc.add(const ExpensesEvent.loadCounts());
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  // =====================================================
  // HELPERS
  // =====================================================

  String _money(double value) {
    return '${NumberFormat('#,##0.000', 'en').format(value)} د.ل';
  }

  String _date(DateTime date) {
    return DateFormat('yyyy/MM/dd', 'en').format(date);
  }

  Color _statusColor(String status) {
    switch (status) {
      case 'paid':
        return Colors.green;

      case 'draft':
        return Colors.orange;

      case 'cancelled':
        return Colors.red;

      default:
        return Colors.blueGrey;
    }
  }

  String _statusText(String status) {
    switch (status) {
      case 'paid':
        return 'مدفوع';

      case 'draft':
        return 'مسودة';

      case 'cancelled':
        return 'ملغي';

      default:
        return status;
    }
  }

  IconData _statusIcon(String status) {
    switch (status) {
      case 'paid':
        return Icons.check_circle_outline;

      case 'draft':
        return Icons.pending_outlined;

      case 'cancelled':
        return Icons.cancel_outlined;

      default:
        return Icons.receipt_long_outlined;
    }
  }

  // =====================================================
  // SEARCH
  // =====================================================

  void _search(String value) {
    setState(() {});

    context.read<ExpensesBloc>().add(
          ExpensesEvent.searchExpenses(
            keyword: value,
          ),
        );
  }

  // =====================================================
  // FILTER
  // =====================================================

  void _filter(String value) {
    setState(() {
      _selectedFilter = value;
    });

    final bloc = context.read<ExpensesBloc>();

    switch (value) {
      case 'paid':
      case 'draft':
      case 'cancelled':
        bloc.add(
          ExpensesEvent.filterByStatus(status: value),
        );
        break;

      default:
        bloc.add(const ExpensesEvent.clearFilters());
    }
  }

  // =====================================================
  // DATE FILTER
  // =====================================================

  Future<void> _selectDateRange() async {
    final now = DateTime.now();

    final result = await showDateRangePicker(
      context: context,
      firstDate: DateTime(2020),
      lastDate: DateTime(now.year + 5),
      initialDateRange: DateTimeRange(
        start: DateTime(now.year, now.month, 1),
        end: now,
      ),
      builder: (context, child) {
        return Directionality(
          textDirection: ui.TextDirection.rtl,
          child: child!,
        );
      },
    );

    if (result == null || !mounted) return;

    setState(() {
      _selectedFilter = 'date';
    });

    context.read<ExpensesBloc>().add(
          ExpensesEvent.filterByDateRange(
            startDate: DateTime(
              result.start.year,
              result.start.month,
              result.start.day,
            ),
            endDate: DateTime(
              result.end.year,
              result.end.month,
              result.end.day,
              23,
              59,
              59,
              999,
            ),
          ),
        );
  }

  // =====================================================
  // CANCEL DIALOG
  // =====================================================

  Future<void> _showCancelDialog(Expense expense) async {
    if (expense.status == 'cancelled') return;

    final expenseId = expense.id;
    if (expenseId == null || expenseId <= 0) {
      _showMessage('لا يمكن إلغاء مصروف غير محفوظ.');
      return;
    }

    if (widget.currentUserId == null || widget.currentUserId! <= 0) {
      _showMessage('معرف المستخدم الحالي غير متوفر');
      return;
    }

    final reasonController = TextEditingController();

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return Directionality(
          textDirection: ui.TextDirection.rtl,
          child: AlertDialog(
            title: const Text('إلغاء المصروف'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('هل تريد إلغاء المصروف ${expense.expenseNumber}؟'),
                const SizedBox(height: 16),
                TextField(
                  controller: reasonController,
                  maxLines: 3,
                  decoration: const InputDecoration(
                    labelText: 'سبب الإلغاء',
                    hintText: 'اكتب سبب إلغاء المصروف...',
                    border: OutlineInputBorder(),
                    alignLabelWithHint: true,
                  ),
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(dialogContext, false),
                child: const Text('رجوع'),
              ),
              FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: Colors.red,
                ),
                onPressed: () {
                  if (reasonController.text.trim().isEmpty) {
                    return;
                  }

                  Navigator.pop(dialogContext, true);
                },
                child: const Text('تأكيد الإلغاء'),
              ),
            ],
          ),
        );
      },
    );

    if (confirmed == true && mounted) {
      context.read<ExpensesBloc>().add(
            ExpensesEvent.cancelExpense(
              id: expenseId,
              cancelledBy: widget.currentUserId!,
              reason: reasonController.text.trim(),
            ),
          );
    }

    reasonController.dispose();
  }

  // =====================================================
  // MESSAGE
  // =====================================================

  void _showMessage(String message) {
    if (!mounted) return;

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          behavior: SnackBarBehavior.floating,
        ),
      );
  }

  // =====================================================
  // BUILD
  // =====================================================

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Directionality(
      textDirection: ui.TextDirection.rtl,
      child: Scaffold(
        backgroundColor: theme.scaffoldBackgroundColor,
        body: BlocConsumer<ExpensesBloc, ExpensesState>(
          listenWhen: (previous, current) =>
              previous.errorMessage != current.errorMessage ||
              previous.successMessage != current.successMessage,
          listener: (context, state) {
            if (state.errorMessage != null) {
              _showMessage(state.errorMessage!);
            }

            if (state.successMessage != null) {
              _showMessage(state.successMessage!);
            }
          },
          builder: (context, state) {
            return SafeArea(
              child: RefreshIndicator(
                onRefresh: () async {
                  context.read<ExpensesBloc>().add(
                        const ExpensesEvent.loadExpenses(),
                      );

                  context.read<ExpensesBloc>().add(
                        const ExpensesEvent.loadStatistics(),
                      );

                  context.read<ExpensesBloc>().add(
                        const ExpensesEvent.loadCounts(),
                      );
                },
                child: CustomScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  slivers: [
                    // HEADER
                    SliverToBoxAdapter(
                      child: _buildHeader(context),
                    ),

                    // STATISTICS
                    SliverToBoxAdapter(
                      child: _buildStatistics(state),
                    ),

                    // SEARCH
                    SliverToBoxAdapter(
                      child: _buildSearch(context),
                    ),

                    // FILTERS
                    SliverToBoxAdapter(
                      child: _buildFilters(context),
                    ),

                    // LIST HEADER
                    SliverToBoxAdapter(
                      child: _buildListHeader(state),
                    ),

                    // LIST
                    if (state.isLoading && state.expenses.isEmpty)
                      const SliverFillRemaining(
                        hasScrollBody: false,
                        child: Center(
                          child: CircularProgressIndicator(),
                        ),
                      )
                    else if (state.expenses.isEmpty)
                      SliverFillRemaining(
                        hasScrollBody: false,
                        child: _buildEmptyState(context),
                      )
                    else
                      SliverPadding(
                        padding: const EdgeInsets.fromLTRB(
                          16,
                          4,
                          16,
                          100,
                        ),
                        sliver: SliverLayoutBuilder(
                          builder: (context, constraints) {
                            final width = constraints.crossAxisExtent;

                            final columns = width >= 1200
                                ? 3
                                : width >= 750
                                    ? 2
                                    : 1;

                            if (columns == 1) {
                              return SliverList(
                                delegate: SliverChildBuilderDelegate(
                                  (context, index) {
                                    return Padding(
                                      padding: const EdgeInsets.only(
                                        bottom: 12,
                                      ),
                                      child: _buildExpenseCard(
                                        context,
                                        state.expenses[index],
                                      ),
                                    );
                                  },
                                  childCount: state.expenses.length,
                                ),
                              );
                            }

                            return SliverGrid(
                              delegate: SliverChildBuilderDelegate(
                                (context, index) {
                                  return _buildExpenseCard(
                                    context,
                                    state.expenses[index],
                                  );
                                },
                                childCount: state.expenses.length,
                              ),
                              gridDelegate:
                                  SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: columns,
                                mainAxisSpacing: 12,
                                crossAxisSpacing: 12,
                                mainAxisExtent: 180,
                              ),
                            );
                          },
                        ),
                      ),
                  ],
                ),
              ),
            );
          },
        ),
        floatingActionButton: FloatingActionButton.extended(
          heroTag: 'expenses-add',
          onPressed: widget.onAddExpense ?? () => editExpense(context, widget.currentUserId),
          backgroundColor: _primary,
          foregroundColor: Colors.white,
          icon: const Icon(Icons.add_rounded),
          label: const Text(
            'إضافة مصروف',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontFamily: 'Cairo',
            ),
          ),
        ),
      ),
    );
  }

  // =====================================================
  // HEADER
  // =====================================================

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 18, 16, 16),
      child: Row(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: _primary.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Icon(
              Icons.account_balance_wallet_rounded,
              color: _primary,
              size: 27,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'المصروفات',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w900,
                      ),
                ),
                Text(
                  'إدارة ومتابعة مصروفات المتجر',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                ),
              ],
            ),
          ),
          IconButton(
            tooltip: 'تحديث',
            onPressed: () {
              context.read<ExpensesBloc>().add(
                    const ExpensesEvent.loadExpenses(),
                  );

              context.read<ExpensesBloc>().add(
                    const ExpensesEvent.loadStatistics(),
                  );

              context.read<ExpensesBloc>().add(
                    const ExpensesEvent.loadCounts(),
                  );
            },
            icon: const Icon(Icons.refresh_rounded),
          ),
        ],
      ),
    );
  }

  // =====================================================
  // STATISTICS
  // =====================================================

  Widget _buildStatistics(ExpensesState state) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final compact = constraints.maxWidth < 450;

          final cards = [
            _StatData(
              title: 'إجمالي المصروفات',
              value: _money(state.totalExpenses),
              count: '${state.totalCount} مصروف',
              icon: Icons.payments_outlined,
              color: _primary,
            ),
            _StatData(
              title: 'المدفوعة',
              value: '${state.paidCount}',
              count: 'مصروف مدفوع',
              icon: Icons.check_circle_outline,
              color: Colors.green,
            ),
            _StatData(
              title: 'المسودات',
              value: '${state.draftCount}',
              count: 'مصروف غير مدفوع',
              icon: Icons.pending_actions_outlined,
              color: Colors.orange,
            ),
            _StatData(
              title: 'الملغاة',
              value: '${state.cancelledCount}',
              count: 'مصروف ملغي',
              icon: Icons.cancel_outlined,
              color: Colors.red,
            ),
          ];

          return GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: cards.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: compact ? 2 : 4,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              mainAxisExtent: 112,
            ),
            itemBuilder: (context, index) {
              return _buildStatCard(cards[index]);
            },
          );
        },
      ),
    );
  }

  Widget _buildStatCard(_StatData data) {
    return Card(
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
          color: Theme.of(context).dividerColor.withValues(alpha: 0.3),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  data.icon,
                  color: data.color,
                  size: 19,
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    data.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ),
              ],
            ),
            const Spacer(),
            FittedBox(
              fit: BoxFit.scaleDown,
              alignment: AlignmentDirectional.centerStart,
              child: Text(
                data.value,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w900,
                    ),
              ),
            ),
            Text(
              data.count,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
            ),
          ],
        ),
      ),
    );
  }

  // =====================================================
  // SEARCH
  // =====================================================

  Widget _buildSearch(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 12),
      child: TextField(
        controller: _searchController,
        onChanged: _search,
        decoration: InputDecoration(
          hintText: 'ابحث برقم المصروف أو العنوان أو المستلم...',
          prefixIcon: const Icon(Icons.search_rounded),
          suffixIcon: _searchController.text.isNotEmpty
              ? IconButton(
                  onPressed: () {
                    _searchController.clear();
                    _search('');
                  },
                  icon: const Icon(Icons.close_rounded),
                )
              : null,
          filled: true,
          fillColor: Theme.of(context).colorScheme.surface,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide(
              color: Theme.of(context).dividerColor,
            ),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide(
              color: Theme.of(context).dividerColor,
            ),
          ),
        ),
      ),
    );
  }

  // =====================================================
  // FILTERS
  // =====================================================

  Widget _buildFilters(BuildContext context) {
    final filters = [
      ('all', 'الكل', Icons.list_alt_rounded),
      ('paid', 'مدفوع', Icons.check_circle_outline),
      ('draft', 'مسودة', Icons.pending_outlined),
      ('cancelled', 'ملغي', Icons.cancel_outlined),
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                ...filters.map((filter) {
                  final selected = _selectedFilter == filter.$1;

                  return Padding(
                    padding: const EdgeInsetsDirectional.only(end: 8),
                    child: ChoiceChip(
                      selected: selected,
                      showCheckmark: false,
                      avatar: Icon(
                        filter.$3,
                        size: 17,
                        color: selected
                            ? Colors.white
                            : Theme.of(context).colorScheme.onSurface,
                      ),
                      label: Text(filter.$2),
                      selectedColor: _primary,
                      labelStyle: TextStyle(
                        color: selected
                            ? Colors.white
                            : Theme.of(context).colorScheme.onSurface,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'Cairo',
                      ),
                      onSelected: (_) => _filter(filter.$1),
                    ),
                  );
                }),
                ActionChip(
                  avatar: const Icon(
                    Icons.date_range_rounded,
                    size: 17,
                  ),
                  label: const Text('حسب التاريخ'),
                  onPressed: _selectDateRange,
                ),
              ],
            ),
          ),
          if (_selectedFilter == 'date')
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: TextButton.icon(
                onPressed: () {
                  setState(() {
                    _selectedFilter = 'all';
                  });

                  context.read<ExpensesBloc>().add(
                        const ExpensesEvent.clearFilters(),
                      );
                },
                icon: const Icon(Icons.filter_alt_off_outlined),
                label: const Text('إزالة فلتر التاريخ'),
              ),
            ),
        ],
      ),
    );
  }

  // =====================================================
  // LIST HEADER
  // =====================================================

  Widget _buildListHeader(ExpensesState state) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 22, 16, 12),
      child: Row(
        children: [
          const Icon(
            Icons.receipt_long_rounded,
            color: _primary,
          ),
          const SizedBox(width: 8),
          const Expanded(
            child: Text(
              'سجل المصروفات',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w900,
                fontFamily: 'Cairo',
              ),
            ),
          ),
          Text(
            '${state.expenses.length} نتيجة',
            style: TextStyle(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  // =====================================================
  // EXPENSE CARD
  // =====================================================

  Widget _buildExpenseCard(
    BuildContext context,
    Expense expense,
  ) {
    final color = _statusColor(expense.status);
    final cancelled = expense.status == 'cancelled';

    return Card(
      margin: EdgeInsets.zero,
      elevation: 0,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(17),
        side: BorderSide(
          color: Theme.of(context).dividerColor.withValues(alpha: 0.35),
        ),
      ),
      child: InkWell(
        onTap: () {
          widget.onExpenseTap?.call(expense);

          if (widget.onExpenseTap == null) {
            _showExpenseDetails(expense);
          }
        },
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      color: color.withValues(alpha: 0.10),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      Icons.receipt_long_rounded,
                      color: color,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          expense.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                            fontFamily: 'Cairo',
                          ),
                        ),
                        Text(
                          expense.expenseNumber,
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                  _buildStatusBadge(expense.status),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Icon(
                    Icons.calendar_today_outlined,
                    size: 15,
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    _date(expense.expenseDate),
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  const Spacer(),
                  Text(
                    _money(expense.totalAmount),
                    style: TextStyle(
                      color: cancelled ? Colors.red : _primary,
                      fontSize: 15,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ],
              ),
              const Spacer(),
              const Divider(height: 16),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      expense.recipientName?.isNotEmpty == true
                          ? 'المستلم: ${expense.recipientName}'
                          : 'بدون اسم مستلم',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ),
                  if (!cancelled) ...[
                    IconButton(
                      tooltip: 'تعديل',
                      visualDensity: VisualDensity.compact,
                      onPressed: widget.onEditExpense == null
                          ? () => editExpense(context, widget.currentUserId, expense)
                          : () => widget.onEditExpense!(expense),
                      icon: const Icon(
                        Icons.edit_outlined,
                        size: 19,
                      ),
                    ),
                    IconButton(
                      tooltip: 'إلغاء المصروف',
                      visualDensity: VisualDensity.compact,
                      onPressed: () => _showCancelDialog(expense),
                      icon: const Icon(
                        Icons.delete_outline_rounded,
                        size: 20,
                        color: Colors.red,
                      ),
                    ),
                  ],
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // =====================================================
  // STATUS BADGE
  // =====================================================

  Widget _buildStatusBadge(String status) {
    final color = _statusColor(status);

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 9,
        vertical: 5,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(9),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            _statusIcon(status),
            size: 14,
            color: color,
          ),
          const SizedBox(width: 4),
          Text(
            _statusText(status),
            style: TextStyle(
              color: color,
              fontSize: 11,
              fontWeight: FontWeight.bold,
              fontFamily: 'Cairo',
            ),
          ),
        ],
      ),
    );
  }

  // =====================================================
  // EMPTY STATE
  // =====================================================

  Widget _buildEmptyState(BuildContext context) {
    final searching =
        _searchController.text.trim().isNotEmpty || _selectedFilter != 'all';

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(25),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 90,
              height: 90,
              decoration: BoxDecoration(
                color: _primary.withValues(alpha: 0.10),
                borderRadius: BorderRadius.circular(28),
              ),
              child: const Icon(
                Icons.receipt_long_outlined,
                color: _primary,
                size: 44,
              ),
            ),
            const SizedBox(height: 18),
            Text(
              searching ? 'لا توجد نتائج' : 'لا توجد مصروفات',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 8),
            Text(
              searching
                  ? 'جرّب تغيير البحث أو إزالة الفلاتر'
                  : 'ابدأ بإضافة أول مصروف للمتجر',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const SizedBox(height: 18),
            if (searching)
              OutlinedButton.icon(
                onPressed: () {
                  _searchController.clear();

                  setState(() {
                    _selectedFilter = 'all';
                  });

                  context.read<ExpensesBloc>().add(
                        const ExpensesEvent.clearFilters(),
                      );
                },
                icon: const Icon(Icons.filter_alt_off_outlined),
                label: const Text('إزالة الفلاتر'),
              )
            else
              FilledButton.icon(
                onPressed: widget.onAddExpense ?? () => editExpense(context, widget.currentUserId),
                icon: const Icon(Icons.add),
                label: const Text('إضافة مصروف'),
              ),
          ],
        ),
      ),
    );
  }

  // =====================================================
  // EXPENSE DETAILS
  // =====================================================

  void _showExpenseDetails(Expense expense) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (context) {
        return Directionality(
          textDirection: ui.TextDirection.rtl,
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      'تفاصيل المصروف',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w900,
                        fontFamily: 'Cairo',
                      ),
                    ),
                    const SizedBox(height: 20),
                    _detailRow('رقم المصروف', expense.expenseNumber),
                    _detailRow('العنوان', expense.title),
                    _detailRow('المبلغ', _money(expense.amount)),
                    _detailRow(
                      'الضريبة',
                      _money(expense.taxAmount),
                    ),
                    _detailRow(
                      'الخصم',
                      _money(expense.discountAmount),
                    ),
                    _detailRow(
                      'الإجمالي',
                      _money(expense.totalAmount),
                    ),
                    _detailRow(
                      'التاريخ',
                      _date(expense.expenseDate),
                    ),
                    _detailRow(
                      'المستلم',
                      expense.recipientName ?? 'غير محدد',
                    ),
                    _detailRow(
                      'رقم المرجع',
                      expense.referenceNumber ?? 'غير محدد',
                    ),
                    _detailRow(
                      'الحالة',
                      _statusText(expense.status),
                    ),
                    if (expense.description?.isNotEmpty == true)
                      _detailRow(
                        'الوصف',
                        expense.description!,
                      ),
                    if (expense.notes?.isNotEmpty == true)
                      _detailRow(
                        'ملاحظات',
                        expense.notes!,
                      ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _detailRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 9),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 105,
            child: Text(
              title,
              style: TextStyle(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
                fontSize: 12,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 13,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// =====================================================
// STATISTICS MODEL
// =====================================================

class _StatData {
  final String title;
  final String value;
  final String count;
  final IconData icon;
  final Color color;

  const _StatData({
    required this.title,
    required this.value,
    required this.count,
    required this.icon,
    required this.color,
  });
}
