import '../entities/analysis.dart';

abstract interface class AnalyticsRepository {
  Future<List<Measure>> read(AnalysisRequest request);
  Future<SourceInvoice?> invoice(int entry);
  Future<String?> export(Analysis report, ReportFormat format);
}
