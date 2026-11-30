
import 'package:freezed_annotation/freezed_annotation.dart';

part 'update_store_params.freezed.dart';

@freezed
abstract class UpdateStoreParams with _$UpdateStoreParams {
  const factory UpdateStoreParams({
    required int id,
    String? storeCode,
    required String name,
    String? description,
    String? phone,
    String? email,
    String? address,
    String? city,
    required bool isMain,
    required bool isActive,
    String? notes,
  }) = _UpdateStoreParams;
}
