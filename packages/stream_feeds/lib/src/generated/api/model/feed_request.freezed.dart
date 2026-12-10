// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'feed_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FeedRequest {
  String? get createdById;
  Map<String, Object?>? get custom;
  String? get description;
  String get feedGroupId;
  String get feedId;
  List<String>? get filterTags;
  Location? get location;
  List<FeedMemberRequest>? get members;
  String? get name;
  FeedRequestVisibility? get visibility;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is FeedRequest &&
            (identical(other.createdById, createdById) || other.createdById == createdById) &&
            const DeepCollectionEquality().equals(other.custom, custom) &&
            (identical(other.description, description) || other.description == description) &&
            (identical(other.feedGroupId, feedGroupId) || other.feedGroupId == feedGroupId) &&
            (identical(other.feedId, feedId) || other.feedId == feedId) &&
            const DeepCollectionEquality().equals(
              other.filterTags,
              filterTags,
            ) &&
            (identical(other.location, location) || other.location == location) &&
            const DeepCollectionEquality().equals(other.members, members) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.visibility, visibility) || other.visibility == visibility));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    createdById,
    const DeepCollectionEquality().hash(custom),
    description,
    feedGroupId,
    feedId,
    const DeepCollectionEquality().hash(filterTags),
    location,
    const DeepCollectionEquality().hash(members),
    name,
    visibility,
  );

  @override
  String toString() {
    return 'FeedRequest(createdById: $createdById, custom: $custom, description: $description, feedGroupId: $feedGroupId, feedId: $feedId, filterTags: $filterTags, location: $location, members: $members, name: $name, visibility: $visibility)';
  }
}
