import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../domain/entities/analysis.dart';
import '../../domain/usecases/build_analysis.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/report_period.dart';

part 'analysis_bloc.freezed.dart';

sealed class AnalysisAction {}

class ReadAnalysis extends AnalysisAction {
  final AnalysisRequest request;
  ReadAnalysis(this.request);
}

class SaveAnalysis extends AnalysisAction {
  final ReportFormat format;
  SaveAnalysis(this.format);
}

@freezed
abstract class AnalysisState with _$AnalysisState {
  const factory AnalysisState(
    AnalysisRequest request, {
    @Default(false) bool busy,
    Analysis? result,
    String? message,
  }) = _AnalysisState;
}

@injectable
class AnalysisBloc extends Bloc<AnalysisAction, AnalysisState> {
  AnalysisBloc(BuildAnalysis build)
    : super(
        AnalysisState(
          AnalysisRequest(
            BuildAnalysis.range(DateTime.now(), PeriodChoice.day),
            AnalysisKind.profit,
          ),
        ),
      ) {
    on<AnalysisAction>((event, emit) async {
      if (state.busy) {
        return;
      }
      if (event is ReadAnalysis) {
        emit(AnalysisState(event.request, busy: true));
        try {
          final data = await build(event.request);
          emit(AnalysisState(event.request, result: data));
        } catch (_) {
          emit(
            AnalysisState(
              event.request,
              message: 'تعذّر تحميل التقرير. راجع البيانات وأعد المحاولة.',
            ),
          );
        }
      } else if (event is SaveAnalysis && state.result != null) {
        final r = state.result!;
        emit(AnalysisState(state.request, busy: true, result: r));
        try {
          final file = await build.save(r, event.format);
          emit(
            AnalysisState(
              state.request,
              result: r,
              message: file == null ? null : 'تم الحفظ في $file',
            ),
          );
        } catch (_) {
          emit(
            AnalysisState(
              state.request,
              result: r,
              message: 'تعذّر حفظ الملف. تحقق من الامتداد وموقع الحفظ.',
            ),
          );
        }
      }
    });
  }
  void quickPeriod(PeriodChoice period) =>
      change(period: BuildAnalysis.range(DateTime.now(), period));
  void change({AnalysisKind? kind, ReportPeriod? period, Party? party}) {
    final old = state.request;
    add(
      ReadAnalysis(
        AnalysisRequest(
          period ?? old.period,
          kind ?? old.kind,
          party ?? (kind == null ? old.party : null),
        ),
      ),
    );
  }

  void select(ReportRow row) {
    final r = state.request;
    change(
      kind: r.supplier
          ? AnalysisKind.supplierStatement
          : AnalysisKind.customerStatement,
      party: (id: int.parse(row.first.toString()), name: row[1].toString()),
    );
  }
}

@injectable
class InvoiceBloc extends Bloc<int, ({SourceInvoice? value, bool failed})> {
  InvoiceBloc(BuildAnalysis build) : super((value: null, failed: false)) {
    on<int>((id, emit) async {
      try {
        emit((value: await build.invoice(id), failed: false));
      } catch (_) {
        emit((value: null, failed: true));
      }
    });
  }
}
