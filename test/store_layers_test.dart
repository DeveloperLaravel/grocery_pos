import 'package:flutter_test/flutter_test.dart';
import 'package:grocery_pos/features/master_data/customers/domain/entities/customer.dart';
import 'package:grocery_pos/features/master_data/customers/domain/usecases/customer_counts.dart';
import 'package:grocery_pos/features/sales/domain/entities/sale.dart';
import 'package:grocery_pos/features/sales/domain/usecases/invoice_summary.dart';
import 'package:grocery_pos/features/returns/domain/entities/return_entity.dart';
import 'package:grocery_pos/features/returns/domain/usecases/refund_input.dart';
import 'package:grocery_pos/features/returns/domain/usecases/return_review.dart';
import 'package:grocery_pos/features/returns/domain/usecases/return_line_input.dart';
import 'package:grocery_pos/core/utils/return_plan.dart';

void main() {
  final day = DateTime.utc(2026, 12, 30);
  ReturnEntity row(int id, String status) => ReturnEntity(
    id: id,
    returnNumber: 'RET-$id',
    saleId: id,
    returnType: 'partial',
    status: status,
    refundStatus: 'partial',
    subtotal: 10,
    discountAmount: 0,
    taxAmount: 0,
    totalAmount: 10,
    refundedAmount: 6,
    remainingRefundAmount: 4,
    createdAt: day,
    updatedAt: day,
  );
  test('Customer counts and balances', () {
    final a = Customer(
      id: 1,
      name: 'A',
      isActive: true,
      currentBalance: 3.125,
      createdAt: day,
      updatedAt: day,
    );
    final b = Customer(
      id: 2,
      name: 'B',
      isActive: false,
      createdAt: day,
      updatedAt: day,
    );
    expect(countCustomers([a, b]), (total: 2, active: 1, inactive: 1));
    expect(a.balanceMillimes, 3125);
    expect(b.hasDebt, isFalse);
  });
  test('Filter invoices and avoid offsetting debt with overpayments', () {
    Sale invoice(int id, double paid) => Sale(
      id: id,
      invoiceNumber: 'S-$id',
      storeId: 1,
      saleDate: day,
      total: 10,
      paidAmount: paid,
      createdAt: day,
    );
    final rows = [invoice(1, 4), invoice(2, 12)];
    expect(rows.matchingInvoices(' s-1 ').single.id, 1);
    expect(rows.invoiced, 20);
    expect(rows.paid, 16);
    expect(rows.outstanding, 6);
  });
  test('Only confirmed returns enter totals', () {
    final rows = [row(1, 'draft'), row(2, 'confirmed'), row(3, 'cancelled')];
    expect(rows.counts, (confirmed: 1, drafts: 1, total: 10.0, remaining: 4.0));
    expect(rows.matchingReturns(' ret-2 ', 'all').single.id, 2);
    expect(rows.matchingReturns('3', 'draft'), isEmpty);
  });
  test('Cash needs a shift, a valid amount and a confirmed return', () {
    final input = RefundInput(row(2, 'confirmed'));
    expect(() => input.value, throwsStateError);
    input.shift = '3';
    input.amount = '٣٫٥٠٠';
    expect(input.value, 3.5);
    for (final bad in ['0', '-1', '4.001', '0.0001', 'NaN']) {
      input.amount = bad;
      expect(input.amountError, isNotNull);
    }
    input.amount = '4';
    input.method = 'card';
    expect(input.shiftId, isNull);
    expect(input.value, 4);
    expect(RefundInput(row(1, 'draft')).amountError, isNotNull);
  });
  test('A return cannot exceed remaining units or split a piece', () {
    const line = ReturnLinePlan(
      id: 1,
      name: 'A',
      unit: 'pc',
      factor: 1,
      sold: 3,
      previousBase: 1,
      price: 1,
      net: 3000,
      tax: 0,
      previousNet: 1000,
      previousTax: 0,
      pieces: true,
    );
    expect(line.quantityError('2'), isNull);
    expect(line.quantityError('2.5'), isNotNull);
    expect(line.quantityError('0.5'), isNotNull);
    expect(line.step(2, 1), isNull);
    expect(line.step(1, -1), isNull);
  });
}
