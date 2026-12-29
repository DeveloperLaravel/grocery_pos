import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/return_entity.dart';
import '../bloc/return_items_bloc.dart';
import '../bloc/return_items_state.dart';
import 'return_style.dart';

class ReturnDetails extends StatelessWidget {
  const ReturnDetails({super.key, required this.item});
  final ReturnEntity item;
  @override
  Widget build(BuildContext context) {
    final draft = item.status == 'draft';
    final confirmed = item.status == 'confirmed';
    return SafeArea(
      child: BlocBuilder<ReturnItemsBloc, ReturnItemsState>(
        builder: (ctx, state) {
          final rows = state.items.where((r) => r.returnId == item.id).toList();
          final ready =
              !state.isLoading && state.errorMessage == null && rows.isNotEmpty;
          return ListView(
            padding: const EdgeInsets.all(18),
            shrinkWrap: true,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'مرتجع ${item.returnNumber}',
                      style: Theme.of(ctx).textTheme.titleLarge,
                    ),
                  ),
                  CloseButton(onPressed: () => Navigator.pop(ctx)),
                ],
              ),
              Text(
                'معرّف البيع ${item.saleId} • ${statuses[item.status]} • ${item.returnType == 'full' ? 'كامل' : 'جزئي'}',
              ),
              if (item.reason?.isNotEmpty == true)
                Text('السبب • ${item.reason}'),
              if (item.notes?.isNotEmpty == true) Text(item.notes!),
              const Divider(),
              if (state.errorMessage != null)
                Text(state.errorMessage!)
              else if (state.isLoading)
                const LinearProgressIndicator()
              else if (rows.isEmpty)
                const Text('لا توجد بنود'),
              for (final r in rows)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(r.productName),
                  subtitle: Text(
                    '${countText(r.quantity)} ${r.unitName} • ${dispositions[r.inventoryDisposition] ?? r.inventoryDisposition}${r.addedToStock ? ' • أُضيف للمخزن' : ''}',
                  ),
                  trailing: Text(money(r.totalAmount)),
                ),
              const Divider(),
              AmountRow('قبل الخصم والضريبة', item.subtotal),
              if (item.discountAmount > 0)
                AmountRow('الخصم', item.discountAmount),
              if (item.taxAmount > 0) AmountRow('الضريبة', item.taxAmount),
              AmountRow('إجمالي المرتجع', item.totalAmount, strong: true),
              if (confirmed) ...[
                AmountRow('تخفيض الدين', item.debtOffset),
                AmountRow('تم ردّه', item.refundedAmount),
                AmountRow(
                  'المتبقي للزبون',
                  item.remainingRefundAmount,
                  strong: true,
                ),
                if (item.remainingRefundAmount > 0)
                  FilledButton.icon(
                    style: primaryAction,
                    onPressed: ready
                        ? () => Navigator.pop(ctx, 'refund')
                        : null,
                    icon: const Icon(Icons.payments_outlined),
                    label: const Text('تسجيل مبلغ تم ردّه'),
                  ),
              ],
              if (draft) ...[
                const Text(
                  'التأكيد يحدّث المخزون ودين الفاتورة. سجّل الدفع للزبون بعد ردّ المبلغ فعلياً.',
                ),
                const SizedBox(height: 12),
                FilledButton(
                  style: primaryAction,
                  onPressed: ready ? () => Navigator.pop(ctx, 'confirm') : null,
                  child: const Text('تأكيد المرتجع'),
                ),
                Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  children: [
                    TextButton(
                      onPressed: () => Navigator.pop(ctx, 'cancel'),
                      child: const Text('إلغاء المرتجع'),
                    ),
                    TextButton(
                      onPressed: () => Navigator.pop(ctx, 'delete'),
                      child: Text(
                        'حذف المسودة',
                        style: TextStyle(
                          color: Theme.of(ctx).colorScheme.error,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ],
          );
        },
      ),
    );
  }
}
