
import 'package:freezed_annotation/freezed_annotation.dart';

part 'number_sequence_model.freezed.dart';

@freezed
abstract class NumberSequenceModel with _$NumberSequenceModel {
  const factory NumberSequenceModel({
    required int id,
    required String sequenceKey,
    required String name,
    String? prefix,
    String? suffix,
    required int currentValue,
    required int paddingLength,
    required int startValue,
    required int incrementBy,
    required bool isActive,
    DateTime? lastGeneratedAt,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _NumberSequenceModel;
}