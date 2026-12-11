// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'update_feed_members_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UpdateFeedMembersRequest {
  int? get limit;
  List<FeedMemberRequest>? get members;
  String? get next;
  UpdateFeedMembersRequestOperation get operation;
  String? get prev;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UpdateFeedMembersRequest &&
            (identical(other.limit, limit) || other.limit == limit) &&
            const DeepCollectionEquality().equals(other.members, members) &&
            (identical(other.next, next) || other.next == next) &&
            (identical(other.operation, operation) || other.operation == operation) &&
            (identical(other.prev, prev) || other.prev == prev));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    limit,
    const DeepCollectionEquality().hash(members),
    next,
    operation,
    prev,
  );

  @override
  String toString() {
    return 'UpdateFeedMembersRequest(limit: $limit, members: $members, next: $next, operation: $operation, prev: $prev)';
  }
}
