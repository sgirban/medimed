import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:medimed/data/models/question.dart';

class QuizzPage extends ConsumerWidget {
  const QuizzPage({super.key, required this.question});
  final Future<Question> question;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Card(
      elevation: 5.0,
      child: FutureBuilder<Question>(
        future: question,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else if (!snapshot.hasData) {
            return Center(child: Text('No question found'));
          }

          final question = snapshot.data!;
          return Column(children: [Text(question.questionText)]);
        },
      ),
    );
  }
}
