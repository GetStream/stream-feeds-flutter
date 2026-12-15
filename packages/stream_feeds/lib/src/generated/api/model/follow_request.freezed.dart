// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'follow_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FollowRequest {
  DateTime? get activityCopyAfter;
  int? get activityCopyLimit;
  bool? get copyCustomToNotification;
  bool? get createNotificationActivity;
  Map<String, Object?>? get custom;
  bool? get enrichOwnFields;
  FollowPushPreference? get pushPreference;
  bool? get skipPush;
  String get source;
  String get target;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is FollowRequest &&
            (identical(other.activityCopyAfter, activityCopyAfter) || other.activityCopyAfter == activityCopyAfter) &&
            (identical(other.activityCopyLimit, activityCopyLimit) || other.activityCopyLimit == activityCopyLimit) &&
            (identical(
                  other.copyCustomToNotification,
                  copyCustomToNotification,
                ) ||
                other.copyCustomToNotification == copyCustomToNotification) &&
            (identical(
                  other.createNotificationActivity,
                  createNotificationActivity,
                ) ||
                other.createNotificationActivity == createNotificationActivity) &&
            const DeepCollectionEquality().equals(other.custom, custom) &&
            (identical(other.enrichOwnFields, enrichOwnFields) || other.enrichOwnFields == enrichOwnFields) &&
            (identical(other.pushPreference, pushPreference) || other.pushPreference == pushPreference) &&
            (identical(other.skipPush, skipPush) || other.skipPush == skipPush) &&
            (identical(other.source, source) || other.source == source) &&
            (identical(other.target, target) || other.target == target));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    activityCopyAfter,
    activityCopyLimit,
    copyCustomToNotification,
    createNotificationActivity,
    const DeepCollectionEquality().hash(custom),
    enrichOwnFields,
    pushPreference,
    skipPush,
    source,
    target,
  );

  @override
  String toString() {
    return 'FollowRequest(activityCopyAfter: $activityCopyAfter, activityCopyLimit: $activityCopyLimit, copyCustomToNotification: $copyCustomToNotification, createNotificationActivity: $createNotificationActivity, custom: $custom, enrichOwnFields: $enrichOwnFields, pushPreference: $pushPreference, skipPush: $skipPush, source: $source, target: $target)';
  }
}
