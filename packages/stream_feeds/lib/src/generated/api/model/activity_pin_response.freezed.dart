// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'activity_pin_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ActivityPinResponse {
  ActivityResponse get activity;
  DateTime get createdAt;
  String get feed;
  DateTime get updatedAt;
  UserResponse get user;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ActivityPinResponse &&
            (identical(other.activity, activity) || other.activity == activity) &&
            (identical(other.createdAt, createdAt) || other.createdAt == createdAt) &&
            (identical(other.feed, feed) || other.feed == feed) &&
            (identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt) &&
            (identical(other.user, user) || other.user == user));
  }

  @override
  int get hashCode => Object.hash(runtimeType, activity, createdAt, feed, updatedAt, user);

  @override
  String toString() {
    return 'ActivityPinResponse(activity: $activity, createdAt: $createdAt, feed: $feed, updatedAt: $updatedAt, user: $user)';
  }
}
