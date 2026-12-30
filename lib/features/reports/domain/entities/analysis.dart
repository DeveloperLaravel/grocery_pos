import 'report_period.dart';

enum PeriodChoice { day, week, month, year }

enum AnalysisKind {
  sales,
  profit,
  expenses,
  products,
  cashiers,
  customers,
  suppliers,
  trial,
  customerStatement,
  supplierStatement,
}

enum ReportFormat { pdf, xlsx }

typedef ReportRow = List<Object>;
typedef Party = ({int id, String name});
typedef SourceInvoice = ({String number, int amount});

class Analysis {
  final String title, note;
  final List<String> columns;
  final List<ReportRow> rows;
  final List<({String day, int sales, int profit})> trend;
  const Analysis(
    this.title,
    this.note,
    this.columns,
    this.rows, {
    this.trend = const [],
  });
}

class AnalysisRequest {
  final ReportPeriod period;
  final AnalysisKind kind;
  final Party? party;
  const AnalysisRequest(this.period, this.kind, [this.party]);
  bool get supplier =>
      kind == AnalysisKind.suppliers || kind == AnalysisKind.supplierStatement;
  bool get statement =>
      kind == AnalysisKind.supplierStatement ||
      kind == AnalysisKind.customerStatement;
}

typedef Measure = ({
  String key,
  String label,
  String detail,
  int a,
  int b,
  int c,
});
