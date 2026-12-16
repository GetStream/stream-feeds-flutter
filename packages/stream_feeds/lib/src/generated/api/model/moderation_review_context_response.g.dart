// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'moderation_review_context_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ModerationReviewContextResponse _$ModerationReviewContextResponseFromJson(
  Map<String, dynamic> json,
) => ModerationReviewContextResponse(
  available: json['available'] as bool,
  captions: (json['captions'] as List<dynamic>)
      .map(
        (e) => ModerationContextCaptionResponse.fromJson(
          e as Map<String, dynamic>,
        ),
      )
      .toList(),
  capturedAt: const StreamDateTimeConverter().fromJson(
    json['captured_at'] as Object,
  ),
  cutoffAt: const StreamDateTimeConverter().fromJson(
    json['cutoff_at'] as Object,
  ),
  kind: json['kind'] as String,
  reason: json['reason'] as String?,
  truncated: json['truncated'] as bool?,
  version: (json['version'] as num).toInt(),
);

Map<String, dynamic> _$ModerationReviewContextResponseToJson(
  ModerationReviewContextResponse instance,
) => <String, dynamic>{
  'available': instance.available,
  'captions': instance.captions.map((e) => e.toJson()).toList(),
  'captured_at': const StreamDateTimeConverter().toJson(instance.capturedAt),
  'cutoff_at': const StreamDateTimeConverter().toJson(instance.cutoffAt),
  'kind': instance.kind,
  'reason': instance.reason,
  'truncated': instance.truncated,
  'version': instance.version,
};
