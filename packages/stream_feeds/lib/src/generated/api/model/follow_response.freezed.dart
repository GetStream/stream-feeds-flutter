// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'follow_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FollowResponse {
  DateTime get createdAt;
  Map<String, Object?>? get custom;
  String get followerRole;
  FollowResponsePushPreference get pushPreference;
  DateTime? get requestAcceptedAt;
  DateTime? get requestRejectedAt;
  FeedResponse get sourceFeed;
  FollowResponseStatus get status;
  FeedResponse get targetFeed;
  DateTime get updatedAt;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is FollowResponse &&
            (identical(other.createdAt, createdAt) || other.createdAt == createdAt) &&
            const DeepCollectionEquality().equals(other.custom, custom) &&
            (identical(other.followerRole, followerRole) || other.followerRole == followerRole) &&
            (identical(other.pushPreference, pushPreference) || other.pushPreference == pushPreference) &&
            (identical(other.requestAcceptedAt, requestAcceptedAt) || other.requestAcceptedAt == requestAcceptedAt) &&
            (identical(other.requestRejectedAt, requestRejectedAt) || other.requestRejectedAt == requestRejectedAt) &&
            (identical(other.sourceFeed, sourceFeed) || other.sourceFeed == sourceFeed) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.targetFeed, targetFeed) || other.targetFeed == targetFeed) &&
            (identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    createdAt,
    const DeepCollectionEquality().hash(custom),
    followerRole,
    pushPreference,
    requestAcceptedAt,
    requestRejectedAt,
    sourceFeed,
    status,
    targetFeed,
    updatedAt,
  );

  @override
  String toString() {
    return 'FollowResponse(createdAt: $createdAt, custom: $custom, followerRole: $followerRole, pushPreference: $pushPreference, requestAcceptedAt: $requestAcceptedAt, requestRejectedAt: $requestRejectedAt, sourceFeed: $sourceFeed, status: $status, targetFeed: $targetFeed, updatedAt: $updatedAt)';
  }
}
