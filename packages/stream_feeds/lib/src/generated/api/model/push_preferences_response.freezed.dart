// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'push_preferences_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PushPreferencesResponse {
  String? get chatLevel;
  ChatPreferencesResponse? get chatPreferences;
  DateTime? get disabledUntil;
  String? get feedsLevel;
  FeedsPreferencesResponse? get feedsPreferences;
  PushScheduleResponse? get schedule;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PushPreferencesResponse &&
            (identical(other.chatLevel, chatLevel) || other.chatLevel == chatLevel) &&
            (identical(other.chatPreferences, chatPreferences) || other.chatPreferences == chatPreferences) &&
            (identical(other.disabledUntil, disabledUntil) || other.disabledUntil == disabledUntil) &&
            (identical(other.feedsLevel, feedsLevel) || other.feedsLevel == feedsLevel) &&
            (identical(other.feedsPreferences, feedsPreferences) || other.feedsPreferences == feedsPreferences) &&
            (identical(other.schedule, schedule) || other.schedule == schedule));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    chatLevel,
    chatPreferences,
    disabledUntil,
    feedsLevel,
    feedsPreferences,
    schedule,
  );

  @override
  String toString() {
    return 'PushPreferencesResponse(chatLevel: $chatLevel, chatPreferences: $chatPreferences, disabledUntil: $disabledUntil, feedsLevel: $feedsLevel, feedsPreferences: $feedsPreferences, schedule: $schedule)';
  }
}
