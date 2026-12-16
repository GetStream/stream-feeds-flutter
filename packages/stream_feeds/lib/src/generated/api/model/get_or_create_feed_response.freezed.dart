// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'get_or_create_feed_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GetOrCreateFeedResponse {
  List<ActivityResponse> get activities;
  List<AggregatedActivityResponse> get aggregatedActivities;
  bool get created;
  List<String>? get degradedSelectors;
  String get duration;
  FeedResponse get feed;
  List<FollowResponse> get followers;
  PagerResponse? get followersPagination;
  List<FollowResponse> get following;
  PagerResponse? get followingPagination;
  PagerResponse? get memberPagination;
  List<FeedMemberResponse> get members;
  String? get next;
  NotificationStatusResponse? get notificationStatus;
  List<ActivityPinResponse> get pinnedActivities;
  String? get prev;
  String? get requestId;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is GetOrCreateFeedResponse &&
            const DeepCollectionEquality().equals(
              other.activities,
              activities,
            ) &&
            const DeepCollectionEquality().equals(
              other.aggregatedActivities,
              aggregatedActivities,
            ) &&
            (identical(other.created, created) || other.created == created) &&
            const DeepCollectionEquality().equals(
              other.degradedSelectors,
              degradedSelectors,
            ) &&
            (identical(other.duration, duration) || other.duration == duration) &&
            (identical(other.feed, feed) || other.feed == feed) &&
            const DeepCollectionEquality().equals(other.followers, followers) &&
            (identical(other.followersPagination, followersPagination) ||
                other.followersPagination == followersPagination) &&
            const DeepCollectionEquality().equals(other.following, following) &&
            (identical(other.followingPagination, followingPagination) ||
                other.followingPagination == followingPagination) &&
            (identical(other.memberPagination, memberPagination) || other.memberPagination == memberPagination) &&
            const DeepCollectionEquality().equals(other.members, members) &&
            (identical(other.next, next) || other.next == next) &&
            (identical(other.notificationStatus, notificationStatus) ||
                other.notificationStatus == notificationStatus) &&
            const DeepCollectionEquality().equals(
              other.pinnedActivities,
              pinnedActivities,
            ) &&
            (identical(other.prev, prev) || other.prev == prev) &&
            (identical(other.requestId, requestId) || other.requestId == requestId));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(activities),
    const DeepCollectionEquality().hash(aggregatedActivities),
    created,
    const DeepCollectionEquality().hash(degradedSelectors),
    duration,
    feed,
    const DeepCollectionEquality().hash(followers),
    followersPagination,
    const DeepCollectionEquality().hash(following),
    followingPagination,
    memberPagination,
    const DeepCollectionEquality().hash(members),
    next,
    notificationStatus,
    const DeepCollectionEquality().hash(pinnedActivities),
    prev,
    requestId,
  );

  @override
  String toString() {
    return 'GetOrCreateFeedResponse(activities: $activities, aggregatedActivities: $aggregatedActivities, created: $created, degradedSelectors: $degradedSelectors, duration: $duration, feed: $feed, followers: $followers, followersPagination: $followersPagination, following: $following, followingPagination: $followingPagination, memberPagination: $memberPagination, members: $members, next: $next, notificationStatus: $notificationStatus, pinnedActivities: $pinnedActivities, prev: $prev, requestId: $requestId)';
  }
}
