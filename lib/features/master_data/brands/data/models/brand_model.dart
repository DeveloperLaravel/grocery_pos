
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/brand.dart';

part 'brand_model.freezed.dart';

@freezed
abstract class BrandModel with _$BrandModel implements Brand {
  const factory BrandModel({
    required int id,
    required String name,
    String? description,
    String? imagePath,
    @Default(true) bool isActive,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _BrandModel;
}
