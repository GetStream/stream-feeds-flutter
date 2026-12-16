// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'query_scheduled_activities_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

QueryScheduledActivitiesRequest _$QueryScheduledActivitiesRequestFromJson(
  Map<String, dynamic> json,
) => QueryScheduledActivitiesRequest(
  filter: json['filter'] == null
      ? null
      : QueryScheduledActivitiesFilter.fromJson(
          json['filter'] as Map<String, dynamic>,
        ),
  limit: (json['limit'] as num?)?.toInt(),
  next: json['next'] as String?,
);

Map<String, dynamic> _$QueryScheduledActivitiesRequestToJson(
  QueryScheduledActivitiesRequest instance,
) => <String, dynamic>{
  'filter': instance.filter?.toJson(),
  'limit': instance.limit,
  'next': instance.next,
};
