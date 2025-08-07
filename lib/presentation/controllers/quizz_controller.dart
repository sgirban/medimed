import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:medimed/data/models/question.dart';
import 'package:medimed/data/models/quizz_config.dart';
import 'package:medimed/data/models/quizz_state.dart';
import 'package:medimed/functions/partionize.dart';
import 'package:medimed/presentation/providers/data_source_providers.dart';

class QuizzController extends StateNotifier<QuizzState> {
  QuizzController(this.config)
    : super(
        const QuizzState(questionsId: [], answers: [], selectedAnswers: []),
      ) {
    _initalizeQuiz();
  }
  final QuizzConfig config;
  final _questionsCache = <String, Question>{};

  void _initalizeQuiz() async {
    // This method should initialize the quiz based on the config
    // For example, it could fetch questions based on chaptersId and return their IDs
    final chapters = config.chaptersId;
    final dataSource = ProviderContainer().read(dataSourceProvidersProvider);
    final List<String> questionsIds = [];
    if (config.isExamMode) {
      final questionsCounts = partitionize(
        config.questionCount ?? 10,
        chapters.length,
      );
      for (final chapterId in chapters) {
        questionsIds.addAll(
          dataSource.getSomeRandomQuestions(
            chapterId,
            count: questionsCounts[chapters.indexOf(chapterId)],
          ),
        );
      }
      if (config.isRandomOrder) {
        questionsIds.shuffle();
      }
      final List<List<int>> answers = questionsIds.map<List<int>>((qid) {
        if (config.isRandomAnswers) {
          return <int>[1, 2, 3, 4, 5]..shuffle();
        }
        return <int>[1, 2, 3, 4, 5];
      }).toList();
      final selectedAnswers = List.generate(
        questionsIds.length,
        (_) => <int>[],
      );
      state = QuizzState(
        questionsId: questionsIds,
        answers: answers,
        selectedAnswers: selectedAnswers,
      );
    } else {
      final chapterId = chapters.first;
      final allQuestionsIds = await dataSource.getAllQuestionIds(chapterId);
      final answers = allQuestionsIds.map<List<int>>((qid) {
        return <int>[1, 2, 3, 4, 5];
      }).toList();
      final selectedAnswers = List.generate(
        allQuestionsIds.length,
        (_) => <int>[],
      );
      state = QuizzState(
        questionsId: allQuestionsIds,
        answers: answers,
        selectedAnswers: selectedAnswers,
      );
    }
  }

  void updateAnswersSelection(List<int> newAnswers) {
    state = state.copyWith(
      selectedAnswers: List.of(state.selectedAnswers)
        ..[state.currentQuestionIndex] = newAnswers,
    );
  }

  void nextQuestion() {
    if (state.currentQuestionIndex < state.questionsId.length - 1) {
      state = state.copyWith(
        currentQuestionIndex: state.currentQuestionIndex + 1,
      );
    } else {
      finishQuiz();
    }
  }

  void goToQuestion(int index) {
    if (index >= 0 && index < state.questionsId.length) {
      state = state.copyWith(currentQuestionIndex: index);
    }
  }

  void previousQuestion() {
    if (state.currentQuestionIndex > 0) {
      state = state.copyWith(
        currentQuestionIndex: state.currentQuestionIndex - 1,
      );
    }
  }

  void finishQuiz() {
    state = state.copyWith(isFinished: true);
  }

  Future<void> fetchQuestion(String questionId) async {
    if (_questionsCache.containsKey(questionId)) {
      return;
    }
    final dataSource = ProviderContainer().read(dataSourceProvidersProvider);
    final question = await dataSource.getQuestion(questionId);
    _questionsCache[questionId] = question!;
  }

  Future<Question> currentQuestion() async {
    if (state.currentQuestionIndex > 0 &&
        _questionsCache[state.questionsId[state.currentQuestionIndex - 1]] !=
            null) {
      _questionsCache.remove(state.questionsId[state.currentQuestionIndex - 1]);
    }
    if (state.questionsId.length > 5) {
      for (int i = 0; i < 4; i++) {
        await fetchQuestion(state.questionsId[state.currentQuestionIndex + i]);
      }
    } else {
      await fetchQuestion(state.questionsId[state.currentQuestionIndex]);
    }
    return _questionsCache[state.questionsId[state.currentQuestionIndex]]!;
  }

  bool get isQuizFinished => state.isFinished;
  double get score => state.score;
  bool get isFisrtQuestion => state.currentQuestionIndex == 0;
  bool get isLastQuestion =>
      state.currentQuestionIndex == state.questionsId.length - 1;
  bool get canGoPrevious => state.currentQuestionIndex > 0;
  bool get canGoNext =>
      state.currentQuestionIndex < state.questionsId.length - 1;
}

final quizzControllerProvider =
    StateNotifierProvider.family<QuizzController, QuizzState, QuizzConfig>(
      (ref, config) => QuizzController(config),
    );
