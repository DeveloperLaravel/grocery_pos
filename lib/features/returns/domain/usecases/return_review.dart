import '../entities/return_entity.dart';

typedef ReturnCounts = ({
  int confirmed,
  int drafts,
  double total,
  double remaining,
});

extension ReturnReview on List<ReturnEntity> {
  List<ReturnEntity> matchingReturns(String input, String status) {
    final q = input.trim().toLowerCase();
    return where(
      (row) =>
          (status == 'all' || row.status == status) &&
          (row.returnNumber.toLowerCase().contains(q) ||
              row.saleId.toString() == q),
    ).toList();
  }

  ReturnCounts get counts {
    int confirmed = 0, drafts = 0, total = 0, remaining = 0;
    for (final row in this) {
      if (row.isDraft) drafts++;
      if (!row.isConfirmed) continue;
      confirmed++;
      total += (row.totalAmount * 1000).round();
      remaining += (row.remainingRefundAmount * 1000).round();
    }
    return (
      confirmed: confirmed,
      drafts: drafts,
      total: total / 1000,
      remaining: remaining / 1000,
    );
  }
}
