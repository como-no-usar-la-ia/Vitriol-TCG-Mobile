// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'library_provider.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$LibraryState {
  List<LibraryItem> get items => throw _privateConstructorUsedError;
  int get total => throw _privateConstructorUsedError;
  int get currentPage => throw _privateConstructorUsedError;
  bool get isLoading => throw _privateConstructorUsedError;
  bool get hasMore => throw _privateConstructorUsedError;
  String? get error => throw _privateConstructorUsedError;
  List<Location> get locations => throw _privateConstructorUsedError;
  LibraryStats? get stats => throw _privateConstructorUsedError;
  String get searchQuery => throw _privateConstructorUsedError;
  String? get filterCondition => throw _privateConstructorUsedError;
  bool? get filterFoil => throw _privateConstructorUsedError;
  String? get filterLocationId => throw _privateConstructorUsedError;

  /// ID of item currently being updated (for loading spinner)
  String? get updatingItemId => throw _privateConstructorUsedError;

  /// Create a copy of LibraryState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $LibraryStateCopyWith<LibraryState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LibraryStateCopyWith<$Res> {
  factory $LibraryStateCopyWith(
          LibraryState value, $Res Function(LibraryState) then) =
      _$LibraryStateCopyWithImpl<$Res, LibraryState>;
  @useResult
  $Res call(
      {List<LibraryItem> items,
      int total,
      int currentPage,
      bool isLoading,
      bool hasMore,
      String? error,
      List<Location> locations,
      LibraryStats? stats,
      String searchQuery,
      String? filterCondition,
      bool? filterFoil,
      String? filterLocationId,
      String? updatingItemId});

  $LibraryStatsCopyWith<$Res>? get stats;
}

/// @nodoc
class _$LibraryStateCopyWithImpl<$Res, $Val extends LibraryState>
    implements $LibraryStateCopyWith<$Res> {
  _$LibraryStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of LibraryState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? items = null,
    Object? total = null,
    Object? currentPage = null,
    Object? isLoading = null,
    Object? hasMore = null,
    Object? error = freezed,
    Object? locations = null,
    Object? stats = freezed,
    Object? searchQuery = null,
    Object? filterCondition = freezed,
    Object? filterFoil = freezed,
    Object? filterLocationId = freezed,
    Object? updatingItemId = freezed,
  }) {
    return _then(_value.copyWith(
      items: null == items
          ? _value.items
          : items // ignore: cast_nullable_to_non_nullable
              as List<LibraryItem>,
      total: null == total
          ? _value.total
          : total // ignore: cast_nullable_to_non_nullable
              as int,
      currentPage: null == currentPage
          ? _value.currentPage
          : currentPage // ignore: cast_nullable_to_non_nullable
              as int,
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      hasMore: null == hasMore
          ? _value.hasMore
          : hasMore // ignore: cast_nullable_to_non_nullable
              as bool,
      error: freezed == error
          ? _value.error
          : error // ignore: cast_nullable_to_non_nullable
              as String?,
      locations: null == locations
          ? _value.locations
          : locations // ignore: cast_nullable_to_non_nullable
              as List<Location>,
      stats: freezed == stats
          ? _value.stats
          : stats // ignore: cast_nullable_to_non_nullable
              as LibraryStats?,
      searchQuery: null == searchQuery
          ? _value.searchQuery
          : searchQuery // ignore: cast_nullable_to_non_nullable
              as String,
      filterCondition: freezed == filterCondition
          ? _value.filterCondition
          : filterCondition // ignore: cast_nullable_to_non_nullable
              as String?,
      filterFoil: freezed == filterFoil
          ? _value.filterFoil
          : filterFoil // ignore: cast_nullable_to_non_nullable
              as bool?,
      filterLocationId: freezed == filterLocationId
          ? _value.filterLocationId
          : filterLocationId // ignore: cast_nullable_to_non_nullable
              as String?,
      updatingItemId: freezed == updatingItemId
          ? _value.updatingItemId
          : updatingItemId // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }

  /// Create a copy of LibraryState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $LibraryStatsCopyWith<$Res>? get stats {
    if (_value.stats == null) {
      return null;
    }

    return $LibraryStatsCopyWith<$Res>(_value.stats!, (value) {
      return _then(_value.copyWith(stats: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$LibraryStateImplCopyWith<$Res>
    implements $LibraryStateCopyWith<$Res> {
  factory _$$LibraryStateImplCopyWith(
          _$LibraryStateImpl value, $Res Function(_$LibraryStateImpl) then) =
      __$$LibraryStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {List<LibraryItem> items,
      int total,
      int currentPage,
      bool isLoading,
      bool hasMore,
      String? error,
      List<Location> locations,
      LibraryStats? stats,
      String searchQuery,
      String? filterCondition,
      bool? filterFoil,
      String? filterLocationId,
      String? updatingItemId});

  @override
  $LibraryStatsCopyWith<$Res>? get stats;
}

/// @nodoc
class __$$LibraryStateImplCopyWithImpl<$Res>
    extends _$LibraryStateCopyWithImpl<$Res, _$LibraryStateImpl>
    implements _$$LibraryStateImplCopyWith<$Res> {
  __$$LibraryStateImplCopyWithImpl(
      _$LibraryStateImpl _value, $Res Function(_$LibraryStateImpl) _then)
      : super(_value, _then);

  /// Create a copy of LibraryState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? items = null,
    Object? total = null,
    Object? currentPage = null,
    Object? isLoading = null,
    Object? hasMore = null,
    Object? error = freezed,
    Object? locations = null,
    Object? stats = freezed,
    Object? searchQuery = null,
    Object? filterCondition = freezed,
    Object? filterFoil = freezed,
    Object? filterLocationId = freezed,
    Object? updatingItemId = freezed,
  }) {
    return _then(_$LibraryStateImpl(
      items: null == items
          ? _value._items
          : items // ignore: cast_nullable_to_non_nullable
              as List<LibraryItem>,
      total: null == total
          ? _value.total
          : total // ignore: cast_nullable_to_non_nullable
              as int,
      currentPage: null == currentPage
          ? _value.currentPage
          : currentPage // ignore: cast_nullable_to_non_nullable
              as int,
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      hasMore: null == hasMore
          ? _value.hasMore
          : hasMore // ignore: cast_nullable_to_non_nullable
              as bool,
      error: freezed == error
          ? _value.error
          : error // ignore: cast_nullable_to_non_nullable
              as String?,
      locations: null == locations
          ? _value._locations
          : locations // ignore: cast_nullable_to_non_nullable
              as List<Location>,
      stats: freezed == stats
          ? _value.stats
          : stats // ignore: cast_nullable_to_non_nullable
              as LibraryStats?,
      searchQuery: null == searchQuery
          ? _value.searchQuery
          : searchQuery // ignore: cast_nullable_to_non_nullable
              as String,
      filterCondition: freezed == filterCondition
          ? _value.filterCondition
          : filterCondition // ignore: cast_nullable_to_non_nullable
              as String?,
      filterFoil: freezed == filterFoil
          ? _value.filterFoil
          : filterFoil // ignore: cast_nullable_to_non_nullable
              as bool?,
      filterLocationId: freezed == filterLocationId
          ? _value.filterLocationId
          : filterLocationId // ignore: cast_nullable_to_non_nullable
              as String?,
      updatingItemId: freezed == updatingItemId
          ? _value.updatingItemId
          : updatingItemId // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _$LibraryStateImpl with DiagnosticableTreeMixin implements _LibraryState {
  const _$LibraryStateImpl(
      {final List<LibraryItem> items = const [],
      this.total = 0,
      this.currentPage = 1,
      this.isLoading = false,
      this.hasMore = false,
      this.error,
      final List<Location> locations = const [],
      this.stats,
      this.searchQuery = '',
      this.filterCondition,
      this.filterFoil,
      this.filterLocationId,
      this.updatingItemId})
      : _items = items,
        _locations = locations;

  final List<LibraryItem> _items;
  @override
  @JsonKey()
  List<LibraryItem> get items {
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_items);
  }

  @override
  @JsonKey()
  final int total;
  @override
  @JsonKey()
  final int currentPage;
  @override
  @JsonKey()
  final bool isLoading;
  @override
  @JsonKey()
  final bool hasMore;
  @override
  final String? error;
  final List<Location> _locations;
  @override
  @JsonKey()
  List<Location> get locations {
    if (_locations is EqualUnmodifiableListView) return _locations;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_locations);
  }

  @override
  final LibraryStats? stats;
  @override
  @JsonKey()
  final String searchQuery;
  @override
  final String? filterCondition;
  @override
  final bool? filterFoil;
  @override
  final String? filterLocationId;

  /// ID of item currently being updated (for loading spinner)
  @override
  final String? updatingItemId;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'LibraryState(items: $items, total: $total, currentPage: $currentPage, isLoading: $isLoading, hasMore: $hasMore, error: $error, locations: $locations, stats: $stats, searchQuery: $searchQuery, filterCondition: $filterCondition, filterFoil: $filterFoil, filterLocationId: $filterLocationId, updatingItemId: $updatingItemId)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'LibraryState'))
      ..add(DiagnosticsProperty('items', items))
      ..add(DiagnosticsProperty('total', total))
      ..add(DiagnosticsProperty('currentPage', currentPage))
      ..add(DiagnosticsProperty('isLoading', isLoading))
      ..add(DiagnosticsProperty('hasMore', hasMore))
      ..add(DiagnosticsProperty('error', error))
      ..add(DiagnosticsProperty('locations', locations))
      ..add(DiagnosticsProperty('stats', stats))
      ..add(DiagnosticsProperty('searchQuery', searchQuery))
      ..add(DiagnosticsProperty('filterCondition', filterCondition))
      ..add(DiagnosticsProperty('filterFoil', filterFoil))
      ..add(DiagnosticsProperty('filterLocationId', filterLocationId))
      ..add(DiagnosticsProperty('updatingItemId', updatingItemId));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LibraryStateImpl &&
            const DeepCollectionEquality().equals(other._items, _items) &&
            (identical(other.total, total) || other.total == total) &&
            (identical(other.currentPage, currentPage) ||
                other.currentPage == currentPage) &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.hasMore, hasMore) || other.hasMore == hasMore) &&
            (identical(other.error, error) || other.error == error) &&
            const DeepCollectionEquality()
                .equals(other._locations, _locations) &&
            (identical(other.stats, stats) || other.stats == stats) &&
            (identical(other.searchQuery, searchQuery) ||
                other.searchQuery == searchQuery) &&
            (identical(other.filterCondition, filterCondition) ||
                other.filterCondition == filterCondition) &&
            (identical(other.filterFoil, filterFoil) ||
                other.filterFoil == filterFoil) &&
            (identical(other.filterLocationId, filterLocationId) ||
                other.filterLocationId == filterLocationId) &&
            (identical(other.updatingItemId, updatingItemId) ||
                other.updatingItemId == updatingItemId));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_items),
      total,
      currentPage,
      isLoading,
      hasMore,
      error,
      const DeepCollectionEquality().hash(_locations),
      stats,
      searchQuery,
      filterCondition,
      filterFoil,
      filterLocationId,
      updatingItemId);

  /// Create a copy of LibraryState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LibraryStateImplCopyWith<_$LibraryStateImpl> get copyWith =>
      __$$LibraryStateImplCopyWithImpl<_$LibraryStateImpl>(this, _$identity);
}

abstract class _LibraryState implements LibraryState {
  const factory _LibraryState(
      {final List<LibraryItem> items,
      final int total,
      final int currentPage,
      final bool isLoading,
      final bool hasMore,
      final String? error,
      final List<Location> locations,
      final LibraryStats? stats,
      final String searchQuery,
      final String? filterCondition,
      final bool? filterFoil,
      final String? filterLocationId,
      final String? updatingItemId}) = _$LibraryStateImpl;

  @override
  List<LibraryItem> get items;
  @override
  int get total;
  @override
  int get currentPage;
  @override
  bool get isLoading;
  @override
  bool get hasMore;
  @override
  String? get error;
  @override
  List<Location> get locations;
  @override
  LibraryStats? get stats;
  @override
  String get searchQuery;
  @override
  String? get filterCondition;
  @override
  bool? get filterFoil;
  @override
  String? get filterLocationId;

  /// ID of item currently being updated (for loading spinner)
  @override
  String? get updatingItemId;

  /// Create a copy of LibraryState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LibraryStateImplCopyWith<_$LibraryStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
