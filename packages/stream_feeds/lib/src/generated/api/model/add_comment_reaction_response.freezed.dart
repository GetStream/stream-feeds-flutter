// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'add_comment_reaction_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AddCommentReactionResponse {
  CommentResponse get comment;
  int get counterDelta;
  String get duration;
  bool? get notificationAccepted;
  bool? get notificationCreated;
  String? get notificationTaskId;
  String get outcome;
  String? get previousReactionType;
  FeedsReactionResponse get reaction;
  ActivityResponse? get referenceActivity;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AddCommentReactionResponse &&
            (identical(other.comment, comment) || other.comment == comment) &&
            (identical(other.counterDelta, counterDelta) || other.counterDelta == counterDelta) &&
            (identical(other.duration, duration) || other.duration == duration) &&
            (identical(other.notificationAccepted, notificationAccepted) ||
                other.notificationAccepted == notificationAccepted) &&
            (identical(other.notificationCreated, notificationCreated) ||
                other.notificationCreated == notificationCreated) &&
            (identical(other.notificationTaskId, notificationTaskId) ||
                other.notificationTaskId == notificationTaskId) &&
            (identical(other.outcome, outcome) || other.outcome == outcome) &&
            (identical(other.previousReactionType, previousReactionType) ||
                other.previousReactionType == previousReactionType) &&
            (identical(other.reaction, reaction) || other.reaction == reaction) &&
            (identical(other.referenceActivity, referenceActivity) || other.referenceActivity == referenceActivity));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    comment,
    counterDelta,
    duration,
    notificationAccepted,
    notificationCreated,
    notificationTaskId,
    outcome,
    previousReactionType,
    reaction,
    referenceActivity,
  );

  @override
  String toString() {
    return 'AddCommentReactionResponse(comment: $comment, counterDelta: $counterDelta, duration: $duration, notificationAccepted: $notificationAccepted, notificationCreated: $notificationCreated, notificationTaskId: $notificationTaskId, outcome: $outcome, previousReactionType: $previousReactionType, reaction: $reaction, referenceActivity: $referenceActivity)';
  }
}
