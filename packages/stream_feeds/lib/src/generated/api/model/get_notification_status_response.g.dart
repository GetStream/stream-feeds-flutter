// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_notification_status_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetNotificationStatusResponse _$GetNotificationStatusResponseFromJson(
  Map<String, dynamic> json,
) => GetNotificationStatusResponse(
  duration: json['duration'] as String,
  lastReadAt: _$JsonConverterFromJson<Object, DateTime>(
    json['last_read_at'],
    const StreamDateTimeConverter().fromJson,
  ),
  lastSeenAt: _$JsonConverterFromJson<Object, DateTime>(
    json['last_seen_at'],
    const StreamDateTimeConverter().fromJson,
  ),
  unread: (json['unread'] as num).toInt(),
  unseen: (json['unseen'] as num).toInt(),
);

Map<String, dynamic> _$GetNotificationStatusResponseToJson(
  GetNotificationStatusResponse instance,
) => <String, dynamic>{
  'duration': instance.duration,
  'last_read_at': _$JsonConverterToJson<Object, DateTime>(
    instance.lastReadAt,
    const StreamDateTimeConverter().toJson,
  ),
  'last_seen_at': _$JsonConverterToJson<Object, DateTime>(
    instance.lastSeenAt,
    const StreamDateTimeConverter().toJson,
  ),
  'unread': instance.unread,
  'unseen': instance.unseen,
};

Value? _$JsonConverterFromJson<Json, Value>(
  Object? json,
  Value? Function(Json json) fromJson,
) => json == null ? null : fromJson(json as Json);

Json? _$JsonConverterToJson<Json, Value>(
  Value? value,
  Json? Function(Value value) toJson,
) => value == null ? null : toJson(value);
