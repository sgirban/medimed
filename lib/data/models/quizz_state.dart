import 'package:freezed_annotation/freezed_annotation.dart';

part 'quizz_state.freezed.dart';

@freezed
abstract class QuizzState with _$QuizzState {
  const factory QuizzState({
    required List<String> questionsId,
    required List<List<int>> answers,
    required List<List<int>> selectedAnswers,
    @Default(0) double score,
    @Default(0) int currentQuestionIndex,
    @Default(false) bool isFinished,
  }) = _QuizzState;
}
