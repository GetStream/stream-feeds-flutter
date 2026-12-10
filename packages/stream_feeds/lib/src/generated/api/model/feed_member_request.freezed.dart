// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'feed_member_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FeedMemberRequest {
  Map<String, Object?>? get custom;
  bool? get invite;
  String? get membershipLevel;
  String? get role;
  String get userId;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is FeedMemberRequest &&
            const DeepCollectionEquality().equals(other.custom, custom) &&
            (identical(other.invite, invite) || other.invite == invite) &&
            (identical(other.membershipLevel, membershipLevel) || other.membershipLevel == membershipLevel) &&
            (identical(other.role, role) || other.role == role) &&
            (identical(other.userId, userId) || other.userId == userId));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(custom),
    invite,
    membershipLevel,
    role,
    userId,
  );

  @override
  String toString() {
    return 'FeedMemberRequest(custom: $custom, invite: $invite, membershipLevel: $membershipLevel, role: $role, userId: $userId)';
  }
}
