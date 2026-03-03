// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'deck_suggestions.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

DeckReference _$DeckReferenceFromJson(Map<String, dynamic> json) {
  return _DeckReference.fromJson(json);
}

/// @nodoc
mixin _$DeckReference {
  @JsonKey(name: 'deck_id')
  String get deckId => throw _privateConstructorUsedError;
  @JsonKey(name: 'deck_name')
  String get deckName => throw _privateConstructorUsedError;
  int get quantity => throw _privateConstructorUsedError;

  /// Serializes this DeckReference to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DeckReference
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DeckReferenceCopyWith<DeckReference> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DeckReferenceCopyWith<$Res> {
  factory $DeckReferenceCopyWith(
          DeckReference value, $Res Function(DeckReference) then) =
      _$DeckReferenceCopyWithImpl<$Res, DeckReference>;
  @useResult
  $Res call(
      {@JsonKey(name: 'deck_id') String deckId,
      @JsonKey(name: 'deck_name') String deckName,
      int quantity});
}

/// @nodoc
class _$DeckReferenceCopyWithImpl<$Res, $Val extends DeckReference>
    implements $DeckReferenceCopyWith<$Res> {
  _$DeckReferenceCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DeckReference
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? deckId = null,
    Object? deckName = null,
    Object? quantity = null,
  }) {
    return _then(_value.copyWith(
      deckId: null == deckId
          ? _value.deckId
          : deckId // ignore: cast_nullable_to_non_nullable
              as String,
      deckName: null == deckName
          ? _value.deckName
          : deckName // ignore: cast_nullable_to_non_nullable
              as String,
      quantity: null == quantity
          ? _value.quantity
          : quantity // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DeckReferenceImplCopyWith<$Res>
    implements $DeckReferenceCopyWith<$Res> {
  factory _$$DeckReferenceImplCopyWith(
          _$DeckReferenceImpl value, $Res Function(_$DeckReferenceImpl) then) =
      __$$DeckReferenceImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'deck_id') String deckId,
      @JsonKey(name: 'deck_name') String deckName,
      int quantity});
}

/// @nodoc
class __$$DeckReferenceImplCopyWithImpl<$Res>
    extends _$DeckReferenceCopyWithImpl<$Res, _$DeckReferenceImpl>
    implements _$$DeckReferenceImplCopyWith<$Res> {
  __$$DeckReferenceImplCopyWithImpl(
      _$DeckReferenceImpl _value, $Res Function(_$DeckReferenceImpl) _then)
      : super(_value, _then);

  /// Create a copy of DeckReference
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? deckId = null,
    Object? deckName = null,
    Object? quantity = null,
  }) {
    return _then(_$DeckReferenceImpl(
      deckId: null == deckId
          ? _value.deckId
          : deckId // ignore: cast_nullable_to_non_nullable
              as String,
      deckName: null == deckName
          ? _value.deckName
          : deckName // ignore: cast_nullable_to_non_nullable
              as String,
      quantity: null == quantity
          ? _value.quantity
          : quantity // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DeckReferenceImpl implements _DeckReference {
  const _$DeckReferenceImpl(
      {@JsonKey(name: 'deck_id') required this.deckId,
      @JsonKey(name: 'deck_name') required this.deckName,
      required this.quantity});

  factory _$DeckReferenceImpl.fromJson(Map<String, dynamic> json) =>
      _$$DeckReferenceImplFromJson(json);

  @override
  @JsonKey(name: 'deck_id')
  final String deckId;
  @override
  @JsonKey(name: 'deck_name')
  final String deckName;
  @override
  final int quantity;

  @override
  String toString() {
    return 'DeckReference(deckId: $deckId, deckName: $deckName, quantity: $quantity)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DeckReferenceImpl &&
            (identical(other.deckId, deckId) || other.deckId == deckId) &&
            (identical(other.deckName, deckName) ||
                other.deckName == deckName) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, deckId, deckName, quantity);

  /// Create a copy of DeckReference
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DeckReferenceImplCopyWith<_$DeckReferenceImpl> get copyWith =>
      __$$DeckReferenceImplCopyWithImpl<_$DeckReferenceImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DeckReferenceImplToJson(
      this,
    );
  }
}

abstract class _DeckReference implements DeckReference {
  const factory _DeckReference(
      {@JsonKey(name: 'deck_id') required final String deckId,
      @JsonKey(name: 'deck_name') required final String deckName,
      required final int quantity}) = _$DeckReferenceImpl;

  factory _DeckReference.fromJson(Map<String, dynamic> json) =
      _$DeckReferenceImpl.fromJson;

  @override
  @JsonKey(name: 'deck_id')
  String get deckId;
  @override
  @JsonKey(name: 'deck_name')
  String get deckName;
  @override
  int get quantity;

  /// Create a copy of DeckReference
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DeckReferenceImplCopyWith<_$DeckReferenceImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SuggestedCard _$SuggestedCardFromJson(Map<String, dynamic> json) {
  return _SuggestedCard.fromJson(json);
}

/// @nodoc
mixin _$SuggestedCard {
  @JsonKey(name: 'card_name')
  String get cardName => throw _privateConstructorUsedError;
  @JsonKey(name: 'catalog_item_id')
  String get catalogItemId => throw _privateConstructorUsedError;
  String get reason => throw _privateConstructorUsedError;
  @JsonKey(name: 'relevance_score')
  double get relevanceScore => throw _privateConstructorUsedError;
  @JsonKey(name: 'type_line')
  String? get typeLine => throw _privateConstructorUsedError;
  @JsonKey(name: 'mana_cost')
  String? get manaCost => throw _privateConstructorUsedError;
  @JsonKey(name: 'image_uri')
  String? get imageUri =>
      throw _privateConstructorUsedError; // Collection availability
  @JsonKey(name: 'in_collection')
  bool get inCollection => throw _privateConstructorUsedError;
  @JsonKey(name: 'available_count')
  int get availableCount => throw _privateConstructorUsedError;
  @JsonKey(name: 'other_decks')
  List<DeckReference> get otherDecks => throw _privateConstructorUsedError;

  /// Serializes this SuggestedCard to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SuggestedCard
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SuggestedCardCopyWith<SuggestedCard> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SuggestedCardCopyWith<$Res> {
  factory $SuggestedCardCopyWith(
          SuggestedCard value, $Res Function(SuggestedCard) then) =
      _$SuggestedCardCopyWithImpl<$Res, SuggestedCard>;
  @useResult
  $Res call(
      {@JsonKey(name: 'card_name') String cardName,
      @JsonKey(name: 'catalog_item_id') String catalogItemId,
      String reason,
      @JsonKey(name: 'relevance_score') double relevanceScore,
      @JsonKey(name: 'type_line') String? typeLine,
      @JsonKey(name: 'mana_cost') String? manaCost,
      @JsonKey(name: 'image_uri') String? imageUri,
      @JsonKey(name: 'in_collection') bool inCollection,
      @JsonKey(name: 'available_count') int availableCount,
      @JsonKey(name: 'other_decks') List<DeckReference> otherDecks});
}

/// @nodoc
class _$SuggestedCardCopyWithImpl<$Res, $Val extends SuggestedCard>
    implements $SuggestedCardCopyWith<$Res> {
  _$SuggestedCardCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SuggestedCard
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? cardName = null,
    Object? catalogItemId = null,
    Object? reason = null,
    Object? relevanceScore = null,
    Object? typeLine = freezed,
    Object? manaCost = freezed,
    Object? imageUri = freezed,
    Object? inCollection = null,
    Object? availableCount = null,
    Object? otherDecks = null,
  }) {
    return _then(_value.copyWith(
      cardName: null == cardName
          ? _value.cardName
          : cardName // ignore: cast_nullable_to_non_nullable
              as String,
      catalogItemId: null == catalogItemId
          ? _value.catalogItemId
          : catalogItemId // ignore: cast_nullable_to_non_nullable
              as String,
      reason: null == reason
          ? _value.reason
          : reason // ignore: cast_nullable_to_non_nullable
              as String,
      relevanceScore: null == relevanceScore
          ? _value.relevanceScore
          : relevanceScore // ignore: cast_nullable_to_non_nullable
              as double,
      typeLine: freezed == typeLine
          ? _value.typeLine
          : typeLine // ignore: cast_nullable_to_non_nullable
              as String?,
      manaCost: freezed == manaCost
          ? _value.manaCost
          : manaCost // ignore: cast_nullable_to_non_nullable
              as String?,
      imageUri: freezed == imageUri
          ? _value.imageUri
          : imageUri // ignore: cast_nullable_to_non_nullable
              as String?,
      inCollection: null == inCollection
          ? _value.inCollection
          : inCollection // ignore: cast_nullable_to_non_nullable
              as bool,
      availableCount: null == availableCount
          ? _value.availableCount
          : availableCount // ignore: cast_nullable_to_non_nullable
              as int,
      otherDecks: null == otherDecks
          ? _value.otherDecks
          : otherDecks // ignore: cast_nullable_to_non_nullable
              as List<DeckReference>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SuggestedCardImplCopyWith<$Res>
    implements $SuggestedCardCopyWith<$Res> {
  factory _$$SuggestedCardImplCopyWith(
          _$SuggestedCardImpl value, $Res Function(_$SuggestedCardImpl) then) =
      __$$SuggestedCardImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'card_name') String cardName,
      @JsonKey(name: 'catalog_item_id') String catalogItemId,
      String reason,
      @JsonKey(name: 'relevance_score') double relevanceScore,
      @JsonKey(name: 'type_line') String? typeLine,
      @JsonKey(name: 'mana_cost') String? manaCost,
      @JsonKey(name: 'image_uri') String? imageUri,
      @JsonKey(name: 'in_collection') bool inCollection,
      @JsonKey(name: 'available_count') int availableCount,
      @JsonKey(name: 'other_decks') List<DeckReference> otherDecks});
}

/// @nodoc
class __$$SuggestedCardImplCopyWithImpl<$Res>
    extends _$SuggestedCardCopyWithImpl<$Res, _$SuggestedCardImpl>
    implements _$$SuggestedCardImplCopyWith<$Res> {
  __$$SuggestedCardImplCopyWithImpl(
      _$SuggestedCardImpl _value, $Res Function(_$SuggestedCardImpl) _then)
      : super(_value, _then);

  /// Create a copy of SuggestedCard
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? cardName = null,
    Object? catalogItemId = null,
    Object? reason = null,
    Object? relevanceScore = null,
    Object? typeLine = freezed,
    Object? manaCost = freezed,
    Object? imageUri = freezed,
    Object? inCollection = null,
    Object? availableCount = null,
    Object? otherDecks = null,
  }) {
    return _then(_$SuggestedCardImpl(
      cardName: null == cardName
          ? _value.cardName
          : cardName // ignore: cast_nullable_to_non_nullable
              as String,
      catalogItemId: null == catalogItemId
          ? _value.catalogItemId
          : catalogItemId // ignore: cast_nullable_to_non_nullable
              as String,
      reason: null == reason
          ? _value.reason
          : reason // ignore: cast_nullable_to_non_nullable
              as String,
      relevanceScore: null == relevanceScore
          ? _value.relevanceScore
          : relevanceScore // ignore: cast_nullable_to_non_nullable
              as double,
      typeLine: freezed == typeLine
          ? _value.typeLine
          : typeLine // ignore: cast_nullable_to_non_nullable
              as String?,
      manaCost: freezed == manaCost
          ? _value.manaCost
          : manaCost // ignore: cast_nullable_to_non_nullable
              as String?,
      imageUri: freezed == imageUri
          ? _value.imageUri
          : imageUri // ignore: cast_nullable_to_non_nullable
              as String?,
      inCollection: null == inCollection
          ? _value.inCollection
          : inCollection // ignore: cast_nullable_to_non_nullable
              as bool,
      availableCount: null == availableCount
          ? _value.availableCount
          : availableCount // ignore: cast_nullable_to_non_nullable
              as int,
      otherDecks: null == otherDecks
          ? _value._otherDecks
          : otherDecks // ignore: cast_nullable_to_non_nullable
              as List<DeckReference>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SuggestedCardImpl implements _SuggestedCard {
  const _$SuggestedCardImpl(
      {@JsonKey(name: 'card_name') required this.cardName,
      @JsonKey(name: 'catalog_item_id') required this.catalogItemId,
      required this.reason,
      @JsonKey(name: 'relevance_score') required this.relevanceScore,
      @JsonKey(name: 'type_line') this.typeLine,
      @JsonKey(name: 'mana_cost') this.manaCost,
      @JsonKey(name: 'image_uri') this.imageUri,
      @JsonKey(name: 'in_collection') this.inCollection = false,
      @JsonKey(name: 'available_count') this.availableCount = 0,
      @JsonKey(name: 'other_decks')
      final List<DeckReference> otherDecks = const []})
      : _otherDecks = otherDecks;

  factory _$SuggestedCardImpl.fromJson(Map<String, dynamic> json) =>
      _$$SuggestedCardImplFromJson(json);

  @override
  @JsonKey(name: 'card_name')
  final String cardName;
  @override
  @JsonKey(name: 'catalog_item_id')
  final String catalogItemId;
  @override
  final String reason;
  @override
  @JsonKey(name: 'relevance_score')
  final double relevanceScore;
  @override
  @JsonKey(name: 'type_line')
  final String? typeLine;
  @override
  @JsonKey(name: 'mana_cost')
  final String? manaCost;
  @override
  @JsonKey(name: 'image_uri')
  final String? imageUri;
// Collection availability
  @override
  @JsonKey(name: 'in_collection')
  final bool inCollection;
  @override
  @JsonKey(name: 'available_count')
  final int availableCount;
  final List<DeckReference> _otherDecks;
  @override
  @JsonKey(name: 'other_decks')
  List<DeckReference> get otherDecks {
    if (_otherDecks is EqualUnmodifiableListView) return _otherDecks;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_otherDecks);
  }

  @override
  String toString() {
    return 'SuggestedCard(cardName: $cardName, catalogItemId: $catalogItemId, reason: $reason, relevanceScore: $relevanceScore, typeLine: $typeLine, manaCost: $manaCost, imageUri: $imageUri, inCollection: $inCollection, availableCount: $availableCount, otherDecks: $otherDecks)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SuggestedCardImpl &&
            (identical(other.cardName, cardName) ||
                other.cardName == cardName) &&
            (identical(other.catalogItemId, catalogItemId) ||
                other.catalogItemId == catalogItemId) &&
            (identical(other.reason, reason) || other.reason == reason) &&
            (identical(other.relevanceScore, relevanceScore) ||
                other.relevanceScore == relevanceScore) &&
            (identical(other.typeLine, typeLine) ||
                other.typeLine == typeLine) &&
            (identical(other.manaCost, manaCost) ||
                other.manaCost == manaCost) &&
            (identical(other.imageUri, imageUri) ||
                other.imageUri == imageUri) &&
            (identical(other.inCollection, inCollection) ||
                other.inCollection == inCollection) &&
            (identical(other.availableCount, availableCount) ||
                other.availableCount == availableCount) &&
            const DeepCollectionEquality()
                .equals(other._otherDecks, _otherDecks));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      cardName,
      catalogItemId,
      reason,
      relevanceScore,
      typeLine,
      manaCost,
      imageUri,
      inCollection,
      availableCount,
      const DeepCollectionEquality().hash(_otherDecks));

  /// Create a copy of SuggestedCard
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SuggestedCardImplCopyWith<_$SuggestedCardImpl> get copyWith =>
      __$$SuggestedCardImplCopyWithImpl<_$SuggestedCardImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SuggestedCardImplToJson(
      this,
    );
  }
}

abstract class _SuggestedCard implements SuggestedCard {
  const factory _SuggestedCard(
      {@JsonKey(name: 'card_name') required final String cardName,
      @JsonKey(name: 'catalog_item_id') required final String catalogItemId,
      required final String reason,
      @JsonKey(name: 'relevance_score') required final double relevanceScore,
      @JsonKey(name: 'type_line') final String? typeLine,
      @JsonKey(name: 'mana_cost') final String? manaCost,
      @JsonKey(name: 'image_uri') final String? imageUri,
      @JsonKey(name: 'in_collection') final bool inCollection,
      @JsonKey(name: 'available_count') final int availableCount,
      @JsonKey(name: 'other_decks')
      final List<DeckReference> otherDecks}) = _$SuggestedCardImpl;

  factory _SuggestedCard.fromJson(Map<String, dynamic> json) =
      _$SuggestedCardImpl.fromJson;

  @override
  @JsonKey(name: 'card_name')
  String get cardName;
  @override
  @JsonKey(name: 'catalog_item_id')
  String get catalogItemId;
  @override
  String get reason;
  @override
  @JsonKey(name: 'relevance_score')
  double get relevanceScore;
  @override
  @JsonKey(name: 'type_line')
  String? get typeLine;
  @override
  @JsonKey(name: 'mana_cost')
  String? get manaCost;
  @override
  @JsonKey(name: 'image_uri')
  String? get imageUri; // Collection availability
  @override
  @JsonKey(name: 'in_collection')
  bool get inCollection;
  @override
  @JsonKey(name: 'available_count')
  int get availableCount;
  @override
  @JsonKey(name: 'other_decks')
  List<DeckReference> get otherDecks;

  /// Create a copy of SuggestedCard
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SuggestedCardImplCopyWith<_$SuggestedCardImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

DeckSuggestions _$DeckSuggestionsFromJson(Map<String, dynamic> json) {
  return _DeckSuggestions.fromJson(json);
}

/// @nodoc
mixin _$DeckSuggestions {
  @JsonKey(name: 'deck_id')
  String get deckId => throw _privateConstructorUsedError;
  @JsonKey(name: 'deck_name')
  String get deckName => throw _privateConstructorUsedError;
  @JsonKey(name: 'current_card_count')
  int get currentCardCount => throw _privateConstructorUsedError;
  List<SuggestedCard> get suggestions => throw _privateConstructorUsedError;

  /// Serializes this DeckSuggestions to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DeckSuggestions
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DeckSuggestionsCopyWith<DeckSuggestions> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DeckSuggestionsCopyWith<$Res> {
  factory $DeckSuggestionsCopyWith(
          DeckSuggestions value, $Res Function(DeckSuggestions) then) =
      _$DeckSuggestionsCopyWithImpl<$Res, DeckSuggestions>;
  @useResult
  $Res call(
      {@JsonKey(name: 'deck_id') String deckId,
      @JsonKey(name: 'deck_name') String deckName,
      @JsonKey(name: 'current_card_count') int currentCardCount,
      List<SuggestedCard> suggestions});
}

/// @nodoc
class _$DeckSuggestionsCopyWithImpl<$Res, $Val extends DeckSuggestions>
    implements $DeckSuggestionsCopyWith<$Res> {
  _$DeckSuggestionsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DeckSuggestions
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? deckId = null,
    Object? deckName = null,
    Object? currentCardCount = null,
    Object? suggestions = null,
  }) {
    return _then(_value.copyWith(
      deckId: null == deckId
          ? _value.deckId
          : deckId // ignore: cast_nullable_to_non_nullable
              as String,
      deckName: null == deckName
          ? _value.deckName
          : deckName // ignore: cast_nullable_to_non_nullable
              as String,
      currentCardCount: null == currentCardCount
          ? _value.currentCardCount
          : currentCardCount // ignore: cast_nullable_to_non_nullable
              as int,
      suggestions: null == suggestions
          ? _value.suggestions
          : suggestions // ignore: cast_nullable_to_non_nullable
              as List<SuggestedCard>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DeckSuggestionsImplCopyWith<$Res>
    implements $DeckSuggestionsCopyWith<$Res> {
  factory _$$DeckSuggestionsImplCopyWith(_$DeckSuggestionsImpl value,
          $Res Function(_$DeckSuggestionsImpl) then) =
      __$$DeckSuggestionsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'deck_id') String deckId,
      @JsonKey(name: 'deck_name') String deckName,
      @JsonKey(name: 'current_card_count') int currentCardCount,
      List<SuggestedCard> suggestions});
}

/// @nodoc
class __$$DeckSuggestionsImplCopyWithImpl<$Res>
    extends _$DeckSuggestionsCopyWithImpl<$Res, _$DeckSuggestionsImpl>
    implements _$$DeckSuggestionsImplCopyWith<$Res> {
  __$$DeckSuggestionsImplCopyWithImpl(
      _$DeckSuggestionsImpl _value, $Res Function(_$DeckSuggestionsImpl) _then)
      : super(_value, _then);

  /// Create a copy of DeckSuggestions
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? deckId = null,
    Object? deckName = null,
    Object? currentCardCount = null,
    Object? suggestions = null,
  }) {
    return _then(_$DeckSuggestionsImpl(
      deckId: null == deckId
          ? _value.deckId
          : deckId // ignore: cast_nullable_to_non_nullable
              as String,
      deckName: null == deckName
          ? _value.deckName
          : deckName // ignore: cast_nullable_to_non_nullable
              as String,
      currentCardCount: null == currentCardCount
          ? _value.currentCardCount
          : currentCardCount // ignore: cast_nullable_to_non_nullable
              as int,
      suggestions: null == suggestions
          ? _value._suggestions
          : suggestions // ignore: cast_nullable_to_non_nullable
              as List<SuggestedCard>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DeckSuggestionsImpl implements _DeckSuggestions {
  const _$DeckSuggestionsImpl(
      {@JsonKey(name: 'deck_id') required this.deckId,
      @JsonKey(name: 'deck_name') required this.deckName,
      @JsonKey(name: 'current_card_count') required this.currentCardCount,
      required final List<SuggestedCard> suggestions})
      : _suggestions = suggestions;

  factory _$DeckSuggestionsImpl.fromJson(Map<String, dynamic> json) =>
      _$$DeckSuggestionsImplFromJson(json);

  @override
  @JsonKey(name: 'deck_id')
  final String deckId;
  @override
  @JsonKey(name: 'deck_name')
  final String deckName;
  @override
  @JsonKey(name: 'current_card_count')
  final int currentCardCount;
  final List<SuggestedCard> _suggestions;
  @override
  List<SuggestedCard> get suggestions {
    if (_suggestions is EqualUnmodifiableListView) return _suggestions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_suggestions);
  }

  @override
  String toString() {
    return 'DeckSuggestions(deckId: $deckId, deckName: $deckName, currentCardCount: $currentCardCount, suggestions: $suggestions)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DeckSuggestionsImpl &&
            (identical(other.deckId, deckId) || other.deckId == deckId) &&
            (identical(other.deckName, deckName) ||
                other.deckName == deckName) &&
            (identical(other.currentCardCount, currentCardCount) ||
                other.currentCardCount == currentCardCount) &&
            const DeepCollectionEquality()
                .equals(other._suggestions, _suggestions));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, deckId, deckName,
      currentCardCount, const DeepCollectionEquality().hash(_suggestions));

  /// Create a copy of DeckSuggestions
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DeckSuggestionsImplCopyWith<_$DeckSuggestionsImpl> get copyWith =>
      __$$DeckSuggestionsImplCopyWithImpl<_$DeckSuggestionsImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DeckSuggestionsImplToJson(
      this,
    );
  }
}

abstract class _DeckSuggestions implements DeckSuggestions {
  const factory _DeckSuggestions(
      {@JsonKey(name: 'deck_id') required final String deckId,
      @JsonKey(name: 'deck_name') required final String deckName,
      @JsonKey(name: 'current_card_count') required final int currentCardCount,
      required final List<SuggestedCard> suggestions}) = _$DeckSuggestionsImpl;

  factory _DeckSuggestions.fromJson(Map<String, dynamic> json) =
      _$DeckSuggestionsImpl.fromJson;

  @override
  @JsonKey(name: 'deck_id')
  String get deckId;
  @override
  @JsonKey(name: 'deck_name')
  String get deckName;
  @override
  @JsonKey(name: 'current_card_count')
  int get currentCardCount;
  @override
  List<SuggestedCard> get suggestions;

  /// Create a copy of DeckSuggestions
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DeckSuggestionsImplCopyWith<_$DeckSuggestionsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
