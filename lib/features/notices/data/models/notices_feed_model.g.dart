// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notices_feed_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_NoticesFeedModel _$NoticesFeedModelFromJson(Map<String, dynamic> json) =>
    _NoticesFeedModel(
      serverTime: json['server_time'] as String,
      notices: (json['notices'] as List<dynamic>)
          .map((e) => NoticeModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$NoticesFeedModelToJson(_NoticesFeedModel instance) =>
    <String, dynamic>{
      'server_time': instance.serverTime,
      'notices': instance.notices,
    };
