import 'dart:async';

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:stream_core/stream_core.dart';

import '../models/comment_data.dart';
import '../repository/comments_repository.dart';
import 'activity_comment_list_state.dart';
import 'event/handler/activity_comment_list_event_handler.dart';
import 'event/state_update_event.dart';
import 'query/activity_comments_query.dart';
import 'state_notifier_extension.dart';

/// Represents a list of activity comments with a query and state.
///
/// The primary interface for working with activity comment lists in the Stream Feeds SDK that provides
/// functionality for querying and managing collections of activity comments with pagination support.
///
/// Each activity comment list instance is associated with a specific activity and maintains its own state
/// that can be observed for real-time updates. The activity comment list state includes comments and
/// pagination information.
class ActivityCommentList extends Disposable {
  @internal
  ActivityCommentList({
    required this.query,
    required this.commentsRepository,
    required this.currentUserId,
    required this._eventsEmitter,
  }) {
    _stateNotifier = ActivityCommentListStateNotifier(
      currentUserId: currentUserId,
      initialState: const ActivityCommentListState(),
    );

    // Attach event handlers for real-time updates
    final handler = ActivityCommentListEventHandler(
      objectId: query.objectId,
      objectType: query.objectType,
      state: _stateNotifier,
    );

    _eventsSubscription = _eventsEmitter.listen(handler.handleEvent);
  }

  final ActivityCommentsQuery query;
  final CommentsRepository commentsRepository;
  final String currentUserId;

  ActivityCommentListState get state => notifier.value;
  Stream<ActivityCommentListState> get stream => notifier.stream;

  @internal
  ActivityCommentListStateNotifier get notifier => _stateNotifier;
  late final ActivityCommentListStateNotifier _stateNotifier;

  final MutableSharedEmitter<StateUpdateEvent> _eventsEmitter;
  StreamSubscription<StateUpdateEvent>? _eventsSubscription;

  /// Queries the initial list of activity comments based on the provided [ActivityCommentsQuery].
  ///
  /// When [includeTopLevelCommentCount] is set, it replaces
  /// [ActivityCommentsQuery.includeTopLevelCommentCount] for this request.
  ///
  /// Returns a [Result] containing a list of [CommentData] or an error.
  Future<Result<List<CommentData>>> get({bool? includeTopLevelCommentCount}) {
    if (includeTopLevelCommentCount == null) return _queryComments(query);

    return _queryComments(
      query.copyWith(includeTopLevelCommentCount: includeTopLevelCommentCount),
    );
  }

  /// Loads more activity comments based on the current pagination state.
  ///
  /// If there are no more comments available, it returns an empty list.
  ///
  /// Optionally accepts a [limit] parameter to specify the maximum number of
  /// comments to return.
  Future<Result<List<CommentData>>> queryMoreComments({
    int? limit,
  }) async {
    // Build the query with the current pagination state (with next page token)
    final next = _stateNotifier.value.pagination?.next;

    // Early return if no more comments available
    if (next == null) return const Result.success([]);

    // Create a new query with the next page token
    final nextQuery = query.copyWith(
      limit: limit ?? query.limit,
      next: next,
      previous: null,
      // The server rejects idAround together with a page cursor.
      idAround: null,
      // The count is the same on every page, so only the first page asks
      // for it.
      includeTopLevelCommentCount: null,
    );

    return _queryComments(nextQuery);
  }

  // Internal method to query comments and update state.
  Future<Result<List<CommentData>>> _queryComments(
    ActivityCommentsQuery query,
  ) async {
    final result = await commentsRepository.getComments(query);

    result.onSuccess(
      (commentsData) => _stateNotifier.onQueryMoreComments(
        commentsData.page,
        sort: query.sort,
        topLevelCommentCount: commentsData.topLevelCommentCount,
      ),
    );

    return result.map((commentsData) => commentsData.page.items);
  }

  @override
  void dispose() {
    _eventsSubscription?.cancel();
    _stateNotifier.dispose();
    super.dispose();
  }
}
