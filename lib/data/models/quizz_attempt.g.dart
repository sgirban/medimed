// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quizz_attempt.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_QuizzAttempt _$QuizzAttemptFromJson(Map<String, dynamic> json) =>
    _QuizzAttempt(
      id: json['id'] as String,
      userId: json['userId'] as String,
      quizId: json['quizId'] as String,
      startedAt: json['startedAt'] as String,
      completedAt: json['completedAt'] == null
          ? null
          : DateTime.parse(json['completedAt'] as String),
      answers: (json['answers'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$QuizzAttemptToJson(_QuizzAttempt instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userId': instance.userId,
      'quizId': instance.quizId,
      'startedAt': instance.startedAt,
      'completedAt': instance.completedAt?.toIso8601String(),
      'answers': instance.answers,
    };
