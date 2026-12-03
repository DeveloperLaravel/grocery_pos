
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/product_image.dart';

part 'product_images_state.freezed.dart';

@freezed
sealed class ProductImagesState with _$ProductImagesState {
  const factory ProductImagesState.initial() = ProductImagesInitial;

  const factory ProductImagesState.loading({
    required int productId,
  }) = ProductImagesLoading;

  const factory ProductImagesState.loaded({
    required int productId,
    required List<ProductImage> images,
    @Default(false) bool isWatching,
    @Default(false) bool isProcessing,
  }) = ProductImagesLoaded;

  const factory ProductImagesState.error({
    required String message,
    @Default([]) List<ProductImage> images,
    int? productId,
  }) = ProductImagesError;

  const factory ProductImagesState.processing({
    required int productId,
    required List<ProductImage> images,
    required String operation,
  }) = ProductImagesProcessing;
}
