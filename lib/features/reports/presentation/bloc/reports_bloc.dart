import '../../domain/entities/report_period.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import '../../domain/usecases/get_daily_sales_report.dart';
import '../../domain/usecases/get_sales_report.dart';
import '../../domain/usecases/get_top_products_report.dart';
import '../../domain/entities/daily_sales_report_entity.dart';
import '../../domain/entities/top_product_report_entity.dart';
import '../../domain/entities/sales_report.dart';

part 'reports_bloc.freezed.dart';

@freezed
abstract class ReportsEvent with _$ReportsEvent {
  const factory ReportsEvent.load(DateTime start, DateTime end) = LoadReports;
}

@freezed
abstract class ReportsState with _$ReportsState {
  const factory ReportsState({
    @Default(false) bool loading,
    DateTime? start,
    DateTime? end,
    SalesReportEntity? summary,
    @Default(<DailySalesReportEntity>[]) List<DailySalesReportEntity> days,
    @Default(<TopProductReportEntity>[]) List<TopProductReportEntity> products,
    String? error,
  }) = _ReportsState;
}

@injectable
class ReportsBloc extends Bloc<ReportsEvent, ReportsState> {
  ReportsBloc(
    GetSalesReport summary,
    GetDailySalesReport daily,
    GetTopProductsReport products,
  ) : super(const ReportsState()) {
    on<ReportsEvent>((event, emit) async {
      if (state.loading) return;
      emit(state.copyWith(loading: true, error: null));
      try {
        final period = ReportPeriod(event.start, event.end);
        final from = period.start;
        final to = period.end;
        final totals = await summary(startDate: from, endDate: to).run();
        if (emit.isDone) return;
        final report = totals.getOrElse((e) => throw e);
        final days = await daily(startDate: from, endDate: to).run();
        if (emit.isDone) return;
        final dailyRows = days.getOrElse((e) => throw e);
        final top = await products(startDate: from, endDate: to).run();
        if (emit.isDone) return;
        emit(
          ReportsState(
            start: from,
            end: to,
            summary: report,
            days: dailyRows,
            products: top.getOrElse((e) => throw e),
          ),
        );
      } catch (_) {
        if (!emit.isDone) {
          emit(
            state.copyWith(
              loading: false,
              error: 'تعذر تحديث التقرير. أعد اختيار الفترة.',
            ),
          );
        }
      }
    });
  }
}
