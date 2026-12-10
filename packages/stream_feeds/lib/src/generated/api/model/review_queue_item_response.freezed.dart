// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'review_queue_item_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ReviewQueueItemResponse {
  List<ActionLogResponse> get actions;
  EnrichedActivity? get activity;
  String get aiTextSeverity;
  AppealItemResponse? get appeal;
  UserResponse? get assignedTo;
  List<BanInfoResponse> get bans;
  ModerationCallResponse? get call;
  DateTime? get completedAt;
  double? get confidenceScore;
  String? get configKey;
  DateTime get createdAt;
  EntityCreatorResponse? get entityCreator;
  String? get entityCreatorId;
  String get entityId;
  String get entityType;
  bool get escalated;
  DateTime? get escalatedAt;
  String? get escalatedBy;
  EscalationMetadata? get escalationMetadata;
  EnrichedActivity? get feedsV2Activity;
  Reaction? get feedsV2Reaction;
  FeedsV3ActivityResponse? get feedsV3Activity;
  FeedsV3CommentResponse? get feedsV3Comment;
  List<ModerationFlagResponse> get flags;
  int get flagsCount;
  String get id;
  List<String> get languages;
  String get latestModeratorAction;
  ChatMessageResponse? get message;
  ModerationPayloadResponse? get moderationPayload;
  Reaction? get reaction;
  String get recommendedAction;
  DateTime? get reviewedAt;
  String get reviewedBy;
  int get severity;
  String get status;
  List<String>? get teams;
  DateTime get updatedAt;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ReviewQueueItemResponse &&
            const DeepCollectionEquality().equals(other.actions, actions) &&
            (identical(other.activity, activity) || other.activity == activity) &&
            (identical(other.aiTextSeverity, aiTextSeverity) || other.aiTextSeverity == aiTextSeverity) &&
            (identical(other.appeal, appeal) || other.appeal == appeal) &&
            (identical(other.assignedTo, assignedTo) || other.assignedTo == assignedTo) &&
            const DeepCollectionEquality().equals(other.bans, bans) &&
            (identical(other.call, call) || other.call == call) &&
            (identical(other.completedAt, completedAt) || other.completedAt == completedAt) &&
            (identical(other.confidenceScore, confidenceScore) || other.confidenceScore == confidenceScore) &&
            (identical(other.configKey, configKey) || other.configKey == configKey) &&
            (identical(other.createdAt, createdAt) || other.createdAt == createdAt) &&
            (identical(other.entityCreator, entityCreator) || other.entityCreator == entityCreator) &&
            (identical(other.entityCreatorId, entityCreatorId) || other.entityCreatorId == entityCreatorId) &&
            (identical(other.entityId, entityId) || other.entityId == entityId) &&
            (identical(other.entityType, entityType) || other.entityType == entityType) &&
            (identical(other.escalated, escalated) || other.escalated == escalated) &&
            (identical(other.escalatedAt, escalatedAt) || other.escalatedAt == escalatedAt) &&
            (identical(other.escalatedBy, escalatedBy) || other.escalatedBy == escalatedBy) &&
            (identical(other.escalationMetadata, escalationMetadata) ||
                other.escalationMetadata == escalationMetadata) &&
            (identical(other.feedsV2Activity, feedsV2Activity) || other.feedsV2Activity == feedsV2Activity) &&
            (identical(other.feedsV2Reaction, feedsV2Reaction) || other.feedsV2Reaction == feedsV2Reaction) &&
            (identical(other.feedsV3Activity, feedsV3Activity) || other.feedsV3Activity == feedsV3Activity) &&
            (identical(other.feedsV3Comment, feedsV3Comment) || other.feedsV3Comment == feedsV3Comment) &&
            const DeepCollectionEquality().equals(other.flags, flags) &&
            (identical(other.flagsCount, flagsCount) || other.flagsCount == flagsCount) &&
            (identical(other.id, id) || other.id == id) &&
            const DeepCollectionEquality().equals(other.languages, languages) &&
            (identical(other.latestModeratorAction, latestModeratorAction) ||
                other.latestModeratorAction == latestModeratorAction) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.moderationPayload, moderationPayload) || other.moderationPayload == moderationPayload) &&
            (identical(other.reaction, reaction) || other.reaction == reaction) &&
            (identical(other.recommendedAction, recommendedAction) || other.recommendedAction == recommendedAction) &&
            (identical(other.reviewedAt, reviewedAt) || other.reviewedAt == reviewedAt) &&
            (identical(other.reviewedBy, reviewedBy) || other.reviewedBy == reviewedBy) &&
            (identical(other.severity, severity) || other.severity == severity) &&
            (identical(other.status, status) || other.status == status) &&
            const DeepCollectionEquality().equals(other.teams, teams) &&
            (identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
  }

  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    const DeepCollectionEquality().hash(actions),
    activity,
    aiTextSeverity,
    appeal,
    assignedTo,
    const DeepCollectionEquality().hash(bans),
    call,
    completedAt,
    confidenceScore,
    configKey,
    createdAt,
    entityCreator,
    entityCreatorId,
    entityId,
    entityType,
    escalated,
    escalatedAt,
    escalatedBy,
    escalationMetadata,
    feedsV2Activity,
    feedsV2Reaction,
    feedsV3Activity,
    feedsV3Comment,
    const DeepCollectionEquality().hash(flags),
    flagsCount,
    id,
    const DeepCollectionEquality().hash(languages),
    latestModeratorAction,
    message,
    moderationPayload,
    reaction,
    recommendedAction,
    reviewedAt,
    reviewedBy,
    severity,
    status,
    const DeepCollectionEquality().hash(teams),
    updatedAt,
  ]);

  @override
  String toString() {
    return 'ReviewQueueItemResponse(actions: $actions, activity: $activity, aiTextSeverity: $aiTextSeverity, appeal: $appeal, assignedTo: $assignedTo, bans: $bans, call: $call, completedAt: $completedAt, confidenceScore: $confidenceScore, configKey: $configKey, createdAt: $createdAt, entityCreator: $entityCreator, entityCreatorId: $entityCreatorId, entityId: $entityId, entityType: $entityType, escalated: $escalated, escalatedAt: $escalatedAt, escalatedBy: $escalatedBy, escalationMetadata: $escalationMetadata, feedsV2Activity: $feedsV2Activity, feedsV2Reaction: $feedsV2Reaction, feedsV3Activity: $feedsV3Activity, feedsV3Comment: $feedsV3Comment, flags: $flags, flagsCount: $flagsCount, id: $id, languages: $languages, latestModeratorAction: $latestModeratorAction, message: $message, moderationPayload: $moderationPayload, reaction: $reaction, recommendedAction: $recommendedAction, reviewedAt: $reviewedAt, reviewedBy: $reviewedBy, severity: $severity, status: $status, teams: $teams, updatedAt: $updatedAt)';
  }
}
