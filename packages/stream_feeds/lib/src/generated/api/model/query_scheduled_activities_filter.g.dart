// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'query_scheduled_activities_filter.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

QueryScheduledActivitiesFilter _$QueryScheduledActivitiesFilterFromJson(
  Map<String, dynamic> json,
) => QueryScheduledActivitiesFilter(
  fid: json['fid'] as String?,
  status: (json['status'] as List<dynamic>?)?.map((e) => e as ScheduledActivityQueryStatus).toList(),
  userId: json['user_id'] as String?,
);

Map<String, dynamic> _$QueryScheduledActivitiesFilterToJson(
  QueryScheduledActivitiesFilter instance,
) => <String, dynamic>{
  'fid': instance.fid,
  'status': instance.status,
  'user_id': instance.userId,
};
