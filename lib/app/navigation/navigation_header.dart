import 'package:flutter/material.dart';
import '../theme/app_text_styles.dart';

class StoreNavigationHeader extends StatelessWidget {
  const StoreNavigationHeader({super.key});
  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.all(20),
        child: Text('إدارة المتجر', style: AppTextStyles.section(context)),
      );
}
