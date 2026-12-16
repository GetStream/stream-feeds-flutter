// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'activity_add_comment_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ActivityAddCommentRequest {
  String get activityId;
  String get activityType;
  List<Attachment>? get attachments;
  List<StreamAttachment>? get attachmentUploads;
  String get comment;
  bool? get createNotificationActivity;
  String? get id;
  List<String>? get mentionedUserIds;
  String? get parentId;
  Map<String, Object?>? get custom;
  bool? get skipEnrichUrl;
  bool? get skipPush;

  /// Create a copy of ActivityAddCommentRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ActivityAddCommentRequestCopyWith<ActivityAddCommentRequest> get copyWith =>
      _$ActivityAddCommentRequestCopyWithImpl<ActivityAddCommentRequest>(
        this as ActivityAddCommentRequest,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ActivityAddCommentRequest &&
            (identical(other.activityId, activityId) || other.activityId == activityId) &&
            (identical(other.activityType, activityType) || other.activityType == activityType) &&
            const DeepCollectionEquality().equals(
              other.attachments,
              attachments,
            ) &&
            const DeepCollectionEquality().equals(
              other.attachmentUploads,
              attachmentUploads,
            ) &&
            (identical(other.comment, comment) || other.comment == comment) &&
            (identical(
                  other.createNotificationActivity,
                  createNotificationActivity,
                ) ||
                other.createNotificationActivity == createNotificationActivity) &&
            (identical(other.id, id) || other.id == id) &&
            const DeepCollectionEquality().equals(
              other.mentionedUserIds,
              mentionedUserIds,
            ) &&
            (identical(other.parentId, parentId) || other.parentId == parentId) &&
            const DeepCollectionEquality().equals(other.custom, custom) &&
            (identical(other.skipEnrichUrl, skipEnrichUrl) || other.skipEnrichUrl == skipEnrichUrl) &&
            (identical(other.skipPush, skipPush) || other.skipPush == skipPush));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    activityId,
    activityType,
    const DeepCollectionEquality().hash(attachments),
    const DeepCollectionEquality().hash(attachmentUploads),
    comment,
    createNotificationActivity,
    id,
    const DeepCollectionEquality().hash(mentionedUserIds),
    parentId,
    const DeepCollectionEquality().hash(custom),
    skipEnrichUrl,
    skipPush,
  );

  @override
  String toString() {
    return 'ActivityAddCommentRequest(activityId: $activityId, activityType: $activityType, attachments: $attachments, attachmentUploads: $attachmentUploads, comment: $comment, createNotificationActivity: $createNotificationActivity, id: $id, mentionedUserIds: $mentionedUserIds, parentId: $parentId, custom: $custom, skipEnrichUrl: $skipEnrichUrl, skipPush: $skipPush)';
  }
}

/// @nodoc
abstract mixin class $ActivityAddCommentRequestCopyWith<$Res> {
  factory $ActivityAddCommentRequestCopyWith(
    ActivityAddCommentRequest value,
    $Res Function(ActivityAddCommentRequest) _then,
  ) = _$ActivityAddCommentRequestCopyWithImpl;
  @useResult
  $Res call({
    String activityId,
    String comment,
    String activityType,
    List<Attachment>? attachments,
    List<StreamAttachment>? attachmentUploads,
    bool? createNotificationActivity,
    String? id,
    List<String>? mentionedUserIds,
    String? parentId,
    Map<String, Object?>? custom,
    bool? skipEnrichUrl,
    bool? skipPush,
  });
}

/// @nodoc
class _$ActivityAddCommentRequestCopyWithImpl<$Res> implements $ActivityAddCommentRequestCopyWith<$Res> {
  _$ActivityAddCommentRequestCopyWithImpl(this._self, this._then);

  final ActivityAddCommentRequest _self;
  final $Res Function(ActivityAddCommentRequest) _then;

  /// Create a copy of ActivityAddCommentRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? activityId = null,
    Object? comment = null,
    Object? activityType = null,
    Object? attachments = freezed,
    Object? attachmentUploads = freezed,
    Object? createNotificationActivity = freezed,
    Object? id = freezed,
    Object? mentionedUserIds = freezed,
    Object? parentId = freezed,
    Object? custom = freezed,
    Object? skipEnrichUrl = freezed,
    Object? skipPush = freezed,
  }) {
    return _then(
      ActivityAddCommentRequest(
        activityId: null == activityId
            ? _self.activityId
            : activityId // ignore: cast_nullable_to_non_nullable
                  as String,
        comment: null == comment
            ? _self.comment
            : comment // ignore: cast_nullable_to_non_nullable
                  as String,
        activityType: null == activityType
            ? _self.activityType
            : activityType // ignore: cast_nullable_to_non_nullable
                  as String,
        attachments: freezed == attachments
            ? _self.attachments
            : attachments // ignore: cast_nullable_to_non_nullable
                  as List<Attachment>?,
        attachmentUploads: freezed == attachmentUploads
            ? _self.attachmentUploads
            : attachmentUploads // ignore: cast_nullable_to_non_nullable
                  as List<StreamAttachment>?,
        createNotificationActivity: freezed == createNotificationActivity
            ? _self.createNotificationActivity
            : createNotificationActivity // ignore: cast_nullable_to_non_nullable
                  as bool?,
        id: freezed == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String?,
        mentionedUserIds: freezed == mentionedUserIds
            ? _self.mentionedUserIds
            : mentionedUserIds // ignore: cast_nullable_to_non_nullable
                  as List<String>?,
        parentId: freezed == parentId
            ? _self.parentId
            : parentId // ignore: cast_nullable_to_non_nullable
                  as String?,
        custom: freezed == custom
            ? _self.custom
            : custom // ignore: cast_nullable_to_non_nullable
                  as Map<String, Object?>?,
        skipEnrichUrl: freezed == skipEnrichUrl
            ? _self.skipEnrichUrl
            : skipEnrichUrl // ignore: cast_nullable_to_non_nullable
                  as bool?,
        skipPush: freezed == skipPush
            ? _self.skipPush
            : skipPush // ignore: cast_nullable_to_non_nullable
                  as bool?,
      ),
    );
  }
}
