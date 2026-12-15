// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'schedule_activity_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ScheduleActivityRequest _$ScheduleActivityRequestFromJson(
  Map<String, dynamic> json,
) => ScheduleActivityRequest(
  attachments: (json['attachments'] as List<dynamic>?)
      ?.map((e) => Attachment.fromJson(e as Map<String, dynamic>))
      .toList(),
  collectionRefs: (json['collection_refs'] as List<dynamic>?)?.map((e) => e as String).toList(),
  collections: (json['collections'] as List<dynamic>?)
      ?.map((e) => CollectionRequest.fromJson(e as Map<String, dynamic>))
      .toList(),
  copyCustomToNotification: json['copy_custom_to_notification'] as bool?,
  createNotificationActivity: json['create_notification_activity'] as bool?,
  custom: json['custom'] as Map<String, dynamic>?,
  expiresAt: json['expires_at'] as String?,
  feeds: (json['feeds'] as List<dynamic>).map((e) => e as String).toList(),
  filterTags: (json['filter_tags'] as List<dynamic>?)?.map((e) => e as String).toList(),
  id: json['id'] as String?,
  interestTags: (json['interest_tags'] as List<dynamic>?)?.map((e) => e as String).toList(),
  location: json['location'] == null ? null : Location.fromJson(json['location'] as Map<String, dynamic>),
  mentionedUserIds: (json['mentioned_user_ids'] as List<dynamic>?)?.map((e) => e as String).toList(),
  parentId: json['parent_id'] as String?,
  pollId: json['poll_id'] as String?,
  restrictReplies: json['restrict_replies'] as RestrictReplies?,
  scheduledAt: _$JsonConverterFromJson<Object, DateTime>(
    json['scheduled_at'],
    const StreamDateTimeConverter().fromJson,
  ),
  searchData: json['search_data'] as Map<String, dynamic>?,
  skipEnrichUrl: json['skip_enrich_url'] as bool?,
  skipPush: json['skip_push'] as bool?,
  text: json['text'] as String?,
  type: json['type'] as String,
  visibility: json['visibility'] as ActivityVisibility?,
  visibilityTag: json['visibility_tag'] as String?,
);

Map<String, dynamic> _$ScheduleActivityRequestToJson(
  ScheduleActivityRequest instance,
) => <String, dynamic>{
  'attachments': instance.attachments?.map((e) => e.toJson()).toList(),
  'collection_refs': instance.collectionRefs,
  'collections': instance.collections?.map((e) => e.toJson()).toList(),
  'copy_custom_to_notification': instance.copyCustomToNotification,
  'create_notification_activity': instance.createNotificationActivity,
  'custom': instance.custom,
  'expires_at': instance.expiresAt,
  'feeds': instance.feeds,
  'filter_tags': instance.filterTags,
  'id': instance.id,
  'interest_tags': instance.interestTags,
  'location': instance.location?.toJson(),
  'mentioned_user_ids': instance.mentionedUserIds,
  'parent_id': instance.parentId,
  'poll_id': instance.pollId,
  'restrict_replies': instance.restrictReplies,
  'scheduled_at': _$JsonConverterToJson<Object, DateTime>(
    instance.scheduledAt,
    const StreamDateTimeConverter().toJson,
  ),
  'search_data': instance.searchData,
  'skip_enrich_url': instance.skipEnrichUrl,
  'skip_push': instance.skipPush,
  'text': instance.text,
  'type': instance.type,
  'visibility': instance.visibility,
  'visibility_tag': instance.visibilityTag,
};

Value? _$JsonConverterFromJson<Json, Value>(
  Object? json,
  Value? Function(Json json) fromJson,
) => json == null ? null : fromJson(json as Json);

Json? _$JsonConverterToJson<Json, Value>(
  Value? value,
  Json? Function(Value value) toJson,
) => value == null ? null : toJson(value);
