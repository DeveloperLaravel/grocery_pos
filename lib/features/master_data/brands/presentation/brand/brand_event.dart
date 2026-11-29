import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/brand.dart';

part 'brand_event.freezed.dart';

@freezed
sealed class BrandEvent with _$BrandEvent {
  // تحميل جميع العلامات التجارية
  const factory BrandEvent.loadRequested() = BrandLoadRequested;

  // مراقبة التغييرات المباشرة
  const factory BrandEvent.watchRequested() = BrandWatchRequested;

  // جلب علامة تجارية بواسطة ID
  const factory BrandEvent.getByIdRequested(int id) =
      BrandGetByIdRequested;

  // استقبال تحديث القائمة من Stream
  const factory BrandEvent.brandsUpdated(
    List<Brand> brands,
  ) = BrandBrandsUpdated;

  // فشل مراقبة البيانات
  const factory BrandEvent.watchFailed(
    String message,
  ) = BrandWatchFailed;

  // إضافة علامة تجارية
  const factory BrandEvent.createRequested(Brand brand) =
      BrandCreateRequested;

  // تعديل علامة تجارية
  const factory BrandEvent.updateRequested(Brand brand) =
      BrandUpdateRequested;

  // حذف علامة تجارية
  const factory BrandEvent.deleteRequested(int id) =
      BrandDeleteRequested;

  // البحث
  const factory BrandEvent.searchChanged(String query) =
      BrandSearchChanged;

  // مسح رسائل النجاح والخطأ
  const factory BrandEvent.clearMessages() = BrandClearMessages;
}