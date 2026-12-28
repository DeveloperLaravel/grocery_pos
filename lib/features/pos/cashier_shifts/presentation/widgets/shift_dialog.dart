import 'package:flutter/material.dart';
import 'package:grocery_pos/app/router/app_navigation.dart';

import 'shift_setup_notice.dart';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/shift_input.dart';

import '../../domain/entities/cashier_shift.dart';
import '../../domain/repositories/shift_directory.dart';
import '../bloc/cashier_shifts_bloc.dart';
import '../bloc/cashier_shifts_event.dart';
import '../bloc/cashier_shifts_state.dart';

Future<int?> showShiftDialog(
  BuildContext context, {
  int? terminalId,
  int? preferredRegister,
  CashierShift? shift,
  bool cancel = false,
}) async {
  final bloc = context.read<CashierShiftsBloc>();
  bloc
    ..add(CashierShiftsEvent.selectRegister(preferredRegister))
    ..add(const CashierShiftsEvent.clearMessage())
    ..add(const CashierShiftsEvent.directory());
  final result = await showDialog<Object>(
    context: context,
    barrierDismissible: false,
    builder: (_) => BlocProvider.value(
      value: bloc,
      child: Directionality(
        textDirection: TextDirection.rtl,
        child: _ShiftDialog(terminalId, shift, cancel),
      ),
    ),
  );
  if (!context.mounted) return null;
  if (result is int) return result;
  if (result is ShiftSetup) {
    switch (result.issue) {
      case SetupIssue.noStore:
      case SetupIssue.disabledStore:
        AppNavigation.stores(context);
      case SetupIssue.missingDrawer:
      case SetupIssue.disabledDrawer:
      case SetupIssue.wrongStore:
        AppNavigation.cashRegisters(
          context,
          storeId: result.storeId!,
          terminalId: result.terminalId!,
        );
      default:
        AppNavigation.pos(context);
    }
  }
  return null;
}

class _ShiftDialog extends StatefulWidget {
  final int? terminalId;
  final CashierShift? shift;
  final bool cancel;
  const _ShiftDialog(this.terminalId, this.shift, this.cancel);
  @override
  State<_ShiftDialog> createState() => _ShiftDialogState();
}

class _ShiftDialogState extends State<_ShiftDialog> {
  final form = GlobalKey<FormState>();

  String cashier = '', note = '', amount = '';
  bool submitting = false;
  bool get opening => widget.shift == null;
  @override
  void initState() {
    super.initState();

    if (opening) amount = '0';
  }

  void submit(ShiftDesk? desk) {
    if (submitting || form.currentState?.validate() != true) return;
    submitting = context.read<CashierShiftsBloc>().submitInput(
      ShiftInput(cashier: cashier, amount: amount, note: note),
      shift: widget.shift,
      desk: desk,
      cancel: widget.cancel,
    );
  }

  @override
  Widget build(BuildContext context) {
    final c = Theme.of(context).colorScheme;
    return BlocConsumer<CashierShiftsBloc, CashierShiftsState>(
      listenWhen: (old, next) =>
          (old.isOpening || old.isClosing || old.isCancelling) &&
          !(next.isOpening || next.isClosing || next.isCancelling),
      listener: (context, state) {
        if (!submitting) return;
        if (state.successMessage == null) {
          submitting = false;
          return;
        }
        final closed = state.selectedShift;
        final difference = closed?.cashDifference;
        final result = !opening && !widget.cancel && closed != null
            ? 'المتوقع ${closed.expectedCash?.toStringAsFixed(3)} د.ل • ${difference == null
                  ? "دون عد"
                  : difference == 0
                  ? "مطابق"
                  : difference < 0
                  ? "عجز ${difference.abs().toStringAsFixed(3)}"
                  : "زيادة ${difference.toStringAsFixed(3)}"}'
            : state.successMessage!;
        final messenger = ScaffoldMessenger.of(context);
        context.read<CashierShiftsBloc>().add(
          const CashierShiftsEvent.clearMessage(),
        );
        Navigator.pop(context, opening ? state.lastCreatedShiftId : null);
        if (!opening) messenger.showSnackBar(SnackBar(content: Text(result)));
      },
      builder: (context, state) {
        final shift = widget.shift;
        final selection = context.read<CashierShiftsBloc>().selection(
          terminalId: widget.terminalId,
        );
        final device = selection.device;
        final boxes = selection.boxes;
        final desk = selection.selected;
        final countRequired = context.read<CashierShiftsBloc>().requiresCount(
          shift?.registerId,
        );
        final busy =
            submitting ||
            state.isOpening ||
            state.isClosing ||
            state.isCancelling;
        final blocked =
            busy ||
            (!widget.cancel &&
                (state.directoryLoading || state.directoryError != null)) ||
            (opening && desk == null);
        final title = opening
            ? 'فتح وردية جديدة'
            : widget.cancel
            ? 'إلغاء الوردية'
            : 'إغلاق الوردية';
        Widget choice(
          String label,
          int? value,
          Map<int, String> entries,
          ValueChanged<int?> change,
        ) => DropdownButtonFormField<int>(
          key: ValueKey((label, value)),
          initialValue: value,
          isExpanded: true,
          decoration: InputDecoration(labelText: label),
          items: [
            for (final e in entries.entries)
              DropdownMenuItem(
                value: e.key,
                child: Text(e.value, overflow: TextOverflow.ellipsis),
              ),
          ],
          onChanged: entries.length <= 1 && value != null ? null : change,
        );
        return PopScope(
          canPop: !busy,
          child: AlertDialog(
            scrollable: true,
            insetPadding: const EdgeInsets.all(14),
            title: Text(title),
            icon: Icon(
              widget.cancel ? Icons.block : Icons.point_of_sale_rounded,
              color: widget.cancel ? c.error : c.primary,
            ),
            content: SizedBox(
              width: 460,
              child: Form(
                key: form,
                child: AbsorbPointer(
                  absorbing: busy,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      if (!widget.cancel && state.directoryLoading)
                        const LinearProgressIndicator(),
                      if (!widget.cancel && state.directoryError != null)
                        TextButton(
                          onPressed: () => context
                              .read<CashierShiftsBloc>()
                              .add(const CashierShiftsEvent.directory()),
                          child: Text(
                            '${state.directoryError} • إعادة المحاولة',
                          ),
                        ),
                      if (shift == null) ...[
                        if (device == null &&
                            !state.directoryLoading &&
                            state.directoryError == null) ...[
                          if (state.setup != null)
                            ShiftSetupNotice(
                              setup: state.setup!,
                              other: selection.otherDevice,
                            ),
                          TextButton.icon(
                            onPressed: () => context
                                .read<CashierShiftsBloc>()
                                .add(const CashierShiftsEvent.directory()),
                            icon: const Icon(Icons.refresh),
                            label: const Text('تحديث بيانات الجهاز'),
                          ),
                        ],
                        if (device != null) ...[
                          Container(
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: c.primaryContainer,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'جهاز نقطة البيع • ${device.terminal}',
                                  style: TextStyle(
                                    color: c.onPrimaryContainer,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  'المخزن • ${device.store}',
                                  style: TextStyle(color: c.onPrimaryContainer),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 14),
                          choice(
                            'الصندوق',
                            desk?.registerId,
                            {for (final d in boxes) d.registerId: d.register},
                            (id) => context.read<CashierShiftsBloc>().add(
                              CashierShiftsEvent.selectRegister(id),
                            ),
                          ),
                          const SizedBox(height: 10),
                        ],
                        if (device != null) ...[
                          const Text('يُنشأ رقم الوردية تلقائيًا عند الحفظ'),
                          const SizedBox(height: 14),
                          TextFormField(
                            key: const ValueKey('cashier'),
                            keyboardType: TextInputType.number,
                            decoration: const InputDecoration(
                              labelText: 'رقم الكاشير',
                              prefixIcon: Icon(Icons.person_outline),
                            ),
                            onChanged: (v) => cashier = v,
                            validator: (v) =>
                                ShiftInput.employee(v ?? '') != null
                                ? null
                                : 'أدخل رقم موظف موجبًا',
                          ),
                        ],
                      ] else ...[
                        Text(
                          shift.shiftNumber,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        Text(
                          'الرصيد الافتتاحي • ${shift.openingCash.toStringAsFixed(3)} د.ل',
                        ),
                      ],
                      if (!widget.cancel && (!opening || device != null)) ...[
                        const SizedBox(height: 14),
                        TextFormField(
                          key: const ValueKey('cash'),
                          initialValue: amount,
                          keyboardType: const TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                          decoration: InputDecoration(
                            labelText: opening
                                ? 'الرصيد الافتتاحي'
                                : countRequired
                                ? 'النقد المعدود فعليًا'
                                : 'النقد المعدود (اختياري)',
                            suffixText: 'د.ل',
                          ),
                          onChanged: (v) => amount = v,
                          validator: (v) {
                            return !ShiftInput.validMoney(
                                  v ?? '',
                                  optional: !opening && !countRequired,
                                )
                                ? 'أدخل مبلغًا صحيحًا حتى ثلاث خانات عشرية'
                                : null;
                          },
                        ),
                      ],
                      if (!opening || device != null) ...[
                        const SizedBox(height: 14),
                        TextFormField(
                          maxLines: 2,
                          decoration: InputDecoration(
                            labelText: opening
                                ? 'ملاحظات الفتح'
                                : widget.cancel
                                ? 'سبب الإلغاء'
                                : 'ملاحظة الإغلاق',
                          ),
                          onChanged: (v) => note = v,
                          validator: (v) =>
                              widget.cancel && (v ?? '').trim().isEmpty
                              ? 'أدخل سبب الإلغاء'
                              : null,
                        ),
                      ],
                      if (state.errorMessage != null)
                        Text(
                          state.errorMessage!,
                          style: TextStyle(color: c.error),
                        ),
                    ],
                  ),
                ),
              ),
            ),
            actions: [
              TextButton(
                onPressed: busy ? null : () => Navigator.pop(context),
                child: const Text('رجوع'),
              ),
              FilledButton(
                key: const ValueKey('shift-submit'),
                onPressed: blocked ? null : () => submit(desk),
                style: widget.cancel
                    ? FilledButton.styleFrom(
                        backgroundColor: c.error,
                        foregroundColor: c.onError,
                      )
                    : null,
                child: Text(
                  busy
                      ? 'جارٍ الحفظ…'
                      : opening
                      ? 'فتح الوردية وبدء البيع'
                      : widget.cancel
                      ? 'تأكيد الإلغاء'
                      : 'تأكيد الإغلاق',
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
