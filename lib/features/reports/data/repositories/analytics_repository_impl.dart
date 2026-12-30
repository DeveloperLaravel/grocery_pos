import 'package:injectable/injectable.dart';
import '../../domain/entities/analysis.dart';
import '../../domain/repositories/analytics_repository.dart';
import '../datasources/analytics_source.dart';
import '../datasources/report_files.dart';
import '../mappers/analysis_mapper.dart';
import '../models/analysis_record.dart';

@LazySingleton(as: AnalyticsRepository)
class AnalyticsRepositoryImpl implements AnalyticsRepository {
  final AnalyticsSource source;
  AnalyticsRepositoryImpl(this.source);
  @override
  Future<List<Measure>> read(AnalysisRequest request) async =>
      (await source.read(
        request,
      )).map((row) => mapRecord(request.kind, row)).toList();
  @override
  Future<SourceInvoice?> invoice(int entry) async {
    final row = await source.invoice(entry);
    return row == null ? null : (number: row.s('num'), amount: row.n('amount'));
  }

  @override
  Future<String?> export(Analysis report, ReportFormat format) =>
      ReportFiles.save(report, format);
}
