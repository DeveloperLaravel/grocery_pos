import '../widgets/counter/review.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grocery_pos/core/settings/app_settings_scope.dart';
import 'package:grocery_pos/app/di/injection.dart';
import 'package:grocery_pos/core/utils/checkout_totals.dart';
import 'package:grocery_pos/features/master_data/customers/presentation/pages/customer_editor.dart';
import '../../domain/entities/checkout.dart';
import '../bloc/checkout_bloc.dart';
import '../bloc/checkout_models.dart';
import '../bloc/counter_catalog_cubit.dart';
import '../widgets/counter/basket.dart';
import '../widgets/counter/catalog.dart';
import '../widgets/counter/flight.dart';
import '../widgets/counter/payment.dart';
import 'receipt_print_preview_page.dart';

class CounterSale extends StatelessWidget {
  final int shiftId;
  const CounterSale({super.key, required this.shiftId});

  @override
  Widget build(BuildContext context) => MultiBlocProvider(
    providers: [
      BlocProvider(
        create: (_) => getIt<CheckoutBloc>()..add(CheckoutEvent.load(shiftId)),
      ),
      BlocProvider(create: (_) => getIt<CounterCatalogCubit>()),
    ],
    child: _CounterView(shiftId),
  );
}

class _CounterView extends StatefulWidget {
  final int shiftId;
  const _CounterView(this.shiftId);
  @override
  State<_CounterView> createState() => _CounterViewState();
}

class _CounterViewState extends State<_CounterView> {
  final tender = TextEditingController();
  final discount = TextEditingController(text: '0');
  final tax = TextEditingController(text: '0');
  final target = GlobalKey();
  final flights = <OverlayEntry>{};
  bool reviewing = false;

  @override
  void dispose() {
    for (final entry in flights) {
      entry.remove();
      entry.dispose();
    }
    tender.dispose();
    discount.dispose();
    tax.dispose();
    super.dispose();
  }

  void send(CheckoutEvent event) => context.read<CheckoutBloc>().add(event);
  void change(int id, num delta) => send(CheckoutEvent.change(id, delta));

  Future<void> add(int id, BuildContext? origin) async {
    final draft = context.read<CheckoutBloc>().state.draft;
    if (draft == null) return;
    if (draft.packs[id]?.decimal == true) {
      final value = await showDialog<double>(
        context: context,
        builder: (dialog) {
          final form = GlobalKey<FormState>();
          double? amount;
          return AlertDialog(
            title: Text('الكمية • ${draft.products[id]!.baseUnit}'),
            content: Form(
              key: form,
              child: TextFormField(
                autofocus: true,
                initialValue: '1',
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                validator: (s) {
                  amount = double.tryParse(s ?? '');
                  return amount != null &&
                          amount!.isFinite &&
                          amount! > 0 &&
                          amount! <= draft.available(id)
                      ? null
                      : 'راجع الكمية المتاحة';
                },
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(dialog),
                child: const Text('إلغاء'),
              ),
              FilledButton(
                onPressed: () {
                  if (form.currentState!.validate()) {
                    Navigator.pop(dialog, amount);
                  }
                },
                child: const Text('إضافة'),
              ),
            ],
          );
        },
      );
      if (mounted && value != null) change(id, value);
      return;
    }
    change(id, 1);
    final settings = AppSettingsScope.read(context);
    if (origin == null ||
        MediaQuery.disableAnimationsOf(context) ||
        !settings.counterMotion ||
        !draft.canAdd(id)) {
      return;
    }
    final overlay = Overlay.of(context);
    final parent = overlay.context.findRenderObject();
    final start = origin.findRenderObject();
    final end = target.currentContext?.findRenderObject();
    if (start is! RenderBox || end is! RenderBox || parent == null) return;
    final from = start.localToGlobal(
      start.size.center(Offset.zero),
      ancestor: parent,
    );
    final to = end.localToGlobal(
      end.size.center(Offset.zero),
      ancestor: parent,
    );
    final path = settings.counterPhotos
        ? context.read<CounterCatalogCubit>().state.visuals[id]?.image
        : null;
    late final OverlayEntry entry;
    entry = OverlayEntry(
      builder: (_) => CartFlight(
        from: from,
        to: to,
        path: path,
        done: () {
          if (flights.remove(entry)) {
            entry.remove();
            entry.dispose();
          }
        },
      ),
    );
    flights.add(entry);
    overlay.insert(entry);
  }

  void select(int? id, {bool refresh = false}) {
    send(CheckoutEvent.select(id, refresh: refresh));
  }

  void pay(String value) {
    tender.text = value;
    send(CheckoutEvent.amounts(tender: value));
  }

  void onState(BuildContext context, CheckoutState state) {
    final draft = state.draft;
    if (state.saleId != null) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute<void>(
          builder: (_) => ReceiptPrintPreviewPage(saleId: state.saleId!),
        ),
      );
      return;
    }
    if (draft == null) return;
    if (state.error != null) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(state.error!)));
    }
  }

  Future<void> review(Checkout draft) async {
    FocusScope.of(context).unfocus();
    if (!draft.needsReview) {
      send(CheckoutEvent.confirm(draft));
      return;
    }
    final accepted = await showCheckoutReview(context, draft);
    if (mounted && accepted == true) send(CheckoutEvent.confirm(draft));
  }

  @override
  Widget build(BuildContext context) => MultiBlocListener(
    listeners: [
      BlocListener<CheckoutBloc, CheckoutState>(
        listenWhen: (prev, next) => prev.draft == null && next.draft != null,
        listener: (context, state) => context.read<CounterCatalogCubit>().start(
          state.draft!.products.keys,
        ),
      ),
      BlocListener<CheckoutBloc, CheckoutState>(
        listenWhen: (prev, next) =>
            prev.draft?.client != next.draft?.client ||
            (prev.draft?.tender != next.draft?.tender &&
                next.draft?.tender == ''),
        listener: (_, state) {
          if (state.draft != null) tender.text = state.draft!.tender;
        },
      ),
      BlocListener<CheckoutBloc, CheckoutState>(listener: onState),
    ],
    child: BlocBuilder<CheckoutBloc, CheckoutState>(
      builder: (context, state) {
        final draft = state.draft;
        if (draft == null) {
          return Scaffold(
            appBar: AppBar(title: const Text('بيع جديد')),
            body: Center(
              child: state.error == null
                  ? const CircularProgressIndicator()
                  : Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(state.error!),
                        FilledButton(
                          onPressed: () =>
                              send(CheckoutEvent.load(widget.shiftId)),
                          child: const Text('إعادة المحاولة'),
                        ),
                      ],
                    ),
            ),
          );
        }
        final busy = state.busy || state.saleId != null;
        final colors = Theme.of(context).colorScheme;
        final settings = AppSettingsScope.of(context);
        final catalog = context.watch<CounterCatalogCubit>().state;
        final visuals = catalog.visuals;
        final count = draft.itemCount;
        final wide = MediaQuery.sizeOf(context).width >= 900;
        final cart = BasketLines(
          draft: draft,
          visuals: visuals,
          change: change,
          showPhotos: settings.counterPhotos,
        );
        final payment = CounterPayment(
          draft: draft,
          tender: tender,
          discount: discount,
          tax: tax,
          pay: pay,
          select: (id) => select(id),
          onTender: (s) => send(CheckoutEvent.amounts(tender: s)),
          onTax: (s) => send(CheckoutEvent.amounts(tax: s)),
          onDiscount: (s) => send(CheckoutEvent.amounts(discount: s)),
          addBuyer: () async {
            final id = await editCustomer(context);
            if (mounted && id != null) select(id, refresh: true);
          },
        );
        final grid = CounterGrid(
          draft: draft,
          visuals: visuals,
          add: add,
          showPhotos: settings.counterPhotos,
          compact: settings.compactMode,
        );
        final checkout = FilledButton.icon(
          style: FilledButton.styleFrom(minimumSize: const Size(0, 54)),
          onPressed: busy || draft.issue != null ? null : () => review(draft),
          icon: const Icon(Icons.print_outlined),
          label: Text(
            busy
                ? 'جارٍ الحفظ…'
                : draft.needsReview
                ? 'مراجعة البيع والطباعة'
                : 'اعتماد البيع والطباعة',
          ),
        );
        final title = Text(
          'السلة • $count',
          key: target,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 17),
        );
        final mobileReview = !wide && reviewing;
        return Directionality(
          textDirection: TextDirection.rtl,
          child: PopScope(
            canPop: !busy && !mobileReview,
            onPopInvokedWithResult: (popped, result) {
              if (!popped && mounted && mobileReview && !busy) {
                setState(() => reviewing = false);
              }
            },
            child: Scaffold(
              appBar: AppBar(
                backgroundColor: colors.primary,
                foregroundColor: colors.onPrimary,
                actions: [
                  if (catalog.failed)
                    IconButton(
                      tooltip: 'إعادة تحميل صور المنتجات والتصنيفات',
                      icon: const Icon(Icons.refresh),
                      onPressed: () => context
                          .read<CounterCatalogCubit>()
                          .start(draft.products.keys),
                    ),
                ],
                leading: mobileReview
                    ? BackButton(
                        onPressed: busy
                            ? null
                            : () => setState(() => reviewing = false),
                      )
                    : null,
                title: Text(
                  '${mobileReview ? "مراجعة البيع" : "نقطة البيع"} • ${draft.session.name}',
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(color: colors.onPrimary),
                ),
              ),
              body: SafeArea(
                child: AbsorbPointer(
                  absorbing: busy,
                  child: Padding(
                    padding: EdgeInsets.all(wide ? 16 : 10),
                    child: wide
                        ? Row(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Expanded(
                                flex: 3,
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.stretch,
                                  children: [
                                    Expanded(flex: 3, child: grid),
                                    const SizedBox(height: 10),
                                    Expanded(
                                      flex: 2,
                                      child: Card(
                                        child: ListView(
                                          padding: const EdgeInsets.all(12),
                                          children: [title, cart],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                flex: 2,
                                child: Card(
                                  child: Padding(
                                    padding: const EdgeInsets.all(14),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.stretch,
                                      children: [
                                        Expanded(
                                          child: ListView(
                                            padding: const EdgeInsets.only(
                                              top: 10,
                                            ),
                                            children: [payment],
                                          ),
                                        ),
                                        const SizedBox(height: 8),
                                        checkout,
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          )
                        : Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Expanded(
                                child: IndexedStack(
                                  index: reviewing ? 1 : 0,
                                  children: [
                                    grid,
                                    ListView(
                                      padding: const EdgeInsets.only(top: 8),
                                      children: [
                                        Text(
                                          'السلة • $count',
                                          style: Theme.of(
                                            context,
                                          ).textTheme.titleMedium,
                                        ),
                                        cart,
                                        const Divider(),
                                        const SizedBox(height: 12),
                                        payment,
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 8),
                              if (reviewing)
                                checkout
                              else
                                FilledButton.icon(
                                  key: target,
                                  icon: const Icon(
                                    Icons.shopping_cart_outlined,
                                  ),
                                  style: FilledButton.styleFrom(
                                    minimumSize: const Size(0, 54),
                                  ),
                                  onPressed: count == 0
                                      ? null
                                      : () {
                                          FocusScope.of(context).unfocus();
                                          setState(() => reviewing = true);
                                        },
                                  label: Text(
                                    'السلة ($count)   •   ${moneyText(draft.total)} د.ل',
                                  ),
                                ),
                            ],
                          ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    ),
  );
}
