// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notice_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_NoticeModel _$NoticeModelFromJson(Map<String, dynamic> json) => _NoticeModel(
  id: json['id'] as String,
  category: $enumDecode(_$NoticeCategoryEnumMap, json['category']),
  titleEn: json['title_en'] as String,
  titleBn: json['title_bn'] as String,
  bodyEn: json['body_en'] as String,
  bodyBn: json['body_bn'] as String,
  publishedAt: json['published_at'] as String,
  isRead: json['is_read'] as bool,
  attachmentUrl: json['attachment_url'] as String?,
);

Map<String, dynamic> _$NoticeModelToJson(_NoticeModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'category': _$NoticeCategoryEnumMap[instance.category]!,
      'title_en': instance.titleEn,
      'title_bn': instance.titleBn,
      'body_en': instance.bodyEn,
      'body_bn': instance.bodyBn,
      'published_at': instance.publishedAt,
      'is_read': instance.isRead,
      'attachment_url': instance.attachmentUrl,
    };

const _$NoticeCategoryEnumMap = {
  NoticeCategory.classes: 'classes',
  NoticeCategory.exams: 'exams',
  NoticeCategory.general: 'general',
};
