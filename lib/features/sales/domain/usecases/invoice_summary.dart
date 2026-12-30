import '../entities/sale.dart';

extension InvoiceSummary on List<Sale> {
  List<Sale> matchingInvoices(String input) {
    final query = input.trim().toLowerCase();
    if (query.isEmpty) return this;
    return where(
      (sale) => sale.invoiceNumber.toLowerCase().contains(query),
    ).toList();
  }

  double get invoiced => fold<double>(0, (sum, row) => sum + row.total);
  double get paid => fold<double>(0, (sum, row) => sum + row.paidAmount);
  double get outstanding => fold<double>(0, (sum, row) {
    final due = row.total - row.paidAmount;
    return sum + (due > 0 ? due : 0);
  });
}
