// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'moderation_context_caption_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ModerationContextCaptionResponse _$ModerationContextCaptionResponseFromJson(
  Map<String, dynamic> json,
) => ModerationContextCaptionResponse(
  contentId: json['content_id'] as String,
  entityCreatorId: json['entity_creator_id'] as String,
  publishedAt: const StreamDateTimeConverter().fromJson(
    json['published_at'] as Object,
  ),
  receivedAt: const StreamDateTimeConverter().fromJson(
    json['received_at'] as Object,
  ),
  text: json['text'] as String,
  timestampSource: json['timestamp_source'] as String,
  truncated: json['truncated'] as bool?,
);

Map<String, dynamic> _$ModerationContextCaptionResponseToJson(
  ModerationContextCaptionResponse instance,
) => <String, dynamic>{
  'content_id': instance.contentId,
  'entity_creator_id': instance.entityCreatorId,
  'published_at': const StreamDateTimeConverter().toJson(instance.publishedAt),
  'received_at': const StreamDateTimeConverter().toJson(instance.receivedAt),
  'text': instance.text,
  'timestamp_source': instance.timestampSource,
  'truncated': instance.truncated,
};
