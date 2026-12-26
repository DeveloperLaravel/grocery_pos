import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/brand.dart';

part 'brand_state.freezed.dart';

@freezed
abstract class BrandState with _$BrandState {
  const factory BrandState({
    // البيانات
    @Default([]) List<Brand> brands,

    // نتائج البحث
    @Default([]) List<Brand> filteredBrands,

    // العلامة التجارية المحددة
    Brand? selectedBrand,

    // نص البحث
    @Default('') String searchQuery,

    // حالات التحميل
    @Default(false) bool isLoading,
    @Default(false) bool isSaving,
    @Default(false) bool isDeleting,

    // الرسائل
    String? errorMessage,
    String? successMessage,

    // حالة مراقبة البيانات
    @Default(false) bool isWatching,
  }) = _BrandState;
}
