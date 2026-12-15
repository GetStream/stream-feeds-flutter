// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'track_activity_metrics_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TrackActivityMetricsEvent {
  String get activityId;
  int? get delta;
  int? get dwellMs;
  String get metric;
  int? get position;
  String? get requestId;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is TrackActivityMetricsEvent &&
            (identical(other.activityId, activityId) || other.activityId == activityId) &&
            (identical(other.delta, delta) || other.delta == delta) &&
            (identical(other.dwellMs, dwellMs) || other.dwellMs == dwellMs) &&
            (identical(other.metric, metric) || other.metric == metric) &&
            (identical(other.position, position) || other.position == position) &&
            (identical(other.requestId, requestId) || other.requestId == requestId));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    activityId,
    delta,
    dwellMs,
    metric,
    position,
    requestId,
  );

  @override
  String toString() {
    return 'TrackActivityMetricsEvent(activityId: $activityId, delta: $delta, dwellMs: $dwellMs, metric: $metric, position: $position, requestId: $requestId)';
  }
}
