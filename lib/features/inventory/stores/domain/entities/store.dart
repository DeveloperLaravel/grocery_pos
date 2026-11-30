
import 'package:freezed_annotation/freezed_annotation.dart';

part 'store.freezed.dart';

@freezed
abstract class Store with _$Store {
  const factory Store({
    int? id,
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
  }) = _Store;
}
