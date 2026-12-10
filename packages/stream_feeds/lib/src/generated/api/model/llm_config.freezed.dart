// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'llm_config.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LLMConfig {
  String? get appContext;
  bool? get async;
  bool get enabled;
  List<LLMRule> get rules;
  Map<String, String>? get severityDescriptions;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LLMConfig &&
            (identical(other.appContext, appContext) || other.appContext == appContext) &&
            (identical(other.async, async) || other.async == async) &&
            (identical(other.enabled, enabled) || other.enabled == enabled) &&
            const DeepCollectionEquality().equals(other.rules, rules) &&
            const DeepCollectionEquality().equals(
              other.severityDescriptions,
              severityDescriptions,
            ));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    appContext,
    async,
    enabled,
    const DeepCollectionEquality().hash(rules),
    const DeepCollectionEquality().hash(severityDescriptions),
  );

  @override
  String toString() {
    return 'LLMConfig(appContext: $appContext, async: $async, enabled: $enabled, rules: $rules, severityDescriptions: $severityDescriptions)';
  }
}
