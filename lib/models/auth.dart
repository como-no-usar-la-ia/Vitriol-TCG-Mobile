import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth.freezed.dart';
part 'auth.g.dart';

@freezed
class TokenResponse with _$TokenResponse {
  const factory TokenResponse({
    @JsonKey(name: 'access_token') required String accessToken,
    @JsonKey(name: 'refresh_token') required String __REDACTADO_REFRESH_TOKEN__,
    @JsonKey(name: 'token_type') required String tokenType,
    @JsonKey(name: 'expires_in') required int expiresIn,
  }) = _TokenResponse;

  factory TokenResponse.fromJson(Map<String, dynamic> json) =>
      _$TokenResponseFromJson(json);
}

@freezed
class UserResponse with _$UserResponse {
  const factory UserResponse({
    required String id,
    @JsonKey(name: 'user_id') required String userId,
    @JsonKey(name: 'tenant_id') required String tenantId,
    required String email,
    @JsonKey(name: 'full_name') String? fullName,
    required String role,
    @JsonKey(name: 'avatar_id') @Default('mercury') String avatarId,
    @JsonKey(name: 'is_active') required bool isActive,
    @JsonKey(name: 'is_verified') required bool isVerified,
    @JsonKey(name: 'created_at') required String createdAt,
    @JsonKey(name: 'last_login_at') String? lastLoginAt,
  }) = _UserResponse;

  factory UserResponse.fromJson(Map<String, dynamic> json) =>
      _$UserResponseFromJson(json);
}

@freezed
class CollectionTimelinePoint with _$CollectionTimelinePoint {
  const factory CollectionTimelinePoint({
    required String month,
    @JsonKey(name: 'cards_added') required int cardsAdded,
  }) = _CollectionTimelinePoint;

  factory CollectionTimelinePoint.fromJson(Map<String, dynamic> json) =>
      _$CollectionTimelinePointFromJson(json);
}

@freezed
class UserStatsResponse with _$UserStatsResponse {
  const factory UserStatsResponse({
    @JsonKey(name: 'total_items') required int totalItems,
    @JsonKey(name: 'total_cards') required int totalCards,
    @JsonKey(name: 'foil_items') @Default(0) int foilItems,
    @JsonKey(name: 'color_breakdown') @Default({}) Map<String, int> colorBreakdown,
    @JsonKey(name: 'type_breakdown') @Default({}) Map<String, int> typeBreakdown,
    @JsonKey(name: 'set_breakdown') @Default({}) Map<String, int> setBreakdown,
    @JsonKey(name: 'collection_timeline') @Default([]) List<CollectionTimelinePoint> collectionTimeline,
  }) = _UserStatsResponse;

  factory UserStatsResponse.fromJson(Map<String, dynamic> json) =>
      _$UserStatsResponseFromJson(json);
}

@freezed
class DeviceSession with _$DeviceSession {
  const factory DeviceSession({
    required String id,
    @JsonKey(name: 'device_info') String? deviceInfo,
    @JsonKey(name: 'last_used_at') String? lastUsedAt,
    @JsonKey(name: 'last_used_ip') String? lastUsedIp,
    @JsonKey(name: 'last_used_user_agent') String? lastUsedUserAgent,
    @JsonKey(name: 'created_at') required String createdAt,
  }) = _DeviceSession;

  factory DeviceSession.fromJson(Map<String, dynamic> json) =>
      _$DeviceSessionFromJson(json);
}

@freezed
class LoginRequest with _$LoginRequest {
  const factory LoginRequest({
    required String email,
    required String password,
  }) = _LoginRequest;

  factory LoginRequest.fromJson(Map<String, dynamic> json) =>
      _$LoginRequestFromJson(json);
}

@freezed
class RegisterRequest with _$RegisterRequest {
  const factory RegisterRequest({
    required String email,
    required String password,
    @JsonKey(name: 'full_name') String? fullName,
  }) = _RegisterRequest;

  factory RegisterRequest.fromJson(Map<String, dynamic> json) =>
      _$RegisterRequestFromJson(json);
}
