// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notification_config.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$NotificationConfig {
  String? get deduplicationWindow;
  bool? get trackRead;
  bool? get trackSeen;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is NotificationConfig &&
            (identical(other.deduplicationWindow, deduplicationWindow) ||
                other.deduplicationWindow == deduplicationWindow) &&
            (identical(other.trackRead, trackRead) || other.trackRead == trackRead) &&
            (identical(other.trackSeen, trackSeen) || other.trackSeen == trackSeen));
  }

  @override
  int get hashCode => Object.hash(runtimeType, deduplicationWindow, trackRead, trackSeen);

  @override
  String toString() {
    return 'NotificationConfig(deduplicationWindow: $deduplicationWindow, trackRead: $trackRead, trackSeen: $trackSeen)';
  }
}
