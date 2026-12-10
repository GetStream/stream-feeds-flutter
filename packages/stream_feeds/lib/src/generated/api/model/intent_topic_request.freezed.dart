// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'intent_topic_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$IntentTopicRequest {
  int? get analysisCooldownSeconds;
  String? get description;
  bool? get enabled;
  String get label;
  int? get maxCapturedItems;
  int? get refireCooldownSeconds;
  double? get scoreThreshold;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is IntentTopicRequest &&
            (identical(
                  other.analysisCooldownSeconds,
                  analysisCooldownSeconds,
                ) ||
                other.analysisCooldownSeconds == analysisCooldownSeconds) &&
            (identical(other.description, description) || other.description == description) &&
            (identical(other.enabled, enabled) || other.enabled == enabled) &&
            (identical(other.label, label) || other.label == label) &&
            (identical(other.maxCapturedItems, maxCapturedItems) || other.maxCapturedItems == maxCapturedItems) &&
            (identical(other.refireCooldownSeconds, refireCooldownSeconds) ||
                other.refireCooldownSeconds == refireCooldownSeconds) &&
            (identical(other.scoreThreshold, scoreThreshold) || other.scoreThreshold == scoreThreshold));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    analysisCooldownSeconds,
    description,
    enabled,
    label,
    maxCapturedItems,
    refireCooldownSeconds,
    scoreThreshold,
  );

  @override
  String toString() {
    return 'IntentTopicRequest(analysisCooldownSeconds: $analysisCooldownSeconds, description: $description, enabled: $enabled, label: $label, maxCapturedItems: $maxCapturedItems, refireCooldownSeconds: $refireCooldownSeconds, scoreThreshold: $scoreThreshold)';
  }
}
