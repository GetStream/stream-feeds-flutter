// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'feed_ban_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FeedBanResponse {
  DateTime get createdAt;
  UserResponse? get createdBy;
  String? get createdById;
  DateTime? get expires;
  String get feedFid;
  String get reason;
  String get targetUserId;
  UserResponse? get user;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is FeedBanResponse &&
            (identical(other.createdAt, createdAt) || other.createdAt == createdAt) &&
            (identical(other.createdBy, createdBy) || other.createdBy == createdBy) &&
            (identical(other.createdById, createdById) || other.createdById == createdById) &&
            (identical(other.expires, expires) || other.expires == expires) &&
            (identical(other.feedFid, feedFid) || other.feedFid == feedFid) &&
            (identical(other.reason, reason) || other.reason == reason) &&
            (identical(other.targetUserId, targetUserId) || other.targetUserId == targetUserId) &&
            (identical(other.user, user) || other.user == user));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    createdAt,
    createdBy,
    createdById,
    expires,
    feedFid,
    reason,
    targetUserId,
    user,
  );

  @override
  String toString() {
    return 'FeedBanResponse(createdAt: $createdAt, createdBy: $createdBy, createdById: $createdById, expires: $expires, feedFid: $feedFid, reason: $reason, targetUserId: $targetUserId, user: $user)';
  }
}
