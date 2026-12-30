import '../../domain/entities/analysis.dart';
import '../models/analysis_record.dart';

Measure mapRecord(AnalysisKind kind, AnalysisRecord row) {
  Measure item(
    String key,
    String label,
    int a, [
    int b = 0,
    int c = 0,
    String detail = '',
  ]) => (key: key, label: label, detail: detail, a: a, b: b, c: c);
  return switch (kind) {
    AnalysisKind.sales => item(
      row.s('count'),
      '',
      row.n('sales'),
      row.n('returns'),
      row.n('net'),
    ),
    AnalysisKind.profit => item(
      row.s('day'),
      '',
      row.n('revenue'),
      row.n('cost'),
      row.n('spent'),
    ),
    AnalysisKind.expenses => item(
      row.s('day'),
      row.s('title'),
      row.n('amount'),
      0,
      0,
      row.s('num'),
    ),
    AnalysisKind.cashiers => item(
      row['cashier'] == null ? 'غير محدد' : row.s('cashier'),
      '',
      row.n('amount'),
      row.n('invoices'),
    ),
    AnalysisKind.products => item(
      row.s('id'),
      row.s('name'),
      row.n('revenue'),
      row.n('cost'),
    ),
    AnalysisKind.trial => item(
      row.s('code'),
      row.s('name'),
      row.n('debit'),
      row.n('credit'),
    ),
    AnalysisKind.customers || AnalysisKind.suppliers => item(
      row.s('id'),
      row.s('name'),
      row.n('balance'),
    ),
    _ => item(
      row.s('day'),
      row.s('num'),
      row.n('debit'),
      row.n('credit'),
      0,
      row.s('status') == 'reversed' ? 'معكوس' : row.s('description'),
    ),
  };
}
