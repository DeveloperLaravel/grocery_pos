import 'package:injectable/injectable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/save_profile.dart';
import 'editor_models.dart';

@injectable
class CustomerEditorBloc
    extends Bloc<SaveCustomerProfile, CustomerEditorState> {
  CustomerEditorBloc(SaveProfile save) : super(const CustomerEditorState()) {
    on<SaveCustomerProfile>((event, emit) async {
      if (state.busy || state.savedId != null) return;
      emit(const CustomerEditorState(busy: true));
      try {
        final id = await save(
          id: event.id,
          name: event.name,
          phone: event.phone,
          credit: event.credit,
          limit: event.limit,
        );
        emit(CustomerEditorState(savedId: id));
      } on FormatException catch (e) {
        emit(CustomerEditorState(error: e.message));
      } catch (_) {
        emit(
          const CustomerEditorState(error: 'تعذر الحفظ. راجع بيانات العميل.'),
        );
      }
    });
  }
}
