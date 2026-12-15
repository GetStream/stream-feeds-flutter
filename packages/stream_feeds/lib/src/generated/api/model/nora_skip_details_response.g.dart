// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'nora_skip_details_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

NoraSkipDetailsResponse _$NoraSkipDetailsResponseFromJson(
  Map<String, dynamic> json,
) => NoraSkipDetailsResponse(
  ageSeconds: (json['age_seconds'] as num?)?.toInt(),
  dailyLimit: (json['daily_limit'] as num?)?.toInt(),
  flagCreatedAt: _$JsonConverterFromJson<Object, DateTime>(
    json['flag_created_at'],
    const StreamDateTimeConverter().fromJson,
  ),
  maxAgeSeconds: (json['max_age_seconds'] as num?)?.toInt(),
  queueCapacity: (json['queue_capacity'] as num?)?.toInt(),
  skippedAt: const StreamDateTimeConverter().fromJson(
    json['skipped_at'] as Object,
  ),
);

Map<String, dynamic> _$NoraSkipDetailsResponseToJson(
  NoraSkipDetailsResponse instance,
) => <String, dynamic>{
  'age_seconds': instance.ageSeconds,
  'daily_limit': instance.dailyLimit,
  'flag_created_at': _$JsonConverterToJson<Object, DateTime>(
    instance.flagCreatedAt,
    const StreamDateTimeConverter().toJson,
  ),
  'max_age_seconds': instance.maxAgeSeconds,
  'queue_capacity': instance.queueCapacity,
  'skipped_at': const StreamDateTimeConverter().toJson(instance.skippedAt),
};

Value? _$JsonConverterFromJson<Json, Value>(
  Object? json,
  Value? Function(Json json) fromJson,
) => json == null ? null : fromJson(json as Json);

Json? _$JsonConverterToJson<Json, Value>(
  Value? value,
  Json? Function(Value value) toJson,
) => value == null ? null : toJson(value);
