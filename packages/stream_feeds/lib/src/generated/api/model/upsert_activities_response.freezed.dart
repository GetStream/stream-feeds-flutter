// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'upsert_activities_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UpsertActivitiesResponse {
  List<ActivityResponse> get activities;
  String get duration;
  int? get mentionNotificationsCreated;
  List<String>? get skippedExisting;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UpsertActivitiesResponse &&
            const DeepCollectionEquality().equals(
              other.activities,
              activities,
            ) &&
            (identical(other.duration, duration) || other.duration == duration) &&
            (identical(
                  other.mentionNotificationsCreated,
                  mentionNotificationsCreated,
                ) ||
                other.mentionNotificationsCreated == mentionNotificationsCreated) &&
            const DeepCollectionEquality().equals(
              other.skippedExisting,
              skippedExisting,
            ));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(activities),
    duration,
    mentionNotificationsCreated,
    const DeepCollectionEquality().hash(skippedExisting),
  );

  @override
  String toString() {
    return 'UpsertActivitiesResponse(activities: $activities, duration: $duration, mentionNotificationsCreated: $mentionNotificationsCreated, skippedExisting: $skippedExisting)';
  }
}
