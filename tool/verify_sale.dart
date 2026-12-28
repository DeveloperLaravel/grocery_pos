import 'package:grocery_pos/features/sales/presentation/bloc/checkout_bloc.dart';
import 'package:grocery_pos/features/sales/presentation/bloc/checkout_models.dart';
import 'package:grocery_pos/features/sales/domain/usecases/counter_checkout.dart';
import 'package:grocery_pos/features/sales/data/repositories/drift_checkout_repository.dart';
import 'package:grocery_pos/features/master_data/customers/presentation/bloc/editor_models.dart';
import 'package:grocery_pos/features/master_data/customers/presentation/bloc/customer_editor_bloc.dart';
import 'package:grocery_pos/features/master_data/customers/domain/usecases/save_profile.dart';
import 'package:grocery_pos/features/master_data/customers/data/repositories/drift_customer_profile.dart';
import 'dart:async';
import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter/widgets.dart' show WidgetsFlutterBinding;
import 'package:grocery_pos/core/database/app_database.dart';
import 'package:grocery_pos/core/printer/pdf_receipt_service.dart';
import 'package:grocery_pos/features/sales/data/mappers/sale_mapper.dart';
import 'package:grocery_pos/features/sales/data/mappers/sale_item_mapper.dart';
import 'package:grocery_pos/features/master_data/customers/data/datasources/profile_source.dart';
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  Timer.periodic(const Duration(milliseconds: 50), (_) {});
  try {
    await checkSale();
    // ignore: avoid_print
    print('CHECKOUT_OK');
  } catch (e, s) {
    // ignore: avoid_print
    print('$e\n$s');
    exit(1);
  }
  exit(0);
}

void check(bool ok, String label) {
  if (!ok) throw StateError(label);
}

Future<void> checkSale() async {
  final db = AppDatabase.forTesting(NativeDatabase.memory())
    ..authorizeSale = () async => true;
  try {
    final store = await db
        .into(db.stores)
        .insert(StoresCompanion.insert(name: 'المخزن الرئيسي'));
    final terminal = await db
        .into(db.posTerminals)
        .insert(
          PosTerminalsCompanion.insert(
            storeId: store,
            terminalCode: 'T01',
            name: 'نقطة البيع',
          ),
        );
    final register = await db
        .into(db.cashRegisters)
        .insert(
          CashRegistersCompanion.insert(
            terminalId: terminal,
            storeId: store,
            registerCode: 'R01',
            name: 'الصندوق',
          ),
        );
    final shift = await db
        .into(db.cashierShifts)
        .insert(
          CashierShiftsCompanion.insert(
            registerId: register,
            terminalId: terminal,
            cashierId: 1,
            shiftNumber: 'TEST001',
          ),
        );
    final p = await db
        .into(db.products)
        .insert(
          ProductsCompanion.insert(
            name: 'قهوة عربية',
            salePrice: const Value(25.0),
          ),
        );
    await db
        .into(db.productStocks)
        .insert(
          ProductStocksCompanion.insert(
            storeId: store,
            productId: p,
            quantity: const Value(10.0),
            availableQuantity: const Value(10.0),
            averageCost: const Value(10.0),
            totalCost: const Value(100.0),
          ),
        );
    final c = await db.customersDao.insertCustomer(
      CustomersCompanion.insert(
        name: 'عميل تجريبي',
        allowCredit: const Value(true),
        creditLimit: const Value(100.0),
        currentBalance: const Value(70.0),
      ),
    );
    Future<int> post(
      String number,
      double cash, {
      int applied = 0,
      int? account,
      int? openShift,
    }) {
      final paid = cash + applied / 1000;
      return db.salesDao.createSaleWithItems(
        shiftId: openShift ?? shift,
        appliedBalance: applied,
        sale: SalesCompanion.insert(
          invoiceNumber: number,
          customerId: Value(account ?? c),
          storeId: store,
          subtotal: const Value(50.0),
          total: const Value(50.0),
          paidAmount: Value(paid),
          remainingAmount: Value(50 - paid),
          status: const Value('completed'),
          paymentMethod: const Value('cash'),
        ),
        items: [
          SaleItemsCompanion.insert(
            saleId: 0,
            productId: p,
            productName: 'قهوة عربية',
            unitName: 'عبوة',
            quantity: const Value(2.0),
            unitPrice: const Value(25.0),
            subtotal: const Value(50.0),
            total: const Value(50.0),
          ),
        ],
      );
    }

    for (final invalid in [
      () => post('LIMIT', 10),
      () => post('SHIFT', 20, openShift: -1),
    ]) {
      var failed = false;
      try {
        await invalid();
      } on StateError catch (e) {
        // ignore: avoid_print
        print(e);
        failed = true;
      }
      check(failed, 'expected refusal');
      check((await db.select(db.sales).get()).isEmpty, 'rollback');
      check(
        (await db.select(db.productStocks).getSingle()).quantity == 10,
        'stock rollback',
      );
    }
final editor = CustomerEditorBloc(
  SaveProfile(
    DriftCustomerProfile(
      ProfileSource(db),
    ),
  ),
);
    editor.add(
      SaveCustomerProfile(
        id: c,
        name: 'عميل تجريبي',
        phone: '',
        credit: true,
        limit: '١٠٠',
      ),
    );
    final edited = await editor.stream.firstWhere((s) => !s.busy);
    check(edited.savedId == c, 'edit existing customer');
    await editor.close();

    Future<int> checkout(int customer, String tender) async {
      final bloc = CheckoutBloc(CounterCheckout(DriftCheckoutRepository(db)));
      try {
        Future<CheckoutState> send(CheckoutEvent event) async {
          final result = bloc.stream
              .firstWhere((s) => !s.busy)
              .timeout(const Duration(seconds: 5));
          bloc.add(event);
          return result;
        }

        final initial = await send(CheckoutEvent.load(shift));
        check(initial.draft != null, 'load shift');
        await send(CheckoutEvent.select(customer));
        await send(CheckoutEvent.change(p, 2));
        if (customer == c) {
          final blocked = await send(const CheckoutEvent.amounts(tender: '10'));
          check(blocked.draft!.calc.requiredExtra == 10000, 'credit limit');
          final rejected = await send(CheckoutEvent.confirm(blocked.draft!));
          check(
            rejected.saleId == null && rejected.error != null,
            'reject excess debt',
          );
        }
        final state = await send(CheckoutEvent.amounts(tender: tender));
        check(state.draft!.issue == null, 'valid total');
        final result = await send(CheckoutEvent.confirm(state.draft!));
        check(result.saleId != null, result.error ?? 'sale missing');
        return result.saleId!;
      } finally {
        await bloc.close();
      }
    }

    final id = await checkout(c, '20');
    check(
      (await db.select(db.customers).getSingle()).currentBalance == 100,
      'balance',
    );
    check(
      (await db.select(db.productStocks).getSingle()).quantity == 8,
      'stock',
    );
    check((await db.select(db.cashMovements).getSingle()).amount == 20, 'cash');
    check((await db.select(db.journalEntries).get()).length == 1, 'journal');
    final sale = SaleMapper.toEntity((await db.salesDao.getSaleById(id))!);
    final items = (await db.select(db.saleItems).get())
        .map(SaleItemMapper.toEntity)
        .toList();
    // ignore: avoid_print
    print('PDF_START');
    final pdf = await PdfReceiptService().build(sale, items);
    check(pdf.length > 1000, 'PDF');
    // ignore: avoid_print
    print('PDF_DONE');
    await File('sample-receipt.pdf').writeAsBytes(pdf);
    final second = await db.customersDao.insertCustomer(
      CustomersCompanion.insert(
        name: 'رصيد دائن',
        currentBalance: const Value(-10.0),
        allowCredit: const Value(true),
        creditLimit: const Value(100.0),
      ),
    );
    final sale2 = await checkout(second, '15');
    check(
      (await db.salesDao.getSaleById(sale2))!.remainingAmount == 25,
      'remainder',
    );
    check(
      (await (db.select(
            db.customers,
          )..where((r) => r.id.equals(second))).getSingle()).currentBalance ==
          25,
      'credit used',
    );
    check(
      (await db.select(db.cashMovements).get()).fold<double>(
            0,
            (s, m) => s + m.amount,
          ) ==
          35,
      'no duplicate cash',
    );
  } finally {
    await db.close();
  }
}
