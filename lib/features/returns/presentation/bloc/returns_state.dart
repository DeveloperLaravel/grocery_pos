import '../../domain/usecases/return_review.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:grocery_pos/features/returns/domain/entities/return_entity.dart';

part 'returns_state.freezed.dart';

@freezed
abstract class ReturnsState with _$ReturnsState {
  const factory ReturnsState({
    @Default([]) List<ReturnEntity> returns,
    ReturnEntity? selectedReturn,
    @Default(false) bool isLoading,
    @Default(false) bool isSaving,
    @Default(false) bool isDeleting,
    @Default(false) bool isProcessing,
    @Default(0) int returnsCount,
    @Default(0.0) double totalReturnedAmount,
    String? errorMessage,
    String? successMessage,
  }) = _ReturnsState;
}

extension ReturnsDisplay on ReturnsState {
  List<ReturnEntity> visible(String input, String status) =>
      returns.matchingReturns(input, status);
  ReturnCounts get summary => returns.counts;
  bool get busy => isDeleting || isSaving || isProcessing;
}
