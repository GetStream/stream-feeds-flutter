// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'moderation_context_caption_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ModerationContextCaptionResponse {
  String get contentId;
  String get entityCreatorId;
  DateTime get publishedAt;
  DateTime get receivedAt;
  String get text;
  String get timestampSource;
  bool? get truncated;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ModerationContextCaptionResponse &&
            (identical(other.contentId, contentId) || other.contentId == contentId) &&
            (identical(other.entityCreatorId, entityCreatorId) || other.entityCreatorId == entityCreatorId) &&
            (identical(other.publishedAt, publishedAt) || other.publishedAt == publishedAt) &&
            (identical(other.receivedAt, receivedAt) || other.receivedAt == receivedAt) &&
            (identical(other.text, text) || other.text == text) &&
            (identical(other.timestampSource, timestampSource) || other.timestampSource == timestampSource) &&
            (identical(other.truncated, truncated) || other.truncated == truncated));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    contentId,
    entityCreatorId,
    publishedAt,
    receivedAt,
    text,
    timestampSource,
    truncated,
  );

  @override
  String toString() {
    return 'ModerationContextCaptionResponse(contentId: $contentId, entityCreatorId: $entityCreatorId, publishedAt: $publishedAt, receivedAt: $receivedAt, text: $text, timestampSource: $timestampSource, truncated: $truncated)';
  }
}
