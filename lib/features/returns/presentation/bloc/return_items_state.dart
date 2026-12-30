import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/return_item_entity.dart';

part 'return_items_state.freezed.dart';

@freezed
abstract class ReturnItemsState with _$ReturnItemsState {
  const factory ReturnItemsState({
    @Default([]) List<ReturnItemEntity> items,
    ReturnItemEntity? selectedItem,
    @Default(false) bool isLoading,
    @Default(false) bool isSaving,
    @Default(false) bool isDeleting,
    @Default(false) bool isProcessing,
    @Default(0) int itemsCount,
    @Default(0.0) double totalQuantity,
    @Default(0.0) double totalBaseQuantity,
    @Default(0.0) double totalAmount,
    @Default(0.0) double previouslyReturnedQuantity,
    @Default(0.0) double availableQuantity,
    String? errorMessage,
    String? successMessage,
  }) = _ReturnItemsState;
}

extension ReturnRows on ReturnItemsState {
  List<ReturnItemEntity> forReturn(int id) =>
      items.where((row) => row.returnId == id).toList();
}
