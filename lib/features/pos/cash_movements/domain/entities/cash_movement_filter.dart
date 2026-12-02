final class CashMovementFilter {
  final int? shiftId;
  final int? registerId;
  final String? movementType;
  final String? status;
  final DateTime? from;
  final DateTime? to;

  const CashMovementFilter({
    this.shiftId,
    this.registerId,
    this.movementType,
    this.status,
    this.from,
    this.to,
  });

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is CashMovementFilter &&
            other.shiftId == shiftId &&
            other.registerId == registerId &&
            other.movementType == movementType &&
            other.status == status &&
            other.from == from &&
            other.to == to;
  }

  @override
  int get hashCode => Object.hash(
        shiftId,
        registerId,
        movementType,
        status,
        from,
        to,
      );
}
