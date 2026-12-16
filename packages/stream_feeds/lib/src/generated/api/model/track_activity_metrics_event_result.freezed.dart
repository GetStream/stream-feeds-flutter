// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'track_activity_metrics_event_result.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TrackActivityMetricsEventResult {
  String get activityId;
  bool get allowed;
  String? get error;
  String get metric;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is TrackActivityMetricsEventResult &&
            (identical(other.activityId, activityId) || other.activityId == activityId) &&
            (identical(other.allowed, allowed) || other.allowed == allowed) &&
            (identical(other.error, error) || other.error == error) &&
            (identical(other.metric, metric) || other.metric == metric));
  }

  @override
  int get hashCode => Object.hash(runtimeType, activityId, allowed, error, metric);

  @override
  String toString() {
    return 'TrackActivityMetricsEventResult(activityId: $activityId, allowed: $allowed, error: $error, metric: $metric)';
  }
}
