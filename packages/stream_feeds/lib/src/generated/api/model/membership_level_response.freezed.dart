// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'membership_level_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MembershipLevelResponse {
  DateTime get createdAt;
  Map<String, Object?>? get custom;
  String? get description;
  String get id;
  String get name;
  int get priority;
  List<String> get tags;
  DateTime get updatedAt;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MembershipLevelResponse &&
            (identical(other.createdAt, createdAt) || other.createdAt == createdAt) &&
            const DeepCollectionEquality().equals(other.custom, custom) &&
            (identical(other.description, description) || other.description == description) &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.priority, priority) || other.priority == priority) &&
            const DeepCollectionEquality().equals(other.tags, tags) &&
            (identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    createdAt,
    const DeepCollectionEquality().hash(custom),
    description,
    id,
    name,
    priority,
    const DeepCollectionEquality().hash(tags),
    updatedAt,
  );

  @override
  String toString() {
    return 'MembershipLevelResponse(createdAt: $createdAt, custom: $custom, description: $description, id: $id, name: $name, priority: $priority, tags: $tags, updatedAt: $updatedAt)';
  }
}
