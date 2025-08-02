import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hive/hive.dart';

part 'question.freezed.dart';
part 'question.g.dart';

@freezed
@HiveType(typeId: 0)
abstract class Question with _$Question {
  const factory Question({
    // Unique question identifier
    @HiveField(0) required String id,
    // The corresponding subject of the question
    @HiveField(1) required String subject,
    // The text of the question
    @HiveField(2) required String questionText,
    // The list of possible answers in order
    @HiveField(3) required List<String> answers,
    // The indexes of the correct answers
    @HiveField(4) required List<int> correctAnswers,
  }) = _Question;

  factory Question.fromJson(Map<String, dynamic> json) =>
      _$QuestionFromJson(json);
}
