// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'interest_tag_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$InterestTagResponse {
  int get count;
  String get source;
  String get tag;
  double get weight;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is InterestTagResponse &&
            (identical(other.count, count) || other.count == count) &&
            (identical(other.source, source) || other.source == source) &&
            (identical(other.tag, tag) || other.tag == tag) &&
            (identical(other.weight, weight) || other.weight == weight));
  }

  @override
  int get hashCode => Object.hash(runtimeType, count, source, tag, weight);

  @override
  String toString() {
    return 'InterestTagResponse(count: $count, source: $source, tag: $tag, weight: $weight)';
  }
}
