// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'search_provider.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$SearchState {
  String get query => throw _privateConstructorUsedError;
  SearchScope get scope => throw _privateConstructorUsedError;
  String? get gameId => throw _privateConstructorUsedError;
  String? get formatName => throw _privateConstructorUsedError;
  List<Game> get games => throw _privateConstructorUsedError;
  List<GameFormat> get formats => throw _privateConstructorUsedError;
  List<HybridSearchResult> get catalogResults =>
      throw _privateConstructorUsedError;
  List<CollectionSearchResult> get collectionResults =>
      throw _privateConstructorUsedError;
  bool get isLoading => throw _privateConstructorUsedError;
  bool get hasSearched => throw _privateConstructorUsedError;
  String? get error => throw _privateConstructorUsedError;

  /// Create a copy of SearchState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SearchStateCopyWith<SearchState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SearchStateCopyWith<$Res> {
  factory $SearchStateCopyWith(
          SearchState value, $Res Function(SearchState) then) =
      _$SearchStateCopyWithImpl<$Res, SearchState>;
  @useResult
  $Res call(
      {String query,
      SearchScope scope,
      String? gameId,
      String? formatName,
      List<Game> games,
      List<GameFormat> formats,
      List<HybridSearchResult> catalogResults,
      List<CollectionSearchResult> collectionResults,
      bool isLoading,
      bool hasSearched,
      String? error});
}

/// @nodoc
class _$SearchStateCopyWithImpl<$Res, $Val extends SearchState>
    implements $SearchStateCopyWith<$Res> {
  _$SearchStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SearchState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? query = null,
    Object? scope = null,
    Object? gameId = freezed,
    Object? formatName = freezed,
    Object? games = null,
    Object? formats = null,
    Object? catalogResults = null,
    Object? collectionResults = null,
    Object? isLoading = null,
    Object? hasSearched = null,
    Object? error = freezed,
  }) {
    return _then(_value.copyWith(
      query: null == query
          ? _value.query
          : query // ignore: cast_nullable_to_non_nullable
              as String,
      scope: null == scope
          ? _value.scope
          : scope // ignore: cast_nullable_to_non_nullable
              as SearchScope,
      gameId: freezed == gameId
          ? _value.gameId
          : gameId // ignore: cast_nullable_to_non_nullable
              as String?,
      formatName: freezed == formatName
          ? _value.formatName
          : formatName // ignore: cast_nullable_to_non_nullable
              as String?,
      games: null == games
          ? _value.games
          : games // ignore: cast_nullable_to_non_nullable
              as List<Game>,
      formats: null == formats
          ? _value.formats
          : formats // ignore: cast_nullable_to_non_nullable
              as List<GameFormat>,
      catalogResults: null == catalogResults
          ? _value.catalogResults
          : catalogResults // ignore: cast_nullable_to_non_nullable
              as List<HybridSearchResult>,
      collectionResults: null == collectionResults
          ? _value.collectionResults
          : collectionResults // ignore: cast_nullable_to_non_nullable
              as List<CollectionSearchResult>,
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      hasSearched: null == hasSearched
          ? _value.hasSearched
          : hasSearched // ignore: cast_nullable_to_non_nullable
              as bool,
      error: freezed == error
          ? _value.error
          : error // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SearchStateImplCopyWith<$Res>
    implements $SearchStateCopyWith<$Res> {
  factory _$$SearchStateImplCopyWith(
          _$SearchStateImpl value, $Res Function(_$SearchStateImpl) then) =
      __$$SearchStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String query,
      SearchScope scope,
      String? gameId,
      String? formatName,
      List<Game> games,
      List<GameFormat> formats,
      List<HybridSearchResult> catalogResults,
      List<CollectionSearchResult> collectionResults,
      bool isLoading,
      bool hasSearched,
      String? error});
}

/// @nodoc
class __$$SearchStateImplCopyWithImpl<$Res>
    extends _$SearchStateCopyWithImpl<$Res, _$SearchStateImpl>
    implements _$$SearchStateImplCopyWith<$Res> {
  __$$SearchStateImplCopyWithImpl(
      _$SearchStateImpl _value, $Res Function(_$SearchStateImpl) _then)
      : super(_value, _then);

  /// Create a copy of SearchState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? query = null,
    Object? scope = null,
    Object? gameId = freezed,
    Object? formatName = freezed,
    Object? games = null,
    Object? formats = null,
    Object? catalogResults = null,
    Object? collectionResults = null,
    Object? isLoading = null,
    Object? hasSearched = null,
    Object? error = freezed,
  }) {
    return _then(_$SearchStateImpl(
      query: null == query
          ? _value.query
          : query // ignore: cast_nullable_to_non_nullable
              as String,
      scope: null == scope
          ? _value.scope
          : scope // ignore: cast_nullable_to_non_nullable
              as SearchScope,
      gameId: freezed == gameId
          ? _value.gameId
          : gameId // ignore: cast_nullable_to_non_nullable
              as String?,
      formatName: freezed == formatName
          ? _value.formatName
          : formatName // ignore: cast_nullable_to_non_nullable
              as String?,
      games: null == games
          ? _value._games
          : games // ignore: cast_nullable_to_non_nullable
              as List<Game>,
      formats: null == formats
          ? _value._formats
          : formats // ignore: cast_nullable_to_non_nullable
              as List<GameFormat>,
      catalogResults: null == catalogResults
          ? _value._catalogResults
          : catalogResults // ignore: cast_nullable_to_non_nullable
              as List<HybridSearchResult>,
      collectionResults: null == collectionResults
          ? _value._collectionResults
          : collectionResults // ignore: cast_nullable_to_non_nullable
              as List<CollectionSearchResult>,
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      hasSearched: null == hasSearched
          ? _value.hasSearched
          : hasSearched // ignore: cast_nullable_to_non_nullable
              as bool,
      error: freezed == error
          ? _value.error
          : error // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _$SearchStateImpl with DiagnosticableTreeMixin implements _SearchState {
  const _$SearchStateImpl(
      {this.query = '',
      this.scope = SearchScope.catalog,
      this.gameId,
      this.formatName,
      final List<Game> games = const [],
      final List<GameFormat> formats = const [],
      final List<HybridSearchResult> catalogResults = const [],
      final List<CollectionSearchResult> collectionResults = const [],
      this.isLoading = false,
      this.hasSearched = false,
      this.error})
      : _games = games,
        _formats = formats,
        _catalogResults = catalogResults,
        _collectionResults = collectionResults;

  @override
  @JsonKey()
  final String query;
  @override
  @JsonKey()
  final SearchScope scope;
  @override
  final String? gameId;
  @override
  final String? formatName;
  final List<Game> _games;
  @override
  @JsonKey()
  List<Game> get games {
    if (_games is EqualUnmodifiableListView) return _games;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_games);
  }

  final List<GameFormat> _formats;
  @override
  @JsonKey()
  List<GameFormat> get formats {
    if (_formats is EqualUnmodifiableListView) return _formats;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_formats);
  }

  final List<HybridSearchResult> _catalogResults;
  @override
  @JsonKey()
  List<HybridSearchResult> get catalogResults {
    if (_catalogResults is EqualUnmodifiableListView) return _catalogResults;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_catalogResults);
  }

  final List<CollectionSearchResult> _collectionResults;
  @override
  @JsonKey()
  List<CollectionSearchResult> get collectionResults {
    if (_collectionResults is EqualUnmodifiableListView)
      return _collectionResults;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_collectionResults);
  }

  @override
  @JsonKey()
  final bool isLoading;
  @override
  @JsonKey()
  final bool hasSearched;
  @override
  final String? error;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'SearchState(query: $query, scope: $scope, gameId: $gameId, formatName: $formatName, games: $games, formats: $formats, catalogResults: $catalogResults, collectionResults: $collectionResults, isLoading: $isLoading, hasSearched: $hasSearched, error: $error)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'SearchState'))
      ..add(DiagnosticsProperty('query', query))
      ..add(DiagnosticsProperty('scope', scope))
      ..add(DiagnosticsProperty('gameId', gameId))
      ..add(DiagnosticsProperty('formatName', formatName))
      ..add(DiagnosticsProperty('games', games))
      ..add(DiagnosticsProperty('formats', formats))
      ..add(DiagnosticsProperty('catalogResults', catalogResults))
      ..add(DiagnosticsProperty('collectionResults', collectionResults))
      ..add(DiagnosticsProperty('isLoading', isLoading))
      ..add(DiagnosticsProperty('hasSearched', hasSearched))
      ..add(DiagnosticsProperty('error', error));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SearchStateImpl &&
            (identical(other.query, query) || other.query == query) &&
            (identical(other.scope, scope) || other.scope == scope) &&
            (identical(other.gameId, gameId) || other.gameId == gameId) &&
            (identical(other.formatName, formatName) ||
                other.formatName == formatName) &&
            const DeepCollectionEquality().equals(other._games, _games) &&
            const DeepCollectionEquality().equals(other._formats, _formats) &&
            const DeepCollectionEquality()
                .equals(other._catalogResults, _catalogResults) &&
            const DeepCollectionEquality()
                .equals(other._collectionResults, _collectionResults) &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.hasSearched, hasSearched) ||
                other.hasSearched == hasSearched) &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      query,
      scope,
      gameId,
      formatName,
      const DeepCollectionEquality().hash(_games),
      const DeepCollectionEquality().hash(_formats),
      const DeepCollectionEquality().hash(_catalogResults),
      const DeepCollectionEquality().hash(_collectionResults),
      isLoading,
      hasSearched,
      error);

  /// Create a copy of SearchState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SearchStateImplCopyWith<_$SearchStateImpl> get copyWith =>
      __$$SearchStateImplCopyWithImpl<_$SearchStateImpl>(this, _$identity);
}

abstract class _SearchState implements SearchState {
  const factory _SearchState(
      {final String query,
      final SearchScope scope,
      final String? gameId,
      final String? formatName,
      final List<Game> games,
      final List<GameFormat> formats,
      final List<HybridSearchResult> catalogResults,
      final List<CollectionSearchResult> collectionResults,
      final bool isLoading,
      final bool hasSearched,
      final String? error}) = _$SearchStateImpl;

  @override
  String get query;
  @override
  SearchScope get scope;
  @override
  String? get gameId;
  @override
  String? get formatName;
  @override
  List<Game> get games;
  @override
  List<GameFormat> get formats;
  @override
  List<HybridSearchResult> get catalogResults;
  @override
  List<CollectionSearchResult> get collectionResults;
  @override
  bool get isLoading;
  @override
  bool get hasSearched;
  @override
  String? get error;

  /// Create a copy of SearchState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SearchStateImplCopyWith<_$SearchStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
