import 'reports_local_datasource.dart';
import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';
import 'package:grocery_pos/core/database/app_database.dart';
import '../../domain/entities/analysis.dart';
import '../models/analysis_record.dart';

@lazySingleton
class AnalyticsSource {
  final AppDatabase db;
  final ReportsLocalDataSource summaries;
  AnalyticsSource(this.db, this.summaries);
  Future<AnalysisRecord?> invoice(int id) async {
    final row = await db
        .customSelect(
          '''SELECT s.invoice_number num,round(s.total*1000) amount
 FROM journal_entries j LEFT JOIN returns r ON j.source_type='return' AND j.source_id=r.id
 JOIN sales s ON s.id=CASE WHEN j.source_type='sale' THEN j.source_id ELSE r.sale_id END
 WHERE j.id=?''',
          variables: [Variable<int>(id)],
        )
        .getSingleOrNull();
    return row?.data;
  }

  Future<List<AnalysisRecord>> read(
    AnalysisRequest request,
  ) => db.transaction(() async {
    final start = request.period.start;
    final d = request.period.end;
    final end = DateTime(d.year, d.month, d.day + 1);
    final bounds = [Variable<DateTime>(start), Variable<DateTime>(end)];
    Future<List<AnalysisRecord>> query(
      String sql, [
      List<Variable>? vars,
    ]) async => (await db.customSelect(sql, variables: vars ?? bounds).get())
        .map((row) => row.data)
        .toList();
    switch (request.kind) {
      case AnalysisKind.sales:
        final report = await summaries.getSalesReport(
          startDate: start,
          endDate: d,
        );
        return [
          {
            'count': report.salesCount,
            'sales': (report.salesTotal * 1000).round(),
            'returns': (report.returnsTotal * 1000).round(),
            'net': (report.netSales * 1000).round(),
          },
        ];
      case AnalysisKind.profit:
        return query(
          '''SELECT day,sum(revenue) revenue,sum(cost) cost,sum(spent) spent FROM (
 SELECT date(j.entry_date,'unixepoch','localtime') day,
 CASE WHEN a.code='POS-SALES' THEN l.credit_amount-l.debit_amount ELSE 0 END revenue,
 CASE WHEN a.code='POS-COGS' THEN l.debit_amount-l.credit_amount ELSE 0 END cost,0 spent
 FROM journal_entries j JOIN journal_entry_lines l ON l.journal_entry_id=j.id
 JOIN accounts a ON l.account_id=a.id WHERE j.status IN ('posted','reversed') AND a.code IN ('POS-SALES','POS-COGS')
 AND j.entry_date>=? AND j.entry_date<?
 UNION ALL SELECT date(expense_date,'unixepoch','localtime'),0,0,round(total_amount*1000)
 FROM expenses WHERE status='paid' AND expense_date>=? AND expense_date<?)
 GROUP BY day ORDER BY day''',
          [...bounds, ...bounds],
        );
      case AnalysisKind.expenses:
        return query(
          '''SELECT date(expense_date,'unixepoch','localtime') day,expense_number num,title,round(total_amount*1000) amount
 FROM expenses WHERE status='paid' AND expense_date>=? AND expense_date<? ORDER BY expense_date,id''',
        );
      case AnalysisKind.trial:
        return query(
          '''SELECT a.code,a.name,sum(l.debit_amount) debit,sum(l.credit_amount) credit
 FROM journal_entries j JOIN journal_entry_lines l ON l.journal_entry_id=j.id JOIN accounts a ON l.account_id=a.id
 WHERE j.status IN ('posted','reversed') AND j.entry_date>=? AND j.entry_date<? GROUP BY a.id ORDER BY a.code''',
        );
      case AnalysisKind.cashiers:
        return query(
          '''WITH linked AS (
 SELECT reference_id sid,CASE WHEN count(DISTINCT shift_id)=1 THEN min(shift_id) END shift
 FROM cash_movements WHERE status='completed' AND reference_type='sale' AND movement_type='sale' GROUP BY reference_id)
 SELECT c.cashier_id cashier,count(*) invoices,sum(round(s.total*1000)) amount
 FROM sales s LEFT JOIN linked m ON m.sid=s.id LEFT JOIN cashier_shifts c ON c.id=coalesce(m.shift,
 CASE WHEN m.sid IS NULL AND s.invoice_number GLOB 'S-[0-9]*-[0-9]*' AND s.invoice_number=printf('S-%d-%d',cast(substr(s.invoice_number,3) AS integer),cast(substr(s.invoice_number,3+instr(substr(s.invoice_number,3),'-')) AS integer)) THEN cast(substr(s.invoice_number,3) AS integer) END)
 WHERE s.status IN ('completed','returned','partially_returned') AND s.sale_date>=? AND s.sale_date<? GROUP BY c.cashier_id ORDER BY amount DESC''',
        );
      case AnalysisKind.customers:
      case AnalysisKind.suppliers:
        final table = request.supplier ? 'suppliers' : 'customers';
        return query(
          'SELECT id,name,round(current_balance*1000) balance FROM $table ORDER BY current_balance DESC,name',
          [],
        );
      case AnalysisKind.customerStatement:
      case AnalysisKind.supplierStatement:
        final key = request.supplier ? 'supplier' : 'customer';
        final id = request.party!.id;
        return query(
          """SELECT date(transaction_date,'unixepoch','localtime') day,transaction_number num,description,status,debit_amount debit,credit_amount credit
 FROM ${key}_transactions WHERE ${key}_id=? AND transaction_date>=? AND transaction_date<? ORDER BY transaction_date,id""",
          [Variable<int>(id), ...bounds],
        );
      case AnalysisKind.products:
        final s = db.sales;
        final i = db.saleItems;
        final joined =
            await (db.select(s).join([innerJoin(i, i.saleId.equalsExp(s.id))])
                  ..where(
                    s.saleDate.isBiggerOrEqualValue(start) &
                        s.saleDate.isSmallerThanValue(end) &
                        s.status.isIn([
                          'completed',
                          'returned',
                          'partially_returned',
                        ]),
                  ))
                .get();
        final groups = <int, List<SaleItemDb>>{};
        final invoices = <int, SaleDb>{};
        for (final pair in joined) {
          final sale = pair.readTable(s);
          invoices[sale.id] = sale;
          (groups[sale.id] ??= []).add(pair.readTable(i));
        }
        final result = await query(
          """SELECT i.product_id id,i.product_name name,-round((i.total_amount-i.tax_amount)*1000) revenue,
 CASE WHEN i.added_to_stock=1 THEN -round(coalesce(m.total_cost,i.quantity*l.cost_price,0)*1000) ELSE 0 END cost
 FROM returns r JOIN return_items i ON i.return_id=r.id LEFT JOIN sale_items l ON l.id=i.sale_item_id
 LEFT JOIN stock_movements m ON m.movement_number='RETURN-'||r.id||'-'||i.id
 WHERE r.status='confirmed' AND coalesce(r.confirmed_at,r.created_at)>=? AND coalesce(r.confirmed_at,r.created_at)<?""",
        );
        for (final group in groups.entries) {
          final allocation = db.salesDao.allocatedLines(
            invoices[group.key]!,
            group.value,
          );
          for (final line in group.value) {
            final share = allocation[line.id]!;
            result.add({
              'id': line.productId,
              'name': line.productName,
              'revenue': share.total - share.tax,
              'cost': (line.quantity * line.costPrice * 1000).round(),
            });
          }
        }
        return result;
    }
  });
}
