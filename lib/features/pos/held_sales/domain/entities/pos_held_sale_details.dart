
import 'package:freezed_annotation/freezed_annotation.dart';

import 'pos_held_sale.dart';
import 'pos_held_sale_item.dart';

part 'pos_held_sale_details.freezed.dart';

@freezed
abstract class PosHeldSaleDetails with _$PosHeldSaleDetails {
  const factory PosHeldSaleDetails({
    required PosHeldSale sale,
    required List<PosHeldSaleItem> items,
  }) = _PosHeldSaleDetails;
}
