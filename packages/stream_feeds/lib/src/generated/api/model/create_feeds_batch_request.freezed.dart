// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_feeds_batch_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CreateFeedsBatchRequest {
  bool? get enrichOwnFields;
  List<FeedRequest> get feeds;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CreateFeedsBatchRequest &&
            (identical(other.enrichOwnFields, enrichOwnFields) || other.enrichOwnFields == enrichOwnFields) &&
            const DeepCollectionEquality().equals(other.feeds, feeds));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    enrichOwnFields,
    const DeepCollectionEquality().hash(feeds),
  );

  @override
  String toString() {
    return 'CreateFeedsBatchRequest(enrichOwnFields: $enrichOwnFields, feeds: $feeds)';
  }
}
