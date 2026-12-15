// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'comment_feedback_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CommentFeedbackResponse {
  String get commentId;
  String get duration;
  bool get hide;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CommentFeedbackResponse &&
            (identical(other.commentId, commentId) || other.commentId == commentId) &&
            (identical(other.duration, duration) || other.duration == duration) &&
            (identical(other.hide, hide) || other.hide == hide));
  }

  @override
  int get hashCode => Object.hash(runtimeType, commentId, duration, hide);

  @override
  String toString() {
    return 'CommentFeedbackResponse(commentId: $commentId, duration: $duration, hide: $hide)';
  }
}
