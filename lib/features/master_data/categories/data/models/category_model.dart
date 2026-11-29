
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/category.dart';

part 'category_model.freezed.dart';

@freezed
abstract class CategoryModel with _$CategoryModel implements Category {
  const factory CategoryModel({
    required int id,
    required String name,
    String? description,
    int? parentId,
    String? imagePath,
    @Default(true) bool isActive,
    @Default(0) int sortOrder,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _CategoryModel;
}
