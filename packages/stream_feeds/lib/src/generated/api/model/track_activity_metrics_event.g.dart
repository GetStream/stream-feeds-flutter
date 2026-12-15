// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'track_activity_metrics_event.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TrackActivityMetricsEvent _$TrackActivityMetricsEventFromJson(
  Map<String, dynamic> json,
) => TrackActivityMetricsEvent(
  activityId: json['activity_id'] as String,
  delta: (json['delta'] as num?)?.toInt(),
  dwellMs: (json['dwell_ms'] as num?)?.toInt(),
  metric: json['metric'] as String,
  position: (json['position'] as num?)?.toInt(),
  requestId: json['request_id'] as String?,
);

Map<String, dynamic> _$TrackActivityMetricsEventToJson(
  TrackActivityMetricsEvent instance,
) => <String, dynamic>{
  'activity_id': instance.activityId,
  'delta': instance.delta,
  'dwell_ms': instance.dwellMs,
  'metric': instance.metric,
  'position': instance.position,
  'request_id': instance.requestId,
};
