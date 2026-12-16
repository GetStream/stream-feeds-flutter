// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_scheduled_activity_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UpdateScheduledActivityResponse _$UpdateScheduledActivityResponseFromJson(
  Map<String, dynamic> json,
) => UpdateScheduledActivityResponse(
  duration: json['duration'] as String,
  scheduledActivity: ScheduledActivityResponse.fromJson(
    json['scheduled_activity'] as Map<String, dynamic>,
  ),
);

Map<String, dynamic> _$UpdateScheduledActivityResponseToJson(
  UpdateScheduledActivityResponse instance,
) => <String, dynamic>{
  'duration': instance.duration,
  'scheduled_activity': instance.scheduledActivity.toJson(),
};
