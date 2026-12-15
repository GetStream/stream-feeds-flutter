// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'scheduled_activity_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ScheduledActivityResponse _$ScheduledActivityResponseFromJson(
  Map<String, dynamic> json,
) => ScheduledActivityResponse(
  activity: ScheduledActivityPreview.fromJson(
    json['activity'] as Map<String, dynamic>,
  ),
  createdAt: const StreamDateTimeConverter().fromJson(
    json['created_at'] as Object,
  ),
  failureReason: json['failure_reason'] as ScheduledActivityFailureReason?,
  feeds: (json['feeds'] as List<dynamic>).map((e) => e as String).toList(),
  id: json['id'] as String,
  scheduledAt: const StreamDateTimeConverter().fromJson(
    json['scheduled_at'] as Object,
  ),
  status: json['status'] as ScheduledActivityStatus,
  updatedAt: const StreamDateTimeConverter().fromJson(
    json['updated_at'] as Object,
  ),
  userId: json['user_id'] as String,
);

Map<String, dynamic> _$ScheduledActivityResponseToJson(
  ScheduledActivityResponse instance,
) => <String, dynamic>{
  'activity': instance.activity.toJson(),
  'created_at': const StreamDateTimeConverter().toJson(instance.createdAt),
  'failure_reason': instance.failureReason,
  'feeds': instance.feeds,
  'id': instance.id,
  'scheduled_at': const StreamDateTimeConverter().toJson(instance.scheduledAt),
  'status': instance.status,
  'updated_at': const StreamDateTimeConverter().toJson(instance.updatedAt),
  'user_id': instance.userId,
};
