
import 'package:freezed_annotation/freezed_annotation.dart';

part 'number_sequence.freezed.dart';

@freezed
abstract class NumberSequence with _$NumberSequence {
  const factory NumberSequence({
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
  }) = _NumberSequence;
}