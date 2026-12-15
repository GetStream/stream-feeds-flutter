// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'query_feed_bans_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

QueryFeedBansResponse _$QueryFeedBansResponseFromJson(
  Map<String, dynamic> json,
) => QueryFeedBansResponse(
  bans: (json['bans'] as List<dynamic>).map((e) => FeedBanResponse.fromJson(e as Map<String, dynamic>)).toList(),
  duration: json['duration'] as String,
  next: json['next'] as String?,
  prev: json['prev'] as String?,
);

Map<String, dynamic> _$QueryFeedBansResponseToJson(
  QueryFeedBansResponse instance,
) => <String, dynamic>{
  'bans': instance.bans.map((e) => e.toJson()).toList(),
  'duration': instance.duration,
  'next': instance.next,
  'prev': instance.prev,
};
