import 'package:flutter/material.dart';

class SupplierProductSearch extends StatelessWidget {
  final ValueChanged<String> onChanged;

  const SupplierProductSearch({
    super.key,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      onChanged: onChanged,
      decoration: const InputDecoration(
        hintText: 'البحث بكود المنتج لدى المورد...',
        prefixIcon: Icon(Icons.search),
        suffixIcon: Icon(Icons.qr_code_scanner),
      ),
    );
  }
}
