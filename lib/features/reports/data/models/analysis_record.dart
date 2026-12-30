typedef AnalysisRecord = Map<String, dynamic>;

extension RecordFields on AnalysisRecord {
  int n(String key) => (this[key] as num).round();
  String s(String key) => this[key]?.toString() ?? '—';
}
