import 'package:stream_feeds/stream_feeds.dart';

import 'package:stream_feeds_test/stream_feeds_test.dart';

void main() {
  const activityId = 'activity-1';
  const fid = FeedId(group: 'user', id: 'john');

  // ============================================================
  // FEATURE: Query Operations
  // ============================================================

  group('Activity - Query Operations', () {
    activityTest(
      'fetch activity and comments',
      build: (client) => client.activity(activityId: activityId, fid: fid),
      body: (tester) async {
        final expectEventEmitted = expectLater(
          tester.client.stateUpdateEvents,
          emits(isA<ActivityUpdated>()),
        );

        final result = await tester.get();

        expect(result, isA<Result<ActivityData>>());
        expect(result.getOrNull()?.id, activityId);

        // Verify the event is emitted
        await expectEventEmitted;
      },
      verify: (tester) => tester.verifyApi(
        (api) => api.getActivity(id: activityId),
      ),
    );

    activityTest(
      'get() loads the comments into state by default',
      build: (client) => client.activity(activityId: activityId, fid: fid),
      body: (tester) async {
        final result = await tester.get(
          modifyCommentsResponse: (response) => response.copyWith(
            comments: [
              createDefaultThreadedCommentResponse(
                id: 'comment-1',
                objectId: activityId,
                objectType: 'activity',
              ),
            ],
          ),
        );

        expect(result.isSuccess, isTrue);
        expect(tester.activityState.comments.map((c) => c.id), ['comment-1']);
      },
      verify: (tester) {
        tester.verifyApi((api) => api.getActivity(id: activityId));
        tester.verifyApi(
          (api) => api.getComments(
            objectId: activityId,
            objectType: 'activity',
            depth: 3,
          ),
        );
      },
    );

    activityTest(
      'get() returns the activity when loading the comments fails',
      build: (client) => client.activity(activityId: activityId, fid: fid),
      body: (tester) async {
        tester.mockApi(
          (api) => api.getActivity(id: activityId),
          result: GetActivityResponse(
            activity: createDefaultActivityResponse(
              id: activityId,
              feeds: [fid.rawValue],
            ),
            duration: '0ms',
          ),
        );
        tester.mockApiFailure(
          (api) => api.getComments(
            objectId: activityId,
            objectType: 'activity',
            depth: 3,
          ),
          error: const StreamNetworkException(message: 'Connection failed'),
        );

        final result = await tester.activity.get();

        expect(result.getOrNull()?.id, activityId);
        expect(tester.activityState.activity?.id, activityId);
        expect(tester.activityState.comments, isEmpty);
      },
    );

    activityTest(
      'get(includeComments: false) fetches only the activity',
      build: (client) => client.activity(activityId: activityId, fid: fid),
      body: (tester) async {
        final result = await tester.get(includeComments: false);

        expect(result.getOrNull()?.id, activityId);
        expect(tester.activityState.activity?.id, activityId);
        expect(tester.activityState.comments, isEmpty);
      },
      verify: (tester) {
        tester.verifyApi((api) => api.getActivity(id: activityId));
        tester.verifyNeverCalled(
          (api) => api.getComments(
            objectId: activityId,
            objectType: 'activity',
            depth: 3,
          ),
        );
      },
    );

    activityTest(
      'queryMoreComments - should load more comments',
      build: (client) => client.activity(activityId: activityId, fid: fid),
      setUp: (tester) => tester.get(
        modifyCommentsResponse: (response) => response.copyWith(
          next: 'next-cursor',
          comments: [
            createDefaultThreadedCommentResponse(
              id: 'comment-1',
              objectId: activityId,
              objectType: 'activity',
            ),
          ],
        ),
      ),
      body: (tester) async {
        // Initial state - has comment
        expect(tester.activityState.comments, hasLength(1));
        expect(tester.activityState.canLoadMoreComments, isTrue);

        tester.mockApi(
          (api) => api.getComments(
            next: 'next-cursor',
            objectId: activityId,
            objectType: 'activity',
            depth: 3,
          ),
          result: createDefaultCommentsResponse(
            comments: [
              createDefaultThreadedCommentResponse(
                id: 'comment-2',
                objectId: activityId,
                objectType: 'activity',
              ),
            ],
          ),
        );

        final result = await tester.activity.queryMoreComments();

        expect(result.isSuccess, isTrue);
        final comments = result.getOrNull();
        expect(comments, isNotNull);
        expect(comments, hasLength(1));

        // Verify state was updated
        expect(tester.activityState.comments, hasLength(2));
        expect(tester.activityState.canLoadMoreComments, isFalse);

        tester.verifyApi(
          (api) => api.getComments(
            next: 'next-cursor',
            objectId: activityId,
            objectType: 'activity',
            depth: 3,
          ),
        );
      },
    );

    activityTest(
      'getComment - should get specific comment by ID',
      build: (client) => client.activity(activityId: activityId, fid: fid),
      setUp: (tester) => tester.get(),
      body: (tester) async {
        const commentId = 'comment-1';

        tester.mockApi(
          (api) => api.getComment(id: commentId),
          result: GetCommentResponse(
            duration: DateTime.timestamp().toIso8601String(),
            comment: createDefaultCommentResponse(
              id: commentId,
              objectId: activityId,
              objectType: 'activity',
            ),
          ),
        );

        final expectEventEmitted = expectLater(
          tester.client.stateUpdateEvents,
          emits(isA<CommentUpdated>()),
        );

        final result = await tester.activity.getComment(commentId);

        expect(result.isSuccess, isTrue);
        final comment = result.getOrNull();
        expect(comment, isNotNull);
        expect(comment!.id, commentId);

        // Verify the event is emitted
        await expectEventEmitted;
      },
      verify: (tester) => tester.verifyApi(
        (api) => api.getComment(id: 'comment-1'),
      ),
    );

    activityTest(
      'getPoll - should get poll for activity',
      build: (client) => client.activity(activityId: activityId, fid: fid),
      setUp: (tester) => tester.get(
        modifyResponse: (response) => response.copyWith(
          poll: createDefaultPollResponse(),
        ),
      ),
      body: (tester) async {
        final pollId = tester.activityState.poll!.id;

        tester.mockApi(
          (api) => api.getPoll(pollId: pollId),
          result: PollResponse(
            poll: createDefaultPollResponse(id: pollId),
            duration: DateTime.timestamp().toIso8601String(),
          ),
        );

        final expectEventEmitted = expectLater(
          tester.client.stateUpdateEvents,
          emits(isA<PollUpdated>()),
        );

        final result = await tester.activity.getPoll();

        expect(result.isSuccess, isTrue);
        final poll = result.getOrNull();
        expect(poll, isNotNull);
        expect(poll!.id, pollId);

        // Verify the event is emitted
        await expectEventEmitted;
      },
      verify: (tester) {
        final pollId = tester.activityState.poll!.id;
        tester.verifyApi((api) => api.getPoll(pollId: pollId));
      },
    );

    activityTest(
      'getPollOption - should get poll option by ID',
      build: (client) => client.activity(activityId: activityId, fid: fid),
      setUp: (tester) => tester.get(
        modifyResponse: (response) => response.copyWith(
          poll: createDefaultPollResponse(
            options: [
              createDefaultPollOptionResponse(
                id: 'option-1',
                text: 'Option 1',
              ),
            ],
          ),
        ),
      ),
      body: (tester) async {
        const optionId = 'option-1';
        final pollId = tester.activityState.poll!.id;

        tester.mockApi(
          (api) => api.getPollOption(pollId: pollId, optionId: optionId),
          result: PollOptionResponse(
            duration: DateTime.timestamp().toIso8601String(),
            pollOption: createDefaultPollOptionResponse(
              id: optionId,
              text: 'Option 1',
            ),
          ),
        );

        final result = await tester.activity.getPollOption(optionId);

        expect(result.isSuccess, isTrue);
        final option = result.getOrNull();
        expect(option, isNotNull);
        expect(option!.id, optionId);
      },
      verify: (tester) {
        final pollId = tester.activityState.poll!.id;
        tester.verifyApi(
          (api) => api.getPollOption(pollId: pollId, optionId: 'option-1'),
        );
      },
    );
  });

  // ============================================================
  // FEATURE: Activity Methods
  // ============================================================

  group('Activity - Activity Methods', () {
    activityTest(
      'activityFeedback - should submit feedback via API',
      build: (client) => client.activity(activityId: activityId, fid: fid),
      setUp: (tester) => tester.mockApi(
        (api) => api.activityFeedback(
          activityId: activityId,
          activityFeedbackRequest: const ActivityFeedbackRequest(hide: true),
        ),
        result: createDefaultActivityFeedbackResponse(activityId: activityId),
      ),
      body: (tester) async {
        const activityFeedbackRequest = ActivityFeedbackRequest(hide: true);

        final result = await tester.activity.activityFeedback(
          activityFeedbackRequest: activityFeedbackRequest,
        );

        expect(result.isSuccess, isTrue);
      },
      verify: (tester) => tester.verifyApi(
        (api) => api.activityFeedback(
          activityId: activityId,
          activityFeedbackRequest: const ActivityFeedbackRequest(hide: true),
        ),
      ),
    );

    group('ActivityFeedbackEvent', () {
      activityTest(
        'ActivityFeedbackEvent - should mark activity hidden',
        build: (client) => client.activity(activityId: activityId, fid: fid),
        setUp: (tester) => tester.get(
          modifyResponse: (response) => response.copyWith(hidden: false),
        ),
        body: (tester) async {
          expect(tester.activityState.activity?.hidden, false);

          await tester.emitEvent(
            ActivityFeedbackEvent(
              type: EventTypes.activityFeedback,
              createdAt: DateTime.timestamp(),
              custom: const {},
              activityFeedback: ActivityFeedbackEventPayload(
                activityId: activityId,
                action: ActivityFeedbackEventPayloadAction.hide,
                createdAt: DateTime.timestamp(),
                updatedAt: DateTime.timestamp(),
                user: createDefaultUserResponse(id: 'luke_skywalker'),
                value: 'true',
              ),
            ),
          );

          expect(tester.activityState.activity?.hidden, true);
        },
      );

      activityTest(
        'ActivityFeedbackEvent - should mark activity unhidden',
        build: (client) => client.activity(activityId: activityId, fid: fid),
        setUp: (tester) => tester.get(
          modifyResponse: (response) => response.copyWith(hidden: true),
        ),
        body: (tester) async {
          expect(tester.activityState.activity?.hidden, true);

          await tester.emitEvent(
            ActivityFeedbackEvent(
              type: EventTypes.activityFeedback,
              createdAt: DateTime.timestamp(),
              custom: const {},
              activityFeedback: ActivityFeedbackEventPayload(
                activityId: activityId,
                action: ActivityFeedbackEventPayloadAction.hide,
                createdAt: DateTime.timestamp(),
                updatedAt: DateTime.timestamp(),
                user: createDefaultUserResponse(id: 'luke_skywalker'),
                value: 'false',
              ),
            ),
          );

          expect(tester.activityState.activity?.hidden, false);
        },
      );
    });

    group('Activity Events', () {
      activityTest(
        'ActivityUpdatedEvent - should update activity',
        build: (client) => client.activity(activityId: activityId, fid: fid),
        setUp: (tester) => tester.get(),
        body: (tester) async {
          final activity = tester.activityState.activity;
          expect(activity, isNotNull);
          expect(activity!.type, 'post');

          await tester.emitEvent(
            ActivityUpdatedEvent(
              type: EventTypes.activityUpdated,
              createdAt: DateTime.timestamp(),
              custom: const {},
              fid: fid.rawValue,
              activity: createDefaultActivityResponse(
                id: activityId,
                type: 'share',
              ),
            ),
          );

          final updatedActivity = tester.activityState.activity;
          expect(updatedActivity, isNotNull);
          expect(updatedActivity!.type, 'share');
        },
      );

      activityTest(
        'ActivityDeletedEvent - should delete activity',
        build: (client) => client.activity(activityId: activityId, fid: fid),
        setUp: (tester) => tester.get(
          modifyCommentsResponse: (response) => response.copyWith(
            comments: [
              createDefaultThreadedCommentResponse(
                id: 'comment-1',
                objectId: activityId,
                objectType: 'activity',
              ),
            ],
          ),
        ),
        body: (tester) async {
          final activity = tester.activityState.activity;
          expect(activity, isNotNull);
          expect(tester.activityState.comments, hasLength(1));

          await tester.emitEvent(
            ActivityDeletedEvent(
              type: EventTypes.activityDeleted,
              createdAt: DateTime.timestamp(),
              custom: const {},
              fid: fid.rawValue,
              activity: createDefaultActivityResponse(id: activityId),
            ),
          );

          final deletedActivity = tester.activityState.activity;
          expect(deletedActivity, isNull);
          expect(tester.activityState.comments, isEmpty);
        },
      );

      activityTest(
        'ActivityDeletedEvent - should not delete activity for different activity',
        build: (client) => client.activity(activityId: activityId, fid: fid),
        setUp: (tester) => tester.get(),
        body: (tester) async {
          final activity = tester.activityState.activity;
          expect(activity, isNotNull);

          await tester.emitEvent(
            ActivityDeletedEvent(
              type: EventTypes.activityDeleted,
              createdAt: DateTime.timestamp(),
              custom: const {},
              fid: fid.rawValue,
              activity: createDefaultActivityResponse(id: 'different-activity'),
            ),
          );

          final updatedActivity = tester.activityState.activity;
          expect(updatedActivity, isNotNull);
          expect(updatedActivity!.id, activityId);
        },
      );
    });

    activityTest(
      'pin - should pin activity via API',
      build: (client) => client.activity(activityId: activityId, fid: fid),
      setUp: (tester) => tester.get(),
      body: (tester) async {
        tester.mockApi(
          (api) => api.pinActivity(
            activityId: activityId,
            feedGroupId: fid.group,
            feedId: fid.id,
          ),
          result: PinActivityResponse(
            activity: createDefaultActivityResponse(id: activityId),
            createdAt: DateTime.timestamp(),
            duration: DateTime.timestamp().toIso8601String(),
            feed: fid.rawValue,
            userId: 'user-id',
          ),
        );

        final expectEventEmitted = expectLater(
          tester.client.stateUpdateEvents,
          emits(isA<ActivityUpdated>()),
        );

        final result = await tester.activity.pin();

        expect(result.isSuccess, isTrue);

        // Verify the event is emitted
        await expectEventEmitted;
      },
      verify: (tester) => tester.verifyApi(
        (api) => api.pinActivity(
          activityId: activityId,
          feedGroupId: fid.group,
          feedId: fid.id,
        ),
      ),
    );

    activityTest(
      'unpin - should unpin activity via API',
      build: (client) => client.activity(activityId: activityId, fid: fid),
      setUp: (tester) => tester.get(),
      body: (tester) async {
        tester.mockApi(
          (api) => api.unpinActivity(
            activityId: activityId,
            feedGroupId: fid.group,
            feedId: fid.id,
          ),
          result: UnpinActivityResponse(
            activity: createDefaultActivityResponse(id: activityId),
            duration: DateTime.timestamp().toIso8601String(),
            feed: fid.rawValue,
            userId: 'user-id',
          ),
        );

        final expectEventEmitted = expectLater(
          tester.client.stateUpdateEvents,
          emits(isA<ActivityUpdated>()),
        );

        final result = await tester.activity.unpin();

        expect(result.isSuccess, isTrue);

        // Verify the event is emitted
        await expectEventEmitted;
      },
      verify: (tester) => tester.verifyApi(
        (api) => api.unpinActivity(
          activityId: activityId,
          feedGroupId: fid.group,
          feedId: fid.id,
        ),
      ),
    );
  });

  // ============================================================
  // FEATURE: Comments
  // ============================================================

  group('Activity - Comments', () {
    const commentId = 'comment-test-1';
    const userId = 'luke_skywalker';

    activityTest(
      'addComment - should add comment to activity via API',
      build: (client) => client.activity(activityId: activityId, fid: fid),
      setUp: (tester) => tester.get(),
      body: (tester) async {
        // Mock API call that will be used
        tester.mockApi(
          (api) => api.addComment(
            addCommentRequest: const AddCommentRequest(
              comment: 'Test comment',
              objectId: 'activity-1',
              objectType: 'activity',
            ),
          ),
          result: createDefaultAddCommentResponse(
            commentId: commentId,
            objectId: activityId,
            userId: userId,
            text: 'Test comment',
          ),
        );

        // Initial state - no comments
        expect(tester.activityState.comments, isEmpty);

        final expectEventEmitted = expectLater(
          tester.client.stateUpdateEvents,
          emits(isA<CommentAdded>()),
        );

        // Add comment
        final result = await tester.activity.addComment(
          request: const ActivityAddCommentRequest(
            activityId: activityId,
            comment: 'Test comment',
          ),
        );

        expect(result.isSuccess, isTrue);
        final comment = result.getOrNull();
        expect(comment, isNotNull);
        expect(comment!.id, commentId);
        expect(comment.text, 'Test comment');
        expect(comment.user.id, userId);

        // Verify the event is emitted
        await expectEventEmitted;
      },
      verify: (tester) => tester.verifyApi(
        (api) => api.addComment(
          addCommentRequest: const AddCommentRequest(
            comment: 'Test comment',
            objectId: 'activity-1',
            objectType: 'activity',
          ),
        ),
      ),
    );

    activityTest(
      'addComment - should handle both API call and event together',
      build: (client) => client.activity(activityId: activityId, fid: fid),
      setUp: (tester) => tester.get(),
      body: (tester) async {
        // Initial state - no comments
        expect(tester.activityState.comments, isEmpty);

        // Mock API call that will be used
        tester.mockApi(
          (api) => api.addComment(
            addCommentRequest: const AddCommentRequest(
              comment: 'Test comment',
              objectId: 'activity-1',
              objectType: 'activity',
            ),
          ),
          result: createDefaultAddCommentResponse(
            commentId: commentId,
            objectId: activityId,
            userId: userId,
            text: 'Test comment',
          ),
        );

        // Add comment via API
        final result = await tester.activity.addComment(
          request: const ActivityAddCommentRequest(
            activityId: activityId,
            comment: 'Test comment',
          ),
        );
        expect(result.isSuccess, isTrue);

        // Also emit event (simulating real-time update)
        await tester.emitEvent(
          CommentAddedEvent(
            type: EventTypes.commentAdded,
            createdAt: DateTime.timestamp(),
            custom: const {},
            fid: fid.rawValue,
            activity: createDefaultActivityResponse(id: activityId),
            comment: createDefaultCommentResponse(
              id: commentId,
              objectId: activityId,
              objectType: 'activity',
              text: 'Test comment',
              userId: userId,
            ),
          ),
        );

        // Verify state has comment (should not duplicate)
        expect(tester.activityState.comments, hasLength(1));
        expect(tester.activityState.comments.first.id, commentId);
      },
    );

    activityTest(
      'deleteComment - should delete comment via API',
      build: (client) => client.activity(activityId: activityId, fid: fid),
      setUp: (tester) => tester.get(
        modifyCommentsResponse: (response) => response.copyWith(
          comments: [
            createDefaultThreadedCommentResponse(
              id: commentId,
              objectId: activityId,
              objectType: 'activity',
              text: 'Test comment',
              userId: userId,
            ),
          ],
        ),
      ),
      body: (tester) async {
        // Mock API call that will be used
        tester.mockApi(
          (api) => api.deleteComment(
            id: commentId,
          ),
          result: createDefaultDeleteCommentResponse(
            commentId: commentId,
            activityId: activityId,
            objectId: activityId,
            userId: userId,
          ),
        );

        final expectEventsEmitted = expectLater(
          tester.client.stateUpdateEvents,
          emitsInOrder([isA<CommentDeleted>(), isA<ActivityUpdated>()]),
        );

        // Delete comment
        final result = await tester.activity.deleteComment(commentId);

        expect(result.isSuccess, isTrue);

        // Verify the event is emitted
        await expectEventsEmitted;
      },
      verify: (tester) => tester.verifyApi(
        (api) => api.deleteComment(
          id: commentId,
        ),
      ),
    );

    activityTest(
      'deleteComment - should pass deleteNotificationActivity to API',
      build: (client) => client.activity(activityId: activityId, fid: fid),
      setUp: (tester) => tester.get(
        modifyCommentsResponse: (response) => response.copyWith(
          comments: [
            createDefaultThreadedCommentResponse(
              id: commentId,
              objectId: activityId,
              objectType: 'activity',
              text: 'Test comment',
              userId: userId,
            ),
          ],
        ),
      ),
      body: (tester) async {
        tester.mockApi(
          (api) => api.deleteComment(
            id: commentId,
            deleteNotificationActivity: true,
          ),
          result: createDefaultDeleteCommentResponse(
            commentId: commentId,
            activityId: activityId,
            objectId: activityId,
            userId: userId,
          ),
        );

        final result = await tester.activity.deleteComment(
          commentId,
          deleteNotificationActivity: true,
        );

        expect(result.isSuccess, isTrue);
      },
      verify: (tester) => tester.verifyApi(
        (api) => api.deleteComment(
          id: commentId,
          deleteNotificationActivity: true,
        ),
      ),
    );

    activityTest(
      'updateComment - should update comment via API',
      build: (client) => client.activity(activityId: activityId, fid: fid),
      setUp: (tester) => tester.get(
        modifyCommentsResponse: (response) => response.copyWith(
          comments: [
            createDefaultThreadedCommentResponse(
              id: commentId,
              objectId: activityId,
              objectType: 'activity',
              text: 'Original comment',
              userId: userId,
            ),
          ],
        ),
      ),
      body: (tester) async {
        // Mock API call that will be used
        tester.mockApi(
          (api) => api.updateComment(
            id: commentId,
            updateCommentRequest: const UpdateCommentRequest(comment: 'Updated comment'),
          ),
          result: createDefaultUpdateCommentResponse(
            commentId: commentId,
            objectId: activityId,
            text: 'Updated comment',
            userId: userId,
          ),
        );

        final expectEventEmitted = expectLater(
          tester.client.stateUpdateEvents,
          emits(isA<CommentUpdated>()),
        );

        // Update comment
        final result = await tester.activity.updateComment(
          commentId,
          const ActivityUpdateCommentRequest(
            comment: 'Updated comment',
          ),
        );

        expect(result.isSuccess, isTrue);
        final updatedComment = result.getOrNull();
        expect(updatedComment, isNotNull);
        expect(updatedComment!.text, 'Updated comment');

        // Verify the event is emitted
        await expectEventEmitted;
      },
      verify: (tester) => tester.verifyApi(
        (api) => api.updateComment(
          id: commentId,
          updateCommentRequest: const UpdateCommentRequest(comment: 'Updated comment'),
        ),
      ),
    );

    activityTest(
      'updateComment - should pass skipEnrichUrl to API',
      build: (client) => client.activity(activityId: activityId, fid: fid),
      setUp: (tester) => tester.get(
        modifyCommentsResponse: (response) => response.copyWith(
          comments: [
            createDefaultThreadedCommentResponse(
              id: commentId,
              objectId: activityId,
              objectType: 'activity',
              text: 'Original comment',
              userId: userId,
            ),
          ],
        ),
      ),
      body: (tester) async {
        tester.mockApi(
          (api) => api.updateComment(
            id: commentId,
            updateCommentRequest: const UpdateCommentRequest(
              comment: 'https://getstream.io',
              skipEnrichUrl: true,
            ),
          ),
          result: createDefaultUpdateCommentResponse(
            commentId: commentId,
            objectId: activityId,
            text: 'https://getstream.io',
            userId: userId,
          ),
        );

        final result = await tester.activity.updateComment(
          commentId,
          const ActivityUpdateCommentRequest(
            comment: 'https://getstream.io',
            skipEnrichUrl: true,
          ),
        );

        expect(result.isSuccess, isTrue);
      },
      verify: (tester) => tester.verifyApi(
        (api) => api.updateComment(
          id: commentId,
          updateCommentRequest: const UpdateCommentRequest(
            comment: 'https://getstream.io',
            skipEnrichUrl: true,
          ),
        ),
      ),
    );

    activityTest(
      'addCommentsBatch - should add multiple comments via API',
      build: (client) => client.activity(activityId: activityId, fid: fid),
      setUp: (tester) => tester.get(),
      body: (tester) async {
        const commentId1 = 'comment-1';
        const commentId2 = 'comment-2';

        tester.mockApi(
          (api) => api.addCommentsBatch(
            addCommentsBatchRequest: const AddCommentsBatchRequest(
              comments: [
                AddCommentRequest(
                  comment: 'First comment',
                  objectId: 'activity-1',
                  objectType: 'activity',
                ),
                AddCommentRequest(
                  comment: 'Second comment',
                  objectId: 'activity-1',
                  objectType: 'activity',
                ),
              ],
            ),
          ),
          result: AddCommentsBatchResponse(
            duration: DateTime.timestamp().toIso8601String(),
            comments: [
              createDefaultCommentResponse(
                id: commentId1,
                objectId: activityId,
                objectType: 'activity',
                userId: userId,
                text: 'First comment',
              ),
              createDefaultCommentResponse(
                id: commentId2,
                objectId: activityId,
                objectType: 'activity',
                userId: userId,
                text: 'Second comment',
              ),
            ],
          ),
        );

        final expectEventsEmitted = expectLater(
          tester.client.stateUpdateEvents,
          emitsInOrder([isA<CommentAdded>(), isA<CommentAdded>()]),
        );

        final result = await tester.activity.addCommentsBatch([
          const ActivityAddCommentRequest(
            activityId: activityId,
            comment: 'First comment',
          ),
          const ActivityAddCommentRequest(
            activityId: activityId,
            comment: 'Second comment',
          ),
        ]);

        expect(result.isSuccess, isTrue);
        final comments = result.getOrNull();
        expect(comments, isNotNull);
        expect(comments, hasLength(2));
        expect(comments!.first.id, commentId1);
        expect(comments.last.id, commentId2);

        // Verify the event is emitted
        await expectEventsEmitted;
      },
      verify: (tester) => tester.verifyApi(
        (api) => api.addCommentsBatch(
          addCommentsBatchRequest: const AddCommentsBatchRequest(
            comments: [
              AddCommentRequest(
                comment: 'First comment',
                objectId: 'activity-1',
                objectType: 'activity',
              ),
              AddCommentRequest(
                comment: 'Second comment',
                objectId: 'activity-1',
                objectType: 'activity',
              ),
            ],
          ),
        ),
      ),
    );
  });

  // ============================================================
  // FEATURE: Comment Reactions
  // ============================================================

  group('Activity - Comment Reactions', () {
    const commentId = 'comment-test-1';
    const userId = 'luke_skywalker';
    const reactionType = 'heart';

    activityTest(
      'addCommentReaction - should add reaction to comment via API',
      build: (client) => client.activity(activityId: activityId, fid: fid),
      setUp: (tester) => tester.get(
        modifyCommentsResponse: (response) => response.copyWith(
          comments: [
            createDefaultThreadedCommentResponse(
              id: commentId,
              objectId: activityId,
              objectType: 'activity',
              text: 'Test comment',
              userId: userId,
            ),
          ],
        ),
      ),
      body: (tester) async {
        // Mock API call that will be used
        tester.mockApi(
          (api) => api.addCommentReaction(
            id: commentId,
            addCommentReactionRequest: const AddCommentReactionRequest(type: 'heart'),
          ),
          result: createDefaultAddCommentReactionResponse(
            commentId: commentId,
            objectId: activityId,
            userId: userId,
            reactionType: reactionType,
          ),
        );

        final expectEventEmitted = expectLater(
          tester.client.stateUpdateEvents,
          emits(isA<CommentReactionUpserted>()),
        );

        // Add reaction
        final result = await tester.activity.addCommentReaction(
          commentId: commentId,
          request: const AddCommentReactionRequest(type: reactionType),
        );

        expect(result.isSuccess, isTrue);
        final reaction = result.getOrNull();
        expect(reaction, isNotNull);
        expect(reaction!.type, reactionType);
        expect(reaction.user.id, userId);

        // Verify the event is emitted
        await expectEventEmitted;
      },
      verify: (tester) => tester.verifyApi(
        (api) => api.addCommentReaction(
          id: commentId,
          addCommentReactionRequest: const AddCommentReactionRequest(type: 'heart'),
        ),
      ),
    );

    activityTest(
      'addCommentReaction - should handle both API call and event together',
      build: (client) => client.activity(activityId: activityId, fid: fid),
      setUp: (tester) => tester.get(
        modifyCommentsResponse: (response) => response.copyWith(
          comments: [
            createDefaultThreadedCommentResponse(
              id: commentId,
              objectId: activityId,
              objectType: 'activity',
              text: 'Test comment',
              userId: userId,
            ),
          ],
        ),
      ),
      body: (tester) async {
        // Initial state - comment has no reactions
        final initialComment = tester.activityState.comments.first;
        expect(initialComment.ownReactions, isEmpty);

        // Mock API call that will be used
        tester.mockApi(
          (api) => api.addCommentReaction(
            id: commentId,
            addCommentReactionRequest: const AddCommentReactionRequest(type: 'heart'),
          ),
          result: createDefaultAddCommentReactionResponse(
            commentId: commentId,
            objectId: activityId,
            userId: userId,
            reactionType: reactionType,
          ),
        );

        // Add reaction via API
        final result = await tester.activity.addCommentReaction(
          commentId: commentId,
          request: const AddCommentReactionRequest(type: reactionType),
        );
        expect(result.isSuccess, isTrue);

        // Also emit event (simulating real-time update)
        await tester.emitEvent(
          CommentReactionAddedEvent(
            type: EventTypes.commentReactionAdded,
            createdAt: DateTime.timestamp(),
            custom: const {},
            fid: fid.rawValue,
            activity: createDefaultActivityResponse(id: activityId),
            comment: createDefaultCommentResponse(
              id: commentId,
              objectId: activityId,
              objectType: 'activity',
              userId: userId,
            ),
            reaction: createDefaultReactionResponse(
              reactionType: reactionType,
              userId: userId,
              activityId: activityId,
              commentId: commentId,
            ),
          ),
        );

        // Verify state has reaction (should not duplicate)
        final updatedComment = tester.activityState.comments.first;
        expect(updatedComment.ownReactions, hasLength(1));
        expect(updatedComment.ownReactions.first.type, reactionType);
      },
    );

    activityTest(
      'deleteCommentReaction - should delete reaction from comment via API',
      build: (client) => client.activity(activityId: activityId, fid: fid),
      setUp: (tester) => tester.get(
        modifyCommentsResponse: (response) => response.copyWith(
          comments: [
            createDefaultThreadedCommentResponse(
              id: commentId,
              objectId: activityId,
              objectType: 'activity',
              text: 'Test comment',
              userId: userId,
              ownReactions: [
                createDefaultReactionResponse(
                  reactionType: reactionType,
                  userId: userId,
                  activityId: activityId,
                  commentId: commentId,
                ),
              ],
            ),
          ],
        ),
      ),
      body: (tester) async {
        // Mock API call that will be used
        tester.mockApi(
          (api) => api.deleteCommentReaction(
            id: commentId,
            type: reactionType,
          ),
          result: createDefaultDeleteCommentReactionResponse(
            commentId: commentId,
            objectId: activityId,
            userId: userId,
            reactionType: reactionType,
          ),
        );

        final expectEventEmitted = expectLater(
          tester.client.stateUpdateEvents,
          emits(isA<CommentReactionDeleted>()),
        );

        // Delete reaction
        final result = await tester.activity.deleteCommentReaction(
          commentId,
          reactionType,
        );

        expect(result.isSuccess, isTrue);

        // Verify the event is emitted
        await expectEventEmitted;
      },
      verify: (tester) => tester.verifyApi(
        (api) => api.deleteCommentReaction(
          id: commentId,
          type: reactionType,
        ),
      ),
    );

    activityTest(
      'deleteCommentReaction - should pass deleteNotificationActivity to API',
      build: (client) => client.activity(activityId: activityId, fid: fid),
      setUp: (tester) => tester.get(
        modifyCommentsResponse: (response) => response.copyWith(
          comments: [
            createDefaultThreadedCommentResponse(
              id: commentId,
              objectId: activityId,
              objectType: 'activity',
              text: 'Test comment',
              userId: userId,
              ownReactions: [
                createDefaultReactionResponse(
                  reactionType: reactionType,
                  userId: userId,
                  activityId: activityId,
                  commentId: commentId,
                ),
              ],
            ),
          ],
        ),
      ),
      body: (tester) async {
        tester.mockApi(
          (api) => api.deleteCommentReaction(
            id: commentId,
            type: reactionType,
            deleteNotificationActivity: true,
          ),
          result: createDefaultDeleteCommentReactionResponse(
            commentId: commentId,
            objectId: activityId,
            userId: userId,
            reactionType: reactionType,
          ),
        );

        final result = await tester.activity.deleteCommentReaction(
          commentId,
          reactionType,
          deleteNotificationActivity: true,
        );

        expect(result.isSuccess, isTrue);
      },
      verify: (tester) => tester.verifyApi(
        (api) => api.deleteCommentReaction(
          id: commentId,
          type: reactionType,
          deleteNotificationActivity: true,
        ),
      ),
    );
  });

  // ============================================================
  // FEATURE: Activity Reactions
  // ============================================================

  group('Activity - Reactions', () {
    const currentUser = User(id: 'test_user');

    group('Activity Reactions', () {
      activityTest(
        'ActivityReactionAddedEvent - should add reaction to activity',
        user: currentUser,
        build: (client) => client.activity(activityId: activityId, fid: fid),
        setUp: (tester) => tester.get(),
        body: (tester) async {
          final activity = tester.activityState.activity;
          expect(activity, isNotNull);
          expect(activity!.ownReactions, isEmpty);

          await tester.emitEvent(
            ActivityReactionAddedEvent(
              type: EventTypes.activityReactionAdded,
              createdAt: DateTime.timestamp(),
              custom: const {},
              fid: fid.rawValue,
              activity: createDefaultActivityResponse(id: activityId),
              reaction: createDefaultReactionResponse(
                reactionType: 'love',
                userId: currentUser.id,
                activityId: activityId,
              ),
            ),
          );

          final updatedActivity = tester.activityState.activity;
          expect(updatedActivity, isNotNull);
          expect(updatedActivity!.ownReactions, hasLength(1));

          expect(updatedActivity.ownReactions.first.type, 'love');
        },
      );

      activityTest(
        'ActivityReactionUpdatedEvent - should replace user reaction',
        user: currentUser,
        build: (client) => client.activity(activityId: activityId, fid: fid),
        setUp: (tester) => tester.get(
          modifyResponse: (response) => response.copyWith(
            ownReactions: [
              createDefaultReactionResponse(
                reactionType: 'wow',
                userId: currentUser.id,
                activityId: activityId,
              ),
            ],
          ),
        ),
        body: (tester) async {
          // Initial state - has 'wow' reaction
          final activity = tester.activityState.activity;
          expect(activity, isNotNull);
          expect(activity!.ownReactions, hasLength(1));
          expect(activity.ownReactions.first.type, 'wow');

          // Emit ActivityReactionUpdatedEvent - replaces 'wow' with 'fire'
          await tester.emitEvent(
            ActivityReactionUpdatedEvent(
              type: EventTypes.activityReactionUpdated,
              createdAt: DateTime.timestamp(),
              custom: const {},
              fid: fid.rawValue,
              activity: createDefaultActivityResponse(
                id: activityId,
                latestReactions: [
                  createDefaultReactionResponse(
                    reactionType: 'fire',
                    userId: currentUser.id,
                    activityId: activityId,
                  ),
                ],
              ),
              reaction: createDefaultReactionResponse(
                reactionType: 'fire',
                userId: currentUser.id,
                activityId: activityId,
              ),
            ),
          );

          // Verify 'wow' was replaced with 'fire'
          final updatedActivity = tester.activityState.activity;
          expect(updatedActivity, isNotNull);
          expect(updatedActivity!.ownReactions, hasLength(1));
          expect(updatedActivity.ownReactions.first.type, 'fire');
        },
      );

      activityTest(
        'ActivityReactionDeletedEvent - should remove reaction from activity',
        user: currentUser,
        build: (client) => client.activity(activityId: activityId, fid: fid),
        setUp: (tester) => tester.get(
          modifyResponse: (response) => response.copyWith(
            ownReactions: [
              createDefaultReactionResponse(
                reactionType: 'love',
                userId: currentUser.id,
                activityId: activityId,
              ),
            ],
          ),
        ),
        body: (tester) async {
          // Initial state - has 'love' reaction
          final activity = tester.activityState.activity;
          expect(activity, isNotNull);
          expect(activity!.ownReactions, hasLength(1));
          expect(activity.ownReactions.first.type, 'love');

          // Emit ActivityReactionDeletedEvent
          await tester.emitEvent(
            ActivityReactionDeletedEvent(
              type: EventTypes.activityReactionDeleted,
              createdAt: DateTime.timestamp(),
              custom: const {},
              fid: fid.rawValue,
              activity: createDefaultActivityResponse(id: activityId),
              reaction: createDefaultReactionResponse(
                reactionType: 'love',
                userId: currentUser.id,
                activityId: activityId,
              ),
            ),
          );

          // Verify reaction was removed
          final updatedActivity = tester.activityState.activity;
          expect(updatedActivity, isNotNull);
          expect(updatedActivity!.ownReactions, isEmpty);
        },
      );

      activityTest(
        'ActivityReactionAddedEvent - should not add reaction for different activity',
        user: currentUser,
        build: (client) => client.activity(activityId: activityId, fid: fid),
        setUp: (tester) => tester.get(),
        body: (tester) async {
          final activity = tester.activityState.activity;
          expect(activity, isNotNull);
          expect(activity!.ownReactions, isEmpty);

          await tester.emitEvent(
            ActivityReactionAddedEvent(
              type: EventTypes.activityReactionAdded,
              createdAt: DateTime.timestamp(),
              custom: const {},
              fid: fid.rawValue,
              activity: createDefaultActivityResponse(id: 'different-activity'),
              reaction: createDefaultReactionResponse(
                reactionType: 'love',
                userId: currentUser.id,
                activityId: 'different-activity',
              ),
            ),
          );

          final updatedActivity = tester.activityState.activity;
          expect(updatedActivity, isNotNull);
          expect(updatedActivity!.ownReactions, isEmpty);
        },
      );
    });
  });

  // ============================================================
  // FEATURE: Bookmarks
  // ============================================================

  group('Activity - Bookmarks', () {
    const currentUser = User(id: 'test_user');

    group('Activity Bookmarks', () {
      activityTest(
        'BookmarkAddedEvent - should add bookmark to activity',
        user: currentUser,
        build: (client) => client.activity(activityId: activityId, fid: fid),
        setUp: (tester) => tester.get(),
        body: (tester) async {
          final activity = tester.activityState.activity;
          expect(activity, isNotNull);
          expect(activity!.ownBookmarks, isEmpty);

          await tester.emitEvent(
            BookmarkAddedEvent(
              type: EventTypes.bookmarkAdded,
              createdAt: DateTime.timestamp(),
              custom: const {},
              bookmark: createDefaultBookmarkResponse(
                activityId: activityId,
                userId: currentUser.id,
              ),
            ),
          );

          final updatedActivity = tester.activityState.activity;
          expect(updatedActivity, isNotNull);
          expect(updatedActivity!.ownBookmarks, hasLength(1));
        },
      );

      activityTest(
        'BookmarkUpdatedEvent - should update bookmark on activity',
        user: currentUser,
        build: (client) => client.activity(activityId: activityId, fid: fid),
        setUp: (tester) => tester.get(),
        body: (tester) async {
          final activity = tester.activityState.activity;
          expect(activity, isNotNull);

          final existingBookmark = createDefaultBookmarkResponse(
            activityId: activityId,
            userId: currentUser.id,
          );

          // First add a bookmark
          await tester.emitEvent(
            BookmarkAddedEvent(
              type: EventTypes.bookmarkAdded,
              createdAt: DateTime.timestamp(),
              custom: const {},
              bookmark: existingBookmark,
            ),
          );

          // Then update it
          final updatedBookmark = existingBookmark.copyWith(
            custom: const {'updated': true},
          );

          await tester.emitEvent(
            BookmarkUpdatedEvent(
              type: EventTypes.bookmarkUpdated,
              createdAt: DateTime.timestamp(),
              custom: const {},
              bookmark: updatedBookmark,
            ),
          );

          final updatedActivity = tester.activityState.activity;
          expect(updatedActivity, isNotNull);
          expect(updatedActivity!.ownBookmarks, hasLength(1));

          final bookmarkModel = updatedBookmark.toModel();
          final foundBookmark = updatedActivity.ownBookmarks.firstWhere(
            (b) => b.id == bookmarkModel.id,
          );
          expect(foundBookmark.custom?['updated'], isTrue);
        },
      );

      activityTest(
        'BookmarkDeletedEvent - should remove bookmark from activity',
        user: currentUser,
        build: (client) => client.activity(activityId: activityId, fid: fid),
        setUp: (tester) => tester.get(),
        body: (tester) async {
          final activity = tester.activityState.activity;
          expect(activity, isNotNull);

          final bookmark = createDefaultBookmarkResponse(
            activityId: activityId,
            userId: currentUser.id,
          );

          // First add a bookmark
          await tester.emitEvent(
            BookmarkAddedEvent(
              type: EventTypes.bookmarkAdded,
              createdAt: DateTime.timestamp(),
              custom: const {},
              bookmark: bookmark,
            ),
          );

          // Verify bookmark was added
          var updatedActivity = tester.activityState.activity;
          expect(updatedActivity, isNotNull);
          expect(updatedActivity!.ownBookmarks, hasLength(1));

          // Then remove it
          await tester.emitEvent(
            BookmarkDeletedEvent(
              type: EventTypes.bookmarkDeleted,
              createdAt: DateTime.timestamp(),
              custom: const {},
              bookmark: bookmark,
            ),
          );

          updatedActivity = tester.activityState.activity;
          expect(updatedActivity, isNotNull);
          expect(updatedActivity!.ownBookmarks, isEmpty);
        },
      );

      activityTest(
        'BookmarkAddedEvent - should not add bookmark for different activity',
        user: currentUser,
        build: (client) => client.activity(activityId: activityId, fid: fid),
        setUp: (tester) => tester.get(),
        body: (tester) async {
          final activity = tester.activityState.activity;
          expect(activity, isNotNull);
          expect(activity!.ownBookmarks, isEmpty);

          await tester.emitEvent(
            BookmarkAddedEvent(
              type: EventTypes.bookmarkAdded,
              createdAt: DateTime.timestamp(),
              custom: const {},
              bookmark: createDefaultBookmarkResponse(
                activityId: 'different-activity',
                userId: currentUser.id,
              ),
            ),
          );

          final updatedActivity = tester.activityState.activity;
          expect(updatedActivity, isNotNull);
          expect(updatedActivity!.ownBookmarks, isEmpty);
        },
      );
    });
  });

  // ============================================================
  // FEATURE: Polls
  // ============================================================

  group('Activity - Polls', () {
    activityTest(
      'closePoll - should close poll via API',
      build: (client) => client.activity(activityId: activityId, fid: fid),
      setUp: (tester) => tester.get(
        modifyResponse: (response) => response.copyWith(
          poll: createDefaultPollResponse(),
        ),
      ),
      body: (tester) async {
        final pollId = tester.activityState.poll!.id;

        tester.mockApi(
          (api) => api.updatePollPartial(
            pollId: pollId,
            updatePollPartialRequest: const UpdatePollPartialRequest(
              set: {'is_closed': true},
            ),
          ),
          result: PollResponse(
            poll: createDefaultPollResponse(
              id: pollId,
            ).copyWith(isClosed: true),
            duration: DateTime.timestamp().toIso8601String(),
          ),
        );

        final result = await tester.activity.closePoll();

        expect(result.isSuccess, isTrue);
        final poll = result.getOrNull();
        expect(poll, isNotNull);
        expect(poll!.isClosed, isTrue);
      },
      verify: (tester) {
        final pollId = tester.activityState.poll!.id;
        tester.verifyApi(
          (api) => api.updatePollPartial(
            pollId: pollId,
            updatePollPartialRequest: const UpdatePollPartialRequest(
              set: {'is_closed': true},
            ),
          ),
        );
      },
    );

    activityTest(
      'deletePoll - should delete poll via API',
      build: (client) => client.activity(activityId: activityId, fid: fid),
      setUp: (tester) => tester.get(
        modifyResponse: (response) => response.copyWith(
          poll: createDefaultPollResponse(),
        ),
      ),
      body: (tester) async {
        final pollId = tester.activityState.poll!.id;

        tester.mockApi(
          (api) => api.deletePoll(pollId: pollId),
          result: DurationResponse(
            duration: DateTime.timestamp().toIso8601String(),
          ),
        );

        final result = await tester.activity.deletePoll();

        expect(result.isSuccess, isTrue);
      },
      verify: (tester) {
        final pollId = tester.activityState.poll!.id;
        tester.verifyApi((api) => api.deletePoll(pollId: pollId));
      },
    );

    activityTest(
      'updatePollPartial - should update poll partially via API',
      build: (client) => client.activity(activityId: activityId, fid: fid),
      setUp: (tester) => tester.get(
        modifyResponse: (response) => response.copyWith(
          poll: createDefaultPollResponse(),
        ),
      ),
      body: (tester) async {
        final pollId = tester.activityState.poll!.id;

        tester.mockApi(
          (api) => api.updatePollPartial(
            pollId: pollId,
            updatePollPartialRequest: const UpdatePollPartialRequest(
              set: {'name': 'Updated Poll Name'},
            ),
          ),
          result: PollResponse(
            poll: createDefaultPollResponse(
              id: pollId,
            ).copyWith(name: 'Updated Poll Name'),
            duration: DateTime.timestamp().toIso8601String(),
          ),
        );

        final expectEventEmitted = expectLater(
          tester.client.stateUpdateEvents,
          emits(isA<PollUpdated>()),
        );

        final result = await tester.activity.updatePollPartial(
          const UpdatePollPartialRequest(set: {'name': 'Updated Poll Name'}),
        );

        expect(result.isSuccess, isTrue);
        final poll = result.getOrNull();
        expect(poll, isNotNull);
        expect(poll!.name, 'Updated Poll Name');

        // Verify the event is emitted
        await expectEventEmitted;
      },
      verify: (tester) {
        final pollId = tester.activityState.poll!.id;
        tester.verifyApi(
          (api) => api.updatePollPartial(
            pollId: pollId,
            updatePollPartialRequest: const UpdatePollPartialRequest(
              set: {'name': 'Updated Poll Name'},
            ),
          ),
        );
      },
    );

    activityTest(
      'updatePoll - should update poll via API',
      build: (client) => client.activity(activityId: activityId, fid: fid),
      setUp: (tester) => tester.get(
        modifyResponse: (response) => response.copyWith(
          poll: createDefaultPollResponse(),
        ),
      ),
      body: (tester) async {
        final pollId = tester.activityState.poll!.id;

        tester.mockApi(
          (api) => api.updatePoll(
            updatePollRequest: UpdatePollRequest(
              id: pollId,
              name: 'Updated Poll Name',
            ),
          ),
          result: PollResponse(
            poll: createDefaultPollResponse(
              id: pollId,
            ).copyWith(name: 'Updated Poll Name'),
            duration: DateTime.timestamp().toIso8601String(),
          ),
        );

        final expectEventEmitted = expectLater(
          tester.client.stateUpdateEvents,
          emits(isA<PollUpdated>()),
        );

        final result = await tester.activity.updatePoll(
          UpdatePollRequest(
            id: pollId,
            name: 'Updated Poll Name',
          ),
        );

        expect(result.isSuccess, isTrue);
        final poll = result.getOrNull();
        expect(poll, isNotNull);
        expect(poll!.name, 'Updated Poll Name');

        // Verify the event is emitted
        await expectEventEmitted;
      },
      verify: (tester) {
        final pollId = tester.activityState.poll!.id;
        tester.verifyApi(
          (api) => api.updatePoll(
            updatePollRequest: UpdatePollRequest(
              id: pollId,
              name: 'Updated Poll Name',
            ),
          ),
        );
      },
    );

    activityTest(
      'createPollOption - should create poll option via API',
      build: (client) => client.activity(activityId: activityId, fid: fid),
      setUp: (tester) => tester.get(
        modifyResponse: (response) => response.copyWith(
          poll: createDefaultPollResponse(),
        ),
      ),
      body: (tester) async {
        final pollId = tester.activityState.poll!.id;

        const optionId = 'option-new';
        const optionText = 'New Option';

        tester.mockApi(
          (api) => api.createPollOption(
            pollId: pollId,
            createPollOptionRequest: const CreatePollOptionRequest(
              text: optionText,
            ),
          ),
          result: PollOptionResponse(
            pollOption: createDefaultPollOptionResponse(
              id: optionId,
              text: optionText,
            ),
            duration: DateTime.timestamp().toIso8601String(),
          ),
        );

        final result = await tester.activity.createPollOption(
          const CreatePollOptionRequest(text: optionText),
        );

        expect(result.isSuccess, isTrue);
        final option = result.getOrNull();
        expect(option, isNotNull);
        expect(option!.text, optionText);
      },
      verify: (tester) {
        final pollId = tester.activityState.poll!.id;
        tester.verifyApi(
          (api) => api.createPollOption(
            pollId: pollId,
            createPollOptionRequest: const CreatePollOptionRequest(
              text: 'New Option',
            ),
          ),
        );
      },
    );

    activityTest(
      'deletePollOption - should delete poll option via API',
      build: (client) => client.activity(activityId: activityId, fid: fid),
      setUp: (tester) => tester.get(
        modifyResponse: (response) => response.copyWith(
          poll: createDefaultPollResponse(
            options: [
              createDefaultPollOptionResponse(
                id: 'option-1',
                text: 'Option 1',
              ),
            ],
          ),
        ),
      ),
      body: (tester) async {
        const optionId = 'option-1';
        final pollId = tester.activityState.poll!.id;

        tester.mockApi(
          (api) => api.deletePollOption(
            pollId: pollId,
            optionId: optionId,
          ),
          result: DurationResponse(
            duration: DateTime.timestamp().toIso8601String(),
          ),
        );

        final result = await tester.activity.deletePollOption(
          optionId: optionId,
        );

        expect(result.isSuccess, isTrue);
      },
      verify: (tester) {
        final pollId = tester.activityState.poll!.id;
        tester.verifyApi(
          (api) => api.deletePollOption(
            pollId: pollId,
            optionId: 'option-1',
          ),
        );
      },
    );

    activityTest(
      'updatePollOption - should update poll option via API',
      build: (client) => client.activity(activityId: activityId, fid: fid),
      setUp: (tester) => tester.get(
        modifyResponse: (response) => response.copyWith(
          poll: createDefaultPollResponse(
            options: [
              createDefaultPollOptionResponse(
                id: 'option-1',
                text: 'Option 1',
              ),
            ],
          ),
        ),
      ),
      body: (tester) async {
        const optionId = 'option-1';
        final pollId = tester.activityState.poll?.id;
        expect(pollId, isNotNull);

        tester.mockApi(
          (api) => api.updatePollOption(
            pollId: pollId!,
            updatePollOptionRequest: const UpdatePollOptionRequest(
              id: optionId,
              text: 'Updated Option Text',
            ),
          ),
          result: PollOptionResponse(
            pollOption: createDefaultPollOptionResponse(
              id: optionId,
              text: 'Updated Option Text',
            ),
            duration: DateTime.timestamp().toIso8601String(),
          ),
        );

        final result = await tester.activity.updatePollOption(
          const UpdatePollOptionRequest(
            id: optionId,
            text: 'Updated Option Text',
          ),
        );

        expect(result.isSuccess, isTrue);
        final option = result.getOrNull();
        expect(option, isNotNull);
        expect(option!.text, 'Updated Option Text');
      },
      verify: (tester) {
        final pollId = tester.activityState.poll!.id;
        tester.verifyApi(
          (api) => api.updatePollOption(
            pollId: pollId,
            updatePollOptionRequest: const UpdatePollOptionRequest(
              id: 'option-1',
              text: 'Updated Option Text',
            ),
          ),
        );
      },
    );

    activityTest(
      'castPollVote - should cast poll vote via API',
      build: (client) => client.activity(activityId: activityId, fid: fid),
      setUp: (tester) => tester.get(
        modifyResponse: (response) => response.copyWith(
          poll: createDefaultPollResponse(
            options: [
              createDefaultPollOptionResponse(
                id: 'option-1',
                text: 'Option 1',
              ),
            ],
          ),
        ),
      ),
      body: (tester) async {
        final pollId = tester.activityState.poll!.id;

        const optionId = 'option-1';

        tester.mockApi(
          (api) => api.castPollVote(
            pollId: pollId,
            activityId: activityId,
            castPollVoteRequest: const CastPollVoteRequest(
              vote: VoteData(optionId: optionId),
            ),
          ),
          result: PollVoteResponse(
            vote: createDefaultPollVoteResponse(
              id: 'vote-1',
              pollId: pollId,
              optionId: optionId,
            ),
            duration: DateTime.timestamp().toIso8601String(),
          ),
        );

        final result = await tester.activity.castPollVote(
          const CastPollVoteRequest(vote: VoteData(optionId: optionId)),
        );

        expect(result.isSuccess, isTrue);
        final vote = result.getOrNull();
        expect(vote, isNotNull);
        expect(vote!.id, 'vote-1');
      },
      verify: (tester) {
        final pollId = tester.activityState.poll!.id;
        tester.verifyApi(
          (api) => api.castPollVote(
            pollId: pollId,
            activityId: activityId,
            castPollVoteRequest: const CastPollVoteRequest(
              vote: VoteData(optionId: 'option-1'),
            ),
          ),
        );
      },
    );

    activityTest(
      'deletePollVote - should delete poll vote via API',
      build: (client) => client.activity(activityId: activityId, fid: fid),
      setUp: (tester) => tester.get(
        modifyResponse: (response) => response.copyWith(
          poll: createDefaultPollResponse(),
        ),
      ),
      body: (tester) async {
        const voteId = 'vote-1';
        final pollId = tester.activityState.poll!.id;

        tester.mockApi(
          (api) => api.deletePollVote(
            activityId: activityId,
            pollId: pollId,
            voteId: voteId,
          ),
          result: PollVoteResponse(
            vote: createDefaultPollVoteResponse(
              id: voteId,
              pollId: pollId,
            ),
            duration: DateTime.timestamp().toIso8601String(),
          ),
        );

        final result = await tester.activity.deletePollVote(voteId: voteId);

        expect(result.isSuccess, isTrue);
        final vote = result.getOrNull();
        expect(vote, isNotNull);
        expect(vote!.id, voteId);
      },
      verify: (tester) {
        final pollId = tester.activityState.poll!.id;
        tester.verifyApi(
          (api) => api.deletePollVote(
            activityId: activityId,
            pollId: pollId,
            voteId: 'vote-1',
          ),
        );
      },
    );

    group('Poll Events', () {
      final defaultPoll = createDefaultPollResponse();

      activityTest(
        'poll closed',
        build: (client) => client.activity(activityId: activityId, fid: fid),
        setUp: (tester) => tester.get(
          modifyResponse: (it) => it.copyWith(poll: defaultPoll),
        ),
        body: (tester) async {
          expect(tester.activityState.poll?.isClosed, false);

          await tester.emitEvent(
            PollClosedFeedEvent(
              type: EventTypes.pollClosed,
              createdAt: DateTime.timestamp(),
              custom: const {},
              fid: fid.rawValue,
              poll: defaultPoll.copyWith(isClosed: true),
            ),
          );

          expect(tester.activityState.poll?.isClosed, true);
        },
      );

      activityTest(
        'poll deleted',
        build: (client) => client.activity(activityId: activityId, fid: fid),
        setUp: (tester) => tester.get(
          modifyResponse: (it) => it.copyWith(poll: defaultPoll),
        ),
        body: (tester) async {
          expect(tester.activityState.poll, isNotNull);

          await tester.emitEvent(
            PollDeletedFeedEvent(
              type: EventTypes.pollDeleted,
              createdAt: DateTime.timestamp(),
              custom: const {},
              fid: fid.rawValue,
              poll: defaultPoll,
            ),
          );

          expect(tester.activityState.poll, isNull);
        },
      );

      activityTest(
        'poll updated',
        build: (client) => client.activity(activityId: activityId, fid: fid),
        setUp: (tester) => tester.get(
          modifyResponse: (it) => it.copyWith(poll: defaultPoll),
        ),
        body: (tester) async {
          final poll = tester.activityState.poll!;
          expect(poll.name, 'name');

          await tester.emitEvent(
            PollUpdatedFeedEvent(
              type: EventTypes.pollUpdated,
              createdAt: DateTime.timestamp(),
              custom: const {},
              fid: fid.rawValue,
              poll: defaultPoll.copyWith(name: 'Updated Poll Name'),
            ),
          );

          final updatedPoll = tester.activityState.poll;
          expect(updatedPoll, isNotNull);
          expect(updatedPoll!.name, 'Updated Poll Name');
        },
      );

      group('Vote operations', () {
        final pollWithVotes = createDefaultPollResponse(
          options: [
            createDefaultPollOptionResponse(id: 'option-1', text: 'Option 1'),
            createDefaultPollOptionResponse(id: 'option-2', text: 'Option 2'),
          ],
          ownVotesAndAnswers: [
            createDefaultPollVoteResponse(id: 'vote-1', optionId: 'option-1'),
            createDefaultPollVoteResponse(id: 'vote-2', optionId: 'option-1'),
            createDefaultPollVoteResponse(id: 'vote-3', optionId: 'option-2'),
          ],
        );

        activityTest(
          'poll vote casted',
          build: (client) => client.activity(activityId: activityId, fid: fid),
          setUp: (tester) => tester.get(
            modifyResponse: (it) => it.copyWith(poll: pollWithVotes),
          ),
          body: (tester) async {
            // Initial state - has 3 votes
            final initialPoll = tester.activityState.poll!;
            expect(initialPoll.voteCount, 3);
            expect(initialPoll.latestVotesByOption, hasLength(2));
            expect(initialPoll.latestVotesByOption['option-2'], hasLength(1));

            final newVote = createDefaultPollVoteResponse(
              id: 'vote-4',
              pollId: initialPoll.id,
              optionId: 'option-2',
            );

            // Emit PollVoteCastedFeedEvent
            await tester.emitEvent(
              PollVoteCastedFeedEvent(
                type: EventTypes.pollVoteCasted,
                createdAt: DateTime.timestamp(),
                custom: const {},
                fid: fid.rawValue,
                pollVote: newVote,
                poll: createDefaultPollResponse(
                  options: pollWithVotes.options,
                  ownVotesAndAnswers: [
                    createDefaultPollVoteResponse(
                      id: 'vote-1',
                      optionId: 'option-1',
                    ),
                    createDefaultPollVoteResponse(
                      id: 'vote-2',
                      optionId: 'option-1',
                    ),
                    createDefaultPollVoteResponse(
                      id: 'vote-3',
                      optionId: 'option-2',
                    ),
                    newVote,
                  ],
                ),
              ),
            );

            // Verify vote was added
            final updatedPoll = tester.activityState.poll!;
            expect(updatedPoll.voteCount, 4);
            expect(updatedPoll.latestVotesByOption, hasLength(2));
            expect(updatedPoll.latestVotesByOption['option-2'], hasLength(2));
          },
        );

        activityTest(
          'poll vote changed',
          build: (client) => client.activity(activityId: activityId, fid: fid),
          setUp: (tester) => tester.get(
            modifyResponse: (it) => it.copyWith(
              poll: createDefaultPollResponse(
                options: pollWithVotes.options,
                ownVotesAndAnswers: [
                  createDefaultPollVoteResponse(
                    id: 'vote-1',
                    optionId: 'option-1',
                  ),
                ],
              ),
            ),
          ),
          body: (tester) async {
            // Initial state - has one vote on option-1
            final initialPoll = tester.activityState.poll!;
            expect(initialPoll.voteCount, 1);
            expect(initialPoll.latestVotesByOption['option-1'], hasLength(1));

            final changedVote = createDefaultPollVoteResponse(
              id: 'vote-1',
              pollId: initialPoll.id,
              optionId: 'option-2',
            );

            // Emit PollVoteChangedFeedEvent
            await tester.emitEvent(
              PollVoteChangedFeedEvent(
                type: EventTypes.pollVoteChanged,
                createdAt: DateTime.timestamp(),
                custom: const {},
                fid: fid.rawValue,
                pollVote: changedVote,
                poll: createDefaultPollResponse(
                  options: pollWithVotes.options,
                  ownVotesAndAnswers: [changedVote],
                ),
              ),
            );

            // Verify vote was changed
            final updatedPoll = tester.activityState.poll!;
            expect(updatedPoll.voteCount, 1);
            expect(updatedPoll.latestVotesByOption['option-1'], isNull);
            expect(updatedPoll.latestVotesByOption['option-2'], hasLength(1));
          },
        );

        activityTest(
          'poll vote removed',
          build: (client) => client.activity(activityId: activityId, fid: fid),
          setUp: (tester) => tester.get(
            modifyResponse: (it) => it.copyWith(
              poll: createDefaultPollResponse(
                options: pollWithVotes.options,
                ownVotesAndAnswers: [
                  createDefaultPollVoteResponse(
                    id: 'vote-1',
                    optionId: 'option-1',
                  ),
                ],
              ),
            ),
          ),
          body: (tester) async {
            // Initial state - has one vote on option-1
            final initialPoll = tester.activityState.poll!;
            expect(initialPoll.voteCount, 1);
            expect(initialPoll.latestVotesByOption['option-1'], hasLength(1));

            final voteToRemove = createDefaultPollVoteResponse(
              id: 'vote-1',
              pollId: initialPoll.id,
              optionId: 'option-1',
            );

            // Emit PollVoteRemovedFeedEvent
            await tester.emitEvent(
              PollVoteRemovedFeedEvent(
                type: EventTypes.pollVoteRemoved,
                createdAt: DateTime.timestamp(),
                custom: const {},
                fid: fid.rawValue,
                pollVote: voteToRemove,
                poll: createDefaultPollResponse(
                  options: pollWithVotes.options,
                  ownVotesAndAnswers: [],
                ),
              ),
            );

            // Verify vote was removed
            final updatedPoll = tester.activityState.poll!;
            expect(updatedPoll.voteCount, 0);
            expect(updatedPoll.latestVotesByOption['option-1'], isNull);
          },
        );
      });

      group('Answer operations', () {
        final pollWithAnswers = createDefaultPollResponse(
          ownVotesAndAnswers: [
            createDefaultPollAnswerResponse(id: 'answer-1'),
            createDefaultPollAnswerResponse(id: 'answer-2'),
            createDefaultPollAnswerResponse(id: 'answer-3'),
          ],
        );

        activityTest(
          'poll answer casted',
          build: (client) => client.activity(activityId: activityId, fid: fid),
          setUp: (tester) => tester.get(
            modifyResponse: (it) => it.copyWith(poll: pollWithAnswers),
          ),
          body: (tester) async {
            // Initial state - has 3 answers
            final initialPoll = tester.activityState.poll!;
            expect(initialPoll.answersCount, 3);
            expect(initialPoll.latestAnswers, hasLength(3));

            final newAnswer = createDefaultPollAnswerResponse(
              id: 'answer-4',
              pollId: initialPoll.id,
              answerText: 'Answer 4',
            );

            // Emit PollVoteCastedFeedEvent (resolved to PollAnswerCastedFeedEvent)
            await tester.emitEvent(
              PollVoteCastedFeedEvent(
                type: EventTypes.pollVoteCasted,
                createdAt: DateTime.timestamp(),
                custom: const {},
                fid: fid.rawValue,
                pollVote: newAnswer,
                poll: createDefaultPollResponse(
                  ownVotesAndAnswers: [
                    createDefaultPollAnswerResponse(id: 'answer-1'),
                    createDefaultPollAnswerResponse(id: 'answer-2'),
                    createDefaultPollAnswerResponse(id: 'answer-3'),
                    newAnswer,
                  ],
                ),
              ),
            );

            // Verify answer was added
            final updatedPoll = tester.activityState.poll!;
            expect(updatedPoll.answersCount, 4);
            expect(updatedPoll.latestAnswers, hasLength(4));
          },
        );

        activityTest(
          'poll answer removed',
          build: (client) => client.activity(activityId: activityId, fid: fid),
          setUp: (tester) => tester.get(
            modifyResponse: (it) => it.copyWith(
              poll: createDefaultPollResponse(
                ownVotesAndAnswers: [
                  createDefaultPollAnswerResponse(id: 'answer-1'),
                ],
              ),
            ),
          ),
          body: (tester) async {
            // Initial state - has one answer
            final initialPoll = tester.activityState.poll!;
            expect(initialPoll.answersCount, 1);
            expect(initialPoll.latestAnswers, hasLength(1));

            final answerToRemove = createDefaultPollAnswerResponse(
              id: 'answer-1',
              pollId: initialPoll.id,
            );

            // Emit PollVoteRemovedFeedEvent (resolved to PollAnswerRemovedFeedEvent)
            await tester.emitEvent(
              PollVoteRemovedFeedEvent(
                type: EventTypes.pollVoteRemoved,
                createdAt: DateTime.timestamp(),
                custom: const {},
                fid: fid.rawValue,
                pollVote: answerToRemove,
                poll: createDefaultPollResponse(
                  ownVotesAndAnswers: [],
                ),
              ),
            );

            // Verify answer was removed
            final updatedPoll = tester.activityState.poll!;
            expect(updatedPoll.answersCount, 0);
            expect(updatedPoll.latestAnswers, isEmpty);
          },
        );
      });
    });
  });

  // ============================================================
  // FEATURE: Request parameters
  // ============================================================

  group('Activity - request parameters', () {
    void mockGetWithCommentOptions(ActivityTester tester) {
      tester.mockApi(
        (api) => api.getActivity(
          id: activityId,
          commentLimit: 5,
          commentSort: CommentsSort.top,
          includeTopLevelCommentCount: true,
          skipOwnFollowings: true,
        ),
        result: GetActivityResponse(
          activity: createDefaultActivityResponse(
            id: activityId,
            feeds: [fid.rawValue],
          ).copyWith(topLevelCommentCount: 7),
          duration: '0ms',
        ),
      );
    }

    Future<Result<ActivityData>> getWithCommentOptions(ActivityTester tester) {
      return tester.activity.get(
        includeComments: false,
        commentLimit: 5,
        commentSort: CommentsSort.top,
        includeTopLevelCommentCount: true,
        skipOwnFollowings: true,
      );
    }

    activityTest(
      'get - sends the comment options',
      build: (client) => client.activity(activityId: activityId, fid: fid),
      body: (tester) async {
        mockGetWithCommentOptions(tester);

        final result = await getWithCommentOptions(tester);

        expect(result.isSuccess, isTrue);
        tester.verifyApi(
          (api) => api.getActivity(
            id: activityId,
            commentLimit: 5,
            commentSort: CommentsSort.top,
            includeTopLevelCommentCount: true,
            skipOwnFollowings: true,
          ),
        );
      },
    );

    activityTest(
      'get - exposes topLevelCommentCount on the activity',
      build: (client) => client.activity(activityId: activityId, fid: fid),
      body: (tester) async {
        mockGetWithCommentOptions(tester);

        final result = await getWithCommentOptions(tester);

        expect(result.getOrThrow().topLevelCommentCount, 7);
        expect(tester.activityState.activity?.topLevelCommentCount, 7);
      },
    );

    activityTest(
      'pin - sends enrichOwnFields',
      build: (client) => client.activity(activityId: activityId, fid: fid),
      body: (tester) async {
        tester.mockApi(
          (api) => api.pinActivity(
            activityId: activityId,
            feedGroupId: fid.group,
            feedId: fid.id,
            pinActivityRequest: const PinActivityRequest(enrichOwnFields: true),
          ),
          result: createDefaultPinActivityResponse(activityId: activityId),
        );

        final result = await tester.activity.pin(enrichOwnFields: true);

        expect(result.isSuccess, isTrue);
        tester.verifyApi(
          (api) => api.pinActivity(
            activityId: activityId,
            feedGroupId: fid.group,
            feedId: fid.id,
            pinActivityRequest: const PinActivityRequest(enrichOwnFields: true),
          ),
        );
      },
    );

    activityTest(
      'unpin - sends enrichOwnFields',
      build: (client) => client.activity(activityId: activityId, fid: fid),
      body: (tester) async {
        tester.mockApi(
          (api) => api.unpinActivity(
            activityId: activityId,
            feedGroupId: fid.group,
            feedId: fid.id,
            enrichOwnFields: true,
          ),
          result: UnpinActivityResponse(
            activity: createDefaultActivityResponse(id: activityId),
            duration: '0ms',
            feed: fid.rawValue,
            userId: 'user-id',
          ),
        );

        final result = await tester.activity.unpin(enrichOwnFields: true);

        expect(result.isSuccess, isTrue);
        tester.verifyApi(
          (api) => api.unpinActivity(
            activityId: activityId,
            feedGroupId: fid.group,
            feedId: fid.id,
            enrichOwnFields: true,
          ),
        );
      },
    );

    ActivityResponse activityWithOwnFollow() {
      return createDefaultActivityResponse(id: activityId, feeds: [fid.rawValue]).copyWith(
        currentFeed: createDefaultFeedResponse(
          id: fid.id,
          groupId: fid.group,
          ownFollows: [createDefaultFollowResponse(sourceId: fid.rawValue)],
        ),
      );
    }

    Future<Result<ActivityData>> getWithCurrentFeed(ActivityTester tester) {
      return tester.get(
        includeComments: false,
        modifyResponse: (it) => it.copyWith(
          currentFeed: createDefaultFeedResponse(id: fid.id, groupId: fid.group),
        ),
      );
    }

    activityTest(
      'pin - with enrichOwnFields puts the own fields of the current feed in state',
      build: (client) => client.activity(activityId: activityId, fid: fid),
      setUp: getWithCurrentFeed,
      body: (tester) async {
        tester.mockApi(
          (api) => api.pinActivity(
            activityId: activityId,
            feedGroupId: fid.group,
            feedId: fid.id,
            pinActivityRequest: const PinActivityRequest(enrichOwnFields: true),
          ),
          result: PinActivityResponse(
            activity: activityWithOwnFollow(),
            createdAt: DateTime(2021),
            duration: '0ms',
            feed: fid.rawValue,
            userId: 'user-id',
          ),
        );

        final ownFollowsInState = expectLater(
          tester.activityStateStream.map((it) => it.activity?.currentFeed?.ownFollows),
          emitsThrough(hasLength(1)),
        );

        await tester.activity.pin(enrichOwnFields: true);

        await ownFollowsInState;
      },
    );

    activityTest(
      'unpin - with enrichOwnFields puts the own fields of the current feed in state',
      build: (client) => client.activity(activityId: activityId, fid: fid),
      setUp: getWithCurrentFeed,
      body: (tester) async {
        tester.mockApi(
          (api) => api.unpinActivity(
            activityId: activityId,
            feedGroupId: fid.group,
            feedId: fid.id,
            enrichOwnFields: true,
          ),
          result: UnpinActivityResponse(
            activity: activityWithOwnFollow(),
            duration: '0ms',
            feed: fid.rawValue,
            userId: 'user-id',
          ),
        );

        final ownFollowsInState = expectLater(
          tester.activityStateStream.map((it) => it.activity?.currentFeed?.ownFollows),
          emitsThrough(hasLength(1)),
        );

        await tester.activity.unpin(enrichOwnFields: true);

        await ownFollowsInState;
      },
    );

    activityTest(
      'updateComment - sends attachments, mentionedUserIds and handleMentionNotifications',
      build: (client) => client.activity(activityId: activityId, fid: fid),
      body: (tester) async {
        const attachment = Attachment(
          custom: {},
          imageUrl: 'https://example.com/image.png',
          type: 'image',
        );
        const request = UpdateCommentRequest(
          comment: 'Hi @leia',
          attachments: [attachment],
          handleMentionNotifications: true,
          mentionedUserIds: ['leia'],
        );
        tester.mockApi(
          (api) => api.updateComment(id: 'comment-1', updateCommentRequest: request),
          result: createDefaultUpdateCommentResponse(objectId: activityId),
        );

        final result = await tester.activity.updateComment(
          'comment-1',
          const ActivityUpdateCommentRequest(
            comment: 'Hi @leia',
            attachments: [attachment],
            handleMentionNotifications: true,
            mentionedUserIds: ['leia'],
          ),
        );

        expect(result.isSuccess, isTrue);
        tester.verifyApi(
          (api) => api.updateComment(id: 'comment-1', updateCommentRequest: request),
        );
      },
    );
  });

  group('Activity - top-level comment count', () {
    void mockGetWithCount(ActivityTester tester) {
      tester.mockApi(
        (api) => api.getActivity(id: activityId, includeTopLevelCommentCount: true),
        result: GetActivityResponse(
          activity: createDefaultActivityResponse(
            id: activityId,
            feeds: [fid.rawValue],
          ).copyWith(topLevelCommentCount: 7),
          duration: '0ms',
        ),
      );
      tester.mockApi(
        (api) => api.getComments(
          objectId: activityId,
          objectType: 'activity',
          depth: 3,
          includeTopLevelCommentCount: true,
        ),
        result: createDefaultCommentsResponse().copyWith(topLevelCommentCount: 7),
      );
    }

    activityTest(
      'get - with includeTopLevelCommentCount asks the comments for the count too',
      build: (client) => client.activity(activityId: activityId, fid: fid),
      body: (tester) async {
        mockGetWithCount(tester);

        await tester.activity.get(includeTopLevelCommentCount: true);

        expect(tester.activityState.topLevelCommentCount, 7);
        tester.verifyApi(
          (api) => api.getComments(
            objectId: activityId,
            objectType: 'activity',
            depth: 3,
            includeTopLevelCommentCount: true,
          ),
        );
      },
    );

    activityTest(
      'get - without comments takes the count from the activity',
      build: (client) => client.activity(activityId: activityId, fid: fid),
      body: (tester) async {
        mockGetWithCount(tester);

        await tester.activity.get(
          includeComments: false,
          includeTopLevelCommentCount: true,
        );

        expect(tester.activityState.topLevelCommentCount, 7);
      },
    );

    activityTest(
      'CommentAddedEvent - a top-level comment adds one to the count',
      build: (client) => client.activity(activityId: activityId, fid: fid),
      setUp: (tester) async {
        mockGetWithCount(tester);
        await tester.activity.get(includeTopLevelCommentCount: true);
      },
      body: (tester) async {
        await tester.emitEvent(
          CommentAddedEvent(
            type: EventTypes.commentAdded,
            createdAt: DateTime.timestamp(),
            custom: const {},
            fid: fid.rawValue,
            activity: createDefaultActivityResponse(id: activityId, feeds: [fid.rawValue]),
            comment: createDefaultCommentResponse(
              id: 'comment-new',
              objectId: activityId,
              objectType: 'activity',
            ),
          ),
        );

        expect(tester.activityState.topLevelCommentCount, 8);
      },
    );

    activityTest(
      'queryComments - after a get without comments asks for the count and follows events',
      build: (client) => client.activity(activityId: activityId, fid: fid),
      setUp: (tester) async {
        mockGetWithCount(tester);
        await tester.activity.get(
          includeComments: false,
          includeTopLevelCommentCount: true,
        );
      },
      body: (tester) async {
        await tester.activity.queryComments();

        await tester.emitEvent(
          CommentAddedEvent(
            type: EventTypes.commentAdded,
            createdAt: DateTime.timestamp(),
            custom: const {},
            fid: fid.rawValue,
            activity: createDefaultActivityResponse(id: activityId, feeds: [fid.rawValue]),
            comment: createDefaultCommentResponse(
              id: 'comment-new',
              objectId: activityId,
              objectType: 'activity',
            ),
          ),
        );

        expect(tester.activityState.topLevelCommentCount, 8);
      },
    );

    activityTest(
      'get - a later count from the activity replaces the comment list count',
      build: (client) => client.activity(activityId: activityId, fid: fid),
      setUp: (tester) async {
        mockGetWithCount(tester);
        await tester.activity.get(includeTopLevelCommentCount: true);
      },
      body: (tester) async {
        tester.mockApi(
          (api) => api.getActivity(id: activityId, includeTopLevelCommentCount: true),
          result: GetActivityResponse(
            activity: createDefaultActivityResponse(
              id: activityId,
              feeds: [fid.rawValue],
            ).copyWith(topLevelCommentCount: 12),
            duration: '0ms',
          ),
        );

        await tester.activity.get(
          includeComments: false,
          includeTopLevelCommentCount: true,
        );

        expect(tester.activityState.topLevelCommentCount, 12);
      },
    );

    activityTest(
      'get - a count missing from the response counts as zero',
      build: (client) => client.activity(activityId: activityId, fid: fid),
      setUp: (tester) async {
        mockGetWithCount(tester);
        await tester.activity.get(includeTopLevelCommentCount: true);
      },
      body: (tester) async {
        tester.mockApi(
          (api) => api.getActivity(id: activityId, includeTopLevelCommentCount: true),
          result: GetActivityResponse(
            activity: createDefaultActivityResponse(id: activityId, feeds: [fid.rawValue]),
            duration: '0ms',
          ),
        );

        await tester.activity.get(
          includeComments: false,
          includeTopLevelCommentCount: true,
        );

        expect(tester.activityState.topLevelCommentCount, 0);
      },
    );

    activityTest(
      'ActivityUpdatedEvent - a count on the event leaves the live count alone',
      build: (client) => client.activity(activityId: activityId, fid: fid),
      setUp: (tester) async {
        mockGetWithCount(tester);
        await tester.activity.get(includeTopLevelCommentCount: true);
      },
      body: (tester) async {
        await tester.emitEvent(
          ActivityUpdatedEvent(
            type: EventTypes.activityUpdated,
            createdAt: DateTime.timestamp(),
            custom: const {},
            fid: fid.rawValue,
            activity: createDefaultActivityResponse(
              id: activityId,
              feeds: [fid.rawValue],
            ).copyWith(topLevelCommentCount: 3),
          ),
        );

        expect(tester.activityState.topLevelCommentCount, 7);
      },
    );

    activityTest(
      'CommentAddedEvent - after a get without comments adds one to the count',
      build: (client) => client.activity(activityId: activityId, fid: fid),
      setUp: (tester) async {
        mockGetWithCount(tester);
        await tester.activity.get(
          includeComments: false,
          includeTopLevelCommentCount: true,
        );
      },
      body: (tester) async {
        await tester.emitEvent(
          CommentAddedEvent(
            type: EventTypes.commentAdded,
            createdAt: DateTime.timestamp(),
            custom: const {},
            fid: fid.rawValue,
            activity: createDefaultActivityResponse(id: activityId, feeds: [fid.rawValue]),
            comment: createDefaultCommentResponse(
              id: 'comment-new',
              objectId: activityId,
              objectType: 'activity',
            ),
          ),
        );

        expect(tester.activityState.topLevelCommentCount, 8);
      },
    );

    CommentDeletedEvent commentDeleted(String id) {
      return CommentDeletedEvent(
        type: EventTypes.commentDeleted,
        createdAt: DateTime.timestamp(),
        custom: const {},
        fid: fid.rawValue,
        comment: createDefaultCommentResponse(
          id: id,
          objectId: activityId,
          objectType: 'activity',
        ),
      );
    }

    activityTest(
      'CommentDeletedEvent - a top-level comment that was not loaded takes one off',
      build: (client) => client.activity(activityId: activityId, fid: fid),
      setUp: (tester) async {
        mockGetWithCount(tester);
        await tester.activity.get(
          includeComments: false,
          includeTopLevelCommentCount: true,
        );
      },
      body: (tester) async {
        await tester.emitEvent(commentDeleted('comment-not-loaded'));

        expect(tester.activityState.topLevelCommentCount, 6);
      },
    );

    activityTest(
      'CommentDeletedEvent - a repeated delete takes one off only once',
      build: (client) => client.activity(activityId: activityId, fid: fid),
      setUp: (tester) async {
        mockGetWithCount(tester);
        await tester.activity.get(
          includeComments: false,
          includeTopLevelCommentCount: true,
        );
      },
      body: (tester) async {
        await tester.emitEvent(commentDeleted('comment-not-loaded'));
        await tester.emitEvent(commentDeleted('comment-not-loaded'));

        expect(tester.activityState.topLevelCommentCount, 6);
      },
    );

    activityTest(
      'ActivityDeletedEvent - clears the count',
      build: (client) => client.activity(activityId: activityId, fid: fid),
      setUp: (tester) async {
        mockGetWithCount(tester);
        await tester.activity.get(includeTopLevelCommentCount: true);
      },
      body: (tester) async {
        await tester.emitEvent(
          ActivityDeletedEvent(
            type: EventTypes.activityDeleted,
            createdAt: DateTime.timestamp(),
            custom: const {},
            fid: fid.rawValue,
            activity: createDefaultActivityResponse(id: activityId),
          ),
        );

        expect(tester.activityState.topLevelCommentCount, isNull);
      },
    );
  });
}
