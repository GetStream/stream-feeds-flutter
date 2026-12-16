// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_or_create_feed_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetOrCreateFeedRequest _$GetOrCreateFeedRequestFromJson(
  Map<String, dynamic> json,
) => GetOrCreateFeedRequest(
  data: json['data'] == null ? null : FeedInput.fromJson(json['data'] as Map<String, dynamic>),
  discardActors: (json['discard_actors'] as List<dynamic>?)?.map((e) => e as String).toList(),
  enrichmentOptions: json['enrichment_options'] == null
      ? null
      : EnrichmentOptions.fromJson(
          json['enrichment_options'] as Map<String, dynamic>,
        ),
  externalRanking: json['external_ranking'] as Map<String, dynamic>?,
  filter: json['filter'] as Map<String, dynamic>?,
  followersPagination: json['followers_pagination'] == null
      ? null
      : PagerRequest.fromJson(
          json['followers_pagination'] as Map<String, dynamic>,
        ),
  followingPagination: json['following_pagination'] == null
      ? null
      : PagerRequest.fromJson(
          json['following_pagination'] as Map<String, dynamic>,
        ),
  friendReactionsOptions: json['friend_reactions_options'] == null
      ? null
      : FriendReactionsOptions.fromJson(
          json['friend_reactions_options'] as Map<String, dynamic>,
        ),
  idAround: json['id_around'] as String?,
  interestWeights: (json['interest_weights'] as Map<String, dynamic>?)?.map(
    (k, e) => MapEntry(k, (e as num).toDouble()),
  ),
  limit: (json['limit'] as num?)?.toInt(),
  memberPagination: json['member_pagination'] == null
      ? null
      : PagerRequest.fromJson(
          json['member_pagination'] as Map<String, dynamic>,
        ),
  next: json['next'] as String?,
  overwriteInterestWeights: json['overwrite_interest_weights'] as bool?,
  prev: json['prev'] as String?,
  skipFeedCreation: json['skip_feed_creation'] as bool?,
  view: json['view'] as String?,
  viewerLocation: json['viewer_location'] == null
      ? null
      : Location.fromJson(json['viewer_location'] as Map<String, dynamic>),
  watch: json['watch'] as bool?,
);

Map<String, dynamic> _$GetOrCreateFeedRequestToJson(
  GetOrCreateFeedRequest instance,
) => <String, dynamic>{
  'data': instance.data?.toJson(),
  'discard_actors': instance.discardActors,
  'enrichment_options': instance.enrichmentOptions?.toJson(),
  'external_ranking': instance.externalRanking,
  'filter': instance.filter,
  'followers_pagination': instance.followersPagination?.toJson(),
  'following_pagination': instance.followingPagination?.toJson(),
  'friend_reactions_options': instance.friendReactionsOptions?.toJson(),
  'id_around': instance.idAround,
  'interest_weights': instance.interestWeights,
  'limit': instance.limit,
  'member_pagination': instance.memberPagination?.toJson(),
  'next': instance.next,
  'overwrite_interest_weights': instance.overwriteInterestWeights,
  'prev': instance.prev,
  'skip_feed_creation': instance.skipFeedCreation,
  'view': instance.view,
  'viewer_location': instance.viewerLocation?.toJson(),
  'watch': instance.watch,
};
