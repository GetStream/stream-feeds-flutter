// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'update_activity_partial_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UpdateActivityPartialRequest {
  bool? get copyCustomToNotification;
  bool? get enrichOwnFields;
  bool? get handleMentionNotifications;
  bool? get runActivityProcessors;
  Map<String, Object?>? get set;
  List<String>? get unset;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UpdateActivityPartialRequest &&
            (identical(
                  other.copyCustomToNotification,
                  copyCustomToNotification,
                ) ||
                other.copyCustomToNotification == copyCustomToNotification) &&
            (identical(other.enrichOwnFields, enrichOwnFields) || other.enrichOwnFields == enrichOwnFields) &&
            (identical(
                  other.handleMentionNotifications,
                  handleMentionNotifications,
                ) ||
                other.handleMentionNotifications == handleMentionNotifications) &&
            (identical(other.runActivityProcessors, runActivityProcessors) ||
                other.runActivityProcessors == runActivityProcessors) &&
            const DeepCollectionEquality().equals(other.set, set) &&
            const DeepCollectionEquality().equals(other.unset, unset));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    copyCustomToNotification,
    enrichOwnFields,
    handleMentionNotifications,
    runActivityProcessors,
    const DeepCollectionEquality().hash(set),
    const DeepCollectionEquality().hash(unset),
  );

  @override
  String toString() {
    return 'UpdateActivityPartialRequest(copyCustomToNotification: $copyCustomToNotification, enrichOwnFields: $enrichOwnFields, handleMentionNotifications: $handleMentionNotifications, runActivityProcessors: $runActivityProcessors, set: $set, unset: $unset)';
  }
}
