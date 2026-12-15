// Test-only stand-ins for the `copyWith` the generated API models no longer
// have. Each covers only the fields the tests replace.

import 'package:stream_feeds/stream_feeds.dart';

/// Test-only `copyWith` for [ActivityResponse].
extension ActivityResponseCopyWith on ActivityResponse {
  /// Returns a copy of this ActivityResponse with the given fields replaced.
  ActivityResponse copyWith({
    FeedResponse? currentFeed,
    Map<String, Object?>? custom,
    List<String>? filterTags,
    bool? hidden,
    List<FeedsReactionResponse>? ownReactions,
    PollResponseData? poll,
    Map<String, FeedsReactionGroupResponse>? reactionGroups,
    String? text,
    String? type,
  }) {
    return ActivityResponse(
      attachments: attachments,
      bookmarkCount: bookmarkCount,
      collections: collections,
      commentCount: commentCount,
      comments: comments,
      createdAt: createdAt,
      currentFeed: currentFeed ?? this.currentFeed,
      custom: custom ?? this.custom,
      deletedAt: deletedAt,
      editedAt: editedAt,
      expiresAt: expiresAt,
      feeds: feeds,
      filterTags: filterTags ?? this.filterTags,
      friendReactionCount: friendReactionCount,
      friendReactions: friendReactions,
      hidden: hidden ?? this.hidden,
      i18n: i18n,
      id: id,
      interestTags: interestTags,
      isRead: isRead,
      isSeen: isSeen,
      isWatched: isWatched,
      latestReactions: latestReactions,
      latestShares: latestShares,
      location: location,
      mentionedUsers: mentionedUsers,
      metrics: metrics,
      moderation: moderation,
      moderationAction: moderationAction,
      notificationContext: notificationContext,
      ownBookmarks: ownBookmarks,
      ownReactions: ownReactions ?? this.ownReactions,
      parent: parent,
      poll: poll ?? this.poll,
      popularity: popularity,
      position: position,
      preview: preview,
      reactionCount: reactionCount,
      reactionGroups: reactionGroups ?? this.reactionGroups,
      reasons: reasons,
      restrictReplies: restrictReplies,
      score: score,
      scoreVars: scoreVars,
      searchData: searchData,
      selectorSource: selectorSource,
      shareCount: shareCount,
      text: text ?? this.text,
      topLevelCommentCount: topLevelCommentCount,
      type: type ?? this.type,
      updatedAt: updatedAt,
      user: user,
      visibility: visibility,
      visibilityTag: visibilityTag,
    );
  }
}

/// Test-only `copyWith` for [BookmarkFolderResponse].
extension BookmarkFolderResponseCopyWith on BookmarkFolderResponse {
  /// Returns a copy of this BookmarkFolderResponse with the given fields replaced.
  BookmarkFolderResponse copyWith({
    String? name,
  }) {
    return BookmarkFolderResponse(
      createdAt: createdAt,
      custom: custom,
      id: id,
      name: name ?? this.name,
      updatedAt: updatedAt,
      user: user,
    );
  }
}

/// Test-only `copyWith` for [BookmarkResponse].
extension BookmarkResponseCopyWith on BookmarkResponse {
  /// Returns a copy of this BookmarkResponse with the given fields replaced.
  BookmarkResponse copyWith({
    Map<String, Object?>? custom,
  }) {
    return BookmarkResponse(
      activity: activity,
      activityId: activityId,
      comment: comment,
      createdAt: createdAt,
      custom: custom ?? this.custom,
      folder: folder,
      objectId: objectId,
      objectType: objectType,
      updatedAt: updatedAt,
      user: user,
    );
  }
}

/// Test-only `copyWith` for [CommentResponse].
extension CommentResponseCopyWith on CommentResponse {
  /// Returns a copy of this CommentResponse with the given fields replaced.
  CommentResponse copyWith({
    String? parentId,
    CommentStatus? status,
    String? text,
  }) {
    return CommentResponse(
      attachments: attachments,
      bookmarkCount: bookmarkCount,
      confidenceScore: confidenceScore,
      controversyScore: controversyScore,
      createdAt: createdAt,
      custom: custom,
      deletedAt: deletedAt,
      downvoteCount: downvoteCount,
      editedAt: editedAt,
      hidden: hidden,
      i18n: i18n,
      id: id,
      latestReactions: latestReactions,
      mentionedUsers: mentionedUsers,
      moderation: moderation,
      objectId: objectId,
      objectType: objectType,
      ownReactions: ownReactions,
      parentId: parentId ?? this.parentId,
      reactionCount: reactionCount,
      reactionGroups: reactionGroups,
      replyCount: replyCount,
      score: score,
      status: status ?? this.status,
      text: text ?? this.text,
      updatedAt: updatedAt,
      upvoteCount: upvoteCount,
      user: user,
    );
  }
}

/// Test-only `copyWith` for [FeedResponse].
extension FeedResponseCopyWith on FeedResponse {
  /// Returns a copy of this FeedResponse with the given fields replaced.
  FeedResponse copyWith({
    FeedVisibility? visibility,
  }) {
    return FeedResponse(
      activityCount: activityCount,
      createdAt: createdAt,
      createdBy: createdBy,
      custom: custom,
      deletedAt: deletedAt,
      description: description,
      feed: feed,
      filterTags: filterTags,
      followerCount: followerCount,
      followingCount: followingCount,
      groupId: groupId,
      id: id,
      location: location,
      memberCount: memberCount,
      name: name,
      ownCapabilities: ownCapabilities,
      ownFollowings: ownFollowings,
      ownFollows: ownFollows,
      ownMembership: ownMembership,
      pinCount: pinCount,
      updatedAt: updatedAt,
      visibility: visibility ?? this.visibility,
    );
  }
}

/// Test-only `copyWith` for [FeedsReactionResponse].
extension FeedsReactionResponseCopyWith on FeedsReactionResponse {
  /// Returns a copy of this FeedsReactionResponse with the given fields replaced.
  FeedsReactionResponse copyWith({
    Map<String, Object?>? custom,
  }) {
    return FeedsReactionResponse(
      activityId: activityId,
      commentId: commentId,
      createdAt: createdAt,
      custom: custom ?? this.custom,
      type: type,
      updatedAt: updatedAt,
      user: user,
    );
  }
}

/// Test-only `copyWith` for [GetCommentRepliesResponse].
extension GetCommentRepliesResponseCopyWith on GetCommentRepliesResponse {
  /// Returns a copy of this GetCommentRepliesResponse with the given fields replaced.
  GetCommentRepliesResponse copyWith({
    List<ThreadedCommentResponse>? comments,
    String? next,
  }) {
    return GetCommentRepliesResponse(
      comments: comments ?? this.comments,
      duration: duration,
      next: next ?? this.next,
      prev: prev,
      sort: sort,
    );
  }
}

/// Test-only `copyWith` for [GetCommentsResponse].
extension GetCommentsResponseCopyWith on GetCommentsResponse {
  /// Returns a copy of this GetCommentsResponse with the given fields replaced.
  GetCommentsResponse copyWith({
    List<ThreadedCommentResponse>? comments,
    String? next,
  }) {
    return GetCommentsResponse(
      commentCount: commentCount,
      comments: comments ?? this.comments,
      duration: duration,
      next: next ?? this.next,
      prev: prev,
      sort: sort,
      topLevelCommentCount: topLevelCommentCount,
    );
  }
}

/// Test-only `copyWith` for [GetOrCreateFeedResponse].
extension GetOrCreateFeedResponseCopyWith on GetOrCreateFeedResponse {
  /// Returns a copy of this GetOrCreateFeedResponse with the given fields replaced.
  GetOrCreateFeedResponse copyWith({
    List<ActivityResponse>? activities,
    List<AggregatedActivityResponse>? aggregatedActivities,
    FeedResponse? feed,
    List<FollowResponse>? followers,
    String? next,
    NotificationStatusResponse? notificationStatus,
    List<ActivityPinResponse>? pinnedActivities,
  }) {
    return GetOrCreateFeedResponse(
      activities: activities ?? this.activities,
      aggregatedActivities: aggregatedActivities ?? this.aggregatedActivities,
      created: created,
      degradedSelectors: degradedSelectors,
      duration: duration,
      feed: feed ?? this.feed,
      followers: followers ?? this.followers,
      followersPagination: followersPagination,
      following: following,
      followingPagination: followingPagination,
      memberPagination: memberPagination,
      members: members,
      next: next ?? this.next,
      notificationStatus: notificationStatus ?? this.notificationStatus,
      pinnedActivities: pinnedActivities ?? this.pinnedActivities,
      prev: prev,
      requestId: requestId,
    );
  }
}

/// Test-only `copyWith` for [PollResponseData].
extension PollResponseDataCopyWith on PollResponseData {
  /// Returns a copy of this PollResponseData with the given fields replaced.
  PollResponseData copyWith({
    bool? isClosed,
    String? name,
  }) {
    return PollResponseData(
      allowAnswers: allowAnswers,
      allowUserSuggestedOptions: allowUserSuggestedOptions,
      answersCount: answersCount,
      createdAt: createdAt,
      createdBy: createdBy,
      createdById: createdById,
      custom: custom,
      description: description,
      descriptionI18n: descriptionI18n,
      enforceUniqueVote: enforceUniqueVote,
      id: id,
      isClosed: isClosed ?? this.isClosed,
      latestAnswers: latestAnswers,
      latestVotesByOption: latestVotesByOption,
      maxVotesAllowed: maxVotesAllowed,
      name: name ?? this.name,
      nameI18n: nameI18n,
      options: options,
      ownVotes: ownVotes,
      updatedAt: updatedAt,
      voteCount: voteCount,
      voteCountsByOption: voteCountsByOption,
      votingVisibility: votingVisibility,
    );
  }
}

/// Test-only `copyWith` for [PollVoteResponseData].
extension PollVoteResponseDataCopyWith on PollVoteResponseData {
  /// Returns a copy of this PollVoteResponseData with the given fields replaced.
  PollVoteResponseData copyWith({
    String? optionId,
  }) {
    return PollVoteResponseData(
      answerText: answerText,
      answerTextI18n: answerTextI18n,
      createdAt: createdAt,
      id: id,
      isAnswer: isAnswer,
      optionId: optionId ?? this.optionId,
      pollId: pollId,
      updatedAt: updatedAt,
      user: user,
      userId: userId,
    );
  }
}

/// Test-only `copyWith` for [PollVotesResponse].
extension PollVotesResponseCopyWith on PollVotesResponse {
  /// Returns a copy of this PollVotesResponse with the given fields replaced.
  PollVotesResponse copyWith({
    String? next,
    List<PollVoteResponseData>? votes,
  }) {
    return PollVotesResponse(
      duration: duration,
      next: next ?? this.next,
      prev: prev,
      votes: votes ?? this.votes,
    );
  }
}

/// Test-only `copyWith` for [QueryActivitiesResponse].
extension QueryActivitiesResponseCopyWith on QueryActivitiesResponse {
  /// Returns a copy of this QueryActivitiesResponse with the given fields replaced.
  QueryActivitiesResponse copyWith({
    List<ActivityResponse>? activities,
    String? next,
  }) {
    return QueryActivitiesResponse(
      activities: activities ?? this.activities,
      duration: duration,
      next: next ?? this.next,
      prev: prev,
    );
  }
}

/// Test-only `copyWith` for [QueryActivityReactionsResponse].
extension QueryActivityReactionsResponseCopyWith on QueryActivityReactionsResponse {
  /// Returns a copy of this QueryActivityReactionsResponse with the given fields replaced.
  QueryActivityReactionsResponse copyWith({
    String? next,
    List<FeedsReactionResponse>? reactions,
  }) {
    return QueryActivityReactionsResponse(
      duration: duration,
      next: next ?? this.next,
      prev: prev,
      reactions: reactions ?? this.reactions,
    );
  }
}

/// Test-only `copyWith` for [QueryBookmarkFoldersResponse].
extension QueryBookmarkFoldersResponseCopyWith on QueryBookmarkFoldersResponse {
  /// Returns a copy of this QueryBookmarkFoldersResponse with the given fields replaced.
  QueryBookmarkFoldersResponse copyWith({
    List<BookmarkFolderResponse>? bookmarkFolders,
    String? next,
  }) {
    return QueryBookmarkFoldersResponse(
      bookmarkFolders: bookmarkFolders ?? this.bookmarkFolders,
      duration: duration,
      next: next ?? this.next,
      prev: prev,
    );
  }
}

/// Test-only `copyWith` for [QueryBookmarksResponse].
extension QueryBookmarksResponseCopyWith on QueryBookmarksResponse {
  /// Returns a copy of this QueryBookmarksResponse with the given fields replaced.
  QueryBookmarksResponse copyWith({
    List<BookmarkResponse>? bookmarks,
    String? next,
  }) {
    return QueryBookmarksResponse(
      bookmarks: bookmarks ?? this.bookmarks,
      duration: duration,
      next: next ?? this.next,
      prev: prev,
    );
  }
}

/// Test-only `copyWith` for [QueryCommentReactionsResponse].
extension QueryCommentReactionsResponseCopyWith on QueryCommentReactionsResponse {
  /// Returns a copy of this QueryCommentReactionsResponse with the given fields replaced.
  QueryCommentReactionsResponse copyWith({
    String? next,
    List<FeedsReactionResponse>? reactions,
  }) {
    return QueryCommentReactionsResponse(
      duration: duration,
      next: next ?? this.next,
      prev: prev,
      reactions: reactions ?? this.reactions,
    );
  }
}

/// Test-only `copyWith` for [QueryCommentsResponse].
extension QueryCommentsResponseCopyWith on QueryCommentsResponse {
  /// Returns a copy of this QueryCommentsResponse with the given fields replaced.
  QueryCommentsResponse copyWith({
    List<CommentResponse>? comments,
    String? next,
  }) {
    return QueryCommentsResponse(
      comments: comments ?? this.comments,
      duration: duration,
      next: next ?? this.next,
      prev: prev,
    );
  }
}

/// Test-only `copyWith` for [QueryFeedMembersResponse].
extension QueryFeedMembersResponseCopyWith on QueryFeedMembersResponse {
  /// Returns a copy of this QueryFeedMembersResponse with the given fields replaced.
  QueryFeedMembersResponse copyWith({
    List<FeedMemberResponse>? members,
    String? next,
  }) {
    return QueryFeedMembersResponse(
      duration: duration,
      members: members ?? this.members,
      next: next ?? this.next,
      prev: prev,
    );
  }
}

/// Test-only `copyWith` for [QueryFeedsResponse].
extension QueryFeedsResponseCopyWith on QueryFeedsResponse {
  /// Returns a copy of this QueryFeedsResponse with the given fields replaced.
  QueryFeedsResponse copyWith({
    List<FeedResponse>? feeds,
    String? next,
  }) {
    return QueryFeedsResponse(
      duration: duration,
      feeds: feeds ?? this.feeds,
      next: next ?? this.next,
      prev: prev,
    );
  }
}

/// Test-only `copyWith` for [QueryFollowsResponse].
extension QueryFollowsResponseCopyWith on QueryFollowsResponse {
  /// Returns a copy of this QueryFollowsResponse with the given fields replaced.
  QueryFollowsResponse copyWith({
    List<FollowResponse>? follows,
    String? next,
  }) {
    return QueryFollowsResponse(
      duration: duration,
      follows: follows ?? this.follows,
      groupCounts: groupCounts,
      next: next ?? this.next,
      prev: prev,
    );
  }
}

/// Test-only `copyWith` for [QueryModerationConfigsResponse].
extension QueryModerationConfigsResponseCopyWith on QueryModerationConfigsResponse {
  /// Returns a copy of this QueryModerationConfigsResponse with the given fields replaced.
  QueryModerationConfigsResponse copyWith({
    List<ConfigResponse>? configs,
    String? next,
  }) {
    return QueryModerationConfigsResponse(
      configs: configs ?? this.configs,
      duration: duration,
      next: next ?? this.next,
      prev: prev,
    );
  }
}

/// Test-only `copyWith` for [QueryPollsResponse].
extension QueryPollsResponseCopyWith on QueryPollsResponse {
  /// Returns a copy of this QueryPollsResponse with the given fields replaced.
  QueryPollsResponse copyWith({
    String? next,
    List<PollResponseData>? polls,
  }) {
    return QueryPollsResponse(
      duration: duration,
      next: next ?? this.next,
      polls: polls ?? this.polls,
      prev: prev,
    );
  }
}

/// Test-only `copyWith` for [QueryUsersResponse].
extension QueryUsersResponseCopyWith on QueryUsersResponse {
  /// Returns a copy of this QueryUsersResponse with the given fields replaced.
  QueryUsersResponse copyWith({
    List<FullUserResponse>? users,
  }) {
    return QueryUsersResponse(
      duration: duration,
      users: users ?? this.users,
    );
  }
}
