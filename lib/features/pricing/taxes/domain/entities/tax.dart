import 'package:freezed_annotation/freezed_annotation.dart';

part 'tax.freezed.dart';

enum TaxType {
  percentage,
  fixed,
}

@freezed
abstract class Tax with _$Tax {
  const factory Tax({
    required int id,
    required String name,
    String? code,

    @Default(TaxType.percentage)
    TaxType taxType,

    required double rate,

    @Default(false)
    bool isInclusive,

    @Default(false)
    bool isCompound,

    @Default(false)
    bool isDefault,

    @Default(true)
    bool isActive,

    String? description,

    required DateTime createdAt,
    DateTime? updatedAt,
  }) = _Tax;
}