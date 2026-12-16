// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'scheduled_activity_preview.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ScheduledActivityPreview _$ScheduledActivityPreviewFromJson(
  Map<String, dynamic> json,
) => ScheduledActivityPreview(
  attachments: (json['attachments'] as List<dynamic>?)
      ?.map((e) => Attachment.fromJson(e as Map<String, dynamic>))
      .toList(),
  collectionRefs: (json['collection_refs'] as List<dynamic>?)?.map((e) => e as String).toList(),
  custom: json['custom'] as Map<String, dynamic>?,
  expiresAt: _$JsonConverterFromJson<Object, DateTime>(
    json['expires_at'],
    const StreamDateTimeConverter().fromJson,
  ),
  feeds: (json['feeds'] as List<dynamic>).map((e) => e as String).toList(),
  filterTags: (json['filter_tags'] as List<dynamic>?)?.map((e) => e as String).toList(),
  id: json['id'] as String?,
  interestTags: (json['interest_tags'] as List<dynamic>?)?.map((e) => e as String).toList(),
  location: json['location'] == null ? null : Location.fromJson(json['location'] as Map<String, dynamic>),
  mentionedUserIds: (json['mentioned_user_ids'] as List<dynamic>?)?.map((e) => e as String).toList(),
  parentId: json['parent_id'] as String?,
  pollId: json['poll_id'] as String?,
  restrictReplies: json['restrict_replies'] as RestrictReplies?,
  searchData: json['search_data'] as Map<String, dynamic>?,
  text: json['text'] as String?,
  type: json['type'] as String,
  visibility: json['visibility'] as ActivityVisibility?,
  visibilityTag: json['visibility_tag'] as String?,
);

Map<String, dynamic> _$ScheduledActivityPreviewToJson(
  ScheduledActivityPreview instance,
) => <String, dynamic>{
  'attachments': instance.attachments?.map((e) => e.toJson()).toList(),
  'collection_refs': instance.collectionRefs,
  'custom': instance.custom,
  'expires_at': _$JsonConverterToJson<Object, DateTime>(
    instance.expiresAt,
    const StreamDateTimeConverter().toJson,
  ),
  'feeds': instance.feeds,
  'filter_tags': instance.filterTags,
  'id': instance.id,
  'interest_tags': instance.interestTags,
  'location': instance.location?.toJson(),
  'mentioned_user_ids': instance.mentionedUserIds,
  'parent_id': instance.parentId,
  'poll_id': instance.pollId,
  'restrict_replies': instance.restrictReplies,
  'search_data': instance.searchData,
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
