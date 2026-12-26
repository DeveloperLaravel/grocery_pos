import 'package:flutter/material.dart';

import 'app_colors.dart';

/// Semantic colors that are not represented by Material's ColorScheme.
/// Keep these colors here so feature pages never need to know hex values.
@immutable
class AppThemeExtension extends ThemeExtension<AppThemeExtension> {
  const AppThemeExtension({
    required this.success,
    required this.warning,
    required this.info,
    required this.stockAvailable,
    required this.stockLow,
    required this.stockOut,
    required this.stockReserved,
    required this.selected,
    required this.sidebar,
  });

  final Color success;
  final Color warning;
  final Color info;
  final Color stockAvailable;
  final Color stockLow;
  final Color stockOut;
  final Color stockReserved;
  final Color selected;
  final Color sidebar;

  static const light = AppThemeExtension(
    success: AppColors.success,
    warning: AppColors.warning,
    info: AppColors.info,
    stockAvailable: AppColors.stockAvailable,
    stockLow: AppColors.stockLow,
    stockOut: AppColors.stockOut,
    stockReserved: AppColors.stockReserved,
    selected: AppColors.selection,
    sidebar: AppColors.primaryDark,
  );

  static const dark = AppThemeExtension(
    success: AppColors.successLight,
    warning: AppColors.warning,
    info: AppColors.info,
    stockAvailable: AppColors.successLight,
    stockLow: AppColors.warning,
    stockOut: AppColors.error,
    stockReserved: AppColors.info,
    selected: AppColors.pressed,
    sidebar: AppColors.darkSurface,
  );

  @override
  AppThemeExtension copyWith({
    Color? success,
    Color? warning,
    Color? info,
    Color? stockAvailable,
    Color? stockLow,
    Color? stockOut,
    Color? stockReserved,
    Color? selected,
    Color? sidebar,
  }) => AppThemeExtension(
    success: success ?? this.success,
    warning: warning ?? this.warning,
    info: info ?? this.info,
    stockAvailable: stockAvailable ?? this.stockAvailable,
    stockLow: stockLow ?? this.stockLow,
    stockOut: stockOut ?? this.stockOut,
    stockReserved: stockReserved ?? this.stockReserved,
    selected: selected ?? this.selected,
    sidebar: sidebar ?? this.sidebar,
  );

  @override
  AppThemeExtension lerp(covariant AppThemeExtension? other, double t) {
    if (other == null) return this;
    return AppThemeExtension(
      success: Color.lerp(success, other.success, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
      info: Color.lerp(info, other.info, t)!,
      stockAvailable: Color.lerp(stockAvailable, other.stockAvailable, t)!,
      stockLow: Color.lerp(stockLow, other.stockLow, t)!,
      stockOut: Color.lerp(stockOut, other.stockOut, t)!,
      stockReserved: Color.lerp(stockReserved, other.stockReserved, t)!,
      selected: Color.lerp(selected, other.selected, t)!,
      sidebar: Color.lerp(sidebar, other.sidebar, t)!,
    );
  }
}

extension AppThemeColors on BuildContext {
  AppThemeExtension get appColors =>
      Theme.of(this).extension<AppThemeExtension>()!;
}
