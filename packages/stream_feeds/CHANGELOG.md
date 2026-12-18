## 0.7.0

### 💥 BREAKING CHANGES

- The generated API models (`ActivityResponse`, `AddActivityRequest`, …) no longer have `copyWith`; construct a new instance instead
- Generated enum types have a public constructor and no `fromJson`/`toJson`: use `FeedVisibility('value')` instead of `FeedVisibility.fromJson('value')`
- `WSEvent` is sealed and `WSEvent.fromJson` returns the event itself; `.wrapped` is removed
- `ChannelConfigWithInfoAutomod.aI` is now `AutomodMode.ai`
- Per-model enum types are replaced by shared ones (for example `FeedResponseVisibility` → `FeedVisibility`, `AddActivityRequestRestrictReplies` → `RestrictReplies`); the old names remain as deprecated typedefs
- `FeedVisibility`, `CollectionStatus`, `CommentStatus`, `FeedMemberStatus`, `FollowStatus`, `FollowPushPreference`, `ActivityDataVisibility` and `ActivityRestrictReplies` are now the generated types and no longer have `.value`; they implement `String`, so use the value directly. `ActivityDataVisibility` and `ActivityRestrictReplies` remain as deprecated typedefs for `ActivityVisibility` and `RestrictReplies`
- `FeedVisibilityMapper.toRequest()` is removed; pass `FeedVisibility` directly
- `CommentResponse` and `ThreadedCommentResponse` take a required `hidden`, and `OwnUserResponse` a required `blockedUserIds`
- `PushPreferenceInput.callLevel`, `PushPreferenceInputCallLevel`, `UserResponse.revokeTokensIssuedBefore` and the `importBlockList` endpoint are removed
- `UserData.revokeTokensIssuedBefore` and the three `automod*Config` fields on `ModerationConfigData` are deprecated and always `null`
- `BookmarkData` takes the required `objectId` and `objectType` of the bookmarked object
- A comment bookmark's `BookmarkData.id` is now different from the id of the bookmark on its activity
- `StreamFeedsClient.upsertActivities` and `deleteActivities` take new named parameters; classes that implement `StreamFeedsClient` must add them

For more details, please refer to the [migration guide](https://github.com/GetStream/stream-feeds-flutter/blob/main/migrations/v0.7-migration.md).

### ✨ Features

- `FeedQuery` takes `skipFeedCreation`; pass `true` and `Feed.getOrCreate()` fails with a not-found error instead of creating a feed that doesn't exist
- `FeedQuery` takes `activityIdAround`, `discardActors`, `friendReactionsOptions`, `overwriteInterestWeights` and `viewerLocation`
- `ActivityCommentsQuery`, `CommentsQuery` and `CommentRepliesQuery` take `idAround`
- `ActivityCommentsQuery` takes `includeTopLevelCommentCount`, which fills `ActivityCommentListState.topLevelCommentCount`
- `ActivitiesQuery`, `BookmarksQuery` and `FeedsQuery` take `enrichOwnFields`
- `UsersQuery` takes `idGt`, `idGte`, `idLt` and `idLte`
- `Feed.follow()` takes `skipPush`, `activityCopyLimit`, `activityCopyAfter` and `enrichOwnFields`
- `Feed.unfollow()` takes `keepHistory` and `deleteNotificationActivity`
- `Feed.deleteFeed()` takes `purgeUserActivities`, and `Feed.deleteComment()` takes `hardDelete`
- `Activity.get()` takes `commentLimit`, `commentSort`, `includeTopLevelCommentCount` and `skipOwnFollowings`; with `includeTopLevelCommentCount`, `ActivityState.topLevelCommentCount` holds the count and follows new and deleted comments
- `Activity.pin()` and `unpin()` take `enrichOwnFields`
- `StreamFeedsClient.upsertActivities()` takes `enrichOwnFields`, and `StreamFeedsClient.deleteActivities()` takes `deleteNotificationActivity`
- `FeedAddActivityRequest` takes `collections`; `ActivityAddCommentRequest` takes `id` and `skipPush`; `ActivityUpdateCommentRequest` takes `attachments`, `mentionedUserIds` and `handleMentionNotifications`; `FeedInputData` takes `location`; `FeedMemberRequestData` takes `membershipLevel`
- `ActivityData` has `position`, `reasons`, `scoreVars`, `selectorSource`, `moderationAction` and `topLevelCommentCount`; activity events keep all of these except `moderationAction`, which events carry
- `AggregatedActivityData` has `isWatched` and `userCountTruncated`; marking every activity of a group watched sets the group's `isWatched` too
- `BookmarkData` has `comment`, `objectId` and `objectType`, to tell comment bookmarks from activity bookmarks
- `CommentData.hidden`, `FeedMemberData.membershipLevel` and `Moderation.blocklistsMatched`
- Polls have translations: `PollData.nameI18n` and `descriptionI18n`, `PollOptionData.textI18n` and `PollVoteData.answerTextI18n`

### 🐞 Bug Fixes

- `ActivityCommentsQuery.repliesLimit` is sent to the API; it was ignored before
- A comment bookmark no longer shows up in its activity's `ownBookmarks`
- Activity events no longer clear `ActivityData.friendReactions` and `friendReactionCount`
- In an `ActivityList`, an activity event no longer drops the fields events do not carry, such as the own reactions and bookmarks
- Editing or fetching a comment no longer adds it to `ActivityData.comments` or changes the comment counts
- `Activity.state` now takes the own fields of the current feed from an update made with `enrichOwnFields`, as feeds already did

### 🔄 Changed

- Updated the API spec to v242.0.0

## 0.6.3

### ✨ Features

- `Activity.get()` takes `includeComments`; pass `false` to fetch the activity without its comments

### 🐞 Bug Fixes

- Request logs show the `Authorization` header as `<redacted>` instead of the user's token. `stream_core` now resolves to 0.5.3 or later (`^0.5.3`)

## 0.6.2

### 🐛 Bug Fixes

- `Feed.addActivity` adds the activity to the feed it is called on when `FeedAddActivityRequest.feeds` is empty, instead of sending an empty `feeds` list that the API rejects with "feeds is a required field". A non-empty `feeds` is sent as given
- `UserList.get()` and `UserList.queryMoreUsers()` no longer fail with `invalid json data`

### 🔄 Changed

- Updated the API spec to v239.44.0.

## 0.6.1

### 🐛 Bug Fixes

- `Feed.stopWatching()` now stops the feed watching itself again, both when the connection comes back and when `queryMoreActivities()` loads a page; `getOrCreate()` starts it again, and a feed that was never fetched no longer fetches itself on reconnect

### 🔄 Changed

- Update API spec to v239.12.0

## 0.6.0

### 💥 BREAKING CHANGES

- Raised the minimum Dart SDK to `^3.12.0`
- `Ban` removed, replaced by `BanInfoResponse`: `target` is now `user`, `shadow` is optional rather than required, and `channel` is gone
- `PollResponseData.votingVisibility` is now required, and typed `PollResponseDataVotingVisibility` rather than `String`, so anything constructing one directly must supply it and wrap the value
- `ActivityCommentList.state` returns `ActivityCommentListState` rather than `StateNotifier<ActivityCommentListState>`, matching the other state classes
- Removed the call, recording, streaming and chat types that were never part of the Feeds API
- Every failure the SDK reports for work it attempted now arrives as a `StreamException` subclass — `StreamApiException`, `StreamNetworkException`, `StreamAuthenticationException` or `StreamClientException` — replacing `ClientException` and `HttpClientException`, which are removed. `StreamApiError` remains, as the server's error payload and the type of `ConnectionErrorEvent.error`, but is no longer what the SDK throws or returns. `StreamFeedsException` aliases the base type, so one `on` clause catches all four
- `connect` throws a `StateError` when a connection is already established or in progress, and a `StreamFeedsException` carrying the cause when it fails
- `StreamAttachmentUploader.upload`, reached through `StreamFeedsClient.attachmentUploader`, returns an `AttachmentUploadTask` rather than a `Future<Result<UploadedAttachment>>`, and takes no `onProgress`: progress arrives on the task's `state`. `uploadBatch` returns an `AttachmentUploadBatch` rather than a `Stream<Result<UploadedAttachment>>`
- `Feed.addActivity`, `Feed.addComment` and `Activity.addCommentsBatch` throw an `ArgumentError` when two attachments in one request share an id, rather than reporting it through the returned `Result`
- Generated enums are `extension type`s over `String` instead of Dart `enum`s. `.values`, `.name`, `.index`, exhaustive `switch` and the `unknown` member are gone; an unrecognized value now passes through as-is instead of collapsing to `unknown`
- `ActivityDataVisibility`, `CollectionStatus`, `FeedVisibility`, `FeedMemberStatus` and `FollowStatus` lost their `unknown` constants. Unrecognized values arrive verbatim, so a comparison against `unknown` no longer matches anything
- Removed the `toModel()` extensions on the generated enums: `ActivityResponseVisibilityMapper`, `EnrichedCollectionResponseStatusMapper`, `FeedInputVisibilityEnumMapper`, `FeedMemberResponseStatusMapper`, `FollowResponseStatusMapper`. Use `ActivityDataVisibility(visibility)` in place of `visibility.toModel()`
- `FeedData.visibility`, `CommentData.status` and `FollowData.pushPreference` are now `FeedVisibility?`, `CommentStatus` and `FollowPushPreference`. All three implement `String`, so only code that constructs these models has to wrap the value
- `FeedAddActivityRequest.visibility` is now an `ActivityDataVisibility?` and `Feed.follow`'s `pushPreference` a `FollowPushPreference?`. Swap the name at the call site — `AddActivityRequestVisibility.tag` becomes `ActivityDataVisibility.tag`; the constants are named identically, so it is a type-name change only
- `FeedAddActivityRequest.expiresAt` takes a `DateTime?` rather than a `String?`
- `EpochDateTimeConverter` is replaced by `stream_core`'s `StreamDateTimeConverter`. Deserialized `DateTime`s are UTC rather than local, so use `isAtSameMomentAs` to compare across zones; serialization writes RFC3339 instead of epoch nanoseconds
- `AIVideoConfig` is split into `AIVideoConfigRequest` and `AIVideoConfigResponse`, which are not interchangeable: `enabled` and `rules` are required on the response, optional on the request
- `BanRequest` lost `bannedBy` and `bannedById`

### ✨ Features

- Guest users (`User.guest(id)`) can now connect, with the same read and write access and the same real-time updates as a regular user; their id is assigned on connect, so read it from `client.user` afterwards
- Added `StreamFeedsClient.dispose`, which releases the client for good; `connect` throws a `StateError` afterwards
- Added a `connectWebSocket` flag to `connect`. Pass `false` for a client that only makes requests: no real-time updates arrive, and a watched query is rejected
- Added `FeedsConfig.logConfig`, which says how much the client reports and where those records go; left out, the client stays silent. Records include the `Authorization` header, so weigh what reads them
- Added `StreamFeedsClient.userList`, a paginated, filterable and sortable query over users, in the same shape as the other list APIs
- Added `isRead` and `isSeen` to `ActivityData` and `AggregatedActivityData`, for notification-feed read/seen state
- Added `friendReactionCount` and `friendReactions` to `ActivityData`, exposing reactions from friends
- Added `metrics` to `ActivityData`, carrying impressions, clicks and similar
- Added `bookmarkCount` and `editedAt` to `CommentData`, and `location` to `FeedData`
- Added `createNotificationActivity`, `skipPush` and `enrichOwnFields` flags to `FeedAddActivityRequest`
- Added `customHeaders` to `FeedsConfig`, sent with every API request. The SDK's own headers win where they overlap, and none of this reaches the WebSocket
- Added `skipEnrichUrl` to `FeedAddActivityRequest`, `ActivityAddCommentRequest` and `ActivityUpdateCommentRequest`, which leaves URLs in the text unenriched
- Added `restrictReplies` to `ActivityData` and `FeedAddActivityRequest`, saying who may comment on an activity: everyone, nobody, or people the author follows
- Added `enrichmentOptions` to `FeedQuery`. Pass `EnrichmentOptions(enrichOwnFollowings: true)` for `ownFollowings` on each activity, which is what tells you whether the current user may comment when `restrictReplies` is `people_i_follow`
- Added a `deleteNotificationActivity` flag to the `deleteActivity`, `deleteComment`, `deleteActivityReaction` and `deleteCommentReaction` methods on `Feed` and `Activity`, which deletes the matching notification activity too
- A restored activity or comment now reappears in feed and list state, through `ActivityRestoredEvent` and `CommentRestoredEvent`
- Added `i18n` to `ActivityData` and `CommentData`, holding the translations of the text keyed by language code, for activities and comments that have been translated
- Added `latestShares` to `ActivityData`, the most recent shares behind the existing `shareCount`, as a list of the new `ShareData`

### 🐛 Bug Fixes

- Fixed a batch never running again after its first: an add that arrived once a batch had run joined that settled one instead of starting its own, so feed capabilities were fetched once per client and every feed discovered afterwards was answered with the first batch's result
- Fixed `connect` failing when called straight after `disconnect`
- Fixed a connection that could not authenticate hanging until it timed out, rather than failing with the reason
- Fixed the `X-Stream-Client` header: the SDK identifier was sent twice, the version was hardcoded, and the OS was left out

### 🔄 Changed

- `markRead`, `markSeen`, `markAllRead` and `markAllSeen` now update the per-activity and per-group `isRead`/`isSeen` flags on the feed state, next to the aggregate notification counts. The flags stay in sync when the `activity.marked` event arrives, and are re-derived whenever `feeds.notification_feed.updated` reports a new notification status, so a mark performed on another device shows up here too
- `ActivityData.currentFeed` and `FeedData`'s `own_*` fields (`ownMembership`, `ownFollowings`, `ownFollows`, `ownBookmarks`, `ownReactions`) are now taken from `updateActivity`, `updateActivityPartial` and `updateFeed` responses when the request set `enrichOwnFields: true`. Without it, existing state is preserved, since an omitted `own_*` field means "not fetched", not "empty"
- Attachment uploads for a batch of requests now share one concurrency limit instead of one each, so `Activity.addCommentsBatch` no longer starts several uploads per comment at once; a failure also calls off the uploads still in flight rather than letting them finish work that is about to be discarded
- `disconnect` now only closes the connection, leaving the client reusable with its existing subscriptions intact; releasing it is `dispose`
- An expired token now recovers on its own: the connection comes back with one the `TokenProvider` issued afterwards, without the app doing anything
- Renamed the types below. The old names still compile, with a deprecation warning, and `dart fix --apply` migrates them:

| Old name | New name |
|---|---|
| `FollowPair` | `UnfollowPair` |
| `ActivityLocation` | `Location` |
| `OwnUser` | `OwnUserResponse` |
| `UserMute` | `UserMuteResponse` |
| `Poll` | `PollResponseData` |
| `PollOption` | `PollOptionResponseData` |
| `PollVote` | `PollVoteResponseData` |
| `BanActionRequest` | `BanActionRequestPayload` |
| `BanActionRequestDeleteMessages` | `BanActionRequestPayloadDeleteMessages` |
| `BlockActionRequest` | `BlockActionRequestPayload` |
| `ShadowBlockActionRequest` | `ShadowBlockActionRequestPayload` |
| `CustomActionRequest` | `CustomActionRequestPayload` |
| `DeleteUserRequest` | `DeleteUserRequestPayload` |
| `DeleteActivityRequest` | `DeleteActivityRequestPayload` |
| `DeleteCommentRequest` | `DeleteCommentRequestPayload` |
| `DeleteReactionRequest` | `DeleteReactionRequestPayload` |
| `DeleteMessageRequest` | `DeleteMessageRequestPayload` |
| `MarkReviewedRequest` | `MarkReviewedRequestPayload` |
| `RejectAppealRequest` | `RejectAppealRequestPayload` |
| `RestoreActionRequest` | `RestoreActionRequestPayload` |
| `UnbanActionRequest` | `UnbanActionRequestPayload` |
| `UnblockActionRequest` | `UnblockActionRequestPayload` |
| `BanResponse` | `ModerationBanResponse` |
| `CallResponse` | `ModerationCallResponse` |
| `FlagResponse` | `FlagItemResponse` |

## 0.5.1
- Added missing state updates for the websocket events.
- Add appeal-related methods to moderation client: `appeal`, `getAppeal`, and `queryAppeals`.
- Add `activityCount` field to `FeedData` model to track the number of activities in a feed.
- Add `ownFollowings` field to `FeedData` model to track feeds that the current user is following from this feed.
- Add batch follow and unfollow support.
- Add `updateActivityPartial` method to `Feed` for partially updating activities.
- Add collections API methods: `readCollections`, `createCollections`, `updateCollections`, and `deleteCollections`.
- Add `CollectionData` model and `collections` field to `ActivityData` for enriched collection data.
- Add `collectionRefs` field to `FeedAddActivityRequest` to attach collections to activities.

## 0.5.0
- [BREAKING] Unified `ThreadedCommentData` into `CommentData` to handle both flat and threaded comments.
- [BREAKING] Renamed `ActivitiesFilterField.type` to `ActivitiesFilterField.activityType`.
- [BREAKING] Changed `ActivityData.location` field type from `ActivityLocation?` to `LocationCoordinate?`.
- Add support for `enforceUnique` parameter while adding reactions.
- [BREAKING] Changed default behavior for `ActivityAddedEvent` in feeds: activities from other users
  are now ignored by default. Only activities from the current user matching the feed's filter are
  added. Add `onNewActivity` callback to `feed`, `feedFromId`, or `feedFromQuery` to customize.
- Add location filtering support for activities with `ActivitiesFilterField.near` and `ActivitiesFilterField.withinBounds` filter fields.
- Add new activity filter fields: `ActivitiesFilterField.feed` and `ActivitiesFilterField.interestTags`.
- Export previously missing public APIs: models, state objects, and queries.
- Add `ownFollows` field to `FeedData` to store the follow relationships of the current user in the feed.

## 0.4.0
- [BREAKING] Change `queryFollowSuggestions` return type to `List<FeedSuggestionData>`.
- [BREAKING] Remove `activitySelectorOptions` from `FeedQuery`.
- Add `activityFeedback` method to `Feed` and `Activity` for submitting activity feedback.
- Add `hidden` and `preview` fields to `ActivityData`.
- Update follower and following counts on the feed state when receiving follow websocket events.
- Fix FeedsReactionData id for updating reactions in the feed state.
- Improvement for stories and minor updates to other AggregatedActivity state updates.
- Export all the State classes and Queries used in the SDK.

## 0.3.1
- Update API client with renaming `addReaction` to `addActivityReaction` and `deleteReaction` to `deleteActivityReaction`.
- Update `activity.currentFeed` capabilities when adding or updating activity from websocket events.

## 0.3.0
- [BREAKING] Renamed `AppLifecycleStateProvider` to `LifecycleStateProvider` and `AppLifecycleState` to `LifecycleState`.
- Re-watch websocket events for feeds when the websocket reconnects.

## 0.2.0
- [BREAKING] Update API client code, specifically the FeedOwnCapability enum.
- Fix unknown enums for `List<FeedOwnCapability>` in `GetOrCreateFeedResponse` to be `FeedOwnCapability.unknown`.
- Fix for updating poll votes from web socket events.

## 0.1.0
- Initial release of Feeds V3 SDK for Dart and Flutter.