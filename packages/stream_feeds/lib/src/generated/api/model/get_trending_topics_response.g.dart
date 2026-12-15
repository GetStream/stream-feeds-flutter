// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_trending_topics_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetTrendingTopicsResponse _$GetTrendingTopicsResponseFromJson(
  Map<String, dynamic> json,
) => GetTrendingTopicsResponse(
  duration: json['duration'] as String,
  topics: (json['topics'] as List<dynamic>)
      .map((e) => TrendingTopicResponse.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$GetTrendingTopicsResponseToJson(
  GetTrendingTopicsResponse instance,
) => <String, dynamic>{
  'duration': instance.duration,
  'topics': instance.topics.map((e) => e.toJson()).toList(),
};
