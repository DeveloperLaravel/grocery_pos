
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/sale_tax.dart';


part 'sale_taxes_event.freezed.dart';

@freezed
sealed class SaleTaxesEvent with _$SaleTaxesEvent {
  // Load
  const factory SaleTaxesEvent.load(int saleId) = _Load;

  // Watch
  const factory SaleTaxesEvent.watch(int saleId) = _Watch;

  // Get by ID
  const factory SaleTaxesEvent.getById(int id) = _GetById;

  // Get by Product
  const factory SaleTaxesEvent.getByProduct(int productId) =
      _GetByProduct;

  // Get Total
  const factory SaleTaxesEvent.getTotal(int saleId) = _GetTotal;

  // Insert
  const factory SaleTaxesEvent.insert(SaleTax tax) = _Insert;

  // Insert Many
  const factory SaleTaxesEvent.insertMany(
    List<SaleTax> taxes,
  ) = _InsertMany;

  // Replace
  const factory SaleTaxesEvent.replace({
    required int saleId,
    required List<SaleTax> taxes,
  }) = _Replace;
const factory SaleTaxesEvent.watchUpdated(
  List<SaleTax> taxes,
) = _WatchUpdated;

const factory SaleTaxesEvent.watchError(
  String message,
) = _WatchError;
  // Delete
  const factory SaleTaxesEvent.deleteBySale(int saleId) =
      _DeleteBySale;

  // Clear
  const factory SaleTaxesEvent.clear() = _Clear;
}
