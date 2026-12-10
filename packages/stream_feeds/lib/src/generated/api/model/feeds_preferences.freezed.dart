// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'feeds_preferences.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FeedsPreferences {
  FeedsPreferencesComment? get comment;
  FeedsPreferencesCommentMention? get commentMention;
  FeedsPreferencesCommentReaction? get commentReaction;
  FeedsPreferencesCommentReply? get commentReply;
  Map<String, String>? get customActivityTypes;
  FeedsPreferencesFollow? get follow;
  FeedsPreferencesMention? get mention;
  FeedsPreferencesReaction? get reaction;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is FeedsPreferences &&
            (identical(other.comment, comment) || other.comment == comment) &&
            (identical(other.commentMention, commentMention) || other.commentMention == commentMention) &&
            (identical(other.commentReaction, commentReaction) || other.commentReaction == commentReaction) &&
            (identical(other.commentReply, commentReply) || other.commentReply == commentReply) &&
            const DeepCollectionEquality().equals(
              other.customActivityTypes,
              customActivityTypes,
            ) &&
            (identical(other.follow, follow) || other.follow == follow) &&
            (identical(other.mention, mention) || other.mention == mention) &&
            (identical(other.reaction, reaction) || other.reaction == reaction));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    comment,
    commentMention,
    commentReaction,
    commentReply,
    const DeepCollectionEquality().hash(customActivityTypes),
    follow,
    mention,
    reaction,
  );

  @override
  String toString() {
    return 'FeedsPreferences(comment: $comment, commentMention: $commentMention, commentReaction: $commentReaction, commentReply: $commentReply, customActivityTypes: $customActivityTypes, follow: $follow, mention: $mention, reaction: $reaction)';
  }
}
