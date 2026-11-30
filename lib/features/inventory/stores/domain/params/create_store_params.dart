
import 'package:freezed_annotation/freezed_annotation.dart';

part 'create_store_params.freezed.dart';

@freezed
abstract class CreateStoreParams with _$CreateStoreParams {
  const factory CreateStoreParams({
    String? storeCode,
    required String name,
    String? description,
    String? phone,
    String? email,
    String? address,
    String? city,
    @Default(false) bool isMain,
    @Default(true) bool isActive,
    String? notes,
  }) = _CreateStoreParams;
}
