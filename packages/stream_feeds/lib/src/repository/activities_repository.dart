import 'package:stream_core/stream_core.dart';

import '../generated/api/api.dart' as api;
import '../models/activity_data.dart';
import '../models/feed_id.dart';
import '../models/feeds_reaction_data.dart';
import '../models/pagination_data.dart';
import '../models/request/feed_add_activity_request.dart';
import '../state/query/activities_query.dart';
import '../state/query/comments_query.dart';
import '../utils/uploader.dart';

/// Repository for managing activities and activity-related operations.
///
/// Provides methods for creating, querying, updating, and deleting activities.
/// Supports social interactions like reactions and comments, advanced filtering
/// and pagination, and real-time updates.
///
/// All methods return [Result] objects for explicit error handling.
class ActivitiesRepository {
  /// Creates a new [ActivitiesRepository] instance.
  const ActivitiesRepository(this._api, this._uploader);

  // The API client used for making requests to the Stream Feeds service.
  final api.DefaultApi _api;

  // The attachment uploader for handling file and image uploads.
  final StreamAttachmentUploader _uploader;

  /// Adds a new activity.
  ///
  /// Creates a new activity using the provided [request] data. The
  /// [FeedAddActivityRequest.feeds] of [request] must not be empty.
  ///
  /// Returns a [Result] containing the created [ActivityData] or an error.
  Future<Result<ActivityData>> addActivity(
    FeedAddActivityRequest request,
  ) async {
    assert(
      request.feeds.isNotEmpty,
      'FeedAddActivityRequest.feeds must name at least one feed to add the activity to.',
    );

    final processedRequest = await _uploader.processRequest(request);

    return processedRequest.flatMapAsync((updatedRequest) async {
      final result = await _api.addActivity(
        addActivityRequest: updatedRequest.toRequest(),
      );

      return result.map((response) => response.activity.toModel());
    });
  }

  /// Deletes an activity.
  ///
  /// Removes the activity with the specified [activityId]. When [hardDelete]
  /// is true, permanently deletes the activity; otherwise marks it as deleted.
  ///
  /// Returns a [Result] containing void or an error.
  Future<Result<void>> deleteActivity(
    String activityId, {
    required bool hardDelete,
    bool? deleteNotificationActivity,
  }) {
    return _api.deleteActivity(
      id: activityId,
      hardDelete: hardDelete,
      deleteNotificationActivity: deleteNotificationActivity,
    );
  }

  /// Retrieves an activity.
  ///
  /// Fetches the activity with the specified [activityId] from the server.
  ///
  /// Returns a [Result] containing the [ActivityData] or an error.
  Future<Result<ActivityData>> getActivity(
    String activityId, {
    int? commentLimit,
    CommentsSort? commentSort,
    bool? includeTopLevelCommentCount,
    bool? skipOwnFollowings,
  }) async {
    final result = await _api.getActivity(
      id: activityId,
      commentLimit: commentLimit,
      commentSort: commentSort,
      includeTopLevelCommentCount: includeTopLevelCommentCount,
      skipOwnFollowings: skipOwnFollowings,
    );

    return result.map((response) {
      final activity = response.activity.toModel();
      if (includeTopLevelCommentCount != true) return activity;

      // The count is optional in the response, so a missing one means zero.
      return activity.copyWith(
        topLevelCommentCount: activity.topLevelCommentCount ?? 0,
      );
    });
  }

  /// Updates an existing activity.
  ///
  /// Modifies the activity with [activityId] using the provided [request] data.
  ///
  /// Returns a [Result] containing the updated [ActivityData] or an error.
  Future<Result<ActivityData>> updateActivity(
    String activityId,
    api.UpdateActivityRequest request,
  ) async {
    final result = await _api.updateActivity(
      id: activityId,
      updateActivityRequest: request,
    );

    return result.map((response) => response.activity.toModel());
  }

  /// Partially updates an existing activity.
  ///
  /// Updates only the specified fields of the activity with [activityId]
  /// using the provided [request] data. This allows for efficient updates
  /// without fetching the entire activity first.
  ///
  /// Use the [request] to specify:
  /// - `set`: A map of fields to set or update
  /// - `unset`: A list of field names to remove
  ///
  /// Returns a [Result] containing the updated [ActivityData] or an error.
  Future<Result<ActivityData>> updateActivityPartial(
    String activityId,
    api.UpdateActivityPartialRequest request,
  ) async {
    final result = await _api.updateActivityPartial(
      id: activityId,
      updateActivityPartialRequest: request,
    );

    return result.map((response) => response.activity.toModel());
  }

  /// Upserts multiple activities.
  ///
  /// Creates or updates the provided [activities] in a single batch operation.
  ///
  /// Returns a [Result] containing the list of upserted [ActivityData] or an error.
  Future<Result<List<ActivityData>>> upsertActivities(
    List<api.ActivityRequest> activities, {
    bool? enrichOwnFields,
  }) async {
    final request = api.UpsertActivitiesRequest(
      activities: activities,
      enrichOwnFields: enrichOwnFields,
    );
    final result = await _api.upsertActivities(
      upsertActivitiesRequest: request,
    );

    return result.map(
      (response) => [...response.activities.map((a) => a.toModel())],
    );
  }

  /// Deletes multiple activities.
  ///
  /// Deletes the provided [deleteActivitiesRequest] in a single batch operation.
  ///
  /// Returns a [Result] containing the list of deleted activity ids or an error.
  Future<Result<api.DeleteActivitiesResponse>> deleteActivities({
    required api.DeleteActivitiesRequest deleteActivitiesRequest,
  }) {
    return _api.deleteActivities(
      deleteActivitiesRequest: deleteActivitiesRequest,
    );
  }

  /// Pins an activity to a feed.
  ///
  /// Pins the activity with [activityId] to the specified [fid] feed.
  ///
  /// Returns a [Result] containing the pinned [ActivityData] or an error.
  Future<Result<ActivityData>> pin(
    String activityId,
    FeedId fid, {
    bool? enrichOwnFields,
  }) async {
    final request = enrichOwnFields?.let(
      (it) => api.PinActivityRequest(enrichOwnFields: it),
    );

    final result = await _api.pinActivity(
      activityId: activityId,
      feedGroupId: fid.group,
      feedId: fid.id,
      pinActivityRequest: request,
    );

    return result.map((response) => response.activity.toModel());
  }

  /// Unpins an activity from a feed.
  ///
  /// Removes the pin for the activity with [activityId] from the specified [fid] feed.
  ///
  /// Returns a [Result] containing the unpinned [ActivityData] or an error.
  Future<Result<ActivityData>> unpin(
    String activityId,
    FeedId fid, {
    bool? enrichOwnFields,
  }) async {
    final result = await _api.unpinActivity(
      activityId: activityId,
      feedGroupId: fid.group,
      feedId: fid.id,
      enrichOwnFields: enrichOwnFields,
    );

    return result.map((response) => response.activity.toModel());
  }

  /// Marks activities in a feed.
  ///
  /// Marks activities in the feed [fid] using the provided [request] data.
  ///
  /// Returns a [Result] containing void or an error.
  Future<Result<void>> markActivity(
    FeedId fid,
    api.MarkActivityRequest request,
  ) {
    return _api.markActivity(
      feedGroupId: fid.group,
      feedId: fid.id,
      markActivityRequest: request,
    );
  }

  /// Queries activities.
  ///
  /// Searches for activities using the specified [query] filters and pagination.
  ///
  /// Returns a [Result] containing a [PaginationResult] of [ActivityData] or an error.
  Future<Result<PaginationResult<ActivityData>>> queryActivities(
    ActivitiesQuery query,
  ) async {
    final request = query.toRequest();
    final result = await _api.queryActivities(
      queryActivitiesRequest: request,
    );

    return result.map((response) {
      final activities = response.activities.map((a) => a.toModel()).toList();
      final pagination = PaginationData(
        next: response.next,
        previous: response.prev,
      );

      return PaginationResult(items: activities, pagination: pagination);
    });
  }

  /// Adds a reaction to an activity.
  ///
  /// Creates a new reaction on the activity with [activityId] using the provided [request] data.
  ///
  /// Returns a [Result] containing a record with the updated [ActivityData] and
  /// created [FeedsReactionData] or an error.
  Future<Result<({ActivityData activity, FeedsReactionData reaction})>> addActivityReaction(
    String activityId,
    api.AddReactionRequest request,
  ) async {
    final result = await _api.addActivityReaction(
      activityId: activityId,
      addReactionRequest: request,
    );

    return result.map(
      (response) => (
        activity: response.activity.toModel(),
        reaction: response.reaction.toModel(),
      ),
    );
  }

  /// Deletes a reaction from an activity.
  ///
  /// Removes the reaction of [type] from the activity with [activityId].
  ///
  /// Returns a [Result] containing a record with keys `activity` and `reaction`.
  /// The `activity` field contains the updated [ActivityData] after the reaction
  /// was removed, and the `reaction` field contains the deleted [FeedsReactionData].
  Future<Result<({ActivityData activity, FeedsReactionData reaction})>> deleteActivityReaction(
    String activityId,
    String type, {
    bool? deleteNotificationActivity,
  }) async {
    final result = await _api.deleteActivityReaction(
      activityId: activityId,
      type: type,
      deleteNotificationActivity: deleteNotificationActivity,
    );

    return result.map(
      (response) => (
        activity: response.activity.toModel(),
        reaction: response.reaction.toModel(),
      ),
    );
  }

  /// Queries reactions for a specific activity.
  ///
  /// Retrieves reactions for the activity with [activityId] using the provided [request] filters.
  ///
  /// Returns a [Result] containing a [PaginationResult] of [FeedsReactionData] or an error.
  Future<Result<PaginationResult<FeedsReactionData>>> queryActivityReactions(
    String activityId,
    api.QueryActivityReactionsRequest request,
  ) async {
    final result = await _api.queryActivityReactions(
      activityId: activityId,
      queryActivityReactionsRequest: request,
    );

    return result.map((response) {
      final reactions = response.reactions.map((r) => r.toModel()).toList();
      final pagination = PaginationData(
        next: response.next,
        previous: response.prev,
      );

      return PaginationResult(items: reactions, pagination: pagination);
    });
  }

  /// Submits activity feedback.
  ///
  /// Submits feedback for the activity with the specified [activityId] using
  /// the provided [request].
  ///
  /// Returns a [Result] containing void or an error.
  Future<Result<void>> activityFeedback(
    String activityId,
    api.ActivityFeedbackRequest request,
  ) {
    return _api.activityFeedback(
      activityId: activityId,
      activityFeedbackRequest: request,
    );
  }
}
