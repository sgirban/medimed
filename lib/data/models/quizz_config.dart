import 'package:freezed_annotation/freezed_annotation.dart';

part 'quizz_config.freezed.dart';

@freezed
abstract class QuizzConfig with _$QuizzConfig {
  const factory QuizzConfig({
    required List<String> chaptersId,
    required bool isExamMode,
    required bool isRandomOrder,
    required bool isRandomAnswers,
    @Default(null) int? questionCount,
  }) = _QuizzConfig;
}
