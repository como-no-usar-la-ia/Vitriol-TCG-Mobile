// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TokenResponseImpl _$$TokenResponseImplFromJson(Map<String, dynamic> json) =>
    _$TokenResponseImpl(
      accessToken: json['access_token'] as String,
      __REDACTADO_REFRESH_TOKEN__: json['refresh_token'] as String,
      tokenType: json['token_type'] as String,
      expiresIn: (json['expires_in'] as num).toInt(),
    );

Map<String, dynamic> _$$TokenResponseImplToJson(_$TokenResponseImpl instance) =>
    <String, dynamic>{
      'access_token': instance.accessToken,
      'refresh_token': instance.__REDACTADO_REFRESH_TOKEN__,
      'token_type': instance.tokenType,
      'expires_in': instance.expiresIn,
    };

_$UserResponseImpl _$$UserResponseImplFromJson(Map<String, dynamic> json) =>
    _$UserResponseImpl(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      tenantId: json['tenant_id'] as String,
      email: json['email'] as String,
      fullName: json['full_name'] as String?,
      role: json['role'] as String,
      avatarId: json['avatar_id'] as String? ?? 'mercury',
      isActive: json['is_active'] as bool,
      isVerified: json['is_verified'] as bool,
      createdAt: json['created_at'] as String,
      lastLoginAt: json['last_login_at'] as String?,
    );

Map<String, dynamic> _$$UserResponseImplToJson(_$UserResponseImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_id': instance.userId,
      'tenant_id': instance.tenantId,
      'email': instance.email,
      'full_name': instance.fullName,
      'role': instance.role,
      'avatar_id': instance.avatarId,
      'is_active': instance.isActive,
      'is_verified': instance.isVerified,
      'created_at': instance.createdAt,
      'last_login_at': instance.lastLoginAt,
    };

_$CollectionTimelinePointImpl _$$CollectionTimelinePointImplFromJson(
        Map<String, dynamic> json) =>
    _$CollectionTimelinePointImpl(
      month: json['month'] as String,
      cardsAdded: (json['cards_added'] as num).toInt(),
    );

Map<String, dynamic> _$$CollectionTimelinePointImplToJson(
        _$CollectionTimelinePointImpl instance) =>
    <String, dynamic>{
      'month': instance.month,
      'cards_added': instance.cardsAdded,
    };

_$UserStatsResponseImpl _$$UserStatsResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$UserStatsResponseImpl(
      totalItems: (json['total_items'] as num).toInt(),
      totalCards: (json['total_cards'] as num).toInt(),
      foilItems: (json['foil_items'] as num?)?.toInt() ?? 0,
      colorBreakdown: (json['color_breakdown'] as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(k, (e as num).toInt()),
          ) ??
          const {},
      typeBreakdown: (json['type_breakdown'] as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(k, (e as num).toInt()),
          ) ??
          const {},
      setBreakdown: (json['set_breakdown'] as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(k, (e as num).toInt()),
          ) ??
          const {},
      collectionTimeline: (json['collection_timeline'] as List<dynamic>?)
              ?.map((e) =>
                  CollectionTimelinePoint.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$$UserStatsResponseImplToJson(
        _$UserStatsResponseImpl instance) =>
    <String, dynamic>{
      'total_items': instance.totalItems,
      'total_cards': instance.totalCards,
      'foil_items': instance.foilItems,
      'color_breakdown': instance.colorBreakdown,
      'type_breakdown': instance.typeBreakdown,
      'set_breakdown': instance.setBreakdown,
      'collection_timeline': instance.collectionTimeline,
    };

_$DeviceSessionImpl _$$DeviceSessionImplFromJson(Map<String, dynamic> json) =>
    _$DeviceSessionImpl(
      id: json['id'] as String,
      deviceInfo: json['device_info'] as String?,
      lastUsedAt: json['last_used_at'] as String?,
      lastUsedIp: json['last_used_ip'] as String?,
      lastUsedUserAgent: json['last_used_user_agent'] as String?,
      createdAt: json['created_at'] as String,
    );

Map<String, dynamic> _$$DeviceSessionImplToJson(_$DeviceSessionImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'device_info': instance.deviceInfo,
      'last_used_at': instance.lastUsedAt,
      'last_used_ip': instance.lastUsedIp,
      'last_used_user_agent': instance.lastUsedUserAgent,
      'created_at': instance.createdAt,
    };

_$LoginRequestImpl _$$LoginRequestImplFromJson(Map<String, dynamic> json) =>
    _$LoginRequestImpl(
      email: json['email'] as String,
      password: json['password'] as String,
    );

Map<String, dynamic> _$$LoginRequestImplToJson(_$LoginRequestImpl instance) =>
    <String, dynamic>{
      'email': instance.email,
      'password': instance.password,
    };

_$RegisterRequestImpl _$$RegisterRequestImplFromJson(
        Map<String, dynamic> json) =>
    _$RegisterRequestImpl(
      email: json['email'] as String,
      password: json['password'] as String,
      fullName: json['full_name'] as String?,
    );

Map<String, dynamic> _$$RegisterRequestImplToJson(
        _$RegisterRequestImpl instance) =>
    <String, dynamic>{
      'email': instance.email,
      'password': instance.password,
      'full_name': instance.fullName,
    };
