// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'bookmark_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BookmarkResponse {
  ActivityResponse get activity;
  String? get activityId;
  CommentResponse? get comment;
  DateTime get createdAt;
  Map<String, Object?>? get custom;
  BookmarkFolderResponse? get folder;
  String get objectId;
  String get objectType;
  DateTime get updatedAt;
  UserResponse get user;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is BookmarkResponse &&
            (identical(other.activity, activity) || other.activity == activity) &&
            (identical(other.activityId, activityId) || other.activityId == activityId) &&
            (identical(other.comment, comment) || other.comment == comment) &&
            (identical(other.createdAt, createdAt) || other.createdAt == createdAt) &&
            const DeepCollectionEquality().equals(other.custom, custom) &&
            (identical(other.folder, folder) || other.folder == folder) &&
            (identical(other.objectId, objectId) || other.objectId == objectId) &&
            (identical(other.objectType, objectType) || other.objectType == objectType) &&
            (identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt) &&
            (identical(other.user, user) || other.user == user));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    activity,
    activityId,
    comment,
    createdAt,
    const DeepCollectionEquality().hash(custom),
    folder,
    objectId,
    objectType,
    updatedAt,
    user,
  );

  @override
  String toString() {
    return 'BookmarkResponse(activity: $activity, activityId: $activityId, comment: $comment, createdAt: $createdAt, custom: $custom, folder: $folder, objectId: $objectId, objectType: $objectType, updatedAt: $updatedAt, user: $user)';
  }
}
