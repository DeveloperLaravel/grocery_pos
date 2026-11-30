import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../barcodes/domain/entities/product_barcode.dart';

part 'product_barcode_model.freezed.dart';
part 'product_barcode_model.g.dart';

@freezed
abstract class ProductBarcodeModel
    with _$ProductBarcodeModel
    implements ProductBarcode {
  const factory ProductBarcodeModel({
    @Default(0) int id,

    required int productId,

    int? productUnitId,

    required String barcode,

    @Default('internal')
    String barcodeType,

    String? source,

    @Default(false)
    bool isDefault,

    @Default(true)
    bool isActive,

    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _ProductBarcodeModel;

  factory ProductBarcodeModel.fromJson(Map<String, dynamic> json) =>
      _$ProductBarcodeModelFromJson(json);
}