// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'query_feed_bans_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

QueryFeedBansRequest _$QueryFeedBansRequestFromJson(
  Map<String, dynamic> json,
) => QueryFeedBansRequest(
  includeExpired: json['include_expired'] as bool?,
  limit: (json['limit'] as num?)?.toInt(),
  next: json['next'] as String?,
  prev: json['prev'] as String?,
  targetUserId: json['target_user_id'] as String?,
);

Map<String, dynamic> _$QueryFeedBansRequestToJson(
  QueryFeedBansRequest instance,
) => <String, dynamic>{
  'include_expired': instance.includeExpired,
  'limit': instance.limit,
  'next': instance.next,
  'prev': instance.prev,
  'target_user_id': instance.targetUserId,
};
