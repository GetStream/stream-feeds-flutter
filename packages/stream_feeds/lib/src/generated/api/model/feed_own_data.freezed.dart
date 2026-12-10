// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'feed_own_data.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FeedOwnData {
  List<FeedOwnCapability>? get ownCapabilities;
  List<FollowResponse>? get ownFollowings;
  List<FollowResponse>? get ownFollows;
  FeedMemberResponse? get ownMembership;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is FeedOwnData &&
            const DeepCollectionEquality().equals(
              other.ownCapabilities,
              ownCapabilities,
            ) &&
            const DeepCollectionEquality().equals(
              other.ownFollowings,
              ownFollowings,
            ) &&
            const DeepCollectionEquality().equals(
              other.ownFollows,
              ownFollows,
            ) &&
            (identical(other.ownMembership, ownMembership) || other.ownMembership == ownMembership));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(ownCapabilities),
    const DeepCollectionEquality().hash(ownFollowings),
    const DeepCollectionEquality().hash(ownFollows),
    ownMembership,
  );

  @override
  String toString() {
    return 'FeedOwnData(ownCapabilities: $ownCapabilities, ownFollowings: $ownFollowings, ownFollows: $ownFollows, ownMembership: $ownMembership)';
  }
}
