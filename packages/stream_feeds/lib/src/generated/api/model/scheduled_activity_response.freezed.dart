// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'scheduled_activity_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ScheduledActivityResponse {
  ScheduledActivityPreview get activity;
  DateTime get createdAt;
  ScheduledActivityFailureReason? get failureReason;
  List<String> get feeds;
  String get id;
  DateTime get scheduledAt;
  ScheduledActivityStatus get status;
  DateTime get updatedAt;
  String get userId;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ScheduledActivityResponse &&
            (identical(other.activity, activity) || other.activity == activity) &&
            (identical(other.createdAt, createdAt) || other.createdAt == createdAt) &&
            (identical(other.failureReason, failureReason) || other.failureReason == failureReason) &&
            const DeepCollectionEquality().equals(other.feeds, feeds) &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.scheduledAt, scheduledAt) || other.scheduledAt == scheduledAt) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt) &&
            (identical(other.userId, userId) || other.userId == userId));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    activity,
    createdAt,
    failureReason,
    const DeepCollectionEquality().hash(feeds),
    id,
    scheduledAt,
    status,
    updatedAt,
    userId,
  );

  @override
  String toString() {
    return 'ScheduledActivityResponse(activity: $activity, createdAt: $createdAt, failureReason: $failureReason, feeds: $feeds, id: $id, scheduledAt: $scheduledAt, status: $status, updatedAt: $updatedAt, userId: $userId)';
  }
}
