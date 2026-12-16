// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'moderation_review_context_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ModerationReviewContextResponse {
  bool get available;
  List<ModerationContextCaptionResponse> get captions;
  DateTime get capturedAt;
  DateTime get cutoffAt;
  String get kind;
  String? get reason;
  bool? get truncated;
  int get version;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ModerationReviewContextResponse &&
            (identical(other.available, available) || other.available == available) &&
            const DeepCollectionEquality().equals(other.captions, captions) &&
            (identical(other.capturedAt, capturedAt) || other.capturedAt == capturedAt) &&
            (identical(other.cutoffAt, cutoffAt) || other.cutoffAt == cutoffAt) &&
            (identical(other.kind, kind) || other.kind == kind) &&
            (identical(other.reason, reason) || other.reason == reason) &&
            (identical(other.truncated, truncated) || other.truncated == truncated) &&
            (identical(other.version, version) || other.version == version));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    available,
    const DeepCollectionEquality().hash(captions),
    capturedAt,
    cutoffAt,
    kind,
    reason,
    truncated,
    version,
  );

  @override
  String toString() {
    return 'ModerationReviewContextResponse(available: $available, captions: $captions, capturedAt: $capturedAt, cutoffAt: $cutoffAt, kind: $kind, reason: $reason, truncated: $truncated, version: $version)';
  }
}
