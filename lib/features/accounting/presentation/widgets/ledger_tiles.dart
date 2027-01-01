import 'package:grocery_pos/core/l10n/store_strings.dart';
import 'package:flutter/material.dart';
import '../../domain/entities/account.dart';
import '../../domain/entities/journal_entry.dart';
import '../../domain/entities/journal_entry_line.dart';
import '../../domain/entities/journal_review.dart';

String ledgerAmount(int units, {bool english = false}) {
  final digits = units.toString().replaceFirst('-', '').padLeft(4, '0');
  final point = digits.length - 3;
  return '${units < 0 ? '-' : ''}${digits.substring(0, point)}.${digits.substring(point)} ${english ? 'LYD' : 'د.ل'}';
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
        title: Text(
          context.storeEnglish && (account.nameEn?.trim().isNotEmpty ?? false)
              ? account.nameEn!
              : account.name,
        ),
        subtitle: Wrap(
          spacing: 12,
          children: [
            Text(account.code, textDirection: TextDirection.ltr),
            Text(
              !account.isActive
                  ? context.ui('غير نشط')
                  : account.isPostingAccount
                  ? context.ui('متاح للترحيل')
                  : account.isGroup
                  ? context.ui('تجميعي')
                  : context.ui('غير متاح للترحيل'),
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
      'draft' => context.ui('مسودة'),
      'posted' => context.ui('مرحّل'),
      'reversed' => context.ui('معكوس'),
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
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
            Text(
              '${context.ui('إجمالي المدين')}  ${ledgerAmount(entry.totalDebit, english: context.storeEnglish)}',
            ),
            Text(
              '${context.ui('إجمالي الدائن')}  ${ledgerAmount(entry.totalCredit, english: context.storeEnglish)}',
            ),
          ],
        ),
        trailing: action == null
            ? Icon(
                Directionality.of(context) == TextDirection.rtl
                    ? Icons.chevron_left
                    : Icons.chevron_right,
                textDirection: TextDirection.ltr,
              )
            : TextButton(
                onPressed: () => act(action),
                child: Text(
                  action == PostingAction.reverse
                      ? context.ui('عكس')
                      : context.ui('اعتماد'),
                ),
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
        title: Text(
          review.balanced
              ? context.ui('متوازن')
              : context.ui('غير مكتمل أو غير متوازن'),
        ),
        subtitle: Wrap(
          spacing: 18,
          children: [
            Text(
              '${context.ui('مدين')} ${ledgerAmount(review.debit, english: context.storeEnglish)}',
            ),
            Text(
              '${context.ui('دائن')} ${ledgerAmount(review.credit, english: context.storeEnglish)}',
            ),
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
      title: Text('${context.ui('حساب')} ${line.accountId}'),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(line.description ?? '${context.ui('بند')} ${line.lineNumber}'),
          Wrap(
            spacing: 18,
            children: [
              Text(
                '${context.ui('مدين')} ${ledgerAmount(line.debitAmount, english: context.storeEnglish)}',
              ),
              Text(
                '${context.ui('دائن')} ${ledgerAmount(line.creditAmount, english: context.storeEnglish)}',
              ),
            ],
          ),
        ],
      ),
    ),
  );
}
