// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'feed_query.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FeedQuery {
  FeedId get fid;
  ActivitiesFilter? get activityFilter;
  int? get activityLimit;
  String? get activityNext;
  String? get activityPrevious;
  String? get activityIdAround;
  FeedInputData? get data;
  List<String>? get discardActors;
  EnrichmentOptions? get enrichmentOptions;
  Map<String, Object>? get externalRanking;
  int? get followerLimit;
  int? get followingLimit;
  FriendReactionsOptions? get friendReactionsOptions;
  Map<String, double>? get interestWeights;
  int? get memberLimit;
  bool? get overwriteInterestWeights;
  bool? get skipFeedCreation;
  String? get view;
  Location? get viewerLocation;
  bool get watch;

  /// Create a copy of FeedQuery
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $FeedQueryCopyWith<FeedQuery> get copyWith => _$FeedQueryCopyWithImpl<FeedQuery>(this as FeedQuery, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is FeedQuery &&
            (identical(other.fid, fid) || other.fid == fid) &&
            (identical(other.activityFilter, activityFilter) || other.activityFilter == activityFilter) &&
            (identical(other.activityLimit, activityLimit) || other.activityLimit == activityLimit) &&
            (identical(other.activityNext, activityNext) || other.activityNext == activityNext) &&
            (identical(other.activityPrevious, activityPrevious) || other.activityPrevious == activityPrevious) &&
            (identical(other.activityIdAround, activityIdAround) || other.activityIdAround == activityIdAround) &&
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
            (identical(other.followerLimit, followerLimit) || other.followerLimit == followerLimit) &&
            (identical(other.followingLimit, followingLimit) || other.followingLimit == followingLimit) &&
            (identical(other.friendReactionsOptions, friendReactionsOptions) ||
                other.friendReactionsOptions == friendReactionsOptions) &&
            const DeepCollectionEquality().equals(
              other.interestWeights,
              interestWeights,
            ) &&
            (identical(other.memberLimit, memberLimit) || other.memberLimit == memberLimit) &&
            (identical(
                  other.overwriteInterestWeights,
                  overwriteInterestWeights,
                ) ||
                other.overwriteInterestWeights == overwriteInterestWeights) &&
            (identical(other.skipFeedCreation, skipFeedCreation) || other.skipFeedCreation == skipFeedCreation) &&
            (identical(other.view, view) || other.view == view) &&
            (identical(other.viewerLocation, viewerLocation) || other.viewerLocation == viewerLocation) &&
            (identical(other.watch, watch) || other.watch == watch));
  }

  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    fid,
    activityFilter,
    activityLimit,
    activityNext,
    activityPrevious,
    activityIdAround,
    data,
    const DeepCollectionEquality().hash(discardActors),
    enrichmentOptions,
    const DeepCollectionEquality().hash(externalRanking),
    followerLimit,
    followingLimit,
    friendReactionsOptions,
    const DeepCollectionEquality().hash(interestWeights),
    memberLimit,
    overwriteInterestWeights,
    skipFeedCreation,
    view,
    viewerLocation,
    watch,
  ]);

  @override
  String toString() {
    return 'FeedQuery(fid: $fid, activityFilter: $activityFilter, activityLimit: $activityLimit, activityNext: $activityNext, activityPrevious: $activityPrevious, activityIdAround: $activityIdAround, data: $data, discardActors: $discardActors, enrichmentOptions: $enrichmentOptions, externalRanking: $externalRanking, followerLimit: $followerLimit, followingLimit: $followingLimit, friendReactionsOptions: $friendReactionsOptions, interestWeights: $interestWeights, memberLimit: $memberLimit, overwriteInterestWeights: $overwriteInterestWeights, skipFeedCreation: $skipFeedCreation, view: $view, viewerLocation: $viewerLocation, watch: $watch)';
  }
}

/// @nodoc
abstract mixin class $FeedQueryCopyWith<$Res> {
  factory $FeedQueryCopyWith(FeedQuery value, $Res Function(FeedQuery) _then) = _$FeedQueryCopyWithImpl;
  @useResult
  $Res call({
    FeedId fid,
    Filter<ActivityData>? activityFilter,
    int? activityLimit,
    String? activityNext,
    String? activityPrevious,
    String? activityIdAround,
    FeedInputData? data,
    List<String>? discardActors,
    EnrichmentOptions? enrichmentOptions,
    Map<String, Object>? externalRanking,
    int? followerLimit,
    int? followingLimit,
    FriendReactionsOptions? friendReactionsOptions,
    Map<String, double>? interestWeights,
    int? memberLimit,
    bool? overwriteInterestWeights,
    bool? skipFeedCreation,
    String? view,
    Location? viewerLocation,
    bool watch,
  });
}

/// @nodoc
class _$FeedQueryCopyWithImpl<$Res> implements $FeedQueryCopyWith<$Res> {
  _$FeedQueryCopyWithImpl(this._self, this._then);

  final FeedQuery _self;
  final $Res Function(FeedQuery) _then;

  /// Create a copy of FeedQuery
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? fid = null,
    Object? activityFilter = freezed,
    Object? activityLimit = freezed,
    Object? activityNext = freezed,
    Object? activityPrevious = freezed,
    Object? activityIdAround = freezed,
    Object? data = freezed,
    Object? discardActors = freezed,
    Object? enrichmentOptions = freezed,
    Object? externalRanking = freezed,
    Object? followerLimit = freezed,
    Object? followingLimit = freezed,
    Object? friendReactionsOptions = freezed,
    Object? interestWeights = freezed,
    Object? memberLimit = freezed,
    Object? overwriteInterestWeights = freezed,
    Object? skipFeedCreation = freezed,
    Object? view = freezed,
    Object? viewerLocation = freezed,
    Object? watch = null,
  }) {
    return _then(
      FeedQuery(
        fid: null == fid
            ? _self.fid
            : fid // ignore: cast_nullable_to_non_nullable
                  as FeedId,
        activityFilter: freezed == activityFilter
            ? _self.activityFilter
            : activityFilter // ignore: cast_nullable_to_non_nullable
                  as Filter<ActivityData>?,
        activityLimit: freezed == activityLimit
            ? _self.activityLimit
            : activityLimit // ignore: cast_nullable_to_non_nullable
                  as int?,
        activityNext: freezed == activityNext
            ? _self.activityNext
            : activityNext // ignore: cast_nullable_to_non_nullable
                  as String?,
        activityPrevious: freezed == activityPrevious
            ? _self.activityPrevious
            : activityPrevious // ignore: cast_nullable_to_non_nullable
                  as String?,
        activityIdAround: freezed == activityIdAround
            ? _self.activityIdAround
            : activityIdAround // ignore: cast_nullable_to_non_nullable
                  as String?,
        data: freezed == data
            ? _self.data
            : data // ignore: cast_nullable_to_non_nullable
                  as FeedInputData?,
        discardActors: freezed == discardActors
            ? _self.discardActors
            : discardActors // ignore: cast_nullable_to_non_nullable
                  as List<String>?,
        enrichmentOptions: freezed == enrichmentOptions
            ? _self.enrichmentOptions
            : enrichmentOptions // ignore: cast_nullable_to_non_nullable
                  as EnrichmentOptions?,
        externalRanking: freezed == externalRanking
            ? _self.externalRanking
            : externalRanking // ignore: cast_nullable_to_non_nullable
                  as Map<String, Object>?,
        followerLimit: freezed == followerLimit
            ? _self.followerLimit
            : followerLimit // ignore: cast_nullable_to_non_nullable
                  as int?,
        followingLimit: freezed == followingLimit
            ? _self.followingLimit
            : followingLimit // ignore: cast_nullable_to_non_nullable
                  as int?,
        friendReactionsOptions: freezed == friendReactionsOptions
            ? _self.friendReactionsOptions
            : friendReactionsOptions // ignore: cast_nullable_to_non_nullable
                  as FriendReactionsOptions?,
        interestWeights: freezed == interestWeights
            ? _self.interestWeights
            : interestWeights // ignore: cast_nullable_to_non_nullable
                  as Map<String, double>?,
        memberLimit: freezed == memberLimit
            ? _self.memberLimit
            : memberLimit // ignore: cast_nullable_to_non_nullable
                  as int?,
        overwriteInterestWeights: freezed == overwriteInterestWeights
            ? _self.overwriteInterestWeights
            : overwriteInterestWeights // ignore: cast_nullable_to_non_nullable
                  as bool?,
        skipFeedCreation: freezed == skipFeedCreation
            ? _self.skipFeedCreation
            : skipFeedCreation // ignore: cast_nullable_to_non_nullable
                  as bool?,
        view: freezed == view
            ? _self.view
            : view // ignore: cast_nullable_to_non_nullable
                  as String?,
        viewerLocation: freezed == viewerLocation
            ? _self.viewerLocation
            : viewerLocation // ignore: cast_nullable_to_non_nullable
                  as Location?,
        watch: null == watch
            ? _self.watch
            : watch // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}
