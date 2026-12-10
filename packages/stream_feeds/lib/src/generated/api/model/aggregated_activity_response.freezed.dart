// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'aggregated_activity_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AggregatedActivityResponse {
  List<ActivityResponse> get activities;
  int get activityCount;
  DateTime get createdAt;
  String get group;
  bool? get isRead;
  bool? get isSeen;
  bool? get isWatched;
  double get score;
  DateTime get updatedAt;
  int get userCount;
  bool get userCountTruncated;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AggregatedActivityResponse &&
            const DeepCollectionEquality().equals(
              other.activities,
              activities,
            ) &&
            (identical(other.activityCount, activityCount) || other.activityCount == activityCount) &&
            (identical(other.createdAt, createdAt) || other.createdAt == createdAt) &&
            (identical(other.group, group) || other.group == group) &&
            (identical(other.isRead, isRead) || other.isRead == isRead) &&
            (identical(other.isSeen, isSeen) || other.isSeen == isSeen) &&
            (identical(other.isWatched, isWatched) || other.isWatched == isWatched) &&
            (identical(other.score, score) || other.score == score) &&
            (identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt) &&
            (identical(other.userCount, userCount) || other.userCount == userCount) &&
            (identical(other.userCountTruncated, userCountTruncated) ||
                other.userCountTruncated == userCountTruncated));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(activities),
    activityCount,
    createdAt,
    group,
    isRead,
    isSeen,
    isWatched,
    score,
    updatedAt,
    userCount,
    userCountTruncated,
  );

  @override
  String toString() {
    return 'AggregatedActivityResponse(activities: $activities, activityCount: $activityCount, createdAt: $createdAt, group: $group, isRead: $isRead, isSeen: $isSeen, isWatched: $isWatched, score: $score, updatedAt: $updatedAt, userCount: $userCount, userCountTruncated: $userCountTruncated)';
  }
}
