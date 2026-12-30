import 'package:injectable/injectable.dart';
import '../entities/analysis.dart';
import '../entities/report_period.dart';
import '../repositories/analytics_repository.dart';

@injectable
class BuildAnalysis {
  final AnalyticsRepository repo;
  BuildAnalysis(this.repo);
  Future<String?> save(Analysis report, ReportFormat format) =>
      repo.export(report, format);
  Future<SourceInvoice?> invoice(int id) => repo.invoice(id);
  static ReportPeriod range(DateTime now, PeriodChoice choice) {
    final d = DateTime(now.year, now.month, now.day);
    return ReportPeriod(switch (choice) {
      PeriodChoice.day => d,
      PeriodChoice.week => DateTime(d.year, d.month, d.day - d.weekday % 7),
      PeriodChoice.month => DateTime(d.year, d.month),
      PeriodChoice.year => DateTime(d.year),
    }, d);
  }

  Future<Analysis> call(AnalysisRequest request) async =>
      compose(request, await repo.read(request));
  static Analysis compose(AnalysisRequest request, List<Measure> data) {
    final a = data.fold<int>(0, (sum, e) => sum + e.a);
    final b = data.fold<int>(0, (sum, e) => sum + e.b);
    final c = data.fold<int>(0, (sum, e) => sum + e.c);
    String date(DateTime d) => d.toIso8601String().substring(0, 10);
    final period =
        '${date(request.period.start)} — ${date(request.period.end)}';
    Analysis table(
      String name,
      String info,
      List<String> cols,
      List<ReportRow> rows,
    ) => Analysis(name, '$period • $info', cols, rows);
    switch (request.kind) {
      case AnalysisKind.sales:
        return table(
          'ملخص المبيعات',
          'قيمة الفواتير والمرتجعات المعتمدة بالدينار',
          ['عدد الفواتير', 'قيمة الفواتير', 'المرتجعات', 'صافي المبيعات'],
          [
            for (final e in data)
              [int.parse(e.key), e.a / 1000, e.b / 1000, e.c / 1000],
          ],
        );
      case AnalysisKind.profit:
        return Analysis(
          'الأرباح والخسائر التشغيلية',
          '$period • الإيراد بعد المرتجعات ناقص تكلفة المبيعات والمصروفات المدفوعة حسب تاريخ المصروف. القيم بالدينار.',
          ['اليوم', 'الإيراد', 'التكلفة', 'المصروف', 'النتيجة'],
          [
            for (final e in data)
              [
                e.key,
                e.a / 1000,
                e.b / 1000,
                e.c / 1000,
                (e.a - e.b - e.c) / 1000,
              ],
            ['الإجمالي', a / 1000, b / 1000, c / 1000, (a - b - c) / 1000],
          ],
          trend: [
            for (final e in data)
              (day: e.key, sales: e.a, profit: e.a - e.b - e.c),
          ],
        );
      case AnalysisKind.expenses:
        return table(
          'المصروفات',
          'المدفوعة فقط • د.ل',
          ['التاريخ', 'رقم المصروف', 'البيان', 'المبلغ'],
          [
            for (final e in data) [e.key, e.detail, e.label, e.a / 1000],
            ['الإجمالي', '', '', a / 1000],
          ],
        );
      case AnalysisKind.products:
        final sums = <String, Measure>{};
        for (final e in data) {
          final old = sums[e.key];
          sums[e.key] = (
            key: e.key,
            label: e.label,
            detail: '',
            a: e.a + (old?.a ?? 0),
            b: e.b + (old?.b ?? 0),
            c: 0,
          );
        }
        final rows = sums.values.toList()
          ..sort((x, y) => (y.a - y.b).compareTo(x.a - x.b));
        return table(
          'أرباح المنتجات',
          'بعد الخصم والمرتجع وقبل مصاريف التشغيل، دون ضريبة البيع. تُسترد تكلفة المرتجع المعاد للمخزون فقط. د.ل',
          ['الرقم', 'المنتج', 'الإيراد', 'التكلفة', 'مجمل الربح'],
          [
            for (final e in rows)
              [e.key, e.label, e.a / 1000, e.b / 1000, (e.a - e.b) / 1000],
            ['الإجمالي', '', a / 1000, b / 1000, (a - b) / 1000],
          ],
        );
      case AnalysisKind.cashiers:
        return table(
          'مبيعات الكاشير',
          'قبل المرتجعات • حسب حركة البيع أو رقم الوردية في الفاتورة • د.ل',
          ['رقم الكاشير', 'الفواتير', 'المبيعات'],
          [
            for (final e in data) [e.key, e.b, e.a / 1000],
            ['الإجمالي', b, a / 1000],
          ],
        );
      case AnalysisKind.trial:
        return table(
          'ميزان مراجعة الحركة',
          'حركة الفترة فقط دون افتتاحي • ${a == b ? "متوازن" : "غير متوازن"} • د.ل',
          ['الرمز', 'الحساب', 'مدين', 'دائن', 'صافي مدين', 'صافي دائن'],
          [
            for (final e in data)
              [
                e.key,
                e.label,
                e.a / 1000,
                e.b / 1000,
                e.a > e.b ? (e.a - e.b) / 1000 : 0,
                e.b > e.a ? (e.b - e.a) / 1000 : 0,
              ],
            [
              'الإجمالي',
              '',
              a / 1000,
              b / 1000,
              data.fold<int>(0, (v, e) => v + (e.a > e.b ? e.a - e.b : 0)) /
                  1000,
              data.fold<int>(0, (v, e) => v + (e.b > e.a ? e.b - e.a : 0)) /
                  1000,
            ],
          ],
        );
      case AnalysisKind.customers:
      case AnalysisKind.suppliers:
        return Analysis(
          request.supplier ? 'أرصدة الموردين' : 'أرصدة العملاء',
          'الأرصدة الحالية عند التحديث، مستقلة عن الفترة • الموجب ${request.supplier ? "علينا" : "لنا"} والسالب بالعكس. اختر صفًا لعرض كشف الفترة.',
          ['الرقم', 'الاسم', 'الرصيد د.ل'],
          [
            for (final e in data) [e.key, e.label, e.a / 1000],
          ],
        );
      case AnalysisKind.customerStatement:
      case AnalysisKind.supplierStatement:
        return table(
          'كشف حساب ${request.party!.name} • ${request.party!.id}',
          'حركات الفترة دون رصيد افتتاحي • يشمل القيد الأصلي والعكسي • د.ل',
          ['التاريخ', 'العملية', 'البيان', 'مدين', 'دائن'],
          [
            for (final e in data)
              [e.key, e.label, e.detail, e.a / 1000, e.b / 1000],
            ['الإجمالي', '', '', a / 1000, b / 1000],
          ],
        );
    }
  }
}
