// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_scheduled_activity_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetScheduledActivityResponse _$GetScheduledActivityResponseFromJson(
  Map<String, dynamic> json,
) => GetScheduledActivityResponse(
  duration: json['duration'] as String,
  scheduledActivity: ScheduledActivityResponse.fromJson(
    json['scheduled_activity'] as Map<String, dynamic>,
  ),
);

Map<String, dynamic> _$GetScheduledActivityResponseToJson(
  GetScheduledActivityResponse instance,
) => <String, dynamic>{
  'duration': instance.duration,
  'scheduled_activity': instance.scheduledActivity.toJson(),
};
