// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'activity_feedback_event_payload.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ActivityFeedbackEventPayload {
  ActivityFeedbackEventPayloadAction get action;
  String get activityId;
  DateTime get createdAt;
  DateTime get updatedAt;
  UserResponse get user;
  String get value;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ActivityFeedbackEventPayload &&
            (identical(other.action, action) || other.action == action) &&
            (identical(other.activityId, activityId) || other.activityId == activityId) &&
            (identical(other.createdAt, createdAt) || other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt) &&
            (identical(other.user, user) || other.user == user) &&
            (identical(other.value, value) || other.value == value));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    action,
    activityId,
    createdAt,
    updatedAt,
    user,
    value,
  );

  @override
  String toString() {
    return 'ActivityFeedbackEventPayload(action: $action, activityId: $activityId, createdAt: $createdAt, updatedAt: $updatedAt, user: $user, value: $value)';
  }
}
