// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'deck_provider.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$DeckState {
  List<Deck> get items => throw _privateConstructorUsedError;
  bool get isLoading => throw _privateConstructorUsedError;
  bool get showArchived => throw _privateConstructorUsedError;
  String? get error => throw _privateConstructorUsedError;

  /// Create a copy of DeckState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DeckStateCopyWith<DeckState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DeckStateCopyWith<$Res> {
  factory $DeckStateCopyWith(DeckState value, $Res Function(DeckState) then) =
      _$DeckStateCopyWithImpl<$Res, DeckState>;
  @useResult
  $Res call(
      {List<Deck> items, bool isLoading, bool showArchived, String? error});
}

/// @nodoc
class _$DeckStateCopyWithImpl<$Res, $Val extends DeckState>
    implements $DeckStateCopyWith<$Res> {
  _$DeckStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DeckState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? items = null,
    Object? isLoading = null,
    Object? showArchived = null,
    Object? error = freezed,
  }) {
    return _then(_value.copyWith(
      items: null == items
          ? _value.items
          : items // ignore: cast_nullable_to_non_nullable
              as List<Deck>,
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      showArchived: null == showArchived
          ? _value.showArchived
          : showArchived // ignore: cast_nullable_to_non_nullable
              as bool,
      error: freezed == error
          ? _value.error
          : error // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DeckStateImplCopyWith<$Res>
    implements $DeckStateCopyWith<$Res> {
  factory _$$DeckStateImplCopyWith(
          _$DeckStateImpl value, $Res Function(_$DeckStateImpl) then) =
      __$$DeckStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {List<Deck> items, bool isLoading, bool showArchived, String? error});
}

/// @nodoc
class __$$DeckStateImplCopyWithImpl<$Res>
    extends _$DeckStateCopyWithImpl<$Res, _$DeckStateImpl>
    implements _$$DeckStateImplCopyWith<$Res> {
  __$$DeckStateImplCopyWithImpl(
      _$DeckStateImpl _value, $Res Function(_$DeckStateImpl) _then)
      : super(_value, _then);

  /// Create a copy of DeckState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? items = null,
    Object? isLoading = null,
    Object? showArchived = null,
    Object? error = freezed,
  }) {
    return _then(_$DeckStateImpl(
      items: null == items
          ? _value._items
          : items // ignore: cast_nullable_to_non_nullable
              as List<Deck>,
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      showArchived: null == showArchived
          ? _value.showArchived
          : showArchived // ignore: cast_nullable_to_non_nullable
              as bool,
      error: freezed == error
          ? _value.error
          : error // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _$DeckStateImpl implements _DeckState {
  const _$DeckStateImpl(
      {final List<Deck> items = const [],
      this.isLoading = false,
      this.showArchived = false,
      this.error})
      : _items = items;

  final List<Deck> _items;
  @override
  @JsonKey()
  List<Deck> get items {
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_items);
  }

  @override
  @JsonKey()
  final bool isLoading;
  @override
  @JsonKey()
  final bool showArchived;
  @override
  final String? error;

  @override
  String toString() {
    return 'DeckState(items: $items, isLoading: $isLoading, showArchived: $showArchived, error: $error)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DeckStateImpl &&
            const DeepCollectionEquality().equals(other._items, _items) &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.showArchived, showArchived) ||
                other.showArchived == showArchived) &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_items),
      isLoading,
      showArchived,
      error);

  /// Create a copy of DeckState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DeckStateImplCopyWith<_$DeckStateImpl> get copyWith =>
      __$$DeckStateImplCopyWithImpl<_$DeckStateImpl>(this, _$identity);
}

abstract class _DeckState implements DeckState {
  const factory _DeckState(
      {final List<Deck> items,
      final bool isLoading,
      final bool showArchived,
      final String? error}) = _$DeckStateImpl;

  @override
  List<Deck> get items;
  @override
  bool get isLoading;
  @override
  bool get showArchived;
  @override
  String? get error;

  /// Create a copy of DeckState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DeckStateImplCopyWith<_$DeckStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
