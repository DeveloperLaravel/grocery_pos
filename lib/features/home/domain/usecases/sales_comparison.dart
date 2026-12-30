({List<double> trend, double? delta}) compareSales(List<double> history, num today) {
  final yesterday = history.length < 2 ? 0.0 : history[history.length - 2];
  return (
    trend: history.length < 7 ? const <double>[] : history.sublist(history.length - 7),
    delta: yesterday > 0 ? (today / yesterday - 1) * 100 : null,
  );
}
