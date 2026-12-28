import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/product_barcode.dart';

part 'product_barcodes_event.freezed.dart';

@freezed
sealed class ProductBarcodesEvent with _$ProductBarcodesEvent {
  // تحميل الباركودات
  const factory ProductBarcodesEvent.filter(String query) = FilterBarcodeList;
  const factory ProductBarcodesEvent.load({
    required int productId,
  }) = LoadProductBarcodes;

  // مراقبة الباركودات
  const factory ProductBarcodesEvent.watch({
    required int productId,
  }) = WatchProductBarcodes;

  // البحث عن باركود
  const factory ProductBarcodesEvent.getBarcode({
    required String barcode,
  }) = GetBarcode;

  // إضافة باركود
  const factory ProductBarcodesEvent.insert({
    required ProductBarcode barcode,
  }) = InsertProductBarcode;
  const factory ProductBarcodesEvent.dataChanged({
    required List<ProductBarcode> barcodes,
  }) = ProductBarcodesDataChanged;
  // تعديل باركود
  const factory ProductBarcodesEvent.update({
    required ProductBarcode barcode,
  }) = UpdateProductBarcode;

  // حذف باركود
  const factory ProductBarcodesEvent.delete({
    required int id,
  }) = DeleteProductBarcode;

  // تعيين باركود افتراضي
  const factory ProductBarcodesEvent.setDefault({
    required int productId,
    required int barcodeId,
  }) = SetDefaultBarcode;

  // تفعيل أو تعطيل
  const factory ProductBarcodesEvent.toggle({
    required int id,
    required bool isActive,
  }) = ToggleProductBarcode;
  const factory ProductBarcodesEvent.watchError({
    required String message,
  }) = ProductBarcodesWatchError;
  // مسح نتيجة البحث
  const factory ProductBarcodesEvent.clearSelectedBarcode() =
      ClearSelectedBarcode;
}
