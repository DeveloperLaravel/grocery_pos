import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/tax.dart';

part 'tax_model.freezed.dart';
part 'tax_model.g.dart';

@freezed
abstract class TaxModel with _$TaxModel {
  const TaxModel._();

  const factory TaxModel({
    required int id,
    required String name,
    String? code,
    @Default('percentage') String taxType,
    required double rate,
    @Default(false) bool isInclusive,
    @Default(false) bool isCompound,
    @Default(false) bool isDefault,
    @Default(true) bool isActive,
    String? description,
    required DateTime createdAt,
    DateTime? updatedAt,
  }) = _TaxModel;

  factory TaxModel.fromJson(Map<String, dynamic> json) =>
      _$TaxModelFromJson(json);

  Tax toEntity() {
    return Tax(
      id: id,
      name: name,
      code: code,
      taxType: TaxType.values.firstWhere(
        (e) => e.name == taxType,
        orElse: () => TaxType.percentage,
      ),
      rate: rate,
      isInclusive: isInclusive,
      isCompound: isCompound,
      isDefault: isDefault,
      isActive: isActive,
      description: description,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}
