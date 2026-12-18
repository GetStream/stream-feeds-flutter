import 'package:stream_feeds/stream_feeds.dart';

late StreamFeedsClient client;
late Feed feed;

Future<void> overview() async {
  // Add a reaction to an activity
  final reaction = await feed.addActivityReaction(
    activityId: 'activity_123',
    request: const AddReactionRequest(
      custom: {'emoji': '❤️'},
      type: 'like',
      // Optionally override existing reaction
      enforceUnique: true,
    ),
  );
  // Remove a reaction
  await feed.deleteActivityReaction(activityId: 'activity_123', type: 'like');
}

Future<void> overviewRead() async {
  final feed = client.feedFromQuery(
    const FeedQuery(
      fid: FeedId(group: 'user', id: 'sara'),
      friendReactionsOptions: FriendReactionsOptions(enabled: true),
    ),
  );
  final feedData = await feed.getOrCreate();
  // Last 15 reactions on the first activity
  print(feed.state.activities[0].latestReactions);
  // Count of reactions by type
  print(feed.state.activities[0].reactionGroups);
  // Reactions from people the current user follows, and their total
  print(feed.state.activities[0].friendReactionCount);
  print(feed.state.activities[0].friendReactions);
}
