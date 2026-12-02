
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/pos_held_sale_details.dart';
import 'pos_held_sale_model.dart';
import 'pos_held_sale_item_model.dart';

part 'pos_held_sale_details_model.freezed.dart';

@freezed
abstract class PosHeldSaleDetailsModel
    with _$PosHeldSaleDetailsModel {
  const PosHeldSaleDetailsModel._();

  const factory PosHeldSaleDetailsModel({
    required PosHeldSaleModel sale,
    required List<PosHeldSaleItemModel> items,
  }) = _PosHeldSaleDetailsModel;

  PosHeldSaleDetails toEntity() {
    return PosHeldSaleDetails(
      sale: sale.toEntity(),
      items: items.map((item) => item.toEntity()).toList(),
    );
  }
}
