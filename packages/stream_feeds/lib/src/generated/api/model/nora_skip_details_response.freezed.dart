// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'nora_skip_details_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$NoraSkipDetailsResponse {
  int? get ageSeconds;
  int? get dailyLimit;
  DateTime? get flagCreatedAt;
  int? get maxAgeSeconds;
  int? get queueCapacity;
  DateTime get skippedAt;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is NoraSkipDetailsResponse &&
            (identical(other.ageSeconds, ageSeconds) || other.ageSeconds == ageSeconds) &&
            (identical(other.dailyLimit, dailyLimit) || other.dailyLimit == dailyLimit) &&
            (identical(other.flagCreatedAt, flagCreatedAt) || other.flagCreatedAt == flagCreatedAt) &&
            (identical(other.maxAgeSeconds, maxAgeSeconds) || other.maxAgeSeconds == maxAgeSeconds) &&
            (identical(other.queueCapacity, queueCapacity) || other.queueCapacity == queueCapacity) &&
            (identical(other.skippedAt, skippedAt) || other.skippedAt == skippedAt));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    ageSeconds,
    dailyLimit,
    flagCreatedAt,
    maxAgeSeconds,
    queueCapacity,
    skippedAt,
  );

  @override
  String toString() {
    return 'NoraSkipDetailsResponse(ageSeconds: $ageSeconds, dailyLimit: $dailyLimit, flagCreatedAt: $flagCreatedAt, maxAgeSeconds: $maxAgeSeconds, queueCapacity: $queueCapacity, skippedAt: $skippedAt)';
  }
}
