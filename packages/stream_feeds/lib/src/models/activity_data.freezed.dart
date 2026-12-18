// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'activity_data.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ActivityData {
  List<Attachment> get attachments;
  int get bookmarkCount;
  Map<String, CollectionData> get collections;
  int get commentCount;
  List<CommentData> get comments;
  DateTime get createdAt;
  FeedData? get currentFeed;
  DateTime? get deletedAt;
  DateTime? get editedAt;
  DateTime? get expiresAt;
  List<String> get feeds;
  List<String> get filterTags;
  int? get friendReactionCount;
  List<FeedsReactionData> get friendReactions;
  Map<String, String>? get i18n;
  String get id;
  List<String> get interestTags;
  bool? get isRead;
  bool? get isSeen;
  bool? get isWatched;
  List<FeedsReactionData> get latestReactions;
  LocationCoordinate? get location;
  List<UserData> get mentionedUsers;
  Map<String, int> get metrics;
  Moderation? get moderation;
  ModerationAction? get moderationAction;
  NotificationContext? get notificationContext;
  List<BookmarkData> get ownBookmarks;
  List<FeedsReactionData> get ownReactions;
  ActivityData? get parent;
  PollData? get poll;
  int get popularity;
  int? get position;
  bool get hidden;
  bool get preview;
  int get reactionCount;
  Map<String, ReactionGroupData> get reactionGroups;
  List<String>? get reasons;
  RestrictReplies get restrictReplies;
  double get score;
  Map<String, Object?>? get scoreVars;
  Map<String, Object?> get searchData;
  ActivitySelectorType? get selectorSource;
  List<ShareData> get latestShares;
  int get shareCount;
  String? get text;
  int? get topLevelCommentCount;
  String get type;
  DateTime get updatedAt;
  UserData get user;
  ActivityVisibility get visibility;
  String? get visibilityTag;
  Map<String, Object?>? get custom;

  /// Create a copy of ActivityData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ActivityDataCopyWith<ActivityData> get copyWith => _$ActivityDataCopyWithImpl<ActivityData>(
    this as ActivityData,
    _$identity,
  );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ActivityData &&
            const DeepCollectionEquality().equals(
              other.attachments,
              attachments,
            ) &&
            (identical(other.bookmarkCount, bookmarkCount) || other.bookmarkCount == bookmarkCount) &&
            const DeepCollectionEquality().equals(
              other.collections,
              collections,
            ) &&
            (identical(other.commentCount, commentCount) || other.commentCount == commentCount) &&
            const DeepCollectionEquality().equals(other.comments, comments) &&
            (identical(other.createdAt, createdAt) || other.createdAt == createdAt) &&
            (identical(other.currentFeed, currentFeed) || other.currentFeed == currentFeed) &&
            (identical(other.deletedAt, deletedAt) || other.deletedAt == deletedAt) &&
            (identical(other.editedAt, editedAt) || other.editedAt == editedAt) &&
            (identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt) &&
            const DeepCollectionEquality().equals(other.feeds, feeds) &&
            const DeepCollectionEquality().equals(
              other.filterTags,
              filterTags,
            ) &&
            (identical(other.friendReactionCount, friendReactionCount) ||
                other.friendReactionCount == friendReactionCount) &&
            const DeepCollectionEquality().equals(
              other.friendReactions,
              friendReactions,
            ) &&
            const DeepCollectionEquality().equals(other.i18n, i18n) &&
            (identical(other.id, id) || other.id == id) &&
            const DeepCollectionEquality().equals(
              other.interestTags,
              interestTags,
            ) &&
            (identical(other.isRead, isRead) || other.isRead == isRead) &&
            (identical(other.isSeen, isSeen) || other.isSeen == isSeen) &&
            (identical(other.isWatched, isWatched) || other.isWatched == isWatched) &&
            const DeepCollectionEquality().equals(
              other.latestReactions,
              latestReactions,
            ) &&
            (identical(other.location, location) || other.location == location) &&
            const DeepCollectionEquality().equals(
              other.mentionedUsers,
              mentionedUsers,
            ) &&
            const DeepCollectionEquality().equals(other.metrics, metrics) &&
            (identical(other.moderation, moderation) || other.moderation == moderation) &&
            (identical(other.moderationAction, moderationAction) || other.moderationAction == moderationAction) &&
            (identical(other.notificationContext, notificationContext) ||
                other.notificationContext == notificationContext) &&
            const DeepCollectionEquality().equals(
              other.ownBookmarks,
              ownBookmarks,
            ) &&
            const DeepCollectionEquality().equals(
              other.ownReactions,
              ownReactions,
            ) &&
            (identical(other.parent, parent) || other.parent == parent) &&
            (identical(other.poll, poll) || other.poll == poll) &&
            (identical(other.popularity, popularity) || other.popularity == popularity) &&
            (identical(other.position, position) || other.position == position) &&
            (identical(other.hidden, hidden) || other.hidden == hidden) &&
            (identical(other.preview, preview) || other.preview == preview) &&
            (identical(other.reactionCount, reactionCount) || other.reactionCount == reactionCount) &&
            const DeepCollectionEquality().equals(
              other.reactionGroups,
              reactionGroups,
            ) &&
            const DeepCollectionEquality().equals(other.reasons, reasons) &&
            (identical(other.restrictReplies, restrictReplies) || other.restrictReplies == restrictReplies) &&
            (identical(other.score, score) || other.score == score) &&
            const DeepCollectionEquality().equals(other.scoreVars, scoreVars) &&
            const DeepCollectionEquality().equals(
              other.searchData,
              searchData,
            ) &&
            (identical(other.selectorSource, selectorSource) || other.selectorSource == selectorSource) &&
            const DeepCollectionEquality().equals(
              other.latestShares,
              latestShares,
            ) &&
            (identical(other.shareCount, shareCount) || other.shareCount == shareCount) &&
            (identical(other.text, text) || other.text == text) &&
            (identical(other.topLevelCommentCount, topLevelCommentCount) ||
                other.topLevelCommentCount == topLevelCommentCount) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt) &&
            (identical(other.user, user) || other.user == user) &&
            (identical(other.visibility, visibility) || other.visibility == visibility) &&
            (identical(other.visibilityTag, visibilityTag) || other.visibilityTag == visibilityTag) &&
            const DeepCollectionEquality().equals(other.custom, custom));
  }

  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    const DeepCollectionEquality().hash(attachments),
    bookmarkCount,
    const DeepCollectionEquality().hash(collections),
    commentCount,
    const DeepCollectionEquality().hash(comments),
    createdAt,
    currentFeed,
    deletedAt,
    editedAt,
    expiresAt,
    const DeepCollectionEquality().hash(feeds),
    const DeepCollectionEquality().hash(filterTags),
    friendReactionCount,
    const DeepCollectionEquality().hash(friendReactions),
    const DeepCollectionEquality().hash(i18n),
    id,
    const DeepCollectionEquality().hash(interestTags),
    isRead,
    isSeen,
    isWatched,
    const DeepCollectionEquality().hash(latestReactions),
    location,
    const DeepCollectionEquality().hash(mentionedUsers),
    const DeepCollectionEquality().hash(metrics),
    moderation,
    moderationAction,
    notificationContext,
    const DeepCollectionEquality().hash(ownBookmarks),
    const DeepCollectionEquality().hash(ownReactions),
    parent,
    poll,
    popularity,
    position,
    hidden,
    preview,
    reactionCount,
    const DeepCollectionEquality().hash(reactionGroups),
    const DeepCollectionEquality().hash(reasons),
    restrictReplies,
    score,
    const DeepCollectionEquality().hash(scoreVars),
    const DeepCollectionEquality().hash(searchData),
    selectorSource,
    const DeepCollectionEquality().hash(latestShares),
    shareCount,
    text,
    topLevelCommentCount,
    type,
    updatedAt,
    user,
    visibility,
    visibilityTag,
    const DeepCollectionEquality().hash(custom),
  ]);

  @override
  String toString() {
    return 'ActivityData(attachments: $attachments, bookmarkCount: $bookmarkCount, collections: $collections, commentCount: $commentCount, comments: $comments, createdAt: $createdAt, currentFeed: $currentFeed, deletedAt: $deletedAt, editedAt: $editedAt, expiresAt: $expiresAt, feeds: $feeds, filterTags: $filterTags, friendReactionCount: $friendReactionCount, friendReactions: $friendReactions, i18n: $i18n, id: $id, interestTags: $interestTags, isRead: $isRead, isSeen: $isSeen, isWatched: $isWatched, latestReactions: $latestReactions, location: $location, mentionedUsers: $mentionedUsers, metrics: $metrics, moderation: $moderation, moderationAction: $moderationAction, notificationContext: $notificationContext, ownBookmarks: $ownBookmarks, ownReactions: $ownReactions, parent: $parent, poll: $poll, popularity: $popularity, position: $position, hidden: $hidden, preview: $preview, reactionCount: $reactionCount, reactionGroups: $reactionGroups, reasons: $reasons, restrictReplies: $restrictReplies, score: $score, scoreVars: $scoreVars, searchData: $searchData, selectorSource: $selectorSource, latestShares: $latestShares, shareCount: $shareCount, text: $text, topLevelCommentCount: $topLevelCommentCount, type: $type, updatedAt: $updatedAt, user: $user, visibility: $visibility, visibilityTag: $visibilityTag, custom: $custom)';
  }
}

/// @nodoc
abstract mixin class $ActivityDataCopyWith<$Res> {
  factory $ActivityDataCopyWith(
    ActivityData value,
    $Res Function(ActivityData) _then,
  ) = _$ActivityDataCopyWithImpl;
  @useResult
  $Res call({
    List<Attachment> attachments,
    int bookmarkCount,
    Map<String, CollectionData> collections,
    int commentCount,
    List<CommentData> comments,
    DateTime createdAt,
    FeedData? currentFeed,
    DateTime? deletedAt,
    DateTime? editedAt,
    DateTime? expiresAt,
    List<String> feeds,
    List<String> filterTags,
    int? friendReactionCount,
    List<FeedsReactionData> friendReactions,
    Map<String, String>? i18n,
    String id,
    List<String> interestTags,
    bool? isRead,
    bool? isSeen,
    bool? isWatched,
    List<FeedsReactionData> latestReactions,
    LocationCoordinate? location,
    List<UserData> mentionedUsers,
    Map<String, int> metrics,
    Moderation? moderation,
    ModerationAction? moderationAction,
    NotificationContext? notificationContext,
    List<BookmarkData> ownBookmarks,
    List<FeedsReactionData> ownReactions,
    ActivityData? parent,
    PollData? poll,
    int popularity,
    int? position,
    bool hidden,
    bool preview,
    int reactionCount,
    Map<String, ReactionGroupData> reactionGroups,
    List<String>? reasons,
    RestrictReplies restrictReplies,
    double score,
    Map<String, Object?>? scoreVars,
    Map<String, Object?> searchData,
    ActivitySelectorType? selectorSource,
    List<ShareData> latestShares,
    int shareCount,
    String? text,
    int? topLevelCommentCount,
    String type,
    DateTime updatedAt,
    UserData user,
    ActivityVisibility visibility,
    String? visibilityTag,
    Map<String, Object?>? custom,
  });
}

/// @nodoc
class _$ActivityDataCopyWithImpl<$Res> implements $ActivityDataCopyWith<$Res> {
  _$ActivityDataCopyWithImpl(this._self, this._then);

  final ActivityData _self;
  final $Res Function(ActivityData) _then;

  /// Create a copy of ActivityData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? attachments = null,
    Object? bookmarkCount = null,
    Object? collections = null,
    Object? commentCount = null,
    Object? comments = null,
    Object? createdAt = null,
    Object? currentFeed = freezed,
    Object? deletedAt = freezed,
    Object? editedAt = freezed,
    Object? expiresAt = freezed,
    Object? feeds = null,
    Object? filterTags = null,
    Object? friendReactionCount = freezed,
    Object? friendReactions = null,
    Object? i18n = freezed,
    Object? id = null,
    Object? interestTags = null,
    Object? isRead = freezed,
    Object? isSeen = freezed,
    Object? isWatched = freezed,
    Object? latestReactions = null,
    Object? location = freezed,
    Object? mentionedUsers = null,
    Object? metrics = null,
    Object? moderation = freezed,
    Object? moderationAction = freezed,
    Object? notificationContext = freezed,
    Object? ownBookmarks = null,
    Object? ownReactions = null,
    Object? parent = freezed,
    Object? poll = freezed,
    Object? popularity = null,
    Object? position = freezed,
    Object? hidden = null,
    Object? preview = null,
    Object? reactionCount = null,
    Object? reactionGroups = null,
    Object? reasons = freezed,
    Object? restrictReplies = null,
    Object? score = null,
    Object? scoreVars = freezed,
    Object? searchData = null,
    Object? selectorSource = freezed,
    Object? latestShares = null,
    Object? shareCount = null,
    Object? text = freezed,
    Object? topLevelCommentCount = freezed,
    Object? type = null,
    Object? updatedAt = null,
    Object? user = null,
    Object? visibility = null,
    Object? visibilityTag = freezed,
    Object? custom = freezed,
  }) {
    return _then(
      ActivityData(
        attachments: null == attachments
            ? _self.attachments
            : attachments // ignore: cast_nullable_to_non_nullable
                  as List<Attachment>,
        bookmarkCount: null == bookmarkCount
            ? _self.bookmarkCount
            : bookmarkCount // ignore: cast_nullable_to_non_nullable
                  as int,
        collections: null == collections
            ? _self.collections
            : collections // ignore: cast_nullable_to_non_nullable
                  as Map<String, CollectionData>,
        commentCount: null == commentCount
            ? _self.commentCount
            : commentCount // ignore: cast_nullable_to_non_nullable
                  as int,
        comments: null == comments
            ? _self.comments
            : comments // ignore: cast_nullable_to_non_nullable
                  as List<CommentData>,
        createdAt: null == createdAt
            ? _self.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        currentFeed: freezed == currentFeed
            ? _self.currentFeed
            : currentFeed // ignore: cast_nullable_to_non_nullable
                  as FeedData?,
        deletedAt: freezed == deletedAt
            ? _self.deletedAt
            : deletedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        editedAt: freezed == editedAt
            ? _self.editedAt
            : editedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        expiresAt: freezed == expiresAt
            ? _self.expiresAt
            : expiresAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        feeds: null == feeds
            ? _self.feeds
            : feeds // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        filterTags: null == filterTags
            ? _self.filterTags
            : filterTags // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        friendReactionCount: freezed == friendReactionCount
            ? _self.friendReactionCount
            : friendReactionCount // ignore: cast_nullable_to_non_nullable
                  as int?,
        friendReactions: null == friendReactions
            ? _self.friendReactions
            : friendReactions // ignore: cast_nullable_to_non_nullable
                  as List<FeedsReactionData>,
        i18n: freezed == i18n
            ? _self.i18n
            : i18n // ignore: cast_nullable_to_non_nullable
                  as Map<String, String>?,
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        interestTags: null == interestTags
            ? _self.interestTags
            : interestTags // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        isRead: freezed == isRead
            ? _self.isRead
            : isRead // ignore: cast_nullable_to_non_nullable
                  as bool?,
        isSeen: freezed == isSeen
            ? _self.isSeen
            : isSeen // ignore: cast_nullable_to_non_nullable
                  as bool?,
        isWatched: freezed == isWatched
            ? _self.isWatched
            : isWatched // ignore: cast_nullable_to_non_nullable
                  as bool?,
        latestReactions: null == latestReactions
            ? _self.latestReactions
            : latestReactions // ignore: cast_nullable_to_non_nullable
                  as List<FeedsReactionData>,
        location: freezed == location
            ? _self.location
            : location // ignore: cast_nullable_to_non_nullable
                  as LocationCoordinate?,
        mentionedUsers: null == mentionedUsers
            ? _self.mentionedUsers
            : mentionedUsers // ignore: cast_nullable_to_non_nullable
                  as List<UserData>,
        metrics: null == metrics
            ? _self.metrics
            : metrics // ignore: cast_nullable_to_non_nullable
                  as Map<String, int>,
        moderation: freezed == moderation
            ? _self.moderation
            : moderation // ignore: cast_nullable_to_non_nullable
                  as Moderation?,
        moderationAction: freezed == moderationAction
            ? _self.moderationAction
            : moderationAction // ignore: cast_nullable_to_non_nullable
                  as ModerationAction?,
        notificationContext: freezed == notificationContext
            ? _self.notificationContext
            : notificationContext // ignore: cast_nullable_to_non_nullable
                  as NotificationContext?,
        ownBookmarks: null == ownBookmarks
            ? _self.ownBookmarks
            : ownBookmarks // ignore: cast_nullable_to_non_nullable
                  as List<BookmarkData>,
        ownReactions: null == ownReactions
            ? _self.ownReactions
            : ownReactions // ignore: cast_nullable_to_non_nullable
                  as List<FeedsReactionData>,
        parent: freezed == parent
            ? _self.parent
            : parent // ignore: cast_nullable_to_non_nullable
                  as ActivityData?,
        poll: freezed == poll
            ? _self.poll
            : poll // ignore: cast_nullable_to_non_nullable
                  as PollData?,
        popularity: null == popularity
            ? _self.popularity
            : popularity // ignore: cast_nullable_to_non_nullable
                  as int,
        position: freezed == position
            ? _self.position
            : position // ignore: cast_nullable_to_non_nullable
                  as int?,
        hidden: null == hidden
            ? _self.hidden
            : hidden // ignore: cast_nullable_to_non_nullable
                  as bool,
        preview: null == preview
            ? _self.preview
            : preview // ignore: cast_nullable_to_non_nullable
                  as bool,
        reactionCount: null == reactionCount
            ? _self.reactionCount
            : reactionCount // ignore: cast_nullable_to_non_nullable
                  as int,
        reactionGroups: null == reactionGroups
            ? _self.reactionGroups
            : reactionGroups // ignore: cast_nullable_to_non_nullable
                  as Map<String, ReactionGroupData>,
        reasons: freezed == reasons
            ? _self.reasons
            : reasons // ignore: cast_nullable_to_non_nullable
                  as List<String>?,
        restrictReplies: null == restrictReplies
            ? _self.restrictReplies
            : restrictReplies // ignore: cast_nullable_to_non_nullable
                  as RestrictReplies,
        score: null == score
            ? _self.score
            : score // ignore: cast_nullable_to_non_nullable
                  as double,
        scoreVars: freezed == scoreVars
            ? _self.scoreVars
            : scoreVars // ignore: cast_nullable_to_non_nullable
                  as Map<String, Object?>?,
        searchData: null == searchData
            ? _self.searchData
            : searchData // ignore: cast_nullable_to_non_nullable
                  as Map<String, Object?>,
        selectorSource: freezed == selectorSource
            ? _self.selectorSource
            : selectorSource // ignore: cast_nullable_to_non_nullable
                  as ActivitySelectorType?,
        latestShares: null == latestShares
            ? _self.latestShares
            : latestShares // ignore: cast_nullable_to_non_nullable
                  as List<ShareData>,
        shareCount: null == shareCount
            ? _self.shareCount
            : shareCount // ignore: cast_nullable_to_non_nullable
                  as int,
        text: freezed == text
            ? _self.text
            : text // ignore: cast_nullable_to_non_nullable
                  as String?,
        topLevelCommentCount: freezed == topLevelCommentCount
            ? _self.topLevelCommentCount
            : topLevelCommentCount // ignore: cast_nullable_to_non_nullable
                  as int?,
        type: null == type
            ? _self.type
            : type // ignore: cast_nullable_to_non_nullable
                  as String,
        updatedAt: null == updatedAt
            ? _self.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        user: null == user
            ? _self.user
            : user // ignore: cast_nullable_to_non_nullable
                  as UserData,
        visibility: null == visibility
            ? _self.visibility
            : visibility // ignore: cast_nullable_to_non_nullable
                  as ActivityVisibility,
        visibilityTag: freezed == visibilityTag
            ? _self.visibilityTag
            : visibilityTag // ignore: cast_nullable_to_non_nullable
                  as String?,
        custom: freezed == custom
            ? _self.custom
            : custom // ignore: cast_nullable_to_non_nullable
                  as Map<String, Object?>?,
      ),
    );
  }
}
