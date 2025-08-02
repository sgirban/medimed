import 'package:freezed_annotation/freezed_annotation.dart';

part 'quizz_attempt.freezed.dart';
part 'quizz_attempt.g.dart';

@freezed
abstract class QuizzAttempt with _$QuizzAttempt {
  const factory QuizzAttempt({
    required String id,
    required String userId,
    required String quizId,
    required String startedAt,
    required DateTime? completedAt,
    required List<String> answers,
  }) = _QuizzAttempt;

  factory QuizzAttempt.fromJson(Map<String, dynamic> json) =>
      _$QuizzAttemptFromJson(json);
}
