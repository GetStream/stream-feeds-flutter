// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'activity_selector_config.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ActivitySelectorConfig {
  DateTime get cutoffTime;
  String? get cutoffWindow;
  Map<String, Object?>? get filter;
  int? get minPopularity;
  Map<String, Object?>? get params;
  List<SortParam>? get sort;
  ActivitySelectorType? get type;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ActivitySelectorConfig &&
            (identical(other.cutoffTime, cutoffTime) || other.cutoffTime == cutoffTime) &&
            (identical(other.cutoffWindow, cutoffWindow) || other.cutoffWindow == cutoffWindow) &&
            const DeepCollectionEquality().equals(other.filter, filter) &&
            (identical(other.minPopularity, minPopularity) || other.minPopularity == minPopularity) &&
            const DeepCollectionEquality().equals(other.params, params) &&
            const DeepCollectionEquality().equals(other.sort, sort) &&
            (identical(other.type, type) || other.type == type));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    cutoffTime,
    cutoffWindow,
    const DeepCollectionEquality().hash(filter),
    minPopularity,
    const DeepCollectionEquality().hash(params),
    const DeepCollectionEquality().hash(sort),
    type,
  );

  @override
  String toString() {
    return 'ActivitySelectorConfig(cutoffTime: $cutoffTime, cutoffWindow: $cutoffWindow, filter: $filter, minPopularity: $minPopularity, params: $params, sort: $sort, type: $type)';
  }
}
