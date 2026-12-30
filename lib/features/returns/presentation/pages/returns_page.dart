import '../../domain/usecases/refund_input.dart';
import '../../domain/usecases/return_review.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart' show DateFormat;
import '../../../../app/di/injection.dart';
import '../../domain/entities/return_entity.dart';
import '../bloc/return_items_bloc.dart';
import '../bloc/return_items_event.dart';
import '../bloc/return_editor_bloc.dart';
import '../bloc/returns_bloc.dart';
import '../bloc/returns_event.dart';
import '../bloc/returns_state.dart';
import '../widgets/return_details.dart';
import '../widgets/return_editor.dart';
import '../widgets/return_style.dart';

class ReturnsPage extends StatelessWidget {
  const ReturnsPage({super.key});
  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => getIt<ReturnsBloc>()..add(const ReturnsEvent.watchAll()),
    child: const _ReturnsView(),
  );
}

class _ReturnsView extends StatefulWidget {
  const _ReturnsView();
  @override
  State<_ReturnsView> createState() => _ReturnsViewState();
}

class _ReturnsViewState extends State<_ReturnsView> {
  final search = TextEditingController();
  String status = 'all';
  @override
  void dispose() {
    search.dispose();
    super.dispose();
  }

  void reset() {
    search.clear();
    setState(() => status = 'all');
  }

  void notify(String text) => ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(text)));
  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      child: BlocConsumer<ReturnsBloc, ReturnsState>(
        listenWhen: (a, b) =>
            a.errorMessage != b.errorMessage ||
            a.successMessage != b.successMessage,
        listener: (ctx, s) {
          final message = s.errorMessage ?? s.successMessage;
          if (message != null) {
            notify(message);
            if (s.successMessage != null) {
              ctx.read<ReturnsBloc>().add(const ReturnsEvent.clearMessage());
            }
          }
        },
        builder: (ctx, s) {
          final busy = s.busy;
          final q = search.text.trim();
          final rows = s.visible(q, status);
          return Align(
            alignment: Alignment.topCenter,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1350),
              child: CustomScrollView(
                slivers: [
                  SliverPadding(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 6),
                    sliver: SliverToBoxAdapter(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Wrap(
                            alignment: WrapAlignment.spaceBetween,
                            crossAxisAlignment: WrapCrossAlignment.center,
                            spacing: 8,
                            runSpacing: 8,
                            children: [
                              Text(
                                'إدارة المرتجعات',
                                style: Theme.of(ctx).textTheme.headlineSmall
                                    ?.copyWith(fontWeight: FontWeight.bold),
                              ),
                              Wrap(
                                children: [
                                  IconButton(
                                    tooltip: 'تحديث',
                                    onPressed: busy
                                        ? null
                                        : () => ctx.read<ReturnsBloc>().add(
                                            const ReturnsEvent.loadAll(),
                                          ),
                                    icon: const Icon(Icons.refresh),
                                  ),
                                  FilledButton.icon(
                                    onPressed: busy ? null : _create,
                                    icon: const Icon(Icons.add),
                                    label: const Text('مرتجع جديد'),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          const SizedBox(height: 14),
                          const _Stats(),
                          const SizedBox(height: 16),
                          TextField(
                            controller: search,
                            onChanged: (_) => setState(() {}),
                            decoration: InputDecoration(
                              hintText: 'رقم المرتجع أو معرّف البيع',
                              prefixIcon: const Icon(Icons.search),
                              suffixIcon: q.isEmpty
                                  ? null
                                  : IconButton(
                                      tooltip: 'مسح',
                                      onPressed: reset,
                                      icon: const Icon(Icons.clear),
                                    ),
                            ),
                          ),
                          const SizedBox(height: 10),
                          Wrap(
                            spacing: 8,
                            runSpacing: 4,
                            children: [
                              for (final f in statuses.entries)
                                ChoiceChip(
                                  label: Text(f.value),
                                  selected: f.key == status,
                                  onSelected: (_) =>
                                      setState(() => status = f.key),
                                ),
                            ],
                          ),
                          if (s.isLoading || busy)
                            const LinearProgressIndicator(),
                          if (!s.isLoading && rows.isEmpty)
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 34),
                              child: Column(
                                children: [
                                  Icon(
                                    Icons.assignment_return_outlined,
                                    size: 50,
                                    color: brand(ctx),
                                  ),
                                  const SizedBox(height: 10),
                                  Text(
                                    s.errorMessage ??
                                        (s.returns.isEmpty
                                            ? 'لا توجد مرتجعات بعد'
                                            : 'لا توجد نتائج مطابقة'),
                                  ),
                                  if (q.isNotEmpty || status != 'all')
                                    TextButton(
                                      onPressed: reset,
                                      child: const Text('عرض الكل'),
                                    ),
                                ],
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                  SliverPadding(
                    padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                    sliver: SliverList(
                      delegate: SliverChildBuilderDelegate((ctx, i) {
                        final r = rows[i];
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: ReturnPanel(
                            child: ListTile(
                              contentPadding: EdgeInsets.zero,
                              onTap: busy ? null : () => _details(r),
                              title: Text(
                                r.returnNumber,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              subtitle: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'بيع #${r.saleId} • ${DateFormat('dd/MM/yyyy HH:mm').format(r.createdAt.toLocal())}',
                                  ),
                                  Wrap(
                                    spacing: 14,
                                    children: [
                                      Text(
                                        statuses[r.status] ?? r.status,
                                        style: TextStyle(
                                          color: r.isConfirmed
                                              ? brand(ctx)
                                              : r.isCancelled
                                              ? Theme.of(ctx).colorScheme.error
                                              : null,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      Text(money(r.totalAmount)),
                                      if (r.canRefund)
                                        Text(
                                          'للزبون ${money(r.remainingRefundAmount)}',
                                        ),
                                    ],
                                  ),
                                ],
                              ),
                              trailing: const Icon(Icons.chevron_left),
                            ),
                          ),
                        );
                      }, childCount: rows.length),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    ),
  );
  Future<void> _create() async {
    final id = await showDialog<int>(
      context: context,
      barrierDismissible: false,
      builder: (_) => BlocProvider(
        create: (_) =>
            getIt<ReturnEditorBloc>()..add(const ReturnEditorEvent.recent()),
        child: const ReturnEditor(),
      ),
    );
    if (!mounted || id == null) return;
    reset();
    notify('تم حفظ المسودة. افتحها لمراجعة البنود وتأكيد الإرجاع.');
  }

  Future<void> _details(ReturnEntity item) async {
    final action = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      constraints: BoxConstraints(
        maxWidth: 660,
        maxHeight: MediaQuery.sizeOf(context).height * 0.9,
      ),
      builder: (_) => BlocProvider(
        create: (_) =>
            getIt<ReturnItemsBloc>()
              ..add(ReturnItemsEvent.loadByReturnId(returnId: item.id)),
        child: ReturnDetails(item: item),
      ),
    );
    if (!mounted || action == null) return;
    switch (action) {
      case 'refund':
        await _recordPayment(item);
        break;
      case 'confirm':
        await _confirmReturn(item);
        break;
      case 'cancel':
        await _cancelReturn(item);
        break;
      case 'delete':
        await _deleteDraft(item);
        break;
    }
  }

  Future<void> _recordPayment(ReturnEntity item) async {
    final input = RefundInput(item);
    final form = GlobalKey<FormState>();
    final ok = await showDialog<bool>(
      context: context,
      builder: (dialog) => StatefulBuilder(
        builder: (_, refresh) => AlertDialog(
          title: const Text('تسجيل مبلغ تم ردّه فعلياً'),
          content: SingleChildScrollView(
            child: Form(
              key: form,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    'التسجيل محلي فقط ولا يحوّل أموالاً إلى البطاقة أو البنك.',
                  ),
                  TextFormField(
                    initialValue: input.amount,
                    decoration: const InputDecoration(
                      labelText: 'المبلغ بالدينار',
                    ),
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    onChanged: (value) => input.amount = value.trim(),
                    validator: (_) => input.amountError,
                  ),
                  DropdownButton<String>(
                    value: input.method,
                    isExpanded: true,
                    items: const [
                      DropdownMenuItem(value: 'cash', child: Text('نقدي')),
                      DropdownMenuItem(value: 'card', child: Text('بطاقة')),
                      DropdownMenuItem(
                        value: 'bank_transfer',
                        child: Text('تحويل مصرفي'),
                      ),
                    ],
                    onChanged: (value) =>
                        refresh(() => input.method = value ?? input.method),
                  ),
                  TextFormField(
                    initialValue: input.key,
                    decoration: const InputDecoration(
                      labelText: 'مرجع عملية الاسترداد الفريد',
                    ),
                    maxLength: 100,
                    onChanged: (value) => input.key = value.trim(),
                    validator: (_) => input.keyError,
                  ),
                  if (input.needsShift)
                    TextFormField(
                      initialValue: input.shift,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: 'معرّف الوردية المفتوحة',
                      ),
                      onChanged: (value) => input.shift = value.trim(),
                      validator: (_) => input.shiftError,
                    ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialog, false),
              child: const Text('إلغاء'),
            ),
            FilledButton(
              onPressed: () {
                if (form.currentState!.validate()) {
                  Navigator.pop(dialog, true);
                }
              },
              child: const Text('تسجيل الاسترداد'),
            ),
          ],
        ),
      ),
    );
    if (!mounted || ok != true) return;
    context.read<ReturnsBloc>().add(
      ReturnsEvent.recordRefund(
        returnId: item.id,
        amount: input.value,
        method: input.method,
        operationKey: input.key,
        shiftId: input.shiftId,
        expectedRefundedMillimes: item.refundedMillimes,
      ),
    );
  }

  Future<int?> _operatorId() async {
    int? id;
    return showDialog<int>(
      context: context,
      builder: (dialog) => AlertDialog(
        scrollable: true,
        title: const Text('معرّف الموظف المنفّذ'),
        content: TextField(
          keyboardType: TextInputType.number,
          onChanged: (text) => id = RefundInput.positiveId(text),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialog),
            child: const Text('إلغاء'),
          ),
          FilledButton(
            onPressed: () {
              if (id != null) Navigator.pop(dialog, id);
            },
            child: const Text('تأكيد'),
          ),
        ],
      ),
    );
  }

  // ==========================================================
  // CONFIRM RETURN
  // ==========================================================

  Future<void> _confirmReturn(ReturnEntity item) async {
    final confirmed = await _askConfirmation(
      title: 'تأكيد المرتجع',
      message:
          'اعتماد ${money(item.totalAmount)} وتحديث المخزون ودين الفاتورة؟ سيبقى دفع المستحق للزبون خطوة منفصلة.',
      confirmText: 'تأكيد',
      color: brand(context),
    );

    if (!confirmed || !mounted) return;

    final operatorId = await _operatorId();
    if (!mounted || operatorId == null) return;
    context.read<ReturnsBloc>().add(
      ReturnsEvent.confirm(returnId: item.id, confirmedBy: operatorId),
    );
  }

  // ==========================================================
  // CANCEL RETURN
  // ==========================================================

  Future<void> _cancelReturn(ReturnEntity item) async {
    final confirmed = await _askConfirmation(
      title: 'إلغاء المرتجع',
      message: 'هل أنت متأكد من إلغاء هذا المرتجع؟',
      confirmText: 'إلغاء المرتجع',
      color: Theme.of(context).colorScheme.error,
    );

    if (!confirmed || !mounted) return;

    final operatorId = await _operatorId();
    if (!mounted || operatorId == null) return;
    context.read<ReturnsBloc>().add(
      ReturnsEvent.cancel(returnId: item.id, cancelledBy: operatorId),
    );
  }

  // ==========================================================
  // DELETE DRAFT
  // ==========================================================

  Future<void> _deleteDraft(ReturnEntity item) async {
    final confirmed = await _askConfirmation(
      title: 'حذف المسودة',
      message: 'هل تريد حذف مسودة المرتجع نهائياً؟',
      confirmText: 'حذف',
      color: Theme.of(context).colorScheme.error,
    );

    if (!confirmed || !mounted) return;

    context.read<ReturnsBloc>().add(
      ReturnsEvent.deleteDraft(returnId: item.id),
    );
  }

  // ==========================================================
  // CONFIRMATION DIALOG
  // ==========================================================

  Future<bool> _askConfirmation({
    required String title,
    required String message,
    required String confirmText,
    required Color color,
  }) async =>
      await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
          scrollable: true,
          title: Text(title),
          content: Text(message),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('رجوع'),
            ),
            TextButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: Text(confirmText, style: TextStyle(color: color)),
            ),
          ],
        ),
      ) ??
      false;
}

class _Stats extends StatelessWidget {
  const _Stats();
  @override
  Widget build(BuildContext context) =>
      BlocSelector<ReturnsBloc, ReturnsState, ReturnCounts>(
        selector: (s) => s.summary,
        builder: (ctx, counts) {
          final data = [
            ('إجمالي المؤكد', money(counts.total), Icons.receipt_long_outlined),
            ('متبقي للزبائن', money(counts.remaining), Icons.payments_outlined),
            ('مؤكد', '${counts.confirmed}', Icons.task_alt),
            ('مسودة', '${counts.drafts}', Icons.edit_note),
          ];
          return LayoutBuilder(
            builder: (ctx, b) {
              final n = b.maxWidth > 840
                  ? 4
                  : b.maxWidth > 300
                  ? 2
                  : 1;
              return Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  for (final d in data)
                    SizedBox(
                      width: (b.maxWidth - 10 * (n - 1)) / n,
                      child: ReturnPanel(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Icon(d.$3, color: brand(ctx), size: 19),
                                const SizedBox(width: 6),
                                Expanded(child: Text(d.$1)),
                              ],
                            ),
                            const SizedBox(height: 8),
                            AnimatedSwitcher(
                              duration: motion(ctx),
                              child: Text(
                                d.$2,
                                key: ValueKey(d.$2),
                                style: Theme.of(ctx).textTheme.titleMedium
                                    ?.copyWith(fontWeight: FontWeight.bold),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                ],
              );
            },
          );
        },
      );
}
