// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'feed_group.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FeedGroup {
  ActivityFilterConfig? get activityFilter;
  List<ActivityProcessorConfig> get activityProcessors;
  List<ActivitySelectorConfig> get activitySelectors;
  AggregationConfig? get aggregation;
  int get aggregationVersion;
  int get appPk;
  DateTime get createdAt;
  Map<String, Object?> get custom;
  String get defaultFollowerRole;
  FeedVisibility get defaultVisibility;
  DateTime? get deletedAt;
  String get groupId;
  DateTime? get lastFeedGetAt;
  NotificationConfig? get notification;
  PushNotificationConfig? get pushNotification;
  RankingConfig? get ranking;
  StoriesConfig? get stories;
  DateTime get updatedAt;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is FeedGroup &&
            (identical(other.activityFilter, activityFilter) || other.activityFilter == activityFilter) &&
            const DeepCollectionEquality().equals(
              other.activityProcessors,
              activityProcessors,
            ) &&
            const DeepCollectionEquality().equals(
              other.activitySelectors,
              activitySelectors,
            ) &&
            (identical(other.aggregation, aggregation) || other.aggregation == aggregation) &&
            (identical(other.aggregationVersion, aggregationVersion) ||
                other.aggregationVersion == aggregationVersion) &&
            (identical(other.appPk, appPk) || other.appPk == appPk) &&
            (identical(other.createdAt, createdAt) || other.createdAt == createdAt) &&
            const DeepCollectionEquality().equals(other.custom, custom) &&
            (identical(other.defaultFollowerRole, defaultFollowerRole) ||
                other.defaultFollowerRole == defaultFollowerRole) &&
            (identical(other.defaultVisibility, defaultVisibility) || other.defaultVisibility == defaultVisibility) &&
            (identical(other.deletedAt, deletedAt) || other.deletedAt == deletedAt) &&
            (identical(other.groupId, groupId) || other.groupId == groupId) &&
            (identical(other.lastFeedGetAt, lastFeedGetAt) || other.lastFeedGetAt == lastFeedGetAt) &&
            (identical(other.notification, notification) || other.notification == notification) &&
            (identical(other.pushNotification, pushNotification) || other.pushNotification == pushNotification) &&
            (identical(other.ranking, ranking) || other.ranking == ranking) &&
            (identical(other.stories, stories) || other.stories == stories) &&
            (identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    activityFilter,
    const DeepCollectionEquality().hash(activityProcessors),
    const DeepCollectionEquality().hash(activitySelectors),
    aggregation,
    aggregationVersion,
    appPk,
    createdAt,
    const DeepCollectionEquality().hash(custom),
    defaultFollowerRole,
    defaultVisibility,
    deletedAt,
    groupId,
    lastFeedGetAt,
    notification,
    pushNotification,
    ranking,
    stories,
    updatedAt,
  );

  @override
  String toString() {
    return 'FeedGroup(activityFilter: $activityFilter, activityProcessors: $activityProcessors, activitySelectors: $activitySelectors, aggregation: $aggregation, aggregationVersion: $aggregationVersion, appPk: $appPk, createdAt: $createdAt, custom: $custom, defaultFollowerRole: $defaultFollowerRole, defaultVisibility: $defaultVisibility, deletedAt: $deletedAt, groupId: $groupId, lastFeedGetAt: $lastFeedGetAt, notification: $notification, pushNotification: $pushNotification, ranking: $ranking, stories: $stories, updatedAt: $updatedAt)';
  }
}
