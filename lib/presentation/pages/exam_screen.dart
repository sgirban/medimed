import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:medimed/data/models/quizz_config.dart';
import 'package:medimed/presentation/providers/data_source_providers.dart';
import 'package:medimed/router.dart';

class ExamScreen extends ConsumerWidget {
  const ExamScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ElevatedButton(
      onPressed: () {
        final config = QuizzConfig(
          chaptersId: ['SU', 'GE'],
          isExamMode: false,
          questionCount: 10,
          isRandomOrder: true,
          isRandomAnswers: true,
        );
        router.go('/quizz', extra: config);
      },
      child: const Text('Start Exam'),
    );
  }
}
