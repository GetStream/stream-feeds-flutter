import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:stream_core/stream_core.dart';

import '../../generated/api/models.dart';
import '../../models/activity_data.dart';
import '../../models/feed_data.dart';
import '../../models/feed_id.dart';
import '../../models/feed_input_data.dart';
import '../../utils/filter.dart';
import 'activities_query.dart';

part 'feed_query.freezed.dart';

/// A query for retrieving and managing feed data from Stream Feeds.
///
/// Defines parameters for fetching activities, followers, following, and members
/// for a specific feed. Supports filtering, pagination, and real-time updates.
///
/// ## Example
/// ```dart
/// final query = FeedQuery(
///   fid: FeedId(group: 'user', id: 'john'),
///   activityFilter: Filter.equal(ActivitiesFilterField.activityType, 'post'),
///   activityLimit: 25,
///   watch: true,
/// );
/// ```
@freezed
class FeedQuery with _$FeedQuery {
  const FeedQuery({
    required this.fid,
    this.activityFilter,
    this.activityLimit,
    this.activityNext,
    this.activityPrevious,
    this.activityIdAround,
    this.data,
    this.discardActors,
    this.enrichmentOptions,
    this.externalRanking,
    this.followerLimit,
    this.followingLimit,
    this.friendReactionsOptions,
    this.interestWeights,
    this.memberLimit,
    this.overwriteInterestWeights,
    this.skipFeedCreation,
    this.view,
    this.viewerLocation,
    this.watch = true,
  }) : assert(
         skipFeedCreation != true || data == null,
         'data only applies when creating a feed; it cannot be combined with skipFeedCreation.',
       );

  /// The unique identifier for the feed.
  @override
  final FeedId fid;

  /// Filter criteria for activities in the feed.
  ///
  /// Use [ActivitiesFilterField] for type-safe field references.
  @override
  final ActivitiesFilter? activityFilter;

  /// The maximum number of activities to retrieve.
  @override
  final int? activityLimit;

  /// The next page cursor for activity pagination.
  @override
  final String? activityNext;

  /// The previous page cursor for activity pagination.
  @override
  final String? activityPrevious;

  /// The id of an activity to load the first page around.
  ///
  /// The response contains this activity together with the activities around
  /// it, for example to open a feed at an activity from a notification.
  /// Only the first page is positioned this way; `Feed.queryMoreActivities`
  /// continues from the cursor of the page before.
  @override
  final String? activityIdAround;

  /// Additional data to associate with the feed.
  @override
  final FeedInputData? data;

  /// The ids of users whose activities are left out of this response.
  ///
  /// Applies to this request only, and is not stored as a block. At most
  /// 1000 ids. This option is not available for all apps.
  @override
  final List<String>? discardActors;

  /// Controls which optional fields the server enriches the response with.
  ///
  /// Pass [EnrichmentOptions] to enable enrichment that is not included by
  /// default. For example, set [EnrichmentOptions.enrichOwnFollowings] to
  /// `true` to receive [FeedData.ownFollowings] on each activity's current
  /// feed, which is required to determine whether the current user may comment
  /// when an activity's `restrictReplies` is set to `people_i_follow`.
  ///
  /// ```dart
  /// client.feedFromQuery(
  ///   FeedQuery(
  ///     fid: feedId,
  ///     enrichmentOptions: const EnrichmentOptions(enrichOwnFollowings: true),
  ///   ),
  /// );
  /// ```
  @override
  final EnrichmentOptions? enrichmentOptions;

  /// Additional data used for ranking activities in the feed.
  @override
  final Map<String, Object>? externalRanking;

  /// The maximum number of followers to retrieve.
  @override
  final int? followerLimit;

  /// The maximum number of following users to retrieve.
  @override
  final int? followingLimit;

  /// Controls whether the response includes reactions from friends.
  ///
  /// Friends are the users the current user follows, or the users with a
  /// mutual follow, depending on [FriendReactionsOptions.type].
  @override
  final FriendReactionsOptions? friendReactionsOptions;

  /// Weights for different interests to influence activity ranking.
  @override
  final Map<String, double>? interestWeights;

  /// The maximum number of feed members to retrieve.
  @override
  final int? memberLimit;

  /// Whether [interestWeights] replace the interest weights the server
  /// computes for the user.
  ///
  /// By default the server merges [interestWeights] with the weights it
  /// computes.
  @override
  final bool? overwriteInterestWeights;

  /// Whether to read the feed only if it already exists, without creating it.
  ///
  /// If true and the feed doesn't exist, `Feed.getOrCreate()` fails with a
  /// [StreamApiException] whose [StreamApiException.code] is
  /// [StreamErrorCode.notFound]. Use this to open a feed the current user
  /// can't create, such as another user's feed. Can't be combined with
  /// [data], which only applies when creating the feed.
  ///
  /// ```dart
  /// final profileFeed = client.feedFromQuery(
  ///   FeedQuery(
  ///     fid: FeedId(group: 'user', id: otherUserId),
  ///     skipFeedCreation: true,
  ///   ),
  /// );
  /// ```
  @override
  final bool? skipFeedCreation;

  /// Overwrite the default ranking or aggregation logic for this feed (for example: good for split testing).
  @override
  final String? view;

  /// The location of the viewer, used by the proximity activity selector.
  ///
  /// Overrides the location stored on the user for this request. A `near` or
  /// `withinBounds` filter, in the selector config or in [activityFilter],
  /// takes precedence.
  @override
  final Location? viewerLocation;

  /// Whether to subscribe to web-socket events for this feed.
  @override
  final bool watch;
}

/// Extension that converts a [FeedQuery] to a [GetOrCreateFeedRequest].
extension FeedQueryRequest on FeedQuery {
  GetOrCreateFeedRequest toRequest() {
    return GetOrCreateFeedRequest(
      limit: activityLimit,
      next: activityNext,
      prev: activityPrevious,
      view: view,
      watch: watch,
      data: data?.toRequest(),
      enrichmentOptions: enrichmentOptions,
      externalRanking: externalRanking,
      filter: activityFilter?.toRequest(),
      followersPagination: followerLimit?.let((it) => PagerRequest(limit: it)),
      followingPagination: followingLimit?.let((it) => PagerRequest(limit: it)),
      interestWeights: interestWeights,
      memberPagination: memberLimit?.let((it) => PagerRequest(limit: it)),
      skipFeedCreation: skipFeedCreation,
      idAround: activityIdAround,
      discardActors: discardActors,
      friendReactionsOptions: friendReactionsOptions,
      overwriteInterestWeights: overwriteInterestWeights,
      viewerLocation: viewerLocation,
    );
  }
}
