// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pos_settings.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PosSetting {
  int get id;
  int get terminalId;
  int get storeId; // General
  String get currencyCode;
  String get currencySymbol; // Receipt
  String get receiptFormat;
  bool get autoPrintReceipt;
  bool get printAfterPayment;
  bool get showLogo;
  bool get showBarcode; // Sales
  bool get confirmBeforeSale;
  bool get allowNegativeStock;
  bool get allowPriceEdit;
  bool get allowDiscount;
  double get maxDiscountPercent;
  bool get requireCustomer; // Shifts
  bool get requireOpenShift;
  bool get requireClosingCount;
  bool get allowMultipleShifts; // Held Sales
  bool get allowHeldSales; // Payments
  String get defaultPaymentMethod;
  bool get allowMixedPayments;
  bool get allowCreditSales; // Barcode
  bool get autoSearchBarcode;
  bool get clearCartAfterSale; // Audit
  int? get updatedBy;
  DateTime get createdAt;
  DateTime? get updatedAt;

  /// Create a copy of PosSetting
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PosSettingCopyWith<PosSetting> get copyWith =>
      _$PosSettingCopyWithImpl<PosSetting>(this as PosSetting, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PosSetting &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.terminalId, terminalId) ||
                other.terminalId == terminalId) &&
            (identical(other.storeId, storeId) || other.storeId == storeId) &&
            (identical(other.currencyCode, currencyCode) ||
                other.currencyCode == currencyCode) &&
            (identical(other.currencySymbol, currencySymbol) ||
                other.currencySymbol == currencySymbol) &&
            (identical(other.receiptFormat, receiptFormat) ||
                other.receiptFormat == receiptFormat) &&
            (identical(other.autoPrintReceipt, autoPrintReceipt) ||
                other.autoPrintReceipt == autoPrintReceipt) &&
            (identical(other.printAfterPayment, printAfterPayment) ||
                other.printAfterPayment == printAfterPayment) &&
            (identical(other.showLogo, showLogo) ||
                other.showLogo == showLogo) &&
            (identical(other.showBarcode, showBarcode) ||
                other.showBarcode == showBarcode) &&
            (identical(other.confirmBeforeSale, confirmBeforeSale) ||
                other.confirmBeforeSale == confirmBeforeSale) &&
            (identical(other.allowNegativeStock, allowNegativeStock) ||
                other.allowNegativeStock == allowNegativeStock) &&
            (identical(other.allowPriceEdit, allowPriceEdit) ||
                other.allowPriceEdit == allowPriceEdit) &&
            (identical(other.allowDiscount, allowDiscount) ||
                other.allowDiscount == allowDiscount) &&
            (identical(other.maxDiscountPercent, maxDiscountPercent) ||
                other.maxDiscountPercent == maxDiscountPercent) &&
            (identical(other.requireCustomer, requireCustomer) ||
                other.requireCustomer == requireCustomer) &&
            (identical(other.requireOpenShift, requireOpenShift) ||
                other.requireOpenShift == requireOpenShift) &&
            (identical(other.requireClosingCount, requireClosingCount) ||
                other.requireClosingCount == requireClosingCount) &&
            (identical(other.allowMultipleShifts, allowMultipleShifts) ||
                other.allowMultipleShifts == allowMultipleShifts) &&
            (identical(other.allowHeldSales, allowHeldSales) ||
                other.allowHeldSales == allowHeldSales) &&
            (identical(other.defaultPaymentMethod, defaultPaymentMethod) ||
                other.defaultPaymentMethod == defaultPaymentMethod) &&
            (identical(other.allowMixedPayments, allowMixedPayments) ||
                other.allowMixedPayments == allowMixedPayments) &&
            (identical(other.allowCreditSales, allowCreditSales) ||
                other.allowCreditSales == allowCreditSales) &&
            (identical(other.autoSearchBarcode, autoSearchBarcode) ||
                other.autoSearchBarcode == autoSearchBarcode) &&
            (identical(other.clearCartAfterSale, clearCartAfterSale) ||
                other.clearCartAfterSale == clearCartAfterSale) &&
            (identical(other.updatedBy, updatedBy) ||
                other.updatedBy == updatedBy) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        id,
        terminalId,
        storeId,
        currencyCode,
        currencySymbol,
        receiptFormat,
        autoPrintReceipt,
        printAfterPayment,
        showLogo,
        showBarcode,
        confirmBeforeSale,
        allowNegativeStock,
        allowPriceEdit,
        allowDiscount,
        maxDiscountPercent,
        requireCustomer,
        requireOpenShift,
        requireClosingCount,
        allowMultipleShifts,
        allowHeldSales,
        defaultPaymentMethod,
        allowMixedPayments,
        allowCreditSales,
        autoSearchBarcode,
        clearCartAfterSale,
        updatedBy,
        createdAt,
        updatedAt
      ]);

  @override
  String toString() {
    return 'PosSetting(id: $id, terminalId: $terminalId, storeId: $storeId, currencyCode: $currencyCode, currencySymbol: $currencySymbol, receiptFormat: $receiptFormat, autoPrintReceipt: $autoPrintReceipt, printAfterPayment: $printAfterPayment, showLogo: $showLogo, showBarcode: $showBarcode, confirmBeforeSale: $confirmBeforeSale, allowNegativeStock: $allowNegativeStock, allowPriceEdit: $allowPriceEdit, allowDiscount: $allowDiscount, maxDiscountPercent: $maxDiscountPercent, requireCustomer: $requireCustomer, requireOpenShift: $requireOpenShift, requireClosingCount: $requireClosingCount, allowMultipleShifts: $allowMultipleShifts, allowHeldSales: $allowHeldSales, defaultPaymentMethod: $defaultPaymentMethod, allowMixedPayments: $allowMixedPayments, allowCreditSales: $allowCreditSales, autoSearchBarcode: $autoSearchBarcode, clearCartAfterSale: $clearCartAfterSale, updatedBy: $updatedBy, createdAt: $createdAt, updatedAt: $updatedAt)';
  }
}

/// @nodoc
abstract mixin class $PosSettingCopyWith<$Res> {
  factory $PosSettingCopyWith(
          PosSetting value, $Res Function(PosSetting) _then) =
      _$PosSettingCopyWithImpl;
  @useResult
  $Res call(
      {int id,
      int terminalId,
      int storeId,
      String currencyCode,
      String currencySymbol,
      String receiptFormat,
      bool autoPrintReceipt,
      bool printAfterPayment,
      bool showLogo,
      bool showBarcode,
      bool confirmBeforeSale,
      bool allowNegativeStock,
      bool allowPriceEdit,
      bool allowDiscount,
      double maxDiscountPercent,
      bool requireCustomer,
      bool requireOpenShift,
      bool requireClosingCount,
      bool allowMultipleShifts,
      bool allowHeldSales,
      String defaultPaymentMethod,
      bool allowMixedPayments,
      bool allowCreditSales,
      bool autoSearchBarcode,
      bool clearCartAfterSale,
      int? updatedBy,
      DateTime createdAt,
      DateTime? updatedAt});
}

/// @nodoc
class _$PosSettingCopyWithImpl<$Res> implements $PosSettingCopyWith<$Res> {
  _$PosSettingCopyWithImpl(this._self, this._then);

  final PosSetting _self;
  final $Res Function(PosSetting) _then;

  /// Create a copy of PosSetting
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? terminalId = null,
    Object? storeId = null,
    Object? currencyCode = null,
    Object? currencySymbol = null,
    Object? receiptFormat = null,
    Object? autoPrintReceipt = null,
    Object? printAfterPayment = null,
    Object? showLogo = null,
    Object? showBarcode = null,
    Object? confirmBeforeSale = null,
    Object? allowNegativeStock = null,
    Object? allowPriceEdit = null,
    Object? allowDiscount = null,
    Object? maxDiscountPercent = null,
    Object? requireCustomer = null,
    Object? requireOpenShift = null,
    Object? requireClosingCount = null,
    Object? allowMultipleShifts = null,
    Object? allowHeldSales = null,
    Object? defaultPaymentMethod = null,
    Object? allowMixedPayments = null,
    Object? allowCreditSales = null,
    Object? autoSearchBarcode = null,
    Object? clearCartAfterSale = null,
    Object? updatedBy = freezed,
    Object? createdAt = null,
    Object? updatedAt = freezed,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      terminalId: null == terminalId
          ? _self.terminalId
          : terminalId // ignore: cast_nullable_to_non_nullable
              as int,
      storeId: null == storeId
          ? _self.storeId
          : storeId // ignore: cast_nullable_to_non_nullable
              as int,
      currencyCode: null == currencyCode
          ? _self.currencyCode
          : currencyCode // ignore: cast_nullable_to_non_nullable
              as String,
      currencySymbol: null == currencySymbol
          ? _self.currencySymbol
          : currencySymbol // ignore: cast_nullable_to_non_nullable
              as String,
      receiptFormat: null == receiptFormat
          ? _self.receiptFormat
          : receiptFormat // ignore: cast_nullable_to_non_nullable
              as String,
      autoPrintReceipt: null == autoPrintReceipt
          ? _self.autoPrintReceipt
          : autoPrintReceipt // ignore: cast_nullable_to_non_nullable
              as bool,
      printAfterPayment: null == printAfterPayment
          ? _self.printAfterPayment
          : printAfterPayment // ignore: cast_nullable_to_non_nullable
              as bool,
      showLogo: null == showLogo
          ? _self.showLogo
          : showLogo // ignore: cast_nullable_to_non_nullable
              as bool,
      showBarcode: null == showBarcode
          ? _self.showBarcode
          : showBarcode // ignore: cast_nullable_to_non_nullable
              as bool,
      confirmBeforeSale: null == confirmBeforeSale
          ? _self.confirmBeforeSale
          : confirmBeforeSale // ignore: cast_nullable_to_non_nullable
              as bool,
      allowNegativeStock: null == allowNegativeStock
          ? _self.allowNegativeStock
          : allowNegativeStock // ignore: cast_nullable_to_non_nullable
              as bool,
      allowPriceEdit: null == allowPriceEdit
          ? _self.allowPriceEdit
          : allowPriceEdit // ignore: cast_nullable_to_non_nullable
              as bool,
      allowDiscount: null == allowDiscount
          ? _self.allowDiscount
          : allowDiscount // ignore: cast_nullable_to_non_nullable
              as bool,
      maxDiscountPercent: null == maxDiscountPercent
          ? _self.maxDiscountPercent
          : maxDiscountPercent // ignore: cast_nullable_to_non_nullable
              as double,
      requireCustomer: null == requireCustomer
          ? _self.requireCustomer
          : requireCustomer // ignore: cast_nullable_to_non_nullable
              as bool,
      requireOpenShift: null == requireOpenShift
          ? _self.requireOpenShift
          : requireOpenShift // ignore: cast_nullable_to_non_nullable
              as bool,
      requireClosingCount: null == requireClosingCount
          ? _self.requireClosingCount
          : requireClosingCount // ignore: cast_nullable_to_non_nullable
              as bool,
      allowMultipleShifts: null == allowMultipleShifts
          ? _self.allowMultipleShifts
          : allowMultipleShifts // ignore: cast_nullable_to_non_nullable
              as bool,
      allowHeldSales: null == allowHeldSales
          ? _self.allowHeldSales
          : allowHeldSales // ignore: cast_nullable_to_non_nullable
              as bool,
      defaultPaymentMethod: null == defaultPaymentMethod
          ? _self.defaultPaymentMethod
          : defaultPaymentMethod // ignore: cast_nullable_to_non_nullable
              as String,
      allowMixedPayments: null == allowMixedPayments
          ? _self.allowMixedPayments
          : allowMixedPayments // ignore: cast_nullable_to_non_nullable
              as bool,
      allowCreditSales: null == allowCreditSales
          ? _self.allowCreditSales
          : allowCreditSales // ignore: cast_nullable_to_non_nullable
              as bool,
      autoSearchBarcode: null == autoSearchBarcode
          ? _self.autoSearchBarcode
          : autoSearchBarcode // ignore: cast_nullable_to_non_nullable
              as bool,
      clearCartAfterSale: null == clearCartAfterSale
          ? _self.clearCartAfterSale
          : clearCartAfterSale // ignore: cast_nullable_to_non_nullable
              as bool,
      updatedBy: freezed == updatedBy
          ? _self.updatedBy
          : updatedBy // ignore: cast_nullable_to_non_nullable
              as int?,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: freezed == updatedAt
          ? _self.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// Adds pattern-matching-related methods to [PosSetting].
extension PosSettingPatterns on PosSetting {
  /// A variant of `map` that fallback to returning `orElse`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_PosSetting value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PosSetting() when $default != null:
        return $default(_that);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// Callbacks receives the raw object, upcasted.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case final Subclass2 value:
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_PosSetting value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PosSetting():
        return $default(_that);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `map` that fallback to returning `null`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_PosSetting value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PosSetting() when $default != null:
        return $default(_that);
      case _:
        return null;
    }
  }

  /// A variant of `when` that fallback to an `orElse` callback.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
            int id,
            int terminalId,
            int storeId,
            String currencyCode,
            String currencySymbol,
            String receiptFormat,
            bool autoPrintReceipt,
            bool printAfterPayment,
            bool showLogo,
            bool showBarcode,
            bool confirmBeforeSale,
            bool allowNegativeStock,
            bool allowPriceEdit,
            bool allowDiscount,
            double maxDiscountPercent,
            bool requireCustomer,
            bool requireOpenShift,
            bool requireClosingCount,
            bool allowMultipleShifts,
            bool allowHeldSales,
            String defaultPaymentMethod,
            bool allowMixedPayments,
            bool allowCreditSales,
            bool autoSearchBarcode,
            bool clearCartAfterSale,
            int? updatedBy,
            DateTime createdAt,
            DateTime? updatedAt)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PosSetting() when $default != null:
        return $default(
            _that.id,
            _that.terminalId,
            _that.storeId,
            _that.currencyCode,
            _that.currencySymbol,
            _that.receiptFormat,
            _that.autoPrintReceipt,
            _that.printAfterPayment,
            _that.showLogo,
            _that.showBarcode,
            _that.confirmBeforeSale,
            _that.allowNegativeStock,
            _that.allowPriceEdit,
            _that.allowDiscount,
            _that.maxDiscountPercent,
            _that.requireCustomer,
            _that.requireOpenShift,
            _that.requireClosingCount,
            _that.allowMultipleShifts,
            _that.allowHeldSales,
            _that.defaultPaymentMethod,
            _that.allowMixedPayments,
            _that.allowCreditSales,
            _that.autoSearchBarcode,
            _that.clearCartAfterSale,
            _that.updatedBy,
            _that.createdAt,
            _that.updatedAt);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// As opposed to `map`, this offers destructuring.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case Subclass2(:final field2):
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
            int id,
            int terminalId,
            int storeId,
            String currencyCode,
            String currencySymbol,
            String receiptFormat,
            bool autoPrintReceipt,
            bool printAfterPayment,
            bool showLogo,
            bool showBarcode,
            bool confirmBeforeSale,
            bool allowNegativeStock,
            bool allowPriceEdit,
            bool allowDiscount,
            double maxDiscountPercent,
            bool requireCustomer,
            bool requireOpenShift,
            bool requireClosingCount,
            bool allowMultipleShifts,
            bool allowHeldSales,
            String defaultPaymentMethod,
            bool allowMixedPayments,
            bool allowCreditSales,
            bool autoSearchBarcode,
            bool clearCartAfterSale,
            int? updatedBy,
            DateTime createdAt,
            DateTime? updatedAt)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PosSetting():
        return $default(
            _that.id,
            _that.terminalId,
            _that.storeId,
            _that.currencyCode,
            _that.currencySymbol,
            _that.receiptFormat,
            _that.autoPrintReceipt,
            _that.printAfterPayment,
            _that.showLogo,
            _that.showBarcode,
            _that.confirmBeforeSale,
            _that.allowNegativeStock,
            _that.allowPriceEdit,
            _that.allowDiscount,
            _that.maxDiscountPercent,
            _that.requireCustomer,
            _that.requireOpenShift,
            _that.requireClosingCount,
            _that.allowMultipleShifts,
            _that.allowHeldSales,
            _that.defaultPaymentMethod,
            _that.allowMixedPayments,
            _that.allowCreditSales,
            _that.autoSearchBarcode,
            _that.clearCartAfterSale,
            _that.updatedBy,
            _that.createdAt,
            _that.updatedAt);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `when` that fallback to returning `null`
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
            int id,
            int terminalId,
            int storeId,
            String currencyCode,
            String currencySymbol,
            String receiptFormat,
            bool autoPrintReceipt,
            bool printAfterPayment,
            bool showLogo,
            bool showBarcode,
            bool confirmBeforeSale,
            bool allowNegativeStock,
            bool allowPriceEdit,
            bool allowDiscount,
            double maxDiscountPercent,
            bool requireCustomer,
            bool requireOpenShift,
            bool requireClosingCount,
            bool allowMultipleShifts,
            bool allowHeldSales,
            String defaultPaymentMethod,
            bool allowMixedPayments,
            bool allowCreditSales,
            bool autoSearchBarcode,
            bool clearCartAfterSale,
            int? updatedBy,
            DateTime createdAt,
            DateTime? updatedAt)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PosSetting() when $default != null:
        return $default(
            _that.id,
            _that.terminalId,
            _that.storeId,
            _that.currencyCode,
            _that.currencySymbol,
            _that.receiptFormat,
            _that.autoPrintReceipt,
            _that.printAfterPayment,
            _that.showLogo,
            _that.showBarcode,
            _that.confirmBeforeSale,
            _that.allowNegativeStock,
            _that.allowPriceEdit,
            _that.allowDiscount,
            _that.maxDiscountPercent,
            _that.requireCustomer,
            _that.requireOpenShift,
            _that.requireClosingCount,
            _that.allowMultipleShifts,
            _that.allowHeldSales,
            _that.defaultPaymentMethod,
            _that.allowMixedPayments,
            _that.allowCreditSales,
            _that.autoSearchBarcode,
            _that.clearCartAfterSale,
            _that.updatedBy,
            _that.createdAt,
            _that.updatedAt);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _PosSetting implements PosSetting {
  const _PosSetting(
      {required this.id,
      required this.terminalId,
      required this.storeId,
      this.currencyCode = 'LYD',
      this.currencySymbol = 'د.ل',
      this.receiptFormat = 'thermal80',
      this.autoPrintReceipt = true,
      this.printAfterPayment = true,
      this.showLogo = true,
      this.showBarcode = true,
      this.confirmBeforeSale = true,
      this.allowNegativeStock = false,
      this.allowPriceEdit = false,
      this.allowDiscount = true,
      this.maxDiscountPercent = 100.0,
      this.requireCustomer = false,
      this.requireOpenShift = true,
      this.requireClosingCount = true,
      this.allowMultipleShifts = false,
      this.allowHeldSales = true,
      this.defaultPaymentMethod = 'cash',
      this.allowMixedPayments = true,
      this.allowCreditSales = true,
      this.autoSearchBarcode = true,
      this.clearCartAfterSale = true,
      this.updatedBy,
      required this.createdAt,
      this.updatedAt});

  @override
  final int id;
  @override
  final int terminalId;
  @override
  final int storeId;
// General
  @override
  @JsonKey()
  final String currencyCode;
  @override
  @JsonKey()
  final String currencySymbol;
// Receipt
  @override
  @JsonKey()
  final String receiptFormat;
  @override
  @JsonKey()
  final bool autoPrintReceipt;
  @override
  @JsonKey()
  final bool printAfterPayment;
  @override
  @JsonKey()
  final bool showLogo;
  @override
  @JsonKey()
  final bool showBarcode;
// Sales
  @override
  @JsonKey()
  final bool confirmBeforeSale;
  @override
  @JsonKey()
  final bool allowNegativeStock;
  @override
  @JsonKey()
  final bool allowPriceEdit;
  @override
  @JsonKey()
  final bool allowDiscount;
  @override
  @JsonKey()
  final double maxDiscountPercent;
  @override
  @JsonKey()
  final bool requireCustomer;
// Shifts
  @override
  @JsonKey()
  final bool requireOpenShift;
  @override
  @JsonKey()
  final bool requireClosingCount;
  @override
  @JsonKey()
  final bool allowMultipleShifts;
// Held Sales
  @override
  @JsonKey()
  final bool allowHeldSales;
// Payments
  @override
  @JsonKey()
  final String defaultPaymentMethod;
  @override
  @JsonKey()
  final bool allowMixedPayments;
  @override
  @JsonKey()
  final bool allowCreditSales;
// Barcode
  @override
  @JsonKey()
  final bool autoSearchBarcode;
  @override
  @JsonKey()
  final bool clearCartAfterSale;
// Audit
  @override
  final int? updatedBy;
  @override
  final DateTime createdAt;
  @override
  final DateTime? updatedAt;

  /// Create a copy of PosSetting
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$PosSettingCopyWith<_PosSetting> get copyWith =>
      __$PosSettingCopyWithImpl<_PosSetting>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _PosSetting &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.terminalId, terminalId) ||
                other.terminalId == terminalId) &&
            (identical(other.storeId, storeId) || other.storeId == storeId) &&
            (identical(other.currencyCode, currencyCode) ||
                other.currencyCode == currencyCode) &&
            (identical(other.currencySymbol, currencySymbol) ||
                other.currencySymbol == currencySymbol) &&
            (identical(other.receiptFormat, receiptFormat) ||
                other.receiptFormat == receiptFormat) &&
            (identical(other.autoPrintReceipt, autoPrintReceipt) ||
                other.autoPrintReceipt == autoPrintReceipt) &&
            (identical(other.printAfterPayment, printAfterPayment) ||
                other.printAfterPayment == printAfterPayment) &&
            (identical(other.showLogo, showLogo) ||
                other.showLogo == showLogo) &&
            (identical(other.showBarcode, showBarcode) ||
                other.showBarcode == showBarcode) &&
            (identical(other.confirmBeforeSale, confirmBeforeSale) ||
                other.confirmBeforeSale == confirmBeforeSale) &&
            (identical(other.allowNegativeStock, allowNegativeStock) ||
                other.allowNegativeStock == allowNegativeStock) &&
            (identical(other.allowPriceEdit, allowPriceEdit) ||
                other.allowPriceEdit == allowPriceEdit) &&
            (identical(other.allowDiscount, allowDiscount) ||
                other.allowDiscount == allowDiscount) &&
            (identical(other.maxDiscountPercent, maxDiscountPercent) ||
                other.maxDiscountPercent == maxDiscountPercent) &&
            (identical(other.requireCustomer, requireCustomer) ||
                other.requireCustomer == requireCustomer) &&
            (identical(other.requireOpenShift, requireOpenShift) ||
                other.requireOpenShift == requireOpenShift) &&
            (identical(other.requireClosingCount, requireClosingCount) ||
                other.requireClosingCount == requireClosingCount) &&
            (identical(other.allowMultipleShifts, allowMultipleShifts) ||
                other.allowMultipleShifts == allowMultipleShifts) &&
            (identical(other.allowHeldSales, allowHeldSales) ||
                other.allowHeldSales == allowHeldSales) &&
            (identical(other.defaultPaymentMethod, defaultPaymentMethod) ||
                other.defaultPaymentMethod == defaultPaymentMethod) &&
            (identical(other.allowMixedPayments, allowMixedPayments) ||
                other.allowMixedPayments == allowMixedPayments) &&
            (identical(other.allowCreditSales, allowCreditSales) ||
                other.allowCreditSales == allowCreditSales) &&
            (identical(other.autoSearchBarcode, autoSearchBarcode) ||
                other.autoSearchBarcode == autoSearchBarcode) &&
            (identical(other.clearCartAfterSale, clearCartAfterSale) ||
                other.clearCartAfterSale == clearCartAfterSale) &&
            (identical(other.updatedBy, updatedBy) ||
                other.updatedBy == updatedBy) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        id,
        terminalId,
        storeId,
        currencyCode,
        currencySymbol,
        receiptFormat,
        autoPrintReceipt,
        printAfterPayment,
        showLogo,
        showBarcode,
        confirmBeforeSale,
        allowNegativeStock,
        allowPriceEdit,
        allowDiscount,
        maxDiscountPercent,
        requireCustomer,
        requireOpenShift,
        requireClosingCount,
        allowMultipleShifts,
        allowHeldSales,
        defaultPaymentMethod,
        allowMixedPayments,
        allowCreditSales,
        autoSearchBarcode,
        clearCartAfterSale,
        updatedBy,
        createdAt,
        updatedAt
      ]);

  @override
  String toString() {
    return 'PosSetting(id: $id, terminalId: $terminalId, storeId: $storeId, currencyCode: $currencyCode, currencySymbol: $currencySymbol, receiptFormat: $receiptFormat, autoPrintReceipt: $autoPrintReceipt, printAfterPayment: $printAfterPayment, showLogo: $showLogo, showBarcode: $showBarcode, confirmBeforeSale: $confirmBeforeSale, allowNegativeStock: $allowNegativeStock, allowPriceEdit: $allowPriceEdit, allowDiscount: $allowDiscount, maxDiscountPercent: $maxDiscountPercent, requireCustomer: $requireCustomer, requireOpenShift: $requireOpenShift, requireClosingCount: $requireClosingCount, allowMultipleShifts: $allowMultipleShifts, allowHeldSales: $allowHeldSales, defaultPaymentMethod: $defaultPaymentMethod, allowMixedPayments: $allowMixedPayments, allowCreditSales: $allowCreditSales, autoSearchBarcode: $autoSearchBarcode, clearCartAfterSale: $clearCartAfterSale, updatedBy: $updatedBy, createdAt: $createdAt, updatedAt: $updatedAt)';
  }
}

/// @nodoc
abstract mixin class _$PosSettingCopyWith<$Res>
    implements $PosSettingCopyWith<$Res> {
  factory _$PosSettingCopyWith(
          _PosSetting value, $Res Function(_PosSetting) _then) =
      __$PosSettingCopyWithImpl;
  @override
  @useResult
  $Res call(
      {int id,
      int terminalId,
      int storeId,
      String currencyCode,
      String currencySymbol,
      String receiptFormat,
      bool autoPrintReceipt,
      bool printAfterPayment,
      bool showLogo,
      bool showBarcode,
      bool confirmBeforeSale,
      bool allowNegativeStock,
      bool allowPriceEdit,
      bool allowDiscount,
      double maxDiscountPercent,
      bool requireCustomer,
      bool requireOpenShift,
      bool requireClosingCount,
      bool allowMultipleShifts,
      bool allowHeldSales,
      String defaultPaymentMethod,
      bool allowMixedPayments,
      bool allowCreditSales,
      bool autoSearchBarcode,
      bool clearCartAfterSale,
      int? updatedBy,
      DateTime createdAt,
      DateTime? updatedAt});
}

/// @nodoc
class __$PosSettingCopyWithImpl<$Res> implements _$PosSettingCopyWith<$Res> {
  __$PosSettingCopyWithImpl(this._self, this._then);

  final _PosSetting _self;
  final $Res Function(_PosSetting) _then;

  /// Create a copy of PosSetting
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? terminalId = null,
    Object? storeId = null,
    Object? currencyCode = null,
    Object? currencySymbol = null,
    Object? receiptFormat = null,
    Object? autoPrintReceipt = null,
    Object? printAfterPayment = null,
    Object? showLogo = null,
    Object? showBarcode = null,
    Object? confirmBeforeSale = null,
    Object? allowNegativeStock = null,
    Object? allowPriceEdit = null,
    Object? allowDiscount = null,
    Object? maxDiscountPercent = null,
    Object? requireCustomer = null,
    Object? requireOpenShift = null,
    Object? requireClosingCount = null,
    Object? allowMultipleShifts = null,
    Object? allowHeldSales = null,
    Object? defaultPaymentMethod = null,
    Object? allowMixedPayments = null,
    Object? allowCreditSales = null,
    Object? autoSearchBarcode = null,
    Object? clearCartAfterSale = null,
    Object? updatedBy = freezed,
    Object? createdAt = null,
    Object? updatedAt = freezed,
  }) {
    return _then(_PosSetting(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      terminalId: null == terminalId
          ? _self.terminalId
          : terminalId // ignore: cast_nullable_to_non_nullable
              as int,
      storeId: null == storeId
          ? _self.storeId
          : storeId // ignore: cast_nullable_to_non_nullable
              as int,
      currencyCode: null == currencyCode
          ? _self.currencyCode
          : currencyCode // ignore: cast_nullable_to_non_nullable
              as String,
      currencySymbol: null == currencySymbol
          ? _self.currencySymbol
          : currencySymbol // ignore: cast_nullable_to_non_nullable
              as String,
      receiptFormat: null == receiptFormat
          ? _self.receiptFormat
          : receiptFormat // ignore: cast_nullable_to_non_nullable
              as String,
      autoPrintReceipt: null == autoPrintReceipt
          ? _self.autoPrintReceipt
          : autoPrintReceipt // ignore: cast_nullable_to_non_nullable
              as bool,
      printAfterPayment: null == printAfterPayment
          ? _self.printAfterPayment
          : printAfterPayment // ignore: cast_nullable_to_non_nullable
              as bool,
      showLogo: null == showLogo
          ? _self.showLogo
          : showLogo // ignore: cast_nullable_to_non_nullable
              as bool,
      showBarcode: null == showBarcode
          ? _self.showBarcode
          : showBarcode // ignore: cast_nullable_to_non_nullable
              as bool,
      confirmBeforeSale: null == confirmBeforeSale
          ? _self.confirmBeforeSale
          : confirmBeforeSale // ignore: cast_nullable_to_non_nullable
              as bool,
      allowNegativeStock: null == allowNegativeStock
          ? _self.allowNegativeStock
          : allowNegativeStock // ignore: cast_nullable_to_non_nullable
              as bool,
      allowPriceEdit: null == allowPriceEdit
          ? _self.allowPriceEdit
          : allowPriceEdit // ignore: cast_nullable_to_non_nullable
              as bool,
      allowDiscount: null == allowDiscount
          ? _self.allowDiscount
          : allowDiscount // ignore: cast_nullable_to_non_nullable
              as bool,
      maxDiscountPercent: null == maxDiscountPercent
          ? _self.maxDiscountPercent
          : maxDiscountPercent // ignore: cast_nullable_to_non_nullable
              as double,
      requireCustomer: null == requireCustomer
          ? _self.requireCustomer
          : requireCustomer // ignore: cast_nullable_to_non_nullable
              as bool,
      requireOpenShift: null == requireOpenShift
          ? _self.requireOpenShift
          : requireOpenShift // ignore: cast_nullable_to_non_nullable
              as bool,
      requireClosingCount: null == requireClosingCount
          ? _self.requireClosingCount
          : requireClosingCount // ignore: cast_nullable_to_non_nullable
              as bool,
      allowMultipleShifts: null == allowMultipleShifts
          ? _self.allowMultipleShifts
          : allowMultipleShifts // ignore: cast_nullable_to_non_nullable
              as bool,
      allowHeldSales: null == allowHeldSales
          ? _self.allowHeldSales
          : allowHeldSales // ignore: cast_nullable_to_non_nullable
              as bool,
      defaultPaymentMethod: null == defaultPaymentMethod
          ? _self.defaultPaymentMethod
          : defaultPaymentMethod // ignore: cast_nullable_to_non_nullable
              as String,
      allowMixedPayments: null == allowMixedPayments
          ? _self.allowMixedPayments
          : allowMixedPayments // ignore: cast_nullable_to_non_nullable
              as bool,
      allowCreditSales: null == allowCreditSales
          ? _self.allowCreditSales
          : allowCreditSales // ignore: cast_nullable_to_non_nullable
              as bool,
      autoSearchBarcode: null == autoSearchBarcode
          ? _self.autoSearchBarcode
          : autoSearchBarcode // ignore: cast_nullable_to_non_nullable
              as bool,
      clearCartAfterSale: null == clearCartAfterSale
          ? _self.clearCartAfterSale
          : clearCartAfterSale // ignore: cast_nullable_to_non_nullable
              as bool,
      updatedBy: freezed == updatedBy
          ? _self.updatedBy
          : updatedBy // ignore: cast_nullable_to_non_nullable
              as int?,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: freezed == updatedAt
          ? _self.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

// dart format on
