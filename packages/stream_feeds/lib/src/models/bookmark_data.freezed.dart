// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'bookmark_data.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BookmarkData {
  ActivityData get activity;
  CommentData? get comment;
  DateTime get createdAt;
  BookmarkFolderData? get folder;
  DateTime get updatedAt;
  UserData get user;
  Map<String, Object?>? get custom;
  String get objectId;
  String get objectType;

  /// Create a copy of BookmarkData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $BookmarkDataCopyWith<BookmarkData> get copyWith => _$BookmarkDataCopyWithImpl<BookmarkData>(
    this as BookmarkData,
    _$identity,
  );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is BookmarkData &&
            (identical(other.activity, activity) || other.activity == activity) &&
            (identical(other.comment, comment) || other.comment == comment) &&
            (identical(other.createdAt, createdAt) || other.createdAt == createdAt) &&
            (identical(other.folder, folder) || other.folder == folder) &&
            (identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt) &&
            (identical(other.user, user) || other.user == user) &&
            const DeepCollectionEquality().equals(other.custom, custom) &&
            (identical(other.objectId, objectId) || other.objectId == objectId) &&
            (identical(other.objectType, objectType) || other.objectType == objectType));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    activity,
    comment,
    createdAt,
    folder,
    updatedAt,
    user,
    const DeepCollectionEquality().hash(custom),
    objectId,
    objectType,
  );

  @override
  String toString() {
    return 'BookmarkData(activity: $activity, comment: $comment, createdAt: $createdAt, folder: $folder, updatedAt: $updatedAt, user: $user, custom: $custom, objectId: $objectId, objectType: $objectType)';
  }
}

/// @nodoc
abstract mixin class $BookmarkDataCopyWith<$Res> {
  factory $BookmarkDataCopyWith(
    BookmarkData value,
    $Res Function(BookmarkData) _then,
  ) = _$BookmarkDataCopyWithImpl;
  @useResult
  $Res call({
    ActivityData activity,
    CommentData? comment,
    DateTime createdAt,
    String objectId,
    String objectType,
    BookmarkFolderData? folder,
    DateTime updatedAt,
    UserData user,
    Map<String, Object?>? custom,
  });
}

/// @nodoc
class _$BookmarkDataCopyWithImpl<$Res> implements $BookmarkDataCopyWith<$Res> {
  _$BookmarkDataCopyWithImpl(this._self, this._then);

  final BookmarkData _self;
  final $Res Function(BookmarkData) _then;

  /// Create a copy of BookmarkData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? activity = null,
    Object? comment = freezed,
    Object? createdAt = null,
    Object? objectId = null,
    Object? objectType = null,
    Object? folder = freezed,
    Object? updatedAt = null,
    Object? user = null,
    Object? custom = freezed,
  }) {
    return _then(
      BookmarkData(
        activity: null == activity
            ? _self.activity
            : activity // ignore: cast_nullable_to_non_nullable
                  as ActivityData,
        comment: freezed == comment
            ? _self.comment
            : comment // ignore: cast_nullable_to_non_nullable
                  as CommentData?,
        createdAt: null == createdAt
            ? _self.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        objectId: null == objectId
            ? _self.objectId
            : objectId // ignore: cast_nullable_to_non_nullable
                  as String,
        objectType: null == objectType
            ? _self.objectType
            : objectType // ignore: cast_nullable_to_non_nullable
                  as String,
        folder: freezed == folder
            ? _self.folder
            : folder // ignore: cast_nullable_to_non_nullable
                  as BookmarkFolderData?,
        updatedAt: null == updatedAt
            ? _self.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        user: null == user
            ? _self.user
            : user // ignore: cast_nullable_to_non_nullable
                  as UserData,
        custom: freezed == custom
            ? _self.custom
            : custom // ignore: cast_nullable_to_non_nullable
                  as Map<String, Object?>?,
      ),
    );
  }
}
