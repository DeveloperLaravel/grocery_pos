import 'dart:convert';
import 'package:archive/archive.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:grocery_pos/features/reports/data/datasources/report_files.dart';
import 'package:grocery_pos/features/reports/domain/entities/analysis.dart';
import 'package:grocery_pos/features/reports/domain/usecases/build_analysis.dart';

void main() {
  final date = DateTime(2026, 12, 30, 9);
  final period = BuildAnalysis.range(date, PeriodChoice.week);
  Measure m(String key, int a, int b, [int c = 0]) =>
      (key: key, label: 'مادة', detail: '', a: a, b: b, c: c);
  Analysis report(AnalysisKind kind, List<Measure> lines) =>
      BuildAnalysis.compose(AnalysisRequest(period, kind), lines);
  test('Sunday through today', () {
    expect(period.start, DateTime(2026, 12, 27));
    expect(period.end, DateTime(2026, 12, 30));
  });
  test('Profit and chart agree including negative result', () {
    final data = report(AnalysisKind.profit, [m('day', 4000, 3750, 500)]);
    expect(data.trend.single.profit, -250);
    expect(data.rows.last.last, -0.25);
  });
  test('Return reduces sales and restores the returned cost once', () {
    final data = report(AnalysisKind.products, [
      m('5', 6000, 3750),
      m('5', -2000, -1250),
    ]);
    expect(data.rows.length, 2);
    expect(data.rows.first.last, 1.5);
    expect(data.rows.last.last, 1.5);
  });
  test('Trial balances opposite entries', () {
    final data = report(AnalysisKind.trial, [
      m('a', 6000, 2000),
      m('b', 0, 4000),
    ]);
    expect(data.rows.last.skip(2).toList(), [6, 6, 4, 4]);
  });
  test('Excel keeps labels as text and values numeric', () {
    final bytes = ReportFiles.xlsx(
      const Analysis(
        'تقرير',
        'وصف',
        ['اسم', 'مبلغ'],
        [
          ['=1&2', 1.25],
        ],
      ),
    );
    final sheet = ZipDecoder()
        .decodeBytes(bytes)
        .findFile('xl/worksheets/sheet1.xml')!;
    final xml = utf8.decode(sheet.content as List<int>);
    expect(xml, contains('<t>=1&amp;2</t>'));
    expect(xml, contains('<v>1.25</v>'));
    expect(xml, isNot(contains('<f>')));
  });
}
