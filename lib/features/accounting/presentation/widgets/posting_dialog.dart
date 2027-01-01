import 'package:flutter/material.dart';
import 'package:grocery_pos/core/l10n/store_strings.dart';
import '../../domain/entities/journal_review.dart';

Future<String?> confirmPosting(
  BuildContext context,
  PostingAction action,
) async {
  final reverse = action == PostingAction.reverse;
  var reason = '';
  final form = GlobalKey<FormState>();
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (dialog) => AlertDialog(
      scrollable: true,
      title: Text(
        reverse
            ? context.ui('إنشاء قيد عكسي مستقل؟')
            : context.ui('اعتماد المسودة؟'),
      ),
      content: reverse
          ? Form(
              key: form,
              child: TextFormField(
                validator: (value) {
                  final issue = JournalReview.reasonError(value);
                  return issue == null ? null : context.ui(issue);
                },
                onChanged: (text) => reason = text,
                decoration: InputDecoration(labelText: context.ui('سبب العكس')),
              ),
            )
          : Text(context.ui('بعد الاعتماد لن يمكن تعديل البنود مباشرة.')),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(dialog, false),
          child: Text(context.ui('إلغاء')),
        ),
        FilledButton(
          onPressed: () {
            if (!reverse || form.currentState!.validate()) {
              Navigator.pop(dialog, true);
            }
          },
          child: Text(context.ui('تأكيد')),
        ),
      ],
    ),
  );
  return confirmed == true ? reason : null;
}
