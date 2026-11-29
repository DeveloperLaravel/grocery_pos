
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/product_barcode.dart';

part 'product_barcode_model.freezed.dart';

@freezed
abstract class ProductBarcodeModel
    with _$ProductBarcodeModel
    implements ProductBarcode {
  const factory ProductBarcodeModel({
    required int id,
    required int productId,
    int? productUnitId,
    required String barcode,
    @Default('internal') String barcodeType,
    String? source,
    @Default(false) bool isDefault,
    @Default(true) bool isActive,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _ProductBarcodeModel;
}