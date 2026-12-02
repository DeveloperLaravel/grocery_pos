
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../app/theme/app_colors.dart';
import '../../domain/entities/cash_movement.dart';
import '../bloc/cash_movements_bloc.dart';
import '../bloc/cash_movements_event.dart';
import '../bloc/cash_movements_state.dart';

class CashMovementDetailsPage extends StatelessWidget {
  final int movementId;

  const CashMovementDetailsPage({
    super.key,
    required this.movementId,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('تفاصيل الحركة'),
      ),
      body: BlocConsumer<CashMovementsBloc, CashMovementsState>(
        listenWhen: (previous, current) =>
            previous.successMessage != current.successMessage ||
            previous.errorMessage != current.errorMessage,
        listener: (context, state) {
          if (state.successMessage != null &&
              state.successMessage!.isNotEmpty) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.successMessage!),
                backgroundColor: AppColors.success,
              ),
            );

            context.read<CashMovementsBloc>().add(
                  CashMovementsEvent.getById(id: movementId),
                );
          }

          if (state.hasError && state.errorMessage != null) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.errorMessage!),
                backgroundColor: AppColors.error,
              ),
            );
          }
        },
        builder: (context, state) {
          if (state.isLoading && state.selectedMovement == null) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          final movement = state.selectedMovement;

          if (movement == null) {
            return _buildError(context);
          }

          return _buildDetails(context, movement, state);
        },
      ),
    );
  }

  Widget _buildDetails(
    BuildContext context,
    CashMovement movement,
    CashMovementsState state,
  ) {
    final colors = Theme.of(context).colorScheme;

    final incoming = movement.isCashIn;
    final cancelled = movement.isCancelled;

    final amountColor = cancelled
        ? colors.onSurfaceVariant
        : incoming
            ? AppColors.success
            : movement.isCashOut
                ? AppColors.error
                : AppColors.warning;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            color: amountColor.withValues(alpha: 0.09),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: amountColor.withValues(alpha: 0.25),
            ),
          ),
          child: Column(
            children: [
              Icon(
                incoming
                    ? Icons.south_west_rounded
                    : Icons.account_balance_wallet_rounded,
                color: amountColor,
                size: 36,
              ),
              const SizedBox(height: 12),
              Text(
                _typeName(movement.movementType),
                style: TextStyle(
                  color: colors.onSurface,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                '${movement.amount.toStringAsFixed(3)} د.ل',
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: amountColor,
                  decoration: cancelled
                      ? TextDecoration.lineThrough
                      : null,
                ),
              ),
              const SizedBox(height: 12),
              _StatusBadge(status: movement.status),
              const SizedBox(height: 10),
              Text(
                movement.movementNumber,
                style: TextStyle(
                  fontSize: 12,
                  color: colors.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 22),

        _sectionTitle(context, 'معلومات الحركة'),

        const SizedBox(height: 10),

        _detailsCard(context, [
          _DetailRow(
            label: 'رقم الحركة',
            value: movement.movementNumber,
            icon: Icons.tag_rounded,
          ),
          _DetailRow(
            label: 'نوع الحركة',
            value: _typeName(movement.movementType),
            icon: Icons.category_outlined,
          ),
          _DetailRow(
            label: 'المبلغ',
            value: '${movement.amount.toStringAsFixed(3)} د.ل',
            icon: Icons.payments_outlined,
          ),
          _DetailRow(
            label: 'سبب الحركة',
            value: movement.reason,
            icon: Icons.notes_rounded,
          ),
          _DetailRow(
            label: 'الوصف',
            value: movement.description ?? 'لا يوجد',
            icon: Icons.description_outlined,
          ),
          _DetailRow(
            label: 'طريقة الدفع',
            value: _paymentName(movement.paymentMethod),
            icon: Icons.credit_card_outlined,
          ),
          _DetailRow(
            label: 'تاريخ الحركة',
            value: _formatDate(movement.movementDate),
            icon: Icons.calendar_month_outlined,
          ),
        ]),

        const SizedBox(height: 20),

        _sectionTitle(context, 'معلومات الصندوق والوردية'),

        const SizedBox(height: 10),

        _detailsCard(context, [
          _DetailRow(
            label: 'رقم الوردية',
            value: movement.shiftId.toString(),
            icon: Icons.schedule_rounded,
          ),
          _DetailRow(
            label: 'رقم الصندوق',
            value: movement.registerId.toString(),
            icon: Icons.point_of_sale_rounded,
          ),
          _DetailRow(
            label: 'رقم المرجع',
            value: movement.referenceId?.toString() ?? 'لا يوجد',
            icon: Icons.link_rounded,
          ),
          _DetailRow(
            label: 'نوع المرجع',
            value: movement.referenceType ?? 'لا يوجد',
            icon: Icons.description_outlined,
          ),
          _DetailRow(
            label: 'أنشئت بتاريخ',
            value: _formatDate(movement.createdAt),
            icon: Icons.history_rounded,
          ),
        ]),

        if (cancelled) ...[
          const SizedBox(height: 20),
          _sectionTitle(context, 'معلومات الإلغاء'),
          const SizedBox(height: 10),
          _detailsCard(context, [
            _DetailRow(
              label: 'سبب الإلغاء',
              value: movement.cancellationReason ?? 'غير محدد',
              icon: Icons.info_outline,
            ),
            _DetailRow(
              label: 'تاريخ الإلغاء',
              value: movement.cancelledAt == null
                  ? 'غير محدد'
                  : _formatDate(movement.cancelledAt!),
              icon: Icons.event_busy_rounded,
            ),
            _DetailRow(
              label: 'ألغيت بواسطة',
              value: movement.cancelledBy?.toString() ?? 'غير محدد',
              icon: Icons.person_outline_rounded,
            ),
          ]),
        ],

        if (!cancelled) ...[
          const SizedBox(height: 24),
          SizedBox(
            height: 52,
            child: OutlinedButton.icon(
              onPressed: state.isCancelling
                  ? null
                  : () => _showCancelDialog(context, movement),
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.error,
                side: const BorderSide(
                  color: AppColors.error,
                ),
              ),
              icon: state.isCancelling
                  ? const SizedBox(
                      height: 18,
                      width: 18,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                      ),
                    )
                  : const Icon(Icons.cancel_outlined),
              label: const Text('إلغاء الحركة النقدية'),
            ),
          ),
        ],

        const SizedBox(height: 35),
      ],
    );
  }

  Future<void> _showCancelDialog(
    BuildContext context,
    CashMovement movement,
  ) async {
    final controller = TextEditingController();

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('إلغاء الحركة النقدية'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'هل تريد إلغاء هذه الحركة؟ سيبقى سجلها محفوظاً.',
              ),
              const SizedBox(height: 16),
              TextField(
                controller: controller,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'سبب الإلغاء',
                  hintText: 'اكتب سبب الإلغاء...',
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext, false);
              },
              child: const Text('تراجع'),
            ),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.error,
              ),
              onPressed: () {
                if (controller.text.trim().isEmpty) {
                  ScaffoldMessenger.of(dialogContext).showSnackBar(
                    const SnackBar(
                      content: Text('يرجى كتابة سبب الإلغاء.'),
                    ),
                  );
                  return;
                }

                Navigator.pop(dialogContext, true);
              },
              child: const Text('تأكيد الإلغاء'),
            ),
          ],
        );
      },
    );

    if (confirmed == true && context.mounted) {
      context.read<CashMovementsBloc>().add(
            CashMovementsEvent.cancel(
              movementId: movement.id,
              reason: controller.text.trim(),
            ),
          );
    }

    controller.dispose();
  }

  Widget _sectionTitle(BuildContext context, String title) {
    return Text(
      title,
      style: Theme.of(context).textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
    );
  }

  Widget _detailsCard(
    BuildContext context,
    List<_DetailRow> rows,
  ) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 14,
        vertical: 5,
      ),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(17),
        border: Border.all(
          color: colors.outlineVariant.withValues(alpha: 0.6),
        ),
      ),
      child: Column(
        children: [
          for (var i = 0; i < rows.length; i++) ...[
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 13),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    rows[i].icon,
                    size: 19,
                    color: colors.onSurfaceVariant,
                  ),
                  const SizedBox(width: 11),
                  Expanded(
                    child: Text(
                      rows[i].label,
                      style: TextStyle(
                        color: colors.onSurfaceVariant,
                        fontSize: 12,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Flexible(
                    child: Text(
                      rows[i].value,
                      textAlign: TextAlign.end,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            if (i != rows.length - 1)
              const Divider(height: 1),
          ],
        ],
      ),
    );
  }

  Widget _buildError(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.error_outline_rounded,
            size: 50,
            color: AppColors.error,
          ),
          const SizedBox(height: 12),
          const Text('تعذر العثور على الحركة النقدية'),
          const SizedBox(height: 15),
          FilledButton.icon(
            onPressed: () {
              context.read<CashMovementsBloc>().add(
                    CashMovementsEvent.getById(id: movementId),
                  );
            },
            icon: const Icon(Icons.refresh),
            label: const Text('إعادة المحاولة'),
          ),
        ],
      ),
    );
  }

  String _typeName(String type) {
    const names = {
      'cash_in': 'إيداع نقدي',
      'cash_out': 'سحب نقدي',
      'sale': 'مبيعات',
      'customer_payment': 'تحصيل عميل',
      'expense': 'مصروف',
      'refund': 'استرجاع',
      'adjustment': 'تسوية نقدية',
    };

    return names[type] ?? type;
  }

  String _paymentName(String method) {
    const names = {
      'cash': 'نقدي',
      'card': 'بطاقة',
      'bank_transfer': 'تحويل مصرفي',
      'other': 'أخرى',
    };

    return names[method] ?? method;
  }

  String _formatDate(DateTime date) {
    return '${date.year}/${date.month.toString().padLeft(2, '0')}/${date.day.toString().padLeft(2, '0')} '
        '${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}';
  }
}

class _DetailRow {
  final String label;
  final String value;
  final IconData icon;

  const _DetailRow({
    required this.label,
    required this.value,
    required this.icon,
  });
}

class _StatusBadge extends StatelessWidget {
  final String status;

  const _StatusBadge({required this.status});

  @override
  Widget build(BuildContext context) {
    final cancelled = status == 'cancelled';
    final color = cancelled ? AppColors.error : AppColors.success;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 5,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(9),
      ),
      child: Text(
        cancelled ? 'ملغاة' : 'مكتملة',
        style: TextStyle(
          color: color,
          fontSize: 11,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
