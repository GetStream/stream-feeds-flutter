// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'get_or_create_feed_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GetOrCreateFeedRequest {
  FeedInput? get data;
  List<String>? get discardActors;
  EnrichmentOptions? get enrichmentOptions;
  Map<String, Object?>? get externalRanking;
  Map<String, Object?>? get filter;
  PagerRequest? get followersPagination;
  PagerRequest? get followingPagination;
  FriendReactionsOptions? get friendReactionsOptions;
  String? get idAround;
  Map<String, double>? get interestWeights;
  int? get limit;
  PagerRequest? get memberPagination;
  String? get next;
  bool? get overwriteInterestWeights;
  String? get prev;
  bool? get skipFeedCreation;
  String? get view;
  Location? get viewerLocation;
  bool? get watch;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is GetOrCreateFeedRequest &&
            (identical(other.data, data) || other.data == data) &&
            const DeepCollectionEquality().equals(
              other.discardActors,
              discardActors,
            ) &&
            (identical(other.enrichmentOptions, enrichmentOptions) || other.enrichmentOptions == enrichmentOptions) &&
            const DeepCollectionEquality().equals(
              other.externalRanking,
              externalRanking,
            ) &&
            const DeepCollectionEquality().equals(other.filter, filter) &&
            (identical(other.followersPagination, followersPagination) ||
                other.followersPagination == followersPagination) &&
            (identical(other.followingPagination, followingPagination) ||
                other.followingPagination == followingPagination) &&
            (identical(other.friendReactionsOptions, friendReactionsOptions) ||
                other.friendReactionsOptions == friendReactionsOptions) &&
            (identical(other.idAround, idAround) || other.idAround == idAround) &&
            const DeepCollectionEquality().equals(
              other.interestWeights,
              interestWeights,
            ) &&
            (identical(other.limit, limit) || other.limit == limit) &&
            (identical(other.memberPagination, memberPagination) || other.memberPagination == memberPagination) &&
            (identical(other.next, next) || other.next == next) &&
            (identical(
                  other.overwriteInterestWeights,
                  overwriteInterestWeights,
                ) ||
                other.overwriteInterestWeights == overwriteInterestWeights) &&
            (identical(other.prev, prev) || other.prev == prev) &&
            (identical(other.skipFeedCreation, skipFeedCreation) || other.skipFeedCreation == skipFeedCreation) &&
            (identical(other.view, view) || other.view == view) &&
            (identical(other.viewerLocation, viewerLocation) || other.viewerLocation == viewerLocation) &&
            (identical(other.watch, watch) || other.watch == watch));
  }

  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    data,
    const DeepCollectionEquality().hash(discardActors),
    enrichmentOptions,
    const DeepCollectionEquality().hash(externalRanking),
    const DeepCollectionEquality().hash(filter),
    followersPagination,
    followingPagination,
    friendReactionsOptions,
    idAround,
    const DeepCollectionEquality().hash(interestWeights),
    limit,
    memberPagination,
    next,
    overwriteInterestWeights,
    prev,
    skipFeedCreation,
    view,
    viewerLocation,
    watch,
  ]);

  @override
  String toString() {
    return 'GetOrCreateFeedRequest(data: $data, discardActors: $discardActors, enrichmentOptions: $enrichmentOptions, externalRanking: $externalRanking, filter: $filter, followersPagination: $followersPagination, followingPagination: $followingPagination, friendReactionsOptions: $friendReactionsOptions, idAround: $idAround, interestWeights: $interestWeights, limit: $limit, memberPagination: $memberPagination, next: $next, overwriteInterestWeights: $overwriteInterestWeights, prev: $prev, skipFeedCreation: $skipFeedCreation, view: $view, viewerLocation: $viewerLocation, watch: $watch)';
  }
}
