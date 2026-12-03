import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/product_image.dart';

part 'product_images_event.freezed.dart';

@freezed
sealed class ProductImagesEvent with _$ProductImagesEvent {
  // تحميل الصور
  const factory ProductImagesEvent.load({
    required int productId,
  }) = LoadProductImages;

  // مراقبة الصور
  const factory ProductImagesEvent.watch({
    required int productId,
  }) = WatchProductImagesEvent;

  // استقبال تحديثات Stream
  const factory ProductImagesEvent.imagesUpdated({
    required List<ProductImage> images,
  }) = ProductImagesUpdated;

  // إضافة صورة
  const factory ProductImagesEvent.insert({
    required ProductImage image,
  }) = InsertProductImageEvent;

  // تحديث صورة
  const factory ProductImagesEvent.update({
    required ProductImage image,
  }) = UpdateProductImageEvent;

  // تعيين صورة رئيسية
  const factory ProductImagesEvent.setPrimary({
    required int productId,
    required int imageId,
  }) = SetPrimaryProductImageEvent;

  // حذف صورة
  const factory ProductImagesEvent.delete({
    required int id,
  }) = DeleteProductImageEvent;

  // إيقاف المراقبة
  const factory ProductImagesEvent.stopWatching() = StopWatchingProductImages;
}
