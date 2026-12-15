// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'publish_scheduled_activity_now_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PublishScheduledActivityNowResponse _$PublishScheduledActivityNowResponseFromJson(Map<String, dynamic> json) =>
    PublishScheduledActivityNowResponse(
      duration: json['duration'] as String,
      scheduledActivity: ScheduledActivityResponse.fromJson(
        json['scheduled_activity'] as Map<String, dynamic>,
      ),
    );

Map<String, dynamic> _$PublishScheduledActivityNowResponseToJson(
  PublishScheduledActivityNowResponse instance,
) => <String, dynamic>{
  'duration': instance.duration,
  'scheduled_activity': instance.scheduledActivity.toJson(),
};
