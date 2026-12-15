// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'trending_topic_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TrendingTopicResponse _$TrendingTopicResponseFromJson(
  Map<String, dynamic> json,
) => TrendingTopicResponse(
  promoted: json['promoted'] as bool,
  score: (json['score'] as num).toDouble(),
  tag: json['tag'] as String,
);

Map<String, dynamic> _$TrendingTopicResponseToJson(
  TrendingTopicResponse instance,
) => <String, dynamic>{
  'promoted': instance.promoted,
  'score': instance.score,
  'tag': instance.tag,
};
