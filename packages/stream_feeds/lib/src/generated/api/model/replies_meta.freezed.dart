// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'replies_meta.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$RepliesMeta {
  bool get depthTruncated;
  bool get hasMore;
  String? get nextCursor;
  int get remaining;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is RepliesMeta &&
            (identical(other.depthTruncated, depthTruncated) || other.depthTruncated == depthTruncated) &&
            (identical(other.hasMore, hasMore) || other.hasMore == hasMore) &&
            (identical(other.nextCursor, nextCursor) || other.nextCursor == nextCursor) &&
            (identical(other.remaining, remaining) || other.remaining == remaining));
  }

  @override
  int get hashCode => Object.hash(runtimeType, depthTruncated, hasMore, nextCursor, remaining);

  @override
  String toString() {
    return 'RepliesMeta(depthTruncated: $depthTruncated, hasMore: $hasMore, nextCursor: $nextCursor, remaining: $remaining)';
  }
}
