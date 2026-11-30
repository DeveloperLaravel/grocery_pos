// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_store_params.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CreateStoreParams {
  String? get storeCode;
  String get name;
  String? get description;
  String? get phone;
  String? get email;
  String? get address;
  String? get city;
  bool get isMain;
  bool get isActive;
  String? get notes;

  /// Create a copy of CreateStoreParams
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CreateStoreParamsCopyWith<CreateStoreParams> get copyWith =>
      _$CreateStoreParamsCopyWithImpl<CreateStoreParams>(
          this as CreateStoreParams, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CreateStoreParams &&
            (identical(other.storeCode, storeCode) ||
                other.storeCode == storeCode) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.phone, phone) || other.phone == phone) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.city, city) || other.city == city) &&
            (identical(other.isMain, isMain) || other.isMain == isMain) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @override
  int get hashCode => Object.hash(runtimeType, storeCode, name, description,
      phone, email, address, city, isMain, isActive, notes);

  @override
  String toString() {
    return 'CreateStoreParams(storeCode: $storeCode, name: $name, description: $description, phone: $phone, email: $email, address: $address, city: $city, isMain: $isMain, isActive: $isActive, notes: $notes)';
  }
}

/// @nodoc
abstract mixin class $CreateStoreParamsCopyWith<$Res> {
  factory $CreateStoreParamsCopyWith(
          CreateStoreParams value, $Res Function(CreateStoreParams) _then) =
      _$CreateStoreParamsCopyWithImpl;
  @useResult
  $Res call(
      {String? storeCode,
      String name,
      String? description,
      String? phone,
      String? email,
      String? address,
      String? city,
      bool isMain,
      bool isActive,
      String? notes});
}

/// @nodoc
class _$CreateStoreParamsCopyWithImpl<$Res>
    implements $CreateStoreParamsCopyWith<$Res> {
  _$CreateStoreParamsCopyWithImpl(this._self, this._then);

  final CreateStoreParams _self;
  final $Res Function(CreateStoreParams) _then;

  /// Create a copy of CreateStoreParams
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? storeCode = freezed,
    Object? name = null,
    Object? description = freezed,
    Object? phone = freezed,
    Object? email = freezed,
    Object? address = freezed,
    Object? city = freezed,
    Object? isMain = null,
    Object? isActive = null,
    Object? notes = freezed,
  }) {
    return _then(_self.copyWith(
      storeCode: freezed == storeCode
          ? _self.storeCode
          : storeCode // ignore: cast_nullable_to_non_nullable
              as String?,
      name: null == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      description: freezed == description
          ? _self.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      phone: freezed == phone
          ? _self.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String?,
      email: freezed == email
          ? _self.email
          : email // ignore: cast_nullable_to_non_nullable
              as String?,
      address: freezed == address
          ? _self.address
          : address // ignore: cast_nullable_to_non_nullable
              as String?,
      city: freezed == city
          ? _self.city
          : city // ignore: cast_nullable_to_non_nullable
              as String?,
      isMain: null == isMain
          ? _self.isMain
          : isMain // ignore: cast_nullable_to_non_nullable
              as bool,
      isActive: null == isActive
          ? _self.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
      notes: freezed == notes
          ? _self.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [CreateStoreParams].
extension CreateStoreParamsPatterns on CreateStoreParams {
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
    TResult Function(_CreateStoreParams value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CreateStoreParams() when $default != null:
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
    TResult Function(_CreateStoreParams value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CreateStoreParams():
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
    TResult? Function(_CreateStoreParams value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CreateStoreParams() when $default != null:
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
            String? storeCode,
            String name,
            String? description,
            String? phone,
            String? email,
            String? address,
            String? city,
            bool isMain,
            bool isActive,
            String? notes)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CreateStoreParams() when $default != null:
        return $default(
            _that.storeCode,
            _that.name,
            _that.description,
            _that.phone,
            _that.email,
            _that.address,
            _that.city,
            _that.isMain,
            _that.isActive,
            _that.notes);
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
            String? storeCode,
            String name,
            String? description,
            String? phone,
            String? email,
            String? address,
            String? city,
            bool isMain,
            bool isActive,
            String? notes)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CreateStoreParams():
        return $default(
            _that.storeCode,
            _that.name,
            _that.description,
            _that.phone,
            _that.email,
            _that.address,
            _that.city,
            _that.isMain,
            _that.isActive,
            _that.notes);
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
            String? storeCode,
            String name,
            String? description,
            String? phone,
            String? email,
            String? address,
            String? city,
            bool isMain,
            bool isActive,
            String? notes)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CreateStoreParams() when $default != null:
        return $default(
            _that.storeCode,
            _that.name,
            _that.description,
            _that.phone,
            _that.email,
            _that.address,
            _that.city,
            _that.isMain,
            _that.isActive,
            _that.notes);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _CreateStoreParams implements CreateStoreParams {
  const _CreateStoreParams(
      {this.storeCode,
      required this.name,
      this.description,
      this.phone,
      this.email,
      this.address,
      this.city,
      this.isMain = false,
      this.isActive = true,
      this.notes});

  @override
  final String? storeCode;
  @override
  final String name;
  @override
  final String? description;
  @override
  final String? phone;
  @override
  final String? email;
  @override
  final String? address;
  @override
  final String? city;
  @override
  @JsonKey()
  final bool isMain;
  @override
  @JsonKey()
  final bool isActive;
  @override
  final String? notes;

  /// Create a copy of CreateStoreParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CreateStoreParamsCopyWith<_CreateStoreParams> get copyWith =>
      __$CreateStoreParamsCopyWithImpl<_CreateStoreParams>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _CreateStoreParams &&
            (identical(other.storeCode, storeCode) ||
                other.storeCode == storeCode) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.phone, phone) || other.phone == phone) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.city, city) || other.city == city) &&
            (identical(other.isMain, isMain) || other.isMain == isMain) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @override
  int get hashCode => Object.hash(runtimeType, storeCode, name, description,
      phone, email, address, city, isMain, isActive, notes);

  @override
  String toString() {
    return 'CreateStoreParams(storeCode: $storeCode, name: $name, description: $description, phone: $phone, email: $email, address: $address, city: $city, isMain: $isMain, isActive: $isActive, notes: $notes)';
  }
}

/// @nodoc
abstract mixin class _$CreateStoreParamsCopyWith<$Res>
    implements $CreateStoreParamsCopyWith<$Res> {
  factory _$CreateStoreParamsCopyWith(
          _CreateStoreParams value, $Res Function(_CreateStoreParams) _then) =
      __$CreateStoreParamsCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String? storeCode,
      String name,
      String? description,
      String? phone,
      String? email,
      String? address,
      String? city,
      bool isMain,
      bool isActive,
      String? notes});
}

/// @nodoc
class __$CreateStoreParamsCopyWithImpl<$Res>
    implements _$CreateStoreParamsCopyWith<$Res> {
  __$CreateStoreParamsCopyWithImpl(this._self, this._then);

  final _CreateStoreParams _self;
  final $Res Function(_CreateStoreParams) _then;

  /// Create a copy of CreateStoreParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? storeCode = freezed,
    Object? name = null,
    Object? description = freezed,
    Object? phone = freezed,
    Object? email = freezed,
    Object? address = freezed,
    Object? city = freezed,
    Object? isMain = null,
    Object? isActive = null,
    Object? notes = freezed,
  }) {
    return _then(_CreateStoreParams(
      storeCode: freezed == storeCode
          ? _self.storeCode
          : storeCode // ignore: cast_nullable_to_non_nullable
              as String?,
      name: null == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      description: freezed == description
          ? _self.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      phone: freezed == phone
          ? _self.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String?,
      email: freezed == email
          ? _self.email
          : email // ignore: cast_nullable_to_non_nullable
              as String?,
      address: freezed == address
          ? _self.address
          : address // ignore: cast_nullable_to_non_nullable
              as String?,
      city: freezed == city
          ? _self.city
          : city // ignore: cast_nullable_to_non_nullable
              as String?,
      isMain: null == isMain
          ? _self.isMain
          : isMain // ignore: cast_nullable_to_non_nullable
              as bool,
      isActive: null == isActive
          ? _self.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
      notes: freezed == notes
          ? _self.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
