// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'feed_suggestion_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FeedSuggestionResponse {
  int get activityCount;
  Map<String, double>? get algorithmScores;
  DateTime get createdAt;
  UserResponse get createdBy;
  Map<String, Object?>? get custom;
  DateTime? get deletedAt;
  String get description;
  String get feed;
  List<String>? get filterTags;
  int get followerCount;
  int get followingCount;
  String get groupId;
  String get id;
  Location? get location;
  int get memberCount;
  String get name;
  List<FeedOwnCapability>? get ownCapabilities;
  List<FollowResponse>? get ownFollowings;
  List<FollowResponse>? get ownFollows;
  FeedMemberResponse? get ownMembership;
  int get pinCount;
  String? get reason;
  double? get recommendationScore;
  DateTime get updatedAt;
  FeedSuggestionResponseVisibility? get visibility;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is FeedSuggestionResponse &&
            (identical(other.activityCount, activityCount) || other.activityCount == activityCount) &&
            const DeepCollectionEquality().equals(
              other.algorithmScores,
              algorithmScores,
            ) &&
            (identical(other.createdAt, createdAt) || other.createdAt == createdAt) &&
            (identical(other.createdBy, createdBy) || other.createdBy == createdBy) &&
            const DeepCollectionEquality().equals(other.custom, custom) &&
            (identical(other.deletedAt, deletedAt) || other.deletedAt == deletedAt) &&
            (identical(other.description, description) || other.description == description) &&
            (identical(other.feed, feed) || other.feed == feed) &&
            const DeepCollectionEquality().equals(
              other.filterTags,
              filterTags,
            ) &&
            (identical(other.followerCount, followerCount) || other.followerCount == followerCount) &&
            (identical(other.followingCount, followingCount) || other.followingCount == followingCount) &&
            (identical(other.groupId, groupId) || other.groupId == groupId) &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.location, location) || other.location == location) &&
            (identical(other.memberCount, memberCount) || other.memberCount == memberCount) &&
            (identical(other.name, name) || other.name == name) &&
            const DeepCollectionEquality().equals(
              other.ownCapabilities,
              ownCapabilities,
            ) &&
            const DeepCollectionEquality().equals(
              other.ownFollowings,
              ownFollowings,
            ) &&
            const DeepCollectionEquality().equals(
              other.ownFollows,
              ownFollows,
            ) &&
            (identical(other.ownMembership, ownMembership) || other.ownMembership == ownMembership) &&
            (identical(other.pinCount, pinCount) || other.pinCount == pinCount) &&
            (identical(other.reason, reason) || other.reason == reason) &&
            (identical(other.recommendationScore, recommendationScore) ||
                other.recommendationScore == recommendationScore) &&
            (identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt) &&
            (identical(other.visibility, visibility) || other.visibility == visibility));
  }

  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    activityCount,
    const DeepCollectionEquality().hash(algorithmScores),
    createdAt,
    createdBy,
    const DeepCollectionEquality().hash(custom),
    deletedAt,
    description,
    feed,
    const DeepCollectionEquality().hash(filterTags),
    followerCount,
    followingCount,
    groupId,
    id,
    location,
    memberCount,
    name,
    const DeepCollectionEquality().hash(ownCapabilities),
    const DeepCollectionEquality().hash(ownFollowings),
    const DeepCollectionEquality().hash(ownFollows),
    ownMembership,
    pinCount,
    reason,
    recommendationScore,
    updatedAt,
    visibility,
  ]);

  @override
  String toString() {
    return 'FeedSuggestionResponse(activityCount: $activityCount, algorithmScores: $algorithmScores, createdAt: $createdAt, createdBy: $createdBy, custom: $custom, deletedAt: $deletedAt, description: $description, feed: $feed, filterTags: $filterTags, followerCount: $followerCount, followingCount: $followingCount, groupId: $groupId, id: $id, location: $location, memberCount: $memberCount, name: $name, ownCapabilities: $ownCapabilities, ownFollowings: $ownFollowings, ownFollows: $ownFollows, ownMembership: $ownMembership, pinCount: $pinCount, reason: $reason, recommendationScore: $recommendationScore, updatedAt: $updatedAt, visibility: $visibility)';
  }
}
