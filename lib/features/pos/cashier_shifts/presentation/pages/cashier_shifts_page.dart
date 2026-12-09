import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../app/router/app_navigation.dart';
import '../../domain/entities/cashier_shift.dart';
import '../../domain/entities/cashier_shift_filter.dart';

import '../bloc/cashier_shifts_bloc.dart';
import '../bloc/cashier_shifts_event.dart';
import '../bloc/cashier_shifts_state.dart';

class CashierShiftsPage extends StatelessWidget {
  const CashierShiftsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const _CashierShiftsView();
  }
}

class _CashierShiftsView extends StatefulWidget {
  const _CashierShiftsView();

  @override
  State<_CashierShiftsView> createState() => _CashierShiftsViewState();
}

class _CashierShiftsViewState extends State<_CashierShiftsView> {
  String? _selectedStatus;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: colors.surface,
        appBar: AppBar(
          title: const Text('ورديات الكاشير'),
          centerTitle: false,
          elevation: 0,
          actions: [
            IconButton(
              tooltip: 'تحديث',
              onPressed: _refresh,
              icon: const Icon(Icons.refresh),
            ),
            const SizedBox(width: 8),
          ],
        ),
        body: SafeArea(
          child: BlocConsumer<CashierShiftsBloc, CashierShiftsState>(
            listenWhen: (previous, current) =>
                previous.successMessage != current.successMessage ||
                previous.errorMessage != current.errorMessage,
            listener: (context, state) {
              if (state.successMessage != null) {
                _showMessage(
                  context,
                  state.successMessage!,
                  isError: false,
                );

                context.read<CashierShiftsBloc>().add(
                      const CashierShiftsEvent.clearMessage(),
                    );
              } else if (state.errorMessage != null) {
                _showMessage(
                  context,
                  state.errorMessage!,
                  isError: true,
                );

                context.read<CashierShiftsBloc>().add(
                      const CashierShiftsEvent.clearMessage(),
                    );
              }
            },
            builder: (context, state) {
              return RefreshIndicator(
                onRefresh: () async {
                  _refresh();
                  await Future<void>.delayed(
                    const Duration(milliseconds: 400),
                  );
                },
                child: CustomScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  slivers: [
                    SliverPadding(
                      padding: const EdgeInsets.all(16),
                      sliver: SliverList(
                        delegate: SliverChildListDelegate([
                          _buildHeader(context),
                          const SizedBox(height: 20),
                          _buildStatistics(context, state),
                          const SizedBox(height: 20),
                          _buildActions(context, state),
                          const SizedBox(height: 24),
                          _buildFilter(context),
                          const SizedBox(height: 16),
                          _buildListHeader(context, state),
                          const SizedBox(height: 12),
                        ]),
                      ),
                    ),
                    if (state.isLoading && state.shifts.isEmpty)
                      const SliverFillRemaining(
                        hasScrollBody: false,
                        child: Center(
                          child: CircularProgressIndicator(),
                        ),
                      )
                    else if (state.shifts.isEmpty)
                      SliverFillRemaining(
                        hasScrollBody: false,
                        child: _buildEmptyState(context),
                      )
                    else
                      SliverPadding(
                        padding: const EdgeInsets.fromLTRB(
                          16,
                          0,
                          16,
                          24,
                        ),
                        sliver: SliverList.separated(
                          itemCount: state.shifts.length,
                          separatorBuilder: (_, __) =>
                              const SizedBox(height: 12),
                          itemBuilder: (context, index) {
                            return _buildShiftCard(
                              context,
                              state.shifts[index],
                              state,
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
        floatingActionButton: FloatingActionButton.extended(
          heroTag: 'cashier-shifts-add',
          onPressed: () => _showOpenShiftDialog(context),
          icon: const Icon(Icons.add),
          label: const Text('فتح وردية'),
        ),
      ),
    );
  }

  // ==========================================
  // Header
  // ==========================================

  Widget _buildHeader(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
          colors: [
            colors.primary,
            colors.secondary,
          ],
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'إدارة ورديات الكاشير',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: colors.onPrimary,
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const SizedBox(height: 8),
                Text(
                  'متابعة فتح وإغلاق الورديات والحركات النقدية',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: colors.onPrimary.withValues(alpha: 0.85),
                      ),
                ),
              ],
            ),
          ),
          Icon(
            Icons.point_of_sale,
            size: 44,
            color: colors.onPrimary,
          ),
        ],
      ),
    );
  }

  // ==========================================
  // Statistics
  // ==========================================

  Widget _buildStatistics(
    BuildContext context,
    CashierShiftsState state,
  ) {
    final shifts = state.shifts;

    final openCount = shifts.where((e) => e.status == 'open').length;

    final closedCount = shifts.where((e) => e.status == 'closed').length;

    final cancelledCount = shifts.where((e) => e.status == 'cancelled').length;

    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = constraints.maxWidth >= 700 ? 3 : 3;
        final width = (constraints.maxWidth - (columns - 1) * 10) / columns;

        return Wrap(
          spacing: 10,
          runSpacing: 10,
          children: [
            SizedBox(
              width: width,
              child: _StatisticCard(
                title: 'مفتوحة',
                value: openCount.toString(),
                icon: Icons.lock_open,
                color: Colors.green,
              ),
            ),
            SizedBox(
              width: width,
              child: _StatisticCard(
                title: 'مغلقة',
                value: closedCount.toString(),
                icon: Icons.lock,
                color: Colors.blue,
              ),
            ),
            SizedBox(
              width: width,
              child: _StatisticCard(
                title: 'ملغاة',
                value: cancelledCount.toString(),
                icon: Icons.cancel_outlined,
                color: Colors.orange,
              ),
            ),
          ],
        );
      },
    );
  }

  // ==========================================
  // Actions
  // ==========================================

  Widget _buildActions(
    BuildContext context,
    CashierShiftsState state,
  ) {
    return Row(
      children: [
        Expanded(
          child: FilledButton.icon(
            onPressed:
                state.isOpening ? null : () => _showOpenShiftDialog(context),
            icon: state.isOpening
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                    ),
                  )
                : const Icon(Icons.add),
            label: const Text('فتح وردية'),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: OutlinedButton.icon(
            onPressed: _refresh,
            icon: const Icon(Icons.refresh),
            label: const Text('تحديث القائمة'),
          ),
        ),
      ],
    );
  }

  // ==========================================
  // Filter
  // ==========================================

  Widget _buildFilter(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Card(
      elevation: 0,
      color: colors.surfaceContainerLow,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: colors.outlineVariant),
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Icon(Icons.filter_list),
                SizedBox(width: 8),
                Text(
                  'تصفية الورديات',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String?>(
              // ignore: deprecated_member_use
              value: _selectedStatus,
              isExpanded: true,
              decoration: const InputDecoration(
                labelText: 'حالة الوردية',
                prefixIcon: Icon(Icons.tune),
                border: OutlineInputBorder(),
              ),
              items: const [
                DropdownMenuItem<String?>(
                  value: null,
                  child: Text('جميع الورديات'),
                ),
                DropdownMenuItem<String?>(
                  value: 'open',
                  child: Text('مفتوحة'),
                ),
                DropdownMenuItem<String?>(
                  value: 'closed',
                  child: Text('مغلقة'),
                ),
                DropdownMenuItem<String?>(
                  value: 'cancelled',
                  child: Text('ملغاة'),
                ),
              ],
              onChanged: (value) {
                setState(() {
                  _selectedStatus = value;
                });

                _applyFilter();
              },
            ),
            if (_selectedStatus != null)
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: TextButton.icon(
                  onPressed: () {
                    setState(() {
                      _selectedStatus = null;
                    });
                    _applyFilter();
                  },
                  icon: const Icon(Icons.clear),
                  label: const Text('إزالة التصفية'),
                ),
              ),
          ],
        ),
      ),
    );
  }

  // ==========================================
  // List Header
  // ==========================================

  Widget _buildListHeader(
    BuildContext context,
    CashierShiftsState state,
  ) {
    return Row(
      children: [
        const Icon(Icons.receipt_long),
        const SizedBox(width: 8),
        const Expanded(
          child: Text(
            'قائمة الورديات',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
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

    final statusColor = _statusColor(shift.status);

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
                  child: Icon(
                    Icons.point_of_sale,
                    color: statusColor,
                  ),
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
                _StatusBadge(
                  status: shift.status,
                  color: statusColor,
                ),
              ],
            ),
            const SizedBox(height: 16),
            Divider(color: colors.outlineVariant),
            const SizedBox(height: 8),
            _InfoRow(
              icon: Icons.account_balance_wallet_outlined,
              label: 'رقم الصندوق',
              value: shift.registerId.toString(),
            ),
            _InfoRow(
              icon: Icons.devices,
              label: 'جهاز نقطة البيع',
              value: shift.terminalId.toString(),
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
                valueColor:
                    shift.cashDifference! < 0 ? colors.error : colors.primary,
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
                label: 'ملاحظة الإغلاق',
                value: shift.closingNote!,
              ),
            if (shift.cancellationReason != null &&
                shift.cancellationReason!.isNotEmpty)
              _InfoRow(
                icon: Icons.info_outline,
                label: 'سبب الإلغاء',
                value: shift.cancellationReason!,
              ),
            if (shift.status == 'open') ...[
              const SizedBox(height: 12),
              Divider(color: colors.outlineVariant),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: FilledButton.icon(
                      onPressed: state.isClosing
                          ? null
                          : () => _showCloseShiftDialog(
                                context,
                                shift,
                              ),
                      icon: const Icon(Icons.lock),
                      label: const Text('إغلاق الوردية'),
                      style: FilledButton.styleFrom(
                        backgroundColor: colors.primary,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton.filledTonal(
                    tooltip: 'الحركات النقدية',
                    onPressed: () => AppNavigation.cashMovements(
                      context,
                      shiftId: shift.id,
                      registerId: shift.registerId,
                    ),
                    icon: const Icon(Icons.receipt_long_rounded),
                  ),
                  const SizedBox(width: 8),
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
                  const SizedBox(width: 8),
                  IconButton.filledTonal(
                    tooltip: 'إلغاء الوردية',
                    onPressed: state.isCancelling
                        ? null
                        : () => _showCancelShiftDialog(
                              context,
                              shift,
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
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'يمكنك فتح وردية جديدة للبدء في العمل.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: colors.onSurfaceVariant,
              ),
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

  Future<void> _showOpenShiftDialog(BuildContext context) async {
    final registerController = TextEditingController();
    final terminalController = TextEditingController();
    final cashierController = TextEditingController();
    final numberController = TextEditingController();
    final cashController = TextEditingController(text: '0');
    final noteController = TextEditingController();

    final formKey = GlobalKey<FormState>();

    final result = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('فتح وردية جديدة'),
          content: SizedBox(
            width: 450,
            child: Form(
              key: formKey,
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _numberField(
                      controller: registerController,
                      label: 'رقم الصندوق',
                      icon: Icons.account_balance_wallet,
                    ),
                    _numberField(
                      controller: terminalController,
                      label: 'رقم جهاز نقطة البيع',
                      icon: Icons.devices,
                    ),
                    _numberField(
                      controller: cashierController,
                      label: 'رقم الكاشير',
                      icon: Icons.person,
                    ),
                    _textField(
                      controller: numberController,
                      label: 'رقم الوردية',
                      icon: Icons.tag,
                    ),
                    _numberField(
                      controller: cashController,
                      label: 'الرصيد الافتتاحي',
                      icon: Icons.payments,
                      allowDecimal: true,
                    ),
                    _textField(
                      controller: noteController,
                      label: 'ملاحظات الفتح',
                      icon: Icons.notes,
                      required: false,
                      maxLines: 2,
                    ),
                  ],
                ),
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: const Text('إلغاء'),
            ),
            FilledButton(
              onPressed: () {
                if (!formKey.currentState!.validate()) return;

                final registerId = int.tryParse(registerController.text);
                final terminalId = int.tryParse(terminalController.text);
                final cashierId = int.tryParse(cashierController.text);
                final openingCash = double.tryParse(cashController.text);

                if (registerId == null ||
                    terminalId == null ||
                    cashierId == null ||
                    openingCash == null) {
                  return;
                }

                context.read<CashierShiftsBloc>().add(
                      CashierShiftsEvent.open(
                        registerId: registerId,
                        terminalId: terminalId,
                        cashierId: cashierId,
                        shiftNumber: numberController.text.trim(),
                        openingCash: openingCash,
                        openedBy: cashierId,
                        openingNote: _nullable(noteController.text),
                      ),
                    );

                Navigator.pop(dialogContext, true);
              },
              child: const Text('فتح الوردية'),
            ),
          ],
        );
      },
    );

    registerController.dispose();
    terminalController.dispose();
    cashierController.dispose();
    numberController.dispose();
    cashController.dispose();
    noteController.dispose();

    if (result == true && mounted) {
      // The Bloc handles the operation and updates the list.
    }
  }

  // ==========================================
  // Close Shift Dialog
  // ==========================================

  Future<void> _showCloseShiftDialog(
    BuildContext context,
    CashierShift shift,
  ) async {
    final cashController = TextEditingController();
    final noteController = TextEditingController();
    final formKey = GlobalKey<FormState>();

    final result = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('إغلاق الوردية'),
          content: SizedBox(
            width: 400,
            child: Form(
              key: formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _SummaryTile(
                    label: 'الرصيد الافتتاحي',
                    value: _money(shift.openingCash),
                  ),
                  const SizedBox(height: 8),
                  TextFormField(
                    controller: cashController,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(
                        RegExp(r'^\d*\.?\d*'),
                      ),
                    ],
                    decoration: const InputDecoration(
                      labelText: 'النقد المعدود فعلياً',
                      prefixIcon: Icon(Icons.payments),
                      suffixText: 'د.ل',
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      final amount = double.tryParse(value ?? '');
                      if (amount == null || amount < 0) {
                        return 'أدخل مبلغاً صحيحاً';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 12),
                  _textField(
                    controller: noteController,
                    label: 'ملاحظة الإغلاق',
                    icon: Icons.notes,
                    required: false,
                    maxLines: 2,
                  ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: const Text('رجوع'),
            ),
            FilledButton(
              onPressed: () {
                if (!formKey.currentState!.validate()) return;

                final countedCash = double.parse(cashController.text);

                context.read<CashierShiftsBloc>().add(
                      CashierShiftsEvent.close(
                        shiftId: shift.id,
                        countedCash: countedCash,
                        closedBy: shift.cashierId,
                        closingNote: _nullable(noteController.text),
                      ),
                    );

                Navigator.pop(dialogContext, true);
              },
              child: const Text('تأكيد الإغلاق'),
            ),
          ],
        );
      },
    );

    cashController.dispose();
    noteController.dispose();

    if (result == true && mounted) {}
  }

  // ==========================================
  // Cancel Shift Dialog
  // ==========================================

  Future<void> _showCancelShiftDialog(
    BuildContext context,
    CashierShift shift,
  ) async {
    final reasonController = TextEditingController();
    final formKey = GlobalKey<FormState>();

    final result = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('إلغاء الوردية'),
          content: Form(
            key: formKey,
            child: TextFormField(
              controller: reasonController,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'سبب الإلغاء',
                hintText: 'اكتب سبب إلغاء الوردية',
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'سبب الإلغاء مطلوب';
                }
                return null;
              },
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: const Text('رجوع'),
            ),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: Theme.of(context).colorScheme.error,
              ),
              onPressed: () {
                if (!formKey.currentState!.validate()) return;

                context.read<CashierShiftsBloc>().add(
                      CashierShiftsEvent.cancel(
                        shiftId: shift.id,
                        reason: reasonController.text.trim(),
                      ),
                    );

                Navigator.pop(dialogContext, true);
              },
              child: const Text('تأكيد الإلغاء'),
            ),
          ],
        );
      },
    );

    reasonController.dispose();

    if (result == true && mounted) {}
  }

  // ==========================================
  // Form Fields
  // ==========================================

  Widget _numberField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    bool allowDecimal = false,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        controller: controller,
        keyboardType: TextInputType.numberWithOptions(
          decimal: allowDecimal,
        ),
        inputFormatters: [
          FilteringTextInputFormatter.allow(
            allowDecimal ? RegExp(r'^\d*\.?\d*') : RegExp(r'^\d+'),
          ),
        ],
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon),
          border: const OutlineInputBorder(),
        ),
        validator: (value) {
          if (value == null || value.trim().isEmpty) {
            return 'هذا الحقل مطلوب';
          }

          final number =
              allowDecimal ? double.tryParse(value) : int.tryParse(value);

          if (number == null) {
            return 'أدخل قيمة صحيحة';
          }

          if (number < 0) {
            return 'القيمة لا يمكن أن تكون سالبة';
          }

          if (!allowDecimal && number == 0) {
            return 'يجب أن تكون القيمة أكبر من صفر';
          }

          return null;
        },
      ),
    );
  }

  Widget _textField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    bool required = true,
    int maxLines = 1,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        controller: controller,
        maxLines: maxLines,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon),
          border: const OutlineInputBorder(),
        ),
        validator: (value) {
          if (required && (value == null || value.trim().isEmpty)) {
            return 'هذا الحقل مطلوب';
          }
          return null;
        },
      ),
    );
  }

  // ==========================================
  // Helpers
  // ==========================================

  void _refresh() {
    context.read<CashierShiftsBloc>().add(
          CashierShiftsEvent.watch(
            filter: _currentFilter,
          ),
        );
  }

  void _applyFilter() {
    context.read<CashierShiftsBloc>().add(
          CashierShiftsEvent.watch(
            filter: _currentFilter,
          ),
        );
  }

  CashierShiftFilter get _currentFilter {
    return CashierShiftFilter(
      status: _selectedStatus,
    );
  }

  Color _statusColor(String status) {
    switch (status) {
      case 'open':
        return Colors.green;
      case 'closed':
        return Colors.blue;
      case 'cancelled':
        return Colors.orange;
      default:
        return Colors.grey;
    }
  }

  String _formatDate(DateTime date) {
    final local = date.toLocal();

    String two(int value) => value.toString().padLeft(2, '0');

    return '${local.year}/${two(local.month)}/${two(local.day)} '
        '${two(local.hour)}:${two(local.minute)}';
  }

  String _money(double amount) {
    return '${amount.toStringAsFixed(2)} د.ل';
  }

  String? _nullable(String value) {
    final trimmed = value.trim();
    return trimmed.isEmpty ? null : trimmed;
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

class _StatisticCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;

  const _StatisticCard({
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Card(
      elevation: 0,
      color: colors.surfaceContainerLow,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: colors.outlineVariant),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 10,
          vertical: 16,
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 25),
            const SizedBox(height: 10),
            Text(
              value,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 4),
            Text(
              title,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}

// ==========================================
// Status Badge
// ==========================================

class _StatusBadge extends StatelessWidget {
  final String status;
  final Color color;

  const _StatusBadge({
    required this.status,
    required this.color,
  });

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

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 6,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color,
          fontWeight: FontWeight.bold,
          fontSize: 12,
        ),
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
          Icon(
            icon,
            size: 17,
            color: colors.onSurfaceVariant,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              label,
              style: TextStyle(
                color: colors.onSurfaceVariant,
                fontSize: 13,
              ),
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

// ==========================================
// Summary Tile
// ==========================================

class _SummaryTile extends StatelessWidget {
  final String label;
  final String value;

  const _SummaryTile({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: colors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Expanded(child: Text(label)),
          Text(
            value,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
