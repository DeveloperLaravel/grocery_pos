import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../domain/usecases/get_sales_history.dart';

typedef HistoryState = ({DateTime day, List<double> values, bool failed});
@injectable
class HistoryCubit extends Cubit<HistoryState?> {
  final GetSalesHistory readHistory;
  HistoryCubit(this.readHistory) : super(null);
  int _request = 0;

  Future<void> refresh() async {
    final request = ++_request;
    final day = DateTime.now();
    try {
      final values = await readHistory(day);
      if (!isClosed && request == _request) {
        emit((day: day, values: values, failed: false));
      }
    } catch (_) {
      if (!isClosed && request == _request) {
        emit((day: day, values: const <double>[], failed: true));
      }
    }
  }
}
