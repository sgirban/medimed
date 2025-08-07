import 'dart:math';
import 'package:hive/hive.dart';
import 'package:medimed/data/models/chapter.dart';
import 'package:medimed/data/models/question.dart';

class QuestionDataSource {
  LazyBox<Question> get questionsBox => Hive.lazyBox<Question>('questions');
  Box<Chapter> get chaptersBox => Hive.box<Chapter>('chapters');
  // Question operations
  Future<void> addQuestion(Question question) async {
    await questionsBox.put(question.id, question);
  }

  Future<Question?> getQuestion(String id) async {
    return questionsBox.get(id);
  }

  List<String> getSomeRandomQuestions(String chapterId, {int count = 1}) {
    final keys = questionsBox.keys.toList();
    final rnd = Random();
    final selectedIndices = <int>{};
    while (selectedIndices.length < count &&
        selectedIndices.length < keys.length) {
      selectedIndices.add(rnd.nextInt(keys.length));
    }
    return selectedIndices
        .map((index) => keys[index] as String)
        .where((key) => key.startsWith(chapterId))
        .toList();
  }

  Future<List<String>> getAllQuestionIds(String chapterId) async {
    return questionsBox.keys
        .cast<String>()
        .where((key) => key.startsWith(chapterId))
        .toList();
  }

  Future<List<Question>> getQuestions(List<String> questionsIds) async {
    final List<Question> questions = [];
    for (String id in questionsIds) {
      final question = await questionsBox.get(id);
      if (question != null) {
        questions.add(question);
      }
    }
    return questions;
  }

  Future<void> updateQuestion(Question question) async {
    await questionsBox.put(question.id, question);
  }

  Future<void> deleteQuestion(String id) async {
    await questionsBox.delete(id);
  }

  // Chapter operations
  Future<List<Chapter>> getChaptersBySubject(String subject) async {
    return chaptersBox.values
        .where((chapter) => chapter.subject == subject)
        .toList();
  }

  Future<void> addChapter(Chapter chapter) async {
    await chaptersBox.put(chapter.id, chapter);
  }

  Future<void> updateChapter(Chapter chapter) async {
    await chaptersBox.put(chapter.id, chapter);
  }

  Future<void> deleteChapter(String id) async {
    await chaptersBox.delete(id);
  }
}
