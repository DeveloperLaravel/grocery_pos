import 'package:flutter_test/flutter_test.dart';
import 'package:grocery_pos/features/pos/cashier_shifts/domain/repositories/shift_directory.dart';
import 'package:grocery_pos/features/pos/cashier_shifts/domain/usecases/resolve_shift_desk.dart';

ShiftDesk desk(
  int id, {
  int store = 1,
  bool active = true,
  bool preferred = false,
}) => (
  registerId: id,
  register: 'R$id',
  terminalId: 2,
  terminal: 'T2',
  storeId: store,
  store: 'S$store',
  active: active,
  preferred: preferred,
  requireCount: true,
);

void main() {
  final resolveShiftDesk = ResolveShiftDesk();
  test('Select one default and allow explicit override', () {
    final rows = [
      desk(1),
      desk(2, preferred: true),
      desk(3, active: false, preferred: true),
    ];
    expect(resolveShiftDesk(rows).selected?.registerId, 2);
    expect(resolveShiftDesk(rows, registerId: 1).selected?.registerId, 1);
    expect(resolveShiftDesk(rows, registerId: 3).selected, isNull);
  });
  test('Ambiguous defaults require a deliberate selection', () {
    final rows = [desk(1, preferred: true), desk(2, preferred: true)];
    expect(resolveShiftDesk(rows).selected, isNull);
    expect(resolveShiftDesk(rows, registerId: 2).selected?.registerId, 2);
  });
  test('Never combine two stores or select a different device', () {
    expect(resolveShiftDesk([desk(1), desk(2, store: 3)]).boxes, isEmpty);
    expect(resolveShiftDesk([desk(1)], terminalId: 4).otherDevice, isTrue);
    expect(resolveShiftDesk([desk(1, active: false)]).device, isNull);
  });
}
