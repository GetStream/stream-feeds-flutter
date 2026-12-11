// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'get_comments_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GetCommentsResponse {
  int get commentCount;
  List<ThreadedCommentResponse> get comments;
  String get duration;
  String? get next;
  String? get prev;
  String get sort;
  int? get topLevelCommentCount;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is GetCommentsResponse &&
            (identical(other.commentCount, commentCount) || other.commentCount == commentCount) &&
            const DeepCollectionEquality().equals(other.comments, comments) &&
            (identical(other.duration, duration) || other.duration == duration) &&
            (identical(other.next, next) || other.next == next) &&
            (identical(other.prev, prev) || other.prev == prev) &&
            (identical(other.sort, sort) || other.sort == sort) &&
            (identical(other.topLevelCommentCount, topLevelCommentCount) ||
                other.topLevelCommentCount == topLevelCommentCount));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    commentCount,
    const DeepCollectionEquality().hash(comments),
    duration,
    next,
    prev,
    sort,
    topLevelCommentCount,
  );

  @override
  String toString() {
    return 'GetCommentsResponse(commentCount: $commentCount, comments: $comments, duration: $duration, next: $next, prev: $prev, sort: $sort, topLevelCommentCount: $topLevelCommentCount)';
  }
}
