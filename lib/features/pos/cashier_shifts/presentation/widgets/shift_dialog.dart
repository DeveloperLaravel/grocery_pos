import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grocery_pos/core/utils/checkout_totals.dart';

import '../../domain/entities/cashier_shift.dart';
import '../../domain/repositories/shift_directory.dart';
import '../bloc/cashier_shifts_bloc.dart';
import '../bloc/cashier_shifts_event.dart';
import '../bloc/cashier_shifts_state.dart';

Future<int?> showShiftDialog(
  BuildContext context, {
  int? terminalId,
  CashierShift? shift,
  bool cancel = false,
}) {
  final bloc = context.read<CashierShiftsBloc>();
  bloc
    ..add(const CashierShiftsEvent.clearMessage())
    ..add(const CashierShiftsEvent.directory());
  return showDialog<int>(
    context: context,
    barrierDismissible: false,
    builder: (_) => BlocProvider.value(
      value: bloc,
      child: _ShiftDialog(terminalId, shift, cancel),
    ),
  );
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
  int? terminal, box;
  String cashier = '', note = '', amount = '';
  bool submitting = false;
  bool get opening => widget.shift == null;
  @override
  void initState() {
    super.initState();
    terminal = widget.terminalId;
    if (opening) amount = '0';
  }

  int? employee(String input) {
    var value = input.trim();
    for (int i = 0; i < 10; i++) {
      value = value.replaceAll('٠١٢٣٤٥٦٧٨٩'[i], '$i');
    }
    return RegExp(r'^[0-9]+$').hasMatch(value) ? int.tryParse(value) : null;
  }

  void submit(ShiftDesk? desk) {
    if (submitting || form.currentState?.validate() != true) return;
    final bloc = context.read<CashierShiftsBloc>();
    final shift = widget.shift;
    final memo = note.trim().isEmpty ? null : note.trim();
    final units = readMoney(amount);
    setState(() => submitting = true);
    if (shift == null) {
      final id = employee(cashier)!;
      bloc.add(
        CashierShiftsEvent.open(
          registerId: desk!.registerId,
          terminalId: desk.terminalId,
          cashierId: id,
          openedBy: id,
          openingCash: units! / 1000,
          openingNote: memo,
        ),
      );
    } else if (widget.cancel) {
      bloc.add(CashierShiftsEvent.cancel(shiftId: shift.id, reason: memo!));
    } else {
      bloc.add(
        CashierShiftsEvent.close(
          shiftId: shift.id,
          countedCash: units == null ? null : units / 1000,
          closedBy: shift.cashierId,
          closingNote: memo,
        ),
      );
    }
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
          setState(() => submitting = false);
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
        final options = state.desks.where(
          (d) =>
              d.active &&
              (widget.terminalId == null || d.terminalId == widget.terminalId),
        );
        final devices = {for (final d in options) d.terminalId: d};
        final device =
            devices[terminal] ??
            (devices.length == 1 ? devices.values.first : null);
        final boxes = options
            .where((d) => d.terminalId == device?.terminalId)
            .toList();
        final desk =
            boxes.where((d) => d.registerId == box).firstOrNull ??
            boxes.where((d) => d.preferred).firstOrNull ??
            (boxes.length == 1 ? boxes.first : null);
        final countRequired =
            state.desks
                .where((d) => d.registerId == shift?.registerId)
                .firstOrNull
                ?.requireCount ??
            true;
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
                        if (devices.isEmpty && !state.directoryLoading)
                          Text(
                            'أضف جهازًا وصندوقًا نشطين مرتبطين بالمخزن نفسه من صفحة الأجهزة.',
                            style: TextStyle(color: c.error),
                          ),
                        choice(
                          'جهاز نقطة البيع',
                          device?.terminalId,
                          {
                            for (final e in devices.entries)
                              e.key: e.value.terminal,
                          },
                          (id) => setState(() {
                            terminal = id;
                            box = null;
                          }),
                        ),
                        const SizedBox(height: 14),
                        choice('الصندوق', desk?.registerId, {
                          for (final d in boxes) d.registerId: d.register,
                        }, (id) => setState(() => box = id)),
                        const SizedBox(height: 10),
                        if (device != null)
                          Text(
                            'المخزن • ${device.store}',
                            style: TextStyle(
                              color: c.primary,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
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
                          validator: (v) => (employee(v ?? '') ?? 0) > 0
                              ? null
                              : 'أدخل رقم موظف موجبًا',
                        ),
                      ] else ...[
                        Text(
                          shift.shiftNumber,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        Text(
                          'الرصيد الافتتاحي • ${shift.openingCash.toStringAsFixed(3)} د.ل',
                        ),
                      ],
                      if (!widget.cancel) ...[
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
                            if (!opening &&
                                !countRequired &&
                                (v ?? '').trim().isEmpty) {
                              return null;
                            }
                            return readMoney(v ?? '') == null
                                ? 'أدخل مبلغًا صحيحًا حتى ثلاث خانات عشرية'
                                : null;
                          },
                        ),
                      ],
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
