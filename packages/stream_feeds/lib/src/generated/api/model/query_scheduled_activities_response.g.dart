// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'query_scheduled_activities_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

QueryScheduledActivitiesResponse _$QueryScheduledActivitiesResponseFromJson(
  Map<String, dynamic> json,
) => QueryScheduledActivitiesResponse(
  duration: json['duration'] as String,
  next: json['next'] as String?,
  scheduledActivities: (json['scheduled_activities'] as List<dynamic>)
      .map((e) => ScheduledActivityResponse.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$QueryScheduledActivitiesResponseToJson(
  QueryScheduledActivitiesResponse instance,
) => <String, dynamic>{
  'duration': instance.duration,
  'next': instance.next,
  'scheduled_activities': instance.scheduledActivities.map((e) => e.toJson()).toList(),
};
