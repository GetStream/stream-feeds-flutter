// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'scheduled_activity_preview.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ScheduledActivityPreview {
  List<Attachment>? get attachments;
  List<String>? get collectionRefs;
  Map<String, Object?>? get custom;
  DateTime? get expiresAt;
  List<String> get feeds;
  List<String>? get filterTags;
  String? get id;
  List<String>? get interestTags;
  Location? get location;
  List<String>? get mentionedUserIds;
  String? get parentId;
  String? get pollId;
  RestrictReplies? get restrictReplies;
  Map<String, Object?>? get searchData;
  String? get text;
  String get type;
  ActivityVisibility? get visibility;
  String? get visibilityTag;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ScheduledActivityPreview &&
            const DeepCollectionEquality().equals(
              other.attachments,
              attachments,
            ) &&
            const DeepCollectionEquality().equals(
              other.collectionRefs,
              collectionRefs,
            ) &&
            const DeepCollectionEquality().equals(other.custom, custom) &&
            (identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt) &&
            const DeepCollectionEquality().equals(other.feeds, feeds) &&
            const DeepCollectionEquality().equals(
              other.filterTags,
              filterTags,
            ) &&
            (identical(other.id, id) || other.id == id) &&
            const DeepCollectionEquality().equals(
              other.interestTags,
              interestTags,
            ) &&
            (identical(other.location, location) || other.location == location) &&
            const DeepCollectionEquality().equals(
              other.mentionedUserIds,
              mentionedUserIds,
            ) &&
            (identical(other.parentId, parentId) || other.parentId == parentId) &&
            (identical(other.pollId, pollId) || other.pollId == pollId) &&
            (identical(other.restrictReplies, restrictReplies) || other.restrictReplies == restrictReplies) &&
            const DeepCollectionEquality().equals(
              other.searchData,
              searchData,
            ) &&
            (identical(other.text, text) || other.text == text) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.visibility, visibility) || other.visibility == visibility) &&
            (identical(other.visibilityTag, visibilityTag) || other.visibilityTag == visibilityTag));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(attachments),
    const DeepCollectionEquality().hash(collectionRefs),
    const DeepCollectionEquality().hash(custom),
    expiresAt,
    const DeepCollectionEquality().hash(feeds),
    const DeepCollectionEquality().hash(filterTags),
    id,
    const DeepCollectionEquality().hash(interestTags),
    location,
    const DeepCollectionEquality().hash(mentionedUserIds),
    parentId,
    pollId,
    restrictReplies,
    const DeepCollectionEquality().hash(searchData),
    text,
    type,
    visibility,
    visibilityTag,
  );

  @override
  String toString() {
    return 'ScheduledActivityPreview(attachments: $attachments, collectionRefs: $collectionRefs, custom: $custom, expiresAt: $expiresAt, feeds: $feeds, filterTags: $filterTags, id: $id, interestTags: $interestTags, location: $location, mentionedUserIds: $mentionedUserIds, parentId: $parentId, pollId: $pollId, restrictReplies: $restrictReplies, searchData: $searchData, text: $text, type: $type, visibility: $visibility, visibilityTag: $visibilityTag)';
  }
}
