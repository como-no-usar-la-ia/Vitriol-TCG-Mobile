// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'auth.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

TokenResponse _$TokenResponseFromJson(Map<String, dynamic> json) {
  return _TokenResponse.fromJson(json);
}

/// @nodoc
mixin _$TokenResponse {
  @JsonKey(name: 'access_token')
  String get accessToken => throw _privateConstructorUsedError;
  @JsonKey(name: 'refresh_token')
  String get __REDACTADO_REFRESH_TOKEN__ => throw _privateConstructorUsedError;
  @JsonKey(name: 'token_type')
  String get tokenType => throw _privateConstructorUsedError;
  @JsonKey(name: 'expires_in')
  int get expiresIn => throw _privateConstructorUsedError;

  /// Serializes this TokenResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TokenResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TokenResponseCopyWith<TokenResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TokenResponseCopyWith<$Res> {
  factory $TokenResponseCopyWith(
          TokenResponse value, $Res Function(TokenResponse) then) =
      _$TokenResponseCopyWithImpl<$Res, TokenResponse>;
  @useResult
  $Res call(
      {@JsonKey(name: 'access_token') String accessToken,
      @JsonKey(name: 'refresh_token') String __REDACTADO_REFRESH_TOKEN__,
      @JsonKey(name: 'token_type') String tokenType,
      @JsonKey(name: 'expires_in') int expiresIn});
}

/// @nodoc
class _$TokenResponseCopyWithImpl<$Res, $Val extends TokenResponse>
    implements $TokenResponseCopyWith<$Res> {
  _$TokenResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TokenResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? accessToken = null,
    Object? __REDACTADO_REFRESH_TOKEN__ = null,
    Object? tokenType = null,
    Object? expiresIn = null,
  }) {
    return _then(_value.copyWith(
      accessToken: null == accessToken
          ? _value.accessToken
          : accessToken // ignore: cast_nullable_to_non_nullable
              as String,
      __REDACTADO_REFRESH_TOKEN__: null == __REDACTADO_REFRESH_TOKEN__
          ? _value.__REDACTADO_REFRESH_TOKEN__
          : __REDACTADO_REFRESH_TOKEN__ // ignore: cast_nullable_to_non_nullable
              as String,
      tokenType: null == tokenType
          ? _value.tokenType
          : tokenType // ignore: cast_nullable_to_non_nullable
              as String,
      expiresIn: null == expiresIn
          ? _value.expiresIn
          : expiresIn // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$TokenResponseImplCopyWith<$Res>
    implements $TokenResponseCopyWith<$Res> {
  factory _$$TokenResponseImplCopyWith(
          _$TokenResponseImpl value, $Res Function(_$TokenResponseImpl) then) =
      __$$TokenResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'access_token') String accessToken,
      @JsonKey(name: 'refresh_token') String __REDACTADO_REFRESH_TOKEN__,
      @JsonKey(name: 'token_type') String tokenType,
      @JsonKey(name: 'expires_in') int expiresIn});
}

/// @nodoc
class __$$TokenResponseImplCopyWithImpl<$Res>
    extends _$TokenResponseCopyWithImpl<$Res, _$TokenResponseImpl>
    implements _$$TokenResponseImplCopyWith<$Res> {
  __$$TokenResponseImplCopyWithImpl(
      _$TokenResponseImpl _value, $Res Function(_$TokenResponseImpl) _then)
      : super(_value, _then);

  /// Create a copy of TokenResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? accessToken = null,
    Object? __REDACTADO_REFRESH_TOKEN__ = null,
    Object? tokenType = null,
    Object? expiresIn = null,
  }) {
    return _then(_$TokenResponseImpl(
      accessToken: null == accessToken
          ? _value.accessToken
          : accessToken // ignore: cast_nullable_to_non_nullable
              as String,
      __REDACTADO_REFRESH_TOKEN__: null == __REDACTADO_REFRESH_TOKEN__
          ? _value.__REDACTADO_REFRESH_TOKEN__
          : __REDACTADO_REFRESH_TOKEN__ // ignore: cast_nullable_to_non_nullable
              as String,
      tokenType: null == tokenType
          ? _value.tokenType
          : tokenType // ignore: cast_nullable_to_non_nullable
              as String,
      expiresIn: null == expiresIn
          ? _value.expiresIn
          : expiresIn // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$TokenResponseImpl implements _TokenResponse {
  const _$TokenResponseImpl(
      {@JsonKey(name: 'access_token') required this.accessToken,
      @JsonKey(name: 'refresh_token') required this.__REDACTADO_REFRESH_TOKEN__,
      @JsonKey(name: 'token_type') required this.tokenType,
      @JsonKey(name: 'expires_in') required this.expiresIn});

  factory _$TokenResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$TokenResponseImplFromJson(json);

  @override
  @JsonKey(name: 'access_token')
  final String accessToken;
  @override
  @JsonKey(name: 'refresh_token')
  final String __REDACTADO_REFRESH_TOKEN__;
  @override
  @JsonKey(name: 'token_type')
  final String tokenType;
  @override
  @JsonKey(name: 'expires_in')
  final int expiresIn;

  @override
  String toString() {
    return 'TokenResponse(accessToken: $accessToken, __REDACTADO_REFRESH_TOKEN__: $__REDACTADO_REFRESH_TOKEN__, tokenType: $tokenType, expiresIn: $expiresIn)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TokenResponseImpl &&
            (identical(other.accessToken, accessToken) ||
                other.accessToken == accessToken) &&
            (identical(other.__REDACTADO_REFRESH_TOKEN__, __REDACTADO_REFRESH_TOKEN__) ||
                other.__REDACTADO_REFRESH_TOKEN__ == __REDACTADO_REFRESH_TOKEN__) &&
            (identical(other.tokenType, tokenType) ||
                other.tokenType == tokenType) &&
            (identical(other.expiresIn, expiresIn) ||
                other.expiresIn == expiresIn));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, accessToken, __REDACTADO_REFRESH_TOKEN__, tokenType, expiresIn);

  /// Create a copy of TokenResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TokenResponseImplCopyWith<_$TokenResponseImpl> get copyWith =>
      __$$TokenResponseImplCopyWithImpl<_$TokenResponseImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TokenResponseImplToJson(
      this,
    );
  }
}

abstract class _TokenResponse implements TokenResponse {
  const factory _TokenResponse(
          {@JsonKey(name: 'access_token') required final String accessToken,
          @JsonKey(name: 'refresh_token') required final String __REDACTADO_REFRESH_TOKEN__,
          @JsonKey(name: 'token_type') required final String tokenType,
          @JsonKey(name: 'expires_in') required final int expiresIn}) =
      _$TokenResponseImpl;

  factory _TokenResponse.fromJson(Map<String, dynamic> json) =
      _$TokenResponseImpl.fromJson;

  @override
  @JsonKey(name: 'access_token')
  String get accessToken;
  @override
  @JsonKey(name: 'refresh_token')
  String get __REDACTADO_REFRESH_TOKEN__;
  @override
  @JsonKey(name: 'token_type')
  String get tokenType;
  @override
  @JsonKey(name: 'expires_in')
  int get expiresIn;

  /// Create a copy of TokenResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TokenResponseImplCopyWith<_$TokenResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

UserResponse _$UserResponseFromJson(Map<String, dynamic> json) {
  return _UserResponse.fromJson(json);
}

/// @nodoc
mixin _$UserResponse {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'user_id')
  String get userId => throw _privateConstructorUsedError;
  @JsonKey(name: 'tenant_id')
  String get tenantId => throw _privateConstructorUsedError;
  String get email => throw _privateConstructorUsedError;
  @JsonKey(name: 'full_name')
  String? get fullName => throw _privateConstructorUsedError;
  String get role => throw _privateConstructorUsedError;
  @JsonKey(name: 'avatar_id')
  String get avatarId => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_active')
  bool get isActive => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_verified')
  bool get isVerified => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  String get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'last_login_at')
  String? get lastLoginAt => throw _privateConstructorUsedError;

  /// Serializes this UserResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of UserResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UserResponseCopyWith<UserResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserResponseCopyWith<$Res> {
  factory $UserResponseCopyWith(
          UserResponse value, $Res Function(UserResponse) then) =
      _$UserResponseCopyWithImpl<$Res, UserResponse>;
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'user_id') String userId,
      @JsonKey(name: 'tenant_id') String tenantId,
      String email,
      @JsonKey(name: 'full_name') String? fullName,
      String role,
      @JsonKey(name: 'avatar_id') String avatarId,
      @JsonKey(name: 'is_active') bool isActive,
      @JsonKey(name: 'is_verified') bool isVerified,
      @JsonKey(name: 'created_at') String createdAt,
      @JsonKey(name: 'last_login_at') String? lastLoginAt});
}

/// @nodoc
class _$UserResponseCopyWithImpl<$Res, $Val extends UserResponse>
    implements $UserResponseCopyWith<$Res> {
  _$UserResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UserResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? tenantId = null,
    Object? email = null,
    Object? fullName = freezed,
    Object? role = null,
    Object? avatarId = null,
    Object? isActive = null,
    Object? isVerified = null,
    Object? createdAt = null,
    Object? lastLoginAt = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      tenantId: null == tenantId
          ? _value.tenantId
          : tenantId // ignore: cast_nullable_to_non_nullable
              as String,
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      fullName: freezed == fullName
          ? _value.fullName
          : fullName // ignore: cast_nullable_to_non_nullable
              as String?,
      role: null == role
          ? _value.role
          : role // ignore: cast_nullable_to_non_nullable
              as String,
      avatarId: null == avatarId
          ? _value.avatarId
          : avatarId // ignore: cast_nullable_to_non_nullable
              as String,
      isActive: null == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
      isVerified: null == isVerified
          ? _value.isVerified
          : isVerified // ignore: cast_nullable_to_non_nullable
              as bool,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String,
      lastLoginAt: freezed == lastLoginAt
          ? _value.lastLoginAt
          : lastLoginAt // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$UserResponseImplCopyWith<$Res>
    implements $UserResponseCopyWith<$Res> {
  factory _$$UserResponseImplCopyWith(
          _$UserResponseImpl value, $Res Function(_$UserResponseImpl) then) =
      __$$UserResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'user_id') String userId,
      @JsonKey(name: 'tenant_id') String tenantId,
      String email,
      @JsonKey(name: 'full_name') String? fullName,
      String role,
      @JsonKey(name: 'avatar_id') String avatarId,
      @JsonKey(name: 'is_active') bool isActive,
      @JsonKey(name: 'is_verified') bool isVerified,
      @JsonKey(name: 'created_at') String createdAt,
      @JsonKey(name: 'last_login_at') String? lastLoginAt});
}

/// @nodoc
class __$$UserResponseImplCopyWithImpl<$Res>
    extends _$UserResponseCopyWithImpl<$Res, _$UserResponseImpl>
    implements _$$UserResponseImplCopyWith<$Res> {
  __$$UserResponseImplCopyWithImpl(
      _$UserResponseImpl _value, $Res Function(_$UserResponseImpl) _then)
      : super(_value, _then);

  /// Create a copy of UserResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? tenantId = null,
    Object? email = null,
    Object? fullName = freezed,
    Object? role = null,
    Object? avatarId = null,
    Object? isActive = null,
    Object? isVerified = null,
    Object? createdAt = null,
    Object? lastLoginAt = freezed,
  }) {
    return _then(_$UserResponseImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      tenantId: null == tenantId
          ? _value.tenantId
          : tenantId // ignore: cast_nullable_to_non_nullable
              as String,
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      fullName: freezed == fullName
          ? _value.fullName
          : fullName // ignore: cast_nullable_to_non_nullable
              as String?,
      role: null == role
          ? _value.role
          : role // ignore: cast_nullable_to_non_nullable
              as String,
      avatarId: null == avatarId
          ? _value.avatarId
          : avatarId // ignore: cast_nullable_to_non_nullable
              as String,
      isActive: null == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
      isVerified: null == isVerified
          ? _value.isVerified
          : isVerified // ignore: cast_nullable_to_non_nullable
              as bool,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String,
      lastLoginAt: freezed == lastLoginAt
          ? _value.lastLoginAt
          : lastLoginAt // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$UserResponseImpl implements _UserResponse {
  const _$UserResponseImpl(
      {required this.id,
      @JsonKey(name: 'user_id') required this.userId,
      @JsonKey(name: 'tenant_id') required this.tenantId,
      required this.email,
      @JsonKey(name: 'full_name') this.fullName,
      required this.role,
      @JsonKey(name: 'avatar_id') this.avatarId = 'mercury',
      @JsonKey(name: 'is_active') required this.isActive,
      @JsonKey(name: 'is_verified') required this.isVerified,
      @JsonKey(name: 'created_at') required this.createdAt,
      @JsonKey(name: 'last_login_at') this.lastLoginAt});

  factory _$UserResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserResponseImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(name: 'user_id')
  final String userId;
  @override
  @JsonKey(name: 'tenant_id')
  final String tenantId;
  @override
  final String email;
  @override
  @JsonKey(name: 'full_name')
  final String? fullName;
  @override
  final String role;
  @override
  @JsonKey(name: 'avatar_id')
  final String avatarId;
  @override
  @JsonKey(name: 'is_active')
  final bool isActive;
  @override
  @JsonKey(name: 'is_verified')
  final bool isVerified;
  @override
  @JsonKey(name: 'created_at')
  final String createdAt;
  @override
  @JsonKey(name: 'last_login_at')
  final String? lastLoginAt;

  @override
  String toString() {
    return 'UserResponse(id: $id, userId: $userId, tenantId: $tenantId, email: $email, fullName: $fullName, role: $role, avatarId: $avatarId, isActive: $isActive, isVerified: $isVerified, createdAt: $createdAt, lastLoginAt: $lastLoginAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserResponseImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.tenantId, tenantId) ||
                other.tenantId == tenantId) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.fullName, fullName) ||
                other.fullName == fullName) &&
            (identical(other.role, role) || other.role == role) &&
            (identical(other.avatarId, avatarId) ||
                other.avatarId == avatarId) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
            (identical(other.isVerified, isVerified) ||
                other.isVerified == isVerified) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.lastLoginAt, lastLoginAt) ||
                other.lastLoginAt == lastLoginAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, userId, tenantId, email,
      fullName, role, avatarId, isActive, isVerified, createdAt, lastLoginAt);

  /// Create a copy of UserResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UserResponseImplCopyWith<_$UserResponseImpl> get copyWith =>
      __$$UserResponseImplCopyWithImpl<_$UserResponseImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UserResponseImplToJson(
      this,
    );
  }
}

abstract class _UserResponse implements UserResponse {
  const factory _UserResponse(
          {required final String id,
          @JsonKey(name: 'user_id') required final String userId,
          @JsonKey(name: 'tenant_id') required final String tenantId,
          required final String email,
          @JsonKey(name: 'full_name') final String? fullName,
          required final String role,
          @JsonKey(name: 'avatar_id') final String avatarId,
          @JsonKey(name: 'is_active') required final bool isActive,
          @JsonKey(name: 'is_verified') required final bool isVerified,
          @JsonKey(name: 'created_at') required final String createdAt,
          @JsonKey(name: 'last_login_at') final String? lastLoginAt}) =
      _$UserResponseImpl;

  factory _UserResponse.fromJson(Map<String, dynamic> json) =
      _$UserResponseImpl.fromJson;

  @override
  String get id;
  @override
  @JsonKey(name: 'user_id')
  String get userId;
  @override
  @JsonKey(name: 'tenant_id')
  String get tenantId;
  @override
  String get email;
  @override
  @JsonKey(name: 'full_name')
  String? get fullName;
  @override
  String get role;
  @override
  @JsonKey(name: 'avatar_id')
  String get avatarId;
  @override
  @JsonKey(name: 'is_active')
  bool get isActive;
  @override
  @JsonKey(name: 'is_verified')
  bool get isVerified;
  @override
  @JsonKey(name: 'created_at')
  String get createdAt;
  @override
  @JsonKey(name: 'last_login_at')
  String? get lastLoginAt;

  /// Create a copy of UserResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UserResponseImplCopyWith<_$UserResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CollectionTimelinePoint _$CollectionTimelinePointFromJson(
    Map<String, dynamic> json) {
  return _CollectionTimelinePoint.fromJson(json);
}

/// @nodoc
mixin _$CollectionTimelinePoint {
  String get month => throw _privateConstructorUsedError;
  @JsonKey(name: 'cards_added')
  int get cardsAdded => throw _privateConstructorUsedError;

  /// Serializes this CollectionTimelinePoint to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CollectionTimelinePoint
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CollectionTimelinePointCopyWith<CollectionTimelinePoint> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CollectionTimelinePointCopyWith<$Res> {
  factory $CollectionTimelinePointCopyWith(CollectionTimelinePoint value,
          $Res Function(CollectionTimelinePoint) then) =
      _$CollectionTimelinePointCopyWithImpl<$Res, CollectionTimelinePoint>;
  @useResult
  $Res call({String month, @JsonKey(name: 'cards_added') int cardsAdded});
}

/// @nodoc
class _$CollectionTimelinePointCopyWithImpl<$Res,
        $Val extends CollectionTimelinePoint>
    implements $CollectionTimelinePointCopyWith<$Res> {
  _$CollectionTimelinePointCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CollectionTimelinePoint
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? month = null,
    Object? cardsAdded = null,
  }) {
    return _then(_value.copyWith(
      month: null == month
          ? _value.month
          : month // ignore: cast_nullable_to_non_nullable
              as String,
      cardsAdded: null == cardsAdded
          ? _value.cardsAdded
          : cardsAdded // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CollectionTimelinePointImplCopyWith<$Res>
    implements $CollectionTimelinePointCopyWith<$Res> {
  factory _$$CollectionTimelinePointImplCopyWith(
          _$CollectionTimelinePointImpl value,
          $Res Function(_$CollectionTimelinePointImpl) then) =
      __$$CollectionTimelinePointImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String month, @JsonKey(name: 'cards_added') int cardsAdded});
}

/// @nodoc
class __$$CollectionTimelinePointImplCopyWithImpl<$Res>
    extends _$CollectionTimelinePointCopyWithImpl<$Res,
        _$CollectionTimelinePointImpl>
    implements _$$CollectionTimelinePointImplCopyWith<$Res> {
  __$$CollectionTimelinePointImplCopyWithImpl(
      _$CollectionTimelinePointImpl _value,
      $Res Function(_$CollectionTimelinePointImpl) _then)
      : super(_value, _then);

  /// Create a copy of CollectionTimelinePoint
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? month = null,
    Object? cardsAdded = null,
  }) {
    return _then(_$CollectionTimelinePointImpl(
      month: null == month
          ? _value.month
          : month // ignore: cast_nullable_to_non_nullable
              as String,
      cardsAdded: null == cardsAdded
          ? _value.cardsAdded
          : cardsAdded // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CollectionTimelinePointImpl implements _CollectionTimelinePoint {
  const _$CollectionTimelinePointImpl(
      {required this.month,
      @JsonKey(name: 'cards_added') required this.cardsAdded});

  factory _$CollectionTimelinePointImpl.fromJson(Map<String, dynamic> json) =>
      _$$CollectionTimelinePointImplFromJson(json);

  @override
  final String month;
  @override
  @JsonKey(name: 'cards_added')
  final int cardsAdded;

  @override
  String toString() {
    return 'CollectionTimelinePoint(month: $month, cardsAdded: $cardsAdded)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CollectionTimelinePointImpl &&
            (identical(other.month, month) || other.month == month) &&
            (identical(other.cardsAdded, cardsAdded) ||
                other.cardsAdded == cardsAdded));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, month, cardsAdded);

  /// Create a copy of CollectionTimelinePoint
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CollectionTimelinePointImplCopyWith<_$CollectionTimelinePointImpl>
      get copyWith => __$$CollectionTimelinePointImplCopyWithImpl<
          _$CollectionTimelinePointImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CollectionTimelinePointImplToJson(
      this,
    );
  }
}

abstract class _CollectionTimelinePoint implements CollectionTimelinePoint {
  const factory _CollectionTimelinePoint(
          {required final String month,
          @JsonKey(name: 'cards_added') required final int cardsAdded}) =
      _$CollectionTimelinePointImpl;

  factory _CollectionTimelinePoint.fromJson(Map<String, dynamic> json) =
      _$CollectionTimelinePointImpl.fromJson;

  @override
  String get month;
  @override
  @JsonKey(name: 'cards_added')
  int get cardsAdded;

  /// Create a copy of CollectionTimelinePoint
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CollectionTimelinePointImplCopyWith<_$CollectionTimelinePointImpl>
      get copyWith => throw _privateConstructorUsedError;
}

UserStatsResponse _$UserStatsResponseFromJson(Map<String, dynamic> json) {
  return _UserStatsResponse.fromJson(json);
}

/// @nodoc
mixin _$UserStatsResponse {
  @JsonKey(name: 'total_items')
  int get totalItems => throw _privateConstructorUsedError;
  @JsonKey(name: 'total_cards')
  int get totalCards => throw _privateConstructorUsedError;
  @JsonKey(name: 'foil_items')
  int get foilItems => throw _privateConstructorUsedError;
  @JsonKey(name: 'color_breakdown')
  Map<String, int> get colorBreakdown => throw _privateConstructorUsedError;
  @JsonKey(name: 'type_breakdown')
  Map<String, int> get typeBreakdown => throw _privateConstructorUsedError;
  @JsonKey(name: 'set_breakdown')
  Map<String, int> get setBreakdown => throw _privateConstructorUsedError;
  @JsonKey(name: 'collection_timeline')
  List<CollectionTimelinePoint> get collectionTimeline =>
      throw _privateConstructorUsedError;

  /// Serializes this UserStatsResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of UserStatsResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UserStatsResponseCopyWith<UserStatsResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserStatsResponseCopyWith<$Res> {
  factory $UserStatsResponseCopyWith(
          UserStatsResponse value, $Res Function(UserStatsResponse) then) =
      _$UserStatsResponseCopyWithImpl<$Res, UserStatsResponse>;
  @useResult
  $Res call(
      {@JsonKey(name: 'total_items') int totalItems,
      @JsonKey(name: 'total_cards') int totalCards,
      @JsonKey(name: 'foil_items') int foilItems,
      @JsonKey(name: 'color_breakdown') Map<String, int> colorBreakdown,
      @JsonKey(name: 'type_breakdown') Map<String, int> typeBreakdown,
      @JsonKey(name: 'set_breakdown') Map<String, int> setBreakdown,
      @JsonKey(name: 'collection_timeline')
      List<CollectionTimelinePoint> collectionTimeline});
}

/// @nodoc
class _$UserStatsResponseCopyWithImpl<$Res, $Val extends UserStatsResponse>
    implements $UserStatsResponseCopyWith<$Res> {
  _$UserStatsResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UserStatsResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalItems = null,
    Object? totalCards = null,
    Object? foilItems = null,
    Object? colorBreakdown = null,
    Object? typeBreakdown = null,
    Object? setBreakdown = null,
    Object? collectionTimeline = null,
  }) {
    return _then(_value.copyWith(
      totalItems: null == totalItems
          ? _value.totalItems
          : totalItems // ignore: cast_nullable_to_non_nullable
              as int,
      totalCards: null == totalCards
          ? _value.totalCards
          : totalCards // ignore: cast_nullable_to_non_nullable
              as int,
      foilItems: null == foilItems
          ? _value.foilItems
          : foilItems // ignore: cast_nullable_to_non_nullable
              as int,
      colorBreakdown: null == colorBreakdown
          ? _value.colorBreakdown
          : colorBreakdown // ignore: cast_nullable_to_non_nullable
              as Map<String, int>,
      typeBreakdown: null == typeBreakdown
          ? _value.typeBreakdown
          : typeBreakdown // ignore: cast_nullable_to_non_nullable
              as Map<String, int>,
      setBreakdown: null == setBreakdown
          ? _value.setBreakdown
          : setBreakdown // ignore: cast_nullable_to_non_nullable
              as Map<String, int>,
      collectionTimeline: null == collectionTimeline
          ? _value.collectionTimeline
          : collectionTimeline // ignore: cast_nullable_to_non_nullable
              as List<CollectionTimelinePoint>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$UserStatsResponseImplCopyWith<$Res>
    implements $UserStatsResponseCopyWith<$Res> {
  factory _$$UserStatsResponseImplCopyWith(_$UserStatsResponseImpl value,
          $Res Function(_$UserStatsResponseImpl) then) =
      __$$UserStatsResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'total_items') int totalItems,
      @JsonKey(name: 'total_cards') int totalCards,
      @JsonKey(name: 'foil_items') int foilItems,
      @JsonKey(name: 'color_breakdown') Map<String, int> colorBreakdown,
      @JsonKey(name: 'type_breakdown') Map<String, int> typeBreakdown,
      @JsonKey(name: 'set_breakdown') Map<String, int> setBreakdown,
      @JsonKey(name: 'collection_timeline')
      List<CollectionTimelinePoint> collectionTimeline});
}

/// @nodoc
class __$$UserStatsResponseImplCopyWithImpl<$Res>
    extends _$UserStatsResponseCopyWithImpl<$Res, _$UserStatsResponseImpl>
    implements _$$UserStatsResponseImplCopyWith<$Res> {
  __$$UserStatsResponseImplCopyWithImpl(_$UserStatsResponseImpl _value,
      $Res Function(_$UserStatsResponseImpl) _then)
      : super(_value, _then);

  /// Create a copy of UserStatsResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalItems = null,
    Object? totalCards = null,
    Object? foilItems = null,
    Object? colorBreakdown = null,
    Object? typeBreakdown = null,
    Object? setBreakdown = null,
    Object? collectionTimeline = null,
  }) {
    return _then(_$UserStatsResponseImpl(
      totalItems: null == totalItems
          ? _value.totalItems
          : totalItems // ignore: cast_nullable_to_non_nullable
              as int,
      totalCards: null == totalCards
          ? _value.totalCards
          : totalCards // ignore: cast_nullable_to_non_nullable
              as int,
      foilItems: null == foilItems
          ? _value.foilItems
          : foilItems // ignore: cast_nullable_to_non_nullable
              as int,
      colorBreakdown: null == colorBreakdown
          ? _value._colorBreakdown
          : colorBreakdown // ignore: cast_nullable_to_non_nullable
              as Map<String, int>,
      typeBreakdown: null == typeBreakdown
          ? _value._typeBreakdown
          : typeBreakdown // ignore: cast_nullable_to_non_nullable
              as Map<String, int>,
      setBreakdown: null == setBreakdown
          ? _value._setBreakdown
          : setBreakdown // ignore: cast_nullable_to_non_nullable
              as Map<String, int>,
      collectionTimeline: null == collectionTimeline
          ? _value._collectionTimeline
          : collectionTimeline // ignore: cast_nullable_to_non_nullable
              as List<CollectionTimelinePoint>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$UserStatsResponseImpl implements _UserStatsResponse {
  const _$UserStatsResponseImpl(
      {@JsonKey(name: 'total_items') required this.totalItems,
      @JsonKey(name: 'total_cards') required this.totalCards,
      @JsonKey(name: 'foil_items') this.foilItems = 0,
      @JsonKey(name: 'color_breakdown')
      final Map<String, int> colorBreakdown = const {},
      @JsonKey(name: 'type_breakdown')
      final Map<String, int> typeBreakdown = const {},
      @JsonKey(name: 'set_breakdown')
      final Map<String, int> setBreakdown = const {},
      @JsonKey(name: 'collection_timeline')
      final List<CollectionTimelinePoint> collectionTimeline = const []})
      : _colorBreakdown = colorBreakdown,
        _typeBreakdown = typeBreakdown,
        _setBreakdown = setBreakdown,
        _collectionTimeline = collectionTimeline;

  factory _$UserStatsResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserStatsResponseImplFromJson(json);

  @override
  @JsonKey(name: 'total_items')
  final int totalItems;
  @override
  @JsonKey(name: 'total_cards')
  final int totalCards;
  @override
  @JsonKey(name: 'foil_items')
  final int foilItems;
  final Map<String, int> _colorBreakdown;
  @override
  @JsonKey(name: 'color_breakdown')
  Map<String, int> get colorBreakdown {
    if (_colorBreakdown is EqualUnmodifiableMapView) return _colorBreakdown;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_colorBreakdown);
  }

  final Map<String, int> _typeBreakdown;
  @override
  @JsonKey(name: 'type_breakdown')
  Map<String, int> get typeBreakdown {
    if (_typeBreakdown is EqualUnmodifiableMapView) return _typeBreakdown;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_typeBreakdown);
  }

  final Map<String, int> _setBreakdown;
  @override
  @JsonKey(name: 'set_breakdown')
  Map<String, int> get setBreakdown {
    if (_setBreakdown is EqualUnmodifiableMapView) return _setBreakdown;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_setBreakdown);
  }

  final List<CollectionTimelinePoint> _collectionTimeline;
  @override
  @JsonKey(name: 'collection_timeline')
  List<CollectionTimelinePoint> get collectionTimeline {
    if (_collectionTimeline is EqualUnmodifiableListView)
      return _collectionTimeline;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_collectionTimeline);
  }

  @override
  String toString() {
    return 'UserStatsResponse(totalItems: $totalItems, totalCards: $totalCards, foilItems: $foilItems, colorBreakdown: $colorBreakdown, typeBreakdown: $typeBreakdown, setBreakdown: $setBreakdown, collectionTimeline: $collectionTimeline)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserStatsResponseImpl &&
            (identical(other.totalItems, totalItems) ||
                other.totalItems == totalItems) &&
            (identical(other.totalCards, totalCards) ||
                other.totalCards == totalCards) &&
            (identical(other.foilItems, foilItems) ||
                other.foilItems == foilItems) &&
            const DeepCollectionEquality()
                .equals(other._colorBreakdown, _colorBreakdown) &&
            const DeepCollectionEquality()
                .equals(other._typeBreakdown, _typeBreakdown) &&
            const DeepCollectionEquality()
                .equals(other._setBreakdown, _setBreakdown) &&
            const DeepCollectionEquality()
                .equals(other._collectionTimeline, _collectionTimeline));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      totalItems,
      totalCards,
      foilItems,
      const DeepCollectionEquality().hash(_colorBreakdown),
      const DeepCollectionEquality().hash(_typeBreakdown),
      const DeepCollectionEquality().hash(_setBreakdown),
      const DeepCollectionEquality().hash(_collectionTimeline));

  /// Create a copy of UserStatsResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UserStatsResponseImplCopyWith<_$UserStatsResponseImpl> get copyWith =>
      __$$UserStatsResponseImplCopyWithImpl<_$UserStatsResponseImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UserStatsResponseImplToJson(
      this,
    );
  }
}

abstract class _UserStatsResponse implements UserStatsResponse {
  const factory _UserStatsResponse(
      {@JsonKey(name: 'total_items') required final int totalItems,
      @JsonKey(name: 'total_cards') required final int totalCards,
      @JsonKey(name: 'foil_items') final int foilItems,
      @JsonKey(name: 'color_breakdown') final Map<String, int> colorBreakdown,
      @JsonKey(name: 'type_breakdown') final Map<String, int> typeBreakdown,
      @JsonKey(name: 'set_breakdown') final Map<String, int> setBreakdown,
      @JsonKey(name: 'collection_timeline')
      final List<CollectionTimelinePoint>
          collectionTimeline}) = _$UserStatsResponseImpl;

  factory _UserStatsResponse.fromJson(Map<String, dynamic> json) =
      _$UserStatsResponseImpl.fromJson;

  @override
  @JsonKey(name: 'total_items')
  int get totalItems;
  @override
  @JsonKey(name: 'total_cards')
  int get totalCards;
  @override
  @JsonKey(name: 'foil_items')
  int get foilItems;
  @override
  @JsonKey(name: 'color_breakdown')
  Map<String, int> get colorBreakdown;
  @override
  @JsonKey(name: 'type_breakdown')
  Map<String, int> get typeBreakdown;
  @override
  @JsonKey(name: 'set_breakdown')
  Map<String, int> get setBreakdown;
  @override
  @JsonKey(name: 'collection_timeline')
  List<CollectionTimelinePoint> get collectionTimeline;

  /// Create a copy of UserStatsResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UserStatsResponseImplCopyWith<_$UserStatsResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

DeviceSession _$DeviceSessionFromJson(Map<String, dynamic> json) {
  return _DeviceSession.fromJson(json);
}

/// @nodoc
mixin _$DeviceSession {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'device_info')
  String? get deviceInfo => throw _privateConstructorUsedError;
  @JsonKey(name: 'last_used_at')
  String? get lastUsedAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'last_used_ip')
  String? get lastUsedIp => throw _privateConstructorUsedError;
  @JsonKey(name: 'last_used_user_agent')
  String? get lastUsedUserAgent => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  String get createdAt => throw _privateConstructorUsedError;

  /// Serializes this DeviceSession to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DeviceSession
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DeviceSessionCopyWith<DeviceSession> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DeviceSessionCopyWith<$Res> {
  factory $DeviceSessionCopyWith(
          DeviceSession value, $Res Function(DeviceSession) then) =
      _$DeviceSessionCopyWithImpl<$Res, DeviceSession>;
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'device_info') String? deviceInfo,
      @JsonKey(name: 'last_used_at') String? lastUsedAt,
      @JsonKey(name: 'last_used_ip') String? lastUsedIp,
      @JsonKey(name: 'last_used_user_agent') String? lastUsedUserAgent,
      @JsonKey(name: 'created_at') String createdAt});
}

/// @nodoc
class _$DeviceSessionCopyWithImpl<$Res, $Val extends DeviceSession>
    implements $DeviceSessionCopyWith<$Res> {
  _$DeviceSessionCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DeviceSession
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? deviceInfo = freezed,
    Object? lastUsedAt = freezed,
    Object? lastUsedIp = freezed,
    Object? lastUsedUserAgent = freezed,
    Object? createdAt = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      deviceInfo: freezed == deviceInfo
          ? _value.deviceInfo
          : deviceInfo // ignore: cast_nullable_to_non_nullable
              as String?,
      lastUsedAt: freezed == lastUsedAt
          ? _value.lastUsedAt
          : lastUsedAt // ignore: cast_nullable_to_non_nullable
              as String?,
      lastUsedIp: freezed == lastUsedIp
          ? _value.lastUsedIp
          : lastUsedIp // ignore: cast_nullable_to_non_nullable
              as String?,
      lastUsedUserAgent: freezed == lastUsedUserAgent
          ? _value.lastUsedUserAgent
          : lastUsedUserAgent // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DeviceSessionImplCopyWith<$Res>
    implements $DeviceSessionCopyWith<$Res> {
  factory _$$DeviceSessionImplCopyWith(
          _$DeviceSessionImpl value, $Res Function(_$DeviceSessionImpl) then) =
      __$$DeviceSessionImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'device_info') String? deviceInfo,
      @JsonKey(name: 'last_used_at') String? lastUsedAt,
      @JsonKey(name: 'last_used_ip') String? lastUsedIp,
      @JsonKey(name: 'last_used_user_agent') String? lastUsedUserAgent,
      @JsonKey(name: 'created_at') String createdAt});
}

/// @nodoc
class __$$DeviceSessionImplCopyWithImpl<$Res>
    extends _$DeviceSessionCopyWithImpl<$Res, _$DeviceSessionImpl>
    implements _$$DeviceSessionImplCopyWith<$Res> {
  __$$DeviceSessionImplCopyWithImpl(
      _$DeviceSessionImpl _value, $Res Function(_$DeviceSessionImpl) _then)
      : super(_value, _then);

  /// Create a copy of DeviceSession
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? deviceInfo = freezed,
    Object? lastUsedAt = freezed,
    Object? lastUsedIp = freezed,
    Object? lastUsedUserAgent = freezed,
    Object? createdAt = null,
  }) {
    return _then(_$DeviceSessionImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      deviceInfo: freezed == deviceInfo
          ? _value.deviceInfo
          : deviceInfo // ignore: cast_nullable_to_non_nullable
              as String?,
      lastUsedAt: freezed == lastUsedAt
          ? _value.lastUsedAt
          : lastUsedAt // ignore: cast_nullable_to_non_nullable
              as String?,
      lastUsedIp: freezed == lastUsedIp
          ? _value.lastUsedIp
          : lastUsedIp // ignore: cast_nullable_to_non_nullable
              as String?,
      lastUsedUserAgent: freezed == lastUsedUserAgent
          ? _value.lastUsedUserAgent
          : lastUsedUserAgent // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DeviceSessionImpl implements _DeviceSession {
  const _$DeviceSessionImpl(
      {required this.id,
      @JsonKey(name: 'device_info') this.deviceInfo,
      @JsonKey(name: 'last_used_at') this.lastUsedAt,
      @JsonKey(name: 'last_used_ip') this.lastUsedIp,
      @JsonKey(name: 'last_used_user_agent') this.lastUsedUserAgent,
      @JsonKey(name: 'created_at') required this.createdAt});

  factory _$DeviceSessionImpl.fromJson(Map<String, dynamic> json) =>
      _$$DeviceSessionImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(name: 'device_info')
  final String? deviceInfo;
  @override
  @JsonKey(name: 'last_used_at')
  final String? lastUsedAt;
  @override
  @JsonKey(name: 'last_used_ip')
  final String? lastUsedIp;
  @override
  @JsonKey(name: 'last_used_user_agent')
  final String? lastUsedUserAgent;
  @override
  @JsonKey(name: 'created_at')
  final String createdAt;

  @override
  String toString() {
    return 'DeviceSession(id: $id, deviceInfo: $deviceInfo, lastUsedAt: $lastUsedAt, lastUsedIp: $lastUsedIp, lastUsedUserAgent: $lastUsedUserAgent, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DeviceSessionImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.deviceInfo, deviceInfo) ||
                other.deviceInfo == deviceInfo) &&
            (identical(other.lastUsedAt, lastUsedAt) ||
                other.lastUsedAt == lastUsedAt) &&
            (identical(other.lastUsedIp, lastUsedIp) ||
                other.lastUsedIp == lastUsedIp) &&
            (identical(other.lastUsedUserAgent, lastUsedUserAgent) ||
                other.lastUsedUserAgent == lastUsedUserAgent) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, deviceInfo, lastUsedAt,
      lastUsedIp, lastUsedUserAgent, createdAt);

  /// Create a copy of DeviceSession
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DeviceSessionImplCopyWith<_$DeviceSessionImpl> get copyWith =>
      __$$DeviceSessionImplCopyWithImpl<_$DeviceSessionImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DeviceSessionImplToJson(
      this,
    );
  }
}

abstract class _DeviceSession implements DeviceSession {
  const factory _DeviceSession(
      {required final String id,
      @JsonKey(name: 'device_info') final String? deviceInfo,
      @JsonKey(name: 'last_used_at') final String? lastUsedAt,
      @JsonKey(name: 'last_used_ip') final String? lastUsedIp,
      @JsonKey(name: 'last_used_user_agent') final String? lastUsedUserAgent,
      @JsonKey(name: 'created_at')
      required final String createdAt}) = _$DeviceSessionImpl;

  factory _DeviceSession.fromJson(Map<String, dynamic> json) =
      _$DeviceSessionImpl.fromJson;

  @override
  String get id;
  @override
  @JsonKey(name: 'device_info')
  String? get deviceInfo;
  @override
  @JsonKey(name: 'last_used_at')
  String? get lastUsedAt;
  @override
  @JsonKey(name: 'last_used_ip')
  String? get lastUsedIp;
  @override
  @JsonKey(name: 'last_used_user_agent')
  String? get lastUsedUserAgent;
  @override
  @JsonKey(name: 'created_at')
  String get createdAt;

  /// Create a copy of DeviceSession
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DeviceSessionImplCopyWith<_$DeviceSessionImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

LoginRequest _$LoginRequestFromJson(Map<String, dynamic> json) {
  return _LoginRequest.fromJson(json);
}

/// @nodoc
mixin _$LoginRequest {
  String get email => throw _privateConstructorUsedError;
  String get password => throw _privateConstructorUsedError;

  /// Serializes this LoginRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of LoginRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $LoginRequestCopyWith<LoginRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LoginRequestCopyWith<$Res> {
  factory $LoginRequestCopyWith(
          LoginRequest value, $Res Function(LoginRequest) then) =
      _$LoginRequestCopyWithImpl<$Res, LoginRequest>;
  @useResult
  $Res call({String email, String password});
}

/// @nodoc
class _$LoginRequestCopyWithImpl<$Res, $Val extends LoginRequest>
    implements $LoginRequestCopyWith<$Res> {
  _$LoginRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of LoginRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? email = null,
    Object? password = null,
  }) {
    return _then(_value.copyWith(
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      password: null == password
          ? _value.password
          : password // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$LoginRequestImplCopyWith<$Res>
    implements $LoginRequestCopyWith<$Res> {
  factory _$$LoginRequestImplCopyWith(
          _$LoginRequestImpl value, $Res Function(_$LoginRequestImpl) then) =
      __$$LoginRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String email, String password});
}

/// @nodoc
class __$$LoginRequestImplCopyWithImpl<$Res>
    extends _$LoginRequestCopyWithImpl<$Res, _$LoginRequestImpl>
    implements _$$LoginRequestImplCopyWith<$Res> {
  __$$LoginRequestImplCopyWithImpl(
      _$LoginRequestImpl _value, $Res Function(_$LoginRequestImpl) _then)
      : super(_value, _then);

  /// Create a copy of LoginRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? email = null,
    Object? password = null,
  }) {
    return _then(_$LoginRequestImpl(
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      password: null == password
          ? _value.password
          : password // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$LoginRequestImpl implements _LoginRequest {
  const _$LoginRequestImpl({required this.email, required this.password});

  factory _$LoginRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$LoginRequestImplFromJson(json);

  @override
  final String email;
  @override
  final String password;

  @override
  String toString() {
    return 'LoginRequest(email: $email, password: $password)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LoginRequestImpl &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.password, password) ||
                other.password == password));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, email, password);

  /// Create a copy of LoginRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LoginRequestImplCopyWith<_$LoginRequestImpl> get copyWith =>
      __$$LoginRequestImplCopyWithImpl<_$LoginRequestImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$LoginRequestImplToJson(
      this,
    );
  }
}

abstract class _LoginRequest implements LoginRequest {
  const factory _LoginRequest(
      {required final String email,
      required final String password}) = _$LoginRequestImpl;

  factory _LoginRequest.fromJson(Map<String, dynamic> json) =
      _$LoginRequestImpl.fromJson;

  @override
  String get email;
  @override
  String get password;

  /// Create a copy of LoginRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LoginRequestImplCopyWith<_$LoginRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

RegisterRequest _$RegisterRequestFromJson(Map<String, dynamic> json) {
  return _RegisterRequest.fromJson(json);
}

/// @nodoc
mixin _$RegisterRequest {
  String get email => throw _privateConstructorUsedError;
  String get password => throw _privateConstructorUsedError;
  @JsonKey(name: 'full_name')
  String? get fullName => throw _privateConstructorUsedError;

  /// Serializes this RegisterRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of RegisterRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RegisterRequestCopyWith<RegisterRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RegisterRequestCopyWith<$Res> {
  factory $RegisterRequestCopyWith(
          RegisterRequest value, $Res Function(RegisterRequest) then) =
      _$RegisterRequestCopyWithImpl<$Res, RegisterRequest>;
  @useResult
  $Res call(
      {String email,
      String password,
      @JsonKey(name: 'full_name') String? fullName});
}

/// @nodoc
class _$RegisterRequestCopyWithImpl<$Res, $Val extends RegisterRequest>
    implements $RegisterRequestCopyWith<$Res> {
  _$RegisterRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of RegisterRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? email = null,
    Object? password = null,
    Object? fullName = freezed,
  }) {
    return _then(_value.copyWith(
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      password: null == password
          ? _value.password
          : password // ignore: cast_nullable_to_non_nullable
              as String,
      fullName: freezed == fullName
          ? _value.fullName
          : fullName // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$RegisterRequestImplCopyWith<$Res>
    implements $RegisterRequestCopyWith<$Res> {
  factory _$$RegisterRequestImplCopyWith(_$RegisterRequestImpl value,
          $Res Function(_$RegisterRequestImpl) then) =
      __$$RegisterRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String email,
      String password,
      @JsonKey(name: 'full_name') String? fullName});
}

/// @nodoc
class __$$RegisterRequestImplCopyWithImpl<$Res>
    extends _$RegisterRequestCopyWithImpl<$Res, _$RegisterRequestImpl>
    implements _$$RegisterRequestImplCopyWith<$Res> {
  __$$RegisterRequestImplCopyWithImpl(
      _$RegisterRequestImpl _value, $Res Function(_$RegisterRequestImpl) _then)
      : super(_value, _then);

  /// Create a copy of RegisterRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? email = null,
    Object? password = null,
    Object? fullName = freezed,
  }) {
    return _then(_$RegisterRequestImpl(
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      password: null == password
          ? _value.password
          : password // ignore: cast_nullable_to_non_nullable
              as String,
      fullName: freezed == fullName
          ? _value.fullName
          : fullName // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$RegisterRequestImpl implements _RegisterRequest {
  const _$RegisterRequestImpl(
      {required this.email,
      required this.password,
      @JsonKey(name: 'full_name') this.fullName});

  factory _$RegisterRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$RegisterRequestImplFromJson(json);

  @override
  final String email;
  @override
  final String password;
  @override
  @JsonKey(name: 'full_name')
  final String? fullName;

  @override
  String toString() {
    return 'RegisterRequest(email: $email, password: $password, fullName: $fullName)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RegisterRequestImpl &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.password, password) ||
                other.password == password) &&
            (identical(other.fullName, fullName) ||
                other.fullName == fullName));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, email, password, fullName);

  /// Create a copy of RegisterRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RegisterRequestImplCopyWith<_$RegisterRequestImpl> get copyWith =>
      __$$RegisterRequestImplCopyWithImpl<_$RegisterRequestImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RegisterRequestImplToJson(
      this,
    );
  }
}

abstract class _RegisterRequest implements RegisterRequest {
  const factory _RegisterRequest(
          {required final String email,
          required final String password,
          @JsonKey(name: 'full_name') final String? fullName}) =
      _$RegisterRequestImpl;

  factory _RegisterRequest.fromJson(Map<String, dynamic> json) =
      _$RegisterRequestImpl.fromJson;

  @override
  String get email;
  @override
  String get password;
  @override
  @JsonKey(name: 'full_name')
  String? get fullName;

  /// Create a copy of RegisterRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RegisterRequestImplCopyWith<_$RegisterRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
