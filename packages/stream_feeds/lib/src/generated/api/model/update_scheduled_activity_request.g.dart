// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_scheduled_activity_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UpdateScheduledActivityRequest _$UpdateScheduledActivityRequestFromJson(
  Map<String, dynamic> json,
) => UpdateScheduledActivityRequest(
  activity: json['activity'] == null ? null : ActivityRequest.fromJson(json['activity'] as Map<String, dynamic>),
  scheduledAt: _$JsonConverterFromJson<Object, DateTime>(
    json['scheduled_at'],
    const StreamDateTimeConverter().fromJson,
  ),
);

Map<String, dynamic> _$UpdateScheduledActivityRequestToJson(
  UpdateScheduledActivityRequest instance,
) => <String, dynamic>{
  'activity': instance.activity?.toJson(),
  'scheduled_at': _$JsonConverterToJson<Object, DateTime>(
    instance.scheduledAt,
    const StreamDateTimeConverter().toJson,
  ),
};

Value? _$JsonConverterFromJson<Json, Value>(
  Object? json,
  Value? Function(Json json) fromJson,
) => json == null ? null : fromJson(json as Json);

Json? _$JsonConverterToJson<Json, Value>(
  Value? value,
  Json? Function(Value value) toJson,
) => value == null ? null : toJson(value);
