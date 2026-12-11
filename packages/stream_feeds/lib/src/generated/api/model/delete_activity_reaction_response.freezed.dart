// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'delete_activity_reaction_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DeleteActivityReactionResponse {
  ActivityResponse get activity;
  String get duration;
  FeedsReactionResponse get reaction;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is DeleteActivityReactionResponse &&
            (identical(other.activity, activity) || other.activity == activity) &&
            (identical(other.duration, duration) || other.duration == duration) &&
            (identical(other.reaction, reaction) || other.reaction == reaction));
  }

  @override
  int get hashCode => Object.hash(runtimeType, activity, duration, reaction);

  @override
  String toString() {
    return 'DeleteActivityReactionResponse(activity: $activity, duration: $duration, reaction: $reaction)';
  }
}
