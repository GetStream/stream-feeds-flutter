// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'push_notification_config.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PushNotificationConfig {
  bool? get enablePush;
  List<String>? get pushTypes;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PushNotificationConfig &&
            (identical(other.enablePush, enablePush) || other.enablePush == enablePush) &&
            const DeepCollectionEquality().equals(other.pushTypes, pushTypes));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    enablePush,
    const DeepCollectionEquality().hash(pushTypes),
  );

  @override
  String toString() {
    return 'PushNotificationConfig(enablePush: $enablePush, pushTypes: $pushTypes)';
  }
}
