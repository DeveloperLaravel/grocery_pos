import 'package:flutter/material.dart';

import '../../../../core/l10n/launch_text.dart';
import '../../domain/entities/workspace.dart';
import '../../domain/usecases/store_actions.dart';

class SetupForm extends StatefulWidget {
  const SetupForm(this.submit, {this.busy = false, super.key});

  final ValueChanged<Setup> submit;
  final bool busy;

  @override
  State<SetupForm> createState() => _SetupFormState();
}

class _SetupFormState extends State<SetupForm> {
  final shop = TextEditingController();
  final phone = TextEditingController();
  final address = TextEditingController();
  final terminal = TextEditingController();
  final nameFocus = FocusNode();
  bool showError = false;
  bool expanded = false;
  bool sending = false;

  @override
  void didUpdateWidget(SetupForm oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!widget.busy) sending = false;
  }

  @override
  void dispose() {
    nameFocus.dispose();
    for (final input in [shop, phone, address, terminal]) {
      input.dispose();
    }
    super.dispose();
  }

  void submit() {
    if (sending || widget.busy) return;
    if (!StoreActions.validShop(shop.text)) {
      setState(() => showError = true);
      nameFocus.requestFocus();
      return;
    }
    sending = true;
    FocusScope.of(context).unfocus();
    widget.submit((
      name: shop.text,
      phone: phone.text,
      address: address.text,
      terminal: terminal.text,
      english: Localizations.localeOf(context).languageCode == 'en',
    ));
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tr;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final english = Localizations.localeOf(context).languageCode == 'en';
    final defaultName = StoreActions.defaultTerminal(english);

    Widget optional(TextEditingController controller, String label,
        IconData icon, int limit, {String? hint, TextInputType? keyboard}) {
      return Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: TextField(
          controller: controller,
          enabled: !widget.busy,
          maxLength: limit,
          keyboardType: keyboard,
          textInputAction: controller == terminal
              ? TextInputAction.done : TextInputAction.next,
          decoration: InputDecoration(
            labelText: label,
            prefixIcon: Icon(icon),
            hintText: hint,
            counterText: '',
            border: const OutlineInputBorder(),
          ),
        ),
      );
    }

    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: Card(
            clipBehavior: Clip.antiAlias,
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Center(child: CircleAvatar(
                    radius: 28,
                    backgroundColor: colors.primaryContainer,
                    foregroundColor: colors.onPrimaryContainer,
                    child: const Icon(Icons.storefront_outlined, size: 30),
                  )),
                  const SizedBox(height: 14),
                  Text(t('تجهيز المتجر', 'Set up your store'),
                    textAlign: TextAlign.center,
                    style: theme.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold)),
                  const SizedBox(height: 6),
                  Text(t('اكتب اسم متجرك وسنجهّز الباقي تلقائيًا.',
                         'Enter your store name. We’ll set up the rest.'),
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodyLarge),
                  const SizedBox(height: 24),
                  TextField(
                    controller: shop,
                    focusNode: nameFocus,
                    enabled: !widget.busy,
                    autofocus: true,
                    maxLength: 150,
                    textInputAction: TextInputAction.done,
                    onSubmitted: (_) => submit(),
                    onChanged: (_) {
                      if (showError && StoreActions.validShop(shop.text)) {
                        setState(() => showError = false);
                      }
                    },
                    decoration: InputDecoration(
                      labelText: t('اسم المتجر', 'Store name'),
                      hintText: t('مثال  سوق البركة', 'Example  Green Market'),
                      counterText: '',
                      border: const OutlineInputBorder(),
                      errorText: showError ? t('اكتب اسمًا من حرفين على الأقل',
                        'Enter at least two characters') : null,
                    ),
                  ),
                  TextButton.icon(
                    style: TextButton.styleFrom(alignment: AlignmentDirectional.centerStart),
                    onPressed: widget.busy ? null : () => setState(() => expanded = !expanded),
                    icon: Icon(expanded ? Icons.expand_less : Icons.expand_more),
                    label: Text(t('تفاصيل اختيارية', 'Optional details')),
                  ),
                  if (expanded) ...[
                    optional(phone, t('الهاتف', 'Phone'), Icons.phone_outlined, 30,
                      keyboard: TextInputType.phone),
                    optional(address, t('العنوان', 'Address'), Icons.place_outlined, 250),
                    optional(terminal, t('اسم جهاز البيع', 'Terminal name'),
                      Icons.point_of_sale, 100, hint: defaultName),
                  ],
                  DecoratedBox(
                    decoration: BoxDecoration(
                      color: colors.surfaceContainerHighest,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Text(t(
                        'سيُستخدم اسم المتجر للمخزن الرئيسي. سنربط هذا الجهاز بصندوق واحد ونجهّز طرق الدفع بالدينار الليبي.',
                        'Your main stockroom will use the store name. We’ll link one cash drawer to this device and set up payments in LYD.'),
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: colors.onSurfaceVariant, height: 1.5)),
                    ),
                  ),
                  const SizedBox(height: 20),
                  FilledButton.icon(
                    style: FilledButton.styleFrom(minimumSize: const Size(0, 52)),
                    onPressed: widget.busy ? null : submit,
                    icon: widget.busy
                        ? const SizedBox.square(dimension: 18,
                            child: CircularProgressIndicator(strokeWidth: 2))
                        : const Icon(Icons.check_rounded),
                    label: Text(widget.busy
                      ? t('جارٍ تجهيز المتجر…', 'Setting up your store…')
                      : t('إنشاء المتجر', 'Create store')),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
