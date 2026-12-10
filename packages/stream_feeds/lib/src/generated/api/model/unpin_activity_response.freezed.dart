// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'unpin_activity_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UnpinActivityResponse {
  ActivityResponse get activity;
  String get duration;
  String get feed;
  String get userId;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UnpinActivityResponse &&
            (identical(other.activity, activity) || other.activity == activity) &&
            (identical(other.duration, duration) || other.duration == duration) &&
            (identical(other.feed, feed) || other.feed == feed) &&
            (identical(other.userId, userId) || other.userId == userId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, activity, duration, feed, userId);

  @override
  String toString() {
    return 'UnpinActivityResponse(activity: $activity, duration: $duration, feed: $feed, userId: $userId)';
  }
}
