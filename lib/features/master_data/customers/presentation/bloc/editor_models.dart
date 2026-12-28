import 'package:freezed_annotation/freezed_annotation.dart';
part 'editor_models.freezed.dart';

@freezed
abstract class SaveCustomerProfile with _$SaveCustomerProfile {
  const factory SaveCustomerProfile({
    int? id,
    required String name,
    required String phone,
    required bool credit,
    required String limit,
  }) = _SaveCustomerProfile;
}

@freezed
abstract class CustomerEditorState with _$CustomerEditorState {
  const factory CustomerEditorState({
    @Default(false) bool busy,
    String? error,
    int? savedId,
  }) = _CustomerEditorState;
}
