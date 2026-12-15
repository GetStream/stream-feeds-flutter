// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ranking_config.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$RankingConfig {
  Map<String, Object?>? get defaults;
  double? get excludeBelow;
  Map<String, DecayFunctionConfig>? get functions;
  String? get score;
  String? get type;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is RankingConfig &&
            const DeepCollectionEquality().equals(other.defaults, defaults) &&
            (identical(other.excludeBelow, excludeBelow) || other.excludeBelow == excludeBelow) &&
            const DeepCollectionEquality().equals(other.functions, functions) &&
            (identical(other.score, score) || other.score == score) &&
            (identical(other.type, type) || other.type == type));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(defaults),
    excludeBelow,
    const DeepCollectionEquality().hash(functions),
    score,
    type,
  );

  @override
  String toString() {
    return 'RankingConfig(defaults: $defaults, excludeBelow: $excludeBelow, functions: $functions, score: $score, type: $type)';
  }
}
