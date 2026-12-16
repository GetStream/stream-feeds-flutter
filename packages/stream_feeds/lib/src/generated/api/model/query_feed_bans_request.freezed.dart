// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'query_feed_bans_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$QueryFeedBansRequest {
  bool? get includeExpired;
  int? get limit;
  String? get next;
  String? get prev;
  String? get targetUserId;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is QueryFeedBansRequest &&
            (identical(other.includeExpired, includeExpired) || other.includeExpired == includeExpired) &&
            (identical(other.limit, limit) || other.limit == limit) &&
            (identical(other.next, next) || other.next == next) &&
            (identical(other.prev, prev) || other.prev == prev) &&
            (identical(other.targetUserId, targetUserId) || other.targetUserId == targetUserId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, includeExpired, limit, next, prev, targetUserId);

  @override
  String toString() {
    return 'QueryFeedBansRequest(includeExpired: $includeExpired, limit: $limit, next: $next, prev: $prev, targetUserId: $targetUserId)';
  }
}
