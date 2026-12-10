// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'update_comment_partial_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UpdateCommentPartialRequest {
  bool? get copyCustomToNotification;
  bool? get handleMentionNotifications;
  Map<String, Object?>? get set;
  bool? get skipEnrichUrl;
  bool? get skipPush;
  List<String>? get unset;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UpdateCommentPartialRequest &&
            (identical(
                  other.copyCustomToNotification,
                  copyCustomToNotification,
                ) ||
                other.copyCustomToNotification == copyCustomToNotification) &&
            (identical(
                  other.handleMentionNotifications,
                  handleMentionNotifications,
                ) ||
                other.handleMentionNotifications == handleMentionNotifications) &&
            const DeepCollectionEquality().equals(other.set, set) &&
            (identical(other.skipEnrichUrl, skipEnrichUrl) || other.skipEnrichUrl == skipEnrichUrl) &&
            (identical(other.skipPush, skipPush) || other.skipPush == skipPush) &&
            const DeepCollectionEquality().equals(other.unset, unset));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    copyCustomToNotification,
    handleMentionNotifications,
    const DeepCollectionEquality().hash(set),
    skipEnrichUrl,
    skipPush,
    const DeepCollectionEquality().hash(unset),
  );

  @override
  String toString() {
    return 'UpdateCommentPartialRequest(copyCustomToNotification: $copyCustomToNotification, handleMentionNotifications: $handleMentionNotifications, set: $set, skipEnrichUrl: $skipEnrichUrl, skipPush: $skipPush, unset: $unset)';
  }
}
