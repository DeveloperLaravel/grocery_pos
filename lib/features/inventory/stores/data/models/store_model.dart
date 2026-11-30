
import 'package:freezed_annotation/freezed_annotation.dart';

part 'store_model.freezed.dart';

@freezed
abstract class StoreModel with _$StoreModel {
  const factory StoreModel({
    required int id,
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
    required DateTime createdAt,
    DateTime? updatedAt,
  }) = _StoreModel;
}
