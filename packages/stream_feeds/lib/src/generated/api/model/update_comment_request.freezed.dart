// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'update_comment_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UpdateCommentRequest {
  List<Attachment>? get attachments;
  String? get comment;
  bool? get copyCustomToNotification;
  Map<String, Object?>? get custom;
  bool? get handleMentionNotifications;
  List<String>? get mentionedUserIds;
  bool? get skipEnrichUrl;
  bool? get skipPush;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UpdateCommentRequest &&
            const DeepCollectionEquality().equals(
              other.attachments,
              attachments,
            ) &&
            (identical(other.comment, comment) || other.comment == comment) &&
            (identical(
                  other.copyCustomToNotification,
                  copyCustomToNotification,
                ) ||
                other.copyCustomToNotification == copyCustomToNotification) &&
            const DeepCollectionEquality().equals(other.custom, custom) &&
            (identical(
                  other.handleMentionNotifications,
                  handleMentionNotifications,
                ) ||
                other.handleMentionNotifications == handleMentionNotifications) &&
            const DeepCollectionEquality().equals(
              other.mentionedUserIds,
              mentionedUserIds,
            ) &&
            (identical(other.skipEnrichUrl, skipEnrichUrl) || other.skipEnrichUrl == skipEnrichUrl) &&
            (identical(other.skipPush, skipPush) || other.skipPush == skipPush));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(attachments),
    comment,
    copyCustomToNotification,
    const DeepCollectionEquality().hash(custom),
    handleMentionNotifications,
    const DeepCollectionEquality().hash(mentionedUserIds),
    skipEnrichUrl,
    skipPush,
  );

  @override
  String toString() {
    return 'UpdateCommentRequest(attachments: $attachments, comment: $comment, copyCustomToNotification: $copyCustomToNotification, custom: $custom, handleMentionNotifications: $handleMentionNotifications, mentionedUserIds: $mentionedUserIds, skipEnrichUrl: $skipEnrichUrl, skipPush: $skipPush)';
  }
}
