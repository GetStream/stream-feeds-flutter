// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'get_or_create_unfollow_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GetOrCreateUnfollowResponse {
  bool get deleted;
  String get duration;
  FollowResponse? get follow;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is GetOrCreateUnfollowResponse &&
            (identical(other.deleted, deleted) || other.deleted == deleted) &&
            (identical(other.duration, duration) || other.duration == duration) &&
            (identical(other.follow, follow) || other.follow == follow));
  }

  @override
  int get hashCode => Object.hash(runtimeType, deleted, duration, follow);

  @override
  String toString() {
    return 'GetOrCreateUnfollowResponse(deleted: $deleted, duration: $duration, follow: $follow)';
  }
}
