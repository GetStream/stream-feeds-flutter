import 'package:stream_feeds/stream_feeds.dart';

late StreamFeedsClient client;
late StreamFeedsClient saraClient;
late StreamFeedsClient adamClient;
late Feed feed;
late Feed timeline;

Future<void> followsAndUnfollows() async {
  // Follow a user
  final timeline = client.feed(group: 'timeline', id: 'john');
  await timeline.follow(
    targetFid: const FeedId(group: 'user', id: 'tom'),
  );
  // Follow a stock
  await timeline.follow(
    targetFid: const FeedId(group: 'stock', id: 'apple'),
  );
  // Follow with more fields
  await timeline.follow(
    targetFid: const FeedId(group: 'stock', id: 'apple'),
    custom: {'reason': 'investment'},
  );
}

Future<void> queryFollows() async {
  // Do I follow a list of feeds
  // My feed is timeline:john
  final followQuery = FollowsQuery(
    filter: Filter.and([
      Filter.equal(FollowsFilterField.sourceFeed, 'timeline:john'),
      Filter.in_(FollowsFilterField.targetFeed, ['user:sara', 'user:adam']),
    ]),
  );
  final followList = client.followList(followQuery);
  final page1 = await followList.get();
  final page2 = await followList.queryMoreFollows();
  final page1And2 = followList.state.follows;
  // Paginating through followers for a feed
  // My feed is timeline:john
  final followerQuery = FollowsQuery(
    filter: Filter.equal(FollowsFilterField.targetFeed, 'timeline:john'),
  );
  final followerList = client.followList(followerQuery);
  final followerPage1 = await followerList.get();
}

Future<void> followRequests() async {
  // Sara needs to configure the feed with visibility = followers for enabling follow requests
  const saraFeedQuery = FeedQuery(
    fid: FeedId(group: 'user', id: 'sara'),
    data: FeedInputData(visibility: FeedVisibility.followers),
  );
  final saraFeed = saraClient.feedFromQuery(saraFeedQuery);
  await saraFeed.getOrCreate();

  // Adam requesting to follow the feed
  final adamTimeline = adamClient.feed(group: 'timeline', id: 'adam');
  await adamTimeline.getOrCreate();
  final followRequest = await adamTimeline.follow(targetFid: saraFeed.fid); // user:sara
  print(followRequest.getOrNull()?.status); // .pending
  // Sara accepting
  await saraFeed.acceptFollow(
    sourceFid: adamTimeline.fid, // timeline:adam
    role: 'feed_member', // optional
  );
  // or rejecting the request
  await saraFeed.rejectFollow(sourceFid: adamTimeline.fid); // timeline:adam
}

Future<void> limitingCopiedActivities() async {
  final timeline = client.feed(group: 'timeline', id: 'alice');

  // Follow without adding existing activities
  await timeline.follow(
    targetFid: const FeedId(group: 'user', id: 'bob'),
    activityCopyLimit: 0,
  );

  // Add only the 20 most recent activities
  await timeline.follow(
    targetFid: const FeedId(group: 'user', id: 'charlie'),
    activityCopyLimit: 20,
  );
}

Future<void> pushPreferencesOnFollow() async {
  final timeline = client.feed(group: 'timeline', id: 'john');

  // Scenario 1: Follow a user and receive notifications for their future activities
  await timeline.follow(
    targetFid: const FeedId(group: 'user', id: 'alice'),
    pushPreference: FollowPushPreference.all, // You'll get push notifications for Alice's future posts
  );

  // Scenario 2: Follow a user but don't get notifications for their activities
  await timeline.follow(
    targetFid: const FeedId(group: 'user', id: 'bob'),
    pushPreference: FollowPushPreference.none, // You won't get push notifications for Bob's future posts
  );

  // Scenario 3: Follow a user silently
  await timeline.follow(
    targetFid: const FeedId(group: 'user', id: 'charlie'),
    skipPush: true, // Charlie won't get a "you have a new follower" notification
    pushPreference: FollowPushPreference.all, // But you'll still get notifications for Charlie's future posts
  );

  // Scenario 4: Silent follow with no future notifications
  await timeline.follow(
    targetFid: const FeedId(group: 'user', id: 'diana'),
    skipPush: true, // Diana won't know you followed her
    pushPreference: FollowPushPreference.none, // And you won't get notifications for her posts
  );

  // Scenario 5: Follow a user and create notification activity for Charlie
  await timeline.follow(
    targetFid: const FeedId(group: 'user', id: 'charlie'),
    skipPush: true, // Charlie won't get a "you have a new follower" notification
    createNotificationActivity: true, // Charlie's notification feed will have a new activity
    pushPreference: FollowPushPreference.all, // But you'll still get notifications for Charlie's future posts
  );
}
