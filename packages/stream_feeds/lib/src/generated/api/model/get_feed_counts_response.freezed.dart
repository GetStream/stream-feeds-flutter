// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'get_feed_counts_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GetFeedCountsResponse {
  int get activityCount;
  int get commentCount;
  String get duration;
  int get totalCount;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is GetFeedCountsResponse &&
            (identical(other.activityCount, activityCount) || other.activityCount == activityCount) &&
            (identical(other.commentCount, commentCount) || other.commentCount == commentCount) &&
            (identical(other.duration, duration) || other.duration == duration) &&
            (identical(other.totalCount, totalCount) || other.totalCount == totalCount));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    activityCount,
    commentCount,
    duration,
    totalCount,
  );

  @override
  String toString() {
    return 'GetFeedCountsResponse(activityCount: $activityCount, commentCount: $commentCount, duration: $duration, totalCount: $totalCount)';
  }
}
