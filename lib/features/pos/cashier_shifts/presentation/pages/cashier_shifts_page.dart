import 'package:grocery_pos/core/settings/app_settings_scope.dart';
import '../../../shared/presentation/widgets/pos_surface.dart';

import 'package:grocery_pos/features/sales/presentation/pages/counter_sale.dart';
import 'package:flutter/material.dart';

import '../widgets/shift_dialog.dart';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../app/router/app_navigation.dart';
import '../../domain/entities/cashier_shift.dart';

import '../bloc/cashier_shifts_bloc.dart';
import '../bloc/cashier_shifts_event.dart';
import '../bloc/cashier_shifts_state.dart';

class CashierShiftsPage extends StatelessWidget {
  final int? terminalId;
  const CashierShiftsPage({super.key, this.terminalId});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: theme.scaffoldBackgroundColor,
        appBar: AppBar(
          title: const Text('ورديات الكاشير'),
          centerTitle: false,
          elevation: 0,
          actions: [
            IconButton(
              tooltip: 'تحديث',
              onPressed: () => _refresh(context),
              icon: const Icon(Icons.refresh),
            ),
            const SizedBox(width: 8),
          ],
        ),
        body: SafeArea(
          child: BlocListener<CashierShiftsBloc, CashierShiftsState>(
            listenWhen: (previous, current) =>
                previous.successMessage != current.successMessage ||
                previous.errorMessage != current.errorMessage,
            listener: (context, state) {
              if (ModalRoute.of(context)?.isCurrent == false) return;
              final text = state.successMessage ?? state.errorMessage;
              if (text == null) return;
              _showMessage(
                context,
                text,
                isError: state.successMessage == null,
              );
              context.read<CashierShiftsBloc>().add(
                const CashierShiftsEvent.clearMessage(),
              );
            },
            child: BlocBuilder<CashierShiftsBloc, CashierShiftsState>(
              builder: (context, state) {
                return RefreshIndicator(
                  onRefresh: () async {
                    final bloc = context.read<CashierShiftsBloc>();
                    final done =
                        (bloc.state.isLoading
                                ? bloc.stream
                                : bloc.stream.skipWhile((s) => !s.isLoading))
                            .where((s) => !s.isLoading)
                            .take(1)
                            .drain<void>();
                    _refresh(context);
                    await done;
                  },
                  child: CustomScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    slivers: [
                      SliverPadding(
                        padding: const EdgeInsets.all(16),
                        sliver: SliverList(
                          delegate: SliverChildListDelegate([
                            _buildHeader(context, state),
                            const SizedBox(height: 20),
                            _buildStatistics(context, state),
                            const SizedBox(height: 20),
                            BlocSelector<
                              CashierShiftsBloc,
                              CashierShiftsState,
                              String?
                            >(
                              selector: (s) => s.filter.status,
                              builder: _buildFilter,
                            ),
                            const SizedBox(height: 16),
                            _buildListHeader(context, state),
                            const SizedBox(height: 12),
                          ]),
                        ),
                      ),
                      if (state.isLoading && state.shifts.isEmpty)
                        const SliverFillRemaining(
                          hasScrollBody: false,
                          child: Center(child: CircularProgressIndicator()),
                        )
                      else if (state.shifts.isEmpty)
                        SliverFillRemaining(
                          hasScrollBody: false,
                          child: _buildEmptyState(context),
                        )
                      else
                        SliverPadding(
                          padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                          sliver: SliverList.separated(
                            itemCount: state.shifts.length,
                            separatorBuilder: (_, _) =>
                                const SizedBox(height: 12),
                            itemBuilder: (context, index) {
                              return PosEntrance(
                                key: ValueKey(state.shifts[index].id),
                                order: index,
                                child: _buildShiftCard(
                                  context,
                                  state.shifts[index],
                                  state,
                                ),
                              );
                            },
                          ),
                        ),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  // ==========================================
  // Header
  // ==========================================

  Widget _buildHeader(BuildContext context, CashierShiftsState state) {
    final colors = Theme.of(context).colorScheme;
    return PosBanner(
      title: 'إدارة الورديات',
      subtitle: 'لبدء البيع اختر وردية مفتوحة أو افتح وردية جديدة.',
      icon: Icons.schedule_rounded,
      action: FilledButton.icon(
        style: FilledButton.styleFrom(
          foregroundColor: colors.onPrimaryContainer,
          backgroundColor: colors.primaryContainer,
        ),
        onPressed: state.mutating ? null : () => _showOpenShiftDialog(context),
        icon: const Icon(Icons.add_rounded),
        label: const Text('فتح وردية'),
      ),
    );
  }

  Widget _buildStatistics(BuildContext context, CashierShiftsState state) {
    final c = Theme.of(context).colorScheme;
    if (state.filter.status != null) return const SizedBox.shrink();
    final count = state.count;
    return PosMetrics([
      (
        title: 'مفتوحة',
        value: count('open'),
        icon: Icons.lock_open_rounded,
        color: c.primary,
      ),
      (
        title: 'مغلقة',
        value: count('closed'),
        icon: Icons.lock_outline,
        color: c.secondary,
      ),
      (
        title: 'ملغاة',
        value: count('cancelled'),
        icon: Icons.cancel_outlined,
        color: c.error,
      ),
    ]);
  }

  Widget _buildFilter(BuildContext context, String? selectedStatus) {
    const choices = <String?, String>{
      null: 'الكل',
      'open': 'مفتوحة',
      'closed': 'مغلقة',
      'cancelled': 'ملغاة',
    };
    return Wrap(
      spacing: 8,
      runSpacing: 6,
      children: [
        for (final entry in choices.entries)
          ChoiceChip(
            label: Text(entry.value),
            selected: selectedStatus == entry.key,
            onSelected: (_) {
              if (selectedStatus == entry.key) return;
              _filter(context, entry.key);
            },
          ),
      ],
    );
  }

  Widget _buildListHeader(BuildContext context, CashierShiftsState state) {
    return Row(
      children: [
        const Icon(Icons.receipt_long),
        const SizedBox(width: 8),
        const Expanded(
          child: Text(
            'قائمة الورديات',
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
          ),
        ),
        Text(
          '${state.shifts.length} وردية',
          style: TextStyle(
            color: Theme.of(context).colorScheme.primary,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  // ==========================================
  // Shift Card
  // ==========================================

  Widget _buildShiftCard(
    BuildContext context,
    CashierShift shift,
    CashierShiftsState state,
  ) {
    final colors = Theme.of(context).colorScheme;

    final desk = state.desks
        .where(
          (d) =>
              d.registerId == shift.registerId &&
              d.terminalId == shift.terminalId,
        )
        .firstOrNull;
    final statusColor = _statusColor(context, shift.status);

    return Card(
      elevation: 0,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: BorderSide(color: colors.outlineVariant),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  backgroundColor: statusColor.withValues(alpha: 0.12),
                  child: Icon(Icons.point_of_sale, color: statusColor),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        shift.shiftNumber,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'الكاشير: ${shift.cashierId}',
                        style: TextStyle(
                          color: colors.onSurfaceVariant,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                _StatusBadge(status: shift.status, color: statusColor),
              ],
            ),
            const SizedBox(height: 16),
            Divider(color: colors.outlineVariant),
            const SizedBox(height: 8),
            _InfoRow(
              icon: Icons.account_balance_wallet_outlined,
              label: 'الصندوق',
              value: desk?.register ?? shift.registerId.toString(),
            ),
            _InfoRow(
              icon: Icons.devices,
              label: 'جهاز نقطة البيع',
              value: desk?.terminal ?? shift.terminalId.toString(),
            ),
            if (desk != null)
              _InfoRow(
                icon: Icons.warehouse_outlined,
                label: 'المخزن المرتبط حاليًا',
                value: desk.store,
              ),
            _InfoRow(
              icon: Icons.access_time,
              label: 'وقت الفتح',
              value: _formatDate(shift.openedAt),
            ),
            _InfoRow(
              icon: Icons.money,
              label: 'الرصيد الافتتاحي',
              value: _money(shift.openingCash),
            ),
            if (shift.expectedCash != null)
              _InfoRow(
                icon: Icons.calculate_outlined,
                label: 'النقد المتوقع',
                value: _money(shift.expectedCash!),
              ),
            if (shift.countedCash != null)
              _InfoRow(
                icon: Icons.payments_outlined,
                label: 'النقد المعدود',
                value: _money(shift.countedCash!),
              ),
            if (shift.cashDifference != null)
              _InfoRow(
                icon: Icons.compare_arrows,
                label: 'فرق الصندوق',
                value: _money(shift.cashDifference!),
                valueColor: shift.cashDifference! < 0
                    ? colors.error
                    : colors.primary,
              ),
            if (shift.closedAt != null)
              _InfoRow(
                icon: Icons.lock_clock,
                label: 'وقت الإغلاق',
                value: _formatDate(shift.closedAt!),
              ),
            if (shift.openingNote != null && shift.openingNote!.isNotEmpty)
              _InfoRow(
                icon: Icons.notes,
                label: 'ملاحظة الفتح',
                value: shift.openingNote!,
              ),
            if (shift.closingNote != null && shift.closingNote!.isNotEmpty)
              _InfoRow(
                icon: Icons.notes,
                label: shift.status == 'cancelled'
                    ? 'سبب الإلغاء'
                    : 'ملاحظة الإغلاق',
                value: shift.closingNote!,
              ),
            if (shift.cancellationReason != null &&
                shift.cancellationReason!.isNotEmpty)
              _InfoRow(
                icon: Icons.info_outline,
                label: 'سبب الإلغاء',
                value: shift.cancellationReason!,
              ),
            if (shift.status == 'closed' && desk?.active == true) ...[
              const SizedBox(height: 12),
              FilledButton.tonalIcon(
                onPressed: state.mutating || state.directoryLoading ||
                        state.directoryError != null
                    ? null
                    : () => _showOpenShiftDialog(context, previous: shift),
                icon: const Icon(Icons.post_add_rounded),
                label: const Text('وردية جديدة على نفس الصندوق'),
              ),
            ],
            if (shift.status == 'open') ...[
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  style: FilledButton.styleFrom(minimumSize: const Size(0, 52)),
                  onPressed:
                      desk?.active != true ||
                          state.directoryLoading ||
                          state.directoryError != null ||
                          state.isClosing ||
                          state.isCancelling
                      ? null
                      : () => Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => CounterSale(shiftId: shift.id),
                          ),
                        ),
                  icon: const Icon(Icons.add_shopping_cart_rounded),
                  label: const Text('بيع جديد • نقدي أو آجل'),
                ),
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  OutlinedButton.icon(
                    onPressed: state.isClosing
                        ? null
                        : () => showShiftDialog(context, shift: shift),
                    icon: const Icon(Icons.lock_outline),
                    label: const Text('إغلاق الوردية'),
                  ),
                  IconButton.filledTonal(
                    tooltip: 'الحركات النقدية',
                    onPressed: () => AppNavigation.cashMovements(
                      context,
                      shiftId: shift.id,
                      registerId: shift.registerId,
                    ),
                    icon: const Icon(Icons.receipt_long_rounded),
                  ),
                  IconButton.filledTonal(
                    tooltip: 'الفواتير المعلّقة',
                    onPressed: () => AppNavigation.heldSales(
                      context,
                      terminalId: shift.terminalId,
                      registerId: shift.registerId,
                      cashierId: shift.cashierId,
                    ),
                    icon: const Icon(Icons.pause_circle_outline_rounded),
                  ),
                  IconButton.filledTonal(
                    tooltip: 'إلغاء الوردية',
                    onPressed: state.isCancelling
                        ? null
                        : () => showShiftDialog(
                            context,
                            shift: shift,
                            cancel: true,
                          ),
                    icon: const Icon(Icons.cancel_outlined),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }

  // ==========================================
  // Empty State
  // ==========================================

  Widget _buildEmptyState(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.point_of_sale_outlined,
              size: 72,
              color: colors.onSurfaceVariant.withValues(alpha: 0.5),
            ),
            const SizedBox(height: 16),
            const Text(
              'لا توجد ورديات حالياً',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              'يمكنك فتح وردية جديدة للبدء في العمل.',
              textAlign: TextAlign.center,
              style: TextStyle(color: colors.onSurfaceVariant),
            ),
            const SizedBox(height: 20),
            FilledButton.icon(
              onPressed: () => _showOpenShiftDialog(context),
              icon: const Icon(Icons.add),
              label: const Text('فتح وردية جديدة'),
            ),
          ],
        ),
      ),
    );
  }

  // ==========================================
  // Open Shift Dialog
  // ==========================================

  Future<void> _showOpenShiftDialog(BuildContext context, {CashierShift? previous}) async {
    final id = await showShiftDialog(context,
      terminalId: previous?.terminalId ?? terminalId,
      preferredRegister: previous?.registerId,
    );
    if (!context.mounted || id == null) return;
    final status = context.read<CashierShiftsBloc>().state.filter.status;
    if (status != null && status != 'open') _filter(context, 'open');
    await Navigator.of(
      context,
    ).push(MaterialPageRoute<void>(builder: (_) => CounterSale(shiftId: id)));
  }

  void _filter(BuildContext context, String? status) {
    final bloc = context.read<CashierShiftsBloc>();
    bloc.add(
      CashierShiftsEvent.watch(
        filter: bloc.state.filter.copyWith(
          status: status,
          terminalId: terminalId ?? bloc.state.filter.terminalId,
        ),
      ),
    );
  }

  void _refresh(BuildContext context) {
    final bloc = context.read<CashierShiftsBloc>();
    bloc.add(const CashierShiftsEvent.directory());
    _filter(context, bloc.state.filter.status);
  }

  Color _statusColor(BuildContext context, String status) {
    switch (status) {
      case 'open':
        return Theme.of(context).colorScheme.primary;
      case 'closed':
        return Theme.of(context).colorScheme.secondary;
      case 'cancelled':
        return Theme.of(context).colorScheme.error;
      default:
        return Theme.of(context).colorScheme.onSurfaceVariant;
    }
  }

  String _formatDate(DateTime date) {
    final local = date.toLocal();

    String two(int value) => value.toString().padLeft(2, '0');

    return '${local.year}/${two(local.month)}/${two(local.day)} '
        '${two(local.hour)}:${two(local.minute)}';
  }

  String _money(double amount) {
    return '${amount.toStringAsFixed(3)} د.ل';
  }

  void _showMessage(
    BuildContext context,
    String message, {
    required bool isError,
  }) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          behavior: SnackBarBehavior.floating,
          backgroundColor: isError
              ? Theme.of(context).colorScheme.error
              : Theme.of(context).colorScheme.primary,
        ),
      );
  }
}

// ==========================================
// Statistic Card
// ==========================================

class _StatusBadge extends StatelessWidget {
  final String status;
  final Color color;

  const _StatusBadge({required this.status, required this.color});

  @override
  Widget build(BuildContext context) {
    String label;

    switch (status) {
      case 'open':
        label = 'مفتوحة';
        break;
      case 'closed':
        label = 'مغلقة';
        break;
      case 'cancelled':
        label = 'ملغاة';
        break;
      default:
        label = status;
    }

    final scope = context.dependOnInheritedWidgetOfExactType<AppSettingsScope>();
    final duration = MediaQuery.disableAnimationsOf(context) ||
        scope?.notifier?.counterMotion == false
        ? Duration.zero : const Duration(milliseconds: 200);
    return AnimatedContainer(
      duration: duration,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: AnimatedSwitcher(
        duration: duration,
        child: Text(label, key: ValueKey(status),
          style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 12)),
      ),
    );
  }
}

// ==========================================
// Information Row
// ==========================================

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color? valueColor;

  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
    this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 17, color: colors.onSurfaceVariant),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              label,
              style: TextStyle(color: colors.onSurfaceVariant, fontSize: 13),
            ),
          ),
          const SizedBox(width: 8),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: TextStyle(
                color: valueColor ?? colors.onSurface,
                fontWeight: FontWeight.w600,
                fontSize: 13,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
