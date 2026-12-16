// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'update_scheduled_activity_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UpdateScheduledActivityRequest {
  ActivityRequest? get activity;
  DateTime? get scheduledAt;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UpdateScheduledActivityRequest &&
            (identical(other.activity, activity) || other.activity == activity) &&
            (identical(other.scheduledAt, scheduledAt) || other.scheduledAt == scheduledAt));
  }

  @override
  int get hashCode => Object.hash(runtimeType, activity, scheduledAt);

  @override
  String toString() {
    return 'UpdateScheduledActivityRequest(activity: $activity, scheduledAt: $scheduledAt)';
  }
}
