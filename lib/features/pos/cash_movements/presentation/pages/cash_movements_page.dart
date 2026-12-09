
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../app/router/app_navigation.dart';
import '../../../../../app/theme/app_colors.dart';
import '../../domain/entities/cash_movement.dart';
import '../bloc/cash_movements_bloc.dart';
import '../bloc/cash_movements_event.dart';
import '../bloc/cash_movements_state.dart';

class CashMovementsPage extends StatefulWidget {
  final int? shiftId;
  final int? registerId;

  const CashMovementsPage({
    super.key,
    this.shiftId,
    this.registerId,
  });

  @override
  State<CashMovementsPage> createState() =>
      _CashMovementsPageState();
}

class _CashMovementsPageState extends State<CashMovementsPage> {
  final TextEditingController _searchController =
      TextEditingController();

  String _selectedType = 'all';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<CashMovement> _filterMovements(
    List<CashMovement> movements,
  ) {
    final search = _searchController.text.trim().toLowerCase();

    return movements.where((movement) {
      final matchesSearch = search.isEmpty ||
          movement.movementNumber.toLowerCase().contains(search) ||
          movement.reason.toLowerCase().contains(search) ||
          (movement.description ?? '').toLowerCase().contains(search);

      final matchesType = _selectedType == 'all' ||
          movement.movementType == _selectedType;

      return matchesSearch && matchesType;
    }).toList();
  }

  double _calculateIncoming(List<CashMovement> movements) {
    return movements
        .where((e) => e.isCompleted && e.isCashIn)
        .fold(0.0, (sum, e) => sum + e.amount);
  }

  double _calculateOutgoing(List<CashMovement> movements) {
    return movements
        .where((e) => e.isCompleted && e.isCashOut)
        .fold(0.0, (sum, e) => sum + e.amount);
  }

  double _calculateNet(List<CashMovement> movements) {
    return movements
        .where((e) => e.isCompleted)
        .fold(0.0, (sum, e) => sum + e.signedAmount);
  }

  void _openAddPage() {
    final shiftId = widget.shiftId;
    final registerId = widget.registerId;

    if (shiftId == null || registerId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'يجب تحديد الوردية والصندوق المفتوحين أولاً.',
          ),
        ),
      );
      return;
    }

    AppNavigation.addCashMovement(
      context,
      shiftId: shiftId,
      registerId: registerId,
    );
  }

  void _openDetails(CashMovement movement) {
    AppNavigation.cashMovementDetails(context, movement.id);
  }

  void _refreshMovements() {
    final bloc = context.read<CashMovementsBloc>();
    bloc.add(CashMovementsEvent.load(filter: bloc.state.filter));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('الحركات النقدية'),
        actions: [
          IconButton(
            tooltip: 'تحديث',
            onPressed: _refreshMovements,
            icon: const Icon(Icons.refresh_rounded),
          ),
          const SizedBox(width: 8),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        heroTag: 'cash-movements-add',
        onPressed: _openAddPage,
        icon: const Icon(Icons.add_rounded),
        label: const Text('حركة جديدة'),
      ),
      body: BlocConsumer<CashMovementsBloc, CashMovementsState>(
        listenWhen: (previous, current) =>
            previous.hasError != current.hasError ||
            previous.errorMessage != current.errorMessage,
        listener: (context, state) {
          if (state.errorMessage != null &&
              state.hasError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.errorMessage!),
                backgroundColor: AppColors.error,
              ),
            );
          }
        },
        builder: (context, state) {
          final movements = _filterMovements(state.movements);

          final incoming = _calculateIncoming(state.movements);
          final outgoing = _calculateOutgoing(state.movements);
          final net = _calculateNet(state.movements);

          return RefreshIndicator(
            onRefresh: () async => _refreshMovements(),
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                _buildHeader(theme, colors),

                const SizedBox(height: 20),

                _buildSummary(
                  incoming: incoming,
                  outgoing: outgoing,
                  net: net,
                ),

                const SizedBox(height: 22),

                TextField(
                  controller: _searchController,
                  onChanged: (_) => setState(() {}),
                  decoration: InputDecoration(
                    hintText: 'ابحث برقم الحركة أو السبب...',
                    prefixIcon: const Icon(Icons.search_rounded),
                    suffixIcon: _searchController.text.isNotEmpty
                        ? IconButton(
                            onPressed: () {
                              _searchController.clear();
                              setState(() {});
                            },
                            icon: const Icon(Icons.close_rounded),
                          )
                        : null,
                  ),
                ),

                const SizedBox(height: 14),

                _buildTypeFilters(),

                const SizedBox(height: 18),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'سجل الحركات',
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      '${movements.length} حركة',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 12),

                if (state.isLoading && state.movements.isEmpty)
                  const Padding(
                    padding: EdgeInsets.all(40),
                    child: Center(
                      child: CircularProgressIndicator(),
                    ),
                  )
                else if (movements.isEmpty)
                  _buildEmptyState()
                else
                  ...movements.map(
                    (movement) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: _MovementCard(
                        movement: movement,
                        onTap: () => _openDetails(movement),
                      ),
                    ),
                  ),

                const SizedBox(height: 90),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildHeader(
    ThemeData theme,
    ColorScheme colors,
  ) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            colors.primary,
            colors.primary.withValues(alpha: 0.78),
          ],
          begin: AlignmentDirectional.topStart,
          end: AlignmentDirectional.bottomEnd,
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.17),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Icon(
              Icons.account_balance_wallet_rounded,
              color: Colors.white,
              size: 28,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'إدارة النقدية',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'متابعة جميع حركات الصندوق والوردية',
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.85),
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          const Icon(
            Icons.payments_rounded,
            color: Colors.white,
            size: 30,
          ),
        ],
      ),
    );
  }

  Widget _buildSummary({
    required double incoming,
    required double outgoing,
    required double net,
  }) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: _SummaryCard(
                title: 'إجمالي الداخل',
                amount: incoming,
                icon: Icons.south_west_rounded,
                color: AppColors.success,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _SummaryCard(
                title: 'إجمالي الخارج',
                amount: outgoing,
                icon: Icons.north_east_rounded,
                color: AppColors.error,
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        _SummaryCard(
          title: 'صافي الحركات',
          amount: net,
          icon: Icons.account_balance_wallet_rounded,
          color: AppColors.primary,
          fullWidth: true,
        ),
      ],
    );
  }

  Widget _buildTypeFilters() {
    const types = [
      ('all', 'الكل'),
      ('cash_in', 'إيداع'),
      ('cash_out', 'سحب'),
      ('expense', 'مصروف'),
      ('sale', 'مبيعات'),
      ('refund', 'استرجاع'),
      ('customer_payment', 'تحصيل'),
      ('adjustment', 'تسوية'),
    ];

    return SizedBox(
      height: 43,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: types.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final item = types[index];
          final selected = _selectedType == item.$1;

          return ChoiceChip(
            label: Text(item.$2),
            selected: selected,
            onSelected: (_) {
              setState(() {
                _selectedType = item.$1;
              });
            },
          );
        },
      ),
    );
  }

  Widget _buildEmptyState() {
    final colors = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 45),
      child: Column(
        children: [
          Icon(
            Icons.receipt_long_outlined,
            size: 60,
            color: colors.onSurfaceVariant.withValues(alpha: 0.5),
          ),
          const SizedBox(height: 14),
          const Text(
            'لا توجد حركات نقدية',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'ستظهر الحركات المسجلة هنا',
            style: TextStyle(
              color: colors.onSurfaceVariant,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}

// =======================================================
// Summary Card
// =======================================================

class _SummaryCard extends StatelessWidget {
  final String title;
  final double amount;
  final IconData icon;
  final Color color;
  final bool fullWidth;

  const _SummaryCard({
    required this.title,
    required this.amount,
    required this.icon,
    required this.color,
    this.fullWidth = false,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      width: fullWidth ? double.infinity : null,
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(17),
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
            child: Icon(icon, color: color),
          ),
          const SizedBox(width: 11),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 11,
                    color: colors.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  '${amount.toStringAsFixed(3)} د.ل',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: color,
                    fontSize: 16,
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

// =======================================================
// Movement Card
// =======================================================

class _MovementCard extends StatelessWidget {
  final CashMovement movement;
  final VoidCallback onTap;

  const _MovementCard({
    required this.movement,
    required this.onTap,
  });

  String get _typeName {
    const names = {
      'cash_in': 'إيداع نقدي',
      'cash_out': 'سحب نقدي',
      'sale': 'مبيعات',
      'customer_payment': 'تحصيل عميل',
      'expense': 'مصروف',
      'refund': 'استرجاع',
      'adjustment': 'تسوية',
    };

    return names[movement.movementType] ?? movement.movementType;
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    final isIncoming = movement.isCashIn;

    final amountColor = movement.isCancelled
        ? colors.onSurfaceVariant
        : isIncoming
            ? AppColors.success
            : movement.isCashOut
                ? AppColors.error
                : AppColors.warning;

    final icon = movement.movementType == 'cash_in'
        ? Icons.south_west_rounded
        : movement.movementType == 'cash_out'
            ? Icons.north_east_rounded
            : movement.movementType == 'expense'
                ? Icons.shopping_bag_outlined
                : movement.movementType == 'refund'
                    ? Icons.reply_rounded
                    : movement.movementType == 'sale'
                        ? Icons.point_of_sale_rounded
                        : Icons.payments_outlined;

    return Material(
      color: colors.surface,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: colors.outlineVariant.withValues(alpha: 0.6),
            ),
          ),
          child: Row(
            children: [
              Container(
                width: 45,
                height: 45,
                decoration: BoxDecoration(
                  color: amountColor.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(icon, color: amountColor),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _typeName,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      movement.movementNumber,
                      style: TextStyle(
                        fontSize: 11,
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      movement.reason,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 11,
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      '${movement.movementDate.year}/${movement.movementDate.month}/${movement.movementDate.day}',
                      style: TextStyle(
                        fontSize: 10,
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '${isIncoming ? '+' : movement.isCashOut ? '-' : ''}${movement.amount.toStringAsFixed(3)}',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                      color: amountColor,
                      decoration: movement.isCancelled
                          ? TextDecoration.lineThrough
                          : null,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'د.ل',
                    style: TextStyle(
                      fontSize: 10,
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 6),
                  _StatusBadge(status: movement.status),
                ],
              ),
              const SizedBox(width: 5),
              Icon(
                Icons.chevron_left_rounded,
                color: colors.onSurfaceVariant,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StatusBadge extends StatelessWidget {
  final String status;

  const _StatusBadge({required this.status});

  @override
  Widget build(BuildContext context) {
    final cancelled = status == 'cancelled';

    final color = cancelled
        ? AppColors.error
        : AppColors.success;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 9,
        vertical: 3,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        cancelled ? 'ملغاة' : 'مكتملة',
        style: TextStyle(
          color: color,
          fontSize: 10,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
