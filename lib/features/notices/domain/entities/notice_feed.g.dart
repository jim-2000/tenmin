// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notice_feed.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_NoticeFeed _$NoticeFeedFromJson(Map<String, dynamic> json) => _NoticeFeed(
  serverTime: DateTime.parse(json['server_time'] as String),
  notices: (json['notices'] as List<dynamic>)
      .map((e) => Notice.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$NoticeFeedToJson(_NoticeFeed instance) =>
    <String, dynamic>{
      'server_time': instance.serverTime.toIso8601String(),
      'notices': instance.notices.map((e) => e.toJson()).toList(),
    };
