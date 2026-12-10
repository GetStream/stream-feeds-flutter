// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'change_feed_visibility_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ChangeFeedVisibilityRequest {
  ChangeFeedVisibilityRequestPendingFollowsAction? get pendingFollowsAction;
  ChangeFeedVisibilityRequestVisibility get visibility;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ChangeFeedVisibilityRequest &&
            (identical(other.pendingFollowsAction, pendingFollowsAction) ||
                other.pendingFollowsAction == pendingFollowsAction) &&
            (identical(other.visibility, visibility) || other.visibility == visibility));
  }

  @override
  int get hashCode => Object.hash(runtimeType, pendingFollowsAction, visibility);

  @override
  String toString() {
    return 'ChangeFeedVisibilityRequest(pendingFollowsAction: $pendingFollowsAction, visibility: $visibility)';
  }
}
