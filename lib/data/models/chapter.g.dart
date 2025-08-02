// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chapter.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Chapter _$ChapterFromJson(Map<String, dynamic> json) => _Chapter(
  id: json['id'] as String,
  title: json['title'] as String,
  subject: json['subject'] as String,
  questionCount: (json['questionCount'] as num?)?.toInt() ?? 0,
  chapterNumber: (json['chapterNumber'] as num).toInt(),
);

Map<String, dynamic> _$ChapterToJson(_Chapter instance) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'subject': instance.subject,
  'questionCount': instance.questionCount,
  'chapterNumber': instance.chapterNumber,
};
