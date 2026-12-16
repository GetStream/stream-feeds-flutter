// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'schedule_activity_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ScheduleActivityResponse _$ScheduleActivityResponseFromJson(
  Map<String, dynamic> json,
) => ScheduleActivityResponse(
  duration: json['duration'] as String,
  scheduledActivity: ScheduledActivityResponse.fromJson(
    json['scheduled_activity'] as Map<String, dynamic>,
  ),
);

Map<String, dynamic> _$ScheduleActivityResponseToJson(
  ScheduleActivityResponse instance,
) => <String, dynamic>{
  'duration': instance.duration,
  'scheduled_activity': instance.scheduledActivity.toJson(),
};
