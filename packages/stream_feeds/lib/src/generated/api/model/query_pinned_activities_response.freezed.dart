// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'query_pinned_activities_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$QueryPinnedActivitiesResponse {
  String get duration;
  String? get next;
  List<ActivityPinResponse> get pinnedActivities;
  String? get prev;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is QueryPinnedActivitiesResponse &&
            (identical(other.duration, duration) || other.duration == duration) &&
            (identical(other.next, next) || other.next == next) &&
            const DeepCollectionEquality().equals(
              other.pinnedActivities,
              pinnedActivities,
            ) &&
            (identical(other.prev, prev) || other.prev == prev));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    duration,
    next,
    const DeepCollectionEquality().hash(pinnedActivities),
    prev,
  );

  @override
  String toString() {
    return 'QueryPinnedActivitiesResponse(duration: $duration, next: $next, pinnedActivities: $pinnedActivities, prev: $prev)';
  }
}
