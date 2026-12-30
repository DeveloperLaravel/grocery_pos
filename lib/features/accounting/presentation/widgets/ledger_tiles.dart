import 'package:flutter/material.dart';
import '../../domain/entities/account.dart';
import '../../domain/entities/journal_entry.dart';
import '../../domain/entities/journal_entry_line.dart';
import '../../domain/entities/journal_review.dart';

String ledgerAmount(int units) {
  final digits = units.toString().replaceFirst('-', '').padLeft(4, '0');
  final point = digits.length - 3;
  return '${units < 0 ? '-' : ''}${digits.substring(0, point)}.${digits.substring(point)} د.ل';
}

class AccountTile extends StatelessWidget {
  final Account account;
  const AccountTile(this.account, {super.key});
  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Card(
      child: ListTile(
        leading: Icon(
          account.isGroup
              ? Icons.folder_outlined
              : Icons.account_balance_wallet_outlined,
          color: colors.primary,
        ),
        title: Text(account.name),
        subtitle: Wrap(
          spacing: 12,
          children: [
            Text(account.code, textDirection: TextDirection.ltr),
            Text(
              !account.isActive
                  ? 'غير نشط'
                  : account.isPostingAccount
                  ? 'متاح للترحيل'
                  : account.isGroup
                  ? 'تجميعي'
                  : 'غير متاح للترحيل',
            ),
          ],
        ),
      ),
    );
  }
}

class JournalTile extends StatelessWidget {
  final JournalEntry entry;
  final VoidCallback open;
  final ValueChanged<PostingAction> act;
  const JournalTile(
    this.entry, {
    super.key,
    required this.open,
    required this.act,
  });
  @override
  Widget build(BuildContext context) {
    final action = entry.availableAction;
    final status = switch (entry.status) {
      'draft' => 'مسودة',
      'posted' => 'مرحّل',
      'reversed' => 'معكوس',
      _ => entry.status,
    };
    return Card(
      child: ListTile(
        onTap: open,
        title: Text(entry.description),
        subtitle: Wrap(
          spacing: 12,
          runSpacing: 4,
          children: [
            Text(entry.entryNumber, textDirection: TextDirection.ltr),
            Text(
              status,
              style: TextStyle(color: Theme.of(context).colorScheme.primary),
            ),
            Text(ledgerAmount(entry.totalDebit)),
          ],
        ),
        trailing: action == null
            ? const Icon(Icons.chevron_left)
            : TextButton(
                onPressed: () => act(action),
                child: Text(action == PostingAction.reverse ? 'عكس' : 'اعتماد'),
              ),
      ),
    );
  }
}

class ReviewTile extends StatelessWidget {
  final JournalReview review;
  const ReviewTile(this.review, {super.key});
  @override
  Widget build(BuildContext context) {
    final c = Theme.of(context).colorScheme;
    return Card(
      color: review.balanced ? c.primaryContainer : c.errorContainer,
      child: ListTile(
        textColor: review.balanced ? c.onPrimaryContainer : c.onErrorContainer,
        title: Text(review.balanced ? 'متوازن' : 'غير مكتمل أو غير متوازن'),
        subtitle: Wrap(
          spacing: 18,
          children: [
            Text('مدين ${ledgerAmount(review.debit)}'),
            Text('دائن ${ledgerAmount(review.credit)}'),
          ],
        ),
      ),
    );
  }
}

class LineTile extends StatelessWidget {
  final JournalEntryLine line;
  const LineTile(this.line, {super.key});
  @override
  Widget build(BuildContext context) => Card(
    child: ListTile(
      title: Text('حساب ${line.accountId}'),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(line.description ?? 'بند ${line.lineNumber}'),
          Wrap(
            spacing: 18,
            children: [
              Text('مدين ${ledgerAmount(line.debitAmount)}'),
              Text('دائن ${ledgerAmount(line.creditAmount)}'),
            ],
          ),
        ],
      ),
    ),
  );
}
