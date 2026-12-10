// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notification_status_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$NotificationStatusResponse {
  DateTime? get lastReadAt;
  DateTime? get lastSeenAt;
  List<String>? get readActivities;
  List<String>? get seenActivities;
  int get unread;
  int get unseen;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is NotificationStatusResponse &&
            (identical(other.lastReadAt, lastReadAt) || other.lastReadAt == lastReadAt) &&
            (identical(other.lastSeenAt, lastSeenAt) || other.lastSeenAt == lastSeenAt) &&
            const DeepCollectionEquality().equals(
              other.readActivities,
              readActivities,
            ) &&
            const DeepCollectionEquality().equals(
              other.seenActivities,
              seenActivities,
            ) &&
            (identical(other.unread, unread) || other.unread == unread) &&
            (identical(other.unseen, unseen) || other.unseen == unseen));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    lastReadAt,
    lastSeenAt,
    const DeepCollectionEquality().hash(readActivities),
    const DeepCollectionEquality().hash(seenActivities),
    unread,
    unseen,
  );

  @override
  String toString() {
    return 'NotificationStatusResponse(lastReadAt: $lastReadAt, lastSeenAt: $lastSeenAt, readActivities: $readActivities, seenActivities: $seenActivities, unread: $unread, unseen: $unseen)';
  }
}
