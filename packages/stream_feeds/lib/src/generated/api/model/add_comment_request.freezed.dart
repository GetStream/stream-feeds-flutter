// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'add_comment_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AddCommentRequest {
  List<Attachment>? get attachments;
  String? get comment;
  bool? get copyCustomToNotification;
  bool? get createNotificationActivity;
  Map<String, Object?>? get custom;
  String? get id;
  List<String>? get mentionedUserIds;
  String? get objectId;
  String? get objectType;
  String? get parentId;
  bool? get skipEnrichUrl;
  bool? get skipPush;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AddCommentRequest &&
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
            (identical(
                  other.createNotificationActivity,
                  createNotificationActivity,
                ) ||
                other.createNotificationActivity == createNotificationActivity) &&
            const DeepCollectionEquality().equals(other.custom, custom) &&
            (identical(other.id, id) || other.id == id) &&
            const DeepCollectionEquality().equals(
              other.mentionedUserIds,
              mentionedUserIds,
            ) &&
            (identical(other.objectId, objectId) || other.objectId == objectId) &&
            (identical(other.objectType, objectType) || other.objectType == objectType) &&
            (identical(other.parentId, parentId) || other.parentId == parentId) &&
            (identical(other.skipEnrichUrl, skipEnrichUrl) || other.skipEnrichUrl == skipEnrichUrl) &&
            (identical(other.skipPush, skipPush) || other.skipPush == skipPush));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(attachments),
    comment,
    copyCustomToNotification,
    createNotificationActivity,
    const DeepCollectionEquality().hash(custom),
    id,
    const DeepCollectionEquality().hash(mentionedUserIds),
    objectId,
    objectType,
    parentId,
    skipEnrichUrl,
    skipPush,
  );

  @override
  String toString() {
    return 'AddCommentRequest(attachments: $attachments, comment: $comment, copyCustomToNotification: $copyCustomToNotification, createNotificationActivity: $createNotificationActivity, custom: $custom, id: $id, mentionedUserIds: $mentionedUserIds, objectId: $objectId, objectType: $objectType, parentId: $parentId, skipEnrichUrl: $skipEnrichUrl, skipPush: $skipPush)';
  }
}
