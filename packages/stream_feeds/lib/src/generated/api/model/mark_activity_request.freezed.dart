// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'mark_activity_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MarkActivityRequest {
  bool? get markAllRead;
  bool? get markAllSeen;
  List<String>? get markRead;
  List<String>? get markSeen;
  List<String>? get markWatched;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MarkActivityRequest &&
            (identical(other.markAllRead, markAllRead) || other.markAllRead == markAllRead) &&
            (identical(other.markAllSeen, markAllSeen) || other.markAllSeen == markAllSeen) &&
            const DeepCollectionEquality().equals(other.markRead, markRead) &&
            const DeepCollectionEquality().equals(other.markSeen, markSeen) &&
            const DeepCollectionEquality().equals(
              other.markWatched,
              markWatched,
            ));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    markAllRead,
    markAllSeen,
    const DeepCollectionEquality().hash(markRead),
    const DeepCollectionEquality().hash(markSeen),
    const DeepCollectionEquality().hash(markWatched),
  );

  @override
  String toString() {
    return 'MarkActivityRequest(markAllRead: $markAllRead, markAllSeen: $markAllSeen, markRead: $markRead, markSeen: $markSeen, markWatched: $markWatched)';
  }
}
