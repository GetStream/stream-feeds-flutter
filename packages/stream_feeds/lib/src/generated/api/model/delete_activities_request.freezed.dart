// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'delete_activities_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DeleteActivitiesRequest {
  bool? get deleteNotificationActivity;
  bool? get hardDelete;
  List<String> get ids;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is DeleteActivitiesRequest &&
            (identical(
                  other.deleteNotificationActivity,
                  deleteNotificationActivity,
                ) ||
                other.deleteNotificationActivity == deleteNotificationActivity) &&
            (identical(other.hardDelete, hardDelete) || other.hardDelete == hardDelete) &&
            const DeepCollectionEquality().equals(other.ids, ids));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    deleteNotificationActivity,
    hardDelete,
    const DeepCollectionEquality().hash(ids),
  );

  @override
  String toString() {
    return 'DeleteActivitiesRequest(deleteNotificationActivity: $deleteNotificationActivity, hardDelete: $hardDelete, ids: $ids)';
  }
}
