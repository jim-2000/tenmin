// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notice.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Notice _$NoticeFromJson(Map<String, dynamic> json) => _Notice(
  id: json['id'] as String,
  category: $enumDecode(
    _$NoticeCategoryEnumMap,
    json['category'],
    unknownValue: NoticeCategory.general,
  ),
  title: LocalizedText.fromJson(
    LocalizedText.readFlat(json, 'title') as Map<String, dynamic>,
  ),
  body: LocalizedText.fromJson(
    LocalizedText.readFlat(json, 'body') as Map<String, dynamic>,
  ),
  publishedAt: DateTime.parse(json['published_at'] as String),
  isRead: json['is_read'] as bool,
  link: json['link'] as String?,
);

Map<String, dynamic> _$NoticeToJson(_Notice instance) => <String, dynamic>{
  'id': instance.id,
  'category': _$NoticeCategoryEnumMap[instance.category]!,
  'title': instance.title.toJson(),
  'body': instance.body.toJson(),
  'published_at': instance.publishedAt.toIso8601String(),
  'is_read': instance.isRead,
  'link': instance.link,
};

const _$NoticeCategoryEnumMap = {
  NoticeCategory.classes: 'classes',
  NoticeCategory.exams: 'exams',
  NoticeCategory.general: 'general',
};
