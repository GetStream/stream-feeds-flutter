// Test-only `copyWith` extensions for generated API models, covering only the
// fields the tests replace.

import 'package:stream_feeds/stream_feeds.dart';

extension ActivityResponseCopyWith on ActivityResponse {
  ActivityResponse copyWith({
    FeedResponse? currentFeed,
    Map<String, Object?>? custom,
    List<String>? filterTags,
    int? friendReactionCount,
    List<FeedsReactionResponse>? friendReactions,
    bool? hidden,
    ModerationV2Response? moderation,
    String? moderationAction,
    List<FeedsReactionResponse>? ownReactions,
    PollResponseData? poll,
    int? position,
    Map<String, FeedsReactionGroupResponse>? reactionGroups,
    List<String>? reasons,
    Map<String, Object?>? scoreVars,
    String? selectorSource,
    String? text,
    int? topLevelCommentCount,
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
      friendReactionCount: friendReactionCount ?? this.friendReactionCount,
      friendReactions: friendReactions ?? this.friendReactions,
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
      moderation: moderation ?? this.moderation,
      moderationAction: moderationAction ?? this.moderationAction,
      notificationContext: notificationContext,
      ownBookmarks: ownBookmarks,
      ownReactions: ownReactions ?? this.ownReactions,
      parent: parent,
      poll: poll ?? this.poll,
      popularity: popularity,
      position: position ?? this.position,
      preview: preview,
      reactionCount: reactionCount,
      reactionGroups: reactionGroups ?? this.reactionGroups,
      reasons: reasons ?? this.reasons,
      restrictReplies: restrictReplies,
      score: score,
      scoreVars: scoreVars ?? this.scoreVars,
      searchData: searchData,
      selectorSource: selectorSource ?? this.selectorSource,
      shareCount: shareCount,
      text: text ?? this.text,
      topLevelCommentCount: topLevelCommentCount ?? this.topLevelCommentCount,
      type: type ?? this.type,
      updatedAt: updatedAt,
      user: user,
      visibility: visibility,
      visibilityTag: visibilityTag,
    );
  }
}

extension BookmarkFolderResponseCopyWith on BookmarkFolderResponse {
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

extension BookmarkResponseCopyWith on BookmarkResponse {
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

extension CommentResponseCopyWith on CommentResponse {
  CommentResponse copyWith({
    bool? hidden,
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
      hidden: hidden ?? this.hidden,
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

extension FeedsReactionResponseCopyWith on FeedsReactionResponse {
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

extension GetCommentRepliesResponseCopyWith on GetCommentRepliesResponse {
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

extension GetCommentsResponseCopyWith on GetCommentsResponse {
  GetCommentsResponse copyWith({
    List<ThreadedCommentResponse>? comments,
    String? next,
    int? topLevelCommentCount,
  }) {
    return GetCommentsResponse(
      commentCount: commentCount,
      comments: comments ?? this.comments,
      duration: duration,
      next: next ?? this.next,
      prev: prev,
      sort: sort,
      topLevelCommentCount: topLevelCommentCount ?? this.topLevelCommentCount,
    );
  }
}

extension GetOrCreateFeedResponseCopyWith on GetOrCreateFeedResponse {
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

extension PollResponseDataCopyWith on PollResponseData {
  PollResponseData copyWith({
    Map<String, String>? descriptionI18n,
    bool? isClosed,
    String? name,
    Map<String, String>? nameI18n,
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
      descriptionI18n: descriptionI18n ?? this.descriptionI18n,
      enforceUniqueVote: enforceUniqueVote,
      id: id,
      isClosed: isClosed ?? this.isClosed,
      latestAnswers: latestAnswers,
      latestVotesByOption: latestVotesByOption,
      maxVotesAllowed: maxVotesAllowed,
      name: name ?? this.name,
      nameI18n: nameI18n ?? this.nameI18n,
      options: options,
      ownVotes: ownVotes,
      updatedAt: updatedAt,
      voteCount: voteCount,
      voteCountsByOption: voteCountsByOption,
      votingVisibility: votingVisibility,
    );
  }
}

extension PollVoteResponseDataCopyWith on PollVoteResponseData {
  PollVoteResponseData copyWith({
    Map<String, String>? answerTextI18n,
    String? optionId,
  }) {
    return PollVoteResponseData(
      answerText: answerText,
      answerTextI18n: answerTextI18n ?? this.answerTextI18n,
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

extension PollVotesResponseCopyWith on PollVotesResponse {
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

extension QueryActivitiesResponseCopyWith on QueryActivitiesResponse {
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

extension QueryActivityReactionsResponseCopyWith on QueryActivityReactionsResponse {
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

extension QueryBookmarkFoldersResponseCopyWith on QueryBookmarkFoldersResponse {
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

extension QueryBookmarksResponseCopyWith on QueryBookmarksResponse {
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

extension QueryCommentReactionsResponseCopyWith on QueryCommentReactionsResponse {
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

extension QueryCommentsResponseCopyWith on QueryCommentsResponse {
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

extension QueryFeedMembersResponseCopyWith on QueryFeedMembersResponse {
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

extension QueryFeedsResponseCopyWith on QueryFeedsResponse {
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

extension QueryFollowsResponseCopyWith on QueryFollowsResponse {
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

extension QueryModerationConfigsResponseCopyWith on QueryModerationConfigsResponse {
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

extension QueryPollsResponseCopyWith on QueryPollsResponse {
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

extension QueryUsersResponseCopyWith on QueryUsersResponse {
  QueryUsersResponse copyWith({
    List<FullUserResponse>? users,
  }) {
    return QueryUsersResponse(
      duration: duration,
      users: users ?? this.users,
    );
  }
}
