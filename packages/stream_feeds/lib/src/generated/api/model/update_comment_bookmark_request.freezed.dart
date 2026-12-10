// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'update_comment_bookmark_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UpdateCommentBookmarkRequest {
  Map<String, Object?>? get custom;
  String? get folderId;
  AddFolderRequest? get newFolder;
  String? get newFolderId;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UpdateCommentBookmarkRequest &&
            const DeepCollectionEquality().equals(other.custom, custom) &&
            (identical(other.folderId, folderId) || other.folderId == folderId) &&
            (identical(other.newFolder, newFolder) || other.newFolder == newFolder) &&
            (identical(other.newFolderId, newFolderId) || other.newFolderId == newFolderId));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(custom),
    folderId,
    newFolder,
    newFolderId,
  );

  @override
  String toString() {
    return 'UpdateCommentBookmarkRequest(custom: $custom, folderId: $folderId, newFolder: $newFolder, newFolderId: $newFolderId)';
  }
}
