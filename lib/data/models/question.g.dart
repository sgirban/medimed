// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'question.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Question _$QuestionFromJson(Map<String, dynamic> json) => _Question(
  id: json['id'] as String,
  subject: json['subject'] as String,
  questionText: json['questionText'] as String,
  answers: (json['answers'] as List<dynamic>).map((e) => e as String).toList(),
  correctAnswers: (json['correctAnswers'] as List<dynamic>)
      .map((e) => (e as num).toInt())
      .toList(),
);

Map<String, dynamic> _$QuestionToJson(_Question instance) => <String, dynamic>{
  'id': instance.id,
  'subject': instance.subject,
  'questionText': instance.questionText,
  'answers': instance.answers,
  'correctAnswers': instance.correctAnswers,
};
