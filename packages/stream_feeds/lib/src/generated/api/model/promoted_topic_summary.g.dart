// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'promoted_topic_summary.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PromotedTopicSummary _$PromotedTopicSummaryFromJson(
  Map<String, dynamic> json,
) => PromotedTopicSummary(
  expiresAt: const StreamDateTimeConverter().fromJson(
    json['expires_at'] as Object,
  ),
  tags: (json['tags'] as List<dynamic>).map((e) => e as String).toList(),
);

Map<String, dynamic> _$PromotedTopicSummaryToJson(
  PromotedTopicSummary instance,
) => <String, dynamic>{
  'expires_at': const StreamDateTimeConverter().toJson(instance.expiresAt),
  'tags': instance.tags,
};
