import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:medimed/data/models/quizz_config.dart';
import 'package:medimed/presentation/controllers/quizz_controller.dart';
import 'package:medimed/presentation/widgets/quizz_page.dart';

class QuizzScreen extends ConsumerStatefulWidget {
  const QuizzScreen({super.key, required this.config});
  final QuizzConfig config;

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _QuizzScreenState();
}

class _QuizzScreenState extends ConsumerState<QuizzScreen> {
  final PageController _pageController = PageController(initialPage: 0);
  @override
  Widget build(BuildContext context) {
    final quizzController = ref.watch(quizzControllerProvider(widget.config));
    return PageView.builder(
      controller: _pageController,
      scrollDirection: Axis.vertical,
      itemCount: quizzController.questionsId.length + 1,
      onPageChanged: (value) {
        ref
            .read(quizzControllerProvider(widget.config).notifier)
            .goToQuestion(value);
      },
      itemBuilder: (context, index) {
        if (index < quizzController.questionsId.length) {
          return QuizzPage(
            question: ref
                .read(quizzControllerProvider(widget.config).notifier)
                .currentQuestion(),
          );
        } else {
          return Center(child: Text('Quiz Completed!'));
        }
      },
    );
  }
}
