// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'activity_update_comment_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ActivityUpdateCommentRequest {
  String? get comment;
  List<Attachment>? get attachments;
  bool? get handleMentionNotifications;
  List<String>? get mentionedUserIds;
  bool? get skipEnrichUrl;
  bool? get skipPush;
  Map<String, Object?>? get custom;

  /// Create a copy of ActivityUpdateCommentRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ActivityUpdateCommentRequestCopyWith<ActivityUpdateCommentRequest> get copyWith =>
      _$ActivityUpdateCommentRequestCopyWithImpl<ActivityUpdateCommentRequest>(
        this as ActivityUpdateCommentRequest,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ActivityUpdateCommentRequest &&
            (identical(other.comment, comment) || other.comment == comment) &&
            const DeepCollectionEquality().equals(
              other.attachments,
              attachments,
            ) &&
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
            (identical(other.skipPush, skipPush) || other.skipPush == skipPush) &&
            const DeepCollectionEquality().equals(other.custom, custom));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    comment,
    const DeepCollectionEquality().hash(attachments),
    handleMentionNotifications,
    const DeepCollectionEquality().hash(mentionedUserIds),
    skipEnrichUrl,
    skipPush,
    const DeepCollectionEquality().hash(custom),
  );

  @override
  String toString() {
    return 'ActivityUpdateCommentRequest(comment: $comment, attachments: $attachments, handleMentionNotifications: $handleMentionNotifications, mentionedUserIds: $mentionedUserIds, skipEnrichUrl: $skipEnrichUrl, skipPush: $skipPush, custom: $custom)';
  }
}

/// @nodoc
abstract mixin class $ActivityUpdateCommentRequestCopyWith<$Res> {
  factory $ActivityUpdateCommentRequestCopyWith(
    ActivityUpdateCommentRequest value,
    $Res Function(ActivityUpdateCommentRequest) _then,
  ) = _$ActivityUpdateCommentRequestCopyWithImpl;
  @useResult
  $Res call({
    String? comment,
    List<Attachment>? attachments,
    bool? handleMentionNotifications,
    List<String>? mentionedUserIds,
    bool? skipEnrichUrl,
    bool? skipPush,
    Map<String, Object?>? custom,
  });
}

/// @nodoc
class _$ActivityUpdateCommentRequestCopyWithImpl<$Res> implements $ActivityUpdateCommentRequestCopyWith<$Res> {
  _$ActivityUpdateCommentRequestCopyWithImpl(this._self, this._then);

  final ActivityUpdateCommentRequest _self;
  final $Res Function(ActivityUpdateCommentRequest) _then;

  /// Create a copy of ActivityUpdateCommentRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? comment = freezed,
    Object? attachments = freezed,
    Object? handleMentionNotifications = freezed,
    Object? mentionedUserIds = freezed,
    Object? skipEnrichUrl = freezed,
    Object? skipPush = freezed,
    Object? custom = freezed,
  }) {
    return _then(
      ActivityUpdateCommentRequest(
        comment: freezed == comment
            ? _self.comment
            : comment // ignore: cast_nullable_to_non_nullable
                  as String?,
        attachments: freezed == attachments
            ? _self.attachments
            : attachments // ignore: cast_nullable_to_non_nullable
                  as List<Attachment>?,
        handleMentionNotifications: freezed == handleMentionNotifications
            ? _self.handleMentionNotifications
            : handleMentionNotifications // ignore: cast_nullable_to_non_nullable
                  as bool?,
        mentionedUserIds: freezed == mentionedUserIds
            ? _self.mentionedUserIds
            : mentionedUserIds // ignore: cast_nullable_to_non_nullable
                  as List<String>?,
        skipEnrichUrl: freezed == skipEnrichUrl
            ? _self.skipEnrichUrl
            : skipEnrichUrl // ignore: cast_nullable_to_non_nullable
                  as bool?,
        skipPush: freezed == skipPush
            ? _self.skipPush
            : skipPush // ignore: cast_nullable_to_non_nullable
                  as bool?,
        custom: freezed == custom
            ? _self.custom
            : custom // ignore: cast_nullable_to_non_nullable
                  as Map<String, Object?>?,
      ),
    );
  }
}
