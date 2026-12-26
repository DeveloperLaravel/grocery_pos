import 'package:flutter/material.dart';

abstract final class AppTextStyles {
  static TextStyle? section(BuildContext context) => Theme.of(context)
      .textTheme
      .titleLarge
      ?.copyWith(fontWeight: FontWeight.bold);
}
