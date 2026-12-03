
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/product_unit.dart';

part 'product_units_event.freezed.dart';

@freezed
sealed class ProductUnitsEvent with _$ProductUnitsEvent {
  // Load
  const factory ProductUnitsEvent.load({
    required int productId,
  }) = LoadProductUnits;

  // Watch
  const factory ProductUnitsEvent.watch({
    required int productId,
  }) = WatchProductUnitsEvent;

  const factory ProductUnitsEvent.stopWatching() =
      StopWatchingProductUnits;

  // Internal stream events
  const factory ProductUnitsEvent.unitsReceived(
    List<ProductUnit> units,
  ) = ProductUnitsReceived;

  const factory ProductUnitsEvent.watchFailed(
    String message,
  ) = ProductUnitsWatchFailed;

  // Get by ID
  const factory ProductUnitsEvent.getById({
    required int id,
  }) = GetProductUnitByIdEvent;

  // Insert
  const factory ProductUnitsEvent.insert({
    required ProductUnit unit,
  }) = InsertProductUnitEvent;

  // Update
  const factory ProductUnitsEvent.update({
    required ProductUnit unit,
  }) = UpdateProductUnitEvent;

  // Set base unit
  const factory ProductUnitsEvent.setBase({
    required int productId,
    required int unitId,
  }) = SetBaseProductUnitEvent;

  // Set default unit
  const factory ProductUnitsEvent.setDefault({
    required int productId,
    required int unitId,
  }) = SetDefaultProductUnitEvent;

  // Delete
  const factory ProductUnitsEvent.delete({
    required int id,
  }) = DeleteProductUnitEvent;

  // Toggle
  const factory ProductUnitsEvent.toggle({
    required int id,
    required bool isActive,
  }) = ToggleProductUnitEvent;

  // Clear messages
  const factory ProductUnitsEvent.clearMessages() =
      ClearProductUnitsMessages;
}
