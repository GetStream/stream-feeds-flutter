import 'package:stream_feeds/stream_feeds.dart';

late StreamFeedsClient client;

Future<void> viewerLocation() async {
  final feed = client.feedFromQuery(
    const FeedQuery(
      fid: FeedId(group: 'timeline', id: 'john'),
      viewerLocation: Location(lat: 52.373558, lng: 4.885261),
    ),
  );
  await feed.getOrCreate();
}
