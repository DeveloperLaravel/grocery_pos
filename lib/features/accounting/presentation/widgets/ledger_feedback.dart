import 'package:flutter/material.dart';
import 'package:grocery_pos/core/l10n/store_strings.dart';

class LedgerFeedback extends StatelessWidget {
  const LedgerFeedback(this.message, {super.key, this.retry});
  final String message;
  final VoidCallback? retry;
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              retry == null ? Icons.receipt_long_outlined : Icons.error_outline,
              size: 36,
              color: retry == null
                  ? theme.colorScheme.onSurfaceVariant
                  : theme.colorScheme.error,
            ),
            const SizedBox(height: 12),
            Text(
              context.ui(message),
              style: theme.textTheme.titleMedium,
              textAlign: TextAlign.center,
            ),
            if (retry != null)
              Padding(
                padding: const EdgeInsets.only(top: 12),
                child: OutlinedButton.icon(
                  onPressed: retry,
                  icon: const Icon(Icons.refresh),
                  label: Text(context.ui('إعادة المحاولة')),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
