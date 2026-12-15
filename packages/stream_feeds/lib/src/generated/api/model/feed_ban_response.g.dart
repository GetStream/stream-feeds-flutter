// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'feed_ban_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FeedBanResponse _$FeedBanResponseFromJson(Map<String, dynamic> json) => FeedBanResponse(
  createdAt: const StreamDateTimeConverter().fromJson(
    json['created_at'] as Object,
  ),
  createdBy: json['created_by'] == null ? null : UserResponse.fromJson(json['created_by'] as Map<String, dynamic>),
  createdById: json['created_by_id'] as String?,
  expires: _$JsonConverterFromJson<Object, DateTime>(
    json['expires'],
    const StreamDateTimeConverter().fromJson,
  ),
  feedFid: json['feed_fid'] as String,
  reason: json['reason'] as String,
  targetUserId: json['target_user_id'] as String,
  user: json['user'] == null ? null : UserResponse.fromJson(json['user'] as Map<String, dynamic>),
);

Map<String, dynamic> _$FeedBanResponseToJson(FeedBanResponse instance) => <String, dynamic>{
  'created_at': const StreamDateTimeConverter().toJson(instance.createdAt),
  'created_by': instance.createdBy?.toJson(),
  'created_by_id': instance.createdById,
  'expires': _$JsonConverterToJson<Object, DateTime>(
    instance.expires,
    const StreamDateTimeConverter().toJson,
  ),
  'feed_fid': instance.feedFid,
  'reason': instance.reason,
  'target_user_id': instance.targetUserId,
  'user': instance.user?.toJson(),
};

Value? _$JsonConverterFromJson<Json, Value>(
  Object? json,
  Value? Function(Json json) fromJson,
) => json == null ? null : fromJson(json as Json);

Json? _$JsonConverterToJson<Json, Value>(
  Value? value,
  Json? Function(Value value) toJson,
) => value == null ? null : toJson(value);
