// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'number_sequence_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$NumberSequenceModel {
  int get id;
  String get sequenceKey;
  String get name;
  String? get prefix;
  String? get suffix;
  int get currentValue;
  int get paddingLength;
  int get startValue;
  int get incrementBy;
  bool get isActive;
  DateTime? get lastGeneratedAt;
  DateTime get createdAt;
  DateTime get updatedAt;

  /// Create a copy of NumberSequenceModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $NumberSequenceModelCopyWith<NumberSequenceModel> get copyWith =>
      _$NumberSequenceModelCopyWithImpl<NumberSequenceModel>(
          this as NumberSequenceModel, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is NumberSequenceModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.sequenceKey, sequenceKey) ||
                other.sequenceKey == sequenceKey) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.prefix, prefix) || other.prefix == prefix) &&
            (identical(other.suffix, suffix) || other.suffix == suffix) &&
            (identical(other.currentValue, currentValue) ||
                other.currentValue == currentValue) &&
            (identical(other.paddingLength, paddingLength) ||
                other.paddingLength == paddingLength) &&
            (identical(other.startValue, startValue) ||
                other.startValue == startValue) &&
            (identical(other.incrementBy, incrementBy) ||
                other.incrementBy == incrementBy) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
            (identical(other.lastGeneratedAt, lastGeneratedAt) ||
                other.lastGeneratedAt == lastGeneratedAt) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      sequenceKey,
      name,
      prefix,
      suffix,
      currentValue,
      paddingLength,
      startValue,
      incrementBy,
      isActive,
      lastGeneratedAt,
      createdAt,
      updatedAt);

  @override
  String toString() {
    return 'NumberSequenceModel(id: $id, sequenceKey: $sequenceKey, name: $name, prefix: $prefix, suffix: $suffix, currentValue: $currentValue, paddingLength: $paddingLength, startValue: $startValue, incrementBy: $incrementBy, isActive: $isActive, lastGeneratedAt: $lastGeneratedAt, createdAt: $createdAt, updatedAt: $updatedAt)';
  }
}

/// @nodoc
abstract mixin class $NumberSequenceModelCopyWith<$Res> {
  factory $NumberSequenceModelCopyWith(
          NumberSequenceModel value, $Res Function(NumberSequenceModel) _then) =
      _$NumberSequenceModelCopyWithImpl;
  @useResult
  $Res call(
      {int id,
      String sequenceKey,
      String name,
      String? prefix,
      String? suffix,
      int currentValue,
      int paddingLength,
      int startValue,
      int incrementBy,
      bool isActive,
      DateTime? lastGeneratedAt,
      DateTime createdAt,
      DateTime updatedAt});
}

/// @nodoc
class _$NumberSequenceModelCopyWithImpl<$Res>
    implements $NumberSequenceModelCopyWith<$Res> {
  _$NumberSequenceModelCopyWithImpl(this._self, this._then);

  final NumberSequenceModel _self;
  final $Res Function(NumberSequenceModel) _then;

  /// Create a copy of NumberSequenceModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? sequenceKey = null,
    Object? name = null,
    Object? prefix = freezed,
    Object? suffix = freezed,
    Object? currentValue = null,
    Object? paddingLength = null,
    Object? startValue = null,
    Object? incrementBy = null,
    Object? isActive = null,
    Object? lastGeneratedAt = freezed,
    Object? createdAt = null,
    Object? updatedAt = null,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      sequenceKey: null == sequenceKey
          ? _self.sequenceKey
          : sequenceKey // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      prefix: freezed == prefix
          ? _self.prefix
          : prefix // ignore: cast_nullable_to_non_nullable
              as String?,
      suffix: freezed == suffix
          ? _self.suffix
          : suffix // ignore: cast_nullable_to_non_nullable
              as String?,
      currentValue: null == currentValue
          ? _self.currentValue
          : currentValue // ignore: cast_nullable_to_non_nullable
              as int,
      paddingLength: null == paddingLength
          ? _self.paddingLength
          : paddingLength // ignore: cast_nullable_to_non_nullable
              as int,
      startValue: null == startValue
          ? _self.startValue
          : startValue // ignore: cast_nullable_to_non_nullable
              as int,
      incrementBy: null == incrementBy
          ? _self.incrementBy
          : incrementBy // ignore: cast_nullable_to_non_nullable
              as int,
      isActive: null == isActive
          ? _self.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
      lastGeneratedAt: freezed == lastGeneratedAt
          ? _self.lastGeneratedAt
          : lastGeneratedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _self.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// Adds pattern-matching-related methods to [NumberSequenceModel].
extension NumberSequenceModelPatterns on NumberSequenceModel {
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
    TResult Function(_NumberSequenceModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _NumberSequenceModel() when $default != null:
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
    TResult Function(_NumberSequenceModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _NumberSequenceModel():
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
    TResult? Function(_NumberSequenceModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _NumberSequenceModel() when $default != null:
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
            String sequenceKey,
            String name,
            String? prefix,
            String? suffix,
            int currentValue,
            int paddingLength,
            int startValue,
            int incrementBy,
            bool isActive,
            DateTime? lastGeneratedAt,
            DateTime createdAt,
            DateTime updatedAt)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _NumberSequenceModel() when $default != null:
        return $default(
            _that.id,
            _that.sequenceKey,
            _that.name,
            _that.prefix,
            _that.suffix,
            _that.currentValue,
            _that.paddingLength,
            _that.startValue,
            _that.incrementBy,
            _that.isActive,
            _that.lastGeneratedAt,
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
            String sequenceKey,
            String name,
            String? prefix,
            String? suffix,
            int currentValue,
            int paddingLength,
            int startValue,
            int incrementBy,
            bool isActive,
            DateTime? lastGeneratedAt,
            DateTime createdAt,
            DateTime updatedAt)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _NumberSequenceModel():
        return $default(
            _that.id,
            _that.sequenceKey,
            _that.name,
            _that.prefix,
            _that.suffix,
            _that.currentValue,
            _that.paddingLength,
            _that.startValue,
            _that.incrementBy,
            _that.isActive,
            _that.lastGeneratedAt,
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
            String sequenceKey,
            String name,
            String? prefix,
            String? suffix,
            int currentValue,
            int paddingLength,
            int startValue,
            int incrementBy,
            bool isActive,
            DateTime? lastGeneratedAt,
            DateTime createdAt,
            DateTime updatedAt)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _NumberSequenceModel() when $default != null:
        return $default(
            _that.id,
            _that.sequenceKey,
            _that.name,
            _that.prefix,
            _that.suffix,
            _that.currentValue,
            _that.paddingLength,
            _that.startValue,
            _that.incrementBy,
            _that.isActive,
            _that.lastGeneratedAt,
            _that.createdAt,
            _that.updatedAt);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _NumberSequenceModel implements NumberSequenceModel {
  const _NumberSequenceModel(
      {required this.id,
      required this.sequenceKey,
      required this.name,
      this.prefix,
      this.suffix,
      required this.currentValue,
      required this.paddingLength,
      required this.startValue,
      required this.incrementBy,
      required this.isActive,
      this.lastGeneratedAt,
      required this.createdAt,
      required this.updatedAt});

  @override
  final int id;
  @override
  final String sequenceKey;
  @override
  final String name;
  @override
  final String? prefix;
  @override
  final String? suffix;
  @override
  final int currentValue;
  @override
  final int paddingLength;
  @override
  final int startValue;
  @override
  final int incrementBy;
  @override
  final bool isActive;
  @override
  final DateTime? lastGeneratedAt;
  @override
  final DateTime createdAt;
  @override
  final DateTime updatedAt;

  /// Create a copy of NumberSequenceModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$NumberSequenceModelCopyWith<_NumberSequenceModel> get copyWith =>
      __$NumberSequenceModelCopyWithImpl<_NumberSequenceModel>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _NumberSequenceModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.sequenceKey, sequenceKey) ||
                other.sequenceKey == sequenceKey) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.prefix, prefix) || other.prefix == prefix) &&
            (identical(other.suffix, suffix) || other.suffix == suffix) &&
            (identical(other.currentValue, currentValue) ||
                other.currentValue == currentValue) &&
            (identical(other.paddingLength, paddingLength) ||
                other.paddingLength == paddingLength) &&
            (identical(other.startValue, startValue) ||
                other.startValue == startValue) &&
            (identical(other.incrementBy, incrementBy) ||
                other.incrementBy == incrementBy) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
            (identical(other.lastGeneratedAt, lastGeneratedAt) ||
                other.lastGeneratedAt == lastGeneratedAt) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      sequenceKey,
      name,
      prefix,
      suffix,
      currentValue,
      paddingLength,
      startValue,
      incrementBy,
      isActive,
      lastGeneratedAt,
      createdAt,
      updatedAt);

  @override
  String toString() {
    return 'NumberSequenceModel(id: $id, sequenceKey: $sequenceKey, name: $name, prefix: $prefix, suffix: $suffix, currentValue: $currentValue, paddingLength: $paddingLength, startValue: $startValue, incrementBy: $incrementBy, isActive: $isActive, lastGeneratedAt: $lastGeneratedAt, createdAt: $createdAt, updatedAt: $updatedAt)';
  }
}

/// @nodoc
abstract mixin class _$NumberSequenceModelCopyWith<$Res>
    implements $NumberSequenceModelCopyWith<$Res> {
  factory _$NumberSequenceModelCopyWith(_NumberSequenceModel value,
          $Res Function(_NumberSequenceModel) _then) =
      __$NumberSequenceModelCopyWithImpl;
  @override
  @useResult
  $Res call(
      {int id,
      String sequenceKey,
      String name,
      String? prefix,
      String? suffix,
      int currentValue,
      int paddingLength,
      int startValue,
      int incrementBy,
      bool isActive,
      DateTime? lastGeneratedAt,
      DateTime createdAt,
      DateTime updatedAt});
}

/// @nodoc
class __$NumberSequenceModelCopyWithImpl<$Res>
    implements _$NumberSequenceModelCopyWith<$Res> {
  __$NumberSequenceModelCopyWithImpl(this._self, this._then);

  final _NumberSequenceModel _self;
  final $Res Function(_NumberSequenceModel) _then;

  /// Create a copy of NumberSequenceModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? sequenceKey = null,
    Object? name = null,
    Object? prefix = freezed,
    Object? suffix = freezed,
    Object? currentValue = null,
    Object? paddingLength = null,
    Object? startValue = null,
    Object? incrementBy = null,
    Object? isActive = null,
    Object? lastGeneratedAt = freezed,
    Object? createdAt = null,
    Object? updatedAt = null,
  }) {
    return _then(_NumberSequenceModel(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      sequenceKey: null == sequenceKey
          ? _self.sequenceKey
          : sequenceKey // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      prefix: freezed == prefix
          ? _self.prefix
          : prefix // ignore: cast_nullable_to_non_nullable
              as String?,
      suffix: freezed == suffix
          ? _self.suffix
          : suffix // ignore: cast_nullable_to_non_nullable
              as String?,
      currentValue: null == currentValue
          ? _self.currentValue
          : currentValue // ignore: cast_nullable_to_non_nullable
              as int,
      paddingLength: null == paddingLength
          ? _self.paddingLength
          : paddingLength // ignore: cast_nullable_to_non_nullable
              as int,
      startValue: null == startValue
          ? _self.startValue
          : startValue // ignore: cast_nullable_to_non_nullable
              as int,
      incrementBy: null == incrementBy
          ? _self.incrementBy
          : incrementBy // ignore: cast_nullable_to_non_nullable
              as int,
      isActive: null == isActive
          ? _self.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
      lastGeneratedAt: freezed == lastGeneratedAt
          ? _self.lastGeneratedAt
          : lastGeneratedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _self.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

// dart format on
