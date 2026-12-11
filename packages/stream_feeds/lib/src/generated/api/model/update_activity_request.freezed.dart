// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'update_activity_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UpdateActivityRequest {
  List<Attachment>? get attachments;
  List<String>? get collectionRefs;
  bool? get copyCustomToNotification;
  Map<String, Object?>? get custom;
  bool? get enrichOwnFields;
  DateTime? get expiresAt;
  List<String>? get feeds;
  List<String>? get filterTags;
  bool? get handleMentionNotifications;
  List<String>? get interestTags;
  Location? get location;
  List<String>? get mentionedUserIds;
  String? get pollId;
  UpdateActivityRequestRestrictReplies? get restrictReplies;
  bool? get runActivityProcessors;
  Map<String, Object?>? get searchData;
  bool? get skipEnrichUrl;
  String? get text;
  UpdateActivityRequestVisibility? get visibility;
  String? get visibilityTag;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UpdateActivityRequest &&
            const DeepCollectionEquality().equals(
              other.attachments,
              attachments,
            ) &&
            const DeepCollectionEquality().equals(
              other.collectionRefs,
              collectionRefs,
            ) &&
            (identical(
                  other.copyCustomToNotification,
                  copyCustomToNotification,
                ) ||
                other.copyCustomToNotification == copyCustomToNotification) &&
            const DeepCollectionEquality().equals(other.custom, custom) &&
            (identical(other.enrichOwnFields, enrichOwnFields) || other.enrichOwnFields == enrichOwnFields) &&
            (identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt) &&
            const DeepCollectionEquality().equals(other.feeds, feeds) &&
            const DeepCollectionEquality().equals(
              other.filterTags,
              filterTags,
            ) &&
            (identical(
                  other.handleMentionNotifications,
                  handleMentionNotifications,
                ) ||
                other.handleMentionNotifications == handleMentionNotifications) &&
            const DeepCollectionEquality().equals(
              other.interestTags,
              interestTags,
            ) &&
            (identical(other.location, location) || other.location == location) &&
            const DeepCollectionEquality().equals(
              other.mentionedUserIds,
              mentionedUserIds,
            ) &&
            (identical(other.pollId, pollId) || other.pollId == pollId) &&
            (identical(other.restrictReplies, restrictReplies) || other.restrictReplies == restrictReplies) &&
            (identical(other.runActivityProcessors, runActivityProcessors) ||
                other.runActivityProcessors == runActivityProcessors) &&
            const DeepCollectionEquality().equals(
              other.searchData,
              searchData,
            ) &&
            (identical(other.skipEnrichUrl, skipEnrichUrl) || other.skipEnrichUrl == skipEnrichUrl) &&
            (identical(other.text, text) || other.text == text) &&
            (identical(other.visibility, visibility) || other.visibility == visibility) &&
            (identical(other.visibilityTag, visibilityTag) || other.visibilityTag == visibilityTag));
  }

  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    const DeepCollectionEquality().hash(attachments),
    const DeepCollectionEquality().hash(collectionRefs),
    copyCustomToNotification,
    const DeepCollectionEquality().hash(custom),
    enrichOwnFields,
    expiresAt,
    const DeepCollectionEquality().hash(feeds),
    const DeepCollectionEquality().hash(filterTags),
    handleMentionNotifications,
    const DeepCollectionEquality().hash(interestTags),
    location,
    const DeepCollectionEquality().hash(mentionedUserIds),
    pollId,
    restrictReplies,
    runActivityProcessors,
    const DeepCollectionEquality().hash(searchData),
    skipEnrichUrl,
    text,
    visibility,
    visibilityTag,
  ]);

  @override
  String toString() {
    return 'UpdateActivityRequest(attachments: $attachments, collectionRefs: $collectionRefs, copyCustomToNotification: $copyCustomToNotification, custom: $custom, enrichOwnFields: $enrichOwnFields, expiresAt: $expiresAt, feeds: $feeds, filterTags: $filterTags, handleMentionNotifications: $handleMentionNotifications, interestTags: $interestTags, location: $location, mentionedUserIds: $mentionedUserIds, pollId: $pollId, restrictReplies: $restrictReplies, runActivityProcessors: $runActivityProcessors, searchData: $searchData, skipEnrichUrl: $skipEnrichUrl, text: $text, visibility: $visibility, visibilityTag: $visibilityTag)';
  }
}
